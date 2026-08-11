# Kuning — Core Journal Guide

> **Prasyarat wajib:** baca `Journaly/Docs/AGENTS.md`, `CODEX_CONTEXT.md`, `IOS_ARCHITECTURE.md`, `WORKPLAN.md`, dan `STATUS_CHECKLIST.md`.

Status awal: `NOT STARTED`. Workplan executable utama berada di `WORKPLAN.md`; dokumen ini menjelaskan kontrak pengalaman dan quality matrix warna kuning.

## 1. Outcome

Pengguna dapat mulai menulis dengan cepat, menyimpan tulisan secara lokal, dan kembali membacanya tanpa tekanan untuk menulis panjang, memilih mood, atau mempertahankan streak.

Success signals yang layak divalidasi:

- pengguna memahami cara membuat entry tanpa onboarding panjang;
- teks tetap aman melalui save, edit, relaunch, dan error yang dapat dipulihkan;
- pengguna dapat memilih standard, one-line, atau five-minute sesuai keadaan;
- pengguna dapat menemukan entry lama melalui text search, filter tanggal/mood, dan recent search lokal;
- pengguna dapat mengatur app lock, waktu kunci kembali, mode menulis awal, dan riwayat pencarian dari Settings;
- mood bersifat metadata opsional dan dapat diubah/dihapus;
- tidak ada network dependency pada core loop.

## 2. Scope

### Wajib

- List entry terbaru, empty/loading/error state.
- Standard free writing untuk expressive, reflective, gratitude, dan brain dump.
- Create, read, update, delete dengan konfirmasi yang proporsional.
- Pencarian lokal pada body/optional title, filter tanggal/mood sederhana, no-result recovery, dan history yang dapat dihapus.
- `Emotion` opsional dengan raw identifier stabil; copy UI memakai mood/suasana.
- One-line invariant yang tidak merusak teks.
- Timer lima menit berdasarkan deadline absolut.
- Local persistence, migration baseline, privacy lock sebelum beta.
- Halaman Pengaturan native untuk app lock opt-in, relock interval, default entry mode, history clear, local-storage/privacy info, dan version/build.
- Accessibility, localization, dark mode, lifecycle, error recovery, dan test kritis.

### Non-goals

- Prompt/guided journal, media, goal, insight, reminder, streak, sharing, account, sync, subscription, atau AI.
- Editor terpisah untuk setiap istilah journaling yang sebenarnya memakai perilaku sama.
- Diagnosis mood atau klaim kesehatan.

## 3. User journeys

### Journal List shell dan navigasi

1. Empty state dan populated state memakai header yang sama: judul `Jurnal`, tombol Search (`magnifyingglass`), dan tombol Settings (`gearshape`).
2. Satu tombol compose berbentuk pensil hijau berada di kanan bawah dan membuka sheet `Mau menulis seperti apa?`.
3. Journal List fase kuning tidak memakai tombol ellipsis agar Search dan Settings selalu memiliki makna serta tujuan yang eksplisit.
4. Item Journal List dan hasil Search membuka Journal Detail yang sama; kita tidak membuat dua detail screen dengan perilaku berbeda.
5. Search dan Settings adalah destination screen dengan navigasi kembali yang jelas. Keduanya tidak menampilkan tombol compose.

### Presentation contract untuk menulis dan membaca

1. Editor memakai navigation shell yang konsisten: keluar/kembali di kiri, konteks `Catatan Baru` atau `Edit Catatan` di tengah, dan `Simpan` di kanan.
2. Standard menyediakan area menulis utama tanpa judul, jumlah kata, atau mood wajib. Mood tetap metadata opsional yang dapat dipilih, diganti, atau dihapus.
3. One Line menjelaskan batas `250` karakter tanpa copy yang menghakimi dan menampilkan penghitung `jumlah/250`. Memilih Five Minute langsung membuka editor dengan countdown berjalan; pengguna boleh menyimpan lebih awal, sedangkan deadline menyimpan otomatis dan menutup editor hanya setelah save berhasil.
3. One Line menjelaskan batas satu kalimat maksimal 250 karakter tanpa copy yang menghakimi, memakai satu input body tanpa title, menampilkan penghitung `jumlah/250`, dan menyimpan kalimat sebagai body dengan title `nil`. Memilih Five Minute langsung membuka editor dengan countdown berjalan; pengguna boleh menyimpan/menyelesaikan lebih awal, sedangkan deadline menyimpan otomatis bila sesi masih berjalan. Editor menutup hanya setelah save berhasil.
4. Journal Detail adalah read-only presentation yang sama ketika dibuka dari Journal List maupun Search. Ellipsis diizinkan hanya di Detail untuk action entry-specific `Edit Catatan` dan `Hapus Catatan`.
5. Dirty editor meminta konfirmasi sebelum perubahan dibuang. Save failure mempertahankan seluruh teks, menyatakan bahwa catatan belum tersimpan, dan menawarkan retry.
6. Judul sintetis pada papan desain hanyalah contoh presentasi dan tidak disimpan. Standard/Five Minute memakai optional title terpisah; One Line menyimpan kalimat sebagai body dengan title `nil`; daftar memakai cuplikan body ketika title tidak tersedia.

### Standard

1. Buka list.
2. Pilih buat entry.
3. Pilih Standard atau langsung masuk ke default yang disetujui.
4. Mood boleh dipilih atau dilewati.
5. Tulis tanpa judul/jumlah kata wajib.
6. Simpan; entry tampil paling baru.

### One-line

1. Pilih One Line.
2. UI menjelaskan maksimum `250` karakter dan menampilkan penghitung `jumlah/250` tanpa memberi rasa gagal.
3. Entry menyimpan body tanpa title. Newline tidak diterima sebagai isi tersimpan; paste/input berlebih tidak dipotong diam-diam.
4. Pengguna dapat menyimpan, mengedit, atau mengubah mode hanya jika keputusan UX mengizinkan.
2. UI menjelaskan batas singkat tanpa memberi rasa gagal.
3. Pengguna menulis pada satu input body tanpa field title dan melihat penghitung `jumlah/250`.
4. Batas maksimum adalah 250 karakter yang dirasakan pengguna. Paste/newline dinormalisasi sesuai aturan domain tanpa menghilangkan atau memotong teks secara diam-diam.
5. Entry menyimpan kalimat sebagai body, title `nil`, dan tampil pada daftar dengan body sebagai identitas utama.
6. Pengguna dapat menyimpan, mengedit, atau mengubah mode hanya jika keputusan UX mengizinkan.

### Five-minute

1. Pilih Five Minutes.
2. Editor terbuka dan timer langsung berjalan tanpa ready state.
3. Background/foreground menghitung ulang dari deadline.
4. Pengguna boleh menekan Selesai/Simpan sebelum deadline; `endedAt` mencatat waktu aktual dan alur save normal dijalankan.
5. Jika tidak diselesaikan lebih awal, saat deadline tercapai aplikasi menyimpan otomatis dan kembali ke daftar setelah save berhasil tanpa completed screen.
6. Jika save gagal, editor tetap terbuka, tulisan dipertahankan, dan pengguna dapat mencoba lagi. Pengguna tetap dapat keluar sesuai discard policy yang disetujui.
3. Pengguna boleh memilih Simpan/Selesai sebelum deadline; `endedAt` mencatat waktu aktual dan aplikasi kembali ke daftar setelah save berhasil.
4. Background/foreground menghitung ulang dari deadline. Jika sesi masih berjalan saat deadline tercapai, aplikasi menyimpan otomatis dan kembali ke daftar setelah save berhasil tanpa completed screen.
5. Jika title dan body sama-sama kosong/whitespace, editor menutup tanpa membuat entry kosong.
6. Jika ada isi tetapi save gagal, editor tetap terbuka, tulisan dipertahankan, dan pengguna dapat mencoba lagi. Pengguna tetap dapat keluar sesuai discard policy yang disetujui.

### Read/edit/delete

1. Buka entry dari list.
2. Baca tanpa memasuki edit secara tidak sengaja.
3. Edit mempertahankan `createdAt` dan memperbarui `updatedAt`.
4. Delete meminta konfirmasi, menghapus secara konsisten, dan menampilkan error bila gagal.

### Search

1. Dari list, tekan tombol Search bermakna `magnifyingglass` dan masuk ke Search screen.
2. Ketik kata untuk mencari body dan optional title, atau gunakan filter tanggal dan satu mood sederhana.
3. Kombinasi text + tanggal + mood memakai logika AND yang dapat dipahami; hasil terbaru tampil lebih dulu.
4. Buka hasil melalui detail yang sama seperti list normal.
5. Jika tidak ada hasil, ubah atau bersihkan pencarian tanpa memengaruhi entry.
6. Query non-empty yang dikirim dapat muncul pada recent searches lokal; hapus satu item atau seluruh history kapan pun.

### Settings dan app lock

1. Buka Pengaturan dari tombol gear pada Journal List.
2. `Kunci Journaly` default mati. Enable menampilkan penjelasan lalu system authentication; cancel/failure tidak mengubah preference.
3. Saat lock aktif, pilih Segera, 1, 5, atau 15 menit. Menonaktifkan lock juga memerlukan autentikasi.
4. Pilih mode awal untuk create flow berikutnya; default `Tanyakan setiap kali` dan entry lama tidak berubah.
5. Kelola/hapus search history tanpa menghapus entry.
6. Baca informasi penyimpanan lokal, privasi, Tentang Aplikasi, serta version/build.
7. Tampilan mengikuti sistem; tidak ada manual theme/font picker pada kuning.

## 4. Domain invariants

- ID, mode, dan mood memakai identifier stabil; user-facing copy tidak disimpan sebagai identity.
- Body tidak boleh hilang karena trimming/normalization tersembunyi.
- Empty/whitespace save behavior diputuskan di JY-001 dan diuji.
- `createdAt <= updatedAt`.
- One-line tidak memiliki title, tidak menerima newline sebagai isi tersimpan, dan body maksimum `250` karakter berdasarkan `String.count`.
- Timer state dihitung dari clock/deadline injectable, bukan jumlah tick UI.
- One-line menyimpan maksimal 250 karakter sebagai body dan title `nil`; jangan menduplikasi body ke title atau membuat title berbasis tanggal. Penghitung memakai `jumlah/250`, dan input berlebih tidak dipotong diam-diam.
- One-line tidak menerima karakter newline setelah normalisasi yang disetujui.
- Timer state dihitung dari clock/deadline injectable, bukan jumlah tick UI. `endedAt` boleh terjadi sebelum deadline melalui tindakan Simpan/Selesai yang eksplisit.
- Repository error tidak boleh membuat UI mengklaim save berhasil.
- Delete dan migration bersifat konsisten; tidak ada zombie entry.
- Search tidak mengubah body/title, membandingkan tanggal sebagai timestamp, mood sebagai stable ID, dan tidak menyimpan normalized copy sebagai sumber kebenaran baru.
- Empty query tanpa filter sama dengan list normal; hasil memiliki urutan terbaru dan tie-breaker stabil.
- History tidak berisi query kosong/setiap keystroke dan tidak menjadi bagian dari `JournalEntry`.
- App lock default mati; preference enable/disable hanya berubah setelah authentication success.
- Unlock state tidak dipersist sebagai kebenaran permanen; relock expiry dihitung dari timestamp/clock.
- Snapshot shield tidak bergantung pada relock timeout dan tidak dapat dimatikan dari Settings.
- Default entry mode hanya memengaruhi entry baru; version/build berasal dari bundle metadata.

## 5. UX states wajib

- List: initial/loading bila relevan, empty, content, recoverable error.
- Search: idle, focused, recent history, filtering, results, no results, recoverable error, clear, dan cancel.
- Editor: pristine, dirty, saving, saved, validation message, save failed, discard confirmation.
- Timer: running, background-resumed, auto-saving, save-failed, dan cancelled; tidak ada ready atau completed screen.
- Lock: disabled, authenticating, unlocked, cancelled, failed, unavailable, locked out.
- Settings: loading, lock off/on, conditional relock picker, preference save success/failure, history clear confirmation/result, info/about.
- Semua destructive action memiliki fokus VoiceOver yang benar dan tidak hanya dibedakan warna.

## 6. Workplan mapping

| Capability | ID |
|---|---|
| Product decisions | JY-000–JY-001 |
| Project foundation | JY-100–JY-102 |
| Domain/persistence | JY-200–JY-202 |
| Standard vertical slice | JY-300–JY-302 |
| Local search/filter/history | JY-303 |
| Mood | JY-400 |
| One-line | JY-500 |
| Five-minute | JY-600–JY-601 |
| Privacy lock and Settings | JY-700–JY-702 |
| Quality/release | JY-800–JY-902 |

Kerjakan acceptance criteria rinci pada `WORKPLAN.md`; tabel ini tidak menggantikannya.

## 7. Test matrix minimum

### Unit

- Entry creation/update timestamp dan invariant.
- Whitespace, newline, emoji, composed character, teks Indonesia, dan teks sangat panjang.
- Emotion nil/set/change/remove serta unknown legacy raw identifier.
- One-line pada batas 249/250/251 karakter, emoji/composed character, paste, dan newline tanpa kehilangan teks.
- Timer before/at/after deadline, penyelesaian lebih awal, clock jump, background gap, cancellation, dan deinit.
- Lock state transitions dengan fake authentication.
- Preference defaults/persistence, relock expiry dengan fake clock, default-mode mapping, dan history-clear coordination.
- Search normalization, query/filter combination, history deduplication/order/clear, dan empty/no-result behavior.

### Integration

- CRUD in-memory dan persistent store.
- Relaunch persistence.
- Sort stabil ketika timestamp sama.
- Save/delete failure serta rollback UI.
- Schema migration fixture.
- Search body/optional title, timestamp range, mood ID, stable newest-first ordering, dan synthetic large dataset.

### UI/manual

- First launch → create → save → read → edit → delete.
- List → search text/filter → open result → clear/cancel; recent history → delete one/all; no-result → recovery.
- Semua mode, keyboard/dictation/paste, rotate/lifecycle bila didukung.
- App lock success/cancel/failure dan app-switcher snapshot.
- Settings navigation, enable/disable lock, relock choices, mode awal, clear history, info/about, dan relaunch persistence.
- Dynamic Type terbesar, VoiceOver, Voice Control, dark/light, Reduce Motion.
- Low storage/storage unavailable yang dapat disimulasikan.

## 8. Privacy and safety

- Tidak ada journal payload di OSLog, crash breadcrumb, test attachment, atau analytics.
- Tidak ada search query, filter, history, result snippet, atau sensitive result metadata di log/analytics.
- App lock adalah access barrier, bukan klaim enkripsi database.
- App lock activation tetap opt-in/default off; snapshot protection dan larangan sensitive logging adalah baseline yang bukan toggle.
- Backup/iCloud behavior sandbox aplikasi harus didokumentasikan sesuai perilaku aktual.
- Copy mendukung fleksibilitas; tidak ada streak, guilt, diagnosis, atau janji manfaat klinis.

## 9. Keputusan terbuka

- Draft/autosave/discard behavior untuk Standard dan One Line; mode Five Minute sudah diputuskan dapat disimpan lebih awal atau auto-save pada deadline dan hanya menutup setelah save berhasil.
- Empty entry policy.
- Draft/autosave/discard behavior untuk Standard dan One Line. Mode Five Minute sudah diputuskan dapat diselesaikan lebih awal melalui Simpan/Selesai atau auto-save pada deadline; kedua jalur hanya menutup setelah save berhasil.
- Copy validasi untuk percobaan save manual ketika title dan body kosong; aturan domainnya sudah ditetapkan tidak membuat entry kosong.
- Apakah mode entry boleh diubah setelah entry dibuat; mode awal untuk entry baru sudah diputuskan default `Tanyakan setiap kali`.
- Display label, icon/emoji, warna, dan localization untuk lima Emotion; raw identifier domain sudah ditetapkan.
- Date-filter presets/exact range serta maksimum/retention recent search history.

## 10. Completion gate

- [ ] Semua JY-000–JY-902 yang diwajibkan scope selesai.
- [ ] End-to-end core loop lulus tanpa internet.
- [ ] Migration/relaunch/error/lifecycle tests lulus.
- [ ] Accessibility, localization, privacy, dan lock audit lulus.
- [ ] Tidak ada S0/S1 known issue.
- [ ] Evidence dan user acceptance tercatat di `STATUS_CHECKLIST.md`.
