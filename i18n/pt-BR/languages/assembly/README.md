---
source: languages/assembly/README.md
source_sha: 68f06a3147e41016481dcf7fea39128a681bee4a
---
# Assembly (x86-64)

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo, de baixo nível, específico da máquina. Um
programa em linguagem de montagem (assembly) é uma lista de instruções da
CPU, uma por linha, cada uma com um nome escrito (um *mnemônico*) no lugar
de seu código numérico. O manual da Intel descreve o formato como "label:
mnemonic argument1, argument2, argument3", por exemplo `LOADREG: MOV EAX,
SUBTOTAL` [1]. O programa é executado de cima para baixo, alterando
registradores e memória: o paradigma imperativo sem nada no meio.
"Assembly" não é uma linguagem única: cada conjunto de instruções
(x86-64, AArch64, ...) tem a sua, e até a mesma CPU admite notações
diferentes (veja [sintaxe Intel vs AT&T](cli/README.md#step-by-step-walkthrough)).
Esta pasta usa **x86-64**, a forma de 64 bits da família x86 da Intel, na
sintaxe do **NASM**.

Veja também: [paradigmas](../../docs/paradigms.md#imperative) (como este
paradigma se compara aos outros) e [comparações](../../docs/comparisons.md)
(esta linguagem lado a lado com as demais).

## Implementações
| Categoria | Pasta | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | NASM + `cc` (macOS x86-64) | ✅ |
| desktop | – | não implementado, veja [Por que não há versão desktop nem web](#por-que-não-há-versão-desktop-nem-web) | – |
| web | – | não implementado, mesma seção | – |

## Histórico
- **Codificação à mão:** Andrew Booth e Kathleen Britten escreveram o
  relatório *Coding for the A.R.C.* (seu Automatic Relay Computer) no
  Institute for Advanced Study, em Princeton, "in the summer of 1947" [2]
  (tradução livre: "no verão de 1947").
- **O primeiro montador (assembler) em uso:** em Cambridge, o EDSAC executou seu
  primeiro programa em 1949-05-06. Suas "Initial Orders, (a primitive
  assembler) were hard wired on to rotary telephone switches" [3]
  (tradução livre: "Initial Orders (um montador primitivo) eram fixadas
  por fiação em chaves rotativas de telefone"). David Wheeler as definiu e
  as aperfeiçoou [3]. Wilkes, Wheeler e Gill descreveram esse modo de
  trabalhar em *The Preparation of Programs for an Electronic Digital
  Computer* (1951), "the first book on programming to be published" [3]
  (tradução livre: "o primeiro livro sobre programação a ser publicado").
- **x86:** o 8086 da Intel (1978) deu início à família usada nesta pasta
  [1][4]. O Intel386 (1985) "was the first 32-bit processor in the IA-32
  architecture family" [1] (tradução livre: "foi o primeiro processador de
  32 bits da família de arquiteturas IA-32"). O manual da Intel destaca a
  compatibilidade: "object code created for processors released as early
  as 1978 still executes on the latest processors" [1] (tradução livre:
  "o código objeto criado para processadores lançados já em 1978 ainda é
  executado nos processadores mais recentes").
- **x86-64:** a AMD estendeu o x86 para 64 bits. Em 2003-04-22, ela
  "introduced the AMD Opteron processor, the world's first 64-bit
  processor" compatível com x86 [5] (tradução livre: "apresentou o
  processador AMD Opteron, o primeiro processador de 64 bits do mundo").
  A versão da Intel, a "Intel 64 architecture", apareceu nos processadores
  Pentium 4 [1]. É por isso que a mesma arquitetura de conjunto de
  instruções tem três nomes: x86-64, AMD64 e Intel 64.
- **NASM:** "originally developed by Simon Tatham and Julian Hall, and is
  now maintained by a team led by H. Peter Anvin" [6] (tradução livre:
  "desenvolvido originalmente por Simon Tatham e Julian Hall, e agora
  mantido por uma equipe liderada por H. Peter Anvin"). Sua primeira
  versão, a 0.90, foi lançada em outubro de 1996 [7].

## Marcos
| Data | Marco | Fonte |
|---|---|---|
| 1947 | *Coding for the A.R.C.* (Britten e Booth), Princeton | [2] |
| 1949-05-06 | O EDSAC executa seu primeiro programa; suas Initial Orders são "a primitive assembler" | [3] |
| 1951 | Wilkes, Wheeler e Gill, *The Preparation of Programs for an Electronic Digital Computer* | [3] |
| 1978 | Intel 8086, o primeiro da família x86 | [1][4] |
| 1985 | Intel386, o primeiro x86 de 32 bits (IA-32) | [1] |
| 1996 | NASM 0.90, primeira versão | [7] |
| 2003-04-22 | A AMD apresenta o Opteron, seu primeiro processador x86 de 64 bits (AMD64) | [5] |
| 2020-06-22 | A Apple anuncia a transição do Mac para chips próprios, o Apple Silicon | [8] |
| 2026-06-29 | NASM 3.02, usado por [cli/](cli/) | [6] |

## Uso no mercado hoje
Cada número abaixo tem sua data e sua fonte. Eles mudam a cada ano.

- **Índice TIOBE, outubro de 2026:** "Assembly language" ocupa a **23ª**
  posição, com uma avaliação de 0,76% [9]. O TIOBE conta todas as
  linguagens de montagem juntas, como uma única entrada. O índice é "an
  indicator of the popularity of programming languages" (tradução livre:
  "um indicador da popularidade das linguagens de programação"), calculado
  a partir de mecanismos de busca [9].
- **Stack Overflow Developer Survey 2026:** 7,2% de todos os respondentes
  (1.020 de 14.099) disseram ter feito trabalho extensivo de
  desenvolvimento em Assembly no último ano [10].
- **Vendo sem escrever:** toda linguagem compilada deste repositório
  termina como código de máquina, e um compilador pode exibi-lo como
  assembly. Execute `cc -S -masm=intel ../c/cli/hello.c` para ver o
  assembly que o clang escreve para o Hello World em C
  (comparado [adiante](#comparando-as-categorias)).

## Importância antes e agora
- **Antes (décadas de 1940 a 1970):** as Initial Orders do EDSAC, "a
  primitive assembler", faziam parte da máquina desde seu primeiro
  programa em 1949 [3]. O assembly era o que as linguagens de sistemas
  precisavam substituir. Dennis Ritchie explica assim o sucesso de C: "it
  evidently satisfied a need for a system implementation language
  efficient enough to displace assembly language, yet sufficiently
  abstract and fluent to describe algorithms and interactions in a wide
  variety of environments" [11] (tradução livre: "ela evidentemente
  satisfazia a necessidade de uma linguagem de implementação de sistemas
  eficiente o bastante para deslocar a linguagem de montagem, mas
  suficientemente abstrata e fluente para descrever algoritmos e
  interações em uma grande variedade de ambientes").
- **Hoje:** poucos programas são escritos em assembly (23ª posição no
  TIOBE, outubro de 2026 [9]; 7,2% no Stack Overflow 2026 [10]). Sua
  importância está na compreensão: é aquilo em que os programas compilados
  deste repositório se transformam. A parte específica da máquina voltou a
  ter importância desde a mudança da Apple para chips próprios, em 2020
  [8]: os Macs atuais usam um de dois conjuntos de instruções (x86-64 nos
  Macs Intel, ARM64 nos Macs Apple Silicon [13]), e um programa x86-64 só
  roda no Apple Silicon por meio do Rosetta, que "allows users to run Mac
  apps that contain x86_64 instructions on Apple silicon" [12] (tradução
  livre: "permite que os usuários executem apps de Mac que contêm
  instruções x86_64 no Apple silicon").
- **No ensino:** o assembly torna visível o que as linguagens de alto
  nível escondem: registradores, a pilha e seu alinhamento, convenções de
  chamada, arquivos objeto, símbolos e o linker. É o nível mais baixo de
  toda comparação neste repositório.

## Comparando as categorias
O assembly tem aqui uma única categoria, `cli`. A comparação útil é com o
[C cli](../c/cli/), porque ambos terminam como o mesmo tipo de executável,
ligado à mesma biblioteca C, na mesma máquina:

| | [Assembly `cli`](cli/) | [C `cli`](../c/cli/) |
|---|---|---|
| Linhas de código-fonte (sem comentários e sem linhas em branco) | 18 | 6 |
| Impressão | `call _write` com 3 argumentos em RDI, RSI, RDX | `printf("Hello, World!\n");` |
| Quem escolhe os registradores e o layout da pilha | o programador | o compilador |
| Tradução | `nasm` (montar) + `cc` (apenas ligar) | `cc` (pré-processar, compilar, montar, ligar) |
| Bibliotecas carregadas em tempo de execução (`otool -L`) | `libSystem` | `libSystem` |
| Tamanho do executável (`ls -l`, macOS Intel, 2026-11-02) | 12.584 bytes | 8.440 bytes |
| Executa em | apenas x86-64 macOS | qualquer plataforma com um compilador C (recompilado) |

O compilador C escreve quase o mesmo código. `cc -S -O0 -masm=intel` em
`c/cli/hello.c` (Apple clang 21) gera, sem as diretivas:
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
Mesmo ponto de entrada `_main`, mesmo `push rbp`, mesmo `lea` com
endereçamento relativo ao RIP, mesma `call` para a `libSystem`, mesmo
`xor eax, eax` / `ret` para "return 0". A diferença é a portabilidade: o
código-fonte C compila sem alterações para arm64 ou Linux, enquanto o
código-fonte em assembly precisa ser reescrito (veja as
[Notas por plataforma](cli/README.md#platform-notes) do cli).

## Por que não há versão desktop nem web
Este repositório tem apenas a versão cli de assembly. Uma categoria só é
incluída se existir uma toolchain mantida, convencional e razoavelmente
simples para ela, e se o resultado ensinar algo sobre a linguagem:

- **Nada de novo sobre o assembly.** O cli já mostra todo o mecanismo da
  linguagem: colocar argumentos em registradores e chamar (`call`) uma
  função de biblioteca. Uma janela desktop ou um servidor web em assembly
  seria o mesmo mecanismo repetido muitas vezes, chamando as mesmas
  bibliotecas que um programa em C chama (um toolkit de GUI ou a API de
  sockets), com cada chamada escrita à mão.
- **Nenhum toolkit de assembly para escolher.** Não existe framework de
  GUI nem web para assembly; as duas versões seriam chamadas escritas à
  mão para bibliotecas C ou Objective-C. As versões [C desktop](../c/desktop/)
  e [C web](../c/web/) mostram essas bibliotecas, com o compilador
  cuidando dos registradores.
- **Ainda menos portável.** O cli já precisa ser reescrito para cada
  conjunto de instruções e sistema operacional [1][13]. Uma versão com GUI
  ainda o prenderia ao sistema de GUI de uma única plataforma.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". O Assembly não tem um padrão único de linguagem, por isso
são usadas duas referências. A notação, as macros e as diretivas vêm do manual
do NASM, versão 3.02, o assembler que este repositório usa: sua introdução
[15], os capítulos sobre a execução do NASM [16], a linguagem [17], o
pré-processador [18], as macros padrão [19] e as diretivas [20], além da
página inicial do projeto [6] e do histórico de versões [7]. O que as
instruções fazem vem do fabricante do processador: a página de download do
manual da Intel [1] e o Volume 1 do manual [14]. Uma célula marcada como
recurso do processador pertence ao conjunto de instruções e não ao NASM. "Não
declarado" significa "não encontrado nas páginas lidas". Sem laboratório: estas
células são respondidas apenas com texto oficial. Páginas lidas em 2026-12-03.

**Bom para:** escrever código x86-64 à mão, nas palavras do manual: "The Netwide Assembler, NASM, is an 80x86 and x86-64 assembler designed for portability and modularity." [15] Guia: [Sistemas e embarcados](../../docs/which-language.md#systems-and-embedded).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "NASM was originally developed by Simon Tatham and Julian Hall, and is now maintained by a team led by H. Peter Anvin." [6] Primeira versão: "Version 0.90 released October 1996" [7] Versão: "Latest versions Stable | 3.02 | 2026-06-29" [6] Licença: "NASM is under the so-called 2-clause BSD license, also known as the simplified BSD license:" [15] Padrão: nenhum é declarado para a linguagem assembly. O conjunto de instruções vem do fabricante: "Volume 1: Describes the architecture and programming environment of processors supporting IA-32 and Intel® 64 architectures." [1] |
| 2 | Nível de abstração | "One of the design goals of NASM is that it should be possible, as far as is practical, for the user to look at a single line of NASM code and tell what opcode is generated by it." [16] O estado vive em registradores e na memória: "64-bit general-purpose registers (RAX, RBX, RCX, RDX, RSI, RDI, RSP, RBP, or R8-R15)." [14] Saltos e laços são explícitos: "so you can code an infinite loop using JMP $." [17] O processador tem instruções sobre coleções inteiras: "six extensions have been introduced into the Intel 64 and IA-32 architectures to perform single-instruction multiple-data (SIMD) operations." [14] O NASM não tem operadores desse tipo próprios. Linhas de instrução e expressões são separadas pela estrutura: "some combination of the four fields label: instruction operands ; comment" [17] "Expressions are evaluated as 64-bit integers which are then adjusted to the appropriate size." [17] As páginas lidas não declaram leis algébricas. |
| 3 | Paradigmas, execução, tipagem | O projeto não declara paradigma. Traduzido antecipadamente para arquivos-objeto: "The Netwide Assembler, NASM, is an 80x86 and x86-64 assembler designed for portability and modularity." [15] "It supports a range of object file formats, including Linux and BSD a.out, ELF, Mach-O, 16-bit and 32-bit .obj (OMF) format, COFF (including its Win32 and Win64 variants.)" [15] Tipagem: nenhuma frase sobre verificação, força ou inferência de tipos foi encontrada. O assembler não guarda tipos de variáveis: "NASM, by design, chooses not to remember the types of variables you declare." [16] |
| 5 | Onde é usada e por quê | "NASM — The Netwide Assembler This is the project webpage for the Netwide Assembler (NASM), an assembler for the x86 CPU architecture portable to nearly every modern platform, and with code generation for many platforms old and new." [6] Números de adoção: não declarado pelas fontes oficiais. |
| 7 | Ecossistema | Gerenciador de pacotes: não declarado pelas fontes oficiais. Biblioteca padrão: as macros padrão [19], por exemplo para estruturas: "The core of NASM contains no intrinsic means of defining data structures; instead, the preprocessor is sufficiently powerful that data structures can be implemented as a set of macros." [19] Comunidade: "NASM was originally developed by Simon Tatham and Julian Hall, and is now maintained by a team led by H. Peter Anvin." [6] |
| 8 | Valor didático | Nossa leitura: o estudante vê que um assembler não guarda tipos de variáveis e deixa o tamanho de cada acesso a cargo da instrução [16], que estruturas e macros são feitas por um pré-processador e não pelo núcleo [19], e que exceções e threads pertencem ao manual do processador e não ao assembler [14], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como contagem de lugares editados. O assembler não guarda tipos: "NASM, by design, chooses not to remember the types of variables you declare." [16] |
| E2 Extensão | Não declarado pelas fontes oficiais. Novas formas vêm de macros: "NASM contains a powerful macro processor, which supports conditional assembly, multi-level file inclusion, two forms of macro (single-line and multi-line), and a `context stack' mechanism for extra macro power." [18] |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais: nenhum verificador de tipos é declarado. "NASM is very simple by comparison: everything is a label." [16] |
| E4 Ocultação de informação | "GLOBAL is the other end of EXTERN: if one module declares a symbol as EXTERN and refers to it, then in order to prevent linker errors, some other module must actually define the symbol and declare it as GLOBAL." [20] "A label beginning with a single period is treated as a local label, which means that it is associated with the previous non-local label." [17] Manter uma representação fora de uma interface: não declarado. |
| E5 Notação | "Expressions in NASM are similar in syntax to those in C." [17] "The rule is simply that any access to the contents of a memory location requires square brackets around the address, and any access to the address of a variable doesn't." [16] "The TIMES prefix causes the instruction to be assembled multiple times." [17] Operadores definidos pelo usuário: não declarado. |
| E6 Concorrência | O NASM não declara modelo de concorrência. Recursos do processador: "For multiple processor systems, CMPXCHG can be combined with the LOCK prefix to perform the compare and exchange operation atomically." [14] "Architecturally, an IA-32 processor that supports Intel HT Technology consists of two or more logical processors, each of which has its own IA-32 architectural state." [14] Contra o que os manuais alertam sobre estado compartilhado: não declarado nas páginas lidas. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: não declarado. Genéricos: não declarado. Tipos de valor: não declarado (estruturas são macros). Palavras do usuário como primitivas: sim: "so that you could code push ebx ; this line is not a macro call push eax,ecx ; but this one is" [18] |
| E7b Crescimento: regras de significado | Um processador de macros com montagem condicional e pilha de contextos [18]. Um aviso sobre uma macro predefinida: "Avoid using this macro if at all possible. It is tremendously easy to generate very strange errors by misusing it, and the semantics may change in future versions of NASM." [19] |
| E8 Preço e válvulas de escape | "Again, NASM does not check that the section's alignment characteristics are sensible for the use of ALIGN or ALIGNB." [20] "The keyword STRICT can be used to inhibit optimization and force a particular operand to be emitted in the specified size." [17] "-O0: No optimization." [16] Uma afirmação de desempenho para a linguagem: não declarado pelas fontes oficiais. A válvula de escape é a própria máquina; o manual não oferece nenhum nível mais alto. |

**Escala de evidência:** todas as células vêm do manual do NASM versão 3.02, da
página inicial do NASM e do Volume 1 do Software Developer's Manual da Intel
versão 093, lidos em 2026-12-03; não há laboratório. Dezoito das 25 células de
conceito são "não declarado pelas fontes oficiais". Cinco células (`thread`,
`named_state`, `transaction`, `exception`, `array_ops`) descrevem o conjunto de
instruções do processador e não a linguagem NASM.

**Percepções**

1. "The core of NASM contains no intrinsic means of defining data structures; instead, the preprocessor is sufficiently powerful that data structures can be implemented as a set of macros." [19]
   Nossa leitura: um tipo registro é uma macro aqui, não um recurso do núcleo.
2. "NASM, by design, chooses not to remember the types of variables you declare." [16]
   Nossa leitura: o tamanho de cada acesso é escrito na instrução, não consultado a partir de uma declaração.
3. "An exception is a synchronous event that is generated when the processor detects one or more predefined conditions while executing an instruction." [14]
   Nossa leitura: exceções, threads de hardware e memória transacional são descritas no manual do processador, não no manual do assembler.

**Use quando / evite quando:** use para escrever código x86-64 à mão: "The
Netwide Assembler, NASM, is an 80x86 and x86-64 assembler designed for
portability and modularity." [15] O projeto não declara nenhum não-objetivo; o
limite mais próximo é: "Again, NASM does not check that the section's alignment
characteristics are sensible for the use of ALIGN or ALIGNB." [20]

## Fontes
1. Intel 64 and IA-32 Architectures Software Developer's Manual, Volume 1: Basic Architecture (order no. 253665-093US, September 2026; 1.3.2.1 Instruction Operands, 2.1 Brief History of Intel 64 and IA-32 Architectures, 2.2 More on Intel 64). Intel. <https://www.intel.com/content/www/us/en/developer/articles/technical/intel-sdm.html> (acessado em 2026-11-02)
2. The Booth-Britten reports (1947: "Coding for the A.R.C."). MacTutor History of Mathematics, University of St Andrews. <https://mathshistory.st-andrews.ac.uk/Extras/Booth-Britten_reports/> (acessado em 2026-11-02)
3. EDSAC 99: a brief history of EDSAC (1949-05-06; Initial Orders; Wilkes, Wheeler and Gill, 1951). University of Cambridge Computer Laboratory. <https://www.cl.cam.ac.uk/events/EDSAC99/history.html> (acessado em 2026-11-02)
4. 1978: The 8086 ushers in the x86 era. Intel Timeline. <https://timeline.intel.com/1978/the-8086-ushers-in-the-x86-era> (acessado em 2026-11-02)
5. AMD press release, 2003-07-16 (Exhibit 99.1 to Form 8-K: "On April 22, AMD introduced the AMD Opteron processor"). Advanced Micro Devices, via U.S. SEC EDGAR. <https://www.sec.gov/Archives/edgar/data/2488/000119312503020249/dex991.htm> (acessado em 2026-11-02)
6. NASM home page (authors; stable version 3.02, 2026-06-29). The NASM Authors. <https://www.nasm.us/> (acessado em 2026-11-02)
7. NASM manual, Appendix C: NASM Version History ("Version 0.90 released October 1996"). The NASM Authors. <https://www.nasm.us/doc/nasmac.html> (acessado em 2026-11-02)
8. Apple announces Mac transition to Apple silicon (2020-06-22). Apple Newsroom. <https://www.apple.com/newsroom/2020/06/apple-announces-mac-transition-to-apple-silicon/> (acessado em 2026-11-02)
9. TIOBE Index for October 2026 (positions 21–50; definition of the index). TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-02)
10. 2026 Stack Overflow Developer Survey: Technology, programming languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-02)
11. The Development of the C Language. Dennis M. Ritchie, HOPL-II, ACM, 1993 (author's reprint, archived copy of bell-labs.com, 2015-12-31). <https://web.archive.org/web/20151231162516/http://www.bell-labs.com/usr/dmr/www/chist.html> (acessado em 2026-11-02)
12. About the Rosetta translation environment. Apple. <https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment> (acessado em 2026-11-02)
13. Writing ARM64 code for Apple platforms. Apple. <https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms> (acessado em 2026-11-02)
14. Intel 64 and IA-32 Architectures Software Developer's Manual, Volume 1: Basic Architecture (order no. 253665-093US, September 2026; PDF; 2.2.7 SIMD Instructions, 2.2.8 Intel Hyper-Threading Technology, 3.2.1 64-Bit Mode Execution Environment, 6.5 Interrupts and Exceptions, Chapter 17). Intel. <https://cdrdv2.intel.com/v1/dl/getContent/671436> (acessado em 2026-12-03)
15. NASM manual, Chapter 1: Introduction (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm01.html> (acessado em 2026-12-03)
16. NASM manual, Chapter 2: Running NASM (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm02.html> (acessado em 2026-12-03)
17. NASM manual, Chapter 3: The NASM Language (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm03.html> (acessado em 2026-12-03)
18. NASM manual, Chapter 5: The NASM Preprocessor (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm05.html> (acessado em 2026-12-03)
19. NASM manual, Chapter 6: Standard Macros (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm06.html> (acessado em 2026-12-03)
20. NASM manual, Chapter 8: Assembler Directives (version 3.02). The NASM Authors. <https://www.nasm.us/doc/nasm08.html> (acessado em 2026-12-03)
