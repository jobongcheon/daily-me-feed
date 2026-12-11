#!/bin/bash
# 서버에서 하루 두 번 도는 것: 자료를 모아 깃허브 저장소(daily-me-feed)에 올린다.
set -u
cd "$(dirname "$0")" || exit 1
git pull -q --rebase --autostash || echo "[경고] 받아오기 실패 — 그대로 진행"
python3 collect.py || echo "[경고] 모으기 중 오류"
git add data
if git diff --cached --quiet; then echo "바뀐 자료 없음"; exit 0; fi
git -c user.name="feed-server" -c user.email="feed-server@users.noreply.github.com" \
    commit -q -m "자료 $(TZ=Asia/Seoul date '+%F %H:%M')"
git push -q && echo "올림 완료 $(TZ=Asia/Seoul date '+%F %H:%M')"
