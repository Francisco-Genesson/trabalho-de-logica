:- encoding(utf8).
% =============================================================================
% SISTEMA DE CLASSIFICAÇÃO DE VEÍCULOS EM PROLOG
% Disciplina: Lógica para Ciências da Computação
%
% Objetivo: representar um catálogo de veículos como fatos e usar regras
% lógicas para classificá-los (econômico, familiar, ecológico, etc.) e
% recomendá-los de acordo com o perfil de uso do interessado.
%
% Como usar (no terminal):
%     swipl veiculos.pl
%     ?- demo.            % roda todos os exemplos de consulta
%     ?- classificar(onix).
% =============================================================================

% =============================================================================
% 1. BASE DE CONHECIMENTO (FATOS)
% =============================================================================
% Cada veículo é um átomo (identificador) e possui fatos que descrevem seus
% atributos. Formato: atributo(Veiculo, Valor).
%
% Atributos:
%   categoria/2   -> hatch, sedan, suv, picape, furgao, van, caminhao, cupe
%   combustivel/2 -> flex, gasolina, diesel, eletrico, hibrido
%   finalidade/2  -> passeio, familiar, trabalho, carga, passageiros,
%                    esportivo, aventura
%   portas/2      -> número de portas
%   lugares/2     -> capacidade de ocupantes
%   potencia/2    -> potência do motor em cv
%   consumo/2     -> consumo médio em km/l (nos elétricos, km/l equivalente)
%   carga/2       -> capacidade de carga em kg

% ---- Lista de veículos cadastrados ------------------------------------------
veiculo(onix).
veiculo(mobi).
veiculo(corolla).
veiculo(civic).
veiculo(compass).
veiculo(tracker).
veiculo(hilux).
veiculo(strada).
veiculo(fiorino).
veiculo(accelo).
veiculo(sprinter).
veiculo(dolphin).
veiculo(seal).
veiculo(corolla_cross_hybrid).
veiculo(mustang).
veiculo(wrangler).

% ---- Categoria --------------------------------------------------------------
categoria(onix, hatch).
categoria(mobi, hatch).
categoria(corolla, sedan).
categoria(civic, sedan).
categoria(compass, suv).
categoria(tracker, suv).
categoria(hilux, picape).
categoria(strada, picape).
categoria(fiorino, furgao).
categoria(accelo, caminhao).
categoria(sprinter, van).
categoria(dolphin, hatch).
categoria(seal, sedan).
categoria(corolla_cross_hybrid, suv).
categoria(mustang, cupe).
categoria(wrangler, suv).

% ---- Combustível ------------------------------------------------------------
combustivel(onix, flex).
combustivel(mobi, flex).
combustivel(corolla, flex).
combustivel(civic, gasolina).
combustivel(compass, flex).
combustivel(tracker, flex).
combustivel(hilux, diesel).
combustivel(strada, flex).
combustivel(fiorino, flex).
combustivel(accelo, diesel).
combustivel(sprinter, diesel).
combustivel(dolphin, eletrico).
combustivel(seal, eletrico).
combustivel(corolla_cross_hybrid, hibrido).
combustivel(mustang, gasolina).
combustivel(wrangler, gasolina).

% ---- Finalidade principal ---------------------------------------------------
finalidade(onix, passeio).
finalidade(mobi, passeio).
finalidade(corolla, passeio).
finalidade(civic, passeio).
finalidade(compass, familiar).
finalidade(tracker, familiar).
finalidade(hilux, trabalho).
finalidade(strada, trabalho).
finalidade(fiorino, carga).
finalidade(accelo, carga).
finalidade(sprinter, passageiros).
finalidade(dolphin, passeio).
finalidade(seal, passeio).
finalidade(corolla_cross_hybrid, familiar).
finalidade(mustang, esportivo).
finalidade(wrangler, aventura).

% ---- Número de portas -------------------------------------------------------
portas(onix, 4).
portas(mobi, 4).
portas(corolla, 4).
portas(civic, 4).
portas(compass, 5).
portas(tracker, 5).
portas(hilux, 4).
portas(strada, 2).
portas(fiorino, 2).
portas(accelo, 2).
portas(sprinter, 4).
portas(dolphin, 4).
portas(seal, 4).
portas(corolla_cross_hybrid, 5).
portas(mustang, 2).
portas(wrangler, 4).

% ---- Lugares ----------------------------------------------------------------
lugares(onix, 5).
lugares(mobi, 5).
lugares(corolla, 5).
lugares(civic, 5).
lugares(compass, 5).
lugares(tracker, 5).
lugares(hilux, 5).
lugares(strada, 2).
lugares(fiorino, 2).
lugares(accelo, 3).
lugares(sprinter, 15).
lugares(dolphin, 5).
lugares(seal, 5).
lugares(corolla_cross_hybrid, 5).
lugares(mustang, 4).
lugares(wrangler, 5).

% ---- Potência (cv) ----------------------------------------------------------
potencia(onix, 116).
potencia(mobi, 75).
potencia(corolla, 177).
potencia(civic, 173).
potencia(compass, 185).
potencia(tracker, 133).
potencia(hilux, 204).
potencia(strada, 99).
potencia(fiorino, 88).
potencia(accelo, 170).
potencia(sprinter, 150).
potencia(dolphin, 95).
potencia(seal, 313).
potencia(corolla_cross_hybrid, 122).
potencia(mustang, 480).
potencia(wrangler, 270).

% ---- Consumo (km/l) ---------------------------------------------------------
consumo(onix, 14).
consumo(mobi, 15).
consumo(corolla, 12).
consumo(civic, 11).
consumo(compass, 9).
consumo(tracker, 11).
consumo(hilux, 9).
consumo(strada, 11).
consumo(fiorino, 10).
consumo(accelo, 6).
consumo(sprinter, 9).
consumo(dolphin, 20).
consumo(seal, 18).
consumo(corolla_cross_hybrid, 16).
consumo(mustang, 7).
consumo(wrangler, 8).

% ---- Capacidade de carga (kg) -----------------------------------------------
carga(onix, 300).
carga(mobi, 280).
carga(corolla, 400).
carga(civic, 400).
carga(compass, 450).
carga(tracker, 420).
carga(hilux, 1000).
carga(strada, 650).
carga(fiorino, 650).
carga(accelo, 6000).
carga(sprinter, 1200).
carga(dolphin, 300).
carga(seal, 350).
carga(corolla_cross_hybrid, 430).
carga(mustang, 150).
carga(wrangler, 500).

% =============================================================================
% 2. REGRAS LÓGICAS (CLASSIFICAÇÕES)
% =============================================================================

% Regra 1: veículo econômico
% Faz pelo menos 13 km/l no consumo médio.
economico(V) :-
    consumo(V, Km),
    Km >= 13.

% Regra 2: veículo ecológico
% Usa motor elétrico ou híbrido (menor emissão de poluentes).
ecologico(V) :-
    combustivel(V, C),
    ( C = eletrico ; C = hibrido ).

% Regra 3: veículo familiar
% Categoria SUV ou sedan, com 4 portas ou mais e espaço para 5 ocupantes.
familiar(V) :-
    categoria(V, Cat),
    ( Cat = suv ; Cat = sedan ),
    portas(V, P), P >= 4,
    lugares(V, L), L >= 5.

% Regra 4: veículo de carga
% Finalidade de trabalho ou carga e capacidade mínima de 500 kg.
veiculo_de_carga(V) :-
    finalidade(V, F),
    ( F = trabalho ; F = carga ),
    carga(V, Kg),
    Kg >= 500.

% Regra 5: veículo esportivo
% Potência de pelo menos 300 cv.
esportivo(V) :-
    potencia(V, Cv),
    Cv >= 300.

% Regra 6: veículo indicado para cidade
% Hatch de passeio, com bom consumo e espaço para pelo menos 4 pessoas.
indicado_para_cidade(V) :-
    categoria(V, hatch),
    finalidade(V, passeio),
    lugares(V, L), L >= 4,
    consumo(V, Km), Km >= 12.

% Regra 7: veículo com capacidade off-road
% SUV ou picape com potência de pelo menos 200 cv.
bom_off_road(V) :-
    ( categoria(V, suv) ; categoria(V, picape) ),
    potencia(V, Cv),
    Cv >= 200.

% Regra 8: classe do veículo (relação entre categoria e classe)
% Cada categoria pertence a uma classe: pesado, utilitario ou passeio.
classe(V, pesado) :-
    categoria(V, caminhao).
classe(V, utilitario) :-
    categoria(V, Cat),
    member(Cat, [picape, furgao, van]).
classe(V, passeio) :-
    categoria(V, Cat),
    member(Cat, [hatch, sedan, suv, cupe]).

% Regra 9: veículos comparáveis
% Dois veículos distintos da mesma categoria.
mesma_categoria(V1, V2) :-
    categoria(V1, Cat),
    categoria(V2, Cat),
    V1 \= V2.

% Regra 10: custo de combustível comparado (V1 consome menos que V2)
mais_economico_que(V1, V2) :-
    consumo(V1, K1),
    consumo(V2, K2),
    K1 > K2.

% =============================================================================
% 3. RECOMENDAÇÃO POR PERFIL
% =============================================================================
% recomendar(Perfil, Veiculo): liga um perfil de uso às regras acima.
recomendar(cidade,      V) :- indicado_para_cidade(V).
recomendar(familia,     V) :- familiar(V).
recomendar(trabalho,    V) :- veiculo_de_carga(V).
recomendar(sustentavel, V) :- ecologico(V).
recomendar(aventura,    V) :- bom_off_road(V).
recomendar(velocidade,  V) :- esportivo(V).
recomendar(economia,    V) :- economico(V).

% Recomendação combinada: atende a dois perfis ao mesmo tempo.
recomendar_combinado(Perfil1, Perfil2, V) :-
    recomendar(Perfil1, V),
    recomendar(Perfil2, V).

% =============================================================================
% 4. PREDICADOS DE CONSULTA
% =============================================================================

% rotulo(V, R): R é um rótulo (classificação) verdadeiro para o veículo V.
rotulo(V, economico)           :- economico(V).
rotulo(V, ecologico)           :- ecologico(V).
rotulo(V, familiar)            :- familiar(V).
rotulo(V, de_carga)            :- veiculo_de_carga(V).
rotulo(V, esportivo)           :- esportivo(V).
rotulo(V, indicado_para_cidade):- indicado_para_cidade(V).
rotulo(V, bom_off_road)        :- bom_off_road(V).

% ficha(V): mostra os dados cadastrados do veículo.
ficha(V) :-
    veiculo(V),
    categoria(V, Cat), combustivel(V, Comb), finalidade(V, Fin),
    portas(V, P), lugares(V, L), potencia(V, Cv), consumo(V, Km), carga(V, Kg),
    format("Veículo: ~w~n", [V]),
    format("  Categoria: ~w | Combustível: ~w | Finalidade: ~w~n", [Cat, Comb, Fin]),
    format("  Portas: ~w | Lugares: ~w | Potência: ~w cv~n", [P, L, Cv]),
    format("  Consumo: ~w km/l | Carga: ~w kg~n", [Km, Kg]).

% classificar(V): mostra a ficha e todas as classificações do veículo.
classificar(V) :-
    ficha(V),
    classe(V, Classe),
    findall(R, rotulo(V, R), Rotulos),
    format("  Classe: ~w~n", [Classe]),
    ( Rotulos = []
    -> format("  Classificações: nenhuma~n")
    ;  format("  Classificações: ~w~n", [Rotulos]) ).

% listar(Perfil): lista todos os veículos recomendados para um perfil.
listar(Perfil) :-
    findall(V, recomendar(Perfil, V), Lista),
    format("Perfil ~w: ~w~n", [Perfil, Lista]).

% =============================================================================
% 5. EXEMPLOS DE CONSULTAS (execute ?- demo.)
% =============================================================================
demo :-
    writeln("=== Consulta 1: o Onix é econômico? ==="),
    ( economico(onix) -> writeln("Sim") ; writeln("Não") ), nl,

    writeln("=== Consulta 2: quais veículos são ecológicos? ==="),
    findall(V, ecologico(V), L2), writeln(L2), nl,

    writeln("=== Consulta 3: recomendação para o perfil família ==="),
    listar(familia), nl,

    writeln("=== Consulta 4: classificação completa do Mustang ==="),
    classificar(mustang), nl,

    writeln("=== Consulta 5: recomendação combinada (cidade + economia) ==="),
    findall(V, recomendar_combinado(cidade, economia, V), L5), writeln(L5), nl,

    writeln("=== Consulta 6: veículos de carga e perfil aventura ==="),
    listar(trabalho), listar(aventura), nl,

    writeln("=== Consulta 7: veículos da mesma categoria do Corolla ==="),
    findall(V, mesma_categoria(corolla, V), L7), writeln(L7), nl,

    writeln("=== Consulta 8: o Dolphin consome menos que o Onix? ==="),
    ( mais_economico_que(dolphin, onix) -> writeln("Sim") ; writeln("Não") ), nl,

    writeln("=== Consulta 9: quais veículos são da classe pesado? ==="),
    findall(V, classe(V, pesado), L9), writeln(L9).
