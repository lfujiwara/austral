# Pocket v119 e Compacta v121 com contatos apoiados na base

A revisão corrige as sedes e as tampinhas do [comparador de disposição da eletrônica](../v118-pocket-v120-compacta-comparacao/README.md), commit `4104cc7`. A geometria das camas com garras parte do commit `7caa75b`. O mesmo encaixe dos contatos vale para a Pocket, a Compacta e as duas posições da eletrônica.

![Ponta interna com espiral e mola assentadas na face da base](fundo-apoio.png)

## Apoio do arame

A espiral plana positiva e a primeira volta da mola cônica negativa assentam na própria face da base, voltadas para as pilhas. Cada rasgo parte da borda inferior e atravessa a face até o canal traseiro. O trecho estreito mede **0,98 mm** para o rabicho de referência de **Ø0,30 mm**. O chanfro na boca abre até **1,58 mm**. As regiões sólidas de cada lado do rasgo recebem a carga do contato.

Deslize o fio pelo rasgo enquanto mantém a mola e a espiral na face voltada para as pilhas. Na ponta interna, o rabicho une os dois contatos por trás da base. Na frente, os dois fios ficam em canais separados.

![Contatos e tampinha da ponta frontal](frente-apoio.png)

## Fechamento encaixado

Cada tampinha entra pela face de serviço. Dois ganchos flexionam na entrada e encaixam nos batentes. A tampinha fecha o canal do fio atrás da base. O assentamento da mola e da espiral fica na face da base.

Com a eletrônica acima, as linguetas são integradas ao suporte do circuito. Ao encaixar o suporte, elas descem pelas guias e ocupam o espaço que os ganchos usam para flexionar. Com a eletrônica ao lado, as duas pontes da tampa lateral levam as mesmas chaves aos encaixes. Para soltar a tampinha, retire o suporte superior ou a tampa lateral primeiro. A Pocket continua removível pela face inferior, com as tampinhas encaixadas no cartucho.

## Conferência e arquivos

O CAD conferiu a trajetória dos rabichos, a carga na face das quatro posições de contato, a entrada da tampinha com os ganchos flexionados e o bloqueio das presilhas com as chaves instaladas. Os percursos foram amostrados a cada 0,25 mm. A força de encaixe, a fadiga dos ganchos, a pressão dos contatos e a continuidade aguardam teste físico. Os tempos abaixo são estimativas do fatiador.

[Comparador](comparador.html) · [OpenSCAD](conjunto.scad) · [Compacta em detalhe](modelos/compacta-detalhe.glb) · [Pocket em detalhe](modelos/pocket-detalhe.glb)

Os STL exportados estão nas pastas [Compacta](modelos/compacta/) e [Pocket](modelos/pocket/). A tampa lateral com chaves combina a tampa da revisão anterior com as pontes do modo 94 na Compacta ou 114 na Pocket. No comparador, abra **Contatos** para ver os dois extremos aproximados e mover o fechamento. As outras vistas preservam a posição das peças na caixa.

## Renders da montagem

| | Eletrônica acima | Eletrônica ao lado |
|---|---|---|
| Compacta v121 | [Render em corte](compacta-em-cima.png) | [Render em corte](compacta-ao-lado.png) |
| Pocket v119 | [Render em corte](pocket-em-cima.png) | [Render em corte](pocket-ao-lado.png) |

## Tempo de impressão

Comparação com o mesmo CAD, QIDI Q2, PETG Basic, bico de 0,4 mm, bico a 250 °C, mesa a 80 °C e câmara sem aquecimento. Os perfis mantêm três paredes, quatro camadas superiores e inferiores, preenchimento de 15%, limite de 15 mm³/s e suporte em árvore a partir da mesa. A primeira camada mede 0,16 mm. As demais usam 0,28 mm nos arquivos entregues. O perfil de referência usa paredes externa e interna configuradas a 80 e 125 mm/s. O selecionado usa 105 e 165 mm/s. A velocidade efetiva varia com a vazão e a trajetória.

Foram comparados a referência, o ganho por velocidade a 0,28 mm, o perfil de 0,24 mm e a orientação de borda a 0,28 mm. Na configuração acima, o suporte da eletrônica em pé sobre a borda reduz o material de suporte e deixa a bandeja mais rápida. Os clipes foram comparados pelos dois lados de impressão. A variante lateral usa duas bandejas para acomodar o pack e a tampa lateral com chaves. Os tempos somam a preparação de cada bandeja estimada pelo QIDI Studio.

| Variante | Referência | Otimizado | Redução | PETG otimizado |
|---|---:|---:|---:|---:|
| Compacta acima | 4 h 10 min 55 s | **3 h 56 min 28 s** | 14 min 27 s | 158,52 g |
| Compacta ao lado | 4 h 31 min 55 s | **4 h 29 min 11 s** | 2 min 44 s | 184,00 g |
| Pocket acima | 4 h 41 min 25 s | **4 h 26 min 37 s** | 14 min 48 s | 178,46 g |
| Pocket ao lado | 5 h 03 min 18 s | **5 h 00 min 37 s** | 2 min 41 s | 206,55 g |

| Bandeja fatiada | Prévia |
|---|---|
| [Compacta acima](fatiamento/compacta-em-cima-unica.3mf) | [6 peças](fatiamento/compacta-em-cima-unica.jpg) |
| [Compacta lateral · pack](fatiamento/compacta-ao-lado-pack.3mf) | [4 peças](fatiamento/compacta-ao-lado-pack.jpg) |
| [Compacta lateral · eletrônica](fatiamento/compacta-ao-lado-eletronica.3mf) | [3 peças](fatiamento/compacta-ao-lado-eletronica.jpg) |
| [Pocket acima](fatiamento/pocket-em-cima-unica.3mf) | [8 peças](fatiamento/pocket-em-cima-unica.jpg) |
| [Pocket lateral · pack](fatiamento/pocket-ao-lado-pack.3mf) | [6 peças](fatiamento/pocket-ao-lado-pack.jpg) |
| [Pocket lateral · eletrônica](fatiamento/pocket-ao-lado-eletronica.3mf) | [3 peças](fatiamento/pocket-ao-lado-eletronica.jpg) |

O G-code preserva a faixa central dos rasgos de arame e das guias das chaves nas camadas amostradas. Nenhuma trajetória de suporte foi encontrada nessas zonas amostradas. Conferidos os nomes dos objetos, os ZIP e os MD5 do G-code. O QIDI Studio sinalizou a mesa a 80 °C acima da temperatura de transição vítrea informada no perfil de PETG. O encaixe, a remoção de suportes e a continuidade aguardam teste físico. [Tabela de todas as execuções](fatiamento/comparacao.csv)
