# Which language for which job

Pick a kind of job, then read which languages have a profile that supports
it. Every point below quotes the **Good for** line of a language's
[Expressiveness and abilities](expressiveness.md) section, and every cell there cites an official source. The page does not rank
languages: the largest studies find the effect of a language on defects
"exceedingly small" (Berger and others, 2019; the full reference is in the
[Sources](expressiveness.md#sources) of that page), and a "Good for" line says
what a language's authors or maintainers claim, not what is best.

Advice that the sources do not state is labeled **Our reading**. Where a
profile does not name a job, this page does not either.


- [Software engineering, from simple to complex](#software-engineering-from-simple-to-complex)
- [Math and physics](#math-and-physics)
- [Web back end](#web-back-end)
- [Mobile and desktop apps](#mobile-and-desktop-apps)
- [Systems and embedded](#systems-and-embedded)
- [Data and statistics](#data-and-statistics)
- [Teaching first programming](#teaching-first-programming)
- [Legacy and business systems](#legacy-and-business-systems)
- [What this page cannot tell you](#what-this-page-cannot-tell-you)


## Software engineering, from simple to complex

Three rungs, from a script that glues programs together to a system that must keep running. A rung is our reading; each line quotes what the profile says.


**Simple: scripts, glue and quick prototypes**

- [Bash](../languages/bash/README.md#expressiveness-and-abilities): "automate their common tasks".
- [Lua](../languages/lua/README.md#expressiveness-and-abilities): "configuration, scripting, and rapid prototyping".
- [Perl](../languages/perl/README.md#expressiveness-and-abilities): "quick prototyping, system utilities, software tools, system management tasks".
- [Ruby](../languages/ruby/README.md#expressiveness-and-abilities): "scripting features to process plain text and serialized files, or manage system tasks".
- [Python](../languages/python/README.md#expressiveness-and-abilities): "applied to many different classes of problems".
- [Common Lisp](../languages/lisp/README.md#expressiveness-and-abilities): "fast prototyping capabilities".


**Middle: services and applications**

- [Java](../languages/java/README.md#expressiveness-and-abilities): "many services and applications are built".
- [C#](../languages/csharp/README.md#expressiveness-and-abilities): "You can write apps for phone, desktop, and laptop computers and servers.".
- [Go](../languages/go/README.md#expressiveness-and-abilities): "Use Go for a variety of software development purposes".
- [Kotlin](../languages/kotlin/README.md#expressiveness-and-abilities): "can be used for any kind of development".
- [Clojure](../languages/clojure/README.md#expressiveness-and-abilities): "suitable in those areas where Java is suitable".
- [TypeScript](../languages/typescript/README.md#expressiveness-and-abilities): "better tooling at any scale".


**Complex: large, long-lived or high-assurance systems**

- [Haskell](../languages/haskell/README.md#expressiveness-and-abilities): "including building large systems".
- [Prolog](../languages/prolog/README.md#expressiveness-and-abilities): "more than one million lines of Prolog code".
- [Eiffel](../languages/eiffel/README.md#expressiveness-and-abilities): "programmer productivity and product quality are essential".
- [OCaml](../languages/ocaml/README.md#expressiveness-and-abilities): "static analysis tools, compilers, financial systems".
- [Erlang](../languages/erlang/README.md#expressiveness-and-abilities): "Distributed, reliable, soft real-time concurrent systems".
- [Ada](../languages/ada/README.md#expressiveness-and-abilities): "safety critical".
- [Smalltalk](../languages/smalltalk/README.md#expressiveness-and-abilities): "mission-critical applications".

Our reading: the rungs describe how much the official text says about size and risk, not how hard a language is. A "simple" language can run a large system, and a "complex" one can run a script.

## Math and physics

Numeric arrays, simulation and quantum computing.

- [Fortran](../languages/fortran/README.md#expressiveness-and-abilities): "fast arithmetic computation over large numeric arrays".
- [Julia](../languages/julia/README.md#expressiveness-and-abilities): "scientific and numerical computing".
- [Racket](../languages/racket/README.md#expressiveness-and-abilities): "mathematics and scientific simulation software".
- [Simula](../languages/simula/README.md#expressiveness-and-abilities): "simulation as the standard application package".
- [QCL](../languages/qcl/README.md#expressiveness-and-abilities): "complete implementation and simulation of quantum algorithms".

Our reading: Fortran and Julia state numeric work as their purpose. Racket, Simula and QCL reach this job through simulation or algorithms, so check the profile before you pick one.

## Web back end

Servers, web applications and network services.

- [PHP](../languages/php/README.md#expressiveness-and-abilities): "especially suited for web development".
- [Ruby](../languages/ruby/README.md#expressiveness-and-abilities): "often used for web development".
- [Node.js (JavaScript)](../languages/node/README.md#expressiveness-and-abilities): "designed to build scalable network applications".
- [Elixir](../languages/elixir/README.md#expressiveness-and-abilities): "message-oriented and web real-time systems".
- [Go](../languages/go/README.md#expressiveness-and-abilities): "easier than ever to build services with Go".
- [Java](../languages/java/README.md#expressiveness-and-abilities): "many services and applications are built".
- [Kotlin](../languages/kotlin/README.md#expressiveness-and-abilities): "back end".
- [Scala](../languages/scala/README.md#expressiveness-and-abilities): "busy websites".
- [F#](../languages/fsharp/README.md#expressiveness-and-abilities): "web, cloud, data-science, apps and more".
- [OCaml](../languages/ocaml/README.md#expressiveness-and-abilities): "web development".
- [Perl](../languages/perl/README.md#expressiveness-and-abilities): "web programming".
- [TypeScript](../languages/typescript/README.md#expressiveness-and-abilities): "runs anywhere JavaScript runs".

Our reading: PHP, Ruby and Elixir name the web in their own words. Java, Go and Kotlin name services more broadly. TypeScript is for the JavaScript side (see its profile).

## Mobile and desktop apps

Apps for phones, tablets and desktop computers.

- [Swift](../languages/swift/README.md#expressiveness-and-abilities): "mobile and desktop apps".
- [Dart](../languages/dart/README.md#expressiveness-and-abilities): "a client-optimized language for developing fast apps on any platform".
- [Kotlin](../languages/kotlin/README.md#expressiveness-and-abilities): "Android".
- [Objective-C](../languages/objectivec/README.md#expressiveness-and-abilities): "writing software for OS X and iOS".
- [Delphi](../languages/delphi/README.md#expressiveness-and-abilities): "Rapid application development is a core philosophy".
- [C#](../languages/csharp/README.md#expressiveness-and-abilities): "You can write apps for phone, desktop, and laptop computers and servers.".
- [Visual Basic (VB.NET)](../languages/visual-basic/README.md#expressiveness-and-abilities): "create type-safe .NET apps".
- [Zig](../languages/zig/README.md#expressiveness-and-abilities): "desktop applications".

Our reading: Swift and Objective-C are tied to Apple platforms by their own documents. Dart, Kotlin and C# name several platforms. Delphi and Visual Basic are for desktop work with a visual tool.

## Systems and embedded

Operating systems, devices and real-time software.

- [C](../languages/c/README.md#expressiveness-and-abilities): "The Linux kernel is written in the C programming language".
- [C++](../languages/cpp/README.md#expressiveness-and-abilities): "a bias towards systems programming".
- [Rust](../languages/rust/README.md#expressiveness-and-abilities): "run on embedded devices".
- [Zig](../languages/zig/README.md#expressiveness-and-abilities): "operating system kernels, embedded devices and real-time software".
- [Ada](../languages/ada/README.md#expressiveness-and-abilities): "embedded real-time systems".
- [Assembly (x86-64)](../languages/assembly/README.md#expressiveness-and-abilities): "writing x86-64 code by hand".
- [Swift](../languages/swift/README.md#expressiveness-and-abilities): "systems programming".
- [Erlang](../languages/erlang/README.md#expressiveness-and-abilities): "telecommunication systems".

Our reading: C, C++, Rust, Zig and Ada state the job. Assembly is the lowest level here and ties you to one processor family. Swift and Erlang name systems work next to other jobs.

## Data and statistics

Statistics, graphics and large data sets.

- [R](../languages/r/README.md#expressiveness-and-abilities): "a system for statistical computation and graphics".
- [Scala](../languages/scala/README.md#expressiveness-and-abilities): "analyze huge data sets".
- [F#](../languages/fsharp/README.md#expressiveness-and-abilities): "data-science".
- [Julia](../languages/julia/README.md#expressiveness-and-abilities): "scientific and numerical computing".
- [Fortran](../languages/fortran/README.md#expressiveness-and-abilities): "large numeric arrays".

Our reading: R is the only language here whose profile names statistics. The others name data work as one job among several.

## Teaching first programming

Languages whose own sources say they were meant for teaching.

- [BASIC](../languages/basic/README.md#expressiveness-and-abilities): "It was ideal for introducing beginners to programming".
- [Pascal](../languages/pascal/README.md#expressiveness-and-abilities): "Ideal for teaching.".
- [ALGOL 68](../languages/algol68/README.md#expressiveness-and-abilities): "aid in teaching them to students".
- [Haskell](../languages/haskell/README.md#expressiveness-and-abilities): "suitable for teaching, research, and applications".
- [Prolog](../languages/prolog/README.md#expressiveness-and-abilities): "student assignments".
- [Pseudocode](../languages/pseudocode/README.md#expressiveness-and-abilities): "clear, consistent and unambiguous".

Our reading: BASIC and Pascal were aimed at beginners. Haskell and Prolog also serve research and industry. Pseudocode is for reading, not running. The guide does not rank them; pick by the course you teach.

## Legacy and business systems

Business data processing and older commercial tools.

- [COBOL](../languages/cobol/README.md#expressiveness-and-abilities): "designed to solve business problems".
- [Clipper](../languages/clipper/README.md#expressiveness-and-abilities): "well suited to corporate and commercial applications development".
- [dBASE](../languages/dbase/README.md#expressiveness-and-abilities): "English-like, high-level procedural programming language".
- [Delphi](../languages/delphi/README.md#expressiveness-and-abilities): "Rapid application development is a core philosophy".
- [Visual Basic (VB.NET)](../languages/visual-basic/README.md#expressiveness-and-abilities): "create type-safe .NET apps".

Our reading: the profiles say "business" or "commercial", not "legacy". We group these because their History sections place them in earlier decades; check each History section for dates.

## What this page cannot tell you

- **It repeats claims, it does not test them.** The "Good for" lines are what
  official sources say about the language. The lines are not measurements.
- **A job has more than one answer.** Library support, team skills and the
  platform you must target usually decide more than the language does.
- **Small programs only.** Where a profile reports a run, it is a small
  program, so it says little about a large system.
- **Languages with the same column are close.** See the
  [comparison tables](expressiveness.md#comparison-tables) before you treat
  two lines as a real difference.
