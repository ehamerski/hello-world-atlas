# Bash

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative [2]. A Bash program is a text file of shell commands
that Bash reads and runs one after another [2]. The manual calls Bash "the
shell, or command language interpreter, for the GNU operating system" [2].

See also: [paradigms](../../docs/paradigms.md#imperative)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | GNU Bash 5.3.20 (Homebrew formula `bash`), interpreted: no build step | ✅ |

## History

The Bourne shell came first. Stephen Bourne described it in "The UNIX Shell",
published in the Bell System Technical Journal in July-August 1978 [1]. The
Bash manual names Bourne as the author of the direct ancestor of the current
Unix shell `sh`, which appeared in the Seventh Edition Bell Labs Research
version of Unix [2]. Chet Ramey, the current Bash maintainer, writes that Bash
has been influenced by many sources, dating back to that original shell [3].

Bash was written for the GNU Project. Its original author was Brian Fox, an
employee of the Free Software Foundation [3][4]. Fox announced a beta release
on the `gnu.announce` newsgroup in June 1989 [5]. The name is an acronym for
"Bourne-Again SHell", a pun on Stephen Bourne [2]. Bash "is largely compatible
with sh and incorporates useful features from the Korn shell ksh and the C
shell csh" [2].

The standard that Bash follows is POSIX. The Bash manual says Bash is intended
to be a conformant implementation of the IEEE POSIX Shell and Tools portion of
the standard [2]. The Open Group explains that the shell and utilities part,
POSIX 1003.2, was later merged into the core POSIX standard [6], where the
shell command language is described today (IEEE Std 1003.1-2024) [7]. Ramey
calls the POSIX standard the most significant influence on Bash, one that
dictates a significant portion of its behavior [3].

Bash is maintained by Chet Ramey [8]. Ramey is a volunteer who works at Case
Western Reserve University [3]. Bash 5.3 was announced on the `bug-bash`
mailing list on 2025-07-05 [9]. The Homebrew formula `bash` packages
version 5.3.20 under the license GPL-3.0-or-later [10]. The GNU Project page
says Bash is free software under the GNU General Public License, version 3 or
later [8]. This repository uses Bash 5.3.20 from Homebrew. The program
itself also runs under the older Bash 3.2.57 that is in `/bin/bash` on the
development Mac (checked by running it, 2026-11-12).

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 1978 | Stephen Bourne describes the Unix shell in the Bell System Technical Journal | [1] |
| 1989 | Brian Fox announces the Bash beta release on `gnu.announce` (the archived post is stamped 7 June 1989) | [5] |
| 1992 | POSIX shell and utilities standard, IEEE 1003.2-1992 (later merged into IEEE 1003.1) | [6] |
| 2025-07-05 | Bash 5.3 announced by Chet Ramey | [9] |

## Market usage today

- Stack Overflow Developer Survey 2026: 51.3% of all respondents (7,231 of
  14,099) named Bash/Shell among the programming, scripting, and markup languages they had
  done extensive development work in over the past year [11]. The survey groups
  all shells under one label, so the figure is not for Bash alone.
- TIOBE Index, November 2026: Bash is listed among "The Next 50 Programming
  Languages" (positions 51 to 100). The page gives no rank or rating for
  entries in that group [12].

## Importance then and now

When it appeared, Bash was the shell of the GNU operating system and was largely compatible with `sh` [2], so existing `sh` scripts could be run by it. Today it is one of the shells in the Stack Overflow survey figure above [11]. On
macOS, Apple documents zsh as the default login and interactive shell since
macOS 10.15 and lists bash as the default in macOS 10.14 and earlier [13]; both
remain valid shell paths there, including `/bin/bash` [13].

## Comparing the categories

Only the `cli` category is implemented. Bash is interpreted: the `bash`
program reads a script file and runs its commands [2], so the folder has no
`build.sh`. A script can run as `bash hello.sh`, or directly if its execute
bit is set, in which case Bash starts a new instance of itself to run it [2].

## Why there is no desktop version

Bash is a command interpreter and has no graphical toolkit in its manual: the
Bash Reference Manual covers shell syntax, builtins, variables, and startup
files [2]. A desktop program needs an add-on tool, which this repository does
not add for Bash.

## Why there is no web version

The Bash manual describes no web server or HTTP library [2]. A web program
needs an add-on tool, which this repository does not add for Bash.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". The language facts come from the GNU Bash Reference Manual
[2], which calls itself a brief introduction, so "not stated" means "not
found in that manual". The chapter by the current maintainer in The
Architecture of Open Source Applications [3], the project home page [8],
the POSIX shell chapter [7], the 1989 beta announcement [5] and the
Homebrew formula [10] fill the gaps. No lab: these cells are answered only
from official text. Pages read 2026-12-03 (each cell carries its own date;
the numbered Sources list gives the dates of first access).

**Good for:** automating tasks by combining existing programs, in the manual's words: "These new commands have the same status as system commands in directories such as /bin, allowing users or groups to establish custom environments to automate their common tasks." [2] Guide: [Software engineering, from simple to complex](../../docs/which-language.md#software-engineering-from-simple-to-complex).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | "The original author of bash was Brian Fox, an employee of the Free Software Foundation." [3] "Bash is currently maintained by Chet Ramey." [8] The earliest public message read is a beta announcement signed by Brian Fox, dated 7 June 1989: "This is a beta release of the Bourne Again SHell." [5] Version: "This text is a brief description of the features that are present in the Bash shell (version 5.3, 18 May 2025)." [2] The Homebrew formula used here lists stable 5.3.20 [10]. License: "License: GPL-3.0-or-later" [10] Standard: "It is intended to be a conformant implementation of the IEEE POSIX Shell and Tools portion of the IEEE POSIX specification (IEEE Standard 1003.1)." [2] |
| 2 | Level of abstraction | "The programming language features allow these utilities to be combined." [2] State lives in named variables: "A variable is assigned to using a statement of the form name=[value]" [2] Loops and jumps exist: "continue resumes the next iteration of an enclosing for, while, until, or select loop." [2] Whole units are combined: "The output of each command in the pipeline is connected via a pipe to the input of the next command." [2] "If the subscript is '@' or '*', the word expands to all members of the array name, unless otherwise noted in the description of a builtin or word expansion." [2] The pages read do not say whether expressions and statements are separate, and state no algebraic laws. |
| 3 | Paradigms, execution, typing | "A Unix shell is both a command interpreter and a programming language." [2] Interpreted: "When executing non-interactively, shells execute commands read from a file or a string." [2] "The shell is a command language interpreter." [7] Typing: no sentence about type checking, strength or inference was found. The maintainer's chapter says: "Variable values are strings." [3] "Variables can be minimally typed: in addition to simple string-valued variables, there are integers and arrays." [3] A conversion happens by attribute: "If the variable has its integer attribute set, then value is evaluated as an arithmetic expression even if the $((…)) expansion is not used" [2] |
| 5 | Where it is used and why | "Bash is the shell, or command language interpreter, for the GNU operating system." [2] "While the GNU operating system provides other shells, including a version of csh, Bash is the default shell." [2] "Like other GNU software, Bash is quite portable." [2] Adoption figures: not stated by official sources. |
| 7 | Ecosystem | Package manager: not stated by official sources. The built-in commands act as the standard library: "Shells also provide a small set of built-in commands (builtins) implementing functionality impossible or inconvenient to obtain via separate utilities." [2] Community: "Bash is currently maintained by Chet Ramey." [8] |
| 8 | Teaching value | Our reading: a student sees that variables see each other by the call chain and not by the text of the program [2], that data is strings and flat arrays [3], and that the shell is a text-expansion engine before it is a language [2], which a one-line Hello World does not show. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources as a count of places edited. Related: "Shell functions share most of the execution context with the shell that calls them, but shell scripts, since they are interpreted by a new shell invocation, share only what is passed between processes in the environment." [3] |
| E2 Extension | "Users can create files containing commands, and these become commands themselves." [2] Whether a missing case is found before running: not stated by official sources. |
| E3 Domain modeling | Not stated by official sources: no type checker is stated. |
| E4 Information hiding | "Variables local to the function are declared with the local builtin (local variables)." [2] "Ordinarily, variables and their values are shared between a function and its caller." [2] "The shell uses dynamic scoping to control a variable's visibility within functions." [2] "Functions may be exported so that child shell processes (those created when executing a separate shell invocation) automatically have them defined with the -f option to the export builtin" [2] Keeping a representation out of an interface: not stated. |
| E5 Notation | "The operators and their precedence, associativity, and values are the same as in the C language." [2] "Bash provides one-dimensional indexed and associative array variables." [2] User-defined operators: not stated by official sources. |
| E6 Concurrency | Independent processes joined by pipes: "asynchronous commands continue to execute in parallel with the shell while it reads and executes additional commands." [2] "A coprocess is executed asynchronously in a subshell, as if the command had been terminated with the '&' control operator, with a two-way pipe established between the executing shell and the coprocess." [2] State is copied, not shared: "Changes made to the subshell environment cannot affect the shell's execution environment." [2] "Parallel can replace xargs or feed commands from its input sources to several different instances of Bash." [2] |
| E7a Growing: vocabulary | User-defined operators: not stated. Generics: not stated. Value types: not stated. User words like primitives: yes: "These new commands have the same status as system commands in directories such as /bin, allowing users or groups to establish custom environments to automate their common tasks." [2] |
| E7b Growing: rules of meaning | Aliases: "Aliases allow a string to be substituted for a word that is in a position in the input where it can be the first word of a simple command." [2] The builtin `eval`: "The arguments are concatenated together into a single command, separated by spaces. Bash then reads and executes this command and returns its exit status as the exit status of eval." [2] "At its base, a shell is simply a macro processor that executes commands." [2] |
| E8 Price and escape hatches | "Evaluation is done in the largest fixed-width integers available, with no check for overflow, though division by 0 is trapped and flagged as an error." [2] "Complicated extended pattern matching against long strings is slow, especially when the patterns contain alternations and the strings contain multiple matches." [2] "The command substitution $(cat file) can be replaced by the equivalent but faster $(< file)." [2] Escape hatch: "Shells also provide a small set of built-in commands (builtins) implementing functionality impossible or inconvenient to obtain via separate utilities." [2] An overall performance claim is not stated by official sources. |

**Scale of evidence:** every cell comes from the Bash Reference Manual
edition 5.3, the maintainer's chapter, the project home page and the POSIX
chapter, read again 2026-12-03 (the Sources list gives the first access
dates); there is no lab. Nineteen of the 25 concept cells
are "not stated by official sources", mostly because the manual is a short
introduction and not a full language definition.

**Insights**

1. "The shell uses dynamic scoping to control a variable's visibility within functions." [2]
   Our reading: what a function sees depends on who called it, not on where it is written.
2. "At its base, a shell is simply a macro processor that executes commands." [2]
   Our reading: the manual describes the shell first as text expansion, then as a language.
3. "Variable values are strings." [3] "Array elements may not be other arrays." [3]
   Our reading: data is flat; nested structures are not part of the language.

**Use it when / avoid it when:** use it to automate tasks by combining
programs: "The programming language features allow these utilities to be
combined." [2] The manual states no non-goal; the closest limit is: "Array
elements may not be other arrays." [3]

## Sources

<!-- vale off -->

1. The UNIX Shell. S. R. Bourne, Bell System Technical Journal 57(6), July-August 1978. Internet Archive. <https://archive.org/details/bstj57-6-1971> (accessed 2026-11-12)
2. Bash Reference Manual: 1.1 What is Bash?, 3.1 Shell Syntax, 3.8 Shell Scripts. GNU Project. <https://www.gnu.org/software/bash/manual/bash.html> (accessed 2026-11-12; archived copy: <https://web.archive.org/web/20261117122406/https://www.gnu.org/software/bash/manual/bash.html>, accessed 2026-11-22)
3. The Bourne-Again Shell. Chet Ramey, in The Architecture of Open Source Applications, Volume 1. <https://aosabook.org/en/v1/bash.html> (accessed 2026-11-12)
4. Bash FAQ, A1. Chet Ramey, Case Western Reserve University. <https://tiswww.case.edu/php/chet/bash/FAQ> (accessed 2026-11-12)
5. Bash is in beta release! Brian Fox, forwarded by Leonard H. Tower Jr., `gnu.announce`, June 1989. Google Groups archive. <https://groups.google.com/group/gnu.announce/msg/a509f48ffb298c35?hl=en> (accessed 2026-11-12)
6. POSIX FAQ, questions 8-10. The Open Group. <https://www.opengroup.org/austin/papers/posix_faq.html> (accessed 2026-11-12)
7. The Open Group Base Specifications Issue 8, IEEE Std 1003.1-2024, Shell Command Language. The IEEE and The Open Group. <https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html> (accessed 2026-11-12)
8. Bash home page. GNU Project. <https://www.gnu.org/software/bash/> (accessed 2026-11-12; archived copy: <https://web.archive.org/web/20261104064618/http://www.gnu.org/software/bash/>, accessed 2026-11-22)
9. Bash-5.3-release available. Chet Ramey, `bug-bash` mailing list, 2025-07-05. <https://lists.gnu.org/archive/html/bug-bash/2025-07/msg00005.html> (accessed 2026-11-12)
10. Homebrew formula `bash` (version 5.3.20, license GPL-3.0-or-later). Homebrew. <https://formulae.brew.sh/formula/bash> (accessed 2026-11-12)
11. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (accessed 2026-11-20)
12. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (accessed 2026-11-12)
13. Change the default shell in Terminal on Mac / Use zsh as the default shell on your Mac. Apple Support. <https://support.apple.com/en-us/102360> (accessed 2026-11-12)

<!-- vale on -->
