#!/bin/bash
# 서버에 처음 한 번: 예약(타이머) 등록. 저장소는 /opt/feed/daily-me-feed 에 미리 받아 둔다.
set -e
sudo cp /opt/feed/daily-me-feed/systemd/daily-me-feed.service /opt/feed/daily-me-feed/systemd/daily-me-feed.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now daily-me-feed.timer
systemctl list-timers daily-me-feed.timer --no-pager
