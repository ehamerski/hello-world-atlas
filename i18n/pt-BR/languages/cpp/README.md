---
source: languages/cpp/README.md
source_sha: e3e1917eeb02a39010ce443c58ae33a5187ca56b
---
# C++

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** multiparadigma. Nas palavras de seu criador, "C++ is a
multi-paradigm programming language that supports Object-Oriented and other
useful styles of programming" [1] (tradução livre: "O C++ é uma linguagem de
programação multiparadigma que oferece suporte à orientação a objetos e a
outros estilos úteis de programação"), incluindo "traditional procedural
programming, object-oriented programming, and generic programming" [1]
(tradução livre: "programação procedural tradicional, programação orientada
a objetos e programação genérica"). Os três programas daqui mostram alguns
desses estilos. A versão [`cli`](cli/) é procedural, como o C. A versão
[desktop](desktop/) usa a hierarquia de classes do Qt (orientação a
objetos). A versão [web](web/) passa uma lambda, uma função sem nome, a uma
biblioteca como valor.

Ver também: [paradigmas](../../docs/paradigms.md#object-oriented) (como
este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com
as outras linguagens).

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | CMake, C++20 | ✅ |
| desktop | [desktop/](desktop/) | Qt 6 Widgets, CMake | ✅ |
| web | [web/](web/) | cpp-httplib, CMake | ✅ |

As três são compiladas como **ISO C++20** (`-std=c++20`, sem extensões do
compilador, `-pedantic-errors`) e construídas com o **CMake**. Cada pasta é
a gêmea da mesma categoria em [C](../c/README.md), de modo que as duas
linguagens podem ser comparadas lado a lado.

## História
O FAQ de Bjarne Stroustrup é a principal fonte desta seção [1].

- **Por quê:** "I wanted to write efficient systems programs in the styles
  encouraged by Simula67. To do that, I added facilities for better type
  checking, data abstraction, and object-oriented programming to C" [1]
  (tradução livre: "Eu queria escrever programas de sistemas eficientes nos
  estilos incentivados pelo Simula67. Para isso, acrescentei ao C recursos
  para melhor verificação de tipos, abstração de dados e programação
  orientada a objetos"). O problema específico "had to do with distributing
  operating system facilities across a network" [1] (tradução livre: "tinha
  a ver com distribuir recursos de sistema operacional por uma rede").
- **C with Classes (1979):** "I started work on what became C++ in 1979.
  The initial version was called "C with Classes"" [1] (tradução livre:
  "Comecei a trabalhar no que viria a ser o C++ em 1979. A versão inicial
  chamava-se "C with Classes""). Um recurso existia desde o início:
  "deterministic destruction, it was in "C with Classes" in the first week
  or two (1979)" [1] (tradução livre: "a destruição determinística, que
  estava em "C with Classes" na primeira ou segunda semana (1979)"). Esse
  recurso é o que permite aos programas desktop e web daqui liberar
  recursos sem uma chamada a `free` ou a `unref`.
- **Por que o C:** "I wanted C++ to be compatible with a complete language
  with sufficient performance and flexibility for even the most demanding
  systems programming. At the time, I considered C the best systems
  programming language available" [1] (tradução livre: "Eu queria que o C++
  fosse compatível com uma linguagem completa, com desempenho e
  flexibilidade suficientes até para a programação de sistemas mais
  exigente. Na época, eu considerava o C a melhor linguagem de programação
  de sistemas disponível"). "C++ is a direct descendant of C that retains
  almost all of C as a subset" [1] (tradução livre: "O C++ é um descendente
  direto do C que mantém quase todo o C como subconjunto").
- **De onde vieram as ideias:** "C++ got the key notions of classes,
  derived classes, virtual functions (in other words, the notions of
  encapsulation, inheritance and polymorphism) from Simula" [1] (tradução
  livre: "O C++ obteve do Simula as noções fundamentais de classes, classes
  derivadas e funções virtuais, isto é, as noções de encapsulamento,
  herança e polimorfismo").
- **O nome (1983):** "The first version of C++ was used internally in AT&T
  in August 1983. The name "C++" was used late that year" [1] (tradução
  livre: "A primeira versão do C++ foi usada internamente na AT&T em agosto
  de 1983. O nome "C++" foi usado no final daquele ano"). "The name C++
  (pronounced "see plus plus") was coined by Rick Mascitti in the summer of
  1983. The name signifies the evolutionary nature of the changes from C;
  "++" is the C increment operator" [1] (tradução livre: "O nome C++
  (pronunciado "see plus plus") foi cunhado por Rick Mascitti no verão de
  1983. O nome indica a natureza evolutiva das mudanças em relação ao C;
  "++" é o operador de incremento do C").
- **Primeira versão (1985):** "The first commercial implementation was
  released October 1985 at the same time as the publication of the 1st
  edition of The C++ Programming Language" [1] (tradução livre: "A primeira
  implementação comercial foi lançada em outubro de 1985, ao mesmo tempo
  que a publicação da 1ª edição de The C++ Programming Language"). Esse
  compilador, o Cfront, "was written in C++" [1] (tradução livre: "foi
  escrito em C++").
- **Padrões:** o C++ é um padrão ISO desde 1998, com revisões publicadas em
  2003, 2011, 2014, 2017, 2020 e 2024 [2]. O comitê é o ISO/IEC
  JTC1/SC22/WG21, "the international standardization working group for the
  programming language C++" [3] (tradução livre: "o grupo de trabalho
  internacional de padronização da linguagem de programação C++").

## Marcos
| Ano | Marco | Fonte |
|---|---|---|
| 1979 | Stroustrup inicia o "C with Classes" | [1] |
| 1983 | Primeiro uso interno na AT&T (agosto); o nome "C++" é usado no final do ano | [1] |
| 1985 | Primeira implementação comercial (Cfront) e *The C++ Programming Language*, 1ª edição (outubro) | [1] |
| 1998 | **C++98**, ISO/IEC 14882:1998, o primeiro padrão ISO | [2] |
| 2003 | C++03, ISO/IEC 14882:2003 (errata técnica) | [2] |
| 2011 | **C++11**, ISO/IEC 14882:2011 | [2] |
| 2014 | C++14, ISO/IEC 14882:2014 | [2] |
| 2017 | C++17, ISO/IEC 14882:2017 (o Qt 6 exige no mínimo este [4]) | [2][4] |
| 2020 | **C++20**, ISO/IEC 14882:2020. Usado por todas as pastas daqui | [2] |
| 2024 | C++23, ISO/IEC 14882:2024, o padrão atual. É "called C++23 because 2023 is the year the technical work was completed" (chamado de C++23 porque 2023 é o ano em que o trabalho técnico foi concluído) | [2][5] |

A próxima revisão é chamada informalmente de C++26; o Clang já oferece
suporte a "some of the features" [6] (tradução livre: "alguns dos
recursos") com `-std=c++2c`.

## Uso no mercado hoje
Cada número abaixo tem sua data e sua fonte. Eles mudam todos os anos.

- **Índice TIOBE, outubro de 2026:** o C++ ocupa a **posição 3**, com
  avaliação de 8,87%, também na posição 3 em outubro de 2025 [7]. O C está
  na posição 2 (11,33%) [7]. O TIOBE nomeou o C++ "Programming Language of
  the Year" (linguagem do ano) em 2003 e 2022 [7]. O TIOBE chama seu índice
  de "an indicator of the popularity of programming languages" (tradução
  livre: "um indicador da popularidade das linguagens de programação"),
  baseado em mecanismos de busca, "not about ... the language in which most
  lines of code have been written" [7] (tradução livre: "não se trata de
  ... a linguagem em que mais linhas de código foram escritas").
- **Stack Overflow Developer Survey 2026:** 24,3% de todos os respondentes
  (3.425 de 14.099) disseram ter feito "extensive development work"
  (trabalho extensivo de desenvolvimento) em C++ no último ano, contra
  21,8% para o C [8]. 15,8% de todos os respondentes querem usar o C++
  ("desired"), e sua pontuação "admired" é de 45,8% (C: 14,2% e 45,9%) [9].

## Importância antes e agora
- **Antes:** o C++ trouxe as classes do Simula para a eficiência do C e
  para o código já existente em C. Foi usado dentro da AT&T desde 1983 e
  vendido a partir de 1985 [1]. Como "retains almost all of C as a subset"
  [1] (tradução livre: "mantém quase todo o C como subconjunto"),
  programadores de C puderam adotá-lo passo a passo.
- **Agora:** posição 3 no TIOBE (outubro de 2026) [7], usado
  extensivamente por 24,3% dos respondentes do Stack Overflow em 2026 [8] e
  ainda revisado pela ISO: o padrão atual foi publicado em 2024, e o C++26
  está em andamento [2][5][6].
- **No ensino:** o mesmo programa pode ser escrito em estilo C e em estilo
  C++, e a [comparação com C](#comparação-com-c) a seguir mostra o que cada
  recurso do C++ substitui.

## Comparação com C
O C++ nasceu do [C](../c/README.md), por isso esta página compara as duas
linguagens. Cada pasta daqui é a gêmea da pasta do C da mesma categoria:

| O quê | [C](../c/README.md) | C++ (esta pasta) |
|---|---|---|
| Padrão usado | C89 (`cli`), C99 (`desktop`, `web`) | C++20 em todas |
| Imprimir uma linha | `printf("Hello, World!\n");` (string de formato) | `std::cout << "Hello, World!\n";` (`<<` sobrecarregado, verificado por tipo) |
| Comentários | somente `/* */` no C89; `//` a partir do C99 | `//` e `/* */` |
| `main` | `int main(void)` + `return 0;` (C89) | `int main()`; chegar ao fim da função retorna 0 [10] |
| Nomes | prefixos: `gtk_`, `MHD_` | espaços de nomes: `std::`, `httplib::`, `Qt::` |
| Objetos | structs + funções, conversões como `GTK_WINDOW(w)` | classes com funções-membro: `label.setWindowTitle(...)` |
| Callbacks | ponteiro para função + dados do usuário em `void *` | lambdas que capturam variáveis: `[&app] { app.quit(); }` |
| Liberação de recursos | manual: `g_object_unref`, `MHD_destroy_response` | automática: os destrutores são executados quando um objeto sai de escopo (RAII) |
| Erros | códigos de retorno (`atoi` retorna 0, `NULL`) | também exceções (`std::stoi` lança) |
| Compilação | `cc` chamado diretamente; `pkg-config` para bibliotecas | CMake: `find_package` / `find_path`, `cmake --build` |
| Tamanho do executável (máquina de teste, macOS Intel) | cli 8.440 · desktop 9.888 · web 9.472 bytes | cli 14.248 · desktop 32.840 · web 695.672 bytes |

O que permanece igual: ambas são compiladas antecipadamente pela mesma
família de compiladores (Apple clang), em um executável nativo. Nenhuma tem
coletor de lixo nem máquina virtual. O executável `cli` do C++ é um pouco
maior e carrega também a `libc++`, a biblioteca padrão do C++. A versão web
é muito maior porque a cpp-httplib é somente cabeçalho e é compilada junto
com o programa, enquanto a libmicrohttpd do C continua sendo uma biblioteca
compartilhada.

## Comparação entre as categorias
| | [`cli`](cli/) | [`desktop`](desktop/) | [`web`](web/) |
|---|---|---|---|
| Linhas de C++ (sem comentários, sem linhas em branco) | 5 | 21 (5 são a autoverificação) | 29 |
| Biblioteca | somente a biblioteca padrão do C++ | Qt 6.12 Widgets (+ Qt GUI, Qt Core) | cpp-httplib 0.64 (um cabeçalho) |
| Como o CMake a encontra | desnecessário | `find_package(Qt6 REQUIRED COMPONENTS Widgets)` | `find_path(... httplib.h)` + `Threads::Threads` |
| Bibliotecas ligadas (`otool -L`) | `libc++`, `libSystem` | QtWidgets, QtGui, QtCore + frameworks da Apple + `libc++`, `libSystem` | `libc++`, `libSystem` |
| Quem controla o laço | ninguém: `main` imprime e retorna | o laço de eventos do Qt (`app.exec()`) | cpp-httplib (`server.listen(...)` bloqueia) |
| Recursos do C++ mostrados | espaços de nomes, `<<` | classes, RAII, lambda | lambda, referências, exceções |
| Saída | texto na saída padrão (stdout) | uma janela nativa | HTML via HTTP |

Os arquivos `CMakeLists.txt` diferem apenas nas linhas das bibliotecas; os
scripts são iguais nas três pastas. Instalar o Qt foi a etapa mais longa na
máquina de teste (macOS Intel): o Homebrew não tem bottle do `qtbase` para
Mac Intel [11], de modo que o Homebrew o compilou a partir do código-fonte,
enquanto a cpp-httplib é um único cabeçalho.

O C++ tem uma implementação em cada uma de suas três categorias, de modo
que esta página não tem seção que explique uma categoria ausente.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos de C++ vêm do rascunho de trabalho do padrão ISO
[12], da página inicial do padrão [5], da página inicial de Bjarne Stroustrup
[15] e do FAQ dele [1], e das C++ Core Guidelines [14]. O rascunho é do
próximo padrão (C++26), enquanto o padrão publicado é o C++23 [5]; não
comparamos os dois textos, e o rascunho diz de si mesmo "This is not an ISO
publication." A [página de comparação](../../docs/expressiveness.md) põe esta linguagem ao lado
das outras.

**Bom para:** programação de sistemas e áreas em que o hardware precisa ser tratado com eficácia, incluindo sistemas com recursos limitados e código fundamental e de infraestrutura. A página inicial do criador diz que C++ é "a general-purpose programming language with a bias towards systems programming" e "This includes many resource constrained systems and much foundational and infrastructure code." [15] Guia: [Sistemas e embarcados](../../docs/which-language.md#systems-and-embedded).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Criada por Bjarne Stroustrup: "I started work on what became C++ in 1979." [1] A primeira implementação comercial veio em outubro de 1985 [1]. Padrão: ISO/IEC 14882; "The current ISO C++ standard is C++23" [5]. Versão e licença: a linguagem não tem uma implementação única, portanto não declaradas pelas fontes oficiais. |
| 2 | Nível de abstração | Nas palavras do criador: "C++ is a language for defining and using light-weight abstractions." [15] O padrão descreve "a parameterized nondeterministic abstract machine." [12] Variáveis são armazenamento: os operadores de atribuição "All require a modifiable lvalue as their left operand" [12]. Instruções e expressões são separadas; "Most statements are expression statements" [12]. Operações sobre coleções inteiras são recursos de biblioteca, como `valarray` [12]. O padrão não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "C++ is a multi-paradigm programming language that supports Object-Oriented and other useful styles of programming." [1] O rascunho descreve "translation" e não usa a palavra "compiled" (nossa leitura: compilada). Ele define um tipo estático e um tipo dinâmico, então a verificação é ambas (nossa leitura) [12]. Não usa a palavra "strong", e permite comportamento indefinido: "behavior for which this document imposes no requirements" [12]. A dedução de tipo por placeholder (`auto`) dá inferência local [12]. |
| 5 | Onde é usada e por quê | "There are too many C++ users to effectively count them, but the number is in the millions." [1] Essa é a declaração do autor, não uma pesquisa. Ver também Importância antes e agora. |
| 7 | Ecossistema | As fontes lidas não nomeiam nenhum gerenciador de pacotes. A biblioteca padrão faz parte do rascunho [12]. Governança: o comitê ISO WG21 [13]. |
| 8 | Valor didático | O estudante vê uma regra da linguagem que torna uma corrida de dados "undefined behavior" [12]. |
| 9 | Hello World | Implementações [cli](cli/), [desktop](desktop/) e [web](web/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Uma variante está na biblioteca, não no núcleo: "A variant object holds and manages the lifetime of a value." [12] |
| E2 Extensão | Não declarado pelas fontes oficiais nas páginas lidas. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais nas páginas lidas. |
| E4 Ocultação de informação | As unidades são a classe, o namespace e o módulo [12]. Membros podem ser privados, protegidos ou públicos: membros privados "can be named only by members and friends of the class in which it is declared" [12]. Se uma representação pode ser mantida fora de um header: não declarado pelas fontes oficiais nas páginas lidas. |
| E5 Notação | Operadores sobre tipos de classe são definíveis pelo usuário: "An operator function is said to implement the operator named in its operator-function-id." [12] O trabalho com arrays inteiros é uma biblioteca, `valarray` [12]; o núcleo não tem operadores de array elemento a elemento nas páginas lidas. |
| E6 Concorrência | Threads de memória compartilhada vindas da biblioteca, com mutexes e atômicos [12]. Estado nomeado e concorrência são combinados, e a linguagem avisa: "Any such data race results in undefined behavior" [12]. As Core Guidelines recomendam: "If you don't share writable data, you can't have a data race." [14] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre tipos do usuário: sim [12]. Novos símbolos de operador: não declarado pelas fontes oficiais. Genéricos: sim, "A template defines a family of classes, functions, or variables" [12]. Tipos de valor: sim (nossa leitura: objetos de classe são valores; o rascunho define "trivially copyable types" [12]). |
| E7b Crescimento: regras de significado | O pré-processador com macros [12] e templates com concepts [12]. As Core Guidelines desaconselham usar macros para manipulação de texto de programa (regra ES.30) [14]. |
| E8 Preço e válvulas de escape | Custo: o comportamento indefinido é permitido (E6). "Trying to ignore or defeat the C++ type system is a most frustrating experience." [1] As Core Guidelines declaram um objetivo de projeto: "what you don't use, you don't pay for" [14]. Saída de emergência: a ligação de linguagem (language linkage) com outras linguagens [12]; as páginas do rascunho lidas não usam a palavra "unsafe". |

**Escala de evidência:** as células de texto de referência vêm de [12] (um
rascunho, lido em 2026-11-30), [5], [13], [14], [15] e [1].

**Percepções**

1. O padrão coloca a penalidade para estado gravável compartilhado sem locks
   na linguagem ("results in undefined behavior" [12]), enquanto os padrões
   seguros são recursos de biblioteca como `mutex` e `atomic` [12]. Nossa
   leitura: a linguagem deixa estado atualizável e threads serem combinados
   sem verificação.
2. Variantes com tag estão na biblioteca (`variant` [12]), não no núcleo.
3. "If what you are looking for is something that forces you to do things in
   exactly one way, C++ isn't it." [1] Nossa leitura: isso combina com a
   impressão digital ampla, com registros, closures, exceções, herança e
   macros, tudo no padrão.

**Use quando / evite quando:** use quando o hardware precisa ser tratado com
eficácia: "It has significant strengths in areas where hardware must be
handled effectively and there are significant complexity to cope with." [15]
Evite quando você quer uma única forma imposta de trabalhar: "There is no one right
way to write every program" [1]. O projeto não declara nenhum não-objetivo; a
segunda parte é o limite mais próximo com fonte.

## Fontes

1. Bjarne Stroustrup's FAQ (When was C++ invented?, Why did you invent C++?, Where did the name "C++" come from?, Is C++ an Object-Oriented language?, What is the difference between C and C++?). Bjarne Stroustrup. <https://www.stroustrup.com/bs_faq.html> (acessado em 2026-11-01)
2. Language Standards Supported by GCC (C++ Language: C++98 to C++23). GCC, the GNU Compiler Collection. <https://gcc.gnu.org/onlinedocs/gcc/Standards.html> (acessado em 2026-11-01)
3. ISO/IEC JTC1/SC22/WG21 - The C++ Standards Committee. WG21. <https://www.open-std.org/jtc1/sc22/wg21/> (acessado em 2026-11-01)
4. Getting started with CMake ("Qt 6 requires a compiler supporting C++ version 17 or newer"). The Qt Company. <https://doc.qt.io/qt-6/cmake-get-started.html> (acessado em 2026-11-01)
5. The Standard ("The current ISO C++ standard is C++23, formally known as ... ISO/IEC 14882:2024(E)"). Standard C++ Foundation (isocpp.org). <https://isocpp.org/std/the-standard> (acessado em 2026-11-01)
6. C++ Support in Clang. The Clang Team. <https://clang.llvm.org/cxx_status.html> (acessado em 2026-11-01)
7. TIOBE Index for October 2026 (ranking, Programming Language of the Year). TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-01)
8. 2026 Stack Overflow Developer Survey: programming languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-01)
9. 2026 Stack Overflow Developer Survey: admired and desired languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/da-language> (acessado em 2026-11-01)
10. C++ working draft, [basic.start.main] (main function). ISO/IEC JTC1/SC22/WG21 draft, HTML edition. <https://eel.is/c++draft/basic.start.main> (acessado em 2026-11-01)
11. `qtbase` (Homebrew formula: version and bottles). Homebrew. <https://formulae.brew.sh/formula/qtbase> (acessado em 2026-11-01)
12. Draft C++ Standard (rascunho de trabalho da ISO/IEC 14882, edição HTML, gerado em 2026-08-23). ISO/IEC JTC1/SC22/WG21 draft. <https://eel.is/c++draft/> (acessado em 2026-11-30)
13. The Committee. Standard C++ Foundation (isocpp.org). <https://isocpp.org/std/the-committee> (acessado em 2026-11-30)
14. C++ Core Guidelines. Bjarne Stroustrup and Herb Sutter (eds.). <https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines> (acessado em 2026-11-30)
15. The C++ Programming Language (home page). Bjarne Stroustrup. <https://www.stroustrup.com/C++.html> (acessado em 2026-11-30 e 2026-12-01)
