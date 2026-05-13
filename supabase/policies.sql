-- Enable RLS
alter table projects enable row level security;

-- Allow users to read only their own projects
create policy "Users can read own projects"
on projects for select
using (auth.uid() = user_id);

-- Allow users to insert their own projects
create policy "Users can insert own projects"
on projects for insert
with check (auth.uid() = user_id);
