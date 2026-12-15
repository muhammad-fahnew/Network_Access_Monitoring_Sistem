#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Penggunaan: $0 {run|build|test|deploy|health} [--simulate-failure]"
}

stage=${1:-run}
expected=NAMS
case "${2:-}" in
    '') ;;
    --simulate-failure)
        [[ "$stage" == run || "$stage" == test ]] || { usage >&2; exit 2; }
        expected=NAMS_SIMULASI
        ;;
    *) usage >&2; exit 2 ;;
esac
case "$stage" in
    run|build|test|deploy|health) ;;
    *) usage >&2; exit 2 ;;
esac

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
revision=$(git rev-parse --verify HEAD)
git ls-files --error-unmatch Dockerfile src/server.js >/dev/null
export NAMS_IMAGE="nams:m11-$revision"
export NAMS_BIND_IP=127.0.0.1
export NAMS_HOST_PORT="${M11_PORT:-3011}"
compose=(docker compose -p nams-modul11 -f "$script_dir/compose.modul11.yaml")

printf '[TRIGGER] tahap=%s commit=%s\n' "$stage" "$revision"

build() {
    echo "[BUILD] $NAMS_IMAGE"
    git archive "$revision" | docker build --tag "$NAMS_IMAGE" -
}

probe() {
    docker exec "$1" node -e '
const expected = process.argv[1];
async function check() {
    for (let attempt = 0; attempt < 20; attempt++) {
        let response, data;
        try {
            response = await fetch("http://127.0.0.1:3000/health", {signal: AbortSignal.timeout(1000)});
            data = await response.json();
        } catch {
            await new Promise(resolve => setTimeout(resolve, 250));
            continue;
        }
        console.log(`HTTP ${response.status} ${JSON.stringify(data)}`);
        if (response.status !== 200 || data.status !== "healthy" || data.service !== expected || !data.version) {
            throw new Error(`Health check gagal: service diharapkan ${expected}, aktual ${data.service}`);
        }
        return;
    }
    throw new Error("Endpoint /health tidak dapat dihubungi");
}
check().catch(error => { console.error(error.message); process.exitCode = 1; });
' "$2"
}

test_image() (
    echo "[TEST] kontainer sementara, service yang diharapkan: $expected"
    local container
    container=$(docker run --detach "$NAMS_IMAGE")
    trap 'docker rm -f "$container" >/dev/null' EXIT
    probe "$container" "$expected"
)

deploy() {
    echo "[DEPLOY] $NAMS_IMAGE pada $NAMS_BIND_IP:$NAMS_HOST_PORT"
    "${compose[@]}" up -d --pull never
}

health() {
    echo "[HEALTH] verifikasi endpoint pada kontainer deployment"
    local container
    container=$("${compose[@]}" ps --quiet nams)
    [[ -n "$container" ]] || { echo "Kontainer deployment tidak berjalan" >&2; return 1; }
    probe "$container" NAMS
    "${compose[@]}" ps
}

case "$stage" in
    run)
        build
        test_image
        deploy
        health
        echo '[SELESAI] build → test → deploy → health'
        ;;
    build) build ;;
    test) test_image ;;
    deploy) test_image; deploy ;;
    health) health ;;
esac
