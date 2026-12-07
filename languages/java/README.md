# Java

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** object-oriented. The Java Language Specification describes
Java as "a general-purpose, concurrent, class-based, object-oriented
language" [1]. In practice this means that every piece of code lives
inside a class, even a one-line Hello World. Later versions added
functional features such as lambdas (Java 8) [7], which the
[desktop](desktop/) version uses once.

See also: [paradigms](../../docs/paradigms.md#object-oriented) (how this paradigm
compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | JDK 21, Maven | ✅ |
| desktop | [desktop/](desktop/) | JavaFX, Maven | ✅ |
| desktop (Swing variant) | [desktop-swing/](desktop-swing/) | Swing (JDK), Maven | ✅ |
| web | [web/](web/) | Spring Boot, Maven | ✅ |
| web + separate front end | [web-react/](web-react/) | Spring Boot API + React (Vite) | ✅ |

## History
Java started in 1991 at Sun Microsystems. Sun's own account says it "was
created as a programming tool in a small, closed-door project initiated by
Patrick Naughton, Mike Sheridan, and James Gosling of Sun in 1991", and
that "creating a new language wasn't even the point of 'the Green
Project'" [2]. The team built a handheld device, the *7 ("StarSeven"), and
"it ran on an entirely new, processor-independent language" written by
Gosling: "Gosling called the new language 'Oak,' after the tree outside
his window" [2]. The Computer History Museum dates the first
demonstration of Oak to 1992-09-02 [3].

Java was announced to the public on 1995-05-23, at SunWorld, where Sun and Netscape said it "was going to be
incorporated into Netscape Navigator" [2]. Sun released Java 1.0 on
1996-01-23 [4]. The 1996 white paper by Gosling and Henry McGilton
lists the design goals: "Simple, Object Oriented, and Familiar", "Robust
and Secure", "Architecture Neutral and Portable", "High Performance" and
"Interpreted, Threaded, and Dynamic" [5].

Java code is compiled by `javac` into `.class` files that contain
"bytecodes — the machine language of the Java Virtual Machine", and the
`java` launcher runs them on a JVM [6]. That is why every Java folder in
this repository has a `build.sh`, and why the same `.jar` runs on any operating
system that has a JVM.

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 1991 | The Green Project starts at Sun (Naughton, Sheridan, Gosling) | [2] |
| 1992-09-02 | First demonstration of the language, then called Oak | [3] |
| 1995-05-23 | Java announced at SunWorld, to be included in Netscape Navigator | [2] |
| 1996-01-23 | Java 1.0 available for download | [4] |
| 2004 | J2SE 5.0 adds generics, among other features | [8] |
| 2006-11 | Sun announces it is open-sourcing Java under the GPL v2 (OpenJDK) | [9] |
| 2010-01-27 | Oracle completes its acquisition of Sun Microsystems | [10] |
| 2014-03-18 | Java 8: lambda expressions ("Project Lambda") | [7] |
| 2017-09-21 | Java 9: the module system | [11] |
| 2017-09 | Proposal for a new feature release every six months, with periodic long-term support (LTS) releases | [12] |
| 2018-09-25 | Java 11 | [13] |
| 2021-09-14 | Java 17 (LTS) | [14] |
| 2023-09-19 | **Java 21 (LTS), the version used in this repository**: virtual threads, record patterns, pattern matching for `switch` | [15] |
| 2025-09-16 | Java 25 (LTS): compact source files and instance `main` methods (JEP 512) | [16][17] |
| 2026-09-15 | Java 27, the newest release at the time of writing | [18] |

Today OpenJDK "ships a feature release every six months according to a
strict, time-based model" [18]. Oracle lists "Java SE 8, 11, 17, 21, and
25" as LTS releases, plans the next LTS for September 2027 (Java 29), and
gives Java 21 Premier Support until September 2028 [19].

## Market usage today
Every number below has its date and source. They change every year.

- **TIOBE Index, October 2026:** Java is #4 with a rating of 8.41% (it was
  also #4 a year earlier) [20].
- **Stack Overflow Developer Survey 2026:** 27.6% of all respondents to the
  programming languages question used Java (3,885 of 14,099) [21]. In
  the web frameworks question, 12.8% used Spring Boot and 41.5% used
  React (base 10,281 respondents) [21].
- **Vendor claim (Oracle, not independent):** Oracle's Java page calls
  Java "the #1 programming language and development platform" and speaks
  of "more than 73 billion Java Virtual Machines worldwide" [23]. It gives
  no method or date for these figures, so they are marketing claims, not measurements.

## Importance then and now
- **Then (1990s):** the white paper argued that a language for networked
  computers "must be architecture neutral, portable, and dynamically
  adaptable" [5]. Its promise to programmers was: "Write your applications
  once, and you never need to port them--they will run without modification
  on multiple operating systems and hardware architectures" [5]. The
  JVM made that possible, because programs ship as bytecode instead of
  machine code [6].
- **Open source (2006–2007):** Sun announced it was open-sourcing "its
  entire Java stack ... under the GNU General Public License, version 2"
  [9]. Today's JDK releases are developed in the OpenJDK project [18], and
  Eclipse Temurin, the JDK used here, is "Built on OpenJDK" [22].
- **Now:** Java is #4 in TIOBE (October 2026) and was used by 27.6% of
  Stack Overflow's 2026 respondents [20][21]. Spring Boot, the framework of
  the [web](web/) versions, is the only Java framework with a double-digit
  share in that survey's web frameworks question [21].
- **In teaching:** a Java Hello World has long needed a class, `public
  static void main` and `System.out`, all before the first line of output.
  The OpenJDK project itself took this up: JEP 512 (final in Java 25) aims
  to let "beginners ... write their first programs without needing to
  understand" those features [17]. See the [cli README](cli/README.md#step-by-step-walkthrough)
  for the shorter form.

## Comparing the categories
| | [cli](cli/) | [desktop](desktop/) | [desktop-swing](desktop-swing/) | [web](web/) | [web-react](web-react/) |
|---|---|---|---|---|---|
| Lines of Java (no comments, no imports) | 6 | 24 (9 are the self-check) | 25 (10 are the self-check) | 12 | 13 (+ 15 lines of JavaScript) |
| Library | none (`System.out`) | JavaFX 21 (OpenJFX) | Swing (in the JDK) | Spring Boot 4.1 (Spring MVC, Tomcat) | Spring Boot 4.1 + React 19, Vite 8 |
| Entry point | `main` prints and returns | `main` → `launch()` → `start(Stage)` | `main` → `invokeLater()` → builds the window on the event dispatch thread | `main` → `SpringApplication.run()` | the same, plus `main.jsx` in the browser |
| Build output (`build.sh`) | `target/hello-cli.jar` | `target/hello-desktop.jar` + `target/lib/` (JavaFX) | `target/hello-swing.jar` | executable JAR with Spring and Tomcat inside | API JAR + `frontend/dist/` |
| How it runs | `java -jar` | `java --module-path target/lib --add-modules javafx.controls ...` | `java -jar` | `java -jar`, serves until Ctrl+C | `java -jar` + `vite preview`, both until Ctrl+C |
| Output | text on stdout | a native window | a native window | HTML from the server | JSON from the server; HTML drawn by React in the browser |
| Extra install | none | none (Maven downloads JavaFX) | none | none (Maven downloads Spring Boot) | Node.js; `npm ci` |

What stays the same: every version is a Maven project with the same
`src/main/java` layout, compiled by `javac` to bytecode and run by the
JVM, so all five have a `build.sh`. Compare the [Python](../python/README.md)
versions, which have none. What differs is which code runs the main loop. The cli
runs `main` and ends. In the desktop versions JavaFX or Swing waits for
window events. Swing and JavaFX are compared in the
[desktop-swing README](desktop-swing/README.md#swing-or-javafx). In the
web versions Tomcat waits for HTTP requests. In web-react, two programs
work together: the browser runs React, and React asks the Java server
for data.

All four categories are implemented for Java, plus a second desktop
version with Swing. For this reason the page has no "why no <category>"
section.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Java facts come from the Java Language Specification
[25], the Java SE API documentation [26], the OpenJDK enhancement proposals
[27] [28], the OpenJDK pages [29] [30] and Oracle's Java pages [24] [31]. The
online documents are for Java SE 27. The [comparison page](../../docs/expressiveness.md) puts this
language next to the others.

**Good for:** services and applications. Oracle's Java page says Java provides "the reliable platform upon which many services and applications are built." [31] Guide: [Software engineering, from simple to complex](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Web back end](../../docs/which-language.md#web-back-end).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | Started at Sun by Patrick Naughton, Mike Sheridan and James Gosling (see History) [2][3]. "Java is a programming language and computing platform first released by Sun Microsystems in 1995." [31] Current version: "Java SE 27 Released September 2026 as JSR 402" [24]. License: OpenJDK's JDK binaries are "GPL-licensed" [29]. Standard: a Language Specification for each Java SE release [24]. |
| 2 | Level of abstraction | In the specification's words: "The Java programming language is a relatively high-level language, in that details of the machine representation are not available through the language." [25] Variables are storage: "A variable is a storage location" [25]. Statements and expressions are separate: "Certain kinds of expressions may be used as statements by following them with semicolons." [25] Whole-collection work is in the library: streams and `Arrays` [26]. The specification states no algebraic laws. |
| 3 | Paradigms, execution, typing | The Java language is "a general-purpose, concurrent, class-based, object-oriented language" [25]. Normally compiled to bytecode and run by a virtual machine, with "optional machine code generation and dynamic optimization" [25]. "The Java programming language is a statically typed language" and "also a strongly typed language" [25]; run-time checks such as checked casts and exceptions also exist, so checking is both (our reading). Inference is local: `var` for local variables and target typing for lambdas [25]. |
| 5 | Where it is used and why | Oracle's page says Java powers "a large share of today's digital world" [31]. That is the vendor's statement, not a survey. See also Importance then and now. |
| 7 | Ecosystem | The sources read name no package manager. The base library is "the foundational APIs of the Java SE Platform" [26]. Governance: the OpenJDK Community works on implementations "as defined by the Java Community Process" [30]. |
| 8 | Teaching value | Not stated by official sources in the pages read. |
| 9 | Hello World | [cli](cli/), [desktop](desktop/), [desktop-swing](desktop-swing/), [web](web/) and [web-react](web-react/) implementations (see Implementations).  |

| Question | Answer |
|---|---|
| E1 Locality |  Sealed types "restrict which other classes or interfaces may extend or implement them" [27]. |
| E2 Extension | Not stated by official sources in the pages read. |
| E3 Domain modeling | Not stated by official sources in the pages read. |
| E4 Information hiding | Units are the class, the package and the module [25]. "If a package is not exported by a module, then only code inside the module may access its classes and interfaces." [25] Visibility levels: public, protected, package access and private [25]. An interface can keep a representation out: "Interfaces have no instance variables" [25]. |
| E5 Notation | The pages read state no user-defined operators; not stated by official sources. Arrays are objects [25] and whole-collection work is a library [26].  |
| E6 Concurrency | Shared-memory threads, with monitors as the basic mechanism: "The most basic of these methods is synchronization, which is implemented using monitors." [25] The library has concurrent utilities and atomics [26]; virtual threads are "scheduled by the Java runtime rather than the operating system" [26]. Named state and concurrency are combined; the specification says: "When code contains a data race, counterintuitive results are often possible." [25] It names no undefined behavior in the pages read.  |
| E7a Growing: vocabulary | User-defined operators: not stated by official sources. Generics: yes, "A class is generic if the class declaration declares one or more type variables" [25]. Value types: not stated in the specification pages read; JEP 401 proposes value objects as a preview for release 28 [28]. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated in the pages read. |
| E8 Price and escape hatches | "The language does not include any unsafe constructs, such as array accesses without index checking" [25], and it has "automatic storage management, typically using a garbage collector" [25]. Escape hatches: native methods, "implemented in platform-dependent code, typically written in another programming language such as C" [25], and the foreign function API, "low-level access to memory and functions outside the Java runtime" [26]. |

**Scale of evidence:** reference-text cells come from [24], [25], [26], [27],
[28], [29], [30] and [31] (Java SE 27 documents, read 2026-11-30).

**Insights**

1. Tagged variants are built from sealed types, records and an exhaustive
   `switch` [25] [27].  Our reading: the sealed-type rule is part of the language, since sealed types "restrict which other classes or interfaces may extend or implement them" [27].
2. The memory model is part of the language specification: the data-race
   definition is in the Language Specification, chapter 17 [25]. The pages
   read promise only that "counterintuitive results are often possible"; they
   name no undefined behavior. Our reading: the guarantees for a race are
   weaker than for a synchronized program, not absent.
3. User-defined value types are not in the specification pages read, and a
   `record` is a class [26]. Our reading: a student comparing a record with a
   C++ struct should know the record is not a by-value type in Java SE 27;
   JEP 401 proposes value objects, "immutable and lack object identity", as a
   preview for release 28 [28].

**Use it when / avoid it when:** use it when you want a general-purpose
language that many people can learn: "It is designed to be simple enough that
many programmers can achieve fluency in the language." [25] Avoid it for
research-style experiments: "It is intended to be a production language, not
a research language" [25]. The project states no non-goal of its own; the
second part is the closest sourced limit.

## Sources

1. The Java Language Specification, Java SE 21 Edition, Chapter 1. Introduction. Oracle. <https://docs.oracle.com/javase/specs/jls/se21/html/jls-1.html> (accessed 2026-10-31)
2. Java Technology: The Early Years. Jon Byous, Sun Microsystems, 1998 (Internet Archive copy). <https://web.archive.org/web/20051230031802/http://java.sun.com/features/1998/05/birthday.html> (accessed 2026-10-31)
3. James Gosling. Computer History Museum. <https://computerhistory.org/profile/james-gosling/> (accessed 2026-10-31)
4. JavaSoft Ships Java 1.0 (Sun Microsystems press release, 1996-01-23; Internet Archive copy of the tech-insider.org transcript). <https://web.archive.org/web/20221231225635/https://www.tech-insider.org/java/research/1996/0123.html> (accessed 2026-10-31)
5. The Java Language Environment (white paper, May 1996). James Gosling and Henry McGilton, Sun Microsystems; hosted by Oracle. <https://www.oracle.com/java/technologies/language-environment.html> (accessed 2026-10-31)
6. About the Java Technology (The Java Tutorials). Oracle. <https://docs.oracle.com/javase/tutorial/getStarted/intro/definition.html> (accessed 2026-10-31)
7. JDK 8. OpenJDK. <https://openjdk.org/projects/jdk8/> (accessed 2026-10-31)
8. J2SE 5.0 New Features. Oracle. <https://docs.oracle.com/javase/1.5.0/docs/relnotes/features.html> (accessed 2026-10-31)
9. One giant leap, two small steps. Mark Reinhold (Sun Microsystems), 2006-11-12. <https://mreinhold.org/blog/one-giant-leap> (accessed 2026-10-31)
10. Oracle Completes Acquisition of Sun (press release, 2010-01-27, SEC filing). Oracle Corporation / U.S. SEC. <https://www.sec.gov/Archives/edgar/data/1341439/000119312510015241/dex991.htm> (accessed 2026-10-31)
11. JDK 9. OpenJDK. <https://openjdk.org/projects/jdk9/> (accessed 2026-10-31)
12. Moving Java Forward Faster. Mark Reinhold, 2017-09-06. <https://mreinhold.org/blog/forward-faster> (accessed 2026-10-31)
13. JDK 11. OpenJDK. <https://openjdk.org/projects/jdk/11/> (accessed 2026-10-31)
14. JDK 17. OpenJDK. <https://openjdk.org/projects/jdk/17/> (accessed 2026-10-31)
15. JDK 21. OpenJDK. <https://openjdk.org/projects/jdk/21/> (accessed 2026-10-31)
16. JDK 25. OpenJDK. <https://openjdk.org/projects/jdk/25/> (accessed 2026-10-31)
17. JEP 512: Compact Source Files and Instance Main Methods. OpenJDK. <https://openjdk.org/jeps/512> (accessed 2026-10-31)
18. JDK Project (release list and cadence). OpenJDK. <https://openjdk.org/projects/jdk/> (accessed 2026-10-31)
19. Oracle Java SE Support Roadmap (updated 2026-10-20). Oracle. <https://www.oracle.com/java/technologies/java-se-support-roadmap.html> (accessed 2026-10-31)
20. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-10-31)
21. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (accessed 2026-10-31)
22. Eclipse Temurin. Eclipse Adoptium. <https://adoptium.net/temurin/> (accessed 2026-10-31)
23. Java Software. Oracle. <https://www.oracle.com/java/> (accessed 2026-10-31)
24. Java SE Specifications. Oracle. <https://docs.oracle.com/javase/specs/> (accessed 2026-11-30)
25. The Java Language Specification, Java SE 27 Edition. Oracle. <https://docs.oracle.com/javase/specs/jls/se27/html/> (accessed 2026-11-30)
26. Java SE 27 and JDK 27 API documentation. Oracle. <https://docs.oracle.com/en/java/javase/27/docs/api/java.base/> (accessed 2026-11-30)
27. JEP 409: Sealed Classes. OpenJDK. <https://openjdk.org/jeps/409> (accessed 2026-11-30)
28. JEP 401: Value Objects (Preview). OpenJDK. <https://openjdk.org/jeps/401> (accessed 2026-11-30)
29. OpenJDK (home page). OpenJDK. <https://openjdk.org/> (accessed 2026-11-30)
30. OpenJDK Bylaws. OpenJDK. <https://openjdk.org/bylaws> (accessed 2026-11-30)
31. What is Java and why do I need it?. Oracle (java.com). <https://www.java.com/en/download/help/whatis_java.html> (accessed 2026-11-30)
