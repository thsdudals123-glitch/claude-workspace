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

## 2026-12-08 — 포트폴리오 다크모드 (브랜치 → main 머지)

1. 작업 기록을 main 에 먼저 커밋 (`Update task logs`)
2. 브랜치 `feature/dark-mode` 생성 → `portfolio/index.html` 수정
   - 기본 테마를 다크로 (OS 설정과 무관), 라이트는 버튼 선택 시에만
   - 메뉴 오른쪽 ☀️/🌙 전환 버튼, 선택은 localStorage 에 저장
   - 화면 그리기 전에 저장된 테마 적용 → 깜빡임 방지
3. Chrome headless 로 검증: 기본 다크 / 1회 클릭 라이트 / 2회 클릭 다크 / 다시 열어도 선택 유지 / 375px 모바일 폭 정상
   - 테스트 중 두 번 헷갈린 결과(같은 프로필 재사용, 🌙 이모지 grep 누락, 크롬 최소 창 폭 500px)는 모두 테스트 방법 문제였고 코드 문제 아님
4. `--no-ff` 로 main 에 머지 → main·브랜치 모두 GitHub push, 원격 main = 로컬 main (a92e83b) 확인

## 2026-12-08 — 포트폴리오 Vercel 배포 준비 (브랜치 → main 머지)

1. 브랜치 `feature/deploy-setup` 생성
2. `portfolio/vercel.json` — cleanUrls + 보안 헤더 5종 (CSP, X-Frame-Options 등)
3. `portfolio/index.html` — description·Open Graph 메타 태그, 파비콘 연결, 연락처는 GitHub 만 남김(이메일·블로그 예시 값 제거)
4. `portfolio/404.html`(다크 디자인, 저장된 테마 반영), `portfolio/favicon.svg`("손" 아이콘) 추가
5. `DEPLOY.md` 배포 가이드 + README 폴더 구조 반영
6. 로컬에서 Vercel 흉내 서버로 검증: 포트폴리오 밖 파일(CLAUDE.md 등) 404, 커스텀 404, 헤더 적용, CSP 아래서 테마 전환 정상, 모바일 375px 정상
   - 테스트 서버 자체 버그 2개(경로 구분자 비교, 깨진 URL 디코딩) 수정 후 재검증 — 포트폴리오 코드 문제 아님
7. main 머지 → push, 원격 main = 로컬 main (27cd9da) 확인
- 남은 일: 사용자가 Vercel 에서 직접 배포 (Root Directory = portfolio 필수)

## 2026-12-08 — 포트폴리오 Vercel 배포 완료

- 🌐 https://sym-portfolio-one.vercel.app (sym-portfolio 는 이미 사용 중인 이름이라 `-one` 자동 부여)
1. 사용자가 `npx vercel login` 으로 로그인 (첫 시도는 완료 안 됨 → auth 파일 없음 확인 후 재시도)
2. `.gitignore` 에 `.vercel/` 추가
3. `vercel link` 시 예상 밖 동작: GitHub 레포 자동 연결 + Root Directory `.` + `portfolio/.env.local`(OIDC 토큰) 생성 → push 전에 멈추고 사용자 확인
   - 사용자 선택: 자동 배포 유지 / .env.local 은 업로드에서만 제외
4. `vercel project update` 로 Root Directory=portfolio, 폴더 밖 소스 사용 안 함 → inspect 로 확인 후에야 push
5. `portfolio/.vercelignore`(.env*, .vercel, .gitignore) 추가, DEPLOY.md 에 현재 배포 상태 기록
6. main push → Git 자동 배포 Ready
7. 실서버 검증: / 200, CLAUDE.md·SECURITY.md·.env·.env.local·.vercel·vercel.json 등 전부 404, 커스텀 404, 보안 헤더 5종 + HSTS, CSP 아래 스크립트 정상, 화면 확인

## 2026-12-08 — 포트폴리오 배경 남색으로 변경

1. 다크 테마 색상표 교체: 배경 #0b1a33(남색), 카드 #11254a, 선 #1e3560, 글자 #f1f5f9, 보조 #a7b4cc, 배지 #0f3b4c — 대비 검사 전부 WCAG AA 통과 (본문 15.8:1)
2. 404 페이지·파비콘·theme-color 도 같은 남색으로 통일, 라이트 테마는 변경 없음
3. 로컬 스크린샷 확인 (404 가 라이트로 보인 건 테스트 iframe 이 localStorage 공유한 탓 — 단독 실행 시 남색 정상)
4. 커밋 aeecb57 → main push → Vercel 자동 배포 Ready → 실서버에서 남색 반영 확인

## 2026-12-08 — 실제 이력서로 포트폴리오 교체 + 배포

1. `docs/sympro.pdf` 확인 — 전화·주소·이메일·나이·성별·사진·연봉·학점 포함 → 사용자와 공개 범위 확정 (경력·기술·학력·자격증·희망근무만, 연락처는 GitHub)
2. 🔒 발견: `.gitignore` 가 docs 파일을 이름별로만 제외 → 새 PDF 는 제외 안 되던 상태. `docs/` 폴더 전체 제외로 변경
3. 기존 index.html → `backup/portfolio-index-20261208.html.bak` (Git·배포 모두 제외), `.vercelignore` 에 `*.bak` 추가
4. `portfolio/index.html` 재작성: 소개·통계(8년+/14건/5곳)·기술 스택 4분류·경력 5개사 14개 프로젝트·학력·자격증·연락처/희망근무. 남색 디자인·테마 전환 유지
5. 검증: 민감정보 문자열 검사 통과, 데스크톱/375px 가로 넘침 없음, 다크·라이트·모바일 스크린샷 확인
6. 커밋 927a472 → push → Vercel 자동 배포 → 실서버에서 새 내용·민감정보 없음·PDF/백업 404 확인

## 2026-12-08 — 포트폴리오 방명록 (Supabase) 로컬 완성

1. 전달받은 URL 이 Vercel 주소 → anon 키의 ref 로 Supabase 주소 확인 (hniohtyjrkyopwedzski.supabase.co)
2. `portfolio/.env.local` 에 SUPABASE_URL/ANON_KEY 추가 (기존 VERCEL 토큰 유지), `.gitignore` 에 `.env.local` 명시
3. `supabase/messages.sql` 작성 → 사용자가 SQL Editor 에서 실행
4. 방명록 UI (폼 + 최신 50개 목록, textContent 렌더링, 숨은 칸 봇 차단, 30초 쿨다운), CSP connect-src 에 Supabase 추가
5. `scripts/portfolio-dev.js` 로컬 서버 (.env.local → /config.js, 숨김 파일 차단, service_role 키 감지 시 실행 거부)
6. 테스트: 정상 작성 201 / 빈 이름·501자·31자 이름 400 / 작성시간 조작·id 지정·수정·삭제 차단 / CORS 사전확인 통과 / 브라우저 목록 표시
   - 한글 요청이 깨진 건 Git Bash → curl 인코딩 문제 (UTF-8 파일로 재시험해 통과)
7. 커밋·push 안 함 — Vercel 에 키 설정 전이라 배포 시 방명록이 깨짐

## 2026-12-08 — 방명록 실서버 배포

1. Vercel 환경변수 SUPABASE_URL / SUPABASE_ANON_KEY 등록 (Production·Preview, .env.local 에서 stdin 으로 전달 — 화면·명령 기록에 키 안 남김)
2. `portfolio/build.js` — dist/ 로 사이트 복사 + config.js 생성, 키 없음·관리자 키면 빌드 실패 (로컬에서 실패/성공 케이스 확인)
3. `vercel.json` 에 buildCommand=node build.js, outputDirectory=dist / `.gitignore` 에 portfolio/dist/
4. 키 문자열 검사 통과 → 커밋 b4ff02c → push → 빌드 로그에서 build.js 실행 확인
5. 실서버: config.js 값이 .env.local 과 지문 일치, 방명록 목록 표시, CSP 차단 0, 실서버 출처 CORS 통과, build.js·dist·.env.local·supabase/·scripts/ 모두 비공개
   - 중간 "불일치" 는 비교 스크립트의 /tmp 경로 문제 (재확인 시 일치)
6. 로컬 개발 서버 재시작 (build.js·dist 도 404 처리)
