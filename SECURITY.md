# 🚨 SECURITY.md — 키 노출 비상 매뉴얼

> API 키·비밀번호·SSH 키가 **노출된 것 같으면** 이 문서를 위에서부터 순서대로 따라하세요.
> 원칙: **확실하지 않아도 일단 폐기.** 키는 다시 만들면 되지만, 유출된 키는 되돌릴 수 없어요.

---

## 0. 이런 경우가 "노출"이에요

- 키를 GitHub·블로그·카톡·디스코드·스크린샷 등에 **실수로 올렸을 때**
- `.env` 파일이 `git add` / `git push` 됐을 때
- 코드에 키를 **직접 적어둔(하드코딩)** 채로 공유했을 때
- 모르는 사용 내역·요금 청구가 생겼을 때
- 서버에 낯선 로그인 기록이 보일 때

---

## 1. 즉시 할 일 (공통 4단계)

| 순서 | 할 일 | 설명 |
|---|---|---|
| ① | **폐기 (Revoke)** | 노출된 키를 해당 서비스에서 바로 삭제/비활성화 |
| ② | **재발급** | 새 키를 만든다 |
| ③ | **환경변수 교체** | `~/claude-workspace/.env` 의 값을 새 키로 바꾼다 |
| ④ | **사용 이력 확인** | 노출 기간 동안 누가 썼는지 로그·요금 확인 |

> ⚠️ 새 키는 **채팅·Claude에게 붙여넣지 말고** `.env` 파일을 직접 열어서 수정하세요.

---

## 2. 서비스별 대응

### 🔑 A. OpenRouter API 키 (`sk-or-v1-***`)

1. **폐기:** https://openrouter.ai/settings/keys 접속 → 노출된 키 옆 **Delete**
2. **재발급:** 같은 화면에서 **Create Key** → 필요하면 **사용 한도(Credit limit)** 설정
3. **교체:** `.env` 파일에서 해당 줄 수정
   ```
   OPENROUTER_API_KEY=새로운_키
   ```
4. **이력 확인:** https://openrouter.ai/activity 에서 모르는 사용 내역·비용 확인
   → 이상 청구가 있으면 OpenRouter 고객지원에 문의

### 🖥️ B. Oracle 서버 SSH 키 (`~/.ssh/oracle-server.key`)

SSH 키는 "서버 현관문 열쇠"예요. 노출되면 **새 열쇠를 만들고, 서버의 자물쇠도 바꿔야** 해요.

1. **새 키 만들기** (내 PC에서)
   ```bash
   ssh-keygen -t ed25519 -f ~/.ssh/oracle-server-new.key
   ```
2. **새 공개키를 서버에 등록** (아직 기존 키로 접속 가능할 때)
   ```bash
   ssh oracle-server
   nano ~/.ssh/authorized_keys     # 새 공개키(.pub 내용) 추가
   ```
3. **새 키로 접속되는지 먼저 확인** (중요! 안 되면 서버에 못 들어가요)
   ```bash
   ssh -i ~/.ssh/oracle-server-new.key 사용자@서버IP
   ```
4. **기존 공개키 삭제:** 서버의 `~/.ssh/authorized_keys` 에서 옛 키 줄 삭제
5. **내 PC 정리:** 옛 키를 `.bak` 으로 백업 후 새 키 이름을 `oracle-server.key` 로 변경, `~/.ssh/config` 경로 확인
6. **이력 확인:** 서버에서
   ```bash
   last -a | head -30                          # 최근 로그인 기록
   sudo grep "Accepted" /var/log/auth.log      # SSH 접속 성공 기록 (Ubuntu)
   sudo grep "Accepted" /var/log/secure        # (Oracle Linux)
   ```
   → 모르는 IP가 있으면 서버가 이미 침입당했을 수 있어요. Oracle Cloud 콘솔에서 인스턴스 상태도 확인하세요.

> 💡 SSH 접속이 이미 안 되면: Oracle Cloud 콘솔 → 인스턴스 → **Console Connection** 으로 접속해서 복구

### 🌐 C. WordPress (관리자 비밀번호 / 애플리케이션 비밀번호)

1. **폐기:** WP 관리자 → **사용자 → 프로필** → 하단 **애플리케이션 비밀번호** 에서 노출된 항목 **취소(Revoke)**
2. **비밀번호 변경:** 같은 화면에서 관리자 비밀번호 변경 → **"다른 모든 곳에서 로그아웃"** 클릭
3. **교체:** `.env` 의 값 수정
   ```
   WP_APP_PASSWORD=새로운_비밀번호
   ```
4. **이력 확인:**
   - **사용자** 목록에 모르는 관리자 계정이 생겼는지
   - **글·페이지·플러그인** 에 모르는 변경이 있는지
   - 보안 플러그인(Wordfence 등)이 있다면 로그인 기록 확인

---

## 3. Git에 키를 올려버렸다면

> 커밋을 지워도 **이미 노출된 것**으로 봐야 해요. 먼저 **1번(폐기·재발급)** 부터 하세요.

1. 키 폐기·재발급 (위 2번 참고) ← **가장 먼저!**
2. `.gitignore` 에 아래가 있는지 확인
   ```
   .env
   *.key
   *.pem
   id_rsa*
   *credentials*
   ```
3. 저장소에서 파일 추적 해제: `git rm --cached .env`
4. 과거 기록에서 완전 삭제가 필요하면 `git filter-repo` 등을 써야 하는데, **되돌릴 수 없는 작업**이니 Claude에게 단계별로 물어보며 진행하세요.

---

## 4. 예방 체크리스트

- [ ] 키는 `.env` 에만 저장, 코드에는 `환경변수 이름`만 적기
- [ ] `.gitignore` 에 `.env`, `*.key`, `*.pem` 등록
- [ ] OpenRouter 키에 **사용 한도** 설정
- [ ] SSH 키 파일은 본인만 읽을 수 있게 (`chmod 600 ~/.ssh/oracle-server.key`)
- [ ] 스크린샷·화면 공유 전 터미널에 키가 보이지 않는지 확인

---

## 5. Claude Code에게 요청하는 법

> "🚨 키 노출 의심 — OpenRouter 키가 GitHub에 올라간 것 같아"

이렇게 말하면 Claude가 이 매뉴얼 순서대로 안내해줍니다.
