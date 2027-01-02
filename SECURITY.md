# Keamanan & privasi

Repo ini publik dan dipakai untuk tugas kelas.

- Jangan melaporkan token/kata sandi yang tercommit atau data pribadi siswa
  (NIS, nilai, kontak, alamat) lewat issue publik — itu memperluas paparan.
- Sampaikan temuan seperti itu langsung ke guru/pengelola organisasi
  SMK-Negeri-1-Kediri lewat kanal kelas yang berlaku. Kanal privat resmi,
  pengaktifan private vulnerability reporting, dan secret scanning +
  push protection GitHub (ketiganya terverifikasi belum aktif pada
  2 Januari 2027) menunggu keputusan pengelola; jangan mengarang
  alamat kontak di sini. Usulannya dicatat di `docs/peninjauan-ci.md`.
- Bila menemukan secret tercommit: jangan menyalin nilainya ke mana pun,
  catat file/baris dan jenisnya saja, lalu laporkan seperti di atas. Rotasi
  kredensial adalah keputusan pemilik.
- Siswa: jangan commit `.env`, kunci privat, token, atau data pribadi;
  `.gitignore` repo ini sudah memuat pola pengaman umumnya.
