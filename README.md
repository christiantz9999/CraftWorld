# CraftWorld

Jogo web 3D original estilo voxel, com modo Criativo e Sobrevivência, feito para celular e computador.

## Publicação automática

Este repositório é a fonte do site. O Cloudflare Pages deve estar conectado à branch `main`, sem comando de build e com a raiz do repositório como pasta de saída. Cada atualização enviada para `main` publica uma nova versão automaticamente.

## Atualizações pelo Muse

1. Peça a atualização no Muse.
2. O Muse atualiza o jogo, aumenta a versão em `index.html`, `version.json` e `sw.js`.
3. O Muse envia os arquivos para este repositório.
4. O Cloudflare Pages publica sozinho.
5. Jogadores veem o aviso de nova versão e o APK Android abre a versão atualizada do site.

## Banco de dados

Execute `supabase.sql` no SQL Editor do Supabase. Depois preencha apenas a Project URL e a Publishable key no bloco `CRAFTWORLD_CONFIG` do `index.html`. Nunca coloque a chave `service_role` no jogo.

## APK Android

Depois do site publicado em HTTPS, gere o pacote Android no PWABuilder. Coloque o APK em `downloads/craftworld.apk` e o arquivo de verificação em `.well-known/assetlinks.json`. Guarde a chave de assinatura fora do GitHub.
