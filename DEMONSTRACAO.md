# Roteiro de demonstração

## 1. Apresente o problema

O projeto representa um catálogo de veículos e responde perguntas por meio de regras lógicas. Por exemplo: quais veículos são econômicos, ecológicos, familiares, de carga ou esportivos?

## 2. Mostre os fatos

No arquivo `veiculos.pl`, mostre alguns fatos do Onix, como `categoria(onix, hatch).`, `combustivel(onix, flex).` e `consumo(onix, 14).`. Explique que cada fato registra uma informação da base de conhecimento.

## 3. Explique as regras

Mostre `economico(V)`: a regra procura o consumo do veículo e verifica se é igual ou superior a 13 km/l. As demais regras consultam combustível, categoria, finalidade ou potência.

## 4. Demonstre as consultas

Na pasta do projeto, abra o SWI-Prolog:

```text
swipl -q -s veiculos.pl
```

No prompt `?-`, execute:

```prolog
economico(onix).
listar(ecologico).
listar(familiar).
listar(de_carga).
classificar(mustang).
```

Para executar todas as demonstrações em sequência, use `demo.`. O comando `listar/1` usa `findall/3` para reunir as respostas em uma lista.

## 5. Conclusão

O sistema contém fatos sobre 11 veículos e cinco regras de classificação. Um veículo pode receber mais de uma classificação. Para incluir outro veículo, adicione-o à lista e informe seus atributos; as regras existentes poderão classificá-lo automaticamente.

Encerre o SWI-Prolog com `halt.`.
