# 📂 claude-workspace

Claude Code와 함께 작업하는 **메인 작업 폴더**입니다.

---

## 폴더 구조

```
~/claude-workspace/
├── CLAUDE.md              # Claude Code 지침서 (규칙·소통 방식·작업 원칙)
├── README.md              # 지금 보고 있는 파일 — 폴더 안내
├── SECURITY.md            # 🚨 키 노출 시 비상 매뉴얼
├── DEPLOY.md              # 🚀 포트폴리오 Vercel 배포 가이드
├── .gitignore             # Git에 올리지 않을 파일 목록
├── .env                   # 🔒 API 키·비밀번호 (Git 제외 · 절대 공유 금지)
├── weather.txt            # 강남구 날씨·미세먼지 기록 (매일 09:00 자동 추가)
│
├── tasks/
│   ├── todo.md            # 오늘 할 일 (체크리스트)
│   └── progress.md        # 한 일 기록 (append-only, 추가만)
│
├── scripts/
│   ├── weather.ps1        # 날씨·대기질 API 조회 → weather.txt 에 추가
│   └── send_discord.ps1   # weather.txt 최신 기록 → 디스코드 전송 (.env 웹후크 사용)
│
├── portfolio/             # 🌐 Vercel 배포 폴더 (Root Directory = portfolio)
│   ├── index.html         # 포트폴리오 웹페이지 (기본 다크 + 전환 버튼)
│   ├── 404.html           # 없는 주소 접속 시 페이지
│   ├── favicon.svg        # 브라우저 탭 아이콘
│   └── vercel.json        # Vercel 설정 (깔끔한 주소 + 보안 헤더)
│
└── docs/                  # 🔒 개인 문서 (Git 제외)
    ├── resume.pdf         #    이력서
    └── sales.csv          #    매출 데이터
```

> 🔒 표시된 파일은 `.gitignore` 로 제외되어 GitHub에 올라가지 않습니다.

폴더 밖에서 관련된 파일:

```
~/.ssh/
├── oracle-server.key  # 🔒 오라클 서버 SSH 키 (절대 공유 금지)
└── config             # SSH 별칭 등록 → `ssh oracle-server` 로 접속
```

---

## 각 파일 용도

| 파일 | 용도 | 누가 수정? |
|---|---|---|
| `CLAUDE.md` | Claude가 매번 읽는 규칙서 | 나 |
| `SECURITY.md` | 키 노출 시 대응 순서 | 나 / Claude |
| `tasks/todo.md` | 작업 계획·체크리스트 | Claude (내 OK 후 실행) |
| `tasks/progress.md` | 작업 완료 기록 | Claude (끝날 때마다 추가) |
| `.env` | 비밀 키 보관 | **나만** (직접 편집) |
| `scripts/*.ps1` | 날씨 수집·디스코드 알림 자동화 | Claude (내 OK 후) |
| `weather.txt` | 날씨 기록 (자동 생성) | 스크립트 |
| `portfolio/` | 포트폴리오 페이지 | 나 / Claude |

---

## 작업 흐름

1. **시작** → Claude가 `tasks/todo.md` 확인
2. **계획** → 3단계 이상이면 `todo.md` 에 계획 작성 → 내가 OK
3. **실행** → 한 단계씩, 실제로 돌려보고 확인
4. **마무리** → `tasks/progress.md` 에 한 일 기록

---

## 🔒 보안 한 줄 요약

- 키는 `.env` 에만. 코드·채팅에 직접 붙여넣지 않기.
- 노출 의심 → `SECURITY.md` 열기 → **폐기 → 재발급 → 교체 → 이력 확인**
