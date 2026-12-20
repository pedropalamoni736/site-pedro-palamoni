# Site Pedro Palamoni Corretor

Endereço: https://pedropalamonicorretor.com.br
Versão: 19/12/2026 (com a foto ampliada e zoom dentro do anúncio)

## O que tem em cada pasta

- `site/` : os arquivos do site, exatamente como estão na Cloudflare.
  - `index.html` : a página inteira (vitrine, anúncios, painel do corretor).
  - `config.js` : endereço do banco Supabase e a chave pública (não é senha).
  - `supabase.js` : biblioteca que conversa com o banco.
  - `fotos/` : as fotos dos 32 imóveis, uma pasta de arquivo por imóvel.
- `banco/configurar-banco.sql` : cria o banco no Supabase do zero, com os 32 imóveis.
- `instrucoes/` : os passo a passo em português (colocar no ar, ligar o domínio, atualizar).

## Onde o site funciona

- Cloudflare Pages (projeto "pedropalamoni"): guarda os arquivos da pasta `site`.
- Supabase (projeto "pedro-palamoni"): imóveis, login do painel e fotos novas.
- Registro.br: o domínio pedropalamonicorretor.com.br.

## Se um dia precisar refazer tudo

1. Baixe este repositório (botão verde "Code" > "Download ZIP").
2. Siga `instrucoes/PASSO-A-PASSO.txt`.

Atenção: os imóveis e fotos que você cadastrou ou mudou pelo painel depois
de hoje ficam no Supabase, não aqui. Este backup guarda o site e os imóveis
como estavam em 19/12/2026.
