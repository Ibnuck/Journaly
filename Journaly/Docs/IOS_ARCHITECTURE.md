# Journaly — iOS Architecture and Engineering Guide

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md` sampai selesai sebelum dokumen ini.

Status: rekomendasi teknis untuk implementasi pertama, diverifikasi 2 Agustus 2026.

## 1. Rekomendasi utama

Gunakan **feature-first MVVM dengan unidirectional data flow dan repository boundary**, dibangun sepenuhnya di atas framework native Apple.

Ini bukan Clean Architecture penuh. Tujuannya adalah memisahkan UI, state/interaction, aturan produk, dan persistence secukupnya agar kode mudah diuji dan dikembangkan tanpa menambah banyak abstraksi.

Aliran dependensi:

```text
SwiftUI View
    ↓ user action
@Observable Feature Model / ViewModel
    ↓ intent
Use case kecil bila ada aturan bisnis
    ↓
JournalRepository protocol
    ↓
SwiftDataJournalRepository
    ↓
SwiftData local store
```

Data kembali melalui repository dan feature model menuju View. View tidak boleh menjadi tempat aturan produk atau query persistence kompleks.

## 2. Mengapa pola ini cocok

- SwiftUI dirancang dengan data model sebagai source of truth dan UI yang mengikuti perubahan data.
- Observation menyediakan model observable native untuk target iOS 17+.
- Repository memberi satu batas jelas jika persistence kelak berubah, misalnya ketika menambahkan migrasi, sinkronisasi, ekspor, atau pemrosesan AI.
- Feature-first menjaga file untuk satu pengalaman tetap berdekatan dan mencegah folder global `Views` atau `ViewModels` menjadi terlalu besar.
- Manual dependency injection cukup untuk ukuran proyek ini dan lebih mudah dipahami daripada container DI pihak ketiga.

Hindari Redux/TCA, VIPER, coordinator kompleks, micro-module, atau Clean Architecture berlapis penuh pada tahap pertama kecuali kompleksitas nyata sudah membutuhkannya.

## 3. Tech stack

| Area | Pilihan | Catatan |
|---|---|---|
| IDE/toolchain | Latest stable Xcode | Jangan membangun production dengan beta toolchain. |
| Bahasa | Swift 6 language mode | Aktifkan strict concurrency checking. |
| UI | SwiftUI | Gunakan komponen native seperti `NavigationStack`, `List`, `Form`, `TextEditor`, `Button`, `Menu`, `Sheet`, dan `ConfirmationDialog`. |
| UIKit interoperability | `UIViewRepresentable` / `UIViewControllerRepresentable` bila dibutuhkan | UIKit bukan framework utama, tetapi boleh dipakai sebagai escape hatch untuk kemampuan yang belum memadai di SwiftUI. |
| State observation | Observation (`@Observable`) | Untuk feature model/view model pada iOS 17+. |
| Persistence | SwiftData | Local-only untuk tahap pertama; gunakan schema version dan migration plan sejak awal. |
| Concurrency | Swift Concurrency (`async/await`, `Task`, actor isolation) | UI-facing state berada di `@MainActor`. Hindari callback chains baru. |
| Authentication | LocalAuthentication | App lock opsional menggunakan autentikasi pemilik perangkat. |
| Small secrets | Keychain/Security | Untuk secret atau kunci kecil bila kelak diperlukan; bukan untuk menyimpan seluruh isi jurnal. |
| Logging | `Logger` / OSLog | Jangan pernah mencatat isi jurnal. Metadata sensitif harus redacted. |
| Unit/integration tests | Swift Testing | Untuk domain rules, feature models, timer, dan repository. |
| UI tests | XCTest/XCUIAutomation | Untuk alur create, edit, delete, mode, dan lock. |
| Accessibility | SwiftUI accessibility APIs | Dynamic Type, VoiceOver, reduce motion, contrast, dan hit target. |
| Localization | String Catalog | Jangan menanam string UI di domain model. |
| Dependencies | Tidak ada dependency runtime pihak ketiga pada awal proyek | Evaluasi ulang hanya jika native API tidak memadai. |
| CI | Xcode Cloud atau CI macOS pilihan pengguna | Tambahkan setelah build dan test lokal stabil. |

### Deployment target

Rekomendasi awal: **iOS 17+** karena SwiftData dan Observation tersedia secara native mulai iOS 17. Jika target pasar membutuhkan versi yang lebih lama, keputusan persistence dan observation harus ditinjau ulang sebelum scaffolding.

Gunakan API yang tersedia pada deployment target, bukan hanya API terbaru dari SDK yang dipakai untuk build.

### Kebijakan SwiftUI dan UIKit

- SwiftUI menjadi framework UI utama karena proyek ini greenfield, state-driven, dan mengutamakan native controls.
- UIKit tidak dilarang. Gunakan UIKit secara terisolasi jika SwiftUI tidak memenuhi kebutuhan nyata atau menyebabkan masalah aksesibilitas/performa yang terbukti.
- Contoh kandidat: kontrol `UITextView` untuk rich text, pengaturan selection/cursor yang sangat spesifik, input accessory khusus, atau API sistem yang belum memiliki wrapper SwiftUI memadai.
- Integrasikan view UIKit melalui `UIViewRepresentable` atau view controller melalui `UIViewControllerRepresentable`.
- Wrapper UIKit harus memiliki interface kecil, testable, dan tidak membocorkan delegate/state UIKit ke seluruh feature.
- Jangan mengganti seluruh layar menjadi UIKit hanya karena satu kontrol membutuhkan UIKit.
- Untuk scope kuning yang masih plain text, mulai dengan SwiftUI `TextEditor`. Evaluasi `UITextView` hanya jika pengujian membuktikan kebutuhan editor yang tidak dapat dipenuhi `TextEditor`.

## 4. Struktur folder yang direkomendasikan

```text
Journaly repository/
├── DesignReferences/                 # referensi non-production; di luar target aplikasi
│   └── Yellow/
│       ├── 01-foundation-and-journal-list.png
│       ├── 02-standard-editor-and-crud.png
│       ├── 03-yellow-modes-and-privacy.png
│       ├── 04-local-journal-search.png
│       ├── 05-settings-and-app-lock.png
│       └── Unified/                  # arah visual kanonis setelah harmonisasi
│           ├── 01-unified-core-navigation.png
│           ├── 02-unified-search-flow.png
│           ├── 03-unified-settings-flow.png
│           ├── 04-unified-writing-flow.png
│           └── 05-unified-journal-detail-crud.png
├── Journaly/                         # source root aplikasi
│   ├── JournalyApp.swift             # tetap di root; jangan dipindahkan
│   ├── ContentView.swift             # tetap di root; jangan dipindahkan
│   ├── Assets.xcassets               # Asset Catalog bawaan Xcode; tetap di root
│   ├── App/                          # hanya tipe pendukung aplikasi
│   │   ├── AppDependencies.swift
│   │   └── AppRoute.swift            # hanya jika typed navigation dibutuhkan
│   ├── Core/
│   │   ├── Domain/
│   │   │   ├── JournalEntry.swift
│   │   │   ├── EntryKind.swift
│   │   │   ├── Emotion.swift
│   │   │   └── AppPreferences.swift
│   │   ├── Persistence/
│   │   │   ├── Models/
│   │   │   ├── JournalRepository.swift
│   │   │   ├── SwiftDataJournalRepository.swift
│   │   │   ├── JournalSchema.swift
│   │   │   ├── JournalMigrationPlan.swift
│   │   │   └── AppPreferencesStore.swift
│   │   ├── Services/
│   │   │   ├── AppLockService.swift
│   │   │   └── TimeSource.swift
│   │   ├── DesignSystem/             # isi hanya setelah ada kebutuhan nyata
│   │   │   ├── Components/           # UI reusable lintas feature
│   │   │   ├── Styles/               # style/modifier lintas feature
│   │   │   └── Tokens/               # keputusan desain semantik yang stabil
│   │   └── Utilities/
│   ├── Features/
│   │   ├── JournalList/
│   │   ├── JournalEditor/
│   │   ├── JournalDetail/
│   │   ├── MoodPicker/
│   │   └── Settings/
│   ├── Resources/                    # opsional; hanya resource non-Asset Catalog
│   │   ├── Localizable.xcstrings     # dibuat ketika localization dimulai
│   │   └── PrivacyInfo.xcprivacy     # dibuat ketika privacy manifest diperlukan
│   └── Docs/
│       ├── AGENTS.md
│       ├── LEARNING_WORKFLOW.md
│       ├── CODEX_CONTEXT.md
│       ├── IOS_ARCHITECTURE.md
│       ├── WORKPLAN.md
│       ├── FEATURE_ROADMAP.md
│       ├── FOUNDATION_MODELS_GUIDE.md
│       ├── STATUS_CHECKLIST.md
│       └── Features/
├── JournalyTests/
└── JournalyUITests/
```

Diagram di atas menunjukkan tujuan penempatan, bukan perintah membuat seluruh file sekarang. Folder dokumentasi boleh tersedia sejak awal sebagai konteks kerja dan harus dikecualikan dari target aplikasi. Untuk kode implementasi, jangan membuat file atau subfolder kosong hanya untuk memenuhi diagram; pengguna membuatnya ketika langkah work plan benar-benar memerlukannya.

`DesignReferences/` berada di root repository, di luar source root dan target aplikasi, dan bukan runtime asset. Lima PNG langsung di dalam `Yellow/` adalah konsep historis awal; gambar tersebut tetap disimpan sebagai jejak eksplorasi, tetapi memiliki celah konsistensi navigasi. Untuk pekerjaan Sketch baru, mulai dari lima papan di `Yellow/Unified/`.

Papan `Unified/` adalah arah visual kanonis setelah harmonisasi, tetapi tetap bukan specification pixel-perfect: teks kecil hasil generatif dapat keliru. Perilaku, copy, aksesibilitas, dan scope tetap mengikuti dokumen Markdown serta hasil review Sketch. Jangan memasukkan folder ini ke target membership Xcode, menyalinnya ke `Assets.xcassets`, atau membundelnya ke aplikasi.

### UI design system kuning

- Warna utama: warm canvas `#F7F5EF`, surface `#FFFFFF`, journal green `#2F5D50`, primary text `#1D211F`, secondary text `#666B67`, yellow accent `#F2C94C`, dan divider `#E5E2D8`.
- Heading editorial memakai Baskerville Regular; teks fungsi memakai SF Pro. Implementasi akhirnya tetap harus mendukung Dynamic Type dan keterbacaan, bukan mengunci semua ukuran dari mockup.
- Margin horizontal dasar adalah 20 pt, target sentuh minimum 44 × 44 pt, dan spacing mengikuti kelipatan 4/8 pt.
- Empty state dan populated Journal List memakai shell yang sama: judul `Jurnal` di kiri, tombol Search (`magnifyingglass`) dan Settings (`gearshape`) di kanan, serta satu tombol compose berbentuk pensil hijau di kanan bawah.
- Tombol compose membuka sheet `Mau menulis seperti apa?`; tombol itu tidak berubah menjadi tombol plus.
- Search hanya dibuka melalui tombol Search, memiliki navigasi kembali yang jelas, filter yang konsisten, dan tidak menampilkan tombol compose.
- Settings hanya dibuka melalui tombol Settings, memiliki navigasi kembali yang jelas, dan App Lock default-nya nonaktif. Jangan memakai tombol ellipsis sebagai pengganti Settings atau menggambar verifikasi biometrik palsu.
- Hasil Search membuka Journal Detail yang sama dengan item dari Journal List.
- Tombol ellipsis tidak digunakan pada Journal List fase kuning agar makna navigasi tidak ambigu.
- Tombol ellipsis hanya boleh digunakan di Journal Detail untuk action milik satu entry, yaitu Edit dan Delete; tindakan destructive tetap meminta konfirmasi.
- Editor Standar tidak mewajibkan judul, jumlah kata, atau mood. Mode Satu Kalimat membatasi body maksimal 250 karakter dan menampilkan penghitung `jumlah/250` tanpa memotong kelebihan input diam-diam. Memilih 5 Menit langsung memulai timer; pengguna boleh menyimpan/menyelesaikan lebih awal, sedangkan deadline memicu save otomatis bila sesi masih berjalan. Editor menutup hanya setelah save berhasil. Save failure mempertahankan seluruh tulisan dan menawarkan retry.
- Kegagalan save harus mempertahankan seluruh tulisan di editor, menyatakan bahwa save belum berhasil, dan menawarkan retry. Keluar dari dirty editor memerlukan konfirmasi discard.

### Kebijakan asset dan resource

- Pertahankan satu-satunya `Assets.xcassets` bawaan Xcode langsung di source root `Journaly/`, sejajar dengan `JournalyApp.swift` dan `ContentView.swift`.
- Jangan membuat Asset Catalog kedua di `Resources/`, jangan menduplikasi isinya, dan jangan memindahkan katalog bawaan tanpa kebutuhan teknis nyata serta persetujuan eksplisit pengguna.
- Gunakan katalog tersebut untuk App Icon, Accent Color, image asset, dan semantic color asset yang benar-benar dibutuhkan aplikasi.
- `Core/DesignSystem` tidak menggantikan Asset Catalog. Asset Catalog menyimpan resource visual, sedangkan kode pada design system memberi nama/peran semantik dan perilaku UI yang konsisten ketika kebutuhan itu sudah terbukti.
- Folder `Resources/` bersifat opsional untuk resource non-Asset Catalog seperti String Catalog, privacy manifest, data JSON statis, audio, atau template. File di dalam diagram hanyalah calon penempatan dan baru dibuat ketika langkah aktif membutuhkannya.
- Dalam mode belajar, pengguna sendiri yang menambah atau mengubah asset/resource. Agent hanya menjelaskan dan mereview kecuali kontrak belajar kelak diubah secara eksplisit.

### Kebijakan file root aplikasi

`JournalyApp.swift` dan `ContentView.swift` adalah dua pengecualian yang sengaja tetap berada langsung di source root `Journaly/`. Jangan memindahkannya ke `App/`, `Features/`, atau folder lain.

`JournalyApp.swift` bertanggung jawab untuk:

- mendeklarasikan entry point aplikasi dengan `@main`;
- mengelola lifecycle tingkat aplikasi yang benar-benar global;
- membuat composition root/`AppDependencies` ketika dependency nyata sudah dibutuhkan;
- memasang container atau dependency ke SwiftUI environment;
- menampilkan `ContentView` sebagai root view.

`JournalyApp.swift` tidak boleh berisi business rule jurnal, query fitur, formatting UI, atau implementasi layar.

`ContentView.swift` bertanggung jawab untuk:

- menjadi root visual/shell aplikasi;
- memilih root flow tingkat aplikasi, misalnya app lock, onboarding yang kelak disetujui, atau main navigation;
- menyusun feature root tanpa mengambil alih logika internal feature.

`ContentView.swift` tidak boleh menjadi tempat seluruh UI aplikasi, query SwiftData kompleks, aturan domain, logic timer, atau logic Foundation Models. Ketika sebuah bagian mulai memiliki tanggung jawab fitur, pengguna memindahkan bagian tersebut ke folder `Features/<NamaFeature>/`, sementara `ContentView` tetap sebagai penghubung tipis.

Folder `App/` tetap boleh dipakai untuk tipe pendukung seperti `AppDependencies`, `AppRoute`, atau app-level state yang benar-benar diperlukan. Folder tersebut tidak menjadi alasan untuk memindahkan `JournalyApp.swift` maupun `ContentView.swift`.

Keputusan penempatan dua file root ini bersifat final untuk arsitektur saat ini. Perubahan kelak memerlukan persetujuan eksplisit pengguna dan pembaruan dokumen arsitektur terlebih dahulu.

### Kebijakan shared component

Shared component diperlukan, tetapi dibuat berdasarkan reuse nyata—bukan disiapkan semuanya sejak awal.

Urutan keputusan:

1. Gunakan komponen SwiftUI native secara langsung jika sudah memenuhi kebutuhan.
2. Jika komponen hanya dipakai dalam satu feature, simpan di `Features/<FeatureName>/Components/`.
3. Pindahkan ke `Core/DesignSystem/Components/` hanya jika dipakai oleh minimal dua feature yang berbeda dan memiliki makna/perilaku yang sama, atau jika komponen membawa aturan aksesibilitas/brand yang harus konsisten di seluruh aplikasi.
4. Setelah pola muncul berulang dan stabil, ekstrak style/token bersama.

Penempatan kanonis:

- `Features/<FeatureName>/Components/` untuk komponen yang hanya dimiliki satu feature.
- `Core/DesignSystem/Components/` untuk komponen UI lintas feature.
- `Core/DesignSystem/Styles/` untuk `ButtonStyle`, `LabelStyle`, atau `ViewModifier` lintas feature.
- `Core/DesignSystem/Tokens/` untuk keputusan desain semantik yang stabil seperti peran typography, spacing, atau corner radius. Utamakan nilai sistem sebelum membuat token custom.

Subfolder tersebut juga dibuat saat pertama kali dibutuhkan, bukan sebagai kewajiban scaffolding. Komponen feature-specific tetap boleh menggunakan komponen design system; arah dependensinya tidak boleh dibalik sehingga `Core/DesignSystem` bergantung pada sebuah feature.

Yang boleh berada di `Core/DesignSystem`:

- Semantic colors dari Asset Catalog, typography roles, spacing yang benar-benar menjadi keputusan desain, dan reusable styles.
- `ButtonStyle`, `LabelStyle`, atau `ViewModifier` yang dipakai lintas feature.
- Shared feedback presentation seperti error/empty/loading container hanya jika copy dan perilakunya dapat dikonfigurasi tanpa menyembunyikan konteks feature.
- Komponen aksesibilitas bersama yang memastikan label, hit target, atau focus behavior konsisten.

Yang tidak boleh dipindahkan ke shared hanya karena terlihat mirip:

- `JournalEntryRow` jika hanya digunakan oleh Journal List.
- Editor jurnal dan timer yang merupakan perilaku feature.
- View tipis yang sekadar membungkus satu native control tanpa menambahkan semantics, style, atau behavior.
- Komponen dengan banyak boolean configuration seperti `isJournal`, `isAbout`, atau `isTimer`; ini biasanya tanda bahwa beberapa feature berbeda dipaksa masuk ke satu abstraksi.

Aturan kualitas:

- Shared component tidak boleh menyimpan business state global.
- Dependency dan action diberikan secara eksplisit melalui initializer/binding/closure.
- Gunakan nama berdasarkan peran semantik, bukan bentuk sesaat. Contoh: `PrimaryActionButtonStyle`, bukan `GreenRoundedButton`.
- Komponen harus bekerja dengan Dynamic Type, VoiceOver, dark mode, Reduce Motion, dan localization.
- Preview memakai data sintetis. Behavior penting diuji pada model/style logic; alur aksesibilitas dan interaksi diuji lewat UI test bila berisiko.
- Hindari folder global bernama `Helpers` atau `Shared` yang menjadi tempat semua hal. Gunakan `Core/DesignSystem`, `Core/Utilities`, atau folder feature sesuai tanggung jawab.

## 5. Tanggung jawab tiap lapisan

### SwiftUI View

- Menampilkan state dan meneruskan aksi pengguna.
- Menyimpan state presentasi yang benar-benar lokal, seperti sheet terbuka atau fokus field.
- Tidak melakukan operasi SwiftData kompleks.
- Tidak berisi aturan seperti validasi one-line, transisi timer, atau keputusan autosave.

### Feature Model / ViewModel

- Gunakan `@Observable` dan `@MainActor` untuk state yang berinteraksi dengan UI.
- Menerima dependency melalui initializer.
- Mengubah user action menjadi operasi domain/repository.
- Mengekspos state yang eksplisit: loading, content, empty, dan error bila relevan.
- Jangan menjadi “god object”; satu feature model menangani satu alur yang kohesif.

### Domain

- Tipe Swift biasa dan aturan yang tidak bergantung pada UI atau persistence.
- Contoh: aturan one-line, validasi isi kosong, perhitungan sisa waktu, dan urutan entri.
- Utamakan value types dan fungsi deterministik agar mudah diuji.

### Repository

- Mendefinisikan operasi yang dibutuhkan produk, bukan membocorkan detail database.
- Kontrak `JournalRepository` memakai `async throws` agar feature dapat menunggu operasi persistence tanpa mengetahui isolation atau implementasi penyimpanannya. `async` tidak berarti operasi otomatis berjalan di background.
- Operasi JY-201 adalah mengambil seluruh entry, mencari berdasarkan ID, membuat, memperbarui, menghapus berdasarkan ID, serta mencari memakai `JournalSearchCriteria`.
- `find(id:)` mengembalikan optional; ID yang tidak ditemukan adalah hasil baca normal berupa `nil`. Sebaliknya, update/delete terhadap ID yang tidak tersedia melempar `notFound`, sedangkan create dengan ID yang sudah tersedia melempar `duplicateEntry` agar data lama tidak ditimpa diam-diam.
- Create dan update menerima domain `JournalEntry`; delete hanya menerima `UUID` karena data lain tidak diperlukan untuk menghapus target.
- Semua daftar dan hasil pencarian diurutkan menurut `createdAt` terbaru. Edit tidak memindahkan entry lama ke posisi teratas; ID menjadi tie-breaker stabil ketika timestamp sama.
- `JournalSearchCriteria` membawa text query opsional, rentang waktu setengah terbuka `awal termasuk ..< akhir`, dan maksimal satu `Emotion` opsional. Filter aktif digabungkan dengan AND; criteria kosong sama dengan daftar normal.
- Criteria memakai property `query`, `createdAtRange`, dan `emotion` yang semuanya opsional dengan default `nil`. Query kosong atau whitespace-only tidak mengaktifkan filter text.
- Text matching pada fake menggunakan pencocokan locale-aware yang tidak peka kapital/diakritik; teks asli tidak dimodifikasi. Tie-breaker ID membandingkan `uuidString` ascending karena `UUID` tidak memiliki operator urutan langsung.
- Error persistence direpresentasikan sebagai `JournalRepositoryError`: `duplicateEntry`, `notFound`, `readFailed`, `createFailed`, `updateFailed`, dan `deleteFailed`. Error konkret SwiftData tidak bocor melalui kontrak.
- `JournalRepository`, error repository, search criteria, dan domain value yang melintasi boundary concurrency harus memenuhi `Sendable`; ini adalah pemeriksaan keamanan concurrency dan bukan pengiriman data melalui jaringan.
- Protocol dibuat pada boundary yang benar-benar perlu diganti atau diuji, bukan untuk setiap tipe.
- Desain lengkap dan strategi fake/test JY-201 berada pada `JY_201_REPOSITORY_CONTRACT.md`.

### SwiftData implementation

- Menangani `ModelContainer`, `ModelContext`, mapping model, fetch, save, delete, dan migration.
- Persistence model tidak dipakai sebagai state UI lintas seluruh aplikasi jika hal itu membuat UI bergantung pada detail storage.
- Gunakan in-memory configuration untuk integration test dan preview.

## 6. Model data awal

### Domain `JournalEntry`

```text
id: UUID
title: String?
body: String
kind: EntryKind
emotion: Emotion?
createdAt: Date
updatedAt: Date
timedSession: TimedSession?
```

`EntryKind`:

- `standard`
- `oneLine`
- `timedFiveMinutes`

`TimedSession` menyimpan waktu mulai dan, bila sesi berakhir, waktu selesai/durasi. `endedAt` boleh lebih awal daripada deadline ketika pengguna memilih Simpan/Selesai, tetapi tidak boleh lebih awal daripada `startedAt`. Sisa waktu harus dihitung dari waktu absolut, bukan mengandalkan jumlah tick timer, sehingga tetap benar setelah background atau suspend. Metadata sesi berakhir tidak menghasilkan completed screen. Feature model memakai alur save yang sama untuk penyelesaian awal maupun deadline dan hanya menutup editor setelah repository mengonfirmasi save berhasil; kegagalan mempertahankan isi dan menyediakan retry.

Title bersifat opsional dan terpisah dari body. Daftar menampilkan title ketika tersedia; jika kosong, daftar memakai cuplikan body sebagai identitas isi tanpa mengubah teks asli pengguna.

Untuk `EntryKind.oneLine`, kalimat pengguna adalah body sumber kebenaran dan title selalu `nil`. Jangan menyalin kalimat yang sama ke title atau menyimpan judul sintetis berbasis tanggal; tanggal tetap berasal dari `createdAt`, sedangkan daftar/detail menyajikan body sebagai identitas utama. JY-500 menetapkan maksimum 250 karakter yang dirasakan pengguna, penghitung `jumlah/250`, serta penanganan paste/newline yang tidak memotong atau menghilangkan input secara diam-diam.

`JournalEntry` adalah `nonisolated` value type dengan `UUID` yang diberikan caller agar deterministic pada test. Throwing initializer menjaga invariant dan memakai nested `JournalEntry.ValidationError`: `emptyContent`, `updatedBeforeCreated`, `unexpectedTimedSession`, `missingTimedSession`, `unfinishedTimedSession`, dan `unexpectedTitle`. Minimal title atau body harus non-whitespace; title whitespace-only dinormalisasi menjadi `nil`, sedangkan teks non-empty disimpan tanpa perubahan casing. Standard/one-line wajib memiliki `timedSession == nil`; one-line juga wajib memiliki title `nil`; timed entry wajib memiliki session dengan `endedAt`.

### Persistence model

Gunakan identifier string stabil untuk enum yang disimpan. Jangan menyimpan localized display text sebagai nilai persistence karena label dapat berubah ketika bahasa aplikasi berubah.

Mulai dengan schema version pertama walaupun model masih sederhana. Setiap perubahan schema setelah data nyata tersimpan harus disertai migration plan atau bukti lightweight migration yang aman.

## 7. State management dan navigation

- Gunakan local `@State` untuk presentation state yang hanya dimiliki satu view.
- Gunakan `@Binding` untuk state yang dimiliki parent.
- Gunakan `@Observable` untuk feature state yang memiliki perilaku dan dependency.
- Jangan memakai singleton mutable sebagai source of truth.
- Gunakan `NavigationStack` dan typed destination bila navigation mulai memiliki lebih dari satu jalur.
- Jangan membuat global router sebelum kebutuhan navigation membuktikannya.

### Pencarian jurnal lokal

- Pencarian menjadi bagian dari `Features/JournalList/`, bukan feature global baru, karena hasilnya adalah cara lain menampilkan dan membuka entry pada arsip yang sama.
- Gunakan native SwiftUI search presentation seperti `.searchable` selama memenuhi UX/accessibility yang disetujui.
- Feature model memiliki presentation state yang eksplisit: query, filter tanggal, filter mood, riwayat, searching bila operasi async, results, no results, dan recoverable error.
- `JournalRepository` menyediakan operasi search/filter berbasis tipe domain. Implementasi SwiftData menangani predicate/sort tanpa membocorkan model persistence ke View.
- Text search mencocokkan body dan optional title. Normalisasi bersifat locale-aware, case-insensitive, dan diacritic-insensitive tanpa mengubah teks asli.
- Filter tanggal membandingkan timestamp, bukan string tanggal yang sudah dilokalkan. Versi pertama memakai paling banyak satu filter emotion aktif dengan raw identifier stabil, bukan localized display label.
- Kombinasi dasar menggunakan logika jelas: text query **dan** filter tanggal **dan** filter mood aktif. Jangan membuat query-builder atau ekspresi AND/OR bebas pada scope kuning.
- Empty query tanpa filter mengembalikan daftar normal. Sort hasil memakai `createdAt` terbaru lebih dulu dan ID sebagai stable tie-breaker; `updatedAt` tidak mengubah posisi kronologis entry.
- Riwayat hanya mencatat query non-empty yang benar-benar dikirim, bukan setiap keystroke. Storage kecil khusus history boleh dibuat saat JY-303 memerlukannya; jangan memasukkan history ke model `JournalEntry`.
- History disimpan lokal, dibatasi sesuai keputusan produk, dapat dihapus satu per satu/seluruhnya, dan dilindungi app lock seperti metadata jurnal lain.
- Jangan log query, filter, result count yang dapat mengungkap kebiasaan sensitif, atau snippet hasil.
- Jangan menambahkan debounce, indexing custom, atau background preprocessing sebelum profiling menunjukkan kebutuhan. Dataset besar dan performa predicate harus tetap diuji.

### Pengaturan dan app lock

- Implementasikan UI/boundary ini pada `JY-700–JY-702`; keberadaan folder `Features/Settings/` tidak menandakan milestone selesai.
- UI Pengaturan berada di `Features/Settings/`; jangan menaruh seluruh form, autentikasi, dan preference mutation di `ContentView.swift`.
- Gunakan native `Form`/grouped list, `Toggle`, `Picker`, navigation, sheet, dan confirmation dialog selama memenuhi kebutuhan.
- `AppPreferences` memodelkan hanya pilihan non-secret yang dibutuhkan: app lock enabled, relock interval, dan default entry mode. Search history tetap dimiliki boundary pencarian.
- `AppPreferencesStore` menyimpan preference lokal dan dapat diganti fake/in-memory pada test. Jangan menggunakan `UserDefaults.standard` secara tersebar dari banyak View.
- Status unlock/authenticated bukan preference permanen. Ia merupakan runtime state yang diputuskan oleh lifecycle, time source, dan `AppLockService`.
- `Kunci Journaly` default mati. Enable dan disable sama-sama meminta `deviceOwnerAuthentication` melalui service; preference berubah hanya setelah success.
- UI menggunakan label generik `Kunci Journaly` dan copy “Face ID, Touch ID, atau kode perangkat” sesuai kemampuan aktual; jangan mengasumsikan biometrik tertentu tersedia.
- Relock interval memakai stable value immediate/1/5/15 menit. Evaluasi expiry menggunakan timestamp/clock injectable, bukan timer UI yang berjalan terus.
- Saat app menjadi inactive, pasang privacy cover sebelum snapshot sistem. Perlindungan snapshot berlaku untuk tampilan sensitif tanpa toggle dan tidak menunggu reauthentication timeout.
- Default entry mode adalah ask every time. Perubahan ke standard/oneLine/timedFiveMinutes hanya memengaruhi create flow berikutnya, bukan entry yang sudah ada.
- Penghapusan search history memakai confirmation yang proporsional, tidak menghapus journal entry, dan menjelaskan scope tindakan.
- Informasi penyimpanan lokal/privasi tidak boleh mengklaim data terenkripsi hanya karena app lock aktif. Version/build dibaca dari metadata bundle, bukan hard-coded.
- Tampilan mengikuti system appearance, Dynamic Type, contrast, dan Reduce Motion; jangan membuat theme/font picker pada scope kuning.
- State yang harus dapat diuji: loading preference, lock off/on, authenticating, enable/disable success, cancel, failure, unavailable/locked out, interval selection, history clear success/failure, dan info/about.

## 8. Dependency injection

Gunakan manual composition root melalui `AppDependencies`. File pendukung tersebut berada di `App/AppDependencies.swift`, sedangkan pembuatannya dipanggil dari `JournalyApp.swift` yang tetap berada di source root:

```text
ModelContainer
  → SwiftDataJournalRepository
  → feature models
  → SwiftUI views
```

Dependency yang perlu dikontrol dalam test:

- `JournalRepository`
- time source/clock untuk timer
- app lock/authentication service
- app preferences store
- UUID/date generator bila test membutuhkan hasil deterministik

Jangan membuat protocol untuk komponen yang tidak perlu diganti.

## 9. Privacy dan security

- Tahap pertama local-only dan tidak membutuhkan akun atau backend.
- Jangan log isi jurnal, teks About, mood, maupun cuplikan teks. Log hanya event teknis yang aman, misalnya “save failed”, dengan error yang tidak mengandung payload pengguna.
- Jangan log query pencarian, filter tanggal/mood, riwayat, snippet hasil, atau istilah no-result karena semuanya dapat mengungkap isi/minat sensitif.
- `LocalAuthentication` dapat mengunci tampilan aplikasi, tetapi app lock UI saja bukan pengganti enkripsi database. Jangan mengklaim bahwa Face ID otomatis mengenkripsi SwiftData.
- Jangan menulis algoritma kriptografi sendiri. Bila enkripsi database tingkat aplikasi kelak dibutuhkan, buat threat model dan evaluasi solusi yang teruji terlebih dahulu.
- Gunakan Keychain hanya untuk secret kecil atau material kunci yang sesuai.
- Tentukan kebijakan backup/iCloud sebelum beta publik; local-only tidak selalu sama dengan “tidak ikut device backup”.
- Tambahkan `PrivacyInfo.xcprivacy` sesuai penggunaan API dan data. Jika data hanya diproses di perangkat dan tidak dikirim keluar, dokumentasikan fakta tersebut dengan jelas.
- Semua fitur cloud, analytics, crash reporting pihak ketiga, sharing, dan AI memerlukan privacy review baru.
- Screenshot, preview, fixture, dan UI test harus memakai data fiktif.

## 10. Prinsip engineering yang harus dijaga

### Sederhana dan terarah

- **KISS:** pilih solusi paling sederhana yang memenuhi kebutuhan nyata.
- **YAGNI:** jangan membangun abstraksi atau fitur untuk masa depan yang belum terjadwal.
- **DRY:** hindari duplikasi pengetahuan atau aturan bisnis. Jangan memaksakan reuse hanya karena dua potongan kode terlihat mirip; abstraksikan setelah pola dan alasan perubahannya benar-benar sama.
- **Rule of Three:** jangan melakukan generalisasi hanya karena dua bagian kode terlihat mirip.

### Batas tanggung jawab

- **Single responsibility:** setiap tipe memiliki alasan perubahan yang jelas.
- **Separation of concerns:** UI, aturan produk, persistence, dan service sistem tidak bercampur.
- **Dependency inversion di boundary:** feature bergantung pada kontrak repository/service, bukan implementasi database atau autentikasi.
- **Composition over inheritance:** gunakan komposisi view, value types, protocol, dan dependency injection.

### Data dan state

- Satu source of truth untuk setiap state.
- Hindari state turunan yang disimpan bila bisa dihitung.
- Modelkan state tidak valid agar sulit direpresentasikan.
- Jangan memakai force unwrap untuk data pengguna atau hasil persistence.
- Error harus ditangani secara eksplisit dan memiliki jalur pemulihan yang masuk akal.

### Concurrency

- Aktifkan Swift 6 strict concurrency.
- UI state berada di `@MainActor`.
- Gunakan structured concurrency; hindari detached tasks tanpa alasan kuat.
- Jangan membagikan mutable state lintas actor.
- Cancellation bukan error fatal; feature harus dapat menangani user meninggalkan layar.

### Evolusi data

- Perlakukan schema persistence sebagai kontrak yang harus dimigrasikan.
- ID bersifat stabil.
- Pisahkan identifier persistence dari string yang dilokalkan.
- Operasi save/delete harus memiliki test untuk success dan failure.

### UX quality

- Gunakan native controls sebelum membuat custom control.
- Dukung Dynamic Type, VoiceOver, dark mode, Reduce Motion, dan ukuran tap yang memadai.
- Jangan hanya menggunakan warna untuk menyampaikan mood/status.
- Jangan memblokir user dengan animasi atau onboarding panjang sebelum dapat menulis.
- Bahasa error tidak menyalahkan pengguna.
- Shared component hanya dibuat ketika memenuhi kebijakan reuse pada bagian struktur folder; jangan membuat design system lengkap sebelum pola visualnya tervalidasi.

### Quality assurance

- Setiap bug yang bisa direproduksi mendapat regression test bila wajar.
- Domain rule diuji dengan unit test.
- Repository diuji dengan SwiftData in-memory store.
- Alur kritis diuji melalui UI test.
- Build warning baru dianggap pekerjaan yang harus diselesaikan, bukan diabaikan.

## 11. Testing strategy

Testing bukan phase yang hanya dikerjakan di akhir. Test yang relevan dibuat bersama kode production pada setiap langkah work plan.

### Kebijakan unit test

- Gunakan Swift Testing untuk unit dan integration test baru.
- Gunakan pola Arrange–Act–Assert agar maksud test mudah dibaca.
- Uji behavior dan kontrak publik, bukan detail implementasi private atau cara SwiftUI merender komponen internalnya.
- Setiap aturan domain memiliki happy path, boundary case, dan failure case yang relevan.
- Setiap bug yang diperbaiki mendapat regression test bila dapat diuji secara deterministik.
- Dependency eksternal seperti repository, clock, UUID/date generator, dan authentication diganti fake/stub melalui dependency injection.
- Unit test harus cepat, terisolasi, tidak memakai network, tidak bergantung urutan test, dan tidak menunggu waktu nyata.
- Hindari mengejar angka coverage semata. Coverage dipakai untuk menemukan area tidak teruji, sedangkan target utamanya adalah behavior berisiko.
- Jangan menggunakan isi jurnal nyata sebagai fixture. Gunakan data sintetis yang jelas fiktif.
- Satu test sebaiknya menjelaskan satu behavior. Gunakan parameterized test untuk banyak input dengan aturan yang sama.

### Unit test dengan Swift Testing

- Validasi standard entry.
- One-line normalization/validation.
- Timer menggunakan fake clock/time source.
- Emotion opsional pada domain; UI menampilkannya sebagai mood/suasana.
- Sorting dan date grouping.
- Search normalization, kombinasi query/filter, history deduplication/order/clear, dan no-result state.
- App preference defaults/mapping, relock interval expiry, enable/disable authentication transitions, dan default-mode behavior.
- Feature model success, empty, error, dan cancellation.

### Integration test

- SwiftData in-memory CRUD.
- Fetch order.
- Update tidak mengubah `createdAt`.
- Delete benar-benar menghilangkan entry.
- Schema/migration smoke test.
- Search body/optional title, filter timestamp/mood, stable newest-first order, dan dataset besar sintetis.
- App preference persistence/relaunch serta search-history clear boundary tanpa mengubah journal entry.

### UI test dengan XCTest/XCUIAutomation

- Empty state → membuat standard entry → entry tampil.
- Edit entry.
- Delete dan confirmation.
- Search by text, apply/clear date and mood filters, open result, recent history, serta no-result recovery.
- Simpan tanpa mood.
- Simpan dengan mood.
- One-line tidak menerima bentuk yang melanggar aturan produk.
- Timer tetap konsisten setelah app background/foreground sebisa mungkin diuji.
- App lock success, cancellation, dan fallback.
- Settings lock toggle on/off, relock picker, mode awal, history clear confirmation, local-storage/privacy info, dan version display.

### Pembagian tanggung jawab test

```text
Banyak dan cepat     → unit test domain + feature model
Lebih sedikit        → integration test repository + SwiftData
Paling sedikit       → UI test untuk alur kritis pengguna
```

Swift Testing digunakan untuk unit/integration test. XCTest/XCUIAutomation tetap digunakan untuk UI dan performance test.

## 12. Future on-device Foundation Models architecture

Bagian ini adalah keputusan masa depan dan tidak boleh diimplementasikan sebelum MVP kuning selesai.

- Gunakan framework Apple `FoundationModels` dan `SystemLanguageModel.default`.
- Semua inference dilakukan on-device. Jangan menambahkan OpenAI, Anthropic, Gemini, atau cloud LLM sebagai fallback.
- Core journal dapat tetap menargetkan iOS 17. Saat fitur AI ditambahkan, lindungi penggunaan framework/API dengan availability checks untuk OS dan perangkat yang kompatibel, atau ambil keputusan produk terpisah untuk menaikkan deployment target. Jangan menaikkan target MVP sekarang hanya demi fitur AI masa depan.
- Sebelum menampilkan fitur AI, periksa `SystemLanguageModel.availability`, dukungan locale/bahasa, dan kesiapan model.
- Jika perangkat tidak eligible, Apple Intelligence tidak aktif, model belum siap, atau bahasa tidak didukung, tampilkan unavailable state yang jelas tanpa mengunggah data keluar perangkat.
- Bungkus framework di boundary seperti `JournalIntelligenceService` agar domain dan UI tidak bergantung langsung pada session/model API.
- Gunakan structured output/`@Generable` bila hasil perlu disimpan sebagai tipe Swift, bukan melakukan parsing teks bebas.
- Hormati context size. Ringkasan arsip besar harus bertahap dan selalu mempertahankan referensi ke entry sumber.
- Prompt dan behavior harus diuji ulang ketika versi model OS berubah.
- Output AI tidak boleh mendiagnosis kondisi mental dan harus dapat dihapus pengguna.
- Tambahkan test dengan fake intelligence service. Automated test tidak boleh bergantung pada model nyata yang availability dan output-nya nondeterministik.

## 13. Definition of Done global

Sebuah langkah dinyatakan selesai jika:

- Acceptance criteria terpenuhi.
- Project build pada simulator target.
- Test baru dan test terkait lulus.
- Perubahan aturan domain atau perbaikan bug memiliki unit/regression test yang relevan.
- Tidak ada warning baru yang dapat ditindaklanjuti.
- VoiceOver label dan Dynamic Type diperiksa untuk UI baru.
- Tidak ada data pengguna pada log atau fixture.
- Dokumentasi diperbarui jika keputusan atau scope berubah.
- Perubahan hanya mencakup scope langkah aktif.

## 14. Referensi resmi

- SwiftUI app model: https://developer.apple.com/documentation/technologyoverviews/swiftui
- Managing model data and Observation: https://developer.apple.com/documentation/SwiftUI/Managing-model-data-in-your-app
- SwiftData `ModelContainer`: https://developer.apple.com/documentation/swiftdata/modelcontainer
- SwiftData `ModelContext`: https://developer.apple.com/documentation/swiftdata/modelcontext
- Swift 6 strict concurrency: https://developer.apple.com/documentation/Swift/AdoptingSwift6
- Swift Testing: https://developer.apple.com/documentation/testing
- XCTest and UI testing: https://developer.apple.com/documentation/xctest
- Local Authentication: https://developer.apple.com/documentation/localauthentication
- Keychain protected by Face ID/Touch ID: https://developer.apple.com/documentation/localauthentication/accessing-keychain-items-with-face-id-or-touch-id
- OSLog privacy: https://developer.apple.com/documentation/os/oslogprivacy
- Accessibility fundamentals: https://developer.apple.com/documentation/SwiftUI/Accessibility-fundamentals
- Privacy manifest: https://developer.apple.com/documentation/bundleresources/privacy-manifest-files
- App privacy details: https://developer.apple.com/app-store/app-privacy-details/
- Foundation Models: https://developer.apple.com/documentation/FoundationModels
- `SystemLanguageModel`: https://developer.apple.com/documentation/FoundationModels/SystemLanguageModel
- Wrapping UIKit views in SwiftUI: https://developer.apple.com/documentation/swiftui/uiviewrepresentable
