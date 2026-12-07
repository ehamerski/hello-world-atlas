# Visual Basic (VB.NET)

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** object-oriented and imperative (VB.NET runs on the .NET runtime) [1].

> This folder covers VB.NET on the .NET 10 SDK (`cli`, `desktop` and `web`). The Visual
> Basic 6.0 IDE is no longer supported and the VB6 runtime is supported only on
> Windows [3], so VB6 appears in the history below and is not built here.

See also: [paradigms](../../docs/paradigms.md#object-oriented)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | .NET 10 SDK (`dotnet`), VB.NET | ✅ |
| desktop | [desktop/](desktop/) | .NET 10 SDK, Avalonia 12 in VB.NET | ✅ |
| web | [web/](web/) | .NET 10 SDK, ASP.NET Core minimal API in VB.NET | ✅ |

## History

Visual Basic is a Microsoft language and development environment. Bill Gates
demonstrated Visual Basic 1.0 at Windows World in Atlanta on 20 May 1991 [4].
Its last classic version, Visual Basic 6.0 (VB6), ran on Windows. Support for
the Visual Basic 6.0 IDE ended on 2008-04-08; the VB6 runtime is still
supported on supported Windows versions [3].

Visual Studio .NET 2002 brought the first release of Visual Basic .NET [2].
VB.NET runs on .NET, and this folder implements VB.NET, not VB6.

Today the current version is Visual Basic 17.13, with Visual Studio 2026 [2].
In 2020 the .NET team wrote: "Going forward, we do not plan to evolve Visual
Basic as a language" [6]. Microsoft's language strategy says that Visual Basic
"will generally adopt a consumption-only approach and avoid new syntax" and
"won't be extended to new workloads" [5].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 1991 | Bill Gates demonstrates Visual Basic 1.0 at Windows World (20 May) | [4] |
| 2002 | Visual Studio .NET 2002: the first release of Visual Basic .NET | [2] |
| 2008 | Support for the Visual Basic 6.0 IDE ends (8 April) | [3] |
| 2020 | The .NET team states that it does not plan to evolve Visual Basic as a language | [6] |
| 2026 | Visual Basic 17.13, the current version, with Visual Studio 2026 | [2] |

## Market usage today

Every number below has its date and source. They change every year.

- **TIOBE Index, November 2026:** "Visual Basic" is #9 with a rating of
  1.88% (−1.43% from a year earlier); it was #7 in November 2025 [10].
  TIOBE counts Visual Basic .NET under the name "Visual Basic" and lists
  "Classic Visual Basic" separately, at #22 with 0.69% [10].
- **Stack Overflow Developer Survey 2026:** 4.0% of all respondents (557 of
  14,099) used "Visual Basic (.Net)", and 3.9% (552) used VBA [11].

The two numbers measure different things: TIOBE counts search-engine
results, and the Stack Overflow survey counts the developers who answered
it. The .NET ecosystem that VB.NET belongs to is described in the
[C# overview](../csharp/README.md).

## Importance then and now

VB.NET is object-oriented: a class can inherit from another class with the
`Inherits` statement [7]. The .NET SDK that builds the programs here runs on
macOS, Linux and Windows [8].

## Comparing the categories

`cli` is a console program that uses `Console.WriteLine`. `desktop` opens an Avalonia window
(`hello-desktop-vb.vbproj`). `web` is an ASP.NET Core
minimal API that answers `GET /` with the text. The three share the .NET SDK but differ in
their project files: `vbcli.vbproj` uses `Microsoft.NET.Sdk`, and `vbweb.vbproj` uses
`Microsoft.NET.Sdk.Web`.

## Why the desktop version uses Avalonia

WinForms, the GUI library for VB.NET desktop programs, is documented as a Windows
library [9], so it cannot run on the macOS development machine. `desktop` uses
Avalonia instead, the toolkit also used by [C# desktop](../csharp/desktop/README.md). Avalonia's
documentation says to write the UI "in C# or F# with XAML" [12] and does not name Visual
Basic, so this folder works but is not an officially documented Avalonia language.
Microsoft's strategy says it is "unlikely that support for new workloads, such as web
front ends or cross-platform UI frameworks, will be added" for Visual Basic [5].
VB6's forms are not built here (the VB6 IDE is no longer supported, and the VB6 runtime
is supported only on Windows [3]).

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The sources are the Visual Basic documentation on Microsoft
Learn: the landing page [1], the language strategy [5], the "What's new"
list [2] and the reference and programming-guide pages for the statements and
features named in the cells (for example [7], [13], [14], [18], [19] and
[23]). Pages read 2026-12-04. This folder builds VB.NET, so the cells describe
VB.NET, not Visual Basic 6.0. Microsoft hosts the Visual Basic Language
Specification, but only its landing page was read [22]; "not stated" means
"not found in the pages read". No lab: answered only from official text. The
[comparison page](../../docs/expressiveness.md) puts this language next to the
others.

**Good for:** building type-safe .NET apps, in the vendor's words: "Using Visual Basic makes it fast and easy to create type-safe .NET apps." [1] Guide: [Mobile and desktop apps](../../docs/which-language.md#mobile-and-desktop-apps), [Legacy and business systems](../../docs/which-language.md#legacy-and-business-systems).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "Visual Basic is an object-oriented programming language developed by Microsoft." [1] The .NET language: "The first release of Visual Basic .NET" is listed under Visual Studio .NET 2002 [2]. Version: "Visual Basic 17.13 / Visual Studio 2026" [2]. License: not stated by official sources. Standard: not stated by official sources as a standards-body standard; Microsoft says "The Visual Basic Language Specification is the authoritative source for answers to all questions about Visual Basic grammar and syntax." [22] The specification site holds version 11: "This site contains the Visual Basic 11 specification." [22] |
| 2 | Level of abstraction | "Using Visual Basic makes it fast and easy to create type-safe .NET apps." [1] "Visual Basic will remain a straightforward and approachable language with a stable design." [5] Variables are storage: "Declares and allocates storage space for one or more variables." [29] The unit of work can be a whole collection: "LINQ enables you to query data from a SQL Server database, XML, in-memory arrays and collections, ADO.NET datasets, or any other remote or local data source that supports LINQ." [17] "You can work with the array as a unit, and the ability to iterate its elements frees you from needing to know exactly how many elements it contains at design time." [28] Expressions and statements are separate: "The body of a single-line function must be an expression that returns a value, not a statement." [23] Algebraic laws: not stated by official sources. |
| 3 | Paradigms, execution, typing | "Visual Basic is an object-oriented programming language developed by Microsoft." [1] Execution: "Early bound objects allow the compiler to allocate memory and perform other optimizations before an application executes." [15] The runtime is named, not described as a virtual machine or JIT: "The common language runtime can assign storage based on the current characteristics of the platform on which your application is executing." [21] Typing is checked at compile time: "Generic types enforce compile-time type checking." [13] and a switch changes how strict it is: "Restricts implicit data type conversions to only widening conversions, disallows late binding, and disallows implicit typing that results in an Object type." [18] The Visual Studio default for new projects is the loose setting: "The initial default setting in VB Defaults is Off." [18] Late binding is checked at run time: "Early binding reduces the number and severity of run-time errors because it allows the compiler to report errors when a program is compiled." [15] Inference: "If an initializer is specified and a data type is not specified in an As clause, type inference is used to infer the data type from the initializer." [29] Strength in the Cardelli and Wegner sense: not stated by official sources. |
| 5 | Where it is used and why | "Using Visual Basic makes it fast and easy to create type-safe .NET apps." [1] "We will continue to invest in the experience in Visual Studio and interop with C#, especially in core Visual Basic scenarios such as Windows Forms and libraries." [5] Adoption figures: not stated by the Microsoft pages read; see Market usage today above. |
| 7 | Ecosystem | Package manager: not stated by official sources. Libraries: "The core libraries of .NET will support Visual Basic, and many of the improvements to the .NET Runtime and libraries will automatically benefit Visual Basic." [5] "The System.Collections.Generic namespace provides dictionaries, lists, queues, and stacks." [13] Community: the landing page lists "Visual Basic on Q&A" [1]. Governance: "Issues on the specification should be created in the dotnet/vblang repository." [22] |
| 8 | Teaching value | Our reading: a student sees that one compiler switch moves the language between a checked mode and a loose mode [18], that a structure is a value type and a class a reference type [24], and that threads come from a library while the language adds a lock statement [30], none of which a one-line Hello World shows. |
| 9 | Hello World | [cli](cli/), [desktop](desktop/) and [web](web/) implementations (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources. |
| E2 Extension | Not stated by official sources as a question of adding a case and a function. For classes, the pages state how a derived class changes old behavior without editing the base class: "If an inherited property or method has to behave differently in the derived class it can be overridden." [7] Adding a new function over old classes: not stated by official sources. |
| E3 Domain modeling | What the checker guarantees: "Type Safety. Generic types enforce compile-time type checking." [13] Abstract types: "MustInherit modifier - Specifies that the class is intended for use as a base class only." [7] Tagged variants: not stated by official sources. A structure is "a composite value type that you can customize" [24]. |
| E4 Information hiding | "Class and module member variables (outside any procedure) default to private access, and structure member variables default to public access." [29] "Module members default to Public access, except variables and constants, which default to Private access." [20] A derived class cannot expose more than its base: "To prevent exposing restricted items in a base class, the access type of a derived class must be equal to or more restrictive than its base class." [7] |
| E5 Notation | "Visual Basic's natural language syntax enables programmers and non-programmers to read code and engage in meaningful discussions." [5] "Query expression syntax resembles the syntax of SQL; therefore, you may find much of the syntax familiar." [17] Operators on user types are called like built-in ones: "You invoke an operator procedure implicitly by using the operator symbol in an expression." [14] Whole-array arithmetic operators: not stated by official sources. |
| E6 Concurrency | Threads are a library, and the language has a lock statement: "The most common use of SyncLock is to protect data from being updated by more than one thread simultaneously." [30] "The Task Parallel Library and PLINQ provide APIs for task and data parallelism in multi-threaded programs." [27] Asynchronous work without extra threads: "Cooking breakfast is a good example of asynchronous work that isn't parallel." [16] "The Await keyword provides a nonblocking way to start a task, then continue execution when the task completes." [16] The two meet in one rule: "You can't use the Await operator in a SyncLock block." [30] |
| E7a Growing: vocabulary | User-defined operators: yes, "An operator procedure is a series of Visual Basic statements that define the behavior of a standard operator (such as *, <>, or And) on a class or structure you have defined." [14] Generics: yes, "You can define and use generic classes, structures, interfaces, procedures, and delegates." [13] Value types: yes, "Also, classes are reference types and structures are value types." [24] User words like primitives: operators yes [14]; other words: not stated by official sources. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated in the pages read. The vendor plans no new syntax for the language itself: "Visual Basic will generally adopt a consumption-only approach and avoid new syntax." [5] "A consumption-only approach means Visual Basic code can access .NET APIs and types built on new .NET runtime features, but the language won't add syntax to define types that use those features." [5] |
| E8 Price and escape hatches | "Early-bound objects are significantly faster than late-bound objects and make your code easier to read and maintain by stating exactly what kind of objects are being used." [15] "Generic types save execution time and reduce run-time errors." [13] "Catching exceptions at run time creates additional overhead, and is likely to be slower than pre-checking to avoid exceptions." [19] Escape hatch: "By contrast, an object is late bound when it is assigned to a variable declared to be of type Object." [15] A limit: "Visual Basic doesn't allow you to author methods with reference return values, but it does allow you to consume and modify the reference return values." [2] Flexibility cost of static types: not stated by official sources. |

**Scale of evidence:** every cell comes from the Microsoft Learn pages listed
above, read 2026-12-04. The Visual Basic Language Specification itself was not
read. Ten of the 25 concept cells are "not stated by official sources",
fourteen are native to the language, and one (threads) comes from the .NET
library. The native cells include overloading [25] and implicit widening
conversions [26]. The compiler and runtime behave as the pages say; nothing
was run.

**Insights**

1. "Restricts implicit data type conversions to only widening conversions, disallows late binding, and disallows implicit typing that results in an Object type." [18]
   Our reading: one switch moves the language between a checked mode and a loose mode, and the Visual Studio default for new projects is the loose one.
2. "Visual Basic will generally adopt a consumption-only approach and avoid new syntax." [5]
   Our reading: new .NET features reach Visual Basic by use, not by new syntax; reference return values are the worked case [2].
3. "Every module has exactly one instance and does not need to be created or assigned to a variable." [20]
   Our reading: a module is a place for procedures and variables with no object, beside classes and structures.

**Use it when / avoid it when:** use it for .NET apps in the vendor's words:
"Using Visual Basic makes it fast and easy to create type-safe .NET apps." [1]
Avoid it, by the vendor's own plan, for new kinds of app: "Visual Basic won't be
extended to new workloads." [5] "It's unlikely that support for new workloads,
such as web front ends or cross-platform UI frameworks, will be added." [5]

## Sources

1. Visual Basic documentation (VB.NET). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/> (accessed 2026-11-10)
2. "What's new for Visual Basic" (first release of Visual Basic .NET with Visual Studio .NET 2002; current version Visual Basic 17.13). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/whats-new/> (accessed 2026-11-20)
3. "Support Statement for Visual Basic 6.0" (IDE no longer supported as of April 8, 2008; runtime supported for the support lifetime of Windows versions). Microsoft Learn. <https://learn.microsoft.com/previous-versions/visualstudio/visual-basic-6/visual-basic-6-support-policy> (accessed 2026-11-20)
4. "Happy 20th Birthday Visual Basic!", Visual Basic Team blog, 20 May 2011. Microsoft. <https://devblogs.microsoft.com/vbteam/happy-20th-birthday-visual-basic/> (accessed 2026-11-20)
5. Visual Basic language strategy. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/getting-started/strategy> (accessed 2026-11-20)
6. "Visual Basic support planned for .NET 5.0", .NET Blog, 11 March 2020. Microsoft. <https://devblogs.microsoft.com/vbteam/visual-basic-support-planned-for-net-5-0/> (accessed 2026-11-20)
7. Inheritance basics (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/objects-and-classes/inheritance-basics> (accessed 2026-11-20)
8. .NET SDK installation and the dotnet-install script. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/tools/dotnet-install-script> (accessed 2026-11-10)
9. Windows Forms (WinForms) documentation. Microsoft Learn. <https://learn.microsoft.com/dotnet/desktop/winforms/> (accessed 2026-11-10)
10. TIOBE Index for November 2026 (Visual Basic, Classic Visual Basic). TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-20)
11. 2026 Stack Overflow Developer Survey: programming languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
12. Welcome to Avalonia. Avalonia Docs. <https://docs.avaloniaui.net/docs/welcome> (accessed 2026-11-25)
13. Generic types in Visual Basic. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/data-types/generic-types> (accessed 2026-12-04)
14. Operator procedures (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/procedures/operator-procedures> (accessed 2026-12-04)
15. Early and late binding (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/early-late-binding/> (accessed 2026-12-04)
16. Asynchronous programming with Async and Await (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/concepts/async/> (accessed 2026-12-04)
17. Introduction to LINQ in Visual Basic. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/linq/introduction-to-linq> (accessed 2026-12-04)
18. Option Strict statement. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/option-strict-statement> (accessed 2026-12-04)
19. Try...Catch...Finally statement. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/try-catch-finally-statement> (accessed 2026-12-04)
20. Module statement. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/module-statement> (accessed 2026-12-04)
21. Data type summary (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/data-types/> (accessed 2026-12-04)
22. Language specification (Visual Basic), landing page. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/reference/language-specification/> (accessed 2026-12-04)
23. Lambda expressions (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/procedures/lambda-expressions> (accessed 2026-12-04)
24. Structure statement. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/structure-statement> (accessed 2026-12-04)
25. Procedure overloading (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/procedures/procedure-overloading> (accessed 2026-12-04)
26. Widening and narrowing conversions (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/data-types/widening-and-narrowing-conversions> (accessed 2026-12-04)
27. Managed threading basics (.NET). Microsoft Learn. <https://learn.microsoft.com/dotnet/standard/threading/managed-threading-basics> (accessed 2026-12-04)
28. Arrays in Visual Basic. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/arrays/> (accessed 2026-12-04)
29. Dim statement (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/dim-statement> (accessed 2026-12-04)
30. SyncLock statement. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/synclock-statement> (accessed 2026-12-04)
