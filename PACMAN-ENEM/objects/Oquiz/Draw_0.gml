// Só desenha as plaquinhas durante a fase (esconde no menu inicial e nas telas finais)
if (tela_inicial || game_over || vitoria) exit;

var q = perguntas[pergunta_atual];

var saidas = [OsaidaA, OsaidaB, OsaidaC, OsaidaD];
var textos = [q.a, q.b, q.c, q.d];

var margem = 48;
var pad_x = 6;
var pad_y = 3;

for (var i = 0; i < 4; i++) {
    var obj = saidas[i];
    
    if (instance_exists(obj)) {
        var txt = textos[i];
        var w = string_width(txt);
        var h = string_height(txt);
        
        var tx = (obj.bbox_left + obj.bbox_right) / 2;
        var ty = (obj.bbox_top + obj.bbox_bottom) / 2;
        
        if (tx < margem) {
            tx = obj.bbox_right + 12 + (w / 2);
        } else if (tx > room_width - margem) {
            tx = obj.bbox_left - 12 - (w / 2);
        } else if (ty < margem) {
            ty = obj.bbox_bottom + 14 + (h / 2);
        } else {
            ty = obj.bbox_top - 14 - (h / 2);
        }
        
        var x1 = tx - (w / 2) - pad_x;
        var y1 = ty - (h / 2) - pad_y;
        var x2 = tx + (w / 2) + pad_x;
        var y2 = ty + (h / 2) + pad_y;
        
        draw_set_alpha(0.85);
        draw_set_color(c_black);
        draw_rectangle(x1, y1, x2, y2, false);
        
        draw_set_alpha(1.0);
        draw_set_color(c_yellow);
        draw_rectangle(x1, y1, x2, y2, true);
        
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_white);
        draw_text(tx, ty, txt);
    }
}

draw_set_alpha(1.0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);