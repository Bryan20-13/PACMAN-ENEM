// ==========================
// CHECAGEM DE PAUSE
// ==========================
if (instance_exists(Oquiz) && Oquiz.jogo_pausado) {
    image_speed = 0; 
    exit;
}

image_speed = 1;

#region Movimento com Colisão Precisa
var key_up    = keyboard_check(ord("W"));
var key_left  = keyboard_check(ord("A"));
var key_right = keyboard_check(ord("D"));
var key_down  = keyboard_check(ord("S"));

var h = key_right - key_left;
var v = key_down - key_up;

if (h != 0) v = 0; // Impede movimento em diagonal

// Dica: Mova "velc = 2;" para o evento Create se possível
var velc = 2; 

// Colisão e Movimento Horizontal
if (h != 0) {
    if (!place_meeting(x + h * velc, y, Oparede)) {
        x += h * velc;
    } else {
        while (!place_meeting(x + sign(h), y, Oparede)) {
            x += sign(h);
        }
    }
}

// Colisão e Movimento Vertical
if (v != 0) {
    if (!place_meeting(x, y + v * velc, Oparede)) {
        y += v * velc;
    } else {
        while (!place_meeting(x, y + sign(v), Oparede)) {
            y += sign(v);
        }
    }
}
#endregion

#region Quiz e Colisão com Saídas
if (instance_exists(Oquiz)) {
    var resposta_certa = Oquiz.perguntas[Oquiz.pergunta_atual].correta;
    
    // Agrupa as saídas e suas respectivas letras para evitar repetição
    var saidas = [OsaidaA, OsaidaB, OsaidaC, OsaidaD];
    var letras = ["A", "B", "C", "D"];
    
    for (var i = 0; i < array_length(saidas); i++) {
        if (place_meeting(x, y, saidas[i])) {
            if (resposta_certa == letras[i]) {
                Oquiz.sortear_proxima_sala();
            } else {
                // Se Oquiz for Persistent, lembre-se de resetar jogo_pausado = false no Room Start!
                Oquiz.jogo_pausado = true; 
                room_restart();
            }
            exit; // Interrompe o restante do Step para evitar múltiplas colisões no mesmo frame
        }
    }
}
#endregion

#region Animação
if (h > 0) {
    dir = 0;
    sprite_index = spr_player_walk_right;
} else if (h < 0) {
    dir = 180;
    sprite_index = spr_player_walk_left;
} else if (v < 0) {
    dir = 90;
    sprite_index = spr_player_walk_up;
} else if (v > 0) {
    dir = 270;
    sprite_index = spr_player_walk_down;
} else {
    // Usa a última direção registrada para escolher o sprite parado (Idle)
    switch (dir) {
        case 0:   sprite_index = spr_player_idle_right; break;
        case 180: sprite_index = spr_player_idle_left;  break;
        case 90:  sprite_index = spr_player_idle_up;    break;
        case 270: sprite_index = spr_player_idle_down;  break;
    }
}
#endregion