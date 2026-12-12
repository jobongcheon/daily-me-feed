# daily-me-feed — 자료 모으기

예약 작업(데일리 미 미국판·일본판, 경제 위기와 기회 판독기, 재난 시나리오 플레이북, 숏츠 소재 주간 추천)이
웹 검색 대신 읽을 뉴스 자료를 서버가 하루 두 번(한국 시간 04:50, 17:50) 모아 이 저장소 `data/` 에 올린다.

| 파일 | 쓰는 곳 |
|---|---|
| `data/us.md` | 데일리 미 미국판 |
| `data/jp.md` | 데일리 미 일본판 |
| `data/kr_market.md` | 경제 위기와 기회 판독기 (코스피 마감·외국인 수급·신용융자·세계 큰 뉴스) |
| `data/disaster.md` | 재난 시나리오 플레이북 (최근 10일) |
| `data/shorts.md` | 숏츠 소재 주간 추천 |
| `data/numbers.json` | 하이일드 가산금리·NFCI·미 국채 10년물 경매·일본 기상청 지진 (공식 자료에서 바로) |
| `data/status.json` | 언제 모았는지, 못 읽은 곳 |

- `collect.py` — 모으는 프로그램(파이썬 기본 기능만). `python3 collect.py` 또는 `python3 collect.py us jp`
- `sources.json` — 어디서 모을지 목록. 공급처를 더하거나 빼려면 여기만 고친다.
- `run.sh` — 서버에서 모으고 올리기. `systemd/` — 하루 두 번 예약. `install.sh` — 서버에 예약 등록.

"제목만"이라고 적힌 묶음(구글 뉴스 경유: AP·로이터 등)은 기사 주소가 없다. 신문에 거는 주소는 주소가 붙은 묶음에서 고른다.

## 지금 돌아가는 방식 (2026-12-12부터)

오라클 ARM 무료 서버(오사카)에 자리가 없어서, 서버 대신 **깃허브 액션**이 하루 두 번 모은다.

- 설정 파일: `.github/workflows/collect.yml`
- 시각: 한국 시간 04:50, 17:50 (깃허브 사정으로 5~20분 늦을 수 있음)
- 손으로 한 번 돌리기: `gh workflow run collect.yml`
- ESPN은 깃허브 쪽 접속을 막아서 실패로 남는다. CBS Sports·Yahoo Sports로 보강했다.
- 나중에 서버(feed-server)가 생기면 `install.sh`로 옮기고 위 설정 파일의 schedule을 지운다.
