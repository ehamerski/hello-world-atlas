# Assembly (x86-64)

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative, low-level, machine-specific. An assembly program
is a list of CPU instructions, one per line, each with a written name (a
*mnemonic*) instead of its numeric code. Intel's manual describes the
format as "label: mnemonic argument1, argument2, argument3", for example
`LOADREG: MOV EAX, SUBTOTAL` [1]. The program runs from top to bottom,
changing registers and memory: the imperative paradigm with nothing in
between. "Assembly" is not one language: every instruction set (x86-64,
AArch64, ...) has its own, and even the same CPU has different notations
(see [Intel vs AT&T syntax](cli/README.md#step-by-step-walkthrough)). This
folder uses **x86-64**, the 64-bit form of Intel's x86 family, in **NASM**
syntax.

See also: [paradigms](../../docs/paradigms.md#imperative) (how this paradigm
compares with the others) and [comparisons](../../docs/comparisons.md)
(this language side by side with the other languages).

## Implementations
| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | NASM + `cc` (macOS x86-64) | ✅ |
| desktop | – | not implemented, see [Why there is no desktop or web version](#why-there-is-no-desktop-or-web-version) | – |
| web | – | not implemented, same section | – |

## History
- **Coding by hand:** Andrew Booth and Kathleen Britten wrote the report
  *Coding for the A.R.C.* (their Automatic Relay Computer) at the
  Institute for Advanced Study in Princeton "in the summer of 1947" [2].
- **The first assembler in use:** at Cambridge, EDSAC ran its first
  program on 1949-05-06. Its "Initial Orders, (a primitive assembler) were
  hard wired on to rotary telephone switches" [3]. David Wheeler
  defined and refined them [3]. Wilkes,
  Wheeler, and Gill described this way of working in *The Preparation of
  Programs for an Electronic Digital Computer* (1951), "the first book on
  programming to be published" [3].
- **x86:** Intel's 8086 (1978) started the family this folder uses [1][4].
  The Intel386 (1985) "was the first 32-bit processor in the IA-32
  architecture family" [1]. Intel's manual stresses compatibility:
  "object code created for processors released as early as 1978 still
  executes on the latest processors" [1].
- **x86-64:** AMD extended x86 to 64 bits. On 2003-04-22 it
  "introduced the AMD Opteron processor, the world's first 64-bit
  processor" compatible with x86 [5]. Intel's version, "Intel 64
  architecture", appeared in Pentium 4 processors [1]. This is why the same
  instruction set architecture has three names: x86-64, AMD64, and Intel 64.
- **NASM:** "originally developed by Simon Tatham and Julian Hall, and is
  now maintained by a team led by H. Peter Anvin" [6]. Its first release,
  version 0.90, came out in October 1996 [7].

## Milestones
| Date | Milestone | Source |
|---|---|---|
| 1947 | *Coding for the A.R.C.* (Britten and Booth), Princeton | [2] |
| 1949-05-06 | EDSAC runs its first program; its Initial Orders are "a primitive assembler" | [3] |
| 1951 | Wilkes, Wheeler, and Gill, *The Preparation of Programs for an Electronic Digital Computer* | [3] |
| 1978 | Intel 8086, first of the x86 family | [1][4] |
| 1985 | Intel386, first 32-bit x86 (IA-32) | [1] |
| 1996 | NASM 0.90, first release | [7] |
| 2003-04-22 | AMD introduces Opteron, its first 64-bit x86 (AMD64) processor | [5] |
| 2020-06-22 | Apple announces the Mac's transition to its own chips, Apple Silicon | [8] |
| 2026-06-29 | NASM 3.02, used by [cli/](cli/) | [6] |

## Market usage today
Every number below has its date and source. They change every year.

- **TIOBE Index, October 2026:** "Assembly language" is **#23** with a
  rating of 0.76% [9]. TIOBE counts all assembly languages together, as
  one entry. The index is "an indicator of the popularity of programming
  languages", calculated from search engines [9].
- **Stack Overflow Developer Survey 2026:** 7.2% of all respondents (1,020
  of 14,099) said they had done extensive development work in Assembly
  over the past year [10].
- **Seeing it without writing it:** every compiled language in this
  repository ends as machine code, and a compiler can show it as
  assembly. Run `cc -S -masm=intel ../c/cli/hello.c` to see the assembly
  that clang writes for the C Hello World
  (compared [below](#comparing-the-categories)).

## Importance then and now
- **Then (1940s–1970s):** EDSAC's Initial Orders, "a primitive
  assembler", were part of the machine from its first program in 1949 [3].
  Assembly was what systems languages had to replace. Dennis Ritchie
  explains C's success this way: "it evidently satisfied a need for a
  system implementation language efficient enough to displace assembly
  language, yet sufficiently abstract and fluent to describe algorithms
  and interactions in a wide variety of environments" [11].
- **Now:** few programs are written in assembly (#23 in TIOBE, October
  2026 [9]; 7.2% in Stack Overflow 2026 [10]). Its importance is in
  understanding: it is what the compiled programs of this repository become.
  The machine-specific part has mattered again since Apple's move to its
  own chips in 2020 [8]: current Macs use one of two instruction sets
  (x86-64 on Intel Macs, ARM64 on Apple Silicon Macs [13]), and an x86-64
  program runs on Apple Silicon only through Rosetta, which "allows
  users to run Mac apps that contain x86_64 instructions on Apple
  silicon" [12].
- **In teaching:** assembly makes visible what high-level languages hide:
  registers, the stack and its alignment, calling conventions, object
  files, symbols, and the linker. It is the lowest level of every
  comparison in this repository.

## Comparing the categories
Assembly has one category here, `cli`. The useful comparison is with the
[C cli](../c/cli/), because both end as the same kind of executable,
linked with the same C library, on the same machine:

| | [Assembly `cli`](cli/) | [C `cli`](../c/cli/) |
|---|---|---|
| Source lines (no comments, no blank lines) | 18 | 6 |
| Printing | `call _write` with 3 arguments in RDI, RSI, RDX | `printf("Hello, World!\n");` |
| Who chooses registers and stack layout | the programmer | the compiler |
| Translation | `nasm` (assemble) + `cc` (link only) | `cc` (preprocess, compile, assemble, link) |
| Libraries loaded at run time (`otool -L`) | `libSystem` | `libSystem` |
| Executable size (`ls -l`, macOS Intel, 2026-11-02) | 12,584 bytes | 8,440 bytes |
| Runs on | x86-64 macOS only | any platform with a C compiler (rebuilt) |

The C compiler writes almost the same code. `cc -S -O0 -masm=intel` on
`c/cli/hello.c` (Apple clang 21) gives, without directives:
```text
_main:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 16
	mov	dword ptr [rbp - 4], 0
	lea	rdi, [rip + L_.str]
	mov	al, 0
	call	_printf
	xor	eax, eax
	add	rsp, 16
	pop	rbp
	ret
```
Same entry point `_main`, same `push rbp`, same `lea` with RIP-relative
addressing, same `call` into `libSystem`, same `xor eax, eax` / `ret` for
"return 0". The difference is portability: the C source builds unchanged
for arm64 or Linux, while the assembly source has to be rewritten (see the
cli [Platform notes](cli/README.md#platform-notes)).

## Why there is no desktop or web version
This repository has only the cli version of assembly. A
category is included only if a maintained, mainstream, and reasonably
simple toolchain exists for it, and the result teaches something about the
language:

- **Nothing new about assembly.** The cli already shows the whole
  language mechanism: put arguments in registers, `call` a library
  function. A desktop window or a web server in assembly would be the same
  mechanism repeated many times, calling the same libraries a C program
  calls (a GUI toolkit, or the sockets API), and every call written by hand.
- **No assembly toolkit to choose.** There is no GUI or web framework
  for assembly; both versions would be hand-written calls into C or
  Objective-C libraries. The [C desktop](../c/desktop/) and
  [C web](../c/web/) versions show those libraries with the compiler doing
  the register work.
- **Even less portable.** The cli already needs a rewrite for each
  instruction set and operating system [1][13]. A GUI version would also
  tie it to one platform's GUI system.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". Assembly has no single language standard, so two
references are used. The notation, macros and directives come from the NASM
manual, version 3.02, the assembler this repository uses: its introduction
[15], the chapters on running NASM [16], the language [17], the
preprocessor [18], the standard macros [19] and the directives [20], and
the project home page [6] and version history [7]. What the instructions
do comes from the processor vendor: the Intel manual download page [1] and
Volume 1 of the manual [14]. A cell marked as a processor feature belongs to
the instruction set and not to NASM. "Not stated" means "not found in the
pages read". No lab: these cells are answered only from official text. Pages
read 2026-12-03.

**Good for:** writing x86-64 code by hand, in the manual's words: "The Netwide Assembler, NASM, is an 80x86 and x86-64 assembler designed for portability and modularity." [15] Guide: [Systems and embedded](../../docs/which-language.md#systems-and-embedded).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "NASM was originally developed by Simon Tatham and Julian Hall, and is now maintained by a team led by H. Peter Anvin." [6] First release: "Version 0.90 released October 1996" [7] Version: "Latest versions Stable | 3.02 | 2026-06-29" [6] License: "NASM is under the so-called 2-clause BSD license, also known as the simplified BSD license:" [15] Standard: none is stated for the assembly language. The instruction set comes from the vendor: "Volume 1: Describes the architecture and programming environment of processors supporting IA-32 and Intel® 64 architectures." [1] |
| 2 | Level of abstraction | "One of the design goals of NASM is that it should be possible, as far as is practical, for the user to look at a single line of NASM code and tell what opcode is generated by it." [16] State lives in registers and memory: "64-bit general-purpose registers (RAX, RBX, RCX, RDX, RSI, RDI, RSP, RBP, or R8-R15)." [14] Jumps and loops are explicit: "so you can code an infinite loop using JMP $." [17] The processor has whole-collection instructions: "six extensions have been introduced into the Intel 64 and IA-32 architectures to perform single-instruction multiple-data (SIMD) operations." [14] NASM has no such operators of its own. Instruction lines and expressions are separate by structure: "some combination of the four fields label: instruction operands ; comment" [17] "Expressions are evaluated as 64-bit integers which are then adjusted to the appropriate size." [17] The pages read state no algebraic laws. |
| 3 | Paradigms, execution, typing | The project states no paradigm. Translated ahead of time into object files: "The Netwide Assembler, NASM, is an 80x86 and x86-64 assembler designed for portability and modularity." [15] "It supports a range of object file formats, including Linux and BSD a.out, ELF, Mach-O, 16-bit and 32-bit .obj (OMF) format, COFF (including its Win32 and Win64 variants.)" [15] Typing: no sentence about type checking, strength or inference was found. The assembler keeps no variable types: "NASM, by design, chooses not to remember the types of variables you declare." [16] |
| 5 | Where it is used and why | "NASM — The Netwide Assembler This is the project webpage for the Netwide Assembler (NASM), an assembler for the x86 CPU architecture portable to nearly every modern platform, and with code generation for many platforms old and new." [6] Adoption figures: not stated by official sources. |
| 7 | Ecosystem | Package manager: not stated by official sources. Standard library: the standard macros [19], for example structures: "The core of NASM contains no intrinsic means of defining data structures; instead, the preprocessor is sufficiently powerful that data structures can be implemented as a set of macros." [19] Community: "NASM was originally developed by Simon Tatham and Julian Hall, and is now maintained by a team led by H. Peter Anvin." [6] |
| 8 | Teaching value | Our reading: a student sees that an assembler keeps no variable types and leaves the size of each access to the instruction [16], that structures and macros are made by a preprocessor and not by the core [19], and that exceptions and threads belong to the processor manual and not to the assembler [14], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of places edited. The assembler keeps no types: "NASM, by design, chooses not to remember the types of variables you declare." [16] |
| E2 Extension | Not stated by official sources. New forms come from macros: "NASM contains a powerful macro processor, which supports conditional assembly, multi-level file inclusion, two forms of macro (single-line and multi-line), and a `context stack' mechanism for extra macro power." [18] |
| E3 Domain modeling | Not stated by official sources: no type checker is stated. "NASM is very simple by comparison: everything is a label." [16] |
| E4 Information hiding | "GLOBAL is the other end of EXTERN: if one module declares a symbol as EXTERN and refers to it, then in order to prevent linker errors, some other module must actually define the symbol and declare it as GLOBAL." [20] "A label beginning with a single period is treated as a local label, which means that it is associated with the previous non-local label." [17] Keeping a representation out of an interface: not stated. |
| E5 Notation | "Expressions in NASM are similar in syntax to those in C." [17] "The rule is simply that any access to the contents of a memory location requires square brackets around the address, and any access to the address of a variable doesn't." [16] "The TIMES prefix causes the instruction to be assembled multiple times." [17] User-defined operators: not stated. |
| E6 Concurrency | NASM states no concurrency model. Processor features: "For multiple processor systems, CMPXCHG can be combined with the LOCK prefix to perform the compare and exchange operation atomically." [14] "Architecturally, an IA-32 processor that supports Intel HT Technology consists of two or more logical processors, each of which has its own IA-32 architectural state." [14] What the manuals warn about shared state: not stated in the pages read. |
| E7a Growing: vocabulary | User-defined operators: not stated. Generics: not stated. Value types: not stated (structures are macros). User words like primitives: yes: "so that you could code push ebx ; this line is not a macro call push eax,ecx ; but this one is" [18] |
| E7b Growing: rules of meaning | A macro processor with conditional assembly and a context stack [18]. A caution about one predefined macro: "Avoid using this macro if at all possible. It is tremendously easy to generate very strange errors by misusing it, and the semantics may change in future versions of NASM." [19] |
| E8 Price and escape hatches | "Again, NASM does not check that the section's alignment characteristics are sensible for the use of ALIGN or ALIGNB." [20] "The keyword STRICT can be used to inhibit optimization and force a particular operand to be emitted in the specified size." [17] "-O0: No optimization." [16] A performance claim for the language: not stated by official sources. The escape hatch is the machine itself; the manual offers no higher level. |

**Scale of evidence:** every cell comes from the NASM manual version 3.02,
the NASM home page, and Intel's Software Developer's Manual Volume 1 version
093, read 2026-12-03; there is no lab. Eighteen of the 25 concept cells are
"not stated by official sources". Five cells (`thread`, `named_state`,
`transaction`, `exception`, `array_ops`) describe the processor's instruction set
and not the NASM language.

**Insights**

1. "The core of NASM contains no intrinsic means of defining data structures; instead, the preprocessor is sufficiently powerful that data structures can be implemented as a set of macros." [19]
   Our reading: a record type is a macro here, not a feature of the core.
2. "NASM, by design, chooses not to remember the types of variables you declare." [16]
   Our reading: the size of each access is written in the instruction, not looked up from a declaration.
3. "An exception is a synchronous event that is generated when the processor detects one or more predefined conditions while executing an instruction." [14]
   Our reading: exceptions, hardware threads and transactional memory are described in the processor manual, not in the assembler manual.

**Use it when / avoid it when:** use it to write x86-64 code by hand: "The
Netwide Assembler, NASM, is an 80x86 and x86-64 assembler designed for
portability and modularity." [15] The project states no non-goal; the
closest limit is: "Again, NASM does not check that the section's alignment
characteristics are sensible for the use of ALIGN or ALIGNB." [20]

## Sources

1. Intel 64 and IA-32 Architectures Software Developer's Manual, Volume 1: Basic Architecture (order no. 253665-093US, September 2026; 1.3.2.1 Instruction Operands, 2.1 Brief History of Intel 64 and IA-32 Architectures, 2.2 More on Intel 64). Intel. <https://www.intel.com/content/www/us/en/developer/articles/technical/intel-sdm.html> (accessed 2026-11-02)
2. The Booth-Britten reports (1947: "Coding for the A.R.C."). MacTutor History of Mathematics, University of St Andrews. <https://mathshistory.st-andrews.ac.uk/Extras/Booth-Britten_reports/> (accessed 2026-11-02)
3. EDSAC 99: a brief history of EDSAC (1949-05-06; Initial Orders; Wilkes, Wheeler and Gill, 1951). University of Cambridge Computer Laboratory. <https://www.cl.cam.ac.uk/events/EDSAC99/history.html> (accessed 2026-11-02)
4. 1978: The 8086 ushers in the x86 era. Intel Timeline. <https://timeline.intel.com/1978/the-8086-ushers-in-the-x86-era> (accessed 2026-11-02)
5. AMD press release, 2003-07-16 (Exhibit 99.1 to Form 8-K: "On April 22, AMD introduced the AMD Opteron processor"). Advanced Micro Devices, via U.S. SEC EDGAR. <https://www.sec.gov/Archives/edgar/data/2488/000119312503020249/dex991.htm> (accessed 2026-11-02)
6. NASM home page (authors; stable version 3.02, 2026-06-29). The NASM Authors. <https://www.nasm.us/> (accessed 2026-11-02)
7. NASM manual, Appendix C: NASM Version History ("Version 0.90 released October 1996"). The NASM Authors. <https://www.nasm.us/doc/nasmac.html> (accessed 2026-11-02)
8. Apple announces Mac transition to Apple silicon (2020-06-22). Apple Newsroom. <https://www.apple.com/newsroom/2020/06/apple-announces-mac-transition-to-apple-silicon/> (accessed 2026-11-02)
9. TIOBE Index for October 2026 (positions 21–50; definition of the index). TIOBE Software. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-02)
10. 2026 Stack Overflow Developer Survey: Technology, programming languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-02)
11. The Development of the C Language. Dennis M. Ritchie, HOPL-II, ACM, 1993 (author's reprint, archived copy of bell-labs.com, 2015-12-31). <https://web.archive.org/web/20151231162516/http://www.bell-labs.com/usr/dmr/www/chist.html> (accessed 2026-11-02)
12. About the Rosetta translation environment. Apple. <https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment> (accessed 2026-11-02)
13. Writing ARM64 code for Apple platforms. Apple. <https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms> (accessed 2026-11-02)
14. Intel 64 and IA-32 Architectures Software Developer's Manual, Volume 1: Basic Architecture (order no. 253665-093US, September 2026; PDF; 2.2.7 SIMD Instructions, 2.2.8 Intel Hyper-Threading Technology, 3.2.1 64-Bit Mode Execution Environment, 6.5 Interrupts and Exceptions, Chapter 17). Intel. <https://cdrdv2.intel.com/v1/dl/getContent/671436> (accessed 2026-12-03)
15. NASM manual, Chapter 1: Introduction (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm01.html> (accessed 2026-12-03)
16. NASM manual, Chapter 2: Running NASM (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm02.html> (accessed 2026-12-03)
17. NASM manual, Chapter 3: The NASM Language (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm03.html> (accessed 2026-12-03)
18. NASM manual, Chapter 5: The NASM Preprocessor (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm05.html> (accessed 2026-12-03)
19. NASM manual, Chapter 6: Standard Macros (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm06.html> (accessed 2026-12-03)
20. NASM manual, Chapter 8: Assembler Directives (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm08.html> (accessed 2026-12-03)
