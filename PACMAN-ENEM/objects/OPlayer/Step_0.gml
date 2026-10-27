#region Comandos para mover o Personagem

var velocidade = 1;
key_up = keyboard_check(ord("W"))
key_left = keyboard_check(ord("A"))
key_right = keyboard_check(ord("D"))
key_down = keyboard_check(ord("S"))

var key = key_left -  key_right != 0 || key_down - key_up!=0;

dir= point_direction(0,0, key_right - key_left, key_down - key_up);

velh = lengthdir_x(velc * key,dir);
velv = lengthdir_y(velc * key,dir);

if(place_meeting(x+velh,y,Oparede)){
	while(!place_meeting(x+sign(velh),y,Oparede)){
		x = x + sign(velh);
	}
	velh = 0;
}

x+=velh;

if(place_meeting(x,y+velv,Oparede)){
	while(!place_meeting(x,y+sign(velv),Oparede)){
		y = y + sign(velv);
	}
	velv = 0;
}
y+=velv;

#endregion

#region Animação da Movimentação
//sprites
if(dir == 90){
	sprite_index = spr_player_walk_up;
}
if(dir == 180){
	sprite_index = spr_player_walk_left;
}
if(dir == 0){
	sprite_index = spr_player_walk_right;
}
if(dir == 270){
	sprite_index = spr_player_walk_down;
}


show_debug_message(dir)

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






