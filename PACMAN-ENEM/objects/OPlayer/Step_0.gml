#region Movimento

key_up    = keyboard_check(ord("W"));
key_left  = keyboard_check(ord("A"));
key_right = keyboard_check(ord("D"));
key_down  = keyboard_check(ord("S"));

var h = key_right - key_left;
var v = key_down - key_up;

// Não permite diagonal
if (h != 0)
{
    v = 0;
}

velc = 2;

// ==========================
// MOVIMENTO HORIZONTAL
// ==========================

if (h != 0)
{
    repeat (velc)
    {
        if (!place_meeting(x + h, y, Oparede))
        {
            x += h;
        }
        else
        {
            break;
        }
    }
}


// ==========================
// MOVIMENTO VERTICAL
// ==========================

if (v != 0)
{
    repeat (velc)
    {
        if (!place_meeting(x, y + v, Oparede))
        {
            y += v;
        }
        else
        {
            break;
        }
    }
}

#endregion

// Colisão com a Saída A
if (place_meeting(x, y, OsaidaA)) {
    if (Oquiz.resposta_correta == "A") {
        room_goto(Oquiz.proxima_sala);
    } else {
        room_restart();
    }
}

// Colisão com a Saída B
if (place_meeting(x, y, OsaidaB)) {
    if (Oquiz.resposta_correta == "B") {
        room_goto(Oquiz.proxima_sala);
    } else {
        room_restart();
    }
}

// Colisão com a Saída C
if (place_meeting(x, y, OsaidaC)) {
    if (Oquiz.resposta_correta == "C") {
        room_goto(Oquiz.proxima_sala);
    } else {
        room_restart();
    }
}

// Colisão com a Saída D
if (place_meeting(x, y, OsaidaD)) {
    if (Oquiz.resposta_correta == "D") {
        room_goto(Oquiz.proxima_sala);
    } else {
        room_restart();
    }
}

#region Animação

if (h > 0)
{
    dir = 0;
    sprite_index = spr_player_walk_right;
}
else if (h < 0)
{
    dir = 180;
    sprite_index = spr_player_walk_left;
}
else if (v < 0)
{
    dir = 90;
    sprite_index = spr_player_walk_up;
}
else if (v > 0)
{
    dir = 270;
    sprite_index = spr_player_walk_down;
}
else
{
    sprite_index = spr_player_idle_down;
}

#endregion
