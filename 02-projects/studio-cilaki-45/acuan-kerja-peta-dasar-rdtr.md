---
summary: Technical standards, digitization rules, top-down perspective hierarchy, and topology validation matrix for RDTR 1:5.000 base maps (Spektek V3 & V4-1)
tags:
  - project
  - studio-cilaki-45
  - rdtr
  - gis
  - topologi
updated: 2026-12-14
---

# Acuan Kerja Peta Dasar RDTR Skala 1:5.000 — Studio Cilaki45

Back to [[overview]]

Dokumen ini merangkum ketentuan teknis hasil ekstraksi Markdown menggunakan **Firecrawl (`firecrawl_parse`)** dari tiga dokumen acuan kerja di Studio Cilaki45:

1. **Spesifikasi Teknis V3 (27 halaman)** — Hasil ekstraksi penuh: [V3_Spek_Teknis_Data_Dasar_dan_Peta_Dasar_RDTR.md](file:///C:/Users/nassb/.gemini/antigravity/brain/a6aa65f9-ceaa-444e-a636-638f529e7934/scratch/V3_Spek_Teknis_Data_Dasar_dan_Peta_Dasar_RDTR.md)
2. **Panduan Penggambaran / Digitasi (186 halaman)** — Sumber: [Dokumen Panduan Penggambaran.pdf](file:///c:/Users/nassb/Downloads/Studio%20Cilaki45/WP%20Jambu/Dokumen%20Panduan%20Penggambaran%20dan%20Topologi/Dokumen%20Panduan%20Penggambaran.pdf) | Hasil ekstraksi penuh: [Dokumen_Panduan_Penggambaran.md](file:///C:/Users/nassb/.gemini/antigravity/brain/a6aa65f9-ceaa-444e-a636-638f529e7934/scratch/Dokumen_Panduan_Penggambaran.md)
3. **Panduan Pengecekan Topologi (39 halaman)** — Sumber: [Dokumen Panduan Pengecekan Topologi.pdf](file:///c:/Users/nassb/Downloads/Studio%20Cilaki45/WP%20Jambu/Dokumen%20Panduan%20Penggambaran%20dan%20Topologi/Dokumen%20Panduan%20Pengecekan%20Topologi.pdf) | Hasil ekstraksi penuh: [Dokumen_Panduan_Pengecekan_Topologi.md](file:///C:/Users/nassb/.gemini/antigravity/brain/a6aa65f9-ceaa-444e-a636-638f529e7934/scratch/Dokumen_Panduan_Pengecekan_Topologi.md)

> [!IMPORTANT]
> Terdapat perbedaan versi skema nama kelas fitur antara **Spektek V3** (mis. `06_TRANSPORTASI_LN`, `11_BANGUNAN FASUM_AR`, `13_PENUTUP_LAHAN_AR`) dan **Panduan Pengecekan Topologi yang merujuk Spektek V4-1** (mis. `JaringanJalan`, `TapakBangunan`, `PenutupLahan`, `BadanJalan`, `TubuhAir`). Pastikan skema Geodatabase proyek (seperti pada folder `WP Jambu`) diverifikasi sebelum validasi otomatis dijalankan.

---

## 1. Alur Kerja Pembuatan & QC Peta Dasar RDTR

```mermaid
flowchart LR
    A["Penyiapan Sumber Data (CSRT & DEM)"] --> B["Perencanaan & Pengukuran GCP/ICP"]
    B --> C["Orthorektifikasi, Pansharpening, Mosaic & Uji Akurasi"]
    C --> D["Digitasi 2D & Pengisian Atribut"]
    D --> E["Build & Validasi Topologi"]
    E --> F{"Evaluasi Error"}
    F -->|"True Error"| G["Perbaikan Geometri (Snap, Split, Merge, Trim)"]
    F -->|"Kondisi Lapangan Valid"| H["Mark as Exception"]
    G --> E
    H --> I["Survei Toponim & Penyelarasan Seamless"]
```

---

## 2. Standar Data Dasar & Sistem Referensi Geospasial

| Parameter | Ketentuan Teknis |
| :--- | :--- |
| **Sistem Referensi** | **SRGI 2013** — Datum Horizontal: `WGS84`, Datum Vertikal: `EGM2008`, Proyeksi: **UTM** |
| **Citra Satelit (CSRT)** | Resolusi spasial ≤ 0,65 m; dilengkapi RPC/parameter orbit; umur akuisisi rekomendasi ≤ 2 tahun; *incidence angle* ≤ 20° (maks. ≤ 30°); tutupan awan ≤ 10% (bebas awan di objek vital) |
| **DEM** | Resolusi spasial ≤ 20× resolusi citra, dalam sistem referensi SRGI 2013 |
| **Sebaran GCP & ICP** | Minimal **9 GCP per scene** (dan ≥ 1 GCP pada area tumpang-tindih); **ICP minimal 1/4 jumlah GCP** (atau minimal **12 titik ICP** bila GCP < 48 titik) |
| **Ketelitian Pengukuran Titik Kontrol** | Diikat ke JKG/CORS BIG; RTK baseline ≤ 20 km (*fixed*); ketelitian pengolahan Horizontal ≤ 15 cm, Vertikal ≤ 30 cm |
| **Uji Akurasi Horizontal (CE90 Skala 1:5.000)** | **Kelas 1:** ≤ 1,5 m \| **Kelas 2:** ≤ 3,0 m \| **Kelas 3:** ≤ 4,5 m (Peraturan BIG No. 6 Tahun 2018) |

---

## 3. Aturan Digitasi & Ukuran Objek Terkecil (2D)

Seluruh unsur direkam dalam format vektor **2 Dimensi (2D)** dengan prinsip ***Create Once Used Many Times*** (satu objek hanya di-*capture* satu kali, tanpa duplikasi):

| Unsur Peta Dasar | Ketentuan Geometri & Ukuran Minimum | Kaidah Penggambaran Kunci |
| :--- | :--- | :--- |
| **Hipsografi (Kontur)** | Garis (*line*) dari ekstraksi DTM/DEMNAS/IFSAR/LiDAR | Kontinu (*loop* tertutup kecuali terpotong AOI), tidak berpotongan/bersilang, tidak memotong perairan tergenang, memotong sungai yang sama maks. 1 kali (pola huruf **V** menjorok ke arah hulu). Kontur kecil (< 100 m keliling) di area datar yang bukan puncak/depresi dihapus (kecuali data resmi BIG tidak diedit ulang). |
| **Bangunan & Fasum** | Area (*Tapak Bangunan*) jika panjang/lebar **≥ 2,5 m** atau luas **≥ 6,25 m²** | Mengikuti tepi terluar atap; kawasan padat wajib menggunakan *sharing boundary* (*auto-complete polygon*). |
| **Transportasi & Utilitas** | Lebar **≥ 2,5 m** (atau luas ≥ 6,25 m²): **Garis (*centerline*) + Area (*Badan Jalan*)**<br>Lebar **< 2,5 m**: **Garis (*centerline*)** saja (panjang segmen ≥ 2,5 m) | Seluruh segmen wajib *snap* membentuk jaringan (*network*). Pada pertigaan/perempatan, jalan utama (nama & hirarki sama/lebih tinggi) tersambung utuh, jalan cabang *snap* ke jalan utama. **Jembatan** berupa titik tepat di perpotongan *as* jalan dan *as* perairan. |
| **Perairan** | Lebar **≥ 2,5 m** (atau luas ≥ 6,25 m²): **Garis (*centerline*) + Area (*Tubuh Air*)**<br>Lebar **< 2,5 m**: **Garis (*centerline*)** saja | Digitasi *centerline* dari **hulu ke hilir** dan wajib *snap* membentuk sistem aliran. Saat sungai menyempit (< 2,5 m), poligon terputus namun *centerline* tetap menyambung utuh. |
| **Penutup Lahan** | Buatan & Perairan: panjang/lebar **≥ 2,5 m** atau luas **≥ 6,25 m²**<br>Alami/Semi-alami (Hutan, Semak, Pertanian, Area Terbuka): luas **≥ 625 m²** (25 m × 25 m) | Menutup seluruh AOI tanpa *gap* dan tanpa *overlap* (*seamless*). Pengecualian ukuran minimum diperbolehkan bila berbatasan langsung dengan perairan, bangunan, atau transportasi demi konsistensi batas. |
| **Nama Rupabumi (Toponim)** | Titik (*point*) di dalam/tepat di atas geometri objek | Wajib konsisten antara atribut titik toponim dan atribut poligonnya. Kawasan multi-massa dengan satu fungsi cukup 1 titik di bangunan wakil; 1 bangunan multi-fungsi boleh > 1 titik asal tidak bertumpuk (*disjoint*). |

---

## 4. Hierarki *Top-Down Perspective* pada Penutup Lahan

Karena layer `PenutupLahan` tidak boleh memiliki *overlap* dalam 2D, unsur yang secara visual berada **di atas** dimenangkan dan memotong unsur di bawahnya:

- **Bangunan vs Bangunan / Kolam:** Bangunan atau objek di lantai atas (mis. menara apartemen & kolam renang *rooftop* di atas podium *mall*) digambar utuh; poligon *mall* di bawahnya dipotong.
- **Bangunan vs Jalan:** Bangunan di atas jalan (gapura, JPO, kanopi penghubung gedung) **dimenangkan** dan memotong jalan; sebaliknya jika jalan sejajar permukaan melewati tepian atap yang menjorok, **jalan didigitasi penuh** di layer penutup lahan.
- **Bangunan / Jalan vs Vegetasi:** Bangunan maupun jalan yang tertutup tajuk/kanopi pohon **tetap didigitasi utuh** (kanopi daun diabaikan).
- **Bangunan vs Perairan:** Bangunan terapung/di atas air memotong perairan; sebaliknya kolam di atas gedung memotong poligon bangunan.
- **Jalan vs Jalan / Perairan:** Jalan *underpass* terpotong oleh jalan di atasnya; jalan yang melintasi perairan didigitasi penuh pada penutup lahan.
- **Perairan vs Perairan / Mangrove:** Talang/saluran air (area) yang melintang di atas sungai digambar utuh memotong sungai di bawahnya. Vegetasi **hutan mangrove** dimenangkan terhadap tubuh air laut sesuai kenampakan citra.

---

## 5. Matriks Aturan Topologi, *Exception*, dan Perbaikan (Spektek V4-1 & V3)

| Geometri | Kelas Fitur (Spektek V4-1 / V3) | Aturan Topologi Wajib | Kondisi *Exception* yang Diperbolehkan | Tindakan Perbaikan (*True Error*) |
| :--- | :--- | :--- | :--- | :--- |
| **Titik** | `Toponim`, `Jembatan`, `Titik Utilitas` | `Must Be Disjoint` | **Tidak ada *exception*** | *Modify Feature* (geser posisi) atau *Delete Feature* (hapus duplikat) |
| **Garis** | `GarisPantai`, `KonturKetinggian`, `JaringanJalan`, `JaringanJalurKA`, `JaringanListrik/Migas/AirBersih/Komunikasi`, `JaringanPerairan` | `Must Not Overlap`<br>`Must Not Intersect`<br>`Must Not Self-Intersect`<br>`Must Not Self-Overlap`<br>`Must Not Have Pseudo Nodes`<br>`Must Be Single Part`<br>`Must Not Have Dangles` | - **Overlap / Intersect:** *Centerline* sungai/saluran air tidak sebidang (beda elevasi); jalan bertingkat (*flyover*/*underpass*) pada `Must Not Intersect`.<br>- **Pseudo Nodes:** Perubahan atribut (nama, fungsi, status) atau beda elevasi jalan/utilitas.<br>- **Dangles:** Ujung akhir jaringan nyata di lapangan (jalan buntu/hulu-hilir) atau terpotong batas AOI (cek *undershoot/overshoot* < 3 m).<br>- **Self-Intersect, Self-Overlap, Single Part:** **Tidak ada *exception***. | *Delete Overlap*, *Split*, *Trim*, *Extend*, *Snap*, *Merge/Dissolve* (pseudo node), *Explode* (multipart) |
| **Garis** | `BatasAdministrasi` | Aturan garis di atas (tanpa *Pseudo Nodes*) + `Must Not Intersect or Touch Interior` | **Tidak ada *exception*** (kecuali *dangle* di batas luar AOI bila terpotong) | *Split*, *Remove Overlap*, *Snap* |
| **Area** | `WilayahAdministrasi`, `TapakBangunan`, `PenutupLahan`, `BadanJalan`, `TubuhAir` | `Must Not Overlap`<br>`Must Not Have Gaps` | - **Overlap pada `TapakBangunan`:** Bangunan bertumpuk beda fungsi (mis. apartemen di atas *mall*).<br>- **Overlap pada `BadanJalan`:** Jalan tidak sebidang (*flyover*/*underpass*) digambar utuh.<br>- **Overlap pada `TubuhAir`:** Sungai & saluran air/talang beda elevasi digambar utuh.<br>- **Overlap pada `PenutupLahan`:** **Tidak ada *exception*** di V4-1 (wajib dipotong mengikuti *top-down perspective*).<br>- **Gaps:** Seluruh area luar merupakan 1 *outer boundary* (artefak validasi batas terluar AOI ditandai *exception*). | *Delete Overlap*, *Create Feature*, *Merge*, *Edit Vertex* (*auto-complete*) |
| **Garis & Area** | `BatasAdministrasi` terhadap `WilayahAdministrasi` | `Must Be Covered By Boundary Of` | **Tidak ada *exception*** | *Snap*, *Edit Vertex*, *Reshape Feature* |
