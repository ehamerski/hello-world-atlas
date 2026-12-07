---
source: languages/fortran/README.md
source_sha: 02dbb23fe5b10c01a6e816e1791f94876f68fd65
---
# Fortran

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo (procedural), com módulos e operações sobre
arrays. Desde o Fortran 2003, também oferece suporte à orientação a objetos
("the major changes concern object orientation and interfacing with C" [1],
tradução livre: "as principais mudanças dizem respeito à orientação a
objetos e à interface com C"). O Fortran foi criado para o trabalho
numérico: o site da Fortran-lang diz que ela "has been designed from the
ground up for computationally intensive applications in science and
engineering" [2] (tradução livre: "foi projetada desde a base para
aplicações computacionalmente intensivas em ciência e engenharia").

Ver também: [paradigmas](../../docs/paradigms.md#imperative) (como este
paradigma se compara aos demais) e [comparações](../../docs/comparisons.md)
(esta linguagem lado a lado com as outras linguagens).

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | GFortran (`gfortran`) | ✅ |
| desktop | – | não implementado, ver [Por que não há versão desktop nem web](#por-que-não-há-versão-desktop-nem-web) | – |
| web | – | não implementado, mesma seção | – |

## Histórico
O Fortran é mais antigo do que as duas linguagens com que é comparado
adiante ([COBOL](../cobol/README.md), 1959–1960, e [Ada](../ada/README.md),
1983). A página de história da IBM diz que John Backus, na IBM, queria que
os programas fossem escritos em algo semelhante à notação matemática: "In
1953, he was given a budget to hire a small team to test the feasibility of
that notion" [3] (tradução livre: "Em 1953, ele recebeu um orçamento para
contratar uma pequena equipe e testar a viabilidade dessa ideia"). O
"Preliminary Report: Specifications for the IBM Mathematical FORmula
TRANslating System, FORTRAN" da equipe é datado de 1954-11-10, e o primeiro
*Programmer's Reference Manual* é datado de 1956-10-15 [4]. "In 1957, the
IBM Mathematical Formula Translating System, or Fortran, debuted. Soon
after, IBM made the first Fortran compiler available to users of the IBM
704" [3] (tradução livre: "Em 1957, o IBM Mathematical Formula Translating
System, ou Fortran, estreou. Pouco depois, a IBM disponibilizou o primeiro
compilador Fortran aos usuários do IBM 704"); ele "was shipped in April
1957" [4] (tradução livre: "foi distribuído em abril de 1957").

O Fortran se espalhou rapidamente: "By the mid-1960s, Fortran had become the
first national computing standard" [3] (tradução livre: "Em meados da década
de 1960, o Fortran havia se tornado o primeiro padrão nacional de
computação"), o ANSI X3.9-1966, conhecido como FORTRAN 66 [5]. Seguiram-se o
FORTRAN 77 (ISO 1539-1980 [6]), o Fortran 90 (ISO/IEC 1539:1991 [5]) e o
Fortran 95 [5]. O Fortran 2003 acrescentou a orientação a objetos e a
interoperabilidade com C [1], o Fortran 2008 acrescentou os coarrays para
programas paralelos [7], e o padrão atual é o Fortran 2023, "published
November 2023" [8] (tradução livre: "publicado em novembro de 2023"). O
comitê já trabalha no próximo: o WG5 lista um "Fortran 2028 Committee
Draft" (2026) [9].

## Marcos
| Data | Marco | Fonte |
|---|---|---|
| 1953 | John Backus recebe um orçamento e uma pequena equipe na IBM | [3] |
| 1954-11-10 | *Preliminary Report: Specifications for ... FORTRAN* | [4] |
| 1957-04 | O primeiro compilador FORTRAN é distribuído para o IBM 704 | [3][4] |
| 1966 | FORTRAN 66 (ANSI X3.9-1966), "the first national computing standard" (o primeiro padrão nacional de computação) | [3][5] |
| 1978 / 1980 | FORTRAN 77 (ANSI e depois ISO 1539-1980) | [5][6] |
| 1991 | Fortran 90 (ISO/IEC 1539:1991) | [5] |
| 1997 | Fortran 95 (ISO/IEC 1539:1997) | [5] |
| 2004 | Fortran 2003 (ISO/IEC 1539:2004): orientação a objetos, interoperabilidade com C | [1][10] |
| 2010 | Fortran 2008 (ISO/IEC 1539:2010): coarrays; o padrão usado em [cli](cli/) | [7][11] |
| 2018 | Fortran 2018 ("Formerly Fortran 2015", ou seja, anteriormente Fortran 2015) | [12] |
| 2023-11 | Fortran 2023 (ISO/IEC 1539:2023), o padrão atual | [8] |

## Uso no mercado hoje
Cada número abaixo tem data e fonte. Eles mudam a cada ano.

- **Índice TIOBE, outubro de 2026:** o Fortran é o nº 13, com taxa de 1,12%.
  Era o nº 11 em outubro de 2025 [13].
- **Stack Overflow Developer Survey 2026:** 1,7% de todos os respondentes da
  pergunta sobre linguagens de programação usaram Fortran (239 de 14.099)
  [14].

Os dois números medem coisas diferentes: o TIOBE conta resultados de
mecanismos de busca, e a pesquisa do Stack Overflow conta os desenvolvedores
que a responderam.

## Importância antes e agora
- **Antes (1957 até a década de 1970):** a IBM escreve que o Fortran
  "democratized computer programming by providing scientists, mathematicians
  and engineers the ability to input their problems directly into the
  computer without relying on a programmer" (tradução livre: "democratizou a
  programação de computadores ao dar a cientistas, matemáticos e engenheiros
  a capacidade de inserir seus problemas diretamente no computador sem
  depender de um programador") e que ele "greatly increased programmer
  productivity and significantly lowered costs" [3] (tradução livre:
  "aumentou muito a produtividade dos programadores e reduziu
  significativamente os custos").
- **Agora:** o site da Fortran-lang descreve o Fortran como uma
  "High-performance parallel programming language" (tradução livre:
  "linguagem de programação paralela de alto desempenho") e diz que "Fortran
  is mature and under active development" [2] (tradução livre: "o Fortran é
  maduro e está em desenvolvimento ativo"). O padrão continua sendo revisado
  (Fortran 2023 [8], um rascunho de comitê de 2028 [9]).
- **No ensino:** o Fortran mostra duas eras da programação em uma só
  linguagem. A versão [`cli`](cli/) usa o formato livre moderno; o formato
  fixo `.f` da era dos cartões perfurados [15] segue a mesma ideia das
  regras de coluna do [`cli` em COBOL](../cobol/cli/). O espaço em branco
  inicial que `print *` escreve (ver o
  [passo a passo do `cli`](cli/README.md#step-by-step-walkthrough)) mostra
  que até uma única linha de saída segue regras escritas no padrão.

## Comparação entre as categorias
O Fortran tem aqui uma única categoria, `cli`; por isso, esta seção o compara
com duas outras linguagens mais antigas deste repositório que compilam para
um executável nativo:

| | [COBOL cli](../cobol/cli/) | [Fortran cli](cli/) | [Ada cli](../ada/cli/) |
|---|---|---|---|
| Instrução que imprime | `DISPLAY "Hello, World!".` | `print '(a)', "Hello, World!"` | `Ada.Text_IO.Put_Line ("Hello, World!");` |
| Sintaxe de comentário | `*` na coluna 7 | `!` até o fim da linha | `--` até o fim da linha |
| Diferencia maiúsculas de minúsculas? | não | não | não |
| Cabeçalho do programa | `PROGRAM-ID. HELLO.` | `program hello` | `procedure Hello is` |
| Compilador | GnuCOBOL (COBOL → C) | GFortran (GCC) | GNAT (GCC) via Alire |

## Por que não há versão desktop nem web
Este repositório inclui uma categoria somente se existir, para ela, uma
toolchain mantida, convencional e razoavelmente simples em todas as
plataformas-alvo. Para o Fortran, não existe essa toolchain nas categorias
desktop e web:

- **Desktop: apenas bindings para toolkits em C.** O índice de pacotes do
  site da Fortran-lang tem uma categoria "Graphics, plotting and user
  interfaces" [16]. Suas entradas de interface gráfica do usuário (GUI) são
  bindings: o `gtk-fortran` ("A cross-platform library to build Graphical
  User Interfaces (GUI)", tradução livre: "uma biblioteca multiplataforma
  para criar interfaces gráficas do usuário (GUI)"), bindings Fortran 2008
  para X/Motif e interfaces de binding ISO C para Xlib [17]. O
  `gtk-fortran` é mantido ("A GTK / Fortran binding" [18], tradução livre:
  "um binding GTK / Fortran"), mas exige que a biblioteca C GTK seja
  instalada antes e a chama por meio da interoperabilidade com C: o estudante
  instalaria e aprenderia o GTK (como na versão [desktop em C](../c/desktop/))
  mais o binding, antes de qualquer Fortran.
- **Web: nenhum framework web no índice de pacotes.** O índice não tem
  categoria de web nem de servidor HTTP [16]; portanto, não há uma forma
  convencional de servir uma página a partir do Fortran.
- **Adequação ao uso da linguagem:** o Fortran destina-se a "computationally
  intensive applications in science and engineering" [2] (tradução livre:
  "aplicações computacionalmente intensivas em ciência e engenharia"), e seu
  padrão define entrada e saída para arquivos e registros [6], não para
  janelas nem para HTTP.

O Hello World em Fortran é, portanto, apenas um programa de linha de comando.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos de Fortran vêm do rascunho de trabalho do J3 do
Fortran 2023 [19], da página inicial da Fortran-lang [2], da página de história
da IBM [3], da página do WG5 sobre o Fortran 2023 [8], do manual do GNU Fortran
[15] [20] e das páginas da Fortran-lang sobre o gerenciador de pacotes, a
comunidade e os pacotes [21] [22] [16]. O rascunho é o texto gratuito do
comitê; o texto do padrão ISO é pago e não foi lido, então a redação final da
ISO pode diferir. "Não declarado" significa "não encontrado nas páginas lidas".
A [página de comparação](../../docs/expressiveness.md) põe esta linguagem ao
lado das outras.

**Bom para:** aritmética rápida sobre grandes arrays numéricos, nas palavras do projeto: "If you're writing a program or a library to perform fast arithmetic computation over large numeric arrays, Fortran is the optimal tool for the job." [2] Guia: [Matemática e física](../../docs/which-language.md#math-and-physics), [Dados e estatística](../../docs/which-language.md#data-and-statistics).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "John Backus, Fortran's primary author" [3]. "In 1957, the IBM Mathematical Formula Translating System, or Fortran, debuted." [3] Padrão atual: "Fortran 2023, ISO/IEC 1539:2023, is the current standard, published November 2023." [8] Licença da linguagem: não declarada pelas fontes oficiais. |
| 2 | Nível de abstração | "The purpose of this document is to promote portability, reliability, maintainability, and efficient execution of Fortran programs for use on a variety of computing systems." [19] O estado vive em variáveis: "Execution of an intrinsic assignment causes, in effect, the evaluation of the expression expr and all expressions within variable (10.1), the possible conversion of expr to the type and type parameters of the variable (Table 10.9), and the definition of the variable with the resulting value." [19] Trabalho com coleções inteiras: "An elemental operation is an intrinsic operation or a defined operation for which the function is elemental (15.9)." [19] O rascunho não declara leis algébricas; ele permite que o processador "evaluate any mathematically equivalent expression, provided that the integrity of parentheses is not violated." [19] |
| 3 | Paradigmas, execução, tipagem | "Fortran allows you to write code in a style that best fits your problem: imperative, procedural, array-oriented, object-oriented, or functional." [2] "Fortran is statically and strongly typed, which allows the compiler to catch many programming errors early on for you." [2] O compilador GNU Fortran traduz programas para código de máquina: "The result after compilation of a program is machine code" [20]; o próprio padrão não especifica como os programas são transformados [19]. Inferência de tipos: não declarada pelas fontes oficiais; existe tipagem implícita pela primeira letra, a menos que seja desligada [19]. |
| 5 | Onde é usada e por quê | "Fortran is mostly used in domains that adopted computation early-science and engineering." [2] "Fortran is the dominant language of High Performance Computing and is used to benchmark the fastest supercomputers in the world." [2] Números de adoção: ver Uso no mercado hoje. |
| 7 | Ecossistema | "Package manager and build system for Fortran" [21]. "The fortran-lang package index is community-maintained and lists open source Fortran-related projects." [16] "A community-driven project for a de facto 'standard' library for Fortran." [22] Governança: "Fortran is developed by the Working Group 5 of Sub-Committee 22 of the Joint Technical Committee 1 of the International Organization for Standardization and the International Electrotechnical Commission (IEC)." [20] |
| 8 | Valor didático | Nossa leitura: o estudante vê que a aritmética sobre arrays inteiros e as operações elementais fazem parte da linguagem [19], que o paralelismo é embutido por meio de images e coarrays [19], e que o padrão deixa o processador reescrever a aritmética ao mesmo tempo que avisa que os resultados podem diferir [19], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | Implementação [cli](cli/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como uma contagem de lugares editados. Pesquisadas as cláusulas do rascunho sobre tipos, expressões, instruções e módulos, e as páginas da Fortran-lang [19] [2]. |
| E2 Extensão | Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes da execução. Pesquisadas as mesmas páginas. |
| E3 Modelagem de domínio | "A type is a named categorization of data that, together with its type parameters, determines the set of values, syntax for denoting these values, and the set of operations that interpret and manipulate the values." [19] "Fortran is statically and strongly typed, which allows the compiler to catch many programming errors early on for you." [2] Tipos variantes fechados e genéricos sobre tipos foram procurados e não encontrados. |
| E4 Ocultação de informação | A unidade é o módulo, com submódulos: "A module contains declarations, specifications, and definitions." [19] "A submodule is a program unit that extends a module or another submodule." [19] "The accessibility attribute specifies the accessibility of an entity via a particular identifier." [19] "If a derived type is defined in the scoping unit of a module, and its name is private in that module, then the type name, and thus the structure constructor (7.5.10) for the type, are accessible only within that module and its descendants." [19] |
| E5 Notação | "Expressing most mathematical and arithmetic operations over large arrays is as simple as writing them as equations on a whiteboard." [2] "An elemental operation is an intrinsic operation or a defined operation for which the function is elemental (15.9)." [19] Reduções como "Array reduced by addition." [19] Operadores podem receber significado para tipos do usuário: "For intrinsic operator symbols, the generic properties include the intrinsic operations they represent." [19] Economia: "Fortran is a relatively small language that is surprisingly easy to learn and use." [2] |
| E6 Concorrência | "Execution of a program consists of the asynchronous execution of a fixed number (which may be one) of its images." [19] "Coarrays, teams, events, and collective subroutines allow you to express different parallel programming patterns that best fit your problem at hand." [2] "The restrictions on the statements in a DO CONCURRENT construct are designed to ensure there are no data dependencies between iterations of the loop." [19] Sobre variáveis compartilhadas: "if a variable is defined or becomes undefined on an image in a segment, it shall not be referenced, defined, or become undefined in a segment on another image unless the segments are ordered" [19] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: sim: "A defined operation is either a unary operation or a binary operation." [19] Genéricos sobre tipos: não declarado pelas fontes oficiais; interfaces genéricas sobrecarregam procedimentos [19]. Tipos de valor: sim: atribuir um valor de tipo derivado o copia componente por componente [19]. Palavras do usuário que se parecem com as embutidas: sim para operadores e atribuição: "For intrinsic operator symbols, the generic properties include the intrinsic operations they represent." [19] |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macro ou de extensão de sintaxe é declarado no rascunho. O manual do GNU Fortran diz "The capitalized versions of either form are run through preprocessing." [15] o que é um recurso do compilador, não da linguagem. |
| E8 Preço e válvulas de escape | "However, mathematically equivalent expressions of numeric type can produce different computational results." [19] A tipagem implícita é um padrão herdado que pode ser desligado: "An IMPLICIT NONE statement can indicate that no implicit typing rules are to apply in a particular scoping unit" [19]. Saída de emergência: "Fortran's standardized C interoperability enables seamless integration into multi-language projects, enabling the optimization of performance-critical components." [2] Sobre velocidade: "Mature and battle-tested compilers and libraries allow you to write code that runs close to the metal, fast." [2] |

**Escala de evidência:** cada célula vem do rascunho de trabalho do J3 do
Fortran 2023 e das páginas de projeto listadas acima, lidos em 2026-12-02.
Treze das 25 células de conceitos são "não declarado pelas fontes oficiais".

**Percepções**

1. "An elemental operation is an intrinsic operation or a defined operation for which the function is elemental (15.9)." [19]
   Nossa leitura: a aritmética sobre arrays inteiros é uma única expressão, e
   as operações sobre os elementos podem rodar "simultaneously or in any order" [19].
2. "Execution of a program consists of the asynchronous execution of a fixed number (which may be one) of its images." [19]
   Nossa leitura: o paralelismo faz parte da linguagem, não de uma biblioteca,
   com uma regra de ordenação declarada para dados compartilhados.
3. "the processor may evaluate any mathematically equivalent expression, provided that the integrity of parentheses is not violated." [19]
   Nossa leitura: o padrão permite que o compilador reescreva a aritmética, e
   avisa que os resultados podem diferir.

**Use quando / evite quando:** use para trabalho numérico sobre grandes arrays: "If
you're writing a program or a library to perform fast arithmetic computation
over large numeric arrays, Fortran is the optimal tool for the job." [2] O
projeto não declara nenhum não-objetivo; o limite mais próximo é o domínio
central que ele declara:
"Fortran is mostly used in domains that adopted computation early-science and
engineering." [2]

## Fontes

1. The New Features of Fortran 2003 (WG5 N1648). John Reid. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/N1601-N1650/N1648.pdf> (acessado em 2026-11-01)
2. The Fortran Programming Language (home page and FAQ). Fortran-lang. <https://fortran-lang.org/> (acessado em 2026-11-01)
3. Fortran. IBM Heritage. <https://www.ibm.com/history/fortran> (acessado em 2026-11-01)
4. History of FORTRAN and FORTRAN II. Computer History Museum, Software Preservation Group. <https://softwarepreservation.computerhistory.org/FORTRAN/> (acessado em 2026-11-01)
5. Earlier Fortran standards (FORTRAN 66, FORTRAN 77, Fortran 90, Fortran 95). ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/fearlier.html> (acessado em 2026-11-01)
6. Fortran 2018 working draft J3/18-007r1, 4.3.1 (table of earlier standards). INCITS/Fortran (J3). <https://j3-fortran.org/doc/year/18/18-007r1.pdf> (acessado em 2026-11-01)
7. Coarrays in the next Fortran Standard (WG5 N1824). John Reid. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/N1801-N1850/N1824.pdf> (acessado em 2026-11-01)
8. Fortran 2023. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/f2023.html> (acessado em 2026-11-01)
9. WG5 home page (news: N2258 Fortran 2028 Committee Draft). ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/> (acessado em 2026-11-01)
10. Fortran 2003. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/f2003.html> (acessado em 2026-11-01)
11. Fortran 2008. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/f2008.html> (acessado em 2026-11-01)
12. Fortran 2018. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/f2018.html> (acessado em 2026-11-01)
13. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-01)
14. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-01)
15. GNU Fortran and GCC (source form by file extension). GCC. <https://gcc.gnu.org/onlinedocs/gfortran/GNU-Fortran-and-GCC.html> (acessado em 2026-11-01)
16. Fortran packages (categories). Fortran-lang. <https://fortran-lang.org/packages/> (acessado em 2026-11-01)
17. Graphics, plotting and user interfaces. Fortran-lang. <https://fortran-lang.org/packages/graphics/> (acessado em 2026-11-01)
18. `vmagnin/gtk-fortran`. GitHub. <https://github.com/vmagnin/gtk-fortran> (acessado em 2026-11-01)
19. Draft Fortran 2023, J3/23-007r1 (WD 1539-1), 13 June 2023 (rascunho gratuito do comitê da ISO/IEC 1539-1:2023, não o texto pago da ISO). INCITS/Fortran (J3) and ISO/IEC JTC1/SC22/WG5. <https://j3-fortran.org/doc/year/23/23-007r1.pdf> (acessado em 2026-12-02)
20. GNU Fortran manual, 1.1 About GNU Fortran and 1.3 Standards. GCC. <https://gcc.gnu.org/onlinedocs/gfortran/About-GNU-Fortran.html> (acessado em 2026-12-02)
21. Fortran Package Manager (fpm) documentation. Fortran-lang. <https://fpm.fortran-lang.org/> (acessado em 2026-12-02)
22. Fortran-lang Community. Fortran-lang. <https://fortran-lang.org/community/> (acessado em 2026-12-02)
