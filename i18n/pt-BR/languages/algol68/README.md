---
source: languages/algol68/README.md
source_sha: 09aafd4cbe6829231ee6422ae47290c13196b15a
---
# ALGOL 68

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** imperativo [11][12] (o ALGOL é uma família de linguagens imperativas; o ALGOL 68 permite que a implementação escolha a ordem em que algumas construções são elaboradas, o que o Revised Report chama de elaboração colateral, e tem uma cláusula paralela para programação paralela (seções 0.2.4 e 3.3) [1]).

Ver também: [paradigmas](../../docs/paradigms.md#imperative)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
outras linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Interpretador Algol 68 Genie 3.13.4, compilado a partir do código-fonte | ✅ |

## Histórico

Em 1960, um comitê internacional publicou a linguagem ALGOL 60 [5]. Dois anos depois, o comitê percebeu que a linguagem precisava de correções e de um leque mais amplo de aplicações, e a International Federation for Information Processing (IFIP) criou o Working Group 2.1 (WG 2.1) para projetar um sucessor [5]. O Revised Report diz que o WG 2.1 discutia o sucessor, chamado "ALGOL X", desde 1963 [1].

Na reunião de outubro de 1965, perto de Grenoble, havia três descrições de uma linguagem completa sobre a mesa, de Niklaus Wirth, Gerhard Seegmueller e Aad van Wijngaarden [1]. O grupo não chegou a um acordo. Wirth descreve duas facções: uma queria um segundo marco depois do ALGOL 60, com "radically new, untested concepts" (tradução livre: "conceitos radicalmente novos e não testados"), e ela "later became known as Algol 68" (tradução livre: "mais tarde ficou conhecida como Algol 68"); a outra queria melhorias realistas [5]. A proposta modesta de Wirth perdeu por uma pequena maioria, e ele a implementou como ALGOL W [5]. A documentação do Genie acrescenta que a mesma facção produziu depois o Pascal [11].

Uma equipe em Amsterdã escreveu o Report: A. van Wijngaarden, B. J. Mailloux, J. E. L. Peck e C. H. A. Koster [1]. O WG 2.1 adotou a versão final em Munique, em 1968-12-20 [1]. Nessa reunião, alguns membros insatisfeitos com a carta de apresentação que acompanhava o Report produziram um relatório minoritário [4]. O Report foi publicado na *Numerische Mathematik* em 1969 [1][3].

Em seguida, a linguagem foi revisada. Em Novosibirsk, em agosto de 1971, o WG 2.1 decidiu produzir um Revised Report até o fim de 1973 [4]. Oito editores trabalharam nele: A. van Wijngaarden, B. J. Mailloux, J. E. L. Peck, C. H. A. Koster, M. Sintzoff, C. H. Lindsey, L. G. L. T. Meertens e R. G. Fisker [1]. A reunião de Los Angeles aceitou o Revised Report em setembro de 1973, sujeito a um polimento editorial [4]. Ele saiu na *Acta Informatica* 5 em 1975 [2]. O Revised Report afirma que é "the final definition of the language ALGOL 68" [1] (tradução livre: "a definição final da linguagem ALGOL 68"), e por isso substitui o Report de 1968.

Marcel van der Veer escreveu o Algol 68 Genie. Seu desenvolvimento começou por volta de 1990, com versões alfa e beta em 2001 e 2002, e revisões da versão 3 aparecem desde 2022 [12]. O Genie implementa, nas palavras de sua documentação, "practically full Algol 68 as defined by the Revised Report" [11] (tradução livre: "praticamente todo o Algol 68, como definido pelo Revised Report"). Este repositório fixa a versão 3.13.4, que é a versão testada na máquina de desenvolvimento. O site do Genie lista a 3.14.0, lançada em 2026-11-09, como o download atual [12].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1960 | Um comitê internacional publica o ALGOL 60 | [5] |
| 1963 | O WG 2.1 começa a discutir um sucessor, o "ALGOL X"; o ALGOL 60 é revisado no mesmo ano | [1][11] |
| 1965 | Propostas de Wirth, Seegmueller e van Wijngaarden na reunião de Grenoble (outubro) | [1] |
| 1968 | O WG 2.1 adota em Munique o Report on the Algorithmic Language ALGOL 68 (20 de dezembro) | [1][4] |
| 1969 | O Report sai na *Numerische Mathematik* 14, páginas 79–218 | [1][3] |
| 1971 | O WG 2.1 decide em Novosibirsk produzir um Revised Report (agosto) | [4] |
| 1973 | O WG 2.1 aceita o Revised Report em Los Angeles, sujeito a polimento (setembro) | [4] |
| 1975 | O Revised Report sai na *Acta Informatica* 5, páginas 1–236 | [2] |
| 2001 | Primeiras versões alfa e beta do Algol 68 Genie (2001–2002) | [12] |
| 2022 | Começa a versão 3 do Algol 68 Genie | [12] |
| 2026 | O Algol 68 Genie 3.14.0 é lançado (9 de novembro); o GCC 16 inclui um front end experimental de ALGOL 68, o `ga68` | [12][15] |

## Uso no mercado hoje

Índice TIOBE, novembro de 2026: o ALGOL 68 não aparece entre as 100 linguagens que o índice lista [14]. Nenhum outro número atual de uso do ALGOL 68 foi encontrado em uma fonte acessível. O projeto Genie declara que preserva o ALGOL 68 "out of educational as well as scientific-historical interest" [12] (tradução livre: "por interesse tanto educacional quanto histórico-científico"). O GCC 16 inclui o `ga68`, um compilador experimental de ALGOL 68 [15].

## Importância antes e agora

O Revised Report diz que seus autores projetaram o ALGOL 68 para comunicar algoritmos, executá-los com eficiência em muitos computadores e ajudar a ensiná-los [1]. Ele afirma que o ALGOL 68 "has not been designed as an expansion of ALGOL 60 but rather as a completely new language" [1] (tradução livre: "não foi projetado como uma expansão do ALGOL 60, mas como uma linguagem completamente nova"). Ele introduz modos (uma generalização de tipos), valores estruturados, uniões de modos, rotinas como valores e um heap com coleta de lixo [1].

A documentação do Genie chama o ALGOL 68 de primeira grande linguagem para a qual se escreveu uma definição formal completa antes de ela ser implementada [11]. Ele não foi amplamente usado [11]. Lindsey dá o motivo: "because it was not implemented widely enough, or soon enough" [4] (tradução livre: "porque não foi implementado de forma ampla o bastante, nem cedo o bastante"). Wirth faz um julgamento mais duro: a linguagem "sank quickly into obscurity under its own weight, although a few of its concepts did survive into subsequent languages" [5] (tradução livre: "afundou rapidamente na obscuridade sob o próprio peso, embora alguns de seus conceitos tenham sobrevivido em linguagens posteriores").

Hoje, o ALGOL 68 importa como linguagem histórica e de ensino. O Genie ainda a executa, e o projeto GCC tem um novo compilador para ela [12][15]. A seção [Descendentes e influência](#descendentes-e-influência) mostra o que as linguagens posteriores tomaram dela.

## Descendentes e influência

Cada ligação abaixo foi conferida na fonte primária. Das quatro linguagens da tabela, apenas o C tem respaldo como influenciado pelo ALGOL 68 (em recursos específicos). Para o Pascal, o Simula e o Bourne shell, as fontes não mostram descendência do ALGOL 68.

| Linguagem | O que as fontes mostram | Há respaldo para descendência do ALGOL 68? |
|---|---|---|
| C | Ritchie aponta o ALGOL 68 como fonte da estrutura de tipos do C, dos casts e da notação de operador `x=+y` [7] | Sim, em parte: uma influência em recursos específicos |
| Pascal | Wirth liga o Pascal ao ALGOL 60 e ao ALGOL W, e descreve o ALGOL 68 como a proposta rival [5][6] | Não |
| Simula | O relatório do Simula 67 parte do ALGOL 60 e não menciona o ALGOL 68 [8] | Não |
| Bourne shell | Bourne compara comandos do shell a chamadas de procedimento do ALGOL 68 e escreveu um compilador de ALGOL 68 [10] | Não afirmado por uma fonte primária |

### C

Veja também a página da linguagem [C](../c/README.md).

Dennis Ritchie, "The Development of the C Language" (HOPL-II, 1993), nomeia três recursos que o C tomou do ALGOL 68 [7].

Na seção "Embryonic C", ele escreve sobre o sistema de tipos do C:

> The scheme of type composition adopted by C owes considerable debt to Algol 68, although it did not, perhaps, emerge in a form that Algol's adherents would approve of. The central notion I captured from Algol was a type structure based on atomic types (including structures), composed into arrays, pointers (references), and functions (procedures). Algol 68's concept of unions and casts also had an influence that appeared later.

(Tradução livre: "O esquema de composição de tipos adotado pelo C deve uma dívida considerável ao Algol 68, embora talvez não tenha surgido em uma forma que os adeptos do Algol aprovariam. A noção central que captei do Algol foi uma estrutura de tipos baseada em tipos atômicos (incluindo estruturas), compostos em arrays, ponteiros (referências) e funções (procedimentos). O conceito de uniões e casts do Algol 68 também teve uma influência que apareceu mais tarde.")

Na seção "More History", ele escreve sobre os operadores de atribuição:

> B introduced generalized assignment operators, using x=+y to add y to x. The notation came from Algol 68 [Wijngaarden 75] via McIlroy, who had incorporated it into his version of TMG.

(Tradução livre: "O B introduziu operadores de atribuição generalizados, usando x=+y para somar y a x. A notação veio do Algol 68 [Wijngaarden 75] por meio de McIlroy, que a havia incorporado à sua versão do TMG.")

Na seção "Portability", Ritchie acrescenta que a notação do C para conversões de tipo, o cast, recebe esse nome a partir do exemplo do ALGOL 68 [7].

A ligação tem limites, e Ritchie os declara. O C não implementou o ALGOL 68: em "More History", ele escreve que "Although we entertained occasional thoughts about implementing one of the major languages of the time like Fortran, PL/I, or Algol 68, such a project seemed hopelessly large for our resources" [7] (tradução livre: "Embora tenhamos considerado ocasionalmente implementar uma das principais linguagens da época, como Fortran, PL/I ou Algol 68, esse projeto parecia desesperadamente grande para os nossos recursos"). Em "Critique", ele contrasta as duas linguagens nos arrays: os arrays do ALGOL 68 "either have fixed bounds, or are `flexible'" (tradução livre: "ou têm limites fixos, ou são `flexíveis'"), o que exige "considerable mechanism" (tradução livre: "mecanismo considerável") na definição e nos compiladores, enquanto o C usa uma abordagem mais simples [7]. Lindsey concorda que o C foi influenciado pelo ALGOL 68, e acrescenta que "the syntactic sugar is bizarre and C is not so strongly typed" [4] (seção 2.3.4.3) (tradução livre: "o açúcar sintático é bizarro e o C não é tão fortemente tipado").

O tipo de ligação: **influência em recursos específicos** (composição de tipos, uniões, casts, uma notação de operador). O C não é descendente do ALGOL 68 no sentido de linguagem sucessora.

### Pascal

Veja também a página da linguagem [Pascal](../pascal/README.md).

O relato do próprio Wirth não nomeia o ALGOL 68 como fonte do Pascal. Em "50 Years of Pascal" (*Communications of the ACM*, março de 2021), ele escreve que o Pascal foi projetado depois que ele deixou o WG 2.1 em 1966, e que o resultado de sua própria proposta foi o ALGOL W [5]. Ele continua: "The milestone Algol 68 did appear and then sank quickly into obscurity under its own weight, although a few of its concepts did survive into subsequent languages" [5] (tradução livre: "O marco Algol 68 de fato apareceu e depois afundou rapidamente na obscuridade sob o próprio peso, embora alguns de seus conceitos tenham sobrevivido em linguagens posteriores"). A frase não nomeia o Pascal entre essas linguagens. Ele descreve o Pascal como tendo "its precursor Algol 60" [5] (tradução livre: "seu precursor, o Algol 60"). O resumo de seu artigo de 1971, "The Programming Language Pascal", diz que o Pascal "was developed on the basis of Algol 60" [6] (tradução livre: "foi desenvolvido com base no Algol 60").

A documentação do Genie, escrita por um implementador de ALGOL 68, concorda: os membros em torno de Wirth e Hoare "wanted to shorten the development cycle by improving Algol 60, which eventually produced Algol W and later Pascal" [11] (tradução livre: "queriam encurtar o ciclo de desenvolvimento melhorando o Algol 60, o que acabou produzindo o Algol W e, mais tarde, o Pascal"). Lindsey escreve que o ALGOL 68 "is alive and well and living in Pascal, or C, or C++, or SML, or Ada" (tradução livre: "está vivo e bem, e vive no Pascal, ou no C, ou no C++, ou no SML, ou no Ada"), e que isso é "true in part for all of these languages" [4] (seção 2.8.1) (tradução livre: "verdade em parte para todas essas linguagens"). Ele não diz quais recursos o Pascal tomou do ALGOL 68.

Esta ligação **não tem respaldo** como descendência. As fontes mostram que o Pascal e o ALGOL 68 são irmãos na família ALGOL: ambos seguem o ALGOL 60, e o Pascal vem da facção que perdeu a votação sobre o ALGOL 68 [5][11].

### Simula

Veja também a página da linguagem [Simula](../simula/README.md).

O relatório Simula 67 Common Base Language (Norwegian Computing Center, relatório NR 743) declara por que seus autores partiram do ALGOL 60: "The reason for choosing ALGOL 60 as a starting point was that its basic structure lent itself to extension" [8] (seção 1.3.1) (tradução livre: "O motivo para escolher o ALGOL 60 como ponto de partida foi que sua estrutura básica se prestava a extensões"). O relatório cita o Revised Report do ALGOL 60 e nenhum documento do ALGOL 68, e uma busca de texto no relatório não encontra nenhuma menção ao ALGOL 68 [8]. A história do nascimento do Simula, de Krogdahl, diz que a primeira linguagem Simula "resembled Algol" (tradução livre: "lembrava o Algol") e descreve o trabalho como construído sobre um compilador de ALGOL [9]. Ela também não menciona o ALGOL 68.

As datas concordam com essa conclusão. O Simula Standards Group aceitou o relatório Common Base em 1968-02-10 [9], e o WG 2.1 adotou o Report do ALGOL 68 em 1968-12-20 [1].

O único contato entre as duas linguagens nas fontes é uma preferência. Lindsey escreve que Hoare, que tinha dúvidas sobre o ALGOL 68, "much preferred the way things had been done in SIMULA 67" [4] (tradução livre: "preferia muito mais a maneira como as coisas haviam sido feitas no SIMULA 67"). Isso é uma opinião sobre projeto de linguagem, não uma ligação.

Esta ligação **não tem respaldo** como descendência nem como influência. As fontes mostram que as duas linguagens fazem parte da família ALGOL, como a documentação do Genie também afirma [11].

### Bourne shell

O artigo "The UNIX Shell" (*Bell System Technical Journal*, 1978), de Stephen Bourne, diz: "Commands are similar to procedure calls in languages such as Algol 68 or PL/I" [10] (seção II) (tradução livre: "Os comandos são semelhantes a chamadas de procedimento em linguagens como Algol 68 ou PL/I"). As notas sobre os colaboradores, na mesma edição da revista, dizem que Bourne é membro do IFIP WG 2.1 desde 1972 e "has written a compiler for a dialect of ALGOL 68 called ALGOL68c" [10] (tradução livre: "escreveu um compilador para um dialeto do ALGOL 68 chamado ALGOL68c"). A linguagem do shell fecha `if` com `fi` e `case` com `esac` [10], e o Revised Report do ALGOL 68 usa as mesmas palavras de fechamento [1]. O código-fonte do shell na Seventh Edition define macros C chamadas `IF`, `THEN`, `FI`, `BEGIN` e `END` no arquivo `mac.h` [13].

Nenhuma fonte primária desta lista afirma que Bourne tomou as palavras-chave do shell do ALGOL 68. Os fatos são um autor com experiência em ALGOL 68, uma comparação com chamadas de procedimento do ALGOL 68 e palavras-chave de forma igual. Por isso, este README não registra o Bourne shell como descendente. O mesmo limite vale para qualquer outra página que mencione o shell.

## Comparação entre as categorias

Apenas a categoria `cli` é fornecida. Não há versão desktop nem web, pelos motivos das próximas duas seções. O Algol 68 Genie é um interpretador, então o programa roda com `a68g hello.a68` e sem etapa de compilação [12]. A documentação do Genie descreve o interpretador como "like Python" [12] (tradução livre: "como o Python").

## Por que não há versão desktop

Não há versão desktop porque o ALGOL 68 não define recursos de janelas nem de gráficos, e a implementação Genie não oferece nenhum que um programa desktop possa usar. O Revised Report define o transput, que é a entrada e a saída para meios externos [1] (seção 0.2.5); uma busca de texto no Report não encontra recurso de gráficos, de sistema de janelas nem de rede. A palavra "window" aparece apenas como nome de um símbolo da linguagem [1]. O Genie consegue desenhar gráficos 2-D por meio dos utilitários de plotagem do GNU, e sua documentação diz que não é "not a full Algol 68 binding for libplot" [11] (seção 11.17) (tradução livre: "uma binding completa de Algol 68 para a libplot"). Essa binding precisa de uma biblioteca separada e escreve em um display do X Window System, entre outros destinos. É uma interface de plotagem, não um toolkit para janelas de aplicação. O binário do Genie compilado para este repositório não é ligado a essa biblioteca.

## Por que não há versão web

Não há versão web porque o ALGOL 68 não define recursos de rede, e o Genie fornece apenas rotinas de cliente. O Revised Report não contém procedimentos de socket nem de rede [1]. A documentação do Genie descreve o `https content`, que busca uma página web, e rotinas para um cliente PostgreSQL [11] (seção 11.19.5). Uma busca de texto na documentação não encontra nenhuma rotina que escute conexões. Um servidor web em Genie precisaria de uma biblioteca que este repositório não adiciona.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos da linguagem vêm do Revised Report on ALGOL 68 [1];
os fatos do interpretador vêm do livro Learning Algol 68 Genie [11] e da página
do projeto Algol 68 Genie [12]. O Report é um documento digitalizado com camada
de texto reconhecido, por isso só são citadas as passagens que se leem com
clareza. "Não declarado" significa "não encontrado nas páginas lidas". A
[página de comparação](../../docs/expressiveness.md) põe esta linguagem ao lado
das outras.

**Bom para:** comunicar algoritmos e ensiná-los, nas palavras do Report: "ALGOL 68 is designed to communicate algorithms, to execute them efficiently on a variety of different computers, and to aid in teaching them to students." [1] Guia: [Ensino de programação para iniciantes](../../docs/which-language.md#teaching-first-programming).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | O Revised Report foi editado por "A. van Wijngaarden, B. J. Mailloux, J. E. L. Peck, C.H. A. Koster, M. Sintzoff, C.H. Lindsey, L. G. L. T. Maertens and R. G. Fisker" [1]. "Algol 68 was designed by the International Federation for Information Processing Working Group 2.1 on Algorithmic Languages and Calculi." [12] Versão atual do interpretador na página do projeto: algol68g-3.14.0, 9 de novembro de 2026 [12]. Licença: "Algol 68 Genie is free software distributed under the GNU General Public License." [12] Padrão: nenhum padrão ISO é declarado pelas fontes oficiais; a definição é o relatório do grupo de trabalho da IFIP [1]. |
| 2 | Nível de abstração | "ALGOL 68 is designed to communicate algorithms, to execute them efficiently on a variety of different computers, and to aid in teaching them to students." [1] O estado vive em nomes: "In ALGOL 68 the concept of a "name" is introduced." [1] Instruções e expressões não são separadas: "A serial-clause may be an expression and yield a value." [1] Trabalho com coleções inteiras: "ALGOL 68 provides row-displays and structure-displays, which serve to compose the multiple and structured values mentioned in 0.2.1.c from other, simpler, values." [1] mas "no operators are defined in the Revised Report for rows" além de poucos [11]. O Report não declara leis algébricas e avisa: "Thus the user who expects his .. side effects .. to take place in any well determined manner will receive no support from this Report." [1] |
| 3 | Paradigmas, execução, tipagem | "It is an interpreter like Python, offering many runtime-checks and a GDB-style debugger." [12] "On platforms as Linux or FreeBSD, fully-debugged Algol 68 code can optionally be partially precompiled by A68G." [12] O Report tem uma seção chamada "Static mode checking" [1], e um valor united "may be subject to a primitive action only after being dynamically tested in a conformity-clause" [1]. "ALGOL 68 has been designed in such a way that most syntactical and many other errors can be detected easily before they lead to calamitous results." [1] As palavras forte ou fraca e inferência de tipos não são usadas pelas fontes lidas. |
| 5 | Onde é usada e por quê | "The Algol 68 Genie project preserves Algol 68 out of educational as well as scientific-historical interest" [12]. Números de adoção: ver Uso no mercado hoje. |
| 7 | Ecossistema | Gerenciador de pacotes: não declarado pelas fontes oficiais. O ambiente padrão é o standard prelude do Report [1]. A página do projeto oferece "Comments, questions or bug reports" [12]. |
| 8 | Valor didático | Nossa leitura: o estudante vê que operadores, suas prioridades e suas sobrecargas são declarações [1], que uma união de modos vem junto com um teste em tempo de execução [1], e que cláusulas paralelas com semáforos fazem parte da linguagem [1], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | Implementação [cli](cli/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como uma contagem de lugares editados. Pesquisados os capítulos do Report sobre objetivos de projeto, declarações e coerção [1] e o guia [11]. |
| E2 Extensão | Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes de o programa rodar. Objetivo relacionado: "ALGOL 68 has been designed in such a way that most syntactical and many other errors can be detected easily before they lead to calamitous results." [1] |
| E3 Modelagem de domínio | O Report lista os meios: "a union of modes may be defined, allowing each value referred to by a given name to be of any one of the uniting modes." [1] Valores estruturados e novos modos fazem parte da linguagem [1]. |
| E4 Ocultação de informação | Não declarado pelas fontes oficiais como recurso de módulo ou de visibilidade. A compilação independente é declarada: "The syntax of ALGOL 68 is such that the main-line programs and procedures can be compiled independently of one another without loss of object-program efficiency" [1]. Níveis de visibilidade como privado ou público: não declarados. |
| E5 Notação | "Priority-declarations are used to specify the priority of operators." [1] Operadores e seu significado podem ser estendidos: "a priority-declaration and an operation- declaration permit the introduction of new operators, the definition of their operation and the extension of the class of operands of, and the revision of the meaning of, already established operators." [1] Operadores sobre linhas inteiras são poucos no Report [11]; o interpretador acrescenta mais: "Algol 68 Genie has extensions to support vectors, matrices and tensors provided they are represented as rows." [11] |
| E6 Concorrência | "Parallel-clauses provide, moreover, levels of coordination for the synchronization (10.2.4) of that merging." [1] "Semaphores are the classic solution to preventing race conditions in the dining philosophers problem" [11], embora a mesma passagem diga que eles não evitam deadlocks de recursos. O aviso do Report sobre efeitos colaterais está citado na linha 2 [1]. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre modos do usuário: sim: "a priority-declaration and an operation- declaration permit the introduction of new operators" [1]. Genéricos: não declarado pelas fontes oficiais. Tipos de valor: sim: "examples of structured values are complex numbers and symbolic formulae." [1] Palavras do usuário que se parecem com as embutidas: não declarado como regra geral. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macro ou de extensão de sintaxe é declarado. Operadores e prioridades podem ser declarados [1]. O projeto acrescenta uma extensão: "Algol 68 Genie implements partial parametrization" [12]. |
| E8 Preço e válvulas de escape | Objetivo de eficiência: "ALGOL 68 allows the programmer to specify programs which can be run efficiently on present-day computers and yet do not require sophisticated and time-consuming optimization features of a compiler" [1]. No interpretador: "Many runtime checks are disabled in optimising mode for the sake of efficiency." [11] Saída de emergência: "jumps have their use when it is required to jump out of nested clauses when something unexpected occurs from which recovery is not practical." [11] Uma interface de funções externas: não declarada nas páginas lidas. |

**Escala de evidência:** cada célula vem do Revised Report, do livro Algol 68
Genie e da página do projeto listados acima, lidos em 2026-12-02. Quinze das 25
células de conceitos são "não declarado pelas fontes oficiais".

**Percepções**

1. "A serial-clause may be an expression and yield a value." [1]
   Nossa leitura: blocos, instruções compostas e expressões são uma só
   construção, então não há separação entre instrução e expressão.
2. "that value may be subject to a primitive action only after being dynamically tested in a conformity-clause" [1]
   Nossa leitura: uma união de modos é segura porque o programa precisa testar
   qual modo ela contém antes de usar o valor.
3. "Priority-declarations are used to specify the priority of operators." [1]
   Nossa leitura: até a prioridade de um operador é uma declaração, então
   novos operadores se encaixam ao lado dos padrão.

**Use quando / evite quando:** use para comunicar e ensinar algoritmos:
"ALGOL 68 is designed to communicate algorithms, to execute them efficiently on
a variety of different computers, and to aid in teaching them to students." [1]
O projeto não declara nenhum não-objetivo; o limite mais próximo é: "it is not
the intention of this project to modernise the language." [12]

## Fontes

1. van Wijngaarden, A. et al. *Revised Report on the Algorithmic Language ALGOL 68*. IFIP Working Group 2.1; edição com errata até 1978, suplemento do ALGOL Bulletin 47. Software Preservation Group, Computer History Museum. <https://www.softwarepreservation.org/projects/ALGOL/report/Algol68_revised_report-AB-600dpi.pdf> (acessado em 2026-11-11)
2. van Wijngaarden, A. et al. "Revised report on the algorithmic language ALGOL 68". *Acta Informatica* 5, 1975, pp. 1–236. Springer. <https://link.springer.com/article/10.1007/BF00265077> (acessado em 2026-11-11)
3. van Wijngaarden, A. (ed.), Mailloux, B. J., Peck, J. E. L., and Koster, C. H. A. "Report on the Algorithmic Language ALGOL 68". *Numerische Mathematik* 14, 1969, pp. 79–218. Springer. <https://link.springer.com/article/10.1007/BF02163002> (acessado em 2026-11-11)
4. Lindsey, C. H. "A History of ALGOL 68". In *History of Programming Languages II*, ACM, 1996, pp. 27–84. PDF at the ALGOL 68 Support site. <https://algol68-lang.org/docs/lindsey-history-of-algol68.pdf> (acessado em 2026-11-11)
5. Wirth, Niklaus. "50 Years of Pascal". *Communications of the ACM* 64(3), March 2021, pp. 39–41. ACM. <https://homepages.uc.edu/~thomam/OOProg_1/articles/50%20years%20of%20pascal.pdf> (acessado em 2026-11-11)
6. Wirth, Niklaus. "The programming language Pascal". *Acta Informatica* 1, 1971, pp. 35–63. Springer. <https://link.springer.com/article/10.1007/BF00264291> (acessado em 2026-11-11)
7. Ritchie, Dennis M. "The Development of the C Language". Second History of Programming Languages conference (HOPL-II), ACM, 1993. Author's reprint, archived copy of bell-labs.com (2015-12-31). Internet Archive. <https://web.archive.org/web/20151231162516/http://www.bell-labs.com/usr/dmr/www/chist.html> (acessado em 2026-11-11)
8. Dahl, Ole-Johan, Myhrhaug, B., and Nygaard, K. *Simula 67 Common Base Language*. Norwegian Computing Center, report NR 743, 1968. Software Preservation Group. <https://www.softwarepreservation.org/projects/ALGOL/manual/NR_report_743_Dahl_Myhrhaug_Nygaard_Simula-67-Common-Base-Language.pdf> (acessado em 2026-11-11)
9. Krogdahl, Stein. "The Birth of Simula". University of Oslo, Department of Informatics. <https://www.mn.uio.no/english/services/it/simula/bibliography/history/sk-the-birth-of-simula.pdf> (acessado em 2026-11-11)
10. Bourne, S. R. "UNIX Time-Sharing System: The UNIX Shell". *Bell System Technical Journal* 57(6), part 2, July–August 1978, from p. 1971, with the contributor notes of the same issue. Scan at Bitsavers. <https://bitsavers.mirrorservice.org/magazines/Bell_System_Technical_Journal/BSTJ_V57N06_197807_Part_2.pdf> (acessado em 2026-11-11)
11. van der Veer, Marcel (ed.). *Learning Algol 68 Genie* (Algol 68 Genie 3.14, edição de novembro de 2026). <https://algol68genie.nl/learning-algol-68-genie.pdf> (acessado em 2026-11-20)
12. van der Veer, Marcel. "The Algol 68 Genie project". algol68genie.nl. <https://algol68genie.nl/en/algol-68-genie/> (acessado em 2026-11-11)
13. Bourne, S. R. `mac.h`, Unix Seventh Edition shell source (`V7/usr/src/cmd/sh/mac.h`). The Unix Heritage Society. <https://www.tuhs.org/cgi-bin/utree.pl?file=V7/usr/src/cmd/sh/mac.h> (acessado em 2026-11-11)
14. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-11)
15. GCC 16 Release Series: Changes, New Features, and Fixes. GNU Project. <https://gcc.gnu.org/gcc-16/changes.html> (acessado em 2026-11-11)

<!-- vale off -->
<!-- vale on -->
