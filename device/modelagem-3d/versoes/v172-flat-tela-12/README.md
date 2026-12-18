# Flat V172: malha de 1,2 mm

Revisão da Flat V166, publicada no commit `043af13`. As áreas não estruturais das malhas da tampa, fundo, laterais, extremidades e divisória foram afinadas no CAD. As máscaras preservam bordas, travas, alojamentos, suportes das pilhas, passagem de fios, saídas de sondas e a área da inscrição. A revisão V172 é passante na tampa, em estêncil. Corrige também a leitura espelhada da marca no painel traseiro da V166. O conjunto montado sem buchas mede 174 × 97,7 × 32,2 mm.

[Visor 3D](visor.html) · [CAD](conjunto.scad) · [Base](0.stl) · [Painel frontal](1.stl) · [Painel traseiro](2.stl) · [Tampa montada](3.stl) · [Tampa externa](superior.png) · [Frente](frente.png) · [Traseira](traseira.png).

## Verificações

As quatro peças são malhas fechadas e conectadas. O volume integral da marca passante não apresentou interseção com a tampa. O volume dos recortes de afinamento não apresentou interseção com as peças resultantes. As medições por raios cobriram 3.669 pontos com material nas zonas elegíveis: 1.709 na tampa, 855 no fundo, 212 na frente, 250 atrás, 70 e 88 nas extremidades e 485 na divisória. As amostras mediram 1,2 mm, ou 1,2007 mm no fundo. As máscaras excluem as regiões protegidas; a amostragem não comprova a medida em cada ponto do STL.

A tampa e os painéis assentados não apresentaram interseção volumétrica entre si ou com a base. A retirada vertical dos painéis foi amostrada a cada 0,5 mm de 0 a 20 mm, sem interseção. Os quatro trechos de sondas e os modelos de referência da eletrônica e das tampinhas não intersectaram as peças. As seis pilhas de referência sem flexão intersectaram a base em 86,4944 mm³, mesmo resultado observado na V166; a flexão e a instalação física não foram verificadas. As regiões modeladas das quatro buchas, dos cinco pinos dos painéis e das quatro travas da tampa não mudaram em relação à V166.

Essas verificações são virtuais. Resistência da trama, ajuste e retenção dos encaixes, equipamentos e conectores reais, percurso completo dos fios e resultado físico ainda não foram testados. O modelo e as bandejas são estudos, sem liberação para impressão.

## Comparação PETG

Duas bandejas por conjunto: bandeja principal com seis objetos e bandeja comum de oito meias buchas. A mesma configuração de projeto foi confirmada nos 3MFs de cada par. QIDI Q2, bico de 0,4 mm, três paredes, preenchimento de 10%, suportes normais automáticos, paredes externa e interna a 100 e 160 mm/s, limite volumétrico de 15 mm³/s, bico a 250 °C e mesa a 80 °C. Os valores são estimativas do fatiador.

| Camada principal | V166: massa e tempo total | V172: massa e tempo total | Diferença V172 |
| --- | --- | --- | --- |
| 0,28 mm, primeira camada 0,16 mm | 125,02 g · 4 h 14 min 50 s | 107,89 g · 3 h 50 min 46 s | −17,13 g · −24 min 04 s |
| 0,20 mm, primeira camada 0,20 mm | 123,60 g · 4 h 53 min 02 s | 106,80 g · 4 h 23 min 26 s | −16,80 g · −29 min 36 s |

A bandeja de buchas acrescenta 3,19 g e 27 min 19 s conforme os metadados do mesmo 3MF, já incluídos nos totais; ela usa camada de 0,16 mm e quatro paredes. O README original da V163 registra 17 min 19 s para as buchas, mas o campo `prediction` do arquivo informa 1.639 s. A comparação usa o valor do arquivo nas duas versões.

Na camada de 0,20 mm, os 1,2 mm nominais correspondem a seis alturas de camada; isso não mede nem garante a espessura da peça impressa. Com camada de 0,28 mm a discretização pode alterar o resultado. Consulte a prévia e meça uma amostra física para escolher o perfil.

[Bandeja V172 a 0,28 mm](bandeja-028.3mf) · [Prévia das duas bandejas a 0,28 mm](bandejas-028.png) · [Bandeja V172 a 0,20 mm](bandeja-020.3mf) · [V166 a 0,20 mm para comparação](comparacao-v166-020.3mf) · [Bandeja de buchas](buchas-referencia.3mf).

Primeira publicação dos artefatos confirmada até 2026-12-18 15:55:48 UTC, branch `codex/flat-polygon`, commit `510f2c5`. O horário exato da publicação não foi verificado.
