# Delphi

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative and object-oriented (Object Pascal) [1][2].

> The examples use the Delphi dialect of Object Pascal, compiled by Free Pascal
> 3.2.2 (`{$mode delphi}`); the desktop example also uses Lazarus 4.8 (LCL).
> Embarcadero Delphi itself is not used. See [cli/](cli/) and [desktop/](desktop/).

See also: [paradigms](../../docs/paradigms.md#object-oriented)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Free Pascal 3.2.2 in Delphi mode (`{$mode delphi}`) | 🔶 |
| desktop | [desktop/](desktop/) | Lazarus 4.8 (LCL, Cocoa) with Free Pascal 3.2.2 | 🔶 |

## History

Delphi is a development product for Object Pascal. Borland launched Delphi 1.0
at the Software Development West conference in San Francisco on 14 February
1995 [3]. The Borland team that released it included Anders Hejlsberg [4], who
was the chief architect of the Delphi product line [5]. Delphi 1.0 was 16-bit
only; the 32-bit Delphi 2.0 followed in 1996 [6]. Delphi combined Object
Pascal with a visual form builder [6]. Hejlsberg joined Microsoft in 1996 [5],
where he became the chief designer of C# [5]. Object Pascal is a dialect of
Pascal; the history of Pascal and Turbo Pascal is on the
[Pascal page](../pascal/README.md).

Today Delphi is an Embarcadero product. In November 2026, the Embarcadero
product page lists Delphi 13.2 as the current version, part of RAD Studio
13.2 Florence [7]. Its FireMonkey framework builds programs for Windows,
Linux, macOS, iOS and Android, and a free Community Edition of Delphi 13 is
available [7].

Free Pascal is a separate, free compiler for Pascal and Object Pascal. Its Delphi
mode (`{$mode delphi}`) accepts Delphi-style code [2]. Lazarus is a free,
Delphi-like IDE and component library (LCL) built on Free Pascal [8].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 1995 | Borland launches Delphi 1.0 (16-bit) on 14 February | [3][6] |
| 1996 | Delphi 2.0, 32-bit | [6] |
| 1996 | Anders Hejlsberg, chief architect of Delphi, joins Microsoft | [5] |
| 2026 | Delphi 13.2 (RAD Studio 13.2 Florence) is the current Embarcadero version | [7] |
| 2026 | Lazarus 4.8 (with Free Pascal 3.2.2), the versions used by the desktop example | [8][9] |

The Turbo Pascal milestones are on the [Pascal page](../pascal/README.md).

## Market usage today

Every number below has its date and source. They change every year.

- **TIOBE Index, November 2026:** "Delphi/Object Pascal" is #19 with a
  rating of 0.78% (−1.28% from a year earlier); it was #8 in November
  2025 [10].
- **Stack Overflow Developer Survey 2026:** 1.9% of all respondents (267
  of 14,099) used Delphi [11].

The two numbers measure different things: TIOBE counts search-engine
results, and the Stack Overflow survey counts the developers who answered
it. Neither breaks out Free Pascal or Lazarus. The Pascal page has its own
figures: [pascal/README.md](../pascal/README.md).

## Importance then and now

Delphi made visual, event-driven Windows programming with a compiled language
much quicker for many developers [6]. Free Pascal and Lazarus keep the Delphi
dialect and its component model available as free software [2][8]. The
examples here use them, so they build with a free toolchain.

## Comparing the categories

The two categories share the Pascal source rules. `cli` is a console program
(`WriteLn`). `desktop` is a Lazarus project (`hello.lpi`, `hello.lpr`) that
opens a window through the LCL. See [cli/README.md](cli/README.md) and
[desktop/README.md](desktop/README.md).

## Why there is no web version

No web version is implemented. Delphi is known for its visual form builder for
Windows desktop programs [6], so this folder shows a console program and a
desktop form, the two kinds that Free Pascal and Lazarus build here [2][8].

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The language facts come from the Free Pascal Reference Guide
[12], which describes the Pascal language as the compiler used here (Free Pascal
in Delphi mode) implements it, from the Free Pascal User's Guide [2], from the
Embarcadero Delphi anniversary page [4] and from the Free Pascal home page
[9]. The Embarcadero documentation pages could not be read by automated
requests, so facts about Embarcadero Delphi itself are limited to [4]. "Not
stated" means "not found in the pages read". The
[comparison page](../../docs/expressiveness.md) puts this language next to the
others.

**Good for:** building desktop and mobile applications quickly with a visual environment, in the vendor's words: "Rapid application development is a core philosophy behind Delphi and is infused into every aspect of the development tool." [4] Guide: [Mobile and desktop apps](../../docs/which-language.md#mobile-and-desktop-apps), [Legacy and business systems](../../docs/which-language.md#legacy-and-business-systems).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "The R&D team at Borland Software Corporation which included Anders Hejlsberg, Gary Whizin, Chuck Jazdzewski, Dave Scofield, Allen Bauer, Hank Cox, Marc Cousineau, and Ray Kaestner released Delphi and changed the software development world forever." [4] Current version: "Delphi 13.2 (September 2026)" [4]. The repo compiles with Free Pascal: "Version 3.2.2 is the latest stable version of Free Pascal." [9] License of Free Pascal: "The packages and runtime library come under a modified Library GNU Public License to allow the use of static libraries when creating applications." [9] Delphi license and a standard for Delphi: not stated by official sources. Delphi mode: "Delphi compatibility mode. In this mode, the compiler tries to resemble the Delphi compiler as best as it can: Most Delphi 7 and above features are implemented." [2] |
| 2 | Level of abstraction | "Variables are explicitly named memory locations with a certain type." [12] Jumps exist: "A label is a name for a location in the source code to which can be jumped to from another location with a goto statement." [12] Statements and expressions are separate chapters: "A simple statement cannot be decomposed in separate statements." [12] Whole-collection work: "When static array-type variables are assigned to each other, the contents of the whole array is copied." [12] "The following operations on sets can be performed with operators: union, difference, symmetric difference, inclusion and intersection." [12] The reference states no algebraic laws. |
| 3 | Paradigms, execution, typing | "Procedural." [12] "Free Pascal supports object oriented programming." [12] "Strongly typed." [12] Compiled: "Free Pascal is a 32- and 64-bit Pascal compiler." [2] Static or dynamic checking is not stated in those words; related: "If no such function is found, a compiler error is generated." [12] Type inference is not described. |
| 5 | Where it is used and why | "Object Pascal is the core language at the heart of the Delphi development environment." [4] "Rapid application development is a core philosophy behind Delphi and is infused into every aspect of the development tool." [4] Adoption figures: see Market usage today. |
| 7 | Ecosystem | The Free Pascal home page lists Packages, Wiki, Forum, Documentation, Bug tracker and Mailing Lists [9]. Embarcadero package manager and community pages: not stated by official sources in the pages read. |
| 8 | Teaching value | Our reading: a student sees that Pascal puts hiding in the unit (an interface part and an implementation part) [12], that generics, operator overloading and variant records are part of the dialect [12], and that the Delphi dialect is a compiler mode, not a separate language [2], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/) and [desktop](desktop/) implementations (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of places edited. Searched the reference chapters on classes, interfaces, generics and units [12]. |
| E2 Extension | Not stated by official sources whether a forgotten case is found before run time. Searched the same chapters. |
| E3 Domain modeling | The reference lists what exists: "Free Pascal supports fixed records and records with variant parts." [12] Classes, interfaces and generics have their own chapters [12]. |
| E4 Information hiding | "The interface part declares all identifiers that must be exported from the unit." [12] "Strict Private All fields and methods that are in a strict private block, can only be accessed from methods of the class itself." [12] "Private All fields and methods that are in a private block, can only be accessed in the module (i. e. unit) that contains the class definition." [12] |
| E5 Notation | "Operator overloading is, in essence, a powerful notational tool; but it is also not more than that, since the same results can be obtained with regular function calls." [12] Sets have operators [12]. Style: "Easy syntax, rather verbose, yet easy to read." [12] |
| E6 Concurrency | Not stated by official sources as a model in the language reference. The only rule found: "For a program which uses threads, the variables can be really global, i. e. the same for all threads, or thread-local: this means that each thread gets a copy of the variable." [12] Whether named state together with concurrency is risky: not stated. |
| E7a Growing: vocabulary | User-defined operators: yes: "This means that it is possible to define the action of some operators on self-defined types, and thus allow the use of these types in mathematical expressions." [12] Generics: yes: "Generics are templates for generating other types." [12] Value types: not stated by official sources. User words that look like built-in ones: not stated. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism for the programmer is stated. The reference calls its own implementation of generics a macro that the compiler replays [12], which is not a facility for the programmer. |
| E8 Price and escape hatches | Cost: not stated as a trade-off. Escape hatches: "The external modifier can be used to declare a function that resides in an external object file." [12] Inline assembler: "The following is an example of assembler inclusion in Pascal code." [12] "Free Pascal treats pointers much the same way as C does." [12] On speed, the vendor states a compile-time claim: "The Object Pascal compiler can compile over a million lines of code in only a few seconds in some cases." [4] |

**Scale of evidence:** every cell comes from the Free Pascal Reference Guide,
the Free Pascal User's Guide and the two project pages listed above, read
2026-12-02; the Embarcadero documentation could not be read. Fourteen of the 25
concept cells are "not stated by official sources".

**Insights**

1. "The variant part must be last in the record." [12]
   Our reading: a tagged union is a part of the record declaration, not a
   separate kind of type.
2. "Strict Private All fields and methods that are in a strict private block, can only be accessed from methods of the class itself." [12]
   Our reading: hiding works at two levels, the unit and the class section.
3. "They are implemented as a kind of macro which is stored in the unit files that the compiler generates" [12]
   Our reading: generics are expanded by the compiler when a type is specialized.

**Use it when / avoid it when:** use it for fast application building with a
visual environment: "The Ultimate IDE For Creating Cross-Platform, Natively
Compiled Apps" [4]. The project states no non-goal; the closest limit of the
compiler used here is: "Unlike Delphi, Free Pascal does not support the keyword
Packed for all structured types." [12]

## Sources

1. Free Pascal Reference Guide, chapter 6 "Classes" (the Delphi approach to object-oriented programming). Free Pascal. <https://www.freepascal.org/docs-html/ref/refch6.html> (accessed 2026-11-20)
2. Free Pascal User's Guide, compiler modes (Delphi mode). Free Pascal. <https://gitlab.com/freepascal.org/fpc/documentation/-/blob/main/tex/user.tex> (accessed 2026-11-10)
3. David Intersimone, "Celebrating the 30th Anniversary of Delphi Version 1.0's Launch", Embarcadero blog, 14 February 2025. <https://blogs.embarcadero.com/celebrating-the-30th-anniversary-of-delphi-version-1-0s-launch/> (accessed 2026-11-20)
4. Celebrating Delphi's anniversary (the Borland team that released Delphi). Embarcadero. <https://delphi.embarcadero.com/> (accessed 2026-11-20)
5. "Microsoft's Anders Hejlsberg Receives Prestigious Excellence in Programming Award", Microsoft News, 11 April 2001. <https://news.microsoft.com/source/2001/04/11/microsofts-anders-hejlsberg-receives-prestigious-excellence-in-programming-award/> (accessed 2026-11-20)
6. Tim Anderson, "25 years of Delphi", The Register, 14 February 2020 (secondary source). <https://www.theregister.com/software/2020/02/14/25-years-of-delphi-and-no-oracle-in-sight-not-a-visual-basic-killer-but-hard-to-kill/360875> (accessed 2026-11-20)
7. Delphi product page (Delphi 13.2, FireMonkey platforms, Community Edition). Embarcadero. <https://www.embarcadero.com/products/delphi> (accessed 2026-11-20)
8. Lazarus home page (Lazarus 4.8, Free Pascal 3.2.2). Lazarus. <https://www.lazarus-ide.org/> (accessed 2026-11-10)
9. Free Pascal home page (version 3.2.2 as the latest stable release). Free Pascal. <https://www.freepascal.org/> (accessed 2026-11-10)
10. TIOBE Index for November 2026 (Delphi/Object Pascal). TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-20)
11. 2026 Stack Overflow Developer Survey: programming languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
12. Free Pascal Reference Guide, version 3.2.2. Michael Van Canneyt. Free Pascal. <https://www.freepascal.org/docs-html/ref/ref.html> (accessed 2026-12-02)
