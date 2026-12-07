---
source: languages/perl/README.md
source_sha: 150a8df3cbafe9523e974ef93f4ed98988c51e93
---
# Perl

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** multiparadigma. A página do perl.org sobre o Perl diz que ele
"Supports object-oriented, procedural and functional programming" [1]
(tradução livre: "Oferece suporte à programação orientada a objetos,
procedural e funcional"). Os programas Hello World desta pasta usam apenas o
estilo procedural (imperativo): as instruções são executadas de cima para
baixo.

Veja também: [paradigmas](../../docs/paradigms.md#every-language-and-its-paradigm)
(como este paradigma se compara aos outros) e [comparações](../../docs/comparisons.md)
(esta linguagem lado a lado com as demais).

## Implementações
| Categoria | Pasta | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | perl 5 | ✅ |
| desktop | [desktop/](desktop/) | Tkx (Tcl/Tk) | 🔶 |
| web | [web/](web/) | Mojolicious::Lite | ✅ |

A pasta desktop é uma **solução de compromisso**: ela usa o Tkx, que controla
o Tcl/Tk do sistema, e não o Perl/Tk, o binding mais conhecido. O motivo é
que o Perl/Tk precisa de um servidor X11 no macOS, e a máquina de
desenvolvimento não tem nenhum. Veja a explicação completa em
[desktop/README.md](desktop/README.md#why-this-toolchain).

## Histórico
O FAQ do Perl descreve o Perl como "a high-level programming language with an
eclectic heritage written by Larry Wall and a cast of thousands" [2]
(tradução livre: "uma linguagem de programação de alto nível, de herança
eclética, escrita por Larry Wall e um elenco de milhares"). Ele acrescenta
que o Perl "derives from the ubiquitous C programming language" (tradução
livre: "deriva da onipresente linguagem de programação C") e, em menor
medida, de outras ferramentas e linguagens [2]. Os registros perlhist, que
listam cada versão com a pessoa que a produziu, mostram Larry Wall como o
autor do Perl 1 ao Perl 5.000 [3].

O FAQ indica como escrever o nome: "Perl" é a linguagem, `perl` é o
interpretador. O nome não é escrito em maiúsculas, porque "perl is not an
acronym" [2] (tradução livre: "perl não é uma sigla").
Um lema do desenvolvimento do Perl é "there's more than one way
to do it" [2] (tradução livre: "há mais de uma maneira de fazer isso").

O Perl 5 é a linha usada neste repositório. A linguagem Raku "(formerly
known as Perl 6) was originally described as the community's rewrite of
Perl" [2] (tradução livre: "(antes conhecida como Perl 6) foi descrita
originalmente como a reescrita do Perl pela comunidade") é hoje uma
linguagem separada. Uma versão em Raku não faz parte desta página.

## Marcos
As datas vêm da tabela de versões do perlhist [3]. A primeira coluna dessa
tabela indica a versão; a data é a data de lançamento.

| Data | Marco | Fonte |
|---|---|---|
| 1987-12-18 | Perl 1.000, por Larry Wall | [3] |
| 1988-06-05 | Perl 2.000 | [3] |
| 1989-10-18 | Perl 3.000 | [3] |
| 1991-03-21 | Perl 4.000 | [3] |
| 1994-10-17 | Perl 5.000 | [3] |
| 2002-07-18 | Perl 5.8.0 | [3] |
| 2007-12-18 | Perl 5.10.0 | [3] |
| 2022-05-27 | Perl 5.36.0 | [3] |
| 2026-07-15 | Perl 5.44.0, a versão estável mais recente listada em 2026-11-04 | [3] |

## Uso no mercado hoje
Cada número abaixo tem sua data e sua fonte. Eles mudam a cada ano.

- **Índice TIOBE, outubro de 2026:** o Perl ocupa a 17ª posição, com uma
  avaliação de 0,88% [4].
- **Stack Overflow Developer Survey 2026:** 3,8% dos respondentes da
  pergunta sobre linguagens de programação, de script e de marcação usaram
  Perl (538 de 14.099) [5].
- **perl.org, 2026:** a página sobre o Perl fala em "over 38 years of
  development" (tradução livre: "mais de 38 anos de desenvolvimento") e diz
  que ele é "Used for mission critical projects in the
  public and private sectors" [1] (tradução livre: "Usado em projetos
  críticos nos setores público e privado"). Essa é a descrição do próprio
  projeto, não uma medida independente.

## Importância antes e agora
- **Antes:** a primeira versão é de 1987 [3]. Desde a versão 5.000, de
  1994 [3], o FAQ diz que o projeto "averaged about one production
  release per year" [2] (tradução livre: "teve em média cerca de uma versão
  de produção por ano"). O FAQ lista prototipagem, utilitários de sistema,
  processamento de texto e trabalho para a web como usos típicos [2].
- **Agora:** o Perl ainda é mantido: o Perl 5.44.0 tem a data 2026-07-15 [3].
  Os números do índice e da pesquisa de 2026 acima o colocam entre os 20
  primeiros do Índice TIOBE [4] e em 3,8% dos respondentes da pesquisa do
  Stack Overflow de 2026 [5].

## Comparando as categorias
| | [cli](cli/) | [desktop](desktop/) | [web](web/) |
|---|---|---|---|
| Linhas de código (sem comentários) | 3 | 15 | 6 |
| O que usa | `print` nativo | Tkx, uma interface Perl para o Tk | Mojolicious::Lite do CPAN |
| Instalação extra | nenhuma | Tcl/Tk (`tcl-tk` do Homebrew), um compilador C, e Tcl.pm mais Tkx do CPAN em `local/` | Mojolicious do CPAN em `local/` |
| Como é executado | de cima para baixo, depois termina | laço de eventos `Tkx::MainLoop()` até a janela ser fechada | laço de servidor `perl app.pl daemon` até Ctrl+C |
| Saída | texto na saída padrão | uma janela nativa | uma página HTML via HTTP em `localhost:8080` |
| Autoverificação `--verify` | igual a uma execução normal | imprime o texto do rótulo assim que a janela é exibida e a fecha após 2 s | inicia o servidor, busca `/` com curl e o encerra |

O programa cli é uma lista direta de instruções. As versões desktop e web
passam o controle a um laço que aguarda eventos (um evento de janela ou uma
requisição HTTP) e chama o código do leitor quando um deles chega. Nenhuma
delas precisa de uma etapa de compilação, porque o Perl é interpretado (veja
[cli/README.md](cli/README.md#why-there-is-no-build-step)). A única
diferença de esforço está na pasta desktop, que compila o Tcl.pm durante o
`install.sh`; isso faz parte da solução de compromisso.

As três categorias previstas para o Perl estão implementadas, de modo que
esta página não tem uma seção "por que não há <categoria>".

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o Perl vêm das páginas do manual do Perl
5.44.0 em perldoc.perl.org [2] [3] [7] [8] [9] [10] [11] [12] [13] [14] [15]
[16] [17] [18] [19] [20] [21] [22] [23] e das páginas do perl.org
[1] [6]. As páginas sobre expressões regulares não foram lidas; portanto, "não
declarado" significa "não encontrado nas páginas lidas". A
[página de comparação](../../docs/expressiveness.md) coloca esta linguagem ao
lado das outras.

**Bom para:** administração de sistemas, trabalho com texto e programação web, nas palavras do projeto: "Perl's process, file, and text manipulation facilities make it particularly well-suited for tasks involving quick prototyping, system utilities, software tools, system management tasks, database access, graphical programming, networking, and web programming." [2] Guia: [Engenharia de software, do simples ao complexo](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Back end web](../../docs/which-language.md#web-back-end).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "Perl is a high-level programming language with an eclectic heritage written by Larry Wall and a cast of thousands." [2] Os registros de histórico listam "Larry 1.000 1987-Dec-18" [3]. Versão atual: "currently 5.44.0" [6]. Licença: "Perl is Open Source software, licensed under its Artistic License, or the GNU General Public License (GPL)." [1] Padrão: não declarado pelas fontes oficiais; foram pesquisadas a página sobre (about), o FAQ, a página de download e a página de políticas. Veja História [3]. |
| 2 | Nível de abstração | "All data in Perl is a scalar, an array of scalars, or a hash of scalars." [9] Os programas são sequências de instruções: "A Perl program consists of a sequence of declarations and statements which run from the top to the bottom." [10] As instruções são separadas dos valores: "The return value of a for loop is unspecified and may change without notice. Do not rely on it." [10] Trabalho sobre coleções inteiras: `map` "Evaluates the BLOCK or EXPR for each element of LIST (locally setting $_ to each element) and composes a list of the results of each such evaluation." [19] O manual não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "Supports object-oriented, procedural and functional programming." [1] "After locating your program, Perl compiles the entire program to an internal form." [7] O FAQ diz que o Perl é "frequently (but not always, and certainly not by definition) an interpreted language" [2]. As variáveis não têm tipo declarado: "There's no place to declare a scalar variable to be of type 'string', type 'number', type 'reference', or anything else." [9] As páginas lidas não dizem "static", "dynamic" nem "strong" para o Perl e não descrevem inferência de tipos. |
| 5 | Onde é usada e por quê | "Perl is a general-purpose programming language originally developed for text manipulation and now used for a wide range of tasks including system administration, web development, network programming, GUI development, and more." [8] Números de adoção: veja Uso de mercado hoje. |
| 7 | Ecossistema | "There are over 42,000 open source modules available from the Comprehensive Perl Archive Network (CPAN)." [1] "The core, the standard Perl library, the optional modules, and the documentation you're reading now were all written by volunteers." [2] Governança: "This document is the master document which records all written policies about how the Perl 5 Porters collectively develop and maintain the Perl core." [23] |
| 8 | Valor didático | Nossa leitura: o estudante vê que um escalar do Perl guarda um número, uma string ou uma referência sem tipo declarado [9], e que um objeto é uma estrutura de dados simples à qual se dá uma classe [13], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | implementações [cli](cli/), [desktop](desktop/) e [web](web/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como contagem de arquivos editados. Pesquisadas as páginas sobre objetos [13], módulos [14], sobrecarga de operadores [15] e classes [22]. |
| E2 Extensão | Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes da execução. Pesquisadas as mesmas páginas. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais que estados ilegais sejam rejeitados antes da execução. Os escalares não têm tipo: "In general, conversion from one form to another is transparent." [9] A sintaxe de classes é marcada: "This feature is still experimental and very incomplete." [22] Variantes marcadas (tipos soma) foram procuradas e não encontradas. |
| E4 Ocultação de informação | A unidade é o pacote: "In perl namespaces are called 'packages' and the package declaration tells the compiler which namespace to prefix to our variables and unqualified dynamic names." [14] As variáveis léxicas são ocultadas pelo escopo: "any lexically scoped variable is considered to be part of that lexical-scope, and does not have a 'fully qualified form'." [14] Os objetos não são ocultados pela linguagem: "Perl does not ensure or enforce encapsulation in any way." [13] |
| E5 Notação | O contexto decide o que uma operação retorna: "Perl is a contextually polymorphic language" [9]. O trabalho sobre coleções inteiras usa funções embutidas como `map` [19]. Os operadores podem ser sobrecarregados para uma classe [15]. Sobre estilo: "The language is intended to be practical (easy to use, efficient, complete) rather than beautiful (tiny, elegant, minimal)." [8] |
| E6 Concorrência | "each thread runs in its own Perl interpreter, and any data sharing between threads must be explicit." [17] "all variables are, by default, thread local." [16] "This module provides thread-safe FIFO queues that can be accessed safely by any number of threads." [18] Aviso: "The 'interpreter-based threads' provided by Perl are not the fast, lightweight system for multitasking that one might expect or hope for." [16] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre tipos do usuário: sim, para operadores existentes: "This pragma allows overloading of Perl's operators for a class." [15] Genéricos: não declarado pelas fontes oficiais. Tipos de valor: não declarado. As palavras do usuário parecem nativas: "Perl supports a very limited kind of compile-time argument checking using function prototyping." [11] |
| E7b Crescimento: regras de significado | Filtros de código-fonte: "Source filters alter the program text of a module before Perl sees it, much as a C preprocessor alters the source text of a C program before the compiler sees it." [20] Nenhum outro sistema de macros é declarado nas páginas lidas. |
| E8 Preço e válvulas de escape | "Threads are implemented in a way that makes them easy to misuse." [16] "If you find that you need to speed up a specific part of a Perl application (not something you often need) you may want to use C, but you can access this from your Perl code with perlxs." [2] Válvula de escape: "This is the reference manual for the XS language." [21] e "Perl interfaces with external C/C++ libraries through XS or SWIG." [1] |

**Escala de evidência:** todas as células vêm das páginas do manual do Perl
5.44.0 e das páginas do perl.org listadas acima, lidas em 2026-12-01. Doze das
25 células de conceito são "não declarado pelas fontes oficiais".

**Percepções**

1. "Objects are merely Perl data structures (hashes, arrays, scalars,
   filehandles, etc.) that have been explicitly associated with a particular
   class." [13] Nossa leitura: um Hello World não mostra objetos, e o Perl os
   constrói a partir de dados simples, sem ocultação imposta.
2. As threads do Perl começam sem nada compartilhado: "by default, results in no data
   or state information being shared between threads" [16]. Nossa leitura:
   isso é o inverso de compartilhado por padrão, e o projeto ainda avisa que
   elas "not the fast, lightweight system for multitasking that one might
   expect or hope for" [16].
3. "In general, conversion from one form to another is transparent." [9] Nossa
   leitura: sem tipo escalar declarado, o mesmo valor serve como string ou
   como número, conforme o operador.

**Use quando / evite quando:** use para tarefas de texto, de sistema e de web: "Perl's
process, file, and text manipulation facilities make it particularly
well-suited for tasks involving quick prototyping, system utilities,
software tools, system management tasks, database access, graphical
programming, networking, and web programming." [2] O projeto nomeia um caso
para não usá-lo: "One good reason is when you already have an existing
application written in another language that's all done (and done well), or
you have an application language specifically designed for a certain task
(e.g. prolog, make)." [2]

## Fontes
1. About Perl. perl.org. <https://www.perl.org/about.html> (acessado em 2026-11-04)
2. perlfaq1: General Questions About Perl. Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlfaq1> (acessado em 2026-11-04)
3. perlhist: the Perl history records. Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlhist> (acessado em 2026-11-04)
4. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-04)
5. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (acessado em 2026-11-04)
6. Download Perl. perl.org. <https://www.perl.org/get.html> (acessado em 2026-12-01)
7. `perlrun`: how to execute the Perl interpreter (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlrun> (acessado em 2026-12-01)
8. `perlintro`: a brief introduction and overview of Perl (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlintro> (acessado em 2026-12-01)
9. `perldata`: Perl data types (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perldata> (acessado em 2026-12-01)
10. `perlsyn`: Perl syntax (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlsyn> (acessado em 2026-12-01)
11. `perlsub`: Perl subroutines (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlsub> (acessado em 2026-12-01)
12. `perlref`: Perl references and nested data structures (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlref> (acessado em 2026-12-01)
13. `perlobj`: Perl object reference (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlobj> (acessado em 2026-12-01)
14. `perlmod`: Perl modules, packages and symbol tables (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlmod> (acessado em 2026-12-01)
15. overload: package for overloading Perl operations (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/overload> (acessado em 2026-12-01)
16. threads: Perl interpreter-based threads (threads 2.45). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/threads> (acessado em 2026-12-01)
17. `perlthrtut`: tutorial on threads in Perl (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlthrtut> (acessado em 2026-12-01)
18. Thread::Queue: thread-safe queues (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/Thread::Queue> (acessado em 2026-12-01)
19. `perlfunc`: Perl builtin functions (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlfunc> (acessado em 2026-12-01)
20. `perlfilter`: source filters (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlfilter> (acessado em 2026-12-01)
21. `perlxs`: XS language reference manual (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlxs> (acessado em 2026-12-01)
22. `perlclass`: Perl class syntax reference (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlclass> (acessado em 2026-12-01)
23. `perlpolicy`: Perl development policies (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlpolicy> (acessado em 2026-12-01)
