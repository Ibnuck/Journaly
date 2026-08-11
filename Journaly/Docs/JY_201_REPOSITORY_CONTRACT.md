# Journaly — JY-201 Repository Contract

> **Prasyarat wajib:** baca [`AGENTS.md`](AGENTS.md), [`LEARNING_WORKFLOW.md`](LEARNING_WORKFLOW.md), [`IOS_ARCHITECTURE.md`](IOS_ARCHITECTURE.md), dan [`WORKPLAN.md`](WORKPLAN.md) sebelum mengimplementasikan desain ini.

Status: `APPROVED DESIGN`  
Disetujui pengguna: 12 Agustus 2026

## 1. Tujuan dan batas scope

JY-201 membuat boundary antara feature Journaly dan detail persistence. Feature hanya mengenal tipe domain serta `JournalRepository`; SwiftData baru mengimplementasikan kontrak tersebut pada JY-202.

Scope JY-201:

- `JournalRepository`;
- `JournalSearchCriteria`;
- `JournalRepositoryError`;
- conformance `Sendable` yang diperlukan oleh domain value;
- `InMemoryJournalRepository` pada test target;
- unit test kontrak dan fake.

JY-201 tidak membuat SwiftData model/container/context, SwiftUI View, Feature Model, UI test, network, atau background preprocessing.

## 2. Kontrak operasi

Seluruh operasi memakai `async throws`. `async` berarti pemanggilan dapat melakukan suspension ketika hasil belum tersedia; kontrak ini tidak menyatakan operasi otomatis berjalan di background.

Bentuk API yang disetujui secara konseptual:

```text
fetchAll()                  async throws -> [JournalEntry]
find(id: UUID)              async throws -> JournalEntry?
create(JournalEntry)        async throws
update(JournalEntry)        async throws
delete(id: UUID)            async throws
search(JournalSearchCriteria) async throws -> [JournalEntry]
```

`JournalRepository` sendiri memenuhi `Sendable`. Hal ini membuat dependency repository aman dibawa ke boundary actor/feature model; conformance tersebut tidak menentukan thread atau tempat eksekusi.

Create dan update tidak mengembalikan object karena ID, tanggal, isi, jenis, emotion, dan session final sudah diberikan caller melalui domain `JournalEntry`. Keberhasilan ditandai fungsi selesai tanpa error.

## 3. Semantik CRUD dan urutan

- `fetchAll` mengembalikan `createdAt` terbaru lebih dahulu.
- Edit tidak memindahkan jurnal lama ke atas karena urutan arsip mengikuti waktu jurnal dibuat, bukan waktu terakhir diedit.
- Jika dua entry memiliki `createdAt` sama, ID menjadi tie-breaker deterministik; urutan ID yang dipakai adalah ascending.
- Karena `UUID` tidak memiliki operator urutan langsung, fake dan implementasi persistence membandingkan `id.uuidString` secara ascending untuk tie-breaker yang sama dan dapat diuji.
- `find` mengembalikan entry yang cocok atau `nil`; tidak ditemukan bukan kegagalan persistence.
- `create` menerima ID baru. ID yang sudah ada melempar `duplicateEntry` agar entry lama tidak ditimpa diam-diam.
- `update` mengganti entry dengan ID yang sama. ID yang tidak tersedia melempar `notFound`.
- `delete` menerima hanya `UUID`. ID yang tidak tersedia melempar `notFound`.

## 4. Search criteria

`JournalSearchCriteria` merupakan domain value yang membawa:

- `query: String?`;
- `createdAtRange: Range<Date>?`;
- `emotion: Emotion?`.

Tipe ini memenuhi `Equatable` dan `Sendable`. Initializer menyediakan nilai default `nil` untuk ketiga property sehingga `JournalSearchCriteria()` merupakan criteria kosong yang valid.

Rentang waktu memakai bentuk setengah terbuka:

```text
lowerBound <= createdAt < upperBound
```

Artinya batas awal termasuk dan batas akhir tidak termasuk. Pencarian satu hari, misalnya 11 Agustus, direpresentasikan dari 11 Agustus 00.00 sampai sebelum 12 Agustus 00.00 agar timestamp tengah malam tidak masuk ke dua hari sekaligus.

Text search:

- mencocokkan optional title dan body;
- case-insensitive: `pagi`, `Pagi`, dan `PAGI` dianggap cocok;
- diacritic-insensitive: `cafe` dapat cocok dengan `café`;
- query `nil`, string kosong, atau hanya whitespace/newline dianggap tidak mengaktifkan filter text;
- fake memakai pencocokan locale-aware seperti `localizedStandardContains` untuk memenuhi behavior tersebut;
- tidak mengubah title/body asli yang tersimpan.

Jika lebih dari satu filter aktif, semuanya digabungkan dengan AND. Entry harus memenuhi text, rentang waktu, dan emotion yang aktif. Filter yang tidak diisi tidak menjadi syarat. Criteria kosong sama dengan `fetchAll`.

Hasil search memakai urutan yang sama dengan daftar normal: `createdAt` descending lalu ID ascending.

## 5. Error contract

`JournalRepositoryError` memiliki kasus eksplisit:

```text
duplicateEntry
notFound
readFailed
createFailed
updateFailed
deleteFailed
```

Tipe error memenuhi `Error`, `Equatable`, dan `Sendable`. Keenam case tidak membawa associated value agar error tidak membocorkan body, title, query, atau error persistence yang dapat memuat data sensitif.

`readFailed` dipakai untuk kegagalan teknis pada fetch, find, atau search. Error konkret SwiftData tidak keluar melalui kontrak agar Feature tidak bergantung pada persistence implementation. Error juga tidak membawa body, title, query, atau metadata sensitif lain.

## 6. Concurrency dan Sendable

Repository serta nilai yang melintasi boundary concurrency mengikuti strict concurrency Swift 6. `JournalRepository`, `JournalEntry`, `EntryKind`, `Emotion`, `TimedSession`, `JournalSearchCriteria`, dan `JournalRepositoryError` memenuhi kebutuhan `Sendable`.

`Sendable` hanya memberi tahu compiler bahwa sebuah nilai aman dipindahkan antara konteks concurrency. Ia tidak mengirim data ke internet dan tidak berarti operasi berjalan di background.

Conformance `Sendable` dan actor isolation adalah dua konsep berbeda. JY-201 tidak menambahkan atau menghapus `nonisolated` secara spekulatif; modifier isolation yang sudah ada dipertahankan dan perubahan hanya dilakukan bila compiler Swift 6 menunjukkan kebutuhan konkret.

Fake berbasis memory menggunakan actor untuk melindungi collection entry mutable agar hanya satu akses terisolasi yang memodifikasinya pada satu waktu.

## 7. Strategi test

`InMemoryJournalRepository` berada di test target, misalnya `JournalyTests/TestDoubles/`, sehingga tidak menjadi bagian aplikasi production. Fixture memakai teks sintetis dan tidak memakai jurnal nyata pengguna.

Perilaku minimum yang diuji:

1. repository baru mengembalikan daftar kosong;
2. create menyimpan entry;
3. fetch mengurutkan `createdAt` terbaru;
4. ID memberi urutan stabil ketika timestamp sama;
5. create menolak ID duplikat;
6. find mengembalikan entry atau `nil`;
7. update mengganti entry atau melempar `notFound`;
8. delete menghapus entry atau melempar `notFound`;
9. search title/body tidak membedakan kapital dan diakritik;
10. query `nil`, kosong, atau whitespace-only tidak mengaktifkan filter text;
11. search menerapkan rentang waktu dan satu emotion;
12. kombinasi filter memakai AND;
13. criteria kosong sama dengan daftar normal.

Pada JY-202, behavior repository yang sama diuji kembali terhadap `SwiftDataJournalRepository` menggunakan store in-memory. JY-201 tidak mengklaim SwiftData bekerja hanya karena fake lulus.

## 8. Acceptance gate

JY-201 baru dapat dinyatakan selesai setelah:

- contract hanya memakai tipe domain/Foundation yang disetujui dan tidak mengimpor SwiftUI atau SwiftData;
- error persistence eksplisit dan tidak membocorkan payload sensitif;
- domain value yang melintasi concurrency boundary lolos pemeriksaan Swift 6;
- fake serta seluruh behavior minimum lulus unit test;
- build tidak menghasilkan warning baru yang dapat ditindaklanjuti;
- pengguna dapat menjelaskan perbedaan contract, fake, dan implementasi SwiftData;
- evidence dicatat sesuai `STATUS_CHECKLIST.md`;
- checkpoint Git antar-ID selesai sebelum memulai JY-202.
