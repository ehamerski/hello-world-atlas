# Swift

> Part of [Hello World in many languages](../../README.md)

Swift is "a safe and fast programming language that combines the best in
modern language thinking with wisdom from a diverse open source
community" [11]. Apple introduced it in 2014 as "Swift, a powerful new
programming language" [1], and made it open source in 2015 [2].

## History and milestones

Chris Lattner "started work on the Swift Programming Language … in July of
2010", and "it became a major focus for the Apple Developer Tools group in
July 2013" [3]. He worked for Apple "from July 2005 to January 2017" [3].
Swift draws "ideas from Objective-C, Rust, Haskell, Ruby, Python, C#, CLU,
and far too many others to list" [3].

The dates of the numbered releases up to 6.0 are the release headings of
the Swift CHANGELOG [4]. From 6.1 on, the CHANGELOG has no dates, so the
dates are those of the release posts on swift.org.

| Date | Milestone |
|---|---|
| 2014-06-02 | Apple announces Swift with the iOS 8 SDK [1] |
| 2014-09-15 | Swift 1.0 (Xcode 6.0) [4] |
| 2015-09-17 | Swift 2.0 (Xcode 7.0): error handling (`throw`, `catch`), the `guard` statement, availability checking with `#available` [4] |
| 2015-12-03 | Swift is open source under the Apache 2.0 license with a runtime library exception, for Apple platforms and Linux; Swift.org launches [2] |
| 2016-09-13 | Swift 3.0 (Xcode 8.0): Objective-C APIs are imported with Swift-style names (SE-0005) [4] |
| 2017-09-19 | Swift 4.0 (Xcode 9.0) [4] |
| 2019-03-25 | Swift 5.0 (Xcode 10.2): ABI stability, so the Swift runtime ships in Apple's operating systems [5]; the `Result` type (SE-0235) [4] |
| 2021-09-20 | Swift 5.5 (Xcode 13.0): async/await (SE-0296) and actors (SE-0306) [4] |
| 2023-09-18 | Swift 5.9 (Xcode 15.0): "a new macro system" [4] |
| 2024-09-17 | Swift 6.0 (Xcode 16.0): the Swift 6 language mode, which "prevents the risk of data races at compile time" [4] |
| 2025-03-31 | Swift 6.1: package traits [6] |
| 2025-09-15 | Swift 6.2: `InlineArray`, "a new fixed-size array with inline storage" [7] |
| 2026-03-24 | Swift 6.3: the `@c` attribute exposes Swift functions and enums to C [8] |
| 2026-09-15 | Swift 6.4: Swift Build is the default build system of Swift Package Manager [9] |

On 2026-11-20 the latest release on GitHub was `swift-6.4.2-RELEASE`,
published on 2026-10-30 [10].

## Design and paradigms

The Swift book lists how Swift "defines away large classes of common
programming errors" [11]:

- "Variables are always initialized before use."
- "Array indices are checked for out-of-bounds errors."
- "Integers are checked for overflow."
- "Optionals ensure that `nil` values are handled explicitly."
- "Memory is managed automatically."
- "Error handling allows controlled recovery from unexpected failures."

Swift has "powerful features like type inference and pattern matching" [11],
and "Swift code is compiled and optimized to get the most out of modern
hardware" [11]. Apple's 2015 announcement describes it as combining "the
performance and efficiency of compiled languages with the simplicity and
interactivity of popular scripting languages" [2].

## Market usage today
Every number below has its date and source. They change every year.

- **Stack Overflow Developer Survey 2026:** 5.9% of all respondents to the
  programming languages question used Swift (831 of 14,099) [13].
- **TIOBE Index, November 2026:** Swift is #18 with a rating of 0.89% [14].

Beyond Apple platforms, the open-source release supports Linux [2], and
Swift.org describes the goal "to create the best available language for
uses ranging from systems programming to mobile and desktop apps, scaling
up to highly distributed cloud services" [12]. On the server, [Vapor]
"provides a safe, performant and easy to use foundation to build HTTP
servers, backends and APIs in Swift" [15].

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Swift 6 (swiftc) | ✅ |
| desktop | [desktop/](desktop/) | SwiftUI + AppKit | ✅ |
| web | [web/](web/) | Vapor 4 | ✅ |
| mobile-ios | [mobile-ios/](mobile-ios/) | SwiftUI + iOS Simulator (full Xcode) | ✅ |

The desktop and mobile-ios programs share the same SwiftUI `View` code. The
differences are the platform: a macOS window (desktop) and a full-screen iOS
app that needs full Xcode and an iOS Simulator (mobile-ios). Command Line
Tools alone build the macOS version only.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Swift facts come from The Swift Programming Language
[16] (the book, updated for Swift 6.4), the swift.org pages [17] [18], a
Swift Evolution proposal [19] and the package manager documentation [20].
The documents describe Swift 6.4.
The [comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** systems programming, mobile and desktop apps, and cloud services. The About Swift page says Swift is "Suitable for everything from systems programming, through mobile and desktop apps, to cloud services." [17] Guide: [Mobile and desktop apps](../../docs/which-language.md#mobile-and-desktop-apps), [Systems and embedded](../../docs/which-language.md#systems-and-embedded).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | Creator and first-release year: not stated by the book or the swift.org pages read; see History for the dated announcements [1][3]. Current version: 6.4.3 [17]; "Swift 6.4 ... Released 2026-09-15" [18]. License: "Apache License Version 2.0" with a runtime library exception [21]. Standard: none stated; the book is the language reference and the language evolves through proposals [18]. |
| 2 | Level of abstraction | In the book's words: "Swift code is compiled and optimized to get the most out of modern hardware." [16] Variables are named values: "You declare constants with the let keyword and variables with the var keyword." [16] Statements and expressions are separate: "Simple statements are the most common and consist of either an expression or a declaration." [16] Whole-collection work is in the library: "Functional programming patterns, e.g., map and filter" [17]. The pages read state no algebraic laws. |
| 3 | Paradigms, execution, typing | The pages name no paradigm list; they describe structures with methods, closures, generics, functional patterns and classes with inheritance [17]. Compiled [16]. "This kind of checking makes Swift a type-safe language." [16] "Values of one type are never implicitly converted to another type." [16] The book does not use the word "strongly". Inference: "Swift can almost always infer the type to be used for that constant or variable" [16] (our reading: local). |
| 5 | Where it is used and why | "Suitable for everything from systems programming, through mobile and desktop apps, to cloud services." [17] See also Importance then and now. |
| 7 | Ecosystem | "The Swift Package Manager lets you share your code as a package, depend on and use other shared packages, as well as build, test, document, and run your code." [20] Governance: "Swift is growing and evolving, guided by a community-driven process referred to as the Swift evolution process." [18] |
| 8 | Teaching value | Not stated by official sources in the pages read. |
| 9 | Hello World | [cli](cli/), [desktop](desktop/), [mobile-ios](mobile-ios/) and [web](web/) implementations (see Implementations).  |

| Question | Answer |
|---|---|
| E1 Locality |  "Enumerations similar to these are known as discriminated unions, tagged unions, or variants in other programming languages." [16] |
| E2 Extension | Not stated by official sources in the pages read. |
| E3 Domain modeling |  The proposal says: "An instance of a noncopyable type always has unique ownership, unlike normal Swift types which can be freely copied." [19] |
| E4 Information hiding | "Swift's access control model is based on the concept of modules, source files, and packages." [16] "Swift provides six different access levels for entities within your code." [16]: open, public, package, internal, `fileprivate` and private. "This feature enables you to hide the implementation details of your code, and to specify a preferred interface through which that code can be accessed and used." [16] |
| E5 Notation | "Swift makes it easy to provide tailored implementations of these operators and to determine exactly what their behavior should be for each type you create." [16] Custom operators with their own symbols can be declared [16].  |
| E6 Concurrency | "Swift has built-in support for writing asynchronous and parallel code in a structured way." [16] The book says: "When you use the language-level support for concurrency, Swift detects and prevents data races, and most data races produce a compile-time error." [16] It also says some races "can't be detected until your code is running" [16].  |
| E7a Growing: vocabulary | User-defined operators on user types: yes, including new operator symbols [16]. Generics: yes [16]. Value types: yes, "All structures and enumerations are value types in Swift." [16] The basic types are library types you can extend: "named types, defined and implemented in the Swift standard library using structures" [16]. |
| E7b Growing: rules of meaning | Macros: "Macros transform your source code when you compile it, letting you avoid writing repetitive code by hand." [16] "Swift has two kinds of macros", freestanding and attached [16], and "Expanding a macro is always an additive operation" [16]. |
| E8 Price and escape hatches | "By default, Swift prevents unsafe behavior from happening in your code." [16] Escape hatches: "unsafe unowned references for cases where you need to disable runtime safety checks" [16], and unsafe pointers at call sites [16]. Ownership modifiers such as `borrowing` and `consuming` "impact only the relative efficiency of particular usage patterns, not correctness" [16]. |

**Scale of evidence:** reference-text cells come from [16] (Swift 6.4 book),
[17], [18], [19] and [21] (read 2026-11-30), and [20] (read 2026-12-07). Eight of the 25 concept cells are "not stated by official
sources".

**Insights**

1. "Values of one type are never implicitly converted to another type." [16]
    The book also lists a few call-site
   pointer conversions, so the rule has a narrow exception [16].
2. Noncopyable types have unique ownership: "An instance of a noncopyable type always has unique ownership, unlike normal Swift types which can be freely copied." [19] Our reading: this is the same idea as Rust's
   move checking, but it is opt-in per type here.
3. The book describes a compile-time check for data races [16], and says some races "can't be detected until your code is running" [16].
4. "Error handling in Swift doesn't involve unwinding the call stack" [16]:
   a stated difference in cost from exceptions in other languages.

**Use it when / avoid it when:** use it when you want a language that is both
approachable and fast: "Swift is a general-purpose programming language
that's approachable for newcomers and powerful for experts. It is fast,
modern, safe, and a joy to write." [17] Avoid it for code that must reach
Apple frameworks from other platforms: the Objective-C runtime "is required
to access Apple platform frameworks such as UIKit and AppKit", and "On other
platforms, such as Linux, no Objective-C runtime is present" [17]. The
project states no avoid-when sentence; this is the closest sourced limit.

## Sources

1. Apple Releases iOS 8 SDK With Over 4,000 New APIs. Apple Inc., press release, 2014-06-02. <https://www.apple.com/newsroom/2014/06/02Apple-Releases-iOS-8-SDK-With-Over-4-000-New-APIs/> (accessed 2026-11-20)
2. Apple Releases Swift as Open Source. Apple Inc., press release, 2015-12-03. <https://www.apple.com/newsroom/2015/12/03Apple-Releases-Swift-as-Open-Source/> (accessed 2026-11-20)
3. Chris Lattner's Homepage. Chris Lattner. <https://nondot.org/sabre/> (accessed 2026-11-20)
4. Swift CHANGELOG. The Swift Project on GitHub. <https://github.com/swiftlang/swift/blob/main/CHANGELOG.md> (accessed 2026-11-20)
5. Swift 5 Released! Swift.org, 2019-03-25. <https://www.swift.org/blog/swift-5-released/> (accessed 2026-11-20)
6. Swift 6.1 Released. Swift.org, 2025-03-31. <https://www.swift.org/blog/swift-6.1-released/> (accessed 2026-11-20)
7. Swift 6.2 Released. Swift.org, 2025-09-15. <https://www.swift.org/blog/swift-6.2-released/> (accessed 2026-11-20)
8. Swift 6.3 Released. Swift.org, 2026-03-24. <https://www.swift.org/blog/swift-6.3-released/> (accessed 2026-11-20)
9. Swift 6.4 Released. Swift.org, 2026-09-15. <https://www.swift.org/blog/swift-6.4-released/> (accessed 2026-11-20)
10. Releases. The Swift Project on GitHub. <https://github.com/swiftlang/swift/releases> (accessed 2026-11-20)
11. The Swift Programming Language, "About Swift". Swift.org. <https://docs.swift.org/latest/documentation/the-swift-programming-language/aboutswift/> (accessed 2026-11-20)
12. Swift on Server. Swift.org. <https://www.swift.org/documentation/server/> (accessed 2026-11-20)
13. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
14. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-20)
15. Vapor. Vapor.codes. <https://vapor.codes/> (accessed 2026-11-20)
16. The Swift Programming Language (book for Swift 6.4). The Swift Project, swift.org. <https://docs.swift.org/swift-book/documentation/the-swift-programming-language/> (accessed 2026-11-30)
17. About Swift. The Swift Project, swift.org. <https://www.swift.org/about/> (accessed 2026-11-30)
18. Swift Evolution. The Swift Project, swift.org. <https://www.swift.org/swift-evolution/> (accessed 2026-11-30)
19. Swift Evolution proposal SE-0390: Noncopyable structs and enums. The Swift Project (GitHub). <https://github.com/swiftlang/swift-evolution/tree/main/proposals> (accessed 2026-11-30)
20. Swift Package Manager documentation. The Swift Project, swift.org. <https://docs.swift.org/latest/documentation/packagemanagerdocs/> (accessed 2026-12-07)
21. Swift compiler license file. The Swift Project (GitHub). <https://raw.githubusercontent.com/swiftlang/swift/main/LICENSE.txt> (accessed 2026-11-30)

[Vapor]: https://vapor.codes/
