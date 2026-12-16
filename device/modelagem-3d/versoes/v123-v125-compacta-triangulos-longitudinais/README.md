# Compacta longitudinal com triângulos

Três alternativas de carcaça para a Compacta com seis AA deitadas e o circuito acima. A base funcional é a Compacta v122 do commit `3efc2d5`. A trama arredondada da Compacta 2×2 v113, commit `cf2d05a`, orienta a alternativa de trama fina.

As três opções mantêm 174 × 48,66 × 42,98 mm de envelope, seis peças impressas e o mesmo suporte da eletrônica. O compartimento das pilhas, as garras, os rasgos dos rabichos, as tampinhas de encaixe e as passagens de USB e sondas conservam suas interfaces. Variam a distribuição dos vazados nas faces, o raio externo dos cantos e a marca de revisão. A tampa superior tem um chanfro de 0,82 mm nas três opções.

| Rev. | Aparência | PETG estimado | Tempo total estimado |
|---|---|---:|---:|
| V123 | Trama fina em duas faixas, com triângulos arredondados próximos da v113 | 114,12 g | 3 h 15 min 10 s |
| V124 | Três painéis de triângulos maiores, com faixas sólidas entre os grupos | 107,89 g | 3 h 10 min 28 s |
| V125 | Rosetas de seis triângulos, espaçadas em duas linhas | 114,80 g | 3 h 19 min 46 s |

[Visor dos STLs](visor.html) · [Fonte OpenSCAD](conjunto.scad) · [Padrões de vazados](pele.scad)

- **V123**. [Vista](compacta-v123.png) · [STLs](stl/123/) · [Mesa](fatiamento/v123-bandeja.jpg) · [3MF](fatiamento/v123-compacta.3mf)
- **V124**. [Vista](compacta-v124.png) · [STLs](stl/124/) · [Mesa](fatiamento/v124-bandeja.jpg) · [3MF](fatiamento/v124-compacta.3mf)
- **V125**. [Vista](compacta-v125.png) · [STLs](stl/125/) · [Mesa](fatiamento/v125-bandeja.jpg) · [3MF](fatiamento/v125-compacta.3mf)

Os suportes internos e as duas tampinhas de contato são os STL da [v122](../v120-pocket-v122-compacta-leves/stl/compacta/). Os arquivos 3MF incluem essas peças. Os modos 0–19 do OpenSCAD usam a V123, 20–39 usam a V124 e 40–59 usam a V125. Em cada grupo, os primeiros modos 0, 1 e 3 exportam a carcaça, a tampa inferior e a tampa superior.

As três bandejas usam o mesmo perfil e a mesma disposição para comparar a geometria. QIDI Q2, PETG Basic, bico de 0,4 mm, camada de 0,28 mm, três paredes, 250 °C no bico, 80 °C na mesa e paredes configuradas a 105 e 165 mm/s, com vazão máxima de 15 mm³/s. O fatiador sinalizou a temperatura da mesa do perfil PETG. Os rasgos do arame e as guias das chaves ficaram livres nas trajetórias amostradas. O CAD conferiu os encaixes, as malhas fechadas e o percurso dos rabichos. A resistência, o acabamento e a montagem físicos aguardam teste.
