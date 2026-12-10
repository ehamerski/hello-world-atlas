# Go

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative, with built-in concurrency. The specification
calls Go "a general-purpose language designed with systems programming in
mind. It is strongly typed and garbage-collected and has explicit support
for concurrent programming" [1]. On the question whether Go is
object-oriented, the FAQ answers:
"Yes and no. Although Go has types and methods and allows an
object-oriented style of programming, there is no type hierarchy" [2].
There are no classes: compare the [Java](../java/README.md) versions,
where even a one-line program needs one. The
[desktop](desktop/) version uses Go's concurrency once, with a goroutine.

See also: [paradigms](../../docs/paradigms.md#imperative) (how this paradigm
compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Go toolchain | ✅ |
| desktop | [desktop/](desktop/) | Fyne | ✅ |
| web | [web/](web/) | `net/http` + `html/template` (standard library) | ✅ |
| web + separate front end | [web-vue/](web-vue/) | Go API + Vue (Vite) | ✅ |

## History
Go was designed at Google. The FAQ gives the exact date of its start: "Robert
Griesemer, Rob Pike and Ken Thompson started sketching the goals for a new
language on the white board on September 21, 2007" [2]. "By January 2008,
Ken had started work on a compiler with which to explore ideas; it
generated C code as its output." In May 2008 Ian Taylor started a GCC front
end for Go, and "Russ Cox joined in late 2008 and helped move the language
and libraries from prototype to reality" [2].

The FAQ gives the reason for a new language: "Go was born out of frustration with existing
languages and environments for the work we were doing at Google. ... One
had to choose either efficient compilation, efficient execution, or ease of
programming; all three were not available in the same mainstream
language" [2]. Rob Pike's 2012 keynote states: "Go is a
programming language designed by Google to help solve Google's problems,
and Google has big problems", and among those problems it lists "slow
builds" and "uncontrolled dependencies" [3].

"Go became a public open source project on November 10, 2009" [2]. That
day the Google Open Source Blog announced "an experimental new language
called Go" [4]. Go 1 followed on March 28, 2012, defining "a language and
a set of core libraries to provide a stable foundation for creating
reliable products, projects, and publications" [5]. Its compatibility
promise still holds: "programs written to the Go 1 specification will
continue to compile and run correctly, unchanged, over the lifetime of that
specification" [6]. For this reason, every release since then has a 1.x
version number [7].

Go compiles to native machine code, and "the linker in the gc toolchain
creates statically-linked binaries by default" [2]. Every program still
carries a runtime, which "implements garbage collection, concurrency, stack
management, and other critical features", but "Go's runtime does not
include a virtual machine, such as is provided by the Java runtime" [2].

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 2007-09-21 | Griesemer, Pike, and Thompson sketch the goals of the language on a whiteboard | [2] |
| 2008-01 | Ken Thompson starts the first compiler (it generated C code) | [2] |
| 2009-11-10 | Go becomes an open source project | [2][4] |
| 2012-03-28 | Go 1: a stable language and standard library, with the Go 1 compatibility promise | [5][6][7] |
| 2015-08-19 | Go 1.5: "The compiler and runtime are now written entirely in Go (with a little assembler)" | [7][8] |
| 2018-08-24 | Go 1.11: "preliminary support for a new concept called "modules"" | [7][9] |
| 2021-02-16 | Go 1.16: module-aware mode on by default; `//go:embed` | [7][10] |
| 2022-03-15 | Go 1.18: generics ("an implementation of generic features as described by the Type Parameters Proposal") | [7][11] |
| 2023-08-08 | Go 1.21: the `go` line in `go.mod` becomes a requirement, not advice | [7][12] |
| 2024-02-06 | **Go 1.22, the minimum used in this repository**: method and wildcard patterns in `net/http`'s router | [7][13] |
| 2026-08-19 | Go 1.27, the newest major release on 2026-10-31 (1.27.3 on 2026-10-19) | [7] |

Go has no long-term support releases: "Each major Go release is supported
until there are two newer major releases" [7]. Recent major releases came
out in February and August: Go 1.25 on 2025-08-12, Go 1.26 on 2026-02-10,
and Go 1.27 on 2026-08-19 [7].

## Market usage today
Every number below has its date and source. They change every year.

- **TIOBE Index, October 2026:** Go is #11 with a rating of 1.39%. It was
  #8 in October 2025 [14]. TIOBE notes that it added Mandarin search terms
  that month, so compare rankings across months with care [14].
- **Stack Overflow Developer Survey 2026:** 16.5% of all respondents to the
  programming languages question used Go (2,332 of 14,099) [15]. Of those who
  used it, 49.5% want to keep using it ("admired"); 17.7% of all
  respondents want to use it ("desired") [15]. In the web frameworks
  question, 17.2% used Vue.js (base 10,281) [15].
- **Where Go is used:** "Go is used widely in production inside Google",
  and "a couple of major cloud infrastructure projects written in Go are
  Docker and Kubernetes, but there are many more" (a statement by the Go
  team in its FAQ) [2]. Go's case-studies page lists companies such as
  American Express, Cloudflare, Dropbox, Microsoft, Monzo, Netflix, PayPal,
  Twitch, and Uber [16]; ByteDance says "70% of microservices within
  ByteDance are written by Go" [16]. These are company testimonials
  collected by the Go project, not independent measurements.

## Importance then and now
- **Then (2007–2012):** Go was a reaction to slow builds and complex
  languages at Google. Its authors wanted "the efficiency, the safety, and
  the fluidity in a single language" [2]. Go "addressed these issues by
  attempting to combine the ease of programming of an interpreted,
  dynamically typed language with the efficiency and safety of a statically
  typed, compiled language", with "support for networked and multicore
  computing" [2].
- **Stability:** since 2012 the Go 1 promise has kept old programs
  compiling [6]. Code from this repository written for Go 1.22 builds
  unchanged with Go 1.27.
- **Now:** Go is a language of networked services and cloud
  infrastructure (Docker and Kubernetes, per the FAQ [2]). It was used by
  16.5% of Stack Overflow's 2026 respondents [15] and is #11 in TIOBE
  (October 2026) [14].
- **In teaching:** a Go Hello World is a package clause, an import, and a
  `main` function: shorter than Java, longer than Python. The language is strict
  in ways that help beginners spot mistakes early: "Go refuses to compile
  programs with unused variables or imports" [2], and `gofmt` gives all Go
  code one layout [17].

## Comparing the categories
| | [`cli`](cli/) | [`desktop`](desktop/) | [`web`](web/) | [`web-vue`](web-vue/) |
|---|---|---|---|---|
| Lines of Go (no comments, no blank lines) | 5 | 27 (9 are the self-check) | 23 | 25 (+ 26 lines of Vue/JavaScript) |
| Library | `fmt` (standard library) | Fyne v2.8.4 (downloaded) | `net/http`, `html/template` (standard library) | `net/http`, `encoding/json` + Vue 3.5, Vite 8 |
| Needs a C compiler (cgo) | no | **yes** | no | no |
| Downloaded Go modules (`go.sum`) | none | Fyne and its dependencies | none | none (npm installs the front end's packages) |
| Build output (`build.sh`) | `bin/hello-cli` (2.5 MB) | `bin/hello-desktop` (34.2 MB) | `bin/hello-web` (13.6 MB) | `backend/bin/hello-api` (10.0 MB) + `frontend/dist/` |
| First build on the test machine (macOS Intel) | a few seconds | about 55 s (Fyne's C code) | a few seconds | a few seconds (Go + Vite) |
| Who owns the loop | nobody: `main` prints and returns | Fyne's event loop (`ShowAndRun`) | `http.ListenAndServe` | the Go server, and Vue in the browser |
| Output | text on stdout | a native window | HTML from the server | JSON from the server; HTML drawn by Vue |

Executable sizes are from `ls -l` on macOS Intel with Go 1.27.3 (2026-10-31).
They show what static linking means: each executable contains its whole
runtime and every package it uses, and the desktop one contains Fyne too.

What stays the same: every folder is a Go module with a `go.mod` and a
`main.go` at its root, and every `build.sh` runs `go build -o bin/<name> .`.
The result is always one native executable that runs without Go installed.
Compare [Java](../java/README.md), where every version needs a JVM at run
time, and [Python](../python/README.md), which has no build step.

Go has an implementation in each of its four categories, so this page has
no section that explains a missing category.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Go facts come from the language specification [1],
the FAQ [2], Effective Go [17] (which says it "was written for Go's release in
2009 and is not actively updated"), the memory model [18] and the standard
library documentation. The documents describe Go 1.27. The
[comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** cloud and network services, command-line tools, web applications and DevOps work. The Go home page says: "Use Go for a variety of software development purposes" and "With a strong ecosystem of tools and APIs on major cloud providers, it is easier than ever to build services with Go." [26] Guide: [Software engineering, from simple to complex](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Web back end](../../docs/which-language.md#web-back-end).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "Robert Griesemer, Rob Pike and Ken Thompson started sketching the goals for a new language on the white board on September 21, 2007." [2] "Go became a public open source project on November 10, 2009." [2] Current version: go1.27.4, released 2026-11-10 [7]. License: "Go is distributed under a BSD-style license." [27] Standard: not stated by official sources; the specification [1] is the reference manual. |
| 2 | Level of abstraction | In the specification's words: "Go is a general-purpose language designed with systems programming in mind." [1] Variables are storage: "A variable is a storage location for holding a value." [1] Statements and expressions are separate [1]. Whole-collection work is in the library: packages `slices` and `maps` [23] [24]. The pages read state no algebraic laws. |
| 3 | Paradigms, execution, typing | "Yes and no" to object-oriented: "Although Go has types and methods and allows an object-oriented style of programming, there is no type hierarchy." [2] "The efficiency and safety of a statically typed, compiled language" [2]. "It is strongly typed and garbage-collected and has explicit support for concurrent programming." [1] Interface values also have a dynamic type [1], so checking is both (our reading). Inference is local: `i := 0`, and generic type arguments "may be partially or completely inferred" [1]. |
| 5 | Where it is used and why | "Go was born out of frustration with existing languages and environments for the work we were doing at Google." [2] The home page says organizations in every industry use it [26]; that is the project's statement, not a survey. See also Importance then and now. |
| 7 | Ecosystem | Modules: "A module is a collection of packages that are released, versioned, and distributed together." [20] The standard library is documented at [21]. Governance: "Go is an open source project developed by a team at Google and many contributors from the open source community." [27] |
| 8 | Teaching value | Not stated by official sources in the pages read. |
| 9 | Hello World | [cli](cli/), [desktop](desktop/), [web](web/) and [web-vue](web-vue/) implementations (see Implementations).  |

| Question | Answer |
|---|---|
| E1 Locality |  Go has no sum type: "We considered adding variant types to Go, but after discussion decided to leave them out because they overlap in confusing ways with interfaces." [2] |
| E2 Extension |  The FAQ names the substitute: "an interface value to hold the error and a type switch to discriminate cases" [2]. |
| E3 Domain modeling | Not stated by official sources in the pages read. |
| E4 Information hiding | Units are the package and the module [1] [20]. Visibility is decided by the identifier: it is exported when it starts with an upper-case letter [1] [2]. Packages in a directory named `internal` cannot be imported from other modules [19]. Struct fields with lower-case names keep a representation out of the interface (our reading of [1]). |
| E5 Notation | No user-defined operators: "Regarding operator overloading, it seems more a convenience than an absolute requirement. Again, things are simpler without it." [2] Whole-collection work is generic library functions [23] [24] and `for range` [1].  |
| E6 Concurrency | Goroutines and channels are in the language: "A "go" statement starts the execution of a function call as an independent concurrent thread of control, or goroutine" [1]. Effective Go advises: "Do not communicate by sharing memory; instead, share memory by communicating." [17] Mutexes and atomics are in the library [22]. Named state and concurrency are combined; the memory model warns: "Programs that modify data being simultaneously accessed by multiple goroutines must serialize such access." [18]  |
| E7a Growing: vocabulary | User-defined operators on user types: no [2]. Generics: yes, "The Go 1.18 release added type parameters to the language." [2] Value types: yes, "Each such value contains a complete copy of all its data" [1]. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated in the specification, Effective Go or the FAQ. |
| E8 Price and escape hatches | "Your favorite feature may be missing" is the FAQ's general answer for omissions: a feature may affect "compilation speed or clarity of design" [2]. Escape hatches: package `unsafe` "provides facilities for low-level programming including operations that violate the type system" [1]; calls into C through cgo [25], where "linking C with Go code gives up the memory safety and stack management properties that Go provides." [2] |

**Scale of evidence:** reference-text cells come from [1], [17], [2], [26],
[7], [27], [18], [19], [20], [22], [23], [24], [25] (Go 1.27 documents, read
2026-11-30).

**Insights**

1. Go leaves out variant types on purpose [2], the FAQ says variant types "overlap in confusing ways with interfaces" [2]. Our reading: the substitute the FAQ names is an interface with a type switch [2].
2. "Do not communicate by sharing memory; instead, share memory by
   communicating." [17] and "Programs that modify data being simultaneously
   accessed by multiple goroutines must serialize such access." [18] Our
   reading: the core gives channels and also keeps shared mutable state, so
   the discipline is left to the programmer; we found no sentence that the
   compiler checks data races.
3. The FAQ says Go has no try-catch exceptions, because "coupling exceptions
   to a control structure ... results in convoluted code" [2], and also that
   it has "a couple of built-in functions to signal and recover from truly
   exceptional conditions" [2].

**Use it when / avoid it when:** use it for systems work: "Go is a
general-purpose language designed with systems programming in mind." [1]
Avoid it when you need a feature the project left out: "Your favorite
feature may be missing" [2], because it may affect "compilation speed or
clarity of design" [2]. The project states no list of unsuitable uses; the
second part is the closest sourced limit.

## Sources

1. The Go Programming Language Specification (Introduction). The Go Authors. <https://go.dev/ref/spec> (accessed 2026-10-31)
2. Frequently Asked Questions (FAQ). The Go Authors. <https://go.dev/doc/faq> (accessed 2026-10-31)
3. Go at Google: Language Design in the Service of Software Engineering. Rob Pike, SPLASH 2012 keynote (2012-10-25). <https://go.dev/talks/2012/splash.article> (accessed 2026-10-31)
4. Hey! Ho! Let's Go!. Google Open Source Blog, 2009-11-10. <https://opensource.googleblog.com/2009/11/hey-ho-lets-go.html> (accessed 2026-10-31)
5. Go version 1 is released. Andrew Gerrand, The Go Blog, 2012-03-28. <https://go.dev/blog/go1> (accessed 2026-10-31)
6. Go 1 and the Future of Go Programs. The Go Authors. <https://go.dev/doc/go1compat> (accessed 2026-10-31)
7. Release History. The Go Authors. <https://go.dev/doc/devel/release> (accessed 2026-10-31)
8. Go 1.5 Release Notes. The Go Authors. <https://go.dev/doc/go1.5> (accessed 2026-10-31)
9. Go 1.11 Release Notes. The Go Authors. <https://go.dev/doc/go1.11> (accessed 2026-10-31)
10. Go 1.16 Release Notes. The Go Authors. <https://go.dev/doc/go1.16> (accessed 2026-10-31)
11. Go 1.18 Release Notes. The Go Authors. <https://go.dev/doc/go1.18> (accessed 2026-10-31)
12. Go Modules Reference (go directive). The Go Authors. <https://go.dev/ref/mod#go-mod-file-go> (accessed 2026-10-31)
13. Routing Enhancements for Go 1.22. Jonathan Amsterdam, The Go Blog, 2024-02-13. <https://go.dev/blog/routing-enhancements> (accessed 2026-10-31)
14. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-10-31)
15. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (accessed 2026-10-31)
16. Case Studies. The Go Authors. <https://go.dev/solutions/case-studies> (accessed 2026-10-31)
17. Effective Go (Formatting). The Go Authors. <https://go.dev/doc/effective_go#formatting> (accessed 2026-10-31)
18. The Go Memory Model. The Go Authors. <https://go.dev/ref/mem> (accessed 2026-11-30)
19. Organizing a Go module. The Go Authors. <https://go.dev/doc/modules/layout> (accessed 2026-11-30)
20. Go Modules Reference. The Go Authors. <https://go.dev/ref/mod> (accessed 2026-11-30)
21. Standard library - Go Packages. The Go Authors. <https://pkg.go.dev/std> (accessed 2026-11-30)
22. Package sync. The Go Authors. <https://pkg.go.dev/sync> (accessed 2026-11-30)
23. Package slices. The Go Authors. <https://pkg.go.dev/slices> (accessed 2026-11-30)
24. Package maps. The Go Authors. <https://pkg.go.dev/maps> (accessed 2026-11-30)
25. cgo command. The Go Authors. <https://pkg.go.dev/cmd/cgo> (accessed 2026-11-30)
26. The Go Programming Language (home page). The Go Authors. <https://go.dev/> (accessed 2026-11-30)
27. The Go Project. The Go Authors. <https://go.dev/project> (accessed 2026-11-30)
