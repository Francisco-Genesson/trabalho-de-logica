% Lista de veículos
veiculo(onix).
veiculo(mobi).
veiculo(corolla).
veiculo(compass).
veiculo(hilux).
veiculo(strada).
veiculo(accelo).
veiculo(dolphin).
veiculo(seal).
veiculo(corolla_cross_hybrid).
veiculo(mustang).

% Categoria: hatch, sedan, suv, picape, caminhao, cupe
categoria(onix, hatch).
categoria(mobi, hatch).
categoria(corolla, sedan).
categoria(compass, suv).
categoria(hilux, picape).
categoria(strada, picape).
categoria(accelo, caminhao).
categoria(dolphin, hatch).
categoria(seal, sedan).
categoria(corolla_cross_hybrid, suv).
categoria(mustang, cupe).

% Combustível: flex, gasolina, diesel, eletrico, hibrido
combustivel(onix, flex).
combustivel(mobi, flex).
combustivel(corolla, flex).
combustivel(compass, flex).
combustivel(hilux, diesel).
combustivel(strada, flex).
combustivel(accelo, diesel).
combustivel(dolphin, eletrico).
combustivel(seal, eletrico).
combustivel(corolla_cross_hybrid, hibrido).
combustivel(mustang, gasolina).

% Finalidade: passeio, familiar, trabalho, carga, esportivo
finalidade(onix, passeio).
finalidade(mobi, passeio).
finalidade(corolla, passeio).
finalidade(compass, familiar).
finalidade(hilux, trabalho).
finalidade(strada, trabalho).
finalidade(accelo, carga).
finalidade(dolphin, passeio).
finalidade(seal, passeio).
finalidade(corolla_cross_hybrid, familiar).
finalidade(mustang, esportivo).

% Número de portas
portas(onix, 4).
portas(mobi, 4).
portas(corolla, 4).
portas(compass, 4).
portas(hilux, 4).
portas(strada, 2).
portas(accelo, 2).
portas(dolphin, 4).
portas(seal, 4).
portas(corolla_cross_hybrid, 4).
portas(mustang, 2).

% Consumo médio em km/l (nos elétricos, km/l equivalente)
consumo(onix, 14).
consumo(mobi, 15).
consumo(corolla, 12).
consumo(compass, 9).
consumo(hilux, 9).
consumo(strada, 11).
consumo(accelo, 6).
consumo(dolphin, 20).
consumo(seal, 18).
consumo(corolla_cross_hybrid, 16).
consumo(mustang, 7).

% Potência do motor em cv
potencia(onix, 116).
potencia(mobi, 75).
potencia(corolla, 177).
potencia(compass, 185).
potencia(hilux, 204).
potencia(strada, 99).
potencia(accelo, 170).
potencia(dolphin, 95).
potencia(seal, 313).
potencia(corolla_cross_hybrid, 122).
potencia(mustang, 480).

% 2. REGRAS LÓGICAS

% Regra 1: é econômico se faz pelo menos 13 km/l.
economico(V) :-
    consumo(V, Km),
    Km >= 13.

% Regra 2: é ecológico se é elétrico OU híbrido.
ecologico(V) :-
    combustivel(V, C),
    ( C = eletrico ; C = hibrido ).

% Regra 3: é familiar se é SUV OU sedan E tem 4 portas ou mais.
familiar(V) :-
    categoria(V, Cat),
    ( Cat = suv ; Cat = sedan ),
    portas(V, P),
    P >= 4.

% Regra 4: é de carga se a finalidade é trabalho OU carga.
de_carga(V) :-
    finalidade(V, F),
    ( F = trabalho ; F = carga ).

% Regra 5: é esportivo se tem pelo menos 300 cv.
esportivo(V) :-
    potencia(V, Cv),
    Cv >= 300.

% 3. PREDICADOS

% aplica(Regra, V): liga o nome de cada regra ao seu predicado.
aplica(economico, V)  :- economico(V).
aplica(ecologico, V)  :- ecologico(V).
aplica(familiar, V)   :- familiar(V).
aplica(de_carga, V)   :- de_carga(V).
aplica(esportivo, V)  :- esportivo(V).

% listar(Regra): mostra todos os veículos que satisfazem a regra.
% Exemplo: ?- listar(economico).
listar(Regra) :-
    findall(V, aplica(Regra, V), Lista),
    format("~w: ~w~n", [Regra, Lista]).

% classificar(V): mostra todas as regras que o veículo satisfaz.
% Exemplo: ?- classificar(mustang).
classificar(V) :-
    veiculo(V),
    findall(R, aplica(R, V), Regras),
    format("~w: ~w~n", [V, Regras]).

% 4. EXEMPLOS DE CONSULTAS  (execute ?- demo.)
demo :-
    writeln("1) O Onix é econômico?"),
    ( economico(onix) -> writeln("Sim") ; writeln("Não") ), nl,

    writeln("2) Quais veículos são ecológicos?"),
    listar(ecologico), nl,

    writeln("3) Quais veículos são familiares?"),
    listar(familiar), nl,

    writeln("4) Quais veículos são de carga?"),
    listar(de_carga), nl,

    writeln("5) Como o Mustang é classificado?"),
    classificar(mustang).
