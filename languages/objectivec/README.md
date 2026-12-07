# Objective-C

> Part of [Hello World in many languages](../../README.md)

Objective-C is an object-oriented programming language that adds
Smalltalk-style messaging to C. Apple calls it "the primary programming
language you use when writing software for OS X and iOS" [2]. It
"became the basis for Apple's Mac OS X and then iOS platforms" [1].

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | clang + Foundation | ✅ |
| desktop | [desktop/](desktop/) | clang + AppKit | ✅ |
| web | [web/](web/) | clang + Foundation + BSD sockets | ✅ |

## History and milestones

"The roots of Objective-C began at ITT in the early 1980s in a research
group led by Tom Love" [1]. Brad Cox, a member of that group, wrote the
Object-Oriented Pre-Compiler (OOPC), "that would translate a Smalltalk-like
syntax into C" [1]. Love and Cox then co-founded Productivity Products
International (PPI), later Stepstone, and "at PPI, Cox developed OOPC into
Objective-C" [1]. The paper's abstract gives no single year for the first
version of the language [1].

| Date | Milestone |
|---|---|
| Early 1980s | Brad Cox writes the Object-Oriented Pre-Compiler (OOPC) at ITT, in the research group led by Tom Love [1] |
| Early 1980s | Love and Cox co-found PPI (later Stepstone); Cox develops OOPC into Objective-C [1] |
| 1986 | Steve Naroff joins Stepstone, as NeXT uses Objective-C in its NeXTSTEP operating system [1] |
| 1988 | Naroff leaves Stepstone for NeXT and adds Objective-C support to the GNU GCC compiler [1] |
| 1994 | Stepstone folds, and NeXT acquires all rights to Objective-C [1] |
| 1997 | Apple acquires NeXT, and the rights pass to Apple [1] |
| 2008-03-06 | Apple releases the beta iPhone SDK, free to download [3] |
| 2009-08-28 | Mac OS X v10.6 Snow Leopard goes on sale [4] with Grand Central Dispatch (GCD) [4], which Snow Leopard integrates through "programming language extensions" [5]; blocks are available in GCC and Clang "as shipped with the OS X v10.6 Xcode developer tools" [6] |
| 2011-10-12 | Apple publishes the Transitioning to ARC Release Notes [8]: Automatic Reference Counting (ARC), supported in Xcode 4.2 for OS X v10.6 and v10.7 (64-bit applications) and for iOS 4 and iOS 5 [7] |
| 2014-06-02 | Apple releases the iOS 8 SDK with Swift, which "coexists with Objective-C code" [9] |

Naroff and others at Apple "added additional features to the language in
the late 2000s as the iPhone App Store greatly expanded Objective-C's user
base" [1].

## Design and paradigms

Objective-C is an **object-oriented** and **imperative** language. It "is
a strict superset of C" [10]: it "inherits the syntax, primitive types, and
flow control statements of C and adds syntax for defining classes and
methods" [2]. The language adds:

- **Smalltalk-style messaging**: method calls use square-bracket syntax
  (`[object method:]`) instead of dot notation. Messages are dynamically
  dispatched at runtime through the `objc_msgSend` function.
- **Dynamic typing**: objects can be declared as `id` (any type), and the
  runtime resolves the actual class at execution time. Apple describes the
  language as "providing dynamic typing and binding" [2].
- **Categories and extensions**: methods can be added to existing classes
  without subclassing. Naroff and others added categories and protocols at
  NeXT [1].
- **Protocols**: formal interfaces that define method contracts, similar to
  Java interfaces or Swift protocols.
- **Blocks**: "a C language extension for creating anonymous functions" [10],
  available since OS X v10.6 and iOS 4.0 [6].
- **Automatic Reference Counting (ARC)**: "a compiler feature that provides
  automatic memory management of Objective-C objects" [7]. Clang documents
  its full specification [10].

The runtime system (`libobjc`) handles object allocation, message dispatch,
and memory management. On macOS and iOS, this is the Apple Objective-C
runtime. On other platforms, GNUstep provides a compatible runtime.

## Market usage

Apple's archived guide teaches Objective-C together with "the framework
classes provided by Cocoa and Cocoa Touch" [2]. Swift, released with the
iOS 8 SDK in 2014, "coexists with Objective-C code, so developers can easily
integrate Swift into their existing apps" [9].

Outside Apple platforms, the [GNUstep] project offers frameworks whose core
"closely follows Apple's Cocoa APIs" [11]. Clang, the LLVM front end for
"languages in the C language family (C, C++, Objective C/C++, OpenCL, and
CUDA)", also compiles Objective-C [13].

## Importance

Objective-C brought Smalltalk-style objects to C programmers. Cox saw it as
"a crucial link in his larger vision of creating a market for
'pre-fabricated' software components ('software-ICs')" [1]. Through NeXT, it
"became the basis for Apple's Mac OS X and then iOS platforms" [1].

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The Objective-C facts come from Apple's archived guides
[2] [14] [15] [16] [17] [18] [19] [20] [21] [22] [23] [24] [25] [26],
from the Clang documentation [10] [27], from the GCC manual [28] [29], from
the GNUstep site [11] and from the HOPL paper abstract [1]. Apple marks several of
these guides as retired or no longer updated. "Not stated" means "not found in
the pages read". The [comparison page](../../docs/expressiveness.md) puts this
language next to the others.

**Good for:** software for Apple platforms, in the project's words: "Objective-C is the primary programming language you use when writing software for OS X and iOS." [2] Guide: [Mobile and desktop apps](../../docs/which-language.md#mobile-and-desktop-apps).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "The roots of Objective-C began at ITT in the early 1980s in a research group led by Tom Love" [1]. The paper's abstract gives no single year for the first version, and the pages read name no current language version. License: not stated by official sources. Standard: "Objective-C is defined as a small but powerful set of extensions to the standard ANSI C language." [24] This relates the language to ANSI C; an Objective-C standard is not stated by official sources. |
| 2 | Level of abstraction | "Objective-C inherits the syntax, primitive types, and flow control statements of C and adds syntax for defining classes and methods." [2] State lives in variables and the C operators work on them: "as well as the standard C operators:" [19] "An instance variable is a variable that exists and holds its value for the life of the object." [16] Whole-collection work: "The NSArray class also offers a variety of methods to sort its collected objects." [19] These are framework classes: "Although the framework classes are separate from the language, their use is tightly wound into coding with Objective-C" [2]. A sentence that separates expressions from statements was not found, and the pages state no algebraic laws. |
| 3 | Paradigms, execution, typing | Objective-C is "a superset of the C programming language and provides object-oriented capabilities and a dynamic runtime" [2]. "This means that the language requires not just a compiler, but also a runtime system to execute the compiled code." [22] Typing is both: "providing dynamic typing and binding, deferring many responsibilities until runtime" [2] and "Although both firstPerson and secondPerson are statically typed as XYZPerson objects, secondPerson will point, at runtime, to an XYZShoutingPerson object." [15] The pages read do not say "strong" or "weak" and do not describe type inference. |
| 5 | Where it is used and why | "Objective-C is the primary programming language you use when writing software for OS X and iOS." [2] Outside Apple platforms: "GNUstep is set of frameworks and tools suited for development of advanced GUI desktop applications or server applications" [11]. Adoption figures: see Market usage. |
| 7 | Ecosystem | "GNUstep core closely follows" Apple's Cocoa APIs [11]. Apple's guide teaches the language together with the Cocoa frameworks [2]. Package manager: not stated by official sources on the pages read. |
| 8 | Teaching value | Our reading: a student sees that a message is resolved at run time, with the cost and the escape hatch the runtime guide names [23], and that ARC has no cycle collector, so a retain cycle is the programmer's job [10]. A one-line Hello World shows neither. |
| 9 | Hello World | [cli](cli/), [desktop](desktop/) and [web](web/) implementations (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of files edited. Related fact: "The syntax to declare a category uses the @interface keyword, just like a standard Objective-C class description, but does not indicate any inheritance from a subclass." [17] Searched the pages on categories [17], protocols [18] and classes [25]. |
| E2 Extension | "Any class can indicate that it adopts a protocol, which means that it must also provide implementations for all of the required methods in the protocol." [2] Whether a forgotten case is found before run time is not stated by official sources. |
| E3 Domain modeling | A checked closed set of cases is not stated by official sources. The guide says of the generic object type: "but you lose compile-time information about the object" [15]. Closest fact: "Objective-C uses angle brackets to indicate conformance to a protocol." [18] Tagged variants that carry data per case were searched for and not found. |
| E4 Information hiding | The units are the class and the source file. "Class extensions are commonly used to hide private behavior for use either within a single source code file, or within the private implementation of a custom framework." [2] Names are kept unique by convention: "In order to keep class names unique, the convention is to use prefixes on all classes." [21] Visibility levels for instance variables were not found in the pages read. |
| E5 Notation | The language uses the C operators [19]. "Collection Literals provide a short-hand for creating arrays and dictionaries" [27]. Whole-collection work uses framework methods such as sorting [19]. User operators on user types: not stated by official sources. Economy of notation is not stated by official sources. |
| E6 Concurrency | "Objective-C supports multithreading in applications. Therefore, two threads can try to modify the same object at the same time, a situation that can cause serious problems in a program." [26] "To protect sections of code from being executed by more than one thread at a time, Objective-C provides the @synchronized() directive." [26] "OS X and iOS offer a variety of technologies for concurrency, including two task-scheduling mechanisms: Operation queues and Grand Central Dispatch." [20] |
| E7a Growing: vocabulary | User-defined operators on user types: not stated by official sources. Generics: not stated; the generic object pointer is an untyped pointer [15]. Value types: not stated. User words that look like built-in ones: "A category can be declared for any class" [17], so added methods look like the class's own. |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated in the pages read. Closest: categories [17] and "Objective-C provides a preprocessor directive, #import, for this purpose." [14] |
| E8 Price and escape hatches | "It does not provide a cycle collector; users must explicitly manage the lifetime of their objects, breaking cycles manually or with weak or unsafe references." [10] Cost of messaging: "you want to avoid the overhead of messaging each time the method is performed" [23]. Escape hatch: "you can ask for a pointer to the procedure that implements a method, then use the pointer to call the procedure." [23] The language also contains C: "Objective-C inherits the syntax, primitive types, and flow control statements of C" [2]. On the GNU runtime: "Support for garbage collection with the GNU runtime has been added by using a powerful conservative garbage collector, known as the Boehm-Demers-Weiser conservative garbage collector." [29] |

**Scale of evidence:** every cell comes from the guides and project pages
listed above, read 2026-12-02. Sixteen of the 25 concept cells are "not
stated by official sources".

**Insights**

1. "you want to avoid the overhead of messaging each time the method is performed" [23]
   and "you can ask for a pointer to the procedure that implements a method" [23].
   Our reading: dynamic dispatch has a cost the runtime guide admits, and a
   documented way around it.
2. "It does not provide a cycle collector; users must explicitly manage the lifetime of their objects, breaking cycles manually or with weak or unsafe references." [10]
   Our reading: automatic reference counting removes most of the manual
   counting, not the cycle problem.
3. "In order to keep class names unique, the convention is to use prefixes on all classes." [21]
   Our reading: the guide handles name clashes by a naming rule, and the pages
   read describe no namespace feature.

**Use it when / avoid it when:** use it for software on Apple platforms:
"Objective-C is the primary programming language you use when writing software
for OS X and iOS." [2] The project states no non-goal; the closest limit is:
"It does not provide a cycle collector; users must explicitly manage the
lifetime of their objects, breaking cycles manually or with weak or unsafe
references." [10]

## Sources

1. The Origins of Objective-C at PPI/Stepstone and its Evolution at NeXT. Brad Cox, Steve Naroff and Hansen Hsu, HOPL IV. Program page with the paper's abstract. <https://hopl4.sigplan.org/details/hopl-4-papers/18/The-Origins-of-Objective-C-at-PPI-Stepstone-and-its-Evolution-at-NeXT> (accessed 2026-11-20)
2. Programming with Objective-C: About Objective-C. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html> (accessed 2026-11-20)
3. Apple Announces iPhone 2.0 Software Beta. Apple Inc., press release, 2008-03-06. <https://www.apple.com/newsroom/2008/03/06Apple-Announces-iPhone-2-0-Software-Beta/> (accessed 2026-11-20)
4. Apple to Ship Mac OS X Snow Leopard on August 28. Apple Inc., press release, 2009-08-24. <https://www.apple.com/newsroom/2009/08/24Apple-to-Ship-Mac-OS-X-Snow-Leopard-on-August-28/> (accessed 2026-11-20)
5. Apple Unveils Mac OS X Snow Leopard. Apple Inc., press release, 2009-06-08. <https://www.apple.com/newsroom/2009/06/08Apple-Unveils-Mac-OS-X-Snow-Leopard/> (accessed 2026-11-20)
6. Blocks Programming Topics: Introduction. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/Blocks/Articles/00_Introduction.html> (accessed 2026-11-20)
7. Transitioning to ARC Release Notes. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/releasenotes/ObjectiveC/RN-TransitioningToARC/Introduction/Introduction.html> (accessed 2026-11-20)
8. Transitioning to ARC Release Notes: Document Revision History. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/releasenotes/ObjectiveC/RN-TransitioningToARC/RevisionHistory.html> (accessed 2026-11-20)
9. Apple Releases iOS 8 SDK With Over 4,000 New APIs. Apple Inc., press release, 2014-06-02. <https://www.apple.com/newsroom/2014/06/02Apple-Releases-iOS-8-SDK-With-Over-4-000-New-APIs/> (accessed 2026-11-20)
10. Objective-C Automatic Reference Counting (ARC). Clang documentation, LLVM Project. <https://clang.llvm.org/docs/AutomaticReferenceCounting.html> (accessed 2026-11-20)
11. GNUstep. <https://www.gnustep.org/> (accessed 2026-11-20)
12. Objective-C on Wikipedia, used only as a pointer to the sources above. <https://en.wikipedia.org/wiki/Objective-C> (accessed 2026-11-20)
13. Clang. LLVM Project. <https://clang.llvm.org/> (accessed 2026-11-20)
14. Programming with Objective-C: Defining Classes. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/DefiningClasses/DefiningClasses.html> (accessed 2026-12-02)
15. Programming with Objective-C: Working with Objects. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/WorkingwithObjects/WorkingwithObjects.html> (accessed 2026-12-02)
16. Programming with Objective-C: Encapsulating Data. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/EncapsulatingData/EncapsulatingData.html> (accessed 2026-12-02)
17. Programming with Objective-C: Customizing Existing Classes. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/CustomizingExistingClasses/CustomizingExistingClasses.html> (accessed 2026-12-02)
18. Programming with Objective-C: Working with Protocols. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/WorkingwithProtocols/WorkingwithProtocols.html> (accessed 2026-12-02)
19. Programming with Objective-C: Values and Collections. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/FoundationTypesandCollections/FoundationTypesandCollections.html> (accessed 2026-12-02)
20. Programming with Objective-C: Working with Blocks. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/WorkingwithBlocks/WorkingwithBlocks.html> (accessed 2026-12-02)
21. Programming with Objective-C: Conventions. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Conventions/Conventions.html> (accessed 2026-12-02)
22. Objective-C Runtime Programming Guide: Introduction. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjCRuntimeGuide/Introduction/Introduction.html> (accessed 2026-12-02)
23. Objective-C Runtime Programming Guide: Messaging. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjCRuntimeGuide/Articles/ocrtHowMessagingWorks.html> (accessed 2026-12-02)
24. The Objective-C Programming Language: Introduction. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjectiveC/Introduction/introObjectiveC.html> (accessed 2026-12-02)
25. The Objective-C Programming Language: Objects, Classes, and Messaging. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjectiveC/Chapters/ocObjectsClasses.html> (accessed 2026-12-02)
26. The Objective-C Programming Language: Threading. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjectiveC/Chapters/ocThreading.html> (accessed 2026-12-02)
27. Objective-C Literals. Clang documentation, LLVM Project. <https://clang.llvm.org/docs/ObjectiveCLiterals.html> (accessed 2026-12-02)
28. Exceptions (GNU Objective-C Features). GCC manual, Free Software Foundation. <https://gcc.gnu.org/onlinedocs/gcc/Exceptions.html> (accessed 2026-12-02)
29. Garbage Collection (GNU Objective-C Features). GCC manual, Free Software Foundation. <https://gcc.gnu.org/onlinedocs/gcc/Garbage-Collection.html> (accessed 2026-12-02)

[GNUstep]: https://www.gnustep.org/
