# Apresentação: Sistema de classificação de veículos

## Slide 1 — Tema

**Sistema de classificação de veículos**  
Projeto avaliativo de Lógica para Ciências da Computação — Prolog.

## Slide 2 — Problema e objetivo

Uma pessoa quer consultar características de veículos e descobrir quais se encaixam em critérios de economia, sustentabilidade, uso familiar, carga ou desempenho esportivo. O sistema representa os dados como fatos e deriva classificações por regras.

## Slide 3 — Base de conhecimento

São representados 11 veículos. Os fatos descrevem categoria, combustível, finalidade, portas, consumo e potência.

```prolog
categoria(onix, hatch).
combustivel(onix, flex).
finalidade(onix, passeio).
consumo(onix, 14).
```

## Slide 4 — Regras lógicas

- `economico(V)`: consumo de pelo menos 13 km/l.
- `ecologico(V)`: combustível elétrico ou híbrido.
- `familiar(V)`: SUV ou sedan com pelo menos quatro portas.
- `de_carga(V)`: finalidade de trabalho ou carga.
- `esportivo(V)`: potência de pelo menos 300 cv.

## Slide 5 — Consultas e resultados

```prolog
?- economico(onix).
true.

?- listar(ecologico).
ecologico: [dolphin,seal,corolla_cross_hybrid]

?- listar(familiar).
familiar: [corolla,compass,seal,corolla_cross_hybrid]
```

## Slide 6 — Mais consultas e demonstração

```prolog
?- listar(de_carga).
de_carga: [hilux,strada,accelo]

?- classificar(mustang).
mustang: [esportivo]
```

Execute `demo.` no SWI-Prolog para apresentar os cinco exemplos em sequência. O predicado `listar/1` usa `findall/3` para coletar todas as respostas.

## Slide 7 — Conclusão

O projeto contém uma base de fatos, cinco regras lógicas e predicados de consulta. Ao adicionar um veículo e seus atributos, as regras existentes podem classificá-lo. Os números da base são exemplos didáticos, sem compromisso de reproduzir ficha técnica de um modelo/ano específico.
