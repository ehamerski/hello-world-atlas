# Pascal

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative (procedural, structured). Niklaus Wirth designed
Pascal "both as a convenient basis to teach programming and as an efficient
tool to write large programs" [1]. Object Pascal, the dialect of Delphi and
Lazarus, adds object orientation: Free Pascal's `objfpc` mode "includes
classes, interfaces and exceptions" [2].

See also: [paradigms](../../docs/paradigms.md#imperative) (how this paradigm
compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Free Pascal (ISO 7185 mode) | ✅ |
| desktop | [desktop/](desktop/) | Lazarus LCL (`lazbuild`) | ✅ |
| web | – | not implemented, see [Why there is no web version](#why-there-is-no-web-version) | – |

## History
Pascal comes from ETH Zürich. Niklaus Wirth "became Professor of
Informatics at ETH Zurich" in 1968 [3] and "developed the languages Pascal
between 1968 and 1970" [4]. His report *The Programming Language Pascal* is
dated November 1970 [1]. It explains the goal: "emphasis was placed on
keeping the number of fundamental concepts reasonably small", and it
reports a working compiler: "A one-pass compiler has been constructed for
the CDC 6000 computer family; it is expressed entirely in terms of Pascal
itself" [1].

Pascal then moved to personal computers. "Turbo Pascal was introduced by
Borland in November 1983" [5], and Borland's object-oriented successor,
Delphi, followed: "Delphi 1 (Feb 14, 1995)" [6]. ISO also
standardized Pascal as ISO 7185 (Standard Pascal) and ISO/IEC 10206
(Extended Pascal). Free Pascal has a compatibility mode for each [2][7].

The free compilers came next. "Free Pascal was started by Florian Klämpfl,
Germany", with "06/1993: project start" and "07/2000: 1.0 released" [8].
"Lazarus was started in February of 1999" [9] to give Free Pascal a
Delphi-like IDE and component library. Lazarus 1.0 was announced on
2012-08-29 [10].

Wirth received the 1984 ACM Turing Award "for developing a sequence of
innovative computer languages Euler, Algol-W, Pascal, and Modula" [4]. He
"died on 1 January 2024, just weeks before his 90th birthday" [11].

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 1968–1970 | Wirth develops Pascal at ETH Zürich | [3][4] |
| 1970-11 | *The Programming Language Pascal* (report); first compiler for the CDC 6000 | [1] |
| 1983-11 | Borland's Turbo Pascal | [5] |
| 1984 | ACM Turing Award to Niklaus Wirth | [4][11] |
| 1993-06 | Free Pascal project starts | [8] |
| 1995-02-14 | Delphi 1 (Object Pascal, visual forms) | [6] |
| 1999-02 | Lazarus project starts | [9] |
| 2000-07 | Free Pascal 1.0 | [8] |
| 2012-08 | Lazarus 1.0 | [10] |
| 2021-05 | Free Pascal 3.2.2, still the latest stable release; used in both folders here | [12] |
| 2026-06-11 | Lazarus 4.8, used in [desktop](desktop/) | [13] |

## Market usage today
Every number below has its date and source. They change every year.

- **TIOBE Index, October 2026:** "Delphi/Object Pascal" is #19 with a
  rating of 0.83%. It was #9 in October 2025 [14]. TIOBE has no separate
  "Pascal" entry in its top 20.
- **Stack Overflow Developer Survey 2026:** 1.9% of all respondents used
  Delphi (267 respondents). Pascal is not listed separately [15].

The two numbers measure different things: TIOBE counts search-engine
results, and the Stack Overflow survey counts the developers who answered
it. Both sources report Delphi, the commercial Object Pascal product, and
the figures above do not break out Free Pascal or Lazarus.

## Importance then and now
- **Then (1970s–1990s):** Pascal was built for teaching [1]. ETH says
  Wirth "achieved world fame by developing the Pascal programming
  language" [11]. Turbo Pascal and then Delphi brought it to PC
  programmers [5][6].
- **Now:** Free Pascal is "a mature, versatile, open source Pascal
  compiler" [12], and Lazarus describes its range as "file browsers, image
  viewers, database applications, graphics editing software, games, 3D
  software, medical analysis software or any other type of software" [13].
  The commercial branch, Delphi, is the one the surveys measure [14][15].
- **In teaching:** the two folders show two forms of Pascal. The
  [cli](cli/) uses the small, strict language of the 1970 report (ISO 7185
  mode); the [desktop](desktop/) uses Delphi-style Object Pascal with
  classes, units, and a form designer file.

## Comparing the categories
| | [cli](cli/) | [desktop](desktop/) |
|---|---|---|
| Dialect | ISO 7185 Standard Pascal (`-Miso`) | Object Pascal (`{$mode objfpc}{$H+}`) |
| Build | `fpc` on one file | `lazbuild` on a Lazarus project, which calls `fpc` |
| Source files | `hello.pas` | `hello.lpi`, `hello.lpr`, `mainunit.pas`, `mainunit.lfm` |
| Library | Free Pascal runtime library only | the LCL (Lazarus Component Library) |
| How it ends | after the last statement | when the window is closed (event loop) |
| First build on the dev machine | under 1 second | about 50 seconds (the LCL is compiled once) |

Compared with the other languages: Pascal marks blocks with
`begin ... end`, like the [Ada cli](../ada/cli/), whereas C, Java, and Go use
braces. Its keywords are case-insensitive, like those of Fortran and
COBOL. Its desktop version describes the window in a separate text file
(`mainunit.lfm`), as the [Node.js desktop](../node/desktop/) does with
`index.html`; the [C](../c/desktop/) and [C#](../csharp/desktop/)
desktop versions build their window in code.

## Why there is no web version
This repository has no web version of Pascal. A category stays only if a
maintained, mainstream, and reasonably simple toolchain exists for it on
all target platforms.

Web programming in Pascal is possible, but none of the options below is a
mainstream web stack, so this repository leaves the web category out. The
options are:
- **fcl-web**, part of Free Pascal: "Web(app) related parts of Free
  Component Libraries (FCL), FPC's OOP library" [16]. It ships with FPC.
- **pas2js**, also from the Free Pascal project: "an open source Pascal to
  JavaScript transpiler" [17], for the browser side, not for a server.
- **Third-party frameworks** such as Brook ("Microframework which helps to
  develop web Pascal applications") [18] and mORMot 2 (an "RTL/ToolBox in
  modern Object Pascal, up to a Client-Server ORM/SOA/MVC Framework") [19]
  are separate projects, installed on top of Free Pascal.
- **Usage:** Pascal as a whole is #19 on TIOBE and used by 1.9% of the
  Stack Overflow 2026 respondents (as Delphi) [14][15], so Pascal web
  frameworks serve a small share of developers.

Pascal therefore keeps the cli and the desktop versions, where Free Pascal
and Lazarus are the standard free tools.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The language facts come from the Free Pascal Reference Guide
[20], which describes the Pascal language as the compiler used here (Free
Pascal 3.2.2) implements it. The guide covers the Object Pascal dialect of the
[desktop](desktop/) folder; the [cli](cli/) folder uses the ISO 7185 mode, which
the User's Guide [21] describes. Other facts come from the Programmer's Guide
[22], the Run-Time Library reference [23], the Free Pascal home page [12], FAQ
[8] and wiki [24], the IEEE Computer Society page on Niklaus Wirth [4] and the
Lazarus page [9]. The ISO 7185 text is paywalled and was not read, and the
original 1970 report is a scanned image that could not be read as text. "Not
stated" means "not found in the pages read".
The [comparison page](../../docs/expressiveness.md) puts this language next
to the others.

**Good for:** teaching programming, in the project's words: "Easy syntax, rather verbose, yet easy to read. Ideal for teaching." [20] Guide: [Teaching first programming](../../docs/which-language.md#teaching-first-programming).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "The language Pascal was originally designed by Niklaus Wirth around 1970." [20] "in 1968 he joined ETH Zurich, where he developed the languages Pascal between 1968 and 1970 and Modula-2 between 1979 and 1981." [4] The compiler used here: "Free Pascal was started by Florian Klämpfl, Germany" [8]. Current version: "Version 3.2.2 is the latest stable version of Free Pascal." [12] License of Free Pascal: "The packages and runtime library come under a modified Library GNU Public License to allow the use of static libraries when creating applications." [12] License of the language: not stated by official sources. Standard: "ISO Standard Pascal, ISO 7185 mode. In this mode, the compiler complies with the requirements of level 0 and level 1 of ISO/IEC 7185." [21] |
| 2 | Level of abstraction | "Variables are explicitly named memory locations with a certain type." [20] Jumps exist: "A label is a name for a location in the source code to which can be jumped to from another location with a goto statement." [20] Statements and expressions are separate chapters: "A simple statement cannot be decomposed in separate statements." [20] Whole-collection work: "When static array-type variables are assigned to each other, the contents of the whole array is copied." [20] "The following operations on sets can be performed with operators: union, difference, symmetric difference, inclusion and intersection." [20] The reference states no algebraic laws. |
| 3 | Paradigms, execution, typing | "Procedural." [20] "Free Pascal supports object oriented programming." [20] "Strongly typed." [20] Compiled: "Free Pascal is a 32- and 64-bit Pascal compiler." [21] Checks happen at both times: "The type of this data must be known at compile time." [20] "Trying to access an element with an index that is outside the declared range will generate a run-time error (if range checking is on)." [20] Type inference: not stated by official sources. |
| 5 | Where it is used and why | "Easy syntax, rather verbose, yet easy to read. Ideal for teaching." [20] "Free Pascal is a mature, versatile, open source Pascal compiler." [12] "Lazarus is a Delphi compatible cross-platform IDE for Free Pascal." [9] Adoption figures: see Market usage today. |
| 7 | Ecosystem | Packages: "Fppkg is the Free Pascal package manager." [24] Standard library: Free Pascal "consists of several parts : 1. The compiler program itself. 2. The Run-Time Library (RTL). 3. The packages." [21] The home page lists Wiki, Forum, Documentation, Bug tracker and Mailing Lists [12]. Governance rules: not stated by official sources in the pages read. |
| 8 | Teaching value | Our reading: a student sees that Pascal puts hiding in the unit (an interface part and an implementation part) [20], that a record can hold a variant part chosen by a tag [20], and that one compiler offers two dialects through modes, ISO 7185 for the cli folder and Object Pascal for the desktop folder [21], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/) and [desktop](desktop/) implementations (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of places edited. Searched the reference chapters on classes, interfaces, generics and units [20]. |
| E2 Extension | Not stated by official sources whether a forgotten case is found before run time. Searched the same chapters. |
| E3 Domain modeling | The reference lists what exists: "Free Pascal supports fixed records and records with variant parts." [20] Classes, interfaces and generics have their own chapters [20]. |
| E4 Information hiding | "The interface part declares all identifiers that must be exported from the unit." [20] "Strict Private All fields and methods that are in a strict private block, can only be accessed from methods of the class itself." [20] "Private All fields and methods that are in a private block, can only be accessed in the module (i. e. unit) that contains the class definition." [20] |
| E5 Notation | "Operator overloading is, in essence, a powerful notational tool; but it is also not more than that, since the same results can be obtained with regular function calls." [20] Sets have operators [20], and "There is only one dynamic array operator: +." [20] Style: "Easy syntax, rather verbose, yet easy to read." [20] Element-wise arithmetic on numeric arrays: not stated by official sources. |
| E6 Concurrency | The model is threads from the run-time library: "BeginThread starts a new thread and executes ThreadFunction in the new thread." [23] The language has one construct for it: "There is a language construct available for thread-local storage ( ThreadVar )" [22]. Global variables are shared by default: "For a program which uses threads, the variables can be really global, i. e. the same for all threads, or thread-local: this means that each thread gets a copy of the variable." [20] "When programming threads, it is sometimes necessary to avoid concurrent access to certain resources, or to avoid having a certain routine executed by two threads." [22] "The programmer must make sure that the data is accessible from the thread and does not go out of scope before the thread has accessed it." [22] |
| E7a Growing: vocabulary | User-defined operators: yes: "This means that it is possible to define the action of some operators on self-defined types, and thus allow the use of these types in mathematical expressions." [20] Generics: yes: "Generics are templates for generating other types." [20] Value types: not stated by official sources beyond value parameters: "When parameters are declared as value parameters, the procedure gets a copy of the parameters that the calling statement passes." [20] User words that look like built-in ones: "Class, record and type helpers can be used to add methods to an existing class, record or simple type, without making a derivation of the class or re-declaring the record." [20] |
| E7b Growing: rules of meaning | The compiler has text macros, off by default: "any occurrence of the macro in the pascal source will be replaced with the value of the macro (much like the macro support in the C preprocessor)" [22]. The reference describes generics as a compiler-side replay: "They are implemented as a kind of macro which is stored in the unit files that the compiler generates, and which is replayed as soon as a generic class is specialized." [20] |
| E8 Price and escape hatches | "By default, pascal types are unmanaged. That means that variables must be explicitly initialized, finalized, memory allocated and so on." [20] "Free Pascal treats pointers much the same way as C does." [20] The Programmer's Guide lists a speed cost: "Do not use ansistrings, widestrings and exception support, as these require a lot of code overhead." [22] Escape hatches: "The external modifier can be used to declare a function that resides in an external object file." [20] "Free Pascal supports the use of assembler in code, but not inline assembler macros." [20] Range checking can be switched off: "(if range checking is on)" [20]. |

**Scale of evidence:** every cell comes from the Free Pascal Reference Guide,
the User's Guide, the Programmer's Guide, the Run-Time Library reference and
the project pages listed above, read 2026-12-02. Nine of the 25 concept cells
are "not stated by official sources".

**Insights**

1. "The variant part must be last in the record." [20]
   Our reading: a tagged union is a part of the record declaration, not a
   separate kind of type.
2. "Strict Private All fields and methods that are in a strict private block, can only be accessed from methods of the class itself." [20]
   Our reading: hiding works at two levels, the unit and the class section.
3. "This requires that the sources be compiled in macpas or ISO mode, or that the nestedprocvars modeswitch be activated" [20]
   Our reading: a nested procedure can be stored in a procedural variable only
   under a mode or switch, and ISO mode is one of them, so the strict dialect
   of the cli folder has this feature; the manual does not say whether the
   value may outlive its enclosing procedure.

**Use it when / avoid it when:** use it for teaching: "Ideal for teaching." [20]
The project states no non-goal; the closest limit is: "Do not use ansistrings,
widestrings and exception support, as these require a lot of code overhead." [22]

## Sources

1. Niklaus Wirth, *The Programming Language Pascal*, ETH Zürich, November 1970 (second edition July 1971). ETH Research Collection, DOI 10.3929/ethz-a-004150844. <https://www.research-collection.ethz.ch/server/api/core/bitstreams/8bd8f312-3c90-4bc5-9081-63943ff3902a/content> (accessed 2026-11-01)
2. Free Pascal User's Guide, compiler modes, LaTeX source. Free Pascal, GitLab. <https://gitlab.com/freepascal.org/fpc/documentation/-/blob/main/tex/user.tex> (accessed 2026-11-01)
3. Niklaus Wirth (profile). IEEE Computer Society. <https://www.computer.org/profiles/niklaus-wirth> (accessed 2026-11-01)
4. Niklaus Wirth (Computer Pioneers). IEEE Computer Society History. <https://history.computer.org/pioneers/wirth.html> (accessed 2026-11-01)
5. Turbo Pascal turns 40. Embarcadero blog. <https://blogs.embarcadero.com/turbo-pascal-turns-40/> (accessed 2026-11-01)
6. The long and winding road to today's Delphi: happy 29th birthday. Embarcadero blog. <https://blogs.embarcadero.com/the-long-and-winding-road-to-todays-delphi-happy-29th-birthday/> (accessed 2026-11-01)
7. `fpc -h`, the command-line help of Free Pascal 3.2.2 (`-Miso` "ISO 7185 mode", `-Mextendedpascal` "ISO 10206 mode"; run on the dev machine, 2026-11-01).
8. Free Pascal FAQ (history). Free Pascal. <https://www.freepascal.org/faq.html> (accessed 2026-11-01)
9. About Lazarus. Lazarus. <https://www.lazarus-ide.org/index.php?page=about> (accessed 2026-11-01)
10. [Lazarus] Lazarus 1.0 Release (mailing list, 2012-08-29). Lazarus. <https://lists.lazarus-ide.org/pipermail/lazarus/2012-August/206047.html> (accessed 2026-11-01)
11. Computer pioneer Niklaus Wirth has died. ETH Zürich News, January 2024. <https://ethz.ch/en/news-and-events/eth-news/news/2024/01/computer-pioneer-niklaus-wirth-has-died.html> (accessed 2026-11-01)
12. Free Pascal (home page: "Version 3.2.2 is the latest stable version of Free Pascal", release news May 2021). <https://www.freepascal.org/> (accessed 2026-11-01)
13. Lazarus home page (description, news "Lazarus Bugfix Release 4.8 - June 11, 2026"). Lazarus. <https://www.lazarus-ide.org/> (accessed 2026-11-01)
14. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-01)
15. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-01)
16. fcl-web `fpmake.pp` (package description). Free Pascal, GitLab. <https://gitlab.com/freepascal.org/fpc/source/-/blob/main/packages/fcl-web/fpmake.pp> (accessed 2026-11-01)
17. pas2js README. Free Pascal, GitLab. <https://gitlab.com/freepascal.org/fpc/pas2js/-/blob/main/README.md> (accessed 2026-11-01)
18. risoflora/brookframework. GitHub. <https://github.com/risoflora/brookframework> (accessed 2026-11-01)
19. synopse/mORMot2. GitHub. <https://github.com/synopse/mORMot2> (accessed 2026-11-01)
20. Free Pascal Reference Guide, version 3.2.2. Michael Van Canneyt. Free Pascal. <https://www.freepascal.org/docs-html/ref/ref.html> (accessed 2026-12-02)
21. Free Pascal User's Guide, version 3.2.2 (compiler modes). Free Pascal. <https://www.freepascal.org/docs-html/user/user.html> (accessed 2026-12-02)
22. Free Pascal Programmer's Guide, version 3.2.2 (macros, threads, tips for faster code). Free Pascal. <https://www.freepascal.org/docs-html/prog/prog.html> (accessed 2026-12-02)
23. Free Pascal Run-Time Library reference, unit System: BeginThread. Free Pascal. <https://www.freepascal.org/docs-html/rtl/system/beginthread.html> (accessed 2026-12-02)
24. Fppkg. FPC/Lazarus wiki. <https://wiki.freepascal.org/fppkg> (accessed 2026-12-02)
