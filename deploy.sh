#!/usr/bin/env bash
# 유천팩토피아 정보 허브 — GitHub Pages 배포 도우미
# 사용법: 저장소를 먼저 만든 뒤(https://github.com/new, name: yoochun-factopia, Public)
#         bash deploy.sh
set -euo pipefail

cd "$(dirname "$0")"
REPO="${1:-ltender-art/yoochun-factopia}"

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  echo "이 폴더가 git 저장소가 아닙니다. README.md의 A 방법을 참고하세요." >&2
  exit 1
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "https://github.com/${REPO}.git"
fi

echo "→ main 브랜치 푸시"
git push -u origin main
echo "→ gh-pages 브랜치 푸시"
git push origin main:gh-pages

cat <<TXT

푸시 완료. 마지막 한 단계:

  GitHub → ${REPO} → Settings → Pages
  Source: Deploy from a branch
  Branch: gh-pages  /(root)  → Save

1~2분 뒤 접속 확인:
  https://ltender-art.github.io/yoochun-factopia/

푸시가 403으로 막히면, 이 저장소가 Pickle의 GitHub 연결에 포함되지 않은 것입니다.
  https://github.com/apps/pickle/installations/new 에서 저장소를 추가하거나,
  GitHub Desktop·본인 계정 git으로 한 번만 푸시하면 됩니다.
TXT
