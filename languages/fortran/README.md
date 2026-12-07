# Fortran

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative (procedural), with modules and array operations.
Since Fortran 2003 it also supports object orientation ("the major changes
concern object orientation and interfacing with C" [1]). Fortran was made
for numerical work: the Fortran-lang website says it "has been designed from the ground up for
computationally intensive applications in science and engineering" [2].

See also: [paradigms](../../docs/paradigms.md#imperative) (how this paradigm
compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | GFortran (`gfortran`) | ✅ |
| desktop | – | not implemented, see [Why there is no desktop or web version](#why-there-is-no-desktop-or-web-version) | – |
| web | – | not implemented, same section | – |

## History
Fortran is older than the two languages it is compared with below
([COBOL](../cobol/README.md), 1959–1960, and [Ada](../ada/README.md),
1983). IBM's history page says that John Backus, at IBM, wanted programs written in something resembling
mathematical notation: "In 1953, he was given a budget to hire a small team
to test the feasibility of that notion" [3]. The team's "Preliminary Report:
Specifications for the IBM Mathematical FORmula TRANslating System,
FORTRAN" is dated 1954-11-10, and the first *Programmer's Reference
Manual* is dated 1956-10-15 [4]. "In 1957, the IBM Mathematical Formula
Translating System, or Fortran, debuted. Soon after, IBM made the first
Fortran compiler available to users of the IBM 704" [3]; it "was shipped in
April 1957" [4].

Fortran spread quickly: "By the mid-1960s, Fortran had become the first
national computing standard" [3], ANSI X3.9-1966, known as FORTRAN 66 [5].
FORTRAN 77 followed (ISO 1539-1980 [6]), then Fortran 90 (ISO/IEC
1539:1991 [5]) and Fortran 95 [5]. Fortran 2003 added object orientation and
interoperability with C [1], Fortran 2008 added coarrays for parallel
programs [7], and the current standard is Fortran 2023, "published November
2023" [8]. The committee is already working on the next one: WG5 lists a
"Fortran 2028 Committee Draft" (2026) [9].

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 1953 | John Backus gets a budget and a small team at IBM | [3] |
| 1954-11-10 | *Preliminary Report: Specifications for ... FORTRAN* | [4] |
| 1957-04 | First FORTRAN compiler ships for the IBM 704 | [3][4] |
| 1966 | FORTRAN 66 (ANSI X3.9-1966), "the first national computing standard" | [3][5] |
| 1978 / 1980 | FORTRAN 77 (ANSI, then ISO 1539-1980) | [5][6] |
| 1991 | Fortran 90 (ISO/IEC 1539:1991) | [5] |
| 1997 | Fortran 95 (ISO/IEC 1539:1997) | [5] |
| 2004 | Fortran 2003 (ISO/IEC 1539:2004): object orientation, interoperability with C | [1][10] |
| 2010 | Fortran 2008 (ISO/IEC 1539:2010): coarrays; the standard used in [cli](cli/) | [7][11] |
| 2018 | Fortran 2018 ("Formerly Fortran 2015") | [12] |
| 2023-11 | Fortran 2023 (ISO/IEC 1539:2023), the current standard | [8] |

## Market usage today
Every number below has its date and source. They change every year.

- **TIOBE Index, October 2026:** Fortran is #13 with a rating of 1.12%. It
  was #11 in October 2025 [13].
- **Stack Overflow Developer Survey 2026:** 1.7% of all respondents to the
  programming languages question used Fortran (239 of 14,099) [14].

The two numbers measure different things: TIOBE counts search-engine
results, and the Stack Overflow survey counts the developers who answered
it.

## Importance then and now
- **Then (1957 to the 1970s):** IBM writes that "Fortran democratized computer
  programming by providing scientists, mathematicians and engineers the
  ability to input their problems directly into the computer without
  relying on a programmer" and that it "greatly increased programmer
  productivity and significantly lowered costs" [3].
- **Now:** the Fortran-lang website describes Fortran as a
  "High-performance parallel programming language" and says "Fortran is
  mature and under active development" [2]. The standard is still being
  revised (Fortran 2023 [8], a 2028 committee draft [9]).
- **In teaching:** Fortran shows two ages of programming in one language.
  The [`cli`](cli/) version uses modern free form; the `.f` fixed form of
  the punched-card era [15] follows the same idea as the column rules in
  the [COBOL `cli`](../cobol/cli/). The leading blank that `print *` writes
  (see the [`cli` walkthrough](cli/README.md#step-by-step-walkthrough))
  shows that even one line of output follows rules written into the
  standard.

## Comparing the categories
Fortran has one category here, `cli`, so this section compares it with
two other older languages in this repository that compile to a native
executable:

| | [COBOL cli](../cobol/cli/) | [Fortran cli](cli/) | [Ada cli](../ada/cli/) |
|---|---|---|---|
| Statement that prints | `DISPLAY "Hello, World!".` | `print '(a)', "Hello, World!"` | `Ada.Text_IO.Put_Line ("Hello, World!");` |
| Comment syntax | `*` in column 7 | `!` to end of line | `--` to end of line |
| Case-sensitive? | no | no | no |
| Program header | `PROGRAM-ID. HELLO.` | `program hello` | `procedure Hello is` |
| Compiler | GnuCOBOL (COBOL → C) | GFortran (GCC) | GNAT (GCC) via Alire |

## Why there is no desktop or web version
This repository includes a category only if a maintained, mainstream,
and reasonably simple toolchain exists for it on all target platforms.
For Fortran, no such toolchain exists for the desktop or web categories:

- **Desktop: only bindings to C toolkits.** The package index of the
  Fortran-lang website has a category "Graphics, plotting and user
  interfaces" [16]. Its graphical user interface (GUI) entries are
  bindings: `gtk-fortran` ("A cross-platform library to build Graphical
  User Interfaces (GUI)"), Fortran 2008 bindings to X/Motif, and ISO C
  binding interfaces to Xlib [17]. `gtk-fortran` is maintained ("A GTK / Fortran binding" [18]), but it needs the GTK C
  library installed first and calls it through C interoperability: the
  student would install and learn GTK (as in the
  [C desktop](../c/desktop/) version) plus the binding, before any Fortran.
- **Web: no web framework in the package index.** The index has no web
  or HTTP-server category [16], so there is no mainstream way to serve a
  page from Fortran.
- **Fit with the language's use:** Fortran is for "computationally
  intensive applications in science and engineering" [2], and its
  standard defines input/output for files and records [6], not windows
  or HTTP.

The Fortran Hello World is therefore a command-line program only.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Fortran facts come from the J3 working draft of Fortran
2023 [19], from the Fortran-lang home page [2], from the IBM history page [3],
from the WG5 Fortran 2023 page [8], from the GNU Fortran manual [15] [20] and
from the Fortran-lang pages on the package manager, community and packages
[21] [22] [16]. The draft is the free committee text; the ISO standard text is
paywalled and was not read, so the final ISO wording may differ. "Not stated"
means "not found in the pages read".
The [comparison page](../../docs/expressiveness.md) puts this language next
to the others.

**Good for:** fast arithmetic over large numeric arrays, in the project's words: "If you're writing a program or a library to perform fast arithmetic computation over large numeric arrays, Fortran is the optimal tool for the job." [2] Guide: [Math and physics](../../docs/which-language.md#math-and-physics), [Data and statistics](../../docs/which-language.md#data-and-statistics).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "John Backus, Fortran's primary author" [3]. "In 1957, the IBM Mathematical Formula Translating System, or Fortran, debuted." [3] Current standard: "Fortran 2023, ISO/IEC 1539:2023, is the current standard, published November 2023." [8] License of the language: not stated by official sources. |
| 2 | Level of abstraction | "The purpose of this document is to promote portability, reliability, maintainability, and efficient execution of Fortran programs for use on a variety of computing systems." [19] State lives in variables: "Execution of an intrinsic assignment causes, in effect, the evaluation of the expression expr and all expressions within variable (10.1), the possible conversion of expr to the type and type parameters of the variable (Table 10.9), and the definition of the variable with the resulting value." [19] Whole-collection work: "An elemental operation is an intrinsic operation or a defined operation for which the function is elemental (15.9)." [19] The draft states no algebraic laws; it lets the processor "evaluate any mathematically equivalent expression, provided that the integrity of parentheses is not violated." [19] |
| 3 | Paradigms, execution, typing | "Fortran allows you to write code in a style that best fits your problem: imperative, procedural, array-oriented, object-oriented, or functional." [2] "Fortran is statically and strongly typed, which allows the compiler to catch many programming errors early on for you." [2] The GNU Fortran compiler translates programs to machine code: "The result after compilation of a program is machine code" [20]; the standard itself does not specify how programs are transformed [19]. Type inference: not stated by official sources; implicit typing by first letter exists unless switched off [19]. |
| 5 | Where it is used and why | "Fortran is mostly used in domains that adopted computation early-science and engineering." [2] "Fortran is the dominant language of High Performance Computing and is used to benchmark the fastest supercomputers in the world." [2] Adoption figures: see Market usage today. |
| 7 | Ecosystem | "Package manager and build system for Fortran" [21]. "The fortran-lang package index is community-maintained and lists open source Fortran-related projects." [16] "A community-driven project for a de facto 'standard' library for Fortran." [22] Governance: "Fortran is developed by the Working Group 5 of Sub-Committee 22 of the Joint Technical Committee 1 of the International Organization for Standardization and the International Electrotechnical Commission (IEC)." [20] |
| 8 | Teaching value | Our reading: a student sees that whole-array arithmetic and elemental operations are part of the language [19], that parallelism is built in through images and coarrays [19], and that the standard lets the processor rewrite arithmetic while warning that results can differ [19], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of places edited. Searched the draft's clauses on types, expressions, statements and modules, and the Fortran-lang pages [19] [2]. |
| E2 Extension | Not stated by official sources whether a forgotten case is found before run time. Searched the same pages. |
| E3 Domain modeling | "A type is a named categorization of data that, together with its type parameters, determines the set of values, syntax for denoting these values, and the set of operations that interpret and manipulate the values." [19] "Fortran is statically and strongly typed, which allows the compiler to catch many programming errors early on for you." [2] Closed variant types and generics over types were searched for and not found. |
| E4 Information hiding | The unit is the module, with submodules: "A module contains declarations, specifications, and definitions." [19] "A submodule is a program unit that extends a module or another submodule." [19] "The accessibility attribute specifies the accessibility of an entity via a particular identifier." [19] "If a derived type is defined in the scoping unit of a module, and its name is private in that module, then the type name, and thus the structure constructor (7.5.10) for the type, are accessible only within that module and its descendants." [19] |
| E5 Notation | "Expressing most mathematical and arithmetic operations over large arrays is as simple as writing them as equations on a whiteboard." [2] "An elemental operation is an intrinsic operation or a defined operation for which the function is elemental (15.9)." [19] Reductions such as "Array reduced by addition." [19] Operators can be given meaning for user types: "For intrinsic operator symbols, the generic properties include the intrinsic operations they represent." [19] Economy: "Fortran is a relatively small language that is surprisingly easy to learn and use." [2] |
| E6 Concurrency | "Execution of a program consists of the asynchronous execution of a fixed number (which may be one) of its images." [19] "Coarrays, teams, events, and collective subroutines allow you to express different parallel programming patterns that best fit your problem at hand." [2] "The restrictions on the statements in a DO CONCURRENT construct are designed to ensure there are no data dependencies between iterations of the loop." [19] On shared variables: "if a variable is defined or becomes undefined on an image in a segment, it shall not be referenced, defined, or become undefined in a segment on another image unless the segments are ordered" [19] |
| E7a Growing: vocabulary | User-defined operators: yes: "A defined operation is either a unary operation or a binary operation." [19] Generics over types: not stated by official sources; generic interfaces overload procedures [19]. Value types: yes: assigning a derived-type value copies it component by component [19]. User words that look like built-in ones: yes for operators and assignment: "For intrinsic operator symbols, the generic properties include the intrinsic operations they represent." [19] |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated in the draft. The GNU Fortran manual says "The capitalized versions of either form are run through preprocessing." [15] which is a compiler feature, not the language. |
| E8 Price and escape hatches | "However, mathematically equivalent expressions of numeric type can produce different computational results." [19] Implicit typing is a legacy default that can be switched off: "An IMPLICIT NONE statement can indicate that no implicit typing rules are to apply in a particular scoping unit" [19]. Escape hatch: "Fortran's standardized C interoperability enables seamless integration into multi-language projects, enabling the optimization of performance-critical components." [2] On speed: "Mature and battle-tested compilers and libraries allow you to write code that runs close to the metal, fast." [2] |

**Scale of evidence:** every cell comes from the J3 working draft of Fortran 2023
and the project pages listed above, read 2026-12-02. Thirteen of the 25
concept cells are "not stated by official sources".

**Insights**

1. "An elemental operation is an intrinsic operation or a defined operation for which the function is elemental (15.9)." [19]
   Our reading: arithmetic on whole arrays is one expression, and the element
   operations may run "simultaneously or in any order" [19].
2. "Execution of a program consists of the asynchronous execution of a fixed number (which may be one) of its images." [19]
   Our reading: parallelism is part of the language, not a library, with a
   stated ordering rule for shared data.
3. "the processor may evaluate any mathematically equivalent expression, provided that the integrity of parentheses is not violated." [19]
   Our reading: the standard allows the compiler to rewrite arithmetic, and it
   warns that results can differ.

**Use it when / avoid it when:** use it for numeric work on large arrays: "If
you're writing a program or a library to perform fast arithmetic computation
over large numeric arrays, Fortran is the optimal tool for the job." [2] The
project states no non-goal; the closest limit is its stated core domain:
"Fortran is mostly used in domains that adopted computation early-science and
engineering." [2]

## Sources

1. The New Features of Fortran 2003 (WG5 N1648). John Reid. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/N1601-N1650/N1648.pdf> (accessed 2026-11-01)
2. The Fortran Programming Language (home page and FAQ). Fortran-lang. <https://fortran-lang.org/> (accessed 2026-11-01)
3. Fortran. IBM Heritage. <https://www.ibm.com/history/fortran> (accessed 2026-11-01)
4. History of FORTRAN and FORTRAN II. Computer History Museum, Software Preservation Group. <https://softwarepreservation.computerhistory.org/FORTRAN/> (accessed 2026-11-01)
5. Earlier Fortran standards (FORTRAN 66, FORTRAN 77, Fortran 90, Fortran 95). ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/fearlier.html> (accessed 2026-11-01)
6. Fortran 2018 working draft J3/18-007r1, 4.3.1 (table of earlier standards). INCITS/Fortran (J3). <https://j3-fortran.org/doc/year/18/18-007r1.pdf> (accessed 2026-11-01)
7. Coarrays in the next Fortran Standard (WG5 N1824). John Reid. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/N1801-N1850/N1824.pdf> (accessed 2026-11-01)
8. Fortran 2023. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/f2023.html> (accessed 2026-11-01)
9. WG5 home page (news: N2258 Fortran 2028 Committee Draft). ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/> (accessed 2026-11-01)
10. Fortran 2003. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/f2003.html> (accessed 2026-11-01)
11. Fortran 2008. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/f2008.html> (accessed 2026-11-01)
12. Fortran 2018. ISO/IEC JTC1/SC22/WG5. <https://wg5-fortran.org/f2018.html> (accessed 2026-11-01)
13. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-01)
14. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-01)
15. GNU Fortran and GCC (source form by file extension). GCC. <https://gcc.gnu.org/onlinedocs/gfortran/GNU-Fortran-and-GCC.html> (accessed 2026-11-01)
16. Fortran packages (categories). Fortran-lang. <https://fortran-lang.org/packages/> (accessed 2026-11-01)
17. Graphics, plotting and user interfaces. Fortran-lang. <https://fortran-lang.org/packages/graphics/> (accessed 2026-11-01)
18. `vmagnin/gtk-fortran`. GitHub. <https://github.com/vmagnin/gtk-fortran> (accessed 2026-11-01)
19. Draft Fortran 2023, J3/23-007r1 (WD 1539-1), 13 June 2023 (free committee draft of ISO/IEC 1539-1:2023, not the paywalled ISO text). INCITS/Fortran (J3) and ISO/IEC JTC1/SC22/WG5. <https://j3-fortran.org/doc/year/23/23-007r1.pdf> (accessed 2026-12-02)
20. GNU Fortran manual, 1.1 About GNU Fortran and 1.3 Standards. GCC. <https://gcc.gnu.org/onlinedocs/gfortran/About-GNU-Fortran.html> (accessed 2026-12-02)
21. Fortran Package Manager (fpm) documentation. Fortran-lang. <https://fpm.fortran-lang.org/> (accessed 2026-12-02)
22. Fortran-lang Community. Fortran-lang. <https://fortran-lang.org/community/> (accessed 2026-12-02)
