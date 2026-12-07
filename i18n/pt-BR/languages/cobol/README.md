---
source: languages/cobol/README.md
source_sha: 6facf3220928fa0970754ea75b32c824162a75a7
---
# COBOL

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo (procedural). Um programa COBOL é uma sequência de
instruções organizadas em divisões, seções e parágrafos. O padrão de 2002
acrescentou a orientação a objetos [5], mas o Hello World deste repositório
usa o COBOL-85 procedural. O nome vem de "Common business-oriented
language" [3] (tradução livre: "linguagem comum orientada a negócios"): ela
foi projetada para "business data processing applications" [1] (tradução
livre: "aplicações de processamento de dados comerciais"), com instruções
que se leem como frases em inglês (`DISPLAY "Hello, World!".`).

Ver também: [paradigmas](../../docs/paradigms.md#imperative) (como este
paradigma se compara aos demais) e [comparações](../../docs/comparisons.md)
(esta linguagem lado a lado com as outras linguagens).

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | GnuCOBOL | ✅ |
| desktop | – | não implementado, ver [Por que não há versão desktop nem web](#por-que-não-há-versão-desktop-nem-web) | – |
| web | – | não implementado, mesma seção | – |

## Histórico
O COBOL foi criado por um comitê, não por uma empresa nem por um único
autor. O apêndice histórico do padrão ANSI COBOL diz: "On May 28 and 29, 1959,
a meeting was held in the Pentagon for the purpose of considering both the
desirability and the feasibility of establishing a common language for the
programming of electronic computers for business-type applications" [2]
(tradução livre: "Em 28 e 29 de maio de 1959, realizou-se uma reunião no
Pentágono com o objetivo de considerar a conveniência e a viabilidade de
estabelecer uma linguagem comum para a programação de computadores
eletrônicos em aplicações do tipo comercial"). Os participantes concordaram
"that it should be problem-oriented and machine-independent, and that it
should use simple English or pseudo-English and avoid symbolism as far as
possible" [1] (tradução livre: "que ela deveria ser orientada ao problema e
independente de máquina, e que deveria usar inglês simples ou pseudoinglês
e evitar o simbolismo tanto quanto possível"). "The Conference on DAta
SYstems Languages (CODASYL) developed out of this meeting" [1] (tradução
livre: "A Conference on DAta SYstems Languages (CODASYL) surgiu dessa
reunião").

A linguagem foi descrita em "a report published in April of 1960 by the
Government Printing Office" que "has since become known as COBOL-60" [2]
(tradução livre: "um relatório publicado em abril de 1960 pela Government
Printing Office", que "passou a ser conhecido como COBOL-60"). O padrão
lista as linguagens anteriores em que se baseou, a começar por "FLOW-MATIC
(trademark of Sperry Rand Corporation), Programming for the UNIVAC® I and
II" [2]. A IBM descreve o COBOL como "Partly derived from FLOW-MATIC, a
language created by computer science pioneer Dr. Grace Hopper" [3]
(tradução livre: "Derivada em parte do FLOW-MATIC, uma linguagem criada
pela pioneira da ciência da computação Dra. Grace Hopper").

O COBOL tornou-se então um padrão nacional. O primeiro foi aprovado "on
August 23, 1968, as a USA Standard" (X3.23-1968) [2] (tradução livre: "em
23 de agosto de 1968, como um padrão dos EUA"), revisado em 1974 [2] e em
1985, quando "This standard has been adopted as ISO International Standard
1989-1985" [1] (tradução livre: "Este padrão foi adotado como o Padrão
Internacional ISO 1989-1985"). O padrão ISO foi revisado desde então:
ISO/IEC 1989:2002 (com objetos e classes) [5], ISO/IEC 1989:2014 [6] e o
atual ISO/IEC 1989:2023 [7].

## Marcos
| Data | Marco | Fonte |
|---|---|---|
| 1959-05-28/29 | Reunião no Pentágono sobre uma linguagem comercial comum; criação do CODASYL | [1][2] |
| 1960-04 | Relatório COBOL-60 publicado pela US Government Printing Office | [2] |
| 1961 / 1963 | COBOL-61 e COBOL-61 Extended | [2] |
| 1968-08-23 | Primeiro padrão, USA Standard X3.23-1968 | [2] |
| 1974-05-10 | ANSI X3.23-1974 | [2] |
| 1985-09-10 | ANSI X3.23-1985 (COBOL-85), adotado como ISO 1989:1985; o padrão usado em [cli](cli/) | [1] |
| 2002-12-01 | ISO/IEC 1989:2002: objetos e classes | [5] |
| 2014 | ISO/IEC 1989:2014 (idêntico ao ANSI INCITS 1989-2014) | [6] |
| 2023-01 | ISO/IEC 1989:2023, a edição atual | [7] |
| 2023-07-28 | GnuCOBOL 3.2, o compilador usado aqui | [8] |

## Uso no mercado hoje
Cada número abaixo tem data e fonte. Eles mudam a cada ano.

- **Índice TIOBE, outubro de 2026:** o COBOL é o nº 16, com taxa de 0,89%.
  Era o nº 23 em outubro de 2025 [9].
- **Stack Overflow Developer Survey 2026:** 1,1% de todos os respondentes da
  pergunta sobre linguagens de programação usaram COBOL (150 de 14.099) [10].
- **Números da IBM** (afirmações de um fornecedor, não uma pesquisa
  independente): a IBM escreve que o COBOL "serves as the foundation for more
  than 40% of all online banking systems", "supports 80% of in-person credit
  card transactions, handles 95% of all ATM transactions, and powers systems
  that generate more than USD 3 billion of commerce each day" [3] (tradução
  livre: "serve de base para mais de 40% de todos os sistemas bancários
  online", "oferece suporte a 80% das transações presenciais com cartão de
  crédito, processa 95% de todas as transações em caixas eletrônicos e
  movimenta sistemas que geram mais de 3 bilhões de dólares americanos em
  comércio por dia").

Os dois tipos de números medem coisas diferentes. As pesquisas contam
desenvolvedores ou buscas na web, e poucos desenvolvedores escrevem COBOL.
Os números da IBM contam as transações comerciais executadas em sistemas
COBOL existentes.

## Importância antes e agora
- **Antes (décadas de 1960 a 1980):** o COBOL era uma linguagem única para
  programas comerciais em computadores de fabricantes diferentes
  ("machine-independent" [1], ou seja, independente de máquina), apoiada
  pelo governo dos EUA (a reunião de 1959 foi realizada no Pentágono [2]) e
  padronizada pela ANSI a partir de 1968 [2].
- **Agora:** segundo a IBM [3], o COBOL continua executando sistemas
  bancários centrais e de pagamentos, e ainda está sendo padronizado
  (ISO/IEC 1989:2023 [7]). As pesquisas com desenvolvedores mostram poucas
  pessoas escrevendo nessa linguagem [10].
- **No ensino:** o COBOL mostra a era dos cartões perfurados no próprio
  código-fonte: colunas fixas, um marcador de comentário na coluna 7 e
  palavras em inglês para tudo (compare com [C](../c/cli/hello.c), em que o
  programa é feito de símbolos e chaves). Seu compilador também mostra uma
  técnica comum: o GnuCOBOL traduz o COBOL para C e deixa o restante para um
  compilador C [4].

## Comparação entre as categorias
O COBOL tem aqui uma única categoria, cli; por isso, a comparação útil é
com as outras duas linguagens mais antigas deste repositório que compilam
para um executável nativo:

| | [COBOL cli](cli/) | [Fortran cli](../fortran/cli/) | [Ada cli](../ada/cli/) |
|---|---|---|---|
| Primeira versão | COBOL-60 (1960) | FORTRAN (1957) | Ada 83 (1983) |
| Projetada para | processamento de dados comerciais | computação científica | sistemas grandes e críticos para a segurança |
| Instrução que imprime | `DISPLAY "Hello, World!".` | `print '(a)', "Hello, World!"` | `Ada.Text_IO.Put_Line ("Hello, World!");` |
| Layout do código-fonte | colunas fixas (COBOL-85) | formato livre (Fortran 2008) | formato livre |
| Compilador | GnuCOBOL: COBOL → C → código de máquina | GFortran (GCC) | GNAT (GCC) via Alire |

## Por que não há versão desktop nem web
Este repositório não tem versão desktop nem web do COBOL. Uma categoria só
permanece se existir, para ela, uma toolchain mantida, convencional e
razoavelmente simples em todas as plataformas-alvo. O GnuCOBOL não tem:

- **Nenhuma GUI no produto.** O FAQ do GnuCOBOL responde "Does GnuCOBOL
  support a GUI?" (tradução livre: "O GnuCOBOL oferece suporte a uma GUI?")
  com: "Yes, but not out of the box. There is not currently (March 2018)
  anything that ships with the product. Third party extensions for Tcl/Tk and
  linkage to GTK+ and other frameworks do allow for graphical user
  interfaces" [4] (tradução livre: "Sim, mas não de imediato. Atualmente
  (março de 2018) não há nada que acompanhe o produto. Extensões de
  terceiros para Tcl/Tk e a ligação com GTK+ e outros frameworks permitem
  interfaces gráficas do usuário"). Um programa desktop em COBOL consistiria
  principalmente em chamadas a um toolkit C por meio de código de ligação
  de terceiros.
- **As telas do próprio COBOL são telas de texto.** A SCREEN SECTION da
  linguagem destina-se a "text-based screens, as is a typical function on
  mainframe and midframe computers" [11] (tradução livre: "telas baseadas em
  texto, como é típico em computadores de grande e médio porte"), desenhadas
  no terminal ("ncurses can be used to implement SCREEN SECTION" [4],
  tradução livre: "o ncurses pode ser usado para implementar a SCREEN
  SECTION"). Isso continua sendo um programa de terminal, não uma janela
  desktop.
- **Nenhum framework web.** O FAQ diz que o GnuCOBOL "is more than capable of
  supporting advanced Common Gateway Interface programming" [4] (tradução
  livre: "é mais do que capaz de oferecer suporte à programação avançada de
  Common Gateway Interface"). Um programa CGI não serve HTTP por conta
  própria: é preciso instalar e configurar um servidor web separado para
  iniciá-lo a cada requisição. O GnuCOBOL não inclui servidor web nem
  framework web próprio.

Assim, o Hello World em COBOL continua sendo um programa cli. Isso também
corresponde à forma como a IBM descreve o trabalho típico do COBOL hoje:
"batch processing jobs, like processing financial transactions, managing
databases and generating reports" [3] (tradução livre: "tarefas de
processamento em lote, como o processamento de transações financeiras, o
gerenciamento de bancos de dados e a geração de relatórios").

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o COBOL vêm do GnuCOBOL Programmer's Guide
[11], da página inicial do GnuCOBOL [8], do FAQ [4] e do manual [12], da
entrada de catálogo do padrão ISO [7] e da página da IBM sobre COBOL [3]. O
texto do padrão ISO é pago e não foi lido, portanto "definido pela linguagem"
abaixo significa "conforme o guia do GnuCOBOL documenta". A lista de mudanças
do compilador no guia termina no GnuCOBOL 3.1, enquanto este repositório usa
a versão 3.2, de modo que recursos acrescentados na 3.2 podem estar ausentes.
"Não declarado" significa "não encontrado nas páginas lidas".
A [página de comparação](../../docs/expressiveness.md) coloca esta linguagem
ao lado das outras.

**Bom para:** processamento de dados empresariais, nas palavras do projeto: "it was designed to solve business problems" [11] Guia: [Sistemas legados e comerciais](../../docs/which-language.md#legacy-and-business-systems).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "COBOL was developed by a consortium of government and business organizations called the Conference on Data Systems Languages (CODASYL), which formed in 1959." [3] "COBOL, first introduced to the programming public in 1959, was the very first programming language to become standardized (in 1960)." [11] O catálogo lista a ISO/IEC 1989:2023 como o padrão atual [7]: "This document specifies the syntax and semantics of COBOL." [7] O compilador usado aqui: "GnuCOBOL 3.2 - Latest release Released 28 July 2023" [8]. Licença da linguagem: não declarado pelas fontes oficiais. |
| 2 | Nível de abstração | "Its purpose is to promote a high degree of machine independence to permit the use of COBOL on a variety of data processing systems." [7] O estado vive em itens de dados: "The Simple MOVE statement moves a specific value to one or more receiving data items." [11] Trabalho sobre coleções inteiras: "Finally, COBOL has the ability to perform in-place sorts of the data that is found in a table." [11] O guia não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "COBOL's imperative, procedural and (in its newer iterations) object-oriented configuration serves as the foundation for more than 40% of all online banking systems." [3] Os programas são traduzidos para C e depois compilados: "The GnuCOBOL compiler generates C code from your COBOL programs; that C code is then automatically compiled and linked using your system's C compiler (typically, but not limited to, gcc )." [11] Os itens de dados são declarados: "The picture clause defines the class (numeric, alphabetic or alphanumeric), size and format of the data that may be contained by the data item being defined." [11] Verificação estática ou dinâmica, tipagem forte ou fraca e inferência de tipos: não declarado pelas fontes oficiais. |
| 5 | Onde é usada e por quê | "One of COBOL's biggest strengths is its strong support for large-precision fixed-point decimal calculations, a feature not necessarily native to many traditional programming languages." [3] "Although COBOL is considered a legacy system, many government and private sector organizations continue to use it to run financial, administrative and business applications." [3] Números de adoção: veja Uso de mercado hoje. |
| 7 | Ecossistema | Gerenciador de pacotes: não declarado pelas fontes oficiais. Documentação: "This is a programming aid and technical reference for the GnuCOBOL COBOL compiler." [4] "OpenCOBOL became GNU Cobol on September 27th, 2013, officially dubbed a GNU package." [4] "GnuCOBOL fully supports much of the ANSI 85 standard for COBOL (the only major exclusion is the Communications Module)" [11] |
| 8 | Valor didático | Nossa leitura: o estudante vê que os dados são descritos por hierarquia e por picture em vez de nomes de tipos [11], que a falha aritmética é algo que o programa precisa optar por capturar [11], e que o COPY edita o texto-fonte enquanto o copia [11], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como contagem de lugares editados. Pesquisados os capítulos do guia sobre dados, procedimentos e subprogramas, o FAQ e o manual [11] [4] [12]. |
| E2 Extensão | Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes da execução. Pesquisadas as mesmas páginas. |
| E3 Modelagem de domínio | "COBOL introduced the concept of structured data." [11] "GnuCOBOL data items, like those of other COBOL implementations, are described in a hierarchical manner." [11] Variantes etiquetadas, subtipagem e genéricos foram procurados e não encontrados. |
| E4 Ocultação de informação | "Simply stated, a Subprogram is a program that is invoked by another program; the subprogram performs whatever its designed operations are and - when complete - typically returns control back to the program that invoked it." [11] Compartilhar dados é opcional: "Another way in which a data item may be shared between a calling program ( A ) and a called program ( B ) is by defining the data item in the calling program and attaching the GLOBAL (see GLOBAL ) clause to it so that it may be used within the called program." [11] Níveis de visibilidade como privado ou público: não declarado pelas fontes oficiais. |
| E5 Notação | "Using programs that, for the most part, are much more self-documenting than would be the case with any other programming language." [11] "When corresponding matches are established, the effect of a MOVE CORRESPONDING on those matches will be as if a series of individual MOVE s were done - one for each match." [11] Operadores definidos pelo usuário e aritmética sobre tabelas inteiras: não declarado pelas fontes oficiais. |
| E6 Concorrência | Não declarado como um modelo de linguagem de tarefas ou threads. O acesso concorrente é tratado para arquivos: "Multiple program concurrent access is dealt with in two ways - file sharing and record locking." [11] "Not all GnuCOBOL implementations support file sharing and record-locking options." [11] Se estado nomeado junto com concorrência é arriscado: não declarado pelas fontes oficiais. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: não declarado pelas fontes oficiais. Genéricos: não declarado. Tipos de valor: não declarado. Palavras do usuário com aparência de palavras nativas: em parte: "User-written functions (see Subprogram Types) never require the FUNCTION keyword when they are executed" [11]. |
| E7b Crescimento: regras de significado | Substituição de texto: "The REPLACE statement provides a mechanism for changing all or part of one or more GnuCOBOL statements." [11] A instrução COPY "can edit the imported source code as it is being copied." [11] Nenhum mecanismo que estenda a própria gramática é declarado. |
| E8 Preço e válvulas de escape | "Field size overflow conditions occur silently, usually without any runtime messages being generated, even though such events rarely lend themselves to generating correct results." [11] Válvula de escape: "The upcoming sections deal the issues pertaining to calling C language programs from GnuCOBOL programs, and vice versa." [11] Sobre velocidade, o guia afirma: "Effortlessly providing arithmetic accuracy to 31 digits, with performance approaching that of well-written assembly-language programs." [11] |

**Escala de evidência:** todas as células vêm do guia do GnuCOBOL e das páginas
do projeto listadas acima, lidas de novo em 2026-12-02 (a lista de Fontes dá as datas do primeiro
acesso da maioria das páginas). Dezenove das 25 células de
conceito são "não declarado pelas fontes oficiais".

**Percepções**

1. "The principle of structured data in COBOL is based on the idea of being able to group related and contiguously-allocated data items together into a single aggregate data item, called a Group Item." [11]
   Nossa leitura: os dados são descritos como uma hierarquia com pictures, e o
   registro vem antes de qualquer nome de tipo.
2. "Field size overflow conditions occur silently, usually without any runtime messages being generated, even though such events rarely lend themselves to generating correct results." [11]
   Nossa leitura: o programa precisa pedir para ser avisado, com uma cláusula
   ON SIZE ERROR, quando um resultado aritmético não cabe.
3. "The REPLACE statement provides a mechanism for changing all or part of one or more GnuCOBOL statements." [11]
   Nossa leitura: a reutilização é feita editando o texto-fonte, por meio de
   COPY e REPLACE, em vez de tipos ou objetos.

**Use quando / evite quando:** use para processamento de dados empresariais: "it was
designed to solve business problems" [11] O projeto não declara nenhum não
objetivo; o limite mais próximo é: "Some functionality of the language, dealing with the sharing
of files between concurrently executing GnuCOBOL programs and record locking on
certain types of files, is sacrificed" nas compilações para Windows [11]

## Fontes
1. FIPS PUB 21-2, COBOL (ANSI X3.23-1985, ISO 1989-1985), Appendix "Development of COBOL". National Institute of Standards and Technology, 1986. <https://nvlpubs.nist.gov/nistpubs/Legacy/FIPS/fipspub21-2.pdf> (acessado em 2026-11-01)
2. FIPS PUB 21-1, COBOL (ANSI X3.23-1974), Appendix "History of COBOL". National Institute of Standards and Technology. <https://nvlpubs.nist.gov/nistpubs/Legacy/FIPS/fipspub21-1.pdf> (acessado em 2026-11-01)
3. What is COBOL? IBM Think (updated 2026-02-25). <https://www.ibm.com/think/topics/cobol> (acessado em 2026-11-01)
4. GnuCOBOL FAQ. GnuCOBOL project. <https://gnucobol.sourceforge.io/faq/index.html> (acessado em 2026-11-01)
5. ISO/IEC 1989:2002 Information technology — Programming languages — COBOL, sample pages (first edition 2002-12-01; contents "9.3 Objects", "9.3.1 Objects and classes"). ISO, via iTeh Standards. <https://cdn.standards.iteh.ai/samples/28805/3eea529d195e4bc0a570738daa1e8b5d/ISO-IEC-1989-2002.pdf> (acessado em 2026-11-01)
6. Enterprise COBOL for z/OS 6.4: Industry specifications. IBM. <https://www.ibm.com/docs/en/cobol-zos/6.4.0?topic=appendixes-industry-specifications> (acessado em 2026-11-01)
7. ISO/IEC 1989:2023 Programming language COBOL (catalog entry). AFNOR. <https://www.boutique.afnor.org/en-gb/standard/iso-iec-19892023/information-technology-programming-languages-their-environments-and-system-/xs140772/341896> (acessado em 2026-11-01)
8. GnuCOBOL (home page, releases). GnuCOBOL project. <https://gnucobol.sourceforge.io/> (acessado em 2026-11-01)
9. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-01)
10. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-01)
11. GnuCOBOL Programmer's Guide (SCREEN SECTION). Gary L. Cutler. <https://gnucobol.sourceforge.io/HTML/gnucobpg.html> (acessado em 2026-11-01)
12. GnuCOBOL Manual. GnuCOBOL project. <https://gnucobol.sourceforge.io/doc/gnucobol.html> (acessado em 2026-12-02)
