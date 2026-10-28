if (jogo_pausado) {
    var q = perguntas[pergunta_atual];
    
    var gw = display_get_gui_width();
    var gh = display_get_gui_height();
    
    var max_largura = gw * 0.75; 
    var center_x = gw / 2;
    var start_y = gh * 0.28;

    // Fundo preto
    draw_set_color(c_black);
    draw_set_alpha(0.9);
    draw_rectangle(center_x - (max_largura / 2) - 15, start_y - 15, center_x + (max_largura / 2) + 15, gh * 0.75, false);
    
    // Borda amarela
    draw_set_color(c_yellow);
    draw_set_alpha(1.0);
    draw_rectangle(center_x - (max_largura / 2) - 15, start_y - 15, center_x + (max_largura / 2) + 15, gh * 0.75, true);
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    
    // Título
    draw_set_color(c_yellow);
    draw_text(center_x, start_y, "PERGUNTA " + string(pergunta_atual + 1));
    
    // Texto com quebra de linha automática
    draw_set_color(c_white);
    draw_text_ext(center_x, start_y + 30, q.p, 18, max_largura - 20);
    
    // Alternativas
    var alt_y = start_y + 90;
    draw_text(center_x, alt_y, q.a + "       " + q.b);
    draw_text(center_x, alt_y + 25, q.c + "       " + q.d);
    
    // Indicação do atalho
    draw_set_color(c_lime);
    draw_text(center_x, alt_y + 65, "[ Pressione ESPACO para iniciar / fechar ]");
    
    draw_set_halign(fa_left);
}