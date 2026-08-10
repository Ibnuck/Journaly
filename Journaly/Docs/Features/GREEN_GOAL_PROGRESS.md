# Hijau — Goal & Progress Guide

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md`, konteks/arsitektur, `FEATURE_ROADMAP.md`, guide kuning, dan `STATUS_CHECKLIST.md`.

Status awal: `NOT STARTED`.

## 1. Outcome

Membantu pengguna memecah sesuatu yang ingin dicapai menjadi langkah yang realistis dan merefleksikan proses sebelum, selama, serta setelahnya—tanpa mengubah Journaly menjadi aplikasi produktivitas yang menghukum.

## 2. Scope

### Wajib

- Goal dengan judul, About/why opsional, state, tanggal opsional, dan timestamps.
- Steps/checklist ringan ala bullet journal.
- Progress check-in berbasis narasi atau nilai opsional.
- Before–during–after reflection.
- Active/completed/paused/archived states.
- History yang dapat dibaca dan diedit.
- Relasi eksplisit ke journal entry bila pengguna memilih.

### Non-goals awal

- Team goals, sharing, gamification, streak, leaderboard, skor performa, habit engine penuh.
- Calendar/reminder wajib, recurring task kompleks, financial/medical tracking.
- AI yang menilai peluang sukses atau kualitas pengguna.

## 3. Experience principles

- Tanggal target opsional; goal tanpa deadline tetap valid.
- Progress tidak wajib berupa persentase. Pengguna boleh menulis perkembangan kualitatif.
- Paused/archived bukan gagal; copy harus netral.
- Satu langkah dapat selesai/dibuka kembali tanpa kehilangan history.
- Goal tidak mencemari list journal kecuali desain filter/navigation telah disetujui.

## 4. Model konseptual

`Goal`:

- stable ID, title, optional note/why;
- status: active, paused, completed, archived;
- optional target date;
- created/updated/completed timestamps;
- ordered steps;
- ordered check-ins;
- optional linked journal entry IDs.

`GoalStep`: stable ID, text, order, completion state/timestamp.

`ProgressCheckIn`: stable ID, phase (before/during/after/general), note, optional self-rated progress, created/updated timestamps.

Invariant:

- Persentase bila ada berada pada range yang disetujui dan bukan derived truth.
- Completed timestamp hanya konsisten dengan status completed.
- Reorder stabil dan tidak mengganti identity.
- Delete/archival semantics serta cascade ditentukan sebelum schema dibuat.

## 5. Workplan

### GR-000 — Discovery dan keputusan

- Validasi mental model goal vs journal.
- Putuskan deadline, progress representation, step reorder, archive/delete, dan relasi entry.
- Acceptance: prototype dan keputusan schema-impacting disetujui.

### GR-010 — Domain contracts

- Implementasikan Goal, GoalStep, ProgressCheckIn, state transition, validation, dan ordering.
- Acceptance: unit test seluruh transition, boundary, reopen, dan invalid state lulus.

### GR-020 — Persistence dan migration

- Tambahkan versioned schema/repository; fixture dari schema kuning.
- Tentukan cascade/orphan behavior.
- Acceptance: CRUD, reorder, archive, migration, relaunch, dan rollback test lulus.

### GR-030 — Goal list/detail

- Active/paused/completed/archived views, empty/error state, filter yang dapat diakses.
- Acceptance: status tidak hanya warna; sort/filter stabil dan diuji.

### GR-040 — Create/edit goal

- Form ringan dengan title minimum dan field opsional.
- Acceptance: cancel/discard/save failure tidak kehilangan data tanpa persetujuan.

### GR-050 — Steps/bullet journal

- Add, edit, complete, reopen, delete, dan reorder.
- Acceptance: VoiceOver reorder/action tersedia; history tidak korup pada rapid interaction.

### GR-060 — Progress check-in

- Before/during/after/general templates dengan teks bebas.
- Acceptance: semua template dapat dilewati/diubah; tidak ada skor wajib.

### GR-070 — Journal linking

- Link/unlink entry secara eksplisit; tampilkan sumber tanpa duplikasi konten.
- Acceptance: delete salah satu sisi mengikuti policy dan tidak membuat broken navigation.

### GR-080 — Quality/privacy/accessibility

- Localization, Dynamic Type, VoiceOver, contrast, lifecycle, large dataset performance, dan log audit.
- Acceptance: seluruh audit lulus atau issue terdokumentasi tanpa S0/S1.

### GR-090 — Release gate

- Automated suite, manual QA, migration rehearsal, known issues, user acceptance.
- Acceptance: completion gate guide dan status evidence lengkap.

## 6. Test matrix

- State transition: active↔paused, active→completed, reopen, archive.
- Deadline nil/past/future/timezone/DST tanpa bahasa menghakimi.
- Step ordering, duplicate text dengan ID berbeda, rapid toggle, delete/reorder.
- Check-in create/edit/delete dan phase transition.
- Repository partial failure, migration, orphan link, large goal/step count.
- UI: empty, keyboard, VoiceOver actions, Dynamic Type, locale/date format, dark mode.

## 7. Privacy and safety

- Goal/check-in sama sensitifnya dengan jurnal; jangan log judul atau isi.
- Reminder/calendar integration memerlukan scope dan permission guide terpisah.
- Hindari “tertinggal”, “gagal”, atau visual merah sebagai hukuman.
- Jangan menyimpulkan kesehatan, disiplin, atau karakter dari progress.

## 8. Keputusan terbuka

- Goal tampil dalam tab sendiri atau filter Journal.
- Deadline/reminder pada versi pertama hijau.
- Progress kuantitatif, kualitatif, atau keduanya.
- Relasi one-to-many dengan entries.
- Apakah completed goal dapat reopened dan bagaimana history ditampilkan.

## 9. Completion gate

- [ ] GR-000–GR-090 selesai.
- [ ] Schema kuning bermigrasi tanpa kehilangan data.
- [ ] Create/step/check-in/complete/pause/archive/reopen flows lulus.
- [ ] Accessibility, localization, privacy, dan performance lulus.
- [ ] Tidak ada shame/streak behavior atau S0/S1 issue.
- [ ] Evidence dan user acceptance tercatat.
