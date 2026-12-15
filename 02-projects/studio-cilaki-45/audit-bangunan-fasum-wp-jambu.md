---
summary: Read-only attribute audit findings for BANGUNAN_FASUM_AR (12,906 polygons) in WP Jambu against TOPONIM_PT, REF_POI_OSM_OVERTURE, and BIG RBI 25K
tags:
  - project
  - studio-cilaki-45
  - rdtr
  - gis
  - audit
  - wp-jambu
updated: 2026-12-14
---

# Audit Atribut `BANGUNAN_FASUM_AR` — WP Jambu

Back to [[overview]]

Audit *read-only* pada [RDTR_WP_JAMBU_BANGUNAN.gdb](file:///c:/Users/nassb/Downloads/Studio%20Cilaki45/WP%20Jambu/JAMBU/RDTR_WP_JAMBU_BANGUNAN.gdb) (`WGS_1984_UTM_Zone_49S`, total **12.906** poligon) terhadap tiga referensi lokal yang sudah tersedia di workspace Anda:
- `TOPONIM_PT` (**291** titik) di [3314_5K_PETA_DASAR_WPXII_JAMBU.gdb](file:///c:/Users/nassb/Downloads/Studio%20Cilaki45/WP%20Jambu/02%20GDB_%20SHP/3314_5K_PETA_DASAR_WPXII_JAMBU.gdb)
- `REF_POI_OSM_OVERTURE` (**471** titik) di [RDTR_WP_JAMBU_BANGUNAN.gdb](file:///c:/Users/nassb/Downloads/Studio%20Cilaki45/WP%20Jambu/JAMBU/RDTR_WP_JAMBU_BANGUNAN.gdb)
- Layer titik resmi BIG pada [2022_RBI25K_KAB_SEMARANG_KUGI50_20221231.gdb](file:///c:/Users/nassb/Downloads/Studio%20Cilaki45/2022_RBI25K_KAB_SEMARANG_KUGI50_20221231.gdb)

---

## Ringkasan Temuan Cepat

| Kategori Temuan | Jumlah | Keterangan & Dampak |
| :--- | :---: | :--- |
| **RBI 25K: Pemerintahan & Kantor Pos masih berstatus `Bangunan Permukiman`** | **10** | 9 titik `PEMERINTAHAN_PT_25K` (Kantor Camat, Kantor Lurah, Kantor Kepala Desa) + 1 `KANTORPOS_PT_25K` jatuh tepat di atas atau ≤ 22 m dari poligon `Bangunan Permukiman`. |
| **Non-Permukiman dengan `TOPONIM` kosong** | **47** | Mayoritas Masjid, Mushola, SD, SMP, Klinik, dan Utilitas hasil Survei Lapangan yang namanya masih generik/kosong; sebagian ternyata sudah punya nama spesifik di `REF_POI_OSM_OVERTURE` (mis. *Masjid Baitul Muttaqiin*, *Telkomsel*). |
| **Sisa `REF_POI_OSM_OVERTURE` belum terserap (≤ 15 m)** | **83** | Terdiri dari POI berstatus `jauh>10m` (19 titik — termasuk **SMK Negeri 1 Jambu**, **SD Negeri Gondoriyo 01**, **Polsek Jambu**), `confidence_rendah` (70 titik — termasuk **SD Negeri Bedono 02**, **Joglo Turen Sari**, **Toko Levino**, **Sup Iga Semawis**), dan `bukan_bangunan/tak_terpetakan` (47 titik). |
| **Sisa `TOPONIM_PT` belum masuk ke `BANGUNAN_FASUM_AR` (≤ 15 m)** | **135** | Termasuk fasum/usaha seperti *Kopdes*, *TK*, *Gudang Kelompok Tani Ngudi Rahayu 2*, *Lapangan Serbaguna IKPED*, *UMKM*, *Peternakan*, serta titik perumahan/dusun. |
| **Bangunan beratap sangat besar (≥ 500 m²) masih `Bangunan Permukiman`** | **241** | Luas terbesar mencapai **6.740,7 m²** (`OBJECTID 2`), `2.669,1 m²` (`OBJECTID 3`), `2.162,4 m²` (`OBJECTID 5`). Total luas ≥ 250 m² ada **1.581** poligon — sangat besar kemungkinan pabrik, gudang, kandang/peternakan, atau fasilitas umum. |

---

## 1. Temuan dari `2022_RBI25K_KAB_SEMARANG` (Data Resmi BIG)

Poligon berikut masih tercatat sebagai `Bangunan Permukiman`, padahal berimpit/dekat dengan titik fasilitas pemerintahan & pos pada RBI 25K:

| `OBJECTID` (`BANGUNAN_FASUM_AR`) | Layer RBI 25K | Keterangan (`REMARK`) | Jarak ke Poligon |
| :---: | :--- | :--- | :---: |
| `4212` | `PEMERINTAHAN_PT_25K` | Kantor Lurah | **0,0 m** |
| `6312` | `PEMERINTAHAN_PT_25K` | Kantor Kepala Desa | **0,0 m** |
| `3957` | `PEMERINTAHAN_PT_25K` | Kantor Kepala Desa | **0,0 m** |
| `5413` | `KANTORPOS_PT_25K` | Kantor Pos Lainnya | **0,0 m** |
| `1519` | `PEMERINTAHAN_PT_25K` | Kantor Kepala Desa | 3,0 m |
| `12445` | `PEMERINTAHAN_PT_25K` | Kantor Camat | 3,9 m |
| `1199` | `PEMERINTAHAN_PT_25K` | Kantor Kepala Desa | 4,7 m |
| `6559` | `PEMERINTAHAN_PT_25K` | Kantor Kepala Desa | 5,2 m |
| `6245` | `PEMERINTAHAN_PT_25K` | Kantor Kepala Desa | 21,0 m |
| `4379` | `PEMERINTAHAN_PT_25K` | Kantor Kepala Desa | 22,3 m |

---

## 2. Contoh Kandidat Penting dari `REF_POI_OSM_OVERTURE` yang Terlewat

Banyak POI penting terlewat oleh aturan otomatis sebelumnya karena status `jauh>10m` (10–15 m), `confidence_rendah` (`< 0,50`), atau `bangunan_sudah_dari_survei` (padahal `TOPONIM`-nya kosong):

| `OBJECTID` (`BANGUNAN_FASUM_AR`) | Status `BANGUNAN_FASUM_AR` Saat Ini | Nama POI (`REF_POI_OSM_OVERTURE`) | Usulan `JENIS` / `JENISBANGUNAN` | Alasan Terlewat (`STATUS`) | Jarak |
| :---: | :--- | :--- | :--- | :--- | :---: |
| `1532` | `Masjid` (`TOPONIM` kosong) | **Masjid Baitul Muttaqiin** | `Bangunan Peribadatan` / `Masjid` | `bangunan_sudah_dari_survei` | **0,0 m** |
| `1440` | `Telekomunikasi` (`TOPONIM` kosong) | **Telkomsel** | `Bangunan Utilitas` / `Telekomunikasi` | `bangunan_sudah_dari_survei` | **0,0 m** |
| `62` | `Bangunan Permukiman` | **SD Negeri Gondoriyo 01** | `Bangunan Pendidikan` / `SD / Setingkat` | `jauh>10m` | 10,0 m |
| `80` | `Bangunan Permukiman` | **SMK Negeri 1 Jambu** | `Bangunan Pendidikan` / `SMA / Setingkat` | `jauh>10m` | 10,7 m |
| `109` | `Bangunan Permukiman` | **Humas_PolsekJambu** | `Bangunan Pertahanan dan Keamanan` / `Kantor Polisi` | `jauh>10m` | 10,5 m |
| `1217` | `Bangunan Permukiman` | **SD Negeri Bedono 02** | `Bangunan Pendidikan` / `SD / Setingkat` | `confidence_rendah` (0,48) | 1,0 m |
| `2282` | `Bangunan Permukiman` | **35 Tigalima Listrik** | `Bangunan Industri` / `Pabrik` | `confidence_rendah` (0,50) | 0,8 m |
| `6055` | `Bangunan Permukiman` | **Joglo Turen Sari** | `Bangunan Pariwisata dan Hiburan` / `Restoran` | `confidence_rendah` (0,48) | **0,0 m** |
| `5597` | `Bangunan Permukiman` | **Toko Levino** | `Bangunan Perdagangan dan Jasa` / `Pertokoan` | `confidence_rendah` (0,48) | **0,0 m** |
| `10084` | `Bangunan Permukiman` | **Sup Iga Semawis** | `Bangunan Pariwisata dan Hiburan` / `Restoran` | `confidence_rendah` (0,47) | **0,0 m** |
| `6632` | `Bangunan Permukiman` | **RM pak brewok** | `Bangunan Pariwisata dan Hiburan` / `Restoran` | `confidence_rendah` (0,47) | **0,0 m** |
| `8566` | `Bangunan Permukiman` | **Tigalima Durian** | `Bangunan Perdagangan dan Jasa` / `Pertokoan` | `confidence_rendah` (0,50) | 2,0 m |

> [!WARNING]
> Beberapa POI Overture perlu disaring manual karena salah kategori, misalnya `Gorden rumah sakit` (`OBJECTID 109`, terdeteksi kategori `hospital` padahal toko gorden/dekat Polsek).

---

## 3. Top 10 Bangunan Beratap Terbesar yang Masih `Bangunan Permukiman`

Poligon-poligon ini sangat layak diprioritaskan untuk verifikasi cepat via **Google Street View / Google Maps** karena luas atapnya jauh di atas ukuran rumah tinggal biasa:

| `OBJECTID` | Luas Atap (m²) | Koordinat Centroid UTM 49S (`X`, `Y`) |
| :---: | :---: | :--- |
| `2` | **6.740,7** | `427677.4, 9192374.3` |
| `3` | **2.669,1** | `431605.2, 9196513.3` |
| `5` | **2.162,4** | `429250.9, 9192476.0` |
| `7` | **1.818,3** | `431125.1, 9196276.7` |
| `8` | **1.770,0** | `427663.0, 9193196.1` |
| `13` | **1.461,5** | `426429.4, 9191618.8` |
| `14` | **1.454,9** | `428460.6, 9192251.1` |
| `15` | **1.356,5** | `426971.7, 9192232.1` |
| `16` | **1.275,5** | `431100.9, 9196291.8` |
| `17` | **1.260,0** | `431199.4, 9196095.8` |

---

## Rekomendasi Eksekusi Berikutnya

1. **Tarik & Terapkan Kandidat Lokal yang Jelas Valid:** Buat layer/tabel kandidat verifikasi (atau langsung *update* kandidat pasti seperti Kantor Desa/Camat RBI 25K, sekolah, masjid, dan POI `dist = 0 m` yang tervalidasi).
2. **Buat Layer Khusus `QC_KANDIDAT_CEK` di ArcGIS Pro:** Gabungkan **47 bangunan non-permukiman tanpa `TOPONIM`**, **83 kandidat `REF_POI_OSM_OVERTURE`**, **10 titik RBI 25K**, dan **241 bangunan `>= 500 m²`** ke dalam satu feature class sementara agar mudah dicek bergiliran dengan Google Maps / Street View, DAPODIK, atau SIMAS Kemenag.
3. **Sinkronisasi Akhir ke `TOPONIM_PT`:** Setelah `BANGUNAN_FASUM_AR` rapi, pastikan setiap bangunan non-permukiman yang memiliki `TOPONIM` sudah sinkron dengan titik `TOPONIM_PT` sesuai ketentuan Spektek V4.
