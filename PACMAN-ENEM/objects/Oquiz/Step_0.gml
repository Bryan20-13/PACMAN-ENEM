// 1. Controla a Tela Inicial
if (tela_inicial) {
    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) {
        tela_inicial = false;
        jogo_pausado = true; // Abre imediatamente a Pergunta 1 para leitura
    }
    exit;
}

// 2. Controla a tela final (Vitória ou Derrota)
if (game_over || vitoria) {
    timer_fim -= 1;
    
    if (timer_fim <= 0 || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) {
        game_restart();
    }
    
    exit;
}

// 3. Tecla ESPAÇO abre e fecha a caixa da pergunta
if (keyboard_check_pressed(vk_space)) {
    jogo_pausado = !jogo_pausado;
}