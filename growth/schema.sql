-- 오늘의 만남 성장노트 : 데이터베이스 설정
-- Supabase > SQL Editor 에 전체를 붙여 넣고 Run 을 누르세요. (한 번만 실행)

-- 1) 개인 설정 : 카드에 표시할 이름, 주간 목표, 한 달 목표 횟수
create table if not exists public.settings (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  name       text not null default '',
  week_goal  integer not null default 50,
  targets    jsonb not null default '{"f":8,"n":8,"r":6,"t":8,"c":20}'::jsonb,
  updated_at timestamptz not null default now()
);

-- 2) 하루 기록 : 한 사람의 하루가 한 줄 (활동 기록, 일정, 잘한 일, 보완할 점)
create table if not exists public.days (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  date       date not null,
  entries    jsonb not null default '[]'::jsonb,
  schedule   jsonb not null default '[]'::jsonb,
  good       text not null default '',
  improve    text not null default '',
  updated_at timestamptz not null default now(),
  primary key (user_id, date)
);

-- 3) 보안 규칙 : 로그인한 본인 데이터만 읽고 쓸 수 있음
alter table public.settings enable row level security;
alter table public.days     enable row level security;

drop policy if exists "own settings" on public.settings;
create policy "own settings" on public.settings
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "own days" on public.days;
create policy "own days" on public.days
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
