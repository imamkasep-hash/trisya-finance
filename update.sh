#!/data/data/com.termux/files/usr/bin/bash
set -e

cd ~/trisya-finance

src=""
for f in ~/storage/downloads/index*.html ~/download/index*.html; do
  if [ -f "$f" ]; then
    src="$f"
  fi
done

if [ -z "$src" ]; then
  echo "File index*.html tidak ditemukan di Downloads. Menulis via input terminal..."
  echo "Paste kode baru lalu tekan Ctrl+D (atau Vol- + D):"
  cat > index.html
else
  echo "Menimpa index.html dari: $src"
  cp "$src" index.html
fi

echo "index.html berhasil diperbarui."

if [ -n "$1" ]; then
  ./push.sh "$1"
fi
