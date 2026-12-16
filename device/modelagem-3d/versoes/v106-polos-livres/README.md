# v106 | Contato direto das quatro AA

![Polos e garras](cartucho.png)

As duas camas perderam as três abas compridas da v104. Duas garras de 7 mm de largura envolvem cada pilha. Um pequeno batente curvo apoia a borda da pilha para resistir ao deslocamento longitudinal. O centro fica livre para a mola ou o laço da base.

Una as camas vazias com as duas [presilhas v105](../v105-presilhas/presilha.scad). Monte as pontes de arame A+ a C− e D+ a B− no lado fechado. Encaixe as pilhas pela lateral. Use a base v106, pois as travas agora engatam nas divisórias entre as pilhas. As guias têm alturas diferentes para orientar a entrada.

![Base e montagem](conjunto.png)

A [fiação v104](../v104-base-aberta/README.md) continua a mesma. As molas da base tocam A− e D−. Os laços tocam B+ e C+. Faça a ponte externa de C+ a D− e leve A− e B+ ao aparelho. O cartucho solto contém dois pares 2S. A ligação 4S depende da base com a ponte instalada.

## Verificações geométricas

- As quatro AA de 14,5 × 50,5 mm entram lateralmente no plástico com abertura simulada de 2,6 mm nas garras. O teste impõe a abertura e não calcula força ou tensão.
- A abertura entre a garra e a divisória mede 12,45 mm. Com garras rígidas, o deslocamento reto de 0,35 mm para fora ou de 0,30 mm em direção à base já interfere no plástico nas quatro posições nominais. A verificação usou passos de 0,05 mm. Também houve bloqueio com diâmetros simulados de 14 e 13,5 mm, com mais folga lateral.
- As travas impedem a retirada reta e liberam a passagem com deslocamento imposto de 1,5 mm. A guia bloqueou rotações de 90°, 180° e 270°. Os quatro contatos da base chegam aos polos no CAD. Os oito canais continuam livres para o calibre de 1,2 mm.
- Falta ensaio físico de inserção, retenção com o cartucho invertido, sacudida, ciclos das garras, pressão das molas, continuidade e isolamento.

## Impressão

![Bandejas](bandejas.png)

| Bandeja | ABS estimado | Tempo do fatiador |
|---|---:|---:|
| [Duas camas, duas presilhas e uma base](kit.3mf) | 13,61 g | 46 min 39 s |
| [Duas camas e duas presilhas](reposicao.3mf) | 7,27 g | 26 min |

QIDI Q2, bico de 0,4 mm, camada de 0,28 mm, duas paredes, preenchimento de 15%, borda externa e sem suportes. Picos programados de 168,7 mm/s na parede externa e 132 mm/s na interna. As massas indicam consumo de filamento, sem pilhas e fios.

Cada cama mede 15,80 × 33,40 × 59,90 mm. Com as presilhas, o cartucho mede 31,60 × 41,00 × 59,90 mm. A base mede 41,10 × 38,20 × 34,30 mm. O conjunto mede 41,10 × 41,00 × 70,80 mm sem os fios externos.
