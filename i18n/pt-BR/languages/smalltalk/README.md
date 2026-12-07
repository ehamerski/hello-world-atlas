---
source: languages/smalltalk/README.md
source_sha: 4bc74808dcccd594b5b0e8e96ffdd80a06510652
---
# Smalltalk

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** orientado a objetos [1]

Ver também: [paradigmas](../../docs/paradigms.md#object-oriented)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
outras linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | GNU Smalltalk (gst) | ✅ |
| desktop | [desktop/](desktop/) | Pharo 14, Morphic | ✅ |
| web | [web/](web/) | Pharo 14, Zinc HTTP | ✅ |

## Histórico

O Smalltalk foi criado no Xerox PARC pelo Learning Research Group de Alan Kay, com Dan Ingalls, Adele Goldberg e outros. A história escrita por Kay situa o primeiro Smalltalk propriamente dito (Smalltalk-72) em 1972–76 e a versão de lançamento, o Smalltalk-80, em 1980–83 [2]. Foi a primeira linguagem a oferecer um ambiente de programação totalmente orientado a objetos, incluindo um ambiente de desenvolvimento integrado (IDE) com interface gráfica de usuário, tudo em execução dentro de uma única máquina virtual [3]. O Smalltalk-80 foi a versão de lançamento do Smalltalk, desenvolvida entre 1980 e 1983 [2].

A palestra de abertura de Dan Ingalls na OOPSLA de 1997, "The Best Ideas in Smalltalk", demonstrou o poder do ambiente Smalltalk e é considerada uma das apresentações mais influentes da história das linguagens de programação [4].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1972 | Smalltalk-72, a primeira versão, criada no Xerox PARC | [2] |
| 1980 | Começa o trabalho no Smalltalk-80, a versão de lançamento (que se estende até 1983) | [2] |
| 1996 | Squeak 3.0, uma implementação Smalltalk livre e de código aberto | [5] |
| 2005 | GNU Smalltalk 2.0, a implementação livre do GNU | [6] |
| 2008 | Pharo 1.0, um ambiente Smalltalk moderno e de código aberto | [7] |
| 2013 | Pharo 3.0, com ferramentas e VM aprimoradas | [7] |
| 2022 | Pharo 12, com VM e ferramentas modernas | [7] |

## Uso no mercado hoje

O Smalltalk já não está entre as linguagens mais usadas na indústria. O Índice TIOBE de novembro de 2026 não lista o Smalltalk entre as 50 primeiras posições, e a lista das posições 51 a 100 também não o cita [8]. No entanto, ele continua importante no ensino e na pesquisa, e a comunidade do Pharo é ativa. A influência do Smalltalk é visível no Ruby, no JavaScript, no Python e em muitas outras linguagens que adotaram seus conceitos de orientação a objetos, seu modelo de mensagens e seu ambiente de desenvolvimento integrado [9].

## Importância antes e agora

O Smalltalk introduziu conceitos que hoje são padrão no desenvolvimento de software: objetos como unidade fundamental de computação, troca de mensagens como principal forma de comunicação, um ambiente de desenvolvimento ao vivo e um depurador e um inspetor integrados [3]. Sua influência vai muito além do uso direto: a sintaxe e a filosofia do Ruby, o modelo de protótipos do JavaScript e o conceito de IDE remontam ao Smalltalk [9].

Hoje, o Smalltalk é usado principalmente no ensino, na pesquisa e em domínios de nicho. O Pharo continua a evoluir como um ambiente Smalltalk moderno, com desenvolvimento ativo em áreas como programação visual, visualização de dados e ferramentas educacionais [7].

## Comparação entre as categorias

A versão cli usa o GNU Smalltalk (gst), que executa scripts `.st` a partir da linha de comando. É a forma mais simples de executar código Smalltalk sem carregar uma imagem. As versões desktop e web usam o Pharo, que é um sistema baseado em imagem. No Pharo, o código executa dentro de uma imagem Smalltalk em execução, que contém todo o ambiente, incluindo o toolkit de interface Morphic (desktop) e o Zinc HTTP Components (web). O modelo baseado em imagem é fundamentalmente diferente do modelo baseado em scripts do GNU Smalltalk.

## Por que não há Flutter desktop

O suporte a desktop do Dart é feito pelo Flutter, que exige o Xcode no macOS. A versão desktop do Smalltalk usa, em vez disso, o toolkit Morphic do Pharo, que faz parte da imagem do Pharo e não exige toolchains externas.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos vêm do manual e da referência de classes do GNU
Smalltalk [10] [11], da página inicial do GNU Smalltalk [6] e das páginas do
Pharo [12] [13]. O site gnu.org recusou requisições automatizadas; por isso as
páginas do GNU foram lidas em cópias arquivadas das páginas oficiais. O padrão
ANSI Smalltalk é vendido pelo órgão de normalização e não foi lido. A
documentação da biblioteca de classes do Pharo não foi lida; assim, "não
declarado" significa "não encontrado nas páginas lidas". A
[página de comparação](../../docs/expressiveness.md) coloca esta linguagem ao
lado das outras.

**Bom para:** scripts e tarefas sem interface (headless) com o GNU Smalltalk, nas palavras do projeto "An uncommon feature of it is that it is well-versed to scripting tasks and headless processing" [6], e para construir aplicações em um sistema baseado em imagem com o Pharo, que se descreve como "an attractive platform to build and deploy mission-critical applications" [12]. Guia: [Engenharia de software, do simples ao complexo](../../docs/which-language.md#software-engineering-from-simple-to-complex).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | O manual diz: "GNU Smalltalk is an implementation that closely follows the Smalltalk-80 language as described in the book Smalltalk-80: the Language and its Implementation by Adele Goldberg and David Robson, which will hereinafter be referred to as the Blue Book." [10] Criadores e ano: veja História [2]. Versão: a implementação cli executa o GNU Smalltalk 3.2.5; a cópia do manual não imprime número de versão. Licenças: "the virtual machine and the development environment (compiler and browser) come under the GNU General Public License, while the system class libraries come under the Lesser General Public License." [10] "Pharo is a fully open-source project released under the MIT license." [12] Padrão: o manual se refere a "the ANSI Standard for Smalltalk" [10]; esse texto é pago e não foi lido. |
| 2 | Nível de abstração | "In the Smalltalk language, everything is an object." [10] "Even if and while structures are implemented as methods sent to particular objects." [10] A atribuição existe: "the assignment operator (left-arrow) is usually represented as :=" [10]. Trabalho sobre coleções inteiras: "First, pass to binaryBlock thisValue and the first element of the receiver; for each subsequent element, pass the result of the previous evaluation and an element." [11] As páginas lidas não trazem nenhuma frase que separe instruções de expressões e não declaram leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "The Smalltalk programming language is an object oriented programming language." [10] O manual fala de "Smalltalk virtual machines" e de otimizações que "make them run many times faster than a naive bytecode interpreter" [10]. O Pharo se descreve como "A dynamic, pure, reflective object-oriented programming language in the tradition of Smalltalk" [12]. O tutorial mostra uma mensagem que falha quando o programa executa: "we sent a message to the 7 object which was not understood" [10]. Se a linguagem é fortemente tipada, e a inferência de tipos: não declarado pelas fontes oficiais. |
| 5 | Onde é usada e por quê | GNU Smalltalk: "An uncommon feature of it is that it is well-versed to scripting tasks and headless processing." [6] Pharo: "Pharo is an attractive platform to build and deploy mission-critical applications." [12] Números de adoção: veja Uso de mercado hoje [8]. |
| 7 | Ecossistema | O manual tem um capítulo sobre pacotes [10]. Pharo: "Pharo has also an association of users" [12]. |
| 8 | Valor didático | Nossa leitura: o estudante vê que o fluxo de controle é envio comum de mensagens [10], de modo que o Hello World de uma linha usa o mesmo mecanismo de todo laço e de toda condição, e que o Pharo executa código dentro de uma imagem viva [12]. |
| 9 | Hello World | implementações [cli](cli/), [desktop](desktop/) e [web](web/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como contagem de arquivos editados. Fato relacionado: "A similar syntax is used to define new methods in an existing class." [10] |
| E2 Extensão | Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes da execução. O mesmo manual mostra o estilo oposto: uma mensagem desconhecida é reportada quando é enviada [10]. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais que estados ilegais são rejeitados antes da execução. Variantes (tipos soma) foram procuradas e não encontradas. Os valores de verdade são duas instâncias: "I have two instances in the Smalltalk system: true and false." [11] |
| E4 Ocultação de informação | Os nomes de classe são mantidos separados por espaços de nomes: "But they do solve the problem of clashes between class names, or between class names and pool dictionary names." [10] Quem chama alcança um objeto apenas por mensagens: "when you want to perform an operation on an object, you can only send it a message, and the object picks up the method that corresponds to that message." [10] Níveis de visibilidade: não declarado pelas fontes oficiais. |
| E5 Notação | Os operadores sobre coleções inteiras são mensagens enviadas às coleções: "First, pass to binaryBlock thisValue and the first element of the receiver; for each subsequent element, pass the result of the previous evaluation and an element." [11] Os usuários definem operadores como seletores binários: "Each binary message is a binary selector, constructed from one or two characters, and an argument which is also provided by a primary." [10] Uma notação de linguagem de arranjos: não declarado pelas fontes oficiais. |
| E6 Concorrência | "fork Create a new process executing the receiver and start it" [11] "valueWithoutPreemption Evaluate the receiver with external interrupts disabled." [11] Um aviso sobre combinar estado nomeado com concorrência: não declarado pelas fontes oficiais. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: sim [10]. Genéricos: não declarado pelas fontes oficiais. Tipos de valor: não declarado pelas fontes oficiais. As palavras do usuário parecem nativas: "Even if and while structures are implemented as methods sent to particular objects." [10] |
| E7b Crescimento: regras de significado | Macros: não declarado pelas fontes oficiais; foram pesquisados no manual e na referência de classes "macro" (apenas macros da interface C) e "syntax extension". |
| E8 Preço e válvulas de escape | Memória: "These parts include a generation scavenger, a mark & sweep collectory with an incremental sweep phase, and a compactor." [10] Velocidade: "they do perform some optimizations on Smalltalk code which make them run many times faster than a naive bytecode interpreter." [10] Válvula de escape: "These features include support for calling C functions from within Smalltalk, accessing environment variables, and controlling various aspects of compilation and execution monitoring." [10] |

**Escala de evidência:** todas as células vêm do manual e da referência de
classes do GNU Smalltalk [10] [11], da página inicial do GNU [6] e das páginas
do Pharo [12] [13], lidas em 2026-12-02. O padrão ANSI e a documentação de
classes do Pharo não foram lidos. Treze das 25 células de conceito são "não
declarado pelas fontes oficiais".

**Percepções**

1. "In the Smalltalk language, everything is an object." [10] O manual acrescenta
   que classes, blocos e quadros de pilha também são objetos [10]. Nossa
   leitura: a linguagem dá ao estudante uma única ideia para aprender, o envio
   de mensagem, e constrói condições e laços sobre ela.
2. "Even if and while structures are implemented as methods sent to
   particular objects." [10] Nossa leitura: uma classe do usuário pode oferecer
   um método que se comporta como uma estrutura de controle, porque a linguagem
   não tem, nas páginas lidas, formas de instrução separadas para elas.
3. "At my heart, I am something like the goto instruction; my creation sets
   the label, and my methods do the jump." [11] Nossa leitura: o GNU Smalltalk
   oferece continuações como uma classe e constrói geradores sobre elas [10].
4. "Generators use continuations, but they shield the users from their
   complexity by presenting the same simple interface as streams." [10] Nossa
   leitura: uma biblioteca pode esconder um mecanismo de controle complexo
   atrás de uma interface comum.

**Use quando / evite quando:** use para scripts e tarefas sem interface
(headless), nas palavras do projeto: "An uncommon feature of it is that it is
well-versed to scripting tasks and headless processing." [6] O projeto não
declara nenhuma frase de quando evitar. O limite mais próximo com fonte é: "So,
GNU Smalltalk namespaces cannot yet solve 100% of the problem of clashes between
extensions to a class" [10]

## Fontes
1. Smalltalk-80: The Language. Goldberg, A. and Robson, D. Addison-Wesley, 1983. <https://archive.org/details/smalltalk-80> (acessado em 2026-11-06)
2. The Early History of Smalltalk. Alan C. Kay. ACM SIGPLAN Notices 28(3), 1993 (HOPL-II). <https://worrydream.com/EarlyHistoryOfSmalltalk/> (acessado em 2026-11-17)
3. The Best Ideas in Smalltalk. Dan Ingalls, OOPSLA 1997 keynote. <https://www.youtube.com/watch?v=SFU2bHuXnkk> (acessado em 2026-11-06)
4. The Best Ideas in Smalltalk (transcript). Dan Ingalls. <https://www.squeakfoundation.org/the-best-ideas-in-smalltalk> (acessado em 2026-11-06)
5. Squeak. Squeak Foundation. <https://squeak.org> (acessado em 2026-11-06)
6. GNU Smalltalk. GNU Project. <https://www.gnu.org/software/smalltalk/> (acessado em 2026-11-06; cópia arquivada: <https://web.archive.org/web/20261103070437/http://www.gnu.org/software/smalltalk/>, acessada em 2026-11-22)
7. Pharo. Pharo Project. <https://pharo.org> (acessado em 2026-11-06)
8. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-20)
9. Influence of Smalltalk. Wikipedia. <https://en.wikipedia.org/wiki/Smalltalk#Influence> (acessado em 2026-11-06)
10. GNU Smalltalk User's Guide. GNU Project. <https://web.archive.org/web/20250520190012/https://www.gnu.org/software/smalltalk/manual/gst.html> (cópia arquivada do manual em gnu.org, acessado em 2026-12-02)
11. GNU Smalltalk Library Reference, base classes. GNU Project. <https://web.archive.org/web/20240911190137/http://www.gnu.org/software/smalltalk/manual-base/gst-base.html> (cópia arquivada da referência em gnu.org, acessado em 2026-12-02)
12. About Pharo. Pharo Project. <https://pharo.org/about> (acessado em 2026-12-02)
13. Pharo license file. Pharo Project. <https://raw.githubusercontent.com/pharo-project/pharo/Pharo14/LICENSE> (acessado em 2026-12-02)
