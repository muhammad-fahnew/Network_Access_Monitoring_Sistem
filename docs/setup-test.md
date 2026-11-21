\# Setup Test — NAMS



\## 1. Informasi Pengujian



\- Proyek: Network Access Monitoring System (NAMS)

\- Modul: 6 — Multi-Environment Engineering

\- Branch: feat/modul6-environment

\- Sistem operasi: Windows

\- Terminal: Git Bash

\- Metode pengujian: Clone baru pada laptop yang sama

\- Tanggal pengujian: 21 November 2026



\## 2. Runtime dan Tools



| Komponen | Versi | Hasil |

|---|---|---|

| Node.js | v22.20.0 | Tersedia |

| npm | 10.9.3 | Tersedia |

| Git | 2.51.0.windows.2 | Tersedia |



\## 3. Pengujian Konfigurasi



| Pengujian | Hasil |

|---|---|

| Pemeriksaan .env.example | Berhasil |

| Menyalin .env.example menjadi .env | Berhasil |

| Pemeriksaan .gitignore | Berhasil |

| Memastikan .env diabaikan Git | Berhasil |

| Pemeriksaan dokumentasi dependency | Berhasil |



\## 4. Pemeriksaan Dependency



Proyek direncanakan menggunakan Node.js dengan package manager npm.



File package.json dan package-lock.json belum tersedia karena implementasi aplikasi belum dimasukkan ke repository.



File requirements.txt tidak diperlukan untuk rencana stack Node.js.



\## 5. Kesimpulan



Pengujian setup dasar berhasil dilakukan pada folder clone baru. Runtime Node.js, npm, dan Git tersedia. Konfigurasi lokal berhasil dibuat dan file .env tidak terlacak oleh Git.



Pengujian instalasi dependency dan menjalankan aplikasi belum dapat dilakukan karena implementasi aplikasi belum tersedia.



Pengujian pada PC anggota lain masih perlu dilakukan untuk memenuhi seluruh instruksi Praktik 5.

