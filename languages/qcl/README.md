# QCL (Quantum Computation Language)

> Part of [Hello World in many languages](../../README.md)

**Paradigm:** imperative (a classical control language with procedures), with
quantum operations added to it [1].

See also: [paradigms](../../docs/paradigms.md#imperative)
(how this paradigm compares with the others) and
[comparisons](../../docs/comparisons.md) (this language side by side with the
other languages).

## Implementations

| Category | Folder | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | QCL 0.6.7 interpreter and simulator, built from source (GNU readline) | ✅ |

## History

QCL is a quantum programming language and simulator by Bernhard Oemer. His page
describes it as a high level, architecture independent programming language for quantum
computers, with a syntax derived from classical procedural languages like C or Pascal [4].
His master thesis in theoretical physics, "A Procedural Formalism for Quantum Computing",
describes the language; its title page is dated 23 July 1998 [4][5]. A second
master thesis, in computing science, "Quantum Programming in QCL", is dated 20 January
2000 [6]. The author's page lists `qcl-0.3` as the first public release and gives it no
date [4]. Release 0.5.0 added conditional operators, quantum conditions and the quantum
if-statement (marked experimental) [4], which the QS2002 paper "Classical Concepts in
Quantum Programming" describes; its print version appeared in the International Journal of
Theoretical Physics 44/7, pp. 943-955, in 2005 [4]. The author's PhD thesis, "Structured
Quantum Programming", has a first version dated 26 May 2003 and a last revision dated
2 September 2009 on its title page [7]; the author's page gives its latest revision as
9 January 2009 [4]. The archive that this folder builds is named
0.6.7; its README still says version 0.6.4, and the interpreter prints 0.6.4 [1].

The archive includes a library of example programs (for example `deutsch.qcl`,
`grover.qcl` and `dft.qcl`) that show quantum algorithms in QCL [1]. QCL runs on a
classical computer and simulates the quantum behavior [1].

## Milestones

| Year | Milestone | Source |
|---|---|---|
| 1998 | Master thesis "A Procedural Formalism for Quantum Computing" (title page dated 23 July 1998) | [5] |
| 2000 | Master thesis "Quantum Programming in QCL" (title page dated 20 January 2000) | [6] |
| 2003 | First version of the PhD thesis "Structured Quantum Programming" (26 May 2003) | [7] |
| 2005 | Paper "Classical Concepts in Quantum Programming" in the International Journal of Theoretical Physics 44/7, pp. 943-955; it covers conditional operators, quantum conditions and quantum if-statements, which QCL 0.5.0 lists as new | [4] |
| 2009 | Last revision of the PhD thesis (2 September 2009 on the title page; 9 January 2009 on the author's page) | [4][7] |
| 2022 | QCL 0.6.7 released (2022-12-22); the version the author's page lists as current on 2026-11-20 | [4] |

## Market usage today

No current usage survey lists QCL, so this page gives no usage figure. For
today's tools, Qiskit (IBM, open source under Apache-2.0) and Q# (Microsoft) are
among the quantum programming systems in use [2][3].

## Importance then and now

QCL writes quantum algorithms with the classical procedures of a C-like language, and
its archive shows them as runnable examples [1]. Today's quantum programming tools
include Qiskit and Q# [2][3].

## Comparing the categories

Only the `cli` category is implemented. QCL is an interpreter: `hello.qcl` is read and
run by the `qcl` program, which prints the line. See [cli/README.md](cli/README.md).

## Why there is no desktop version

No desktop version is implemented. QCL is a text interpreter, and this repository does
not add a GUI for it.

## Why there is no web version

No web version is implemented. QCL is a text interpreter, and this repository does not
add a web server for it.

## Expressiveness and abilities

How to read this section: every cell cites a source or says "not stated by
official sources". There is no standard for QCL. The language reference is the
author's master thesis [5], and the quick reference of his PhD thesis [7]
adds the data types, the operators and the quantum conditions. The author's
page gives the version and the license [4]. The pages read are about the
language as these texts describe it; the interpreter itself was not read for
this section. "Not stated" means "not found in the pages read". Pages read
2026-12-04. No lab: answered only from official text. The
[comparison page](../../docs/expressiveness.md) puts this language next to
the others.

**Good for:** quantum algorithms with classical control, in the author's words: "This allows for the complete implementation and simulation of quantum algorithms (including classical components) in one consistent formalism." [5] Guide: [Math and physics](../../docs/which-language.md#math-and-physics).

| # | Field | Answer |
|---|---|---|
| 1 | Identity | Author: Bernhard Ömer; the master thesis title page is dated "23th July 1998" [5]. First release year: not stated by official sources. Version: "The current version of QCL is 0.6.7 (Dec 22 2022):" [4]; the header of the same page says 0.6.5. License: "The QCL interpreter is Open Source software under the terms of the GNU General Public Licence (GPL), version 2." [4] Standard: not stated by official sources. |
| 2 | Level of abstraction | "QCL is a high level language for quantum programming." [5] The abstract adds: "with a syntax derived from classical procedural languages like C or Pascal." [5] State: procedures may make "arbitrary changes to both the program and the machine state" [5], and the PhD thesis pairs "variables" with "quantum registers" and "variable assignments" with "elementary gates" [7]. Whole units: "Tensors of equal order and dimension can be added, subtracted and assigned to." [7] Statements and expressions have separate grammar rules [5]; the thesis does not say so in words. Algebraic laws: not stated by official sources (a side-effect rule for operators is in E8). |
| 3 | Paradigms, execution, typing | The PhD thesis calls a quantum language "imperative" when it "provides quantum registers (quantum variables), elementary gates and single qubit measurements" and "procedural" when it "additionally supports unitary subroutines" [7]. Execution: "The interpreter qcl additionally integrates a numeric simulator and a shell environment for interactive use." [5] Checking: register types give "compile time information on access modes (qureg, quconst, quvoid, quscratch)" [5], and the thesis lists "Typecheck Errors" [5]; whether the language as a whole is static or dynamic is not stated by official sources. Strength: for user-defined functions, "Other than most internal functions, no implicit typecasting is performed, so the function arguments have to exactly match the specified parameter type." [5] Inference: not stated by official sources. |
| 5 | Where it is used and why | "This allows for the complete implementation and simulation of quantum algorithms (including classical components) in one consistent formalism." [5] The thesis gives examples "including the QCL implementation of Shor's factorisation algorithm" [5]. Adoption figures: not stated by official sources. |
| 7 | Ecosystem | Package manager: not stated by official sources. Standard library: the thesis lists include files `default.qcl`, `functions.qcl`, `qufunct.qcl`, `modarith.qcl`, `dft.qcl` and `shor.qcl` [5], and "the external declarations can be included into the default include file default.qcl" [5]. Community and governance: not stated by official sources. |
| 8 | Teaching value | Our reading: a student sees four routine types with stated side effects [5], that the same operator code can be run forwards or inverted [5], and that the programmer, not the language, must empty temporary quantum registers [5], none of which a one-line Hello World shows. |
| 9 | Hello World | [cli](cli/) implementation (see Implementations). |

| Question | Answer |
|---|---|
| E1 Locality | Not stated by official sources. |
| E2 Extension | Not stated by official sources. |
| E3 Domain modeling | The register types state access rules: "various quantum data types (qubit registers) for compile time information on access modes (qureg, quconst, quvoid, quscratch)" [5]. The quick reference gives each restriction: `quconst` is "invariant to all operators", `quvoid` is "empty when U is called" [7]. What the checker guarantees as a whole: not stated by official sources. |
| E4 Information hiding | Local variables: "Lokal variables can be defined at the top of the function body." [5] A call hierarchy limits what a routine may do: "The 4 QCL routine types form a call hierarchy, which means that a routine may invoke only subroutines of the same or a lower level (see table 2.11)." [5] Modules and a representation kept out of an interface: not stated by official sources. |
| E5 Notation | The thesis starts from notation: "the confusing variety of formalisms (Dirac notation, matrices, gates, operators, etc.), none of which has any similarity with classical programming languages" [5]. Registers: "convenient functions to manipulate quantum registers (q[n] - qubit, q[n:m] - substring, q&p - combined register)" [5]. Inversion: "if called as !DFT(q) (adjungation, thus inversion for unitary operators), all operators within DFT are also inverted and applied in reverse order." [5] Whole-collection operators: tensors, see field 2. |
| E6 Concurrency | Not stated by official sources: no model for programs in the pages read. |
| E7a Growing: vocabulary | User-defined operator symbols: not stated by official sources. Generics: not stated by official sources. Value types: not stated by official sources. User words like primitives: "the actual sequence of operators (either built in or user defined) can be fully determined at runtime" [5]. New elementary operators: "An elementary operator or qufunct can be incorporated by declaring it as extern." [5] |
| E7b Growing: rules of meaning | No macro or syntax-extension mechanism is stated in the pages read. Elementary operators come from binary code: "External operators have no body since they are not executed within QCL, but merely serve as a hook for a binary function which implements the desired operation directly by using the numeric QC-library [17] and is linked to the interpreter." [5] |
| E8 Price and escape hatches | Reasoning: "This requires the operators to be free from side-effects and forbids the use of global variables." [5] The programmer's part: "it is up to the programmer to properly uncompute them again. If the option --check is set, proper cleanup is verified by the simulator." [5] A stated limit: "Due to the lack of a unitary copy operation for quantum states, Bennet-style scratch space management is impossible for general operators since it is based on cloning the result register." [5] Performance: not stated by official sources. Escape hatch: external operators, see E7b. |

**Scale of evidence:** every cell comes from the author's page and two of his
theses, read 2026-12-04. Twenty-one of the 25 concept cells are "not stated by
official sources". Of the four that are filled, three are native features and
one is a statement that user-defined functions do no implicit conversion.

**Insights**

1. "The 4 QCL routine types form a call hierarchy, which means that a routine may invoke only subroutines of the same or a lower level (see table 2.11)." [5]
   Our reading: the table names what each routine type may change in the program state and in the machine state, so the type of a routine states its side effects.
2. "if called as !DFT(q) (adjungation, thus inversion for unitary operators), all operators within DFT are also inverted and applied in reverse order." [5]
   Our reading: one definition serves both directions, which is why operators must be free of side effects.
3. "boolean expression of qubits (quantum conditions) in structured flow-control statements (quantum if-statement)" [7]
   Our reading: quantum conditions come from the later thesis, not from the 1998 one.

**Use it when / avoid it when:** use it for quantum algorithms that need
classical control around them: "This allows for the complete implementation and
simulation of quantum algorithms (including classical components) in one
consistent formalism." [5] The sources state no non-goal; the closest limit is
"Due to the lack of a unitary copy operation for quantum states, Bennet-style
scratch space management is impossible for general operators since it is based
on cloning the result register." [5]

## Sources
1. QCL source archive, `qcl-0.6.7.tgz` (README, `qcl.cc` copyright line, `lib/*.qcl` examples). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/tgz/qcl-0.6.7.tgz> (accessed 2026-11-10)
2. Qiskit documentation (IBM) and the Qiskit repository (Apache-2.0). IBM and the Qiskit project. <https://quantum.cloud.ibm.com/docs/en/guides/tools-intro> and <https://github.com/Qiskit/qiskit> (accessed 2026-11-10)
3. Q# overview (Introduction to the quantum programming language Q#). Microsoft Learn. <https://learn.microsoft.com/azure/quantum/qsharp-overview> (accessed 2026-11-10)
4. QCL - A Programming Language for Quantum Computers (current version 0.6.7, Dec 22 2022). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/qcl.html> (accessed 2026-11-20)
5. A Procedural Formalism for Quantum Computing (master thesis, PDF). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/doc/qcldoc.pdf> (accessed 2026-11-20)
6. Quantum Programming in QCL (master thesis, PDF). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/doc/quprog.pdf> (accessed 2026-11-20)
7. Structured Quantum Programming (PhD thesis, PDF). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/doc/structquprog.pdf> (accessed 2026-11-20)
