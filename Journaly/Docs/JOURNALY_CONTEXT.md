# Journaly — Research Context

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md` sampai selesai sebelum dokumen ini.

Catatan kerja proyek Journaly pada tahap riset/ideation. Project dan struktur folder awal sudah ada, tetapi belum boleh dianggap sebagai bukti bahwa fitur produk telah diimplementasikan.

## Pemetaan fitur berdasarkan warna

Warna pada peta ideasi mewakili satu konsep fitur. Nama di bawah ini masih berupa working name dan dapat berubah.

- **Kuning — Journal / jurnal utama**
  - Metode: free writing, expressive writing, reflective journaling, gratitude journal, mood journaling.
  - Teknik: brain dump, 5-minute journal, one-line-a-day.
  - Konsep: jurnal biasa sebagai fitur inti; mood dapat diberi label emosi secara opsional; timer lima menit bersifat opsional; one-line-a-day membatasi entri menjadi satu kalimat.
  - LLM belum digunakan pada tahap awal fitur ini.

- **Hijau — Goal & Progress** *(working name)*
  - Metode: bullet journal, goal journaling.
  - Teknik: before–during–after.

- **Putih — Guided Reflection** *(working name)*
  - Metode: guided/prompt journaling.
  - Teknik: prompt journaling, pattern review.
  - Kandidat area penggunaan LLM di masa depan untuk prompt/refleksi yang dipersonalisasi.

- **Oranye — Self-Compassion / Future Self** *(working name)*
  - Metode: self-compassion journaling, future-self journaling.
  - Teknik: future-self letter, self-compassion writing.

- **Merah — Memory Capsule** *(working name)*
  - Metode: visual/art journaling, memory/travel journaling.
  - Teknik: photo/audio journaling.

- **Ungu — Closure Letter** *(working name)*
  - Teknik: unsent letter.
  - Use case: kehilangan, perpisahan, atau closure; sebelumnya ditulis “for someone you cannot meet again”.

- **Hitam — Ideation / Thought Unpack** *(belum final)*
  - Teknik: thought record.
  - Pemetaan “thought record → For Ideation” masih perlu ditinjau; thought record mungkin lebih cocok untuk memahami emosi/pikiran, sedangkan ideation lebih cocok memakai brain dump, free writing, atau mind mapping.

## Arah pengembangan

1. Mulai dari fitur kuning sebagai core journaling loop: buka aplikasi → tulis → mood opsional → simpan → lihat kembali.
2. Fitur putih, merah, dan fitur lain dikembangkan setelah fondasi jurnal utama jelas.
3. Foto/audio tetap berada di fitur merah, bukan fitur kuning.
4. Prompt menjadi bagian dari fitur putih.
5. LLM tidak digunakan pada tahap awal.
6. Kandidat penggunaan LLM di masa depan:
   - fitur putih: prompt lanjutan dan guided reflection;
   - fitur kuning/fitur Insights: ringkasan jurnal yang diminta pengguna;
   - About Us: tersedia dalam dua bentuk, yaitu About Us yang ditulis langsung oleh pengguna dan About Us yang dirangkum/dihasilkan LLM dari isi jurnal. Versi LLM sangat opsional dan membutuhkan perhatian khusus pada privasi serta akurasi.

7. Seluruh fitur yang berkaitan dengan LLM akan dibuat paling akhir, setelah fitur kuning selesai dan alur journaling dasar sudah stabil.

## Research insights dari riset pengguna/literatur

### Apa itu journaling dan tujuan pengguna

- Journaling digunakan untuk menulis pengalaman, pikiran, perasaan, dan hal-hal yang dianggap penting dalam keseharian.
- Tujuan yang sering muncul: memproses emosi, mengelola stres, meningkatkan kesadaran diri, membangun coping yang sehat, merencanakan tujuan, memecahkan masalah, menyalurkan ide/imajinasi, merekam momen, dan mengevaluasi perkembangan diri.
- Journaling juga memberi ruang aman untuk melampiaskan perasaan serta menciptakan jarak dari masalah agar pengguna dapat melihat situasi dengan perspektif yang lebih jernih.

### Kapan dan di mana journaling dilakukan

- Tidak ada waktu universal yang paling tepat. Pengguna memilih ketika merasa nyaman dan memiliki waktu luang.
- Waktu yang umum disebut: malam sebelum tidur atau pagi sebelum aktivitas.
- Tempat yang umum: kamar tidur, meja belajar/kerja, atau ruang tenang dan privat. Dengan ponsel atau buku kecil, journaling juga dapat dilakukan di kafe, perpustakaan, taman, kampus, dan saat bepergian.
- Privasi dan sensitivitas isi memengaruhi pemilihan tempat; entri singkat lebih mudah dibuat secara spontan di berbagai lokasi.

### Isi jurnal yang umum

- Peristiwa/kegiatan sehari-hari dan tempat yang dikunjungi.
- Perasaan dan emosi beserta penyebabnya.
- Pikiran, refleksi, pelajaran, dan hal yang ingin diperbaiki.
- Masalah, kekhawatiran, konflik, tekanan kuliah/kerja, atau keputusan.
- Hal yang disyukuri dan pencapaian kecil.
- Tujuan, rencana, kebiasaan, dan langkah untuk hari berikutnya.
- Kenangan penting serta catatan perubahan mood, kebiasaan, atau progres.

### Durasi dan jumlah tulisan

- Tidak ada jumlah kata/halaman yang wajib.
- Format ringan: 1–3 kalimat, 3–5 poin, satu paragraf pendek, atau sekitar 5–10 menit.
- Gratitude journaling dapat memakai beberapa item singkat (dalam salah satu penelitian maksimal lima hal per sesi).
- Expressive writing terstruktur biasanya memakai 15–20 menit selama 3–5 sesi; ini tidak harus menjadi standar journaling harian.
- Prinsip produk: beban pencatatan harus rendah dan cukup fleksibel untuk menggambarkan kejadian, pikiran, perasaan, dan refleksi.

### Frekuensi dan konsistensi

- Riset yang dikumpulkan menunjukkan journaling dikenal luas tetapi tidak otomatis dilakukan setiap hari.
- Data survei yang dikumpulkan: 8% orang dewasa AS melaporkan menulis setiap hari, 6% setiap minggu, 7% setiap bulan, 19% jarang, 57% tidak pernah, dan 3% tidak yakin. Kelompok usia muda cenderung lebih sering melakukannya.
- Dalam studi aplikasi 28 hari pada mahasiswa, median fitur jurnal hanya dibuka 4,5 kali; total waktu median sekitar 2 menit 17 detik selama 28 hari. Angka ini adalah penggunaan fitur, bukan jaminan bahwa setiap pembukaan menghasilkan entri selesai.
- Studi diary terstruktur dengan instruksi, notifikasi, insentif, atau pengawasan tidak boleh langsung disamakan dengan journaling pribadi yang berlangsung alami.
- Konsistensi tidak selalu berarti setiap hari; dapat berarti pola yang realistis, teratur, dan sesuai kebutuhan pribadi.

### Hambatan utama

- Merasa tidak punya waktu atau journaling terlalu merepotkan.
- Tidak memiliki rutinitas atau pemicu yang tetap.
- Tidak memahami tujuan/manfaat journaling.
- Bingung harus menulis apa atau merasa teknik yang dipakai tidak cocok.
- Manfaat tidak langsung terasa sehingga motivasi turun.
- Tidak nyaman menghadapi emosi negatif.
- Takut tulisan pribadi dibaca orang lain.
- Perfeksionisme: merasa jurnal harus rapi, panjang, dan sempurna.
- Efek kebaruan hilang sebelum kebiasaan terbentuk.

### Faktor yang membuat journaling menyenangkan

- Alat/media yang terasa nyaman.
- Menulis tanpa aturan ejaan, struktur, atau standar kerapian yang menekan.
- Durasi singkat 5–10 menit atau target kecil.
- Variasi isi: rasa syukur, tiket, foto kecil, sticker, mood tracker, atau elemen visual.
- Suasana yang tenang dan santai.
- Tidak menetapkan target yang terlalu berat atau mengintimidasi.

### Implikasi untuk fitur kuning

- Fitur kuning harus menjadi jurnal utama yang fleksibel, ringan, dan tidak mengharuskan pengguna menulis setiap hari.
- Sediakan jalur cepat: 1–3 kalimat, 3–5 poin, atau timer 5 menit.
- Mood/emosi sebaiknya metadata opsional, bukan kewajiban.
- One-line-a-day membantu pengguna yang memiliki waktu sangat terbatas.
- Tampilkan journaling sebagai aktivitas yang bisa disesuaikan, bukan tugas dengan target harian kaku.
- Privasi, akses cepat, dan rendahnya beban memulai adalah prioritas sebelum fitur-fitur lanjutan.
- Fitur LLM tetap ditunda sampai fitur kuning selesai dan alur dasar sudah stabil.

## Insight tambahan dari riset lanjutan

### Tujuan memulai journaling

- Tujuan paling dasar dapat dirangkum sebagai mengubah pengalaman internal yang samar—perasaan, pikiran, kenangan, atau keinginan—menjadi sesuatu yang dapat dilihat, dipahami, dan ditindaklanjuti.
- Alasan mulai menulis perlu dibedakan dari manfaat yang muncul kemudian. Seseorang mungkin mulai karena stres, lalu menemukan manfaat berupa pemahaman diri, pengingatan pengalaman, atau bantuan mengejar tujuan.
- Beberapa “pintu masuk” yang relevan untuk produk: mengeluarkan isi pikiran, memahami perasaan, menyimpan momen hari ini, merencanakan sesuatu, melihat hal baik, dan berekspresi dengan cara yang menyenangkan.
- Temuan dari expressive-writing intervention perlu dibaca hati-hati karena instruksinya terstruktur dan tidak selalu mewakili journaling bebas sehari-hari.

### Apakah jurnal dibaca kembali

- Sebagian pengguna membaca kembali jurnal, tetapi biasanya secara selektif—bukan seluruh arsip secara rutin.
- Pemicu umum: ingin mengingat momen/perasaan, melihat kemajuan, menemukan pola mood atau kebiasaan, memahami perubahan diri, bernostalgia, atau melihat bukti bahwa pernah melewati masa sulit.
- Menulis dan membaca kembali adalah dua aktivitas berbeda. Kemampuan untuk kembali ke entri lama bernilai, tetapi resurfacing sebaiknya dikendalikan pengguna.
- Fitur yang mungkin relevan: “On This Day”, pencarian berdasarkan tema/emosi/kata kunci, ringkasan mingguan/bulanan, grafik mood, dan pertanyaan reflektif berdasarkan entri lama.
- Untuk entri sensitif, resurfacing sebaiknya opt-in, bukan otomatis.

### Berbagi isi jurnal

- Jurnal pribadi sebaiknya bersifat privat secara default. Tidak ada satu pola berbagi yang berlaku untuk semua orang.
- Ketika berbagi, pengguna lebih mungkin membagikan satu entri, kutipan, bagian tertentu, atau ringkasan kepada penerima tepercaya—bukan seluruh arsip mentah.
- Motif berbagi dapat berupa mencari koneksi, dukungan, umpan balik, pengakuan, memberi informasi, atau mengekspresikan diri di ruang publik.
- Privasi, rasa malu, takut dihakimi, dan keamanan data dapat menghambat berbagi.
- Jika kelak dibuat, kontrol berbagi perlu mencakup pemilihan entri/penerima, tautan kedaluwarsa, penyensoran, pilihan berbagi ringkasan vs teks asli, serta pemisahan mode privat dan sosial.

### Teks dan dekorasi

- Baik jurnal teks sederhana maupun mixed-media memiliki tempatnya. Teks cocok untuk menuangkan pikiran dengan cepat; visual, foto, warna, sticker, kolase, dan doodle dapat menjadi bentuk ekspresi serta membantu mengingat suasana atau momen.
- Dekorasi bukan kebutuhan universal dan tidak boleh menjadi beban tambahan.
- Arah yang fleksibel: teks cepat, teks dengan foto, doodle/gambar, template visual, atau campuran teks-gambar-warna-sticker.
- Fitur visual penuh tetap dipetakan ke fitur merah; pada fitur kuning, cukup pastikan jalur teks cepat tidak terhambat.

### Pola aplikasi journaling saat ini

- Pola umum bukan lagi “menulis panjang setiap hari”, melainkan: check-in singkat → ekspresi bebas → lampiran kontekstual → refleksi/insight.
- Bentuk input dapat berupa mood dan aktivitas, teks bebas, prompt/template, foto/video/lokasi, audio atau voice-to-text, tracking, serta percakapan AI.
- Untuk Journaly, jalur utama tetap harus sederhana: pilih mood secara opsional → pilih cara mencatat → tulis singkat atau jawab prompt → simpan → lihat kembali bila diinginkan.
- Fitur yang ditawarkan aplikasi lain tidak berarti semua pengguna akan memakainya; teks singkat dan mood check-in sebaiknya tetap menjadi jalur termudah.

### Mengapa jurnal digital dipilih

- Keunggulan utama: selalu tersedia, cepat, mudah dicari, fleksibel, mendukung banyak media, dapat memakai pengingat, dan dapat membantu melihat pola.
- Trade-off: jurnal digital tidak otomatis menghasilkan refleksi yang lebih baik; sebagian pengguna tetap menginginkan pengalaman fisik yang tenang, taktil, privat, dan jauh dari layar.
- Untuk aplikasi iPhone, prioritas nilai digital adalah satu langkah untuk mulai mencatat, input teks/suara/foto, pengingat yang tidak mengganggu, pencarian, dan privasi yang jelas.

### LLM untuk Journaly

- LLM adalah foundation model yang berfokus pada bahasa dan teks; ia menghasilkan respons berdasarkan pola bahasa yang dipelajari, bukan karena benar-benar merasakan emosi pengguna.
- Potensi penggunaan: pertanyaan reflektif lanjutan, transkripsi suara, pengelompokan tema, ringkasan harian/mingguan/bulanan, dan pencarian pola.
- Untuk volume besar, data biasanya diproses bertahap karena setiap model memiliki batas konteks/token: pecah data → rangkum bagian → gabungkan ringkasan → hasilkan ringkasan/pola akhir.
- Kandidat arsitektur mencakup API/cloud, model open-weight lokal, dan Apple Foundation Models on-device. Pemilihannya perlu membandingkan kualitas bahasa Indonesia, privasi, biaya, kecepatan, konteks panjang, dan kebutuhan offline.
- LLM sebaiknya diposisikan sebagai alat bantu refleksi, bukan psikolog atau pengganti manusia. Hasil dapat salah, terdengar meyakinkan, atau melewatkan konteks.
- Karena jurnal bersifat sensitif, penggunaan LLM harus transparan, opt-in, dapat dikontrol, dan idealnya menampilkan entri sumber yang digunakan untuk ringkasan/insight.
