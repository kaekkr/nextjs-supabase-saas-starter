create table projects (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  name text not null,
  created_at timestamp with time zone default now()
);

alter table projects enable row level security;

create policy "Users can read own projects"
on projects for select
using (auth.uid() = user_id);

create policy "Users can insert own projects"
on projects for insert
with check (auth.uid() = user_id);
