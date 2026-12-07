# Dart

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** object-oriented [1]

See also: [paradigms](../../docs/paradigms.md#object-oriented)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Dart SDK | ✅ |
| web | [web/](web/) | `dart:io` HttpServer | ✅ |
| desktop | [desktop/](desktop/) | Flutter 3.47.9 (macOS) | ✅ |
| mobile | [mobile-flutter/](mobile-flutter/) | Flutter 3.47.9 (Android) | ✅ |

## History

Lars Bak of the Dart team at Google introduced an early preview of Dart on 2011-10-10 as a class-based, optionally typed language for building web applications [2]. Its stated design goals were a structured yet flexible language for web programming, one that feels familiar and runs with high performance on all modern web browsers [2]. The first stable release, Dart 1.0, was published on 2013-11-14 [4].

Dart is also the language of Flutter, Google's UI toolkit for building mobile, web, desktop, and embedded apps from a single codebase [5]. Dart 2 was announced on 2018-02-22 as a reboot of the language, optimized for client-side development for web and mobile, with strong typing among its new features [6]. Dart 2.0 was released on 2018-08-07 [3].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 2011 | Early preview of Dart introduced (2011-10-10) | [2] |
| 2013 | Dart 1.0 released (2013-11-14) | [4] |
| 2018 | Dart 2 announced (2018-02-22); Dart 2.0 released (2018-08-07) | [6], [3] |
| 2021 | Dart 2.12 enables sound null safety by default (2021-03-03) | [3] |
| 2023 | Dart 3.0 released (2023-05-10) with records, patterns and class modifiers | [7] |

## Market usage today

Every number below has its date and source. They change every month.

- **TIOBE Index, November 2026:** Dart is #20 with a rating of 0.74% [8].
- **PYPL Index, November 2026:** Dart is #20 with a share of 0.49% [9].

## Importance then and now

Dart was introduced in 2011 as a language for structured web programming that runs on all modern web browsers [2]. Today the Flutter home page describes Flutter as "powered by Dart, a language optimized for fast apps on any platform" [5].

## Comparing the categories

The cli version (`dart hello.dart`) runs directly on the Dart VM and uses only `dart:core`. The web version uses `dart:io`, which provides networking capabilities including HTTP server support. Both use the same Dart SDK and the same compilation model: the `dart` command compiles to an intermediate kernel format and runs it on the VM. Neither version requires a separate build step or third-party packages.

The mobile version (`mobile-flutter`) is different. It is a Flutter app, so it
needs the Flutter SDK and the Android SDK, and `build.sh` packs the app into an
APK for Android [11]. The Dart code is still the same language. The screen is
built from Flutter widgets (`MaterialApp`, `Scaffold`, `Text`) instead of a
line of output or an HTTP response.

The desktop version (`desktop`) is the same kind of Flutter app, built into a
native macOS window instead of an APK. It needs Xcode, which `flutter build macos`
calls [12]. The folder holds only the macOS project, so it runs on a Mac only.
Flutter can also target Windows and Linux [10], but those need their own project
folders and toolchains (Visual Studio on Windows [13], GTK development packages on
Linux [14]), which are described in the
[desktop README](desktop/README.md#platform-notes) and not verified. Flutter is
phasing out Intel Macs, so the desktop folder pins Flutter 3.47.9 [15].

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Dart facts come from the language pages and the
overview on dart.dev [16] to [32], [36] and [38], from the SDK files
[33] [34], from the language specification page [35] and from the
announcement of 2011 [2]. The API reference was not read, so "not stated"
means "not found in the pages read". The
[comparison page](../../docs/expressiveness.md) puts this language next to the
others.

**Good for:** client apps for mobile, desktop and the web, in the project's words "a client-optimized language for developing fast apps on any platform" [16]. Guide: [Mobile and desktop apps](../../docs/which-language.md#mobile-and-desktop-apps).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "By Lars Bak, Software Engineer, Dart Team" [2], who wrote: "Today we are introducing an early preview of Dart, a class-based optionally typed programming language for building web applications." [2] The stable SDK on the read date is 3.14.2 [33]. License: the SDK license file says "Redistribution and use in source and binary forms, with or without modification, are permitted provided that the following conditions are met:" [34] Standard: "The Dart 3 language specification is in progress and not yet up to date for the current release and language features." [35] See History [2]. |
| 2 | Level of abstraction | "Managing memory: Dart uses a managed memory model, where unused memory is reclaimed by a garbage collector (GC)." [16] Variables can be reassigned: "If you never intend to change a variable, use final or const, either instead of var or in addition to a type." [22] The language names statements and expressions as separate categories: "Patterns are a syntactic category in the Dart language, like statements and expressions." [38] Whole-collection operators and laws for reasoning about programs: not stated by official sources. |
| 3 | Paradigms, execution, typing | "Dart is an object-oriented language with classes and mixin-based inheritance." [1] "Dart includes both a Dart VM with just-in-time (JIT) compilation and an ahead-of-time (AOT) compiler for producing machine code." [16] "Its web compilers translate Dart into JavaScript or WebAssembly." [16] "Although most type checks in Dart are static (compile-time), some type checks are dynamic (runtime)." [16] "Dart is strongly typed, type annotations are optional because Dart can infer types." [17] "The analyzer can infer types for fields, methods, local variables, and most generic type arguments." [18] |
| 5 | Where it is used and why | "Dart is a client-optimized language for developing fast apps on any platform." [16] "Dart also forms the foundation of Flutter." [16] Adoption figures: see Market usage today [8] [9]. |
| 7 | Ecosystem | "To get Dart packages, you use the pub package manager." [32] "The Dart team supports only the latest stable release of the SDK." [37] |
| 8 | Teaching value | Our reading: a student sees that every Dart program runs inside an isolate, a unit with its own memory and event loop [23], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/), [desktop](desktop/), [web](web/) and [mobile-flutter](mobile-flutter/) implementations (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of files edited. Searched the class and class-modifier pages. Sealed classes are named as a mechanism: "This allows you to create a switch over those subtypes that is statically ensured to be exhaustive." [19] |
| E2 Extension | "Exhaustiveness checking is a feature that reports a compile-time error if it's possible for a value to enter a switch but not match any of the cases." [28] For sealed classes: "This allows the compiler to alert you when a switch does not exhaustively handle all possible subtypes in its cases" [19]. |
| E3 Domain modeling | Variants are declared with the sealed modifier: "To create a known, enumerable set of subtypes, use the sealed modifier." [19] Records: "Records are an anonymous, immutable, aggregate type." [20] "Dart has built-in sound null safety. This means values can't be null unless you say they can." [16] |
| E4 Information hiding | The unit is the library: "Libraries not only provide APIs, but are a unit of privacy: identifiers that start with an underscore (_) are visible only inside the library." [24] "Dart uses underscores instead of access modifier keywords like public, protected, or private." [24] |
| E5 Notation | Whole-array operators: not stated by official sources; searched the overview, the language tour and the built-in types page. Users can define operators: "Most operators are instance methods with special names. Dart allows you to define operators with the following names:" [25] "Extensions can define not just methods, but also other members such as getter, setters, and operators." [36] |
| E6 Concurrency | "Instead of threads, all Dart code runs inside isolates." [23] "Isolates can only communicate to each other via message passing." [23] "No shared state between isolates means concurrency complexities like mutexes or locks and data races won't occur in Dart." [23] The page adds: "That said, isolates don't prevent race conditions all together." [23] |
| E7a Growing: vocabulary | User-defined operators: yes [25]. Generics: "Generics let you share a single interface and implementation between many types, while still taking advantage of static analysis." [26] Value types: not stated by official sources; the closest is "Records are real values; you can store them in variables, nest them, pass them to and from functions, and store them in data structures such as lists, maps, and sets." [20] User words look like built-in ones: "Extension methods add functionality to existing libraries." [36] |
| E7b Growing: rules of meaning | Macros: not stated by official sources; searched every language page listed above for "macro". |
| E8 Price and escape hatches | "Short-lived isolates are convenient to use, but require performance overhead to spawn new isolates and to copy objects from one isolate to another." [23] Escape hatches: "The Dart typing system is also flexible, allowing the use of a dynamic type combined with runtime checks, which can be useful during experimentation or for code that needs to be especially dynamic." [16] "Dart mobile, command-line, and server apps running on the Dart Native platform can use the dart:ffi library to call native C APIs, and to read, write, allocate, and deallocate native memory." [30] |

**Scale of evidence:** every cell comes from the dart.dev pages [16] to [32],
[36] and [38], the SDK files [33] [34], the specification page [35] and
the 2011 announcement [2], read 2026-12-01. The API reference was not read.
Eleven of the 25 concept cells are "not stated by official sources".

**Insights**

1. "Instead of threads, all Dart code runs inside isolates." [23] The page
   explains why: "shared-state concurrency is error prone and can lead to
   complicated code." [23] Our reading: concurrency in Dart is message passing
   first, so a student who knows threads and locks meets a different model.
2. "To create a known, enumerable set of subtypes, use the sealed modifier."
   [19] Combined with exhaustiveness checking [28], our reading is that a
   forgotten case in a switch over a sealed class is a compile-time error,
   not a run-time surprise.
3. "Although most type checks in Dart are static (compile-time), some type
   checks are dynamic (runtime)." [16] Our reading: Dart mixes both, so the
   word "static" alone does not describe it.
4. "Dart uses underscores instead of access modifier keywords like public,
   protected, or private." [24] Our reading: privacy is per library, not per
   class.

**Use it when / avoid it when:** use it for client apps, in the project's
words: "Dart is a client-optimized language for developing fast apps on any
platform." [16] The project states no avoid-when sentence. The closest
sourced limit is a platform note: "Only the Dart Native platform implements
isolates." [23]

## Sources

1. Classes. Dart Team, Google. <https://dart.dev/language/classes> (accessed 2026-11-20)
2. Dart: a language for structured web programming. Lars Bak, Google Code Blog, 2011-10-10. <https://web.archive.org/web/20121114043040/http://googlecode.blogspot.com/2011/10/dart-language-for-structured-web.html> (archived copy of the blog post, accessed 2026-11-17)
3. Dart SDK changelog. Dart Team, Google. <https://github.com/dart-lang/sdk/blob/main/CHANGELOG.md> (accessed 2026-11-20)
4. Dart 1.0: A stable SDK for structured web apps. Lars Bak, Dart News & Updates, 2013-11-14. <https://news.dartlang.org/2013/11/dart-10-stable-sdk-for-structured-web.html> (accessed 2026-11-17)
5. Flutter - Build apps for any screen. Google. <https://flutter.dev> (accessed 2026-11-20)
6. Announcing Dart 2: Optimized for Client-Side Development. Anders Thorhauge Sandholm, The Dart Blog, 2018-02-22. <https://dart.dev/blog/announcing-dart-2-optimized-for-client-side-development> (accessed 2026-11-17)
7. Announcing Dart 3. Michael Thomsen, The Dart Blog, 2023-05-10. <https://dart.dev/blog/announcing-dart-3> (accessed 2026-11-17)
8. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-20)
9. PYPL PopularitY of Programming Language index, November 2026. Pierre Carbonnelle. <https://pypl.github.io/PYPL.html> (accessed 2026-11-20)
10. Desktop support for Flutter. Flutter Team, Google. <https://docs.flutter.dev/platform-integration/desktop> (accessed 2026-11-20)
11. Build and release an Android app. Flutter Team, Google. <https://docs.flutter.dev/deployment/android> (accessed 2026-11-12)
12. Set up macOS development. Flutter Team, Google. <https://docs.flutter.dev/platform-integration/macos/setup> (accessed 2026-11-20)
13. Set up Windows development. Flutter Team, Google. <https://docs.flutter.dev/platform-integration/windows/setup> (accessed 2026-11-20)
14. Set up Linux development. Flutter Team, Google. <https://docs.flutter.dev/platform-integration/linux/setup> (accessed 2026-11-20)
15. Build and release a macOS app. Flutter Team, Google. <https://docs.flutter.dev/platform-integration/macos/building> (accessed 2026-11-25)
16. Introduction to Dart. Dart Team, Google. <https://dart.dev/overview> (accessed 2026-12-01)
17. Dart language tour. Dart Team, Google. <https://dart.dev/language> (accessed 2026-12-01)
18. The Dart type system. Dart Team, Google. <https://dart.dev/language/type-system> (accessed 2026-12-01)
19. Class modifiers. Dart Team, Google. <https://dart.dev/language/class-modifiers> (accessed 2026-12-01)
20. Records. Dart Team, Google. <https://dart.dev/language/records> (accessed 2026-12-01)
21. Functions. Dart Team, Google. <https://dart.dev/language/functions> (accessed 2026-12-01)
22. Variables. Dart Team, Google. <https://dart.dev/language/variables> (accessed 2026-12-01)
23. Concurrency in Dart. Dart Team, Google. <https://dart.dev/language/concurrency> (accessed 2026-12-01)
24. Libraries and imports. Dart Team, Google. <https://dart.dev/language/libraries> (accessed 2026-12-01)
25. Methods. Dart Team, Google. <https://dart.dev/language/methods> (accessed 2026-12-01)
26. Generics. Dart Team, Google. <https://dart.dev/language/generics> (accessed 2026-12-01)
27. Error handling. Dart Team, Google. <https://dart.dev/language/error-handling> (accessed 2026-12-01)
28. Branches. Dart Team, Google. <https://dart.dev/language/branches> (accessed 2026-12-01)
29. Built-in types. Dart Team, Google. <https://dart.dev/language/built-in-types> (accessed 2026-12-01)
30. C interop using dart:ffi. Dart Team, Google. <https://dart.dev/interop/c-interop> (accessed 2026-12-01)
31. Extension types. Dart Team, Google. <https://dart.dev/language/extension-types> (accessed 2026-12-01)
32. How to use packages. Dart Team, Google. <https://dart.dev/tools/pub/packages> (accessed 2026-12-01)
33. Dart SDK stable channel VERSION file (version 3.14.2, dated 2026-12-01). Dart Team, Google. <https://storage.googleapis.com/dart-archive/channels/stable/release/latest/VERSION> (accessed 2026-12-01)
34. Dart SDK LICENSE. Dart project authors. <https://raw.githubusercontent.com/dart-lang/sdk/main/LICENSE> (accessed 2026-12-01)
35. Dart language specification. Dart Team, Google. <https://dart.dev/resources/language/spec> (accessed 2026-12-01)
36. Extension methods. Dart Team, Google. <https://dart.dev/language/extension-methods> (accessed 2026-12-01)
37. Get the Dart SDK. Dart Team, Google. <https://dart.dev/get-dart> (accessed 2026-12-01)
38. Patterns. Dart Team, Google. <https://dart.dev/language/patterns> (accessed 2026-12-01)
