# OCaml

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** functional [1][3], with object-oriented features [4] and
imperative features [3]. The manual calls OCaml "a functional language" and
adds that it is also "equipped with full imperative features" [3].

See also: [paradigms](../../docs/paradigms.md#functional)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | OCaml 5.5.2 (`ocamlopt`, Homebrew formula built from source) | ✅ |

## History

Caml began at Inria. The Formel team at Inria became interested in the language ML in
1980–1981. ML was the meta-language of the Edinburgh version of the LCF proof
assistant, and Robin Milner designed both [1]. Between 1984 and 1987,
Pierre-Louis Curien, Ascánder Suárez, and Guy Cousineau designed and
implemented the first complete Caml implementation, Caml V3.1. It compiled
Caml to bytecode for the Categorical Abstract Machine. Inria distributed it
free of charge from 1987 [1]. The name Caml was originally an acronym for
Categorical Abstract Machine Language [1].

In 1990 and 1991, Xavier Leroy designed a new implementation, Caml Light,
which used a bytecode interpreter written in C. Damien Doligez contributed
its memory management system [1]. In 1995, Leroy released Caml Special Light.
It added an optimizing native-code compiler and a module system [1].

Type-theoretic work by Didier Rémy and Jérôme Vouillon allowed the object-oriented
features to join the type system. This led to the release of Objective Caml
in 1996 [1]. Jacques Garrigue added optional arguments and polymorphic
variants in 2000 [1]. The official name of the language became OCaml in
2011 [1]. OCaml development continues in the Cambium team at Inria [1].

OCaml 5.0, released on 2022-12-16, introduced a new runtime system with
support for shared-memory parallelism and effect handlers [1][8]. This
repository uses OCaml 5.5.2, released on 2026-10-23 [9]. Homebrew packages it as the formula
`ocaml` [10].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 1980–1981 | The Formel team at Inria becomes interested in ML | [1] |
| 1987 | Caml V3.1 (designed 1984–1987) is distributed free of charge | [1] |
| 1990–1991 | Xavier Leroy designs Caml Light | [1] |
| 1995 | Caml Special Light adds a native-code compiler and a module system | [1] |
| 1996 | Objective Caml is released | [1] |
| 2000 | Optional arguments and polymorphic variants (Jacques Garrigue) | [1] |
| 2011 | The official name becomes OCaml | [1] |
| 2022-12-16 | OCaml 5.0.0: new runtime, shared-memory parallelism, effect handlers | [1][8] |
| 2026-10-23 | OCaml 5.5.2, the version used here | [9] |

## Market usage today

- TIOBE Index, November 2026: OCaml is at rank 34, with a rating of 0.43% [11].
- Stack Overflow Developer Survey 2026: 1.2% of all respondents (165 of
  14,099) named OCaml among the languages they had done extensive development
  work in during the past year [12].

The OCaml.org history page states that OCaml has found adoption in industry for
static analysis tools, compilers, financial systems, and web development [1].

## Importance then and now

When Objective Caml appeared in 1996, the history page describes it as the
first language to combine object-oriented programming with an ML-style
polymorphic type system and type inference [1]. The language grew out of the Formel team's work on ML at Inria [1]. The
history page describes it as gaining popularity in both academic and
industrial settings [1], and its development stays with an Inria team [1].

Today OCaml keeps that type system and, since OCaml 5.0, supports
shared-memory parallelism [8]. Its current ratings are the figures in the
previous section [11][12].

## Comparing the categories

Only the `cli` category is implemented. The program is one phrase in one
source file. `ocamlopt` compiles it into a native executable. The `ocaml`
command is a different tool: the toplevel, a read-eval-print loop that can
also run a script file [6]. `ocamlopt` produces native code that runs faster
than the bytecode of `ocamlc`, at the cost of longer compile time [5].

## Why there is no desktop version

There is no desktop version because the OCaml distribution has no graphical
toolkit. Its standard library chapter lists modules such as `Array`, `List`,
and `String`, and none for windows [7]. The manual's chapter on removed or
moved libraries names Graphics and LablTk, which are no longer part of the
distribution [2]. A desktop program needs an add-on library, which this
repository does not add for OCaml.

## Why there is no web version

There is no web version because the OCaml distribution has no web server or HTTP
library. The standard library chapter lists no such module [7], and the manual's
library chapters cover `Unix`, `Str`, `runtime_events`, threads, and dynamic linking, not HTTP [2].
A web program needs an add-on package, which this repository does not add for
OCaml.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The OCaml facts come from the OCaml manual [13] (release
5.5, plain-text edition), from the OCaml.org history [14] and from the
OCaml.org home page [15]. The
[comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** static analysis tools, compilers, financial systems and web development. The project says: "The language has found significant adoption in industry for applications ranging from static analysis tools, compilers, financial systems, and web development." [14] Guide: [Software engineering, from simple to complex](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Web back end](../../docs/which-language.md#web-back-end).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "This led to the release of Objective Caml in 1996." [14] "In 2011, the official name of the language became OCaml." [14] No single creator of OCaml is named in the pages read; designers of the Caml family: see History [1]. Current version: "Latest release: 5.5.2" [15]. License: "The OCaml Core System is distributed under the terms of the GNU Lesser General Public License (LGPL) version 2.1" [16], with a linking exception stated in the same file. Standard: none stated; the manual's Part II "is the reference description of the language" [13]. |
| 2 | Level of abstraction | In the project's words: "An industrial-strength functional programming language with an emphasis on expressiveness and safety" [15]. "Though all examples so far were written in purely applicative style, OCaml is also equipped with full imperative features." [13] Whole-collection work is in the standard library: "map f a applies function f to all the elements of a, and builds an array with the results returned by f" [13]. The pages read do not say whether the language separates expressions from statements, and state no algebraic laws. |
| 3 | Paradigms, execution, typing | The manual says "OCaml is a functional language" [13] and also names imperative features [13] and object-oriented features [13]. "The bytecode compiler generates small, highly portable executables blazingly fast; the native code compiler produces highly-efficient machine code." [15] The toplevel "compiles them on the fly, executes them, and prints the outcome of evaluation." [13] Checking: "OCaml's lightweight but highly expressive type system catches more bugs at compile time" [15]; the words "statically typed" and "strongly typed" were not found in the manual. Inference is used throughout [13], but the pages read do not classify it as local or global. |
| 5 | Where it is used and why | "The language has found significant adoption in industry for applications ranging from static analysis tools, compilers, financial systems, and web development." [14] See also Importance then and now. |
| 7 | Ecosystem | "Between Opam, a popular package manager; Utop, a powerful interactive REPL; and odoc, an easy-to-use documentation generator, OCaml programmers have access to a complete, modern developer experience." [15] Governance: "The OCaml Compiler team, responsible for the development and maintenance of the language, the standard library, and the compiler tools." [17] |
| 8 | Teaching value | Our reading: modules and signatures, not classes, hide a representation in the manual's own example [13]. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | "The declaration of a variant type lists all possible forms for values of that type." [13] |
| E2 Extension | Not stated by official sources in the pages read. |
| E3 Domain modeling | Not stated by official sources in the pages read. |
| E4 Information hiding | The unit is the module with a signature. "Similarly, it makes the queue type abstract (by not providing its actual representation as a concrete type). This ensures that users of the Fifo module cannot violate data structure invariants that operations rely on" [13]. Private types also exist [13]. Visibility keywords for modules: not stated by official sources; the signature is the filter. |
| E5 Notation | "These symbols are parsed as prefix and infix operators inside expressions, but otherwise behave like normal identifiers." [13] Whole-array operations are library functions [13]; no element-wise array operators were found. |
| E6 Concurrency | "OCaml distinguishes between concurrency and parallelism and provides distinct mechanisms for expressing them." [13] "Domains are the units of parallelism in OCaml." [13] Named state and concurrency combine; the manual says: "For mutable data structures such as reference cells, arrays and mutable record fields, programmers should avoid data races." [13] |
| E7a Growing: vocabulary | User-defined operators on user types: yes [13]. Generics: yes; "Functors let you create parameterized modules" [13], and polymorphic functions [13]. Value types: not stated by official sources; `unboxed` is an optimization attribute for one-field types, not a general by-value type [13]. |
| E7b Growing: rules of meaning | No in-language macro system is stated. "Extension nodes are generic placeholders in the syntax tree." [13] They are expanded by external `-ppx` rewriters [13]. Binding operators let a program define `let*`-style syntax [13]. |
| E8 Price and escape hatches | Safety is the default: "catches more bugs at compile time" [15]. Escape hatches: user-defined primitives written in C [13], and the compiler flag `-unsafe`: "Programs compiled with -unsafe are therefore slightly faster, but unsafe: anything can happen if the program accesses an array or string outside of its bounds." [13] |

**Scale of evidence:** reference-text cells come from the manual [13]
(release 5.5), the OCaml.org pages [14] [15] [17] and the license file [16],
read 2026-11-30. Eight of the
25 concept cells are "not stated by official sources".

**Insights**

1. The manual points to modules, not classes, for everyday structure:
   "Object-oriented features are used much less frequently in OCaml than in
   those languages. OCaml has alternatives that are often more appropriate,
   such as modules and functors." [13]
2. Effect handlers are a language feature for control flow: "Effect handlers
   are a generalization of exception handlers and enable non-local
   control-flow mechanisms such as resumable exceptions, lightweight threads,
   coroutines, generators and asynchronous I/O to be composably expressed."
   [13] Our reading: resumable control is reachable here without a separate
   async keyword.
3. "Subtyping is never implicit." [13] "Be aware that subtyping and
   inheritance are not related." [13] Our reading: a reader with an
   object-oriented background should not assume that subtyping means
   inheritance here.

**Use it when / avoid it when:** use it for "An industrial-strength
functional programming language with an emphasis on expressiveness and
safety" [15]. The project states no avoid-when sentence. The closest sourced
limit is about shared memory: "While these models are difficult to program
against directly, the OCaml memory model provides recipes that retain the
simplicity of sequential reasoning." [13]

## Sources

1. The history of OCaml. OCaml.org. <https://ocaml.org/history> (accessed 2026-11-11)
2. The OCaml Manual, release 5.5, contents. Xavier Leroy, Damien Doligez, Alain Frisch, Jacques Garrigue, Didier Rémy, Jérôme Vouillon. Inria. <https://ocaml.org/manual/5.5/index.html> (accessed 2026-11-11)
3. The core language, chapter 1 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/coreexamples.html> (accessed 2026-11-11)
4. Objects in OCaml, chapter 3 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/objectexamples.html> (accessed 2026-11-11)
5. Native-code compilation (ocamlopt), chapter 16 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/native.html> (accessed 2026-11-11)
6. The toplevel system or REPL (`ocaml`), chapter 14 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/toplevel.html> (accessed 2026-11-11)
7. The standard library, chapter 30 of The OCaml Manual, release 5.5. Inria. <https://ocaml.org/manual/5.5/stdlib.html> (accessed 2026-11-11)
8. OCaml 5.0.0 release notes. OCaml.org. <https://ocaml.org/releases/5.0.0> (accessed 2026-11-11)
9. OCaml 5.5.2 release notes. OCaml.org. <https://ocaml.org/releases/5.5.2> (accessed 2026-11-11)
10. Homebrew formula `ocaml` (version 5.5.2, license LGPL-2.1-only with the OCaml linking exception). Homebrew. <https://formulae.brew.sh/formula/ocaml> (accessed 2026-11-11)
11. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-11)
12. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
13. The OCaml system: Documentation and user's manual, release 5.5 (plain-text edition). Xavier Leroy, Damien Doligez, Alain Frisch, Jacques Garrigue, Didier Rémy, Jérôme Vouillon. Inria. <https://ocaml.org/releases/5.5/ocaml-5.5-refman.txt> (accessed 2026-11-30)
14. A History of OCaml. OCaml.org. <https://ocaml.org/history> (accessed 2026-11-30)
15. Welcome to a World of OCaml (home page). OCaml.org. <https://ocaml.org/> (accessed 2026-11-30)
16. LICENSE of the OCaml compiler repository. <https://raw.githubusercontent.com/ocaml/ocaml/trunk/LICENSE> (accessed 2026-11-30)
17. Governance. OCaml.org. <https://ocaml.org/governance> (accessed 2026-11-30)
