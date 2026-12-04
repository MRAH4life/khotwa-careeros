create table if not exists public.ai_generation_usage (
  user_id uuid not null references auth.users(id) on delete cascade,
  usage_date date not null,
  request_count integer not null default 0 check (request_count >= 0),
  primary key (user_id, usage_date)
);

alter table public.ai_generation_usage enable row level security;
revoke all on table public.ai_generation_usage from anon, authenticated;
grant all on table public.ai_generation_usage to service_role;

create or replace function public.consume_ai_generation_quota(
  p_user_id uuid,
  p_daily_limit integer
)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  allowed boolean;
begin
  if p_user_id is null or p_daily_limit < 1 or p_daily_limit > 100 then
    return false;
  end if;

  insert into public.ai_generation_usage (user_id, usage_date, request_count)
  values (p_user_id, (timezone('utc', now()))::date, 1)
  on conflict (user_id, usage_date) do update
    set request_count = public.ai_generation_usage.request_count + 1
    where public.ai_generation_usage.request_count < p_daily_limit
  returning request_count <= p_daily_limit into allowed;

  return coalesce(allowed, false);
end;
$$;

revoke all on function public.consume_ai_generation_quota(uuid, integer) from public;
revoke all on function public.consume_ai_generation_quota(uuid, integer) from anon, authenticated;
grant execute on function public.consume_ai_generation_quota(uuid, integer) to service_role;
