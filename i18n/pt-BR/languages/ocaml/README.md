---
source: languages/ocaml/README.md
source_sha: 8afb0b6ba2ac6a5691e7238fb9f0018b75652d8e
---
# OCaml

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** funcional [1][3], com recursos de orientação a objetos [4] e
recursos imperativos [3]. O manual chama o OCaml de "a functional language" e
acrescenta que ele também é "equipped with full imperative features" [3]
(tradução livre: "uma linguagem funcional" e "equipada com recursos imperativos completos").

Veja também: [paradigmas](../../docs/paradigms.md#functional)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
demais linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | OCaml 5.5.2 (`ocamlopt`, fórmula do Homebrew compilada a partir do código-fonte) | ✅ |

## História

O Caml nasceu no Inria. A equipe Formel do Inria interessou-se pela linguagem ML em
1980–1981. O ML era a metalinguagem da versão de Edimburgo do assistente de
provas LCF, e Robin Milner projetou ambos [1]. Entre 1984 e 1987,
Pierre-Louis Curien, Ascánder Suárez e Guy Cousineau projetaram e
implementaram a primeira implementação completa do Caml, o Caml V3.1. Ele compilava
o Caml para bytecode da Categorical Abstract Machine. O Inria o distribuiu
gratuitamente a partir de 1987 [1]. O nome Caml era, originalmente, uma sigla
de Categorical Abstract Machine Language [1].

Em 1990 e 1991, Xavier Leroy projetou uma nova implementação, o Caml Light,
que usava um interpretador de bytecode escrito em C. Damien Doligez contribuiu
com o seu sistema de gerenciamento de memória [1]. Em 1995, Leroy lançou o Caml Special Light.
Ele acrescentou um compilador otimizador de código nativo e um sistema de módulos [1].

O trabalho de teoria de tipos de Didier Rémy e Jérôme Vouillon permitiu que os recursos
de orientação a objetos passassem a fazer parte do sistema de tipos. Isso levou ao lançamento do Objective Caml
em 1996 [1]. Jacques Garrigue acrescentou argumentos opcionais e variantes
polimórficas em 2000 [1]. O nome oficial da linguagem passou a ser OCaml em
2011 [1]. O desenvolvimento do OCaml continua na equipe Cambium do Inria [1].

O OCaml 5.0, lançado em 2022-12-16, introduziu um novo sistema de runtime com
suporte a paralelismo de memória compartilhada e a tratadores de efeitos (effect handlers) [1][8]. Este
repositório usa o OCaml 5.5.2, lançado em 2026-10-23 [9]. O Homebrew o empacota como a fórmula
`ocaml` [10].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1980–1981 | A equipe Formel do Inria interessa-se pelo ML | [1] |
| 1987 | O Caml V3.1 (projetado em 1984–1987) é distribuído gratuitamente | [1] |
| 1990–1991 | Xavier Leroy projeta o Caml Light | [1] |
| 1995 | O Caml Special Light acrescenta um compilador de código nativo e um sistema de módulos | [1] |
| 1996 | O Objective Caml é lançado | [1] |
| 2000 | Argumentos opcionais e variantes polimórficas (Jacques Garrigue) | [1] |
| 2011 | O nome oficial passa a ser OCaml | [1] |
| 2022-12-16 | OCaml 5.0.0: novo runtime, paralelismo de memória compartilhada, tratadores de efeitos | [1][8] |
| 2026-10-23 | OCaml 5.5.2, a versão usada aqui | [9] |

## Uso no mercado hoje

- Índice TIOBE, novembro de 2026: o OCaml está na posição 34, com taxa de 0,43% [11].
- Stack Overflow Developer Survey 2026: 1,2% de todos os respondentes (165 de
  14.099) citaram o OCaml entre as linguagens com as quais haviam feito desenvolvimento
  extensivo no último ano [12].

A página de história do OCaml.org afirma que o OCaml encontrou adoção na indústria em
ferramentas de análise estática, compiladores, sistemas financeiros e desenvolvimento web [1].

## Importância antes e agora

Quando o Objective Caml surgiu, em 1996, a página de história o descreve como a
primeira linguagem a combinar programação orientada a objetos com um sistema de tipos
polimórfico no estilo do ML e inferência de tipos [1]. A linguagem surgiu do trabalho da equipe Formel com o ML no Inria [1]. A
página de história descreve o OCaml como ganhando popularidade tanto em ambientes acadêmicos quanto
industriais [1], e seu desenvolvimento permanece com uma equipe do Inria [1].

Hoje o OCaml mantém esse sistema de tipos e, desde o OCaml 5.0, oferece suporte a
paralelismo de memória compartilhada [8]. Suas taxas atuais são os números da
seção anterior [11][12].

## Comparando as categorias

Apenas a categoria `cli` está implementada. O programa é uma frase (phrase) em um único
arquivo-fonte. O `ocamlopt` o compila para um executável nativo. O comando `ocaml`
é uma ferramenta diferente: o toplevel, um laço de leitura, avaliação e impressão (REPL) que também pode
executar um arquivo de script [6]. O `ocamlopt` produz código nativo que executa mais rápido
que o bytecode do `ocamlc`, ao custo de um tempo de compilação maior [5].

## Por que não há versão desktop

Não há versão desktop porque a distribuição do OCaml não tem toolkit
gráfico. O capítulo da biblioteca padrão lista módulos como `Array`, `List`
e `String`, e nenhum para janelas [7]. O capítulo do manual sobre bibliotecas removidas ou
movidas cita Graphics e LablTk, que não fazem mais parte da
distribuição [2]. Um programa desktop exige uma biblioteca adicional, que este
repositório não adiciona para o OCaml.

## Por que não há versão web

Não há versão web porque a distribuição do OCaml não tem servidor web nem biblioteca
HTTP. O capítulo da biblioteca padrão não lista nenhum módulo desse tipo [7], e os capítulos de bibliotecas do manual tratam de `Unix`, `Str`, `runtime_events`, threads e ligação dinâmica, não de HTTP [2].
Um programa web exige um pacote adicional, que este repositório não adiciona para o
OCaml.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o OCaml vêm do manual do OCaml [13] (versão
5.5, edição em texto simples), da história do OCaml.org [14] e da página
inicial do OCaml.org [15]. A
[página de comparação](../../docs/expressiveness.md) coloca esta linguagem ao
lado das outras.

**Bom para:** ferramentas de análise estática, compiladores, sistemas financeiros e desenvolvimento web. O projeto diz: "The language has found significant adoption in industry for applications ranging from static analysis tools, compilers, financial systems, and web development." [14] Guia: [Engenharia de software, do simples ao complexo](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Back end web](../../docs/which-language.md#web-back-end).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "This led to the release of Objective Caml in 1996." [14] "In 2011, the official name of the language became OCaml." [14] Nenhum criador único do OCaml é nomeado nas páginas lidas; projetistas da família Caml: veja História [1]. Versão atual: "Latest release: 5.5.2" [15]. Licença: "The OCaml Core System is distributed under the terms of the GNU Lesser General Public License (LGPL) version 2.1" [16], com uma exceção de ligação (linking exception) declarada no mesmo arquivo. Padrão: nenhum declarado; a Parte II do manual "is the reference description of the language" [13]. |
| 2 | Nível de abstração | Nas palavras do projeto: "An industrial-strength functional programming language with an emphasis on expressiveness and safety" [15]. "Though all examples so far were written in purely applicative style, OCaml is also equipped with full imperative features." [13] O trabalho sobre coleções inteiras está na biblioteca padrão: "map f a applies function f to all the elements of a, and builds an array with the results returned by f" [13]. As páginas lidas não dizem se a linguagem separa expressões de instruções e não declaram leis algébricas. |
| 3 | Paradigmas, execução, tipagem | O manual diz "OCaml is a functional language" [13] e também nomeia recursos imperativos [13] e orientados a objetos [13]. "The bytecode compiler generates small, highly portable executables blazingly fast; the native code compiler produces highly-efficient machine code." [15] O toplevel "compiles them on the fly, executes them, and prints the outcome of evaluation." [13] Verificação: "OCaml's lightweight but highly expressive type system catches more bugs at compile time" [15]; as expressões "statically typed" e "strongly typed" não foram encontradas no manual. A inferência é usada em todo o manual [13], mas as páginas lidas não a classificam como local ou global. |
| 5 | Onde é usada e por quê | "The language has found significant adoption in industry for applications ranging from static analysis tools, compilers, financial systems, and web development." [14] Veja também Importância antes e agora. |
| 7 | Ecossistema | "Between Opam, a popular package manager; Utop, a powerful interactive REPL; and odoc, an easy-to-use documentation generator, OCaml programmers have access to a complete, modern developer experience." [15] Governança: "The OCaml Compiler team, responsible for the development and maintenance of the language, the standard library, and the compiler tools." [17] |
| 8 | Valor didático | Nossa leitura: módulos e assinaturas, não classes, ocultam uma representação no próprio exemplo do manual [13]. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | "The declaration of a variant type lists all possible forms for values of that type." [13] |
| E2 Extensão | Não declarado pelas fontes oficiais nas páginas lidas. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais nas páginas lidas. |
| E4 Ocultação de informação | A unidade é o módulo com uma assinatura. "Similarly, it makes the queue type abstract (by not providing its actual representation as a concrete type). This ensures that users of the Fifo module cannot violate data structure invariants that operations rely on" [13]. Também existem tipos privados [13]. Palavras-chave de visibilidade para módulos: não declarado pelas fontes oficiais; a assinatura é o filtro. |
| E5 Notação | "These symbols are parsed as prefix and infix operators inside expressions, but otherwise behave like normal identifiers." [13] As operações sobre arrays inteiros são funções de biblioteca [13]; nenhum operador de array elemento a elemento foi encontrado. |
| E6 Concorrência | "OCaml distinguishes between concurrency and parallelism and provides distinct mechanisms for expressing them." [13] "Domains are the units of parallelism in OCaml." [13] Estado nomeado e concorrência se combinam; o manual diz: "For mutable data structures such as reference cells, arrays and mutable record fields, programmers should avoid data races." [13] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre tipos do usuário: sim [13]. Genéricos: sim; "Functors let you create parameterized modules" [13], e funções polimórficas [13]. Tipos de valor: não declarado pelas fontes oficiais; `unboxed` é um atributo de otimização para tipos de um campo, não um tipo geral por valor [13]. |
| E7b Crescimento: regras de significado | Nenhum sistema de macros na própria linguagem é declarado. "Extension nodes are generic placeholders in the syntax tree." [13] Eles são expandidos por reescritores externos `-ppx` [13]. Os operadores de ligação (binding operators) permitem que um programa defina sintaxe no estilo `let*` [13]. |
| E8 Preço e válvulas de escape | A segurança é o padrão: "catches more bugs at compile time" [15]. Válvulas de escape: primitivas definidas pelo usuário escritas em C [13], e a opção de compilador `-unsafe`: "Programs compiled with -unsafe are therefore slightly faster, but unsafe: anything can happen if the program accesses an array or string outside of its bounds." [13] |

**Escala de evidência:** as células de texto de referência vêm do manual [13]
(versão 5.5), das páginas do OCaml.org [14] [15] [17] e do arquivo de licença
[16], lidos em 2026-11-30. Oito das 25 células de conceito são "não declarado
pelas fontes oficiais".

**Percepções**

1. O manual aponta para módulos, não classes, para a estrutura do dia a dia:
   "Object-oriented features are used much less frequently in OCaml than in
   those languages. OCaml has alternatives that are often more appropriate,
   such as modules and functors." [13]
2. Os manipuladores de efeitos (effect handlers) são um recurso da linguagem
   para o fluxo de controle: "Effect handlers
   are a generalization of exception handlers and enable non-local
   control-flow mechanisms such as resumable exceptions, lightweight threads,
   coroutines, generators and asynchronous I/O to be composably expressed."
   [13] Nossa leitura: o controle retomável é alcançável aqui sem uma palavra-chave
   async separada.
3. "Subtyping is never implicit." [13] "Be aware that subtyping and
   inheritance are not related." [13] Nossa leitura: quem vem de uma formação
   orientada a objetos não deve supor que subtipagem signifique herança aqui.

**Use quando / evite quando:** use para "An industrial-strength
functional programming language with an emphasis on expressiveness and
safety" [15]. O projeto não declara nenhuma frase de "evite quando". O limite
com fonte mais próximo trata da memória compartilhada: "While these models are difficult to program
against directly, the OCaml memory model provides recipes that retain the
simplicity of sequential reasoning." [13]

## Fontes
1. The history of OCaml. OCaml.org. <https://ocaml.org/history> (acessado em 2026-11-11)
2. The OCaml Manual, release 5.5, contents. Xavier Leroy, Damien Doligez, Alain Frisch, Jacques Garrigue, Didier Rémy, Jérôme Vouillon. Inria. <https://ocaml.org/manual/5.5/index.html> (acessado em 2026-11-11)
3. The core language, chapter 1 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/coreexamples.html> (acessado em 2026-11-11)
4. Objects in OCaml, chapter 3 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/objectexamples.html> (acessado em 2026-11-11)
5. Native-code compilation (ocamlopt), chapter 16 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/native.html> (acessado em 2026-11-11)
6. The toplevel system or REPL (`ocaml`), chapter 14 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/toplevel.html> (acessado em 2026-11-11)
7. The standard library, chapter 30 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/stdlib.html> (acessado em 2026-11-11)
8. OCaml 5.0.0 release notes. OCaml.org. <https://ocaml.org/releases/5.0.0> (acessado em 2026-11-11)
9. OCaml 5.5.2 release notes. OCaml.org. <https://ocaml.org/releases/5.5.2> (acessado em 2026-11-11)
10. Homebrew formula `ocaml` (version 5.5.2, license LGPL-2.1-only with the OCaml linking exception). Homebrew. <https://formulae.brew.sh/formula/ocaml> (acessado em 2026-11-11)
11. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-11)
12. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
13. The OCaml system: Documentation and user's manual, release 5.5 (plain-text edition). Xavier Leroy, Damien Doligez, Alain Frisch, Jacques Garrigue, Didier Rémy, Jérôme Vouillon. Inria. <https://ocaml.org/releases/5.5/ocaml-5.5-refman.txt> (acessado em 2026-11-30)
14. A History of OCaml. OCaml.org. <https://ocaml.org/history> (acessado em 2026-11-30)
15. Welcome to a World of OCaml (home page). OCaml.org. <https://ocaml.org/> (acessado em 2026-11-30)
16. LICENSE of the OCaml compiler repository. <https://raw.githubusercontent.com/ocaml/ocaml/trunk/LICENSE> (acessado em 2026-11-30)
17. Governance. OCaml.org. <https://ocaml.org/governance> (acessado em 2026-11-30)
