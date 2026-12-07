---
source: languages/clipper/README.md
source_sha: 8c3988201121adece3c54ffefcf46a023c375791
---
# Clipper

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo (procedural), com tipagem dinâmica. Um programa
Clipper é um conjunto de procedimentos e funções que executam instruções em
ordem. A linguagem "is a superset of dBASE III+, and also shares some
features with C/C++ and Smalltalk" (tradução livre: "é um superconjunto do
dBASE III+ e também compartilha alguns recursos com C/C++ e Smalltalk"); é
"a general-purpose, high-level programming language well suited to corporate
and commercial applications development" [1] (tradução livre: "uma
linguagem de programação de propósito geral e alto nível, adequada ao
desenvolvimento de aplicações corporativas e comerciais"). Pertence à
família **xBase**, as linguagens que surgiram do dBASE. O Clipper 5
acrescentou variáveis locais e blocos de código [3], mas o Hello World deste
repositório é código procedural simples.

Ver também: [paradigmas](../../docs/paradigms.md#imperative) (como este
paradigma se compara aos demais) e [comparações](../../docs/comparisons.md)
(esta linguagem lado a lado com as outras linguagens).

O Hello World é compilado com o **Harbour**, o sucessor livre e de código
aberto do Clipper ("100% compatible with Clipper compilers" [2], tradução
livre: "100% compatível com os compiladores Clipper").

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Harbour | ✅ |
| desktop | – | não implementado, ver [Por que não há versão desktop nem web](#por-que-não-há-versão-desktop-nem-web) | – |
| web | – | não implementado, mesma seção | – |

## Histórico
O Clipper começou como um **compilador para dBASE**, a linguagem de banco de
dados da Ashton-Tate nos PCs com MS-DOS. Uma página de história do
desenvolvedor do Clipper Greg Holmes conta uma história que, nas palavras
de "insiders", "is not far from the truth" (tradução livre: "não está longe
da verdade"): um funcionário da Ashton-Tate, Brian Russell, e um consultor,
Barry ReBell, estavam "expressing their annoyance at the fact that
Ashton-Tate had not created a compiler for the dBase language" (tradução
livre: "manifestando seu desagrado pelo fato de a Ashton-Tate não ter criado
um compilador para a linguagem dBase") e fundaram a Nantucket para criar
um [3]. "There were four "seasonally" named versions of the compiler: Winter
85, Spring 86, Autumn 86, Summer 87", que "clearly billed themselves as dBase
compilers" [3] (tradução livre: "Houve quatro versões do compilador com nomes
"sazonais": Winter 85, Spring 86, Autumn 86, Summer 87", que "se anunciavam
claramente como compiladores dBase").

O **Clipper 5** mudou isso: "No longer billed as a dBase compiler, Clipper
became an "Application Development System"", com conceitos "borrowed from C
and other languages", como o operador `++` [3] (tradução livre: "Deixando de
ser anunciado como compilador dBase, o Clipper tornou-se um "Sistema de
Desenvolvimento de Aplicações"", com conceitos "emprestados do C e de outras
linguagens").

Em maio de 1992, o fundador da Nantucket "sold Nantucket to Computer
Associates International Inc" [4] (tradução livre: "vendeu a Nantucket para
a Computer Associates International Inc"), e o produto passou a se chamar
**CA-Clipper**. Em março de 1998, o FAQ do Clipper informava que ele havia
"definitely stopped evolving; CA has announced that 5.3 will be the last
significant release and only maintenance patches will be forthcoming", com
a 5.3b como versão atual [1] (tradução livre: "definitivamente parado de
evoluir; a CA anunciou que a 5.3 será a última versão significativa e que
haverá apenas correções de manutenção").

Outros compiladores mantiveram a linguagem viva. O FAQ de 1998 já contava
"FlagShip, xBase++, x2c, FORCE, and Visual Objects" como "Clipper clones,
improvements, and adaptations" [1] (tradução livre: "clones, melhorias e
adaptações do Clipper"). O **Harbour** é o representante de software livre:
ele se descreve como "backward compatible with Clipper/xBase" (tradução
livre: "retrocompatível com Clipper/xBase") e executa no macOS, no Linux, no
Windows e em outros sistemas [5]. Seu código-fonte traz a linha de direitos
autorais "Copyright (c) 1999-2025" (impressa por `hbmk2 -build`). O Harbour
3.0.0 foi lançado em 2011-07-17 [2], e o **Harbour 3.2.0**, "the first
official stable release since 3.0.0 (2011)" (tradução livre: "a primeira
versão estável oficial desde a 3.0.0 (2011)"), em 2026-07-07 [6].

## Marcos
| Data | Marco | Fonte |
|---|---|---|
| "Winter 85" | Primeira versão do Clipper da Nantucket, um compilador dBASE | [3] |
| "Summer 87" | Última versão sazonal, vendida como "dBase III® compiler" (compilador dBase III®) | [3] |
| Clipper 5 | Deixa de ser um compilador dBASE: um "Application Development System" (Sistema de Desenvolvimento de Aplicações) | [3] |
| 1992-05 | A Computer Associates compra a Nantucket; o produto passa a ser o CA-Clipper | [4] |
| até 1998-03 | A CA anuncia a 5.3 como a última versão significativa; a 5.3b é a atual | [1] |
| 2011-07-17 | Harbour 3.0.0 | [2] |
| 2026-07-07 | Harbour 3.2.0, a toolchain usada em [cli](cli/) | [6] |

Os anos de lançamento do Clipper 5.0 e do 5.3 foram omitidos: não foi
encontrada fonte primária para eles.

## Uso no mercado hoje
- **Índice TIOBE, outubro de 2026:** nem o Clipper nem o Harbour aparecem
  entre as 50 primeiras nem em "The Next 50 Programming Languages" (do nº 51
  ao nº 100). A única linguagem xBase listada é o `XBase++`, na lista sem
  classificação do nº 51 ao nº 100 [7].
- **Stack Overflow Developer Survey 2026:** Clipper, Harbour e xBase não
  estão entre as linguagens da pesquisa [8].

Não foi encontrado nenhum número de uso confiável e datado para o Clipper
ou o Harbour; por isso, nenhum é apresentado. O próprio Harbour é mantido:
seu repositório no GitHub tem CI em Linux, Windows e macOS [5] e uma versão
lançada em 2026 [6].

## Importância antes e agora
- **Antes (final da década de 1980 e década de 1990):** o Clipper transformou
  programas dBASE em aplicações MS-DOS autônomas e compiladas, e tornou-se uma
  linguagem própria para "corporate and commercial applications development"
  [1] (tradução livre: "desenvolvimento de aplicações corporativas e
  comerciais").
- **Agora:** o Harbour mantém esses programas vivos em sistemas operacionais
  modernos. Ele "can be used to make open source applications, free or
  nonfree products" [2] (tradução livre: "pode ser usado para criar
  aplicações de código aberto e produtos gratuitos ou não gratuitos") e lista
  "Native RDDs, SQL, ODBC" e suporte a "JSON, SSL, TCP/IP, XML" entre seus
  recursos [2]. Um RDD é um "replaceable database driver" [9] (tradução
  livre: "driver de banco de dados substituível"), a camada pela qual os
  programas Clipper leem e gravam seus arquivos de dados.
- **No ensino:** o Clipper mostra uma linguagem construída em torno de
  *comandos* que são regras de pré-processador: `?` e `??` parecem
  instruções, mas o `std.ch` os transforma nas funções `QOut()` e
  `QQOut()` (ver o
  [passo a passo](cli/README.md#step-by-step-walkthrough)). Mostra também,
  como o [COBOL](../cobol/cli/), um compilador que produz C, aqui como pcode
  para uma máquina virtual.

## Comparação entre as categorias
O Clipper tem aqui uma única categoria, cli. A comparação útil é com a outra
linguagem da era MS-DOS deste repositório, o BASIC, e com o COBOL, que também
compila por meio de C:

| | [Clipper cli](cli/) | [BASIC cli](../basic/cli/) | [COBOL cli](../cobol/cli/) |
|---|---|---|---|
| Dialeto | Clipper 5 | QBasic / QuickBASIC 4.5 | COBOL-85 |
| Era do dialeto | aplicações comerciais para MS-DOS | PCs com MS-DOS, uso doméstico e ensino | mainframes |
| Instrução que imprime | `?? "Hello, World!"` e depois `?` | `PRINT "Hello, World!"` | `DISPLAY "Hello, World!".` |
| Ponto de entrada | `PROCEDURE Main()` | primeira instrução do arquivo | primeira instrução da `PROCEDURE DIVISION` |
| Tipos | dinâmicos | estáticos, por sufixo do nome ou `DIM ... AS` | estáticos, cláusulas `PICTURE` |
| Compilador moderno | Harbour 3.2.0: Clipper → C (pcode) → código de máquina | QB64-PE 4.7.0: BASIC → C++ → código de máquina | GnuCOBOL 3.2: COBOL → C → código de máquina |
| Instalado por | compilação do código-fonte da versão oficial | compilação do pacote oficial para macOS | Homebrew |

## Por que não há versão desktop nem web
Este repositório tem apenas a versão cli do Clipper. Uma categoria só
permanece se existir, para ela, uma toolchain mantida, convencional e
razoavelmente simples em todas as plataformas-alvo.

- **A interface própria do Clipper era a tela de texto.** O CA-Clipper
  executava em "IBM-PC-type personal computers running DOS-like operating
  systems" [1] (tradução livre: "computadores pessoais do tipo IBM-PC com
  sistemas operacionais semelhantes ao DOS"); suas telas eram telas de texto
  desenhadas com comandos como `@...SAY` e `@...GET` [9]. O Harbour
  reproduz isso por meio de seus drivers de terminal (GT), como mostra a
  versão cli.
- **As opções de GUI e web do Harbour são bibliotecas contrib opcionais.** A
  árvore de código-fonte da 3.2.0 tem terminais GUI, como `gtqtc` (Qt) e
  `gtwvg` (somente Windows), e uma biblioteca de servidor HTTP, `hbhttpd`,
  em `contrib/` [6]. Elas exigem bibliotecas adicionais do sistema (Qt para
  o `gtqtc`) e não fazem parte do núcleo que o `install.sh` compila
  (`HB_BUILD_CONTRIBS=no`). Um Hello World desktop ou web seria
  principalmente código de ligação em torno delas, e não Clipper; por isso,
  foi deixado de fora.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Não existe um padrão para o Clipper. Os fatos da linguagem
vêm do guia de referência do CA-Clipper 5.3 [9] e do FAQ do Clipper de 1998
[1], ambos hospedados pelo projeto Harbour. Os fatos do compilador vêm do
Harbour, o compilador livre usado aqui: sua página inicial [2], README [5],
página de versão [6], guia de referência [10] e licença [11]. O Harbour
acrescenta recursos que o CA-Clipper 5.3 não tinha (classes, threads,
sobrecarga de operadores); essas células dizem "Harbour". "Não declarado"
significa "não encontrado nas páginas lidas". Sem laboratório: respondido
apenas com texto oficial. A [página de comparação](../../docs/expressiveness.md)
coloca esta linguagem ao lado das outras.

**Bom para:** aplicações corporativas e comerciais, nas palavras do FAQ do Clipper: "It is a general-purpose, high-level programming language well suited to corporate and commercial applications development." [1] Guia: [Sistemas legados e comerciais](../../docs/which-language.md#legacy-and-business-systems).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Criadores, em uma história de terceiros (não um documento do fabricante): "The consultant was Barry ReBell and the Ashton-Tate employee was Brian Russell." [3] Primeira versão: nenhum ano do fabricante é declarado; a história lista as versões "Winter 85, Spring 86, Autumn 86, Summer 87" [3]. Versão usada aqui: "Harbour 3.2.0 is the first official stable release since 3.0.0 (2011)." [6] O produto do fabricante parou: "it's definitely stopped evolving; CA has announced that 5.3 will be the last significant release and only maintenance patches will be forthcoming." [1] Licença do Harbour: "This program is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; either version 2 of the License, or (at your option) any later version." [11] Suas bibliotecas trazem uma exceção: "The exception is that, if you link the Harbour libraries with other files to produce an executable, this does not by itself cause the resulting executable to be covered by the GNU General Public License." [11] Padrão: não declarado pelas fontes oficiais; o produto define a linguagem: "The CA-Clipper compiler is (by definition) a fully conformant implementation of the CA-Clipper programming language for IBM-PC-type personal computers running DOS-like operating systems." [1] |
| 2 | Nível de abstração | "It is a general-purpose, high-level programming language well suited to corporate and commercial applications development." [1] O estado vive em variáveis: "The inline assignment operator (:=) assigns values of any data type to variables of any storage class." [9] Existem laços e saídas antecipadas: "DO WHILE...ENDDO is a control structure that executes a block of statements repetitively, as long as lCondition evaluates to true (.T.)." [9] "If an EXIT statement is encountered, control branches to the nearest ENDDO or NEXT statement." [9] O trabalho sobre coleções inteiras fica na biblioteca, por meio de blocos de código: "AEval() is an array function that evaluates a code block once for each element of an array, passing the element value and the element index as block parameters." [9] "AEval() is similar to dbEval() which applies a block to each record of a database file." [9] Expressões e instruções são mantidas separadas: "Unlike the simple assign operator (=), the inline assignment operator (:=) can be used anywhere an expression or constant is allowed, including variable declaration statements." [9] As páginas lidas não declaram leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "Clipper is a programming language, and it is also a compiler. The programming language is a superset of dBASE III+, and also shares some features with C/C++ and Smalltalk." [1] O Harbour acrescenta objetos e threads: "multi-threading, object-oriented, scriptable programming language" [5]. Execução: o Harbour gera código-fonte C por padrão e também pode gerar um arquivo-objeto portável para sua máquina virtual: "-gc[<type>] output type: C source .c (default)" [10] "-gh output type: Harbour Portable Object .hrb" [10] A tipagem é dinâmica: uma variável aceita qualquer tipo, "The inline assignment operator (:=) assigns values of any data type to variables of any storage class." [9] e o tipo é descoberto durante a execução: "The data type of the return value depends on the actual data stored. Use ValType() to determine the data type." [9] O Harbour permite que uma variável de classe tenha um tipo opcional: "type Optional data type specification from the following:" [10] Se o sistema de tipos é forte, e inferência de tipos: não declarado pelas fontes oficiais. |
| 5 | Onde é usada e por quê | "Clipper is a programming language, and it is also a compiler." [1] O FAQ cita o uso empresarial: "well suited to corporate and commercial applications development" [1], uma declaração de 1998. O Harbour lista "Console, TUI, GUI, service/daemon, web apps" [2]. Números de adoção: não declarado pelas fontes oficiais. |
| 7 | Ecossistema | Gerenciador de pacotes: não declarado pelas fontes oficiais; o README descreve a ferramenta de build `hbmk2`, não um gerenciador de pacotes [5]. Biblioteca padrão: os guias de referência, o "Clipper Reference Guide" [9] e o "Harbour Reference Guide" [10]. Comunidade: "Harbour is a free and open source project." [2] |
| 8 | Valor didático | Nossa leitura: o estudante vê que os comandos de aparência inglesa são regras de reescrita e não palavras-chave do compilador [9], que blocos de código são valores [9], e que uma linguagem pode ganhar classes e threads mantendo programas antigos funcionando [10], nada disso um Hello World de uma linha mostra. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como contagem de lugares editados. |
| E2 Extensão | Não declarado pelas fontes oficiais. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais para o CA-Clipper 5.3. Para o Harbour: "In Harbour, you can create your own classes—complete with Methods, Instance Variables, Class Variables and Inheritance." [10] |
| E4 Ocultação de informação | "The STATIC statement declares variables and arrays that have a lifetime of the entire program but are only visible within the entity that creates them." [9] Um arquivo-fonte pode ser uma unidade: "Static variables are visible to all procedures and functions in a program (.prg) file (i.e., have filewide scope) if they are declared before the first procedure or user-defined function definition in the file." [9] Funções podem ser privadas ao arquivo: "[STATIC] FUNCTION <idFunction>[(<idParam list>)]" [9] Variáveis locais permanecem locais: "unlike private variables, are not visible within invoked routines" [9]. O outro extremo existe: "This class of variable is said to have dynamic scope." [9] Classes do Harbour: "HIDDEN Specifies that this VAR is only accessible to the class where it was defined, and is not inherited by the subclasses." [10] |
| E5 Notação | "{ <exp list> } (literal array)" [9] O trabalho sobre arranjos inteiros passa por blocos de código (`AEval`, `AScan`, `ASort`) [9]. Comandos são regras de reescrita: "In general, a command definition provides a way to specify an English language statement that is, in fact, a complicated expression or function call, thereby improving the readability of source code." [9] Operadores aritméticos sobre arranjos inteiros: não declarado pelas fontes oficiais. |
| E6 Concorrência | A referência do CA-Clipper 5.3 não declara threads. Harbour: "multi-threading" [5]. Estado compartilhado e threads aparecem ligados em um aviso: "This function is not thread safe (by design), and programmers must be sure not to use it at the same time in two different threads, or not to use it together with a hb_inetConnect()." [10] "you are advised to use a thread MUTEX." [10] A própria API de threads não foi encontrada nas páginas lidas. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: sim, em classes do Harbour: "METHOD <MethodName>( [<param>] ) OPERATOR <op>" [10] Genéricos: não declarado pelas fontes oficiais. Tipos de valor: não declarado pelas fontes oficiais. Palavras do usuário como primitivas: sim para comandos: "All commands in CA-Clipper are defined using the #command directive and supplied in the standard header file, std.ch" [9]. |
| E7b Crescimento: regras de significado | Dois mecanismos: o operador de macro, "a special operator that allows runtime compilation of expressions and text substitution within strings" [9], e as diretivas de pré-processador `#command` e `#translate`, cuja entrada se intitula "Specify a user-defined command or translation directive" [9]. A referência é organizada por entradas, não por seções numeradas. |
| E8 Preço e válvulas de escape | Os tipos são verificados durante a execução: "The type of passed variable is checked at runtime (field or memvar)." [10] A compatibilidade estrita é uma opção de recompilação: "If you want a 100% compatible runtime libraries then you have to define HB_CLP_STRICT, using HB_USER_CFLAGS=-DHB_CLP_STRICT, then rebuild." [10] Um recurso traz um aviso: "Warning! Modifying the parameter values may produce incorrect or unexpected results and, therefore, is strongly discouraged." [9] A afirmação de desempenho do projeto: "Harbour is proven to be stable, robust and efficient." [2] Código em nível de C convive com a linguagem: "In special cases when the value of a Harbour variable is stored internally in some static area (at C or assembler level), the garbage collector will be not able to scan such values since it doesn't know their location." [10] |

**Escala de evidência:** todas as células vêm do guia de referência do
CA-Clipper 5.3, do FAQ do Clipper de março de 1998, das páginas do Harbour e da
história de terceiros listadas acima, lidas em 2026-12-03. Catorze das 25
células de conceito são "não declarado pelas fontes oficiais". O Programming and
Utilities Guide do fabricante não está entre as páginas lidas, portanto os
conceitos que só esse guia explica estão marcados como "não declarado". Classes,
threads e sobrecarga de operadores são recursos do Harbour, não do CA-Clipper
5.3.

**Percepções**

1. "The advantage of a code block over a macro evaluation is that the result of the compilation of a string containing a code block can be saved and, therefore, need only be compiled once." [9]
   Nossa leitura: o Clipper tem duas formas de executar código construído em tempo de execução, macros de texto e blocos de código, e a referência as hierarquiza.
2. "All commands in CA-Clipper are defined using the #command directive and supplied in the standard header file, std.ch" [9]
   Nossa leitura: os comandos de aparência inglesa não são embutidos no compilador, de modo que a mesma regra está aberta ao usuário.
3. "CA-Cl*pper only allowed creation of objects from a few standard classes." [10]
   Nossa leitura: classes são uma extensão do Harbour, não parte do CA-Clipper 5.3.

**Use quando / evite quando:** use para aplicações empresariais:
"It is a general-purpose, high-level programming language well suited to
corporate and commercial applications development." [1] As fontes não declaram
nenhum não-objetivo; o limite mais próximo é que o produto do fabricante parou:
"it's definitely stopped evolving; CA has announced that 5.3 will be the last
significant release and only maintenance patches will be forthcoming." [1]

## Fontes
1. Clipper FAQ, part 3: "About Clipper and Visual Objects" (as of March 1998). The Oasis archive, hosted by the Harbour project. <https://harbour.github.io/the-oasis/docs/clipper-3.html> (acessado em 2026-11-01)
2. Harbour home page (features, project status, license summary). Harbour project. <https://harbour.github.io/> (acessado em 2026-11-01)
3. The CA-Clipper Story. Greg Holmes, The Holmes Page (a third-party history, not a vendor document). <https://ghservices.com/gregh/clipper/story.htm> (acessado em 2026-11-01)
4. "Nantucket After Computer Associates". CBR (Computer Business Review), 1992-06-01, archived by Tech Monitor. <https://www.techmonitor.ai/?p=171092> (acessado em 2026-11-01)
5. Harbour README. Harbour project, GitHub. <https://github.com/harbour/core> (acessado em 2026-11-01)
6. Release v3.2.0 (2026-07-07). Harbour project, GitHub. <https://github.com/harbour/core/releases/tag/v3.2.0> (acessado em 2026-11-01)
7. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-01)
8. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-01)
9. CA-Clipper 5.3 reference (commands and functions, RDDs). Computer Associates documentation, hosted by the Harbour project. <https://harbour.github.io/doc/clc53.html> (acessado em 2026-11-01)
10. Harbour Reference Guide, Harbour core (starter's guide, compiler options, extensions, classes, network functions). Harbour project. <https://harbour.github.io/doc/harbour.html> (acessado em 2026-12-03)
11. LICENSE.txt. Harbour project, GitHub. <https://github.com/harbour/core/blob/master/LICENSE.txt> (acessado em 2026-12-03)
