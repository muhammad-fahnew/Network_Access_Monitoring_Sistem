# Modul 14 - SLI, SLO & Reliability Report (NAMS)

## 1. Informasi Pengujian
- **Service:** Network Access Monitoring System (NAMS)
- **Endpoint Uji:** `http://localhost:3000/health`
- **Timestamp UTC:** Tue Dec 29 04:38:52 UTC 2026
- **Branch:** `feat/modul14-reliability`
- **File Bukti Mentah:** `M14_SLI_Data.txt`

## 2. Definisi SLI & Target SLO
| Metrik | Definisi SLI | Target SLO | Error Budget |
| :--- | :--- | :--- | :--- |
| **Availability / Success Rate** | Persentase response HTTP `200` dari total request ke `/health` | >= 99.0% | 1.0% |
| **Latency (Response Time)** | Rata-rata waktu respons (`time_total`) per request | < 200 ms (`0.2000s`) | - |

## 3. Hasil Pengukuran Aktual
- **Total Request:** 30
- **Sukses (HTTP 200):** 30
- **Gagal:** 0
- **Success Rate:** 100.00% (Target >= 99.0% -> **MET**)
- **Avg Latency:** 0.0076s / 7.6 ms (Target < 200 ms -> **MET**)
- **Max Latency:** 0.0265s / 26.5 ms
- **Error Budget Terpakai:** 0.00% (Tersisa 100% dari budget 1.0%)

## 4. Evaluasi Reliabilitas & Kaitan dengan Modul 13
Pada kondisi normal (pasca-recovery dari simulasi kegagalan di Modul 13), service NAMS berjalan stabil dengan waktu respons di bawah 30 ms pada seluruh request. Selama *downtime* yang disimulasikan pada Modul 13, availability akan turun sementara hingga proses restart/recovery selesai. Oleh karena itu, langkah perbaikan reliabilitas ke depan mencakup pemantauan otomatis terhadap `/health` dan mekanisme auto-restart (misalnya melalui container orchestration atau process manager).