# Julia

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** multi-paradigm. The Julia manual says the language combines features of imperative, functional, and object-oriented programming [1]. Its central feature is multiple dispatch: the compiler picks the method of a function from the types of all its arguments [2].

See also: [paradigms](../../docs/paradigms.md) (how the paradigms compare) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Julia 1.13.4 (official tarball, `julia --startup-file=no`) | ✅ |

## History
Four people designed Julia: Jeff Bezanson, Stefan Karpinski, Viral B. Shah, and Alan Edelman [3]. They worked on scientific computing and used Matlab, R, Python, C, and other languages. Their announcement says each language is "perfect for some aspects of the work and terrible for others", and that they wanted the speed of C together with the dynamism of Ruby [3].

Julia has been in development since 2009, and its authors announced a public release in February 2012 [2]. The announcement is dated 2012-02-14 [3]. It says the authors started "about two and a half years ago" [3].

The authors describe the design in the paper "Julia: A Fresh Approach to Numerical Computing" [2][4]. The paper names two ideas: multiple dispatch, and generic programming. It also names "just-in-time" (JIT) compilation with the LLVM compiler framework as part of the implementation [2]. The Julia manual states the same: the language uses JIT compilation, implemented with LLVM, and optionally ahead-of-time compilation [1].

Julia 1.0 was released in 2018. The announcement calls it "the culmination of nearly a decade of work" [5]. This repository uses Julia 1.13.4, the stable release that the Julia downloads page listed on 2026-11-20 (released 2026-11-13) [6]. The same page lists Julia 1.10.13 as the long-term support release [6].

## Milestones
| Year | Milestone | Source |
|---|---|---|
| 2009 | Julia is in development, as the authors report in their paper | [2] |
| 2012 | Public release announced: "Why We Created Julia", 2012-02-14 | [3] |
| 2014 | The paper "Julia: A Fresh Approach to Numerical Computing" is submitted to arXiv (2014-11-06) | [4] |
| 2017 | The paper appears in SIAM Review, volume 59, issue 1, pages 65–98 | [7] |
| 2018 | Julia 1.0 is released (2018-08-08) | [5] |
| 2026 | Julia 1.13.4 is released (2026-11-13) | [6] |

## Market usage today
- TIOBE Index, November 2026: Julia is in position 23, with a rating of 0.68 % [8]. The TIOBE headline of that month says Julia re-entered the top 20 in October 2026 and left it again in November [8].
- Stack Overflow Developer Survey 2026: 1.5 % of all respondents (211 of 14,099) named Julia among the languages they had done extensive development work in during the past year [9].

## Importance then and now
In 2012 the authors wanted one language that is as fast as C and as usable as the dynamic languages they used daily [3]. The paper states the goal: dynamic programs do not have to be slow, and one does not have to prototype in one language and rewrite in another for speed [2]. Today the manual describes Julia as a flexible dynamic language, appropriate for scientific and numerical computing, with performance comparable to traditional statically typed languages [1].

## Comparing the categories
Only the `cli` category exists: the official Julia tarball has no toolkit for windows and no web server, so `desktop` and `web` would need additional packages (see the two sections below). `hello.jl` has no build step: `julia` compiles each function the first time the program calls it, and then runs the program [1]. The `cli` folder shows how to install Julia from the official tarball and run the file. See [cli/README.md](cli/README.md).

## Why there is no desktop version
There is no desktop version because the standard library of Julia has no toolkit for windows. The manual lists the standard library modules, from `ArgTools` to `UUIDs`, and none is a graphical toolkit [10]. A desktop window needs an additional package, and this repository keeps each implementation to the toolchain in the official Julia tarball.

## Why there is no web version
There is no web version because the standard library of Julia has no web server. The manual lists `Sockets` for network connections and `Downloads` for fetching files, and no HTTP server module [10]. A web page served over HTTP needs an additional package, and this repository keeps each implementation to the toolchain in the official Julia tarball.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Julia facts come from the Julia manual v1.13. The
[comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** scientific and numerical computing. The manual says Julia is "a flexible dynamic language, appropriate for scientific and numerical computing" [11] Guide: [Math and physics](../../docs/which-language.md#math-and-physics), [Data and statistics](../../docs/which-language.md#data-and-statistics).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | Founded by Jeff Bezanson, Alan Edelman, Stefan Karpinski and Viral B. Shah [22]; first announced in 2012 (see History). The current stable release is Julia 1.13.4, and 1.10.14 is the long-term support release [21]. License: "made available under the MIT license" [21]. Standard: not stated by official sources. |
| 2 | Level of abstraction | In the manual's words: "The core language imposes very little; Julia Base and the standard library are written in Julia itself, including primitive operations like integer arithmetic" [11]. Assignment "binds" a name to a value [14] and mutable structs exist [12]. Control constructs return values: "if blocks also return a value" [11]. The manual states "a first-class array implementation" [17]. It states no algebraic laws. |
| 3 | Paradigms, execution, typing | "It is multi-paradigm, combining features of imperative, functional, and object-oriented programming." [11] Compiled by "type inference and just-in-time (JIT) compilation (and optional ahead-of-time compilation), implemented using LLVM" [11]. "Describing Julia in the lingo of type systems, it is: dynamic, nominative and parametric." [12] The manual does not use the word "strong", and it does not state how far inference reaches. |
| 5 | Where it is used and why | "a flexible dynamic language, appropriate for scientific and numerical computing, with performance comparable to traditional statically-typed languages" [11]. Adoption figures: not stated by official sources. |
| 6 | What it can do | See "Use it when" below. |
| 7 | Ecosystem | "Welcome to the documentation for Pkg, Julia's package manager." [23] Governance: "An informal consensus process is used to review and merge pull requests" [22]. |
| 8 | Teaching value | A student sees multiple dispatch, which chooses a method by all argument types [13]. |
| 9 | Hello World | [cli](cli/) (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources in the pages read. |
| E2 Extension | Checked statically: no; the type system is dynamic [12]. |
| E3 Domain modeling | The type system is dynamic [12]. "It is not possible to violate the invariants provided by the type's constructors." [12] |
| E4 Information hiding | The unit is the module: "Modules in Julia help organize code into coherent units." [19] A module marks names as exported or public [19]. Names can still be reached by prefixing the module name [19], so the module does not seal a representation. |
| E5 Notation | "Julia, like most technical computing languages, provides a first-class array implementation." [17] Dot syntax applies a function element-wise [20]. |
| E6 Concurrency | Tasks, threads with `Threads.@spawn` and `Threads.@threads`, channels and distributed processes [18]. The manual warns: "Although Julia's threads can communicate through shared memory, it is notoriously difficult to write correct and data-race free multi-threaded code. Julia's Channels are thread-safe and may be used to communicate safely." [18] |
| E7a Growing: vocabulary | User-defined operators on user types: yes: "to extend addition to new user-defined data types, you define new methods for the + function" [11]. Generics: yes [12]. Value types: yes, "Composite objects declared with struct are immutable" [12]. Library words look like built-ins: "Julia Base and the standard library are written in Julia itself" [11]. |
| E7b Growing: rules of meaning | "true Lisp-style macros operating at the level of abstract syntax trees" [16]. The same chapter says to use `eval` and new macros "as a last resort" [16]. |
| E8 Price and escape hatches | "Because Julia's compiler is different from the interpreters used for languages like Python or R, you may find that Julia's performance is unintuitive at first." [11] "The first time a julia method is called it (and any methods it calls, or ones that can be statically determined) will be compiled." [20] Escape hatch: calling C and Fortran functions from Julia [15]. |

**Scale of evidence:** reference-text cells come from the v1.13 manual.

**Insights**

1. Julia has no implementation inheritance: "concrete types may not subtype
   each other: all concrete types are final and may only have abstract
   types as their supertypes." [12] Behavior goes in methods chosen by all
   argument types [13].
2. Whole-array notation is part of the language surface (dot syntax [20]).
3. Speed and start-up latency come from the same design: the first call of a
   method compiles it [20].

**Use it when / avoid it when:** use it for numerical work that needs both
ease and speed: the manual says Julia provides "ease and expressiveness for
high-level numerical computing" [11] with "performance comparable to
traditional statically-typed languages" [11]. Avoid it when start-up latency
matters or when you need static checks: the first call of a method is
compiled [20] and the type system is dynamic [12]. The project states no
"avoid" rule; this is our reading of those two sentences.

## Sources

1. Julia Documentation, Introduction (Julia 1.13). The Julia Project. <https://docs.julialang.org/en/v1.13/> (accessed 2026-11-11)
2. Bezanson, J., Edelman, A., Karpinski, S., Shah, V. B. "Julia: A Fresh Approach to Numerical Computing". arXiv:1411.1607, version 4, 2015-07-19. <https://arxiv.org/abs/1411.1607> (accessed 2026-11-11)
3. Bezanson, J., Karpinski, S., Shah, V. B., Edelman, A. "Why We Created Julia", 2012-02-14. The Julia Project. <https://julialang.org/blog/2012/02/why-we-created-julia/> (accessed 2026-11-11)
4. arXiv listing of reference 2, with its submission history (submitted 2014-11-06). Cornell University. <https://arxiv.org/abs/1411.1607> (accessed 2026-11-11)
5. "Announcing the release of Julia 1.0", 2018-08-08. The Julia Project. <https://julialang.org/blog/2018/08/one-point-zero/> (accessed 2026-11-11)
6. Install Julia (stable release 1.13.4, November 13, 2026; long-term support release 1.10.13). The Julia Project. <https://julialang.org/downloads/> (accessed 2026-11-20)
7. Bezanson, J., Edelman, A., Karpinski, S., Shah, V. B. "Julia: A Fresh Approach to Numerical Computing". SIAM Review 59(1), 65–98, 2017, DOI 10.1137/141000671, bibliographic record from the Crossref API. Crossref. <https://api.crossref.org/works/10.1137/141000671> (accessed 2026-11-11)
8. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-11)
9. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
10. Julia Documentation, Standard Library (table of contents of the Julia 1.13 manual). The Julia Project. <https://docs.julialang.org/en/v1.13/> (accessed 2026-11-11)
11. Julia Documentation v1.13 (Introduction; Julia Compared to Other Languages). The Julia Project. <https://docs.julialang.org/en/v1.13/> (accessed 2026-11-30 and 2026-12-01)
12. Julia manual v1.13: Types. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/types/> (accessed 2026-11-30)
13. Julia manual v1.13: Methods. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/methods/> (accessed 2026-11-30)
14. Julia manual v1.13: Variables. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/variables/> (accessed 2026-11-30)
15. Julia manual v1.13: Calling C and Fortran Code. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/calling-c-and-fortran-code/> (accessed 2026-11-30)
16. Julia manual v1.13: Metaprogramming. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/metaprogramming/> (accessed 2026-11-30)
17. Julia manual v1.13: Single- and multi-dimensional Arrays. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/arrays/> (accessed 2026-11-30)
18. Julia manual v1.13: Multi-Threading. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/multi-threading/> (accessed 2026-11-30)
19. Julia manual v1.13: Modules. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/modules/> (accessed 2026-11-30)
20. Julia manual v1.13: Performance Tips. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/performance-tips/> (accessed 2026-11-30)
21. Install Julia. The Julia Project. <https://julialang.org/downloads/> (accessed 2026-11-30)
22. Julia Governance. The Julia Project. <https://julialang.org/governance/> (accessed 2026-11-30)
23. Pkg.jl: Introduction. The Julia Project. <https://pkgdocs.julialang.org/v1/> (accessed 2026-11-30)
