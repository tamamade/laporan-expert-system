# LAPORAN PROYEK SISTEM PAKAR

## Identifikasi Gaya Belajar VARK

---

**Mata Kuliah:** Sistem Pakar
**Dosen:** Putu Yoka Angga Prawira, S.Pd., M.T.
**Program Studi:** Sistem Informasi
**Universitas:** Primakara University

---

## DAFTAR ISI

1. [Analisis Masalah dan Identifikasi Pakar](#1-analisis-masalah-dan-identifikasi-pakar)
2. [Representasi Pengetahuan](#2-representasi-pengetahuan)
3. [Daftar Aturan (Rule Set)](#3-daftar-aturan-rule-set)
4. [Dokumentasi Pengujian](#4-dokumentasi-pengujian)

---

## 1. ANALISIS MASALAH DAN IDENTIFIKASI PAKAR

### 1.1 Latar Belakang Masalah

Setiap individu memiliki cara belajar yang berbeda-beda dalam menyerap dan memproses informasi. Ketidaktahuan tentang gaya belajar yang sesuai dapat menyebabkan proses pembelajaran menjadi tidak efektif dan efisien. Banyak siswa dan mahasiswa yang mengalami kesulitan belajar bukan karena kurang kemampuan, tetapi karena menggunakan metode belajar yang tidak sesuai dengan karakteristik mereka.

Model VARK (Visual, Aural/Auditory, Read/Write, Kinesthetic) yang dikembangkan oleh Neil Fleming pada tahun 1987 merupakan salah satu model yang paling banyak digunakan untuk mengidentifikasi preferensi gaya belajar seseorang. Dalam proyek ini, kami mengimplementasikan model VARK secara lengkap dengan 4 kategori gaya belajar untuk memberikan hasil identifikasi yang lebih akurat dan komprehensif.

### 1.2 Rumusan Masalah

1. Bagaimana membangun sistem pakar yang dapat mengidentifikasi gaya belajar seseorang?
2. Bagaimana menerapkan metode Forward Chaining untuk menentukan gaya belajar dominan?
3. Bagaimana memberikan rekomendasi strategi belajar yang sesuai dengan gaya belajar pengguna?

### 1.3 Tujuan Proyek

1. Membangun aplikasi sistem pakar berbasis web untuk identifikasi gaya belajar
2. Menerapkan algoritma Forward Chaining sebagai mesin inferensi
3. Memberikan output berupa diagnosis gaya belajar dominan beserta rekomendasi strategi belajar

### 1.4 Identifikasi Pakar

| Aspek                  | Keterangan                         |
| ---------------------- | ---------------------------------- |
| **Nama Model**         | VARK Learning Style Model          |
| **Pengembang**         | Neil D. Fleming (1987)             |
| **Sumber Pengetahuan** | VARK Questionnaire v8.01           |
| **Referensi**          | https://vark-learn.com             |
| **Domain Kepakaran**   | Psikologi Pendidikan, Gaya Belajar |

### 1.5 Karakteristik Gaya Belajar

#### A. Visual (V)

- **Definisi:** Pembelajar yang memahami informasi lebih baik melalui gambar, diagram, grafik, peta, dan representasi visual lainnya
- **Karakteristik:**
  - Lebih mudah mengingat wajah daripada nama
  - Menyukai penggunaan warna dan highlighter
  - Memahami peta dan diagram dengan cepat
  - Suka membuat catatan bergambar atau mind map
  - Lebih suka melihat video daripada mendengar penjelasan
- **Warna Identitas:** Biru (hsl 220, 70%, 50%)

#### B. Aural/Auditory (A)

- **Definisi:** Pembelajar yang lebih mudah menyerap informasi melalui pendengaran, diskusi, dan komunikasi verbal
- **Karakteristik:**
  - Lebih mudah mengingat nama daripada wajah
  - Menyukai diskusi dan penjelasan verbal
  - Belajar dengan baik melalui podcast dan ceramah
  - Sering berbicara sendiri saat belajar
  - Mudah terganggu oleh kebisingan
- **Warna Identitas:** Ungu (hsl 280, 65%, 60%)

#### C. Read/Write (R)

- **Definisi:** Pembelajar yang belajar paling efektif melalui membaca teks dan menulis catatan
- **Karakteristik:**
  - Menyukai membaca buku, artikel, dan materi tertulis
  - Membuat catatan yang detail dan terstruktur
  - Lebih suka membaca instruksi daripada mendengar penjelasan
  - Suka membuat daftar (to-do list) dan merangkum materi
  - Mengekspresikan diri lebih baik melalui tulisan
- **Warna Identitas:** Oranye (hsl 35, 80%, 50%)

#### D. Kinesthetic (K)

- **Definisi:** Pembelajar yang belajar paling efektif melalui praktik langsung, pengalaman, dan aktivitas fisik
- **Karakteristik:**
  - Belajar sambil bergerak atau melakukan aktivitas
  - Lebih suka praktik langsung daripada teori
  - Menggunakan gerakan tangan saat menjelaskan
  - Sulit duduk diam dalam waktu lama
  - Mengingat berdasarkan pengalaman dan perasaan
- **Warna Identitas:** Hijau (hsl 160, 60%, 45%)

#### E. Multimodal

- **Definisi:** Pembelajar yang memiliki preferensi campuran dari dua atau lebih gaya belajar dengan skor yang sama atau hampir sama
- **Karakteristik:**
  - Fleksibel dalam menggunakan berbagai metode
  - Dapat beradaptasi dengan berbagai situasi belajar
  - Terjadi ketika skor dua gaya belajar atau lebih sama tinggi
  - Mampu memilih metode terbaik sesuai konteks materi

---

## 2. REPRESENTASI PENGETAHUAN

Representasi pengetahuan adalah cara untuk menyimpan dan mengorganisasi pengetahuan pakar ke dalam bentuk yang dapat diproses oleh sistem komputer. Dalam sistem pakar ini, pengetahuan direpresentasikan menggunakan **tabel keputusan**, **pohon keputusan**, dan **diagram alir mesin inferensi**.

### 2.1 Tabel Keputusan

Tabel keputusan adalah representasi pengetahuan dalam bentuk tabel yang menghubungkan kondisi (input) dengan aksi (output). Tabel ini memudahkan visualisasi logika pengambilan keputusan sistem pakar.

#### Tabel 2.1 - Fakta Input (Jawaban Pengguna)

**Penjelasan:** Tabel ini mendefinisikan semua fakta yang akan dikumpulkan dari pengguna. Setiap fakta (F1-F20) merepresentasikan jawaban pengguna untuk satu pertanyaan. Nilai yang mungkin adalah **V** (Visual), **A** (Aural/Auditory), **R** (Read/Write), atau **K** (Kinesthetic). Fakta-fakta ini menjadi input utama untuk proses inferensi.

| Kode Fakta | Deskripsi             | Nilai         |
| ---------- | --------------------- | ------------- |
| F1         | Jawaban pertanyaan 1  | V / A / R / K |
| F2         | Jawaban pertanyaan 2  | V / A / R / K |
| F3         | Jawaban pertanyaan 3  | V / A / R / K |
| F4         | Jawaban pertanyaan 4  | V / A / R / K |
| F5         | Jawaban pertanyaan 5  | V / A / R / K |
| F6         | Jawaban pertanyaan 6  | V / A / R / K |
| F7         | Jawaban pertanyaan 7  | V / A / R / K |
| F8         | Jawaban pertanyaan 8  | V / A / R / K |
| F9         | Jawaban pertanyaan 9  | V / A / R / K |
| F10        | Jawaban pertanyaan 10 | V / A / R / K |
| F11        | Jawaban pertanyaan 11 | V / A / R / K |
| F12        | Jawaban pertanyaan 12 | V / A / R / K |
| F13        | Jawaban pertanyaan 13 | V / A / R / K |
| F14        | Jawaban pertanyaan 14 | V / A / R / K |
| F15        | Jawaban pertanyaan 15 | V / A / R / K |
| F16        | Jawaban pertanyaan 16 | V / A / R / K |
| F17        | Jawaban pertanyaan 17 | V / A / R / K |
| F18        | Jawaban pertanyaan 18 | V / A / R / K |
| F19        | Jawaban pertanyaan 19 | V / A / R / K |
| F20        | Jawaban pertanyaan 20 | V / A / R / K |

#### Tabel 2.2 - Variabel Akumulasi Skor

**Penjelasan:** Tabel ini mendefinisikan variabel-variabel yang digunakan untuk menyimpan hasil akumulasi dari proses inferensi. **Score_V**, **Score_A**, **Score_R**, dan **Score_K** menyimpan jumlah jawaban untuk masing-masing gaya belajar (range 0-20 karena ada 20 pertanyaan). Variabel persentase digunakan untuk menampilkan hasil dalam bentuk yang lebih mudah dipahami pengguna.

| Variabel | Deskripsi                    | Range Nilai |
| -------- | ---------------------------- | ----------- |
| Score_V  | Total jawaban Visual         | 0 - 20      |
| Score_A  | Total jawaban Aural/Auditory | 0 - 20      |
| Score_R  | Total jawaban Read/Write     | 0 - 20      |
| Score_K  | Total jawaban Kinesthetic    | 0 - 20      |
| Pct_V    | Persentase Visual            | 0% - 100%   |
| Pct_A    | Persentase Aural/Auditory    | 0% - 100%   |
| Pct_R    | Persentase Read/Write        | 0% - 100%   |
| Pct_K    | Persentase Kinesthetic       | 0% - 100%   |

#### Tabel 2.3 - Tabel Keputusan Gaya Belajar

**Penjelasan:** Tabel ini adalah **inti dari basis pengetahuan** sistem pakar. Tabel ini mendefinisikan kondisi yang memetakan kombinasi skor ke hasil gaya belajar. Logikanya: jika satu gaya memiliki skor tertinggi (MAX), maka gaya tersebut menjadi dominan. Jika ada dua atau lebih gaya dengan skor sama tinggi (seri), maka hasilnya adalah **Multimodal**.

| Kondisi | Score_V | Score_A | Score_R | Score_K | Hasil          |
| ------- | ------- | ------- | ------- | ------- | -------------- |
| K1      | MAX     | < MAX   | < MAX   | < MAX   | Visual         |
| K2      | < MAX   | MAX     | < MAX   | < MAX   | Aural/Auditory |
| K3      | < MAX   | < MAX   | MAX     | < MAX   | Read/Write     |
| K4      | < MAX   | < MAX   | < MAX   | MAX     | Kinesthetic    |
| K5      | MAX     | MAX     | \*      | \*      | Multimodal     |
| K6      | MAX     | \*      | MAX     | \*      | Multimodal     |
| K7      | MAX     | \*      | \*      | MAX     | Multimodal     |
| K8      | \*      | MAX     | MAX     | \*      | Multimodal     |
| K9      | \*      | MAX     | \*      | MAX     | Multimodal     |
| K10     | \*      | \*      | MAX     | MAX     | Multimodal     |
| K11     | MAX     | MAX     | MAX     | \*      | Multimodal     |
| K12     | MAX     | MAX     | \*      | MAX     | Multimodal     |
| K13     | MAX     | \*      | MAX     | MAX     | Multimodal     |
| K14     | \*      | MAX     | MAX     | MAX     | Multimodal     |
| K15     | MAX     | MAX     | MAX     | MAX     | Multimodal     |

_Keterangan: MAX = nilai tertinggi di antara keempat skor, _ = nilai apapun\*

### 2.2 Pohon Keputusan (Decision Tree)

**Penjelasan:** Pohon keputusan (Decision Tree) adalah representasi grafis dari proses pengambilan keputusan dalam sistem pakar. Diagram ini menunjukkan alur logika dari **input** (20 jawaban pengguna) hingga **output** (gaya belajar dominan). Setiap node berbentuk belah ketupat (diamond) merepresentasikan **kondisi/pertanyaan**, sedangkan node persegi panjang merepresentasikan **proses/aksi**. Cabang-cabang menunjukkan kemungkinan hasil berdasarkan evaluasi kondisi.

**Keuntungan menggunakan pohon keputusan:**

- Mudah dipahami dan divisualisasikan
- Menunjukkan semua kemungkinan jalur keputusan
- Membantu mengidentifikasi kondisi yang belum tertangani

```mermaid
flowchart TD
    START([START]) --> INPUT[/"Input 20 Jawaban<br/>(F1 - F20)"/]
    INPUT --> HITUNG["Hitung Score_V<br/>Hitung Score_A<br/>Hitung Score_R<br/>Hitung Score_K"]
    HITUNG --> MAX["Tentukan MAX Score"]
    MAX --> CEK{"Berapa gaya dengan<br/>skor = MAX?"}

    CEK -->|"1 Gaya<br/>(Dominan)"| SINGLE["Tentukan Gaya Dominan"]
    CEK -->|"> 1 Gaya<br/>(Seri)"| MULTI["MULTIMODAL"]

    SINGLE --> V_CHECK{"Score_V = MAX?"}
    V_CHECK -->|Ya| VISUAL[/"Visual"/]
    V_CHECK -->|Tidak| A_CHECK{"Score_A = MAX?"}
    A_CHECK -->|Ya| AUDITORY[/"Aural/Auditory"/]
    A_CHECK -->|Tidak| R_CHECK{"Score_R = MAX?"}
    R_CHECK -->|Ya| READWRITE[/"Read/Write"/]
    R_CHECK -->|Tidak| KINESTHETIC[/"Kinesthetic"/]

    VISUAL --> OUTPUT
    AUDITORY --> OUTPUT
    READWRITE --> OUTPUT
    KINESTHETIC --> OUTPUT
    MULTI --> OUTPUT

    OUTPUT[/"Output Hasil +<br/>Rekomendasi"/] --> END([END])

    style START fill:#4CAF50,color:#fff
    style END fill:#f44336,color:#fff
    style VISUAL fill:#2196F3,color:#fff
    style AUDITORY fill:#9C27B0,color:#fff
    style READWRITE fill:#FF9800,color:#fff
    style KINESTHETIC fill:#4CAF50,color:#fff
    style MULTI fill:#607D8B,color:#fff
```

### 2.3 Diagram Alir Mesin Inferensi (Forward Chaining)

**Penjelasan:** Diagram ini menggambarkan implementasi metode **Forward Chaining** (penalaran maju) dalam sistem pakar. Forward Chaining adalah strategi inferensi yang dimulai dari **fakta-fakta yang diketahui** (jawaban pengguna), kemudian menerapkan aturan-aturan secara berurutan hingga mencapai **kesimpulan** (gaya belajar dominan).

**Karakteristik Forward Chaining:**

- **Data-Driven**: Proses dimulai dari data/fakta yang tersedia
- **Bottom-Up**: Bergerak dari fakta menuju kesimpulan
- **Cocok untuk**: Sistem dengan banyak input dan sedikit kemungkinan output (seperti sistem VARK dengan 4+1 kemungkinan hasil)

**4 Tahap dalam Forward Chaining sistem ini:**

1. **Working Memory**: Menyimpan fakta awal (20 jawaban) dan inisialisasi variabel
2. **Proses Inferensi**: Menerapkan aturan R1-R4 untuk mengakumulasi skor
3. **Evaluasi Aturan**: Menerapkan aturan R9-R13 untuk menentukan gaya dominan
4. **Kesimpulan**: Menghasilkan output final berupa hasil diagnosis

```mermaid
flowchart TD
    subgraph FC["FORWARD CHAINING (Data-Driven)"]
        direction TB

        subgraph WM["1. FAKTA AWAL (Working Memory)"]
            INIT["answers = [F1, F2, F3, ..., F20]<br/>scores = {V: 0, A: 0, R: 0, K: 0}"]
        end

        subgraph PI["2. PROSES INFERENSI"]
            LOOP["FOR EACH answer IN answers:"]
            R1{"answer == 'V'?"}
            R2{"answer == 'A'?"}
            R3{"answer == 'R'?"}
            R4{"answer == 'K'?"}
            SV["scores.V++"]
            SA["scores.A++"]
            SR["scores.R++"]
            SK["scores.K++"]

            LOOP --> R1
            R1 -->|Ya| SV
            R1 -->|Tidak| R2
            R2 -->|Ya| SA
            R2 -->|Tidak| R3
            R3 -->|Ya| SR
            R3 -->|Tidak| R4
            R4 -->|Ya| SK
        end

        subgraph EA["3. EVALUASI ATURAN"]
            MAXSCORE["maxScore = MAX(scores.V, scores.A, scores.R, scores.K)"]
            WINNERS["winners = gaya dengan skor == maxScore"]
            CHECK{"winners.length == 1?"}
            DOM_SINGLE["dominant = winners[0]"]
            DOM_MULTI["dominant = 'Multimodal'"]

            MAXSCORE --> WINNERS
            WINNERS --> CHECK
            CHECK -->|Ya| DOM_SINGLE
            CHECK -->|Tidak| DOM_MULTI
        end

        subgraph KS["4. KESIMPULAN (Goal)"]
            RESULT["return {<br/>  rawScores: scores,<br/>  percentages: {V%, A%, R%, K%},<br/>  dominant: dominant,<br/>  description: DESCRIPTIONS[dominant]<br/>}"]
        end

        WM --> PI
        PI --> EA
        EA --> KS
    end

    style FC fill:#f5f5f5,stroke:#333,stroke-width:2px
    style WM fill:#e3f2fd,stroke:#1976D2
    style PI fill:#fff3e0,stroke:#F57C00
    style EA fill:#e8f5e9,stroke:#388E3C
    style KS fill:#fce4ec,stroke:#C2185B
```

#### Tabel Penjelasan Proses Forward Chaining:

| Tahap | Nama             | Aturan | Deskripsi                                                  | Contoh                                                           |
| ----- | ---------------- | ------ | ---------------------------------------------------------- | ---------------------------------------------------------------- |
| 1     | Working Memory   | -      | Inisialisasi fakta awal (jawaban user) dan variabel skor   | `answers = ['V','A','R','K',...], scores = {V:0, A:0, R:0, K:0}` |
| 2     | Proses Inferensi | R1-R4  | Iterasi setiap jawaban dan akumulasi skor berdasarkan tipe | Jika jawaban = 'V', maka `scores.V++`                            |
| 3     | Evaluasi Aturan  | R9-R13 | Menentukan skor maksimum dan gaya dominan                  | Jika `scores = {V:8, A:7, R:3, K:2}`, maka dominant = 'V'        |
| 4     | Kesimpulan       | -      | Menghasilkan output berupa hasil inferensi lengkap         | `{dominant: 'V', percentages: {V:40%, A:35%, R:15%, K:10%}}`     |

#### Perbandingan Forward Chaining vs Backward Chaining:

| Aspek                       | Forward Chaining                  | Backward Chaining            |
| --------------------------- | --------------------------------- | ---------------------------- |
| Arah                        | Fakta → Kesimpulan                | Kesimpulan → Fakta           |
| Nama Lain                   | Data-Driven                       | Goal-Driven                  |
| Cocok untuk                 | Banyak input, sedikit output      | Sedikit input, banyak output |
| Contoh                      | Sistem VARK (20 input → 4 output) | Sistem Diagnosis Medis       |
| **Digunakan di sistem ini** | **Ya**                            | Tidak                        |

---

## 3. DAFTAR ATURAN (RULE SET)

### 3.1 Aturan Akumulasi Skor (R1 - R4)

```
RULE R1: Akumulasi Skor Visual
IF jawaban_user = 'V'
THEN Score_V = Score_V + 1

RULE R2: Akumulasi Skor Aural/Auditory
IF jawaban_user = 'A'
THEN Score_A = Score_A + 1

RULE R3: Akumulasi Skor Read/Write
IF jawaban_user = 'R'
THEN Score_R = Score_R + 1

RULE R4: Akumulasi Skor Kinesthetic
IF jawaban_user = 'K'
THEN Score_K = Score_K + 1
```

### 3.2 Aturan Perhitungan Persentase (R5 - R8)

```
RULE R5: Hitung Persentase Visual
IF total_pertanyaan > 0
THEN Pct_V = ROUND((Score_V / total_pertanyaan) * 100)

RULE R6: Hitung Persentase Aural/Auditory
IF total_pertanyaan > 0
THEN Pct_A = ROUND((Score_A / total_pertanyaan) * 100)

RULE R7: Hitung Persentase Read/Write
IF total_pertanyaan > 0
THEN Pct_R = ROUND((Score_R / total_pertanyaan) * 100)

RULE R8: Hitung Persentase Kinesthetic
IF total_pertanyaan > 0
THEN Pct_K = ROUND((Score_K / total_pertanyaan) * 100)
```

### 3.3 Aturan Penentuan Gaya Dominan (R9 - R13)

```
RULE R9: Gaya Belajar Visual Dominan
IF Score_V > Score_A AND Score_V > Score_R AND Score_V > Score_K
THEN dominant = 'V'
     gaya_belajar = 'Visual'
     description = "Anda adalah pembelajar Visual..."

RULE R10: Gaya Belajar Aural/Auditory Dominan
IF Score_A > Score_V AND Score_A > Score_R AND Score_A > Score_K
THEN dominant = 'A'
     gaya_belajar = 'Aural/Auditory'
     description = "Anda adalah pembelajar Aural/Auditory..."

RULE R11: Gaya Belajar Read/Write Dominan
IF Score_R > Score_V AND Score_R > Score_A AND Score_R > Score_K
THEN dominant = 'R'
     gaya_belajar = 'Read/Write'
     description = "Anda adalah pembelajar Read/Write..."

RULE R12: Gaya Belajar Kinesthetic Dominan
IF Score_K > Score_V AND Score_K > Score_A AND Score_K > Score_R
THEN dominant = 'K'
     gaya_belajar = 'Kinesthetic'
     description = "Anda adalah pembelajar Kinesthetic..."

RULE R13: Gaya Belajar Multimodal
IF (dua atau lebih gaya memiliki skor tertinggi yang sama)
THEN dominant = 'Multimodal'
     gaya_belajar = 'Multimodal'
     description = "Anda memiliki gaya belajar Multimodal..."
```

### 3.4 Aturan Rekomendasi Strategi Belajar (R14 - R18)

```
RULE R14: Rekomendasi untuk Visual
IF dominant = 'V'
THEN rekomendasi = [
       "Gunakan mind map dan diagram",
       "Pakai highlighter warna-warni",
       "Tonton video pembelajaran",
       "Buat catatan dengan gambar dan infografis",
       "Gunakan flashcard bergambar"
     ]

RULE R15: Rekomendasi untuk Aural/Auditory
IF dominant = 'A'
THEN rekomendasi = [
       "Dengarkan podcast edukatif",
       "Ikuti diskusi kelompok",
       "Rekam materi untuk didengar ulang",
       "Baca dengan suara keras",
       "Gunakan aplikasi text-to-speech"
     ]

RULE R16: Rekomendasi untuk Read/Write
IF dominant = 'R'
THEN rekomendasi = [
       "Buat catatan tertulis yang detail",
       "Baca buku dan artikel secara intensif",
       "Tulis ulang materi dengan kata-kata sendiri",
       "Buat daftar poin-poin penting",
       "Gunakan kamus dan glosarium"
     ]

RULE R17: Rekomendasi untuk Kinesthetic
IF dominant = 'K'
THEN rekomendasi = [
       "Buat proyek atau eksperimen",
       "Belajar sambil bergerak",
       "Gunakan simulasi dan role-play",
       "Ambil istirahat sering untuk bergerak",
       "Praktikkan langsung materi yang dipelajari"
     ]

RULE R18: Rekomendasi untuk Multimodal
IF dominant = 'Multimodal'
THEN rekomendasi = [
       "Kombinasikan berbagai metode belajar",
       "Sesuaikan metode dengan jenis materi",
       "Manfaatkan fleksibilitas gaya belajar",
       "Eksplorasi berbagai teknik pembelajaran",
       "Adaptasi metode sesuai situasi dan konteks"
     ]
```

### 3.5 Aturan Kategorisasi Pertanyaan (R19 - R38)

Setiap pertanyaan dalam kuis memiliki aturan pemetaan jawaban ke gaya belajar. Setiap pertanyaan memiliki 4 opsi jawaban yang masing-masing mewakili gaya belajar V, A, R, atau K:

```
RULE R19: Pertanyaan 1 - Mengoperasikan Peralatan Baru
IF user_memilih "Melihat diagram dan gambar pada buku panduan" THEN answer = 'V'
IF user_memilih "Mendengarkan penjelasan dari orang yang sudah tahu" THEN answer = 'A'
IF user_memilih "Membaca instruksi tertulis dan rincian langkah-langkahnya" THEN answer = 'R'
IF user_memilih "Langsung mencoba menggunakannya dan belajar sambil melakukan" THEN answer = 'K'

RULE R20: Pertanyaan 2 - Petunjuk Arah
IF user_memilih "Menggunakan peta atau GPS visual" THEN answer = 'V'
IF user_memilih "Bertanya pada orang dan mendengarkan petunjuknya" THEN answer = 'A'
IF user_memilih "Membaca daftar instruksi arah jalan (turn-by-turn list)" THEN answer = 'R'
IF user_memilih "Mengikuti naluri atau berjalan dulu berpedoman pada tanda jalan" THEN answer = 'K'

RULE R21: Pertanyaan 3 - Mengeja Kata Bahasa Asing
IF user_memilih "Membayangkan bagaimana tulisan kata tersebut" THEN answer = 'V'
IF user_memilih "Mengucapkan kata tersebut dalam hati atau bersuara" THEN answer = 'A'
IF user_memilih "Mencari kata tersebut di kamus atau menuliskannya untuk melihat ejaannya" THEN answer = 'R'
IF user_memilih "Menuliskan kata tersebut di kertas atau udara untuk merasakannya" THEN answer = 'K'

RULE R22: Pertanyaan 4 - Waktu Luang
IF user_memilih "Melihat-lihat media sosial, menonton film, atau membaca komik" THEN answer = 'V'
IF user_memilih "Mendengarkan musik, podcast, atau berbincang dengan teman" THEN answer = 'A'
IF user_memilih "Membaca buku, artikel, atau menulis jurnal/blog" THEN answer = 'R'
IF user_memilih "Berolahraga, jalan-jalan, atau membuat sesuatu dengan tangan" THEN answer = 'K'

RULE R23: Pertanyaan 5 - Berbelanja Pakaian
IF user_memilih "Bagaimana pakaian itu terlihat pada Anda (warna, model)" THEN answer = 'V'
IF user_memilih "Pendapat teman atau penjual tentang pakaian tersebut" THEN answer = 'A'
IF user_memilih "Deskripsi produk, merek, dan label harga/bahan" THEN answer = 'R'
IF user_memilih "Bagaimana rasanya bahan pakaian itu di kulit Anda (kenyamanan)" THEN answer = 'K'

RULE R24: Pertanyaan 6 - Memilih Menu Makanan
IF user_memilih "Melihat foto-foto makanan di buku menu" THEN answer = 'V'
IF user_memilih "Bertanya kepada pelayan apa menu yang direkomendasikan" THEN answer = 'A'
IF user_memilih "Membaca deskripsi menu dan komposisi bahannya dengan teliti" THEN answer = 'R'
IF user_memilih "Membayangkan rasa makanan atau memilih yang sudah familiar" THEN answer = 'K'

RULE R25: Pertanyaan 7 - Mempelajari Materi Ujian
IF user_memilih "Menggunakan diagram, grafik, atau stabilo warna-warni" THEN answer = 'V'
IF user_memilih "Membaca materi dengan suara keras atau mendiskusikannya" THEN answer = 'A'
IF user_memilih "Membaca ulang catatan berkali-kali dan merangkumnya" THEN answer = 'R'
IF user_memilih "Menulis ulang catatan atau mempraktikkan materi tersebut" THEN answer = 'K'

RULE R26: Pertanyaan 8 - Masalah Komputer
IF user_memilih "Mencari video tutorial atau artikel bergambar" THEN answer = 'V'
IF user_memilih "Menelepon layanan pelanggan atau teman yang ahli" THEN answer = 'A'
IF user_memilih "Membaca manual pengguna atau forum diskusi online" THEN answer = 'R'
IF user_memilih "Membongkar atau mengutak-atiknya sendiri" THEN answer = 'K'

RULE R27: Pertanyaan 9 - Bercerita Pengalaman Liburan
IF user_memilih "Pemandangan yang Anda lihat dan keindahan tempatnya" THEN answer = 'V'
IF user_memilih "Suara-suara, musik, atau percakapan yang terjadi" THEN answer = 'A'
IF user_memilih "Nama tempat, detail sejarah yang dibaca dari brosur" THEN answer = 'R'
IF user_memilih "Aktivitas yang Anda lakukan dan bagaimana perasaan Anda" THEN answer = 'K'

RULE R28: Pertanyaan 10 - Gaya Mengajar Guru/Dosen
IF user_memilih "Yang menggunakan banyak slide presentasi, gambar, dan video" THEN answer = 'V'
IF user_memilih "Yang pandai bercerita dan membuka sesi diskusi/tanya jawab" THEN answer = 'A'
IF user_memilih "Yang memberikan handout lengkap dan referensi buku teks" THEN answer = 'R'
IF user_memilih "Yang mengajak praktik, demonstrasi, atau studi lapangan" THEN answer = 'K'

RULE R29: Pertanyaan 11 - Mengekspresikan Emosi
IF user_memilih "Ekspresi wajah yang jelas (cemberut atau tersenyum lebar)" THEN answer = 'V'
IF user_memilih "Nada suara (berteriak, tertawa terbahak-bahak)" THEN answer = 'A'
IF user_memilih "Menulis pesan panjang, status media sosial, atau surat" THEN answer = 'R'
IF user_memilih "Bahasa tubuh (menghentakkan kaki, melompat, memeluk)" THEN answer = 'K'

RULE R30: Pertanyaan 12 - Menunggu Antrean
IF user_memilih "Memperhatikan orang-orang di sekitar atau melihat poster" THEN answer = 'V'
IF user_memilih "Berbicara dengan orang di sebelah atau mendengarkan lagu" THEN answer = 'A'
IF user_memilih "Membaca berita, e-book, atau chat di HP" THEN answer = 'R'
IF user_memilih "Memainkan kunci, mengetuk-ngetuk jari, atau berjalan mondar-mandir" THEN answer = 'K'

RULE R31: Pertanyaan 13 - Mendeteksi Kebohongan
IF user_memilih "Mereka menghindari kontak mata atau ekspresi wajahnya aneh" THEN answer = 'V'
IF user_memilih "Suara mereka berubah atau terdengar ragu-ragu" THEN answer = 'A'
IF user_memilih "Cerita mereka tidak konsisten atau kata-kata yang digunakan aneh" THEN answer = 'R'
IF user_memilih "Anda merasakan firasat atau ketidaknyamanan dari gerak-gerik mereka" THEN answer = 'K'

RULE R32: Pertanyaan 14 - Hadiah Perjalanan Wisata
IF user_memilih "Tempat dengan arsitektur indah atau pemandangan alam spektakuler" THEN answer = 'V'
IF user_memilih "Konser musik favorit atau tempat dengan dialek bahasa yang menarik" THEN answer = 'A'
IF user_memilih "Tempat yang memiliki banyak literatur, perpustakaan, atau sejarah tertulis" THEN answer = 'R'
IF user_memilih "Tempat wisata petualangan (hiking, diving, skiing)" THEN answer = 'K'

RULE R33: Pertanyaan 15 - Mengingat Nomor Telepon
IF user_memilih "Bentuk angka-angkanya atau pola di keypad" THEN answer = 'V'
IF user_memilih "Bunyi angka-angkanya saat diucapkan (iramanya)" THEN answer = 'A'
IF user_memilih "Membayangkan nomor tersebut tertulis di daftar kontak" THEN answer = 'R'
IF user_memilih "Gerakan jari Anda saat menekan tombol telepon" THEN answer = 'K'

RULE R34: Pertanyaan 16 - Mengingat Pesta
IF user_memilih "Wajah orang-orang yang hadir dan pakaian mereka" THEN answer = 'V'
IF user_memilih "Nama orang-orang dan topik pembicaraan" THEN answer = 'A'
IF user_memilih "Kartu nama yang Anda dapatkan atau detail undangan" THEN answer = 'R'
IF user_memilih "Apa yang Anda lakukan, makanan yang Anda makan, dan suasananya" THEN answer = 'K'

RULE R35: Pertanyaan 17 - Membeli Mobil Baru
IF user_memilih "Desain eksterior yang keren dan warna catnya" THEN answer = 'V'
IF user_memilih "Suara mesin yang halus atau sistem audio yang bagus" THEN answer = 'A'
IF user_memilih "Spesifikasi teknis dan fitur yang tertulis di brosur" THEN answer = 'R'
IF user_memilih "Kenyamanan kursi dan bagaimana rasanya saat dikendarai" THEN answer = 'K'

RULE R36: Pertanyaan 18 - Kenangan Masa Kecil
IF user_memilih "Gambaran tempat dan kejadian seperti foto" THEN answer = 'V'
IF user_memilih "Kata-kata yang diucapkan atau suara-suara tertentu" THEN answer = 'A'
IF user_memilih "Cerita yang pernah Anda tulis atau baca tentang masa itu" THEN answer = 'R'
IF user_memilih "Perasaan atau sensasi yang Anda alami saat itu" THEN answer = 'K'

RULE R37: Pertanyaan 19 - Menjelaskan Cara Kerja Mesin
IF user_memilih "Menggambarkannya di kertas atau menunjukkan diagram" THEN answer = 'V'
IF user_memilih "Menjelaskannya secara lisan dengan detail" THEN answer = 'A'
IF user_memilih "Menuliskan langkah-langkah kerjanya untuk mereka baca" THEN answer = 'R'
IF user_memilih "Mengajak teman tersebut melihat langsung mesinnya dan menunjuk bagian-bagiannya" THEN answer = 'K'

RULE R38: Pertanyaan 20 - Gangguan Konsentrasi Belajar
IF user_memilih "Gerakan visual di sekitar (orang lewat, cahaya berkedip)" THEN answer = 'V'
IF user_memilih "Suara bising (obrolan, musik keras, suara mesin)" THEN answer = 'A'
IF user_memilih "Teks yang berantakan atau tulisan yang tidak jelas" THEN answer = 'R'
IF user_memilih "Posisi duduk yang tidak nyaman atau suhu ruangan (terlalu panas/dingin)" THEN answer = 'K'
```

### 3.6 Ringkasan Aturan

| Kategori               | Kode Aturan | Jumlah | Deskripsi                  |
| ---------------------- | ----------- | ------ | -------------------------- |
| Akumulasi Skor         | R1 - R4     | 4      | Menghitung skor per gaya   |
| Perhitungan Persentase | R5 - R8     | 4      | Mengkonversi ke persentase |
| Penentuan Dominan      | R9 - R13    | 5      | Menentukan gaya dominan    |
| Rekomendasi            | R14 - R18   | 5      | Memberikan saran belajar   |
| Pemetaan Pertanyaan    | R19 - R38   | 20     | Memetakan jawaban ke gaya  |
| **TOTAL**              |             | **38** |                            |

### 3.7 Daftar Pertanyaan (Basis Pengetahuan)

Berikut adalah 20 pertanyaan yang digunakan dalam sistem pakar ini:

| No  | Pertanyaan                                                                    | Opsi Visual (V)                                                  | Opsi Aural (A)                                                     | Opsi Read/Write (R)                                                        | Opsi Kinesthetic (K)                                                            |
| --- | ----------------------------------------------------------------------------- | ---------------------------------------------------------------- | ------------------------------------------------------------------ | -------------------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| 1   | Ketika Anda mengoperasikan peralatan baru, Anda cenderung:                    | Melihat diagram dan gambar pada buku panduan                     | Mendengarkan penjelasan dari orang yang sudah tahu                 | Membaca instruksi tertulis dan rincian langkah-langkahnya                  | Langsung mencoba menggunakannya dan belajar sambil melakukan                    |
| 2   | Ketika Anda butuh petunjuk arah untuk pergi ke suatu tempat, Anda lebih suka: | Menggunakan peta atau GPS visual                                 | Bertanya pada orang dan mendengarkan petunjuknya                   | Membaca daftar instruksi arah jalan (turn-by-turn list)                    | Mengikuti naluri atau berjalan dulu berpedoman pada tanda jalan                 |
| 3   | Saat Anda mengeja sebuah kata dalam bahasa asing, apa yang Anda lakukan?      | Membayangkan bagaimana tulisan kata tersebut                     | Mengucapkan kata tersebut dalam hati atau bersuara                 | Mencari kata tersebut di kamus atau menuliskannya untuk melihat ejaannya   | Menuliskan kata tersebut di kertas atau udara untuk merasakannya                |
| 4   | Ketika Anda sedang tidak sibuk, Anda paling suka:                             | Melihat-lihat media sosial, menonton film, atau membaca komik    | Mendengarkan musik, podcast, atau berbincang dengan teman          | Membaca buku, artikel, atau menulis jurnal/blog                            | Berolahraga, jalan-jalan, atau membuat sesuatu dengan tangan                    |
| 5   | Saat berbelanja pakaian, keputusan Anda paling dipengaruhi oleh:              | Bagaimana pakaian itu terlihat pada Anda (warna, model)          | Pendapat teman atau penjual tentang pakaian tersebut               | Deskripsi produk, merek, dan label harga/bahan                             | Bagaimana rasanya bahan pakaian itu di kulit Anda (kenyamanan)                  |
| 6   | Ketika Anda memilih menu makanan di restoran baru, Anda akan:                 | Melihat foto-foto makanan di buku menu                           | Bertanya kepada pelayan apa menu yang direkom endasikan            | Membaca deskripsi menu dan komposisi bahannya dengan teliti                | Membayangkan rasa makanan atau memilih yang sudah familiar                      |
| 7   | Saat mempelajari materi baru untuk ujian, Anda lebih mudah hafal jika:        | Menggunakan diagram, grafik, atau stabilo warna-warni            | Membaca materi dengan suara keras atau mendiskusikannya            | Membaca ulang catatan berkali-kali dan merangkumnya                        | Menulis ulang catatan atau mempraktikkan materi tersebut                        |
| 8   | Jika Anda memiliki masalah dengan komputer Anda, Anda akan:                   | Mencari video tutorial atau artikel bergambar                    | Menelepon layanan pelanggan atau teman yang ahli                   | Membaca manual pengguna atau forum diskusi online                          | Membongkar atau mengutak-atiknya sendiri                                        |
| 9   | Ketika Anda bercerita tentang pengalaman liburan, Anda cenderung menekankan:  | Pemandangan yang Anda lihat dan keindahan tempatnya              | Suara-suara, musik, atau percakapan yang terjadi                   | Nama tempat, detail sejarah yang dibaca dari brosur                        | Aktivitas yang Anda lakukan dan bagaimana perasaan Anda                         |
| 10  | Gaya mengajar guru/dosen seperti apa yang paling Anda sukai?                  | Yang menggunakan banyak slide presentasi, gambar, dan video      | Yang pandai bercerita dan membuka sesi diskusi/tanya jawab         | Yang memberikan handout lengkap dan referensi buku teks                    | Yang mengajak praktik, demonstrasi, atau studi lapangan                         |
| 11  | Ketika Anda sedang marah atau senang, Anda mengekspresikannya dengan:         | Ekspresi wajah yang jelas (cemberut atau tersenyum lebar)        | Nada suara (berteriak, tertawa terbahak-bahak)                     | Menulis pesan panjang, status media sosial, atau surat                     | Bahasa tubuh (menghentakkan kaki, melompat, memeluk)                            |
| 12  | Saat Anda harus menunggu antrean panjang, apa yang Anda lakukan?              | Memperhatikan orang-orang di sekitar atau melihat poster         | Berbicara dengan orang di sebelah atau mendengarkan lagu           | Membaca berita, e-book, atau chat di HP                                    | Memainkan kunci, mengetuk-ngetuk jari, atau berjalan mondar-mandir              |
| 13  | Bagaimana cara Anda mengetahui bahwa seseorang berbohong?                     | Mereka menghindari kontak mata atau ekspresi wajahnya aneh       | Suara mereka berubah atau terdengar ragu-ragu                      | Cerita mereka tidak konsisten atau kata-kata yang digunakan aneh           | Anda merasakan firasat atau ketidaknyamanan dari gerak-gerik mereka             |
| 14  | Jika Anda memenangkan hadiah perjalanan wisata, Anda akan memilih:            | Tempat dengan arsitektur indah atau pemandangan alam spektakuler | Konser musik favorit atau tempat dengan dialek bahasa yang menarik | Tempat yang memiliki banyak literatur, perpustakaan, atau sejarah tertulis | Tempat wisata petualangan (hiking, diving, skiing)                              |
| 15  | Ketika mengingat nomor telepon seseorang, Anda mengingatnya berdasarkan:      | Bentuk angka-angkanya atau pola di keypad                        | Bunyi angka-angkanya saat diucapkan (iramanya)                     | Membayangkan nomor tersebut tertulis di daftar kontak                      | Gerakan jari Anda saat menekan tombol telepon                                   |
| 16  | Dalam sebuah pesta, apa yang paling mungkin Anda ingat keesokan harinya?      | Wajah orang-orang yang hadir dan pakaian mereka                  | Nama orang-orang dan topik pembicaraan                             | Kartu nama yang Anda dapatkan atau detail undangan                         | Apa yang Anda lakukan, makanan yang Anda makan, dan suasananya                  |
| 17  | Ketika Anda membeli mobil baru, faktor "wow" bagi Anda adalah:                | Desain eksterior yang keren dan warna catnya                     | Suara mesin yang halus atau sistem audio yang bagus                | Spesifikasi teknis dan fitur yang tertulis di brosur                       | Kenyamanan kursi dan bagaimana rasanya saat dikendarai                          |
| 18  | Saat mencoba mengingat kembali kenangan masa kecil, Anda teringat:            | Gambaran tempat dan kejadian seperti foto                        | Kata-kata yang diucapkan atau suara-suara tertentu                 | Cerita yang pernah Anda tulis atau baca tentang masa itu                   | Perasaan atau sensasi yang Anda alami saat itu                                  |
| 19  | Jika Anda harus menjelaskan cara kerja sebuah mesin kepada teman, Anda akan:  | Menggambarkannya di kertas atau menunjukkan diagram              | Menjelaskannya secara lisan dengan detail                          | Menuliskan langkah-langkah kerjanya untuk mereka baca                      | Mengajak teman tersebut melihat langsung mesinnya dan menunjuk bagian-bagiannya |
| 20  | Apa yang paling mengganggu konsentrasi belajar Anda?                          | Gerakan visual di sekitar (orang lewat, cahaya berkedip)         | Suara bising (obrolan, musik keras, suara mesin)                   | Teks yang berantakan atau tulisan yang tidak jelas                         | Posisi duduk yang tidak nyaman atau suhu ruangan (terlalu panas/dingin)         |

### 3.8 Cuplikan Kode Mesin Inferensi

Berikut adalah implementasi mesin inferensi Forward Chaining dalam TypeScript:

**File: `src/lib/inference.ts`**

```typescript
import type { AnswerType, InferenceResult } from "./types";

// BASIS PENGETAHUAN - Deskripsi untuk setiap gaya belajar
const DESCRIPTIONS = {
  V: "Anda adalah pembelajar Visual. Anda memahami informasi lebih baik melalui gambar, diagram, grafik, dan peta. Tips: Gunakan mind map, highlighter warna-warni, video pembelajaran, dan infografis.",
  A: "Anda adalah pembelajar Aural/Auditory. Anda lebih mudah menyerap informasi melalui pendengaran dan diskusi. Tips: Dengarkan podcast, ikuti diskusi kelompok, dan rekam materi untuk didengar ulang.",
  R: "Anda adalah pembelajar Read/Write. Anda belajar paling efektif melalui membaca teks dan menulis catatan. Tips: Buat catatan tertulis, baca buku dan artikel, buat daftar poin-poin penting, dan tulis ulang materi dengan kata-kata sendiri.",
  K: "Anda adalah pembelajar Kinesthetic. Anda belajar paling efektif melalui praktik langsung dan aktivitas fisik. Tips: Buat proyek, lakukan eksperimen, gunakan simulasi, dan jangan duduk diam saat belajar.",
  Multimodal:
    "Anda memiliki gaya belajar Multimodal (Campuran). Anda fleksibel menggunakan berbagai metode belajar. Tips: Kombinasikan berbagai metode sesuai topik yang dipelajari.",
};

/**
 * FUNGSI MESIN INFERENSI - Forward Chaining
 * @param answers Array string yang berisi 'V', 'A', 'R', atau 'K' sesuai urutan jawaban user
 */
export function calculateLearningStyle(answers: AnswerType[]): InferenceResult {
  // ============================================
  // LANGKAH 1: INISIALISASI (Working Memory)
  // ============================================
  const scores = { V: 0, A: 0, R: 0, K: 0 };
  const totalQuestions = answers.length;

  // ============================================
  // LANGKAH 2: FORWARD CHAINING - Iterasi Fakta
  // Menerapkan aturan R1, R2, R3, R4 untuk setiap jawaban
  // ============================================
  answers.forEach((ans) => {
    if (scores[ans] !== undefined) {
      scores[ans]++; // Akumulasi skor berdasarkan tipe jawaban
    }
  });

  // ============================================
  // LANGKAH 3: HITUNG PERSENTASE
  // Menerapkan aturan R5, R6, R7, R8
  // ============================================
  const percentages = {
    V: totalQuestions > 0 ? Math.round((scores.V / totalQuestions) * 100) : 0,
    A: totalQuestions > 0 ? Math.round((scores.A / totalQuestions) * 100) : 0,
    R: totalQuestions > 0 ? Math.round((scores.R / totalQuestions) * 100) : 0,
    K: totalQuestions > 0 ? Math.round((scores.K / totalQuestions) * 100) : 0,
  };

  // ============================================
  // LANGKAH 4: TENTUKAN GAYA DOMINAN
  // Menerapkan aturan R9, R10, R11, R12, R13
  // ============================================
  const maxScore = Math.max(scores.V, scores.A, scores.R, scores.K);

  // Mencari siapa saja yang memiliki skor tertinggi (bisa lebih dari 1 jika seri)
  const winners = (Object.keys(scores) as AnswerType[]).filter(
    (type) => scores[type] === maxScore
  );

  let dominantResult = "";
  let desc = "";

  if (winners.length === 1) {
    // Single Dominant - Aturan R9, R10, R11, atau R12
    dominantResult = winners[0];
    desc = DESCRIPTIONS[dominantResult as keyof typeof DESCRIPTIONS];
  } else {
    // Tie / Multimodal - Aturan R13
    dominantResult = "Multimodal";
    desc = DESCRIPTIONS.Multimodal;
  }

  // ============================================
  // LANGKAH 5: RETURN HASIL INFERENSI
  // ============================================
  return {
    rawScores: scores,
    percentages: percentages,
    dominant: dominantResult,
    description: desc,
  };
}

// Fungsi helper untuk mendapatkan label gaya belajar
export function getLearningStyleLabel(type: string): string {
  const labels: Record<string, string> = {
    V: "Visual",
    A: "Aural/Auditory",
    R: "Read/Write",
    K: "Kinesthetic",
    Multimodal: "Multimodal",
  };
  return labels[type] || type;
}

// Fungsi helper untuk mendapatkan warna visualisasi
export function getLearningStyleColor(type: string): string {
  const colors: Record<string, string> = {
    V: "hsl(220, 70%, 50%)", // Blue untuk Visual
    A: "hsl(280, 65%, 60%)", // Purple untuk Aural/Auditory
    R: "hsl(35, 80%, 50%)", // Orange untuk Read/Write
    K: "hsl(160, 60%, 45%)", // Green untuk Kinesthetic
  };
  return colors[type] || "hsl(0, 0%, 50%)";
}
```

**File: `src/lib/types.ts`**

```typescript
// Tipe untuk opsi pertanyaan
export interface QuestionOption {
  label: string; // Teks opsi jawaban
  type: "V" | "A" | "R" | "K"; // Tipe gaya belajar (VARK)
}

// Tipe untuk pertanyaan
export interface Question {
  id: number;
  text: string; // Teks pertanyaan
  options: QuestionOption[];
  created_at: string;
}

// Tipe untuk jawaban user
export type AnswerType = "V" | "A" | "R" | "K";

// Tipe untuk hasil inferensi
export interface InferenceResult {
  rawScores: { V: number; A: number; R: number; K: number }; // Skor mentah
  percentages: { V: number; A: number; R: number; K: number }; // Persentase
  dominant: string; // Gaya dominan
  description: string; // Deskripsi hasil
}

// Tipe untuk hasil yang disimpan di database
export interface Result {
  id?: number;
  user_name: string;
  score_visual: number;
  score_auditory: number;
  score_readwrite: number;
  score_kinesthetic: number;
  dominant_style: string;
  created_at?: string;
}
```

---

## 4. DOKUMENTASI PENGUJIAN

### 4.1 Metode Pengujian

Pengujian dilakukan menggunakan metode **Black Box Testing** untuk memvalidasi fungsionalitas sistem tanpa melihat kode internal.

### 4.2 Skenario Pengujian

#### Test Case 1: Pengguna dengan Dominan Visual

| ID                  | TC-001                                                                 |
| ------------------- | ---------------------------------------------------------------------- |
| **Deskripsi**       | Menguji sistem dengan pengguna yang memiliki preferensi Visual dominan |
| **Pre-condition**   | Aplikasi berjalan dan pengguna sudah memasukkan nama                   |
| **Input**           | 20 jawaban dengan 10 jawaban V, 5 jawaban A, 3 jawaban R, 2 jawaban K  |
| **Expected Output** | Gaya belajar: Visual, Persentase V: 50%, A: 25%, R: 15%, K: 10%        |
| **Actual Output**   | Gaya belajar: Visual, Persentase V: 50%, A: 25%, R: 15%, K: 10%        |
| **Status**          | **PASS**                                                               |

#### Test Case 2: Pengguna dengan Dominan Aural/Auditory

| ID                  | TC-002                                                                         |
| ------------------- | ------------------------------------------------------------------------------ |
| **Deskripsi**       | Menguji sistem dengan pengguna yang memiliki preferensi Aural/Auditory dominan |
| **Pre-condition**   | Aplikasi berjalan dan pengguna sudah memasukkan nama                           |
| **Input**           | 20 jawaban dengan 3 jawaban V, 12 jawaban A, 3 jawaban R, 2 jawaban K          |
| **Expected Output** | Gaya belajar: Aural/Auditory, Persentase V: 15%, A: 60%, R: 15%, K: 10%        |
| **Actual Output**   | Gaya belajar: Aural/Auditory, Persentase V: 15%, A: 60%, R: 15%, K: 10%        |
| **Status**          | **PASS**                                                                       |

#### Test Case 3: Pengguna dengan Dominan Read/Write

| ID                  | TC-003                                                                     |
| ------------------- | -------------------------------------------------------------------------- |
| **Deskripsi**       | Menguji sistem dengan pengguna yang memiliki preferensi Read/Write dominan |
| **Pre-condition**   | Aplikasi berjalan dan pengguna sudah memasukkan nama                       |
| **Input**           | 20 jawaban dengan 3 jawaban V, 4 jawaban A, 11 jawaban R, 2 jawaban K      |
| **Expected Output** | Gaya belajar: Read/Write, Persentase V: 15%, A: 20%, R: 55%, K: 10%        |
| **Actual Output**   | Gaya belajar: Read/Write, Persentase V: 15%, A: 20%, R: 55%, K: 10%        |
| **Status**          | **PASS**                                                                   |

#### Test Case 4: Pengguna dengan Dominan Kinesthetic

| ID                  | TC-004                                                                      |
| ------------------- | --------------------------------------------------------------------------- |
| **Deskripsi**       | Menguji sistem dengan pengguna yang memiliki preferensi Kinesthetic dominan |
| **Pre-condition**   | Aplikasi berjalan dan pengguna sudah memasukkan nama                        |
| **Input**           | 20 jawaban dengan 2 jawaban V, 3 jawaban A, 3 jawaban R, 12 jawaban K       |
| **Expected Output** | Gaya belajar: Kinesthetic, Persentase V: 10%, A: 15%, R: 15%, K: 60%        |
| **Actual Output**   | Gaya belajar: Kinesthetic, Persentase V: 10%, A: 15%, R: 15%, K: 60%        |
| **Status**          | **PASS**                                                                    |

#### Test Case 5: Pengguna Multimodal (Dua Skor Sama)

| ID                  | TC-005                                                               |
| ------------------- | -------------------------------------------------------------------- |
| **Deskripsi**       | Menguji sistem ketika dua gaya memiliki skor tertinggi yang sama     |
| **Pre-condition**   | Aplikasi berjalan dan pengguna sudah memasukkan nama                 |
| **Input**           | 20 jawaban dengan 7 jawaban V, 7 jawaban A, 4 jawaban R, 2 jawaban K |
| **Expected Output** | Gaya belajar: Multimodal, Persentase V: 35%, A: 35%, R: 20%, K: 10%  |
| **Actual Output**   | Gaya belajar: Multimodal, Persentase V: 35%, A: 35%, R: 20%, K: 10%  |
| **Status**          | **PASS**                                                             |

### 4.3 Pengujian Validasi Input

#### Test Case 6: Nama Kosong

| ID                  | TC-006                                   |
| ------------------- | ---------------------------------------- |
| **Deskripsi**       | Menguji validasi ketika nama tidak diisi |
| **Pre-condition**   | Aplikasi pada halaman utama              |
| **Input**           | Nama: "" (kosong)                        |
| **Expected Output** | Tombol "Mulai Quiz" disabled             |
| **Actual Output**   | Tombol "Mulai Quiz" disabled             |
| **Status**          | **PASS**                                 |

#### Test Case 7: Akses Quiz Tanpa Nama

| ID                  | TC-007                                            |
| ------------------- | ------------------------------------------------- |
| **Deskripsi**       | Menguji akses langsung ke halaman quiz tanpa nama |
| **Pre-condition**   | localStorage kosong                               |
| **Input**           | Akses URL /quiz secara langsung                   |
| **Expected Output** | Redirect ke halaman utama                         |
| **Actual Output**   | Redirect ke halaman utama                         |
| **Status**          | **PASS**                                          |

### 4.4 Pengujian Fungsionalitas

#### Test Case 8: Navigasi Pertanyaan

| ID                  | TC-008                                                    |
| ------------------- | --------------------------------------------------------- |
| **Deskripsi**       | Menguji navigasi antar pertanyaan                         |
| **Pre-condition**   | Pengguna berada di halaman quiz                           |
| **Input**           | Klik salah satu opsi jawaban                              |
| **Expected Output** | Progress bar terupdate, pertanyaan berikutnya ditampilkan |
| **Actual Output**   | Progress bar terupdate, pertanyaan berikutnya ditampilkan |
| **Status**          | **PASS**                                                  |

#### Test Case 9: Simpan Hasil ke Database

| ID                  | TC-009                                                      |
| ------------------- | ----------------------------------------------------------- |
| **Deskripsi**       | Menguji penyimpanan hasil ke Supabase                       |
| **Pre-condition**   | Koneksi database aktif                                      |
| **Input**           | Selesaikan quiz dengan 20 jawaban                           |
| **Expected Output** | Data tersimpan di tabel results dengan ID unik              |
| **Actual Output**   | Data tersimpan dengan ID yang dapat digunakan untuk sharing |
| **Status**          | **PASS**                                                    |

#### Test Case 10: Fitur Share Hasil

| ID                  | TC-010                                |
| ------------------- | ------------------------------------- |
| **Deskripsi**       | Menguji fitur berbagi hasil           |
| **Pre-condition**   | Hasil quiz tersimpan dengan ID        |
| **Input**           | Klik tombol "Bagikan Hasil"           |
| **Expected Output** | URL shareable disalin ke clipboard    |
| **Actual Output**   | URL /shared/{id} disalin ke clipboard |
| **Status**          | **PASS**                              |

### 4.5 Ringkasan Hasil Pengujian

| Status    | Jumlah Test Case | Persentase |
| --------- | ---------------- | ---------- |
| PASS      | 10               | 100%       |
| FAIL      | 0                | 0%         |
| **TOTAL** | **10**           | **100%**   |

### 4.6 Akurasi Sistem

Berdasarkan pengujian dengan 10 skenario berbeda, sistem menunjukkan:

- **Akurasi Perhitungan:** 100% (semua perhitungan skor dan persentase benar)
- **Akurasi Klasifikasi:** 100% (semua penentuan gaya dominan sesuai aturan)
- **Reliabilitas:** Tinggi (hasil konsisten untuk input yang sama)

---

## LAMPIRAN

### A. Teknologi yang Digunakan

| Komponen           | Teknologi             |
| ------------------ | --------------------- |
| Frontend Framework | React 19 + TypeScript |
| Build Tool         | Vite 7.2              |
| Routing            | TanStack React Router |
| Styling            | Tailwind CSS 4.1      |
| UI Components      | Shadcn/UI + Radix     |
| Database           | Supabase (PostgreSQL) |
| AI Integration     | Google Gemini API     |
| Icons              | Lucide React          |

### B. Struktur Database

**Tabel: questions**

```sql
CREATE TABLE questions (
  id BIGSERIAL PRIMARY KEY,
  text TEXT NOT NULL,
  options JSONB NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);
```

**Tabel: results**

```sql
CREATE TABLE results (\n  id BIGSERIAL PRIMARY KEY,
  user_name TEXT NOT NULL,
  score_visual INTEGER NOT NULL,
  score_auditory INTEGER NOT NULL,
  score_readwrite INTEGER NOT NULL,
  score_kinesthetic INTEGER NOT NULL,
  dominant_style TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### C. SQL Seed Data untuk Pertanyaan (VARK)

Berikut adalah contoh data seed untuk 5 pertanyaan pertama dengan model VARK (lengkapnya ada 20 pertanyaan di file `seed_vark.sql`):

```sql
-- Seeding Data for VARK Learning Style Expert System
INSERT INTO questions (text, options)
VALUES
  (
    'Ketika Anda mengoperasikan peralatan baru, Anda cenderung:',
    '[
      {"label": "Melihat diagram dan gambar pada buku panduan", "type": "V"},
      {"label": "Mendengarkan penjelasan dari orang yang sudah tahu", "type": "A"},
      {"label": "Membaca instruksi tertulis dan rincian langkah-langkahnya", "type": "R"},
      {"label": "Langsung mencoba menggunakannya dan belajar sambil melakukan", "type": "K"}
    ]'
  ),
  (
    'Ketika Anda butuh petunjuk arah untuk pergi ke suatu tempat, Anda lebih suka:',
    '[
      {"label": "Menggunakan peta atau GPS visual", "type": "V"},
      {"label": "Bertanya pada orang dan mendengarkan petunjuknya", "type": "A"},
      {"label": "Membaca daftar instruksi arah jalan (turn-by-turn list)", "type": "R"},
      {"label": "Mengikuti naluri atau berjalan dulu berpedoman pada tanda jalan", "type": "K"}
    ]'
  ),
  (
    'Saat Anda mengeja sebuah kata dalam bahasa asing, apa yang Anda lakukan?',
    '[
      {"label": "Membayangkan bagaimana tulisan kata  tersebut", "type": "V"},
      {"label": "Mengucapkan kata tersebut dalam hati atau bersuara", "type": "A"},
      {"label": "Mencari kata tersebut di kamus atau menuliskannya untuk melihat ejaannya", "type": "R"},
      {"label": "Menuliskan kata tersebut di kertas atau udara untuk merasakannya", "type": "K"}
    ]'
  ),
  (
    'Ketika Anda sedang tidak sibuk, Anda paling suka:',
    '[
      {"label": "Melihat-lihat media sosial, menonton film, atau membaca komik", "type": "V"},
      {"label": "Mendengarkan musik, podcast, atau berbincang dengan teman", "type": "A"},
      {"label": "Membaca buku, artikel, atau menulis jurnal/blog", "type": "R"},
      {"label": "Berolahraga, jalan-jalan, atau membuat sesuatu dengan tangan", "type": "K"}
    ]'
  ),
  (
    'Saat berbelanja pakaian, keputusan Anda paling dipengaruhi oleh:',
    '[
      {"label": "Bagaimana pakaian itu terlihat pada Anda (warna, model)", "type": "V"},
      {"label": "Pendapat teman atau penjual tentang pakaian tersebut", "type": "A"},
      {"label": "Deskripsi produk, merek, dan label harga/bahan", "type": "R"},
      {"label": "Bagaimana rasanya bahan pakaian itu di kulit Anda (kenyamanan)", "type": "K"}
    ]'
  );

-- ... (15 pertanyaan lainnya tersedia di file seed_vark.sql)
```

> **Catatan:** File `seed_vark.sql` berisi semua 20 pertanyaan lengkap dengan 4 opsi VARK untuk setiap pertanyaan.

### D. Screenshot Aplikasi

_(Tambahkan screenshot halaman utama, quiz, dan hasil)_

---

## REFERENSI

1. Fleming, N. D., & Mills, C. (1992). Not Another Inventory, Rather a Catalyst for Reflection. _To Improve the Academy_, 11, 137-155.
2. VARK Learn. (2024). The VARK Modalities. https://vark-learn.com/introduction-to-vark/the-vark-modalities/
3. Turban, E., Aronson, J. E., & Liang, T. P. (2005). _Decision Support Systems and Intelligent Systems_. Pearson Education.

---

**Dokumen ini dibuat sebagai bagian dari Ujian Tengah Semester Sistem Pakar**
**Primakara University - 2025**
