---
source: languages/zig/README.md
source_sha: 3a35d6facfc8937e778be1e98dc9a5a2d0ee5762
---
# Zig

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo [3]. Um programa Zig é uma sequência de instruções
em funções. A visão geral da linguagem diz que o fluxo de controle é gerenciado
"exclusively with language keywords and function calls" (tradução livre: "exclusivamente com palavras-chave da linguagem e chamadas de função") e que o
programador gerencia a memória explicitamente [3].

Veja também: [paradigmas](../../docs/paradigms.md#imperative)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
demais linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Zig 0.17.0 (`zig build-exe`, tarball oficial) | ✅ |

## História

Andrew Kelley apresentou o Zig em uma postagem de blog datada de 2016-02-08. A postagem
cita quatro objetivos: uma linguagem pragmática, ótima, segura e
legível, com a meta de ser "more pragmatic than C" [1]
(tradução livre: "mais pragmática que C"). O
lançamento mais antigo no índice de downloads de ziglang.org é o 0.1.1, datado de
2017-10-17 [2]. As versões 0.2.0 a 0.16.0 vieram entre 2018 e
2026 [2].

Em 2020-07-11, Kelley anunciou a Zig Software Foundation (ZSF), uma
corporação sem fins lucrativos 501(c)(3) [4]. Sua missão declarada é "to promote,
protect, and advance the Zig programming language" [5]
(tradução livre: "promover, proteger e fazer avançar a linguagem de programação Zig"). Seu conselho lista
Andrew Kelley como presidente [5].

O Zig 0.17.0 é datado de 2026-10-01 e é a versão que este repositório usa. A versão
0.17.1 é datada de 2026-11-02 [2]. A linguagem ainda não chegou à versão
1.0: todas as versões do índice são numeradas 0.x [2].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 2016-02-08 | Andrew Kelley publica "Introduction to the Zig Programming Language" | [1] |
| 2017-10-17 | Lançamento 0.1.1, o mais antigo do índice de downloads | [2] |
| 2018-03-15 | Lançamento 0.2.0 | [2] |
| 2020-07-11 | A Zig Software Foundation é anunciada | [4] |
| 2023-01-19 | Lançamento 0.10.1 | [2] |
| 2026-10-01 | Lançamento 0.17.0, a versão usada aqui | [2] |
| 2026-11-02 | Lançamento 0.17.1 | [2] |

## Uso no mercado hoje

- Stack Overflow Developer Survey 2026: 2,8% de todos os respondentes (398 de
  14.099) citaram o Zig entre as linguagens de programação, de script e de marcação
  com as quais realizaram trabalho extensivo de desenvolvimento no último ano [6].
- Índice TIOBE, novembro de 2026: o Zig não está entre os 50 primeiros. Ele aparece na
  lista "Next 50 Programming Languages" (posições 51 a 100), que não informa
  posição nem taxa individual [7].

## Importância antes e agora

Quando Kelley apresentou o Zig em 2016, ele o expôs como uma alternativa ao C,
com o objetivo de ser "more pragmatic than C" [1] (tradução livre: "mais pragmática que C"). A visão geral da linguagem ainda
descreve o Zig como um concorrente do C, e não como uma linguagem que depende dele [3].
Ela acrescenta que o Zig pode compilar código C (`zig build-exe hello.c -lc`) e
que sua biblioteca padrão "integrates with libc, but does not depend on it" [3]
(tradução livre: "integra-se com a libc, mas não depende dela").

Hoje o Zig tem uma fundação sem fins lucrativos por trás [4][5] e um histórico
constante de lançamentos [2]. Seus números na seção de mercado são pequenos em comparação
com os das linguagens consolidadas há muito tempo [6][7].

## Comparando as categorias

Apenas a categoria `cli` está implementada. O programa é um arquivo de código-fonte.
O `zig build-exe` o compila em um executável nativo. No Zig 0.17.0, `main`
recebe um argumento, `init`, que carrega o valor `Io` que o programa usa para
escrever [8][9]. Isso difere do C, em que `printf` não precisa desse argumento. Veja
[C](../c/README.md).

## Por que não há versão desktop

A única categoria verificada para o Zig foi a `cli`. A linguagem e sua biblioteca
padrão não foram examinadas quanto a bibliotecas gráficas ou web, portanto nenhuma afirmação é feita
a respeito delas. Uma versão desktop ou web exige uma decisão sobre uma biblioteca
de terceiros, que este repositório não tomou para o Zig.

## Por que não há versão web

Veja a seção anterior: aplica-se o mesmo motivo. Apenas a `cli` foi verificada.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o Zig vêm da referência da linguagem para a
versão 0.17.0 [8] e da visão geral da linguagem [3]. A
[página de comparação](../../docs/expressiveness.md) coloca esta linguagem ao
lado das outras.

**Bom para:** aplicações desktop, servidores de baixa latência, bancos de dados, kernels de sistemas operacionais, dispositivos embarcados e software de tempo real. A visão geral da linguagem diz: "A library written in Zig is eligible to be used anywhere:" seguido dessa lista [3]. Guia: [Aplicativos mobile e desktop](../../docs/which-language.md#mobile-and-desktop-apps), [Sistemas e embarcados](../../docs/which-language.md#systems-and-embedded).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Apresentado por Andrew Kelley em 2016 [1]. Versão atual: a referência lista 0.17.0, 0.17.1 e master [8]; este repositório usa a 0.17.0. Licença e padrão: não declarado pelas fontes oficiais nas páginas lidas. |
| 2 | Nível de abstração | Nas palavras da referência: "The Zig language performs no memory management on behalf of the programmer." [8] Uma variável é "a unit of Memory storage" [8]. Os vetores aplicam os operadores comuns elemento a elemento [8]. A referência não declara uma separação entre expressões e instruções e não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | O projeto não declara uma lista de paradigmas. Compilado com `zig build-exe` [8]. Os tipos são verificados em tempo de compilação ("Compile errors are better than runtime crashes.") e algum comportamento ilegal é verificado em tempo de execução por verificações de segurança inseridas [8]. A referência não usa a palavra "forte". Os tipos são inferidos a partir do contexto em lugares específicos, como as localizações de resultado [8]. |
| 5 | Onde é usada e por quê | A referência diz que o Zig "works seamlessly in so many environments, including real-time software, operating system kernels, embedded devices, and low latency servers" [8]. |
| 7 | Ecossistema | "The Zig Build System provides a cross-platform, dependency-free way to declare the logic required to build a project." [8] Páginas do gerenciador de pacotes e da comunidade: não lidas para este perfil. |
| 8 | Valor didático | O estudante vê a alocação como um argumento: "Zig programmers must always be able to answer the question: Where are the bytes?" [8] O mesmo mecanismo `comptime` cobre os genéricos e o que outras linguagens fazem com macros [8]. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais nas páginas lidas. |
| E2 Extensão | Verificado estaticamente: sim, "it must exhaustively list all the possible values. Failure to do so is a compile error" [8]. |
| E3 Modelagem de domínio | As uniões marcadas (tagged unions) carregam um valor por caso [8]. A referência diz também "there are no private fields" [8]; assim, o compilador não consegue ocultar uma representação. |
| E4 Ocultação de informação | "A namespace in Zig is created by struct, enum, union, and opaque." [8] As declarações são públicas com `pub` e privadas caso contrário; os campos não podem ser privados. A referência associa `opaque` à interoperabilidade com C [8]. |
| E5 Notação | Os vetores aceitam "the same builtin operators as their underlying base types" [8]; os arranjos têm concatenação com `++` [8]; os operadores não podem ser definidos pelo usuário. |
| E6 Concorrência | A referência descreve variáveis locais à thread, um modo de build de thread única e funções embutidas atômicas [8]. As funções assíncronas são marcadas como regredidas: "The current plan is to reintroduce them as a lower level primitive that powers I/O implementations." [8] A criação de threads pertence à biblioteca padrão, cujas páginas não foram lidas. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: não ("There is no operator overloading.") [8]. Genéricos: sim ("Compile-time parameters is how Zig implements generics.") [8]. Tipos de valor: sim [8]. |
| E7b Crescimento: regras de significado | O `comptime` executa código comum em tempo de compilação "without introducing another language on top of Zig, such as a macro language or a preprocessor language" [8]. Não há macros [3]. |
| E8 Preço e válvulas de escape | "If Unchecked Illegal Behavior is invoked at runtime, anything can happen" [8]. Válvulas de escape: `@setRuntimeSafety` e modos de build por escopo [8], e a ABI de C [8]. A visão geral diz que os quatro modos de build "can all be mixed and matched all the way down to scope granularity" [3]. |

**Escala de evidência:** as células de texto de referência vêm de [8] e [3].

**Percepções**

1. "There is no operator overloading. When you see an operator in Zig, you
   know that it is doing something from this table, and nothing else." [8]
2. Um caso esquecido é, por padrão, um erro de compilação no Zig [8], mas a
   mesma referência diz que não há campos privados; assim, as verificações
   alcançam casos e valores carregados, e não a ocultação de uma
   representação.
3. Partes da referência 0.17.0 estão inacabadas: a seção de atômicos contém
   "TODO: @atomic rmw" e o assíncrono é descrito como regredido [8]. Um
   estudante não consegue aprender concorrência apenas pela referência.

**Use quando / evite quando:** use quando o objetivo declarado na própria
referência combinar: "maintaining robust, optimal, and reusable software" [8],
ou quando precisar ver de onde vem cada alocação. Evite quando precisar de uma
linguagem estável: a referência lista apenas a versão 0.17.x e a linguagem não
tem versão 1.0 (veja História). O projeto não declara nenhuma regra de "evitar";
esta é nossa leitura dos números de versão e das seções inacabadas acima.

## Fontes
1. Introduction to the Zig Programming Language. Andrew Kelley. <https://andrewkelley.me/post/intro-to-zig.html> (acessado em 2026-11-12)
2. Zig download index (JSON): releases, dates, tarballs and SHA-256 digests. Zig Software Foundation. <https://ziglang.org/download/index.json> (acessado em 2026-11-20)
3. Zig language overview. Zig Software Foundation. <https://ziglang.org/learn/overview/> (acessado em 2026-11-12 e 2026-12-01)
4. Announcing the Zig Software Foundation. Andrew Kelley, 2020-07-11. Zig Software Foundation. <https://ziglang.org/news/announcing-zig-software-foundation/> (acessado em 2026-11-12)
5. Zig Software Foundation. Zig Software Foundation. <https://ziglang.org/zsf/> (acessado em 2026-11-12)
6. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
7. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-12)
8. Zig Language Reference 0.17.0, Hello World. Zig Software Foundation. <https://ziglang.org/documentation/0.17.0/> (acessado em 2026-11-12)
9. Zig standard library 0.17.0, `std.process.Init`. Zig Software Foundation. <https://ziglang.org/documentation/0.17.0/std/> (acessado em 2026-11-12)
