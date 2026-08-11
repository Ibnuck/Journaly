# Journaly — JY-201 Implementation Plan

> **Prasyarat wajib:** baca [`AGENTS.md`](AGENTS.md), [`LEARNING_WORKFLOW.md`](LEARNING_WORKFLOW.md), dan [`JY_201_REPOSITORY_CONTRACT.md`](JY_201_REPOSITORY_CONTRACT.md). Pengguna menulis seluruh source/test melalui Xcode; agent hanya mengajar dan mereview.

Status: `APPROVED — READY TO IMPLEMENT`  
Tanggal: 12 Agustus 2026

**Goal:** membangun kontrak repository asynchronous, search criteria, error domain, dan fake in-memory yang teruji tanpa SwiftData atau SwiftUI.

**Architecture:** feature kelak bergantung pada `JournalRepository`, sedangkan test memakai actor `InMemoryJournalRepository` dan JY-202 menyediakan implementasi SwiftData. Semua nilai yang melintasi concurrency boundary mengikuti pemeriksaan `Sendable` Swift 6.

**Tech stack:** Swift 6, Foundation, Swift Testing, structured concurrency, actor isolation, Xcode Source Control.

## Global constraints

- Tidak mengimpor SwiftUI atau SwiftData pada JY-201.
- Tidak memakai network, data jurnal nyata, background preprocessing, atau detached task.
- Pengguna mengetik source/test serta menjalankan build/test melalui Xcode.
- Gunakan siklus test-first: tulis satu behavior, saksikan gagal karena behavior belum tersedia, tambahkan implementasi minimum, lalu jalankan ulang.
- Pull request JY-201 hanya dibuat setelah seluruh task dan acceptance gate selesai, sebelum JY-202.

## Peta file

File production yang dibuat:

- `Journaly/Core/Persistence/JournalRepositoryError.swift` — error eksplisit repository.
- `Journaly/Core/Persistence/JournalSearchCriteria.swift` — text, rentang waktu, dan emotion opsional.
- `Journaly/Core/Persistence/JournalRepository.swift` — protocol `async throws`.

File domain yang dimodifikasi:

- `Journaly/Core/Domain/JournalEntry.swift`;
- `Journaly/Core/Domain/EntryKind.swift`;
- `Journaly/Core/Domain/Emotion.swift`;
- `Journaly/Core/Domain/TimedSession.swift`.

Perubahan domain hanya menambahkan conformance concurrency yang diperlukan; invariant JY-200 tidak diubah.

File test yang dibuat:

- `JournalyTests/TestDoubles/InMemoryJournalRepository.swift` — actor fake dengan storage sementara.
- `JournalyTests/JournalRepositoryTests.swift` — behavior CRUD, ordering, dan pencarian.

## Urutan task

### Task 1 — Pastikan baseline JY-200 tersedia

- [ ] Pastikan branch aktif `feature/jy-201-repository-contract` memuat `JournalEntry.swift` dan `JournalEntryTests.swift` dari `dev` yang sudah menerima JY-200.
- [ ] Jangan membuat ulang file JY-200 secara manual dan jangan mengulang pull request JY-200.
- [ ] Bila file belum muncul, sinkronkan branch aktif dengan `origin/dev` terbaru melalui Xcode.

Deliverable: seluruh domain dan test JY-200 tersedia tanpa mengubah behavior-nya.

### Task 2 — Siapkan domain value untuk concurrency

- [ ] Tambahkan conformance `Sendable` pada domain value JY-200.
- [ ] Build melalui Xcode untuk membuktikan conformance valid dan tidak menambah warning.

Deliverable: `JournalEntry`, `EntryKind`, `Emotion`, dan `TimedSession` aman dipakai pada boundary async/actor menurut compiler Swift 6.

### Task 3 — Definisikan tipe kontrak

- [ ] Buat `JournalRepositoryError` dengan enam case yang disetujui.
- [ ] Buat `JournalSearchCriteria` dengan query, `Range<Date>`, dan emotion opsional.
- [ ] Buat `JournalRepository` dengan enam operasi `async throws` yang disetujui.
- [ ] Build untuk memastikan kontrak tidak bergantung pada SwiftUI/SwiftData dan lolos strict concurrency.

Deliverable: API repository dapat dikompilasi tetapi belum memiliki persistence implementation.

### Task 4 — Empty repository dan create/fetch ordering

- [ ] Tulis test repository baru menghasilkan array kosong.
- [ ] Implementasikan actor fake minimum sampai test lulus.
- [ ] Tulis test create lalu fetch.
- [ ] Tulis test urutan `createdAt` descending dan ID ascending saat timestamp sama.
- [ ] Tambahkan implementasi minimum sampai seluruh test task ini lulus.

Deliverable: fake dapat menyimpan dan mengurutkan entry secara deterministik.

### Task 5 — Duplicate ID dan find

- [ ] Tulis test create dengan ID sama melempar `duplicateEntry` tanpa menimpa entry lama.
- [ ] Tulis test find mengembalikan entry yang tersedia.
- [ ] Tulis test find ID asing mengembalikan `nil`.
- [ ] Tambahkan implementasi minimum sampai seluruh test task ini lulus.

Deliverable: identitas entry aman dan lookup optional sesuai kontrak.

### Task 6 — Update dan delete

- [ ] Tulis test update mengganti entry dengan ID sama.
- [ ] Tulis test update ID asing melempar `notFound`.
- [ ] Tulis test delete menghilangkan entry.
- [ ] Tulis test delete ID asing melempar `notFound`.
- [ ] Tambahkan implementasi minimum sampai seluruh test task ini lulus.

Deliverable: fake memenuhi seluruh kontrak mutation.

### Task 7 — Text search

- [ ] Tulis test query mencocokkan optional title dan body.
- [ ] Tulis test pencarian tidak peka kapital.
- [ ] Tulis test pencarian tidak peka diakritik.
- [ ] Pastikan teks asli entry tidak berubah.
- [ ] Tambahkan implementasi minimum sampai seluruh test task ini lulus.

Deliverable: text search memenuhi semantik pengguna tanpa menormalisasi sumber kebenaran.

### Task 8 — Date, emotion, dan AND search

- [ ] Tulis test lower bound rentang waktu termasuk.
- [ ] Tulis test upper bound rentang waktu tidak termasuk.
- [ ] Tulis test satu emotion opsional.
- [ ] Tulis test seluruh filter aktif digabungkan dengan AND.
- [ ] Tulis test criteria kosong sama dengan `fetchAll`.
- [ ] Tambahkan implementasi minimum sampai seluruh test task ini lulus.

Deliverable: seluruh search criteria dan ordering bekerja deterministik.

### Task 9 — Verification dan handoff

- [ ] Jalankan seluruh unit test target melalui Xcode dan catat hasilnya.
- [ ] Build app target melalui Xcode dan pastikan tidak ada warning baru yang dapat ditindaklanjuti.
- [ ] Review import untuk memastikan JY-201 tidak memakai SwiftUI/SwiftData.
- [ ] Pengguna menjelaskan perbedaan protocol, fake, dan implementasi SwiftData.
- [ ] Sinkronkan evidence/status Markdown tanpa mencentang JY-202.
- [ ] Setelah seluruh gate selesai, lakukan Stage All yang sudah direview, commit, push, dan pull request JY-201 ke `dev` melalui Xcode/GitHub.

Deliverable: JY-201 siap direview dan diintegrasikan sebelum JY-202.
