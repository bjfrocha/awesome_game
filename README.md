# Twins Game

Um jogo 3D que corre no navegador. Escolhes uma personagem e cais por uma toca sem fim. Rodas à volta do túnel para fugir às armadilhas e apanhas moedas para ganhar novos amigos.

![Menu do jogo, com a raposa e os botões dos modos de jogo](docs/imagens/menu.jpg)

## Como jogar

- **Rodar:** setas ← → ou A e D, ou arrastar o dedo para os lados.
- **Andar para a frente e para trás:** setas ↑ ↓ ou W e S, ou os botões no ecrã. Para a frente vais mais depressa!
- **Música:** cada tema tem a sua música de fundo. O botão ♫ muda entre música e sons, só efeitos sonoros, ou sem som.
- Começas com um só coração. Apanha corações pelo caminho para ganhar mais.
- Foge às placas, serras, lança-chamas e lasers. O gelo congela-te!

## Instalar

O jogo pode ser instalado como uma aplicação, a partir do navegador:

- **Android e computador (Chrome ou Edge):** botão "Instalar o jogo" no menu, ou o ícone de instalar na barra de endereço.
- **iPhone e iPad:** botão Partilhar e depois "Adicionar ao ecrã principal".

Depois de instalado, joga-se sem Internet, menos o modo Online. Para se poder instalar, o jogo tem de estar num endereço `https://` (por exemplo, no GitHub Pages); aberto diretamente do disco, joga-se mas não se instala.

## Modos de jogo

- **Toca sem fim** (botão "Cair na toca"): cais até perderes todos os corações e tentas bater o teu recorde. Quanto mais fundo, mais depressa e com mais armadilhas.
- **Níveis:** 75 níveis, 15 em cada tema, com uma queda, um labirinto e um túnel labirinto à vez. Chega à argola dourada para abrir o nível seguinte. Cada nível é sempre igual e tem 3 estrelas para ganhar. Não contam para o recorde nem têm presentes secretos.
  - **Quedas:** dos 500 aos 1700 metros. As estrelas são chegar ao fim, não perder corações e apanhar as moedas pedidas.
  - **Labirintos:** vistos de cima, cheios de becos sem saída e cada vez maiores, das 8×8 às 20×20 casas. Andas com as setas (ou W, A, S e D) ou arrastas o dedo para onde queres ir. Na Floresta, uma seta dourada aponta para a saída; nos outros temas, não há ajuda. As estrelas são encontrar a saída, sair a tempo e apanhar as moedas pedidas. Começas com 3 corações: as **serras** sobem do chão, varrem o corredor e tiram um coração; o **gelo** escorrega e os cristais congelam-te, e andas mais devagar.
  - **Túneis labirinto:** um labirinto enrolado à volta da toca, visto por dentro. Andas para a frente e para trás e dás a volta pelas paredes e pelo teto, até à saída lá ao fundo. Os controlos, as serras, o gelo e as estrelas são como nos labirintos.
- **2 jogadores no mesmo ecrã:** cada um escreve o seu nome; o primeiro roda com A e D e anda com W e S, o segundo roda com ← → e anda com ↑ ↓. As personagens empurram-se uma à outra!
- **Online:** os amigos entram na mesma sala com um código e fazem uma corrida pela mesma toca. Durante a corrida veem-se todos os jogadores, cada um com a sua cor, uma lista com a distância de cada um e um mapa que mostra quem vai à frente e quem ficou para trás. É preciso Internet. Quem sai a meio, ou perde a ligação, pode voltar a entrar com o mesmo código. Quem cria a sala pode torná-la **pública**: aparece numa lista e qualquer pessoa pode entrar. A sala sai da lista quando quem a criou sai.

| Queda | Labirinto |
| :---: | :---: |
| ![A raposa a cair pela toca da Floresta, com uma placa à frente](docs/imagens/queda-floresta.jpg) | ![Labirinto visto de cima, com serras, gelo e moedas](docs/imagens/labirinto.jpg) |
| **Túnel labirinto** | **Corrida online** |
| ![Túnel labirinto visto por dentro, com paredes, moedas e uma serra](docs/imagens/tunel.jpg) | ![Corrida com quatro jogadores, a lista das distâncias e o mapa](docs/imagens/online.jpg) |

### Ranking por nível

Cada nível tem a lista dos 10 mais rápidos. Os tempos entram sozinhos, com uma alcunha neutra ("Jogador 1234") que se pode mudar no ecrã do ranking. Quem não quiser aparecer pode sair e apagar os seus tempos.

## O que há no jogo

- **5 temas**, cada um com a sua toca e as suas personagens, que se desbloqueiam na Máquina da Sorte. Muitas têm poderes especiais.
  - **Floresta:** raposas, gato, lobinho, panda-vermelho, coelho, joaninha, abelha, sapo, coruja, morcego e borboleta.
  - **Pastelaria:** cupcake, donut, macaron, pastel de nata, gelado, croissant e bolos.
  - **Fundo do mar:** peixe-palhaço, caranguejo, estrela-do-mar, tartaruga, polvo, medusa e golfinho.
  - **Espaço:** astronautas, extraterrestres, robô, foguetão e disco voador.
  - **Dinossauros:** ovo, estegossauro, tricerátopo, pterodáctilo, braquiossauro e T-rex.

| Pastelaria | Fundo do mar |
| :---: | :---: |
| ![Toca da Pastelaria](docs/imagens/queda-pastelaria.jpg) | ![Toca do Fundo do mar](docs/imagens/queda-mar.jpg) |
| **Espaço** | **Dinossauros** |
| ![Toca do Espaço](docs/imagens/queda-espaco.jpg) | ![Toca dos Dinossauros](docs/imagens/queda-dinossauros.jpg) |

- **Habilidades** que se melhoram com estrelas.
- **Metas** diárias, semanais e mensais.
- **5 zonas em cada tema**, com cores e decoração próprias.
- **Presentes secretos** que aparecem na toca, com uma personagem surpresa lá dentro.

## Privacidade

O progresso (moedas, personagens, metas, níveis) fica guardado só no navegador de quem joga. Não é preciso criar conta.

No modo **Online**, o nome escrito, a personagem e a posição na corrida são enviados aos outros jogadores da sala através do [Supabase](https://supabase.com/). Esses dados não são guardados em nenhuma base de dados. Quem souber ou adivinhar o código pode entrar na sala e ver os nomes, por isso é melhor usar uma alcunha em vez do nome verdadeiro. Numa **sala pública**, a alcunha de quem a criou aparece na lista, à vista de todos, e podem entrar desconhecidos. As salas são privadas, a não ser que quem as cria escolha o contrário.

O **ranking** é a exceção: a participação é automática, e a alcunha, a personagem e o melhor tempo em cada nível ficam guardados numa base de dados no Supabase, à vista de todos, com um identificador aleatório que só o navegador do jogador conhece. A alcunha começa por ser neutra, e o nome escrito no modo Online não é usado no ranking. O botão "Sair do ranking" apaga tudo e para os envios. Quem limpar os dados do navegador antes disso perde esse identificador, e só quem gere o jogo pode então apagar os tempos.

Quando o jogo está aberto no Claude, as salas usam o serviço do próprio Claude em vez do Supabase.

Há um **filtro de palavrões** nas alcunhas, nas salas e no ranking. Apanha os casos mais comuns, mas nenhum filtro apanha tudo. A lista está em dois sítios, que têm de ficar iguais: `BADRX` em `index.html` e `is_bad_name` em `supabase/ranking.sql`.

## Instalar o ranking

O ranking precisa de uma tabela no Supabase. No painel do projeto, abre **SQL Editor**, cola o conteúdo de [supabase/ranking.sql](supabase/ranking.sql) e carrega em **Run**. Até lá, o jogo funciona na mesma e diz que o ranking ainda não está disponível.

Se o desenho dos níveis mudar, sobe o `RANK_REV` em `index.html`, para os tempos antigos deixarem de contar. Os tempos são medidos no aparelho de cada um: tempos impossíveis são recusados, mas alguém com conhecimentos técnicos consegue fazer batota.

## Versões

A versão aparece no fundo do menu, e o que mudou em cada uma está no [CHANGELOG.md](CHANGELOG.md). Os números seguem o formato `maior.menor.correção`:

- **maior:** mudanças grandes, ou que alteram o progresso guardado;
- **menor:** novidades, como um modo de jogo ou personagens;
- **correção:** só arranjos.

Para lançar uma versão, muda o número em `index.html` (procura `id="ver"`), acrescenta-a ao `CHANGELOG.md`, faz commit e cria a etiqueta: `git tag -a v1.0.0 -m "Versão 1.0.0"` e `git push origin v1.0.0`.

## Feito com

- [Three.js](https://threejs.org/) para o 3D
- [Supabase Realtime](https://supabase.com/realtime) para as salas online
- Tipo de letra [Fredoka](https://fonts.google.com/specimen/Fredoka)

O jogo está todo em `index.html`, sem compilação. O `manifest.webmanifest`, o `sw.js` e a pasta `icons` servem só para o instalar e para jogar sem Internet.
