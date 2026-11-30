% Classificacao de veiculos em Prolog

% FATOS (atributo(veiculo, valor))

% veiculos cadastrados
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

% categoria: hatch, sedan, suv, picape, caminhao, cupe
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

% combustivel: flex, gasolina, diesel, eletrico, hibrido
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

% finalidade: passeio, familiar, trabalho, carga, esportivo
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

% numero de portas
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

% consumo em km/l (nos eletricos e o equivalente)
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

% potencia em cv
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


% 1) economico: faz pelo menos 13 km/l
economico(V) :-
    consumo(V, Km),
    Km >= 13.

% 2) ecologico: eletrico ou hibrido
ecologico(V) :-
    combustivel(V, C),
    ( C = eletrico ; C = hibrido ).

% 3) familiar: suv ou sedan e com 4 portas ou mais
familiar(V) :-
    categoria(V, Cat),
    ( Cat = suv ; Cat = sedan ),
    portas(V, P),
    P >= 4.

% 4) de carga: finalidade de trabalho ou carga
de_carga(V) :-
    finalidade(V, F),
    ( F = trabalho ; F = carga ).

% 5) esportivo: 300 cv ou mais
esportivo(V) :-
    potencia(V, Cv),
    Cv >= 300.

% CONSULTAS

% aplica liga o nome da regra a regra, pra poder usar nos predicados abaixo
aplica(economico, V)  :- economico(V).
aplica(ecologico, V)  :- ecologico(V).
aplica(familiar, V)   :- familiar(V).
aplica(de_carga, V)   :- de_carga(V).
aplica(esportivo, V)  :- esportivo(V).

% listar: mostra os veiculos que passam na regra, ex: listar(economico).
listar(Regra) :-
    findall(V, aplica(Regra, V), Lista),
    format("~w: ~w~n", [Regra, Lista]).

% classificar: mostra as regras que o veiculo cumpre, ex: classificar(mustang).
classificar(V) :-
    veiculo(V),
    findall(R, aplica(R, V), Regras),
    format("~w: ~w~n", [V, Regras]).

% EXEMPLOS (roda com ?- demo.)
demo :-
    writeln("1) O Onix e economico?"),
    ( economico(onix) -> writeln("Sim") ; writeln("Nao") ), nl,

    writeln("2) Quais veiculos sao ecologicos?"),
    listar(ecologico), nl,

    writeln("3) Quais veiculos sao familiares?"),
    listar(familiar), nl,

    writeln("4) Quais veiculos sao de carga?"),
    listar(de_carga), nl,

    writeln("5) Como o Mustang e classificado?"),
    classificar(mustang).
