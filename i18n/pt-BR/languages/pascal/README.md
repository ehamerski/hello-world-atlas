---
source: languages/pascal/README.md
source_sha: 7ccc487be255fd1c57dc03e372f21dcd001c11e3
---
# Pascal

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo (procedural, estruturado). Niklaus Wirth projetou
a Pascal "both as a convenient basis to teach programming and as an efficient
tool to write large programs" [1] (tradução livre: "tanto como uma base
conveniente para ensinar programação quanto como uma ferramenta eficiente
para escrever programas grandes"). O Object Pascal, o dialeto do Delphi e do
Lazarus, acrescenta a orientação a objetos: o modo `objfpc` do Free Pascal
"includes classes, interfaces and exceptions" [2] (tradução livre: "inclui
classes, interfaces e exceções").

Veja também: [paradigmas](../../docs/paradigms.md#imperative) (como este
paradigma se compara aos demais) e [comparações](../../docs/comparisons.md)
(esta linguagem lado a lado com as outras linguagens).

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Free Pascal (modo ISO 7185) | ✅ |
| desktop | [desktop/](desktop/) | Lazarus LCL (`lazbuild`) | ✅ |
| web | – | não implementada, veja [Por que não há versão web](#por-que-não-há-versão-web) | – |

## História
A Pascal vem da ETH Zürich. Niklaus Wirth "became Professor of
Informatics at ETH Zurich" em 1968 [3] (tradução livre: "tornou-se professor
de Informática na ETH Zurique") e "developed the languages Pascal
between 1968 and 1970" [4] (tradução livre: "desenvolveu as linguagens
Pascal entre 1968 e 1970"). Seu relatório *The Programming Language Pascal*
é datado de novembro de 1970 [1]. Ele explica o objetivo: "emphasis was
placed on keeping the number of fundamental concepts reasonably small"
(tradução livre: "deu-se ênfase a manter razoavelmente pequeno o número de
conceitos fundamentais"), e informa a existência de um compilador funcional:
"A one-pass compiler has been constructed for
the CDC 6000 computer family; it is expressed entirely in terms of Pascal
itself" [1] (tradução livre: "Foi construído um compilador de uma passagem
para a família de computadores CDC 6000; ele é expresso inteiramente em
termos da própria Pascal").

A Pascal passou então para os computadores pessoais. "Turbo Pascal was
introduced by Borland in November 1983" [5] (tradução livre: "O Turbo Pascal
foi lançado pela Borland em novembro de 1983"), e o sucessor orientado a
objetos da Borland, o Delphi, veio em seguida: "Delphi 1 (Feb 14, 1995)" [6]
(tradução livre: "Delphi 1 (14 de fev. de 1995)"). A ISO também
padronizou a Pascal como ISO 7185 (Pascal Padrão) e ISO/IEC 10206
(Pascal Estendido). O Free Pascal tem um modo de compatibilidade para cada
um deles [2][7].

Os compiladores livres vieram depois. "Free Pascal was started by Florian
Klämpfl, Germany" (tradução livre: "O Free Pascal foi iniciado por Florian
Klämpfl, Alemanha"), com "06/1993: project start" (tradução livre: "06/1993:
início do projeto") e "07/2000: 1.0 released" [8] (tradução livre: "07/2000:
1.0 lançado"). "Lazarus was started in February of 1999" [9] (tradução livre:
"O Lazarus foi iniciado em fevereiro de 1999") para dar ao Free Pascal uma
IDE e uma biblioteca de componentes semelhantes às do Delphi. O Lazarus 1.0
foi anunciado em 2012-08-29 [10].

Wirth recebeu o Prêmio Turing da ACM de 1984 "for developing a sequence of
innovative computer languages Euler, Algol-W, Pascal, and Modula" [4]
(tradução livre: "por desenvolver uma sequência de linguagens de computador
inovadoras: Euler, Algol-W, Pascal e Modula"). Ele
"died on 1 January 2024, just weeks before his 90th birthday" [11] (tradução
livre: "faleceu em 1º de janeiro de 2024, poucas semanas antes de seu
90º aniversário").

## Marcos
| Data | Marco | Fonte |
|---|---|---|
| 1968–1970 | Wirth desenvolve a Pascal na ETH Zürich | [3][4] |
| 1970-11 | *The Programming Language Pascal* (relatório); primeiro compilador para o CDC 6000 | [1] |
| 1983-11 | Turbo Pascal, da Borland | [5] |
| 1984 | Prêmio Turing da ACM a Niklaus Wirth | [4][11] |
| 1993-06 | Início do projeto Free Pascal | [8] |
| 1995-02-14 | Delphi 1 (Object Pascal, formulários visuais) | [6] |
| 1999-02 | Início do projeto Lazarus | [9] |
| 2000-07 | Free Pascal 1.0 | [8] |
| 2012-08 | Lazarus 1.0 | [10] |
| 2021-05 | Free Pascal 3.2.2, ainda a versão estável mais recente; usada nas duas pastas aqui | [12] |
| 2026-06-11 | Lazarus 4.8, usado em [desktop](desktop/) | [13] |

## Uso de mercado hoje
Cada número abaixo traz sua data e sua fonte. Eles mudam todos os anos.

- **Índice TIOBE, outubro de 2026:** "Delphi/Object Pascal" ocupa a 19ª
  posição, com uma avaliação de 0,83%. Ocupava a 9ª em outubro de 2025 [14].
  O TIOBE não tem uma entrada separada para "Pascal" entre as 20 primeiras.
- **Stack Overflow Developer Survey 2026:** 1,9% de todos os respondentes
  usaram Delphi (267 respondentes). A Pascal não consta separadamente [15].

Os dois números medem coisas diferentes: o TIOBE conta resultados de
mecanismos de busca, e a pesquisa do Stack Overflow conta os desenvolvedores
que a responderam. Ambas as fontes reportam o Delphi, o produto comercial de
Object Pascal, e os números acima não distinguem o Free Pascal nem o
Lazarus.

## Importância antes e agora
- **Antes (décadas de 1970 a 1990):** a Pascal foi criada para o ensino [1].
  A ETH afirma que Wirth "achieved world fame by developing the Pascal
  programming language" [11] (tradução livre: "alcançou fama mundial ao
  desenvolver a linguagem de programação Pascal"). O Turbo Pascal e depois o
  Delphi a levaram aos programadores de PC [5][6].
- **Agora:** o Free Pascal é "a mature, versatile, open source Pascal
  compiler" [12] (tradução livre: "um compilador Pascal maduro, versátil e de
  código aberto"), e o Lazarus descreve seu alcance como "file browsers,
  image viewers, database applications, graphics editing software, games, 3D
  software, medical analysis software or any other type of software" [13]
  (tradução livre: "navegadores de arquivos, visualizadores de imagens,
  aplicações de banco de dados, software de edição gráfica, jogos, software
  3D, software de análise médica ou qualquer outro tipo de software"). O ramo
  comercial, o Delphi, é o que as pesquisas medem [14][15].
- **No ensino:** as duas pastas mostram duas formas da Pascal. A pasta
  [cli](cli/) usa a linguagem pequena e rigorosa do relatório de 1970 (modo
  ISO 7185); a pasta [desktop](desktop/) usa o Object Pascal no estilo
  Delphi, com classes, units e um arquivo de projeto de formulário.

## Comparação entre as categorias
| | [cli](cli/) | [desktop](desktop/) |
|---|---|---|
| Dialeto | Pascal Padrão ISO 7185 (`-Miso`) | Object Pascal (`{$mode objfpc}{$H+}`) |
| Compilação | `fpc` em um único arquivo | `lazbuild` em um projeto Lazarus, que chama o `fpc` |
| Arquivos-fonte | `hello.pas` | `hello.lpi`, `hello.lpr`, `mainunit.pas`, `mainunit.lfm` |
| Biblioteca | apenas a biblioteca de runtime do Free Pascal | a LCL (Lazarus Component Library) |
| Como termina | após a última instrução | quando a janela é fechada (laço de eventos) |
| Primeira compilação na máquina de desenvolvimento | menos de 1 segundo | cerca de 50 segundos (a LCL é compilada uma vez) |

Em comparação com as outras linguagens: a Pascal marca blocos com
`begin ... end`, como a [Ada cli](../ada/cli/), ao passo que C, Java e Go
usam chaves. Suas palavras-chave não diferenciam maiúsculas de minúsculas,
como as do Fortran e do COBOL. Sua versão desktop descreve a janela em um
arquivo de texto separado (`mainunit.lfm`), como faz o
[Node.js desktop](../node/desktop/) com `index.html`; as versões desktop em
[C](../c/desktop/) e [C#](../csharp/desktop/) constroem a janela no código.

## Por que não há versão web
Este repositório não tem versão web da Pascal. Uma categoria só é mantida se
existir para ela uma toolchain mantida, de uso comum e razoavelmente simples
em todas as plataformas-alvo.

A programação web em Pascal é possível, mas nenhuma das opções abaixo é uma
pilha web de uso comum, e por isso este repositório deixa a categoria web de
fora. As opções são:
- **fcl-web**, parte do Free Pascal: "Web(app) related parts of Free
  Component Libraries (FCL), FPC's OOP library" [16] (tradução livre: "partes
  relacionadas a Web(app) das Free Component Libraries (FCL), a biblioteca
  OOP do FPC"). Ela acompanha o FPC.
- **pas2js**, também do projeto Free Pascal: "an open source Pascal to
  JavaScript transpiler" [17] (tradução livre: "um transpilador de Pascal
  para JavaScript de código aberto"), para o lado do navegador, e não para
  servidor.
- **Frameworks de terceiros**, como o Brook ("Microframework which helps to
  develop web Pascal applications", em tradução livre: "Microframework que
  ajuda a desenvolver aplicações web em Pascal") [18] e o mORMot 2 (uma
  "RTL/ToolBox in modern Object Pascal, up to a Client-Server ORM/SOA/MVC
  Framework", em tradução livre: "RTL/ToolBox em Object Pascal moderno, até
  um framework cliente-servidor ORM/SOA/MVC") [19], são projetos separados,
  instalados sobre o Free Pascal.
- **Uso:** a Pascal como um todo ocupa a 19ª posição no TIOBE e é usada por
  1,9% dos respondentes do Stack Overflow 2026 (como Delphi) [14][15]; assim,
  os frameworks web em Pascal atendem a uma pequena parcela dos
  desenvolvedores.

A Pascal mantém, portanto, as versões cli e desktop, nas quais o Free Pascal
e o Lazarus são as ferramentas livres padrão.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos da linguagem vêm do Free Pascal Reference Guide
[20], que descreve a linguagem Pascal como o compilador usado aqui (Free
Pascal 3.2.2) a implementa. O guia cobre o dialeto Object Pascal da pasta
[desktop](desktop/); a pasta [cli](cli/) usa o modo ISO 7185, que o User's
Guide [21] descreve. Outros fatos vêm do Programmer's Guide [22], da referência
da Run-Time Library [23], da página inicial do Free Pascal [12], do FAQ [8] e
da wiki [24], da página da IEEE Computer Society sobre Niklaus Wirth [4] e da
página do Lazarus [9]. O texto da ISO 7185 é pago e não foi lido, e o relatório
original de 1970 é uma imagem digitalizada que não pôde ser lida como texto.
"Não declarado" significa "não encontrado nas páginas lidas".
A [página de comparação](../../docs/expressiveness.md) põe esta linguagem ao
lado das outras.

**Bom para:** ensinar programação, nas palavras do projeto: "Easy syntax, rather verbose, yet easy to read. Ideal for teaching." [20] Guia: [Ensino de programação para iniciantes](../../docs/which-language.md#teaching-first-programming).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "The language Pascal was originally designed by Niklaus Wirth around 1970." [20] "in 1968 he joined ETH Zurich, where he developed the languages Pascal between 1968 and 1970 and Modula-2 between 1979 and 1981." [4] O compilador usado aqui: "Free Pascal was started by Florian Klämpfl, Germany" [8]. Versão atual: "Version 3.2.2 is the latest stable version of Free Pascal." [12] Licença do Free Pascal: "The packages and runtime library come under a modified Library GNU Public License to allow the use of static libraries when creating applications." [12] Licença da linguagem: não declarada pelas fontes oficiais. Padrão: "ISO Standard Pascal, ISO 7185 mode. In this mode, the compiler complies with the requirements of level 0 and level 1 of ISO/IEC 7185." [21] |
| 2 | Nível de abstração | "Variables are explicitly named memory locations with a certain type." [20] Existem saltos: "A label is a name for a location in the source code to which can be jumped to from another location with a goto statement." [20] Instruções e expressões são capítulos separados: "A simple statement cannot be decomposed in separate statements." [20] Trabalho com coleções inteiras: "When static array-type variables are assigned to each other, the contents of the whole array is copied." [20] "The following operations on sets can be performed with operators: union, difference, symmetric difference, inclusion and intersection." [20] A referência não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "Procedural." [20] "Free Pascal supports object oriented programming." [20] "Strongly typed." [20] Compilada: "Free Pascal is a 32- and 64-bit Pascal compiler." [21] As verificações acontecem nos dois momentos: "The type of this data must be known at compile time." [20] "Trying to access an element with an index that is outside the declared range will generate a run-time error (if range checking is on)." [20] Inferência de tipos: não declarada pelas fontes oficiais. |
| 5 | Onde é usada e por quê | "Easy syntax, rather verbose, yet easy to read. Ideal for teaching." [20] "Free Pascal is a mature, versatile, open source Pascal compiler." [12] "Lazarus is a Delphi compatible cross-platform IDE for Free Pascal." [9] Números de adoção: ver Uso de mercado hoje. |
| 7 | Ecossistema | Pacotes: "Fppkg is the Free Pascal package manager." [24] Biblioteca padrão: o Free Pascal "consists of several parts : 1. The compiler program itself. 2. The Run-Time Library (RTL). 3. The packages." [21] A página inicial lista Wiki, Forum, Documentation, Bug tracker e Mailing Lists [12]. Regras de governança: não declaradas pelas fontes oficiais nas páginas lidas. |
| 8 | Valor didático | Nossa leitura: o estudante vê que Pascal coloca a ocultação na unit (uma parte de interface e uma parte de implementação) [20], que um registro pode ter uma parte variante escolhida por uma tag [20], e que um compilador oferece dois dialetos por meio de modos, ISO 7185 para a pasta cli e Object Pascal para a pasta desktop [21], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | Implementações [cli](cli/) e [desktop](desktop/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como uma contagem de lugares editados. Pesquisados os capítulos da referência sobre classes, interfaces, genéricos e units [20]. |
| E2 Extensão | Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes da execução. Pesquisados os mesmos capítulos. |
| E3 Modelagem de domínio | A referência lista o que existe: "Free Pascal supports fixed records and records with variant parts." [20] Classes, interfaces e genéricos têm capítulos próprios [20]. |
| E4 Ocultação de informação | "The interface part declares all identifiers that must be exported from the unit." [20] "Strict Private All fields and methods that are in a strict private block, can only be accessed from methods of the class itself." [20] "Private All fields and methods that are in a private block, can only be accessed in the module (i. e. unit) that contains the class definition." [20] |
| E5 Notação | "Operator overloading is, in essence, a powerful notational tool; but it is also not more than that, since the same results can be obtained with regular function calls." [20] Conjuntos têm operadores [20], e "There is only one dynamic array operator: +." [20] Estilo: "Easy syntax, rather verbose, yet easy to read." [20] Aritmética elemento a elemento sobre arrays numéricos: não declarada pelas fontes oficiais. |
| E6 Concorrência | O modelo são threads da run-time library: "BeginThread starts a new thread and executes ThreadFunction in the new thread." [23] A linguagem tem uma construção para isso: "There is a language construct available for thread-local storage ( ThreadVar )" [22]. As variáveis globais são compartilhadas por padrão: "For a program which uses threads, the variables can be really global, i. e. the same for all threads, or thread-local: this means that each thread gets a copy of the variable." [20] "When programming threads, it is sometimes necessary to avoid concurrent access to certain resources, or to avoid having a certain routine executed by two threads." [22] "The programmer must make sure that the data is accessible from the thread and does not go out of scope before the thread has accessed it." [22] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: sim: "This means that it is possible to define the action of some operators on self-defined types, and thus allow the use of these types in mathematical expressions." [20] Genéricos: sim: "Generics are templates for generating other types." [20] Tipos de valor: não declarado pelas fontes oficiais além dos parâmetros por valor: "When parameters are declared as value parameters, the procedure gets a copy of the parameters that the calling statement passes." [20] Palavras do usuário que se parecem com as embutidas: "Class, record and type helpers can be used to add methods to an existing class, record or simple type, without making a derivation of the class or re-declaring the record." [20] |
| E7b Crescimento: regras de significado | O compilador tem macros de texto, desligadas por padrão: "any occurrence of the macro in the pascal source will be replaced with the value of the macro (much like the macro support in the C preprocessor)" [22]. A referência descreve os genéricos como uma reexecução do lado do compilador: "They are implemented as a kind of macro which is stored in the unit files that the compiler generates, and which is replayed as soon as a generic class is specialized." [20] |
| E8 Preço e válvulas de escape | "By default, pascal types are unmanaged. That means that variables must be explicitly initialized, finalized, memory allocated and so on." [20] "Free Pascal treats pointers much the same way as C does." [20] O Programmer's Guide lista um custo de velocidade: "Do not use ansistrings, widestrings and exception support, as these require a lot of code overhead." [22] Saídas de emergência: "The external modifier can be used to declare a function that resides in an external object file." [20] "Free Pascal supports the use of assembler in code, but not inline assembler macros." [20] A verificação de faixa pode ser desligada: "(if range checking is on)" [20]. |

**Escala de evidência:** cada célula vem do Free Pascal Reference Guide, do
User's Guide, do Programmer's Guide, da referência da Run-Time Library e das
páginas de projeto listadas acima, lidos em 2026-12-02. Nove das 25 células de
conceitos são "não declarado pelas fontes oficiais".

**Percepções**

1. "The variant part must be last in the record." [20]
   Nossa leitura: uma união com tag é parte da declaração do registro, não um
   tipo separado.
2. "Strict Private All fields and methods that are in a strict private block, can only be accessed from methods of the class itself." [20]
   Nossa leitura: a ocultação funciona em dois níveis, a unit e a seção da
   classe.
3. "This requires that the sources be compiled in macpas or ISO mode, or that the nestedprocvars modeswitch be activated" [20]
   Nossa leitura: um procedimento aninhado só pode ser guardado em uma variável
   procedural sob um modo ou chave, e o modo ISO é um deles, então o dialeto
   estrito da pasta cli tem este recurso; o manual não diz se o valor pode
   sobreviver ao procedimento que o contém.

**Use quando / evite quando:** use para ensinar: "Ideal for teaching." [20]
O projeto não declara nenhum não-objetivo; o limite mais próximo é: "Do not use ansistrings,
widestrings and exception support, as these require a lot of code overhead." [22]

## Fontes

1. Niklaus Wirth, *The Programming Language Pascal*, ETH Zürich, November 1970 (second edition July 1971). ETH Research Collection, DOI 10.3929/ethz-a-004150844. <https://www.research-collection.ethz.ch/server/api/core/bitstreams/8bd8f312-3c90-4bc5-9081-63943ff3902a/content> (acessado em 2026-11-01)
2. Free Pascal User's Guide, compiler modes, LaTeX source. Free Pascal, GitLab. <https://gitlab.com/freepascal.org/fpc/documentation/-/blob/main/tex/user.tex> (acessado em 2026-11-01)
3. Niklaus Wirth (profile). IEEE Computer Society. <https://www.computer.org/profiles/niklaus-wirth> (acessado em 2026-11-01)
4. Niklaus Wirth (Computer Pioneers). IEEE Computer Society History. <https://history.computer.org/pioneers/wirth.html> (acessado em 2026-11-01)
5. Turbo Pascal turns 40. Embarcadero blog. <https://blogs.embarcadero.com/turbo-pascal-turns-40/> (acessado em 2026-11-01)
6. The long and winding road to today's Delphi: happy 29th birthday. Embarcadero blog. <https://blogs.embarcadero.com/the-long-and-winding-road-to-todays-delphi-happy-29th-birthday/> (acessado em 2026-11-01)
7. `fpc -h`, a ajuda de linha de comando do Free Pascal 3.2.2 (`-Miso` "ISO 7185 mode", `-Mextendedpascal` "ISO 10206 mode"; executado na máquina de desenvolvimento, 2026-11-01).
8. Free Pascal FAQ (history). Free Pascal. <https://www.freepascal.org/faq.html> (acessado em 2026-11-01)
9. About Lazarus. Lazarus. <https://www.lazarus-ide.org/index.php?page=about> (acessado em 2026-11-01)
10. [Lazarus] Lazarus 1.0 Release (mailing list, 2012-08-29). Lazarus. <https://lists.lazarus-ide.org/pipermail/lazarus/2012-August/206047.html> (acessado em 2026-11-01)
11. Computer pioneer Niklaus Wirth has died. ETH Zürich News, January 2024. <https://ethz.ch/en/news-and-events/eth-news/news/2024/01/computer-pioneer-niklaus-wirth-has-died.html> (acessado em 2026-11-01)
12. Free Pascal (home page: "Version 3.2.2 is the latest stable version of Free Pascal", release news May 2021). <https://www.freepascal.org/> (acessado em 2026-11-01)
13. Lazarus home page (description, news "Lazarus Bugfix Release 4.8 - June 11, 2026"). Lazarus. <https://www.lazarus-ide.org/> (acessado em 2026-11-01)
14. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-01)
15. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-01)
16. fcl-web `fpmake.pp` (package description). Free Pascal, GitLab. <https://gitlab.com/freepascal.org/fpc/source/-/blob/main/packages/fcl-web/fpmake.pp> (acessado em 2026-11-01)
17. pas2js README. Free Pascal, GitLab. <https://gitlab.com/freepascal.org/fpc/pas2js/-/blob/main/README.md> (acessado em 2026-11-01)
18. risoflora/brookframework. GitHub. <https://github.com/risoflora/brookframework> (acessado em 2026-11-01)
19. synopse/mORMot2. GitHub. <https://github.com/synopse/mORMot2> (acessado em 2026-11-01)
20. Free Pascal Reference Guide, version 3.2.2. Michael Van Canneyt. Free Pascal. <https://www.freepascal.org/docs-html/ref/ref.html> (acessado em 2026-12-02)
21. Free Pascal User's Guide, version 3.2.2 (modos do compilador). Free Pascal. <https://www.freepascal.org/docs-html/user/user.html> (acessado em 2026-12-02)
22. Free Pascal Programmer's Guide, version 3.2.2 (macros, threads, dicas para código mais rápido). Free Pascal. <https://www.freepascal.org/docs-html/prog/prog.html> (acessado em 2026-12-02)
23. Free Pascal Run-Time Library reference, unit System: BeginThread. Free Pascal. <https://www.freepascal.org/docs-html/rtl/system/beginthread.html> (acessado em 2026-12-02)
24. Fppkg. FPC/Lazarus wiki. <https://wiki.freepascal.org/fppkg> (acessado em 2026-12-02)
