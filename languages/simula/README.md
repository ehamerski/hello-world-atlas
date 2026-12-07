# Simula

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** object-oriented [1][2][3] (it began as a simulation language,
ALGOL-based, and gave the object-oriented paradigm its classes, subclasses
and virtual procedures).

See also: [paradigms](../../docs/paradigms.md#object-oriented)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | GNU Cim 5.1 (Simula 67 compiled to C) | ✅ |

## History

Ole-Johan Dahl and Kristen Nygaard designed Simula at the Norwegian Computing
Center (Norsk Regnesentral) in Oslo. Their first goal was simulation
programs, and they coined the name Simula from simulation [2]. Nygaard
started work on the language around 1960/61. Dahl joined him in January
1962, the month of the first written account of the effort [2].

The first published description is the 1966 paper "Simula: an ALGOL-based
simulation language" in *Communications of the ACM* [1]. In May 1967, the
paper "Class and subclass declarations" was presented at the IFIP TC 2
conference on simulation languages at Lysebu, Oslo; it introduced the class,
subclass and virtual-quantity concepts of Simula 67 [2].

On 10 February 1968 the Simula Standards Group accepted the report
*Simula 67 Common Base Language* [2][3]. That report is the definition
that every Simula 67 compiler must implement, and this repository's
implementation follows it [3][5].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| c. 1960/61 | Kristen Nygaard starts work on a simulation language at the Norwegian Computing Center | [2] |
| 1962 | First written account of the effort and Ole-Johan Dahl joins the work (January); first specification of the language (May) | [2] |
| 1966 | "Simula: an ALGOL-based simulation language" published in *Communications of the ACM* 9(9) | [1] |
| 1967 | "Class and subclass declarations" presented at the IFIP TC 2 conference, Lysebu, Oslo (May) | [2] |
| 1968 | Simula Standards Group accepts the *Simula 67 Common Base Language* report (10 February); the report is dated 1968 | [2][3] |
| 2001 | Dahl and Nygaard share the ACM A. M. Turing Award | [4] |

## Market usage today

No current usage survey lists Simula, so this page gives no usage
figure. Two compilers that run Simula 67 today are GNU Cim, used in
this repository [5], and Portable Simula Revisited [6].

## Importance then and now

Simula 67 is the language in which classes, subclasses, inheritance and
virtual procedures first appeared together. The ACM citation for the 2001
award credits Dahl and Nygaard with ideas fundamental to object-oriented
programming through Simula I and Simula 67 [4] (paraphrased here). The
report NR 743 defines "virtual quantities" and class declarations [3].
Modern languages inherited those ideas, so the cli program here is also a
short look at the form they took first.

## Comparing the categories

Only the `cli` category is implemented. The Simula 67 Common Base defines
output procedures such as `outtext` and `outimage` (report NR 743) but no
window or network procedures: a text search of the report finds none.

## Why there is no desktop version

The Common Base report defines no window or graphics procedures (text search
of NR 743), so a desktop program in plain Simula 67 would need a
platform-specific library. This repository does not add one.

## Why there is no web version

The Common Base report defines no network or socket procedures (text search of
NR 743). A web server would also need an external library, which this
repository does not add.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The language facts come from the Simula Standard of the
Simula Standards Group [7] and the report of the language authors [3]; the
compiler facts come from the GNU Cim project page [5], the GNU Cim source
distribution with its manual [8], the Portable Simula Revisited page [6] and
the GNU release listing [9]. The GNU Cim page was read in the archived copy
cited in the sources. The manual in the Cim 5.1 distribution is edition 1.52,
older than the compiler. "Not stated" means "not found in the pages read". The
[comparison page](../../docs/expressiveness.md) puts this language next to the
others.

**Good for:** building programs for specialized problem areas, with simulation as the standard application package, in the Standard's words: "The main characteristic of SIMULA is that it is easily modelled towards specialized problem areas, and hence can be used as a basis for Special Application Languages." [7] Guide: [Math and physics](../../docs/which-language.md#math-and-physics).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "SIMULA 67 is a general purpose programming language developed by the authors at the Norwegian Computing Center." [3] The authors named on the report are Ole-Johan Dahl, Bjorn Myhrhaug and Kristen Nygaard [3]. Standard: "As defined by the Simula Standards Group, 25th August 1986." [7] Compiler used here: the release listing shows "cim-5.1.tar.gz" dated 2014-05-18 as the newest [9]. License: "GNU Cim is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; version 2." [8] |
| 2 | Level of abstraction | "SIMULA is a general purpose programming language." [7] State lives in variables and jumps exist: "Type declarations serve to declare certain identifiers to represent simple variables of a given type" [7] "The sequence of operations may for instance be broken by goto-statements, which define their successor explicitly" [7] Statements and expressions are separate chapters: "The units of operation within the language are called statements." [7] Whole-collection operators: not stated by official sources; the array utilities found are the bounds procedures [7]. The Standard states no algebraic laws. |
| 3 | Paradigms, execution, typing | "It inherits the algorithmic properties of ALGOL 60 and introduces methods for structuring data." [7] Compiled: "the compiler produces C code, that is passed to a C compiler for further processing towards machine code." [5] Checked before running: "separate compilation with full type checking" [5]. Checked while running too: "Thus a qualification check must be performed during execution." [7] The pages read do not say "strong" or "weak" and do not describe type inference. |
| 5 | Where it is used and why | "The system class "simulation" may be considered an "application package" oriented towards simulation problems." [7] Adoption figures: not stated by official sources. |
| 7 | Ecosystem | Package manager: not stated by official sources. Standard environment: the system classes of the Standard, including Simset and Simulation [7]. "To contact the maintainers of Cim, either to report a bug or to contribute fixes or improvements, send mail to <bug-cim@gnu.org>." [5] Another system: "This Simula System is written in pure Java without use of any external API and compiles directly to Java Class Files without use of any intermediate files." [6] |
| 8 | Teaching value | Our reading: a student sees that the class is the unit of both data and reuse, with subclasses made by a prefix [7], that hiding is a protection part on the class [7], and that concurrency is coroutines in a quasi-parallel system [7], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of places edited. Searched the Standard's chapters on classes and program modules [7] and the Cim pages [5]. |
| E2 Extension | Not stated by official sources whether a forgotten case is found before run time. Related: the compiler offers "separate compilation with full type checking" [5]. |
| E3 Domain modeling | The Standard's means are classes, subclasses and virtual quantities: "Virtual quantities serve a double purpose:" "to give access at one prefix level of an object to attributes declared at inner prefix levels, and to permit attribute redeclarations at one prefix level valid at outer prefix levels." [7] |
| E4 Information hiding | "Program modules constitute compilable programs, procedure declarations, and class declarations." [7] "A class attribute, X, which is specified protected in class C is only visible:" "within the body of C or its subclasses" and "within blocks prefixed by C or any subclass of C." [7] "A visible class attribute, X, specified hidden in class C is not visible within subclasses of C or blocks prefixed by C or any subclass of C." [7] |
| E5 Notation | Not stated as a notation goal. "The main characteristic of SIMULA is that it is easily modelled towards specialized problem areas, and hence can be used as a basis for Special Application Languages." [7] User operators and whole-array operators: not stated by official sources. |
| E6 Concurrency | The model is quasi-parallel coroutines: "A quasi-parallel system consists of "components"." [7] Sequencing is by "the detach, call and resume statements" [7]. "The prefixed block instance acts as the head of a quasi-parallel system which may represent a "discrete event" simulation model." [7] Whether named state together with concurrency is risky: not stated as a warning. |
| E7a Growing: vocabulary | User-defined operators: not stated by official sources. Generics: not stated. Value types: not stated; objects are reached through references: "Associated with a class object there is a unique "object reference" which identifies the object" [7]. User words that look like built-in ones: user classes can be used as prefixes in the way system classes are [7]; a general statement is not stated. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated. Implementations may add features only under rules: "Each implementation has a switch which must be set to make the compiler accept programs with extensions." [7] |
| E8 Price and escape hatches | A stated run-time cost: a qualification check is made during execution [7]. Escape hatch: "C is the only language supported for non-Simula external procedures." [8] A limit of the compiler: "GNU Cim is a compiler for the programming language Simula (except unspecified parameters to formal or virtual procedures" [5]. On speed, the manual states only an option: "Omit line number information in the compiled program. This will make the program smaller and faster." [8] |

**Scale of evidence:** every cell comes from the Simula Standard, the authors'
report, the GNU Cim pages and the Cim source distribution listed above, read
2026-12-02. Eighteen of the 25 concept cells are "not stated by official
sources".

**Insights**

1. "A class declaration with the prefix "C" and the class identifier "D" defines a subclass D of the class C." [7]
   Our reading: the class is both the record of data and the unit of reuse.
2. "At any time exactly one of the components of a system is said to be "operative"." [7]
   Our reading: Simula switches between activities only at explicit detach,
   call or resume statements, so its parallelism is quasi-parallel.
3. "The protection specification makes it possible to restrict the visibility of class attribute identifiers." [7]
   Our reading: hiding is declared on the class and applies to its subclasses.

**Use it when / avoid it when:** use it for specialized problem areas and
simulation: "The main characteristic of SIMULA is that it is easily modelled
towards specialized problem areas, and hence can be used as a basis for Special
Application Languages." [7] The project states no non-goal; the closest limit
of the compiler used here is: "GNU Cim is a compiler for the programming
language Simula (except unspecified parameters to formal or virtual
procedures" [5].

## Sources

1. Dahl, Ole-Johan and Nygaard, K. "Simula: an ALGOL-based simulation language". *Communications of the ACM* 9(9), 1966, pp. 671–678. <https://doi.org/10.1145/365813.365819> (accessed 2026-11-10; the publisher's page refuses automated requests, metadata record: <https://api.crossref.org/works/10.1145/365813.365819>, accessed 2026-11-20)
2. Krogdahl, S. "The Birth of Simula". University of Oslo, Department of Informatics. <https://www.mn.uio.no/english/services/it/simula/bibliography/history/sk-the-birth-of-simula.pdf> (accessed 2026-11-10)
3. Dahl, Ole-Johan, Myhrhaug, B. and Nygaard, K. *Simula 67 Common Base Language*. Norwegian Computing Center, report NR 743, 1968 (revised 1970, 1982, 1984). <https://www.softwarepreservation.org/projects/ALGOL/manual/NR_report_743_Dahl_Myhrhaug_Nygaard_Simula-67-Common-Base-Language.pdf> (accessed 2026-11-10)
4. ACM A. M. Turing Award, 2001: Kristen Nygaard (the award is shared with Ole-Johan Dahl). ACM. <https://awards.acm.org/award_winners/nygaard_5916220> (accessed 2026-11-10; archived copy: <https://web.archive.org/web/20251014165846/https://awards.acm.org/award_winners/nygaard_5916220>, accessed 2026-11-20)
5. GNU Cim. GNU Project. <https://www.gnu.org/software/cim/cim.html> (accessed 2026-11-10; archived copy: <https://web.archive.org/web/20261005162711/http://www.gnu.org/software/cim/cim.html>, accessed 2026-11-22)
6. Portable Simula Revisited. <https://portablesimula.github.io/github.io/> (accessed 2026-11-20)
7. Simula Standard. Simula Standards Group, 25 August 1986. HTML version, Portable Simula Revisited. <https://portablesimula.github.io/github.io/doc/SimulaStandard86/index.html> (accessed 2026-12-02)
8. GNU Cim 5.1 source distribution (README and Info manual). GNU Project. <https://ftp.gnu.org/gnu/cim/cim-5.1.tar.gz> (accessed 2026-12-02)
9. Index of the GNU Cim download folder. GNU Project. <https://ftp.gnu.org/gnu/cim/> (accessed 2026-12-02)
