\# Modul 7 — Docker Troubleshooting



\## Proyek

Network Access Monitoring System (NAMS)



\## Masalah 1 — Dockerfile Tidak Ditemukan



\*\*Error:\*\* `failed to read dockerfile: open Dockerfile: no such file or directory`



\*\*Penyebab:\*\* File tersimpan sebagai `Dockerfile.txt`.



\*\*Solusi:\*\* Mengubah nama file menggunakan perintah `mv Dockerfile.txt Dockerfile`.



\*\*Hasil:\*\* Docker image berhasil dibangun.



\## Masalah 2 — Konflik Nama Container



\*\*Error:\*\* `The container name "/nams-app" is already in use`.



\*\*Penyebab:\*\* Container lama masih menggunakan nama `nams-app`.



\*\*Solusi:\*\* Menghapus container lama dengan `docker rm -f nams-app`, kemudian menjalankan container baru.



\*\*Hasil:\*\* Container baru berhasil berjalan.



\## Masalah 3 — Koneksi Port 3000 Gagal



\*\*Error:\*\* `curl: (7) Failed to connect to localhost port 3000`.



\*\*Penyebab:\*\* Tidak ada container NAMS yang berjalan saat pengujian tersebut.



\*\*Solusi:\*\* Menjalankan kembali container dan menguji endpoint `/health`.



\*\*Hasil:\*\* Endpoint mengembalikan status `healthy`.



\## Kesimpulan



Docker image `nams-app:0.1` berhasil dibangun ulang. Container NAMS berjalan pada port 3000 dan endpoint `/health` merespons dengan status `healthy`.



Baseline ini merupakan service awal Node.js, bukan implementasi lengkap fitur monitoring jaringan.

