# BASIC

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative (procedural). A classic BASIC program is a list of
statements run from top to bottom, with `GOTO`/`GOSUB` and, in later
dialects such as QBasic, `SUB` and `FUNCTION` procedures. The name stands
for "Beginner's All-purpose Symbolic Instruction Code" [1]: it was made
for learning. Later Microsoft dialects grew in other directions: Visual
Basic (1991) for Windows programs [6], and then Visual Basic .NET, a
language of Microsoft's .NET platform [8]. The Hello World here uses the
classic, procedural QBasic dialect.

See also: [paradigms](../../docs/paradigms.md#imperative) (how this paradigm
compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | QB64 Phoenix Edition | ✅ |
| desktop | – | not implemented, see [Why there is no desktop or web version](#why-there-is-no-desktop-or-web-version) | – |
| web | – | not implemented, same section | – |

## History
BASIC was born at Dartmouth College. "At 4 a.m. on May 1, 1964, in the
basement of College Hall, Professor John Kemeny and a student programmer
simultaneously typed RUN on neighboring terminals. When they both got back
correct answers to their simple programs, time-sharing and BASIC were
born" [1]. Kemeny and Thomas Kurtz "wanted to create a language their
students could learn quickly for use on the timesharing system" [2], and
the result "made computing accessible to all Dartmouth students and
faculty, and soon after, to people across the nation and the world" [1].

BASIC spread into many incompatible dialects, so standards bodies tried to
fix a common core. ECMA published **Minimal BASIC** (ECMA-55) in January
1978, "designed to promote the interchangeability of BASIC programs among a
variety of automatic data processing systems" [3], and a full **BASIC**
standard (ECMA-116) in June 1986 [4]. In the United States, NIST adopted
"American National Standard for BASIC, ANSI X3.113-1987" as a federal
standard, superseding its earlier Minimal BASIC standard [5].

On personal computers the most widespread dialects came from Microsoft.
**QBasic** shipped with MS-DOS 5.0: in MS-DOS "versions 5.0 and later",
even the text editor `EDIT.COM` "invokes QBASIC.EXE with the /EDITOR
switch" [7]. On "May 20th, 1991 at Windows World, in Atlanta, Microsoft
founder Bill Gates demoed Visual Basic 1.0" [6], which brought BASIC to
Windows programming. In 2020 Microsoft announced, about Visual Basic .NET:
"Going forward, we do not plan to evolve Visual Basic as a language" [8].

The QBasic dialect lives on in open-source compilers. **QB64 Phoenix
Edition**, used here, "retains QB4.5/QBasic compatibility" and compiles
native programs for Windows, Linux and macOS. The Phoenix Edition was
"created when the old project related pages went offline in April 2022",
and continues the same QB64 language [9]. **FreeBASIC** is another example: it
"provides a high level of support for programs written for QuickBASIC"
[10].

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 1964-05-01 | First BASIC programs run at Dartmouth (Kemeny, Kurtz and students) | [1] |
| 1978-01 | ECMA-55 Minimal BASIC | [3] |
| 1986-06 | ECMA-116 BASIC (full BASIC) | [4] |
| 1987 | ANSI X3.113-1987 BASIC, adopted by NIST as FIPS PUB 68-2 | [5] |
| MS-DOS 5.0 | QBasic ships with MS-DOS | [7] |
| 1991-05-20 | Visual Basic 1.0 demonstrated by Bill Gates | [6] |
| 2020-03-11 | Microsoft: no plans to evolve the Visual Basic language further | [8] |
| 2022-04 | QB64 Phoenix Edition formed | [9] |
| 2026-09-26 | QB64-PE 4.7.0, the compiler used in [cli](cli/) | [11] |

## Market usage today
Every number below has its date and source. They change every year.

- **TIOBE Index, October 2026:** "Visual Basic" (which TIOBE uses for
  Visual Basic .NET) is #7 with 2.20%, and "Classic Visual Basic" is #24
  with 0.70% [12]. TIOBE explains that until 2010 "(Visual) Basic"
  "referred to all possible dialects of Basic", and that it was then split
  "into all its dialects such as Visual Basic .NET, Classic Visual Basic,
  PureBasic, and Small Basic" [12].
- **Stack Overflow Developer Survey 2026:** 4.0% of all respondents to the
  programming languages question used Visual Basic (.Net) (557 of 14,099),
  and 3.9% used VBA, the Visual Basic for Applications macro language of
  Microsoft Office (552 of 14,099) [13]. QBasic-style BASIC is not listed.

So "BASIC" today mostly means Microsoft's Visual Basic family. The QBasic
dialect of this project is a teaching and hobby language with no survey
numbers of its own.

## Importance then and now
- **Then:** BASIC made programming accessible to people who were not
  computer specialists, first on Dartmouth's time-sharing system [1][2],
  then on personal computers, where QBasic came with MS-DOS 5.0 and
  later [7].
- **Now:** Visual Basic .NET and VBA still rank among the commonly used
  languages [12][13], although Microsoft no longer evolves Visual Basic as
  a language [8]. The classic dialect survives through compilers such as
  QB64-PE (released 2026-09-26 [11]) and FreeBASIC [10].
- **In teaching:** the [cli](cli/hello.bas) program is a single `PRINT`
  statement, with no `main`, header or declarations. Compare it with
  [C](../c/cli/hello.c), which needs an `#include`, a `main` function and
  braces before it can print anything.

## Comparing the categories
BASIC has one category here, cli. The useful comparison is with the other
MS-DOS-era language in this repository, Clipper, and with the C cli
program:

| | [BASIC cli](cli/) | [Clipper cli](../clipper/cli/) | [C cli](../c/cli/) |
|---|---|---|---|
| Lines of code (without comments) | 3 | 4 | 5 |
| Statement that prints | `PRINT "Hello, World!"` | `?? "Hello, World!"` then `?` | `printf("Hello, World!\n");` |
| Entry point | first statement of the file | `PROCEDURE Main()` | `int main(void)` |
| Ending the program | `SYSTEM` (else QB64 waits for a key) | `RETURN` from `Main()` | `return 0;` |
| Compiler | QB64-PE: BASIC → C++ → machine code | Harbour: Clipper → C (pcode) → machine code | clang: C → machine code |

## Why there is no desktop or web version
This repository has only the cli version of BASIC. A category stays only
if a maintained, mainstream, and reasonably simple toolchain exists for it
on all target platforms.

- **Desktop:** the classic dialect has no GUI toolkit. A QB64-PE program
  without `$CONSOLE:ONLY` opens its "graphical program window" [14], a
  screen the program prints and draws on. It has no buttons, menus or
  labels, so it is not a desktop GUI in the sense of the other languages'
  desktop folders. A desktop BASIC today would be Visual Basic .NET with Windows
  Forms or WPF, which run only on Windows. That is the same .NET stack as
  the [C# desktop](../csharp/desktop/) version.
- **Web:** QBasic and QB64-PE have no web framework. Serving HTTP from
  BASIC would mean writing the protocol by hand on raw sockets, which is
  no longer a simple Hello World.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". BASIC is a family of dialects. The cells name the dialect
they come from: Dartmouth's account of the first BASIC [1], the two ECMA
standards (ECMA-55 [3] and ECMA-116 [4], with one page of the ECMA-116 PDF
[15]), the QB64 Phoenix Edition project that builds this folder's program
[9] [11], and the FreeBASIC home page for one other dialect [10]. Pages read
2026-12-04. The QB64 Phoenix Edition wiki, which holds the keyword reference,
refused every request, so no keyword reference was read and most concept cells
are "not stated". The sentences quoted from the ECMA-116 PDF were read from a
scanned page image. "Not stated" means "not found in the pages read". No lab:
answered only from official text. The
[comparison page](../../docs/expressiveness.md) puts this language next to the
others.

**Good for:** teaching beginners to program, in the words of the Dartmouth page: "It was ideal for introducing beginners to programming" [1] Guide: [Teaching first programming](../../docs/which-language.md#teaching-first-programming).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "At 4 a.m. on May 1, 1964, in the basement of College Hall, Professor John Kemeny and a student programmer" [1] "simultaneously typed RUN on neighboring terminals." [1] A second person is named: "Kemeny, Mathematics Professor Thomas Kurtz" [1]. The name: "At the same time, they developed a new programming language, Beginner's All-purpose Symbolic Instruction Code, or BASIC." [1] Version: BASIC has no current version; the toolchain here is QB64 Phoenix Edition, release v4.7.0-GLFW [11]. License: not stated by official sources for BASIC; the QB64 Phoenix Edition repository lists a file "COPYING.txt" [9] whose text was not read. Standards: "This Standard ECMA-55 is designed to promote the interchangeability of BASIC programs" [3] and "The syntax of programs written in ECMA BASIC." [4]; both pages show the status Withdrawn. QB64 Phoenix Edition names a product, not a standard: "retains QB4.5/QBasic compatibility" [9]. |
| 2 | Level of abstraction | "It was ideal for introducing beginners to programming" [1] "could serve as a language for all applications" [1] The unit of work can be a whole array: "Fix whole-array assignment (=) for all array types, including nested arrays." [11] "New _ARRAYCOPY statement for copying elements between arrays." [11] Whether variables imitate storage cells, whether expressions and statements are separate, and any algebraic laws: not stated by official sources. |
| 3 | Paradigms, execution, typing | Paradigm: not stated by official sources for QB64 Phoenix Edition; the FreeBASIC page says "FreeBASIC is a high-level programming language supporting procedural, object-orientated and meta-programming paradigms," [10]. Execution: "compiles native binaries for Windows (7 and up), Linux and macOS (Catalina and up)." [9] The compiler writes C++ source: "Add #line to generated C++ source for debugging - enables GDB/Lldb to map back to original QB64 source lines" [11], and it needs "the GNU C++ Compiler" [9]. The release page lists types: "Supports byte-aligned numeric types, fixed-length strings (STRING * n), and variable-length STRING arrays." [11] Type checking, strength and inference: not stated by official sources. |
| 5 | Where it is used and why | "It was ideal for introducing beginners to programming" [1] "Those innovations made computing accessible to all Dartmouth students and faculty" [1] QB64 Phoenix Edition: "compiles native binaries for Windows (7 and up), Linux and macOS (Catalina and up)." [9] Adoption figures: not stated by official sources; see Market usage today above. |
| 7 | Ecosystem | Package manager: not stated by official sources. Standard library: not stated by official sources; the keyword reference was not readable. Community: the project describes itself as an offshoot, "after four years this seems to be the only offshoot remaining under active development." [9] Governance: not stated by official sources. |
| 8 | Teaching value | Our reading: a student sees that the standard itself defines a small subset and a larger one, and that exception handling is one of the things that separates them [15], that another dialect keeps a mode for old QuickBASIC programs [10], and that BASIC began on a time-sharing machine shared by many users [1], none of which a one-line Hello World shows. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources. |
| E2 Extension | Not stated by official sources. |
| E3 Domain modeling | Not stated by official sources for the type system. The release page lists the data types it supports: "Supports byte-aligned numeric types, fixed-length strings (STRING * n), and variable-length STRING arrays." [11] |
| E4 Information hiding | Not stated by official sources. |
| E5 Notation | "It was ideal for introducing beginners to programming" [1] In the small standard subset, keywords cannot be used as names: "all the keywords in ECMA BASIC-1 are reserved words" [15]. Whole-array arithmetic operators: not stated by official sources. |
| E6 Concurrency | For programs: not stated by official sources. The Dartmouth page covers users sharing one machine: "built a time-sharing system to open computer access to all at Dartmouth" [1]. |
| E7a Growing: vocabulary | User-defined operators: not stated by official sources. Generics: not stated by official sources. Value types: not stated by official sources. User words like primitives: not stated by official sources. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated for QB64 Phoenix Edition in the pages read. FreeBASIC, a different dialect, states "It supports a C style preprocessor, capable of multiline macros, conditional compiling and file inclusion." [10] |
| E8 Price and escape hatches | The generated C++ source can be mapped back to the BASIC source for debugging [11]. The target size can be set: "Add 32-bit cross-compilation support - use -f:TargetBits=[32|64] on the command line to change the target bitness." [11] A limit of the small standard subset: "ECMA BASIC-1 has no exception handling facilities and a reduced set of file operations." [15] Another dialect keeps a compatibility mode: "When used in its "QB" language mode, FreeBASIC provides a high level of support for programs written for QuickBASIC." [10] It also reaches C code: "FreeBASIC fully supports the use of C libraries and has partial C++ library support." [10] |

**Scale of evidence:** every cell comes from the Dartmouth page, the two ECMA
standards pages, the QB64 Phoenix Edition README and release page, one page of
the ECMA-116 PDF and the FreeBASIC home page, read 2026-12-04. Twenty-two of
the 25 concept cells are "not stated by official sources", because the QB64
Phoenix Edition keyword reference was not readable. Of the three that are
filled, one comes from the standard, not from QB64 Phoenix Edition, and two
come from a release page, not from a reference.

**Insights**

1. "ECMA BASIC-1 has no exception handling facilities and a reduced set of file operations." [15]
   Our reading: the ECMA-116 standard defines a small subset and a larger one, and exception handling is one of the differences.
2. "retains QB4.5/QBasic compatibility" [9]
   Our reading: the dialect this repository runs names a vendor product as its reference, while the two ECMA standards were written for interchange [3]; no page read ties QB64 Phoenix Edition to either standard.
3. "built a time-sharing system to open computer access to all at Dartmouth" [1]
   Our reading: BASIC began as a teaching language on a machine shared by many users, and its design aim was the beginner.

**Use it when / avoid it when:** use it to introduce beginners to programming:
"It was ideal for introducing beginners to programming" [1]. The sources state
no non-goal; the closest limits are that both ECMA standards pages show the
status Withdrawn [3] [4], and that the project calls itself "the only offshoot
remaining under active development" [9].

## Sources

1. BASIC Begins at Dartmouth. Dartmouth College, BASIC at 50. <https://www.dartmouth.edu/basicfifty/basic.html> (accessed 2026-11-01)
2. May 1, 1964: First BASIC program runs. Computer History Museum, This Day in History. <https://www.computerhistory.org/tdih/may/1/> (accessed 2026-11-01)
3. ECMA-55 Minimal BASIC, 1st edition (January 1978). Ecma International. <https://ecma-international.org/publications-and-standards/standards/ecma-55/> (accessed 2026-11-01)
4. ECMA-116 BASIC, 1st edition (June 1986). Ecma International. <https://ecma-international.org/publications-and-standards/standards/ecma-116/> (accessed 2026-11-01)
5. FIPS PUB 68-2, BASIC (adopts ANSI X3.113-1987), August 1987. National Institute of Standards and Technology. <https://nvlpubs.nist.gov/nistpubs/Legacy/FIPS/fipspub68-2-Aug1987.pdf> (accessed 2026-11-01)
6. Happy 20th Birthday, Visual Basic! (2011-05-20). Microsoft Visual Basic Team Blog. <https://devblogs.microsoft.com/vbteam/happy-20th-birthday-visual-basic/> (accessed 2026-11-01)
7. `EDIT.COM` Cannot Find `QBASIC.EXE` (KB 63777). Microsoft Knowledge Base, archived copy. <https://ftp.zx.net.nz/pub/archive/ftp.microsoft.com/MISC/KB/en-us/63/777.HTM> (accessed 2026-11-01)
8. Visual Basic support planned for .NET 5.0 (2020-03-11). Microsoft .NET Blog. <https://devblogs.microsoft.com/vbteam/visual-basic-support-planned-for-net-5-0/> (accessed 2026-11-01)
9. QB64 Phoenix Edition README. QB64-PE project, GitHub. <https://github.com/QB64-Phoenix-Edition/QB64pe> (accessed 2026-11-01)
10. FreeBASIC home page. FreeBASIC project. <https://www.freebasic.net/> (accessed 2026-11-01)
11. Release v4.7.0-GLFW (2026-09-26). QB64-PE project, GitHub. <https://github.com/QB64-Phoenix-Edition/QB64pe/releases/tag/v4.7.0-GLFW> (accessed 2026-11-01)
12. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-01)
13. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-01)
14. $CONSOLE. QB64 Phoenix Edition Wiki. <https://qb64phoenix.com/qb64wiki/index.php/$CONSOLE> (accessed 2026-11-01)
15. ECMA-116 BASIC, 1st edition (June 1986), PDF scan of the standard (only the cover and the Brief history page were read). Ecma International. <https://ecma-international.org/wp-content/uploads/ECMA-116_1st_edition_june_1986.pdf> (accessed 2026-12-04)
