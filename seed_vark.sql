-- Seeding Data for VARK Learning Style Expert System
-- Based on standard VARK assessment models (Neil Fleming)
-- Includes 4 categories:
-- Visual (Blue)
-- Aural/Auditory (Purple)
-- Read/Write (Orange)
-- Kinesthetic (Green)

-- First, clean up existing questions (optional, be careful in production)
-- TRUNCATE TABLE questions RESTART IDENTITY CASCADE;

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
      {"label": "Membayangkan bagaimana tulisan kata tersebut", "type": "V"},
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
  ),
  (
    'Ketika Anda memilih menu makanan di restoran baru, Anda akan:',
    '[
      {"label": "Melihat foto-foto makanan di buku menu", "type": "V"},
      {"label": "Bertanya kepada pelayan apa menu yang direkomendasikan", "type": "A"},
      {"label": "Membaca deskripsi menu dan komposisi bahannya dengan teliti", "type": "R"},
      {"label": "Membayangkan rasa makanan atau memilih yang sudah familiar", "type": "K"}
    ]'
  ),
  (
    'Saat mempelajari materi baru untuk ujian, Anda lebih mudah hafal jika:',
    '[
      {"label": "Menggunakan diagram, grafik, atau stabilo warna-warni", "type": "V"},
      {"label": "Membaca materi dengan suara keras atau mendiskusikannya", "type": "A"},
      {"label": "Membaca ulang catatan berkali-kali dan merangkumnya", "type": "R"},
      {"label": "Menulis ulang catatan atau mempraktikkan materi tersebut", "type": "K"}
    ]'
  ),
  (
    'Jika Anda memiliki masalah dengan komputer Anda, Anda akan:',
    '[
      {"label": "Mencari video tutorial atau artikel bergambar", "type": "V"},
      {"label": "Menelepon layanan pelanggan atau teman yang ahli", "type": "A"},
      {"label": "Membaca manual pengguna atau forum diskusi online", "type": "R"},
      {"label": "Membongkar atau mengutak-atiknya sendiri", "type": "K"}
    ]'
  ),
  (
    'Ketika Anda bercerita tentang pengalaman liburan, Anda cenderung menekankan:',
    '[
      {"label": "Pemandangan yang Anda lihat dan keindahan tempatnya", "type": "V"},
      {"label": "Suara-suara, musik, atau percakapan yang terjadi", "type": "A"},
      {"label": "Nama tempat, detail sejarah yang dibaca dari brosur", "type": "R"},
      {"label": "Aktivitas yang Anda lakukan dan bagaimana perasaan Anda", "type": "K"}
    ]'
  ),
  (
    'Gaya mengajar guru/dosen seperti apa yang paling Anda sukai?',
    '[
      {"label": "Yang menggunakan banyak slide presentasi, gambar, dan video", "type": "V"},
      {"label": "Yang pandai bercerita dan membuka sesi diskusi/tanya jawab", "type": "A"},
      {"label": "Yang memberikan handout lengkap dan referensi buku teks", "type": "R"},
      {"label": "Yang mengajak praktik, demonstrasi, atau studi lapangan", "type": "K"}
    ]'
  ),
  (
    'Ketika Anda sedang marah atau senang, Anda mengekspresikannya dengan:',
    '[
      {"label": "Ekspresi wajah yang jelas (cemberut atau tersenyum lebar)", "type": "V"},
      {"label": "Nada suara (berteriak, tertawa terbahak-bahak)", "type": "A"},
      {"label": "Menulis pesan panjang, status media sosial, atau surat", "type": "R"},
      {"label": "Bahasa tubuh (menghentakkan kaki, melompat, memeluk)", "type": "K"}
    ]'
  ),
  (
    'Saat Anda harus menunggu antrean panjang, apa yang Anda lakukan?',
    '[
      {"label": "Memperhatikan orang-orang di sekitar atau melihat poster", "type": "V"},
      {"label": "Berbicara dengan orang di sebelah atau mendengarkan lagu", "type": "A"},
      {"label": "Membaca berita, e-book, atau chat di HP", "type": "R"},
      {"label": "Memainkan kunci, mengetuk-ngetuk jari, atau berjalan mondar-mandir", "type": "K"}
    ]'
  ),
  (
    'Bagaimana cara Anda mengetahui bahwa seseorang berbohong?',
    '[
      {"label": "Mereka menghindari kontak mata atau ekspresi wajahnya aneh", "type": "V"},
      {"label": "Suara mereka berubah atau terdengar ragu-ragu", "type": "A"},
      {"label": "Cerita mereka tidak konsisten atau kata-kata yang digunakan aneh", "type": "R"},
      {"label": "Anda merasakan firasat atau ketidaknyamanan dari gerak-gerik mereka", "type": "K"}
    ]'
  ),
  (
    'Jika Anda memenangkan hadiah perjalanan wisata, Anda akan memilih:',
    '[
      {"label": "Tempat dengan arsitektur indah atau pemandangan alam spektakuler", "type": "V"},
      {"label": "Konser musik favorit atau tempat dengan dialek bahasa yang menarik", "type": "A"},
      {"label": "Tempat yang memiliki banyak literatur, perpustakaan, atau sejarah tertulis", "type": "R"},
      {"label": "Tempat wisata petualangan (hiking, diving, skiing)", "type": "K"}
    ]'
  ),
  (
    'Ketika mengingat nomor telepon seseorang, Anda mengingatnya berdasarkan:',
    '[
      {"label": "Bentuk angka-angkanya atau pola di keypad", "type": "V"},
      {"label": "Bunyi angka-angkanya saat diucapkan (iramanya)", "type": "A"},
      {"label": "Membayangkan nomor tersebut tertulis di daftar kontak", "type": "R"},
      {"label": "Gerakan jari Anda saat menekan tombol telepon", "type": "K"}
    ]'
  ),
  (
    'Dalam sebuah pesta, apa yang paling mungkin Anda ingat keesokan harinya?',
    '[
      {"label": "Wajah orang-orang yang hadir dan pakaian mereka", "type": "V"},
      {"label": "Nama orang-orang dan topik pembicaraan", "type": "A"},
      {"label": "Kartu nama yang Anda dapatkan atau detail undangan", "type": "R"},
      {"label": "Apa yang Anda lakukan, makanan yang Anda makan, dan suasananya", "type": "K"}
    ]'
  ),
  (
    'Ketika Anda membeli mobil baru, faktor "wow" bagi Anda adalah:',
    '[
      {"label": "Desain eksterior yang keren dan warna catnya", "type": "V"},
      {"label": "Suara mesin yang halus atau sistem audio yang bagus", "type": "A"},
      {"label": "Spesifikasi teknis dan fitur yang tertulis di brosur", "type": "R"},
      {"label": "Kenyamanan kursi dan bagaimana rasanya saat dikendarai", "type": "K"}
    ]'
  ),
  (
    'Saat mencoba mengingat kembali kenangan masa kecil, Anda teringat:',
    '[
      {"label": "Gambaran tempat dan kejadian seperti foto", "type": "V"},
      {"label": "Kata-kata yang diucapkan atau suara-suara tertentu", "type": "A"},
      {"label": "Cerita yang pernah Anda tulis atau baca tentang masa itu", "type": "R"},
      {"label": "Perasaan atau sensasi yang Anda alami saat itu", "type": "K"}
    ]'
  ),
  (
    'Jika Anda harus menjelaskan cara kerja sebuah mesin kepada teman, Anda akan:',
    '[
      {"label": "Menggambarkannya di kertas atau menunjukkan diagram", "type": "V"},
      {"label": "Menjelaskannya secara lisan dengan detail", "type": "A"},
      {"label": "Menuliskan langkah-langkah kerjanya untuk mereka baca", "type": "R"},
      {"label": "Mengajak teman tersebut melihat langsung mesinnya dan menunjuk bagian-bagiannya", "type": "K"}
    ]'
  ),
  (
    'Apa yang paling mengganggu konsentrasi belajar Anda?',
    '[
      {"label": "Gerakan visual di sekitar (orang lewat, cahaya berkedip)", "type": "V"},
      {"label": "Suara bising (obrolan, musik keras, suara mesin)", "type": "A"},
      {"label": "Teks yang berantakan atau tulisan yang tidak jelas", "type": "R"},
      {"label": "Posisi duduk yang tidak nyaman atau suhu ruangan (terlalu panas/dingin)", "type": "K"}
    ]'
  );
