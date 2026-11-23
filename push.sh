#!/data/data/com.termux/files/usr/bin/bash
set -e

msg="${1:-update Trisya Finance}"

git status -s
if [ -z "$(git status --porcelain)" ]; then
  echo "Tidak ada perubahan untuk di-commit."
  exit 0
fi

git add .
git commit -m "$msg"
git push
echo "Berhasil push ke GitHub: $msg"
