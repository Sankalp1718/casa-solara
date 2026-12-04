alter table public."Desai Construction"
  add column if not exists name text,
  add column if not exists phone text,
  add column if not exists service text,
  add column if not exists message text;

alter table public."Desai Construction"
  alter column name set not null,
  alter column phone set not null,
  alter column service set not null;

alter table public."Desai Construction" enable row level security;

drop policy if exists "Public can submit Desai Construction enquiries" on public."Desai Construction";
create policy "Public can submit Desai Construction enquiries"
  on public."Desai Construction"
  for insert
  to anon, authenticated
  with check (
    char_length(name) between 2 and 100
    and char_length(phone) between 10 and 15
    and char_length(service) between 1 and 100
  );
