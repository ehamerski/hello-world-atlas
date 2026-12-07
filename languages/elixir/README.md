# Elixir

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** functional and concurrent, dynamically typed. The Elixir
team describes Elixir as "a dynamic, functional language designed for
building scalable and maintainable applications" [1]. It runs on the
Erlang virtual machine, and its program units are processes, not objects
or threads.

See also: [paradigms](../../docs/paradigms.md#functional) (how this paradigm
compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

What these words mean here:

- **Functional:** a program is built from functions that take values and
  return new values. Elixir data is immutable: a function never changes
  its argument. The [web](web/) version shows it: the pipe operator `|>`
  passes a connection through one function after another, and each
  function returns a new connection.
- **Dynamically typed:** the type of a value is checked when the program
  runs, not before. The announcement of version 1.0 uses the word
  "dynamic" for the language [1].
- **Concurrent:** the Elixir guide says that "Processes are isolated from
  each other, run concurrent to one another and communicate via message
  passing" [2]. These processes belong to the Erlang virtual machine:
  "Elixir's processes should not be confused with operating system
  processes", and they are "extremely lightweight in terms of memory and
  CPU" [2]. A web server is a tree of such processes.

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Elixir (`elixir hello.exs`) | ✅ |
| desktop | – | not implemented, see [Why there is no desktop version](#why-there-is-no-desktop-version) | – |
| web | [web/](web/) | Mix project, Plug and Bandit from Hex | ✅ |

## History
José Valim created Elixir. The Elixir team's page says: "José Valim
created Elixir in 2012 as a Research and Development project inside
Plataformatec" [3]. Plataformatec was Valim's company: he writes "I have
pitched Elixir to my company, Plataformatec" [4]. The history of the code starts earlier. The announcement of
version 1.0 counts "8005 commits by 189 contributors, including the
initial commit on January 9th, 2011" [1].

Valim describes the beginning in the announcement of version 0.5.0
(2012-05-25). An early version of Elixir "attempted to be a considerable
departure from Erlang", which was a bad design decision: to use any
Erlang module, Elixir would first need a wrapper for it. After that
version, he took a break "to study old, new and emerging languages". The
challenge was "to not re-invent Erlang as a language, but how to provide
the productivity and flexibility I expect from Elixir while staying a
100% compatible with Erlang". The foundation of the current version came
"around October 2011, during a short stay in San Francisco", with the
help of Yehuda Katz. Valim then pitched Elixir to Plataformatec, which
"accepted to sponsor Elixir" [4].

Version 0.5.0 was "the first release since the language was rewritten"
[4]. Version 0.6.0 (2012-08-01) added "a build tool called Mix" [5]. The
announcement of version 1.0 (2014-09-18) says: "We are glad to announce
Elixir v1.0 is finally out", and that the release "is the consolidation of
all the work done through the years" [1]. It also says: "Elixir leverages
the Erlang VM, known for running low-latency, distributed and
fault-tolerant systems", and "the whole Erlang ecosystem is also
available to Elixir developers" [1]. The Elixir team's page says that
Elixir v1.0 was released in September 2014, and that a new minor version
is released "every 6 months, around June and December of every year" [3].

**Where the ideas come from.** In an interview, Valim names the sources:
"The three main ones were Ruby, Erlang, and Clojure." From Erlang, Elixir
"inherited the whole infrastructure". "With Clojure, there are a bunch of
similar ways we approach problems, like protocols." And "Ruby reflects on
the syntax, the standard libraries, and how we name things" [6].

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 2011-01-09 | Initial commit of Elixir | [1] |
| 2011-10 | The foundation of the current version is conceived (around this month) | [4] |
| 2012 | Valim creates Elixir as a research and development project inside Plataformatec | [3] |
| 2012-05-25 | Version 0.5.0, the first release since the language was rewritten | [4] |
| 2012-08-01 | Version 0.6.0 includes the build tool Mix | [5] |
| 2014-09-18 | Version 1.0 | [1] |
| 2025-10-16 | Version 1.19.0 | [7] |
| 2026-06-03 | Version 1.20.0 | [7] |
| 2026-10-29 | Version 1.20.5, the one used in this repository | [7] |

## Market usage today
Every number below has its date and source. They change every year.

- **Stack Overflow Developer Survey 2026:** 2.6% of all respondents to the
  programming languages question used Elixir (367 of 14,099) [8]. In the
  same survey, 4.7% of respondents want to work with it ("Desired"), and
  62.1% of those who used it want to keep using it ("Admired") [8].
- **TIOBE Index, October 2026:** Elixir is not in the top 50. The index
  lists it only by name among the languages "#51 to #100", without a rank
  or a rating [9].

The numbers measure different things. The Stack Overflow survey counts the
developers who answered it, and TIOBE counts search-engine results. Elixir
has a small share in both. In the survey, 62.1% of those who used it
want to keep using it, while 4.7% of all respondents want to work with it [8].

## Importance then and now
- **Then (2011–2014):** Elixir offered the Erlang virtual machine with a new
  syntax and tools. The design goal was compatibility: "staying a 100%
  compatible with Erlang" [4]. The result is that Elixir calls Erlang
  libraries directly. The Elixir guide says that "Elixir provides excellent
  interoperability with Erlang libraries" [10].
- **Now:** the Elixir site says that "Thanks to the Erlang VM, Elixir also
  excels at IoT, distributed systems, and everything Erlang is renowned
  for" [11]. A new minor version still appears about every six months [3] (version
  1.20.0 on 2026-06-03 [7]), and version 1.20 needs Erlang/OTP 27 or later [12].
- **In teaching:** Elixir is this repository's example of a functional
  language with the process model of Erlang. Its [web](web/) version
  shows how a server is described as a tree of supervised processes. It
  shares the virtual machine with the [Erlang](../erlang/) version of the
  same program.

## Comparing the categories
| | [cli](cli/) | [web](web/) |
|---|---|---|
| Project file | none: one `hello.exs` script | a Mix project: `mix.exs` and `mix.lock`; "Mix is a build tool that ships with Elixir" [13] |
| Source files | `.exs`: "meant for scripting" [14] | `.ex` files: "meant to be compiled" [14] |
| Libraries | only the standard library (`IO.puts`) | Plug and Bandit from Hex, the package repository of the Erlang and Elixir community |
| Run with | `elixir hello.exs` | `mix run --no-halt` |
| Build | none: the script is "compiled and loaded into memory, but no `.beam` file was written to disk" [14] | `mix compile` writes `.beam` files into `_build/` [13] |
| Downloads | none | Plug, Bandit and their dependencies, pinned in `mix.lock` |
| Entry point | the file runs from top to bottom | `HelloWeb.Application.start/2`, named in `mix.exs`, starts a supervisor that starts the web server |
| Output | `Hello, World!` on stdout | `<p>Hello, World!</p>` in the response to `GET /`, on `PORT` (default 8080) |

What stays the same: both programs run on the BEAM, the Erlang virtual
machine, and both are plain Elixir. The web version only adds a project
file, two libraries and a supervision tree.

## Why there is no desktop version
This repository has no desktop version of Elixir, for this reason: Elixir
has no desktop GUI toolkit of its own in its standard library. The `lib/`
folder of the Elixir repository holds six applications (`eex`, `elixir`,
`ex_unit`, `iex`, `logger`, and `mix`), and a GUI toolkit is not among
them [15]. A desktop program written in Elixir would
call Erlang's `wx` application through interoperability. Elixir calls an
Erlang module by writing its name as an atom, as in `:binary.first("hello")`
[10]. The Erlang documentation describes `wx` as "an erlang binding of
wxWidgets" [16].

That is the same toolkit that the [Erlang desktop](../erlang/desktop/)
version shows, with the same calls, in Erlang syntax. An Elixir version
would show the same window through a different syntax, so it is left out
here. The Elixir guide discourages merely wrapping Erlang libraries and
recommends calling Erlang code directly [10].

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Elixir facts come from the official Elixir
documentation on hexdocs.pm, whose page headers read "Elixir v1.20.5", and from the Elixir project pages [32] [33].
The
[comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** message-oriented and real-time web systems. The project says Elixir is "excelling at message-oriented and web real-time systems". [32] Guide: [Web back end](../../docs/which-language.md#web-back-end).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "José Valim created Elixir in 2012 as a Research and Development project inside Plataformatec." [33] "Elixir v1.0 was released in September 2014" [33]. Designer: see History [3]. Current version: 1.20.5 (documentation header); "a new minor version is released every 6 months, around June and December of every year" [33]. License: "Elixir's source code is under the Apache 2 License and is maintained by the Elixir Team." [33] Standard: not stated by official sources. |
| 2 | Level of abstraction | "Elixir runs on top of the Erlang Virtual Machine, which provides a scalable and fault-tolerant foundation." [33] "In Elixir, there are only expressions, no statements. Everything you write in Elixir language returns some value." [18] "However, data structures in Elixir are immutable." [38] Whole-collection work: "The Enum module provides a huge range of functions to transform, sort, group, filter and retrieve items from enumerables." [40] The pages read state no algebraic laws. |
| 3 | Paradigms, execution, typing | "Elixir runs on top of the Erlang Virtual Machine" [33]; the module documentation mentions "the bytecode of the current module" [39]. Checking: the type system is described as "gradual", with "the dynamic() type, which can be used when the type of a variable or expression is checked at runtime" [25]; typespecs "are used by tools such as Dialyzer" [24]. "The current milestone aims to infer types from existing programs and use them for type checking" [25]. The pages read do not use the words "strongly typed". |
| 5 | Where it is used and why | "Elixir is used by solopreneurs and Fortune 500 companies alike, supporting teams that value developer happiness as well as large-scale operations, across diverse industries and applications." [32] See also Importance then and now. |
| 7 | Ecosystem | "Elixir ships with a package manager, code formatter, and best in class documentation." [32] "Mix is a build tool that provides tasks for creating, compiling, and testing Elixir projects, managing its dependencies, and more." [31] Governance: "Elixir's source code is under the Apache 2 License and is maintained by the Elixir Team." [33] |
| 8 | Teaching value | Our reading: `=` is a match, not an assignment ([17]). |
| 9 | Hello World | [cli](cli/) and [web](web/) implementations (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | "Protocols are a mechanism to achieve polymorphism in Elixir where you want the behavior to vary depending on the data type." [21] |
| E2 Extension | Not stated by official sources in the pages read. |
| E3 Domain modeling | Not stated by official sources in the pages read. |
| E4 Information hiding | The unit is the module. "A function defined with def/2 can be invoked from other modules while a private function can only be invoked locally." [37] For types: "An opaque type, defined with @opaque is a type where the internal structure of the type will not be visible, but the type is still public." [24] Whether struct fields can be hidden from other modules: not stated in the pages read. |
| E5 Notation | "Elixir is capable of parsing a predefined set of operators. It's not possible to define new operators (as supported by some languages)." [29] The same page says an operator can be defined with the usual `def*` constructs [29]. |
| E6 Concurrency | "Elixir processes are isolated and don't share anything by default. Therefore, a failure in a process will never crash or corrupt the state of another process." [19] State lives inside a process: "Agents are a simple abstraction around state." [27] |
| E7a Growing: vocabulary | User-defined operators on user types: yes, but only inside the predefined set [29]. Generics: yes at typespec level, "Types can be parameterized by defining variables as parameters" [24]. Value types: not stated by official sources. |
| E7b Growing: rules of meaning | Macros: "Macros are compile-time constructs that receive Elixir's AST as input and return Elixir's AST as output." [30] "Macros in Elixir are defined via defmacro/2." [23] The same page warns: "Macros should only be used as a last resort." [23] |
| E8 Price and escape hatches | Costs stated: "Macros are harder to write than ordinary Elixir functions, and it's considered to be bad style to use them when they're not necessary." [23] Escape hatches: "Elixir provides excellent interoperability with Erlang libraries." [36] and ports, "Ports provide a mechanism to start operating system processes external to the Erlang VM and communicate with them via message passing." [28] Performance: "Elixir was designed to leverage this foundation without performance costs" [33]. |

**Scale of evidence:** reference-text cells come from the Elixir documentation
v1.20.5 and the project pages, read 2026-11-30. Eleven of the 25 concept cells are "not
stated by official sources".

**Insights**

1. "In Elixir, there are only expressions, no statements." [18] "In Elixir,
   the = operator is actually called the match operator." [17] Our reading:
   Hello World hides that `=` is pattern matching and that `if` and `case`
   return values.
2. "It's not possible to define new operators (as supported by some
   languages)." [29] Our reading: user types can reuse the predefined
   operators.
3. "User provided type signatures are planned for future releases." [25]
   Typespecs are used "by tools such as Dialyzer" [24]. Our reading: in
   v1.20.5 the compiler's gradual types are inferred from existing programs,
   and `@type` and `@spec` annotations are checked by separate tooling.

**Use it when / avoid it when:** use it for "excelling at message-oriented and
web real-time systems" [32]. The project states no avoid-when sentence. The
closest sourced limit: "Generally speaking, we take errors in Elixir
literally: they are reserved for unexpected and/or exceptional situations,
never for controlling the flow of our code." [22]

## Sources

1. Elixir v1.0 released. José Valim, elixir-lang.org, 2014-09-18. <https://elixir-lang.org/blog/2014/09/18/elixir-v1-0-0-released/> (accessed 2026-11-04)
2. Processes (Getting started). Elixir team, hexdocs.pm. <https://elixir.hexdocs.pm/processes.html> (accessed 2026-11-04)
3. Development & team. The Elixir team, elixir-lang.org. <https://elixir-lang.org/development/> (accessed 2026-11-04)
4. Elixir v0.5.0 released. José Valim, elixir-lang.org, 2012-05-25. <https://elixir-lang.org/blog/2012/05/25/elixir-v0-5-0-released/> (accessed 2026-11-04)
5. Elixir v0.6.0 released. José Valim, elixir-lang.org, 2012-08-01. <https://elixir-lang.org/blog/2012/08/01/elixir-v0-6-0-released/> (accessed 2026-11-04)
6. Elixir is great for everything that runs on top of a socket: José Valim, creator of Elixir (interview by Evrone). HackerNoon, 2020-10-20. <https://hackernoon.com/elixir-is-great-for-everything-that-runs-on-top-of-a-socket-jose-valim-creator-of-elixir-4m2l3zhb> (accessed 2026-11-04)
7. Releases. elixir-lang/elixir, GitHub. <https://github.com/elixir-lang/elixir/releases> (accessed 2026-11-04)
8. 2026 Stack Overflow Developer Survey: Technology (data; languages, admired and desired). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (accessed 2026-11-04)
9. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-04)
10. Erlang libraries (Getting started). Elixir team, hexdocs.pm. <https://elixir.hexdocs.pm/erlang-libraries.html> (accessed 2026-11-04)
11. Elixir (home page). The Elixir team, elixir-lang.org. <https://elixir-lang.org/> (accessed 2026-11-04)
12. Install Elixir. The Elixir team, elixir-lang.org. <https://elixir-lang.org/install/> (accessed 2026-11-04)
13. Introduction to Mix (Mix and OTP). Elixir team, hexdocs.pm. <https://elixir.hexdocs.pm/introduction-to-mix.html> (accessed 2026-11-04)
14. Modules and functions (Getting started). Elixir team, hexdocs.pm. <https://elixir.hexdocs.pm/1.18.1/modules-and-functions.html> (accessed 2026-11-04)
15. `lib/` folder of elixir-lang/elixir. GitHub. <https://github.com/elixir-lang/elixir/tree/main/lib> (accessed 2026-11-04)
16. wx (Erlang/OTP documentation). Ericsson AB, erlang.org. <https://www.erlang.org/doc/apps/wx/chapter.html> (accessed 2026-11-04)
17. Getting started: Pattern matching. Elixir team. <https://hexdocs.pm/elixir/pattern-matching.html> (accessed 2026-11-30)
18. Getting started: case, cond and if. Elixir team. <https://hexdocs.pm/elixir/case-cond-and-if.html> (accessed 2026-11-30)
19. Getting started: Processes. Elixir team. <https://hexdocs.pm/elixir/processes.html> (accessed 2026-11-30)
20. Getting started: Structs. Elixir team. <https://hexdocs.pm/elixir/structs.html> (accessed 2026-11-30)
21. Getting started: Protocols. Elixir team. <https://hexdocs.pm/elixir/protocols.html> (accessed 2026-11-30)
22. Getting started: try, catch, and rescue. Elixir team. <https://hexdocs.pm/elixir/try-catch-and-rescue.html> (accessed 2026-11-30)
23. Meta-programming: Macros. Elixir team. <https://hexdocs.pm/elixir/macros.html> (accessed 2026-11-30)
24. Typespecs and behaviors: Typespecs. Elixir team. <https://hexdocs.pm/elixir/typespecs.html> (accessed 2026-11-30)
25. Gradual set-theoretic types. Elixir team. <https://hexdocs.pm/elixir/gradual-set-theoretic-types.html> (accessed 2026-11-30)
26. Stream (module). Elixir team. <https://hexdocs.pm/elixir/Stream.html> (accessed 2026-11-30)
27. Agent (module). Elixir team. <https://hexdocs.pm/elixir/Agent.html> (accessed 2026-11-30)
28. Port (module). Elixir team. <https://hexdocs.pm/elixir/Port.html> (accessed 2026-11-30)
29. Operators (reference). Elixir team. <https://hexdocs.pm/elixir/operators.html> (accessed 2026-11-30)
30. Macro (module). Elixir team. <https://hexdocs.pm/elixir/Macro.html> (accessed 2026-11-30)
31. Mix (module). Elixir team. <https://hexdocs.pm/mix/Mix.html> (accessed 2026-11-30)
32. The Elixir programming language (home page). The Elixir team. <https://elixir-lang.org/> (accessed 2026-11-30)
33. Development & team. The Elixir team. <https://elixir-lang.org/development/> (accessed 2026-11-30)
34. Elixir license file. elixir-lang/elixir. <https://raw.githubusercontent.com/elixir-lang/elixir/main/LICENSE> (accessed 2026-11-30)
35. Elixir v0.5.0 released. José Valim, 2012-05-25. <https://elixir-lang.org/blog/2012/05/25/elixir-v0-5-0-released/> (accessed 2026-11-30)
36. Getting started: Erlang libraries. Elixir team. <https://hexdocs.pm/elixir/erlang-libraries.html> (accessed 2026-11-30)
37. Getting started: Modules and functions. Elixir team. <https://hexdocs.pm/elixir/modules-and-functions.html> (accessed 2026-11-30)
38. Getting started: Recursion. Elixir team. <https://hexdocs.pm/elixir/recursion.html> (accessed 2026-11-30)
39. Module (module). Elixir team. <https://hexdocs.pm/elixir/Module.html> (accessed 2026-11-30)
40. Getting started: Enumerable and Streams. Elixir team. <https://hexdocs.pm/elixir/enumerable-and-streams.html> (accessed 2026-11-30)
