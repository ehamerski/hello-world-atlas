---
source: languages/dbase/README.md
source_sha: 16b19e792d5f4543668015d407052046dc91ac07
---
# dBASE

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo, com comandos de banco de dados. O dBASE era ao mesmo
tempo um programa de banco de dados e uma linguagem de programação, com comandos
em inglês como `use`, `find`, `append` e `list` [1].

> **Solução de compromisso:** o dBASE III Plus é um **software proprietário para
> DOS** e **não é executado** neste repositório. O exemplo é código `.prg`
> compatível com o dBASE III, compilado e executado pelo **Harbour 3.2.0**, um
> compilador xBase de código aberto [4]. Estudantes que possuam uma licença do
> dBASE III Plus podem executar o original no **DOSBox** [6].

Ver também: [paradigmas](../../docs/paradigms.md#imperative)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
outras linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Harbour 3.2.0 (`.prg` compatível com o dBASE III) | 🔶 |

## Histórico

O dBASE foi inventado por Wayne Ratliff, programador do Jet Propulsion
Laboratories, em Pasadena, na Califórnia. Ele escreveu um programa de banco de
dados para o seu computador doméstico montado em kit, chamou-o de Vulcan e o
vendia por reembolso postal. George Tate o convenceu a abrir uma empresa para
vendê-lo, a Ashton-Tate, que rebatizou o programa como dBASE II, "even though it
was not the second version at all" [1] (tradução livre: "embora não fosse de
forma alguma a segunda versão"). A Ashton-Tate, fundada em agosto de 1980,
publicou o dBASE, e sua ficha técnica corporativa mais tarde cita Ratliff como
cientista-chefe [3]. A Ashton-Tate data a introdução do dBASE II em 1981 [2].

O dBASE III, escrito em C para computadores de 16 bits com MS-DOS, foi lançado
pela primeira vez em junho de 1984 [2][3]. Seu sucessor, o dBASE III Plus,
trouxe a interface de menus, o Assistant e menus suspensos [1][2]. Esta pasta
tem como alvo o dialeto dBASE III Plus. A Ashton-Tate lançou o dBASE IV 1.0 em
outubro de 1988; a Borland comprou a Ashton-Tate em 1991 e continuou o dBASE no
DOS e no Windows [1].

A linguagem teve muitos compiladores e clones: "dBXL, QuickSilver, Arago, Clipper
and Force allowed developers to compile dBASE-III Plus programs into DOS exe
files" [1] (tradução livre: "dBXL, QuickSilver, Arago, Clipper e Force permitiam
que os desenvolvedores compilassem programas dBASE-III Plus em arquivos exe do
DOS"). O Harbour é um compilador independente e de código aberto para a
linguagem xBase, que busca ser compatível com o Clipper [4]. Ele permite que
código no estilo dBASE seja executado hoje em sistemas nos quais o original não
funciona.

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1981 | dBASE II apresentado pela Ashton-Tate: o Vulcan de Wayne Ratliff com novo nome | [1][2] |
| 1984 | dBASE III lançado pela primeira vez (junho), sucessor do dBASE II | [2] |
| 1988 | dBASE IV 1.0 lançado pela Ashton-Tate (outubro) | [1] |
| 1991 | A Borland compra a Ashton-Tate (outono) | [1] |
| 1993 | dBASE IV 2.0 lançado pela Borland (março), com um compilador | [1] |
| 1994 | dBASE for Windows 5.0 lançado (agosto), construído sobre o Arago para Windows | [1] |

As fontes lidas para esta página não informam o ano de lançamento do dBASE III
Plus, por isso a tabela não tem uma linha para ele.

## Uso no mercado hoje

Não foi encontrado nenhum número publicado sobre o uso do dBASE ou do xBase, por
isso esta página não apresenta nenhum valor.

## Importância antes e agora

O dBASE combinava um banco de dados com uma linguagem de comandos embutida, e
Martel chama a sua popularidade de o início de "a cottage industry of dBASE
compilers or clones" [1] (tradução livre: "uma indústria caseira de compiladores
ou clones do dBASE"). Os compiladores xBase mantêm seus comandos: na referência
do Clipper publicada com o Harbour, `?` e `??` exibem valores no console, e os
programas são escritos em arquivos `.prg` [5]. O Harbour mantém essa família
disponível como software livre [4].

## Comparação entre as categorias

Somente a categoria `cli` está implementada: o programa imprime uma linha. Ver
[cli/README.md](cli/README.md).

## Por que não há versão desktop

Nenhuma versão desktop está implementada. O dBASE III Plus usava uma tela de
texto no DOS, e este repositório não adiciona um framework de interface gráfica
para código no estilo dBASE.

## Por que não há versão web

Nenhuma versão web está implementada. O dBASE III Plus é anterior à web, e este
repositório não adiciona um framework web para ele.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Não existe padrão para o dBASE, e nenhuma referência da
linguagem dBASE pôde ser lida: os únicos textos do fabricante sobre o dBASE III
Plus são dois documentos de imprensa da Ashton-Tate [2] [3], e os manuais que o
`dbase.com` lista são de produtos posteriores e não puderam ser obtidos [10]. A
história vem do The dBASE Developers Bulletin [1]. Quando uma célula usa a
referência do Clipper 5.3 [5], ela diz isso: essa referência descreve uma
linguagem compatível com o dBASE e executa o código do repositório, mas não é um
manual do dBASE. Os fatos do compilador vêm do Harbour: sua página inicial [4],
página de versão [7], guia de referência [8] e licença [9]. "Não declarado"
significa "não encontrado nas páginas lidas"; para o dBASE isso é comum por
causa da referência ausente. Sem laboratório: respondido apenas com texto
oficial. A [página de comparação](../../docs/expressiveness.md) coloca esta
linguagem ao lado das outras.

**Bom para:** aplicações que combinam um banco de dados com uma linguagem de comandos, nas palavras do fabricante: "dBASE III includes an English-like, high-level procedural programming language that significantly increases productivity by reducing applications development time." [3] Guia: [Sistemas legados e comerciais](../../docs/which-language.md#legacy-and-business-systems).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "It was invented by Wayne Ratliff, a young programmer at the Jet Propulsion Laboratories in Pasadena, California." [1] "dBASE II, the first full-function relational database management program for 8-bit microcomputers, was introduced in 1981." [2] O dialeto usado aqui veio depois: "It is the successor to dBASE III which was first shipped in June 1984." [2] Versão: não declarado pelas fontes oficiais para o dBASE III Plus; a toolchain é o Harbour: "Harbour 3.2.0 is the first official stable release since 3.0.0 (2011)." [7] Licença da linguagem: não declarado pelas fontes oficiais; a história diz "A-T also wanted the tribunals to declare the dBASE language proprietary." [1] Licença do Harbour: "This program is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; either version 2 of the License, or (at your option) any later version." [9] Padrão: não declarado pelas fontes oficiais. |
| 2 | Nível de abstração | "dBASE III includes an English-like, high-level procedural programming language that significantly increases productivity by reducing applications development time." [3] As variáveis recebem valores na referência do Clipper 5.3, que executa o código do repositório: "STORE assigns a value to one or more variables of any storage class." [5] A unidade de trabalho é o banco de dados inteiro: "The View feature, fully accessible through both the Assistant and the dot prompt, creates a virtual connection between databases and permits access to the information in the databases." [2] Os comandos são nomeados na história: "This language was quite simple with its English-like commands (use, find, append, list, etc.)." [1] Se expressões e instruções são separadas e quaisquer leis algébricas: não declarado pelas fontes oficiais. |
| 3 | Paradigmas, execução, tipagem | "dBASE was not only a database program, it was also a programming language." [1] O texto do fabricante cita um modo interativo e um produto apenas de execução: "maintains the dBASE programming language, the dot prompt interface" [2] e "dBRUN III PLUS, available separately from Ashton-Tate, delivers a cost-effective "execute-only" applications publishing solution for developers." [2] Outras empresas o compilaram: "dBXL, QuickSilver, Arago, Clipper and Force allowed developers to compile dBASE-III Plus programs into DOS exe files." [1] O Harbour, usado aqui, gera código-fonte C por padrão: "-gc[<type>] output type: C source .c (default)" [8]. Se o próprio dBASE III Plus interpretava ou compilava seus programas, e sua verificação, força e inferência de tipos: não declarado pelas fontes oficiais. A única frase sobre tipagem trata de dados armazenados: "It also can handle both structured fields, such as numbers and data, and unstructured fields, such as notes and memos." [2] |
| 5 | Onde é usada e por quê | "dBASE was not only a database program, it was also a programming language." [1] "With its large number of commands, you could not only create pure database applications, but also accounting applications (something no spreadsheet software could do), or even scientific applications." [1] Estas são palavras do autor da história sobre a década de 1980. Números de adoção: não declarado pelas fontes oficiais. |
| 7 | Ecossistema | Gerenciador de pacotes: não declarado pelas fontes oficiais. Biblioteca padrão: não declarado para o dBASE III Plus; a KnowledgeBase do `dbase.com` lista "Documentation -- electronic versions of dBASE manuals, and other documentation." [10] para versões posteriores. Comunidade: a mesma página cita "the dBASE Users Function Library project (dUFLP)" [10]. Governança: não declarado pelas fontes oficiais. |
| 8 | Valor didático | Nossa leitura: o estudante vê que o registro em um arquivo, e não uma variável ou um objeto, é a estrutura de dados básica [3], que o tratamento de erros era um conjunto de rotinas executadas quando ocorre um erro [2], e que a mesma linguagem era usada em um dot prompt e em arquivos de programa [2], nada disso um Hello World de uma linha mostra. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais. |
| E2 Extensão | Não declarado pelas fontes oficiais. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais para o dBASE III Plus. Um produto posterior é descrito: "a robust set of stock classes" [1], sobre o Visual dBASE. |
| E4 Ocultação de informação | Procedimentos e módulos: não declarado pelas fontes oficiais. O acesso aos dados é controlado de outra forma: "The product has eight levels of password protection for a particular field, file, user, or group, to securely store sensitive data in common files." [2] O código-fonte pode ser protegido: "dBCODE, which encrypts and condenses application source code to prevent efforts to tamper with source code." [2] |
| E5 Notação | "This language was quite simple with its English-like commands (use, find, append, list, etc.)." [1] A comparação de palavras-chave segue uma regra que a referência do Clipper chama de convenção do dBASE: "Words are keywords and valid identifiers that are compared according to the dBASE convention (case-insensitive, first four letters mandatory, etc.)." [5] Operadores sobre coleções inteiras para arranjos: não declarado pelas fontes oficiais. |
| E6 Concorrência | O texto do fabricante trata de usuários, não de threads de programa: "To provide true multi-user access and avoid data corruption, record locking lets users read and write to the same file, but not the same record, at the same time." [2] "The dBASE III PLUS file locking capability allows the selective locking and unlocking of files, for the exclusive use of a file or to prevent modification of data by unauthorized parties." [2] Um modelo de concorrência para programas: não declarado pelas fontes oficiais. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: não declarado pelas fontes oficiais. Genéricos: não declarado pelas fontes oficiais. Tipos de valor: não declarado pelas fontes oficiais. Palavras do usuário como primitivas: não declarado pelas fontes oficiais. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macros ou de extensão da sintaxe é declarado para o dBASE III Plus nas páginas lidas. |
| E8 Preço e válvulas de escape | Válvula de escape: "routines written in assembly language for custom needs to be combined with dBASE III PLUS programs for flexible custom application development" [2]. Um limite de tamanho: "up to one billion records per file; 128 fields per record, and 4K bytes per record" [2]. A declaração de desempenho do fabricante: "dBASE III PLUS is designed to fully utilize 16-bit microcomputer architecture." [2] A referência do Clipper declara um compromisso entre modos: "In the interactive mode, you may instantly query the various databases without writing a program, however, CA-Clipper has been designed to compile and execute programs significantly faster than can be accomplished in the interactive mode." [5] |

**Escala de evidência:** todas as células vêm dos documentos de imprensa da
Ashton-Tate, da história do dBASE, da referência do Clipper 5.3 e das páginas do
Harbour listadas acima, lidas em 2026-12-03. Vinte e duas das 25 células de
conceito são "não declarado pelas fontes oficiais", porque nenhuma referência da
linguagem dBASE estava disponível. Das três preenchidas, uma vem da referência
do Clipper, não de um texto do dBASE.

**Percepções**

1. "A dBASE III database may contain up to 128 fields per record and one billion records per file." [3]
   Nossa leitura: o registro em um arquivo é a estrutura de dados básica da linguagem.
2. "In the interactive mode, you may instantly query the various databases without writing a program, however, CA-Clipper has been designed to compile and execute programs significantly faster than can be accomplished in the interactive mode." [5]
   Nossa leitura: o dBASE rodava em um dot prompt e a partir de arquivos de programa, e um compilador para ele trocou o primeiro por velocidade.
3. "a robust set of stock classes" [1]
   Nossa leitura: as classes vieram com produtos posteriores do dBASE, não com o dialeto que este repositório adota.

**Use quando / evite quando:** use para aplicações construídas em torno de um
banco de dados: "dBASE III includes an English-like, high-level procedural programming
language that significantly increases productivity by reducing applications
development time." [3] As fontes não declaram nenhum não-objetivo; o limite mais
próximo é um limite de tamanho do dBASE III PLUS: "up to one billion records per file; 128 fields
per record, and 4K bytes per record" [2].

## Fontes
1. Martel, J.-P. "A personal History of dBASE". The dBASE Developers Bulletin, `dbase.com`. <https://www.dbase.com/Knowledgebase/dbulletin/bu03hist.htm> (acessado em 2026-11-20)
2. Ashton-Tate. "dBASE III PLUS Product Background", press background, 1986-07-01. Computer History Museum, catalog number 102762813. <https://archive.computerhistory.org/resources/access/text/2017/01/102762813-05-01-acc.pdf> (acessado em 2026-11-20)
3. Ashton-Tate. "Corporate Fact Sheet". Computer History Museum, catalog number 102770527. <https://archive.computerhistory.org/resources/access/text/2017/02/102770527-05-01-acc.pdf> (acessado em 2026-11-20)
4. Harbour project home page (xBase compiler; compatibility with Clipper). Harbour project. <https://harbour.github.io/> (acessado em 2026-11-20)
5. Harbour Reference Guide: Clipper 5.3 (`?` and `??`; `.prg` program files). Harbour project. <https://harbour.github.io/doc/clc53.html> (acessado em 2026-11-20)
6. DOSBox, an x86 emulator with DOS. DOSBox project. <https://www.dosbox.com/> (cópia arquivada de 2026-11-16: <https://web.archive.org/web/20261116214648/https://www.dosbox.com/>) (acessado em 2026-11-20)
7. Release v3.2.0 (2026-07-07). Harbour project, GitHub. <https://github.com/harbour/core/releases/tag/v3.2.0> (acessado em 2026-12-03)
8. Harbour Reference Guide, Harbour core (compiler options). Harbour project. <https://harbour.github.io/doc/harbour.html> (acessado em 2026-12-03)
9. LICENSE.txt. Harbour project, GitHub. <https://github.com/harbour/core/blob/master/LICENSE.txt> (acessado em 2026-12-03)
10. The dBASE KnowledgeBase (home page and Documentation page). `dbase.com`. <https://www.dbase.com/Knowledgebase/> (acessado em 2026-12-03)
