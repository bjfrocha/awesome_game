# CLAUDE.md

Instruções para o Claude Code neste repositório. O que o jogo faz está no [README.md](README.md); aqui fica o que é preciso saber para o alterar.

## Regras gerais

- Responde sempre em português de Portugal. Os textos do jogo, a documentação e os comentários do código também são em pt-PT. As mensagens de commit são em inglês, com a versão no fim: `Add tunnel maze levels (1.1.0)`.
- O jogo é para crianças: frases curtas e simples, e nada de recolher ou publicar dados pessoais. O nome escrito no modo Online nunca passa sozinho para o ranking.
- Commit, etiqueta e push só quando forem pedidos.

## Estrutura

- `index.html`: o jogo todo (HTML, CSS e JavaScript), sem compilação nem dependências para instalar. Three.js r128 vem de um CDN.
- `sw.js`, `manifest.webmanifest`, `icons/`: instalar o jogo e jogar sem Internet. Só é preciso mudar a versão da cache em `sw.js` se mudar a lista de ficheiros.
- `supabase/ranking.sql`: tabela e funções do ranking.
- `docs/imagens/`: fotografias do jogo para o README. Se o aspeto mudar muito, tira novas (960×600, JPEG) e usa só alcunhas inventadas.

O código em `index.html` está dividido por comentários `/* ===== nome ===== */`. Para ver as secções: `grep -n "/\* =====" index.html`. O ficheiro é grande: procura a secção antes de ler.

Para jogar localmente, serve a pasta por HTTP, por exemplo com `npx http-server`. Aberto diretamente do disco, joga-se, mas não se instala.

## Ao mudar isto, muda também aquilo

- **Ecrã novo:** acrescenta o id à lista `OVS`, usada por `show(id)`.
- **Desenho dos níveis** (`LEVELS`, labirintos, armadilhas ou velocidade): sobe `RANK_REV`, para os tempos antigos deixarem de contar. Vê também se os limites em `submit_score` ainda servem (75 níveis, velocidade máxima de 61,2 m/s, uma queda a cada 3 níveis).
- **Filtro de palavrões:** `BADRX`/`isBad` em `index.html` e `is_bad_name` em `supabase/ranking.sql` têm de ficar iguais.
- **`supabase/ranking.sql`:** tem de poder correr outra vez sem perder dados. Só o dono do projeto o pode aplicar, no SQL Editor do Supabase; avisa sempre que for preciso.
- **Versão da biblioteca do Supabase:** muda também o hash de integridade em `loadScript`.
- **Progresso guardado** (`localStorage`, chaves `rv-…`): os jogadores não podem perder nada. Se o formato mudar, usa uma chave nova e converte a antiga.
- **Modos ou regras do jogo:** atualiza o ecrã "Como jogar", o README e, se houver dados envolvidos, a secção Privacidade.

## Segurança

- Tudo o que vem de outros jogadores ou do ranking é dado não fiável: mostra-o com `textContent`, verifica os números com `num()` e os nomes com `okName()`.
- `SUPA_KEY` é a chave pública. Nunca pôr a chave secreta (`service_role`) no repositório.
- A tabela `scores` não tem acesso direto: só se usa através das funções do ficheiro SQL. O identificador do jogador nunca é devolvido a ninguém.

## Online

As salas usam o Supabase Realtime. Dentro do Claude (`window.claude`) usam o serviço de salas do próprio Claude. `supaRoom()` imita essa interface (`join`, `peers`, `presence`, `onPeers`, `leave`), por isso o resto do código serve para os dois.

## Testar

Não há testes automáticos no repositório. Antes de dar uma alteração por terminada, abre o jogo num navegador, confirma que não há erros na consola e vê o que mudou em tamanho de telemóvel (390×844). O ranking testa-se com uma base de dados local ou respostas simuladas, para não deixar tempos falsos no verdadeiro.

## Lançar uma versão

1. Muda o número em `index.html` (`id="ver"`), no formato `maior.menor.correção` explicado no README.
2. Acrescenta a versão ao `CHANGELOG.md`, com a data.
3. Faz commit, cria a etiqueta `git tag -a vX.Y.Z -m "Versão X.Y.Z"` e envia o ramo e a etiqueta.
