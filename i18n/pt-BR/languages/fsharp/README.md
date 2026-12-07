---
source: languages/fsharp/README.md
source_sha: b0522258a3676078363cc8578737d8793d872198
---
# F#

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** funcional, com recursos de orientação a objetos e imperativos
(multiparadigma). Don Syme, o projetista, cunhou o termo "functional-first"
para a forma como o F# é usado na prática: "functional prototyping followed by
elements of object programming (for software engineering and interop) and
imperative programming (for performance)" [1] (tradução livre: "prototipagem
funcional seguida de elementos de programação orientada a objetos (para
engenharia de software e interoperabilidade) e de programação imperativa (para
desempenho)"). A Microsoft descreve o F# como uma linguagem com funções de
primeira classe, correspondência de padrões (pattern matching) e "full support
for objects" [2] (tradução livre: "suporte completo a objetos").

Ver também: [paradigmas](../../docs/paradigms.md#functional)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
outras linguagens).

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | .NET 10 SDK (`dotnet`), F# 10 | ✅ |
| web | [web/](web/) | ASP.NET Core minimal API, .NET 10 SDK, F# 10 | ✅ |

## Histórico
Don Syme projetou o F# no Microsoft Research, em Cambridge, Reino Unido [1].
Syme descreve a gênese do F# em 2002, e a primeira versão, a 0.1, saiu em
2002-06-04 como um complemento do projeto ILX [1]. O site dessa versão
descrevia o F# como "an implementation of the core of the Caml programming
language for the .NET Framework, along with cross-language extensions" [1]
(tradução livre: "uma implementação do núcleo da linguagem de programação Caml
para o .NET Framework, junto com extensões entre linguagens"). O F# foi uma
das várias respostas de defensores da programação funcional fortemente tipada
à "object-oriented tidal wave" (tradução livre: "onda gigante da orientação a
objetos") de meados da década de 1990 [1].

Uma pré-versão do F# 1.0 foi declarada em 2005-01-05 [1]. A Microsoft levou o
F# para um produto entre 2007 e 2010. Em 2010-04-12, a primeira versão
oficialmente suportada, o Visual F# 2.0, foi lançada como parte do Visual
Studio 2010 [1]. O F# 3.0, com type providers, foi lançado em 2012-09-12 [1].
Em 2014, Syme, Tomas Petricek e Phil Trelford decidiram criar a F# Software
Foundation [1]. Syme descreve o F# hoje como uma linguagem de código aberto e
multiplataforma [1].

O F# roda no .NET e compila para a linguagem intermediária do runtime do .NET
[3]. A Common Language Infrastructure que o .NET implementa é padronizada como
ECMA-335, que também é a ISO/IEC 23271 [4]. A especificação da linguagem F# é
publicada pela F# Software Foundation. Sua última versão numerada é a 4.1, e
os recursos mais novos são documentados por meio de RFCs [5]. O F# 10, a
versão usada aqui, acompanha o .NET 10 e o Visual Studio 2026 [6]. O .NET 10 é
a versão atual de suporte de longo prazo (LTS); o .NET 11, lançado em
2026-11-10 com o F# 11, é uma versão de suporte de prazo padrão (STS) [9][10].

## Marcos
| Ano | Marco | Fonte |
|---|---|---|
| 2002 | Primeira versão, a 0.1 (2002-06-04) | [1] |
| 2005 | Pré-versão do F# 1.0 declarada (2005-01-05) | [1] |
| 2010 | Visual F# 2.0, a primeira versão oficialmente suportada, com o Visual Studio 2010 (2010-04-12) | [1] |
| 2012 | F# 3.0 com type providers (2012-09-12) | [1] |
| 2014 | A F# Software Foundation é criada | [1] |
| 2026 | F# 10 com o .NET SDK 10.0.404, usado por `cli/` | [6][9] |
| 2026 | F# 11 com o .NET 11 (2026-11-10) | [9][10] |

## Uso no mercado hoje
- Stack Overflow Developer Survey 2026: 1.2% de todos os respondentes (172 de
  14,099) aparecem como usuários do F# na pergunta sobre linguagens de
  programação, de script e de marcação [7].
- Índice TIOBE, novembro de 2026: o F# não está entre as 50 primeiras. Ele
  aparece na lista "The Next 50 Programming Languages", posições 51 a 100 [8].

## Importância antes e agora
O F# trouxe a programação funcional fortemente tipada para a plataforma .NET,
o que Syme descreve como uma resposta ao domínio das linguagens orientadas a
objetos em meados da década de 1990 [1]. Hoje a Microsoft o documenta como uma
linguagem para "succinct, robust and performant code" [2] (tradução livre:
"código conciso, robusto e de bom desempenho"). Os números de mercado acima
mostram uma linguagem usada por uma pequena parcela dos desenvolvedores [7][8].

## Comparação entre as categorias
O `cli` tem um arquivo de código-fonte, `hello.fs`, e um arquivo de projeto,
`hello.fsproj`. O .NET SDK os compila para `build/hello.dll`, e
`dotnet build/hello.dll` o executa. O `web` tem o mesmo formato
(`Program.fs`, `hello-web.fsproj`), mas usa o Web SDK, que adiciona o ASP.NET
Core; assim, o programa inicia um servidor web e responde a `GET /` com uma
linha de HTML. As outras linguagens .NET deste repositório são
[C#](../csharp/README.md) e [Visual Basic](../visual-basic/README.md).

## Por que não há versão desktop
Não há versão desktop porque este repositório cobre o F# apenas com as
categorias `cli` e `web`. O escopo é uma escolha deste repositório, não um
limite da linguagem: o F# roda no .NET [3], e as pastas de
[C#](../csharp/README.md) mostram o que a mesma plataforma oferece.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o F# vêm da referência da linguagem F# [11] no
Microsoft Learn, que é atualizada continuamente e não tem versões, e do relato
de Don Syme sobre a história inicial da linguagem [14]. A especificação da
linguagem F# [16] não foi lida como texto; sua página de índice foi. A
[página de comparação](../../docs/expressiveness.md) coloca esta linguagem ao
lado das outras.

**Bom para:** web, nuvem, ciência de dados e aplicativos. O projeto diz: "F# is a JavaScript and .NET language for web, cloud, data-science, apps and more." [19] Guia: [Back end web](../../docs/which-language.md#web-back-end), [Dados e estatística](../../docs/which-language.md#data-and-statistics).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Don Syme, "Microsoft, United Kingdom" [14]; veja História [1]. "The first release (v0.1, soon replaced by 0.5) was made near-silently on June 4 2002 as an addition to the ILX project" [14]. Versão atual: o F# 11 é a mais recente documentada, "Welcome to F# 11!" [10]; a página não informa data de versão estável. Licença: "The MIT License (MIT)" [15]. Padrão: nenhum declarado; a especificação "consists of a spec document and a collection of RFCs" [16]. |
| 2 | Nível de abstração | Nas palavras do projeto: "F# is a universal programming language for writing succinct, robust and performant code." [12] "You can use the keyword mutable to specify a variable that can be changed." [11] O trabalho sobre coleções inteiras está em módulos da biblioteca: "The Array module supports operations on one-dimensional arrays." [11] As páginas lidas não dizem se a linguagem separa expressões de instruções. Nenhuma lei equacional é declarada; a referência diz "F# is not a pure functional language, yet it fully supports functional programming." [11] |
| 3 | Paradigmas, execução, tipagem | "F# supports functional, object-oriented, and imperative programming models." [11] Execução: as páginas lidas citam a linguagem intermediária comum ("Type abbreviations are not preserved in common intermediate language (CIL) code." [11]) mas não dizem como ela é executada. "F# is a statically typed language, which means that the compiler deduces an exact type for each construct during compilation." [11] Força: "Omitting explicit type information does not mean that F# is a dynamically typed language or that values in F# are weakly typed." [11] As páginas lidas não classificam a inferência como local ou global. |
| 5 | Onde é usada e por quê | "F# is a JavaScript and .NET language for web, cloud, data-science, apps and more." [19] Veja também Importância antes e agora. |
| 7 | Ecossistema | "For .NET (including .NET Core), the Microsoft-supported mechanism for sharing code is NuGet" [18]. Biblioteca padrão: "This site contains the documentation for the FSharp.Core library used in all F# code." [17] Governança: "The language community centers around the F# Software Foundation (FSSF, a US non-profit, page 46)" [14]. |
| 8 | Valor didático | Nossa leitura: uma expressão de computação (computation expression) ocupa o lugar em que outras linguagens usam um sistema de macros ou uma palavra-chave (E7b). |
| 9 | Hello World | implementações [cli](cli/) e [web](web/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | "Discriminated unions provide support for values that can be one of a number of named cases, possibly each with different values and types." [11] |
| E2 Extensão | Não declarado pelas fontes oficiais nas páginas lidas. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais nas páginas lidas. |
| E4 Ocultação de informação | As unidades são o namespace, o módulo e o arquivo [11]. Um arquivo de assinatura mantém uma representação fora da interface: "You use the information in a signature file to specify what parts of the code in the corresponding implementation file can be accessed from code outside the implementation file, and what parts are internal to the implementation file." [11] "In F#, the access control specifiers public, internal, and private can be applied to modules, types, methods, value definitions, functions, properties, and explicit fields." [11] |
| E5 Notação | "You can overload all the standard operators, but you can also create new operators out of sequences of certain characters." [11] O operador de pipeline combina funções sobre arranjos [11]; nenhum operador aritmético sobre arranjos inteiros foi encontrado. |
| E6 Concorrência | "In F#, asynchronous programming is centered around two core concepts: async computations and tasks." [13] O tutorial separa as duas ideias: "it's important to consider the concepts of asynchrony and multi-threading separately." [13] Estado nomeado e concorrência se combinam; a referência adverte: "In a multithreaded environment, shared mutable variables that can be changed by many different threads are difficult to manage." [11] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário em tipos do usuário: sim [11]. Genéricos: sim, "Generic functions and types enable you to write code that works with a variety of types without repeating the code for each type." [11] Tipos de valor: sim, "Structures are value types" [11], e um record pode ser transformado em struct com `[<Struct>]` [11]. |
| E7b Crescimento: regras de significado | Nenhum sistema de macros é declarado nas páginas lidas. Mecanismos que a referência nomeia: expressões de computação, que "enable you to customize the operation of many F# constructs, such as loops and bindings" [11]; citações de código, "This feature lets you generate an abstract syntax tree that represents F# code." [11]; type providers [11]; active patterns [11]. |
| E8 Preço e válvulas de escape | O que a segurança custa: não declarado pelas fontes oficiais. Velocidade: "It does this without compromising on speed and compatibility" [12]. Válvulas de escape: byrefs e tipos de baixo nível, "They have restrictions on usage so that you cannot compile a program that is invalid at run time." [11], e interoperabilidade nativa na biblioteca principal [17]. |

**Escala de evidência:** as células de texto de referência vêm da referência da
linguagem F# [11], que é atualizada continuamente, e das páginas [12] a [19],
lidas em 2026-11-30; os PDFs da especificação não foram lidos. Nove das 25
células de conceito são "não declarado pelas fontes oficiais".

**Percepções**

1. "Upcasting is applied automatically when you pass arguments to methods on
   an object type." [11] "You can overload methods of a type but not
   functions." [11] Nossa leitura: o código em estilo de objetos (métodos) recebe
   upcasts e sobrecargas automáticos, e as funções ligadas por let não, de modo
   que a mesma ideia parece diferente nos dois estilos.
2. "Every computation expression is backed by a builder type." [11] Nossa
   leitura: sequências, async e tarefas compartilham um único mecanismo de
   sintaxe, que ocupa o lugar de um sistema de macros em outras linguagens.
3. "F# puts primacy over immutable values rather than variables that can be
   assigned new values during the execution of a program." [11] O estado mutável
   continua fazendo parte da linguagem ([11], `mutable`).

**Use quando / evite quando:** use para "writing succinct, robust and
performant code" [12]. O projeto não declara nenhuma frase de evite-quando; o
limite com fonte mais próximo é "F# is not a pure functional language, yet it fully
supports functional programming." [11]

## Fontes
1. The Early History of F#. Don Syme, Proceedings of the ACM on Programming Languages 4 (HOPL), 2020, DOI 10.1145/3386325. PDF do autor. <https://fsharp.org/history/hopl-final/hopl-fsharp.pdf> (acessado em 2026-11-11)
2. What is F#. Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/what-is-fsharp> (acessado em 2026-11-11)
3. `dotnet build` command. .NET CLI. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/tools/dotnet-build> (acessado em 2026-11-11)
4. Standard ECMA-335, Common Language Infrastructure (CLI). Ecma International. <https://ecma-international.org/publications-and-standards/standards/ecma-335/> (acessado em 2026-11-11)
5. F# language specification. F# Software Foundation. <https://fsharp.org/specs/language-spec/> (acessado em 2026-11-11)
6. "What's new in F# 10". Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/whats-new/fsharp-10> (acessado em 2026-11-11)
7. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
8. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-11)
9. Microsoft .NET release index (release metadata: channel, latest SDK, release type). Microsoft. <https://builds.dotnet.microsoft.com/dotnet/release-metadata/releases-index.json> (acessado em 2026-11-20)
10. "What's new in F# 11". Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/whats-new/fsharp-11> (acessado em 2026-11-20)
11. F# language reference (pages: Records, Functions, Values, Type Inference, Casting and Conversions, Operator Overloading, Structures, Arrays, Access Control, Computation Expressions and others). Microsoft Learn. <https://learn.microsoft.com/en-us/dotnet/fsharp/language-reference/> (acessado em 2026-11-30)
12. What is F#. Microsoft Learn. <https://learn.microsoft.com/en-us/dotnet/fsharp/what-is-fsharp> (acessado em 2026-11-30)
13. Async and Task Programming - F#. Microsoft Learn. <https://learn.microsoft.com/en-us/dotnet/fsharp/tutorials/async> (acessado em 2026-11-30)
14. The Early History of F#. Don Syme, Proceedings of the ACM on Programming Languages 4 (HOPL), 2020. Author's PDF. <https://fsharp.org/history/hopl-final/hopl-fsharp.pdf> (acessado em 2026-11-30)
15. License.txt of the F# compiler repository. <https://raw.githubusercontent.com/dotnet/fsharp/main/License.txt> (acessado em 2026-11-30)
16. The F# Language Specification (index page; the PDFs were not read). F# Software Foundation. <https://fsharp.org/specs/language-spec/> (acessado em 2026-11-30)
17. F# Core Library Documentation. <https://fsharp.github.io/fsharp-core-docs/> (acessado em 2026-11-30)
18. What is NuGet and what does it do? Microsoft Learn. <https://learn.microsoft.com/en-us/nuget/what-is-nuget> (acessado em 2026-11-30)
19. F# home page. fsharp.org. <https://fsharp.org/> (acessado em 2026-11-30)
