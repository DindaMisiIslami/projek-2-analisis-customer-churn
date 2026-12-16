# Pembersihan Data & Analisis Customer Churn (SQL & Python)

Proyek analisis data untuk membersihkan data pelanggan yang tidak lengkap (*data cleaning*) serta mengidentifikasi pola dan penyebab utama pelanggan berhenti berlangganan (*churn*) pada layanan internet/telekomunikasi.

## Pertanyaan Bisnis
1. Berapa banyak data kosong/rusak yang perlu dibersihkan sebelum dilakukan analisis?
2. Berapa persentase total pelanggan yang berhenti berlangganan (*churn*)?
3. Jenis kontrak dan layanan internet apa yang memiliki tingkat berhenti paling tinggi?
4. Bagaimana perbedaan masa berlangganan dan tagihan bulanan antara pelanggan yang berhenti dan yang bertahan?

## Alat yang Digunakan
* **SQL (SQLite):** Penyaringan data kosong (`WHERE ... IS NOT NULL`), pengelompokan kategori (`CASE WHEN`, `GROUP BY`), dan perhitungan rata-rata (`AVG`, `ROUND`).
* **Python (Google Colab):** Pengecekan serta penghapusan data kosong dengan `Pandas` (`.isnull()`, `.dropna()`) dan pembuatan grafik batang dengan `Matplotlib`.

## Proses Data Cleaning & Temuan Utama
* **Data Cleaning:** Dari **205 baris data mentah**, ditemukan **5 baris dengan nilai kosong** pada kolom `tagihan_bulanan`. Baris tersebut dibersihkan sehingga tersisa **200 data valid** untuk dianalisis.
* **Tingkat Churn:** Sebanyak **48 pelanggan (24,0%)** berhenti berlangganan (`Ya`), sementara **152 pelanggan (76,0%)** tetap bertahan (`Tidak`).
* **Pengaruh Jenis Kontrak & Layanan:** Dari 48 pelanggan yang berhenti, **38 orang (79,2%)** menggunakan **kontrak Bulanan**, 10 orang memakai kontrak 1 Tahun, dan **0 orang** pada kontrak 2 Tahun. Berdasarkan jenis layanan, pengguna **Fiber Optik** paling banyak berhenti (33 orang).
* **Masa Langganan & Tagihan:** Pelanggan yang berhenti rata-rata baru berlangganan selama **6,4 bulan** dengan rata-rata tagihan **Rp314.167/bulan**, sedangkan pelanggan yang bertahan rata-rata sudah berlangganan **20,4 bulan** dengan tagihan lebih rendah (**Rp225.395/bulan**).

### Visualisasi
![Perbandingan Pelanggan Bertahan vs Berhenti](grafik_status_churn.png)

![Pelanggan Berhenti Berdasarkan Jenis Kontrak](grafik_churn_kontrak.png)

## Rekomendasi Bisnis
1. Menawarkan promo migrasi dari **kontrak Bulanan ke kontrak 1 Tahun** sebelum pelanggan memasuki bulan ke-6.
2. Memberikan pendampingan dan pengecekan kualitas layanan lebih intensif bagi pelanggan baru selama **6 bulan pertama** (periode paling rawan *churn*).
3. Mengevaluasi struktur harga atau menambah benefit paket pada layanan **Fiber Optik** karena tagihan di atas Rp300.000 menjadi pemicu utama pelanggan berhenti.
