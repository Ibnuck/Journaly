# Journaly — Canonical Context for Codex

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md` sampai selesai sebelum dokumen ini.

Dokumen ini adalah konteks produk utama untuk Codex. Baca dokumen ini sebelum mengubah atau membuat kode Journaly.

Urutan dokumen yang harus dibaca:

1. `AGENTS.md` di root repository
2. `Journaly/Docs/AGENTS.md` — kontrak kerja kanonis
3. `Journaly/Docs/LEARNING_WORKFLOW.md` — kontrak mentoring dan cara mengajar
4. `CODEX_CONTEXT.md` — konteks produk dan batas scope
5. `DESIGN_PRIORITY_AND_CONTRAST.md` — gerbang riset jenis aplikasi, hierarki informasi, dan kontras
6. `IOS_ARCHITECTURE.md` — keputusan teknis
7. `WORKPLAN.md` dan `FEATURE_ROADMAP.md` — urutan implementasi
8. Guide fitur terkait, lalu `STATUS_CHECKLIST.md`
9. `JOURNALY_CONTEXT.md` — catatan riset lebih rinci

Jika dokumen bertentangan, ikuti urutan prioritas di atas setelah `AGENTS.md`, lalu minta konfirmasi pengguna bila pertentangannya mengubah perilaku produk.

## 1. Ringkasan produk

Journaly adalah aplikasi journaling personal untuk iPhone. Aplikasi akan dibuat dengan Swift dan mayoritas elemen native Apple. Tujuan produk adalah membuat journaling terasa menyenangkan, ringan, fleksibel, privat, dan mudah dimulai.

Journaly masih berada pada tahap dokumentasi, riset, ideation, dan scaffolding. Project Xcode serta struktur folder feature-first sudah tersedia, tetapi keberadaannya tidak berarti fitur aplikasi telah diimplementasikan atau milestone telah selesai.

Foundation model/LLM merupakan arah jangka panjang, bukan bagian dari implementasi pertama. Keputusan teknologi masa depan sudah ditetapkan: gunakan **Apple Foundation Models framework dengan model on-device**. Isi jurnal tidak boleh dikirim ke model cloud sebagai fallback.

### Urutan persiapan sebelum coding UI

1. Buat referensi visual untuk alur dari launch sampai fitur kuning selesai.
2. Pengguna merekonstruksi referensi tersebut sendiri di Sketch sambil mempelajari flow, layout, component, typography, color, dan native iOS pattern.
3. Pengguna mengirim overview flow serta export PNG per artboard untuk direview. Screenshot boleh digunakan untuk review cepat; export artboard adalah format utama.
4. Perbaiki desain sampai scope, state, accessibility, dan keputusan produk cukup jelas.
5. Selesaikan keputusan JY-000/JY-001 yang memengaruhi project, data model, atau UI.
6. Pelajari Git dasar serta orientasi setting Xcode sebelum perubahan kode pertama yang bermakna.
7. Mulai coding melalui satu micro-step yang diketik pengguna sendiri.

Referensi hasil image generation bukan specification final. Teks, spacing, control, dan behavior di dalamnya wajib diperiksa terhadap dokumen produk, Human Interface Guidelines, accessibility, dan keputusan pengguna sebelum diterapkan di Sketch atau SwiftUI.

### Prioritas desain kanonis Journaly

Urutan prioritas produk berikut menjadi dasar semua screen, tetapi tetap harus diterjemahkan sesuai state dan tujuan screen:

1. **Privasi, keselamatan data, dan rasa percaya** — pengguna harus merasa tulisan pribadinya terlindungi dan tidak mengalami kejutan berbahaya.
2. **Mulai atau melanjutkan menulis dengan ringan** — tindakan utama harus jelas, mudah ditemukan, dan tidak menekan pengguna untuk sempurna atau selalu konsisten.
3. **Orientasi waktu dan penemuan kembali** — pengguna perlu memahami kapan sebuah catatan dibuat dan dapat menemukan kembali catatan berdasarkan alur waktu.
4. **Keterbacaan isi dan identitas catatan** — judul/cuplikan/isi harus lebih mudah dipindai daripada metadata pendukung.
5. **Konteks opsional** — mood, mode menulis, durasi, atau label membantu interpretasi tetapi tidak boleh mengalahkan isi.
6. **Navigasi dan utility sekunder** — Search, Settings, menu, filter, dan affordance lain harus jelas tanpa merebut fokus tugas utama.
7. **Dekorasi dan identitas visual** — ilustrasi, accent, dan ornament mendukung suasana; tidak boleh mengacaukan hierarchy atau menjadi satu-satunya pembawa makna.

Penerapan per screen:

- **Welcome:** identitas yang tenang dan mudah dikenali; ilustrasi mendukung, bukan mengalahkan nama produk.
- **Journal List — Empty:** orientasi screen, penjelasan state, dan tindakan mulai menulis menjadi jalur utama; ilustrasi hanya membantu suasana.
- **Journal List — Populated:** kelompok waktu dan identitas entry menjadi jalur pemindaian utama. Di dalam card, tanggal/waktu berada pada area metadata awal/atas, lalu judul atau identitas catatan, cuplikan, mood/mode, dan affordance. Label `Hari ini`, `Kemarin`, `Minggu lalu`, atau `Bulan lalu` adalah konteks kelompok dan tidak harus menggantikan tanggal pasti. Tanggal/waktu tidak boleh diperlakukan sebagai sisa informasi yang dilempar ke bagian bawah card.
- **Editor:** ruang dan isi tulisan adalah fokus; status save/recovery harus jelas; mood, mode, dan timer bersifat pendukung.
- **Journal Detail:** isi menjadi fokus, tanggal/waktu tetap mudah ditemukan, sedangkan Edit/Delete tidak boleh mendominasi.
- **Search:** query dan hasil menjadi fokus; filter dan history mendukung pencarian.
- **Settings:** nama pengaturan dan state aktifnya menjadi fokus; tindakan destruktif dipisahkan dan diberi konteks.
- **App Lock:** status privasi dan tindakan membuka aplikasi menjadi fokus tunggal.

Warna harus memakai peran semantik. Warm canvas dapat tetap tenang, tetapi card entry wajib terbaca sebagai surface berbeda melalui perbedaan luminance/tint yang memadai, border, atau elevation yang terkontrol. Pure white di atas canvas nyaris putih tidak boleh dipilih otomatis bila batas card menjadi kabur. Nilai final card screen 03 belum ditetapkan sampai pengguna menyatakan desain tersebut selesai.

Semua desain baru mengikuti proses dan checklist pada `DESIGN_PRIORITY_AND_CONTRAST.md`.

## 2. Sintesis riset

Journaling membantu orang mengubah pengalaman internal yang samar—pikiran, perasaan, kenangan, dan keinginan—menjadi sesuatu yang dapat dilihat, dipahami, dan mungkin ditindaklanjuti.

Temuan lintas riset:

- Alasan memulai journaling dapat berbeda dari manfaat yang ditemukan kemudian. Seseorang mungkin mulai karena stres, lalu menemukan manfaat berupa pemahaman diri, pengingatan pengalaman, pemecahan masalah, atau evaluasi perkembangan.
- Tidak ada waktu, tempat, durasi, frekuensi, atau panjang tulisan yang cocok untuk semua orang.
- Banyak orang mengenal journaling, tetapi tidak otomatis melakukannya setiap hari. Konsistensi tidak harus berarti streak harian.
- Hambatan utama adalah keterbatasan waktu, bingung harus menulis apa, perfeksionisme, ketidaknyamanan menghadapi emosi negatif, kekhawatiran privasi, manfaat yang tidak langsung terasa, dan hilangnya efek kebaruan.
- Format ringan dapat berupa 1–3 kalimat, 3–5 poin, satu paragraf pendek, atau sekitar 5–10 menit.
- Sebagian orang membaca kembali jurnal secara selektif ketika ingin mengingat momen, melihat perkembangan, memahami pola, atau bernostalgia. Membaca ulang bukan perilaku rutin semua pengguna.
- Jurnal umumnya privat. Jika berbagi, pengguna lebih mungkin membagikan satu bagian atau ringkasan kepada pihak yang dipercaya daripada seluruh arsip.
- Sebagian orang memilih teks sederhana; sebagian lain menikmati foto, warna, sticker, doodle, atau media campuran. Tidak ada satu format yang universal.
- Jurnal digital dipilih karena selalu tersedia, cepat, mudah dicari, fleksibel, dan mendukung berbagai media. Trade-off-nya mencakup kekhawatiran privasi, ketergantungan pada aplikasi/cloud, serta hilangnya pengalaman fisik yang taktil dan jauh dari layar.
- LLM dapat merangkum, menemukan tema, dan mengajukan pertanyaan reflektif, tetapi tidak benar-benar merasakan emosi dan dapat salah atau kehilangan konteks.

Catatan bukti yang memengaruhi interpretasi:

- Survei orang dewasa AS yang dikumpulkan dalam riset mencatat 8% menulis setiap hari, 6% setiap minggu, 7% setiap bulan, 19% jarang, 57% tidak pernah, dan 3% tidak yakin. Angka ini tidak boleh dianggap mewakili semua negara atau target pengguna Journaly.
- Dalam studi aplikasi 28 hari pada 152 mahasiswa, median fitur jurnal dibuka 4,5 kali dan total waktu median sekitar 2 menit 17 detik. Pembukaan fitur tidak selalu berarti sebuah entri selesai.
- Studi diary atau expressive-writing terstruktur sering memakai instruksi, notifikasi, insentif, atau pengawasan. Tingkat kepatuhannya tidak dapat langsung disamakan dengan journaling pribadi yang alami.
- Riset yang ada memberi arah desain, bukan bukti bahwa seluruh pengguna memiliki perilaku yang sama. Validasi dengan calon pengguna Journaly tetap diperlukan.

Pernyataan sintesis:

> Orang lebih mungkin melakukan journaling ketika mereka memiliki kebutuhan untuk mengeluarkan atau memahami sesuatu, tetapi prosesnya tetap terasa ringan, fleksibel, privat, relevan, dan bebas tekanan. Nilainya tidak ditentukan oleh panjang tulisan atau frekuensi harian.

## 3. Problem, opportunity, dan challenge response

### Problem statement

Banyak orang membutuhkan ruang untuk mengeluarkan dan memahami pikiran, perasaan, serta pengalaman mereka. Namun, journaling sering terasa memakan waktu, membingungkan, terlalu menuntut, atau kurang aman secara privasi. Akibatnya, banyak orang tidak memulai atau tidak mempertahankan journaling secara konsisten.

### Opportunity statement

Bagaimana kita dapat membantu orang mengekspresikan dan memahami pengalaman internal mereka melalui journaling yang terasa ringan, fleksibel, relevan, dan aman—tanpa menjadikannya kewajiban?

### Challenge response

Merancang pengalaman journaling yang dapat menyesuaikan kondisi dan kebutuhan pengguna: mudah dimulai, tidak menuntut panjang atau frekuensi tertentu, memberi kebebasan dalam cara berekspresi, menjaga privasi, dan memungkinkan pengguna kembali melakukan refleksi ketika membutuhkannya.

## 4. Peta ideasi fitur

Warna berikut berasal dari peta ideation dan mewakili kelompok fitur. Semua nama masih working name.

### Kuning — Journal utama

- Metode: free writing, expressive writing, reflective journaling, gratitude journal, dan mood journaling.
- Teknik: brain dump, 5-minute journal, dan one-line-a-day.
- Mayoritas metode tersebut menggunakan editor jurnal biasa.
- Mood journaling berarti entri biasa yang dapat diberi label emosi secara opsional.
- 5-minute journal memiliki timer lima menit.
- One-line-a-day menyimpan body tanpa title, tidak menerima newline sebagai isi tersimpan, dan membatasi maksimum `250` karakter yang dipersepsikan pengguna (`String.count`). UI menampilkan penghitung `jumlah/250`.
- One-line-a-day membatasi tulisan menjadi satu kalimat/entry singkat maksimal 250 karakter. Kalimat disimpan sebagai `body`, `title` tetap `nil`, dan daftar memakai body sebagai identitas utama tanpa membuat judul sintetis. UI menampilkan penghitung seperti `0/250`; input yang melewati batas tidak boleh dipotong atau hilang secara diam-diam.
- Pencarian lokal membantu menemukan kembali jurnal berdasarkan teks, judul bila tersedia, tanggal, dan mood tanpa AI atau jaringan.
- Tidak memakai prompt dan tidak memakai LLM pada tahap pertama.

### Hijau — Goal & Progress

- Metode: bullet journal dan goal journaling.
- Teknik: before–during–after.

### Putih — Guided Reflection

- Metode: guided/prompt journaling.
- Teknik: prompt journaling dan pattern review.
- Prompt baru dikerjakan ketika kelompok putih dikembangkan.
- Kandidat utama integrasi LLM untuk pertanyaan reflektif yang dipersonalisasi.

### Oranye — Self-Compassion / Future Self

- Metode: self-compassion journaling dan future-self journaling.
- Teknik: future-self letter dan self-compassion writing.

### Merah — Memory Capsule

- Metode: visual/art journaling dan memory/travel journaling.
- Teknik: photo/audio journaling.
- Foto dan audio tidak dimasukkan ke tahap kuning.

### Ungu — Closure Letter

- Teknik: unsent letter.
- Konteks: kehilangan, perpisahan, atau seseorang yang tidak dapat ditemui lagi.

### Hitam — Ideation / Thought Unpack

- Teknik awal: thought record.
- Pemetaan ini belum final. Thought record mungkin lebih cocok untuk memahami pikiran/emosi daripada ideation murni.

## 5. Batas implementasi pertama

Implementasi pertama hanya menyelesaikan fondasi kelompok kuning. Targetnya bukan membangun seluruh peta ideasi.

### In scope

- Aplikasi iPhone native-first tanpa akun.
- Penyimpanan lokal pada perangkat.
- Membuat, melihat, mengedit, dan menghapus entri jurnal.
- Daftar entri yang diurutkan dari terbaru.
- Pencarian lokal berdasarkan isi jurnal dan judul bila keputusan produk menyediakan judul, dengan hasil terbaru lebih dulu.
- Filter pencarian sederhana berdasarkan tanggal dan label mood, serta riwayat pencarian lokal yang dapat dihapus pengguna.
- Halaman Pengaturan sederhana untuk app lock, waktu kunci kembali, mode menulis awal, pengelolaan riwayat pencarian, informasi penyimpanan lokal, privasi, dan versi aplikasi.
- Jurnal standar untuk free writing, expressive writing, reflective journaling, gratitude journaling, dan brain dump. Perbedaan istilah tersebut tidak perlu menciptakan editor terpisah pada tahap pertama.
- Label mood/emosi yang opsional.
- Mode one-line yang menjaga entri tetap singkat dengan batas `250` karakter dan penghitung yang terlihat.
- Mode lima menit dimulai langsung setelah dipilih dan menghitung waktu dari deadline absolut agar tetap benar ketika aplikasi masuk background. Pengguna boleh menyelesaikan/menyimpan lebih awal; jika tidak, deadline menyimpan otomatis dan menutup editor setelah save berhasil.
- Mode one-line maksimal 250 karakter yang menjaga entri tetap singkat dan menampilkan penghitung karakter.
- Mode lima menit dimulai langsung setelah dipilih dan menghitung waktu dari deadline absolut agar tetap benar ketika aplikasi masuk background. Pengguna boleh menyelesaikan sesi lebih awal melalui tindakan Simpan/Selesai; jika tidak, deadline menyimpan otomatis. Editor menutup hanya setelah save berhasil.
- Kemampuan membaca kembali entri secara manual.
- Privasi dasar: local-first, tidak mencatat isi jurnal ke log, dan opsi pengunci aplikasi menggunakan autentikasi perangkat sebelum rilis publik.
- Empty state, error state, Dynamic Type, VoiceOver dasar, dark mode, serta pengujian alur kritis.

### Out of scope

- Semua penggunaan LLM atau foundation model.
- Ringkasan AI dan About Us versi LLM.
- Prompt atau guided journaling.
- Foto, audio, video, lokasi, musik, workout, atau lampiran media.
- Goal tracking, bullet journal, future-self letter, self-compassion flow, unsent letter, dan thought record khusus.
- Berbagi jurnal, komunitas, atau fitur sosial.
- Akun pengguna, backend, sinkronisasi cloud, dan langganan.
- Analytics pihak ketiga dan iklan.
- Reminder/notifikasi pada scope inti. Ini dapat dievaluasi setelah core journaling loop stabil.
- Streak atau kewajiban menulis harian.
- Insight mingguan/bulanan, “On This Day”, dan resurfacing otomatis.
- Pencarian typo/fuzzy, suggestion otomatis, saved search, filter builder kompleks, semantic search AI, serta pencarian isi foto/audio. Item ini dicatat sebagai kandidat masa depan; pencarian media menunggu scope merah.
- Theme picker manual, font custom, akun/sync, export/import, backup manual, reminder, subscription, analytics, dan pengaturan AI pada halaman Pengaturan kuning.
- Halaman About manual belum dihitung sebagai bagian kelompok kuning. Fitur ini sudah direncanakan, tetapi urutan implementasinya perlu dikonfirmasi setelah core kuning selesai.

Jangan menambahkan item out-of-scope hanya karena mudah dilakukan atau tersedia pada framework.

## 6. Alur inti tahap pertama

1. Pengguna membuka aplikasi.
2. Jika pengunci aplikasi aktif, pengguna melakukan autentikasi perangkat.
3. Pengguna melihat daftar entri atau empty state.
4. Pengguna memilih membuat entri.
5. Pengguna memilih cara menulis: standar, one-line, atau lima menit.
6. Jika memilih lima menit, editor terbuka dengan timer langsung berjalan tanpa ready state.
7. Pengguna dapat memilih mood, tetapi boleh melewatinya.
8. Pengguna menulis. Pada mode lima menit, pengguna boleh menyelesaikan/menyimpan lebih awal; jika tidak, deadline memicu save otomatis. Editor baru menutup dan kembali ke daftar setelah save berhasil.
8. Pengguna menulis. Pada mode lima menit, pengguna boleh memilih Simpan/Selesai sebelum deadline; jika tidak, deadline memicu save otomatis. Kedua jalur hanya menutup editor dan kembali ke daftar setelah save berhasil.
9. Jika save otomatis gagal, editor tetap terbuka, seluruh tulisan dipertahankan, dan pengguna mendapat tindakan retry.
10. Jika title dan body sama-sama kosong/whitespace ketika pengguna memilih Simpan/Selesai atau saat deadline, editor menutup tanpa membuat entry kosong.
11. Entri yang berhasil disimpan muncul pada daftar dan dapat dibuka, diedit, atau dihapus.

Alur pencarian lokal:

1. Dari daftar jurnal, pengguna menekan tombol Search bermakna `magnifyingglass` pada header dan masuk ke Search screen dengan navigasi kembali yang jelas.
2. Pengguna dapat mengetik kata, memilih filter tanggal sederhana, memilih mood, atau menggabungkan ketiganya.
3. Hasil yang cocok tampil dari yang terbaru; pengguna dapat membuka entry seperti dari daftar biasa.
4. Jika tidak ada hasil, aplikasi menampilkan no-result state yang tenang dan menawarkan mengubah atau membersihkan pencarian.
5. Query yang benar-benar dikirim dapat masuk riwayat lokal sesuai batas/retention yang disetujui. Pengguna dapat menghapus satu item atau seluruh riwayat.
6. Membatalkan pencarian mengembalikan daftar jurnal tanpa mengubah atau menghapus entry.

Alur Pengaturan dan app lock:

1. Dari Journal List, pengguna membuka `Pengaturan` melalui tombol gear native.
2. `Kunci Journaly` default mati. Saat diaktifkan, aplikasi menjelaskan perilakunya lalu meminta autentikasi pemilik perangkat.
3. Toggle hanya aktif setelah autentikasi berhasil; cancel/failure tidak mengubah preferensi.
4. Saat aktif, pengguna dapat memilih kunci kembali: Segera, 1 menit, 5 menit, atau 15 menit. Default pertama adalah Segera.
5. Menonaktifkan `Kunci Journaly` meminta autentikasi kembali sebelum preferensi berubah.
6. Pengguna dapat memilih mode awal, menghapus riwayat pencarian, membaca janji penyimpanan lokal/privasi, dan melihat versi aplikasi.
7. Tampilan sensitif ditutupi saat app inactive/app switcher tanpa menyediakan toggle untuk mematikan perlindungan tersebut.

Tidak boleh ada kewajiban memilih mood, mengisi judul, memenuhi jumlah kata, atau menulis setiap hari.

## 7. Model konseptual tahap pertama

### Journal Entry

- ID stabil.
- Title opsional yang terpisah dari body.
- Isi teks.
- Jenis: standard, oneLine, atau timedFiveMinutes.
- Khusus `oneLine`, satu kalimat pengguna maksimal 250 karakter disimpan sebagai body dan title selalu `nil`; cuplikan body menjadi identitas entry pada daftar. Penghitung UI memakai bentuk `jumlah/250` dan kelebihan input tidak boleh dipotong diam-diam.
- Emotion opsional dengan raw identifier stabil; UI boleh menyebut metadata ini sebagai mood atau suasana.
- Tanggal dibuat dan terakhir diperbarui.
- Data timer opsional untuk jenis timedFiveMinutes.
- Status draft dapat ditambahkan bila dibutuhkan untuk pemulihan tulisan yang belum selesai.

`JournalEntry` tersimpan hanya jika minimal title atau body memiliki karakter non-whitespace. Title whitespace-only menjadi `nil`; teks non-empty tetap mempertahankan casing dan isi asli. `updatedAt` tidak boleh mendahului `createdAt`. Entry standard/one-line tidak membawa data timer, sedangkan entry timed wajib membawa sesi yang sudah berakhir.

### Manual About — model masa depan, bukan scope kuning

- Teks yang sepenuhnya ditulis pengguna.
- Tanggal terakhir diperbarui.
- Tidak dihasilkan atau dianalisis oleh AI pada tahap pertama.

### Preferences

- Status pengunci aplikasi; default `false`.
- Interval kunci kembali: immediate, 1 menit, 5 menit, atau 15 menit; default immediate ketika lock pertama diaktifkan.
- Mode menulis awal: ask every time, standard, oneLine, atau timedFiveMinutes; default ask every time.
- Batas/retention history pencarian sesuai keputusan JY-001.
- Preference tidak menyimpan status “sedang terautentikasi”; unlock state hanya berlaku pada runtime/lifecycle yang sesuai.

## 8. Prinsip produk dan keselamatan

- **Private by default.** Data tidak meninggalkan perangkat pada tahap pertama.
- **Search stays private.** Query, filter, dan riwayat pencarian hanya diproses/disimpan lokal, tidak masuk log/analytics, dan dapat dibersihkan pengguna.
- **User control.** Mood, membaca ulang, dan autentikasi tambahan tidak boleh dipaksakan tanpa alasan.
- **Low pressure.** Jangan membuat streak, target wajib, atau bahasa yang menyalahkan pengguna.
- **Low friction.** Jalur menulis standar harus dapat dimulai dengan sedikit interaksi.
- **Honest mental-health positioning.** Journaly bukan psikolog, alat diagnosis, atau layanan darurat.
- **Sensitive resurfacing is opt-in.** Jika kelak entri lama ditampilkan kembali, pengguna harus mengaktifkannya secara sadar.
- **AI is explicit, local, and deferred.** Kelak, setiap pemrosesan AI memakai Apple Foundation Models on-device, harus transparan, opt-in, menunjukkan sumber yang dipakai bila memungkinkan, dan memberi cara menghapus hasilnya. Jika model tidak tersedia pada perangkat, fitur AI dinonaktifkan dengan penjelasan yang jujur; jangan memakai fallback cloud.
- **Accessible and localizable.** Jangan hard-code ukuran, warna bermakna tunggal, atau teks antarmuka di logika bisnis.
- **Test behavior continuously.** Aturan domain baru dan bug yang diperbaiki harus disertai unit test yang relevan; pengujian tidak ditunda seluruhnya sampai akhir milestone.

## 9. About manual dan About versi LLM

Ada dua konsep yang berbeda:

1. About manual: ditulis langsung dan dikontrol sepenuhnya oleh pengguna.
2. About versi LLM: kelak dirangkum dari jurnal dengan persetujuan eksplisit pengguna.

About versi LLM dibuat paling akhir setelah fitur kuning selesai. Jangan menyamakan, menggabungkan, atau membuat versi LLM secara implisit.

## 10. Prinsip kerja untuk Codex

- Implementasikan hanya langkah aktif pada `WORKPLAN.md`.
- Sebelum mengubah kode, baca acceptance criteria langkah tersebut.
- Jangan menambahkan dependency pihak ketiga tanpa persetujuan pengguna.
- Gunakan API native Apple bila memadai.
- Gunakan native SwiftUI control terlebih dahulu. Shared component dibuat setelah ada reuse lintas feature atau kebutuhan konsistensi aksesibilitas/brand yang nyata; jangan membuat abstraksi UI spekulatif.
- Jaga build tetap hijau dan jalankan pengujian yang relevan setelah setiap perubahan.
- Tambahkan atau perbarui unit test dalam perubahan yang sama dengan aturan produk atau bug yang diuji.
- Jangan menulis isi jurnal, mood, teks About, atau data sensitif lain ke log, fixture publik, screenshot test, atau analytics.
- Gunakan data sintetis yang jelas fiktif untuk preview dan test.
- Jangan mengubah file di bawah `sources/`.
- Jangan membuat keputusan produk besar dari asumsi. Tandai pertanyaan terbuka dan minta keputusan pengguna.
- Bila scope berubah, perbarui dokumen ini dan `WORKPLAN.md` dalam perubahan yang sama.

## 11. Keputusan yang masih terbuka

- Nama produk final dan bundle identifier.
- Deployment target final; rekomendasi teknis awal adalah iOS 17 atau lebih baru.
- Representasi visual serta localized display label untuk lima Emotion yang sudah ditetapkan.
- Label final untuk “About Us” manual.
- Copy placeholder serta aturan tampilan cuplikan ketika title Standard kosong; domain sudah memutuskan title Standard opsional dan One Line tidak memiliki title.
- Perilaku draft/autosave yang diinginkan pengguna.
- Batas jumlah/retention riwayat pencarian dan pilihan filter tanggal sederhana yang tampil pada versi pertama.
- Bahasa peluncuran pertama: Indonesia saja atau Indonesia dan Inggris.

Keputusan yang sudah final untuk AI masa depan:

- Gunakan Apple Foundation Models framework.
- Model harus berjalan lokal/on-device.
- Tidak ada cloud LLM fallback.
- Fitur AI harus memeriksa availability dan dukungan bahasa/perangkat ketika dijalankan.
- Core journaling non-AI harus tetap dapat berjalan pada deployment target yang dipilih meskipun perangkat tidak mendukung Apple Foundation Models.
- Fitur AI tetap dikerjakan setelah scope kuning selesai.

Keputusan penempatan file root yang sudah final:

- `JournalyApp.swift` tetap langsung di source root `Journaly/`.
- `ContentView.swift` tetap langsung di source root `Journaly/`.
- Kedua file tidak dipindahkan ke `App/`, `Features/`, atau folder lain.
- Detail tanggung jawabnya mengikuti bagian “Kebijakan file root aplikasi” pada `IOS_ARCHITECTURE.md`.

Keputusan asset/resource dan shared component yang sudah final:

- `Assets.xcassets` bawaan Xcode tetap langsung di source root `Journaly/`; jangan dipindahkan atau diduplikasi di `Resources/`.
- `Resources/` hanya untuk resource non-Asset Catalog dan digunakan ketika kebutuhan nyata muncul.
- Komponen UI yang hanya dipakai satu feature berada di `Features/<FeatureName>/Components/`.
- Komponen UI yang memiliki reuse nyata lintas feature berada di `Core/DesignSystem/Components/`; style dan token lintas feature masing-masing berada di `Core/DesignSystem/Styles/` dan `Core/DesignSystem/Tokens/`.
- Folder atau abstraksi shared tidak dibuat secara spekulatif. Mulai dari native control atau komponen milik feature, lalu ekstrak setelah makna dan reuse-nya terbukti.

Keputusan UI/navigation kuning yang sudah final:

- Lima papan di `DesignReferences/Yellow/Unified/` menjadi referensi visual utama; lima PNG lama di `DesignReferences/Yellow/` dipertahankan sebagai eksplorasi historis. Dua papan terakhir melengkapi Writing Flow serta Journal Detail/CRUD yang tidak tercakup memadai pada tiga papan navigasi awal.
- Welcome screen buatan pengguna menjadi anchor identitas visual: warm canvas, hijau jurnal, aksen kuning, Baskerville untuk heading editorial, dan SF Pro untuk teks fungsi.
- Empty state dan populated Journal List memakai shell yang sama: judul `Jurnal`, tombol Search, tombol Settings, serta satu tombol compose berbentuk pensil hijau.
- Search dibuka oleh ikon `magnifyingglass`, Settings oleh `gearshape`, compose membuka pemilih mode menulis, dan item jurnal maupun hasil Search membuka Journal Detail yang sama.
- Journal List fase kuning tidak memakai tombol ellipsis. Search tidak menampilkan tombol compose, dan Search serta Settings selalu menyediakan jalur kembali yang jelas.
- Ellipsis hanya digunakan pada Journal Detail untuk action entry-specific berupa Edit dan Delete. Editor menjaga tulisan saat save gagal dan meminta konfirmasi sebelum membuang perubahan. Mode lima menit boleh disimpan lebih awal; bila tetap berjalan sampai deadline, aplikasi melakukan save otomatis dan baru menutup editor setelah save berhasil.
- Ellipsis hanya digunakan pada Journal Detail untuk action entry-specific berupa Edit dan Delete. Editor menjaga tulisan saat save gagal dan meminta konfirmasi sebelum membuang perubahan. Khusus mode lima menit, deadline memicu save otomatis; editor hanya menutup setelah save berhasil dan tidak menghapus entry secara otomatis.
- Gambar generatif hanya memberi arah visual. Dokumen Markdown dan review desain Sketch menjadi sumber keputusan perilaku, copy, aksesibilitas, dan kelayakan implementasi.

Keputusan proses belajar yang sudah final:

- Terminal, Git, Sketch, setting Xcode, debugging, testing, accessibility, localization, privacy/security, dokumentasi API, Foundation Models, TestFlight, dan proses rilis merupakan bagian kurikulum Journaly.
- Materi diajarkan saat relevan dengan satu micro-step aktif; tidak diberikan sebagai command/script atau tugas besar untuk disalin tanpa pemahaman.
- Pengguna menjalankan perintah, mengubah setting, membuat desain, dan menulis kode sendiri. Agent menjelaskan, memberi checkpoint, dan mereview.
- Detail kurikulum dan cara mengirim desain Sketch mengikuti `LEARNING_WORKFLOW.md`.
- Sebelum membuat atau menilai UI, agent wajib mempelajari prioritas sesuai jenis aplikasi dan mengikuti `DESIGN_PRIORITY_AND_CONTRAST.md`; pola visual dari kategori produk lain tidak boleh disalin tanpa alasan yang relevan.
- Screen 03 dan semua screen sesudahnya hanya dimasukkan ke specification implementasi setelah pengguna secara eksplisit menyatakan screen tersebut benar-benar selesai.

Keputusan pencarian lokal yang sudah final:

- Pencarian dasar termasuk scope kuning sebagai `JY-303` dan berjalan sepenuhnya lokal tanpa AI atau network.
- Text query mencari body jurnal dan judul hanya jika keputusan produk kelak menyediakan judul.
- Pencarian tidak peka huruf besar-kecil/diakritik dan hasil tetap diurutkan terbaru lebih dulu.
- Filter sederhana mencakup tanggal dan satu label mood aktif. Kombinasi text + tanggal + mood diperbolehkan tanpa query builder kompleks; multi-mood filter dapat dievaluasi kemudian.
- Riwayat berisi query yang benar-benar dikirim, disimpan lokal, ditampilkan terbaru lebih dulu, dan dapat dihapus satu per satu atau seluruhnya.
- Query/filter/history tidak boleh dicatat ke log atau analytics.
- Typo/fuzzy search, suggestion otomatis, saved search, semantic search AI, dan pencarian foto/audio ditunda sebagai kandidat masa depan.

Keputusan Pengaturan dan app lock yang sudah final:

- Halaman Pengaturan termasuk scope kuning sebagai `JY-702` dan baru diimplementasikan setelah fondasi app lock/lifecycle siap.
- Implementasi app lock wajib tersedia sebelum beta publik, tetapi aktivasi tetap pilihan pengguna dan default mati.
- Label utama adalah `Kunci Journaly`, bukan `Face ID`, karena autentikasi dapat memakai Face ID, Touch ID, atau kode perangkat sesuai kemampuan sistem.
- Mengaktifkan dan menonaktifkan lock sama-sama memerlukan autentikasi yang berhasil; cancel/failure tidak boleh mengubah preference.
- Pilihan relock adalah Segera, 1 menit, 5 menit, dan 15 menit; default ketika pertama aktif adalah Segera.
- Snapshot/app-switcher shielding selalu melindungi tampilan sensitif ketika aplikasi inactive dan tidak menjadi toggle pengguna.
- Mode awal default `Tanyakan setiap kali`; pengguna dapat memilih Standard, Satu Baris, atau 5 Menit tanpa mengubah entry lama.
- Settings menyediakan penghapusan history pencarian, informasi penyimpanan lokal/privasi, Tentang Aplikasi, serta version/build.
- Light/dark mode dan Dynamic Type mengikuti sistem. Versi kuning tidak menyediakan theme/font picker manual.
- App lock adalah access barrier, bukan klaim enkripsi SwiftData/database.

Keputusan terbuka tidak menghalangi pembuatan fondasi, tetapi langkah yang bergantung padanya harus berhenti dan meminta jawaban pengguna.
