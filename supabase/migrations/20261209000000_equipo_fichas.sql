create table public.equipo_fichas (
  email text primary key references public.equipo(email) on update cascade on delete cascade,
  telefono text not null default '' check (char_length(telefono) <= 40),
  puesto text not null default '' check (char_length(puesto) <= 100),
  departamento text not null default '' check (char_length(departamento) <= 100),
  observaciones text not null default '' check (char_length(observaciones) <= 1000)
);

alter table public.equipo_fichas enable row level security;
revoke all on public.equipo_fichas from public, anon, authenticated;
grant select, insert, update on public.equipo_fichas to authenticated;

-- Check the current database role assignment independently of equipo RLS.
create function public.puede_gestionar_fichas_equipo()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.equipo
    where email = lower(auth.jwt() ->> 'email')
      and rol = 'admin' and activo is true
  );
$$;

revoke all on function public.puede_gestionar_fichas_equipo() from public, anon;
grant execute on function public.puede_gestionar_fichas_equipo() to authenticated;

create policy "Administradores activos consultan fichas"
on public.equipo_fichas for select to authenticated
using ((select public.puede_gestionar_fichas_equipo()));

create policy "Administradores activos crean fichas"
on public.equipo_fichas for insert to authenticated
with check ((select public.puede_gestionar_fichas_equipo()));

create policy "Administradores activos actualizan fichas"
on public.equipo_fichas for update to authenticated
using ((select public.puede_gestionar_fichas_equipo()))
with check ((select public.puede_gestionar_fichas_equipo()));
