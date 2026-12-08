# 📒 작업 기록 (progress)

> **append-only** — 아래에 계속 추가만 합니다. 기존 기록은 지우거나 고치지 않습니다.
> 형식: `## 날짜 — 작업 제목` + 한 일 요약

---

## 2026-12-08 — 작업 환경 구축

1. `tasks/` 폴더 생성, `todo.md`(할 일)·`progress.md`(한 일) 작성
2. `SECURITY.md` 작성 — 키 노출 시 비상 대응 매뉴얼 (OpenRouter / Oracle SSH / WordPress)
3. `README.md` 작성 — 폴더 구조와 각 파일 용도 정리

## 2026-12-08 — 다운로드 폴더 정리

1. `~/Downloads/` 에 `images/`, `docs/`, `misc/` 폴더 생성
2. 이미지 3개 → `images/`, 문서 4개 → `docs/`, 나머지 6개(exe·msi·zip·mp4) → `misc/`
3. `desktop.ini` 는 시스템 파일이라 그대로 둠
4. `mv -n` 으로 이동 (덮어쓰기 없음, 삭제 없음) — 14개 전부 확인 완료

## 2026-12-08 — 강남구 날씨·미세먼지 자동 저장

1. `scripts/weather.ps1` 작성 — Open-Meteo 날씨·대기질 API (키 불필요), 강남구 좌표 37.5172, 127.0473
2. 결과는 `weather.txt` 에 날짜별로 추가, 실패 시 `weather_error.log` 기록, 3회 재시도
3. Python 미설치 → PowerShell 사용. 한글 깨짐 방지를 위해 스크립트를 UTF-8 BOM 으로 저장
4. 작업 스케줄러 `WeatherGangnam` 등록 — 매일 09:00, 놓치면 PC 켜질 때 실행, 현재 사용자 권한
5. 수동 실행 + 스케줄러 즉시 실행 모두 결과 코드 0, `weather.txt` 정상 기록 확인
- 삭제 방법: `Unregister-ScheduledTask WeatherGangnam`

## 2026-12-08 — GitHub CLI(gh) 설치

1. winget 으로 `GitHub.cli` 설치 (공식 저장소, 설치 파일 해시 검증 통과)
2. `gh version 2.106.1` 실행 확인 — 위치 `C:\Program Files\GitHub CLI\gh.exe`
3. 로그인(`gh auth login`)은 아직 안 함

## 2026-12-08 — GitHub private 레포 업로드

1. `.gitignore` 작성 — `.env`, 키 파일(`*.key`, `*.pem`, `id_rsa*`), `*credentials*`, 로그·백업, `docs/`(이력서·매출 데이터) 제외
2. `README.md` 폴더 구조에 `scripts/`, `portfolio/`, `docs/`, `weather.txt`, `.gitignore` 추가
3. 커밋 전 비밀키 검사 → 노출 없음
4. Git 사용자 정보를 GitHub noreply 이메일로 설정 (이 폴더에만, 개인 이메일 비노출)
5. 첫 커밋 `Initial setup` (10개 파일) → private 레포 생성 후 push
6. 확인: visibility = PRIVATE, 원격 파일 10개, `.env`·`docs/` 없음
- 레포: https://github.com/thsdudals123-glitch/claude-workspace
