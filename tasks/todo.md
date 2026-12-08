# ✅ 오늘 할 일 (todo)

> 작업 시작 시 이 파일을 먼저 확인합니다.
> 완료한 항목은 `[x]` 로 체크하고, 한 일은 `progress.md` 에 기록합니다.

---

## 2026-12-08 — 작업 환경 구축

- [x] 1. `tasks/` 폴더 + `todo.md`, `progress.md` 생성
- [x] 2. `SECURITY.md` 비상 매뉴얼 작성
- [x] 3. `README.md` 로 폴더 구조 정리

## 2026-12-08 — 다운로드 폴더 정리 (✅ 완료)

- [x] 1. `~/Downloads/` 안에 `images/`, `docs/`, `misc/` 폴더 만들기
- [x] 2. 이미지 3개 → `images/` (png)
- [x] 3. 문서 4개 → `docs/` (pdf, doc, md)
- [x] 4. 나머지 6개 → `misc/` (exe, msi, zip, mp4)
- [x] 5. `desktop.ini` 는 그대로 둠 (Windows 시스템 파일)
- [x] 6. 이동 후 개수 확인 (14 = 3 + 4 + 6 + 1)
- 안전장치: `mv -n` (같은 이름이 있으면 덮어쓰지 않고 건너뜀)

## 2026-12-08 — 강남구 날씨·미세먼지 자동 저장 (✅ 완료)

- [x] 1. `scripts/weather.ps1` 작성 (PowerShell — Python 미설치라서)
  - Open-Meteo 날씨 API + 대기질 API (API 키 불필요)
  - 강남구 좌표 37.5172, 127.0473
  - 기온·체감·습도·풍속·날씨상태·최고/최저·강수확률 + PM10·PM2.5 (좋음/보통/나쁨/매우나쁨)
  - `weather.txt` 에 날짜별로 **아래에 추가** (덮어쓰지 않음)
  - 실패 시 `weather_error.log` 에 기록
- [x] 2. 수동 실행 테스트 → `weather.txt` 내용 확인
- [x] 3. Windows 작업 스케줄러에 "매일 09:00" 등록 (⚠️ 시스템 설정 변경 — 별도 확인)
- [x] 4. 스케줄러로 즉시 1회 실행해서 동작 확인
- [x] 5. progress.md 기록

## 2026-12-08 — 날씨 정보 디스코드 전송 (🔄 채널 확인 + 4단계 대기)

- [x] 1. (사용자) 디스코드 웹후크 만들기 → `.env` 에 `DISCORD_WEBHOOK_URL=...` 직접 저장
- [x] 2. `scripts/send_discord.ps1` 새로 작성 (기존 weather.ps1 은 수정 안 함)
  - `.env` 에서 웹후크 주소 읽기 (코드에 하드코딩 X, 화면 출력 X)
  - `weather.txt` 의 **마지막 기록**을 디스코드로 전송
  - 마지막 기록이 오늘 날짜가 아니면 "⚠️ 오늘 날씨 수집 실패" 메시지 전송
  - 실패 시 `weather_error.log` 에 기록
- [ ] 3. 수동 실행 테스트 → 디스코드 채널에서 메시지 확인
- [ ] 4. 작업 스케줄러 `WeatherGangnam` 에 두 번째 동작으로 추가 (weather.ps1 → send_discord.ps1 순서)
- [ ] 5. 스케줄러 즉시 실행으로 전체 흐름 확인 + progress.md 기록

## 다음에 할 일 (제안)

- [ ] `.env` 파일 만들고 키 넣기 (직접 입력 — Claude에게 키를 보여주지 말 것)
- [x] `.gitignore` 만들기 (`.env`, `*.key`, `*.pem` 등 제외) — Git 사용 시
- [ ] `~/.ssh/oracle-server.key` 배치 + `~/.ssh/config` 에 `oracle-server` 별칭 등록

## 2026-12-08 — GitHub private 레포 업로드 (✅ 완료)

- [x] 1. `.gitignore` 작성 — `.env`, `*.key`, `*.pem`, `id_rsa*`, `*credentials*`, `*.log`, `*.bak` 등 제외
- [x] 2. `README.md` 폴더 구조 업데이트 (docs/, portfolio/, scripts/, weather.txt 반영)
- [x] 3. `git init` → `git add .` → **올라갈 파일 목록 확인** (민감 파일 없는지 검사)
- [x] 4. 첫 커밋 `"Initial setup"`
- [x] 5. `gh repo create claude-workspace --private` 로 비공개 레포 생성 + push
- [x] 6. GitHub에서 private 여부·파일 목록 확인 → progress.md 기록

## 2026-12-08 — 포트폴리오 다크모드 (✅ 완료 · 기본 다크 + 전환 버튼)

- [x] 0. 미커밋 상태인 `tasks/todo.md`, `tasks/progress.md` 를 main 에 먼저 커밋 (브랜치에 섞이지 않게)
- [x] 1. 새 브랜치 `feature/dark-mode` 만들기
- [x] 2. `portfolio/index.html` 다크모드 적용 (방식은 사용자 선택)
- [x] 3. 브라우저로 열어 스크린샷 확인 (다크 배경·글자 대비·버튼·모바일 폭)
- [x] 4. 문제 없으면 브랜치 커밋 → main 에 머지
- [x] 5. GitHub 에 push (main + 브랜치) → 원격 반영 확인 → progress.md 기록

## 2026-12-08 — 포트폴리오 Vercel 배포 준비 (✅ 완료 · 배포는 사용자가 DEPLOY.md 보고 직접) — 배포 자체는 사용자가 직접

- [x] 1. 새 브랜치 `feature/deploy-setup` 만들기
- [x] 2. `portfolio/vercel.json` — 정적 사이트 설정 (빌드 없음, 깔끔한 주소, 보안 헤더, 캐시)
- [x] 3. `portfolio/index.html` — 검색·공유용 메타 태그(설명, 링크 미리보기), 파비콘(아이콘), 연락처 처리
- [x] 4. `portfolio/404.html` — 없는 주소로 들어왔을 때 보여줄 페이지 (다크모드 디자인 통일)
- [x] 5. `DEPLOY.md` — Vercel 직접 배포 단계별 가이드 (⚠️ Root Directory = portfolio 필수)
- [x] 6. 로컬 서버로 실제 확인 (메인·404·헤더) → main 머지 → GitHub push → progress.md 기록
- [x] 7. → Claude 가 직접 배포하기로 변경 (아래 항목)

## 2026-12-08 — 포트폴리오 Vercel 배포 (✅ 완료 · https://sym-portfolio-one.vercel.app)

- [x] 1. (사용자) `! npx vercel login` 으로 브라우저 로그인 — 키·토큰은 Claude 에게 보이지 않게
- [x] 2. `.gitignore` 에 `.vercel/` 추가 (Vercel 연결 정보 폴더, 커밋 금지)
- [x] 3. `portfolio/` 폴더에서 배포 → 올라가는 파일이 portfolio 4개뿐인지 확인
- [x] 4. 실제 주소로 검증: 메인 200 · /CLAUDE.md 404 · 커스텀 404 · 보안 헤더 · 브라우저 화면
- [x] 5. DEPLOY.md 에 배포 주소·방식 기록 → 커밋·push → progress.md 기록
- [ ] 6. (사용자) Vercel 계정 2단계 인증(2FA) 켜기 — https://vercel.com/account/settings/authentication

## 2026-12-08 — 실제 이력서(docs/sympro.pdf)로 포트폴리오 교체 + 배포 (✅ 완료)

- [x] 0. 공개 범위 확인 — 경력·기술·학력·자격증·희망근무만 / 전화·주소·이메일·나이·성별·사진·연봉·학점 제외
- [x] 1. `.gitignore` 를 `docs/` 폴더 전체 제외로 변경 (sympro.pdf 가 제외 안 되던 문제), 기존 index.html 은 `backup/` 에 .bak 백업
- [x] 2. `portfolio/index.html` 내용 교체 (남색 디자인·테마 전환 유지)
- [x] 3. 민감정보 미포함 자동 검사 + 브라우저 화면 확인 (데스크톱·모바일·라이트)
- [x] 4. 커밋 → push → Vercel 자동 배포 → 실서버 확인 → progress 기록

## 2026-12-08 — 포트폴리오 방명록 (Supabase) — 로컬 테스트까지 (✅ 완료 · 미커밋)

- 연결: Supabase URL 은 키의 ref 로 확인 → `https://hniohtyjrkyopwedzski.supabase.co` (전달받은 URL 은 Vercel 주소였음)
- [x] 1. `portfolio/.env.local` 에 SUPABASE_URL / SUPABASE_ANON_KEY 추가 (기존 VERCEL 토큰 유지), `.gitignore` 에 `.env.local` 명시
- [x] 2. `supabase/messages.sql` — messages(id, name, content, created_at) + RLS(누구나 읽기·작성, 수정·삭제 불가)
- [x] 3. (사용자) Supabase SQL Editor 에서 messages.sql 실행 — anon 키로는 테이블 생성 불가
- [x] 4. `portfolio/index.html` 맨 아래 방명록 폼 + 목록 UI (supabase-js 없이 REST 직접 호출, textContent 로 XSS 방지)
- [x] 5. `scripts/portfolio-dev.js` — 로컬 서버: .env.local → /config.js 로 전달, vercel.json 헤더 적용
- [x] 6. CSP `connect-src` 에 Supabase 주소 추가
- [x] 7. 로컬 테스트: 읽기·쓰기·검증·수정/삭제 차단 확인
- ⚠️ 이번엔 commit/push 안 함 (push = 자동 배포인데, Vercel 에 키 설정 전이라 방명록이 깨진 채 배포됨)
- [ ] 8. (사용자) Supabase 대시보드에서 테스트 글(id 2, 이름 "테스트") 삭제
- [ ] 9. 배포 준비: Vercel 환경변수 + 빌드 시 config.js 생성 → 그 다음 커밋·push

## 2026-12-08 — 방명록 실서버 배포 (🔄 진행 중)

- [x] 1. Vercel 환경변수 SUPABASE_URL / SUPABASE_ANON_KEY 등록 (production + preview)
- [x] 2. `portfolio/build.js` — dist/ 로 사이트 파일 복사 + 환경변수로 config.js 생성 (키 없음·관리자 키면 빌드 실패), vercel.json 에 buildCommand/outputDirectory
- [x] 3. 로컬 빌드 확인
- [ ] 4. 키 섞임 검사 → 커밋 → push → 자동 배포
- [ ] 5. 실서버: 방명록 목록 표시 · CSP · 비공개 파일 404 확인
