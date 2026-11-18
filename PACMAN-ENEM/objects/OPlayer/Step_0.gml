// ==========================
// CHECAGEM DE PAUSE
// ==========================
if (instance_exists(Oquiz) && Oquiz.jogo_pausado) {
    image_speed = 0; 
    exit; // Não move nem checa saídas enquanto o jogo estiver pausado
}

image_speed = 1;

#region Movimento com Colisão Precisa

key_up    = keyboard_check(ord("W"));
key_left  = keyboard_check(ord("A"));
key_right = keyboard_check(ord("D"));
key_down  = keyboard_check(ord("S"));

var h = key_right - key_left;
var v = key_down - key_up;

if (h != 0) v = 0; // Impede movimento em diagonal

velc = 2;

// Colisão e Movimento Horizontal
if (h != 0) {
    if (!place_meeting(x + h * velc, y, collision_map)) {
        x += h * velc;
    } else {
        // Encosta no limite exato da parede sem atravessar
        while (!place_meeting(x + sign(h), y, collision_map)) {
            x += sign(h);
        }
    }
}

// Colisão e Movimento Vertical
if (v != 0) {
    if (!place_meeting(x, y + v * velc, collision_map)) {
        y += v * velc;
    } else {
        // Encosta no limite exato da parede sem atravessar
        while (!place_meeting(x, y + sign(v), collision_map)) {
            y += sign(v);
        }
    }
}
#endregion

#region Quiz e Colisão com Saídas
if (instance_exists(Oquiz)) {
    var resposta_certa = Oquiz.perguntas[Oquiz.pergunta_atual].correta;

    // Checa colisão com Saída A
    if (place_meeting(x, y, OsaidaA)) {
        if (resposta_certa == "A") {
            Oquiz.sortear_proxima_sala();
        } else {
            Oquiz.jogo_pausado = true; // Força pausar ao errar
            room_restart();
        }
    }

    // Checa colisão com Saída B
    if (place_meeting(x, y, OsaidaB)) {
        if (resposta_certa == "B") {
            Oquiz.sortear_proxima_sala();
        } else {
            Oquiz.jogo_pausado = true; // Força pausar ao errar
            room_restart();
        }
    }

    // Checa colisão com Saída C
    if (place_meeting(x, y, OsaidaC)) {
        if (resposta_certa == "C") {
            Oquiz.sortear_proxima_sala();
        } else {
            Oquiz.jogo_pausado = true; // Força pausar ao errar
            room_restart();
        }
    }

    // Checa colisão com Saída D
    if (place_meeting(x, y, OsaidaD)) {
        if (resposta_certa == "D") {
            Oquiz.sortear_proxima_sala();
        } else {
            Oquiz.jogo_pausado = true; // Força pausar ao errar
            room_restart();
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
    sprite_index = spr_player_idle_down;
}
#endregion

