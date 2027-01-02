#!/bin/sh
# Cek dokumen repo tugas: perintah yang sama untuk lokal dan Woodpecker.
# Baca-saja, tanpa jaringan. Jalankan dari root repo: sh scripts/check-docs.sh
set -eu
fail=0
err() { echo "GAGAL: $1" >&2; fail=1; }

for f in README.md AGENTS.md CONTRIBUTING.md SECURITY.md SUPPORT.md \
         .gitignore .gitattributes .editorconfig .woodpecker.yaml \
         scripts/check-docs.sh scripts/check-links.sh \
         docs/peninjauan-ci.md \
         .github/ISSUE_TEMPLATE/config.yml \
         .github/ISSUE_TEMPLATE/pertanyaan.md \
         .github/ISSUE_TEMPLATE/bug.md \
         .github/ISSUE_TEMPLATE/fitur.md \
         .github/ISSUE_TEMPLATE/audit.md; do
  [ -s "$f" ] || err "berkas wajib hilang/kosong: $f"
done

grep -q 'SMK Negeri 1 Kediri' README.md || err "identitas sekolah hilang"
grep -q '^## Checklist penyelesaian' README.md || err "checklist hilang"
grep -q '^## Glosarium singkat' README.md || err "glosarium hilang"
grep -q '^## Langkah praktik terbimbing' README.md || err "langkah praktik hilang"
grep -q '^## Atribusi dan lisensi materi' README.md || err "atribusi materi hilang"
grep -Eq '^### .*Optional next steps' README.md || err "bagian Optional next steps hilang"
grep -q 'first-draft-content' README.md || err "peringatan branch yatim hilang"
[ ! -e LICENSE ] || err "LICENSE tidak boleh ditambahkan atas materi pihak ketiga tanpa keputusan pemilik"

# outline heading: tepat satu H1 dan level tidak melompat lebih dari satu
awk '/^#{1,6} / { n=length($1); if (n==1) h1++; if (prev && n>prev+1) bad=1; prev=n }
     END { exit !(h1==1 && !bad) }' README.md \
  || err "outline heading README rusak (H1 harus satu, level tidak boleh melompat)"

# tautan lama yang bergantung redirect tidak boleh kembali
if grep -R -qE 'guides\.github\.com|lab\.github\.com|education\.github\.community|https://github\.community/|docs\.github\.com/en/github/' \
     README.md AGENTS.md CONTRIBUTING.md SECURITY.md SUPPORT.md; then
  err "tautan lama (guides/lab/komunitas/docs path lama) ditemukan"
fi

# image CI ter-pin digest dan trigger hanya push/PR
grep -Eq 'image: alpine:[0-9]+\.[0-9]+@sha256:[0-9a-f]{64}' .woodpecker.yaml \
  || err ".woodpecker.yaml: image alpine belum ter-pin digest"
grep -q 'event: \[push, pull_request\]' .woodpecker.yaml \
  || err ".woodpecker.yaml: filter event push/pull_request hilang"
[ ! -d .github/workflows ] || err ".github/workflows ada; CI hanya Woodpecker"

# template issue: frontmatter + peringatan redaksi; blank issue mati
for t in .github/ISSUE_TEMPLATE/pertanyaan.md .github/ISSUE_TEMPLATE/bug.md \
         .github/ISSUE_TEMPLATE/fitur.md .github/ISSUE_TEMPLATE/audit.md; do
  [ "$(head -n 1 "$t")" = "---" ] || err "$t: frontmatter tidak di baris pertama"
  grep -q '^name:' "$t" || err "$t: name hilang"
  grep -q '^about:' "$t" || err "$t: about hilang"
  grep -qi 'jangan tempel token' "$t" || err "$t: peringatan redaksi hilang"
done
grep -q '^blank_issues_enabled: false' .github/ISSUE_TEMPLATE/config.yml \
  || err "config.yml: blank issue harus mati"

# tautan relatif di dokumen lokal menunjuk berkas yang ada
for doc in README.md AGENTS.md CONTRIBUTING.md SECURITY.md SUPPORT.md; do
  for target in $(grep -oE '\]\([A-Za-z0-9_./-]+\.md\)' "$doc" | sed 's/^](//; s/)$//' | sort -u); do
    [ -f "$target" ] || err "$doc: tautan relatif rusak ke $target"
  done
done

# pola secret yang jelas (nilai tidak dicetak); script ini dikecualikan
if grep -R -E -q 'ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY' \
     --exclude=check-docs.sh --exclude-dir=.git .; then
  err "pola secret terdeteksi; periksa manual, jangan cetak nilainya"
fi

if [ "$fail" -ne 0 ]; then
  echo "check-docs: GAGAL" >&2
  exit 1
fi
echo "check-docs: OK"
