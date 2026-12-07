# TypeScript

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** multi-paradigm, object-oriented. JavaScript is described by
its standard as "an object-oriented programming language" [2], and
TypeScript programs can mix objects, functions, and plain statements in the
same way. On top of JavaScript, TypeScript adds optional static type
checking: its creators call it "a superset of JavaScript that combines type
checking and static analysis, explicit interfaces, and best practices into a
single language and compiler", and "types are optional" [1]. A Hello World needs no class and no `main` function, as in
[Node.js](../node/README.md).

See also: [paradigms](../../docs/paradigms.md#every-language-and-its-paradigm)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with
the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Node.js + TypeScript 7.0.2 (`tsc`) | ✅ |
| web | [web/](web/) | Node.js + TypeScript 7.0.2 (`tsc`), `node:http` | ✅ |

## History
TypeScript was announced on 2012-10-01 by Microsoft. The announcement
describes "a new programming language that solves a very specific problem
– getting JavaScript development to scale" and links to an "early preview"
download, the language specification, and the source of the compiler [1].
The compiler was published under the Apache 2.0 license, and the language
specification under the Open Web Foundation Final Specification Agreement
[1]. Anders Hejlsberg presented the language in the introductory video
that the announcement links [1]. Hejlsberg is a "Microsoft Technical
Fellow and lead architect of TypeScript" [3].

The design goal was that "all JavaScript code is already TypeScript
code": types are optional, and the compiler erases the annotations and
writes standard JavaScript [1]. TypeScript 1.0 followed on 2014-04-02 [4].
Version 2.0 (2016-09-22) added the `--strictNullChecks` mode, which is
opt-in because it breaks existing code [5]. Version 5.0 appeared on
2023-03-16 [6].

On 2025-03-11 Hejlsberg announced "a native port of the TypeScript
compiler and tools", with the goal of cutting most build times by "10x"
[3]. TypeScript 6.0 (2026-03-23) was "the last release based on the
current JavaScript codebase" [7]. TypeScript 7.0 (2026-07-08) is the native
version, written in Go, and it provides the `tsc` command [8].

Node.js can run TypeScript files without a compiler since type stripping
arrived in v22.6.0. Type stripping replaces the type syntax with
whitespace and does no type checking [9].

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 2012-10-01 | Microsoft announces TypeScript with an early preview, the language specification, and the compiler source | [1] |
| 2014-04-02 | TypeScript 1.0 | [4] |
| 2016-09-22 | TypeScript 2.0: `--strictNullChecks` | [5] |
| 2023-03-16 | TypeScript 5.0 | [6] |
| 2025-03-11 | Anders Hejlsberg announces the native port of the compiler | [3] |
| 2025-11-11 | Node.js 25.2.0: type stripping is stable (also in 24.12.0) | [9][13] |
| 2026-03-23 | TypeScript 6.0, the last release on the JavaScript codebase | [7] |
| 2026-07-08 | **TypeScript 7.0 (used here)**: native compiler, `tsc` | [8] |

## Market usage today
Every number below has its year and source. They change every year.

- **Stack Overflow Developer Survey 2026:** 43.8% of all respondents used
  TypeScript (6,171 of 14,099) in the programming languages question.
  JavaScript was used by 62.0% [10].
- **TIOBE Index, November 2026:** TypeScript is ranked 41st with a rating
  of 0.26% [11].

## Importance then and now
- **Then (2012):** JavaScript left the browser, and "applications of
  unprecedented size" were written in it [1]. TypeScript offered type
  checking and tooling for those programs without leaving JavaScript [1].
- **Now:** the TypeScript home page calls it "JavaScript with syntax for
  types" [12] and the Stack Overflow survey 2026 counts 43.8% of
  respondents as users [10]. The compiler itself moved to native code in
  version 7.0 [8].

## Comparing the categories
| | [`cli`](cli/) | [`web`](web/) |
|---|---|---|
| Lines of TypeScript (no comments, no blank lines) | 2 | 9 |
| Library | none (`console` is a Node.js global) | `node:http`, built into Node.js |
| Packages installed | `typescript`, `@types/node` | the same two |
| Build step | `tsc -p .` | `tsc -p .` |
| What Node.js runs | `build/hello.js` | `build/server.js` |
| Who owns the loop | nothing is scheduled, so the program exits after `console.log` | Node.js's event loop, kept alive by the listening server |
| Output | text on stdout | HTML from the server |

Each folder has its own `package.json`, lock file, and `node_modules/`
(34 MB on macOS Intel, measured with `du -sh` on 2026-11-11).

What stays the same: both versions have a compile step, both run as
JavaScript on Node.js, and both use the same compiler settings. Compare
[Node.js](../node/README.md), where no version has a compile step.

## Why there is no desktop version
TypeScript compiles to JavaScript [12], so a desktop window needs a
JavaScript framework such as Electron, which the
[Node.js desktop](../node/desktop/README.md) version already shows; a
TypeScript version would repeat it with an added compile step.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The TypeScript facts come from the TypeScript Handbook
[14], the project README [25], the project's design-goals page [26] and
the npm registry entry [27]. The Handbook says of itself that it "is not a
complete language specification" [14], and TypeScript is a superset of
JavaScript, so many facts that belong to JavaScript are not stated in
TypeScript's own pages; those cells say so, and the Node.js profile has the
ECMAScript facts. The design-goals page was last edited in 2020.  The
[comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** JavaScript code that needs types and editor support. The home page says: "TypeScript is a strongly typed programming language that builds on JavaScript, giving you better tooling at any scale." [12] It also says the code "converts to JavaScript, which runs anywhere JavaScript runs" [12]. Guide: [Software engineering, from simple to complex](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Web back end](../../docs/which-language.md#web-back-end).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | Announced by Microsoft on 2012-10-01; Anders Hejlsberg presented it (see History) [1]. Current version: 7.0.2 [27]. License: "Apache-2.0" [27]. Standard: none stated; the Handbook is "not a complete language specification" [14]. |
| 2 | Level of abstraction | The design goals say TypeScript should "Impose no runtime overhead on emitted programs." [26] It "compiles to readable, standards-based JavaScript" [25], and "Type annotations never change the runtime behavior of your program." [15] Variables keep JavaScript's assignment: "const is an augmentation of let in that it prevents re-assignment to a variable" [23]. The pages read do not describe whole-collection operations, an expression and statement split, or algebraic laws; not stated by official sources. |
| 3 | Paradigms, execution, typing | Source is transpiled to JavaScript: "TypeScript code converts to JavaScript, which runs anywhere JavaScript runs" [12]. "The goal of TypeScript is to be a static typechecker for JavaScript programs" [14]. The home page says "TypeScript is a strongly typed programming language that builds on JavaScript" [12], while the Handbook says the type system "is said to not be "sound"" [21]; we report both. The type system is structural [16]. Local inference: "there are several places where type inference is used" [22]. |
| 5 | Where it is used and why | "TypeScript adds optional types to JavaScript that support tools for large-scale JavaScript applications for any browser, for any host, on any OS." [25] See also Importance then and now. |
| 7 | Ecosystem | "TypeScript is available as a package on the npm registry available as "typescript"." [24] The project adds no standard library: its non-goals include "Provide additional runtime functionality or libraries." [26] A dedicated governance page: not stated by official sources. |
| 8 | Teaching value | Our reading: types are a separate step from running the program, since "Type annotations never change the runtime behavior of your program." [15] |
| 9 | Hello World | [cli](cli/) and [web](web/) implementations (see Implementations).  |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources in the pages read. |
| E2 Extension |  Discriminated unions are in the Handbook: "TypeScript considers that to be a discriminated union, and can narrow out the members of the union." [17] |
| E3 Domain modeling | Not stated by official sources in the pages read. |
| E4 Information hiding | The module is a file: "any file containing a top-level import or export is considered a module" [20]. Classes have `public`, `protected` and `private`; "The default visibility of class members is public." [19] Our reading of the Handbook's class page: TypeScript `private` is a compile-time check only. |
| E5 Notation | No user-defined operators are stated; not stated by official sources. Arrays are typed as `number[]` or `Array<number>`, and tuples exist [16].  |
| E6 Concurrency | Not stated by TypeScript: the project does not provide a runtime, and its non-goals include "Provide additional runtime functionality or libraries." [26]  |
| E7a Growing: vocabulary | User-defined operators on user types: not stated by official sources. Generics: yes, "being able to create a component that can work over a variety of types rather than a single one" [18]. Value types: not stated by official sources. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated in the pages read. |
| E8 Price and escape hatches | The design goals reject soundness: a non-goal is to "Apply a sound or "provably correct" type system. Instead, strike a balance between correctness and productivity." [26] Escape hatches: "a special type, any, that you can use whenever you don't want a particular value to cause typechecking errors" [16], and type assertions [16]. Another non-goal: "Aggressively optimize the runtime performance of programs." [26] |

**Scale of evidence:** reference-text cells come from [14], [15], [16], [17],
[18], [19], [20], [21], [22], [23], [12], [24], [25], [26] and [27] (read
2026-11-30).
Fourteen of the 25 concept cells are "not stated by official sources" in
TypeScript's own pages.

**Insights**

1. "Type annotations never change the runtime behavior of your program." [15]
   Our reading: the checking lives only in the compile step. 
2. The design goals say the type system is not meant to be sound [26], and
   the Handbook says the same [21]. 
3. TypeScript adds no runtime [26], so threads, channels and operators on
   user types are not stated in its own pages. Our reading: they depend on
   the host .

**Use it when / avoid it when:** use it for large JavaScript code bases:
"TypeScript is a language for application-scale JavaScript." [25] Avoid it
when you need a sound type system or run-time type information: the design
goals list as non-goals "Apply a sound or "provably correct" type system."
and "Add or rely on run-time type information in programs" [26]. The
project states no avoid-when sentence; these non-goals are the closest
sourced limit.

## Sources

1. TypeScript: JavaScript Development at Application Scale. Microsoft, 2012-10-01 (archive of an MSDN blog). <https://learn.microsoft.com/en-us/archive/blogs/somasegar/typescript-javascript-development-at-application-scale> (accessed 2026-11-11)
2. ECMAScript Language Specification (Overview). Ecma TC39. <https://tc39.es/ecma262/> (accessed 2026-11-11)
3. A 10x faster TypeScript. Anders Hejlsberg, TypeScript blog, 2025-03-11. <https://devblogs.microsoft.com/typescript/typescript-native-port/> (accessed 2026-11-11)
4. Announcing TypeScript 1.0. TypeScript blog, 2014-04-02. <https://devblogs.microsoft.com/typescript/announcing-typescript-1-0/> (accessed 2026-11-11)
5. Announcing TypeScript 2.0. TypeScript blog, 2016-09-22. <https://devblogs.microsoft.com/typescript/announcing-typescript-2-0/> (accessed 2026-11-11)
6. Announcing TypeScript 5.0. TypeScript blog, 2023-03-16. <https://devblogs.microsoft.com/typescript/announcing-typescript-5-0/> (accessed 2026-11-11)
7. Announcing TypeScript 6.0. TypeScript blog, 2026-03-23. <https://devblogs.microsoft.com/typescript/announcing-typescript-6-0/> (accessed 2026-11-11)
8. Announcing TypeScript 7.0. TypeScript blog, 2026-07-08. <https://devblogs.microsoft.com/typescript/announcing-typescript-7-0/> (accessed 2026-11-11)
9. Modules: TypeScript. Node.js v26 Documentation. <https://nodejs.org/api/typescript.html> (accessed 2026-11-11)
10. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (accessed 2026-11-11)
11. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-11)
12. TypeScript: JavaScript with syntax for types (home page). Microsoft. <https://www.typescriptlang.org/> (accessed 2026-11-11)
13. Node.js 25.2.0 (Current). Node.js Blog, 2025-11-11. <https://nodejs.org/en/blog/release/v25.2.0> (accessed 2026-11-11)
14. The TypeScript Handbook (intro). Microsoft. <https://www.typescriptlang.org/docs/handbook/intro.html> (accessed 2026-11-30)
15. Handbook: The Basics. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/basic-types.html> (accessed 2026-11-30)
16. Handbook: Everyday Types. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/everyday-types.html> (accessed 2026-11-30)
17. Handbook: Narrowing. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/narrowing.html> (accessed 2026-11-30)
18. Handbook: Generics. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/generics.html> (accessed 2026-11-30)
19. Handbook: Classes. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/classes.html> (accessed 2026-11-30)
20. Handbook: Modules. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/modules.html> (accessed 2026-11-30)
21. Handbook: Type Compatibility. Microsoft. <https://www.typescriptlang.org/docs/handbook/type-compatibility.html> (accessed 2026-11-30)
22. Handbook: Type Inference. Microsoft. <https://www.typescriptlang.org/docs/handbook/type-inference.html> (accessed 2026-11-30)
23. Handbook: Variable Declaration. Microsoft. <https://www.typescriptlang.org/docs/handbook/variable-declarations.html> (accessed 2026-11-30)
24. Download TypeScript. Microsoft. <https://www.typescriptlang.org/download/> (accessed 2026-11-30)
25. microsoft/TypeScript README. Microsoft (GitHub). <https://raw.githubusercontent.com/microsoft/TypeScript/main/README.md> (accessed 2026-11-30)
26. TypeScript Design Goals (project wiki, last edited 2020-02-26). Microsoft (GitHub). <https://github.com/microsoft/TypeScript/wiki/TypeScript-Design-Goals> (accessed 2026-11-30)
27. npm registry metadata for `typescript` (latest). npm. <https://registry.npmjs.org/typescript/latest> (accessed 2026-11-30)
