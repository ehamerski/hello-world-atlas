# F#

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** functional, with object-oriented and imperative features
(multi-paradigm). Don Syme, the designer, coined the term "functional-first"
for the way F# is used in practice: "functional prototyping followed by
elements of object programming (for software engineering and interop) and
imperative programming (for performance)" [1]. Microsoft describes F# as a
language with first-class functions, pattern matching, and "full support for
objects" [2].

See also: [paradigms](../../docs/paradigms.md#functional)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | .NET 10 SDK (`dotnet`), F# 10 | ✅ |
| web | [web/](web/) | ASP.NET Core minimal API, .NET 10 SDK, F# 10 | ✅ |

## History
Don Syme designed F# at Microsoft Research in Cambridge, United Kingdom [1].
Syme describes the genesis of F# in 2002, and the first release, version
0.1, was made on 2002-06-04 as an addition to the ILX project [1]. The
website of that release described F# as "an implementation of the core of the Caml
programming language for the .NET Framework, along with cross-language
extensions" [1]. F# was one of several responses by advocates of
strongly-typed functional programming to the "object-oriented tidal wave" of
the mid-1990s [1].

A pre-release of F# 1.0 was declared on 2005-01-05 [1]. Microsoft took F#
into a product in the years 2007 to 2010. On 2010-04-12, the first officially
supported version, Visual F# 2.0, was released as part of Visual Studio
2010 [1]. F# 3.0, with type providers, was released on 2012-09-12 [1]. In
2014, Syme, Tomas Petricek, and Phil Trelford decided to start the F#
Software Foundation [1]. Syme describes F# today as an open-source,
cross-platform language [1].

F# runs on .NET and compiles to the intermediate language of the .NET
runtime [3]. The Common Language Infrastructure that .NET implements is
standardized as ECMA-335, which is also ISO/IEC 23271 [4]. The F# language
specification is published by the F# Software Foundation. Its latest
numbered version is 4.1, and newer features are documented through RFCs [5].
F# 10, the version used here, ships with .NET 10 and Visual Studio 2026 [6].
.NET 10 is the current long-term support (LTS) release; .NET 11, released on
2026-11-10 with F# 11, is a standard-term support (STS) release [9][10].

## Milestones
| Year | Milestone | Source |
|---|---|---|
| 2002 | First release, version 0.1 (2002-06-04) | [1] |
| 2005 | Pre-release of F# 1.0 declared (2005-01-05) | [1] |
| 2010 | Visual F# 2.0, the first officially supported version, with Visual Studio 2010 (2010-04-12) | [1] |
| 2012 | F# 3.0 with type providers (2012-09-12) | [1] |
| 2014 | The F# Software Foundation is started | [1] |
| 2026 | F# 10 with .NET SDK 10.0.404, used by `cli/` | [6][9] |
| 2026 | F# 11 with .NET 11 (2026-11-10) | [9][10] |

## Market usage today
- Stack Overflow Developer Survey 2026: 1.2% of all respondents (172 of
  14,099) are listed as using F# in the programming, scripting, and markup
  languages question [7].
- TIOBE Index, November 2026: F# is not in the top 50. It appears in the
  list "The Next 50 Programming Languages", positions 51 to 100 [8].

## Importance then and now
F# brought strongly-typed functional programming to the .NET platform, which
Syme describes as a response to the dominance of object-oriented languages
in the mid-1990s [1]. Microsoft documents it today as a language for
"succinct, robust and performant code" [2]. The market figures above show a
language used by a small share of developers [7][8].

## Comparing the categories
`cli` has one source file, `hello.fs`, and one project file, `hello.fsproj`.
The .NET SDK compiles them to `build/hello.dll`, and `dotnet build/hello.dll`
runs it. `web` has the same shape (`Program.fs`, `hello-web.fsproj`) but uses
the Web SDK, which adds ASP.NET Core, so the program starts a web server and
answers `GET /` with a line of HTML. The other .NET languages in this
repository are [C#](../csharp/README.md) and
[Visual Basic](../visual-basic/README.md).

## Why there is no desktop version
There is no desktop version because this repository covers F# with the `cli`
and `web` categories only. The scope is a choice of this repository, not a
limit of the language: F# runs on .NET [3], and the [C#](../csharp/README.md)
folders show what the same platform offers.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The F# facts come from the F# language reference [11] on
Microsoft Learn, which is live and unversioned, and from Don Syme's account
of the language's early history [14]. The F# language specification [16] was
not read as text; its index page was. The [comparison page](../../docs/expressiveness.md)
puts this language next to the others.

**Good for:** web, cloud, data science and apps. The project says: "F# is a JavaScript and .NET language for web, cloud, data-science, apps and more." [19] Guide: [Web back end](../../docs/which-language.md#web-back-end), [Data and statistics](../../docs/which-language.md#data-and-statistics).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | Don Syme, "Microsoft, United Kingdom" [14]; see History [1]. "The first release (v0.1, soon replaced by 0.5) was made near-silently on June 4 2002 as an addition to the ILX project" [14]. Current version: F# 11 is the newest documented, "Welcome to F# 11!" [10]; the page gives no stable-release date. License: "The MIT License (MIT)" [15]. Standard: none stated; the specification "consists of a spec document and a collection of RFCs" [16]. |
| 2 | Level of abstraction | In the project's words: "F# is a universal programming language for writing succinct, robust and performant code." [12] "You can use the keyword mutable to specify a variable that can be changed." [11] Whole-collection work is in library modules: "The Array module supports operations on one-dimensional arrays." [11] The pages read do not say whether the language separates expressions from statements. No equational laws are stated; the reference says "F# is not a pure functional language, yet it fully supports functional programming." [11] |
| 3 | Paradigms, execution, typing | "F# supports functional, object-oriented, and imperative programming models." [11] Execution: the pages read name common intermediate language ("Type abbreviations are not preserved in common intermediate language (CIL) code." [11]) but do not say how it is run. "F# is a statically typed language, which means that the compiler deduces an exact type for each construct during compilation." [11] Strength: "Omitting explicit type information does not mean that F# is a dynamically typed language or that values in F# are weakly typed." [11] The pages read do not classify inference as local or global. |
| 5 | Where it is used and why | "F# is a JavaScript and .NET language for web, cloud, data-science, apps and more." [19] See also Importance then and now. |
| 7 | Ecosystem | "For .NET (including .NET Core), the Microsoft-supported mechanism for sharing code is NuGet" [18]. Standard library: "This site contains the documentation for the FSharp.Core library used in all F# code." [17] Governance: "The language community centers around the F# Software Foundation (FSSF, a US non-profit, page 46)" [14]. |
| 8 | Teaching value | Our reading: a computation expression stands where other languages use a macro system or a keyword (E7b). |
| 9 | Hello World | [cli](cli/) and [web](web/) implementations (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | "Discriminated unions provide support for values that can be one of a number of named cases, possibly each with different values and types." [11] |
| E2 Extension | Not stated by official sources in the pages read. |
| E3 Domain modeling | Not stated by official sources in the pages read. |
| E4 Information hiding | Units are the namespace, the module and the file [11]. A signature file keeps a representation out of the interface: "You use the information in a signature file to specify what parts of the code in the corresponding implementation file can be accessed from code outside the implementation file, and what parts are internal to the implementation file." [11] "In F#, the access control specifiers public, internal, and private can be applied to modules, types, methods, value definitions, functions, properties, and explicit fields." [11] |
| E5 Notation | "You can overload all the standard operators, but you can also create new operators out of sequences of certain characters." [11] The pipeline operator combines array functions [11]; no whole-array arithmetic operators were found. |
| E6 Concurrency | "In F#, asynchronous programming is centered around two core concepts: async computations and tasks." [13] The tutorial separates the two ideas: "it's important to consider the concepts of asynchrony and multi-threading separately." [13] Named state and concurrency combine; the reference warns: "In a multithreaded environment, shared mutable variables that can be changed by many different threads are difficult to manage." [11] |
| E7a Growing: vocabulary | User-defined operators on user types: yes [11]. Generics: yes, "Generic functions and types enable you to write code that works with a variety of types without repeating the code for each type." [11] Value types: yes, "Structures are value types" [11], and a record can be made a struct with `[<Struct>]` [11]. |
| E7b Growing: rules of meaning | No macro system is stated in the pages read. Mechanisms the reference names: computation expressions, which "enable you to customize the operation of many F# constructs, such as loops and bindings" [11]; code quotations, "This feature lets you generate an abstract syntax tree that represents F# code." [11]; type providers [11]; active patterns [11]. |
| E8 Price and escape hatches | What safety costs: not stated by official sources. Speed: "It does this without compromising on speed and compatibility" [12]. Escape hatches: byrefs and low-level types, "They have restrictions on usage so that you cannot compile a program that is invalid at run time." [11], and native interoperability in the core library [17]. |

**Scale of evidence:** reference-text cells come from the live F# language
reference [11] and the pages [12] to [19], read 2026-11-30; the
specification PDFs were not read. Nine of the 25 concept cells are "not stated by
official sources".

**Insights**

1. "Upcasting is applied automatically when you pass arguments to methods on
   an object type." [11] "You can overload methods of a type but not
   functions." [11] Our reading: object-style code (methods) gets automatic
   upcasts and overloads, and let-bound functions do not, so the same idea
   feels different in the two styles.
2. "Every computation expression is backed by a builder type." [11] Our
   reading: sequences, async and tasks share one syntax mechanism, which
   stands where a macro system would be in some other languages.
3. "F# puts primacy over immutable values rather than variables that can be
   assigned new values during the execution of a program." [11] Mutable state
   is still part of the language ([11], `mutable`).

**Use it when / avoid it when:** use it for "writing succinct, robust and
performant code" [12]. The project states no avoid-when sentence; the closest
sourced limit is "F# is not a pure functional language, yet it fully
supports functional programming." [11]

## Sources

1. The Early History of F#. Don Syme, Proceedings of the ACM on Programming Languages 4 (HOPL), 2020, DOI 10.1145/3386325. Author's PDF. <https://fsharp.org/history/hopl-final/hopl-fsharp.pdf> (accessed 2026-11-11)
2. What is F#. Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/what-is-fsharp> (accessed 2026-11-11)
3. `dotnet build` command. .NET CLI. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/tools/dotnet-build> (accessed 2026-11-11)
4. Standard ECMA-335, Common Language Infrastructure (CLI). Ecma International. <https://ecma-international.org/publications-and-standards/standards/ecma-335/> (accessed 2026-11-11)
5. F# language specification. F# Software Foundation. <https://fsharp.org/specs/language-spec/> (accessed 2026-11-11)
6. "What's new in F# 10". Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/whats-new/fsharp-10> (accessed 2026-11-11)
7. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
8. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-11)
9. Microsoft .NET release index (release metadata: channel, latest SDK, release type). Microsoft. <https://builds.dotnet.microsoft.com/dotnet/release-metadata/releases-index.json> (accessed 2026-11-20)
10. "What's new in F# 11". Microsoft Learn. <https://learn.microsoft.com/dotnet/fsharp/whats-new/fsharp-11> (accessed 2026-11-20)
11. F# language reference (pages: Records, Functions, Values, Type Inference, Casting and Conversions, Operator Overloading, Structures, Arrays, Access Control, Computation Expressions and others). Microsoft Learn. <https://learn.microsoft.com/en-us/dotnet/fsharp/language-reference/> (accessed 2026-11-30)
12. What is F#. Microsoft Learn. <https://learn.microsoft.com/en-us/dotnet/fsharp/what-is-fsharp> (accessed 2026-11-30)
13. Async and Task Programming - F#. Microsoft Learn. <https://learn.microsoft.com/en-us/dotnet/fsharp/tutorials/async> (accessed 2026-11-30)
14. The Early History of F#. Don Syme, Proceedings of the ACM on Programming Languages 4 (HOPL), 2020. Author's PDF. <https://fsharp.org/history/hopl-final/hopl-fsharp.pdf> (accessed 2026-11-30)
15. License.txt of the F# compiler repository. <https://raw.githubusercontent.com/dotnet/fsharp/main/License.txt> (accessed 2026-11-30)
16. The F# Language Specification (index page; the PDFs were not read). F# Software Foundation. <https://fsharp.org/specs/language-spec/> (accessed 2026-11-30)
17. F# Core Library Documentation. <https://fsharp.github.io/fsharp-core-docs/> (accessed 2026-11-30)
18. What is NuGet and what does it do? Microsoft Learn. <https://learn.microsoft.com/en-us/nuget/what-is-nuget> (accessed 2026-11-30)
19. F# home page. fsharp.org. <https://fsharp.org/> (accessed 2026-11-30)
