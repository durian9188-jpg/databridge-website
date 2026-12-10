#!/usr/bin/env bash
if [ -z "$1" ]; then
  echo "用法: ./switch-win-link.sh <微软商店正式URL>"
  exit 1
fi
WIN_URL="$1"
python3 -c "
import glob
url = '$WIN_URL'
for f in glob.glob('*.html'):
    s = open(f, encoding='utf-8').read()
    if 'WIN_STORE_PLACEHOLDER' in s:
        open(f, 'w', encoding='utf-8').write(s.replace('WIN_STORE_PLACEHOLDER', url))
        print('已更新 Windows 商店链接:', f)
"
git add *.html && git commit -m "Add official Microsoft Store download link" && git push
