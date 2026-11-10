# Network Access Monitoring System

Repository kerja proyek Network Access Monitoring System (NAMS). Folder ini
disiapkan untuk workflow Git pada Modul 5; implementasi aplikasi belum
dimasukkan.

## Ringkasan proyek

NAMS ditujukan untuk membantu Admin IT memantau perangkat pada jaringan LAN:

- Memindai IP, MAC, dan status perangkat.
- Menampilkan perangkat dan riwayat pemindaian melalui dashboard.
- Menyimpan log secara lokal menggunakan SQLite.
- Memberi tanda berbasis aturan untuk perangkat asing, random MAC, konflik IP,
  dan aktivitas di luar jam operasional.

Sistem bersifat konvensional (tanpa AI/ML) dan hanya untuk monitoring serta
pencatatan. Pemblokiran internet, isolasi IP, dan pemutusan koneksi berada di
luar cakupan.

Dokumen sebelumnya menyebut React, Tailwind CSS, Node.js, Socket.IO, dan
SQLite/better-sqlite3 sebagai teknologi rancangan. Detail implementasi akan
mengikuti keputusan tim dan environment praktikum.

## Struktur awal

```text
.
├── docs/
│   └── M05_Repository-Evidence.md
├── .gitignore
└── README.md
```

## Workflow Modul 5

1. Gunakan `main` untuk riwayat yang stabil.
2. Buat branch kerja, misalnya `feat/dashboard-docs` atau
   `docs/m05-evidence`.
3. Buat commit kecil dengan pesan yang menjelaskan perubahan.
4. Push branch ke GitHub dan gabungkan melalui Pull Request atau prosedur tim.
5. Catat merge, contoh conflict yang benar-benar terjadi, dan kontribusi
   anggota pada `docs/M05_Repository-Evidence.md`.

Jangan commit password, token, private key, file `.env`, atau database berisi
data nyata.
