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

O CAD conferiu a trajetória dos rabichos, a carga na face das quatro posições de contato, a entrada da tampinha com os ganchos flexionados e o bloqueio das presilhas com as chaves instaladas. Os percursos foram amostrados a cada 0,25 mm. A força de encaixe, a fadiga dos ganchos, a pressão dos contatos e a continuidade aguardam teste físico. A rodada foi de CAD e visualização.

[Comparador](comparador.html) · [OpenSCAD](conjunto.scad) · [Compacta em detalhe](modelos/compacta-detalhe.glb) · [Pocket em detalhe](modelos/pocket-detalhe.glb)

Os STL exportados estão nas pastas [Compacta](modelos/compacta/) e [Pocket](modelos/pocket/). A tampa lateral com chaves combina a tampa da revisão anterior com as pontes do modo 94 na Compacta ou 114 na Pocket. No comparador, abra **Contatos** para ver os dois extremos aproximados e mover o fechamento. As outras vistas preservam a posição das peças na caixa.
