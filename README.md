# Sistema de Classificação de Veículos em Prolog

Projeto avaliativo da disciplina **Lógica para Ciências da Computação**.

## Descrição

O sistema representa um catálogo de 16 veículos (hatch, sedan, SUV, picape, furgão, van, caminhão e cupê) como **fatos** em Prolog e utiliza **regras lógicas** para classificá-los de acordo com categoria, combustível, finalidade, potência, consumo e capacidade de carga. Também recomenda veículos conforme o perfil de uso do interessado (cidade, família, trabalho, aventura, etc.).

> **Escopo dos dados:** os valores formam uma base didática para demonstrar fatos e regras. Como o projeto não fixa ano-modelo, versão ou fonte por veículo, potência, consumo e carga não devem ser apresentados como ficha técnica oficial. Para veículos elétricos, o valor de `consumo/2` é apenas uma equivalência didática; km/l equivalente não é diretamente comparável ao consumo em km/l de um veículo a combustão.

## Estrutura do repositório

| Arquivo | Conteúdo |
|---|---|
| `veiculos.pl` | Código-fonte completo e comentado |
| `Apresentacao.pptx` | Apresentação com tema, objetivo, regras e consultas |
| `DEMONSTRACAO.md` | Roteiro de apresentação e comandos para a demonstração |
| `saida_demo.txt` | Saída real da execução do predicado `demo` |
| `README.md` | Este arquivo |

## Como executar

1. Instale o [SWI-Prolog](https://www.swi-prolog.org/Download.html).
2. No terminal, dentro da pasta do projeto:

```
swipl -q -s veiculos.pl
```

3. Faça as consultas no prompt `?-`. Para rodar todos os exemplos de uma vez:

```
?- demo.
```

No Windows, se os acentos aparecerem incorretos no terminal, execute `chcp 65001` antes de iniciar o SWI-Prolog. Um roteiro curto de apresentação está em [DEMONSTRACAO.md](DEMONSTRACAO.md).

## Base de conhecimento

Cada veículo possui os fatos abaixo, no formato `atributo(veiculo, valor)`:

`categoria/2`, `combustivel/2`, `finalidade/2`, `portas/2`, `lugares/2`, `potencia/2` (cv), `consumo/2` (km/l; nos elétricos, km/l equivalente) e `carga/2` (kg).

Exemplo:

```prolog
categoria(onix, hatch).
combustivel(onix, flex).
consumo(onix, 14).
```

## Regras lógicas

| Regra | Critério |
|---|---|
| `economico(V)` | consumo de pelo menos 13 km/l |
| `ecologico(V)` | combustível elétrico ou híbrido |
| `familiar(V)` | SUV ou sedan, 4 portas ou mais, 5 lugares ou mais |
| `veiculo_de_carga(V)` | finalidade de trabalho ou carga e pelo menos 500 kg |
| `esportivo(V)` | potência de pelo menos 300 cv |
| `indicado_para_cidade(V)` | hatch de passeio, 4 lugares ou mais e pelo menos 12 km/l |
| `bom_off_road(V)` | SUV ou picape com pelo menos 200 cv |
| `classe(V, Classe)` | pesado, utilitário ou passeio, conforme a categoria |
| `mesma_categoria(V1, V2)` | dois veículos distintos da mesma categoria |
| `mais_economico_que(V1, V2)` | V1 tem consumo melhor que V2 |
| `recomendar(Perfil, V)` | liga um perfil de uso às regras acima |
| `recomendar_combinado(P1, P2, V)` | atende dois perfis ao mesmo tempo |

O material conta 12 regras no total: 10 regras de classificação/comparação e 2 regras de recomendação (`recomendar/2` e `recomendar_combinado/3`). Os sete perfis são casos definidos por cláusulas de `recomendar/2`.

## Predicados de consulta

- `ficha(V)`: mostra os dados cadastrados do veículo.
- `classificar(V)`: mostra a ficha, a classe e todas as classificações do veículo.
- `listar(Perfil)`: lista os veículos recomendados para um perfil.
- `demo`: executa os exemplos de consulta.

Perfis disponíveis: `cidade`, `familia`, `trabalho`, `sustentavel`, `aventura`, `velocidade`, `economia`.

## Exemplos de consultas e resultados

**1. O Onix é econômico?**
```
?- economico(onix).
true.
```

**2. Quais veículos são ecológicos?**
```
?- findall(V, ecologico(V), L).
L = [dolphin, seal, corolla_cross_hybrid].
```

**3. Quais veículos são recomendados para uma família?**
```
?- listar(familia).
Perfil familia: [corolla,civic,compass,tracker,seal,corolla_cross_hybrid,wrangler]
```

**4. Qual é a classificação completa do Mustang?**
```
?- classificar(mustang).
Veículo: mustang
  Categoria: cupe | Combustível: gasolina | Finalidade: esportivo
  Portas: 2 | Lugares: 4 | Potência: 480 cv
  Consumo: 7 km/l | Carga: 150 kg
  Classe: passeio
  Classificações: [esportivo]
```

**5. Quais veículos servem para cidade e também são econômicos?**
```
?- findall(V, recomendar_combinado(cidade, economia, V), L).
L = [onix, mobi, dolphin].
```

**6. Quais veículos são recomendados para trabalho e para aventura?**
```
?- listar(trabalho).
Perfil trabalho: [hilux,strada,fiorino,accelo]
?- listar(aventura).
Perfil aventura: [wrangler,hilux]
```

**7. Quais veículos são da mesma categoria do Corolla?**
```
?- findall(V, mesma_categoria(corolla, V), L).
L = [civic, seal].
```

**8. O Dolphin consome menos que o Onix?**
```
?- mais_economico_que(dolphin, onix).
true.
```

**9. Quais veículos são da classe pesado?**
```
?- findall(V, classe(V, pesado), L).
L = [accelo].
```

A saída completa da execução de `demo` está em `saida_demo.txt`.

## Como adicionar um novo veículo

1. Inclua `veiculo(novo).` na lista de veículos.
2. Adicione um fato para cada atributo (`categoria`, `combustivel`, `finalidade`, `portas`, `lugares`, `potencia`, `consumo`, `carga`).
3. As regras passam a classificá-lo automaticamente, sem alterar nenhuma delas.
