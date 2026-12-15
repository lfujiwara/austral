# Malha orgânica v42 e v43

A v42 parte da base v38 com favo rebaixado. A v43 parte da compacta v39 com aberturas triangulares. As duas variantes curvam as diagonais e arredondam os encontros das nervuras. As dimensões e o assentamento das tampas foram conferidos em CAD.

| Revisão | Dimensões | Bandeja na Q2 | ABS Rapido a 0,28 mm | Tempo estimado |
| --- | --- | ---: | ---: | ---: |
| v42 base, sem buchas | 171 × 124 × 62 mm | 24 peças | 114,85 g | 5 h 15 min 21 s |
| v43 compacta, com buchas | 59,9 × 101 × 42,2 mm | 14 peças | 37,80 g | 1 h 53 min 28 s |

O fatiamento usou bico de 0,4 mm. Rigidez, retenção e acabamento precisam de ensaio físico.

- [STL da v42 base](v42-base.zip)
- [STL da v43 compacta](v43-compacta.zip)

Cada pacote inclui carcaça e duas tampas em posição de montagem. Para reproduzir as bandejas completas, use os acessórios das respectivas referências.

## Fonte editável

O [patch de CAD](malha-ossea.patch) aplica a geometria orgânica às fontes locais da v38 e v39 em `case-termometro/`. Em uma cópia com as fontes de referência, rode a partir de `device/modelagem-3d`:

```sh
patch_file="$PWD/versoes/v42-v43-malha-ossea/malha-ossea.patch"
git -C case-termometro apply --check "$patch_file"
git -C case-termometro apply "$patch_file"
```

Se o patch já estiver aplicado, `git -C case-termometro apply --reverse --check "$patch_file"` confirma esse estado. Os modos 10, 13 e 14 geram corpo e tampas em posição de montagem em cada SCAD. Os modos 11 e 12 orientam as tampas para impressão.
