// --- SISTEMA DE PAUSE, MENU E VISIBILIDADE ---
tela_inicial = true; // Abre o jogo na tela de título
jogo_pausado = true; // Mantém o personagem travado enquanto estiver no menu ou lendo a pergunta

// --- SISTEMA DE VIDAS, VITÓRIA E GAME OVER ---
vidas = 3;
game_over = false;
vitoria = false;
timer_fim = 0;

// --- ESTRUTURA DAS 10 PERGUNTAS (EM ORDEM CRESCENTE DE DIFICULDADE) ---
pergunta_atual = 0;

perguntas = [
    {
        p: "Um mapa usa a escala 1:50.000. Se no mapa a distancia e de 4 cm, qual a distancia real?",
        a: "A) 1 km", b: "B) 2 km", c: "C) 5 km", d: "D) 20 km",
        correta: "B"
    },
    {
        p: "Um produto de R$ 200,00 teve um aumento de 15%. Qual o novo valor?",
        a: "A) R$ 215,00", b: "B) R$ 225,00", c: "C) R$ 230,00", d: "D) R$ 240,00",
        correta: "C"
    },
    {
        p: "Um terreno retangular tem 12 metros por 25 metros. Sua area e:",
        a: "A) 74 m2", b: "B) 300 m2", c: "C) 350 m2", d: "D) 600 m2",
        correta: "B"
    },
    {
        p: "Um aluno tirou 6, 8 e 10 nas provas. Qual e a sua media aritmetica?",
        a: "A) 7,0", b: "B) 7,5", c: "C) 8,0", d: "D) 8,5",
        correta: "C"
    },
    {
        p: "Uma corrida de taxi cobra R$ 5,00 fixos mais R$ 2,00 por km. Quanto custa 10 km?",
        a: "A) R$ 20,00", b: "B) R$ 25,00", c: "C) R$ 30,00", d: "D) R$ 50,00",
        correta: "B"
    },
    {
        p: "Qual o volume de um reservatorio em formato de cubo com 3 metros de aresta?",
        a: "A) 9 m3", b: "B) 18 m3", c: "C) 27 m3", d: "D) 36 m3",
        correta: "C"
    },
    {
        p: "Ao lancar um dado comum de 6 lados, qual a probabilidade de sair um numero par?",
        a: "A) 1/6", b: "B) 1/3", c: "C) 1/2", d: "D) 2/3",
        correta: "C"
    },
    {
        p: "Em uma sala ha 15 meninos e 25 meninas. Qual a razao entre meninos e o total?",
        a: "A) 3/8", b: "B) 3/5", c: "C) 5/8", d: "D) 1/2",
        correta: "A"
    },
    {
        p: "De quantas formas diferentes 3 pessoas podem se sentar em 3 cadeiras?",
        a: "A) 3", b: "B) 6", c: "C) 9", d: "D) 12",
        correta: "B"
    },
    {
        p: "Uma empresa produz 'x' peças com custo C(x) = 5x + 100. Qual o custo de 20 peças?",
        a: "A) R$ 120,00", b: "B) R$ 200,00", c: "C) R$ 250,00", d: "D) R$ 300,00",
        correta: "B"
    }
];

// Lista de salas e backup
salas_disponiveis = [Room1, Room2, Room3, Room4, Room5, Room6];
todas_as_salas   = [Room1, Room2, Room3, Room4, Room5, Room6];

randomize();

// --- FUNÇÃO PARA EMBARALHAR AS ALTERNATIVAS DA PERGUNTA ATUAL ---
function embaralhar_alternativas() {
    var q = perguntas[pergunta_atual];
    
    var lista = [
        { texto: string_delete(q.a, 1, 3), certa: (q.correta == "A") },
        { texto: string_delete(q.b, 1, 3), certa: (q.correta == "B") },
        { texto: string_delete(q.c, 1, 3), certa: (q.correta == "C") },
        { texto: string_delete(q.d, 1, 3), certa: (q.correta == "D") }
    ];
    
    lista = array_shuffle(lista);
    
    var letras = ["A", "B", "C", "D"];
    q.a = "A) " + lista[0].texto;
    q.b = "B) " + lista[1].texto;
    q.c = "C) " + lista[2].texto;
    q.d = "D) " + lista[3].texto;
    
    for (var i = 0; i < 4; i++) {
        if (lista[i].certa) {
            q.correta = letras[i];
        }
    }
}

// Embaralha a primeira pergunta logo ao iniciar
embaralhar_alternativas();

// --- REMOVE A SALA INICIAL DA LISTA LOGO NO COMEÇO ---
var pos_inicial = array_get_index(salas_disponiveis, room);
if (pos_inicial != -1) {
    array_delete(salas_disponiveis, pos_inicial, 1);
}

// --- FUNÇÃO DE TRANSIÇÃO E SORTEIO DE SALAS SEM REPETIÇÃO ---
function sortear_proxima_sala() {
    pergunta_atual += 1;
    jogo_pausado = true;
    
    if (pergunta_atual >= array_length(perguntas)) {
        vitoria = true;
        timer_fim = game_get_speed(gamespeed_fps) * 4;
    } else {
        embaralhar_alternativas();

        if (array_length(salas_disponiveis) == 0) {
            array_copy(salas_disponiveis, 0, todas_as_salas, 0, array_length(todas_as_salas));
        }

        var indice_sorteado = irandom(array_length(salas_disponiveis) - 1);
        var sala_sorteada = salas_disponiveis[indice_sorteado];
        
        array_delete(salas_disponiveis, indice_sorteado, 1);
        
        room_goto(sala_sorteada);
    }
}

// --- FUNÇÃO CHAMADA QUANDO O JOGADOR ERRA A RESPOSTA ---
function perder_vida() {
    vidas -= 1;
    
    if (vidas <= 0) {
        vidas = 0;
        game_over = true;
        jogo_pausado = true;
        timer_fim = game_get_speed(gamespeed_fps) * 3;
    }
}