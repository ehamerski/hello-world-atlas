---
source: languages/bash/README.md
source_sha: 20997eaacaf0a345f3dbfa1c3aa44be892f2b25f
---
# Bash

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo [2]. Um programa Bash é um arquivo de texto com
comandos de shell que o Bash lê e executa um após o outro [2]. O manual chama
o Bash de "the shell, or command language interpreter, for the GNU operating
system" [2] (tradução livre: "o shell, ou interpretador de linguagem de
comandos, do sistema operacional GNU").

Ver também: [paradigmas](../../docs/paradigms.md#imperative)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
outras linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | GNU Bash 5.3.20 (fórmula `bash` do Homebrew), interpretado: sem etapa de compilação | ✅ |

## Histórico

O shell Bourne veio primeiro. Stephen Bourne o descreveu em "The UNIX Shell",
publicado no Bell System Technical Journal em julho-agosto de 1978 [1]. O
manual do Bash aponta Bourne como o autor do ancestral direto do shell Unix
atual `sh`, que apareceu na versão Seventh Edition do Unix, do Bell Labs
Research [2]. Chet Ramey, o atual mantenedor do Bash, escreve que o Bash foi
influenciado por muitas fontes, desde aquele shell original [3].

O Bash foi escrito para o Projeto GNU. Seu autor original foi Brian Fox,
funcionário da Free Software Foundation [3][4]. Fox anunciou uma versão beta
no grupo de notícias `gnu.announce` em junho de 1989 [5]. O nome é um
acrônimo de "Bourne-Again SHell", um trocadilho com Stephen Bourne [2]. O
Bash "is largely compatible with sh and incorporates useful features from the
Korn shell ksh and the C shell csh" [2] (tradução livre: "é em grande parte
compatível com o sh e incorpora recursos úteis do Korn shell ksh e do C shell
csh").

O padrão que o Bash segue é o POSIX. O manual do Bash diz que o Bash pretende
ser uma implementação conforme da parte IEEE POSIX Shell and Tools do padrão
[2]. The Open Group explica que a parte de shell e utilitários, o POSIX
1003.2, foi depois incorporada ao padrão POSIX principal [6], onde a
linguagem de comandos do shell é descrita hoje (IEEE Std 1003.1-2024) [7].
Ramey chama o padrão POSIX de a influência mais significativa sobre o Bash,
uma que dita uma parte significativa de seu comportamento [3].

O Bash é mantido por Chet Ramey [8]. Ramey é um voluntário que trabalha na
Case Western Reserve University [3]. O Bash 5.3 foi anunciado na lista de
discussão `bug-bash` em 2025-07-05 [9]. A fórmula `bash` do Homebrew empacota
a versão 5.3.20 sob a licença GPL-3.0-or-later [10]. A página do Projeto GNU
diz que o Bash é software livre sob a GNU General Public License, versão 3 ou
posterior [8]. Este repositório usa o Bash 5.3.20 do Homebrew. O programa
também roda no Bash 3.2.57, mais antigo, que está em `/bin/bash` no Mac de
desenvolvimento (conferido executando-o, em 2026-11-12).

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1978 | Stephen Bourne descreve o shell do Unix no Bell System Technical Journal | [1] |
| 1989 | Brian Fox anuncia a versão beta do Bash no `gnu.announce` (a mensagem arquivada tem a data de 7 de junho de 1989) | [5] |
| 1992 | Padrão POSIX de shell e utilitários, IEEE 1003.2-1992 (depois incorporado ao IEEE 1003.1) | [6] |
| 2025-07-05 | Bash 5.3 anunciado por Chet Ramey | [9] |

## Uso no mercado hoje

- Stack Overflow Developer Survey 2026: 51.3% de todos os respondentes (7,231
  de 14,099) citaram Bash/Shell entre as linguagens de programação, de script
  e de marcação em que tiveram trabalho extenso de desenvolvimento no último
  ano [11]. A pesquisa agrupa todos os shells sob um único rótulo, então o
  número não é só do Bash.
- Índice TIOBE, novembro de 2026: o Bash aparece entre "The Next 50 Programming
  Languages" (posições 51 a 100). A página não informa posição nem nota para
  as entradas desse grupo [12].

## Importância antes e agora

Quando apareceu, o Bash era o shell do sistema operacional GNU e era em grande parte compatível com o `sh` [2], então os scripts `sh` existentes podiam ser executados por ele. Hoje ele é um dos shells incluídos no número da pesquisa do Stack Overflow acima [11]. No
macOS, a Apple documenta o zsh como o shell de login e interativo padrão desde
o macOS 10.15 e lista o bash como o padrão no macOS 10.14 e anteriores [13];
os dois continuam sendo caminhos de shell válidos lá, incluindo `/bin/bash` [13].

## Comparação entre as categorias

Apenas a categoria `cli` está implementada. O Bash é interpretado: o programa
`bash` lê um arquivo de script e executa seus comandos [2], então a pasta não
tem `build.sh`. Um script pode ser executado como `bash hello.sh`, ou
diretamente se o bit de execução estiver ativado, caso em que o Bash inicia
uma nova instância de si mesmo para executá-lo [2].

## Por que não há versão desktop

O Bash é um interpretador de comandos e seu manual não traz nenhum toolkit
gráfico: o Bash Reference Manual cobre a sintaxe do shell, os builtins, as
variáveis e os arquivos de inicialização [2]. Um programa desktop precisa de
uma ferramenta adicional, que este repositório não acrescenta ao Bash.

## Por que não há versão web

O manual do Bash não descreve nenhum servidor web nem biblioteca HTTP [2]. Um
programa web precisa de uma ferramenta adicional, que este repositório não
acrescenta ao Bash.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos da linguagem vêm do GNU Bash Reference Manual [2],
que se descreve como uma breve introdução; portanto "não declarado" significa
"não encontrado nesse manual". O capítulo do mantenedor atual em The
Architecture of Open Source Applications [3], a página inicial do projeto [8],
o capítulo sobre o shell POSIX [7], o anúncio da versão beta de 1989 [5] e a
fórmula do Homebrew [10] preenchem as lacunas. Sem laboratório: estas células
são respondidas apenas com texto oficial. Páginas lidas em 2026-12-03 (cada célula traz a própria data;
a lista numerada de Fontes dá as datas do primeiro acesso).

**Bom para:** automatizar tarefas combinando programas existentes, nas palavras do manual: "These new commands have the same status as system commands in directories such as /bin, allowing users or groups to establish custom environments to automate their common tasks." [2] Guia: [Engenharia de software, do simples ao complexo](../../docs/which-language.md#software-engineering-from-simple-to-complex).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "The original author of bash was Brian Fox, an employee of the Free Software Foundation." [3] "Bash is currently maintained by Chet Ramey." [8] A mensagem pública mais antiga lida é um anúncio de beta assinado por Brian Fox, datado de 7 de junho de 1989: "This is a beta release of the Bourne Again SHell." [5] Versão: "This text is a brief description of the features that are present in the Bash shell (version 5.3, 18 May 2025)." [2] A fórmula do Homebrew usada aqui lista a versão estável 5.3.20 [10]. Licença: "License: GPL-3.0-or-later" [10] Padrão: "It is intended to be a conformant implementation of the IEEE POSIX Shell and Tools portion of the IEEE POSIX specification (IEEE Standard 1003.1)." [2] |
| 2 | Nível de abstração | "The programming language features allow these utilities to be combined." [2] O estado vive em variáveis nomeadas: "A variable is assigned to using a statement of the form name=[value]" [2] Existem laços e saltos: "continue resumes the next iteration of an enclosing for, while, until, or select loop." [2] Unidades inteiras são combinadas: "The output of each command in the pipeline is connected via a pipe to the input of the next command." [2] "If the subscript is '@' or '*', the word expands to all members of the array name, unless otherwise noted in the description of a builtin or word expansion." [2] As páginas lidas não dizem se expressões e instruções são separadas e não declaram leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "A Unix shell is both a command interpreter and a programming language." [2] Interpretada: "When executing non-interactively, shells execute commands read from a file or a string." [2] "The shell is a command language interpreter." [7] Tipagem: nenhuma frase sobre verificação de tipos, força ou inferência foi encontrada. O capítulo do mantenedor diz: "Variable values are strings." [3] "Variables can be minimally typed: in addition to simple string-valued variables, there are integers and arrays." [3] Uma conversão acontece por atributo: "If the variable has its integer attribute set, then value is evaluated as an arithmetic expression even if the $((…)) expansion is not used" [2] |
| 5 | Onde é usada e por quê | "Bash is the shell, or command language interpreter, for the GNU operating system." [2] "While the GNU operating system provides other shells, including a version of csh, Bash is the default shell." [2] "Like other GNU software, Bash is quite portable." [2] Números de adoção: não declarados pelas fontes oficiais. |
| 7 | Ecossistema | Gerenciador de pacotes: não declarado pelas fontes oficiais. Os comandos embutidos funcionam como biblioteca padrão: "Shells also provide a small set of built-in commands (builtins) implementing functionality impossible or inconvenient to obtain via separate utilities." [2] Comunidade: "Bash is currently maintained by Chet Ramey." [8] |
| 8 | Valor didático | Nossa leitura: o estudante vê que as variáveis se enxergam pela cadeia de chamadas e não pelo texto do programa [2], que os dados são strings e arrays planos [3], e que o shell é um motor de expansão de texto antes de ser uma linguagem [2], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | Implementação [cli](cli/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como uma contagem de lugares editados. Relacionado: "Shell functions share most of the execution context with the shell that calls them, but shell scripts, since they are interpreted by a new shell invocation, share only what is passed between processes in the environment." [3] |
| E2 Extensão | "Users can create files containing commands, and these become commands themselves." [2] Se um caso ausente é encontrado antes de rodar: não declarado pelas fontes oficiais. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais: nenhum verificador de tipos é declarado. |
| E4 Ocultação de informação | "Variables local to the function are declared with the local builtin (local variables)." [2] "Ordinarily, variables and their values are shared between a function and its caller." [2] "The shell uses dynamic scoping to control a variable's visibility within functions." [2] "Functions may be exported so that child shell processes (those created when executing a separate shell invocation) automatically have them defined with the -f option to the export builtin" [2] Manter uma representação fora de uma interface: não declarado. |
| E5 Notação | "The operators and their precedence, associativity, and values are the same as in the C language." [2] "Bash provides one-dimensional indexed and associative array variables." [2] Operadores definidos pelo usuário: não declarados pelas fontes oficiais. |
| E6 Concorrência | Processos independentes ligados por pipes: "asynchronous commands continue to execute in parallel with the shell while it reads and executes additional commands." [2] "A coprocess is executed asynchronously in a subshell, as if the command had been terminated with the '&' control operator, with a two-way pipe established between the executing shell and the coprocess." [2] O estado é copiado, não compartilhado: "Changes made to the subshell environment cannot affect the shell's execution environment." [2] "Parallel can replace xargs or feed commands from its input sources to several different instances of Bash." [2] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: não declarado. Genéricos: não declarado. Tipos de valor: não declarado. Palavras do usuário que funcionam como primitivas: sim: "These new commands have the same status as system commands in directories such as /bin, allowing users or groups to establish custom environments to automate their common tasks." [2] |
| E7b Crescimento: regras de significado | Aliases: "Aliases allow a string to be substituted for a word that is in a position in the input where it can be the first word of a simple command." [2] O comando embutido `eval`: "The arguments are concatenated together into a single command, separated by spaces. Bash then reads and executes this command and returns its exit status as the exit status of eval." [2] "At its base, a shell is simply a macro processor that executes commands." [2] |
| E8 Preço e válvulas de escape | "Evaluation is done in the largest fixed-width integers available, with no check for overflow, though division by 0 is trapped and flagged as an error." [2] "Complicated extended pattern matching against long strings is slow, especially when the patterns contain alternations and the strings contain multiple matches." [2] "The command substitution $(cat file) can be replaced by the equivalent but faster $(< file)." [2] Saída de emergência: "Shells also provide a small set of built-in commands (builtins) implementing functionality impossible or inconvenient to obtain via separate utilities." [2] Uma afirmação geral de desempenho: não declarada pelas fontes oficiais. |

**Escala de evidência:** cada célula vem do Bash Reference Manual edição 5.3,
do capítulo do mantenedor, da página inicial do projeto e do capítulo POSIX,
lidos de novo em 2026-12-03 (a lista de Fontes dá as datas do primeiro
acesso); não há laboratório. Dezenove das 25 células de conceitos
são "não declarado pelas fontes oficiais", principalmente porque o manual é
uma introdução curta e não uma definição completa da linguagem.

**Percepções**

1. "The shell uses dynamic scoping to control a variable's visibility within functions." [2]
   Nossa leitura: o que uma função enxerga depende de quem a chamou, não de
   onde ela está escrita.
2. "At its base, a shell is simply a macro processor that executes commands." [2]
   Nossa leitura: o manual descreve o shell primeiro como expansão de texto e
   só depois como linguagem.
3. "Variable values are strings." [3] "Array elements may not be other arrays." [3]
   Nossa leitura: os dados são planos; estruturas aninhadas não fazem parte da
   linguagem.

**Use quando / evite quando:** use para automatizar tarefas combinando
programas: "The programming language features allow these utilities to be
combined." [2] O manual não declara nenhum não-objetivo; o limite mais próximo
é: "Array elements may not be other arrays." [3]

## Fontes

<!-- vale off -->

1. The UNIX Shell. S. R. Bourne, Bell System Technical Journal 57(6), July-August 1978. Internet Archive. <https://archive.org/details/bstj57-6-1971> (acessado em 2026-11-12)
2. Bash Reference Manual: 1.1 What is Bash?, 3.1 Shell Syntax, 3.8 Shell Scripts. GNU Project. <https://www.gnu.org/software/bash/manual/bash.html> (acessado em 2026-11-12; cópia arquivada: <https://web.archive.org/web/20261117122406/https://www.gnu.org/software/bash/manual/bash.html>, acessada em 2026-11-22)
3. The Bourne-Again Shell. Chet Ramey, in The Architecture of Open Source Applications, Volume 1. <https://aosabook.org/en/v1/bash.html> (acessado em 2026-11-12)
4. Bash FAQ, A1. Chet Ramey, Case Western Reserve University. <https://tiswww.case.edu/php/chet/bash/FAQ> (acessado em 2026-11-12)
5. Bash is in beta release! Brian Fox, forwarded by Leonard H. Tower Jr., `gnu.announce`, June 1989. Google Groups archive. <https://groups.google.com/group/gnu.announce/msg/a509f48ffb298c35?hl=en> (acessado em 2026-11-12)
6. POSIX FAQ, questions 8-10. The Open Group. <https://www.opengroup.org/austin/papers/posix_faq.html> (acessado em 2026-11-12)
7. The Open Group Base Specifications Issue 8, IEEE Std 1003.1-2024, Shell Command Language. The IEEE and The Open Group. <https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html> (acessado em 2026-11-12)
8. Bash home page. GNU Project. <https://www.gnu.org/software/bash/> (acessado em 2026-11-12; cópia arquivada: <https://web.archive.org/web/20261104064618/http://www.gnu.org/software/bash/>, acessada em 2026-11-22)
9. Bash-5.3-release available. Chet Ramey, `bug-bash` mailing list, 2025-07-05. <https://lists.gnu.org/archive/html/bug-bash/2025-07/msg00005.html> (acessado em 2026-11-12)
10. Homebrew formula `bash` (version 5.3.20, license GPL-3.0-or-later). Homebrew. <https://formulae.brew.sh/formula/bash> (acessado em 2026-11-12)
11. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
12. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-12)
13. Change the default shell in Terminal on Mac / Use zsh as the default shell on your Mac. Apple Support. <https://support.apple.com/en-us/102360> (acessado em 2026-11-12)

<!-- vale on -->
