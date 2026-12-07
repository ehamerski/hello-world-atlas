---
source: languages/r/README.md
source_sha: 26551b263103d51e801fed4d80c99c4f60705690
---
# R

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** funcional e orientado a objetos [6]. A definição da linguagem afirma
que a sintaxe lembra a do C, mas "the semantics are of the FPL (functional
programming language) variety with stronger affinities with Lisp and APL" [6]
(tradução livre: "a semântica é do tipo das linguagens de programação funcional, com afinidades mais fortes com Lisp e APL").
O mesmo manual explica como o R oferece suporte à programação orientada a objetos com
classes e funções genéricas [6].

Veja também: [paradigmas](../../docs/paradigms.md#functional)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
demais linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | R 4.6.2 (`Rscript`, fórmula do Homebrew compilada a partir do código-fonte) | ✅ |

## História

O R é um sistema para computação estatística e gráficos. Ele consiste em uma
linguagem e um ambiente de execução (run-time environment) [3]. Ross Ihaka e Robert Gentleman
o escreveram no Departamento de Estatística da Universidade de Auckland, na Nova
Zelândia [3]. O nome vem em parte dos primeiros nomes dos dois autores
e em parte de um jogo com o nome da linguagem S, do Bell Labs [3].

Ihaka descreve o R como um experimento: seus autores se propuseram a usar os métodos dos
implementadores de Lisp para construir um pequeno banco de testes para ideias sobre um ambiente
estatístico. Em seguida, escolheram uma sintaxe semelhante à do S [2]. O projeto sofre influência do
S e do Scheme: a linguagem se parece com o S, e sua implementação e
semântica vêm do Scheme [3]. O S foi desenvolvido no Bell Laboratories por John
Chambers e colegas [5].

Os autores colocaram cópias binárias do R no Statlib e as anunciaram na
lista de discussão s-news em agosto de 1993 [2]. Em junho de 1995, por insistência de Martin
Mächler, eles liberaram o código-fonte por ftp sob a GNU General Public
License [2]. Ihaka e Gentleman descreveram sua experiência de projeto no
artigo "R: A Language for Data Analysis and Graphics" (1996) [1]. A primeira lista de
discussão do R, a r-testers, começou em março de 1996 [2]. Em meados de 1997, os autores
estabeleceram um grupo central maior, a R Core Team, com acesso de escrita ao
arquivo do código-fonte [2][3]. O R 1.0.0 foi lançado em 2000-02-29 [4]. O comunicado
de lançamento afirma que a versão 1.0.0 marca uma linguagem base estável e uma
interface de programação de aplicações (API) estável para quem escreve extensões [5].

Este repositório usa o R 4.6.2, lançado em 2026 e datado de 2026-10-29 em seus
manuais [6]. O Homebrew o empacota como a fórmula `r` [9].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1993 | Binários do R anunciados na lista de discussão s-news (agosto) | [2] |
| 1995 | Código-fonte liberado sob a GNU General Public License (junho) | [2] |
| 1996 | Ihaka e Gentleman publicam "R: A Language for Data Analysis and Graphics" | [1] |
| 1997 | A R Core Team é formada (meados de 1997) | [2][3] |
| 2000 | R 1.0.0 lançado (2000-02-29) | [4][5] |
| 2026 | R 4.6.2 (2026-10-29), a versão usada aqui | [6] |

## Uso no mercado hoje

- Índice TIOBE, novembro de 2026: o R está na posição 7, com taxa de 2,27%. Ele estava
  na posição 12 em novembro de 2025 [10].
- Stack Overflow Developer Survey 2026: 4,5% de todos os respondentes (639 de
  14.099) citaram o R entre as linguagens com as quais haviam feito desenvolvimento
  extensivo no último ano [11].

## Importância antes e agora

O comunicado de lançamento da versão 1.0.0 descreve o R como uma linguagem e um ambiente para
computação estatística e gráficos. O R implementa um dialeto do S, e os usuários
acrescentam funcionalidades por meio de pacotes do Comprehensive R Archive Network
(CRAN) [5]. O código-fonte é software livre sob a GNU General Public
License desde 1995 [2]. Hoje o R está entre os 10 primeiros do Índice TIOBE [10].

## Comparando as categorias

Apenas a categoria `cli` está implementada. O R é interpretado: o núcleo do R é uma
linguagem de computador interpretada [3]. O `Rscript` executa um arquivo sem uma sessão
interativa; por isso, o programa não tem etapa de compilação [12]. O comando `R`, iniciado
sem um arquivo, exibe um prompt e aguarda comandos [12].

## Por que não há versão desktop

O pacote `tcltk`, que usa o toolkit Tcl/Tk, faz parte do próprio R
[7]. O pacote precisa do Tcl/Tk no sistema: o manual de instalação do R afirma
que o `tcltk` "needs Tcl/Tk ≥ 8.4 installed" (tradução livre: "precisa do Tcl/Tk ≥ 8.4 instalado"), e o instalador do macOS lista o
componente Tcl/Tk, de que o `tcltk` precisa, como opcional [7]. Este repositório
não adiciona um programa desktop para o R.

## Por que não há versão web

Não há versão web porque um servidor web para o R vem de um pacote
adicional. O pacote `shiny` do CRAN é descrito como um framework de aplicações web
para o R [8]. A distribuição do R não o inclui, e este repositório
não o adiciona.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o R vêm dos manuais do projeto R no CRAN: a
definição da linguagem [6], a introdução [12], o FAQ [3] e o guia para escrever
extensões [13]. A referência da biblioteca padrão não foi lida; portanto, "não
declarado" significa "não encontrado nas páginas lidas". A
[página de comparação](../../docs/expressiveness.md) coloca esta linguagem ao
lado das outras.

**Bom para:** computação estatística e gráficos, nas palavras do projeto "a system for statistical computation and graphics" [6]. Guia: [Dados e estatística](../../docs/which-language.md#data-and-statistics).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "R was initially written by Ross Ihaka and Robert Gentleman at the Department of Statistics of the University of Auckland in Auckland, New Zealand." [3] Versão lida: "This manual is for R, version 4.6.2 (2026-10-29)." [6] Licença: "R is released under the GNU General Public License (GPL), version 2 or version 3." [3] Padrão: não declarado pelas fontes oficiais; foram pesquisados nos manuais um padrão ou especificação. Veja História [1]. |
| 2 | Nível de abstração | "The language syntax has a superficial similarity with C, but the semantics are of the FPL (functional programming language) variety with stronger affinities with Lisp and APL." [6] O trabalho sobre coleções inteiras é o estilo normal: "In addition many operations, especially arithmetic ones, are vectorized so you may not need to use a loop." [6] Existem laços explícitos e atribuição: "R has three statements that provide explicit looping." [6] Se a linguagem separa expressões de instruções: não declarado pelas fontes oficiais. Leis para raciocinar sobre programas: não declarado. |
| 3 | Paradigmas, execução, tipagem | "R is a functional programming language and allows dynamic creation and manipulation of functions and language objects" [6]. "The core of R is an interpreted computer language which allows branching and looping as well as modular programming using functions." [3] Um compilador de bytecode é distribuído como pacote: "compiler R byte code compiler (added in R 2.13.0)." [3] Verificação estática ou dinâmica, força e inferência de tipos: não declarado pelas fontes oficiais; os manuais não usam esses termos. |
| 5 | Onde é usada e por quê | "It provides, among other things, a programming language, high level graphics, interfaces to other languages and debugging facilities." [6] Números de adoção: veja Uso de mercado hoje [10] [11]. |
| 7 | Ecossistema | O Comprehensive R Archive Network (CRAN) é "a collection of sites which carry identical material, consisting of the R distribution(s), the contributed extensions, documentation for R, and binaries." [3] "The R Foundation is a not for profit organization working in the public interest." [3] |
| 8 | Valor didático | Nossa leitura: o estudante vê que um número no R já é um vetor; números e strings isolados "are still vectors, of length 1; there are no more basic types." [6] Um Hello World de uma linha não mostra isso. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como contagem de arquivos editados. Pesquisado o capítulo sobre orientação a objetos. Os métodos são funções comuns encontradas pela classe: "Generic functions should consist of a single statement." [6] |
| E2 Extensão | Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes da execução. Pesquisado o capítulo sobre orientação a objetos. Ele diz, sobre as verificações que outros sistemas de objetos oferecem: "Unfortunately because of the way that the object system is incorporated into R this advantage does not obtain." [6] |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais que estados ilegais sejam rejeitados antes da execução. Os registros são listas: "Lists have elements, each of which can contain any type of R object, i.e. the elements of a list do not have to be of the same type." [6] Variantes marcadas (tipos soma) foram procuradas e não encontradas. |
| E4 Ocultação de informação | A unidade é o namespace do pacote: "This system allows the package writer to specify which variables in the package should be exported to make them available to package users, and which variables should be imported from other packages." [13] "Namespaces are sealed once they are loaded." [13] Níveis de visibilidade dentro de uma função ou de uma classe: não declarado pelas fontes oficiais. |
| E5 Notação | Os arrays são de primeira classe: "a suite of operators for calculations on arrays, in particular matrices" [12]. Os usuários podem acrescentar operadores infixos: "R allows user-defined infix operators." [6] Os operadores podem ser alterados por classe: "This means that operators such as == or < can have their behaviour modified for members of special classes." [6] |
| E6 Concorrência | Não declarado pelas fontes oficiais como modelo nos manuais da linguagem. Pesquisados a definição da linguagem, a introdução e o FAQ. Um pacote é nomeado: "parallel Support for parallel computation, including by forking and by sockets, and random-number generation (added in R 2.14.0)." [3] O estado é compartilhado por referência apenas por meio de ambientes: "Unlike most other R objects, environments are not copied when passed to functions or used in assignments." [6] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: sim, "R allows user-defined infix operators." [6] Genéricos: não declarado. Tipos de valor: não declarado. As palavras do usuário parecem nativas: "Technically speaking, switch is just another function, but its semantics are close to those of control structures of other programming languages." [6] "Most of the user-visible functions in R are written in R." [3] |
| E7b Crescimento: regras de significado | Macros: não declarado pelas fontes oficiais; pesquisadas a definição da linguagem e a introdução. O mais próximo: "R belongs to a class of programming languages in which subroutines have the ability to modify or construct other subroutines and evaluate the result as an integral part of the language itself." [6] |
| E8 Preço e válvulas de escape | "R is very much a vehicle for newly developing methods of interactive data analysis." [12] "However, most programs written in R are essentially ephemeral, written for a single piece of data analysis." [12] Válvula de escape: "It is possible for the user to interface to procedures written in the C, C++, or FORTRAN languages for efficiency." [3] "Functions .C and .Fortran provide a standard interface to compiled code that has been linked into R, either at build time or via dyn.load." [6] |

**Escala de evidência:** todas as células vêm dos quatro manuais do R [6] a [13],
lidos em 2026-12-01. A referência da biblioteca padrão não foi lida. Doze das 25
células de conceito são "não declarado pelas fontes oficiais".

**Percepções**

1. "The class system is facilitated through the class attribute." [6] O
   manual também avisa: "Users are cautioned to use the object system in a
   straightforward manner." [6] Nossa leitura: o estudante não vê declaração de
   classe no R, apenas um atributo que as funções consultam.
2. "When the argument is accessed, the stored expression is evaluated in the
   stored environment, and the result is returned." [6] Nossa leitura: os
   argumentos são promessas (promises), e por isso uma função pode ler a
   expressão que o chamador escreveu com `substitute` [6].
3. "Unlike most other R objects, environments are not copied when passed to
   functions or used in assignments." [6] Nossa leitura: a maioria dos valores
   se comporta como se fosse copiada, e os ambientes são a exceção que dá
   estado compartilhado.
4. "Free variables become local variables if they are assigned to." [12]
   Nossa leitura: a atribuição simples dentro de uma função cria uma variável
   local; portanto, alterar uma externa exige um operador separado, o que o
   Hello World não consegue mostrar.

**Use quando / evite quando:** use para computação estatística e
gráficos, nas palavras do projeto: "R is a system for statistical computation
and graphics." [6] O projeto não declara nenhuma frase de "evite quando". O
limite com fonte mais próximo é que o sistema de objetos não dá nenhuma das
verificações de consistência usuais [6], e que "most programs written in R are
essentially ephemeral" [12].

## Fontes
1. Ross Ihaka and Robert Gentleman. R: A Language for Data Analysis and Graphics. Journal of Computational and Graphical Statistics, 5(3), 299–314, 1996. <https://doi.org/10.1080/10618600.1996.10474713> (acessado em 2026-11-11; o site da editora recusa acesso automatizado, por isso a citação é conferida com a seção 2.7 do R FAQ [3])
2. Ross Ihaka. R: Past and Future History, draft paper for Interface '98. Archived copy of the author's page at the University of Auckland. <https://web.archive.org/web/2020/https://www.stat.auckland.ac.nz/~ihaka/downloads/Interface98.pdf> (acessado em 2026-11-11)
3. R FAQ. Kurt Hornik and the R Core Team. CRAN. <https://cran.r-project.org/doc/FAQ/R-FAQ.html> (acessado em 2026-11-11)
4. R-1.0.0 is released. Peter Dalgaard, R-announce mailing list, 2000-02-29. ETH Zurich. <https://stat.ethz.ch/pipermail/r-announce/2000/000127.html> (acessado em 2026-11-11)
5. R 1.0.0 Release Statement. R Core Team. CRAN. <https://cran.r-project.org/R-release-1.0.0.html> (acessado em 2026-11-11)
6. The R Language Definition, for R 4.6.2 (2026-10-29). R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-lang.html> (acessado em 2026-11-11)
7. R Installation and Administration, for R 4.6.2 (2026-10-29). R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-admin.html> (acessado em 2026-11-20)
8. shiny: Web Application Framework for R. CRAN package page. <https://cran.r-project.org/package=shiny> (acessado em 2026-11-11)
9. Homebrew formula `r` (version 4.6.2, license GPL-2.0-or-later). Homebrew. <https://formulae.brew.sh/formula/r> (acessado em 2026-11-11)
10. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-11)
11. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
12. An Introduction to R, for R 4.6.2 (2026-10-29), section 1.5 and appendix B. R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-intro.html> (acessado em 2026-11-11)
13. Writing R Extensions, for R 4.6.2 (2026-10-29). R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-exts.html> (acessado em 2026-12-01)
