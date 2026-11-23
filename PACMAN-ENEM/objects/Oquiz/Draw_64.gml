var gw = display_get_gui_width();
var gh = display_get_gui_height();

// 0. TELA INICIAL (MENU PRINCIPAL)
if (tela_inicial) {
    // Fundo escuro cobrindo a tela toda (no mesmo estilo das telas de vitória/derrota)
    draw_set_color(c_black);
    draw_set_alpha(0.92);
    draw_rectangle(0, 0, gw, gh, false);
    draw_set_alpha(1.0);

    // Moldura amarela decorativa central
    var box_w = gw * 0.78;
    var box_h = gh * 0.52;
    draw_set_color(c_yellow);
    draw_rectangle((gw - box_w) / 2, (gh - box_h) / 2, (gw + box_w) / 2, (gh + box_h) / 2, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    // Título do jogo
    draw_set_color(c_yellow);
    draw_text_transformed(gw / 2, gh / 2 - 85, "PACMAN ENEM", 2.6, 2.6, 0);

    // Subtítulo / Objetivo
    draw_set_color(c_white);
    draw_text(gw / 2, gh / 2 - 20, "Resolva as questoes e encontre a saida correta no labirinto!");

    // Controles rápidos
    draw_set_color(c_silver);
    draw_text(gw / 2, gh / 2 + 20, "Mover: [ W A S D ]   |   Abrir/Fechar Pergunta: [ ESPACO ]");

    // Efeito piscante suave no botão de iniciar
    var alpha_pisca = 0.5 + 0.5 * sin(current_time / 250);
    draw_set_alpha(alpha_pisca);
    draw_set_color(c_lime);
    draw_text_transformed(gw / 2, gh / 2 + 80, "[ Pressione ENTER ou ESPACO para jogar ]", 1.15, 1.15, 0);

    // Reseta configurações
    draw_set_alpha(1.0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}

// 1. DESENHA AS VIDAS NO CANTO SUPERIOR ESQUERDO
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_black);
draw_set_alpha(0.7);
draw_rectangle(10, 10, 140, 42, false);

draw_set_alpha(1.0);
draw_set_color(c_red);
draw_text(20, 18, "VIDAS: " + string(vidas) + " / 3");

// 2. TELA DE DERROTA (GAME OVER)
if (game_over) {
    draw_set_color(c_black);
    draw_set_alpha(0.92);
    draw_rectangle(0, 0, gw, gh, false);
    draw_set_alpha(1.0);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    draw_set_color(c_red);
    draw_text_transformed(gw / 2, gh / 2 - 30, "VOCE PERDEU!", 2.5, 2.5, 0);
    
    draw_set_color(c_white);
    draw_text(gw / 2, gh / 2 + 35, "Suas 3 vidas acabaram.");
    
    draw_set_color(c_yellow);
    draw_text(gw / 2, gh / 2 + 70, "Voltando ao inicio em " + string(ceil(timer_fim / game_get_speed(gamespeed_fps))) + "s...");

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}

// 3. TELA DE VITÓRIA
if (vitoria) {
    draw_set_color(c_black);
    draw_set_alpha(0.92);
    draw_rectangle(0, 0, gw, gh, false);
    draw_set_alpha(1.0);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    draw_set_color(c_lime);
    draw_text_transformed(gw / 2, gh / 2 - 30, "VOCE VENCEU!", 2.5, 2.5, 0);
    
    draw_set_color(c_white);
    draw_text(gw / 2, gh / 2 + 35, "Parabens! Voce completou todas as perguntas do ENEM!");
    
    draw_set_color(c_yellow);
    draw_text(gw / 2, gh / 2 + 70, "Voltando ao inicio em " + string(ceil(timer_fim / game_get_speed(gamespeed_fps))) + "s...");

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}

// 4. CAIXA DA PERGUNTA
if (jogo_pausado) {
    var q = perguntas[pergunta_atual];
    
    var max_largura = gw * 0.75; 
    var center_x = gw / 2;
    var start_y = gh * 0.28;

    draw_set_color(c_black);
    draw_set_alpha(0.9);
    draw_rectangle(center_x - (max_largura / 2) - 15, start_y - 15, center_x + (max_largura / 2) + 15, gh * 0.75, false);
    
    draw_set_color(c_yellow);
    draw_set_alpha(1.0);
    draw_rectangle(center_x - (max_largura / 2) - 15, start_y - 15, center_x + (max_largura / 2) + 15, gh * 0.75, true);
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    
    draw_set_color(c_yellow);
    draw_text(center_x, start_y, "PERGUNTA " + string(pergunta_atual + 1));
    
    draw_set_color(c_white);
    draw_text_ext(center_x, start_y + 30, q.p, 18, max_largura - 20);
    
    var alt_y = start_y + 90;
    draw_text(center_x, alt_y, q.a + "       " + q.b);
    draw_text(center_x, alt_y + 25, q.c + "       " + q.d);
    
    draw_set_color(c_lime);
    draw_text(center_x, alt_y + 65, "[ Pressione ESPACO para iniciar / fechar ]");
    
    draw_set_halign(fa_left);
}