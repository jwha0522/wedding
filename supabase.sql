-- 모바일 청첩장 DB 설정 (Supabase / Lovable Cloud 공통)
-- Supabase 대시보드 > SQL Editor 에 통째로 붙여넣고 Run 하세요.

-- 1) 참석 여부
create table if not exists public.rsvp_submissions (
  id              uuid primary key default gen_random_uuid(),
  created_at      timestamptz not null default now(),
  side            text check (side in ('groom', 'bride')),           -- 신랑측 / 신부측
  name            text not null check (char_length(name) between 1 and 20),
  phone           text,
  attendance      text not null check (attendance in ('attend', 'absent')),
  guest_count     int  not null default 0 check (guest_count between 0 and 20),
  companions      text,                                                -- 동행인
  meal_preference text check (meal_preference in ('yes', 'no', 'undecided')),
  message         text check (char_length(message) <= 200)
);

-- 2) RLS: 누구나 INSERT / SELECT
alter table public.rsvp_submissions   enable row level security;

create policy "anyone can insert rsvp"   on public.rsvp_submissions   for insert to anon, authenticated with check (true);
create policy "anyone can read rsvp"     on public.rsvp_submissions   for select to anon, authenticated using (true);
-- ↑ 참석자 이름·연락처를 누구나 조회할 수 있게 됩니다. 응답은 대시보드에서만 보실 거라면 이 줄은 지우세요.
