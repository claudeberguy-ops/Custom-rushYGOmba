# True Draco — Rush Duel (1ª carta)

## A carta

### Master Peace, the True Dracoslaying King — Rush Duel
- **Tipo:** Monstro de Efeito / Wyrm / LUZ
- **Nível:** 8 (precisa de 2 Tributos)
- **ATK:** 2500 / **DEF:** 2000
- **Código EDOPro:** 270000001
- **Legend Card:** sim — só 1 cópia por Deck

### Texto da carta (PT-BR, estilo Rush Duel)

> Para Invocar esta carta por Tributo virada para cima, você pode Tributar 1 Magia/Armadilha Contínua que você controla em vez de 1 monstro. (Você ainda precisa de 2 Tributos no total.)
>
> **[REQUISITO]** Envie 1 card de Magia/Armadilha da sua mão para o Cemitério.
> **[EFEITO]** Destrua 1 card de Magia/Armadilha no campo do oponente.
>
> Uma vez por turno.

### Texto em inglês (o que está no EDOPro)

> [REQUIREMENT] Send 1 Spell/Trap from your hand to the GY.
> [EFFECT] Destroy 1 Spell/Trap on your opponent's field.
>
> To Tribute Summon this card face-up, you can Tribute 1 Continuous Spell/Trap you control instead of 1 monster. (You still need 2 Tributes in total.)
>
> Legend Card: you can only have 1 copy of this card in your Deck.

## O que mudou em relação ao original — e por quê

| Original (TCG) | Versão Rush Duel | Motivo |
|---|---|---|
| ATK/DEF 2950/2950 | ATK 2500 / DEF 2000 | 2950 era alto demais para Rush, onde 2500 já é patamar de chefe. DEF menor deixa ele vulnerável a monstros de Nível 7+ |
| Imune a efeitos do tipo das cartas Tributadas | Sem imunidade | Imunidade quebra o Rush Duel, que tem pouca remoção. Agora ele pode ser destruído normalmente |
| Efeito Rápido, no turno do oponente | Só na sua Main Phase, 1 vez por turno | Rush Duel quase não tem efeito rápido. O efeito vira uma jogada do seu turno, não uma interrupção |
| Bane 1 Magia/Armadilha Contínua do Cemitério e destrói qualquer card | Envia 1 Magia/Armadilha da mão e destrói só Magia/Armadilha do oponente | Custo mais simples e visível, e o alvo limitado a Magia/Armadilha evita que ele limpe monstro + backrow todo turno |
| Sem limite de cópias (era limitado no TCG, mas por lista) | Legend Card — 1 cópia por Deck | O chefe do arquétipo não pode ser repetido 3x num formato com compra até 5 e invocações ilimitadas |

A identidade True Draco foi mantida: ele ainda é um Wyrm de Nível alto que usa Magias/Armadilhas Contínuas como Tributo e troca recurso de backrow por destruição.

## Arquivos para o EDOPro

```
expansions/
  true-draco-rush.cdb
  script/c270000001.lua
  pics/  (vazio — coloque aqui a imagem 270000001.jpg se tiver)
```

### Como instalar
1. Feche o EDOPro.
2. Copie o conteúdo da pasta `expansions/` para a pasta `expansions/` do seu EDOPro.
3. Abra o EDOPro de novo e procure por "Master Peace" no Deck Editor.
4. O código da carta é **270000001**. Não use a faixa `160XXXXXX` — ela é reservada para cartas oficiais de Rush.

### Limitação honesta desta 1ª versão
O script Lua implementa o efeito de destruição (enviar 1 Magia/Armadilha da mão → destruir 1 Magia/Armadilha do oponente, 1 vez por turno).
A regra de Tributar uma Magia/Armadilha Contínua no lugar de um monstro está no texto da carta, mas ainda não está codificada no script — em jogo no EDOPro, faça essa parte como regra da casa, ou me peça para codificar a substituição de Tributo na próxima carta.
