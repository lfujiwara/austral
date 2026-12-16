# Compacta V137 com suporte integrado à parede

A V137 parte da [V131](../v131-compacta-ancoragem-eletronica/README.md), commit 9c7376a. Aproxima os reforços laterais das garras da parede externa, com ligações localizadas, e alivia o material atrás das garras. A base continua recebendo seis pilhas em duas fileiras. A tampa tem quatro saídas individuais de Ø10 mm identificadas de 1 a 4.

A trama triangular superior é vazada. No CAD, cinco sondas virtuais atravessaram aberturas distribuídas ao longo da tampa. As malhas fechadas, a montagem nominal, os contatos, as garras carregadas, a passagem dos fios e as ancoragens foram conferidos em CAD. O teste físico de rigidez, encaixe e troca de pilhas está pendente.

O conjunto fechado mede 174 × 49,23 × 42,98 mm. [STLs](stl/) · [OpenSCAD](conjunto.scad) · [Visor](visor.html) · [Bandeja equilibrada](fatiamento/v137-compacta-equilibrada.3mf) · [Prévia](fatiamento/bandeja-equilibrada.jpg)

Na QIDI Q2, em PETG, bico de 0,4 mm, camada de 0,20 mm e preenchimento de 8%, a bandeja de cinco peças estima 102,92 g e 4 h 54 min 09 s. O perfil usa parede externa a 65 mm/s, interna a 110 mm/s, deslocamento a 250 mm/s, bico a 250 °C, mesa a 70 °C, brim de 5 mm e suportes. O fatiador registra aviso sobre a temperatura da mesa.

No mesmo perfil de 15% da V131, a V137 estima 103,07 g e 4 h 54 min 34 s, contra 103,73 g e 4 h 53 min 30 s da V131. O alívio economiza 0,66 g e acrescenta 1 min 04 s. Com 8% o consumo cai mais 0,15 g. Os assentos, os canais de fio, as garras e as fendas das abraçadeiras ficaram livres de suporte nas regiões amostradas do G-code.
