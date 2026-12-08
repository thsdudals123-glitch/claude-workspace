-- =====================================================================
-- 포트폴리오 방명록: messages 테이블 + RLS
-- 실행 위치: Supabase 대시보드 → SQL Editor → 전체 붙여넣기 → Run
-- 정책: 누구나 읽기 + 작성 가능 / 수정·삭제는 방문자 불가 (관리자는 대시보드에서 가능)
-- =====================================================================

-- ① 테이블
create table if not exists public.messages (
  id          bigint      generated always as identity primary key,
  name        text        not null,
  content     text        not null,
  created_at  timestamptz not null default now(),
  constraint messages_name_len    check (char_length(btrim(name))    between 1 and 30),
  constraint messages_content_len check (char_length(btrim(content)) between 1 and 500)
);

-- ② 최신순 조회용 인덱스
create index if not exists messages_created_at_idx on public.messages (created_at desc);

-- ③ RLS 켜기 — 켜는 순간 "정책으로 허락한 것만" 가능
alter table public.messages enable row level security;

-- ④ 권한: 읽기는 전체 컬럼, 쓰기는 name·content 만 (id·created_at 조작 불가)
revoke all on public.messages from anon, authenticated;
grant select                 on public.messages to anon, authenticated;
grant insert (name, content) on public.messages to anon, authenticated;

-- ⑤ RLS 정책 (다시 실행해도 에러 안 나게 먼저 지움)
drop policy if exists "누구나 읽기" on public.messages;
create policy "누구나 읽기" on public.messages
  for select to anon, authenticated
  using (true);

drop policy if exists "누구나 작성" on public.messages;
create policy "누구나 작성" on public.messages
  for insert to anon, authenticated
  with check (true);  -- 길이·빈칸 검사는 ①의 constraint 가 담당

-- update / delete 정책은 일부러 만들지 않음 → 방문자는 수정·삭제 불가

-- ⑥ API 가 새 테이블을 바로 인식하도록 새로고침
notify pgrst, 'reload schema';
