# Clipper

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative (procedural), dynamically typed. A Clipper program
is a set of procedures and functions that run statements in order. The
language "is a superset of dBASE III+, and also shares some features with
C/C++ and Smalltalk"; it is "a general-purpose, high-level programming
language well suited to corporate and commercial applications
development" [1]. It belongs to the **xBase** family, the languages that
grew out of dBASE. Clipper 5 added local variables and code blocks [3],
but the Hello World here is plain procedural code.

See also: [paradigms](../../docs/paradigms.md#imperative) (how this paradigm
compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

The Hello World is compiled with **Harbour**, Clipper's free,
open-source successor ("100% compatible with Clipper compilers" [2]).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Harbour | ✅ |
| desktop | – | not implemented, see [Why there is no desktop or web version](#why-there-is-no-desktop-or-web-version) | – |
| web | – | not implemented, same section | – |

## History
Clipper started as a **compiler for dBASE**, the database language of
Ashton-Tate on MS-DOS PCs. A history page by Clipper
developer Greg Holmes tells a story that, in the words of "insiders", "is not
far from the truth": an Ashton-Tate employee, Brian Russell, and a
consultant, Barry ReBell, were "expressing their annoyance at the fact that
Ashton-Tate had not created a compiler for the dBase language", and
founded Nantucket to build one [3]. "There were four "seasonally" named
versions of the compiler: Winter 85, Spring 86, Autumn 86, Summer 87",
which "clearly billed themselves as dBase compilers" [3].

**Clipper 5** changed that: "No longer billed as a dBase compiler, Clipper
became an "Application Development System"", with concepts "borrowed from
C and other languages" such as the `++` operator [3].

In May 1992 Nantucket's founder "sold Nantucket to Computer Associates
International Inc" [4], and the product became **CA-Clipper**. By March
1998 the Clipper FAQ reported that it had "definitely stopped evolving;
CA has announced that 5.3 will be the last significant release and only
maintenance patches will be forthcoming", with 5.3b current [1].

Other compilers kept the language going. The 1998 FAQ already counted
"FlagShip, xBase++, x2c, FORCE, and Visual Objects" as "Clipper clones,
improvements, and adaptations" [1]. **Harbour** is the free software one:
it describes itself as "backward compatible with Clipper/xBase" and runs
on macOS, Linux, Windows and more [5]. Its source code carries the
copyright line "Copyright (c) 1999-2025" (printed by `hbmk2 -build`).
Harbour 3.0.0 was released on 2011-07-17 [2], and **Harbour 3.2.0**, "the
first official stable release since 3.0.0 (2011)", on 2026-07-07 [6].

## Milestones
| Date | Milestone | Source |
|---|---|---|
| "Winter 85" | First Nantucket Clipper release, a dBASE compiler | [3] |
| "Summer 87" | Last seasonal release, sold as a "dBase III® compiler" | [3] |
| Clipper 5 | No longer a dBASE compiler: an "Application Development System" | [3] |
| 1992-05 | Computer Associates buys Nantucket; the product becomes CA-Clipper | [4] |
| by 1998-03 | CA announces 5.3 as the last significant release; 5.3b is current | [1] |
| 2011-07-17 | Harbour 3.0.0 | [2] |
| 2026-07-07 | Harbour 3.2.0, the toolchain used in [cli](cli/) | [6] |

The release years of Clipper 5.0 and 5.3 are left out: no primary source
for them could be found.

## Market usage today
- **TIOBE Index, October 2026:** neither Clipper nor Harbour appears in
  the top 50 or in "The Next 50 Programming Languages" (#51 to #100). The
  only xBase language listed is `XBase++`, in the unranked #51-#100 list [7].
- **Stack Overflow Developer Survey 2026:** Clipper, Harbour and xBase are
  not among the languages of the survey [8].

No reliable, dated usage figure for Clipper or Harbour was found, so none
is given. Harbour itself is maintained: its GitHub repository has CI on
Linux, Windows and macOS [5] and a release in 2026 [6].

## Importance then and now
- **Then (late 1980s-1990s):** Clipper turned dBASE programs into
  stand-alone, compiled MS-DOS applications, and became a language of its
  own for "corporate and commercial applications development" [1].
- **Now:** Harbour keeps those programs alive on modern operating systems.
  It "can be used to make open source applications, free or nonfree
  products" [2], and lists "Native RDDs, SQL, ODBC" and support for "JSON,
  SSL, TCP/IP, XML" among its features [2]. An RDD is a "replaceable
  database driver" [9], the layer through which Clipper programs read and
  write their data files.
- **In teaching:** Clipper shows a language built around *commands* that
  are preprocessor rules: `?` and `??` look like statements, but
  `std.ch` turns them into the functions `QOut()` and `QQOut()` (see the
  [walkthrough](cli/README.md#step-by-step-walkthrough)). It also shows,
  like [COBOL](../cobol/cli/), a compiler that produces C, here as pcode
  for a virtual machine.

## Comparing the categories
Clipper has one category here, cli. The useful comparison is with the other
MS-DOS-era language in this repository, BASIC, and with COBOL, which also
compiles through C:

| | [Clipper cli](cli/) | [BASIC cli](../basic/cli/) | [COBOL cli](../cobol/cli/) |
|---|---|---|---|
| Dialect | Clipper 5 | QBasic / QuickBASIC 4.5 | COBOL-85 |
| Era of the dialect | MS-DOS business applications | MS-DOS PCs, hobby and teaching | mainframes |
| Statement that prints | `?? "Hello, World!"` then `?` | `PRINT "Hello, World!"` | `DISPLAY "Hello, World!".` |
| Entry point | `PROCEDURE Main()` | first statement of the file | first statement of `PROCEDURE DIVISION` |
| Types | dynamic | static, by name suffix or `DIM ... AS` | static, `PICTURE` clauses |
| Modern compiler | Harbour 3.2.0: Clipper → C (pcode) → machine code | QB64-PE 4.7.0: BASIC → C++ → machine code | GnuCOBOL 3.2: COBOL → C → machine code |
| Installed by | source build of the official release | build of the official macOS package | Homebrew |

## Why there is no desktop or web version
This repository has only the cli version of Clipper. A category stays only
if a maintained, mainstream, and reasonably simple toolchain exists for it
on all target platforms.

- **Clipper's own interface was the text screen.** CA-Clipper ran on
  "IBM-PC-type personal computers running DOS-like operating systems" [1];
  its screens were text screens drawn with commands such as `@...SAY`
  and `@...GET` [9]. Harbour reproduces that through its terminal drivers (GT), as the cli
  build shows.
- **Harbour's GUI and web options are optional contrib libraries.** The
  3.2.0 source tree has GUI terminals such as `gtqtc` (Qt) and `gtwvg`
  (Windows only), and an HTTP server library, `hbhttpd`, under
  `contrib/` [6]. They need extra system libraries (Qt for `gtqtc`) and are
  not part of the core that `install.sh` builds (`HB_BUILD_CONTRIBS=no`).
  A desktop or web Hello World would be mostly glue around them, not
  Clipper, so it was left out.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". There is no standard for Clipper. The language facts come
from the CA-Clipper 5.3 reference guide [9] and the 1998 Clipper FAQ [1],
both hosted by the Harbour project. The compiler facts come from Harbour, the
free compiler used here: its home page [2], README [5], release page [6],
reference guide [10] and license [11]. Harbour adds features that CA-Clipper
5.3 did not have (classes, threads, operator overloading); those cells say
"Harbour". "Not stated" means "not found in the pages read". No lab: answered
only from official text. The [comparison page](../../docs/expressiveness.md)
puts this language next to the others.

**Good for:** corporate and commercial applications, in the words of the Clipper FAQ: "It is a general-purpose, high-level programming language well suited to corporate and commercial applications development." [1] Guide: [Legacy and business systems](../../docs/which-language.md#legacy-and-business-systems).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | Creators, in a third-party history (not a vendor document): "The consultant was Barry ReBell and the Ashton-Tate employee was Brian Russell." [3] First release: no vendor year is stated; the history lists the versions "Winter 85, Spring 86, Autumn 86, Summer 87" [3]. Version used here: "Harbour 3.2.0 is the first official stable release since 3.0.0 (2011)." [6] The vendor product stopped: "it's definitely stopped evolving; CA has announced that 5.3 will be the last significant release and only maintenance patches will be forthcoming." [1] License of Harbour: "This program is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; either version 2 of the License, or (at your option) any later version." [11] Its libraries carry an exception: "The exception is that, if you link the Harbour libraries with other files to produce an executable, this does not by itself cause the resulting executable to be covered by the GNU General Public License." [11] Standard: not stated by official sources; the product defines the language: "The CA-Clipper compiler is (by definition) a fully conformant implementation of the CA-Clipper programming language for IBM-PC-type personal computers running DOS-like operating systems." [1] |
| 2 | Level of abstraction | "It is a general-purpose, high-level programming language well suited to corporate and commercial applications development." [1] State lives in variables: "The inline assignment operator (:=) assigns values of any data type to variables of any storage class." [9] Loops and early exits exist: "DO WHILE...ENDDO is a control structure that executes a block of statements repetitively, as long as lCondition evaluates to true (.T.)." [9] "If an EXIT statement is encountered, control branches to the nearest ENDDO or NEXT statement." [9] Whole-collection work is in the library, through code blocks: "AEval() is an array function that evaluates a code block once for each element of an array, passing the element value and the element index as block parameters." [9] "AEval() is similar to dbEval() which applies a block to each record of a database file." [9] Expressions and statements are kept apart: "Unlike the simple assign operator (=), the inline assignment operator (:=) can be used anywhere an expression or constant is allowed, including variable declaration statements." [9] The pages read state no algebraic laws. |
| 3 | Paradigms, execution, typing | "Clipper is a programming language, and it is also a compiler. The programming language is a superset of dBASE III+, and also shares some features with C/C++ and Smalltalk." [1] Harbour adds objects and threads: "multi-threading, object-oriented, scriptable programming language" [5]. Execution: Harbour writes C source by default and can also write a portable object file for its virtual machine: "-gc[<type>] output type: C source .c (default)" [10] "-gh output type: Harbour Portable Object .hrb" [10] Typing is dynamic: a variable takes any type, "The inline assignment operator (:=) assigns values of any data type to variables of any storage class." [9] and the type is found while running: "The data type of the return value depends on the actual data stored. Use ValType() to determine the data type." [9] Harbour lets a class variable carry an optional type: "type Optional data type specification from the following:" [10] Whether the type system is strong, and type inference: not stated by official sources. |
| 5 | Where it is used and why | "Clipper is a programming language, and it is also a compiler." [1] The FAQ names business use: "well suited to corporate and commercial applications development" [1], a statement from 1998. Harbour lists "Console, TUI, GUI, service/daemon, web apps" [2]. Adoption figures: not stated by official sources. |
| 7 | Ecosystem | Package manager: not stated by official sources; the README describes the build tool `hbmk2`, not a package manager [5]. Standard library: the reference guides, the "Clipper Reference Guide" [9] and the "Harbour Reference Guide" [10]. Community: "Harbour is a free and open source project." [2] |
| 8 | Teaching value | Our reading: a student sees that the English-looking commands are rewrite rules and not compiler keywords [9], that code blocks are values [9], and that a language can gain classes and threads while keeping old programs running [10], none of which a one-line Hello World shows. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of places edited. |
| E2 Extension | Not stated by official sources. |
| E3 Domain modeling | Not stated by official sources for CA-Clipper 5.3. For Harbour: "In Harbour, you can create your own classes—complete with Methods, Instance Variables, Class Variables and Inheritance." [10] |
| E4 Information hiding | "The STATIC statement declares variables and arrays that have a lifetime of the entire program but are only visible within the entity that creates them." [9] A source file can be a unit: "Static variables are visible to all procedures and functions in a program (.prg) file (i.e., have filewide scope) if they are declared before the first procedure or user-defined function definition in the file." [9] Functions can be file-private: "[STATIC] FUNCTION <idFunction>[(<idParam list>)]" [9] Locals stay local: "unlike private variables, are not visible within invoked routines" [9]. The other extreme exists: "This class of variable is said to have dynamic scope." [9] Harbour classes: "HIDDEN Specifies that this VAR is only accessible to the class where it was defined, and is not inherited by the subclasses." [10] |
| E5 Notation | "{ <exp list> } (literal array)" [9] Whole-array work goes through code blocks (`AEval`, `AScan`, `ASort`) [9]. Commands are rewrite rules: "In general, a command definition provides a way to specify an English language statement that is, in fact, a complicated expression or function call, thereby improving the readability of source code." [9] Whole-array arithmetic operators: not stated by official sources. |
| E6 Concurrency | The CA-Clipper 5.3 reference states no threads. Harbour: "multi-threading" [5]. Shared state and threads are coupled in a warning: "This function is not thread safe (by design), and programmers must be sure not to use it at the same time in two different threads, or not to use it together with a hb_inetConnect()." [10] "you are advised to use a thread MUTEX." [10] The thread API itself was not found in the pages read. |
| E7a Growing: vocabulary | User-defined operators: yes, in Harbour classes: "METHOD <MethodName>( [<param>] ) OPERATOR <op>" [10] Generics: not stated by official sources. Value types: not stated by official sources. User words like primitives: yes for commands: "All commands in CA-Clipper are defined using the #command directive and supplied in the standard header file, std.ch" [9]. |
| E7b Growing: rules of meaning | Two mechanisms: the macro operator, "a special operator that allows runtime compilation of expressions and text substitution within strings" [9], and the preprocessor directives `#command` and `#translate`, whose entry is titled "Specify a user-defined command or translation directive" [9]. The reference is organized by entries, not by numbered sections. |
| E8 Price and escape hatches | Types are checked while running: "The type of passed variable is checked at runtime (field or memvar)." [10] Strict compatibility is a rebuild option: "If you want a 100% compatible runtime libraries then you have to define HB_CLP_STRICT, using HB_USER_CFLAGS=-DHB_CLP_STRICT, then rebuild." [10] One feature carries a warning: "Warning! Modifying the parameter values may produce incorrect or unexpected results and, therefore, is strongly discouraged." [9] The project's performance claim: "Harbour is proven to be stable, robust and efficient." [2] C-level code sits beside the language: "In special cases when the value of a Harbour variable is stored internally in some static area (at C or assembler level), the garbage collector will be not able to scan such values since it doesn't know their location." [10] |

**Scale of evidence:** every cell comes from the CA-Clipper 5.3 reference guide,
the Clipper FAQ of March 1998, the Harbour pages and the third-party history
listed above, read 2026-12-03. Fourteen of the 25 concept cells are "not stated
by official sources". The vendor's Programming and Utilities Guide is not among
the pages read, so concepts that only that guide explains are marked "not
stated". Classes, threads and operator overloading are Harbour features, not
CA-Clipper 5.3.

**Insights**

1. "The advantage of a code block over a macro evaluation is that the result of the compilation of a string containing a code block can be saved and, therefore, need only be compiled once." [9]
   Our reading: Clipper has two ways to run code built at run time, text macros and code blocks, and the reference ranks them.
2. "All commands in CA-Clipper are defined using the #command directive and supplied in the standard header file, std.ch" [9]
   Our reading: the English-looking commands are not built into the compiler, so the same rule is open to the user.
3. "CA-Cl*pper only allowed creation of objects from a few standard classes." [10]
   Our reading: classes are a Harbour extension, not part of CA-Clipper 5.3.

**Use it when / avoid it when:** use it for business applications:
"It is a general-purpose, high-level programming language well suited to
corporate and commercial applications development." [1] The sources state no
non-goal; the closest limit is that the vendor product stopped:
"it's definitely stopped evolving; CA has announced that 5.3 will be the last
significant release and only maintenance patches will be forthcoming." [1]

## Sources

1. Clipper FAQ, part 3: "About Clipper and Visual Objects" (as of March 1998). The Oasis archive, hosted by the Harbour project. <https://harbour.github.io/the-oasis/docs/clipper-3.html> (accessed 2026-11-01)
2. Harbour home page (features, project status, license summary). Harbour project. <https://harbour.github.io/> (accessed 2026-11-01)
3. The CA-Clipper Story. Greg Holmes, The Holmes Page (a third-party history, not a vendor document). <https://ghservices.com/gregh/clipper/story.htm> (accessed 2026-11-01)
4. "Nantucket After Computer Associates". CBR (Computer Business Review), 1992-06-01, archived by Tech Monitor. <https://www.techmonitor.ai/?p=171092> (accessed 2026-11-01)
5. Harbour README. Harbour project, GitHub. <https://github.com/harbour/core> (accessed 2026-11-01)
6. Release v3.2.0 (2026-07-07). Harbour project, GitHub. <https://github.com/harbour/core/releases/tag/v3.2.0> (accessed 2026-11-01)
7. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-01)
8. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-01)
9. CA-Clipper 5.3 reference (commands and functions, RDDs). Computer Associates documentation, hosted by the Harbour project. <https://harbour.github.io/doc/clc53.html> (accessed 2026-11-01)
10. Harbour Reference Guide, Harbour core (starter's guide, compiler options, extensions, classes, network functions). Harbour project. <https://harbour.github.io/doc/harbour.html> (accessed 2026-12-03)
11. LICENSE.txt. Harbour project, GitHub. <https://github.com/harbour/core/blob/master/LICENSE.txt> (accessed 2026-12-03)
