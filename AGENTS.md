# AGENTS.md

Repo tugas GitHub Classroom SMK Negeri 1 Kediri (template
`SMK-Negeri-1-Kediri/github-starter-course`), isinya dokumentasi/materi kursus
"The Basics of GitHub". Bukan aplikasi: tidak ada kode, build, atau test.

## Aturan
- Jangan menghapus/menulis ulang materi kursus bawaan template; tambahan lokal
  (identitas, refleksi siswa) ditulis terpisah dan jelas tandanya.
- Materi kursus milik pihak ketiga dan belum berlisensi di repo ini: jangan
  menambahkan LICENSE atas materi itu tanpa keputusan pemilik organisasi.
- Jangan commit secret/token, data pribadi siswa (NIS, nilai, kontak), atau
  artefak editor/OS; lihat `.gitignore`.
- CI hanya Woodpecker (`ci.dijoki.in`, `.woodpecker.yaml`); jangan menambah
  workflow GitHub Actions.
- Issue wajib berbukti: path file + nomor baris, output perintah, atau tautan.
- Pemeriksaan dokumen: `sh scripts/check-docs.sh` (gerbang CI) dan
  `sh scripts/check-links.sh` (cek hidup tautan eksternal, butuh
  jaringan, bukan gerbang); peninjauan berkala CI/tata kelola ada di
  `docs/peninjauan-ci.md`. Branch pengerjaan hanya `main`; branch
  yatim `first-draft-content` jangan dipakai/dihapus tanpa keputusan
  pengelola.
