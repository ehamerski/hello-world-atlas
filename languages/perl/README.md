# Perl

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** multi-paradigm. The perl.org page about Perl says it
"Supports object-oriented, procedural and functional programming" [1]. The
Hello World programs here use only the procedural (imperative) style:
statements run top to bottom.

See also: [paradigms](../../docs/paradigms.md#every-language-and-its-paradigm)
(how this paradigm compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | perl 5 | ✅ |
| desktop | [desktop/](desktop/) | Tkx (Tcl/Tk) | 🔶 |
| web | [web/](web/) | Mojolicious::Lite | ✅ |

The desktop folder is a **compromise**: it uses Tkx, which drives the
system Tcl/Tk, and not Perl/Tk, the better-known binding. The reason is
that Perl/Tk needs an X11 server on macOS, and the development machine has
none. See [desktop/README.md](desktop/README.md#why-this-toolchain) for the
full explanation.

## History
The Perl FAQ describes Perl as "a high-level programming language with an
eclectic heritage written by Larry Wall and a cast of thousands" [2]. It
adds that Perl "derives from the ubiquitous C programming language" and, to a
lesser extent, from other tools and languages [2]. The perlhist records,
which list every release with the person who made it, show Larry Wall as the
author of Perl 1 to Perl 5.000 [3].

The FAQ states how to write the name: "Perl" is the language, `perl` is the
interpreter. The name is not written in capitals, because "perl is not an
acronym" [2].
A guiding motto of Perl development is "there's more than one way
to do it" [2].

Perl 5 is the line used in this repository. The language Raku "(formerly
known as Perl 6) was originally described as the community's rewrite of
Perl" and is a separate language today [2]. A Raku version is not part of
this page.

## Milestones
Dates come from the perlhist release table [3]. The first column of that
table gives the release; the date is the release date.

| Date | Milestone | Source |
|---|---|---|
| 1987-12-18 | Perl 1.000, by Larry Wall | [3] |
| 1988-06-05 | Perl 2.000 | [3] |
| 1989-10-18 | Perl 3.000 | [3] |
| 1991-03-21 | Perl 4.000 | [3] |
| 1994-10-17 | Perl 5.000 | [3] |
| 2002-07-18 | Perl 5.8.0 | [3] |
| 2007-12-18 | Perl 5.10.0 | [3] |
| 2022-05-27 | Perl 5.36.0 | [3] |
| 2026-07-15 | Perl 5.44.0, the latest stable release listed on 2026-11-04 | [3] |

## Market usage today
Every number below has its date and source. They change every year.

- **TIOBE Index, October 2026:** Perl is #17 with a rating of 0.88% [4].
- **Stack Overflow Developer Survey 2026:** 3.8% of the respondents to the
  programming, scripting, and markup languages question used Perl (538 of
  14,099) [5].
- **perl.org, 2026:** the page about Perl speaks of "over 38 years of
  development" and says it is "Used for mission critical projects in the
  public and private sectors" [1]. This is the project's own description,
  not an independent measure.

## Importance then and now
- **Then:** the first release is from 1987 [3]. Since the 5.000 release in
  1994 [3], the FAQ says the project has "averaged about one production
  release per year" [2]. The FAQ lists prototyping, system utilities, text
  processing, and web work as typical uses [2].
- **Now:** Perl is still maintained: Perl 5.44.0 is dated 2026-07-15 [3].
  The 2026 index and survey figures above put it in the top 20 of the
  TIOBE Index [4] and at 3.8% of the respondents of the 2026 Stack Overflow
  survey [5].

## Comparing the categories
| | [cli](cli/) | [desktop](desktop/) | [web](web/) |
|---|---|---|---|
| Lines of code (without comments) | 3 | 15 | 6 |
| What it uses | built-in `print` | Tkx, a Perl interface to Tk | Mojolicious::Lite from CPAN |
| Extra install | none | Tcl/Tk (Homebrew `tcl-tk`), a C compiler, and Tcl.pm plus Tkx from CPAN in `local/` | Mojolicious from CPAN in `local/` |
| How it runs | top to bottom, then exits | `Tkx::MainLoop()` event loop until the window closes | `perl app.pl daemon` server loop until Ctrl+C |
| Output | text on stdout | a native window | an HTML page over HTTP on `localhost:8080` |
| `--verify` self-check | same as a normal run | prints the label text once the window is shown, closes after 2 s | starts the server, fetches `/` with curl, stops it |

The cli program is a straight list of statements. The desktop and web
versions hand control to a loop that waits for events (a window event or an
HTTP request) and calls your code when one arrives. None of them needs a
build step, because Perl is interpreted (see
[cli/README.md](cli/README.md#why-there-is-no-build-step)). The one
difference in effort is the desktop folder, which compiles Tcl.pm during
`install.sh`; that is part of its compromise.

All three categories planned for Perl are implemented, so this page has no
"why no <category>" section.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Perl facts come from the Perl 5.44.0 manual pages on
perldoc.perl.org [2] [3] [7] [8] [9] [10] [11] [12] [13] [14] [15]
[16] [17] [18] [19] [20] [21] [22] [23] and from the perl.org pages
[1] [6]. The regular expression pages were not read, so "not
stated" means "not found in the pages read". The
[comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** system administration, text work and web programming, in the project's words: "Perl's process, file, and text manipulation facilities make it particularly well-suited for tasks involving quick prototyping, system utilities, software tools, system management tasks, database access, graphical programming, networking, and web programming." [2] Guide: [Software engineering, from simple to complex](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Web back end](../../docs/which-language.md#web-back-end).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "Perl is a high-level programming language with an eclectic heritage written by Larry Wall and a cast of thousands." [2] The history records list "Larry 1.000 1987-Dec-18" [3]. Current version: "currently 5.44.0" [6]. License: "Perl is Open Source software, licensed under its Artistic License, or the GNU General Public License (GPL)." [1] Standard: not stated by official sources; the about page, the FAQ, the download page and the policy page were searched. See History [3]. |
| 2 | Level of abstraction | "All data in Perl is a scalar, an array of scalars, or a hash of scalars." [9] Programs are statement sequences: "A Perl program consists of a sequence of declarations and statements which run from the top to the bottom." [10] Statements are separate from values: "The return value of a for loop is unspecified and may change without notice. Do not rely on it." [10] Whole-collection work: `map` "Evaluates the BLOCK or EXPR for each element of LIST (locally setting $_ to each element) and composes a list of the results of each such evaluation." [19] The manual states no algebraic laws. |
| 3 | Paradigms, execution, typing | "Supports object-oriented, procedural and functional programming." [1] "After locating your program, Perl compiles the entire program to an internal form." [7] The FAQ says Perl is "frequently (but not always, and certainly not by definition) an interpreted language" [2]. Variables have no declared type: "There's no place to declare a scalar variable to be of type 'string', type 'number', type 'reference', or anything else." [9] The pages read do not say "static", "dynamic" or "strong" for Perl and do not describe type inference. |
| 5 | Where it is used and why | "Perl is a general-purpose programming language originally developed for text manipulation and now used for a wide range of tasks including system administration, web development, network programming, GUI development, and more." [8] Adoption figures: see Market usage today. |
| 7 | Ecosystem | "There are over 42,000 open source modules available from the Comprehensive Perl Archive Network (CPAN)." [1] "The core, the standard Perl library, the optional modules, and the documentation you're reading now were all written by volunteers." [2] Governance: "This document is the master document which records all written policies about how the Perl 5 Porters collectively develop and maintain the Perl core." [23] |
| 8 | Teaching value | Our reading: a student sees that a Perl scalar holds a number, a string or a reference with no declared type [9], and that an object is a plain data structure given a class [13], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/), [desktop](desktop/) and [web](web/) implementations (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of files edited. Searched the pages on objects [13], modules [14], operator overloading [15] and classes [22]. |
| E2 Extension | Not stated by official sources whether a forgotten case is found before run time. Searched the same pages. |
| E3 Domain modeling | Not stated by official sources that illegal states are rejected before run time. Scalars are not typed: "In general, conversion from one form to another is transparent." [9] The class syntax is marked: "This feature is still experimental and very incomplete." [22] Tagged variants (sum types) were searched for and not found. |
| E4 Information hiding | The unit is the package: "In perl namespaces are called 'packages' and the package declaration tells the compiler which namespace to prefix to our variables and unqualified dynamic names." [14] Lexical variables are hidden by scope: "any lexically scoped variable is considered to be part of that lexical-scope, and does not have a 'fully qualified form'." [14] Objects are not hidden by the language: "Perl does not ensure or enforce encapsulation in any way." [13] |
| E5 Notation | Context decides what an operation returns: "Perl is a contextually polymorphic language" [9]. Whole-collection work uses built-ins such as `map` [19]. Operators can be overloaded for a class [15]. On style: "The language is intended to be practical (easy to use, efficient, complete) rather than beautiful (tiny, elegant, minimal)." [8] |
| E6 Concurrency | "each thread runs in its own Perl interpreter, and any data sharing between threads must be explicit." [17] "all variables are, by default, thread local." [16] "This module provides thread-safe FIFO queues that can be accessed safely by any number of threads." [18] Warning: "The 'interpreter-based threads' provided by Perl are not the fast, lightweight system for multitasking that one might expect or hope for." [16] |
| E7a Growing: vocabulary | User-defined operators on user types: yes, for existing operators: "This pragma allows overloading of Perl's operators for a class." [15] Generics: not stated by official sources. Value types: not stated. User words look like built-in ones: "Perl supports a very limited kind of compile-time argument checking using function prototyping." [11] |
| E7b Growing: rules of meaning | Source filters: "Source filters alter the program text of a module before Perl sees it, much as a C preprocessor alters the source text of a C program before the compiler sees it." [20] No other macro system is stated in the pages read. |
| E8 Price and escape hatches | "Threads are implemented in a way that makes them easy to misuse." [16] "If you find that you need to speed up a specific part of a Perl application (not something you often need) you may want to use C, but you can access this from your Perl code with perlxs." [2] Escape hatch: "This is the reference manual for the XS language." [21] and "Perl interfaces with external C/C++ libraries through XS or SWIG." [1] |

**Scale of evidence:** every cell comes from the Perl 5.44.0 manual pages and
the perl.org pages listed above, read 2026-12-01. Twelve of the 25 concept
cells are "not stated by official sources".

**Insights**

1. "Objects are merely Perl data structures (hashes, arrays, scalars,
   filehandles, etc.) that have been explicitly associated with a particular
   class." [13] Our reading: a Hello World shows no objects, and Perl builds
   them from plain data without enforced hiding.
2. Perl threads start with nothing shared: "by default, results in no data
   or state information being shared between threads" [16]. Our reading:
   this is the reverse of shared-by-default, and the project still warns
   they are "not the fast, lightweight system for multitasking that one might
   expect or hope for" [16].
3. "In general, conversion from one form to another is transparent." [9] Our
   reading: with no declared scalar type, the same value serves as a string
   or a number depending on the operator.

**Use it when / avoid it when:** use it for text, system and web tasks: "Perl's
process, file, and text manipulation facilities make it particularly
well-suited for tasks involving quick prototyping, system utilities,
software tools, system management tasks, database access, graphical
programming, networking, and web programming." [2] The project names one
case to skip it: "One good reason is when you already have an existing
application written in another language that's all done (and done well), or
you have an application language specifically designed for a certain task
(e.g. prolog, make)." [2]

## Sources

1. About Perl. perl.org. <https://www.perl.org/about.html> (accessed 2026-11-04)
2. perlfaq1: General Questions About Perl. Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlfaq1> (accessed 2026-11-04)
3. perlhist: the Perl history records. Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlhist> (accessed 2026-11-04)
4. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-04)
5. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (accessed 2026-11-04)
6. Download Perl. perl.org. <https://www.perl.org/get.html> (accessed 2026-12-01)
7. `perlrun`: how to execute the Perl interpreter (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlrun> (accessed 2026-12-01)
8. `perlintro`: a brief introduction and overview of Perl (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlintro> (accessed 2026-12-01)
9. `perldata`: Perl data types (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perldata> (accessed 2026-12-01)
10. `perlsyn`: Perl syntax (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlsyn> (accessed 2026-12-01)
11. `perlsub`: Perl subroutines (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlsub> (accessed 2026-12-01)
12. `perlref`: Perl references and nested data structures (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlref> (accessed 2026-12-01)
13. `perlobj`: Perl object reference (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlobj> (accessed 2026-12-01)
14. `perlmod`: Perl modules, packages and symbol tables (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlmod> (accessed 2026-12-01)
15. overload: package for overloading Perl operations (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/overload> (accessed 2026-12-01)
16. threads: Perl interpreter-based threads (threads 2.45). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/threads> (accessed 2026-12-01)
17. `perlthrtut`: tutorial on threads in Perl (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlthrtut> (accessed 2026-12-01)
18. Thread::Queue: thread-safe queues (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/Thread::Queue> (accessed 2026-12-01)
19. `perlfunc`: Perl builtin functions (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlfunc> (accessed 2026-12-01)
20. `perlfilter`: source filters (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlfilter> (accessed 2026-12-01)
21. `perlxs`: XS language reference manual (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlxs> (accessed 2026-12-01)
22. `perlclass`: Perl class syntax reference (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlclass> (accessed 2026-12-01)
23. `perlpolicy`: Perl development policies (Perl 5.44.0 documentation). Perl 5 porters, perldoc.perl.org. <https://perldoc.perl.org/perlpolicy> (accessed 2026-12-01)
