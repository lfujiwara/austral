# V100. Abertura por aperto e contatos 4S

Com o cartucho fora da caixa, aperte as duas áreas retangulares abaixo da tampa uma contra a outra. Mantenha pressionadas e puxe a tampa no eixo das pilhas. A base continua presa. A lingueta superior passou de 13,25 para 18,25 mm até o gancho. Cada apoio mede 4,2 × 5,5 mm. O CAD bloqueou a retirada rígida e liberou 8,4 mm de curso em passos de 0,1 mm com 1,45 mm de recuo imposto no ombro. A aproximação linear equivale a cerca de 0,85 mm no centro do apoio. Não mede a força dos dedos nem a flexão real. A passagem pela carcaça foi conferida a cada 0,5 mm.

[Montagem](montado.png) · [Trava](trava.png) · [Polos](polos.png) · [Arames](circuito.png) · [Mola](mola.png)

## Montagem dos arames

Use como referência o [gabarito v11](https://github.com/lfujiwara/austral/tree/fd40f8f/device/modelagem-3d/versoes/gabarito-duplo-aa-v11). O modelo usa arame de 0,30 mm, laço positivo aberto de raio central 1,68 mm e mola de quatro voltas com raio central de 3,13 a 1,64 mm. A volta larga apoia no plástico e a estreita encosta no negativo. A parte reta sai pelo rasgo da sede. Forme cada ponta separadamente no gabarito e ajuste as dobras no cartucho. A distância entre polos é 16,30 mm, enquanto o gabarito separa cone e pino por 28 mm. Os comprimentos abaixo são de linha central montada e não incluem sobra de dobra ou conexão.

| Arame | Caminho | mm |
|---|---|---:|
| AC | Base, canal esquerdo, A+ a C− | 94,58 |
| DB | Base, canal direito, D+ a B− | 94,58 |
| CD | Tampa, canal transversal dianteiro, C+ a D− | 93,29 |
| A | Mola A− até rasgo esquerdo da tampa | 65,30 |
| B | Laço B+ até rasgo direito da tampa | 16,96 |

A sequência vai de A− por A, C, D e B até B+. A tampa carrega a ponte CD e as duas saídas. Os rabichos terminam dentro das fendas, a cerca de 1 mm das bordas. A extensão isolada e a conexão destacável com o aparelho não integram este modelo. Os STL de arame são referências de montagem e não entram no 3MF. Gere-os com Python e NumPy executando contacts.py. Os arquivos j4 e j6 são referências de placas da v99. Os modos 8 e 9 de cartucho.scad exportam os postes deitados.

## Curso das molas

As sedes de B e C dão 55,13 mm, A dá 55,14 mm e D dá 55,00 mm por causa de um ressalto local. Subtraia o comprimento da pilha e 0,30 mm do positivo. Com AA de 49,50 a 50,50 mm, o espaço para a mola varia de 4,20 a 5,34 mm. A altura livre de 6,20 mm é hipótese baseada no curso do cone. O desenho prevê 0,86 a 2,00 mm de compressão com as placas assentadas. Se as duas travas consumirem juntas 0,40 mm de folga axial, a compressão mínima cai para 0,46 mm. O CAD testou os dois comprimentos com botão positivo de 1 mm. A distância residual entre arame e polo ficou abaixo de 0,005 mm nas malhas. Não houve sobreposição detectada entre os cinco condutores na montagem nominal. A força em N depende da mola formada. Faltam medir altura livre e força nos dois extremos, testar retenção dos rabichos, continuidade, polaridade, tensão sob carga e abertura repetida.

## Impressão

34,25 × 41,8 × 64,98 mm. QIDI Q2, ABS, bico 0,4 mm, camada 0,28 mm, brim, cinco peças sem suporte nem gabarito. Estimativa de 11,41 g e 28 min 40 s. Picos externos de 168,7 mm/s e internos de 132 mm/s. Identificação da revisão apenas nos renders. Sem teste físico.
