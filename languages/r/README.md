# R

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** functional and object-oriented [6]. The language definition says
that the syntax resembles C but "the semantics are of the FPL (functional
programming language) variety with stronger affinities with Lisp and APL" [6].
The same manual explains how R supports object-oriented programming with
classes and generic functions [6].

See also: [paradigms](../../docs/paradigms.md#functional)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | R 4.6.2 (`Rscript`, Homebrew formula built from source) | ✅ |

## History

R is a system for statistical computation and graphics. It consists of a
language and a run-time environment [3]. Ross Ihaka and Robert Gentleman
wrote it at the Department of Statistics of the University of Auckland in New
Zealand [3]. The name comes partly from the first names of the two authors
and partly from a play on the name of the Bell Labs language S [3].

Ihaka describes R as an experiment: its authors set out to use the methods of
Lisp implementers to build a small testbed for ideas about a statistical
environment. They then chose an S-like syntax [2]. The design is influenced by
S and by Scheme: the language looks like S, and its implementation and
semantics come from Scheme [3]. S was developed at Bell Laboratories by John
Chambers and colleagues [5].

The authors placed binary copies of R at Statlib and announced them on the
s-news mailing list in August 1993 [2]. In June 1995, at the urging of Martin
Mächler, they released the source code by ftp under the GNU General Public
License [2]. Ihaka and Gentleman described their design experience in the
paper "R: A Language for Data Analysis and Graphics" (1996) [1]. The first R
mailing list, r-testers, started in March 1996 [2]. In mid-1997, the authors
established a larger core group, the R Core Team, with write access to the
source archive [2][3]. R 1.0.0 was released on 2000-02-29 [4]. The release
statement says that version 1.0.0 marks a stable base language and a stable
application programming interface (API) for extension writers [5].

This repository uses R 4.6.2, released in 2026 and dated 2026-10-29 in its
manuals [6]. Homebrew packages it as the formula `r` [9].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 1993 | Binaries of R announced on the s-news mailing list (August) | [2] |
| 1995 | Source code released under the GNU General Public License (June) | [2] |
| 1996 | Ihaka and Gentleman publish "R: A Language for Data Analysis and Graphics" | [1] |
| 1997 | The R Core Team forms (mid-1997) | [2][3] |
| 2000 | R 1.0.0 released (2000-02-29) | [4][5] |
| 2026 | R 4.6.2 (2026-10-29), the version used here | [6] |

## Market usage today

- TIOBE Index, November 2026: R is at rank 7, with a rating of 2.27%. It was
  at rank 12 in November 2025 [10].
- Stack Overflow Developer Survey 2026: 4.5% of all respondents (639 of
  14,099) named R among the languages they had done extensive development work
  in during the past year [11].

## Importance then and now

The 1.0.0 release statement describes R as a language and environment for
statistical computing and graphics. R implements a dialect of S, and users
add functionality through packages from the Comprehensive R Archive Network
(CRAN) [5]. The source has been free software under the GNU General Public
License since 1995 [2]. Today R is in the top 10 of the TIOBE Index [10].

## Comparing the categories

Only the `cli` category is implemented. R is interpreted: the core of R is an
interpreted computer language [3]. `Rscript` runs a file without an interactive
session, so the program has no build step [12]. The `R` command, started
without a file, issues a prompt and waits for commands [12].

## Why there is no desktop version

The `tcltk` package, which uses the Tcl/Tk toolkit, is part of R itself
[7]. The package needs Tcl/Tk on the system: R's installation manual says
that `tcltk` "needs Tcl/Tk ≥ 8.4 installed", and the macOS installer lists the
Tcl/Tk component, which `tcltk` needs, as optional [7]. This repository does
not add a desktop program for R.

## Why there is no web version

There is no web version because a web server for R comes from an add-on
package. The CRAN package `shiny` is described as a web application framework
for R [8]. The R distribution does not include it, and this repository does
not add it.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The R facts come from the R project manuals on CRAN: the
language definition [6], the introduction [12], the FAQ [3] and the guide to
writing extensions [13]. The standard library reference was not read, so "not
stated" means "not found in the pages read". The
[comparison page](../../docs/expressiveness.md) puts this language next to the
others.

**Good for:** statistical computation and graphics, in the project's words "a system for statistical computation and graphics" [6]. Guide: [Data and statistics](../../docs/which-language.md#data-and-statistics).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "R was initially written by Ross Ihaka and Robert Gentleman at the Department of Statistics of the University of Auckland in Auckland, New Zealand." [3] Version read: "This manual is for R, version 4.6.2 (2026-10-29)." [6] License: "R is released under the GNU General Public License (GPL), version 2 or version 3." [3] Standard: not stated by official sources; searched the manuals for a standard or specification. See History [1]. |
| 2 | Level of abstraction | "The language syntax has a superficial similarity with C, but the semantics are of the FPL (functional programming language) variety with stronger affinities with Lisp and APL." [6] Whole-collection work is the normal style: "In addition many operations, especially arithmetic ones, are vectorized so you may not need to use a loop." [6] Explicit loops and assignment exist: "R has three statements that provide explicit looping." [6] Whether the language splits expressions from statements: not stated by official sources. Laws for reasoning about programs: not stated. |
| 3 | Paradigms, execution, typing | "R is a functional programming language and allows dynamic creation and manipulation of functions and language objects" [6]. "The core of R is an interpreted computer language which allows branching and looping as well as modular programming using functions." [3] A byte code compiler ships as a package: "compiler R byte code compiler (added in R 2.13.0)." [3] Static or dynamic checking, strength and type inference: not stated by official sources; the manuals do not use those terms. |
| 5 | Where it is used and why | "It provides, among other things, a programming language, high level graphics, interfaces to other languages and debugging facilities." [6] Adoption figures: see Market usage today [10] [11]. |
| 7 | Ecosystem | The Comprehensive R Archive Network (CRAN) is "a collection of sites which carry identical material, consisting of the R distribution(s), the contributed extensions, documentation for R, and binaries." [3] "The R Foundation is a not for profit organization working in the public interest." [3] |
| 8 | Teaching value | Our reading: a student sees that a number in R is already a vector, single numbers and strings "are still vectors, of length 1; there are no more basic types." [6] A one-line Hello World does not show this. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of files edited. Searched the object-oriented chapter. Methods are ordinary functions found by class: "Generic functions should consist of a single statement." [6] |
| E2 Extension | Not stated by official sources whether a forgotten case is found before run time. Searched the object-oriented chapter. It says of the checks that other object systems give: "Unfortunately because of the way that the object system is incorporated into R this advantage does not obtain." [6] |
| E3 Domain modeling | Not stated by official sources that illegal states are rejected before run time. Records are lists: "Lists have elements, each of which can contain any type of R object, i.e. the elements of a list do not have to be of the same type." [6] Tagged variants (sum types) were searched for and not found. |
| E4 Information hiding | The unit is the package namespace: "This system allows the package writer to specify which variables in the package should be exported to make them available to package users, and which variables should be imported from other packages." [13] "Namespaces are sealed once they are loaded." [13] Visibility levels inside a function or a class: not stated by official sources. |
| E5 Notation | Arrays are first-class: "a suite of operators for calculations on arrays, in particular matrices" [12]. Users can add infix operators: "R allows user-defined infix operators." [6] Operators can be changed per class: "This means that operators such as == or < can have their behaviour modified for members of special classes." [6] |
| E6 Concurrency | Not stated by official sources as a model in the language manuals. Searched the language definition, the introduction and the FAQ. One package is named: "parallel Support for parallel computation, including by forking and by sockets, and random-number generation (added in R 2.14.0)." [3] State is shared by reference only through environments: "Unlike most other R objects, environments are not copied when passed to functions or used in assignments." [6] |
| E7a Growing: vocabulary | User-defined operators: yes, "R allows user-defined infix operators." [6] Generics: not stated. Value types: not stated. User words look like built-in ones: "Technically speaking, switch is just another function, but its semantics are close to those of control structures of other programming languages." [6] "Most of the user-visible functions in R are written in R." [3] |
| E7b Growing: rules of meaning | Macros: not stated by official sources; searched the language definition and the introduction. Closest: "R belongs to a class of programming languages in which subroutines have the ability to modify or construct other subroutines and evaluate the result as an integral part of the language itself." [6] |
| E8 Price and escape hatches | "R is very much a vehicle for newly developing methods of interactive data analysis." [12] "However, most programs written in R are essentially ephemeral, written for a single piece of data analysis." [12] Escape hatch: "It is possible for the user to interface to procedures written in the C, C++, or FORTRAN languages for efficiency." [3] "Functions .C and .Fortran provide a standard interface to compiled code that has been linked into R, either at build time or via dyn.load." [6] |

**Scale of evidence:** every cell comes from the four R manuals [6] to [13],
read 2026-12-01. The standard library reference was not read. Twelve of the 25
concept cells are "not stated by official sources".

**Insights**

1. "The class system is facilitated through the class attribute." [6] The
   manual also warns: "Users are cautioned to use the object system in a
   straightforward manner." [6] Our reading: a student sees no class
   declaration in R, only an attribute that functions look up.
2. "When the argument is accessed, the stored expression is evaluated in the
   stored environment, and the result is returned." [6] Our reading: arguments
   are promises, which is why a function can read the expression a caller wrote
   with `substitute` [6].
3. "Unlike most other R objects, environments are not copied when passed to
   functions or used in assignments." [6] Our reading: most values behave as
   if copied, and environments are the exception that gives shared state.
4. "Free variables become local variables if they are assigned to." [12]
   Our reading: plain assignment inside a function makes a local variable, so
   changing an outer one takes a separate operator, which Hello World cannot
   show.

**Use it when / avoid it when:** use it for statistical computation and
graphics, in the project's words: "R is a system for statistical computation
and graphics." [6] The project states no avoid-when sentence. The closest
sourced limit is that the object system gives none of the usual consistency
checks [6], and that "most programs written in R are essentially ephemeral"
[12].

## Sources

1. Ross Ihaka and Robert Gentleman. R: A Language for Data Analysis and Graphics. Journal of Computational and Graphical Statistics, 5(3), 299–314, 1996. <https://doi.org/10.1080/10618600.1996.10474713> (accessed 2026-11-11; the publisher site refuses automated access, so the citation is checked against section 2.7 of the R FAQ [3])
2. Ross Ihaka. R: Past and Future History, draft paper for Interface '98. Archived copy of the author's page at the University of Auckland. <https://web.archive.org/web/2020/https://www.stat.auckland.ac.nz/~ihaka/downloads/Interface98.pdf> (accessed 2026-11-11)
3. R FAQ. Kurt Hornik and the R Core Team. CRAN. <https://cran.r-project.org/doc/FAQ/R-FAQ.html> (accessed 2026-11-11)
4. R-1.0.0 is released. Peter Dalgaard, R-announce mailing list, 2000-02-29. ETH Zurich. <https://stat.ethz.ch/pipermail/r-announce/2000/000127.html> (accessed 2026-11-11)
5. R 1.0.0 Release Statement. R Core Team. CRAN. <https://cran.r-project.org/R-release-1.0.0.html> (accessed 2026-11-11)
6. The R Language Definition, for R 4.6.2 (2026-10-29). R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-lang.html> (accessed 2026-11-11)
7. R Installation and Administration, for R 4.6.2 (2026-10-29). R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-admin.html> (accessed 2026-11-20)
8. shiny: Web Application Framework for R. CRAN package page. <https://cran.r-project.org/package=shiny> (accessed 2026-11-11)
9. Homebrew formula `r` (version 4.6.2, license GPL-2.0-or-later). Homebrew. <https://formulae.brew.sh/formula/r> (accessed 2026-11-11)
10. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-11)
11. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
12. An Introduction to R, for R 4.6.2 (2026-10-29), section 1.5 and appendix B. R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-intro.html> (accessed 2026-11-11)
13. Writing R Extensions, for R 4.6.2 (2026-10-29). R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-exts.html> (accessed 2026-12-01)
