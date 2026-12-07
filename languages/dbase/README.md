# dBASE

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative, with database commands. dBASE was both a database
program and a programming language with English-like commands such as `use`,
`find`, `append` and `list` [1].

> **Compromise:** dBASE III Plus is **proprietary DOS software** and is **not
> run** in this repository. The example is dBASE III-compatible `.prg` code,
> compiled and run by **Harbour 3.2.0**, an open-source xBase compiler [4].
> Students who own a dBASE III Plus license can run the original in **DOSBox** [6].

See also: [paradigms](../../docs/paradigms.md#imperative)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Harbour 3.2.0 (dBASE III-compatible `.prg`) | 🔶 |

## History

dBASE was invented by Wayne Ratliff, a programmer at the Jet Propulsion
Laboratories in Pasadena, California. He wrote a database program for his
kit-built home computer, called it Vulcan and sold it by mail order. George Tate
convinced him to form a company to sell it, Ashton-Tate, which renamed the
program dBASE II, "even though it was not the second version at all" [1].
Ashton-Tate, founded in August 1980, published dBASE, and its corporate fact sheet
later lists Ratliff as chief scientist [3]. Ashton-Tate dates the introduction of dBASE II to 1981 [2].

dBASE III, written in C for 16-bit computers running MS-DOS, first shipped in June
1984 [2][3]. Its successor, dBASE III Plus, gave the menu interface, the Assistant,
pull-down menus [1][2]. This folder targets the dBASE III Plus dialect. Ashton-Tate
released dBASE IV 1.0 in October 1988; Borland bought Ashton-Tate in 1991 and
continued dBASE on DOS and Windows [1].

The language had many compilers and clones: "dBXL, QuickSilver, Arago, Clipper and
Force allowed developers to compile dBASE-III Plus programs into DOS exe files" [1].
Harbour is a separate, open-source compiler for the xBase language, which aims to be
compatible with Clipper [4]. It lets dBASE-style code run today on systems where the
original does not.

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 1981 | dBASE II introduced by Ashton-Tate: Wayne Ratliff's Vulcan under a new name | [1][2] |
| 1984 | dBASE III first shipped (June), the successor to dBASE II | [2] |
| 1988 | dBASE IV 1.0 released by Ashton-Tate (October) | [1] |
| 1991 | Borland buys Ashton-Tate (fall) | [1] |
| 1993 | dBASE IV 2.0 released by Borland (March), with a compiler | [1] |
| 1994 | dBASE for Windows 5.0 released (August), built on Arago for Windows | [1] |

The sources read for this page give no release year for dBASE III Plus, so the
table has no row for it.

## Market usage today

No published usage figure for dBASE or xBase was found, so this page gives no number.

## Importance then and now

dBASE combined a database with a built-in command language, and Martel calls its
popularity the start of "a cottage industry of dBASE compilers or clones" [1].
The xBase compilers keep its commands: in the Clipper reference published with
Harbour, `?` and `??` display values on the console, and programs are written in
`.prg` files [5]. Harbour keeps that family available as free software [4].

## Comparing the categories

Only the `cli` category is implemented: the program prints one line. See
[cli/README.md](cli/README.md).

## Why there is no desktop version

No desktop version is implemented. dBASE III Plus used a text screen on DOS, and this
repository does not add a GUI framework for dBASE-style code.

## Why there is no web version

No web version is implemented. dBASE III Plus predates the web, and this repository
does not add a web framework for it.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". There is no standard for dBASE, and no dBASE language
reference could be read: the only vendor texts about dBASE III Plus are two
Ashton-Tate press documents [2] [3], and the manuals that `dbase.com` lists
are for later products and could not be fetched [10]. The history comes from
The dBASE Developers Bulletin [1]. Where a cell uses the Clipper 5.3
reference [5] it says so: that reference describes a dBASE-compatible
language and runs the repo's code, but it is not a dBASE manual. The compiler
facts come from Harbour: its home page [4], release page [7], reference
guide [8] and license [9]. "Not stated" means "not found in the pages
read"; for dBASE it is common because of the missing reference. No lab:
answered only from official text. The
[comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** applications that combine a database with a command language, in the vendor's words: "dBASE III includes an English-like, high-level procedural programming language that significantly increases productivity by reducing applications development time." [3] Guide: [Legacy and business systems](../../docs/which-language.md#legacy-and-business-systems).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "It was invented by Wayne Ratliff, a young programmer at the Jet Propulsion Laboratories in Pasadena, California." [1] "dBASE II, the first full-function relational database management program for 8-bit microcomputers, was introduced in 1981." [2] The dialect used here came later: "It is the successor to dBASE III which was first shipped in June 1984." [2] Version: not stated by official sources for dBASE III Plus; the toolchain is Harbour: "Harbour 3.2.0 is the first official stable release since 3.0.0 (2011)." [7] License of the language: not stated by official sources; the history says "A-T also wanted the tribunals to declare the dBASE language proprietary." [1] License of Harbour: "This program is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; either version 2 of the License, or (at your option) any later version." [9] Standard: not stated by official sources. |
| 2 | Level of abstraction | "dBASE III includes an English-like, high-level procedural programming language that significantly increases productivity by reducing applications development time." [3] Variables take values in the Clipper 5.3 reference that runs the repo's code: "STORE assigns a value to one or more variables of any storage class." [5] The unit of work is the whole database: "The View feature, fully accessible through both the Assistant and the dot prompt, creates a virtual connection between databases and permits access to the information in the databases." [2] The commands are named in the history: "This language was quite simple with its English-like commands (use, find, append, list, etc.)." [1] Whether expressions and statements are separate, and any algebraic laws: not stated by official sources. |
| 3 | Paradigms, execution, typing | "dBASE was not only a database program, it was also a programming language." [1] The vendor text names an interactive mode and a run-only product: "maintains the dBASE programming language, the dot prompt interface" [2] and "dBRUN III PLUS, available separately from Ashton-Tate, delivers a cost-effective "execute-only" applications publishing solution for developers." [2] Other firms compiled it: "dBXL, QuickSilver, Arago, Clipper and Force allowed developers to compile dBASE-III Plus programs into DOS exe files." [1] Harbour, used here, writes C source by default: "-gc[<type>] output type: C source .c (default)" [8]. Whether dBASE III Plus itself interpreted or compiled its programs, and its type checking, strength and inference: not stated by official sources. The only typing sentence is about stored data: "It also can handle both structured fields, such as numbers and data, and unstructured fields, such as notes and memos." [2] |
| 5 | Where it is used and why | "dBASE was not only a database program, it was also a programming language." [1] "With its large number of commands, you could not only create pure database applications, but also accounting applications (something no spreadsheet software could do), or even scientific applications." [1] These are the history author's words about the 1980s. Adoption figures: not stated by official sources. |
| 7 | Ecosystem | Package manager: not stated by official sources. Standard library: not stated for dBASE III Plus; the `dbase.com` KnowledgeBase lists "Documentation -- electronic versions of dBASE manuals, and other documentation." [10] for later versions. Community: the same page names "the dBASE Users Function Library project (dUFLP)" [10]. Governance: not stated by official sources. |
| 8 | Teaching value | Our reading: a student sees that the record in a file, not a variable or an object, is the basic data structure [3], that error handling was a set of routines run when an error occurs [2], and that the same language was used at a dot prompt and in program files [2], none of which a one-line Hello World shows. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources. |
| E2 Extension | Not stated by official sources. |
| E3 Domain modeling | Not stated by official sources for dBASE III Plus. A later product is described: "a robust set of stock classes" [1], about Visual dBASE. |
| E4 Information hiding | Procedures and modules: not stated by official sources. Access to data is controlled instead: "The product has eight levels of password protection for a particular field, file, user, or group, to securely store sensitive data in common files." [2] Source code can be protected: "dBCODE, which encrypts and condenses application source code to prevent efforts to tamper with source code." [2] |
| E5 Notation | "This language was quite simple with its English-like commands (use, find, append, list, etc.)." [1] Keyword matching follows a rule that the Clipper reference calls the dBASE convention: "Words are keywords and valid identifiers that are compared according to the dBASE convention (case-insensitive, first four letters mandatory, etc.)." [5] Whole-collection operators for arrays: not stated by official sources. |
| E6 Concurrency | The vendor text covers users, not program threads: "To provide true multi-user access and avoid data corruption, record locking lets users read and write to the same file, but not the same record, at the same time." [2] "The dBASE III PLUS file locking capability allows the selective locking and unlocking of files, for the exclusive use of a file or to prevent modification of data by unauthorized parties." [2] A concurrency model for programs: not stated by official sources. |
| E7a Growing: vocabulary | User-defined operators: not stated by official sources. Generics: not stated by official sources. Value types: not stated by official sources. User words like primitives: not stated by official sources. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated for dBASE III Plus in the pages read. |
| E8 Price and escape hatches | Escape hatch: "routines written in assembly language for custom needs to be combined with dBASE III PLUS programs for flexible custom application development" [2]. A size limit: "up to one billion records per file; 128 fields per record, and 4K bytes per record" [2]. The vendor's performance statement: "dBASE III PLUS is designed to fully utilize 16-bit microcomputer architecture." [2] The Clipper reference states a trade between modes: "In the interactive mode, you may instantly query the various databases without writing a program, however, CA-Clipper has been designed to compile and execute programs significantly faster than can be accomplished in the interactive mode." [5] |

**Scale of evidence:** every cell comes from the Ashton-Tate press documents,
the dBASE history, the Clipper 5.3 reference and the Harbour pages listed
above, read 2026-12-03. Twenty-two of the 25 concept cells are "not stated by
official sources", because no dBASE language reference was available. Of the
three that are filled, one comes from the Clipper reference, not from a dBASE
text.

**Insights**

1. "A dBASE III database may contain up to 128 fields per record and one billion records per file." [3]
   Our reading: the record in a file is the basic data structure of the language.
2. "In the interactive mode, you may instantly query the various databases without writing a program, however, CA-Clipper has been designed to compile and execute programs significantly faster than can be accomplished in the interactive mode." [5]
   Our reading: dBASE ran at a dot prompt and from program files, and a compiler for it traded the first for speed.
3. "a robust set of stock classes" [1]
   Our reading: classes came with later dBASE products, not with the dialect this repository targets.

**Use it when / avoid it when:** use it for applications built around a
database: "dBASE III includes an English-like, high-level procedural programming
language that significantly increases productivity by reducing applications
development time." [3] The sources state no non-goal; the closest limit is a
size limit of dBASE III PLUS: "up to one billion records per file; 128 fields
per record, and 4K bytes per record" [2].

## Sources

1. Martel, J.-P. "A personal History of dBASE". The dBASE Developers Bulletin, `dbase.com`. <https://www.dbase.com/Knowledgebase/dbulletin/bu03hist.htm> (accessed 2026-11-20)
2. Ashton-Tate. "dBASE III PLUS Product Background", press background, 1986-07-01. Computer History Museum, catalog number 102762813. <https://archive.computerhistory.org/resources/access/text/2017/01/102762813-05-01-acc.pdf> (accessed 2026-11-20)
3. Ashton-Tate. "Corporate Fact Sheet". Computer History Museum, catalog number 102770527. <https://archive.computerhistory.org/resources/access/text/2017/02/102770527-05-01-acc.pdf> (accessed 2026-11-20)
4. Harbour project home page (xBase compiler; compatibility with Clipper). Harbour project. <https://harbour.github.io/> (accessed 2026-11-20)
5. Harbour Reference Guide: Clipper 5.3 (`?` and `??`; `.prg` program files). Harbour project. <https://harbour.github.io/doc/clc53.html> (accessed 2026-11-20)
6. DOSBox, an x86 emulator with DOS. DOSBox project. <https://www.dosbox.com/> (archived copy of 2026-11-16: <https://web.archive.org/web/20261116214648/https://www.dosbox.com/>) (accessed 2026-11-20)
7. Release v3.2.0 (2026-07-07). Harbour project, GitHub. <https://github.com/harbour/core/releases/tag/v3.2.0> (accessed 2026-12-03)
8. Harbour Reference Guide, Harbour core (compiler options). Harbour project. <https://harbour.github.io/doc/harbour.html> (accessed 2026-12-03)
9. LICENSE.txt. Harbour project, GitHub. <https://github.com/harbour/core/blob/master/LICENSE.txt> (accessed 2026-12-03)
10. The dBASE KnowledgeBase (home page and Documentation page). `dbase.com`. <https://www.dbase.com/Knowledgebase/> (accessed 2026-12-03)
