# Journaly — Design Priority and Color Contrast Guide

> **Prasyarat wajib:** baca [`AGENTS.md`](AGENTS.md) sampai selesai sebelum menggunakan dokumen ini. Dokumen ini dibaca setelah `LEARNING_WORKFLOW.md` dan `CODEX_CONTEXT.md`, sebelum membuat, menghasilkan, menilai, atau mendokumentasikan UI.

Status: `CANONICAL DESIGN GOVERNANCE`  
Terakhir ditinjau: 2 Agustus 2026

## 1. Tujuan

Dokumen ini memastikan agent pada chat sekarang maupun chat baru tidak menilai desain hanya berdasarkan “bagus” atau “mirip referensi”. Agent harus mempelajari lebih dahulu:

- jenis aplikasi yang akan dibuat;
- pekerjaan utama pengguna;
- konteks dan risiko penggunaan;
- state screen;
- prioritas informasi dan tindakan;
- hierarchy dan reading order;
- hubungan warna antar-elemen;
- accessibility serta keterbatasan platform.

Aturan di sini berlaku untuk Journaly dan menjadi metode yang harus digunakan kembali ketika jenis aplikasi berubah. Pola journaling tidak boleh disalin mentah ke aplikasi bank, toko, kesehatan, media sosial, atau sebaliknya.

## 2. Prioritas bukan sekadar ukuran

**Prioritas desain** adalah urutan sesuatu perlu dipahami atau dilakukan agar pengguna dapat menyelesaikan tujuannya dengan aman dan tenang. Ukuran hanya salah satu alat hierarchy.

Contoh:

- Tanggal/waktu sebuah jurnal dapat perlu muncul di awal atau bagian atas card karena penting untuk orientasi.
- Judul atau cuplikan tetap dapat lebih besar karena merupakan identitas isi.
- Mood dapat berwarna tetapi tidak boleh lebih dominan daripada isi.
- Ilustrasi dapat besar secara area, tetapi tetap dekoratif dan tidak boleh menghambat tindakan utama.

Jadi, “dibaca lebih dahulu” tidak selalu berarti “dibuat paling besar”. Agent harus selalu membedakan:

1. **urutan baca**;
2. **dominasi visual**;
3. **urutan tindakan**;
4. **tingkat risiko bila terlewat**.

## 3. Gerbang riset jenis aplikasi

Sebelum membuat atau menilai satu screen, jawab secara singkat dan eksplisit:

1. **Kategori produk:** aplikasi apa ini dan bukan aplikasi apa?
2. **Pengguna dan konteks:** siapa yang memakai, kapan, dalam kondisi apa?
3. **Primary job:** satu hasil utama apa yang ingin dicapai pengguna pada screen ini?
4. **Risiko:** apa akibatnya bila informasi atau tindakan salah diprioritaskan?
5. **State:** empty, populated, loading, error, locked, editing, saving, atau state lain?
6. **Isi prioritas:** apa yang harus diketahui pertama, kedua, dan seterusnya?
7. **Tindakan prioritas:** tindakan utama, sekunder, destructive, dan escape/recovery apa yang tersedia?
8. **Pola kategori/platform:** pola iOS dan aplikasi sejenis mana yang relevan? Pelajari sumber primer terbaru jika pedoman dapat berubah.
9. **Peran warna:** pasangan foreground/background mana yang benar-benar bersentuhan?
10. **Acceptance:** bagaimana membuktikan hierarchy, kontras, dan alurnya bekerja?

Agent tidak boleh mulai image generation hanya dengan daftar elemen. Prompt visual wajib membawa tujuan screen, urutan prioritas, reading order, peran warna, dan larangan hierarchy yang telah diketahui.

## 4. Tangga prioritas umum

Gunakan tangga ini sebagai alat berpikir, bukan template visual kaku:

| Tingkat | Makna | Contoh |
|---|---|---|
| P0 | Trust, privacy, safety, system failure, atau kehilangan data | status lock, save gagal, konfirmasi delete |
| P1 | Tugas atau informasi utama screen | menulis, membaca entry, query Search |
| P2 | Konteks yang diperlukan untuk memahami P1 | tanggal/waktu, kelompok hari, status penyimpanan |
| P3 | Metadata dan tindakan pendukung | mood, mode menulis, filter |
| P4 | Navigasi dan utility | Settings, menu, back, secondary action |
| P5 | Brand dan dekorasi | ilustrasi, ornament, accent non-informatif |

Satu screen sebaiknya memiliki satu niat dominan. Jangan membuat semua elemen besar, bold, jenuh, dan berkontras tinggi sekaligus; jika semuanya berteriak, tidak ada yang benar-benar menjadi prioritas.

## 5. Alat pembentuk hierarchy

Gunakan alat berikut secara sadar:

- posisi dan reading order;
- ukuran;
- weight;
- contrast;
- grouping dan proximity;
- whitespace;
- alignment;
- density;
- repetition;
- motion atau perubahan state.

Urutan kerja yang dianjurkan:

1. susun isi sebagai teks polos;
2. tentukan reading order;
3. kelompokkan elemen yang memiliki hubungan;
4. tentukan satu primary action;
5. atur ukuran/weight/spacing;
6. terapkan semantic color;
7. tambahkan dekorasi terakhir;
8. lakukan validation tanpa mengandalkan selera semata.

## 6. Sistem kontras dari elemen terbesar ke terkecil

Warna dipilih berdasarkan **peran**, bukan nama bentuk atau hex. Hubungan setiap lapisan:

### 6.1 Canvas atau background utama

- Menempati area terbesar, sehingga harus tenang dan tidak melelahkan.
- Tidak harus putih murni.
- Harus memberi dasar yang cukup berbeda untuk surface, teks, dan control di atasnya.

### 6.2 Surface dan card

- Card harus dapat dibedakan dari canvas saat boundary card penting untuk memahami kelompok konten atau area sentuh.
- Pembedaan dapat memakai perbedaan luminance/tint, border, atau elevation yang terkontrol; tidak perlu memakai semuanya sekaligus.
- White card di atas canvas hampir putih dapat gagal secara perseptual walaupun keduanya memiliki nama warna berbeda.
- Shadow tidak boleh menjadi satu-satunya pemisah bila hilang pada mode kontras atau kondisi layar tertentu.

### 6.3 Teks utama

- Memiliki kontras terkuat di dalam kelompok kontennya.
- WCAG 2.2 menetapkan minimum `4.5:1` untuk teks normal dan `3:1` untuk teks besar. Minimum adalah batas bawah, bukan target estetika.
- Typography tipis, kecil, atau di atas gambar biasanya memerlukan margin kontras yang lebih besar daripada angka minimum.

### 6.4 Teks sekunder

- Boleh lebih tenang daripada teks utama, tetapi tetap harus terbaca.
- Opacity dihitung setelah warna foreground dikompositkan dengan background nyata; jangan menguji hex mentah saja.
- “Secondary” tidak berarti boleh pudar sampai tidak terbaca.

### 6.5 Control, icon, dan state

- Komponen UI dan graphic yang diperlukan untuk memahami/mengoperasikan interface membutuhkan kontras `3:1` terhadap warna bersebelahan menurut WCAG 2.2 non-text contrast.
- Target sentuh dan ukuran visual glyph adalah dua hal berbeda.
- Focus, selected, disabled, error, destructive, dan pressed state tidak boleh dibedakan hanya dengan perubahan warna yang terlalu halus.

### 6.6 Accent, mood, dan status

- Accent dipakai sedikit agar tetap bermakna.
- Kuning Journaly cocok sebagai accent atau fill tombol, tetapi bukan pilihan otomatis untuk body text di atas canvas terang.
- Mood tidak boleh dibedakan hanya melalui warna. Tambahkan label, bentuk, icon, atau informasi tekstual yang sesuai.

### 6.7 Divider, border, shadow, dan dekorasi

- Elemen non-esensial boleh paling tenang.
- Bila border menandai boundary control atau card yang penting, border itu bukan lagi dekorasi dan harus diperiksa sebagai non-text contrast.
- Garis tipis terlihat lebih lemah karena anti-aliasing; jangan hanya mengandalkan angka matematis tanpa pemeriksaan visual.

### 6.8 Dark mode

- Dark mode bukan membalik semua warna.
- Susun kembali hierarchy luminance, elevation, text, control, accent, dan gambar.
- Uji warna aktual pada light mode, dark mode, Increase Contrast, Reduce Transparency bila relevan, dan Differentiate Without Color.

## 7. Prioritas desain khusus Journaly

Urutan produk Journaly:

1. privasi, perlindungan tulisan, dan kepercayaan;
2. mulai atau melanjutkan menulis tanpa tekanan;
3. orientasi waktu dan penemuan kembali catatan;
4. keterbacaan isi serta identitas entry;
5. konteks opsional seperti mood, mode, dan durasi;
6. navigasi/utility;
7. dekorasi dan brand accent.

### 7.1 Welcome

Reading order: identitas produk → tagline pendukung → ilustrasi. Ilustrasi membangun suasana, bukan menggantikan penjelasan atau tindakan.

### 7.2 Journal List — Empty

Reading order: header/orientasi → penjelasan empty state → primary action untuk mulai menulis. Ilustrasi mendukung keadaan kosong; compose button boleh tersedia sebagai jalur konsisten, tetapi tidak boleh membingungkan hubungannya dengan tombol utama.

### 7.3 Journal List — Populated

Prioritas screen: orientasi daftar → kelompok waktu → identitas setiap entry → konteks entry → affordance membuka.

Urutan yang dianjurkan di dalam entry card:

1. **metadata waktu stabil di area atas/awal**, misalnya `2 Agu 2026 • 09.23`;
2. **judul atau identitas isi**;
3. **cuplikan isi**;
4. **mood/mode/label pendukung**;
5. **affordance** untuk membuka detail.

`Hari ini`, `Kemarin`, `Minggu lalu`, dan `Bulan lalu` membantu scanning sebagai section heading. Untuk mencegah ambiguitas ketika catatan dibaca kembali, tanggal pasti tetap tersedia pada entry atau detail sesuai density yang disepakati. Waktu dan tanggal tidak boleh diletakkan di bawah sebagai informasi sisa hanya karena ukurannya kecil.

Card entry harus memiliki surface yang dapat dibedakan dari warm canvas. Warna final card screen 03 belum ditentukan dan tidak boleh dicatat sampai pengguna menyatakan screen tersebut benar-benar selesai.

### 7.4 Editor

Isi tulisan adalah fokus. Save state, failure, recovery, dan discard confirmation memiliki prioritas trust. Mood, mode, prompt, serta timer membantu tetapi tidak mengambil alih ruang menulis.

### 7.5 Journal Detail

Isi entry menjadi fokus. Tanggal/waktu mudah ditemukan. Edit dan Delete tersedia dengan hierarchy yang aman; Delete tidak boleh tampak seperti primary action.

### 7.6 Search

Query dan hasil menjadi fokus. Date/mood filter serta history mendukung. Empty/no-result/error state harus berbeda dan memiliki jalan keluar jelas.

### 7.7 Settings dan App Lock

Pada Settings, label dan nilai/state pengaturan menjadi fokus. Tindakan destruktif dipisahkan. Pada App Lock, status privasi dan tindakan autentikasi menjadi fokus tunggal; dekorasi tidak boleh menyamarkan state gagal/cancel/unavailable.

## 8. Checklist review wajib

Sebelum menyebut sebuah desain siap untuk difinalkan, periksa:

### Produk dan hierarchy

- [ ] Jenis aplikasi dan primary job screen sudah dinyatakan.
- [ ] State screen dan risiko kesalahan sudah diketahui.
- [ ] P0–P5 atau urutan prioritas setara sudah disusun.
- [ ] Reading order jelas tanpa mengandalkan ukuran saja.
- [ ] Hanya ada satu niat atau primary action yang dominan.
- [ ] Metadata penting muncul pada tempat yang logis, bukan sebagai sisa layout.

### Warna dan kontras

- [ ] Canvas, surface, primary text, secondary text, control, accent/status, dan decoration memiliki peran semantik.
- [ ] Semua pasangan foreground/background diuji setelah opacity dan compositing.
- [ ] Teks normal mencapai sekurangnya `4.5:1`; teks besar sekurangnya `3:1`.
- [ ] Komponen UI/graphic penting mencapai sekurangnya `3:1` terhadap warna bersebelahan.
- [ ] Informasi tidak bergantung pada warna saja.
- [ ] Card/boundary tetap dapat dipahami pada grayscale dan kondisi kontras berbeda.
- [ ] Light dan dark mode dinilai sebagai hierarchy terpisah.

### Adaptasi dan aksesibilitas

- [ ] Dynamic Type dan multiline tidak merusak hubungan elemen.
- [ ] Copy yang lebih panjang dan localization tidak terpotong.
- [ ] VoiceOver order mengikuti reading order logis.
- [ ] Target sentuh memadai dan tidak saling bertumpuk.
- [ ] Reduce Motion/Transparency dan setting accessibility relevan dipertimbangkan.
- [ ] Empty, populated, loading, error, locked, keyboard, dan state relevan lain tidak tertukar.

### Validasi persepsi

- [ ] **Five-second test:** orang dapat menyebut tujuan screen dan tindakan utama dalam lima detik.
- [ ] **Blur/squint test:** kelompok besar dan focal point masih terlihat saat detail dikaburkan.
- [ ] **Grayscale test:** hierarchy dan boundary tidak runtuh saat hue dihilangkan.
- [ ] **Color-vision test:** status/mood tidak hilang pada simulasi gangguan persepsi warna.
- [ ] Preferensi visual pengguna dipertahankan kecuali ada konflik usability/accessibility yang dijelaskan secara konkret.

## 9. Protokol image generation dan dokumentasi

Sebelum image generation, agent harus menuliskan brief internal yang berisi kategori aplikasi, tujuan/state screen, urutan prioritas, reading order, semantic palette, pasangan kontras, dan kesalahan hierarchy yang harus dihindari.

Hasil generatif adalah referensi arah, bukan desain final. Agent wajib menilai hasilnya sebelum menyerahkannya dan mengakui bila hierarchy atau kontrasnya gagal.

Screen hanya masuk ke `YELLOW_UI_SPEC.md` atau specification lain setelah pengguna secara eksplisit menyatakan screen itu benar-benar selesai. Screenshot kemajuan dan penyelesaian satu micro-step bukan persetujuan final. Aturan ini berlaku untuk screen 03 dan seluruh screen berikutnya. Setelah final, catat hanya nilai inspector yang terlihat atau nilai yang dikonfirmasi pengguna; jangan mengarang angka.

## 10. Sumber dan batas interpretasi

Sumber primer dan referensi kategori yang ditinjau pada 2 Agustus 2026:

- Apple Human Interface Guidelines — Color: <https://developer.apple.com/design/human-interface-guidelines/color>
- Apple Human Interface Guidelines — Materials: <https://developer.apple.com/design/human-interface-guidelines/materials>
- W3C WCAG 2.2 — Understanding Success Criterion 1.4.3, Contrast (Minimum): <https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html>
- W3C WCAG 2.2 — Understanding Success Criterion 1.4.11, Non-text Contrast: <https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html>
- Apple Support — Journal on iPhone: <https://support.apple.com/guide/iphone/iph6257be047/ios>

Referensi kategori tambahan:

- Day One — Journal Views in Day One for iOS: <https://dayoneapp.com/guides/tips-and-tutorials/journal-views-in-day-one-for-ios/>

WCAG memberi minimum aksesibilitas, bukan keputusan brand lengkap. Definisi “large text” WCAG berbasis ukuran CSS/typographic tertentu dan tidak boleh disamakan otomatis dengan angka point di Sketch atau SwiftUI. Uji hasil render aktual pada perangkat/setting relevan ketika implementasi dimulai.

Pola aplikasi jurnal di atas mendukung pentingnya organisasi kronologis dan navigasi tanggal, tetapi urutan card Journaly tetap merupakan keputusan produk/inferensi yang harus divalidasi pengguna. Jangan mengklaim satu kompetitor sebagai bukti universal.
