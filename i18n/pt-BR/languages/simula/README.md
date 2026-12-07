---
source: languages/simula/README.md
source_sha: 5f435620d3ae5429014d8c756a24dfa54ef83db7
---
# Simula

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** orientado a objetos [1][2][3] (começou como uma linguagem de
simulação, baseada em ALGOL, e deu ao paradigma orientado a objetos suas classes,
subclasses e procedimentos virtuais).

Ver também: [paradigmas](../../docs/paradigms.md#object-oriented)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
outras linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | GNU Cim 5.1 (Simula 67 compilada para C) | ✅ |

## Histórico

Ole-Johan Dahl e Kristen Nygaard projetaram o Simula no Centro Norueguês de
Computação (Norsk Regnesentral), em Oslo. Seu primeiro objetivo eram programas de
simulação, e eles criaram o nome Simula a partir de simulação [2]. Nygaard começou
a trabalhar na linguagem por volta de 1960/61. Dahl uniu-se a ele em janeiro de
1962, o mês do primeiro relato escrito do esforço [2].

A primeira descrição publicada é o artigo de 1966 "Simula: an ALGOL-based
simulation language", na *Communications of the ACM* [1]. Em maio de 1967, o
artigo "Class and subclass declarations" foi apresentado na conferência do IFIP
TC 2 sobre linguagens de simulação em Lysebu, Oslo; ele introduziu os conceitos
de classe, subclasse e quantidade virtual do Simula 67 [2].

Em 10 de fevereiro de 1968, o Simula Standards Group aceitou o relatório
*Simula 67 Common Base Language* [2][3]. Esse relatório é a definição que todo
compilador de Simula 67 deve implementar, e a implementação deste repositório o
segue [3][5].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| c. 1960/61 | Kristen Nygaard começa a trabalhar em uma linguagem de simulação no Centro Norueguês de Computação | [2] |
| 1962 | Primeiro relato escrito do esforço e Ole-Johan Dahl se une ao trabalho (janeiro); primeira especificação da linguagem (maio) | [2] |
| 1966 | "Simula: an ALGOL-based simulation language" publicado na *Communications of the ACM* 9(9) | [1] |
| 1967 | "Class and subclass declarations" apresentado na conferência do IFIP TC 2, Lysebu, Oslo (maio) | [2] |
| 1968 | O Simula Standards Group aceita o relatório *Simula 67 Common Base Language* (10 de fevereiro); o relatório é datado de 1968 | [2][3] |
| 2001 | Dahl e Nygaard dividem o Prêmio Turing da ACM (A. M. Turing Award) | [4] |

## Uso no mercado hoje

Nenhuma pesquisa de uso atual lista o Simula, por isso esta página não apresenta
nenhum número de uso. Dois compiladores que executam Simula 67 hoje são o GNU Cim,
usado neste repositório [5], e o Portable Simula Revisited [6].

## Importância antes e agora

O Simula 67 é a linguagem em que classes, subclasses, herança e procedimentos
virtuais apareceram juntos pela primeira vez. A citação da ACM para o prêmio de
2001 atribui a Dahl e Nygaard ideias fundamentais para a programação orientada a
objetos por meio do Simula I e do Simula 67 [4] (parafraseado aqui). O relatório
NR 743 define "quantidades virtuais" e declarações de classe [3]. As linguagens
modernas herdaram essas ideias, de modo que o programa cli aqui é também uma
breve olhada na forma que elas tiveram primeiro.

## Comparação entre as categorias

Somente a categoria `cli` está implementada. A Common Base do Simula 67 define
procedimentos de saída como `outtext` e `outimage` (relatório NR 743), mas
nenhum procedimento de janela ou de rede: uma busca textual no relatório não
encontra nenhum.

## Por que não há versão desktop

O relatório da Common Base não define procedimentos de janela nem de gráficos
(busca textual no NR 743), de modo que um programa desktop em Simula 67 puro
precisaria de uma biblioteca específica da plataforma. Este repositório não
adiciona uma.

## Por que não há versão web

O relatório da Common Base não define procedimentos de rede nem de socket (busca
textual no NR 743). Um servidor web também precisaria de uma biblioteca externa,
que este repositório não adiciona.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos da linguagem vêm do Simula Standard do Simula
Standards Group [7] e do relatório dos autores da linguagem [3]; os fatos do
compilador vêm da página do projeto GNU Cim [5], da distribuição de código-fonte
do GNU Cim com seu manual [8], da página Portable Simula Revisited [6] e da
listagem de versões do GNU [9]. A página do GNU Cim foi lida na cópia arquivada
citada nas fontes. O manual da distribuição do Cim 5.1 é a edição 1.52, mais
antiga que o compilador. "Não declarado" significa "não encontrado nas páginas
lidas". A [página de comparação](../../docs/expressiveness.md) põe esta
linguagem ao lado das outras.

**Bom para:** construir programas para áreas de problema especializadas, com a simulação como pacote de aplicação padrão, nas palavras do Standard: "The main characteristic of SIMULA is that it is easily modelled towards specialized problem areas, and hence can be used as a basis for Special Application Languages." [7] Guia: [Matemática e física](../../docs/which-language.md#math-and-physics).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "SIMULA 67 is a general purpose programming language developed by the authors at the Norwegian Computing Center." [3] Os autores nomeados no relatório são Ole-Johan Dahl, Bjorn Myhrhaug e Kristen Nygaard [3]. Padrão: "As defined by the Simula Standards Group, 25th August 1986." [7] Compilador usado aqui: a listagem de versões mostra "cim-5.1.tar.gz" datado de 2014-05-18 como o mais recente [9]. Licença: "GNU Cim is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; version 2." [8] |
| 2 | Nível de abstração | "SIMULA is a general purpose programming language." [7] O estado vive em variáveis e existem saltos: "Type declarations serve to declare certain identifiers to represent simple variables of a given type" [7] "The sequence of operations may for instance be broken by goto-statements, which define their successor explicitly" [7] Instruções e expressões são capítulos separados: "The units of operation within the language are called statements." [7] Operadores sobre coleções inteiras: não declarados pelas fontes oficiais; os utilitários de array encontrados são os procedimentos de limites [7]. O Standard não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "It inherits the algorithmic properties of ALGOL 60 and introduces methods for structuring data." [7] Compilada: "the compiler produces C code, that is passed to a C compiler for further processing towards machine code." [5] Verificada antes de rodar: "separate compilation with full type checking" [5]. Verificada também durante a execução: "Thus a qualification check must be performed during execution." [7] As páginas lidas não dizem "strong" nem "weak" e não descrevem inferência de tipos. |
| 5 | Onde é usada e por quê | "The system class "simulation" may be considered an "application package" oriented towards simulation problems." [7] Números de adoção: não declarados pelas fontes oficiais. |
| 7 | Ecossistema | Gerenciador de pacotes: não declarado pelas fontes oficiais. Ambiente padrão: as classes de sistema do Standard, incluindo Simset e Simulation [7]. "To contact the maintainers of Cim, either to report a bug or to contribute fixes or improvements, send mail to <bug-cim@gnu.org>." [5] Outro sistema: "This Simula System is written in pure Java without use of any external API and compiles directly to Java Class Files without use of any intermediate files." [6] |
| 8 | Valor didático | Nossa leitura: o estudante vê que a classe é a unidade tanto de dados quanto de reutilização, com subclasses feitas por um prefixo [7], que a ocultação é uma parte de proteção na classe [7], e que a concorrência são corrotinas em um sistema quase paralelo [7], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | Implementação [cli](cli/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como uma contagem de lugares editados. Pesquisados os capítulos do Standard sobre classes e módulos de programa [7] e as páginas do Cim [5]. |
| E2 Extensão | Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes da execução. Relacionado: o compilador oferece "separate compilation with full type checking" [5]. |
| E3 Modelagem de domínio | Os meios do Standard são classes, subclasses e quantidades virtuais: "Virtual quantities serve a double purpose:" "to give access at one prefix level of an object to attributes declared at inner prefix levels, and to permit attribute redeclarations at one prefix level valid at outer prefix levels." [7] |
| E4 Ocultação de informação | "Program modules constitute compilable programs, procedure declarations, and class declarations." [7] "A class attribute, X, which is specified protected in class C is only visible:" "within the body of C or its subclasses" e "within blocks prefixed by C or any subclass of C." [7] "A visible class attribute, X, specified hidden in class C is not visible within subclasses of C or blocks prefixed by C or any subclass of C." [7] |
| E5 Notação | Não declarado como objetivo de notação. "The main characteristic of SIMULA is that it is easily modelled towards specialized problem areas, and hence can be used as a basis for Special Application Languages." [7] Operadores do usuário e operadores sobre arrays inteiros: não declarados pelas fontes oficiais. |
| E6 Concorrência | O modelo são corrotinas quase paralelas: "A quasi-parallel system consists of "components"." [7] O sequenciamento é por "the detach, call and resume statements" [7]. "The prefixed block instance acts as the head of a quasi-parallel system which may represent a "discrete event" simulation model." [7] Se estado nomeado junto com concorrência é arriscado: não declarado como aviso. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: não declarados pelas fontes oficiais. Genéricos: não declarados. Tipos de valor: não declarados; objetos são alcançados por referências: "Associated with a class object there is a unique "object reference" which identifies the object" [7]. Palavras do usuário que se parecem com as embutidas: classes do usuário podem ser usadas como prefixos do mesmo modo que as classes de sistema [7]; uma declaração geral não é declarada. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macro ou de extensão de sintaxe é declarado. As implementações podem acrescentar recursos apenas sob regras: "Each implementation has a switch which must be set to make the compiler accept programs with extensions." [7] |
| E8 Preço e válvulas de escape | Um custo de execução declarado: uma verificação de qualificação é feita durante a execução [7]. Saída de emergência: "C is the only language supported for non-Simula external procedures." [8] Um limite do compilador: "GNU Cim is a compiler for the programming language Simula (except unspecified parameters to formal or virtual procedures" [5]. Sobre velocidade, o manual declara apenas uma opção: "Omit line number information in the compiled program. This will make the program smaller and faster." [8] |

**Escala de evidência:** cada célula vem do Simula Standard, do relatório dos
autores, das páginas do GNU Cim e da distribuição de código-fonte do Cim
listados acima, lidos em 2026-12-02. Dezoito das 25 células de conceitos são
"não declarado pelas fontes oficiais".

**Percepções**

1. "A class declaration with the prefix "C" and the class identifier "D" defines a subclass D of the class C." [7]
   Nossa leitura: a classe é ao mesmo tempo o registro de dados e a unidade de reutilização.
2. "At any time exactly one of the components of a system is said to be "operative"." [7]
   Nossa leitura: Simula alterna entre atividades apenas em instruções
   explícitas detach, call ou resume, então seu paralelismo é quase paralelo.
3. "The protection specification makes it possible to restrict the visibility of class attribute identifiers." [7]
   Nossa leitura: a ocultação é declarada na classe e se aplica às suas subclasses.

**Use quando / evite quando:** use para áreas de problema especializadas e
simulação: "The main characteristic of SIMULA is that it is easily modelled
towards specialized problem areas, and hence can be used as a basis for Special
Application Languages." [7] O projeto não declara nenhum não-objetivo; o limite
mais próximo do compilador usado aqui é: "GNU Cim is a compiler for the programming
language Simula (except unspecified parameters to formal or virtual
procedures" [5].

## Fontes

1. Dahl, Ole-Johan and Nygaard, K. "Simula: an ALGOL-based simulation language". *Communications of the ACM* 9(9), 1966, pp. 671–678. <https://doi.org/10.1145/365813.365819> (acessado em 2026-11-10; a página da editora recusa requisições automatizadas, registro de metadados: <https://api.crossref.org/works/10.1145/365813.365819>, acessado em 2026-11-20)
2. Krogdahl, S. "The Birth of Simula". University of Oslo, Department of Informatics. <https://www.mn.uio.no/english/services/it/simula/bibliography/history/sk-the-birth-of-simula.pdf> (acessado em 2026-11-10)
3. Dahl, Ole-Johan, Myhrhaug, B. and Nygaard, K. *Simula 67 Common Base Language*. Norwegian Computing Center, report NR 743, 1968 (revised 1970, 1982, 1984). <https://www.softwarepreservation.org/projects/ALGOL/manual/NR_report_743_Dahl_Myhrhaug_Nygaard_Simula-67-Common-Base-Language.pdf> (acessado em 2026-11-10)
4. ACM A. M. Turing Award, 2001: Kristen Nygaard (the award is shared with Ole-Johan Dahl). ACM. <https://awards.acm.org/award_winners/nygaard_5916220> (acessado em 2026-11-10; cópia arquivada: <https://web.archive.org/web/20251014165846/https://awards.acm.org/award_winners/nygaard_5916220>, acessada em 2026-11-20)
5. GNU Cim. GNU Project. <https://www.gnu.org/software/cim/cim.html> (acessado em 2026-11-10; cópia arquivada: <https://web.archive.org/web/20261005162711/http://www.gnu.org/software/cim/cim.html>, acessada em 2026-11-22)
6. Portable Simula Revisited. <https://portablesimula.github.io/github.io/> (acessado em 2026-11-20)
7. Simula Standard. Simula Standards Group, 25 August 1986. HTML version, Portable Simula Revisited. <https://portablesimula.github.io/github.io/doc/SimulaStandard86/index.html> (acessado em 2026-12-02)
8. GNU Cim 5.1 source distribution (README and Info manual). GNU Project. <https://ftp.gnu.org/gnu/cim/cim-5.1.tar.gz> (acessado em 2026-12-02)
9. Index of the GNU Cim download folder. GNU Project. <https://ftp.gnu.org/gnu/cim/> (acessado em 2026-12-02)
