# Smalltalk

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** object-oriented [1]

See also: [paradigms](../../docs/paradigms.md#object-oriented)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | GNU Smalltalk (gst) | ✅ |
| desktop | [desktop/](desktop/) | Pharo 14, Morphic | ✅ |
| web | [web/](web/) | Pharo 14, Zinc HTTP | ✅ |

## History

Smalltalk was created at Xerox PARC by Alan Kay's Learning Research Group, with Dan Ingalls, Adele Goldberg and others. Kay's history dates the first real Smalltalk (Smalltalk-72) to 1972–76 and the release version, Smalltalk-80, to 1980–83 [2]. It was the first language to provide a fully object-oriented programming environment, including an integrated development environment (IDE) with a graphical user interface, all running inside a single virtual machine [3]. Smalltalk-80 was the release version of Smalltalk, developed between 1980 and 1983 [2].

Dan Ingalls' 1997 keynote at OOPSLA, "The Best Ideas in Smalltalk," demonstrated the power of the Smalltalk environment and is considered one of the most influential presentations in programming language history [4].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 1972 | Smalltalk-72, the first version, created at Xerox PARC | [2] |
| 1980 | Work on Smalltalk-80, the release version, begins (it runs to 1983) | [2] |
| 1996 | Squeak 3.0, a free, open-source Smalltalk implementation | [5] |
| 2005 | GNU Smalltalk 2.0, the free GNU implementation | [6] |
| 2008 | Pharo 1.0, a modern, open-source Smalltalk environment | [7] |
| 2013 | Pharo 3.0 with improved tooling and VM | [7] |
| 2022 | Pharo 12 with modern VM and tooling | [7] |

## Market usage today

Smalltalk is no longer among the most widely used languages in industry. The TIOBE Index, November 2026, does not list Smalltalk in the top 50, and its list of positions 51 to 100 does not name it either [8]. However, it remains important in education and research, and the Pharo community is active. Smalltalk's influence is visible in Ruby, JavaScript, Python, and many other languages that adopted its object-oriented concepts, messaging model, and integrated development environment [9].

## Importance then and now

Smalltalk introduced concepts that are now standard in software development: objects as the fundamental unit of computation, message passing as the primary form of communication, a live development environment, and an integrated debugger and inspector [3]. Its influence extends far beyond its direct usage: Ruby's syntax and philosophy, JavaScript's prototype model, and the concept of an IDE all trace back to Smalltalk [9].

Today, Smalltalk is primarily used in education, research, and niche domains. Pharo continues to evolve as a modern Smalltalk environment, with active development in areas such as visual programming, data visualization, and educational tooling [7].

## Comparing the categories

The cli version uses GNU Smalltalk (gst), which can run `.st` scripts from the command line. It is the simplest way to run Smalltalk code without loading an image. The desktop and web versions use Pharo, which is an image-based system. In Pharo, the code runs inside a running Smalltalk image that contains the entire environment, including the Morphic UI toolkit (desktop) and Zinc HTTP Components (web). The image-based model is fundamentally different from the script-based model of GNU Smalltalk.

## Why there is no Flutter desktop

Dart desktop support is handled by Flutter, which requires Xcode on macOS. The Smalltalk desktop version uses Pharo's Morphic toolkit instead, which is part of the Pharo image and does not require external toolchains.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The facts come from the GNU Smalltalk manual and class
reference [10] [11], the GNU Smalltalk home page [6] and the Pharo pages
[12] [13]. The gnu.org site refused automated requests, so the GNU pages were
read from archived copies of the official pages. The ANSI Smalltalk standard
is sold by the standards body and was not read. The Pharo class library
documentation was not read, so "not stated" means "not found in the pages
read". The [comparison page](../../docs/expressiveness.md) puts this language
next to the others.

**Good for:** scripting and headless jobs with GNU Smalltalk, in the project's words "An uncommon feature of it is that it is well-versed to scripting tasks and headless processing" [6], and building applications on an image-based system with Pharo, which calls itself "an attractive platform to build and deploy mission-critical applications" [12]. Guide: [Software engineering, from simple to complex](../../docs/which-language.md#software-engineering-from-simple-to-complex).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | The manual says: "GNU Smalltalk is an implementation that closely follows the Smalltalk-80 language as described in the book Smalltalk-80: the Language and its Implementation by Adele Goldberg and David Robson, which will hereinafter be referred to as the Blue Book." [10] Creators and year: see History [2]. Version: the cli implementation runs GNU Smalltalk 3.2.5; the manual copy prints no version number. Licenses: "the virtual machine and the development environment (compiler and browser) come under the GNU General Public License, while the system class libraries come under the Lesser General Public License." [10] "Pharo is a fully open-source project released under the MIT license." [12] Standard: the manual refers to "the ANSI Standard for Smalltalk" [10]; that text is paywalled and was not read. |
| 2 | Level of abstraction | "In the Smalltalk language, everything is an object." [10] "Even if and while structures are implemented as methods sent to particular objects." [10] Assignment exists: "the assignment operator (left-arrow) is usually represented as :=" [10]. Whole-collection work: "First, pass to binaryBlock thisValue and the first element of the receiver; for each subsequent element, pass the result of the previous evaluation and an element." [11] The pages read give no sentence that separates statements from expressions, and state no algebraic laws. |
| 3 | Paradigms, execution, typing | "The Smalltalk programming language is an object oriented programming language." [10] The manual speaks of "Smalltalk virtual machines" and of optimizations that "make them run many times faster than a naive bytecode interpreter" [10]. Pharo describes itself as "A dynamic, pure, reflective object-oriented programming language in the tradition of Smalltalk" [12]. The tutorial shows a message that fails when the program runs: "we sent a message to the 7 object which was not understood" [10]. Whether the language is strongly typed, and type inference: not stated by official sources. |
| 5 | Where it is used and why | GNU Smalltalk: "An uncommon feature of it is that it is well-versed to scripting tasks and headless processing." [6] Pharo: "Pharo is an attractive platform to build and deploy mission-critical applications." [12] Adoption figures: see Market usage today [8]. |
| 7 | Ecosystem | The manual has a chapter on packages [10]. Pharo: "Pharo has also an association of users" [12]. |
| 8 | Teaching value | Our reading: a student sees that control flow is ordinary message sending [10], so the one-line Hello World uses the same mechanism as every loop and condition, and that Pharo runs code inside a live image [12]. |
| 9 | Hello World | [cli](cli/), [desktop](desktop/) and [web](web/) implementations (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of files edited. Related fact: "A similar syntax is used to define new methods in an existing class." [10] |
| E2 Extension | Not stated by official sources whether a forgotten case is found before run time. The same manual shows the opposite style: an unknown message is reported when it is sent [10]. |
| E3 Domain modeling | Not stated by official sources that illegal states are rejected before run time. Variants (sum types) were searched for and not found. Truth values are two instances: "I have two instances in the Smalltalk system: true and false." [11] |
| E4 Information hiding | Class names are kept apart by namespaces: "But they do solve the problem of clashes between class names, or between class names and pool dictionary names." [10] Callers reach an object only through messages: "when you want to perform an operation on an object, you can only send it a message, and the object picks up the method that corresponds to that message." [10] Visibility levels: not stated by official sources. |
| E5 Notation | Whole-collection operators are messages on collections: "First, pass to binaryBlock thisValue and the first element of the receiver; for each subsequent element, pass the result of the previous evaluation and an element." [11] Users define operators as binary selectors: "Each binary message is a binary selector, constructed from one or two characters, and an argument which is also provided by a primary." [10] An array-language notation: not stated by official sources. |
| E6 Concurrency | "fork Create a new process executing the receiver and start it" [11] "valueWithoutPreemption Evaluate the receiver with external interrupts disabled." [11] A warning about combining named state with concurrency: not stated by official sources. |
| E7a Growing: vocabulary | User-defined operators: yes [10]. Generics: not stated by official sources. Value types: not stated by official sources. User words look like built-in ones: "Even if and while structures are implemented as methods sent to particular objects." [10] |
| E7b Growing: rules of meaning | Macros: not stated by official sources; searched the manual and the class reference for "macro" (only C interface macros) and "syntax extension". |
| E8 Price and escape hatches | Memory: "These parts include a generation scavenger, a mark & sweep collectory with an incremental sweep phase, and a compactor." [10] Speed: "they do perform some optimizations on Smalltalk code which make them run many times faster than a naive bytecode interpreter." [10] Escape hatch: "These features include support for calling C functions from within Smalltalk, accessing environment variables, and controlling various aspects of compilation and execution monitoring." [10] |

**Scale of evidence:** every cell comes from the GNU Smalltalk manual and
class reference [10] [11], the GNU home page [6] and the Pharo pages [12]
[13], read 2026-12-02. The ANSI standard and the Pharo class documentation
were not read. Thirteen of the 25 concept cells are "not stated by official
sources".

**Insights**

1. "In the Smalltalk language, everything is an object." [10] The manual adds
   that classes, blocks and stack frames are objects too [10]. Our reading: the
   language gives a student one idea to learn, sending a message, and builds
   conditions and loops on it.
2. "Even if and while structures are implemented as methods sent to
   particular objects." [10] Our reading: a user class can offer a method that
   behaves like a control structure, because the language has no separate
   statement forms for them in the pages read.
3. "At my heart, I am something like the goto instruction; my creation sets
   the label, and my methods do the jump." [11] Our reading: GNU Smalltalk
   offers continuations as a class, and builds generators on them [10].
4. "Generators use continuations, but they shield the users from their
   complexity by presenting the same simple interface as streams." [10] Our
   reading: a library can hide a complex control mechanism behind an
   ordinary interface.

**Use it when / avoid it when:** use it for scripting and headless jobs, in
the project's words: "An uncommon feature of it is that it is well-versed to
scripting tasks and headless processing." [6] The project states no
avoid-when sentence. The closest sourced limit is: "So, GNU Smalltalk
namespaces cannot yet solve 100% of the problem of clashes between extensions
to a class" [10]

## Sources

1. Smalltalk-80: The Language. Goldberg, A. and Robson, D. Addison-Wesley, 1983. <https://archive.org/details/smalltalk-80> (accessed 2026-11-06)
2. The Early History of Smalltalk. Alan C. Kay. ACM SIGPLAN Notices 28(3), 1993 (HOPL-II). <https://worrydream.com/EarlyHistoryOfSmalltalk/> (accessed 2026-11-17)
3. The Best Ideas in Smalltalk. Dan Ingalls, OOPSLA 1997 keynote. <https://www.youtube.com/watch?v=SFU2bHuXnkk> (accessed 2026-11-06)
4. The Best Ideas in Smalltalk (transcript). Dan Ingalls. <https://www.squeakfoundation.org/the-best-ideas-in-smalltalk> (accessed 2026-11-06)
5. Squeak. Squeak Foundation. <https://squeak.org> (accessed 2026-11-06)
6. GNU Smalltalk. GNU Project. <https://www.gnu.org/software/smalltalk/> (accessed 2026-11-06; archived copy: <https://web.archive.org/web/20261103070437/http://www.gnu.org/software/smalltalk/>, accessed 2026-11-22)
7. Pharo. Pharo Project. <https://pharo.org> (accessed 2026-11-06)
8. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-20)
9. Influence of Smalltalk. Wikipedia. <https://en.wikipedia.org/wiki/Smalltalk#Influence> (accessed 2026-11-06)
10. GNU Smalltalk User's Guide. GNU Project. <https://web.archive.org/web/20250520190012/https://www.gnu.org/software/smalltalk/manual/gst.html> (archived copy of the manual on gnu.org, accessed 2026-12-02)
11. GNU Smalltalk Library Reference, base classes. GNU Project. <https://web.archive.org/web/20240911190137/http://www.gnu.org/software/smalltalk/manual-base/gst-base.html> (archived copy of the reference on gnu.org, accessed 2026-12-02)
12. About Pharo. Pharo Project. <https://pharo.org/about> (accessed 2026-12-02)
13. Pharo license file. Pharo Project. <https://raw.githubusercontent.com/pharo-project/pharo/Pharo14/LICENSE> (accessed 2026-12-02)
