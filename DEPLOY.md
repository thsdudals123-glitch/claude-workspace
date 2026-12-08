# 🚀 포트폴리오 Vercel 배포 가이드

`portfolio/` 폴더를 Vercel 에 **정적 사이트**로 배포하는 방법입니다.
빌드 과정이 없는 순수 HTML 이라 설정만 맞추면 바로 올라갑니다.

> ℹ️ Vercel 화면 구성은 수시로 바뀔 수 있어요. 버튼 이름이 조금 달라도 같은 의미의 항목을 찾으면 됩니다.

---

## 📌 현재 배포 상태 (2026-12-08 설정 완료)

| 항목 | 값 |
|---|---|
| 🌐 사이트 주소 | **https://sym-portfolio-one.vercel.app** |
| Vercel 프로젝트 | `sym-portfolio` (계정 thsdudals123-2203) |
| 연결된 레포 | `thsdudals123-glitch/claude-workspace` (GitHub) |
| 배포 방식 | **`main` 에 push → 자동 배포** |
| Root Directory | **`portfolio`** ✅ (+ 폴더 밖 파일은 빌드에도 사용 안 함) |
| 업로드 제외 | `portfolio/.vercelignore` → `.env*`, `.vercel`, `.gitignore` |

> 아래 "배포 단계"는 처음 세팅할 때의 참고용이에요. 이미 끝났으니 **이제는 push 만 하면 됩니다.**
>
> ⚠️ `portfolio/.env.local` 은 Vercel CLI 가 만든 접속 토큰 파일이에요. Git 에서 제외되어 있고 배포에서도 빠지지만, **절대 공유하지 마세요.**

---

## ⚠️ 가장 중요한 한 가지

### Root Directory 를 반드시 `portfolio` 로 지정하세요

지정하지 않으면 **레포 전체**가 웹사이트로 공개됩니다.
→ `내사이트.vercel.app/CLAUDE.md`, `/SECURITY.md`, `/weather.txt`, `/scripts/...` 를 **누구나 열람** 가능해져요.
(레포가 private 여도 배포된 사이트는 public 입니다.)

---

## 📁 배포되는 파일

```
portfolio/
├── index.html     # 메인 페이지 (기본 다크 + ☀️/🌙 전환)
├── 404.html       # 없는 주소 접속 시 페이지 (Vercel 이 자동 사용)
├── favicon.svg    # 브라우저 탭 아이콘
└── vercel.json    # Vercel 설정 (깔끔한 주소 + 보안 헤더)
```

---

## ✅ 배포 단계

### 1. Vercel 가입 / 로그인
- https://vercel.com → **Continue with GitHub** 로 로그인

### 2. 프로젝트 가져오기
- 대시보드 → **Add New… → Project**
- 목록에서 `claude-workspace` → **Import**
- 목록에 안 보이면: **Adjust GitHub App Permissions** → `claude-workspace` 레포 접근 허용
  (private 레포라서 Vercel 에 권한을 줘야 보여요)

### 3. 설정 (Configure Project) — 여기가 핵심

| 항목 | 값 |
|---|---|
| Project Name | 원하는 이름 (주소가 됨 → `이름.vercel.app`) |
| Framework Preset | **Other** |
| **Root Directory** | **`portfolio`** ← **Edit 눌러서 꼭 변경!** |
| Build Command | 비워두기 (빌드 없음) |
| Output Directory | 비워두기 (기본값) |
| Environment Variables | **아무것도 넣지 마세요** (필요 없음) |

### 4. Deploy 클릭
- 1분 이내에 완료 → `https://이름.vercel.app` 주소 발급

---

## 🔍 배포 후 확인 체크리스트

- [ ] `https://이름.vercel.app` 접속 → 다크모드로 열림
- [ ] 오른쪽 위 ☀️ 버튼 → 라이트 전환, 새로고침해도 유지
- [ ] 브라우저 탭에 `손` 아이콘 표시
- [ ] 휴대폰으로 접속해도 잘림 없음
- [ ] `https://이름.vercel.app/없는주소` → 커스텀 404 페이지
- [ ] 🔒 **`https://이름.vercel.app/CLAUDE.md` → 404 가 떠야 정상**
      (CLAUDE.md 내용이 보이면 Root Directory 설정이 잘못된 것 → 3번 다시 확인)
- [ ] GitHub 연락처 카드 클릭 → 내 GitHub 프로필 열림

---

## 🔄 이후 업데이트

Git 에 연결했으므로 **push 하면 자동 배포**됩니다.

| 어디에 push | 결과 |
|---|---|
| `main` 브랜치 | 실제 사이트(Production) 자동 갱신 |
| 다른 브랜치 | 미리보기(Preview) 주소 생성 — 실제 사이트는 그대로 |

→ 새 기능은 브랜치에서 만들고, Preview 주소로 확인한 뒤 main 에 머지하면 안전해요.

### (선택) 포트폴리오와 무관한 변경엔 배포 생략
`tasks/todo.md` 같은 파일만 바뀌어도 배포가 돌아가는 게 싫다면:
- Vercel 프로젝트 → **Settings → Git → Ignored Build Step** → Custom:
  ```
  git diff --quiet HEAD^ HEAD -- .
  ```
  (Root Directory 가 `portfolio` 라서 `.` 은 portfolio 폴더를 뜻해요 → 이 폴더가 안 바뀌면 배포 건너뜀)

---

## 🌐 (선택) 나중에 할 것

- **내 도메인 연결**: Vercel 프로젝트 → Settings → Domains
- **링크 미리보기 이미지**: 도메인이 정해지면 `index.html` 에
  `og:url`, `og:image`(1200×630 이미지) 메타 태그 추가
  (이미지 주소는 `https://...` 전체 주소여야 해서 지금은 비워둠)
