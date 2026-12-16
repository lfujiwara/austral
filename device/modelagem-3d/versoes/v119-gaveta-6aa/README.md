# Compacta V119: gaveta de seis AA

Estudo de geometria em três camadas: gaveta inferior com duas fileiras de três AA ponta com ponta, carcaça com plataforma para a eletrônica acima das pilhas e tampa superior. O corpo mede 57,6 × 168 × 51,8 mm. Incluindo a pega da gaveta e as saliências das saídas, o envelope é aproximadamente 59,6 × 172 × 52,5 mm. A referência AA mede 14,5 × 50,5 mm. Uma ponte de referência liga as fileiras na frente. As quatro saídas de termômetro são numeradas e a revisão aparece na tampa e na lateral.

O CAD verificou as posições estáticas da gaveta, pilhas e volumes de referência do ESP32 e do LM2596 sem interseções com a carcaça. A carcaça, a gaveta e a tampa são malhas conectadas. Os apoios das placas e as saídas são apenas geometrias preliminares.

Ainda faltam projetar a trava da gaveta e da tampa, molas e contatos para três pilhas, fixação das placas, alívio de esforço do USB-C, roteamento, ligações elétricas e buchas definitivas das sondas. A referência não comprova extração da gaveta, curso das molas, resistência, montagem ou funcionamento elétrico. O modelo não está pronto para impressão funcional. Não foi fatiado; massa e tempo não foram estimados.

O arquivo `conjunto.scad` define o estudo e os STLs usam coordenadas de montagem. Os componentes eletrônicos são gabaritos e não foram comparados com as placas compradas.
