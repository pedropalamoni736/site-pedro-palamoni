-- Site Pedro Palamoni Corretor: cria o banco, as regras de acesso e os 32 imóveis.
-- Cole tudo no SQL Editor do Supabase e clique em Run. Pode rodar mais de uma vez sem duplicar.

create table if not exists public.imoveis (
  id text primary key,
  dados jsonb not null,
  atualizado timestamptz not null default now()
);
create table if not exists public.config (
  id text primary key,
  dados jsonb not null
);

alter table public.imoveis enable row level security;
alter table public.config enable row level security;

-- Qualquer visitante pode ver; só o corretor logado pode mudar.
drop policy if exists "ver imoveis" on public.imoveis;
create policy "ver imoveis" on public.imoveis for select to anon, authenticated using (true);
drop policy if exists "editar imoveis" on public.imoveis;
create policy "editar imoveis" on public.imoveis for all to authenticated using (true) with check (true);
drop policy if exists "ver config" on public.config;
create policy "ver config" on public.config for select to anon, authenticated using (true);
drop policy if exists "editar config" on public.config;
create policy "editar config" on public.config for all to authenticated using (true) with check (true);

-- Pasta de fotos novas (pública para leitura).
insert into storage.buckets (id, name, public) values ('fotos', 'fotos', true)
  on conflict (id) do update set public = true;
drop policy if exists "enviar fotos" on storage.objects;
create policy "enviar fotos" on storage.objects for insert to authenticated with check (bucket_id = 'fotos');
drop policy if exists "apagar fotos" on storage.objects;
create policy "apagar fotos" on storage.objects for delete to authenticated using (bucket_id = 'fotos');

-- Imóveis iniciais (não sobrescreve o que já foi editado).
insert into public.imoveis (id, dados) values
('ap-adelinha', '{"titulo": "", "tipo": "Apartamento", "bairro": "Adelinha", "preco": 265000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 0, "pack": "ap-adelinha", "nPack": 16, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('ap-angela-rosa', '{"titulo": "", "tipo": "Apartamento", "bairro": "Ângela Rosa", "preco": 230000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "oport", "ativo": true, "ordem": 1, "pack": "ap-angela-rosa", "nPack": 11, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('ap-natal', '{"titulo": "", "tipo": "Apartamento", "bairro": "Natal", "preco": 310000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 2, "pack": "ap-natal", "nPack": 16, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('ap-petralia', '{"titulo": "", "tipo": "Apartamento", "bairro": "Petrália", "preco": 450000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "oport", "ativo": true, "ordem": 3, "pack": "ap-petralia", "nPack": 14, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('ap-piratininga-2', '{"titulo": "", "tipo": "Apartamento", "bairro": "Piratininga", "preco": null, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "oport", "ativo": true, "ordem": 4, "pack": "ap-piratininga-2", "nPack": 39, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('ap-quinta-oeste-245', '{"titulo": "", "tipo": "Apartamento", "bairro": "Quinta do Oeste", "preco": 245000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 6, "pack": "ap-quinta-oeste-245", "nPack": 13, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('ap-quinta-oeste', '{"titulo": "", "tipo": "Apartamento", "bairro": "Quinta do Oeste", "preco": null, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 5, "pack": "ap-quinta-oeste", "nPack": 9, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('ap-sao-jeronimo', '{"titulo": "", "tipo": "Apartamento", "bairro": "São Jerônimo", "preco": 250000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 7, "pack": "ap-sao-jeronimo", "nPack": 16, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('barracao-adelinha', '{"titulo": "", "tipo": "Barracão", "bairro": "Adelinha", "preco": 550000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 8, "pack": "barracao-adelinha", "nPack": 8, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-adelinha-1', '{"titulo": "", "tipo": "Casa", "bairro": "Adelinha", "preco": null, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 9, "pack": "casa-adelinha-1", "nPack": 18, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-adelinha-2', '{"titulo": "", "tipo": "Casa", "bairro": "Adelinha", "preco": null, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 10, "pack": "casa-adelinha-2", "nPack": 18, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-esmeralda', '{"titulo": "", "tipo": "Casa", "bairro": "Esmeralda", "preco": 460000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "oport", "ativo": true, "ordem": 11, "pack": "casa-esmeralda", "nPack": 20, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-jardim-natal', '{"titulo": "", "tipo": "Casa", "bairro": "Jardim Natal", "preco": 485000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 12, "pack": "casa-jardim-natal", "nPack": 10, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-liporoni', '{"titulo": "", "tipo": "Casa", "bairro": "Liporoni", "preco": 420000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 13, "pack": "casa-liporoni", "nPack": 16, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-moreira-junior', '{"titulo": "", "tipo": "Casa", "bairro": "Moreira Júnior", "preco": 280000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 14, "pack": "casa-moreira-junior", "nPack": 26, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-natal-1250', '{"titulo": "", "tipo": "Casa", "bairro": "Natal", "preco": 1250000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "alto", "ativo": true, "ordem": 16, "pack": "casa-natal-1250", "nPack": 28, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-natal-950', '{"titulo": "", "tipo": "Casa", "bairro": "Natal", "preco": 950000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "alto", "ativo": true, "ordem": 15, "pack": "casa-natal-950", "nPack": 31, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-quinta-oeste-450', '{"titulo": "", "tipo": "Casa", "bairro": "Quinta do Oeste", "preco": 450000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 17, "pack": "casa-quinta-oeste-450", "nPack": 10, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-quinta-oeste-750', '{"titulo": "", "tipo": "Casa", "bairro": "Quinta do Oeste", "preco": 750000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 18, "pack": "casa-quinta-oeste-750", "nPack": 21, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-quinta-oeste-850', '{"titulo": "", "tipo": "Casa", "bairro": "Quinta do Oeste", "preco": 850000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 19, "pack": "casa-quinta-oeste-850", "nPack": 24, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-santa-lucia', '{"titulo": "", "tipo": "Casa", "bairro": "Santa Lúcia", "preco": null, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "alto", "ativo": true, "ordem": 22, "pack": "casa-santa-lucia", "nPack": 48, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-sao-domingos', '{"titulo": "", "tipo": "Casa", "bairro": "São Domingos", "preco": null, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 20, "pack": "casa-sao-domingos", "nPack": 33, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-sao-joaquim', '{"titulo": "", "tipo": "Casa", "bairro": "São Joaquim", "preco": null, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "alto", "ativo": true, "ordem": 21, "pack": "casa-sao-joaquim", "nPack": 12, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-tropical-350', '{"titulo": "", "tipo": "Casa", "bairro": "Tropical", "preco": 350000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 23, "pack": "casa-tropical-350", "nPack": 18, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-tropical-380', '{"titulo": "", "tipo": "Casa", "bairro": "Tropical", "preco": 380000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 24, "pack": "casa-tropical-380", "nPack": 14, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-vera-cruz-iii', '{"titulo": "", "tipo": "Casa", "bairro": "Vera Cruz III", "preco": 380000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 25, "pack": "casa-vera-cruz-iii", "nPack": 15, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('casa-zanetti', '{"titulo": "", "tipo": "Casa", "bairro": "Zanetti", "preco": 405000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 26, "pack": "casa-zanetti", "nPack": 19, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('chacara-arizona-2', '{"titulo": "", "tipo": "Chácara", "bairro": "Arizona 2", "preco": 750000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 27, "pack": "chacara-arizona-2", "nPack": 12, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('terreno-500', '{"titulo": "", "tipo": "Terreno", "bairro": "", "preco": 500000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 28, "pack": "terreno-500", "nPack": 5, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('terreno-adelinha', '{"titulo": "", "tipo": "Terreno", "bairro": "Adelinha", "preco": 140000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 29, "pack": "terreno-adelinha", "nPack": 4, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('terreno-ml', '{"titulo": "", "tipo": "Terreno", "bairro": "ML", "preco": 230000, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 30, "pack": "terreno-ml", "nPack": 1, "ocultas": [], "capa": null, "extras": []}'::jsonb),
('terreno-quinta-aurora', '{"titulo": "", "tipo": "Terreno", "bairro": "Quinta da Aurora", "preco": null, "quartos": null, "suites": null, "banheiros": null, "vagas": null, "area": null, "descricao": "", "destaque": "", "ativo": true, "ordem": 31, "pack": "terreno-quinta-aurora", "nPack": 1, "ocultas": [], "capa": null, "extras": []}'::jsonb)
on conflict (id) do nothing;

insert into public.config (id, dados) values ('perfil', '{"creci": "CRECI-SP 312148", "whatsapp": "5516991295002", "bio": "Corretor de imóveis dedicado a quem busca mais do que metros quadrados: localização, conforto e um bom investimento.\nCada cliente recebe atendimento direto comigo, com transparência em cada etapa da negociação."}'::jsonb)
on conflict (id) do nothing;
