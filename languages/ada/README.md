# Ada

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative, with modules (packages) and, since Ada 95,
object-oriented programming. The Ada Resource Association says that Ada 95
made Ada "the world's first internationally standardized object oriented
language" [1]. Ada is used where software must be safe ("These
applications require a high degree of safety" [10]), and its compiler
performs many checks: in the [cli](cli/) version, even a misspelled
procedure name is reported with a suggested fix.

See also: [paradigms](../../docs/paradigms.md#imperative) (how this paradigm
compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | GNAT via Alire | ✅ |
| desktop | – | not implemented, see [Why there is no desktop or web version](#why-there-is-no-desktop-or-web-version) | – |
| web | – | not implemented, same section | – |

## History
Ada was ordered by the United States Department of Defense (DoD). The Ada
Reference Manual's introduction says: "The common high order language
program began in 1974. The requirements of the United States Department of
Defense were formalized in a series of documents", and "The Ada language
was designed in accordance with the final (1978) form of these
requirements, embodied in the Steelman specification" [2].

The design was chosen by competition: "After several rounds of competition
the winner was a team from France lead by Jean Ichbiah" [1]. The Reference
Manual adds: "The Ada design team was led by Jean D. Ichbiah" [2], and "The
Ada 83 language definition was developed by Cii Honeywell Bull and later
Alsys" [2]. The name honors the 19th-century mathematician Ada Lovelace:
"The decision was to name the language in honor of Augusta Ada Byron,
Countess of Lovelace" [1], a choice the DoD made "in 1979" [3].

The first standard, Ada 83, was published as a US military standard
("1983 Mil Std 1815 published (Ada 83)") and adopted by ISO in 1987 [4].
Ada 95 added object orientation [1]. Ada 2012 brought "pre- and
postconditions for subprograms, type invariants, and subtype predicates"
[5], which let a
programmer write a contract next to the code. The current edition, Ada
2022, "was published as ISO/IEC 8652:2023 in May 2023" [6].

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 1974 | The DoD's "common high order language program" begins | [2] |
| 1978 | Final requirements: the Steelman specification | [2] |
| 1979 | The language is named "Ada", after Ada Lovelace (born 1815-12-10) | [1][3] |
| 1983 | Ada 83: Mil Std 1815 published | [4] |
| 1987 | ISO adopts Ada 83 unchanged as ISO 8652:1987 | [4] |
| 1995 | Ada 95 (ISO/IEC 8652:1995): "first internationally standardized object oriented language" | [1][4] |
| 2007 | Ada 2005 (Amendment 1 to Ada 95) | [4] |
| 2012 | Ada 2012 (ISO/IEC 8652:2012): contracts (pre/postconditions) | [4][5] |
| 2023-05 | Ada 2022 published as ISO/IEC 8652:2023; the edition used in [cli](cli/) | [6] |
| 2026-05-29 | Alire 2.1.1, the package manager used here | [7] |

## Market usage today
Every number below has its date and source. They change every year.

- **TIOBE Index, October 2026:** Ada is #21 with a rating of 0.82%, outside
  the top 20 [8].
- **Stack Overflow Developer Survey 2026:** 1.2% of all respondents to the
  programming languages question used Ada (172 of 14,099) [9].
- **Where it is used:** "Specific domains seeing Ada usage include
  Aerospace & Defense, civil aviation, rail, and many others. These
  applications require a high degree of safety" [10]. ada-lang.io sums it
  up as "40 years of reliability in planes, trains, and satellites" [11].

These are small shares of general developer surveys. Ada's use is
concentrated in the specialized domains above, which a general survey
reaches only in part.

## Importance then and now
- **Then (1980s):** Ada was the DoD's "common high order language" [2].
  It was designed from written requirements (Steelman [2]) by a competition
  [1], not grown from an existing language, and it became a military
  standard in 1983 and an ISO standard in 1987 [4].
- **Now:** the focus on safety continues in SPARK, which
  "is a subset of Ada, designed so that the code written in SPARK is
  amenable to automatic proof" [10]. Ada 2012's contracts [5] put the
  rules of a subprogram in its declaration, where the compiler and these
  tools can check them.
- **In teaching:** Ada shows how much a compiler can check. Compare the
  Hello World with [C](../c/cli/hello.c): Ada spells out where every block
  ends (`end Hello;`), names the package of every call
  (`Ada.Text_IO.Put_Line`) and has a separate bind step that checks the
  whole program is consistent before linking (see the
  [cli walkthrough](cli/README.md#step-by-step-walkthrough)).

## Comparing the categories
Ada has one category here, cli, so the useful comparison is with the other
two older languages in this repository that compile to a native executable:

| | [COBOL cli](../cobol/cli/) | [Fortran cli](../fortran/cli/) | [Ada cli](cli/) |
|---|---|---|---|
| Statement that prints | `DISPLAY "Hello, World!".` | `print '(a)', "Hello, World!"` | `Ada.Text_IO.Put_Line ("Hello, World!");` |
| Program structure | 2 divisions (IDENTIFICATION, PROCEDURE) | `program hello` ... `end program hello` | `procedure Hello is begin ... end Hello;` |
| Build command | `cobc -x` (COBOL → C → machine code) | `gfortran` | `alr build` (GPRbuild: compile, **bind**, link) |
| Standard used | COBOL-85 (fixed format) | Fortran 2008 (free form) | Ada 2022 |
| Runtime library | `libcob`, loaded at run time | `libgfortran`, loaded at run time | linked into the executable |

## Why there is no desktop or web version
This repository has no desktop or web version of Ada. A category stays only
if a maintained, mainstream, and reasonably simple toolchain exists for it
on all target platforms. Ada libraries for both exist and are maintained,
but neither fits "the most simple and direct way":

- **Desktop: GtkAda** is AdaCore's "Ada bindings for the GTK+ graphical
  library" [12]. Its Alire crate says "This crate requires Gtk3+ >=
  3.24.24" [13], so the student must first install the GTK 3 C library
  and its build tools on each OS before the Ada code (the
  [C desktop](../c/desktop/) version shows what installing GTK involves).
  It is a binding to a C toolkit, not a GUI library of Ada's own.
- **Web: AWS (Ada Web Server)** "is a small yet powerful HTTP component to
  embed in any applications" [14]. Its Alire crate depends on `gnatcoll`,
  `xmlada`, and OpenSSL (`openssl >=1.1.0`) [15]: a much larger build than the
  Hello World itself.
- **Fit with the language's use:** Ada's usage is in embedded and
  safety-critical systems such as "Aerospace & Defense, civil aviation,
  rail" [10], where a command-line or embedded program is the typical form.

So the Ada Hello World stays a cli program. The desktop and web categories
are shown with mainstream toolchains in the other languages of this
repository (see the [root README](../../README.md)).

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Ada facts come from the Ada Reference Manual, 2022
Edition [16], from its Introduction [2] and Foreword [6], from the Ada
standards timeline [4], from the AdaCore course [10], from the ada-lang.io
home page [11] and from the Alire home page [17]. The Reference Manual is the
free official text of the language; the ISO standard text is paywalled and was
not read. "Not stated" means "not found in the pages read".
The [comparison page](../../docs/expressiveness.md) puts this language next
to the others.

**Good for:** embedded real-time and safety-critical software, in the project's words: "Ada is heavily used in embedded real-time systems, many of which are safety critical." [10] Guide: [Software engineering, from simple to complex](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Systems and embedded](../../docs/which-language.md#systems-and-embedded).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "The Ada design team was led by Jean D. Ichbiah and has included Bernd Krieg-Brueckner, Brian A. Wichmann, Henry F. Ledgard, Jean-Claude Heliard, Jean-Loup Gailly, Jean-Raymond Abrial, John G.P. Barnes, Mike Woodger, Olivier Roubine, Paul N. Hilfinger, and Robert Firth." [2] The timeline lists "1983 Mil Std 1815 published" [4]. Current edition: "The draft standard was delivered to WG 9 in July 2021, and the Standard was published as ISO/IEC 8652:2023 in May 2023." [6] Standard: "The International Standard for the programming language Ada is ISO/IEC 8652:2023(E)." [6] License of the language: not stated by official sources. |
| 2 | Level of abstraction | "Ada was originally designed with three overriding concerns: program reliability and maintenance, programming as a human activity, and efficiency." [2] State lives in variables and control can be transferred: "An assignment statement changes the value of a variable." [2] Statements and values are separate: "A function is the means of invoking the computation of a value." [2] "The sequence of statements describes a sequence of actions to be performed." [2] Whole-collection work: "The logical operators on arrays are performed on a component-by-component basis on matching components (as for equality - see 4.5.2 ), using the predefined logical operator for the component type." [16] The manual states no algebraic laws. |
| 3 | Paradigms, execution, typing | "Tagged types and type extensions support object-oriented programming, based on inheritance with extension and run-time polymorphism via dispatching operations." [16] Program units include "task units (which define concurrent computations)" [2]. Programs are compiled: "Most program units can be compiled separately." [2] "Since the type of a variable is invariant, compilers can ensure that operations on variables are compatible with the properties intended for objects of the type." [2] The AdaCore course says "Very strong typing." and "there is almost no type inference." [10] |
| 5 | Where it is used and why | "Ada is heavily used in embedded real-time systems, many of which are safety critical." [10] "Specific domains seeing Ada usage include Aerospace & Defense, civil aviation, rail, and many others." [10] The Reference Manual says: "Ada is the result of a collective effort to design a common language for programming large scale and real-time systems." [2] Adoption figures: see Market usage today. |
| 7 | Ecosystem | Packages: "A catalog of ready-to-use Ada / SPARK libraries plus a command-line tool" [17]. Standard library: "The predefined standard library packages provide facilities such as string manipulation, containers of various kinds (vectors, lists, maps, etc.), mathematical functions, random number generation, and access to the execution environment." [2] Standard: "The Ada Working Group ISO/IEC JTC 1/SC 22/WG 9 is tasked by ISO with the work item to interpret and maintain the International Standard and to produce Technical Corrigenda, as appropriate." [6] |
| 8 | Teaching value | Our reading: a student sees that hiding is part of the package syntax, with a visible part and a private part [16], that a variant record and a tagged type are two different tools [16], and that the run-time checks are part of the language and can be suppressed [16], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of places edited. Searched the Introduction and the clauses on types, packages and records [2] [16]. |
| E2 Extension | The manual states a design aim: "type extension and the hierarchical library enable a program to be modified while minimizing disturbance to existing tested and trusted components." [2] "the language offers support for separate compilation of program units in a way that facilitates program development and maintenance, and which provides the same degree of checking between units as within a unit." [2] Whether a forgotten case is found before run time: not stated by official sources. |
| E3 Domain modeling | "Every object in the language has a type, which characterizes a set of values and a set of applicable operations." [2] The project site adds: "Model problems with typechecks and range constraints." [11] |
| E4 Information hiding | "A package is the basic unit for defining a collection of logically related entities." [2] "Private types permit restricted views of a type." [2] "The first list of basic_declarative_item s of a package_specification of a package other than a generic formal package is called the visible part of the package." [16] "The optional list of basic_declarative_item s after the reserved word private (of any package_specification ) is called the private part of the package." [16] "Subprogram and package units can be compiled separately and arranged in hierarchies of parent and child units giving fine control over visibility of the logical properties and their detailed implementation." [2] |
| E5 Notation | Operators work on whole arrays: "A slice denotes a one-dimensional array formed by a sequence of consecutive components of a one-dimensional array." [16] Operators can be overloaded for user types: "Operators, like other functions, may be overloaded." [16] "Additional aspects are specifiable to allow user-defined types to use constructs of the language, such as literals, aggregates, or indexing, normally reserved for particular language-defined categories of types, such as numeric types, record types, or array types." [2] Economy: "the syntax of the language avoids the use of encoded forms in favor of more English-like constructs." [2] Element-wise arithmetic on numeric arrays: not stated by official sources. |
| E6 Concurrency | "A task unit is the basic unit for defining a task whose sequence of actions can be executed concurrently with those of other tasks." [2] "Simple mutual exclusion is provided automatically, and more elaborate sharing protocols can be defined." [2] "The primary means for intertask communication is provided by calls on entries and protected subprograms." [16] On shared variables: "task interactions can be used to synchronize the actions of two or more logical threads of control to allow, for example, meaningful communication by the direct updating and reading of variables shared between them." [16] "The Global aspects, in particular, help to determine whether two constructs can safely execute in parallel." [6] A general warning about named state together with concurrency: not stated by official sources. |
| E7a Growing: vocabulary | User-defined operators: yes: "Operators, like other functions, may be overloaded." [16] Generics: yes: "A generic unit is a template , which can be parameterized, and from which corresponding (nongeneric) subprograms or packages can be obtained." [16] Value types: yes: "The value of a record object is a composite value consisting of the values of the components." [16] User words that look like built-in ones: yes for literals and indexing [2], see E5. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated in the pages read. "Aspect clauses can also be used to specify more abstract properties of program entities, such as the pre- and postconditions of a subprogram, or the invariant for a private type." [2] |
| E8 Price and escape hatches | "Hence emphasis was placed on program readability over ease of writing." [2] "the rules of the language require that program variables be explicitly declared and that their type be specified." [2] Checks can be turned off, with a stated cost: "If a given check has been suppressed, and the corresponding error situation occurs, the execution of the program is erroneous." [16] Escape hatches: "Specifying the Import aspect to have the value True is used to import an entity defined in a foreign language into an Ada program, thus allowing a foreign-language subprogram to be called from Ada, or a foreign-language variable to be accessed from Ada." [16] "An unchecked type conversion can be achieved by a call to an instance of the generic function Unchecked_Conversion." [16] On speed: "No language can avoid the problem of efficiency." [2] |

**Scale of evidence:** every cell comes from the Ada Reference Manual, 2022
Edition, and the project pages listed above, read 2026-12-02. Eleven of the 25
concept cells are "not stated by official sources".

**Insights**

1. "A record type with a variant_part specifies alternative lists of components." [16]
   Our reading: a variant record picks its components by a discriminant, while
   a tagged type dispatches at run time; the manual has two tools for two jobs.
2. "The declaration (in the visible part of a package) of a type as a private type or private extension serves to separate the characteristics that can be used directly by outside program units (that is, the logical properties) from other characteristics whose direct use is confined to the package (the details of the definition of the type itself)." [16]
   Our reading: hiding is built into the package syntax, not added by naming
   conventions.
3. "If a given check has been suppressed, and the corresponding error situation occurs, the execution of the program is erroneous." [16]
   Our reading: the run-time checks belong to the language, and switching them
   off has a cost the manual states.

**Use it when / avoid it when:** use it for embedded real-time and
safety-critical software: "Ada is heavily used in embedded real-time systems,
many of which are safety critical." [10] The project states no non-goal; the
closest limit is: "the programmer has to be much more explicit about typing in
Ada, because there is almost no type inference." [10]

## Sources

1. Introduction to Ada, part 1 (history). Ada Information Clearinghouse (Ada Resource Association). <https://www.adaic.org/learn/materials/intro/part1/> (accessed 2026-11-01)
2. Ada Reference Manual, 2022 Edition: Introduction (Language Summary, Acknowledgements). Ada Resource Association. <https://www.adaic.org/resources/add_content/standards/22rm/html/RM-0-2.html> (accessed 2026-11-01)
3. Celebrating Ada Lovelace: The Pioneer of Programming. AdaCore press release. <https://www.adacore.com/press/celebrating-ada-lovelace-the-pioneer-of-programming> (accessed 2026-11-01)
4. Ada Standards Timeline. Ada Information Clearinghouse. <https://www.adaic.org/ada-resources/standards/ada-standards-timeline/> (accessed 2026-11-01)
5. Ada 2012. Ada Information Clearinghouse. <https://www.adaic.org/advantages/ada-2012/> (accessed 2026-11-01)
6. Ada Reference Manual, 2022 Edition: Foreword. <https://www.adaic.org/resources/add_content/standards/22rm/html/RM-0-1.html> (accessed 2026-11-01)
7. Alire releases, v2.1.1. GitHub, `alire-project/alire`. <https://github.com/alire-project/alire/releases/tag/v2.1.1> (accessed 2026-11-01)
8. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-01)
9. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-01)
10. Introduction to Ada: Introduction. AdaCore (learn.adacore.com). <https://learn.adacore.com/courses/intro-to-ada/chapters/introduction.html> (accessed 2026-11-01)
11. Ada Programming Language (home page). ada-lang.io. <https://ada-lang.io/> (accessed 2026-11-01)
12. `AdaCore/gtkada`. GitHub. <https://github.com/AdaCore/gtkada> (accessed 2026-11-01)
13. `gtkada` crate. Alire. <https://alire.ada.dev/crates/gtkada> (accessed 2026-11-01)
14. `AdaCore/aws`. GitHub. <https://github.com/AdaCore/aws> (accessed 2026-11-01)
15. `aws` crate. Alire. <https://alire.ada.dev/crates/aws> (accessed 2026-11-01)
16. Ada Reference Manual, 2022 Edition (ISO/IEC 8652:2023), clauses 3.8, 3.9, 4.1.2, 4.5, 4.6, 5.2, 6.6, 7.1, 7.3, 9, 11, 12, 13.9, A.18 and B.1. Ada Resource Association. <https://www.adaic.org/resources/add_content/standards/22rm/html/RM-TOC.html> (accessed 2026-12-02)
17. Alire home page. Alire project. <https://alire.ada.dev/> (accessed 2026-12-02)
