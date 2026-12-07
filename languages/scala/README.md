# Scala

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** multi-paradigm: functional and object-oriented. The authors
describe Scala as a language that "fuses object-oriented and functional
programming in a statically typed programming language" [1]. The Scala 3
Book says that Scala is "an object-oriented programming (OOP) language" and
"a functional programming (FP) language" [2].

See also: [paradigms](../../docs/paradigms.md#functional)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | JDK 21, Scala 3.10.1 (`scalac`, `scala`) | ✅ |

## History
Martin Odersky and his group at the École Polytechnique Fédérale de Lausanne
(EPFL) designed Scala. The Scala project's history page says: "Scala was
designed from 2001 by Martin Odersky and his group at EPFL in Lausanne,
Switzerland." [3] A first public release followed in 2003, and a redesigned
version, Scala 2.0, was released in 2006 [3].

The language targets the Java Virtual Machine (JVM): Scala code runs on the
JVM [2]. The authors give the aim of the language in their overview paper:
Scala is "aimed at the construction of components and component systems",
and the paper postulates that a language can support components at scale by
unifying and generalizing object-oriented and functional programming [1].

The Scala 3 announcement dates the first commit of the Scala 3 project to
2012-12-06 [4]. The project announced "Scala 3 is
finally out" on 2021-05-14 [4]. Scala 3.10.1, the version used here, was
published on 2026-11-11 [5].

## Milestones
| Year | Milestone | Source |
|---|---|---|
| 2001 | Design of Scala starts at EPFL | [3] |
| 2003 | First public release | [3] |
| 2006 | Scala 2.0, a redesigned version | [3] |
| 2012 | First commit of the Scala 3 project (2012-12-06) | [4] |
| 2021 | Scala 3 announced as released (2021-05-14) | [4] |
| 2026 | Scala 3.10.1 published (2026-11-11), used by `cli/` | [5] |

## Market usage today
- Stack Overflow Developer Survey 2026: 2.2% of all respondents (309 of
  14,099) are listed as using Scala in the programming, scripting, and markup
  languages question [6].
- TIOBE Index, November 2026: Scala is in position 38, with a rating of
  0.34% [7].

## Importance then and now
When Scala appeared, its authors set out to join object-oriented and
functional programming in one statically typed language that runs on the
JVM [1][2][3]. Today the Scala project continues the language with Scala 3
releases such as 3.10.1 [5]. The market figures above show a language used
by a small share of developers [6][7].

## Comparing the categories
Only `cli` exists. It has one source file, `hello.scala`, that the Scala 3
compiler turns into JVM class files, and the `scala` command runs them.
Another JVM language is in [Kotlin](../kotlin/README.md) and
[Java](../java/README.md).

## Why there is no desktop version
There is no desktop version because this repository covers Scala with the
`cli` category only. The scope is a choice of this repository, not a limit of
the language: Scala code runs on the JVM [2], and the
[java/desktop-swing](../java/desktop-swing/) folder shows a desktop
program on the same platform.

## Why there is no web version
There is no web version because this repository covers Scala with the `cli`
category only. The scope is a choice of this repository, not a limit of the
language: Scala code runs on the JVM [2], and the [java/web](../java/web/)
folder shows a web program on the same platform.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Scala facts come from the Scala 3 Book [9] and the
Scala 3 Reference [10] on docs.scala-lang.org; where a reference page is
rendered by script, the Markdown source of the same page in the compiler
repository was read. The formal language specification was not read. The
[comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** busy websites and large data sets. The Scala 3 Book says: "the Scala language is used to power busy websites and analyze huge data sets." [9] Guide: [Web back end](../../docs/which-language.md#web-back-end), [Data and statistics](../../docs/which-language.md#data-and-statistics).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "Scala was designed from 2001 by Martin Odersky and his group at EPFL in Lausanne, Switzerland." [8] "In 2006, a second, redesigned version was released as Scala v 2.0." [8] Designers: see History [3]. Current version: "Scala Next currently 3.10.1" and "Scala LTS currently 3.9.0" [12]. License: Apache License, Version 2.0 [13]. Standard: none stated; a separate specification exists and was not read. |
| 2 | Level of abstraction | "Scala is considered a high-level language in at least two ways." [9] "First, like Java and many other modern languages, you don't deal with low-level concepts like pointers and memory management." [9] Variables can be mutable: "All the parameters of our example classes are defined as var fields, which means they are mutable" [9]. Whole-collection work is in the library: "They all work in a functional style, meaning that they return a new collection with the modified results." [9] The pages read do not say whether the language separates expressions from statements, and state no algebraic laws. |
| 3 | Paradigms, execution, typing | "The essence of Scala is the fusion of functional programming and object-oriented programming in a typed setting" [9]. "Scala code runs on the Java Virtual Machine (JVM)" [9]; "native executables can be built with Scala Native and GraalVM" [9]. "Scala is a statically-typed language, but thanks to its type inference capabilities it feels dynamic." [9] "Scala is considered to be a strong, statically-typed language" [9], a sentence the book attributes to a quoted author. The pages read do not classify inference as local or global. |
| 5 | Where it is used and why | "The name Scala comes from the word scalable, and true to that name, the Scala language is used to power busy websites and analyze huge data sets." [9] See also Importance then and now. |
| 7 | Ecosystem | "Install Scala with cs setup, the Scala installer powered by Coursier" [12]. Build tools are named in the documentation menu [9]; a package-manager page was not read. Governance: "The Scala community is moderated by the Moderation Team over all the official communication channels hosted by the Scala organisation." [14] |
| 8 | Teaching value | Our reading: the book prefers the Scala Future to the native Java Thread [9]. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | "Algebraic Data Types (ADTs) can be created with the enum construct" [9]. |
| E2 Extension | Not stated by official sources in the pages read. |
| E3 Domain modeling | Opaque types give "type abstraction without any overhead" [9]. |
| E4 Information hiding | Units are the package, the class with its companion object, and opaque type aliases [9]. "A companion class or object can access the private members of its companion." [9] A representation can be hidden: "The internal representations of ReadWrite and ReadOrWrite are identical, but this is not visible to the client" [10]. A full list of visibility levels was not read. |
| E5 Notation | "The extension method syntax can also be used to define operators." [10] Collection methods cover whole-collection work [9]; no whole-array operators in the language were found. |
| E6 Concurrency | "When you want to write parallel and concurrent applications in Scala, you can use the native Java Thread—but the Scala Future offers a more high level and idiomatic approach, so it's preferred, and covered in this chapter." [9] Whether the book warns about mutable state combined with futures: not stated in the sections read. |
| E7a Growing: vocabulary | User-defined operators on user types: yes [10]. Generics: yes, "Generic classes (or traits) take a type as a parameter within square brackets [...]." [9] Value types: not stated by official sources for user-defined structs; `AnyVal` types and opaque types are described [9]. |
| E7b Growing: rules of meaning | Macros are native: "Multi-stage programming in Scala 3 uses quotes '{..} to delay, i.e., stage, execution of code and splices ${..} to evaluate and insert code into quotes." [10] "`inline` is a new soft modifier that guarantees that a definition will be inlined at the point of use." [10] Contextual abstractions (givens, extension methods) are the other mechanism [9]. |
| E8 Price and escape hatches | What safety costs: not stated by official sources in general. For the experimental explicit-nulls option: "The new type system is unsound with respect to null." [10] Escape hatch: "You can use Java classes and libraries in your Scala applications, and you can use Scala code in your Java applications." [9] |

**Scale of evidence:** reference-text cells come from the Scala 3 Book [9],
the Scala 3 Reference [10] and the pages [8] [11] to [15], read 2026-11-30;
the formal specification was not read. Eight of the 25 concept cells are "not stated by
official sources".

**Insights**

1. "Scala is a statically-typed language, but thanks to its type inference
   capabilities it feels dynamic." [9] Our reading: short Scala code can look
   dynamically typed while the checks are static.
2. "Implicit conversions are defined by given instances of the
   `scala.Conversion` class." [10] Our reading: a conversion is written as a
   named given instance, so the code that allows it is simple to find.
3. The concurrency chapter names the Java thread and the Future, and no
   channel or STM type [9].

**Use it when / avoid it when:** use it for "A programming language that
scales with you: from small scripts to large multiplatform applications." [15]
The project states no avoid-when sentence. The closest sourced limit is for
an experimental option: "The new type system is unsound with respect to
null." [10]

## Sources

1. An Overview of the Scala Programming Language, Second Edition. Martin Odersky et al. École Polytechnique Fédérale de Lausanne (EPFL), Technical Report LAMP-REPORT-2006-001. <https://www.scala-lang.org/docu/files/ScalaOverview.pdf> (accessed 2026-11-11)
2. Scala 3 Book, "Scala features". Scala project. <https://docs.scala-lang.org/scala3/book/scala-features.html> (accessed 2026-11-11)
3. Scala's Prehistory. Scala project (archived site). <https://www.scala-lang.org/old/node/239> (accessed 2026-11-11)
4. Scala 3 is here! Anatolii Kmetiuk, Scala blog, 2021-05-14. <https://www.scala-lang.org/blog/2021/05/14/scala3-is-here.html> (accessed 2026-11-11)
5. Release 3.10.1. scala/scala3. GitHub. <https://github.com/scala/scala3/releases/tag/3.10.1> (accessed 2026-11-20)
6. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
7. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-11)
8. Scala's Prehistory. Scala project (old site). <https://www.scala-lang.org/old/node/239> (accessed 2026-11-30)
9. Scala 3 Book (pages: Scala Features, Why Scala 3, Domain Modeling Tools, Collections Methods, Concurrency, Control Structures, Opaque Types and others). Scala project. <https://docs.scala-lang.org/scala3/book/introduction.html> (accessed 2026-11-30)
10. Scala 3 Reference (pages: Extension Methods, Macros, Inline, Overload Resolution, Conversions, Opaque Types, Explicit Nulls and others). Scala project. <https://docs.scala-lang.org/scala3/reference/overview.html> (accessed 2026-11-30)
11. An Overview of the Scala Programming Language, Second Edition. Martin Odersky et al. EPFL, LAMP-REPORT-2006-001. <https://www.scala-lang.org/docu/files/ScalaOverview.pdf> (accessed 2026-11-30)
12. Download Scala. scala-lang.org. <https://www.scala-lang.org/download/> (accessed 2026-11-30)
13. LICENSE of the Scala 3 compiler repository. <https://raw.githubusercontent.com/scala/scala3/main/LICENSE> (accessed 2026-11-30)
14. Community. scala-lang.org. <https://www.scala-lang.org/community/> (accessed 2026-11-30)
15. The Scala Programming Language (home page). scala-lang.org. <https://www.scala-lang.org/> (accessed 2026-11-30)
