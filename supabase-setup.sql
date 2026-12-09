-- Tabla de comentarios para el sitio SB Estudio
create table if not exists comments (
  id text primary key,
  view_key text not null,
  screen_label text,
  snippet text,
  x numeric,
  y numeric,
  text text not null,
  resolved boolean not null default false,
  created_at timestamptz not null default now()
);

-- Seguridad a nivel de fila: el sitio es público y sin login,
-- así que cualquiera que entre puede dejar y leer comentarios
-- (como hasta ahora, solo que compartidos en vez de por navegador).
alter table comments enable row level security;

create policy "Cualquiera puede leer comentarios"
  on comments for select
  using (true);

create policy "Cualquiera puede crear comentarios"
  on comments for insert
  with check (true);

create policy "Cualquiera puede actualizar (marcar resuelto)"
  on comments for update
  using (true);

create policy "Cualquiera puede borrar comentarios"
  on comments for delete
  using (true);

-- Faltaba esto: las políticas RLS no alcanzan solas, el rol "anon"
-- también necesita permiso de tabla explícito.
grant select, insert, update, delete on public.comments to anon;
