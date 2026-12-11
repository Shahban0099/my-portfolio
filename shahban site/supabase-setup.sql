-- Supabase > SQL Editor mein paste karke Run dabao
create table messages (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) <= 80),
  contact text not null check (char_length(contact) <= 120),
  message text not null check (char_length(message) <= 1500),
  created_at timestamptz default now()
);

alter table messages enable row level security;

-- Visitors sirf message bhej sakte hain, padh nahi sakte
create policy "anyone can send" on messages
  for insert to anon with check (true);
