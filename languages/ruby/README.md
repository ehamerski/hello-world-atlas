# Ruby

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** object-oriented, with imperative and functional features. The
official site describes Ruby as a language that "balanced functional
programming with imperative programming" [1], and states that "In Ruby,
everything is an object" [1]. The Hello World programs here use only
the imperative style: statements run top to bottom, and the web versions
pass a block (a piece of code) to a method.

See also: [paradigms](../../docs/paradigms.md#every-language-and-its-paradigm)
(how this paradigm compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Ruby (`ruby`) | ✅ |
| desktop | [desktop/](desktop/) | Ruby/Tk (`tk` gem), Tcl/Tk | ✅ |
| web | [web/](web/) | Sinatra, Puma | ✅ |
| web-rails | [web-rails/](web-rails/) | Ruby on Rails, Puma | ✅ |

## History
Yukihiro "Matz" Matsumoto created Ruby. The official FAQ summarizes his
1999 account [2]:

- "Ruby was born on February 24, 1993." He was "talking with my colleague
  about the possibility of an object-oriented scripting language."
- He knew Perl, but "didn’t like it really, because it had the smell of a toy
  language". He knew Python too, but "didn’t think it was a true
  object-oriented language—OO features appeared to be an add-on to the
  language."
- "I really wanted a genuine object-oriented, easy-to-use scripting
  language. I looked for, but couldn’t find one. So, I decided to make it."
- "It took several months to make the interpreter run." He added "iterators,
  exception handling, garbage collection", and "reorganized the features of
  Perl into a class library".
- "I posted Ruby 0.95 to the Japanese domestic newsgroups in Dec. 1995."

The language was named after a gemstone: "Influenced by Perl, Matz wanted to use
a jewel name for his new language, so he named Ruby after a colleague’s
birthstone" [3].
The official site lists the languages that Matz blended: "Perl, Smalltalk,
Eiffel, Ada, and Lisp" [1]. It credits Smalltalk for giving "methods and
instance variables to all of its types", and quotes Matz on blocks: "in Ruby
closures, I wanted to respect the Lisp culture" [1].

Ruby grew with the web. The same page says that "Much of the growth is
attributed to the popularity of software written in Ruby, particularly the
Ruby on Rails web framework" [1]. Rails is a separate project, a framework
written in Ruby; see [web-rails](web-rails/README.md#language-and-framework)
for the difference between a language and a framework.

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 1993-02-24 | Ruby is conceived (Matz's own date, corrected in a later post) | [2] |
| 1995-12 | Ruby 0.95 posted to the Japanese newsgroups, the first public release | [2] |
| 2003-08-04 | Ruby 1.8.0 | [4] |
| 2005-12-13 | Ruby on Rails 1.0, announced "15 months after the first public release" | [5] |
| 2006 | "Ruby achieved mass acceptance"; TIOBE names Ruby its programming language of the year | [1][6] |
| 2007-12-25 | Ruby 1.9.0 | [4] |
| 2013-02-24 | Ruby 2.0.0, "the first stable release of the Ruby 2.0 series" | [7] |
| 2020-12-25 | Ruby 3.0.0, with the goals "performance, concurrency, and Typing" | [8] |
| 2025-10 | Rails 8.1, the series used in this repository | [9] |
| 2025-12-25 | Ruby 4.0.0, which "introduces “Ruby Box” and “ZJIT”" | [10] |
| 2026-09-15 | Ruby 4.0.7, the version used in this repository | [4] |

The maintenance page lists a release date of 25 December for every minor
version from 2.1 (2013-12-25) to 4.0 (2025-12-25) [11].

## Market usage today
Every number below has its date and source. They change every year.

- **TIOBE Index, October 2026:** Ruby is #28, with a rating of 0.53% [12].
  The official Ruby site says, without a year, that Ruby "is ranked among
  the top 10 on most of the indices" [1]; the 2026 figure above is lower.
- **Stack Overflow Developer Survey 2026:** 5.8% of the respondents to the
  programming languages question used Ruby (823 of 14,099) [13]. In the web
  frameworks question, 5.7% used Ruby on Rails (583 of 10,281) [13].
- **TIOBE "Programming Language of the Year":** Ruby won it in 2006 [6].
  The award goes to "the programming language that has the highest rise in
  ratings in a year" [6].
- **Rails site, 2026-11-04:** "There have been many hundreds of thousands of
  apps created with Rails since its inception", and "Over six thousand
  people have contributed code to Rails" [14]. This is the Rails project's
  own statement, not an independent count.

## Importance then and now
- **Then (1993–2006):** Matz wanted an object-oriented scripting language
  and found none he liked [2]. Matz posted the first release to
  Japanese newsgroups, and "highly active mailing lists have been
  established and web pages formed" since [2]. The official site dates the
  language's "mass acceptance" to 2006 [1].
- **Rails:** Rails 1.0 came out in 2005 [5]. The Rails site describes Rails
  as a "full-stack framework" [14], and the official Ruby site attributes
  much of Ruby's growth to it [1].
- **Now:** Ruby sits in the middle of the 2026 rankings: #28 at TIOBE,
  5.8% of the Stack Overflow respondents [12][13]. It still has a yearly
  release rhythm [11] and a major version, 4.0, from December 2025 [10].
  Rails is current too: version 8.1.4.1 was released on 2026-11-04 [14].

## Comparing the categories
| | [cli](cli/) | [desktop](desktop/) | [web](web/) | [web-rails](web-rails/) |
|---|---|---|---|---|
| Lines of Ruby (without comments) | 1 | 16 (7 are the self-check) | 6 | 18 |
| What it uses | built-in `puts` | `tk` gem (Ruby/Tk) and Tcl/Tk | Sinatra and Puma | Rails (railties, actionpack), Rackup, and Puma |
| Extra install | none | Tcl/Tk (Homebrew `tcl-tk`), a C compiler, and the gem in `vendor/bundle` | gems in `vendor/bundle` (`Gemfile`) | gems in `vendor/bundle` (`Gemfile`) |
| Build step | none | none for the program; the gem is compiled by `bundle install` | none | none |
| How it runs | top to bottom, then exits | `Tk.mainloop` event loop until the window closes | `ruby app.rb`: Sinatra starts Puma, which serves until Ctrl+C | `rackup config.ru`: Puma calls the Rails app until Ctrl+C |
| Output | text on stdout | a native window | an HTML page over HTTP on `localhost:8080` | the same, from a Rails controller |

The cli version is a straight list of statements, with no library and no
build step. The desktop and web versions hand control to a loop that waits
for events (a click or an HTTP request) and calls your code when one arrives.
The three that use a library list it in a `Gemfile`, and Bundler installs
exactly the versions in `Gemfile.lock` into the project folder.

The two web versions show the difference between a small framework and a
large one on the same language. Sinatra needs one file and one block per
route. Rails separates the route (`root to: "hello#index"`) from the
handler (a method of a controller class) and connects them by a naming
convention, which pays off when an application has many routes, models, and
views. The [web-rails README](web-rails/README.md#language-and-framework)
has the full comparison.

All four categories planned for Ruby are implemented, so this page has no
"why no <category>" section.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Ruby facts come from the Ruby 4.0 documentation
(syntax pages and core class pages) [17] [18] [19] [20] [21] [22] [23]
[24] [25] [26] [27] [28] [29] [30] [31] [32] [33] [34] [35]
[36] [40] [41] [42] and from the project website [1] [15] [16] [37]
[38] [39]. The standard library pages were not read in full, so "not
stated" means "not found in the pages read". The
[comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** web development and scripting, in the project's words: "Ruby is an interpreted object-oriented programming language often used for web development. It also offers many scripting features to process plain text and serialized files, or manage system tasks." [17] Guide: [Software engineering, from simple to complex](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Web back end](../../docs/which-language.md#web-back-end).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | Created by Yukihiro Matsumoto, who "blended parts of his favorite languages (Perl, Smalltalk, Eiffel, Ada, and Lisp)" [1]. "Since its public release in 1995, Ruby has drawn devoted coders worldwide." [1] Current version: "The current stable version is 4.0.10." [15] License: "You can redistribute it and/or modify it under either the terms of the 2-clause BSDL (see the file BSDL), or the conditions below:" [16] Standard: not stated by official sources; the website, license page, README and FAQ were searched for a published standard. See History [2]. |
| 2 | Level of abstraction | "In Ruby, everything is an object. Every bit of information and code can be given their own properties and actions." [1] Assignment makes variables: "Assignment creates a local variable if the variable was not previously referenced." [18] Control constructs are expressions: "All the expressions described here return a value." [19] Whole-collection work: "+: Returns an array containing all elements of self followed by all elements of a given array." [32] Module Enumerable "provides methods that are useful to a collection class" [42]. The documentation states no algebraic laws. |
| 3 | Paradigms, execution, typing | "a new language that balanced functional programming with imperative programming" [1]. "Ruby is an interpreted object-oriented programming language often used for web development." [17] The pages read do not say whether Ruby is statically or dynamically typed, do not use the word "strong", and do not describe type inference. Arguments are converted at call time: "Implicitly convertible to that class, in which case the called method converts the object" [34]. |
| 5 | Where it is used and why | "Much of the growth is attributed to the popularity of software written in Ruby, particularly the Ruby on Rails web framework." [1] Adoption figures: see Market usage today. |
| 7 | Ecosystem | "Gem: A package management framework for Ruby" [37]; the RubyGems guides cover installing and publishing gems [38]. "The Ruby Standard Library is a large collection of classes and modules you can require in your code to gain additional features." [37] Community: "This website is proudly maintained by members of the Ruby community." [39] A governance page was not found on the pages read. |
| 8 | Teaching value | Our reading: a student sees that Ruby has no primitive types that stand apart from objects, that operators are methods [1], and that even a control construct returns a value [19], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/), [desktop](desktop/), [web](web/) and [web-rails](web-rails/) implementations (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of files edited. Searched the pages on modules and classes [21], refinements [23], Data [25] and pattern matching [41]. Related fact: "Due to Ruby's open classes you can redefine or add functionality to existing classes." [23] |
| E2 Extension | Not stated by official sources whether a forgotten case is found before run time. Searched the same pages. Pattern matching is described as "checking the structure and binding the matched parts to local variables" [41]. |
| E3 Domain modeling | Not stated by official sources that illegal states are rejected before run time. Records: "Class Struct provides a convenient way to create a simple class that can store and fetch values." [24] Immutable values: "it is meant to be a storage for immutable atomic values" [25]. Tagged variants (sum types) were searched for and not found. |
| E4 Information hiding | The unit is the module or the class: "A Module is a collection of methods and constants." [40] Visibility: "Ruby has three types of visibility. The default is public." [21] "The second visibility is protected." [21] |
| E5 Notation | Whole-collection work uses the Array and Enumerable methods [32] [42], and chains can be lazy: "Enumerator::Lazy is a special type of Enumerator, that allows constructing chains of operations without evaluating them immediately, and evaluating values on as-needed basis." [28] "Ruby's operators are syntactic sugar for methods." [1] Operators are method names: "Each of these operators accepts only one argument." [20] Closures: "Proc objects are closures, meaning they remember and can use the entire context in which they were created." [26] Element-wise array arithmetic: not stated by official sources. |
| E6 Concurrency | Three units: "Threads are the Ruby implementation for a concurrent programming model." [29] "Ractors do not share all objects with each other." [30] "Fibers are primitives for implementing light weight cooperative concurrency in Ruby." [31] Threads share objects, so state is guarded: "Thread::Mutex implements a simple semaphore that can be used to coordinate access to shared data from multiple concurrent threads." [36] `Ractor` objects forbid it: "across ractors, thread-safety concerns such as data-races and race-conditions are not possible." [30] Queues pass values between threads: "It is especially useful in threaded programming when information must be exchanged safely between multiple threads." [35] |
| E7a Growing: vocabulary | User-defined operators on user types: yes, "You can redefine them as well." [1] Generics: not stated by official sources. Value types: not stated as copy-by-value; Data is immutable storage [25]. User words look like built-in ones: "you could add such a method to Ruby's builtin Numeric class." [1] A new number class implements "coerce" [33]. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated in the pages read. Related, not syntax extension: "Due to Ruby's open classes you can redefine or add functionality to existing classes." [23] |
| E8 Price and escape hatches | "Unfortunately the scope of such changes is global." [23] "Creating an alternate meaning for the operator may lead to confusion as the user expects plus to add things, minus to subtract things, etc." [20] "On CRuby (the default implementation), the Global Virtual Machine Lock (GVL) is held per ractor, so ractors can run in parallel." [30] Escape hatches: "Writing C extensions in Ruby is easier than in Perl or Python, with a very elegant API for calling Ruby from C." [1] Performance claims: not stated by official sources in the pages read. |

**Scale of evidence:** every cell comes from the Ruby 4.0 documentation pages
and the project website pages listed above, read 2026-12-01. The full
standard library reference was not read. Eleven of the 25 concept cells are
"not stated by official sources".

**Insights**

1. "Ruby's operators are syntactic sugar for methods. You can redefine them
   as well." [1] The project also warns that "Creating an alternate meaning
   for the operator may lead to confusion" [20]. Our reading: the language
   gives the power and leaves the restraint to the programmer.
2. "All the expressions described here return a value." [19] Our reading: an
   `if` or a loop can sit on the right of an assignment, which a Hello World
   does not show.
3. Ruby has three concurrency units. "Unlike in threads, ractors can't access
   all the objects available in other ractors." [30] Our reading: only
   `Ractor` objects forbid shared state; threads and fibers share objects.
4. Continuations are not part of the language core: "Continuation objects are
   generated by Kernel#callcc, after having +require+d continuation." [27]
   Our reading: a feature that needs a `require` is a library, not a syntax
   rule.

**Use it when / avoid it when:** use it for web development and scripting
work: "It also offers many scripting features to process plain text and
serialized files, or manage system tasks." [17] The project states no
avoid-when sentence. The closest sourced limit is that `Ractor` objects, the unit for
parallel work, do not share most objects: "Unlike in threads, ractors can't
access all the objects available in other ractors." [30]

## Sources

1. About Ruby. Ruby community. <https://www.ruby-lang.org/en/about/> (accessed 2026-11-04)
2. Ruby FAQ: What is the history of Ruby? (a summary of a posting by Matz, ruby-talk:00382, 1999-06-04). Ruby community. <https://www.ruby-lang.org/en/documentation/faq/1/> (accessed 2026-11-04)
3. Ruby FAQ: Why the name “Ruby”? Ruby community. <https://www.ruby-lang.org/en/documentation/faq/1/> (accessed 2026-11-04)
4. Ruby Releases. Ruby community. <https://www.ruby-lang.org/en/downloads/releases/> (accessed 2026-11-04)
<!-- vale off -->
5. Rails 1.0: Party like it's one oh oh! David Heinemeier Hansson, rubyonrails.org, 2005-12-13. <https://rubyonrails.org/2005/12/13/rails-1-0-party-like-its-one-oh-oh> (accessed 2026-11-04)
<!-- vale on -->
6. TIOBE Index for October 2026, "Programming Language Hall of Fame". TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-04)
7. Ruby 2.0.0-p0 is released. Ruby community, 2013-02-24. <https://www.ruby-lang.org/en/news/2013/02/24/ruby-2-0-0-p0-is-released/> (accessed 2026-11-04)
8. Ruby 3.0.0 Released. Ruby community, 2020-12-25. <https://www.ruby-lang.org/en/news/2020/12/25/ruby-3-0-0-released/> (accessed 2026-11-04)
9. Rails 8.1: Job continuations, structured events, local CI. Rails team, rubyonrails.org, 2025-10-22. <https://rubyonrails.org/2025/10/22/rails-8-1> (accessed 2026-11-04)
10. Ruby 4.0.0 Released. Ruby community, 2025-12-25. <https://www.ruby-lang.org/en/news/2025/12/25/ruby-4-0-0-released/> (accessed 2026-11-04)
11. Ruby Maintenance Branches. Ruby community. <https://www.ruby-lang.org/en/downloads/branches/> (accessed 2026-11-04)
12. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-04)
13. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (accessed 2026-11-04)
14. Ruby on Rails. Rails team. <https://rubyonrails.org/> (accessed 2026-11-04)
15. Download Ruby. Ruby community. <https://www.ruby-lang.org/en/downloads/> (accessed 2026-12-01)
16. Ruby's License. Ruby community. <https://www.ruby-lang.org/en/about/license.txt> (accessed 2026-12-01)
17. README, Ruby 4.0 documentation. Ruby community. <https://docs.ruby-lang.org/en/4.0/README_md.html> (accessed 2026-12-01)
18. Ruby syntax: Assignment (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/assignment_rdoc.html> (accessed 2026-12-01)
19. Ruby syntax: Control Expressions (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/control_expressions_rdoc.html> (accessed 2026-12-01)
20. Ruby syntax: Methods (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/methods_rdoc.html> (accessed 2026-12-01)
21. Ruby syntax: Modules and Classes (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/modules_and_classes_rdoc.html> (accessed 2026-12-01)
22. Ruby syntax: Exception Handling (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/exceptions_rdoc.html> (accessed 2026-12-01)
23. Ruby syntax: Refinements (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/refinements_rdoc.html> (accessed 2026-12-01)
24. class Struct (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Struct.html> (accessed 2026-12-01)
25. class Data (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Data.html> (accessed 2026-12-01)
26. class Proc (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Proc.html> (accessed 2026-12-01)
27. class Continuation (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Continuation.html> (accessed 2026-12-01)
28. class Enumerator::Lazy (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Enumerator/Lazy.html> (accessed 2026-12-01)
29. class Thread (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Thread.html> (accessed 2026-12-01)
30. class `Ractor` (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Ractor.html> (accessed 2026-12-01)
31. class Fiber (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Fiber.html> (accessed 2026-12-01)
32. class Array (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Array.html> (accessed 2026-12-01)
33. class Numeric (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Numeric.html> (accessed 2026-12-01)
34. Implicit Conversions (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/language/implicit_conversion_rdoc.html> (accessed 2026-12-01)
35. class Thread::Queue (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Thread/Queue.html> (accessed 2026-12-01)
36. class Thread::Mutex (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Thread/Mutex.html> (accessed 2026-12-01)
37. Ruby Standard Library (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/standard_library_md.html> (accessed 2026-12-01)
38. RubyGems Guides. RubyGems team. <https://guides.rubygems.org/> (accessed 2026-12-01)
39. Ruby community. Ruby community. <https://www.ruby-lang.org/en/community/> (accessed 2026-12-01)
40. class Module (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Module.html> (accessed 2026-12-01)
41. Ruby syntax: Pattern matching (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/pattern_matching_rdoc.html> (accessed 2026-12-01)
42. module Enumerable (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Enumerable.html> (accessed 2026-12-01)
