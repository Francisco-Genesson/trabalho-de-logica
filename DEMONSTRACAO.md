# Roteiro de demonstração (até 5 minutos)

## 1. Apresente o problema (30 s)

O sistema representa características de veículos em uma base de fatos e usa regras para responder perguntas como “quais servem para cidade?” ou “quais são econômicos?”.

## 2. Mostre a base de conhecimento (45 s)

Abra `veiculos.pl` e mostre um veículo, por exemplo:

```prolog
categoria(onix, hatch).
combustivel(onix, flex).
finalidade(onix, passeio).
consumo(onix, 14).
```

Explique que cada linha é um fato e que os outros atributos seguem o mesmo formato.

## 3. Explique uma regra (45 s)

Mostre `economico/1`: a regra consulta `consumo/2` e verifica se o valor é pelo menos 13. Prolog busca os fatos que satisfazem essas condições.

## 4. Faça consultas ao vivo (2 min)

No terminal, na pasta do projeto, execute:

```text
chcp 65001
swipl -q -s veiculos.pl
```

No prompt `?-`, demonstre:

```prolog
economico(onix).
findall(V, ecologico(V), L).
listar(familia).
recomendar_combinado(cidade, economia, V).
classificar(mustang).
```

Explique que `findall/3` junta as respostas em uma lista e que `classificar/1` imprime a ficha e os rótulos deduzidos.

Para sair do SWI-Prolog, use `halt.`.

## 5. Feche com limites e extensão (1 min)

Existem 16 veículos, 10 regras de classificação/comparação e duas regras de recomendação; os perfis são definidos por cláusulas de `recomendar/2`. A base é didática: não define ano-modelo e os dados de consumo são equivalências simplificadas, especialmente para elétricos. Para uso como ficha técnica, seria necessário escolher versões/anos e documentar fontes. Um novo veículo pode ser incluído adicionando seus fatos à base.

## Demonstração completa

Para executar os nove exemplos preparados no código de uma vez:

```text
swipl -q -s veiculos.pl -g demo -t halt
```

O resultado esperado está registrado em `saida_demo.txt`.
