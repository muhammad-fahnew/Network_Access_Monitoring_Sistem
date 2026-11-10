# Modul 5 — Repository Evidence

Dokumen ini adalah template bukti kerja kolaboratif. Isi berdasarkan riwayat
Git yang benar-benar ada; jangan mengarang branch, merge, conflict, atau
kontribusi.

## Informasi repository

| Item | Bukti |
|---|---|
| URL GitHub | `<isi URL repository>` |
| Branch utama | `main` |
| Anggota yang dapat clone/push | `<isi nama dan hasil verifikasi>` |
| Tanggal verifikasi | `<YYYY-MM-DD>` |

## Branch dan merge

| Branch kerja | Perubahan | Pull Request/merge | Commit |
|---|---|---|---|
| `<branch>` | `<ringkasan>` | `<URL/nomor PR atau cara merge>` | `<hash>` |

## Cuplikan riwayat

Lampirkan keluaran aktual dari:

```cmd
git log --oneline --graph --decorate --all
```

Tempelkan hasilnya di sini setelah workflow tim dijalankan.

## Conflict dan penyelesaian

| Item | Catatan |
|---|---|
| File/baris yang conflict | `<isi berdasarkan conflict aktual>` |
| Penyebab | `<jelaskan perubahan yang bertabrakan>` |
| Penyelesaian | `<jelaskan keputusan dan cara menghapus marker conflict>` |
| Commit hasil penyelesaian | `<hash>` |

Jika conflict belum dipraktikkan, tulis bahwa evidence belum tersedia.

## Kontribusi anggota

| Anggota | Branch/commit/PR | Kontribusi yang dapat diverifikasi |
|---|---|---|
| `<nama>` | `<referensi>` | `<ringkasan>` |

## Checklist

- [ ] Anggota dapat clone, pull, dan push sesuai hak akses.
- [ ] Perubahan dibuat pada branch kerja dan digabungkan ke `main`.
- [ ] Cuplikan `git log` menunjukkan riwayat yang dapat ditelusuri.
- [ ] Satu conflict sederhana diselesaikan dan didokumentasikan.
- [ ] Tidak ada credential, secret, private key, atau data sensitif dalam repository.
