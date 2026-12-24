# Pedro Palamoni Corretor de Imóveis

Site profissional de corretor de imóveis, no ar em **[pedropalamonicorretor.com.br](https://pedropalamonicorretor.com.br)**.

Vitrine com 32 imóveis à venda em 20 bairros, filtros de busca, anúncios com galeria de fotos
e um painel privado onde o corretor cadastra e edita os imóveis sozinho, sem precisar de programador.

![Página inicial](prints/01-inicio.jpg)

## Funcionalidades

- **Busca por bairro, tipo, valor e quartos**, direto na página inicial.
- **Destaques** separados em "Alto padrão" e "Ótimas oportunidades".
- **Anúncio de cada imóvel** com galeria de fotos, preço, código e botão que já abre o WhatsApp com a mensagem pronta.
- **Foto em tela cheia com zoom**: toque para ampliar, arraste para trocar de foto.
- **Funciona no celular**: o layout se adapta a qualquer tela.
- **Área do corretor** (com login): cadastrar, editar e esconder imóveis, subir fotos novas, trocar foto, CRECI e texto do "Sobre".
- **Pronto para o Google**: sitemap, robots.txt, título e descrição para aparecer bem nas buscas.

## Telas

### Destaques
![Destaques](prints/02-destaques.jpg)

### Anúncio do imóvel
![Anúncio do imóvel](prints/03-anuncio.jpg)

### Foto em tela cheia
![Foto em tela cheia](prints/04-foto-ampliada.jpg)

### No celular
![Site no celular](prints/05-celular.jpg)

### Como trabalho e Sobre
![Como trabalho](prints/06-como-trabalho.jpg)

### Área do corretor
![Área do corretor](prints/07-area-do-corretor.jpg)

## Tecnologias

| Parte | O que foi usado |
|---|---|
| Página | HTML, CSS e JavaScript, sem framework, em um único arquivo leve |
| Banco de dados, login e fotos | [Supabase](https://supabase.com) (PostgreSQL com regras de acesso: qualquer pessoa vê, só o corretor logado altera) |
| Hospedagem | [Cloudflare Pages](https://pages.cloudflare.com), com HTTPS |
| Domínio | Registro.br |

## Estrutura do repositório

- `site/` : os arquivos do site, exatamente como estão no ar.
  - `index.html` : a página inteira (vitrine, anúncios e painel do corretor).
  - `config.js` : endereço do Supabase e a chave pública (não é senha).
  - `supabase.js` : biblioteca que conversa com o banco.
  - `fotos/` : as fotos dos imóveis.
- `banco/configurar-banco.sql` : cria o banco no Supabase do zero, com os 32 imóveis.
- `instrucoes/` : passo a passo para colocar no ar, ligar o domínio e atualizar.
- `prints/` : as imagens deste README.

## Segurança

Nenhuma senha fica no código. A única chave guardada é a "publishable" do Supabase,
que é pública por natureza; quem protege os dados são as regras de acesso do banco.

---

Feito por **Pedro Henrique Palamoni Grace**, 2026.
