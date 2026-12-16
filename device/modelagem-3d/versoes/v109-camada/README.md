# v109 | Camas com fundo local de 0,52 mm

[Cartucho fatiado para Q2 a 0,28 mm](cartucho-q2-028.3mf) e [geometria sem perfil](geometria.3mf). Duas camas e duas presilhas em pé. A base v106 permanece separada. O cartucho mede 31,6 × 41 × 59,9 mm.

![Camas](beds.png)
![Bandeja](refill.png)

O fundo passou de 0,75 para 0,52 mm nos painéis dos sinais. As divisórias passaram de 1,20 para 1,06 mm. As raízes das garras, batentes, encaixes das presilhas e contatos mantêm as dimensões anteriores. As marcas têm rebaixo de 0,27 mm e aparecem em uma camada do percurso, ante duas na v108.

## Comparação no QIDI Studio

Mesmas posições, ABS, bico de 0,4 mm, primeira camada de 0,20 mm, preenchimento de 15%, sem suporte e vazão limitada a 17 mm³/s. A configuração econômica usa um perímetro e duas camadas de topo e fundo. A v108 usa dois perímetros e quatro camadas de topo e três de fundo.

| Geometria e perfil | Camada | Tempo total estimado | ABS |
|---|---:|---:|---:|
| v108 original | 0,28 mm | 19 min 44 s | 7,98 g |
| v108 com um perímetro | 0,28 mm | 18 min 59 s | 7,36 g |
| v108 com camada maior | 0,32 mm | 18 min 57 s | 8,14 g |
| v108 econômica | 0,28 mm | 18 min 23 s | 7,07 g |
| v109 com perfil original | 0,28 mm | 19 min 39 s | 7,70 g |
| v109 econômica | 0,28 mm | 18 min 21 s | 6,79 g |
| v109 econômica experimental | 0,32 mm | 17 min 36 s | 6,91 g |

A camada de 0,32 mm exigiu elevar o máximo de 0,28 mm numa cópia temporária do perfil. O perfil instalado permanece intacto. O arquivo entregue usa 0,28 mm. Pico programado na parede externa de 178,6 mm/s e nas saliências de 50 mm/s.

O CAD não indicou colisão na posição montada nem na entrada lateral com flexão imposta. O G-code inclui os oito sinais e pelo menos duas passadas na seção central das oito garras entre 1 e 9,9 mm de altura. Arquivo ZIP e MD5 do G-code conferidos. Testar a leitura dos sinais, a retenção das AA e a resistência das travas e presilhas antes de repetir a impressão.
