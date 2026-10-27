// Define a cor do texto para branco
draw_set_color(c_white);

// Posições X e Y para desenhar no topo da tela (espaço preto)
var pos_x = 20;
var pos_y = 15;

// Desenha a Pergunta
draw_text(pos_x, pos_y, "PERGUNTA: " + pergunta);

// Desenha as Alternativas A e B na primeira linha
draw_text(pos_x, pos_y + 25, alt_A);
draw_text(pos_x + 250, pos_y + 25, alt_B);

// Desenha as Alternativas C e D na segunda linha
draw_text(pos_x, pos_y + 45, alt_C);
draw_text(pos_x + 250, pos_y + 45, alt_D);