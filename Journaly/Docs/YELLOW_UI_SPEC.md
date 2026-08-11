# Journaly — Yellow UI Implementation Specification

> **Prasyarat wajib:** baca [`AGENTS.md`](AGENTS.md) sampai selesai sebelum menggunakan dokumen ini. Setelah itu ikuti urutan baca pada [`README.md`](README.md), terutama `LEARNING_WORKFLOW.md`, `CODEX_CONTEXT.md`, `DESIGN_PRIORITY_AND_CONTRAST.md`, `IOS_ARCHITECTURE.md`, `WORKPLAN.md`, guide fitur kuning, dan `STATUS_CHECKLIST.md`.

Status dokumen: `DRAFT — CONSOLIDATED DESIGN AUDIT COMPLETE; SKETCH CORRECTIONS PENDING`  
Tanggal pencatatan awal: 2 Agustus 2026  
Audit batch MVP 1: 9 Agustus 2026  
Scope saat ini: Welcome, Journal List, pemilih mode menulis, editor Standard/Satu Kalimat/5 Menit, Journal Detail, Edit, serta dialog destructive/discard  
Artboard acuan: iPhone portrait, `402 × 874 pt`

Dokumen ini menerjemahkan hasil Sketch pengguna menjadi specification yang dapat dipakai saat proses belajar dan implementasi SwiftUI dimulai. Angka di sini adalah **base design values** pada artboard acuan, bukan perintah untuk menanam semua koordinat secara mutlak di kode.

Dokumen ini **tidak** membuktikan implementasi selesai dan **tidak** mengubah status JY-300 atau milestone kuning pada `STATUS_CHECKLIST.md`.

Gerbang sebelum screen ditambahkan ke dokumen ini:

- Screen harus telah direview untuk tujuan/state, hierarchy, reading order, semantic color, contrast, accessibility, dan localization yang relevan.
- Pengguna harus menyatakan secara eksplisit bahwa screen tersebut benar-benar selesai.
- Screenshot kemajuan, ucapan “sudah” untuk satu micro-step, atau keberadaan artboard tidak boleh ditafsirkan sebagai finalisasi seluruh screen.
- Aturan ini berlaku untuk screen 03 dan seluruh screen berikutnya. Nilai yang belum terlihat di inspector tidak boleh ditebak.

Kalimat pemicu batch `DESAIN MVP 1 SUDAH SELESAI SEMUA` telah diterima pada 9 Agustus 2026. Audit konsolidasi terhadap 100 screenshot terakhir telah dilakukan. Bagian 10 dan seterusnya mencatat hasil koreksi kanonis; pengguna masih perlu menerapkan koreksi tersebut secara manual di Sketch sebelum visual disebut final.

## 1. Cara membaca angka

- `X` dan `Y` adalah posisi layer dari kiri-atas parent-nya di Sketch.
- `W` dan `H` adalah lebar dan tinggi layer.
- `Pin top`, `pin leading`, `pin trailing`, dan `pin bottom` menjelaskan hubungan layer dengan parent, bukan hanya koordinat sesaat.
- Semua ukuran memakai point (`pt`) pada artboard `402 × 874`.
- Nilai bertanda **terverifikasi** terlihat pada inspector Sketch yang dikirim pengguna.
- Nilai bertanda **perlu verifikasi** belum terlihat cukup jelas pada screenshot saat ini dan tidak boleh ditebak saat coding.
- Status bar, Dynamic Island, dan home indicator pada mockup berasal dari Apple iOS UI Kit. Pada aplikasi nyata, elemen sistem tersebut tidak dibuat ulang sebagai shape custom.

## 2. Design tokens saat ini

### 2.1 Warna

| Peran | Nilai | Pemakaian saat ini |
|---|---:|---|
| Warm canvas | `#F7F5EF` | Background kedua screen |
| Journal green | `#2F5D50` | Wordmark, screen title, floating compose button |
| Warm yellow | `#F2C94C` | Brand accent line dan tombol utama |
| Primary ink | `#1D211F` | Judul empty state, icon, dan teks tombol |
| Secondary ink | `#1D211F` dengan opacity layer `70%` | Tagline dan teks pendukung |
| White | `#FFFFFF` | Glyph pensil pada floating button |
| Shadow | `#000000` dengan opacity `24%` | Shadow floating button |

Catatan keputusan: Sketch saat ini tidak memakai `#666B67` pada dua screen ini. Teks sekunder dibuat dari `#1D211F` dengan opacity yang diturunkan. Saat semantic color asset dibuat, gunakan nama berdasarkan **peran** seperti `CanvasBackground`, `PrimaryText`, dan `SecondaryText`, bukan nama bentuk atau hex.

### 2.2 Tipografi

| Peran | Font | Weight | Size | Line height | Warna | Alignment |
|---|---|---:|---:|---:|---|---|
| Welcome wordmark | Baskerville | Regular | `50` | `57` | `#2F5D50` | Center |
| Welcome tagline | SF Pro | Regular | `13` | `15` | `#1D211F` @ `70%` | Center |
| Journal List title | Hoefler Text | Regular | `40` | `48` | `#2F5D50` | Leading |
| Header glyph reference | SF Pro | Regular | `29` | `35` | `#1D211F` | Center |
| Empty-state heading | Hoefler Text | Regular | `30` | `36` | `#1D211F` | Center |
| Empty-state supporting text | SF Pro | Regular | `16` | `19` | `#1D211F` @ `70%` | Center |
| Primary-button label | SF Pro | Semibold | `16` | `19` | `#1D211F` | Center |
| Floating-button glyph reference | SF Pro | Regular | `29` | `35` | `#FFFFFF` | Center |

Nilai tersebut adalah ukuran dasar mockup. Implementasi tetap harus mendukung Dynamic Type. Baskerville/Hoefler dipakai untuk identitas editorial; SF Pro dipakai untuk teks fungsi dan control.

### 2.3 Spacing dan bentuk

| Token kerja | Nilai | Contoh |
|---|---:|---|
| Screen horizontal margin | `20` | Isi header dan jarak floating button dari kanan |
| Compact vertical spacing | `8` | Heading ke supporting text |
| Section/content spacing | `24` | Illustration → copy → primary button |
| Minimum action target | `48 × 48` | Search dan Settings |
| Primary button height | `48` | `Tulis Sekarang` |
| Primary button corner radius | `12` | `Tulis Sekarang` |
| Floating action size | `60 × 60` | Compose button |

## 3. Screen 01 — Welcome Screen

### 3.1 Screen-level specification

| Properti | Nilai |
|---|---:|
| Artboard | `402 × 874` |
| Background | `#F7F5EF` |
| Content alignment | Center horizontal dan center vertical |
| App content frame | `X 71`, `Y 224`, `W 260`, `H 426` |
| Left/right free space | `71` / `71` |
| Top/bottom free space | `224` / `224` |

Karena `(402 − 260) ÷ 2 = 71` dan `(874 − 426) ÷ 2 = 224`, content sengaja berada tepat di pusat geometris artboard. Saat coding, hubungan **centered** ini lebih penting daripada menulis `X = 71` atau `Y = 224` secara literal.

### 3.2 Hierarki layer

```text
01 — Welcome Screen (402 × 874)
├── Status Bars / Light / iPhone       [system reference]
├── Welcome Stack                      [260 × 426, vertical]
│   ├── Welcome Content                [260 × 87]
│   └── Welcome Illustration           [260 × 315]
└── Home Indicator / Portrait / Light  [system reference]
```

### 3.3 Welcome Stack

| Properti | Nilai | Status |
|---|---:|---|
| X / Y | `71 / 224` | Terverifikasi |
| W / H | `260 / 426` | Terverifikasi |
| Layout | Vertical stack | Terverifikasi |
| Distribution | Start/Packed | Terverifikasi |
| Cross-axis alignment | Center | Terverifikasi |
| Spacing | `24` | Terverifikasi |
| Width / height behavior | Fit / Fit | Terverifikasi |

Rumus tinggi stack: `87 + 24 + 315 = 426`.

### 3.4 Welcome Content

| Properti | Nilai | Status |
|---|---:|---|
| Relative X / Y | `0 / 0` | Terverifikasi |
| W / H | `260 / 87` | Terverifikasi |
| Width / height behavior | Fixed / Fixed | Terverifikasi |
| Wordmark copy | `Journaly` | Terverifikasi |
| Tagline copy | `Ruang untuk ceritamu` | Terverifikasi |
| Accent line color | `#F2C94C` | Terverifikasi |
| Accent line width | sekitar `178` | Perlu verifikasi ulang pada layer asli |
| Accent line stroke | sekitar `1` | Perlu verifikasi ulang pada layer asli |

Aturan responsif:

- Seluruh block tetap center.
- Perubahan bahasa tagline tidak boleh menggeser pusat wordmark.
- Jangan memakai lebar teks sebagai sumber posisi horizontal. Gunakan alignment center dalam container.
- Jika `Welcome Content` di Sketch berupa image gabungan, typography di tabel 2.2 tetap menjadi specification untuk reproduksi SwiftUI; jangan merasterisasi wordmark tanpa alasan aksesibilitas/skalabilitas yang jelas.

### 3.5 Welcome Illustration

| Properti | Nilai | Status |
|---|---:|---|
| Relative X / Y | `0 / 111` | Terverifikasi |
| W / H | `260 / 315` | Terverifikasi |
| Width / height behavior | Fixed / Fixed | Terverifikasi |
| Aspect ratio | Locked | Terverifikasi |
| Content alignment | Center | Terverifikasi |
| Asset role | Welcome journal illustration | Terverifikasi secara visual |

Jarak `111` berasal dari tinggi `Welcome Content 87 + spacing 24`.

### 3.6 Perilaku implementasi

- Screen ini bersifat presentasional; tidak memiliki tombol atau gesture wajib pada desain saat ini.
- Tentukan bersama pengguna ketika coding apakah ini first SwiftUI view atau bagian launch experience. Jangan menganggap mockup sebagai izin membuat launch delay buatan.
- Status bar dan home indicator mengikuti sistem.
- Illustration memakai aspect-fit dan tidak boleh gepeng ketika ukuran layar berubah.

## 4. Screen 02 — Journal List — Empty

### 4.1 Screen-level specification

| Properti | Nilai |
|---|---:|
| Artboard | `402 × 874` |
| Background | `#F7F5EF` |
| Header top | `71` dari artboard top |
| Main horizontal margin | `20` |
| Empty content | Center horizontal, top `294` |
| Floating compose | Trailing `20`, bottom `72` dari artboard |

### 4.2 Hierarki layer

```text
02 — Journal List — Empty (402 × 874)
├── Status Bars / Light / iPhone       [system reference]
├── Journal List Header                [402 × 48]
│   ├── Screen Title                   [100 × 48]
│   └── Header Actions                 [96 × 48]
│       ├── Search Action              [48 × 48]
│       └── Settings Action            [48 × 48]
├── Empty State Content                [234 × 285, vertical]
│   ├── Empty State Illustration       [180 × 126]
│   ├── Empty State Copy               [234 × 63, vertical]
│   │   ├── Heading                    [234 × 36]
│   │   └── Supporting Text            [166 × 19]
│   └── Write Now Button               [156 × 48]
├── New Journal Button                 [60 × 60]
│   ├── Button Background              [60 × 60]
│   └── Pencil Icon                    [48 × 48]
└── Home Indicator / Portrait / Light  [system reference]
```

### 4.3 Journal List Header

| Properti | Nilai | Status |
|---|---:|---|
| X / Y | `0 / 71` | Terverifikasi |
| W / H | `402 / 48` | Terverifikasi |
| Layout | Horizontal stack | Terverifikasi |
| Distribution | Between | Terverifikasi |
| Vertical alignment | Center | Terverifikasi |
| Padding left / right | `20 / 20` | Terverifikasi |
| Padding top / bottom | `0 / 0` | Terverifikasi |
| Clip content | Off | Terverifikasi |
| Pin | Top `71`, leading `0`, trailing `0` | Terverifikasi |

Saat coding, `Y = 71` adalah hasil hubungan header dengan safe-area/status area pada artboard. Gunakan safe-area-aware layout; jangan mengasumsikan semua iPhone memiliki top inset yang sama.

#### Screen Title

| Properti | Nilai |
|---|---:|
| Relative X / Y | `20 / 0` |
| W / H | `100 / 48` |
| Copy | `Jurnal` |
| Font | Hoefler Text Regular |
| Size / line height | `40 / 48` |
| Color | `#2F5D50` |
| Alignment | Leading; vertically centered |

Width mengikuti isi. Jika bahasa Inggris memakai `Journal`, header actions tetap pin di kanan dan title boleh memakai ruang fleksibel; jangan menanam posisi actions berdasarkan panjang title Indonesia.

#### Header Actions

| Properti | Nilai |
|---|---:|
| Relative X / Y | `286 / 0` |
| W / H | `96 / 48` |
| Layout | Dua action berurutan |
| Search target | `48 × 48` |
| Settings target | `48 × 48` |
| Pin | Trailing `20`, center vertical |

| Action | Relative X / Y | W / H | Sketch glyph size | Color | Intended SF Symbol |
|---|---:|---:|---:|---|---|
| Search | `286 / 0` | `48 / 48` | `29`, line height `35` | `#1D211F` | `magnifyingglass` |
| Settings | `334 / 0` | `48 / 48` | `29`, line height `35` | `#1D211F` | `gearshape` |

Di SwiftUI, gunakan `Image(systemName:)` di dalam button dengan hit target minimal `48 × 48`. Angka font `29` adalah ukuran visual Sketch, bukan alasan menggunakan karakter teks sebagai icon.

### 4.4 Empty State Content

| Properti | Nilai | Status |
|---|---:|---|
| X / Y | `84 / 294` | Terverifikasi |
| W / H | `234 / 285` | Terverifikasi |
| Layout | Vertical stack | Terverifikasi |
| Distribution | Start/Packed | Terverifikasi |
| Cross-axis alignment | Center | Terverifikasi |
| Spacing antar tiga item | `24` | Terverifikasi |
| Width / height behavior | Fit / Fit | Terverifikasi |
| Pin | Center horizontal; top `294` | Terverifikasi |

Rumus horizontal: `(402 − 234) ÷ 2 = 84`.  
Rumus tinggi: `126 + 24 + 63 + 24 + 48 = 285`.

#### Empty State Illustration

| Properti | Nilai |
|---|---:|
| Relative X / Y | `27 / 0` |
| W / H | `180 / 126` |
| Child image X / Y | `0 / 0` dalam illustration frame |
| Child image W / H | `180 / 126` |
| Aspect ratio | Locked |
| Asset role | Open journal illustration |

Inspector sempat menampilkan warna fill `#D6DEFD` pada container, tetapi fill tersebut dalam keadaan nonaktif. Warna itu **bukan** token visual screen dan tidak perlu diimplementasikan.

#### Empty State Copy

| Properti | Nilai |
|---|---:|
| Relative X / Y | `0 / 150` |
| W / H | `234 / 63` |
| Layout | Vertical stack |
| Distribution | Start/Packed |
| Alignment | Center |
| Spacing | `8` |

| Layer | Relative X / Y | W / H | Font | Size / line | Color |
|---|---:|---:|---|---:|---|
| `Belum ada catatan` | `0 / 0` | `234 / 36` | Hoefler Text Regular | `30 / 36` | `#1D211F` |
| `Mulai dari satu kalimat.` | `34 / 44` | `166 / 19` | SF Pro Regular | `16 / 19` | `#1D211F` @ `70%` |

Kedua text layer center-aligned. Width pada coding harus fleksibel agar localized copy dan Dynamic Type dapat membesar tanpa terpotong.

#### Write Now Button

| Properti | Nilai |
|---|---:|
| Relative X / Y | `39 / 237` |
| W / H | `156 / 48` |
| Fill | `#F2C94C` |
| Corner radius | `12` |
| Label | `Tulis Sekarang` |
| Label relative X / Y | `22 / 15` |
| Label W / H | `112 / 19` |
| Label font | SF Pro Semibold, `16`, line height `19` |
| Label color | `#1D211F` |
| Content alignment | Center |

Padding hasil geometri: horizontal `22` per sisi; vertikal sekitar `14.5` per sisi. Saat coding, utamakan tinggi target `48`, label center, dan padding horizontal yang memberi ruang localization—bukan offset pecahan literal.

### 4.5 Floating New Journal Button

| Properti | Nilai | Status |
|---|---:|---|
| X / Y | `322 / 742` | Terverifikasi |
| W / H | `60 / 60` | Terverifikasi |
| Pin leading/top | Reference only | — |
| Pin trailing | `20` | Terverifikasi dari geometri |
| Pin bottom | `72` dari artboard bottom | Terverifikasi dari geometri |
| Shape | Circle | Terverifikasi |
| Fill | `#2F5D50` | Terverifikasi |
| Shadow | `#000000` @ `24%`, X `0`, Y `4`, blur `12`, spread `0` | Terverifikasi |

#### Pencil Icon

| Properti | Nilai |
|---|---:|
| Relative X / Y | `6 / 6` |
| W / H | `48 / 48` |
| Sketch glyph size / line height | `29 / 35` |
| Color | `#FFFFFF` |
| Intended SF Symbol | `pencil` |
| Alignment | Center |

Gunakan parent button `60 × 60` sebagai target interaksi. Saat coding, pin relatif terhadap bottom safe area yang disetujui setelah dites pada perangkat; nilai absolute `Y = 742` tidak boleh menjadi satu-satunya aturan layout.

## 5. Mapping Sketch ke SwiftUI

| Sketch | Makna implementasi yang disarankan |
|---|---|
| Vertical stack, Start/Packed | `VStack` dengan spacing eksplisit |
| Horizontal stack, Between | `HStack`, flexible spacer, dan padding horizontal |
| Fixed `48 × 48` action | `Button` dengan minimum hit frame `48 × 48` |
| Fixed illustration + aspect lock | Image dengan aspect-fit dan frame/max-width yang sesuai |
| Center-aligned content | Alignment/container relationship, bukan absolute X |
| X/Y artboard | Baseline QA pada 402 × 874; jangan dijadikan koordinat universal |
| Glyph text layer | SF Symbol melalui `Image(systemName:)` |
| Layer opacity `70%` | Semantic secondary foreground style yang tetap lolos contrast |

Dokumen ini sengaja tidak memberi satu file kode untuk disalin. Saat coding dimulai, setiap bagian dipecah menjadi satu micro-step sesuai `LEARNING_WORKFLOW.md` dan diketik oleh pengguna.

## 6. Responsive, localization, dan accessibility contract

- Base artboard hanya `402 × 874`; layout wajib diperiksa juga pada ukuran iPhone lebih kecil dan lebih besar.
- Header harus mempertahankan margin `20`, action targets, dan keterbacaan title ketika copy berubah menjadi `Journal` atau bahasa lain.
- Empty-state copy tidak boleh memakai fixed width yang memotong Dynamic Type; multiline diperbolehkan bila dibutuhkan.
- Text sekunder `#1D211F` @ `70%`, button yellow, dan icon harus diperiksa contrast-nya pada light/dark mode sebelum dianggap final.
- Light mode telah memiliki visual draft. Dark-mode colors belum ditentukan pada specification ini.
- VoiceOver order Journal List Empty yang diinginkan: title screen → Search → Settings → illustration (decorative atau label singkat sesuai keputusan) → `Belum ada catatan` → supporting text → `Tulis Sekarang` → floating compose button.
- Illustration dekoratif tidak boleh dibacakan dengan filename teknis.
- Search dan Settings memiliki accessibility label yang menjelaskan tujuan, bukan hanya nama glyph.
- `Tulis Sekarang` dan floating compose membuka alur create yang sama; pastikan tidak menghasilkan perilaku berbeda tanpa keputusan produk.
- Reduce Motion dan appearance mengikuti setting sistem.

## 7. Nilai yang belum final

- Exact child metrics di dalam `Welcome Content` perlu dibuka kembali di Sketch jika block saat ini sudah menjadi image/group gabungan.
- Exact filename dan versi final welcome illustration perlu dikonfirmasi ketika asset catalog ditata saat proses belajar.
- Dark-mode palette belum dibuat.
- Behavior transisi dari Welcome Screen ke Journal List belum diputuskan dalam dokumen ini.
- Safe-area-relative bottom spacing floating button perlu divalidasi pada implementasi nyata.
- Bahasa peluncuran pertama masih keputusan JY-000; layout Inggris belum direview.
- Dynamic Type, contrast, dan VoiceOver belum diuji karena implementasi belum dimulai.

## 8. Design-documentation checklist

Checklist ini hanya menyatakan kelengkapan **catatan desain**, bukan kelengkapan fitur aplikasi.

- [x] Base artboard kedua screen dicatat.
- [x] Warna utama kedua screen dicatat.
- [x] Hierarki layout utama dicatat.
- [x] Header, empty state, primary button, dan floating button dicatat.
- [x] Typography utama dicatat.
- [x] Absolute reference serta pin/relationship dicatat.
- [ ] Exact child metrics `Welcome Content` diverifikasi dari layer asli.
- [ ] Dark mode dirancang dan direview.
- [ ] Localization/pseudo-localization direview.
- [ ] Dynamic Type dan VoiceOver diuji pada implementasi.
- [ ] Screenshot/export final kedua artboard disimpan sebagai design evidence yang stabil.

## 9. Perubahan dokumen berikutnya

Ketika pengguna secara eksplisit menyatakan screen berikutnya benar-benar selesai di Sketch:

1. Tambahkan section baru dengan nama artboard yang sama seperti Sketch.
2. Catat frame, hierarchy, typography, color, spacing, corner, shadow, dan pin.
3. Pisahkan nilai inspector terverifikasi dari hasil perhitungan geometri.
4. Catat state lain yang relevan: loading, error, long copy, keyboard, Dynamic Type, dark mode, dan localization.
5. Jangan mencentang `STATUS_CHECKLIST.md` sampai implementasi, build/test berizin, QA, dan acceptance criteria benar-benar selesai.

## 10. Klasifikasi elemen batch MVP 1

### 10.1 System-owned iPhone chrome

- Status bar, Dynamic Island, home indicator, dan keyboard iOS adalah referensi sistem.
- Elemen tersebut tidak dibuat ulang sebagai shape, asset, atau ukuran custom di SwiftUI.
- Prediction row, tombol Return, dictation, emoji, dan perilaku keyboard mengikuti sistem; teks contoh keyboard pada screenshot bukan copy Journaly.

### 10.2 Apple-native atau native-derived

- Navigation bar/editor toolbar menggunakan struktur native dan safe area sistem.
- Pemilih mode menulis menggunakan action-sheet behavior melalui SwiftUI `confirmationDialog`.
- Menu ellipsis detail dan pemilih suasana menggunakan `Menu`/`Picker` native.
- Konfirmasi hapus menggunakan `alert` native dengan destructive role.
- Konfirmasi keluar dari editor dirty menggunakan `confirmationDialog`, bukan alert custom di tengah layar.
- Ring timer boleh mengambil konsep visual dari circular gauge Apple, tetapi implementasinya adalah `Gauge`/progress ring Journaly; jangan menyalin atau merasterisasi komponen Lock Screen Widget.

### 10.3 Journaly custom

- Warm canvas, typography editorial, card jurnal, mood chip, copy pendamping, dan styling progress ring adalah identitas Journaly.
- Warna mood merupakan metadata pendukung. Label dan icon/emoji tetap wajib agar makna tidak bergantung pada warna.

## 11. Nama artboard dan component kanonis

Nama `Copy`, `Copy 2`, dan seterusnya tidak dipertahankan. Gunakan struktur berikut di Sketch:

```text
01 — Welcome
02 — Journal List — Empty
03 — Journal List — Populated
04 — Choose Writing Mode
05A — New Entry — Standard — Pristine
05A — New Entry — Standard — Title Focused
05A — New Entry — Standard — Body Focused
05B — New Entry — Five Minutes — Writing
05B — New Entry — Five Minutes — Save Failed
05C — New Entry — One Sentence — Pristine
05C — New Entry — One Sentence — Focused
06 — Journal Detail — Read
06A — Journal Detail — Actions Menu
06B — Journal Detail — Delete Confirmation
07 — Edit Entry — Default
07A — Edit Entry — Mood Menu
07B — Edit Entry — Discard Confirmation
```

Nama component/layer yang disarankan:

- `JournalHeader`, `EditorNavigationBar`, `EntryMetadata`, `MoodPickerTrigger`, `MoodChip`;
- `JournalTitleField`, `JournalBodyEditor`, `FiveMinuteGauge`, `OneSentencePrompt`;
- `EntryActionsMenu`, `DeleteEntryAlert`, dan `DiscardChangesDialog`;
- `Status Bar`, `Dynamic Island`, `Home Indicator`, dan `Keyboard` diberi suffix `[System Reference]`.

## 12. Screen 03 — Journal List — Populated

- Container section tetap selebar artboard `402 pt`; card memakai lebar `362 pt` dengan margin horizontal `20 pt`.
- Reading order card: tanggal/waktu stabil → title/identitas isi → cuplikan → mood/mode opsional → affordance membuka.
- Gunakan tanggal pasti pada card atau detail. Section seperti `Hari ini` hanya membantu scanning dan tidak menggantikan tanggal pasti.
- Card dan cuplikan harus menerima Dynamic Type dan localization; tinggi card mengikuti isi, bukan angka fixed yang memotong teks.
- Seluruh card menjadi satu target buka yang jelas. Chevron bersifat affordance, bukan target terpisah.
- Search dan Settings tidak boleh terlihat enabled tetapi tidak melakukan apa pun. Jika keduanya ditunda dari MVP 1, sembunyikan sampai berfungsi; alternatif disabled hanya boleh dipakai bila state unavailable memang perlu dijelaskan.

Search dan Settings tetap termasuk scope kuning pada JY-303 dan JY-702. Keduanya tidak harus aktif pada implementasi Journal List awal; sembunyikan control sampai destination terkait benar-benar berfungsi agar tidak membuat dead control.

## 13. Screen 04 — Choose Writing Mode

- Gunakan action sheet native yang muncul dari tindakan compose.
- Title kerja: `Mau menulis dengan cara apa?`.
- Urutan pilihan: `Standar`, `Satu Kalimat`, `5 Menit`, lalu `Batal` yang disediakan sistem.
- `Batal` bukan destructive action dan tidak memakai fill merah.
- Istilah `Satu Kalimat` dipilih karena satu baris visual tidak stabil pada Dynamic Type atau layar sempit. Teks boleh membungkus secara visual tanpa mengubah makna mode.
- Mode awal tetap `Tanyakan setiap kali` sampai preference Settings diputuskan/diimplementasikan.

## 14. Screen 05A — New Entry — Standard

### 14.1 Hierarchy dan layout

1. Navigation: Back/Cancel → `Catatan Baru` → `Simpan`.
2. Metadata: waktu pembuatan dan mood opsional.
3. Title opsional.
4. Body jurnal sebagai area utama dan paling luas.
5. Save/error/recovery state ketika diperlukan.

Margin konten dasar mengikuti `20 pt`. Metadata berada dalam flow di atas editor. Membuka menu mood menjadi overlay native dan tidak menggeser title/body. Sisakan jarak yang cukup agar trigger dan title tidak terlihat menempel; angka final diperiksa ulang setelah menu native diuji.

### 14.2 Title dan body

- Jangan memakai satu text layer yang berubah makna secara tersembunyi setelah Return.
- Gunakan title field opsional dan body editor terpisah secara semantik.
- Fokus awal boleh berada pada title. Return memindahkan fokus ke body; title kosong tetap valid.
- Placeholder title: `Judul (opsional)` atau copy lain yang disetujui. Placeholder body: `Mulai menulis…`.
- Menyimpan satu kalimat tanpa title harus tetap memungkinkan body menjadi isi utama, bukan menghasilkan entry dengan body kosong tanpa disadari.
- Save manual tidak membuat entry jika title dan body sama-sama kosong/whitespace; UI memberi feedback tenang. Title whitespace-only diperlakukan sebagai tidak ada title.
- Title dan body mempertahankan casing yang diketik pengguna; jangan otomatis mengubah title menjadi uppercase.

### 14.3 Keyboard dan toolbar

- Keyboard adalah system-owned dan layout mengikuti keyboard safe area.
- Toolbar mengambang berisi format, drawing, attachment, atau writing tools dihapus dari MVP teks bila aksinya belum memiliki scope/perilaku. Control yang terlihat tetapi tidak bekerja dilarang.
- State minimum: pristine, title focused, body focused, dirty, saving, save failed, dan saved.
- Save failure mempertahankan seluruh teks dan menawarkan retry. Keluar dari editor dirty meminta konfirmasi; keluar dari pristine tidak perlu dialog.

## 15. Screen 05B — New Entry — Five Minutes

- Timer mendukung penulisan; tidak boleh menjadi focal point yang mengalahkan body selama keyboard aktif.
- Memilih `5 Menit` langsung membuka editor dengan timer berjalan. Tidak ada ready state; gunakan ring/countdown compact pada area metadata sejak editor tampil agar body memperoleh ruang terbesar.
- Perubahan ukuran timer tidak boleh menutupi teks atau menghasilkan layout jump yang membingungkan. Hormati Reduce Motion.
- Label aksesibilitas mengumumkan sisa waktu secara bermakna dan tidak membacakan setiap detik secara mengganggu.
- Saat mencapai `00:00`, timer memicu save otomatis. Setelah save berhasil, editor langsung menutup dan kembali ke Journal List tanpa completed screen.
- Pengguna boleh menekan Selesai/Simpan sebelum `00:00`; sesi mencatat `endedAt` aktual lalu menjalankan alur save yang sama.
- Jika title dan body sama-sama kosong/whitespace pada `00:00`, editor menutup tanpa membuat entry kosong.
- Jika deadline terlewati ketika aplikasi berada di background, hitung ulang saat aktif dan jalankan alur save yang sama.
- Jika save gagal, jangan menutup editor atau membuang tulisan; pertahankan seluruh input dan tampilkan retry yang jelas.
- State yang wajib direview kemudian: running, background-resumed, auto-saving, save-failed, cancelled, dan keyboard visible.

## 16. Screen 05C — New Entry — One Sentence

- Judul screen tetap `Catatan Baru`; prompt utama `Satu kalimat untuk hari ini`.
- Supporting copy: `Cukup satu kalimat; tidak perlu sempurna.`
- Editor tidak menampilkan title field. Kalimat disimpan sebagai body, title `nil`, dan Journal List memakai kalimat itu sebagai identitas utama tanpa judul sintetis.
- Input dapat membungkus menjadi lebih dari satu baris visual pada Dynamic Type. Batas produk adalah satu kalimat/entry singkat, bukan tinggi satu baris pixel.
- Body maksimum `250` karakter yang dipersepsikan pengguna (`String.count`) dan tidak memiliki title.
- Tampilkan penghitung `jumlah/250` pada tepi bawah area input seperti contoh Sketch; penghitung membantu orientasi dan bukan pesan kesalahan.
- Tepat `250` karakter masih valid. Input karakter ke-251 harus menghasilkan state batas yang dapat dipulihkan; jangan memotong paste atau teks pengguna secara diam-diam.
- Jangan memakai fixed height yang memotong teks. Pertumbuhan field memiliki batas wajar lalu scroll bila diperlukan.
- Mood tetap opsional dan ditempatkan konsisten dengan mode lain.

## 17. Mood picker dan taxonomy

### 17.1 Perilaku

- Trigger menampilkan icon/emoji, label, dan chevron; target sentuh minimum mengikuti control native.
- Menu muncul sebagai overlay dekat trigger dan tidak mendorong konten ke bawah.
- Lebar menu minimal mengikuti trigger, tetapi boleh melebar untuk label localization terpanjang selama tetap di dalam safe margin. Jangan memaksa semua label masuk ke lebar chip sempit.
- Gunakan checkmark/selected state native; radio circle custom pada setiap row tidak diperlukan.
- Sediakan `Hapus Suasana` ketika entry sudah memiliki mood. Entry tanpa mood tetap valid.
- Mood dibedakan oleh label + icon/emoji + warna. VoiceOver menyebut label, bukan warna saja.

### 17.2 Taxonomy domain disetujui; presentasi belum final

Domain memakai enum `Emotion` dengan lima raw identifier stabil: `anger`, `fear`, `disgust`, `sadness`, dan `enjoyment`, mengikuti lima keluarga/“continents” Atlas of Emotions. Itu bukan klaim bahwa kelimanya adalah “lima emosi yang paling banyak dipilih”. UI tetap memakai istilah ramah `Pilih Suasana`; localized display label, icon/emoji, dan warna final dikerjakan pada JY-400.

Draft label Indonesia untuk diuji: `Marah`, `Takut`, `Jijik`, `Sedih`, dan `Senang`, ditambah keadaan tanpa emotion. `Hapus Suasana` mengembalikan nilai ke `nil`, bukan menjadi case keenam. Jangan mencatat hex final sebelum tiap pasangan foreground/background diuji contrast dan color-vision accessibility.

## 18. Screen 06 — Journal Detail

- Journal Detail bersifat read-only; ellipsis hanya untuk `Edit Catatan` dan `Hapus Catatan`.
- Tampilkan tanggal pasti seperti `9 Agustus 2026 • 17.30`, bukan hanya `Hari ini, 17.30`, agar entry tetap jelas saat dibaca kembali.
- Mood berada setelah tanggal sebagai metadata pendukung; title dan body tetap lebih dominan.
- Title menggunakan casing asli pengguna, mendukung multiline, dan tidak dipaksa uppercase.
- Body berada dalam vertical scroll dengan margin horizontal `20 pt`; jangan memakai fixed height berdasarkan contoh pendek.
- Ellipsis memiliki hit target minimum `44 × 44 pt`/target proyek `48 × 48 pt`, label aksesibilitas `Tindakan Catatan`, dan membuka menu native.

## 19. Delete dan discard flow

### 19.1 Delete entry

1. Ellipsis membuka menu native.
2. `Hapus Catatan` diberi destructive role.
3. Alert native menampilkan title `Hapus Catatan?`.
4. Message yang disarankan: `Catatan ini akan dihapus permanen dari perangkat ini dan tidak dapat dipulihkan.`
5. Actions: `Batal` dan `Hapus` dengan destructive role pada `Hapus`.

Jangan membangun card alert, dimming overlay, atau button background manual. Sistem menentukan surface, radius, spacing, dan urutan tombol. Karena itu, pertanyaan frame-versus-shape tidak berlaku pada alert implementasi: gunakan native alert. Untuk custom button lain di Sketch, frame/container boleh menjadi surface interaksi sehingga shape background tambahan tidak diperlukan.

### 19.2 Discard edit

- Menekan `Batal` atau Back pada dirty editor membuka `confirmationDialog`/action sheet native.
- Title: `Buang perubahan?`.
- Destructive action: `Buang Perubahan`.
- Safe action/cancel: `Lanjut Mengedit`.
- Jangan memakai alert custom di tengah layar untuk pilihan yang muncul langsung dari tindakan Cancel/Back.
- Pristine editor keluar tanpa dialog. Save failure tidak boleh dianggap berhasil dan tidak boleh menghapus teks.

## 20. Kontrak responsive dan accessibility tambahan

- Uji layout pada iPhone lebih kecil/besar, keyboard visible/hidden, landscape bila didukung, serta Dynamic Type hingga accessibility sizes.
- VoiceOver order editor: navigation → date → mood → optional title ketika tersedia → body → save/error state.
- Mood chip dibaca sebagai satu control, misalnya `Suasana, Senang, tombol`.
- Timer memakai accessibility value yang stabil; perubahan tiap detik tidak boleh membanjiri announcement.
- Native menu/dialog/alert mempertahankan focus order sistem.
- Long title, long body, Indonesian/English localization, emoji, dan multiline tidak boleh clipping.
- Dark mode, Increase Contrast, Differentiate Without Color, Reduce Transparency, dan Reduce Motion belum memiliki evidence dan tetap pending.

## 21. Status audit batch

- [x] 100 screenshot terakhir berhasil dipulihkan dari task lama.
- [x] Screen/state dikatalogkan dan nama duplikat dinormalisasi.
- [x] System-owned, Apple-native/native-derived, dan Journaly custom dibedakan.
- [x] Hierarchy, destructive flow, mood overlay, keyboard, dan timer diaudit.
- [ ] Pengguna menerapkan correction list ke Sketch.
- [ ] Taxonomy/warna mood final disetujui.
- [x] Search/Settings tetap berada pada scope kuning dan diaktifkan hanya setelah destination terkait berfungsi.
- [ ] Dark mode, Dynamic Type, localization, VoiceOver, dan contrast diuji pada hasil implementasi.
- [ ] Screenshot/export final setelah koreksi disimpan sebagai design evidence stabil.

Audit ini tidak mengubah status implementasi. Tidak ada source code, build, test, simulator, atau checklist milestone yang diselesaikan.
