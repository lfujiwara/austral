# Compacta V127 com base de pilhas removível

A V127 parte da [V126](../v126-compacta-trama-densa/README.md), commit `a1d60b1`. O conjunto fechado mede **174 × 49,23 × 42,98 mm**, incluindo a inscrição lateral.

| Peça | Função |
| --- | --- |
| [Base das pilhas](stl/base-pilhas.stl) | Recebe seis AA deitadas em duas fileiras de três. Traz garras, sede dos contatos e rasgo do fio. |
| [Carcaça central](stl/carcaca.stl) | Fecha o compartimento inferior. A face superior tem apoios para ESP, regulador e sensores. Duas passagens oblongas de 3,4 mm de largura recebem os fios de alimentação na frente. As chaves do lado inferior prendem as duas tampinhas dos contatos quando a base fecha. |
| [Tampa superior](stl/tampa-eletronica.stl) | Abre para dar acesso à eletrônica. Mantém o USB na frente do ESP e quatro furos circulares de Ø10 mm para as sondas. |

As duas junções usam linguetas nas pontas. No fundo ficam o [retentor do rabicho](stl/trava-rabicho.stl) na ponta interna e o [retentor dos terminais](stl/trava-terminais.stl) na ponta frontal. Deixe folga nos dois fios para baixar a base na troca das pilhas. O comprimento dessa folga depende do chicote montado.

A trama triangular passante cobre tampa, laterais, pontas e fundo. As áreas das garras, linguetas e passagens conservam material ao redor. O ESP, o regulador, as pilhas, os fios e os sensores aparecem como referências na vista explodida.

[Visor dos STLs](visor.html) · [Vista explodida](vista-stl.jpg) · [Fonte OpenSCAD](conjunto.scad)

## Fatiamento rápido

[Bandeja QIDI Q2 em 3MF](fatiamento/v127-compacta-rapida.3mf) · [Prévia da bandeja](fatiamento/bandeja.jpg)

A bandeja com cinco peças estima **2 h 53 min 43 s e 103,56 g de PETG**. A mesma bandeja com o perfil de referência estimou **3 h 07 min 43 s e 103,56 g**. Com a carcaça de lado, o perfil rápido economiza **14 min**. Nos testes comparáveis sem brim, posicionar a carcaça de lado levou 2 h 50 min 27 s, contra 3 h 09 min 43 s invertida e 3 h 14 min 03 s na posição de montagem.

A bandeja usa bico de 0,4 mm, camada de 0,28 mm e primeira camada de 0,16 mm. PETG a 250 °C, mesa texturizada a 70 °C, brim externo de 5 mm, suportes em coluna, limite de 15 mm³/s e paredes externa e interna a 135 e 190 mm/s no perfil. O QIDI Studio ainda registra um aviso de temperatura da mesa para esse perfil.

O CAD conferiu as cinco malhas fechadas, as junções em posição montada, a folga das garras sob carga, a assentação dos retentores e a passagem nominal dos fios. A amostragem de suporte no G-code manteve livres as passagens, os rasgos dos terminais e a região de flexão das garras. Força das travas, troca das pilhas e acabamento físico aguardam impressão.
