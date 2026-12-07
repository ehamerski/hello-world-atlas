# COBOL

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative (procedural). A COBOL program is a sequence of
statements organized in divisions, sections and paragraphs. The 2002
standard added object orientation [5], but the Hello World here uses the
procedural COBOL-85. The name stands for "Common business-oriented
language" [3]: it was designed for "business data processing
applications" [1], with statements
that read like English sentences (`DISPLAY "Hello, World!".`).

See also: [paradigms](../../docs/paradigms.md#imperative) (how this paradigm
compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | GnuCOBOL | ✅ |
| desktop | – | not implemented, see [Why there is no desktop or web version](#why-there-is-no-desktop-or-web-version) | – |
| web | – | not implemented, same section | – |

## History
COBOL was created by a committee, not by a company or a single author. The
history appendix of the ANSI COBOL standard says: "On May 28 and 29, 1959,
a meeting was held in the Pentagon for the purpose of considering both the
desirability and the feasibility of establishing a common language for the
programming of electronic computers for business-type applications" [2].
The participants agreed "that it should be problem-oriented and
machine-independent, and that it should use simple English or
pseudo-English and avoid symbolism as far as possible" [1]. "The
Conference on DAta SYstems Languages (CODASYL) developed out of this
meeting" [1].

The language was described in "a report published in April of 1960 by the
Government Printing Office" which "has since become known as COBOL-60"
[2]. The standard lists the earlier languages it built on, starting with
"FLOW-MATIC (trademark of Sperry Rand Corporation), Programming for the
UNIVAC® I and II" [2]. IBM describes COBOL as "Partly derived from
FLOW-MATIC, a language created by computer science pioneer Dr. Grace
Hopper" [3].

COBOL then became a national standard. The first was approved "on August
23, 1968, as a USA Standard" (X3.23-1968) [2], revised in 1974 [2] and in
1985, when "This standard has been adopted as ISO International Standard
1989-1985" [1]. The ISO standard has been revised since: ISO/IEC 1989:2002
(with objects and classes) [5], ISO/IEC 1989:2014 [6] and the current
ISO/IEC 1989:2023 [7].

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 1959-05-28/29 | Pentagon meeting on a common business language; CODASYL is formed | [1][2] |
| 1960-04 | COBOL-60 report published by the US Government Printing Office | [2] |
| 1961 / 1963 | COBOL-61 and COBOL-61 Extended | [2] |
| 1968-08-23 | First standard, USA Standard X3.23-1968 | [2] |
| 1974-05-10 | ANSI X3.23-1974 | [2] |
| 1985-09-10 | ANSI X3.23-1985 (COBOL-85), adopted as ISO 1989:1985; the standard used in [cli](cli/) | [1] |
| 2002-12-01 | ISO/IEC 1989:2002: objects and classes | [5] |
| 2014 | ISO/IEC 1989:2014 (identical to ANSI INCITS 1989-2014) | [6] |
| 2023-01 | ISO/IEC 1989:2023, the current edition | [7] |
| 2023-07-28 | GnuCOBOL 3.2, the compiler used here | [8] |

## Market usage today
Every number below has its date and source. They change every year.

- **TIOBE Index, October 2026:** COBOL is #16 with a rating of 0.89%. It
  was #23 in October 2025 [9].
- **Stack Overflow Developer Survey 2026:** 1.1% of all respondents to the
  programming languages question used COBOL (150 of 14,099) [10].
- **IBM's figures** (a vendor's claims, not an independent survey): IBM
  writes that COBOL "serves as the foundation for more than 40% of all
  online banking systems", "supports 80% of in-person credit card
  transactions, handles 95% of all ATM transactions, and powers systems
  that generate more than USD 3 billion of commerce each day" [3].

The two kinds of numbers measure different things. Surveys count
developers or web searches, and few developers write COBOL. IBM's figures
count the business transactions that run on existing COBOL systems.

## Importance then and now
- **Then (1960s-1980s):** COBOL was one language for business programs on
  computers from different makers ("machine-independent" [1]), backed by
  the US government (the 1959 meeting was held in the Pentagon [2]) and
  standardized by ANSI from 1968 [2].
- **Now:** COBOL keeps running core banking and payment systems according
  to IBM [3], and it is still being standardized (ISO/IEC 1989:2023 [7]).
  Developer surveys show few people writing it [10].
- **In teaching:** COBOL shows the punched-card era in the source itself:
  fixed columns, a comment marker in column 7, and English words for
  everything (compare [C](../c/cli/hello.c), where the program is
  symbols and braces). Its compiler also shows a common technique:
  GnuCOBOL translates COBOL into C and lets a C compiler do the rest [4].

## Comparing the categories
COBOL has one category here, cli, so the useful comparison is with the
other two older languages in this repository that compile to a native
executable:

| | [COBOL cli](cli/) | [Fortran cli](../fortran/cli/) | [Ada cli](../ada/cli/) |
|---|---|---|---|
| First version | COBOL-60 (1960) | FORTRAN (1957) | Ada 83 (1983) |
| Designed for | business data processing | scientific computing | large, safety-critical systems |
| Statement that prints | `DISPLAY "Hello, World!".` | `print '(a)', "Hello, World!"` | `Ada.Text_IO.Put_Line ("Hello, World!");` |
| Source layout | fixed columns (COBOL-85) | free form (Fortran 2008) | free form |
| Compiler | GnuCOBOL: COBOL → C → machine code | GFortran (GCC) | GNAT (GCC) via Alire |

## Why there is no desktop or web version
This repository has no desktop or web version of COBOL. A category stays
only if a maintained, mainstream, and reasonably simple toolchain exists
for it on all target platforms. GnuCOBOL has none:

- **No GUI in the product.** The GnuCOBOL FAQ answers "Does GnuCOBOL
  support a GUI?" with: "Yes, but not out of the box. There is not
  currently (March 2018) anything that ships with the product. Third party
  extensions for Tcl/Tk and linkage to GTK+ and other frameworks do allow
  for graphical user interfaces" [4]. A COBOL desktop program would mostly
  be calls into a C toolkit through third-party glue.
- **COBOL's own screens are text screens.** The language's SCREEN SECTION
  is for "text-based screens, as is a typical function on mainframe and
  midframe computers" [11], drawn in the terminal ("ncurses can be used
  to implement SCREEN SECTION" [4]). That is still a terminal program, not
  a desktop window.
- **No web framework.** The FAQ says GnuCOBOL "is more than capable of
  supporting advanced Common Gateway Interface programming" [4]. A CGI
  program does not serve HTTP itself: a separate web server must be
  installed and configured to start it for each request. GnuCOBOL ships
  no web server or web framework of its own.

So the COBOL Hello World stays a cli program. That also matches how IBM
describes COBOL's typical work today: "batch processing jobs, like
processing financial transactions, managing databases and generating
reports" [3].

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The COBOL facts come from the GnuCOBOL Programmer's Guide
[11], the GnuCOBOL home page [8], FAQ [4] and manual [12], the catalog entry
of the ISO standard [7] and the IBM page on COBOL [3]. The ISO standard text is
paywalled and was not read, so "defined by the language" below means "as the
GnuCOBOL guide documents it". The guide's list of compiler changes stops at
GnuCOBOL 3.1, while this repository uses 3.2, so features added in 3.2 may be
missing. "Not stated" means "not found in the pages read".
The [comparison page](../../docs/expressiveness.md) puts this language next
to the others.

**Good for:** business data processing, in the project's words: "it was designed to solve business problems" [11] Guide: [Legacy and business systems](../../docs/which-language.md#legacy-and-business-systems).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "COBOL was developed by a consortium of government and business organizations called the Conference on Data Systems Languages (CODASYL), which formed in 1959." [3] "COBOL, first introduced to the programming public in 1959, was the very first programming language to become standardized (in 1960)." [11] The catalog lists ISO/IEC 1989:2023 as the current standard [7]: "This document specifies the syntax and semantics of COBOL." [7] The compiler used here: "GnuCOBOL 3.2 - Latest release Released 28 July 2023" [8]. License of the language: not stated by official sources. |
| 2 | Level of abstraction | "Its purpose is to promote a high degree of machine independence to permit the use of COBOL on a variety of data processing systems." [7] State lives in data items: "The Simple MOVE statement moves a specific value to one or more receiving data items." [11] Whole-collection work: "Finally, COBOL has the ability to perform in-place sorts of the data that is found in a table." [11] The guide states no algebraic laws. |
| 3 | Paradigms, execution, typing | "COBOL's imperative, procedural and (in its newer iterations) object-oriented configuration serves as the foundation for more than 40% of all online banking systems." [3] Programs are translated to C and then compiled: "The GnuCOBOL compiler generates C code from your COBOL programs; that C code is then automatically compiled and linked using your system's C compiler (typically, but not limited to, gcc )." [11] Data items are declared: "The picture clause defines the class (numeric, alphabetic or alphanumeric), size and format of the data that may be contained by the data item being defined." [11] Static or dynamic checking, strong or weak typing, and type inference: not stated by official sources. |
| 5 | Where it is used and why | "One of COBOL's biggest strengths is its strong support for large-precision fixed-point decimal calculations, a feature not necessarily native to many traditional programming languages." [3] "Although COBOL is considered a legacy system, many government and private sector organizations continue to use it to run financial, administrative and business applications." [3] Adoption figures: see Market usage today. |
| 7 | Ecosystem | Package manager: not stated by official sources. Documentation: "This is a programming aid and technical reference for the GnuCOBOL COBOL compiler." [4] "OpenCOBOL became GNU Cobol on September 27th, 2013, officially dubbed a GNU package." [4] "GnuCOBOL fully supports much of the ANSI 85 standard for COBOL (the only major exclusion is the Communications Module)" [11] |
| 8 | Teaching value | Our reading: a student sees that data is described by hierarchy and picture rather than by type names [11], that arithmetic failure is something the program must opt in to trap [11], and that COPY edits source text as it copies it [11], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of places edited. Searched the guide's chapters on data, procedures and subprograms, the FAQ and the manual [11] [4] [12]. |
| E2 Extension | Not stated by official sources whether a forgotten case is found before run time. Searched the same pages. |
| E3 Domain modeling | "COBOL introduced the concept of structured data." [11] "GnuCOBOL data items, like those of other COBOL implementations, are described in a hierarchical manner." [11] Tagged variants, subtyping and generics were searched for and not found. |
| E4 Information hiding | "Simply stated, a Subprogram is a program that is invoked by another program; the subprogram performs whatever its designed operations are and - when complete - typically returns control back to the program that invoked it." [11] Sharing data is opt-in: "Another way in which a data item may be shared between a calling program ( A ) and a called program ( B ) is by defining the data item in the calling program and attaching the GLOBAL (see GLOBAL ) clause to it so that it may be used within the called program." [11] Visibility levels such as private or public: not stated by official sources. |
| E5 Notation | "Using programs that, for the most part, are much more self-documenting than would be the case with any other programming language." [11] "When corresponding matches are established, the effect of a MOVE CORRESPONDING on those matches will be as if a series of individual MOVE s were done - one for each match." [11] User-defined operators and whole-table arithmetic: not stated by official sources. |
| E6 Concurrency | Not stated as a language model of tasks or threads. Concurrent access is handled for files: "Multiple program concurrent access is dealt with in two ways - file sharing and record locking." [11] "Not all GnuCOBOL implementations support file sharing and record-locking options." [11] Whether named state together with concurrency is risky: not stated by official sources. |
| E7a Growing: vocabulary | User-defined operators: not stated by official sources. Generics: not stated. Value types: not stated. User words that look like built-in ones: partly: "User-written functions (see Subprogram Types) never require the FUNCTION keyword when they are executed" [11]. |
| E7b Growing: rules of meaning | Text substitution: "The REPLACE statement provides a mechanism for changing all or part of one or more GnuCOBOL statements." [11] The COPY statement "can edit the imported source code as it is being copied." [11] No mechanism that extends the grammar itself is stated. |
| E8 Price and escape hatches | "Field size overflow conditions occur silently, usually without any runtime messages being generated, even though such events rarely lend themselves to generating correct results." [11] Escape hatch: "The upcoming sections deal the issues pertaining to calling C language programs from GnuCOBOL programs, and vice versa." [11] On speed, the guide claims: "Effortlessly providing arithmetic accuracy to 31 digits, with performance approaching that of well-written assembly-language programs." [11] |

**Scale of evidence:** every cell comes from the GnuCOBOL guide and the project
pages listed above, read again 2026-12-02 (the Sources list gives the first
access dates of most pages). Nineteen of the 25 concept cells are "not
stated by official sources".

**Insights**

1. "The principle of structured data in COBOL is based on the idea of being able to group related and contiguously-allocated data items together into a single aggregate data item, called a Group Item." [11]
   Our reading: data is described as a hierarchy with pictures, and the
   record comes before any type name.
2. "Field size overflow conditions occur silently, usually without any runtime messages being generated, even though such events rarely lend themselves to generating correct results." [11]
   Our reading: the program must ask to be told, with an ON SIZE ERROR clause,
   when an arithmetic result does not fit.
3. "The REPLACE statement provides a mechanism for changing all or part of one or more GnuCOBOL statements." [11]
   Our reading: reuse is done by editing source text, through COPY and
   REPLACE, rather than by types or objects.

**Use it when / avoid it when:** use it for business data processing: "it was
designed to solve business problems" [11] The project states no non-goal; the
closest limit is: "Some functionality of the language, dealing with the sharing
of files between concurrently executing GnuCOBOL programs and record locking on
certain types of files, is sacrificed" on Windows builds [11]

## Sources

1. FIPS PUB 21-2, COBOL (ANSI X3.23-1985, ISO 1989-1985), Appendix "Development of COBOL". National Institute of Standards and Technology, 1986. <https://nvlpubs.nist.gov/nistpubs/Legacy/FIPS/fipspub21-2.pdf> (accessed 2026-11-01)
2. FIPS PUB 21-1, COBOL (ANSI X3.23-1974), Appendix "History of COBOL". National Institute of Standards and Technology. <https://nvlpubs.nist.gov/nistpubs/Legacy/FIPS/fipspub21-1.pdf> (accessed 2026-11-01)
3. What is COBOL? IBM Think (updated 2026-02-25). <https://www.ibm.com/think/topics/cobol> (accessed 2026-11-01)
4. GnuCOBOL FAQ. GnuCOBOL project. <https://gnucobol.sourceforge.io/faq/index.html> (accessed 2026-11-01)
5. ISO/IEC 1989:2002 Information technology — Programming languages — COBOL, sample pages (first edition 2002-12-01; contents "9.3 Objects", "9.3.1 Objects and classes"). ISO, via iTeh Standards. <https://cdn.standards.iteh.ai/samples/28805/3eea529d195e4bc0a570738daa1e8b5d/ISO-IEC-1989-2002.pdf> (accessed 2026-11-01)
6. Enterprise COBOL for z/OS 6.4: Industry specifications. IBM. <https://www.ibm.com/docs/en/cobol-zos/6.4.0?topic=appendixes-industry-specifications> (accessed 2026-11-01)
7. ISO/IEC 1989:2023 Programming language COBOL (catalog entry). AFNOR. <https://www.boutique.afnor.org/en-gb/standard/iso-iec-19892023/information-technology-programming-languages-their-environments-and-system-/xs140772/341896> (accessed 2026-11-01)
8. GnuCOBOL (home page, releases). GnuCOBOL project. <https://gnucobol.sourceforge.io/> (accessed 2026-11-01)
9. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-01)
10. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-01)
11. GnuCOBOL Programmer's Guide (SCREEN SECTION). Gary L. Cutler. <https://gnucobol.sourceforge.io/HTML/gnucobpg.html> (accessed 2026-11-01)
12. GnuCOBOL Manual. GnuCOBOL project. <https://gnucobol.sourceforge.io/doc/gnucobol.html> (accessed 2026-12-02)
