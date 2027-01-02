# Peninjauan berkala CI dan tata kelola repo

Dokumen pengelola repo tugas. Ditulis 2 Januari 2027.

## CI Woodpecker

- Pipeline `.woodpecker.yaml` hanya berjalan pada event `push` dan
  `pull_request` (filter `when`), menjalankan `scripts/check-docs.sh`
  sebagai gerbang (berkas wajib, outline heading, tautan relatif,
  penolakan tautan lama yang bergantung redirect, template issue,
  pola secret) dan `scripts/check-links.sh` sebagai langkah
  `failure: ignore` untuk cek hidup tautan eksternal. GitHub Actions
  sengaja nonaktif; jangan membuat `.github/workflows/`.
- Image ter-pin digest (`alpine:3.25@sha256:...`). **Tinjau pin
  minimal tiap kuartal** atau saat ada CVE image: cek tag Alpine
  stabil terbaru, ambil digest manifest dari registry, ganti
  tag+digest sekaligus, jalankan `sh scripts/check-docs.sh` dan
  `sh scripts/check-links.sh`, lalu pastikan pipeline Woodpecker
  commit itu hijau.
- Webhook GitHub ke ci.dijoki.in menerima event yang lebih luas dari
  kebutuhan pipeline (termasuk deployment, release,
  pull_request_review). Mempersempitnya adalah pengaturan
  GitHub/Woodpecker yang bisa tertimpa aktivasi ulang, jadi keputusan
  pengelola — jangan mengubah manual sepihak. Filter `when` sudah
  memastikan event ekstra tidak menjalankan langkah apa pun.

## Usulan pengaturan repo (keputusan pengelola, belum diterapkan)

- Proteksi branch `main`: wajib pull request, minimal 1 review guru,
  status check Woodpecker wajib hijau, larang force-push/penghapusan.
  `CODEOWNERS` hanya bila username/team reviewer dipastikan.
- Branch yatim `first-draft-content` (tanpa leluhur bersama dengan
  `main`): arsipkan sebagai tag lalu hapus, atau pertahankan dengan
  penjelasan — sesudah dipastikan tidak dipakai GitHub Classroom.
  Siswa sudah diperingatkan di README untuk tidak memakainya.
- Aktifkan private vulnerability reporting dan secret scanning +
  push protection (keduanya terverifikasi masih nonaktif pada
  2 Januari 2027), dan tetapkan kanal laporan privat resmi yang
  dicantumkan di `SECURITY.md`.
- Tinjau kolaborator/admin berkala; cabut akses yang tidak perlu.
- Tetapkan konteks kelas/tahun ajaran, penanggung jawab, status
  tugas (aktif/selesai/arsip), nama file refleksi final, reviewer,
  dan tenggat di README; tetapkan status lisensi materi pihak
  ketiga atau privat-kan/arsipkan repo bila tugas selesai.
