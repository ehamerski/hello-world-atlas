---
source: languages/racket/README.md
source_sha: 57f9fe1d5d9586f4b3524024e4b0780243f74f00
---
# Racket

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** funcional [3][4], com uma biblioteca de classes e objetos [4].
A página inicial diz "While Racket is a functional language, it has offered a
sub-language of classes and objects, mixins and traits, from the beginning" [4]
(tradução livre: "Embora o Racket seja uma linguagem funcional, ele oferece, desde o início, uma sublinguagem de classes e objetos, mixins e traits"),
e o Racket Manifesto descreve o projeto como aquele que faz do Racket "a
programming language for creating new programming languages" [1]
(tradução livre: "uma linguagem de programação para criar novas linguagens de programação").

Veja também: [paradigmas](../../docs/paradigms.md#functional)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
demais linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Racket 9.3 CS (Minimal Racket, `racket hello.rkt`) | ✅ |

## História

O Racket começou como PLT Scheme. Os autores do Racket Manifesto escrevem que, em
1995, "set out to create an outreach project for novice programmers" [1]
(tradução livre: "decidiram criar um projeto de difusão para programadores iniciantes").
Eles constataram que ninguém conseguia ensinar Scheme em uma hora e, em seguida, concentrar-se na essência
da programação; por isso, decidiram construir uma linguagem de ensino própria e um ambiente de
programação pedagógico, e usar o Scheme para construir ambos [1]. O
projeto foi um projeto Scheme desde o início: o Racket Guide
chama o Racket de "a dialect of Lisp and a descendant of Scheme" [3]
(tradução livre: "um dialeto de Lisp e um descendente de Scheme"), e o artigo sobre a história
dos macros diz que o Racket, "then called PLT Scheme", estava "firmly in
the Scheme camp" [5] (tradução livre: "então chamado de PLT Scheme", estava "firmemente no campo do Scheme").

Com o tempo, a equipe adaptou o Scheme às suas necessidades. Ela construiu um sistema de extensão de sintaxe
sobre os macros do Scheme, acrescentou mecanismos para abstrações seguras e
transformou recursos do sistema operacional em construções da linguagem [1]. Em 2010,
o dialeto havia "evolved so much" (tradução livre: "evoluído tanto") que a equipe o renomeou para Racket [1]. O
anúncio, publicado em 2010-06-07, diz que o Racket, "formerly PLT Scheme, is
a product of over 15 years of development" (tradução livre: "anteriormente PLT Scheme, é
fruto de mais de 15 anos de desenvolvimento") e que o novo nome reflete a
visão de que este é o início de sua evolução [2]. A página inicial
observa que a IDE, o DrRacket, é a sucessora do DrScheme [4].

A implementação de referência tem duas variantes. A variante CS, construída sobre o Chez
Scheme como seu compilador e sistema de runtime principais, é a padrão desde o
Racket 8.0 [6]. Este repositório usa o Racket 9.3, lançado em agosto de 2026 [7][11].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1995 | O projeto PLT começa: uma linguagem e um ambiente de ensino construídos com o Scheme | [1] |
| 2010-06-07 | O PLT Scheme é renomeado para Racket | [2] |
| 2015 | O Racket Manifesto enuncia os princípios dos 20 anos de desenvolvimento | [1] |
| 2021 | Racket 8.0: a variante CS (Chez Scheme) torna-se a implementação padrão | [6][13] |
| 2026-08 | Racket 9.3, a versão usada aqui | [7][11] |

## Uso no mercado hoje

- Índice TIOBE, novembro de 2026: o Racket não consta entre os 50 primeiros, e a
  lista das posições 51 a 100 não o menciona [8].
- Stack Overflow Developer Survey 2026: o Racket não está entre as 51 respostas
  da pergunta sobre linguagens de programação, de script e de marcação [9].

Portanto, por essas medidas, o Racket é uma linguagem de nicho. Sua página inicial lista
programas de educação (Program by Design, Bootstrap) e uma escola de verão
entre as atividades da comunidade [4].

## Importância antes e agora

Quando o projeto começou, em 1995, seu propósito era o ensino: uma linguagem e um
ambiente feitos para iniciantes, e não uma ferramenta poderosa para profissionais [1].
O projeto cresceu então até se tornar o que seus autores chamam de linguagem para construir linguagens. Um
programador escreve cada módulo na linguagem que lhe convém, e cada uma dessas
linguagens é construída com o sistema de macros do Racket [1][4].

Hoje o Racket é uma linguagem madura e de uso geral, com IDE própria, o DrRacket,
um toolkit de GUI, um servidor web e um sistema de pacotes [4]. Sua
página inicial ainda lista programas de ensino entre as atividades do projeto [4].

## Comparando as categorias

Apenas a categoria `cli` está implementada. O programa é um arquivo com uma
expressão. O comando `racket hello.rkt` carrega o módulo, compila-o em memória e
o executa, portanto não há etapa de compilação [10]. A implementação `cli` usa o Minimal
Racket, a menor distribuição oficial, que "includes just enough of
Racket that you can use `raco pkg` to install more" [11]
(tradução livre: "inclui apenas o suficiente do Racket para que seja possível usar `raco pkg` para instalar mais").

## Por que não há versão desktop nem web

Este repositório inclui apenas a categoria `cli` para o Racket; uma versão desktop
ou web não está incluída. A instalação usada aqui é o Minimal
Racket, e essa distribuição não tem biblioteca gráfica: o comando `racket -l
racket/gui/base` falha nela com "cannot open module file", porque o toolkit
de GUI está no pacote separado `gui-lib` [12]. A distribuição completa
acrescenta o DrRacket e mais bibliotecas [11]; portanto, um programa desktop ou web
exigiria essa instalação maior. A categoria `cli` executa do início ao fim
com a distribuição mínima.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos vêm do Racket Guide, do Racket Reference, do Typed
Racket Guide e das páginas do projeto, todos lidos em 2026-11-30 (o cabeçalho
da documentação mostra a versão 9.3). Apenas alguns capítulos foram lidos, então
"não declarado" significa "não encontrado nas páginas lidas". A
[página de comparação](../../docs/expressiveness.md) põe esta linguagem ao lado
das outras.

**Bom para:** extensibilidade da linguagem e linguagens específicas de domínio construídas como bibliotecas, nas palavras do projeto: "Racket supports language extensibility to an unequaled degree." [2] O projeto também se chama "a mature and stable product" com bibliotecas "covering the full range from web server apps to mathematics and scientific simulation software". [4] Guia: [Matemática e física](../../docs/which-language.md#math-and-physics).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Os criadores não são declarados como pessoas. As linhas de autoria do manual dizem "Matthew Flatt" e "and PLT" [14], e o anúncio de 2010 diz "PLT is happy to announce the release of Racket" [2]. Um ano de primeira versão não é declarado pelas fontes oficiais; o mesmo post diz "Racket, formerly PLT Scheme, is a product of over 15 years of development." [2] Versão atual na data de leitura: "Version 9.3 (August 2026)" [15]. Licença: "Racket is primarily distributed under the Apache License, version 2.0 and the MIT License, at your option." [16] Padrão: não declarado pelas fontes oficiais. Racket é "a dialect of Lisp and a descendant of Scheme" [3]. |
| 2 | Nível de abstração | O Guide diz: "Racket is a programming language—a dialect of Lisp and a descendant of Scheme" [3]. Variáveis podem ser atribuídas: "Using set!, a program can change the value associated with an existing top-level variable:" [17]. A iteração funciona sobre coleções inteiras: "Lists, vectors, strings, byte strings, input ports, and hash tables can all be used as sequences" [30]. A Math Library oferece "a rich collection of whole-array operations" [24]. A compilação fica escondida do programador: "Every definition or expression to be evaluated by Racket is compiled to an internal bytecode format, although “bytecode” may actually be native machine code." [23] Separação entre instrução e expressão e leis algébricas: não declaradas pelas fontes oficiais (pesquisados a visão geral de sintaxe do Guide [31] e o Evaluation Model [17]). |
| 3 | Paradigmas, execução, tipagem | O projeto diz que é "a family of programming languages—variants of Racket" [3]. Execução: "In interactive mode, this compilation occurs automatically and on-the-fly." [23] O núcleo é "racket, the core compiler, interpreter, and run-time system" [3]. A implementação Chez Scheme usa "Chez Scheme as its core virtual machine" [23], e a implementação BC é "further compiled to native code via a just-in-time or JIT compiler" [23]. Verificação: a linguagem base é verificada em tempo de execução, e o anúncio de 2010 diz "Best of all, you start without writing down types." [2] O Typed Racket é separado: "Typed Racket is Racket’s gradually-typed sister language which allows the incremental addition of statically-checked type annotations." [25] Força: o Typed Racket "provides strong Deep type guarantees by default, but offers two weaker options as well: Shallow and Optional types" [27]; a palavra "strong" para a linguagem base não é declarada pelas fontes oficiais. Inferência de tipos para a linguagem base: não declarada pelas fontes oficiais. |
| 5 | Onde é usada e por quê | "Racket is a mature and stable product." [4] "Racket includes a rich set of libraries, covering the full range from web server apps to mathematics and scientific simulation software." [4] "Racket is the first language to support higher-order software contracts and safe gradual typing." [4] |
| 7 | Ecossistema | "The Racket package manager lets you install new libraries and collections, and the Racket package catalog helps other Racket programmers find libraries that you make available." [33] "The racket/base library is much smaller than the racket library and will typically load faster." [14] Uma página de governança não foi lida. |
| 8 | Valor didático | Nossa leitura: o estudante vê que uma linguagem pode definir seus próprios laços e sua própria sintaxe, porque "the point of macros is to let you add syntactic forms that some other language designer might not approve." [21] O estudante também vê que os tipos são opcionais, e que acrescentá-los pelo Typed Racket traz uma fronteira de contrato com um custo [27]. |
| 9 | Hello World | Implementação [cli](cli/) (ver Implementações). Sem implementação desktop ou web: ver Por que não há versão desktop nem web. |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais. Pesquisados: tipos de estrutura [18], interfaces genéricas [20] e correspondência de padrões [38]. Eles descrevem como definir tipos e métodos, e não dizem nada sobre quais arquivos mudam quando se acrescenta um caso ou uma operação. |
| E2 Extensão | Não declarado pelas fontes oficiais. Uma interface genérica "allows per-type methods to be associated with generic functions." [20] Se um caso ausente é capturado antes da execução não é declarado para a linguagem base. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais para a linguagem base. No Typed Racket: "Sometimes a value can be one of several types. To specify this, we can use a union type, written with the type constructor U." [26] Na linguagem base um subtipo de estrutura "inherits the fields of its supertype" [18], e `match` "Finds the first pat that matches the result of" uma expressão [38]. |
| E4 Ocultação de informação | A unidade é o módulo: "By default, all of a module’s definitions are private to the module. The provide form specifies definitions to be made available where the module is required." [22] Uma representação pode ser escondida: "If the accessors and mutators of a structure type are kept private to a module, then no other module can rely on the representation of the type’s instances." [18] Tipos de estrutura são "by default opaque" [18]. Um contrato pode guardar a fronteira: "Programmers specify the behavior of a module’s exports via (provide (contract-out ....)) or (require (contract-in ...)), and the contract system enforces those constraints." [34] |
| E5 Notação | "Variants of for accumulate iteration results in different ways, but they all have the same syntactic shape." [30] Arrays inteiros: [24]. Nomes: "Racket’s syntax for identifiers is especially liberal." [31] Operadores definidos pelo usuário sobre tipos do usuário: não declarados pelas fontes oficiais. |
| E6 Concorrência | "Racket supports multiple threads of evaluation. Threads run concurrently, in the sense that one thread can preempt another without its cooperation." [17] "A channel both synchronizes a pair of threads and passes a value from one to the other." [37] Semáforos: "Semaphores facilitate synchronized access to an arbitrary shared resource." [35] Para paralelismo, "places can communicate only through message passing—using the place-channel-put and place-channel-get functions on a limited set of values—which helps ensure the safety and independence of parallel computations." [32] As threads compartilham estado: "The expressions all share the same objects and top-level variables, so that they can communicate through shared state" [17]. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre tipos do usuário: não declarados pelas fontes oficiais. Genéricos: sim, no Typed Racket: "This allows the definition of functions that use parametric polymorphism." [26] Interfaces genéricas: sim [20]. Tipos de valor: não declarados pelas fontes oficiais. Novas palavras que se parecem com primitivas: sim, por macros [21]. |
| E7b Crescimento: regras de significado | "A pattern-based macro replaces any code that matches a pattern to an expansion that uses parts of the original syntax that match parts of the pattern." [21] Uma nova linguagem pode ser uma biblioteca: "making up a new language is as easy as writing a new library." [2] |
| E8 Preço e válvulas de escape | As verificações são o padrão: "All functions and forms provided by racket/base and racket check their arguments to ensure that the arguments conform to contracts and other constraints." [28] Saída de emergência: "Functions provided by racket/unsafe/ops are unsafe. They have certain constraints, but the constraints are not checked, which allows the system to generate and execute faster code." [28] Código externo: "The ffi/unsafe library enables the direct use of C-based APIs within Racket programs—without writing any new C code." [29] Custos: ao misturar código tipado e não tipado, "These contracts can, however, have a non-trivial performance impact." [27] "Using set! to mutate a variable can lead to bad performance." [23] |

**Escala de evidência:** todas as células vêm da documentação oficial do Racket
e das páginas do projeto [14] [3] [2] [4], versão 9.3, lidas em 2026-11-30. Oito
das 25 células de conceitos são "não declarado pelas fontes oficiais". E1, E2 e
E3 não têm resposta direta nas páginas lidas.

**Percepções**

1. A linguagem base e o Typed Racket são duas linguagens com uma fronteira de
   contrato entre elas. "Typed Racket is Racket’s gradually-typed sister
   language which allows the incremental addition of statically-checked type
   annotations." [25] Misturá-las tem um custo: "These contracts can, however,
   have a non-trivial performance impact." [27] Nossa leitura: tipos soma e
   polimorfismo paramétrico aparecem apenas na linguagem tipada nas células de
   conceitos. No Racket simples, estruturas e `match` fazem esse trabalho.
2. Um Hello World esconde que o Racket tem mais de uma implementação. "Every
   definition or expression to be evaluated by Racket is compiled to an
   internal bytecode format, although “bytecode” may actually be native
   machine code." [23] A mesma página diz "In general, Racket programs should
   run the same in all variants."
3. Um módulo pode esconder uma representação pela escolha das exportações, não
   por uma palavra-chave no tipo [18] [22].
4. Continuações de primeira classe estão no núcleo: "The call/cc binding is an alias
   for call-with-current-continuation." [19] Nossa leitura: continuações e
   macros são os dois conceitos da impressão digital que um Hello World nunca
   mostra.

**Use quando / evite quando:** use quando você quer estender a linguagem,
nas palavras do projeto: "Racket supports language extensibility to an
unequaled degree." [2] O projeto não declara nenhuma frase de quando evitar. O
limite mais próximo com fonte é o custo de misturar código tipado e não tipado: "These contracts
can, however, have a non-trivial performance impact." [27]

## Fontes

1. The Racket Manifesto. Matthias Felleisen, Robert Bruce Findler, Matthew Flatt, Shriram Krishnamurthi, Eli Barzilay, Jay McCarthy, Sam Tobin-Hochstadt. SNAPL 2015. <https://www2.ccs.neu.edu/racket/pubs/manifesto.pdf> (acessado em 2026-11-12)
2. Racket. Eli Barzilay. Racket blog, 2010-06-07. <https://blog.racket-lang.org/2010/06/racket.html> (acessado em 2026-11-12)
3. The Racket Guide, chapter 1 "Welcome to Racket". Racket project. <https://docs.racket-lang.org/guide/intro.html> (acessado em 2026-11-12)
4. Racket, the Programming Language (home page). Racket project. <https://racket-lang.org/> (acessado em 2026-11-12)
5. From Macros to DSLs: The Evolution of Racket. Ryan Culpepper, Matthias Felleisen, Matthew Flatt, Shriram Krishnamurthi. SNAPL 2019. <https://www2.ccs.neu.edu/racket/pubs/snapl19-cffk.pdf> (acessado em 2026-11-12)
6. The Racket Reference, section "Implementations". Racket project. <https://docs.racket-lang.org/reference/implementations.html> (acessado em 2026-11-12)
7. Racket v9.3 release announcement. Racket blog, August 2026. <https://blog.racket-lang.org/2026/08/racket-v9-3.html> (acessado em 2026-11-12)
8. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-12)
9. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
10. The Racket Guide, section 6.1 "Module Basics". Racket project. <https://docs.racket-lang.org/guide/module-basics.html> (acessado em 2026-11-12)
11. Racket v9.3 download page (Minimal Racket and full distribution). Racket project. <https://download.racket-lang.org/releases/9.3/> (acessado em 2026-11-12)
12. The Racket Graphical Interface Toolkit (package `gui-lib`). Racket project. <https://docs.racket-lang.org/gui/> (acessado em 2026-11-12)
13. Racket v8.0. Racket blog, 2021-02-13. <https://blog.racket-lang.org/2021/02/racket-v8-0.html> (acessado em 2026-11-20)
14. The Racket Reference (página inicial, lista de capítulos). Racket project. <https://docs.racket-lang.org/reference/index.html> (acessado em 2026-11-30)
15. Racket Download (página de versão). Racket project. <https://download.racket-lang.org/> (acessado em 2026-11-30)
16. Racket: Software License. Racket project. <https://download.racket-lang.org/license.html> (acessado em 2026-11-30)
17. The Racket Reference, 1.1 Evaluation Model. Racket project. <https://docs.racket-lang.org/reference/eval-model.html> (acessado em 2026-11-30)
18. The Racket Guide, 5 Programmer-Defined Datatypes. Racket project. <https://docs.racket-lang.org/guide/define-struct.html> (acessado em 2026-11-30)
19. The Racket Reference, 10.4 Continuations. Racket project. <https://docs.racket-lang.org/reference/cont.html> (acessado em 2026-11-30)
20. The Racket Reference, 5.4 Generic Interfaces. Racket project. <https://docs.racket-lang.org/reference/struct-generics.html> (acessado em 2026-11-30)
21. The Racket Guide, 16.1 Pattern-Based Macros. Racket project. <https://docs.racket-lang.org/guide/pattern-macros.html> (acessado em 2026-11-30)
22. The Racket Guide, 6.5 Exports: provide. Racket project. <https://docs.racket-lang.org/guide/module-provide.html> (acessado em 2026-11-30)
23. The Racket Guide, 19 Performance. Racket project. <https://docs.racket-lang.org/guide/performance.html> (acessado em 2026-11-30)
24. Math Library, 6 Arrays. Racket project. <https://docs.racket-lang.org/math/array.html> (acessado em 2026-11-30)
25. Typed Racket Guide (página inicial). Racket project. <https://docs.racket-lang.org/ts-guide/index.html> (acessado em 2026-11-30)
26. Typed Racket Guide, 4 Types in Typed Racket. Racket project. <https://docs.racket-lang.org/ts-guide/types.html> (acessado em 2026-11-30)
27. Typed Racket Guide, Typed-Untyped Interaction. Racket project. <https://docs.racket-lang.org/ts-guide/typed-untyped-interaction.html> (acessado em 2026-11-30)
28. The Racket Reference, 17 Unsafe Operations. Racket project. <https://docs.racket-lang.org/reference/unsafe.html> (acessado em 2026-11-30)
29. The Racket Foreign Interface. Racket project. <https://docs.racket-lang.org/foreign/index.html> (acessado em 2026-11-30)
30. The Racket Guide, 11 Iterations and Comprehensions. Racket project. <https://docs.racket-lang.org/guide/for.html> (acessado em 2026-11-30)
31. The Racket Guide, 2 Racket Essentials, Syntax Overview. Racket project. <https://docs.racket-lang.org/guide/syntax-overview.html> (acessado em 2026-11-30)
32. The Racket Guide, 20 Parallelism. Racket project. <https://docs.racket-lang.org/guide/parallelism.html> (acessado em 2026-11-30)
33. Package Management in Racket. Racket project. <https://docs.racket-lang.org/pkg/index.html> (acessado em 2026-11-30)
34. The Racket Guide, 7 Contracts. Racket project. <https://docs.racket-lang.org/guide/contracts.html> (acessado em 2026-11-30)
35. The Racket Guide, 18 Concurrency and Synchronization. Racket project. <https://docs.racket-lang.org/guide/concurrency.html> (acessado em 2026-11-30)
36. The Racket Reference, 11 Concurrency and Parallelism. Racket project. <https://docs.racket-lang.org/reference/concurrency.html> (acessado em 2026-11-30)
37. The Racket Reference, 11.2.2 Channels. Racket project. <https://docs.racket-lang.org/reference/channel.html> (acessado em 2026-11-30)
38. The Racket Reference, 9 Pattern Matching. Racket project. <https://docs.racket-lang.org/reference/match.html> (acessado em 2026-11-30)
