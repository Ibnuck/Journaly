# Journaly — Executable iOS Work Plan

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md` sampai selesai sebelum memilih atau mengerjakan langkah pada dokumen ini.

Dokumen ini dibuat agar dapat diberikan kepada Codex sebagai rencana implementasi. Kerjakan langkah secara berurutan. Jangan mengerjakan langkah berikutnya sebelum acceptance criteria langkah aktif terpenuhi.

## Cara memberi tugas kepada Codex

Gunakan pola berikut:

> Baca `AGENTS.md` root, `Journaly/Docs/AGENTS.md`, `LEARNING_WORKFLOW.md`, konteks, arsitektur, workplan, guide terkait, dan status. Ajarkan hanya satu micro-step dari `[ID langkah]`. Aku yang mengetik dan mengubah kode; jangan edit source atau memberi satu file/fitur untuk dicopy-paste. Jelaskan konsep, analogi, alasan, instruksi, hasil, cara mengecek, dan checkpoint. Tunggu hasilku sebelum lanjut. Jangan jalankan Git, build, test, atau simulator tanpa izin eksplisit.

Setiap perubahan aturan produk atau perbaikan bug harus menyertakan unit/regression test pada langkah yang sama. Jangan menunda seluruh unit test sampai Phase 9.

Seluruh fase pada dokumen ini adalah silabus teknis. Agent wajib mengubah setiap ID menjadi rangkaian micro-step sesuai `LEARNING_WORKFLOW.md`; agent tidak mengimplementasikannya untuk pengguna.

Jika Codex menemukan keputusan produk terbuka yang mengubah UX atau data model, Codex harus berhenti pada bagian tersebut dan meminta keputusan pengguna. Codex tetap boleh menyelesaikan bagian lain yang tidak bergantung pada keputusan itu.

## Checkpoint Git antar-ID

- Setelah **seluruh ID implementasi aktif** memenuhi acceptance criteria dan bukti verifikasi relevan tersedia, lakukan `review changes → stage → commit → push → pull request ke dev` sebelum memulai ID berikutnya.
- Desain/specification yang disetujui, dokumentasi antara, atau implementasi parsial belum menyelesaikan ID dan tidak memicu pull request. Commit antara tetap boleh dilakukan pada branch aktif.
- Gunakan Source Control Xcode sebagai jalur utama. Semua perubahan satu scope boleh dipilih/stage sekaligus setelah daftar file dan diff diperiksa.
- Setelah pull request ID selesai diterima ke `dev`, perbarui local `dev`, lalu buat branch `feature/<id>-<scope>` berikutnya dari `dev`.
- Jangan meminta pengguna mengulangi tindakan Git atau verifikasi yang sudah dikonfirmasi selesai. Bila workspace lokal tampak berbeda, diagnosis sebagai masalah state/sinkronisasi tanpa menghapus fakta yang diberikan pengguna.
- Setelah satu ID implementasi memenuhi acceptance criteria dan bukti verifikasi relevan tersedia, selesaikan alur `review changes → stage → commit → push → pull request ke dev` sebelum memulai ID berikutnya.
- Gunakan antarmuka Source Control Xcode sebagai jalur utama karena pengguna bekerja melalui Xcode. Terminal hanya menjadi alternatif atas permintaan pengguna atau ketika operasi tidak tersedia dengan jelas di Xcode.
- Semua perubahan boleh dipilih/stage sekaligus bila daftar file dan diff sudah diperiksa serta seluruhnya termasuk satu scope. Jangan memakai `Stage All` untuk memasukkan perubahan lain yang tidak terkait.
- Setelah pull request diterima ke `dev`, perbarui local `dev`, lalu buat branch `feature/<id>-<scope>` berikutnya dari `dev` tersebut. Stacked branch/PR hanya dipakai bila pengguna sengaja memilih workflow itu dan memahami konsekuensinya.

## Jalur pembelajaran pendukung

Jalur berikut berjalan berdampingan dengan ID implementasi dan tidak mengubah status fitur menjadi selesai. Detail materinya berada pada `LEARNING_WORKFLOW.md` bagian “Kurikulum pembelajaran end-to-end”.

- `LRN-010 — Terminal fundamentals`: path, navigasi folder, output/error, permission, dan keamanan perintah.
- `LRN-020 — Git foundations`: working tree, staging, commit, branch, remote, push/pull/fetch, conflict, `.gitignore`, dan recovery aman.
- `LRN-030 — Sketch and product design`: user flow, screen/state inventory, native iOS pattern, design system, rekonstruksi referensi di Sketch, export, dan review.
- `LRN-040 — Xcode orientation`: project/target/scheme, target membership, build setting, signing, capability, test target, dan diagnostics.
- `LRN-050 — Engineering quality`: debugging, automated test, manual QA, accessibility, localization, privacy, security, dan performance.
- `LRN-060 — Documentation literacy`: membaca API resmi, availability, mengevaluasi sumber, serta mencatat keputusan dan asumsi.
- `LRN-070 — Delivery`: versioning, archive, TestFlight, App Store metadata, privacy disclosure, dan release review.
- `LRN-080 — Responsible on-device AI`: hanya aktif setelah gate Foundation Models terpenuhi.

Materi dipilih saat relevan dan dipecah menjadi micro-step. Git dasar dan orientasi Xcode dilakukan sebelum perubahan kode pertama yang bermakna. Rekonstruksi serta review desain Sketch untuk alur kuning dilakukan sebelum UI kuning diterjemahkan ke SwiftUI.

## Milestone

- **M0 — Foundation:** proyek dapat dibangun dan arsitektur dasar tersedia.
- **M1 — Core journal:** CRUD dan pencarian jurnal standar bekerja secara lokal.
- **M2 — Yellow modes:** mood, one-line, dan timer lima menit bekerja.
- **M3 — Privacy hardening:** app lock, perlindungan tampilan sensitif, dan halaman Pengaturan tersedia.
- **M4 — Release candidate:** aksesibilitas, testing, privacy review, dan packaging selesai.

## Phase 0 — Product and project decisions

### JY-000 — Konfirmasi keputusan pembuka

Tujuan: memastikan scaffolding tidak dibuat dengan identifier atau target yang salah.

Keputusan yang perlu dikonfirmasi pengguna:

- Nama produk dan nama project Xcode.
- Bundle identifier.
- Deployment target; rekomendasi iOS 17+.
- Bahasa awal: Indonesia saja atau Indonesia + Inggris.
- App lock tidak harus menjadi fitur pertama, tetapi implementasi serta halaman Pengaturan wajib tersedia sebelum beta publik; aktivasi pengguna default mati.

Acceptance criteria:

- Keputusan dicatat pada `CODEX_CONTEXT.md`.
- Tidak ada project Xcode dibuat sebelum nama project, bundle identifier, dan deployment target jelas.

### JY-001 — Tentukan kontrak UX minimum

Tujuan: menghilangkan ambiguitas yang memengaruhi model data dan editor.

Putuskan:

- Entri memiliki title opsional yang terpisah dari body; body tetap area menulis utama dan title kosong valid.
- One-line menyimpan body tanpa title, membatasi maksimum `250` karakter yang dipersepsikan pengguna (`String.count`), tidak menerima newline sebagai isi tersimpan, dan UI menampilkan penghitung `jumlah/250`.
- Definisi one-line: satu kalimat/entry singkat maksimal 250 karakter, disimpan sebagai body dengan title `nil`, memakai penghitung `jumlah/250`, dan tidak memotong kelebihan input secara diam-diam.
- Daftar awal mood dan apakah dapat memilih lebih dari satu.
- Perilaku timer lima menit: memilih mode langsung memulai timer tanpa ready state; pengguna boleh memilih Selesai/Simpan lebih awal dan `endedAt` mencatat waktu aktual. Jika tidak diselesaikan lebih awal, deadline memicu save otomatis dan editor menutup hanya setelah save berhasil, tanpa completed screen. Save failure mempertahankan tulisan dan menawarkan retry.
- Perilaku timer lima menit: memilih mode langsung memulai timer tanpa ready state. Pengguna boleh menyelesaikan sesi lebih awal melalui Simpan/Selesai; jika tidak, deadline memicu save otomatis. Kedua jalur menutup editor hanya setelah save berhasil, tanpa completed screen. Save failure mempertahankan tulisan dan menawarkan retry.
- Perilaku draft/autosave.
- Mode awal default `Tanyakan setiap kali`; Settings kelak dapat memilih Standard, Satu Baris, atau 5 Menit untuk create flow berikutnya.
- Pilihan filter tanggal sederhana serta batas jumlah/retention riwayat pencarian lokal.

Acceptance criteria:

- Setiap keputusan memiliki contoh perilaku.
- Keputusan dicatat pada `CODEX_CONTEXT.md` dan, bila teknis, `IOS_ARCHITECTURE.md`.

## Phase 1 — Project foundation

### JY-100 — Buat project iOS

Tujuan: membuat project SwiftUI minimal yang reproducible.

Implementasi:

- Buat iOS App project menggunakan SwiftUI dan Swift.
- Pertahankan `JournalyApp.swift` dan `ContentView.swift` langsung di source root `Journaly/`; jangan memindahkan keduanya ke folder lain.
- Gunakan latest stable Xcode.
- Atur deployment target hasil JY-000.
- Aktifkan Swift 6 language mode dan strict concurrency.
- Tambahkan unit test target dan UI test target.
- Jangan tambahkan dependency pihak ketiga.

Acceptance criteria:

- `JournalyApp.swift` menjadi entry point tipis dan membuka `ContentView` sebagai root view.
- `JournalyApp.swift` dan `ContentView.swift` tetap berada langsung di source root.
- Ketika pengguna memberikan izin verifikasi, root view dapat dibuka pada simulator yang disepakati.
- Build Debug berhasil tanpa warning yang dapat ditindaklanjuti.
- Satu smoke unit test dan satu smoke UI test lulus.

Verifikasi:

- Jelaskan alasan build/test diperlukan dan minta izin eksplisit pengguna.
- Setelah diizinkan, pengguna diutamakan menjalankan build app target dan seluruh test target sendiri.

### JY-101 — Buat composition root dan struktur feature-first

Tujuan: menyiapkan batas arsitektur tanpa membuat abstraksi kosong berlebihan.

Implementasi:

- Tambahkan `AppDependencies` di `App/AppDependencies.swift` sebagai composition root ketika dependency nyata pertama dibutuhkan.
- Hubungkan composition root dari `JournalyApp.swift` tanpa memindahkan file tersebut.
- Pertahankan `ContentView.swift` sebagai root shell tipis di source root.
- Gunakan folder App, Core/Domain, Core/Persistence, Core/Services, dan Features/JournalList sesuai kebutuhan langkah; jangan membuat tipe atau subfolder kosong hanya untuk memenuhi tree.
- Pertahankan `Assets.xcassets` bawaan Xcode langsung di source root dan jangan membuat Asset Catalog kedua di `Resources/`.
- Gunakan `Resources/` hanya ketika resource non-Asset Catalog benar-benar dibutuhkan.
- Tambahkan preview/test dependency yang menggunakan persistence in-memory ketika diperlukan.
- Jangan membuat shared UI component pada langkah ini. Isi `Core/DesignSystem/Components`, `Styles`, atau `Tokens` ketika reuse lintas feature atau kebutuhan konsistensi aksesibilitas/brand pertama benar-benar terbukti.

Acceptance criteria:

- Root app menerima dependency dari satu tempat.
- `JournalyApp.swift` dan `ContentView.swift` tetap di source root dan memiliki tanggung jawab sesuai `IOS_ARCHITECTURE.md`.
- Tidak ada singleton mutable global.
- Project tetap build dan smoke test tetap lulus.
- Tidak ada wrapper UI abstrak yang belum memiliki consumer nyata.

### JY-102 — Tambahkan resource dan aturan privasi dasar

Tujuan: mencegah kebocoran data sejak awal.

Implementasi:

- Tambahkan String Catalog di `Resources/` ketika localization mulai dikerjakan; jangan membuat katalog asset baru untuk keperluan ini.
- Gunakan `Assets.xcassets` yang sudah ada untuk App Icon, Accent Color, image asset, dan semantic color asset.
- Siapkan kategori `Logger` teknis tanpa payload jurnal.
- Tambahkan `PrivacyInfo.xcprivacy` yang valid sesuai API aktual yang digunakan.
- Dokumentasikan larangan mencatat journal body, mood, dan About text.

Acceptance criteria:

- Tidak ada contoh isi jurnal di production log.
- Privacy manifest dapat diproses oleh build.
- Teks UI awal berasal dari resource yang dapat dilokalkan.

Milestone M0 selesai jika JY-100 sampai JY-102 memenuhi Definition of Done.

## Phase 2 — Domain and persistence

### JY-200 — Definisikan domain model

Tujuan: membentuk bahasa produk yang stabil dan testable.

Implementasi:

- Tambahkan `JournalEntry`, `EntryKind`, `Emotion`, dan `TimedSession` sesuai keputusan JY-001.
- Gunakan stable IDs dan value types.
- Tambahkan aturan validasi sebagai fungsi domain, bukan di View.

Acceptance criteria:

- Standard entry valid dengan mood maupun tanpa mood.
- Entry hanya valid jika minimal title atau body memiliki karakter non-whitespace; title whitespace-only dinormalisasi menjadi `nil` tanpa mengubah casing/isi teks non-empty.
- `updatedAt` tidak boleh lebih awal daripada `createdAt`.
- Standard dan one-line tidak boleh membawa `TimedSession`; timed entry wajib membawa sesi yang sudah berakhir.
- Entry `oneLine` merepresentasikan kalimat sebagai body dan tidak menyimpan title atau judul sintetis; batas satu kalimat/newline tetap diimplementasikan pada JY-500.
- One-line dan timed entry dapat direpresentasikan tanpa state kontradiktif.
- Unit test untuk invariant model lulus.

### JY-201 — Definisikan repository contract

Tujuan: memisahkan feature dari detail SwiftData.

Operasi minimum:

- Gunakan kontrak `async throws`; keputusan ini tidak berarti operasi otomatis berjalan di background.
- Mengambil seluruh entry menurut `createdAt` terbaru dengan ID sebagai tie-breaker stabil.
- Mengambil entry berdasarkan ID sebagai optional; hasil tidak ditemukan menghasilkan `nil`.
- Membuat entry baru; ID duplikat ditolak dengan `duplicateEntry` dan tidak menimpa data lama.
- Memperbarui entry; ID yang tidak tersedia ditolak dengan `notFound`.
- Menghapus berdasarkan `UUID`; ID yang tidak tersedia ditolak dengan `notFound`.
- Mencari entry berdasarkan `JournalSearchCriteria` yang membawa text query opsional, rentang waktu setengah terbuka, dan paling banyak satu `Emotion` opsional.
- Criteria memakai `query`, `createdAtRange`, dan `emotion` opsional dengan default `nil`; query `nil`, kosong, atau whitespace-only berarti filter text tidak aktif.
- Gabungkan seluruh filter aktif dengan AND. Criteria kosong sama dengan mengambil seluruh entry.
- Representasikan kegagalan secara eksplisit melalui `JournalRepositoryError`: `duplicateEntry`, `notFound`, `readFailed`, `createFailed`, `updateFailed`, dan `deleteFailed`.
- Tambahkan fake berbasis memory pada test target; jangan memasukkan SwiftData atau tipe SwiftUI pada JY-201.

Acceptance criteria:

- Contract memakai tipe domain.
- Error persistence direpresentasikan secara eksplisit.
- Tidak ada tipe SwiftUI di repository.
- `JournalRepository`, `JournalEntry`, `EntryKind`, `Emotion`, `TimedSession`, search criteria, error, dan nilai lain yang melintasi concurrency boundary memenuhi kebutuhan `Sendable` Swift 6.
- Fake diuji untuk empty state, create/fetch order, duplicate ID, find optional, update/delete success dan `notFound`, serta kombinasi text/date/emotion search.
- Text matching pada fake tidak peka kapital atau diakritik, menganggap query kosong/whitespace-only sebagai filter nonaktif, dan tidak mengubah teks asli.
- Rincian desain yang disetujui berada pada `JY_201_REPOSITORY_CONTRACT.md`.

### JY-202 — Implementasikan SwiftData store

Tujuan: membuat local persistence yang dapat dimigrasikan dan diuji.

Implementasi:

- Buat persistence model, schema version pertama, model container, dan repository implementation.
- Mapping domain ↔ persistence berada di persistence layer.
- Sediakan konfigurasi on-disk untuk app dan in-memory untuk test/preview.

Acceptance criteria:

- CRUD integration test lulus.
- Urutan terbaru konsisten.
- Update menjaga `createdAt` dan mengubah `updatedAt`.
- Delete menghilangkan entry.
- Tidak ada data test yang masuk store production.

## Phase 3 — Standard journal vertical slice

### JY-300 — Buat journal list dan empty state

Tujuan: menampilkan arsip jurnal lokal.

Implementasi:

- Buat `JournalListView` dan feature model-nya.
- Tampilkan entri terbaru lebih dulu dengan cuplikan, tanggal, jenis, dan mood bila ada.
- Tampilkan empty state yang tidak menyalahkan atau menekan pengguna.
- Sediakan aksi native untuk membuat entry.

Acceptance criteria:

- Empty, content, loading bila perlu, dan error state dapat diuji.
- Mood bukan syarat agar row dapat ditampilkan.
- Dynamic Type tidak memotong aksi utama.
- VoiceOver membacakan row dengan urutan yang masuk akal.

### JY-301 — Buat standard editor

Tujuan: pengguna dapat menulis jurnal standar dengan friction rendah.

Implementasi:

- Gunakan `TextEditor` atau komponen native yang sesuai.
- Mood dapat dilewati.
- Judul tidak wajib.
- Terapkan save/draft behavior hasil JY-001.
- Tangani keyboard, focus, cancel, dan unsaved changes.

Acceptance criteria:

- Pengguna dapat mulai mengetik tanpa melewati onboarding atau form wajib.
- Save membuat satu entry, bukan duplikat.
- Kegagalan save terlihat dan dapat dicoba ulang tanpa kehilangan teks.
- UI test empty state → create → save → list lulus.

### JY-302 — Buat detail, edit, dan delete

Tujuan: menyelesaikan CRUD standard journal.

Implementasi:

- Detail menampilkan body, tanggal, jenis, dan mood opsional.
- Edit memakai aturan yang sama dengan create.
- Delete menggunakan confirmation dialog native.
- Setelah delete, navigation kembali ke state valid.

Acceptance criteria:

- Edit tersimpan setelah relaunch.
- Delete tidak dapat terjadi karena satu tap yang tidak disengaja.
- Kegagalan update/delete memiliki pesan dan recovery.
- UI test create, detail, edit, delete lulus.

### JY-303 — Implementasikan pencarian jurnal lokal

Tujuan: membantu pengguna menemukan kembali entry lama tanpa jaringan atau AI.

Implementasi:

- Tambahkan native search presentation pada Journal List.
- Text query mencari body dan optional title bila title tersedia, menggunakan pencocokan locale-aware yang tidak peka huruf besar-kecil/diakritik.
- Tambahkan filter tanggal sederhana berdasarkan timestamp dan paling banyak satu filter mood aktif berdasarkan stable ID.
- Izinkan kombinasi text + tanggal + mood dengan logika yang jelas tanpa query-builder kompleks.
- Tampilkan state search idle/active, results, no results, recoverable error, clear, dan cancel.
- Pertahankan urutan terbaru lebih dulu dengan stable tie-breaker.
- Tambahkan riwayat query non-empty yang benar-benar dikirim. Simpan hanya lokal, deduplicate, tampilkan terbaru lebih dulu, batasi sesuai keputusan JY-001, serta sediakan hapus satu item dan hapus semua.
- Jangan menyimpan setiap keystroke, result snippet, atau filter sebagai analytics/log.
- Gunakan data sintetis untuk test dan preview; jangan memakai isi jurnal nyata.

Acceptance criteria:

- Empty query tanpa filter kembali ke daftar normal tanpa duplikasi atau perubahan entry.
- Pencarian body dan optional title lulus untuk variasi huruf besar-kecil, diakritik, emoji, teks Indonesia, dan whitespace.
- Filter exact day/range sederhana dan mood menghasilkan entry yang benar; kombinasi dasar tetap deterministic.
- Hasil terbaru lebih dulu dan dapat dibuka, diedit, atau dihapus melalui alur yang sama seperti daftar normal.
- No-result state tidak menyalahkan pengguna dan dapat dipulihkan dengan mengubah atau membersihkan pencarian.
- History tidak merekam query kosong/setiap keystroke, dapat dihapus satu/semua, dan tidak muncul pada log.
- Dynamic Type, VoiceOver label/focus, keyboard, cancel, dan clear behavior lulus.
- Unit, repository integration, serta UI test search/filter/history lulus pada dataset sintetis kecil dan besar yang disepakati.

Milestone M1 selesai jika JY-300 sampai JY-303 memenuhi Definition of Done.

## Phase 4 — Mood journaling

### JY-400 — Implementasikan mood metadata opsional

Tujuan: pengguna dapat memberi label emosi tanpa menjadikannya kewajiban.

Implementasi:

- Buat picker native yang mengikuti keputusan mood JY-001.
- `Emotion` memiliki raw identifier stabil `anger`, `fear`, `disgust`, `sadness`, dan `enjoyment`; UI menyediakan localized display label sebagai “suasana”.
- Jangan memakai warna sebagai satu-satunya pembeda.
- Pengguna dapat menambah, mengubah, atau menghapus mood dari entry.

Acceptance criteria:

- Entry tanpa mood tetap valid.
- Emotion yang dipilih tetap benar setelah relaunch.
- VoiceOver menyebut nama mood, bukan hanya warna/icon.
- Unit, integration, dan UI test mood opsional lulus.

## Phase 5 — One-line mode

### JY-500 — Implementasikan one-line entry

Tujuan: menyediakan pencatatan sangat singkat sesuai definisi produk.

Implementasi:

- Terapkan aturan hasil JY-001 di domain dan UI.
- Batasi body maksimum `250` karakter berbasis `String.count`, simpan tanpa title, dan tampilkan penghitung `jumlah/250` di area input.
- Jangan memotong paste atau input berlebih secara diam-diam; pertahankan teks pengguna dan tampilkan batas/validasi yang dapat dipulihkan.
- Gunakan satu input body tanpa title; Journal List memakai body sebagai identitas entry ketika `kind == .oneLine`.
- Batasi entry menjadi maksimal 250 karakter yang dirasakan pengguna dan tampilkan penghitung `jumlah/250` pada input.
- Jelaskan batasan kepada pengguna tanpa bahasa menghukum.
- Paste, dictation, emoji, composed character, newline, dan teks multibahasa harus ditangani dengan benar; input yang melebihi batas tetap terlihat agar dapat diperbaiki, bukan dipotong diam-diam.

Acceptance criteria:

- Validasi tidak bergantung pada asumsi ASCII.
- Tepat `250` karakter valid; karakter ke-251 tidak dapat disimpan sampai input kembali memenuhi batas.
- Batas 249, 250, dan 251 karakter diuji berdasarkan karakter yang dirasakan pengguna, termasuk emoji/composed character.
- Input yang melanggar aturan tidak menyebabkan kehilangan teks.
- Entry tersimpan sebagai `oneLine` dengan kalimat pada body, title `nil`, tanpa judul sintetis, dan dapat diedit.
- Journal List serta Detail menampilkan kalimat asli sebagai isi/identitas utama dan tanggal dari `createdAt` sebagai metadata terpisah.
- Unit test mencakup newline, whitespace, emoji, dan teks Indonesia.

## Phase 6 — Five-minute mode

### JY-600 — Implementasikan time source dan timer domain

Tujuan: membuat timer deterministik dan tahan lifecycle.

Implementasi:

- Inject time source/clock.
- Hitung waktu tersisa dari start/deadline absolut.
- Modelkan sesi running serta metadata ended/cancelled yang diperlukan. Jangan menambahkan ready atau paused state; metadata sesi berakhir bukan completed screen.
- Sesi boleh berakhir lebih awal melalui tindakan eksplisit Selesai/Simpan; `endedAt` mencatat waktu aktual selama tidak mendahului `startedAt`.
- Modelkan sesi running serta metadata ended/cancelled yang diperlukan, termasuk `endedAt` sebelum deadline ketika pengguna memilih Simpan/Selesai lebih awal. Jangan menambahkan ready atau paused state; metadata sesi berakhir bukan completed screen.

Acceptance criteria:

- Timer unit test tidak menunggu lima menit nyata.
- Perhitungan tetap benar setelah simulasi loncatan waktu.
- Tidak ada detached timer task yang bocor setelah layar ditutup.

### JY-601 — Integrasikan timer ke editor

Tujuan: pengguna dapat menulis dengan sesi lima menit.

Implementasi:

- Gunakan visual timer yang dapat diakses.
- Mulai timer segera setelah pengguna memilih mode lima menit; jangan tampilkan ready state.
- Sediakan tindakan Selesai/Simpan agar pengguna dapat mengakhiri dan menyimpan sesi sebelum deadline.
- Sediakan tindakan Simpan/Selesai agar pengguna dapat mengakhiri sesi lebih awal; catat `endedAt` saat tindakan dipilih dan gunakan alur save yang sama.
- Tangani app background/foreground dengan menghitung ulang deadline.
- Saat deadline tercapai, lakukan save otomatis dan tutup editor hanya setelah save berhasil; jangan tampilkan completed screen.
- Jika save gagal, pertahankan seluruh isi di editor dan tawarkan retry. Isi juga tidak boleh hilang ketika app berpindah lifecycle state.

Acceptance criteria:

- Entry tersimpan sebagai `timedFiveMinutes`.
- Sesi yang diselesaikan lebih awal menyimpan `endedAt` aktual dan hanya menutup editor setelah save berhasil.
- Deadline yang lewat saat background memicu penyelesaian/save ketika aplikasi aktif kembali.
- Save failure tidak menutup editor atau membuang tulisan.
- VoiceOver dapat mengetahui waktu tersisa tanpa pengumuman setiap detik yang mengganggu.
- Reduce Motion dihormati.
- Lifecycle test/manual test background → foreground berhasil.

Milestone M2 selesai jika JY-400 sampai JY-601 memenuhi Definition of Done.

## Phase 7 — App privacy lock

### JY-700 — Implementasikan LocalAuthentication service

Tujuan: memberi pengunci tambahan yang dikontrol pengguna.

Implementasi:

- Bungkus `LocalAuthentication` pada service yang dapat diuji.
- Gunakan device-owner authentication dengan fallback sistem sesuai keputusan produk.
- Gunakan label produk `Kunci Journaly`; jangan mengasumsikan Face ID tersedia.
- Default lock mati. Enable dan disable sama-sama mengubah preference hanya setelah autentikasi berhasil.
- Tambahkan `NSFaceIDUsageDescription` yang jelas.
- Tangani unavailable, cancelled, failed, dan locked-out state.

Acceptance criteria:

- Feature dapat diuji dengan fake success/failure tanpa Face ID nyata.
- Tidak ada asumsi bahwa Face ID tersedia.
- Cancel/failure enable maupun disable tidak mengubah preference.
- UI tidak mengklaim app lock sebagai enkripsi database.

### JY-701 — Integrasikan lock dengan app lifecycle

Tujuan: mencegah isi jurnal tampil ketika lock aktif dan autentikasi belum berhasil.

Implementasi:

- Tutupi content ketika app tidak aktif/background untuk mencegah snapshot sensitif.
- Tutupi snapshot sensitif segera tanpa toggle, terpisah dari waktu re-authentication.
- Terapkan pilihan re-authentication Segera, 1, 5, atau 15 menit dengan default Segera dan perhitungan timestamp/clock yang dapat diuji.
- Pastikan deep link/navigation tidak melewati lock.

Acceptance criteria:

- Content tidak terlihat sebelum authentication success.
- Cancel tetap berada pada layar aman.
- Background app switcher tidak memperlihatkan isi jurnal ketika lock aktif.
- UI test dengan fake authentication lulus.

### JY-702 — Buat halaman Pengaturan

Tujuan: memberi kontrol yang jelas atas privasi dan preferensi inti tanpa menjadikan Settings tempat semua fitur.

Implementasi:

- Tambahkan tombol gear native dari Journal List menuju `SettingsView`.
- Buat section `Privasi & Keamanan`: toggle `Kunci Journaly`, row `Kunci kembali setelah` yang hanya muncul saat aktif, `Riwayat Pencarian`, serta informasi `Data disimpan di perangkat ini`.
- Sebelum enable pertama, tampilkan penjelasan singkat lalu gunakan system authentication; jangan membuat UI biometrik palsu.
- Disable lock juga memerlukan system authentication.
- Pilihan relock: Segera, 1 menit, 5 menit, dan 15 menit.
- `Riwayat Pencarian` menampilkan count bila aman/relevan dan menyediakan hapus semua dengan confirmation; penghapusan tidak memengaruhi journal entry.
- Buat section `Preferensi Menulis` dengan `Mode awal`: Tanyakan setiap kali, Standard, Satu Baris, atau 5 Menit. Default Tanyakan setiap kali.
- Buat section `Tentang`: Privasi Journaly, Tentang Aplikasi, dan version/build dari bundle metadata.
- Tampilan mengikuti setting sistem; jangan menambahkan theme/font picker manual.
- Persist preference melalui satu store boundary yang dapat diuji, bukan mutation `UserDefaults.standard` tersebar di View.

Acceptance criteria:

- Settings dapat dibuka dari Journal List dan kembali tanpa mengubah navigation/list state.
- Lock default mati; enable/disable success, cancel, failure, unavailable, dan locked-out state memberikan hasil/copy yang benar.
- Row relock hanya terlihat saat lock aktif; seluruh interval persist setelah relaunch dan expiry calculation lulus dengan fake clock.
- Snapshot privacy cover tetap aktif untuk tampilan sensitif tanpa setting untuk mematikannya.
- Mengubah mode awal memengaruhi create flow berikutnya tetapi tidak mengubah mode entry lama.
- Hapus history satu/semua sesuai JY-303; confirmation jelas dan journal entry tetap utuh.
- Informasi lokal/privasi tidak mengklaim enkripsi database; version/build akurat dan tidak hard-coded.
- Form lulus Dynamic Type, VoiceOver, Voice Control, dark/light system appearance, localization, dan ukuran target sentuh.
- Unit/integration/UI test preference, authentication, relock lifecycle, history clear, dan navigation lulus.

Milestone M3 selesai jika JY-700 sampai JY-702 memenuhi Definition of Done.

## Phase 8 — Quality and accessibility pass

### JY-800 — Accessibility audit

Tujuan: memastikan seluruh alur dapat digunakan dengan teknologi bantu.

Checklist:

- Dynamic Type termasuk ukuran accessibility.
- VoiceOver labels, values, traits, dan focus order.
- Voice Control names.
- Contrast dan dark mode.
- Reduce Motion.
- Tap target.
- Mood/status tidak bergantung pada warna saja.
- Keyboard dan dictation behavior.
- Search field, filter, recent history, no-result state, dan urutan fokus hasil.
- Settings sections, conditional relock row, toggle/picker values, confirmation, dan authentication focus recovery.
- Audit duplikasi UI: pertahankan komponen feature-specific; ekstrak menjadi shared hanya bila reuse lintas feature dan semantics-nya sama.

Acceptance criteria:

- Tidak ada blocker pada alur create, edit, delete, one-line, timer, dan lock.
- Temuan audit dicatat dan diperbaiki atau diberi alasan eksplisit.

### JY-801 — Localization and copy audit

Tujuan: memastikan bahasa konsisten, tenang, dan tidak menekan.

Acceptance criteria:

- Semua user-facing strings berada di String Catalog.
- Tidak ada istilah diagnosis atau janji kesehatan mental.
- Empty/error state tidak menyalahkan pengguna.
- Layout lolos pseudo-localization atau bahasa target kedua bila dipilih.

### JY-802 — Reliability and privacy audit

Tujuan: memeriksa risiko kehilangan atau kebocoran data.

Checklist:

- Relaunch persistence.
- Draft recovery sesuai keputusan.
- Storage failure path.
- App lifecycle dan timer.
- Log inspection.
- Search query/filter/history inspection.
- Preference persistence, lock default, relock expiry, snapshot cover, dan settings recovery paths.
- App switcher snapshot.
- Privacy manifest.
- Backup/iCloud behavior terdokumentasi.
- Tidak ada network request yang tidak disengaja.

Acceptance criteria:

- Tidak ada journal content di log.
- Semua network behavior sesuai local-only promise.
- Risiko yang belum dapat diatasi dicatat sebelum beta.

## Phase 9 — Test and release candidate

### JY-900 — Lengkapi automated test suite

Tujuan: memberi perlindungan regresi pada alur kritis.

Acceptance criteria:

- Seluruh domain rule penting memiliki unit test.
- Repository memiliki CRUD integration test in-memory.
- Alur utama memiliki UI test.
- Pencarian lokal, filter dasar, history, dan no-result recovery memiliki automated test proporsional.
- Settings/app-lock/default-mode memiliki unit, integration, dan UI test proporsional.
- Test tidak bergantung pada waktu nyata, urutan eksekusi, internet, atau data pribadi.
- Seluruh test lulus secara berulang.

### JY-901 — Siapkan CI

Tujuan: build dan test berjalan otomatis.

Implementasi:

- Pilih Xcode Cloud atau CI macOS lain bersama pengguna.
- Jalankan build dan test pada simulator yang disepakati.
- Jangan memasukkan secret ke repository.

Acceptance criteria:

- Pull request/branch build dapat menghasilkan hasil build dan test yang jelas.
- Konfigurasi CI terdokumentasi.

### JY-902 — Beta readiness review

Tujuan: menentukan apakah fondasi fitur kuning siap diuji pengguna.

Checklist:

- Seluruh milestone M0–M3 selesai.
- App icon, launch experience, version/build number.
- Privacy policy dan App Privacy answers sesuai perilaku aktual.
- TestFlight metadata bila beta eksternal.
- Known issues terdokumentasi.
- Tidak ada fitur out-of-scope yang setengah jadi atau tersembunyi.

Acceptance criteria:

- Build archive berhasil.
- Tidak ada crash/blocker yang diketahui pada alur inti.
- Pengguna menyetujui daftar known issues dan scope beta.

Milestone M4 selesai ketika JY-800 sampai JY-902 memenuhi Definition of Done.

## Setelah MVP kuning selesai

Jangan otomatis mengerjakan daftar ini. Lakukan discovery dan prioritization baru terlebih dahulu.

Workplan lintas warna, dependency, completion gate, dan guide rinci berada di `FEATURE_ROADMAP.md`, `Features/`, serta `STATUS_CHECKLIST.md`.

Kandidat tahap berikut:

- About manual yang sepenuhnya ditulis pengguna; urutannya perlu dikonfirmasi setelah core kuning selesai.
- Guided/prompt journaling kelompok putih.
- Foto/audio kelompok merah.
- Goal & Progress kelompok hijau.
- Self-Compassion/Future Self kelompok oranye.
- Closure Letter kelompok ungu.
- Thought record/ideation setelah pemetaan hitam diselesaikan.
- Search lanjutan (typo/fuzzy, suggestion otomatis, saved search, query builder, semantic search, serta media search setelah scope merah), On This Day, resurfacing opt-in, reminder, dan insight non-AI.
- LLM paling akhir: prompt reflektif, ringkasan, dan About versi LLM dengan consent serta privacy review baru.

### Keputusan teknis AI masa depan

- Gunakan Apple Foundation Models framework dengan model on-device.
- Jangan menyediakan cloud LLM fallback.
- Periksa model availability, device eligibility, kesiapan model, dan dukungan bahasa.
- Gunakan service boundary dan fake service untuk test; jangan membuat automated test bergantung pada output model nyata.
- Jika model tidak tersedia, fitur AI tidak muncul atau menampilkan unavailable state yang jujur. Fitur journaling non-AI harus tetap berfungsi penuh.

## Definition of Done

Gunakan Definition of Done global pada `IOS_ARCHITECTURE.md` untuk setiap langkah.
