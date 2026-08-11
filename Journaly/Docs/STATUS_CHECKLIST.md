# Journaly — Implementation Status and Verification Checklist

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md` sebelum membaca atau mengubah status di sini.

Dokumen ini adalah satu sumber kebenaran untuk status implementasi. Terakhir diperbarui: 12 Agustus 2026.

## 1. Aturan pembaruan

1. Jangan mencentang item karena folder, tipe, UI placeholder, atau dokumen sudah dibuat.
2. Ubah menjadi `IN PROGRESS` ketika implementasi nyata dimulai.
3. Ubah menjadi `READY FOR QA` hanya setelah build dan automated test yang diwajibkan lulus.
4. Ubah menjadi `DONE` hanya setelah seluruh completion gate, manual QA, dan evidence lengkap.
5. Setiap bukti harus menyebut tanggal, environment, command/skenario, hasil, dan referensi perubahan.
6. Kegagalan atau test yang tidak dijalankan harus ditulis; jangan disembunyikan dengan centang parsial.
7. Regressi dapat mengembalikan status dari `DONE` ke `IN PROGRESS` atau `BLOCKED`.
8. Implementasi harus ditulis oleh pengguna; agent hanya mengajar dan mereview.
9. Build/test/simulator hanya dijalankan setelah izin eksplisit, dan evidence menyebut siapa yang menjalankannya.
10. Sebelum `DONE`, pengguna menyelesaikan checkpoint pemahaman untuk komponen utama.

## 2. Ringkasan status

| Area | Status | Completion gate | Evidence terakhir |
|---|---|---|---|
| R0 — Product/engineering foundation | IN PROGRESS | [ ] | JY-200 build/test dan merge ke `dev` dikonfirmasi pengguna; JY-201 aktif |
| Kuning — Core Journal | NOT STARTED | [ ] | Belum dicatat |
| Hijau — Goal & Progress | NOT STARTED | [ ] | Belum dicatat |
| Putih — Guided Reflection | NOT STARTED | [ ] | Belum dicatat |
| Oranye — Self-Compassion/Future Self | NOT STARTED | [ ] | Belum dicatat |
| Merah — Memory Capsule | NOT STARTED | [ ] | Belum dicatat |
| Ungu — Closure Letter | NOT STARTED | [ ] | Belum dicatat |
| Hitam — Thought Unpack | NOT STARTED | [ ] | Belum dicatat |
| Foundation Models pilot | NOT STARTED | [ ] | Belum dicatat |
| Release candidate | NOT STARTED | [ ] | Belum dicatat |

Catatan: project Xcode dan folder awal tersedia, tetapi belum ada evidence yang cukup untuk memberi status selesai pada milestone implementasi.

## 3. Checklist R0 — Foundation

- [ ] JY-000 keputusan pembuka disetujui dan dicatat.
- [ ] JY-001 kontrak UX minimum disetujui.
- [ ] JY-100 project settings/build baseline tervalidasi.
- [ ] JY-101 composition root dan struktur feature-first terimplementasi.
- [ ] JY-102 resources/privacy baseline terimplementasi.
- [x] JY-200 domain model dan invariant diuji.
- [ ] JY-201 repository contract dan fake diuji.
- [ ] JY-202 SwiftData store, migration, dan integration test lulus.
- [ ] R0 build/test/privacy evidence lengkap.
- [ ] R0 diterima pengguna.

## 4. Checklist Kuning — Core Journal

- [ ] JY-300 list dan empty/error/loading state.
- [ ] JY-301 standard editor serta save/error recovery.
- [ ] JY-302 detail, edit, delete, dan cancellation.
- [ ] JY-303 pencarian lokal text/tanggal/mood, recent history, dan no-result recovery.
- [ ] JY-400 mood metadata opsional.
- [ ] JY-500 one-line invariant.
- [ ] JY-600 deterministic timer domain.
- [ ] JY-601 five-minute lifecycle integration.
- [ ] JY-700 LocalAuthentication abstraction.
- [ ] JY-701 lifecycle lock dan snapshot protection.
- [ ] JY-702 Settings, lock preference/relock, default mode, history management, dan info aplikasi.
- [ ] JY-800 accessibility audit.
- [ ] JY-801 localization/copy audit.
- [ ] JY-802 reliability/privacy audit.
- [ ] JY-900 automated test suite.
- [ ] JY-901 CI.
- [ ] JY-902 beta readiness.
- [ ] Completion gate kuning dan user acceptance.

## 5. Checklist warna lanjutan

### Hijau

- [ ] GR-000 sampai GR-090 selesai.
- [ ] Goal/progress migration dan lifecycle test lulus.
- [ ] Tidak ada streak/shame language atau target paksa.
- [ ] Completion gate hijau dan user acceptance.

### Putih

- [ ] WH-000 sampai WH-090 versi non-AI selesai.
- [ ] Prompt provenance/versioning dan response recovery lulus.
- [ ] Pengguna dapat skip prompt dan kembali ke free writing.
- [ ] Completion gate putih dan user acceptance.

### Oranye

- [ ] OR-000 sampai OR-090 selesai.
- [ ] Emotional-safety copy dan exit/delete flow lulus.
- [ ] Scheduled reveal, bila dipilih, memiliki timezone/lifecycle test.
- [ ] Completion gate oranye dan user acceptance.

### Merah

- [ ] RD-000 sampai RD-090 selesai.
- [ ] Permission, attachment ownership, quota, cleanup, dan recovery lulus.
- [ ] Foto/audio metadata dan privacy audit lulus.
- [ ] Completion gate merah dan user acceptance.

### Ungu

- [ ] PU-000 sampai PU-090 selesai.
- [ ] Private-by-default, archive/delete, dan safe exit lulus.
- [ ] Tidak ada dorongan mengirim surat atau menghubungi seseorang.
- [ ] Completion gate ungu dan user acceptance.

### Hitam

- [ ] BK-000 sampai BK-090 versi manual selesai.
- [ ] Struktur thought record tetap dapat diedit dan tidak diagnostik.
- [ ] Completion gate hitam dan user acceptance.

## 6. Checklist Foundation Models

- [ ] AI-000 product/privacy gate disetujui.
- [ ] AI-010 runtime availability dan locale gate.
- [ ] AI-020 service boundary/fake.
- [ ] AI-030 prompt registry dan versioning.
- [ ] AI-040 guided generation contracts.
- [ ] AI-050 context selection/budgeting.
- [ ] AI-060 consent/transparency/data preview.
- [ ] AI-070 output review/source/delete/retry.
- [ ] AI-080 safety/error/unavailable states.
- [ ] AI-090 evaluation harness dan release threshold.
- [ ] AI-100 pilot integration.
- [ ] AI-110 performance/privacy/accessibility QA.
- [ ] Tidak ada network, Private Cloud Compute, atau cloud fallback.
- [ ] Device/OS/locale unsupported tetap memiliki core non-AI utuh.
- [ ] Completion gate AI dan user acceptance.

## 7. Evidence log

Tambahkan satu baris per verifikasi. Jangan menghapus kegagalan lama; tambahkan hasil retest.

| Tanggal | ID | Environment | Build/test/manual scenario | Hasil | Referensi/notes |
|---|---|---|---|---|---|
| 10–11 Agustus 2026 | JY-200 | Xcode; Swift Testing 1902; `arm64-apple-ios13.0-simulator` | Pengguna menjalankan suite domain dan seluruh unit test | LULUS — 18 test dalam 5 suite; 11 behavior `JournalEntryTests` lulus | Output dan screenshot diberikan pengguna; branch JY-200 kemudian dikonfirmasi sudah di-merge ke `dev` |
| 11 Agustus 2026 | JY-200 | Xcode, destination iPhone 17 | Pengguna menjalankan build app target | BUILD SUCCEEDED | Screenshot Xcode diberikan pengguna |

## 8. Known issues dan blocker

| ID | Severity | Area | Deskripsi | Owner | Status/next action |
|---|---|---|---|---|---|
| — | — | — | Belum dicatat | — | — |

Severity:

- `S0`: kehilangan/kebocoran data, crash luas, bypass lock; release blocker.
- `S1`: alur inti tidak dapat diselesaikan; release blocker.
- `S2`: fungsi penting terganggu dengan workaround.
- `S3`: minor polish atau dokumentasi.

## 9. Template evidence penyelesaian

```text
ID:
Status sebelumnya -> status baru:
Tanggal dan pemeriksa:
Commit/change reference:
Xcode/Swift/OS/simulator/device:
Build command dan hasil:
Test command/suite dan hasil:
Manual QA scenarios:
Accessibility/localization/privacy checks:
Known issues tersisa:
Alasan seluruh acceptance criteria terpenuhi:
```
