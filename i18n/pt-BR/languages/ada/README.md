---
source: languages/ada/README.md
source_sha: 58807c54e004ae5be4f73f8b54c49618fb2f2d12
---
# Ada

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo, com módulos (pacotes) e, desde o Ada 95,
programação orientada a objetos. A Ada Resource Association afirma que o
Ada 95 tornou a Ada "the world's first internationally standardized object
oriented language" [1] (tradução livre: "a primeira linguagem orientada a
objetos padronizada internacionalmente no mundo"). A Ada é usada onde o
software precisa ser seguro ("These applications require a high degree of
safety" [10], em tradução livre: "Essas aplicações exigem um alto grau de
segurança"), e seu compilador realiza muitas verificações: na versão
[cli](cli/), até um nome de procedimento escrito incorretamente é
reportado com uma sugestão de correção.

Veja também: [paradigmas](../../docs/paradigms.md#imperative) (como este
paradigma se compara aos demais) e [comparações](../../docs/comparisons.md)
(esta linguagem lado a lado com as outras linguagens).

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | GNAT via Alire | ✅ |
| desktop | – | não implementada, veja [Por que não há versão desktop nem web](#por-que-não-há-versão-desktop-nem-web) | – |
| web | – | não implementada, mesma seção | – |

## História
A Ada foi encomendada pelo Departamento de Defesa dos Estados Unidos (DoD).
A introdução do Ada Reference Manual afirma: "The common high order language
program began in 1974. The requirements of the United States Department of
Defense were formalized in a series of documents" (tradução livre: "O
programa da linguagem comum de alto nível começou em 1974. Os requisitos do
Departamento de Defesa dos Estados Unidos foram formalizados em uma série de
documentos"), e "The Ada language
was designed in accordance with the final (1978) form of these
requirements, embodied in the Steelman specification" [2] (tradução livre:
"A linguagem Ada foi projetada de acordo com a forma final (1978) desses
requisitos, consubstanciada na especificação Steelman").

O projeto foi escolhido por concorrência: "After several rounds of competition
the winner was a team from France lead by Jean Ichbiah" [1] (tradução livre:
"Após várias rodadas de concorrência, a vencedora foi uma equipe da França
liderada por Jean Ichbiah"). O Reference Manual acrescenta: "The Ada design
team was led by Jean D. Ichbiah" [2] (tradução livre: "A equipe de projeto da
Ada foi liderada por Jean D. Ichbiah") e "The
Ada 83 language definition was developed by Cii Honeywell Bull and later
Alsys" [2] (tradução livre: "A definição da linguagem Ada 83 foi desenvolvida
pela Cii Honeywell Bull e, depois, pela Alsys"). O nome homenageia a
matemática do século XIX Ada Lovelace: "The decision was to name the language
in honor of Augusta Ada Byron, Countess of Lovelace" [1] (tradução livre: "A
decisão foi dar à linguagem o nome em homenagem a Augusta Ada Byron,
condessa de Lovelace"), escolha que o DoD fez "in 1979" [3] (tradução livre:
"em 1979").

O primeiro padrão, o Ada 83, foi publicado como padrão militar dos Estados
Unidos ("1983 Mil Std 1815 published (Ada 83)", em tradução livre: "Mil Std
1815 publicado em 1983 (Ada 83)") e adotado pela ISO em 1987 [4]. O Ada 95
acrescentou a orientação a objetos [1]. O Ada 2012 trouxe "pre- and
postconditions for subprograms, type invariants, and subtype predicates"
[5] (tradução livre: "pré e pós-condições para subprogramas, invariantes de
tipo e predicados de subtipo"), que permitem ao
programador escrever um contrato ao lado do código. A edição atual, o Ada
2022, "was published as ISO/IEC 8652:2023 in May 2023" [6] (tradução livre:
"foi publicada como ISO/IEC 8652:2023 em maio de 2023").

## Marcos
| Data | Marco | Fonte |
|---|---|---|
| 1974 | Começa o "common high order language program" do DoD | [2] |
| 1978 | Requisitos finais: a especificação Steelman | [2] |
| 1979 | A linguagem recebe o nome "Ada", em homenagem a Ada Lovelace (nascida em 1815-12-10) | [1][3] |
| 1983 | Ada 83: publicação do Mil Std 1815 | [4] |
| 1987 | A ISO adota o Ada 83 sem alterações como ISO 8652:1987 | [4] |
| 1995 | Ada 95 (ISO/IEC 8652:1995): "first internationally standardized object oriented language" (tradução livre: "primeira linguagem orientada a objetos padronizada internacionalmente") | [1][4] |
| 2007 | Ada 2005 (Emenda 1 ao Ada 95) | [4] |
| 2012 | Ada 2012 (ISO/IEC 8652:2012): contratos (pré e pós-condições) | [4][5] |
| 2023-05 | Ada 2022 publicado como ISO/IEC 8652:2023; a edição usada em [cli](cli/) | [6] |
| 2026-05-29 | Alire 2.1.1, o gerenciador de pacotes usado aqui | [7] |

## Uso de mercado hoje
Cada número abaixo traz sua data e sua fonte. Eles mudam todos os anos.

- **Índice TIOBE, outubro de 2026:** a Ada ocupa a 21ª posição, com uma
  avaliação de 0,82%, fora das 20 primeiras [8].
- **Stack Overflow Developer Survey 2026:** 1,2% de todos os respondentes da
  pergunta sobre linguagens de programação usaram Ada (172 de 14.099) [9].
- **Onde é usada:** "Specific domains seeing Ada usage include
  Aerospace & Defense, civil aviation, rail, and many others. These
  applications require a high degree of safety" [10] (tradução livre: "Os
  domínios específicos em que a Ada é usada incluem aeroespacial e defesa,
  aviação civil, ferrovias e muitos outros. Essas aplicações exigem um alto
  grau de segurança"). O ada-lang.io resume isso como "40 years of
  reliability in planes, trains, and satellites" [11] (tradução livre: "40
  anos de confiabilidade em aviões, trens e satélites").

Esses são percentuais pequenos em pesquisas gerais com desenvolvedores. O
uso da Ada se concentra nos domínios especializados citados acima, que uma
pesquisa geral alcança apenas em parte.

## Importância antes e agora
- **Antes (década de 1980):** a Ada era a "common high order language" do DoD
  [2] (tradução livre: "linguagem comum de alto nível"). Foi projetada a
  partir de requisitos escritos (Steelman [2]) por meio de uma concorrência
  [1], e não desenvolvida a partir de uma linguagem existente, e tornou-se
  um padrão militar em 1983 e um padrão ISO em 1987 [4].
- **Agora:** o foco em segurança continua no SPARK, que
  "is a subset of Ada, designed so that the code written in SPARK is
  amenable to automatic proof" [10] (tradução livre: "é um subconjunto da
  Ada, projetado para que o código escrito em SPARK seja passível de prova
  automática"). Os contratos do Ada 2012 [5] colocam as
  regras de um subprograma em sua declaração, onde o compilador e essas
  ferramentas podem verificá-las.
- **No ensino:** a Ada mostra o quanto um compilador pode verificar. Compare
  o Hello World com o de [C](../c/cli/hello.c): a Ada explicita onde termina
  cada bloco (`end Hello;`), nomeia o pacote de cada chamada
  (`Ada.Text_IO.Put_Line`) e tem uma etapa de ligação (bind) separada, que
  verifica se o programa inteiro é consistente antes da linkedição (veja o
  [passo a passo da cli](cli/README.md#step-by-step-walkthrough)).

## Comparação entre as categorias
A Ada tem aqui uma única categoria, cli, de modo que a comparação útil é com
as outras duas linguagens mais antigas deste repositório que compilam para um
executável nativo:

| | [COBOL cli](../cobol/cli/) | [Fortran cli](../fortran/cli/) | [Ada cli](cli/) |
|---|---|---|---|
| Instrução que imprime | `DISPLAY "Hello, World!".` | `print '(a)', "Hello, World!"` | `Ada.Text_IO.Put_Line ("Hello, World!");` |
| Estrutura do programa | 2 divisões (IDENTIFICATION, PROCEDURE) | `program hello` ... `end program hello` | `procedure Hello is begin ... end Hello;` |
| Comando de compilação | `cobc -x` (COBOL → C → código de máquina) | `gfortran` | `alr build` (GPRbuild: compilar, **ligar (bind)**, linkar) |
| Padrão usado | COBOL-85 (formato fixo) | Fortran 2008 (formato livre) | Ada 2022 |
| Biblioteca de runtime | `libcob`, carregada em tempo de execução | `libgfortran`, carregada em tempo de execução | incorporada ao executável |

## Por que não há versão desktop nem web
Este repositório não tem versão desktop nem web da Ada. Uma categoria só é
mantida se existir para ela uma toolchain mantida, de uso comum e
razoavelmente simples em todas as plataformas-alvo. Existem bibliotecas Ada
para ambas, e elas são mantidas, mas nenhuma se encaixa em "the most simple
and direct way" (tradução livre: "a forma mais simples e direta"):

- **Desktop: GtkAda** é, segundo a AdaCore, "Ada bindings for the GTK+
  graphical library" [12] (tradução livre: "bindings Ada para a biblioteca
  gráfica GTK+"). O crate dela no Alire afirma "This crate requires Gtk3+ >=
  3.24.24" [13] (tradução livre: "Este crate requer Gtk3+ >= 3.24.24"); assim,
  o estudante precisa primeiro instalar a biblioteca C GTK 3 e suas
  ferramentas de build em cada sistema operacional, antes do código Ada (a
  versão [C desktop](../c/desktop/) mostra o que a instalação do GTK envolve).
  É um binding para um toolkit em C, e não uma biblioteca de GUI própria da
  Ada.
- **Web: AWS (Ada Web Server)** "is a small yet powerful HTTP component to
  embed in any applications" [14] (tradução livre: "é um componente HTTP
  pequeno, porém poderoso, para incorporar em qualquer aplicação"). O crate
  dele no Alire depende de `gnatcoll`, `xmlada` e OpenSSL
  (`openssl >=1.1.0`) [15]: uma compilação muito maior que o próprio Hello
  World.
- **Adequação ao uso da linguagem:** a Ada é usada em sistemas embarcados e
  de segurança crítica, como "Aerospace & Defense, civil aviation,
  rail" [10] (tradução livre: "aeroespacial e defesa, aviação civil,
  ferrovias"), em que um programa de linha de comando ou embarcado é a forma
  típica.

Assim, o Hello World em Ada continua sendo um programa cli. As categorias
desktop e web aparecem com toolchains de uso comum nas outras linguagens
deste repositório (veja o [README da raiz](../../README.md)).

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o Ada vêm do Ada Reference Manual, 2022
Edition [16], de sua Introdução [2] e do Prefácio [6], da linha do tempo dos
padrões do Ada [4], do curso da AdaCore [10], da página inicial do ada-lang.io
[11] e da página inicial do Alire [17]. O Reference Manual é o texto oficial e
gratuito da linguagem; o texto do padrão ISO é pago e não foi lido. "Não
declarado" significa "não encontrado nas páginas lidas".
A [página de comparação](../../docs/expressiveness.md) coloca esta linguagem
ao lado das outras.

**Bom para:** software embarcado de tempo real e de missão crítica, nas palavras do projeto: "Ada is heavily used in embedded real-time systems, many of which are safety critical." [10] Guia: [Engenharia de software, do simples ao complexo](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Sistemas e embarcados](../../docs/which-language.md#systems-and-embedded).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "The Ada design team was led by Jean D. Ichbiah and has included Bernd Krieg-Brueckner, Brian A. Wichmann, Henry F. Ledgard, Jean-Claude Heliard, Jean-Loup Gailly, Jean-Raymond Abrial, John G.P. Barnes, Mike Woodger, Olivier Roubine, Paul N. Hilfinger, and Robert Firth." [2] A linha do tempo registra "1983 Mil Std 1815 published" [4]. Edição atual: "The draft standard was delivered to WG 9 in July 2021, and the Standard was published as ISO/IEC 8652:2023 in May 2023." [6] Padrão: "The International Standard for the programming language Ada is ISO/IEC 8652:2023(E)." [6] Licença da linguagem: não declarado pelas fontes oficiais. |
| 2 | Nível de abstração | "Ada was originally designed with three overriding concerns: program reliability and maintenance, programming as a human activity, and efficiency." [2] O estado vive em variáveis e o controle pode ser transferido: "An assignment statement changes the value of a variable." [2] Instruções e valores são separados: "A function is the means of invoking the computation of a value." [2] "The sequence of statements describes a sequence of actions to be performed." [2] Trabalho sobre coleções inteiras: "The logical operators on arrays are performed on a component-by-component basis on matching components (as for equality - see 4.5.2 ), using the predefined logical operator for the component type." [16] O manual não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "Tagged types and type extensions support object-oriented programming, based on inheritance with extension and run-time polymorphism via dispatching operations." [16] As unidades de programa incluem "task units (which define concurrent computations)" [2]. Os programas são compilados: "Most program units can be compiled separately." [2] "Since the type of a variable is invariant, compilers can ensure that operations on variables are compatible with the properties intended for objects of the type." [2] O curso da AdaCore diz "Very strong typing." e "there is almost no type inference." [10] |
| 5 | Onde é usada e por quê | "Ada is heavily used in embedded real-time systems, many of which are safety critical." [10] "Specific domains seeing Ada usage include Aerospace & Defense, civil aviation, rail, and many others." [10] O Reference Manual diz: "Ada is the result of a collective effort to design a common language for programming large scale and real-time systems." [2] Números de adoção: veja Uso de mercado hoje. |
| 7 | Ecossistema | Pacotes: "A catalog of ready-to-use Ada / SPARK libraries plus a command-line tool" [17]. Biblioteca padrão: "The predefined standard library packages provide facilities such as string manipulation, containers of various kinds (vectors, lists, maps, etc.), mathematical functions, random number generation, and access to the execution environment." [2] Padrão: "The Ada Working Group ISO/IEC JTC 1/SC 22/WG 9 is tasked by ISO with the work item to interpret and maintain the International Standard and to produce Technical Corrigenda, as appropriate." [6] |
| 8 | Valor didático | Nossa leitura: o estudante vê que a ocultação faz parte da sintaxe do pacote, com uma parte visível e uma parte privada [16], que um registro com variantes e um tipo marcado (tagged) são duas ferramentas diferentes [16], e que as verificações em tempo de execução fazem parte da linguagem e podem ser suprimidas [16], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como contagem de lugares editados. Pesquisados a Introdução e as cláusulas sobre tipos, pacotes e registros [2] [16]. |
| E2 Extensão | O manual declara um objetivo de projeto: "type extension and the hierarchical library enable a program to be modified while minimizing disturbance to existing tested and trusted components." [2] "the language offers support for separate compilation of program units in a way that facilitates program development and maintenance, and which provides the same degree of checking between units as within a unit." [2] Se um caso esquecido é encontrado antes da execução: não declarado pelas fontes oficiais. |
| E3 Modelagem de domínio | "Every object in the language has a type, which characterizes a set of values and a set of applicable operations." [2] O site do projeto acrescenta: "Model problems with typechecks and range constraints." [11] |
| E4 Ocultação de informação | "A package is the basic unit for defining a collection of logically related entities." [2] "Private types permit restricted views of a type." [2] "The first list of basic_declarative_item s of a package_specification of a package other than a generic formal package is called the visible part of the package." [16] "The optional list of basic_declarative_item s after the reserved word private (of any package_specification ) is called the private part of the package." [16] "Subprogram and package units can be compiled separately and arranged in hierarchies of parent and child units giving fine control over visibility of the logical properties and their detailed implementation." [2] |
| E5 Notação | Os operadores atuam sobre arranjos inteiros: "A slice denotes a one-dimensional array formed by a sequence of consecutive components of a one-dimensional array." [16] Os operadores podem ser sobrecarregados para tipos do usuário: "Operators, like other functions, may be overloaded." [16] "Additional aspects are specifiable to allow user-defined types to use constructs of the language, such as literals, aggregates, or indexing, normally reserved for particular language-defined categories of types, such as numeric types, record types, or array types." [2] Economia: "the syntax of the language avoids the use of encoded forms in favor of more English-like constructs." [2] Aritmética elemento a elemento sobre arranjos numéricos: não declarado pelas fontes oficiais. |
| E6 Concorrência | "A task unit is the basic unit for defining a task whose sequence of actions can be executed concurrently with those of other tasks." [2] "Simple mutual exclusion is provided automatically, and more elaborate sharing protocols can be defined." [2] "The primary means for intertask communication is provided by calls on entries and protected subprograms." [16] Sobre variáveis compartilhadas: "task interactions can be used to synchronize the actions of two or more logical threads of control to allow, for example, meaningful communication by the direct updating and reading of variables shared between them." [16] "The Global aspects, in particular, help to determine whether two constructs can safely execute in parallel." [6] Um aviso geral sobre estado nomeado junto com concorrência: não declarado pelas fontes oficiais. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: sim: "Operators, like other functions, may be overloaded." [16] Genéricos: sim: "A generic unit is a template , which can be parameterized, and from which corresponding (nongeneric) subprograms or packages can be obtained." [16] Tipos de valor: sim: "The value of a record object is a composite value consisting of the values of the components." [16] Palavras do usuário com aparência de palavras nativas: sim para literais e indexação [2], veja E5. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macros ou de extensão da sintaxe é declarado nas páginas lidas. "Aspect clauses can also be used to specify more abstract properties of program entities, such as the pre- and postconditions of a subprogram, or the invariant for a private type." [2] |
| E8 Preço e válvulas de escape | "Hence emphasis was placed on program readability over ease of writing." [2] "the rules of the language require that program variables be explicitly declared and that their type be specified." [2] As verificações podem ser desligadas, com um custo declarado: "If a given check has been suppressed, and the corresponding error situation occurs, the execution of the program is erroneous." [16] Válvulas de escape: "Specifying the Import aspect to have the value True is used to import an entity defined in a foreign language into an Ada program, thus allowing a foreign-language subprogram to be called from Ada, or a foreign-language variable to be accessed from Ada." [16] "An unchecked type conversion can be achieved by a call to an instance of the generic function Unchecked_Conversion." [16] Sobre velocidade: "No language can avoid the problem of efficiency." [2] |

**Escala de evidência:** todas as células vêm do Ada Reference Manual, 2022
Edition, e das páginas do projeto listadas acima, lidas em 2026-12-02. Onze das
25 células de conceito são "não declarado pelas fontes oficiais".

**Percepções**

1. "A record type with a variant_part specifies alternative lists of components." [16]
   Nossa leitura: um registro com variantes escolhe seus componentes por um
   discriminante, enquanto um tipo marcado (tagged) despacha em tempo de
   execução; o manual tem duas ferramentas para dois trabalhos.
2. "The declaration (in the visible part of a package) of a type as a private type or private extension serves to separate the characteristics that can be used directly by outside program units (that is, the logical properties) from other characteristics whose direct use is confined to the package (the details of the definition of the type itself)." [16]
   Nossa leitura: a ocultação é incorporada à sintaxe do pacote, não
   acrescentada por convenções de nomes.
3. "If a given check has been suppressed, and the corresponding error situation occurs, the execution of the program is erroneous." [16]
   Nossa leitura: as verificações em tempo de execução pertencem à linguagem, e
   desligá-las tem um custo que o manual declara.

**Use quando / evite quando:** use para software embarcado de tempo real e de
missão crítica: "Ada is heavily used in embedded real-time systems, many of
which are safety critical." [10] O projeto não declara nenhum não-objetivo; o
limite mais próximo é: "the programmer has to be much more explicit about typing in
Ada, because there is almost no type inference." [10]

## Fontes
1. Introduction to Ada, part 1 (history). Ada Information Clearinghouse (Ada Resource Association). <https://www.adaic.org/learn/materials/intro/part1/> (acessado em 2026-11-01)
2. Ada Reference Manual, 2022 Edition: Introduction (Language Summary, Acknowledgements). Ada Resource Association. <https://www.adaic.org/resources/add_content/standards/22rm/html/RM-0-2.html> (acessado em 2026-11-01)
3. Celebrating Ada Lovelace: The Pioneer of Programming. AdaCore press release. <https://www.adacore.com/press/celebrating-ada-lovelace-the-pioneer-of-programming> (acessado em 2026-11-01)
4. Ada Standards Timeline. Ada Information Clearinghouse. <https://www.adaic.org/ada-resources/standards/ada-standards-timeline/> (acessado em 2026-11-01)
5. Ada 2012. Ada Information Clearinghouse. <https://www.adaic.org/advantages/ada-2012/> (acessado em 2026-11-01)
6. Ada Reference Manual, 2022 Edition: Foreword. <https://www.adaic.org/resources/add_content/standards/22rm/html/RM-0-1.html> (acessado em 2026-11-01)
7. Alire releases, v2.1.1. GitHub, `alire-project/alire`. <https://github.com/alire-project/alire/releases/tag/v2.1.1> (acessado em 2026-11-01)
8. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-01)
9. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-01)
10. Introduction to Ada: Introduction. AdaCore (learn.adacore.com). <https://learn.adacore.com/courses/intro-to-ada/chapters/introduction.html> (acessado em 2026-11-01)
11. Ada Programming Language (home page). ada-lang.io. <https://ada-lang.io/> (acessado em 2026-11-01)
12. `AdaCore/gtkada`. GitHub. <https://github.com/AdaCore/gtkada> (acessado em 2026-11-01)
13. `gtkada` crate. Alire. <https://alire.ada.dev/crates/gtkada> (acessado em 2026-11-01)
14. `AdaCore/aws`. GitHub. <https://github.com/AdaCore/aws> (acessado em 2026-11-01)
15. `aws` crate. Alire. <https://alire.ada.dev/crates/aws> (acessado em 2026-11-01)
16. Ada Reference Manual, 2022 Edition (ISO/IEC 8652:2023), clauses 3.8, 3.9, 4.1.2, 4.5, 4.6, 5.2, 6.6, 7.1, 7.3, 9, 11, 12, 13.9, A.18 and B.1. Ada Resource Association. <https://www.adaic.org/resources/add_content/standards/22rm/html/RM-TOC.html> (acessado em 2026-12-02)
17. Alire home page. Alire project. <https://alire.ada.dev/> (acessado em 2026-12-02)
