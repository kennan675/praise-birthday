-- Public, read-only access for the shared For Praise budget.
-- Anyone who opens the app can view all budget amounts and payment statuses.
-- Editing remains protected by the separate editor key in save_praise_budget.

drop function if exists public.get_praise_budget(text);

create or replace function public.get_praise_budget()
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  result jsonb;
begin
  select state.data into result
  from private.praise_budget_state as state
  where state.singleton = true;

  return result;
end;
$$;

revoke all on function public.get_praise_budget() from public, anon, authenticated;
grant usage on schema public to anon;
grant execute on function public.get_praise_budget() to anon;
