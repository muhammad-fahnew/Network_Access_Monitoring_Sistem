# Modul 13: Failure Simulation & Recovery — NAMS 0.1.0

## 1. Informasi Lingkungan Uji
- **Layanan:** Network Access Monitoring System (NAMS) v0.1.0
- **Entry Point:** `src/server.js` (Port `3000`)
- **Host Uji:** `LAPTOP-ABA0B43E` (Windows 11 / Git Bash / Node.js `v24.14.1`)
- **Tanggal Pengujian:** 26 Desember 2026 (UTC)
- **File Bukti Aktual:** `M13_Evidence.txt`

---

## 2. Ringkasan Hasil Simulasi

| Tahap / Skenario | Waktu (UTC) | Status / Respons `/health` | Keterangan |
| :--- | :--- | :--- | :--- |
| **Baseline (Normal)** | `02:50:54` – `02:50:57` | `HTTP/1.1 200 OK` | PID `526`, `{"status":"healthy","service":"NAMS","version":"0.1.0"}` |
| **Skenario 1: Forced Crash (`kill -9`)** | `02:50:57` | `HEALTH CHECK FAILED` | Proses dihentikan paksa, koneksi ke port `3000` ditolak (*service down*) |
| **Skenario 1: Recovery** | `02:51:01` – `02:51:04` | `HTTP/1.1 200 OK` | PID baru `536`, **RTO: 3 detik**, **Total Downtime: 7 detik** |
| **Skenario 2: Port Conflict (`EADDRINUSE`)** | `02:51:04` – `02:51:06` | `HTTP/1.1 200 OK` | Instance kedua gagal start (`EADDRINUSE 0.0.0.0:3000`), layanan utama tetap berjalan normal |

---

## 3. Analisis Kegagalan & Prosedur Pemulihan (Runbook)

### A. Skenario 1 — Service Crash Mendadak
- **Gejala:** Endpoint `http://localhost:3000/health` gagal diakses (*Connection Refused*).
- **Akar Masalah:** Proses utama Node.js (`src/server.js`) berhenti tiba-tiba akibat sinyal terminasi paksa (`SIGKILL`).
- **Langkah Pemulihan:**
  1. Verifikasi status proses dan port `3000`.
  2. Jalankan ulang layanan (`PORT=3000 node src/server.js`).
  3. Verifikasi kesehatan layanan via `curl -i http://localhost:3000/health` hingga kembali `HTTP/1.1 200 OK`.
- **Rekomendasi Pencegahan:** Gunakan process manager (PM2 / systemd) atau kebijakan *restart* container (`--restart unless-stopped`) agar pemulihan terjadi otomatis.

### B. Skenario 2 — Konflik Port saat Startup (`EADDRINUSE`)
- **Gejala:** Proses baru gagal berjalan dengan error `Error: listen EADDRINUSE: address already in use 0.0.0.0:3000`.
- **Akar Masalah:** Port `3000` sudah digunakan oleh instance NAMS lain yang masih aktif.
- **Langkah Pemulihan:**
  1. Periksa log startup untuk mengonfirmasi error `EADDRINUSE`.
  2. Pastikan instance utama yang memegang port `3000` dalam kondisi sehat (`HTTP 200 OK`), atau hentikan proses lama terlebih dahulu sebelum melakukan *restart* bersih.

---

## 4. Checklist Penyelesaian Modul 13
- [x] Pengujian kondisi *baseline* (`HTTP 200 OK`)
- [x] Simulasi kegagalan *forced crash* & verifikasi status *down*
- [x] Prosedur *recovery* & pengukuran RTO (3 detik)
- [x] Simulasi *startup failure* (`EADDRINUSE`) & analisis log error
- [x] Penyimpanan bukti eksekusi aktual (`M13_Evidence.txt`)
- [x] Dokumentasi laporan & *push* ke repositori GitHub (`feat/modul13-recovery`)
