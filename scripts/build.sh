#!/bin/bash
# Сборка HTML из исходников docs/. Результат падает в build/, эта папка в git не хранится.
set -e
cd "$(dirname "$0")/.."
mkdir -p build
if command -v asciidoctor >/dev/null; then
  asciidoctor -D build -a toc=left -a sectnums docs/t30-kit.adoc
else
  echo "asciidoctor не найден, пробую через npx"
  npx --yes @asciidoctor/cli asciidoctor -D build -a toc=left -a sectnums docs/t30-kit.adoc
fi
echo "готово: build/t30-kit.html"
