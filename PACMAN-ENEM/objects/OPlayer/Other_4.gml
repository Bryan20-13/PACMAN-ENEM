// Centraliza o jogador na sala sempre que entrar em um mapa novo ou reiniciar
x = room_width / 2;
y = room_height / 2;

// Garante que a tela de pergunta inicie pausada na nova sala
if (instance_exists(Oquiz)) {
    Oquiz.jogo_pausado = true;
}