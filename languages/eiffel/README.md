# Eiffel

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** object-oriented [1], built around Design by Contract [1]: each
routine states its preconditions, postconditions and the class invariant.

See also: [paradigms](../../docs/paradigms.md#object-oriented)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Gobo Eiffel 26.03 (gec, Homebrew bottle) | ✅ |

## History

Eiffel was designed in 1985 by Bertrand Meyer, the principal designer of its
first versions, with Jean-Marc Nerson. The first implementation came from
Interactive Software Engineering Inc. (now Eiffel Software) and was released
commercially in 1986 [1]. Meyer's method of software construction, and the
notation that supports it, is the core of the language [1].

The language was first described in technical documents from Eiffel Software,
which became Meyer's book *Eiffel: The Language* (1990–1991). The two editions
of *Object-Oriented Software Construction* (1988 and 1997) also describe its
concepts [1]. Other implementations followed, among them Eiffel/S, Visual
Eiffel, EiffelStudio, Eiffel Envision and SmartEiffel [1]. ECMA International
standardized the language as ECMA-367: first edition June 2005, second
edition June 2006 [1].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 1985 | Eiffel designed (Meyer, with Nerson) | [1] |
| 1986 | First implementation released commercially by Interactive Software Engineering | [1] |
| 1988 | First edition of *Object-Oriented Software Construction* | [1] |
| 1990–1991 | Meyer's *Eiffel: The Language* | [1] |
| 1997 | Second edition of *Object-Oriented Software Construction* | [1] |
| 2005 | ECMA-367 first edition (June) | [1] |
| 2006 | ECMA-367 second edition (June) | [1] |
| 2026 | Gobo Eiffel 26.10 is released (2026-10-19) | [4] |

## Market usage today

ECMA-367 (2006) states that Eiffel is used across industry, including banking
and finance, defense and aerospace, health care, networking and
telecommunications, computer-aided design and game programming [1]. That is a
2006 statement. No current usage survey lists Eiffel, so this page gives no
newer usage figure.

## Importance then and now

Design by Contract is the language's best-known idea. The standard calls it
"the centerpiece of the Eiffel method": clients and suppliers (callers and
routines) agree on obligations made explicit by assertions [1]. The cli program
here uses a precondition (`require`), a postcondition (`ensure`) and a labeled
assertion so that a reader can see the three roles [1].

## Comparing the categories

Only the `cli` category is implemented. The program is a single class with
one creation routine. The language standard defines the language; it does not
define a window or web framework, so this repository adds neither.

## Why there is no desktop version

No desktop version is implemented. The standard describes the language, not a
GUI library, and this repository does not add one for Eiffel.

## Why there is no web version

No web version is implemented, for the same reason: the standard does not
define a web framework, and this repository does not add one for Eiffel.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The language facts come from ECMA-367, the Eiffel standard
[1]; its general description (chapter 7) is informative and its language
definition is chapter 8. The standard does not cover concurrency, so those
cells come from the Eiffel Software documentation on eiffel.org and are
marked as such: the Eiffel Tutorial pages [10] [11] [12] [13], the
expression-language note [14], the concurrency and SCOOP pages [15] [16],
the package-repository page [17], the EiffelBase array class [18], the
site purpose page [19] and the assertion pages
[20]. The compiler facts come from the Gobo project: its site [2], the
Homebrew formula [3], the release page [4], the compiler documentation
[5] [6] [7] [8] and the repository page [9]. "Not stated" means "not
found in the pages read".

**Good for:** mission-critical systems in which programmer productivity and product quality matter, in the standard's words: "Eiffel is particularly suited for mission-critical developments in which programmer productivity and product quality are essential." [1] Guide: [Software engineering, from simple to complex](../../docs/which-language.md#software-engineering-from-simple-to-complex).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "The principal designer of the first versions of the language was Bertrand Meyer." [1] "Other people closely involved with the original definition included Jean-Marc Nerson." [1] "Eiffel was originally designed, as a method of software construction and a notation to support that method, in 1985." [1] "The first implementation, from Eiffel Software (then Interactive Software Engineering Inc.), was commercially released in 1986." [1] Standard: "The text of this Second Edition is identical to the text of the ISO standard." [1] "which has approved it as the ISO standard 25436." [1] Compiler used here: the Homebrew formula lists "stable ✅ 26.03" [3]; the newest release read is "Gobo Eiffel 26.10" [4]. License of the compiler: "License: MIT" [3] The standard states no license for the language. |
| 2 | Level of abstraction | "The expanded class POINTER describes addresses of data beyond the control of Eiffel systems." [1] State lives in variables and loops exist: "An entity such as acc that programs can directly modify is called a variable." [1] "The effect of a Loop is the effect of executing the Compound of its Initialization, then its Loop_body." [1] Jumps are left out: "No goto instructions or similar control structures (break, exit, multiple-exit loops) which break the simplicity of the control flow and make it harder or impossible to reason about the software" [10] Whole-collection operations are in the library: "Here you can use a single iteration routine of LIST and similar classes of EiffelBase, do_all , for both purposes" [12] For arrays: "Apply action to every item, from first to last." [18] Instructions and expressions are kept apart: "No side-effect expression operators (such as +=) confusing computation and modification." [10] The pages read state no algebraic laws; the laws stated are contracts. |
| 3 | Paradigms, execution, typing | "Object-oriented design is the construction of software systems as structured collections of abstract data type implementations, or "classes"." [1] The compiler used here aims to be "compliant with the ECMA Eiffel standard" [5]. Compiled by that compiler: "gec translates your Eiffel programs into C code." [6] "This C code is then passed to a back-end C compiler to generate an executable." [6] Typing: "Eiffel is strongly typed for readability and reliability." [1] Checked before running: "Static typing means that the compiler makes sure there is at least one such version." [1] Checked while running too: "It is possible to check at run time whether the type of an object conforms to a certain expectation, for example if the object comes from a database or a network." [10] Type inference is not stated in the standard; the expression-language note lists it among extensions that "have been proposed." [14] Conversions between types are declared: "This can be done through a safe Eiffel type conversion mechanism called convertibility." [13] |
| 5 | Where it is used and why | "Eiffel today is used throughout the world for industrial applications in banking and finance, defense and aerospace, health care, networking and telecommunications, computer-aided design, game programming, and many other application areas." [1] This is a statement from 2006. "In addition, Eiffel is a popular medium for teaching programming and software engineering in universities." [1] Adoption figures: not stated by official sources. |
| 7 | Ecosystem | Package manager: "IRON provides an easy-to-use facility for using and sharing packages of quality Eiffel components, automating many of the tasks involved." [17] IRON belongs to the EiffelStudio tools, not to Gobo. Standard library: "The Kernel Library, providing essential abstractions, is standardized across implementations." [10] Gobo ships its own libraries: "Gobo Eiffel already consists of nineteen Eiffel libraries:" [9] Community: "In 2002 Ecma International formed Technical Group 4 (Eiffel) of Technical Committee 39 (Programming and Scripting Languages), known as TC39-TG4." [1] "Eiffel.org is independent from any organization, commercial entity, or single person." [19] The Gobo site says: "ECMA Eiffel standard committee member since 2002." [2] |
| 8 | Teaching value | Our reading: a student sees that the class is the only module and that hiding is chosen feature by feature [10], that a contract (`require`, `ensure`) is part of the routine [1], that variants of a data type come from inheritance and not from a union type [10], and that concurrency is a separate model, SCOOP, outside the standard [15], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of places edited. Related, for a change of representation: "Choosing between these techniques is the business of class ACCOUNT, not anybody else's." [1] "Because such implementation choices are often changed over the lifetime of a project, it is essential to protect clients against their effects." [1] |
| E2 Extension | Adding a case is open: "Redefinition, polymorphism and dynamic binding support a development mode in which every module is open and incremental." [1] Not stated by official sources whether a forgotten case is found before run time in general; for deferred classes: "You may not instantiate a deferred class" [1]. |
| E3 Domain modeling | Modeling is named as a use: "At the analysis stage, deferred classes describe not software objects, but objects from the external reality's model" [1] "The Eiffel mechanisms are just as attractive for such modeling." [1] |
| E4 Information hiding | "The basic modular unit, called the class, describes one implementation of an abstract data type" [1] "An Eiffel system is made entirely of classes, serving as the only module mechanism." [10] "A class describes a data structure, accessible to clients through an official interface comprising some of the class features." [1] "Each class author decides, for each feature, whether it is available to all client classes, to specific clients only, or just for internal purposes." [10] "Otherwise the feature is available only to NONE. It is then said to be secret." [1] |
| E5 Notation | "focusing on readability, not overwhelming the reader with symbols, and using simple keywords, each based on a single English word" [1] "These techniques make it possible to use well-established conventions of mathematical notation and traditional programming languages in full application of object-oriented principles." [1] "At most one feature per class may have a bracket alias." [1] Arrays: "A synonym is infix "@" , so that you may also write more tersely, for the same result, my_array @ 25 ." [11] Whole-array operators beyond item-by-item iteration: not stated by official sources. |
| E6 Concurrency | The standard does not describe concurrency. The model on eiffel.org is SCOOP: "Eiffel offers a higher-level mechanism: SCOOP (Simple Concurrent Object-Oriented Programming), which greatly simplifies the writing of concurrent applications and avoids many of the typical pitfalls of concurrency such as "data races"." [15] "One of the key ideas in SCOOP is to prohibit simultaneous access to shared memory." [16] "In SCOOP you are guaranteed that a data race, meaning a read and write access to the same memory with nondeterministic ordering, can never happen." [16] Threads are the lower level: "Thread libraries are at a lower level of abstraction than modern programming languages, requiring you to manage the interaction of threads manually through such techniques as mutual exclusion semaphores." [15] Compiler used here: SCOOP is enabled by a setting [6], with one stated gap: "SCOOP using preconditions as wait conditions is not supported yet" [7] |
| E7a Growing: vocabulary | User-defined operators: yes: "A feature is an operator feature if its Extended_feature_name fn includes an Operator alias" [1] Generics: yes: "To make a class generic is to give it formal generic parameters representing arbitrary types" [1] Value types: yes: "A type T is expanded if and only if it is not a Formal_generic_name and the base class of its deanchored form is an expanded class." [1] User words like primitives: "Every type is based on a class, including basic types such as integer, boolean, real, character, string, array." [10] |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated. The word "macro" appears only for types: "It reflects the role of anchoring as what programmers might call a macro mechanism, a notational convenience to define types in terms of others." [1] |
| E8 Price and escape hatches | Checking contracts is a choice: "The implementation provides several levels of assertion monitoring: preconditions only, postconditions etc." [1] "no : assertions have no run-time effect." [20] Escape hatch: "Eiffel is a "pure" O-O language, not a hybrid between object principles and earlier approaches such as C, and at the same time an open framework for combining software written in various languages." [1] Speed is stated as a goal: "The language enables implementors to produce high efficiency compilers, so that systems developed with Eiffel may run under speed and space conditions similar to those of programs written in lower-level languages traditionally focused on efficient implementation." [1] For the compiler used here: "--finalize Compile with optimizations turned on." [6] "Note that no effort has been made yet to optimize the generated C code." [8] "User-defined expanded classes creation procedure `default_create` is not called" [7] |

**Scale of evidence:** every cell comes from ECMA-367, the Eiffel Software
documentation on eiffel.org and the Gobo project pages listed above, read
2026-12-02. Nine of the 25 concept cells are "not stated by official
sources". Concurrency (SCOOP) is documented by Eiffel Software, not by the
standard.

**Insights**

1. "No union types (or record type with variants), which force the explicit enumeration of all variants; in contrast, inheritance is an open mechanism which permits the addition of variants at any time without changing existing code." [10]
   Our reading: where other languages use a tagged variant type, Eiffel uses a class and its descendants.
2. "SCOOP is classified as a message passing concurrency model, because there is no shared memory." [16]
   Our reading: Eiffel's concurrency is a separate model with regions, described outside the standard.
3. "no : assertions have no run-time effect." [20]
   Our reading: contracts are part of the program text, but whether they are checked when it runs is a build setting.

**Use it when / avoid it when:** use it for mission-critical systems:
"Eiffel is particularly suited for mission-critical developments in which
programmer productivity and product quality are essential." [1] The standard
and the compiler pages state no non-goal; the closest limit of the compiler
used here is: "SCOOP using preconditions as wait conditions is not supported
yet" [7].

## Sources

1. ECMA-367, *Eiffel: Analysis, Design and Programming Language*, 2nd edition, June 2006. ECMA International. <https://www.ecma-international.org/wp-content/uploads/ECMA-367_2nd_edition_june_2006.pdf> (accessed 2026-11-10)
2. Gobo Eiffel. <https://www.gobosoft.com/> (accessed 2026-11-10)
3. Homebrew formula `gobo` (version 26.03, license MIT). <https://formulae.brew.sh/formula/gobo> (accessed 2026-11-10)
4. Gobo Eiffel 26.10, GitHub release, published 2026-10-19. Gobo Eiffel project. <https://github.com/gobo-eiffel/gobo/releases/tag/gobo-26.10> (accessed 2026-11-20)
5. Gobo Eiffel Compiler (gec) documentation. Gobo Eiffel project. <https://www.gobosoft.com/eiffel/gobo/tool/gec/doc/index.html> (accessed 2026-12-02)
6. Using gec. Gobo Eiffel Compiler documentation. <https://www.gobosoft.com/eiffel/gobo/tool/gec/doc/usage.html> (accessed 2026-12-02)
7. Limitations of gec. Gobo Eiffel Compiler documentation. <https://www.gobosoft.com/eiffel/gobo/tool/gec/doc/limitations.html> (accessed 2026-12-02)
8. Future Work. Gobo Eiffel Compiler documentation. <https://www.gobosoft.com/eiffel/gobo/tool/gec/doc/future.html> (accessed 2026-12-02)
9. Gobo Eiffel project (repository page). GitHub. <https://github.com/gobo-eiffel/gobo> (accessed 2026-12-02)
10. ET: General Properties. Eiffel Tutorial, eiffel.org. <https://www.eiffel.org/doc/eiffel/ET-_General_Properties> (accessed 2026-12-02)
11. ET: Genericity and Arrays. Eiffel Tutorial, eiffel.org. <https://www.eiffel.org/doc/eiffel/ET-_Genericity_and_Arrays> (accessed 2026-12-02)
12. ET: Agents. Eiffel Tutorial, eiffel.org. <https://www.eiffel.org/doc/eiffel/ET-_Agents> (accessed 2026-12-02)
13. ET: Other Mechanisms. Eiffel Tutorial, eiffel.org. <https://www.eiffel.org/doc/eiffel/ET-_Other_Mechanisms> (accessed 2026-12-02)
14. Eiffel as an expression language. eiffel.org. <https://www.eiffel.org/doc/eiffel/Eiffel_as_an_expression_language> (accessed 2026-12-02)
15. Concurrency. eiffel.org, Solutions and Libraries. <https://www.eiffel.org/doc/solutions/Concurrency> (accessed 2026-12-02)
16. Regions and Processors. SCOOP documentation, eiffel.org. <https://www.eiffel.org/doc/solutions/Regions_and_Processors> (accessed 2026-12-02)
17. IRON: Eiffel package repository. eiffel.org. <https://www.eiffel.org/doc/solutions/IRON-_Eiffel_package_repository> (accessed 2026-12-02)
18. EiffelBase class ARRAY, flat contract view. eiffel.org. <https://www.eiffel.org/files/doc/static/trunk/libraries/base/array_flatshort.html> (accessed 2026-12-02)
19. Purpose. eiffel.org. <https://www.eiffel.org/purpose> (accessed 2026-12-02)
20. ET: Design by Contract (tm), Assertions and Exceptions. Eiffel Tutorial, eiffel.org. <https://www.eiffel.org/doc/eiffel/ET-_Design_by_Contract_%28tm%29%2C_Assertions_and_Exceptions> (accessed 2026-12-02)
