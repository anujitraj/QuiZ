-- QuiZ cloud database schema for Supabase (PostgreSQL)
-- Run this file in Supabase Dashboard -> SQL Editor.
-- Every user's records are isolated by Row Level Security (RLS).

create table if not exists public.questions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  question_type text not null check (question_type in ('MCQ','MSQ','NAT')),
  subject text not null default 'Other',
  question_text text not null,
  options jsonb not null default '[]'::jsonb,
  correct_answer text not null,
  explanation text not null default '',
  source text not null default 'Practice' check (source in ('PYQ','Practice')),
  difficulty text not null default 'Medium',
  gate_year text,
  session_reference text,
  is_bookmarked boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists questions_user_created_idx
  on public.questions(user_id, created_at desc);
create index if not exists questions_user_bookmarked_idx
  on public.questions(user_id, is_bookmarked);

create table if not exists public.quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  quiz_date timestamptz not null default now(),
  total_questions integer not null default 0,
  attempted_count integer not null default 0,
  correct_count integer not null default 0,
  score numeric(8,2),
  max_score numeric(8,2),
  source text not null default 'ChatGPT',
  created_at timestamptz not null default now()
);

create index if not exists quiz_attempts_user_date_idx
  on public.quiz_attempts(user_id, quiz_date desc);

create table if not exists public.quiz_attempt_answers (
  id uuid primary key default gen_random_uuid(),
  attempt_id uuid not null references public.quiz_attempts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  question_id uuid references public.questions(id) on delete set null,
  question_snapshot jsonb not null,
  selected_answer jsonb,
  is_correct boolean,
  marks_awarded numeric(8,2),
  created_at timestamptz not null default now()
);

create index if not exists attempt_answers_attempt_idx
  on public.quiz_attempt_answers(attempt_id);

alter table public.questions enable row level security;
alter table public.quiz_attempts enable row level security;
alter table public.quiz_attempt_answers enable row level security;

drop policy if exists "Users can read their own questions" on public.questions;
create policy "Users can read their own questions"
  on public.questions for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can add their own questions" on public.questions;
create policy "Users can add their own questions"
  on public.questions for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own questions" on public.questions;
create policy "Users can update their own questions"
  on public.questions for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own questions" on public.questions;
create policy "Users can delete their own questions"
  on public.questions for delete to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can read their own quiz attempts" on public.quiz_attempts;
create policy "Users can read their own quiz attempts"
  on public.quiz_attempts for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can create their own quiz attempts" on public.quiz_attempts;
create policy "Users can create their own quiz attempts"
  on public.quiz_attempts for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own quiz attempts" on public.quiz_attempts;
create policy "Users can update their own quiz attempts"
  on public.quiz_attempts for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own quiz attempts" on public.quiz_attempts;
create policy "Users can delete their own quiz attempts"
  on public.quiz_attempts for delete to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can read their own attempt answers" on public.quiz_attempt_answers;
create policy "Users can read their own attempt answers"
  on public.quiz_attempt_answers for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can add their own attempt answers" on public.quiz_attempt_answers;
create policy "Users can add their own attempt answers"
  on public.quiz_attempt_answers for insert to authenticated
  with check (
    auth.uid() = user_id
    and exists (
      select 1 from public.quiz_attempts a
      where a.id = attempt_id and a.user_id = auth.uid()
    )
  );

drop policy if exists "Users can delete their own attempt answers" on public.quiz_attempt_answers;
create policy "Users can delete their own attempt answers"
  on public.quiz_attempt_answers for delete to authenticated
  using (auth.uid() = user_id);
