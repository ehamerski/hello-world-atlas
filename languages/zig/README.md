# Zig

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative [3]. A Zig program is a sequence of statements in
functions. The language overview says that control flow is managed
"exclusively with language keywords and function calls" and that the
programmer manages memory explicitly [3].

See also: [paradigms](../../docs/paradigms.md#imperative)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Zig 0.17.0 (`zig build-exe`, official tarball) | ✅ |

## History

Andrew Kelley introduced Zig in a blog post dated 2016-02-08. The post
names four goals: a language that is pragmatic, optimal, safe, and
readable, with the aim of being "more pragmatic than C" [1]. The
earliest release in the download index of ziglang.org is 0.1.1, dated
2017-10-17 [2]. Versions 0.2.0 to 0.16.0 followed between 2018 and
2026 [2].

On 2020-07-11, Kelley announced the Zig Software Foundation (ZSF), a
501(c)(3) not-for-profit corporation [4]. Its stated mission is "to promote,
protect, and advance the Zig programming language" [5]. Its board lists
Andrew Kelley as President [5].

Zig 0.17.0 is dated 2026-10-01 and is the version this repository uses. Version
0.17.1 is dated 2026-11-02 [2]. The language has not reached version
1.0: every version in the index is numbered 0.x [2].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 2016-02-08 | Andrew Kelley publishes "Introduction to the Zig Programming Language" | [1] |
| 2017-10-17 | Release 0.1.1, the earliest release in the download index | [2] |
| 2018-03-15 | Release 0.2.0 | [2] |
| 2020-07-11 | The Zig Software Foundation is announced | [4] |
| 2023-01-19 | Release 0.10.1 | [2] |
| 2026-10-01 | Release 0.17.0, the version used here | [2] |
| 2026-11-02 | Release 0.17.1 | [2] |

## Market usage today

- Stack Overflow Developer Survey 2026: 2.8% of all respondents (398 of
  14,099) named Zig among the programming, scripting, and markup languages
  they had done extensive development work in during the past year [6].
- TIOBE Index, November 2026: Zig is not in the top 50. It appears in the
  list "Next 50 Programming Languages" (positions 51 to 100), which gives
  no individual rank or rating [7].

## Importance then and now

When Kelley introduced Zig in 2016, he presented it as an alternative to C,
with the goal of being "more pragmatic than C" [1]. The language overview still
describes Zig as a competitor of C, not a language that depends on it [3].
It adds that Zig can compile C code (`zig build-exe hello.c -lc`) and
that its standard library "integrates with libc, but does not depend on it" [3].

Today Zig has a non-profit foundation behind it [4][5] and a steady
release history [2]. Its figures in the market section are small compared
with the long-established languages [6][7].

## Comparing the categories

Only the `cli` category is implemented. The program is one source file.
`zig build-exe` compiles it into a native executable. In Zig 0.17.0, `main`
receives an argument, `init`, that carries the `Io` value the program uses to
write [8][9]. This differs from C, where `printf` needs no such argument. See
[C](../c/README.md).

## Why there is no desktop version

The only category checked for Zig was `cli`. The language and its standard
library were not examined for graphical or web libraries, so no claim is made
about them. A desktop or web version needs a decision about a third-party
library, which this repository has not made for Zig.

## Why there is no web version

See the previous section: the same reason applies. Only `cli` was checked.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Zig facts come from the language reference for
version 0.17.0 [8] and the language overview [3]. The [comparison page](../../docs/expressiveness.md) puts this
language next to the others.

**Good for:** desktop applications, low-latency servers, databases, operating system kernels, embedded devices and real-time software. The language overview says: "A library written in Zig is eligible to be used anywhere:" followed by that list [3]. Guide: [Mobile and desktop apps](../../docs/which-language.md#mobile-and-desktop-apps), [Systems and embedded](../../docs/which-language.md#systems-and-embedded).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | Introduced by Andrew Kelley in 2016 [1]. Current version: the reference lists 0.17.0, 0.17.1 and master [8]; this repository uses 0.17.0. License and standard: not stated by official sources in the pages read. |
| 2 | Level of abstraction | In the reference's words: "The Zig language performs no memory management on behalf of the programmer." [8] A variable is "a unit of Memory storage" [8]. Vectors apply the ordinary operators element-wise [8]. The reference does not state a split between expressions and statements, and it states no algebraic laws. |
| 3 | Paradigms, execution, typing | The project states no paradigm list. Compiled with `zig build-exe` [8]. Types are checked at compile time ("Compile errors are better than runtime crashes.") and some illegal behavior is checked at run time by inserted safety checks [8]. The reference does not use the word "strong". Types are inferred from context in specific places, such as result locations [8]. |
| 5 | Where it is used and why | The reference says Zig "works seamlessly in so many environments, including real-time software, operating system kernels, embedded devices, and low latency servers" [8]. |
| 7 | Ecosystem | "The Zig Build System provides a cross-platform, dependency-free way to declare the logic required to build a project." [8] Package manager and community pages: not read for this profile. |
| 8 | Teaching value | A student sees allocation as an argument: "Zig programmers must always be able to answer the question: Where are the bytes?" [8] The same `comptime` mechanism covers generics and what other languages do with macros [8]. |
| 9 | Hello World | [cli](cli/) (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources in the pages read. |
| E2 Extension | Checked statically: yes, "it must exhaustively list all the possible values. Failure to do so is a compile error" [8]. |
| E3 Domain modeling | Tagged unions carry a payload per case [8]. The reference also says "there are no private fields" [8], so the compiler cannot hide a representation. |
| E4 Information hiding | "A namespace in Zig is created by struct, enum, union, and opaque." [8] Declarations are public with `pub` and private otherwise; fields cannot be private. The reference ties `opaque` to C interop [8]. |
| E5 Notation | Vectors support "the same builtin operators as their underlying base types" [8]; arrays have `++` concatenation [8]; operators are not user-definable. |
| E6 Concurrency | The reference describes thread-local variables, a single-threaded build mode and atomic builtins [8]. Async functions are marked as regressed: "The current plan is to reintroduce them as a lower level primitive that powers I/O implementations." [8] Creating threads belongs to the standard library, whose pages were not read. |
| E7a Growing: vocabulary | User-defined operators: no ("There is no operator overloading.") [8]. Generics: yes ("Compile-time parameters is how Zig implements generics.") [8]. Value types: yes [8]. |
| E7b Growing: rules of meaning | `comptime` runs ordinary code at compile time "without introducing another language on top of Zig, such as a macro language or a preprocessor language" [8]. There are no macros [3]. |
| E8 Price and escape hatches | "If Unchecked Illegal Behavior is invoked at runtime, anything can happen" [8]. Escape hatches: `@setRuntimeSafety` and per-scope build modes [8], and the C ABI [8]. The overview says the four build modes "can all be mixed and matched all the way down to scope granularity" [3]. |

**Scale of evidence:** reference-text cells come from [8] and [3].

**Insights**

1. "There is no operator overloading. When you see an operator in Zig, you
   know that it is doing something from this table, and nothing else." [8]
2. A forgotten case is a compile error by default in Zig [8], but the same reference says there are no private
   fields, so the checks reach cases and payloads and not the hiding of a
   representation.
3. Parts of the 0.17.0 reference are unfinished: the atomics section holds
   "TODO: @atomic rmw" and async is described as regressed [8]. A student
   cannot learn concurrency from the reference alone.

**Use it when / avoid it when:** use it when the reference's own aim fits:
"maintaining robust, optimal, and reusable software" [8], or when you need
to see where every allocation comes from. Avoid it when you need a stable
language: the reference lists version 0.17.x only and the language has no
1.0 release (see History). The project states no "avoid" rule; this one is
our reading of the release numbers and of the unfinished sections above.

## Sources

1. Introduction to the Zig Programming Language. Andrew Kelley. <https://andrewkelley.me/post/intro-to-zig.html> (accessed 2026-11-12)
2. Zig download index (JSON): releases, dates, tarballs and SHA-256 digests. Zig Software Foundation. <https://ziglang.org/download/index.json> (accessed 2026-11-20)
3. Zig language overview. Zig Software Foundation. <https://ziglang.org/learn/overview/> (accessed 2026-11-12 and 2026-12-01)
4. Announcing the Zig Software Foundation. Andrew Kelley, 2020-07-11. Zig Software Foundation. <https://ziglang.org/news/announcing-zig-software-foundation/> (accessed 2026-11-12)
5. Zig Software Foundation. Zig Software Foundation. <https://ziglang.org/zsf/> (accessed 2026-11-12)
6. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
7. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-12)
8. Zig Language Reference 0.17.0, Hello World. Zig Software Foundation. <https://ziglang.org/documentation/0.17.0/> (accessed 2026-11-12)
9. Zig standard library 0.17.0, `std.process.Init`. Zig Software Foundation. <https://ziglang.org/documentation/0.17.0/std/> (accessed 2026-11-12)
