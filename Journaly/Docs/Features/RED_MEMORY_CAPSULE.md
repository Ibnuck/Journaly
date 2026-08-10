# Merah — Memory Capsule Guide

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md`, konteks/arsitektur, `FEATURE_ROADMAP.md`, guide kuning, dan `STATUS_CHECKLIST.md`.

Status awal: `NOT STARTED`.

## 1. Outcome

Memungkinkan pengguna menyimpan momen atau perjalanan melalui kombinasi teks, foto, dan audio dengan ownership lokal yang jelas, tanpa membuat media wajib untuk journaling.

## 2. Scope

### Wajib bertahap

- Memory entry berbasis teks yang dapat memiliki attachment.
- Import/capture photo sesuai keputusan scope dan permission minimum.
- Record/import/play audio sesuai keputusan scope.
- Thumbnail/waveform/progress yang accessible.
- Attachment add/remove/reorder/caption.
- Atomic save, orphan cleanup, storage error recovery, delete cascade.
- Metadata yang sengaja dipilih; lokasi tidak otomatis.

### Non-goals awal

- Video, public gallery, social sharing, cloud album, automatic face/place recognition.
- Auto-upload/transcription, background recording, hidden recording.
- Photo/location mining atau AI analysis tanpa consent terpisah.

## 3. Storage and ownership contract

- SwiftData menyimpan metadata/relationship; media besar disimpan sebagai file di application container, bukan blob besar tanpa profiling.
- Setiap attachment memiliki stable ID, relative local path/bookmark strategy yang sesuai sandbox, type, size, checksum bila perlu, created timestamp, duration/dimensions, order, dan optional caption.
- Gunakan staged write → validation → atomic move → metadata commit.
- Rollback menghapus staged file; delete entry menghapus owned files setelah transaksi yang aman.
- Reconciliation job yang bounded dapat menemukan orphan/missing files tanpa membaca isi media ke log.
- Backup exclusion/inclusion dan encryption-at-rest claim harus didokumentasikan sesuai perilaku aktual.

## 4. Permission and UX contract

- Photo picker lebih disukai untuk memilih media tanpa meminta akses library luas ketika memadai.
- Camera/microphone permission diminta just-in-time setelah tindakan pengguna dan disertai purpose string jelas.
- Denied/restricted tetap memungkinkan text journal serta membuka Settings secara proporsional.
- Recording selalu memiliki indikator yang jelas, stop/cancel, duration, interruption handling, dan review sebelum save.
- Hapus attachment tidak boleh menghapus aset asli di Photos.

## 5. Model konseptual

`MemoryAttachment`:

- ID, ownerEntryID, kind (photo/audio), storageReference;
- mediaType/UTType, byteSize, order, optional caption;
- pixel dimensions/orientation untuk photo;
- duration/recording metadata minimum untuk audio;
- created/updated timestamps dan lifecycle state (staged/ready/missing).

Invariant: owner valid, relative path tervalidasi, type/size limits, order stabil, dan missing file menghasilkan recoverable state.

## 6. Workplan

### RD-000 — Discovery/media policy

- Putuskan import vs capture, formats, limits, compression, location stripping, quota, backup, dan delete.
- Acceptance: storage budget/threat model/UX prototype disetujui.

### RD-010 — Attachment domain/storage boundary

- Type, repository, file store protocol, staged/atomic transaction.
- Acceptance: unit test path traversal, invalid type/size, duplicate, rollback, dan ownership lulus.

### RD-020 — Schema migration/reconciliation

- Versioned relationship dari entry ke attachments dan orphan/missing reconciliation.
- Acceptance: migration dari kuning dan crash-between-write scenarios lulus.

### RD-030 — Photo selection/import

- PhotosPicker/import pipeline, validation, orientation, thumbnail, caption.
- Acceptance: cancel/denied/large/unsupported/corrupt/limited-library paths lulus.

### RD-040 — Camera capture (opsional scope)

- Permission, capture, retake/review, lifecycle/interruption.
- Acceptance: denied/restricted/interrupted/low-storage behavior lulus.

### RD-050 — Audio recording

- Permission, audio session, start/pause bila dipilih/stop/cancel/review.
- Acceptance: interruption, route change, incoming call, background policy, zero/maximum duration diuji.

### RD-060 — Audio playback

- Playback progress, seek bila dipilih, route/interruption, accessibility.
- Acceptance: multiple attachments dan navigation cleanup tidak membocorkan session.

### RD-070 — Memory editor/detail

- Add/remove/reorder/caption, save progress/failure, delete cascade.
- Acceptance: partial failure tidak menghasilkan metadata/file set yang tidak konsisten.

### RD-080 — Performance/privacy/accessibility

- Memory, disk, launch/list scrolling, thumbnails, permission copy, VoiceOver, Dynamic Type, log/metadata audit.
- Acceptance: budgets tercapai dan tidak ada blocker.

### RD-090 — Release gate

- Device QA, migration/reconciliation rehearsal, automated suite, known issues, user acceptance.

## 7. Test matrix

- Valid/invalid/corrupt/oversized photo dan audio.
- HEIF/JPEG/PNG serta audio formats yang resmi didukung scope.
- Orientation, high-resolution image, long audio, storage pressure.
- Permission notDetermined/authorized/limited/denied/restricted.
- Crash/cancel pada setiap tahap staged write.
- Delete attachment/entry, relaunch, missing file, orphan cleanup.
- Audio interruption/route/headphone, simultaneous playback policy.
- VoiceOver media labels, nonvisual reorder/remove, Dynamic Type.

## 8. Privacy and safety

- Jangan simpan EXIF location tanpa keputusan eksplisit; jelaskan bila metadata dipertahankan.
- Jangan meminta full photo access bila picker scoped cukup.
- Jangan merekam tanpa indikator dan tindakan langsung pengguna.
- Filename/log/error tidak memuat caption atau content.
- App lock snapshot protection mencakup thumbnail dan player.

## 9. Keputusan terbuka

- Photo import saja atau kamera juga.
- Audio record saja atau file import juga.
- Attachment limit/size/duration/compression.
- EXIF/location policy.
- Backup behavior dan user-visible storage management.
- Caption, reorder, thumbnail cache, waveform scope.

## 10. Completion gate

- [ ] RD-000–RD-090 sesuai scope selesai.
- [ ] Migration, atomicity, reconciliation, quota, dan cleanup lulus.
- [ ] Permission dan interruption matrix pada device lulus.
- [ ] Text-only fallback selalu berfungsi.
- [ ] Privacy/accessibility/performance audit lulus tanpa S0/S1.
- [ ] Evidence dan user acceptance tercatat.

