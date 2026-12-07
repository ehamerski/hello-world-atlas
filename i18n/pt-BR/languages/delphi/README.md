---
source: languages/delphi/README.md
source_sha: edfe75ff709a42b4e38b4e64c04eab67902149d7
---
# Delphi

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo e orientado a objetos (Object Pascal) [1][2].

> Os exemplos usam o dialeto Delphi do Object Pascal, compilado pelo Free
> Pascal 3.2.2 (`{$mode delphi}`); o exemplo desktop também usa o Lazarus 4.8
> (LCL). O Embarcadero Delphi em si não é utilizado. Veja [cli/](cli/) e
> [desktop/](desktop/).

Veja também: [paradigmas](../../docs/paradigms.md#object-oriented)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
outras linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Free Pascal 3.2.2 in Delphi mode (`{$mode delphi}`) | 🔶 |
| desktop | [desktop/](desktop/) | Lazarus 4.8 (LCL, Cocoa) with Free Pascal 3.2.2 | 🔶 |

## Histórico

O Delphi é um produto de desenvolvimento para Object Pascal. A Borland lançou
o Delphi 1.0 na conferência Software Development West, em San Francisco, em 14
de fevereiro de 1995 [3]. A equipe da Borland que o lançou incluía Anders
Hejlsberg [4], que foi o arquiteto-chefe da linha de produtos Delphi [5]. O
Delphi 1.0 era apenas de 16 bits; o Delphi 2.0, de 32 bits, veio em 1996 [6].
O Delphi combinava o Object Pascal com um construtor visual de formulários
[6]. Hejlsberg entrou na Microsoft em 1996 [5], onde se tornou o projetista-chefe
do C# [5]. O Object Pascal é um dialeto do Pascal; o histórico do Pascal e do
Turbo Pascal está na [página do Pascal](../pascal/README.md).

Hoje o Delphi é um produto da Embarcadero. Em novembro de 2026, a página do
produto da Embarcadero lista o Delphi 13.2 como a versão atual, parte do RAD
Studio 13.2 Florence [7]. Seu framework FireMonkey cria programas para
Windows, Linux, macOS, iOS e Android, e há uma Community Edition gratuita do
Delphi 13 [7].

O Free Pascal é um compilador separado e gratuito para Pascal e Object
Pascal. Seu modo Delphi (`{$mode delphi}`) aceita código no estilo Delphi [2].
O Lazarus é um IDE gratuito, semelhante ao Delphi, e uma biblioteca de
componentes (LCL) construídos sobre o Free Pascal [8].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1995 | A Borland lança o Delphi 1.0 (16 bits) em 14 de fevereiro | [3][6] |
| 1996 | Delphi 2.0, 32 bits | [6] |
| 1996 | Anders Hejlsberg, arquiteto-chefe do Delphi, entra na Microsoft | [5] |
| 2026 | O Delphi 13.2 (RAD Studio 13.2 Florence) é a versão atual da Embarcadero | [7] |
| 2026 | Lazarus 4.8 (com Free Pascal 3.2.2), as versões usadas pelo exemplo desktop | [8][9] |

Os marcos do Turbo Pascal estão na [página do Pascal](../pascal/README.md).

## Uso no mercado hoje

Cada número abaixo tem data e fonte. Eles mudam a cada ano.

- **Índice TIOBE, novembro de 2026:** "Delphi/Object Pascal" é o nº 19, com
  taxa de 0,78% (−1,28% em relação a um ano antes); era o nº 8 em novembro de
  2025 [10].
- **Stack Overflow Developer Survey 2026:** 1,9% de todos os respondentes
  (267 de 14.099) usaram Delphi [11].

Os dois números medem coisas diferentes: o TIOBE conta resultados de
mecanismos de busca, e a pesquisa do Stack Overflow conta os desenvolvedores
que responderam. Nenhum dos dois separa o Free Pascal ou o Lazarus. A página
do Pascal tem seus próprios números: [pascal/README.md](../pascal/README.md).

## Importância antes e agora

O Delphi tornou a programação visual, orientada a eventos, para Windows, com
uma linguagem compilada, muito mais rápida para muitos desenvolvedores [6]. O
Free Pascal e o Lazarus mantêm o dialeto Delphi e seu modelo de componentes
disponíveis como software livre [2][8]. Os exemplos aqui os utilizam, de modo
que são compilados com uma toolchain gratuita.

## Comparação entre as categorias

As duas categorias compartilham as regras do código-fonte Pascal. A `cli` é um
programa de console (`WriteLn`). A `desktop` é um projeto Lazarus (`hello.lpi`,
`hello.lpr`) que abre uma janela por meio da LCL. Veja
[cli/README.md](cli/README.md) e [desktop/README.md](desktop/README.md).

## Por que não há versão web

Nenhuma versão web é implementada. O Delphi é conhecido por seu construtor
visual de formulários para programas desktop do Windows [6]; por isso, esta
pasta mostra um programa de console e um formulário desktop, os dois tipos que
o Free Pascal e o Lazarus compilam aqui [2][8].

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos da linguagem vêm do Free Pascal Reference Guide
[12], que descreve a linguagem Pascal como o compilador usado aqui (Free Pascal
em modo Delphi) a implementa, do Free Pascal User's Guide [2], da página de
aniversário do Delphi da Embarcadero [4] e da página inicial do Free Pascal
[9]. As páginas de documentação da Embarcadero não puderam ser lidas por
requisições automatizadas, então os fatos sobre o próprio Embarcadero Delphi
se limitam a [4]. "Não declarado" significa "não encontrado nas páginas
lidas". A
[página de comparação](../../docs/expressiveness.md) põe esta linguagem ao lado
das outras.

**Bom para:** construir rapidamente aplicativos desktop e mobile com um ambiente visual, nas palavras do fornecedor: "Rapid application development is a core philosophy behind Delphi and is infused into every aspect of the development tool." [4] Guia: [Aplicativos mobile e desktop](../../docs/which-language.md#mobile-and-desktop-apps), [Sistemas legados e comerciais](../../docs/which-language.md#legacy-and-business-systems).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "The R&D team at Borland Software Corporation which included Anders Hejlsberg, Gary Whizin, Chuck Jazdzewski, Dave Scofield, Allen Bauer, Hank Cox, Marc Cousineau, and Ray Kaestner released Delphi and changed the software development world forever." [4] Versão atual: "Delphi 13.2 (September 2026)" [4]. O repositório compila com Free Pascal: "Version 3.2.2 is the latest stable version of Free Pascal." [9] Licença do Free Pascal: "The packages and runtime library come under a modified Library GNU Public License to allow the use of static libraries when creating applications." [9] Licença do Delphi e um padrão para o Delphi: não declarados pelas fontes oficiais. Modo Delphi: "Delphi compatibility mode. In this mode, the compiler tries to resemble the Delphi compiler as best as it can: Most Delphi 7 and above features are implemented." [2] |
| 2 | Nível de abstração | "Variables are explicitly named memory locations with a certain type." [12] Existem saltos: "A label is a name for a location in the source code to which can be jumped to from another location with a goto statement." [12] Instruções e expressões são capítulos separados: "A simple statement cannot be decomposed in separate statements." [12] Trabalho com coleções inteiras: "When static array-type variables are assigned to each other, the contents of the whole array is copied." [12] "The following operations on sets can be performed with operators: union, difference, symmetric difference, inclusion and intersection." [12] A referência não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "Procedural." [12] "Free Pascal supports object oriented programming." [12] "Strongly typed." [12] Compilada: "Free Pascal is a 32- and 64-bit Pascal compiler." [2] Verificação estática ou dinâmica não é declarada com essas palavras; relacionado: "If no such function is found, a compiler error is generated." [12] A inferência de tipos não é descrita. |
| 5 | Onde é usada e por quê | "Object Pascal is the core language at the heart of the Delphi development environment." [4] "Rapid application development is a core philosophy behind Delphi and is infused into every aspect of the development tool." [4] Números de adoção: ver Uso no mercado hoje. |
| 7 | Ecossistema | A página inicial do Free Pascal lista Packages, Wiki, Forum, Documentation, Bug tracker e Mailing Lists [9]. Gerenciador de pacotes e páginas de comunidade da Embarcadero: não declarados pelas fontes oficiais nas páginas lidas. |
| 8 | Valor didático | Nossa leitura: o estudante vê que Pascal coloca a ocultação na unit (uma parte de interface e uma parte de implementação) [12], que genéricos, sobrecarga de operadores e registros variantes fazem parte do dialeto [12], e que o dialeto Delphi é um modo do compilador, não uma linguagem separada [2], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | Implementações [cli](cli/) e [desktop](desktop/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como uma contagem de lugares editados. Pesquisados os capítulos da referência sobre classes, interfaces, genéricos e units [12]. |
| E2 Extensão | Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes da execução. Pesquisados os mesmos capítulos. |
| E3 Modelagem de domínio | A referência lista o que existe: "Free Pascal supports fixed records and records with variant parts." [12] Classes, interfaces e genéricos têm capítulos próprios [12]. |
| E4 Ocultação de informação | "The interface part declares all identifiers that must be exported from the unit." [12] "Strict Private All fields and methods that are in a strict private block, can only be accessed from methods of the class itself." [12] "Private All fields and methods that are in a private block, can only be accessed in the module (i. e. unit) that contains the class definition." [12] |
| E5 Notação | "Operator overloading is, in essence, a powerful notational tool; but it is also not more than that, since the same results can be obtained with regular function calls." [12] Conjuntos têm operadores [12]. Estilo: "Easy syntax, rather verbose, yet easy to read." [12] |
| E6 Concorrência | Não declarado pelas fontes oficiais como um modelo na referência da linguagem. A única regra encontrada: "For a program which uses threads, the variables can be really global, i. e. the same for all threads, or thread-local: this means that each thread gets a copy of the variable." [12] Se estado nomeado junto com concorrência é arriscado: não declarado. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: sim: "This means that it is possible to define the action of some operators on self-defined types, and thus allow the use of these types in mathematical expressions." [12] Genéricos: sim: "Generics are templates for generating other types." [12] Tipos de valor: não declarado pelas fontes oficiais. Palavras do usuário que se parecem com as embutidas: não declarado. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macro ou de extensão de sintaxe para o programador é declarado. A referência chama sua própria implementação de genéricos de uma macro que o compilador reexecuta [12], o que não é um recurso para o programador. |
| E8 Preço e válvulas de escape | Custo: não declarado como uma troca. Saídas de emergência: "The external modifier can be used to declare a function that resides in an external object file." [12] Assembler inline: "The following is an example of assembler inclusion in Pascal code." [12] "Free Pascal treats pointers much the same way as C does." [12] Sobre velocidade, o fornecedor declara uma afirmação de tempo de compilação: "The Object Pascal compiler can compile over a million lines of code in only a few seconds in some cases." [4] |

**Escala de evidência:** cada célula vem do Free Pascal Reference Guide, do
Free Pascal User's Guide e das duas páginas de projeto listadas acima, lidos em
2026-12-02; a documentação da Embarcadero não pôde ser lida. Quatorze das 25
células de conceitos são "não declarado pelas fontes oficiais".

**Percepções**

1. "The variant part must be last in the record." [12]
   Nossa leitura: uma união com tag é parte da declaração do registro, não um
   tipo separado.
2. "Strict Private All fields and methods that are in a strict private block, can only be accessed from methods of the class itself." [12]
   Nossa leitura: a ocultação funciona em dois níveis, a unit e a seção da
   classe.
3. "They are implemented as a kind of macro which is stored in the unit files that the compiler generates" [12]
   Nossa leitura: os genéricos são expandidos pelo compilador quando um tipo é
   especializado.

**Use quando / evite quando:** use para construir aplicativos rapidamente com
um ambiente visual: "The Ultimate IDE For Creating Cross-Platform, Natively
Compiled Apps" [4]. O projeto não declara nenhum não-objetivo; o limite mais
próximo do compilador usado aqui é: "Unlike Delphi, Free Pascal does not support the keyword
Packed for all structured types." [12]

## Fontes

1. Free Pascal Reference Guide, chapter 6 "Classes" (the Delphi approach to object-oriented programming). Free Pascal. <https://www.freepascal.org/docs-html/ref/refch6.html> (acessado em 2026-11-20)
2. Free Pascal User's Guide, compiler modes (Delphi mode). Free Pascal. <https://gitlab.com/freepascal.org/fpc/documentation/-/blob/main/tex/user.tex> (acessado em 2026-11-10)
3. David Intersimone, "Celebrating the 30th Anniversary of Delphi Version 1.0's Launch", Embarcadero blog, 14 February 2025. <https://blogs.embarcadero.com/celebrating-the-30th-anniversary-of-delphi-version-1-0s-launch/> (acessado em 2026-11-20)
4. Celebrating Delphi's anniversary (the Borland team that released Delphi). Embarcadero. <https://delphi.embarcadero.com/> (acessado em 2026-11-20)
5. "Microsoft's Anders Hejlsberg Receives Prestigious Excellence in Programming Award", Microsoft News, 11 April 2001. <https://news.microsoft.com/source/2001/04/11/microsofts-anders-hejlsberg-receives-prestigious-excellence-in-programming-award/> (acessado em 2026-11-20)
6. Tim Anderson, "25 years of Delphi", The Register, 14 February 2020 (secondary source). <https://www.theregister.com/software/2020/02/14/25-years-of-delphi-and-no-oracle-in-sight-not-a-visual-basic-killer-but-hard-to-kill/360875> (acessado em 2026-11-20)
7. Delphi product page (Delphi 13.2, FireMonkey platforms, Community Edition). Embarcadero. <https://www.embarcadero.com/products/delphi> (acessado em 2026-11-20)
8. Lazarus home page (Lazarus 4.8, Free Pascal 3.2.2). Lazarus. <https://www.lazarus-ide.org/> (acessado em 2026-11-10)
9. Free Pascal home page (version 3.2.2 as the latest stable release). Free Pascal. <https://www.freepascal.org/> (acessado em 2026-11-10)
10. TIOBE Index for November 2026 (Delphi/Object Pascal). TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-20)
11. 2026 Stack Overflow Developer Survey: programming languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
12. Free Pascal Reference Guide, version 3.2.2. Michael Van Canneyt. Free Pascal. <https://www.freepascal.org/docs-html/ref/ref.html> (acessado em 2026-12-02)
