# Sistema de classificação de veículos

## Universidade Federal do Vale do São Francisco

| Informação | Dados |
|---|---|
| **Integrantes** | Francisco Genesson Ribeiro Gomes<br>Rian Lucas do Nascimento Silva |
| **Professor** | Allanyo Antonio Silva Santos |
| **Disciplina** | Lógica para Ciência da Computação |
| **Projeto** | Sistema de classificação de veículos em Prolog |

## Tema e objetivo

Uma pessoa precisa escolher um veículo adequado ao seu perfil e comparar opções por economia, sustentabilidade, uso familiar, carga e potência. O sistema mantém uma base de conhecimento sobre 11 veículos e usa fatos de categoria, combustível, finalidade, número de portas, consumo e potência para classificá-los. As consultas permitem listar veículos que atendem a cada critério e classificar um veículo específico.

Os valores são didáticos e servem para demonstrar fatos e regras. Não representam necessariamente fichas técnicas oficiais de versões e anos específicos.

## Arquivos

- `veiculos.pl`: código-fonte, base de conhecimento, regras e consultas de demonstração.
- `Apresentacao.pptx`: apresentação para entrega e demonstração.
- `saida_demo.txt`: resultados da consulta `demo`.

## Como executar

Instale o [SWI-Prolog](https://www.swi-prolog.org/Download.html), abra o terminal nesta pasta e execute:

```text
swipl -q -s veiculos.pl
```

No prompt do Prolog, rode as demonstrações com `demo.` ou faça uma consulta individual. Para encerrar, use `halt.`.

## Base de conhecimento

Cada veículo é representado por fatos no formato `atributo(veiculo, valor)`. Por exemplo:

```prolog
veiculo(onix).
categoria(onix, hatch).
combustivel(onix, flex).
finalidade(onix, passeio).
portas(onix, 4).
consumo(onix, 14).
potencia(onix, 116).
```

A base contém 11 veículos: Onix, Mobi, Corolla, Compass, Hilux, Strada, Accelo, Dolphin, Seal, Corolla Cross Hybrid e Mustang.

## Regras

| Predicado | Critério |
|---|---|
| `economico(V)` | consumo de pelo menos 13 km/l |
| `ecologico(V)` | combustível elétrico ou híbrido |
| `familiar(V)` | SUV ou sedan com pelo menos 4 portas |
| `de_carga(V)` | finalidade trabalho ou carga |
| `esportivo(V)` | potência de pelo menos 300 cv |

O predicado `aplica(Regra, V)` conecta o nome de cada regra ao seu critério. `listar(Regra)` reúne os veículos que satisfazem a regra; `classificar(V)` reúne as classificações de um veículo.

## Consultas e resultados

Os exemplos a seguir podem ser digitados no prompt `?-` do SWI-Prolog.

**1. O Onix é econômico?**

```prolog
?- economico(onix).
true.
```

**2. Quais veículos são ecológicos?**

```prolog
?- listar(ecologico).
ecologico: [dolphin,seal,corolla_cross_hybrid]
```

**3. Quais veículos são familiares?**

```prolog
?- listar(familiar).
familiar: [corolla,compass,seal,corolla_cross_hybrid]
```

**4. Quais veículos são de carga?**

```prolog
?- listar(de_carga).
de_carga: [hilux,strada,accelo]
```

**5. Como o Mustang é classificado?**

```prolog
?- classificar(mustang).
mustang: [esportivo]
```

Para executar os cinco exemplos em sequência, use `demo.`.
