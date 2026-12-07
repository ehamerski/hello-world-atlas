---
source: languages/qcl/README.md
source_sha: 2b73cdb605af14ccc68679b5a163bb1c8c2de34e
---
# QCL (Quantum Computation Language)

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo (uma linguagem de controle clássica com procedimentos),
com operações quânticas acrescentadas a ela [1].

Ver também: [paradigmas](../../docs/paradigms.md#imperative)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
outras linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Interpretador e simulador QCL 0.6.7, compilado a partir do código-fonte (GNU readline) | ✅ |

## Histórico

O QCL é uma linguagem de programação quântica e um simulador criados por Bernhard
Oemer. Sua página o descreve como uma linguagem de programação de alto nível,
independente de arquitetura, para computadores quânticos, com uma sintaxe derivada
de linguagens procedurais clássicas como C ou Pascal [4]. Sua dissertação de
mestrado em física teórica, "A Procedural Formalism for Quantum Computing",
descreve a linguagem; a folha de rosto é datada de 23 de julho de 1998 [4][5]. Uma
segunda dissertação de mestrado, em ciência da computação, "Quantum Programming in
QCL", é datada de 20 de janeiro de 2000 [6]. A página do autor lista o `qcl-0.3`
como a primeira versão pública e não informa sua data [4]. A versão 0.5.0
acrescentou operadores condicionais, condições quânticas e a instrução if quântica
(marcada como experimental) [4], que o artigo do QS2002 "Classical Concepts in
Quantum Programming" descreve; sua versão impressa saiu no International Journal of
Theoretical Physics 44/7, pp. 943-955, em 2005 [4]. A tese de doutorado do autor,
"Structured Quantum Programming", tem uma primeira versão datada de 26 de maio de
2003 e uma última revisão datada de 2 de setembro de 2009 em sua folha de rosto [7];
a página do autor informa a última revisão como de 9 de janeiro de 2009 [4]. O
arquivo que esta pasta compila se chama 0.6.7; seu README ainda diz versão 0.6.4, e
o interpretador imprime 0.6.4 [1].

O arquivo inclui uma biblioteca de programas de exemplo (por exemplo `deutsch.qcl`,
`grover.qcl` e `dft.qcl`) que mostram algoritmos quânticos em QCL [1]. O QCL executa
em um computador clássico e simula o comportamento quântico [1].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1998 | Dissertação de mestrado "A Procedural Formalism for Quantum Computing" (folha de rosto datada de 23 de julho de 1998) | [5] |
| 2000 | Dissertação de mestrado "Quantum Programming in QCL" (folha de rosto datada de 20 de janeiro de 2000) | [6] |
| 2003 | Primeira versão da tese de doutorado "Structured Quantum Programming" (26 de maio de 2003) | [7] |
| 2005 | Artigo "Classical Concepts in Quantum Programming" no International Journal of Theoretical Physics 44/7, pp. 943-955; trata de operadores condicionais, condições quânticas e instruções if quânticas, que o QCL 0.5.0 lista como novidades | [4] |
| 2009 | Última revisão da tese de doutorado (2 de setembro de 2009 na folha de rosto; 9 de janeiro de 2009 na página do autor) | [4][7] |
| 2022 | QCL 0.6.7 lançado (2022-12-22); a versão que a página do autor lista como atual em 2026-11-20 | [4] |

## Uso no mercado hoje

Nenhuma pesquisa de uso atual lista o QCL, por isso esta página não apresenta
nenhum número de uso. Entre as ferramentas de hoje, o Qiskit (IBM, código aberto
sob Apache-2.0) e o Q# (Microsoft) estão entre os sistemas de programação quântica
em uso [2][3].

## Importância antes e agora

O QCL escreve algoritmos quânticos com os procedimentos clássicos de uma linguagem
no estilo de C, e seu arquivo os mostra como exemplos executáveis [1]. As
ferramentas de programação quântica de hoje incluem o Qiskit e o Q# [2][3].

## Comparação entre as categorias

Somente a categoria `cli` está implementada. O QCL é um interpretador: o
`hello.qcl` é lido e executado pelo programa `qcl`, que imprime a linha. Ver
[cli/README.md](cli/README.md).

## Por que não há versão desktop

Nenhuma versão desktop está implementada. O QCL é um interpretador de texto, e
este repositório não adiciona uma interface gráfica para ele.

## Por que não há versão web

Nenhuma versão web está implementada. O QCL é um interpretador de texto, e este
repositório não adiciona um servidor web para ele.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Não há padrão para QCL. A referência da linguagem é a
dissertação de mestrado do autor [5], e a referência rápida da tese de
doutorado dele [7] acrescenta os tipos de dados, os operadores e as condições
quânticas. A página do autor dá a versão e a licença [4]. As páginas lidas
tratam da linguagem como esses textos a descrevem; o interpretador em si não foi
lido para esta seção. "Não declarado" significa "não encontrado nas páginas
lidas". Páginas lidas em 2026-12-04. Sem laboratório: respondido apenas com
texto oficial. A
[página de comparação](../../docs/expressiveness.md) põe esta linguagem ao lado
das outras.

**Bom para:** algoritmos quânticos com controle clássico, nas palavras do autor: "This allows for the complete implementation and simulation of quantum algorithms (including classical components) in one consistent formalism." [5] Guia: [Matemática e física](../../docs/which-language.md#math-and-physics).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Autor: Bernhard Ömer; a página de rosto da dissertação de mestrado é datada de "23th July 1998" [5]. Ano da primeira versão: não declarado pelas fontes oficiais. Versão: "The current version of QCL is 0.6.7 (Dec 22 2022):" [4]; o cabeçalho da mesma página diz 0.6.5. Licença: "The QCL interpreter is Open Source software under the terms of the GNU General Public Licence (GPL), version 2." [4] Padrão: não declarado pelas fontes oficiais. |
| 2 | Nível de abstração | "QCL is a high level language for quantum programming." [5] O resumo acrescenta: "with a syntax derived from classical procedural languages like C or Pascal." [5] Estado: procedimentos podem fazer "arbitrary changes to both the program and the machine state" [5], e a tese de doutorado associa "variables" a "quantum registers" e "variable assignments" a "elementary gates" [7]. Unidades inteiras: "Tensors of equal order and dimension can be added, subtracted and assigned to." [7] Instruções e expressões têm regras gramaticais separadas [5]; a tese não diz isso em palavras. Leis algébricas: não declaradas pelas fontes oficiais (uma regra de efeito colateral para operadores está em E8). |
| 3 | Paradigmas, execução, tipagem | A tese de doutorado chama uma linguagem quântica de "imperative" quando ela "provides quantum registers (quantum variables), elementary gates and single qubit measurements" e de "procedural" quando "additionally supports unitary subroutines" [7]. Execução: "The interpreter qcl additionally integrates a numeric simulator and a shell environment for interactive use." [5] Verificação: os tipos de registrador dão "compile time information on access modes (qureg, quconst, quvoid, quscratch)" [5], e a tese lista "Typecheck Errors" [5]; se a linguagem como um todo é estática ou dinâmica não é declarado pelas fontes oficiais. Força: para funções definidas pelo usuário, "Other than most internal functions, no implicit typecasting is performed, so the function arguments have to exactly match the specified parameter type." [5] Inferência: não declarada pelas fontes oficiais. |
| 5 | Onde é usada e por quê | "This allows for the complete implementation and simulation of quantum algorithms (including classical components) in one consistent formalism." [5] A tese dá exemplos "including the QCL implementation of Shor's factorisation algorithm" [5]. Números de adoção: não declarados pelas fontes oficiais. |
| 7 | Ecossistema | Gerenciador de pacotes: não declarado pelas fontes oficiais. Biblioteca padrão: a tese lista os arquivos de include `default.qcl`, `functions.qcl`, `qufunct.qcl`, `modarith.qcl`, `dft.qcl` e `shor.qcl` [5], e "the external declarations can be included into the default include file default.qcl" [5]. Comunidade e governança: não declaradas pelas fontes oficiais. |
| 8 | Valor didático | Nossa leitura: o estudante vê quatro tipos de rotina com efeitos colaterais declarados [5], que o mesmo código de operador pode ser executado para a frente ou invertido [5], e que o programador, não a linguagem, deve esvaziar registradores quânticos temporários [5], nada disso um Hello World de uma linha mostra. |
| 9 | Hello World | Implementação [cli](cli/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais. |
| E2 Extensão | Não declarado pelas fontes oficiais. |
| E3 Modelagem de domínio | Os tipos de registrador declaram regras de acesso: "various quantum data types (qubit registers) for compile time information on access modes (qureg, quconst, quvoid, quscratch)" [5]. A referência rápida dá cada restrição: `quconst` é "invariant to all operators", `quvoid` é "empty when U is called" [7]. O que o verificador garante como um todo: não declarado pelas fontes oficiais. |
| E4 Ocultação de informação | Variáveis locais: "Lokal variables can be defined at the top of the function body." [5] Uma hierarquia de chamadas limita o que uma rotina pode fazer: "The 4 QCL routine types form a call hierarchy, which means that a routine may invoke only subroutines of the same or a lower level (see table 2.11)." [5] Módulos e uma representação mantida fora de uma interface: não declarados pelas fontes oficiais. |
| E5 Notação | A tese parte da notação: "the confusing variety of formalisms (Dirac notation, matrices, gates, operators, etc.), none of which has any similarity with classical programming languages" [5]. Registradores: "convenient functions to manipulate quantum registers (q[n] - qubit, q[n:m] - substring, q&p - combined register)" [5]. Inversão: "if called as !DFT(q) (adjungation, thus inversion for unitary operators), all operators within DFT are also inverted and applied in reverse order." [5] Operadores sobre coleções inteiras: tensores, ver o campo 2. |
| E6 Concorrência | Não declarado pelas fontes oficiais: nenhum modelo para programas nas páginas lidas. |
| E7a Crescimento: vocabulário | Símbolos de operador definidos pelo usuário: não declarados pelas fontes oficiais. Genéricos: não declarados pelas fontes oficiais. Tipos de valor: não declarados pelas fontes oficiais. Palavras do usuário como primitivas: "the actual sequence of operators (either built in or user defined) can be fully determined at runtime" [5]. Novos operadores elementares: "An elementary operator or qufunct can be incorporated by declaring it as extern." [5] |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macro ou de extensão de sintaxe é declarado nas páginas lidas. Operadores elementares vêm de código binário: "External operators have no body since they are not executed within QCL, but merely serve as a hook for a binary function which implements the desired operation directly by using the numeric QC-library [17] and is linked to the interpreter." [5] |
| E8 Preço e válvulas de escape | Raciocínio: "This requires the operators to be free from side-effects and forbids the use of global variables." [5] A parte do programador: "it is up to the programmer to properly uncompute them again. If the option --check is set, proper cleanup is verified by the simulator." [5] Um limite declarado: "Due to the lack of a unitary copy operation for quantum states, Bennet-style scratch space management is impossible for general operators since it is based on cloning the result register." [5] Desempenho: não declarado pelas fontes oficiais. Saída de emergência: operadores externos, ver E7b. |

**Escala de evidência:** cada célula vem da página do autor e de duas de suas
teses, lidas em 2026-12-04. Vinte e uma das 25 células de conceitos são "não
declarado pelas fontes oficiais". Das quatro preenchidas, três são recursos
nativos e uma é uma declaração de que funções definidas pelo usuário não fazem
conversão implícita.

**Percepções**

1. "The 4 QCL routine types form a call hierarchy, which means that a routine may invoke only subroutines of the same or a lower level (see table 2.11)." [5]
   Nossa leitura: a tabela nomeia o que cada tipo de rotina pode alterar no estado do programa e no estado da máquina, então o tipo de uma rotina declara seus efeitos colaterais.
2. "if called as !DFT(q) (adjungation, thus inversion for unitary operators), all operators within DFT are also inverted and applied in reverse order." [5]
   Nossa leitura: uma definição serve para as duas direções, e é por isso que os operadores precisam estar livres de efeitos colaterais.
3. "boolean expression of qubits (quantum conditions) in structured flow-control statements (quantum if-statement)" [7]
   Nossa leitura: as condições quânticas vêm da tese posterior, não da de 1998.

**Use quando / evite quando:** use para algoritmos quânticos que precisam de
controle clássico em volta: "This allows for the complete implementation and
simulation of quantum algorithms (including classical components) in one
consistent formalism." [5] As fontes não declaram nenhum não-objetivo; o limite
mais próximo é
"Due to the lack of a unitary copy operation for quantum states, Bennet-style
scratch space management is impossible for general operators since it is based
on cloning the result register." [5]

## Fontes
1. QCL source archive, `qcl-0.6.7.tgz` (README, `qcl.cc` copyright line, `lib/*.qcl` examples). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/tgz/qcl-0.6.7.tgz> (acessado em 2026-11-10)
2. Qiskit documentation (IBM) and the Qiskit repository (Apache-2.0). IBM and the Qiskit project. <https://quantum.cloud.ibm.com/docs/en/guides/tools-intro> and <https://github.com/Qiskit/qiskit> (acessado em 2026-11-10)
3. Q# overview (Introduction to the quantum programming language Q#). Microsoft Learn. <https://learn.microsoft.com/azure/quantum/qsharp-overview> (acessado em 2026-11-10)
4. QCL - A Programming Language for Quantum Computers (current version 0.6.7, Dec 22 2022). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/qcl.html> (acessado em 2026-11-20)
5. A Procedural Formalism for Quantum Computing (master thesis, PDF). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/doc/qcldoc.pdf> (acessado em 2026-11-20)
6. Quantum Programming in QCL (master thesis, PDF). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/doc/quprog.pdf> (acessado em 2026-11-20)
7. Structured Quantum Programming (PhD thesis, PDF). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/doc/structquprog.pdf> (acessado em 2026-11-20)
