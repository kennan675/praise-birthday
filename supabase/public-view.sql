-- Everyone with the app link can read and edit the shared budget.
-- The app uses a publishable key, so do not put secret/service-role keys in the browser.

drop function if exists public.get_praise_budget(text);
drop function if exists public.save_praise_budget(text, jsonb);
drop function if exists public.save_praise_budget(jsonb);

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

create function public.save_praise_budget(p_data jsonb)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
begin
  if p_data is null
    or jsonb_typeof(p_data) <> 'object'
    or jsonb_typeof(p_data->'expenses') is distinct from 'array' then
    raise exception 'Invalid budget data';
  end if;

  insert into private.praise_budget_state (singleton, data, updated_at)
  values (true, p_data, now())
  on conflict (singleton) do update
  set data = excluded.data,
      updated_at = now();

  return p_data;
end;
$$;

revoke all on function public.get_praise_budget() from public, anon, authenticated;
revoke all on function public.save_praise_budget(jsonb) from public, anon, authenticated;
grant usage on schema public to anon;
grant execute on function public.get_praise_budget() to anon;
grant execute on function public.save_praise_budget(jsonb) to anon;

notify pgrst, 'reload schema';
