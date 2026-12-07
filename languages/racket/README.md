# Racket

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** functional [3][4], with a library of classes and objects [4].
The home page says "While Racket is a functional language, it has offered a
sub-language of classes and objects, mixins and traits, from the beginning" [4],
and the Racket Manifesto describes the project as one that makes Racket "a
programming language for creating new programming languages" [1].

See also: [paradigms](../../docs/paradigms.md#functional)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Racket 9.3 CS (Minimal Racket, `racket hello.rkt`) | ✅ |

## History

Racket began as PLT Scheme. The authors of the Racket Manifesto write that in
1995 they "set out to create an outreach project for novice programmers" [1].
They found that nobody could teach Scheme in an hour and then focus on the essence
of programming, so they decided to build their own teaching language and a
pedagogical programming environment, and to use Scheme to build both [1]. The
project was a Scheme project from the start: the Racket Guide
calls Racket "a dialect of Lisp and a descendant of Scheme" [3], and the macro
history paper says that Racket, "then called PLT Scheme", was "firmly in
the Scheme camp" [5].

Over time the team adapted Scheme to its needs. It built a syntax extension
system on top of Scheme's macros, added mechanisms for safe abstractions, and
turned features of the operating system into language constructs [1]. By 2010
the dialect had "evolved so much" that the team renamed it Racket [1]. The
announcement, posted on 2010-06-07, says that Racket, "formerly PLT Scheme, is
a product of over 15 years of development" and that the new name reflects the
view that this is the beginning of its evolution [2]. The home page
notes that the IDE, DrRacket, is the successor of DrScheme [4].

The reference implementation has two variants. The CS variant, built on Chez
Scheme as its core compiler and runtime system, has been the default since
Racket 8.0 [6]. This repository uses Racket 9.3, released in August 2026 [7][11].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 1995 | The PLT project begins: a teaching language and environment built with Scheme | [1] |
| 2010-06-07 | PLT Scheme is renamed Racket | [2] |
| 2015 | The Racket Manifesto states the principles of the 20-year development | [1] |
| 2021 | Racket 8.0: the CS variant (Chez Scheme) becomes the default implementation | [6][13] |
| 2026-08 | Racket 9.3, the version used here | [7][11] |

## Market usage today

- TIOBE Index, November 2026: Racket is not listed among the top 50, and the
  list of ranks 51 to 100 does not name it [8].
- Stack Overflow Developer Survey 2026: Racket is not among the 51 answers
  of the programming, scripting, and markup languages question [9].

Racket is therefore a niche language by these measures. Its home page lists
education programs (Program by Design, Bootstrap) and a summer school
among its community activities [4].

## Importance then and now

When the project started in 1995, its purpose was teaching: a language and an
environment made for beginners rather than a professional's power tool [1].
The project then grew into what its authors call a language for building languages. A
programmer writes each module in the language that suits it, and every such
language is built with Racket's macro system [1][4].

Today Racket is a mature, general-purpose language with its own IDE, DrRacket,
a GUI toolbox, a web server, and a package system [4]. Its
home page still lists teaching programs among the project's activities [4].

## Comparing the categories

Only the `cli` category is implemented. The program is one file with one
expression. `racket hello.rkt` loads the module, compiles it in memory, and
runs it, so there is no build step [10]. The `cli` implementation uses Minimal
Racket, the smallest official distribution, which "includes just enough of
Racket that you can use `raco pkg` to install more" [11].

## Why there is no desktop or web version

This repository includes only the `cli` category for Racket; a desktop
or web version is not included. The installation used here is Minimal
Racket, and this distribution has no graphical library: `racket -l
racket/gui/base` fails there with "cannot open module file", because the GUI
toolkit lives in the separate package `gui-lib` [12]. The full distribution
adds DrRacket and more libraries [11], so a desktop or web program would
need that larger installation. The `cli` category runs from start to finish
with the minimal distribution.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The facts come from the Racket Guide, the Racket Reference,
the Typed Racket Guide and the project's pages, all read on 2026-11-30 (the
documentation header shows version 9.3). Only some chapters were read, so "not
stated" means "not found in the pages read". The
[comparison page](../../docs/expressiveness.md) puts this language next to the
others.

**Good for:** language extensibility and domain-specific languages built as libraries, in the project's words: "Racket supports language extensibility to an unequaled degree." [2] The project also calls itself "a mature and stable product" with libraries "covering the full range from web server apps to mathematics and scientific simulation software". [4] Guide: [Math and physics](../../docs/which-language.md#math-and-physics).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | Creators are not stated as persons. The manual's author lines read "Matthew Flatt" and "and PLT" [14], and the 2010 announcement says "PLT is happy to announce the release of Racket" [2]. A first-release year is not stated by official sources; the same post says "Racket, formerly PLT Scheme, is a product of over 15 years of development." [2] Current version on the read date: "Version 9.3 (August 2026)" [15]. License: "Racket is primarily distributed under the Apache License, version 2.0 and the MIT License, at your option." [16] Standard: not stated by official sources. Racket is "a dialect of Lisp and a descendant of Scheme" [3]. |
| 2 | Level of abstraction | The Guide says: "Racket is a programming language—a dialect of Lisp and a descendant of Scheme" [3]. Variables can be assigned: "Using set!, a program can change the value associated with an existing top-level variable:" [17]. Iteration works on whole collections: "Lists, vectors, strings, byte strings, input ports, and hash tables can all be used as sequences" [30]. The Math Library offers "a rich collection of whole-array operations" [24]. Compilation is hidden from the programmer: "Every definition or expression to be evaluated by Racket is compiled to an internal bytecode format, although “bytecode” may actually be native machine code." [23] A statement and expression split and algebraic laws: not stated by official sources (searched the Guide syntax overview [31] and the Evaluation Model [17]). |
| 3 | Paradigms, execution, typing | The project says it is "a family of programming languages—variants of Racket" [3]. Execution: "In interactive mode, this compilation occurs automatically and on-the-fly." [23] The core is "racket, the core compiler, interpreter, and run-time system" [3]. The Chez Scheme implementation uses "Chez Scheme as its core virtual machine" [23], and the BC implementation is "further compiled to native code via a just-in-time or JIT compiler" [23]. Checking: the base language is checked at run time, and the 2010 announcement says "Best of all, you start without writing down types." [2] Typed Racket is separate: "Typed Racket is Racket’s gradually-typed sister language which allows the incremental addition of statically-checked type annotations." [25] Strength: Typed Racket "provides strong Deep type guarantees by default, but offers two weaker options as well: Shallow and Optional types" [27]; the word "strong" for the base language is not stated by official sources. Type inference for the base language: not stated by official sources. |
| 5 | Where it is used and why | "Racket is a mature and stable product." [4] "Racket includes a rich set of libraries, covering the full range from web server apps to mathematics and scientific simulation software." [4] "Racket is the first language to support higher-order software contracts and safe gradual typing." [4] |
| 7 | Ecosystem | "The Racket package manager lets you install new libraries and collections, and the Racket package catalog helps other Racket programmers find libraries that you make available." [33] "The racket/base library is much smaller than the racket library and will typically load faster." [14] A governance page was not read. |
| 8 | Teaching value | Our reading: a student sees that one language can define its own loops and syntax, because "the point of macros is to let you add syntactic forms that some other language designer might not approve." [21] A student also sees that types are optional, and that adding them through Typed Racket brings a contract boundary with a cost [27]. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). No desktop or web implementation: see Why there is no desktop or web version. |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources. Searched: structure types [18], generic interfaces [20] and pattern matching [38]. They describe how to define types and methods, and say nothing about which files change when a case or operation is added. |
| E2 Extension | Not stated by official sources. A generic interface "allows per-type methods to be associated with generic functions." [20] Whether a missing case is caught before run time is not stated for the base language. |
| E3 Domain modeling | Not stated by official sources for the base language. In Typed Racket: "Sometimes a value can be one of several types. To specify this, we can use a union type, written with the type constructor U." [26] In the base language a structure subtype "inherits the fields of its supertype" [18], and `match` "Finds the first pat that matches the result of" an expression [38]. |
| E4 Information hiding | The unit is the module: "By default, all of a module’s definitions are private to the module. The provide form specifies definitions to be made available where the module is required." [22] A representation can be hidden: "If the accessors and mutators of a structure type are kept private to a module, then no other module can rely on the representation of the type’s instances." [18] Structure types are "by default opaque" [18]. A contract can guard the boundary: "Programmers specify the behavior of a module’s exports via (provide (contract-out ....)) or (require (contract-in ...)), and the contract system enforces those constraints." [34] |
| E5 Notation | "Variants of for accumulate iteration results in different ways, but they all have the same syntactic shape." [30] Whole arrays: [24]. Names: "Racket’s syntax for identifiers is especially liberal." [31] User-defined operators on user types: not stated by official sources. |
| E6 Concurrency | "Racket supports multiple threads of evaluation. Threads run concurrently, in the sense that one thread can preempt another without its cooperation." [17] "A channel both synchronizes a pair of threads and passes a value from one to the other." [37] Semaphores: "Semaphores facilitate synchronized access to an arbitrary shared resource." [35] For parallelism, "places can communicate only through message passing—using the place-channel-put and place-channel-get functions on a limited set of values—which helps ensure the safety and independence of parallel computations." [32] Threads share state: "The expressions all share the same objects and top-level variables, so that they can communicate through shared state" [17]. |
| E7a Growing: vocabulary | User-defined operators on user types: not stated by official sources. Generics: yes, in Typed Racket: "This allows the definition of functions that use parametric polymorphism." [26] Generic interfaces: yes [20]. Value types: not stated by official sources. New words that look like primitives: yes, by macros [21]. |
| E7b Growing: rules of meaning | "A pattern-based macro replaces any code that matches a pattern to an expansion that uses parts of the original syntax that match parts of the pattern." [21] A new language can be a library: "making up a new language is as easy as writing a new library." [2] |
| E8 Price and escape hatches | Checks are the default: "All functions and forms provided by racket/base and racket check their arguments to ensure that the arguments conform to contracts and other constraints." [28] Escape hatch: "Functions provided by racket/unsafe/ops are unsafe. They have certain constraints, but the constraints are not checked, which allows the system to generate and execute faster code." [28] Foreign code: "The ffi/unsafe library enables the direct use of C-based APIs within Racket programs—without writing any new C code." [29] Costs: mixing typed and untyped code, "These contracts can, however, have a non-trivial performance impact." [27] "Using set! to mutate a variable can lead to bad performance." [23] |

**Scale of evidence:** all cells come from the official Racket documentation
and project pages [14] [3] [2] [4], version 9.3, read 2026-11-30. Eight
of the 25 concept cells are "not stated by official sources". E1, E2 and E3
have no direct answer in the pages read.

**Insights**

1. The base language and Typed Racket are two languages with a contract
   boundary between them. "Typed Racket is Racket’s gradually-typed sister
   language which allows the incremental addition of statically-checked type
   annotations." [25] Mixing them has a cost: "These contracts can, however,
   have a non-trivial performance impact." [27] Our reading: sum types and
   parametric polymorphism appear only in the typed language in the concept
   cells. In plain Racket, structures and `match` do that work.
2. A Hello World hides that Racket has more than one implementation. "Every
   definition or expression to be evaluated by Racket is compiled to an
   internal bytecode format, although “bytecode” may actually be native
   machine code." [23] The same page says "In general, Racket programs should
   run the same in all variants."
3. A module can hide a representation by choice of exports, not by a keyword
   on the type [18] [22].
4. First-class continuations are in the core: "The call/cc binding is an alias
   for call-with-current-continuation." [19] Our reading: continuations and
   macros are the two concepts in the fingerprint that a Hello World never
   shows.

**Use it when / avoid it when:** use it when you want to extend the language,
in the project's words: "Racket supports language extensibility to an
unequaled degree." [2] The project states no avoid-when sentence. The closest
sourced limit is the cost of mixing typed and untyped code: "These contracts
can, however, have a non-trivial performance impact." [27]

## Sources

1. The Racket Manifesto. Matthias Felleisen, Robert Bruce Findler, Matthew Flatt, Shriram Krishnamurthi, Eli Barzilay, Jay McCarthy, Sam Tobin-Hochstadt. SNAPL 2015. <https://www2.ccs.neu.edu/racket/pubs/manifesto.pdf> (accessed 2026-11-12)
2. Racket. Eli Barzilay. Racket blog, 2010-06-07. <https://blog.racket-lang.org/2010/06/racket.html> (accessed 2026-11-12)
3. The Racket Guide, chapter 1 "Welcome to Racket". Racket project. <https://docs.racket-lang.org/guide/intro.html> (accessed 2026-11-12)
4. Racket, the Programming Language (home page). Racket project. <https://racket-lang.org/> (accessed 2026-11-12)
5. From Macros to DSLs: The Evolution of Racket. Ryan Culpepper, Matthias Felleisen, Matthew Flatt, Shriram Krishnamurthi. SNAPL 2019. <https://www2.ccs.neu.edu/racket/pubs/snapl19-cffk.pdf> (accessed 2026-11-12)
6. The Racket Reference, section "Implementations". Racket project. <https://docs.racket-lang.org/reference/implementations.html> (accessed 2026-11-12)
7. Racket v9.3 release announcement. Racket blog, August 2026. <https://blog.racket-lang.org/2026/08/racket-v9-3.html> (accessed 2026-11-12)
8. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-12)
9. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
10. The Racket Guide, section 6.1 "Module Basics". Racket project. <https://docs.racket-lang.org/guide/module-basics.html> (accessed 2026-11-12)
11. Racket v9.3 download page (Minimal Racket and full distribution). Racket project. <https://download.racket-lang.org/releases/9.3/> (accessed 2026-11-12)
12. The Racket Graphical Interface Toolkit (package `gui-lib`). Racket project. <https://docs.racket-lang.org/gui/> (accessed 2026-11-12)
13. Racket v8.0. Racket blog, 2021-02-13. <https://blog.racket-lang.org/2021/02/racket-v8-0.html> (accessed 2026-11-20)
14. The Racket Reference (front page, chapter list). Racket project. <https://docs.racket-lang.org/reference/index.html> (accessed 2026-11-30)
15. Racket Download (version page). Racket project. <https://download.racket-lang.org/> (accessed 2026-11-30)
16. Racket: Software License. Racket project. <https://download.racket-lang.org/license.html> (accessed 2026-11-30)
17. The Racket Reference, 1.1 Evaluation Model. Racket project. <https://docs.racket-lang.org/reference/eval-model.html> (accessed 2026-11-30)
18. The Racket Guide, 5 Programmer-Defined Datatypes. Racket project. <https://docs.racket-lang.org/guide/define-struct.html> (accessed 2026-11-30)
19. The Racket Reference, 10.4 Continuations. Racket project. <https://docs.racket-lang.org/reference/cont.html> (accessed 2026-11-30)
20. The Racket Reference, 5.4 Generic Interfaces. Racket project. <https://docs.racket-lang.org/reference/struct-generics.html> (accessed 2026-11-30)
21. The Racket Guide, 16.1 Pattern-Based Macros. Racket project. <https://docs.racket-lang.org/guide/pattern-macros.html> (accessed 2026-11-30)
22. The Racket Guide, 6.5 Exports: provide. Racket project. <https://docs.racket-lang.org/guide/module-provide.html> (accessed 2026-11-30)
23. The Racket Guide, 19 Performance. Racket project. <https://docs.racket-lang.org/guide/performance.html> (accessed 2026-11-30)
24. Math Library, 6 Arrays. Racket project. <https://docs.racket-lang.org/math/array.html> (accessed 2026-11-30)
25. Typed Racket Guide (front page). Racket project. <https://docs.racket-lang.org/ts-guide/index.html> (accessed 2026-11-30)
26. Typed Racket Guide, 4 Types in Typed Racket. Racket project. <https://docs.racket-lang.org/ts-guide/types.html> (accessed 2026-11-30)
27. Typed Racket Guide, Typed-Untyped Interaction. Racket project. <https://docs.racket-lang.org/ts-guide/typed-untyped-interaction.html> (accessed 2026-11-30)
28. The Racket Reference, 17 Unsafe Operations. Racket project. <https://docs.racket-lang.org/reference/unsafe.html> (accessed 2026-11-30)
29. The Racket Foreign Interface. Racket project. <https://docs.racket-lang.org/foreign/index.html> (accessed 2026-11-30)
30. The Racket Guide, 11 Iterations and Comprehensions. Racket project. <https://docs.racket-lang.org/guide/for.html> (accessed 2026-11-30)
31. The Racket Guide, 2 Racket Essentials, Syntax Overview. Racket project. <https://docs.racket-lang.org/guide/syntax-overview.html> (accessed 2026-11-30)
32. The Racket Guide, 20 Parallelism. Racket project. <https://docs.racket-lang.org/guide/parallelism.html> (accessed 2026-11-30)
33. Package Management in Racket. Racket project. <https://docs.racket-lang.org/pkg/index.html> (accessed 2026-11-30)
34. The Racket Guide, 7 Contracts. Racket project. <https://docs.racket-lang.org/guide/contracts.html> (accessed 2026-11-30)
35. The Racket Guide, 18 Concurrency and Synchronization. Racket project. <https://docs.racket-lang.org/guide/concurrency.html> (accessed 2026-11-30)
36. The Racket Reference, 11 Concurrency and Parallelism. Racket project. <https://docs.racket-lang.org/reference/concurrency.html> (accessed 2026-11-30)
37. The Racket Reference, 11.2.2 Channels. Racket project. <https://docs.racket-lang.org/reference/channel.html> (accessed 2026-11-30)
38. The Racket Reference, 9 Pattern Matching. Racket project. <https://docs.racket-lang.org/reference/match.html> (accessed 2026-11-30)
