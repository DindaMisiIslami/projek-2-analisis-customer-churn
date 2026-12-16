-- 1. Hitung jumlah pelanggan bertahan vs berhenti (dari 200 data bersih)
SELECT 
    status_churn,
    COUNT(id_pelanggan) AS jumlah_pelanggan
FROM pelanggan
WHERE tagihan_bulanan IS NOT NULL AND tagihan_bulanan != ''
GROUP BY status_churn;

-- 2. Cek hubungan jenis kontrak dengan status churn
SELECT 
    jenis_kontrak,
    status_churn,
    COUNT(id_pelanggan) AS jumlah_pelanggan
FROM pelanggan
WHERE tagihan_bulanan IS NOT NULL AND tagihan_bulanan != ''
GROUP BY jenis_kontrak, status_churn
ORDER BY jenis_kontrak, status_churn;

-- 3. Kelompokkan lama berlangganan memakai CASE WHEN untuk cari masa rawan
SELECT 
    CASE 
        WHEN lama_berlangganan_bulan <= 6 THEN '1. Baru (1-6 bulan)'
        WHEN lama_berlangganan_bulan <= 18 THEN '2. Menengah (7-18 bulan)'
        ELSE '3. Lama (>18 bulan)'
    END AS kelompok_langganan,
    status_churn,
    COUNT(id_pelanggan) AS jumlah_pelanggan
FROM pelanggan
WHERE tagihan_bulanan IS NOT NULL AND tagihan_bulanan != ''
GROUP BY kelompok_langganan, status_churn
ORDER BY kelompok_langganan, status_churn;

-- 4. Bandingkan rata-rata lama langganan & tagihan antara yang churn vs bertahan
SELECT 
    status_churn,
    ROUND(AVG(lama_berlangganan_bulan), 1) AS rata_rata_bulan,
    ROUND(AVG(tagihan_bulanan), 0) AS rata_rata_tagihan
FROM pelanggan
WHERE tagihan_bulanan IS NOT NULL AND tagihan_bulanan != ''
GROUP BY status_churn;