---
source: languages/scala/README.md
source_sha: ae860beb85d6f084d2c48a63f13b1f51f8d896dc
---
# Scala

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** multiparadigma: funcional e orientado a objetos. Os autores
descrevem o Scala como uma linguagem que "fuses object-oriented and functional
programming in a statically typed programming language" [1]
(tradução livre: "funde a programação orientada a objetos e a funcional em uma linguagem de programação estaticamente tipada"). O Scala 3
Book diz que o Scala é "an object-oriented programming (OOP) language" e
"a functional programming (FP) language" [2]
(tradução livre: "uma linguagem de programação orientada a objetos (OOP)" e "uma linguagem de programação funcional (FP)").

Veja também: [paradigmas](../../docs/paradigms.md#functional)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
demais linguagens).

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | JDK 21, Scala 3.10.1 (`scalac`, `scala`) | ✅ |

## História
Martin Odersky e seu grupo na École Polytechnique Fédérale de Lausanne
(EPFL) projetaram o Scala. A página de história do projeto Scala diz: "Scala was
designed from 2001 by Martin Odersky and his group at EPFL in Lausanne,
Switzerland." [3] (tradução livre: "O Scala foi projetado a partir de 2001 por Martin Odersky e seu grupo na EPFL, em Lausanne, na Suíça.") Um primeiro lançamento público veio em 2003, e uma
versão redesenhada, o Scala 2.0, foi lançada em 2006 [3].

A linguagem tem como alvo a Java Virtual Machine (JVM): o código Scala executa na
JVM [2]. Os autores apresentam o objetivo da linguagem em seu artigo de visão geral:
o Scala é "aimed at the construction of components and component systems"
(tradução livre: "voltado à construção de componentes e de sistemas de componentes"),
e o artigo postula que uma linguagem pode oferecer suporte a componentes em larga escala
unificando e generalizando a programação orientada a objetos e a funcional [1].

O anúncio do Scala 3 data o primeiro commit do projeto Scala 3 em
2012-12-06 [4]. O projeto anunciou "Scala 3 is
finally out" (tradução livre: "O Scala 3 finalmente foi lançado") em 2021-05-14 [4]. O Scala 3.10.1, a versão usada aqui, foi
publicado em 2026-11-11 [5].

## Marcos
| Ano | Marco | Fonte |
|---|---|---|
| 2001 | Começa o projeto do Scala na EPFL | [3] |
| 2003 | Primeiro lançamento público | [3] |
| 2006 | Scala 2.0, uma versão redesenhada | [3] |
| 2012 | Primeiro commit do projeto Scala 3 (2012-12-06) | [4] |
| 2021 | Scala 3 anunciado como lançado (2021-05-14) | [4] |
| 2026 | Scala 3.10.1 publicado (2026-11-11), usado por `cli/` | [5] |

## Uso no mercado hoje
- Stack Overflow Developer Survey 2026: 2,2% de todos os respondentes (309 de
  14.099) são listados como usuários do Scala na pergunta sobre linguagens de programação, de script e de
  marcação [6].
- Índice TIOBE, novembro de 2026: o Scala está na posição 38, com uma taxa de
  0,34% [7].

## Importância antes e agora
Quando o Scala surgiu, seus autores se propuseram a unir a programação orientada a objetos e a
funcional em uma linguagem estaticamente tipada que executa na
JVM [1][2][3]. Hoje o projeto Scala continua a linguagem com lançamentos do Scala 3,
como o 3.10.1 [5]. Os números de mercado acima mostram uma linguagem usada
por uma pequena parcela dos desenvolvedores [6][7].

## Comparando as categorias
Existe apenas a `cli`. Ela tem um arquivo de código-fonte, `hello.scala`, que o compilador
do Scala 3 transforma em arquivos de classe da JVM, e o comando `scala` os executa.
Outra linguagem da JVM está em [Kotlin](../kotlin/README.md) e
[Java](../java/README.md).

## Por que não há versão desktop
Não há versão desktop porque este repositório cobre o Scala apenas com a
categoria `cli`. O escopo é uma escolha deste repositório, não um limite da
linguagem: o código Scala executa na JVM [2], e a pasta
[java/desktop-swing](../java/desktop-swing/) mostra um programa desktop
na mesma plataforma.

## Por que não há versão web
Não há versão web porque este repositório cobre o Scala apenas com a categoria `cli`.
O escopo é uma escolha deste repositório, não um limite da
linguagem: o código Scala executa na JVM [2], e a pasta [java/web](../java/web/)
mostra um programa web na mesma plataforma.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o Scala vêm do Scala 3 Book [9] e da Scala 3
Reference [10] em docs.scala-lang.org; quando uma página de referência é
renderizada por script, foi lido o código-fonte em Markdown da mesma página no
repositório do compilador. A especificação formal da linguagem não foi lida. A
[página de comparação](../../docs/expressiveness.md) coloca esta linguagem ao
lado das outras.

**Bom para:** sites com muito acesso e grandes conjuntos de dados. O Scala 3 Book diz: "the Scala language is used to power busy websites and analyze huge data sets." [9] Guia: [Back end web](../../docs/which-language.md#web-back-end), [Dados e estatística](../../docs/which-language.md#data-and-statistics).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "Scala was designed from 2001 by Martin Odersky and his group at EPFL in Lausanne, Switzerland." [8] "In 2006, a second, redesigned version was released as Scala v 2.0." [8] Projetistas: veja História [3]. Versão atual: "Scala Next currently 3.10.1" e "Scala LTS currently 3.9.0" [12]. Licença: Apache License, Version 2.0 [13]. Padrão: nenhum declarado; existe uma especificação separada, que não foi lida. |
| 2 | Nível de abstração | "Scala is considered a high-level language in at least two ways." [9] "First, like Java and many other modern languages, you don't deal with low-level concepts like pointers and memory management." [9] As variáveis podem ser mutáveis: "All the parameters of our example classes are defined as var fields, which means they are mutable" [9]. O trabalho sobre coleções inteiras está na biblioteca: "They all work in a functional style, meaning that they return a new collection with the modified results." [9] As páginas lidas não dizem se a linguagem separa expressões de instruções e não declaram leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "The essence of Scala is the fusion of functional programming and object-oriented programming in a typed setting" [9]. "Scala code runs on the Java Virtual Machine (JVM)" [9]; "native executables can be built with Scala Native and GraalVM" [9]. "Scala is a statically-typed language, but thanks to its type inference capabilities it feels dynamic." [9] "Scala is considered to be a strong, statically-typed language" [9], frase que o livro atribui a um autor citado. As páginas lidas não classificam a inferência como local ou global. |
| 5 | Onde é usada e por quê | "The name Scala comes from the word scalable, and true to that name, the Scala language is used to power busy websites and analyze huge data sets." [9] Veja também Importância antes e agora. |
| 7 | Ecossistema | "Install Scala with cs setup, the Scala installer powered by Coursier" [12]. As ferramentas de build são citadas no menu da documentação [9]; uma página sobre gerenciador de pacotes não foi lida. Governança: "The Scala community is moderated by the Moderation Team over all the official communication channels hosted by the Scala organisation." [14] |
| 8 | Valor didático | Nossa leitura: o livro prefere o Scala Future à Thread nativa do Java [9]. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | "Algebraic Data Types (ADTs) can be created with the enum construct" [9]. |
| E2 Extensão | Não declarado pelas fontes oficiais nas páginas lidas. |
| E3 Modelagem de domínio | Os tipos opacos dão "type abstraction without any overhead" [9]. |
| E4 Ocultação de informação | As unidades são o pacote, a classe com seu objeto companheiro e os apelidos de tipo opacos [9]. "A companion class or object can access the private members of its companion." [9] Uma representação pode ser ocultada: "The internal representations of ReadWrite and ReadOrWrite are identical, but this is not visible to the client" [10]. Uma lista completa de níveis de visibilidade não foi lida. |
| E5 Notação | "The extension method syntax can also be used to define operators." [10] Os métodos de coleção cobrem o trabalho sobre coleções inteiras [9]; não foram encontrados operadores sobre arranjos inteiros na linguagem. |
| E6 Concorrência | "When you want to write parallel and concurrent applications in Scala, you can use the native Java Thread—but the Scala Future offers a more high level and idiomatic approach, so it's preferred, and covered in this chapter." [9] Se o livro alerta sobre estado mutável combinado com futures: não declarado nas seções lidas. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário em tipos do usuário: sim [10]. Genéricos: sim, "Generic classes (or traits) take a type as a parameter within square brackets [...]." [9] Tipos de valor: não declarado pelas fontes oficiais para structs definidos pelo usuário; os tipos `AnyVal` e os tipos opacos são descritos [9]. |
| E7b Crescimento: regras de significado | Macros são nativas: "Multi-stage programming in Scala 3 uses quotes '{..} to delay, i.e., stage, execution of code and splices ${..} to evaluate and insert code into quotes." [10] "`inline` is a new soft modifier that guarantees that a definition will be inlined at the point of use." [10] As abstrações contextuais (givens, extension methods) são o outro mecanismo [9]. |
| E8 Preço e válvulas de escape | O que a segurança custa: não declarado pelas fontes oficiais em geral. Para a opção experimental de nulos explícitos: "The new type system is unsound with respect to null." [10] Válvula de escape: "You can use Java classes and libraries in your Scala applications, and you can use Scala code in your Java applications." [9] |

**Escala de evidência:** as células de texto de referência vêm do Scala 3 Book
[9], da Scala 3 Reference [10] e das páginas [8] [11] a [15], lidas em
2026-11-30; a especificação formal não foi lida. Oito das 25 células de
conceito são "não declarado pelas fontes oficiais".

**Percepções**

1. "Scala is a statically-typed language, but thanks to its type inference
   capabilities it feels dynamic." [9] Nossa leitura: um código Scala curto
   pode parecer tipado dinamicamente enquanto as verificações são estáticas.
2. "Implicit conversions are defined by given instances of the
   `scala.Conversion` class." [10] Nossa leitura: uma conversão é escrita como
   uma instância given nomeada, de modo que o código que a permite é simples de
   encontrar.
3. O capítulo de concorrência cita a thread do Java e o Future, e nenhum tipo
   de canal ou de STM [9].

**Use quando / evite quando:** use para "A programming language that
scales with you: from small scripts to large multiplatform applications." [15]
O projeto não declara nenhuma frase de quando evitar. O limite mais próximo com
fonte é o de uma opção experimental: "The new type system is unsound with
respect to null." [10]

## Fontes
1. An Overview of the Scala Programming Language, Second Edition. Martin Odersky et al. École Polytechnique Fédérale de Lausanne (EPFL), Technical Report LAMP-REPORT-2006-001. <https://www.scala-lang.org/docu/files/ScalaOverview.pdf> (acessado em 2026-11-11)
2. Scala 3 Book, "Scala features". Scala project. <https://docs.scala-lang.org/scala3/book/scala-features.html> (acessado em 2026-11-11)
3. Scala's Prehistory. Scala project (archived site). <https://www.scala-lang.org/old/node/239> (acessado em 2026-11-11)
4. Scala 3 is here! Anatolii Kmetiuk, Scala blog, 2021-05-14. <https://www.scala-lang.org/blog/2021/05/14/scala3-is-here.html> (acessado em 2026-11-11)
5. Release 3.10.1. scala/scala3. GitHub. <https://github.com/scala/scala3/releases/tag/3.10.1> (acessado em 2026-11-20)
6. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
7. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-11)
8. Scala's Prehistory. Scala project (old site). <https://www.scala-lang.org/old/node/239> (acessado em 2026-11-30)
9. Scala 3 Book (pages: Scala Features, Why Scala 3, Domain Modeling Tools, Collections Methods, Concurrency, Control Structures, Opaque Types and others). Scala project. <https://docs.scala-lang.org/scala3/book/introduction.html> (acessado em 2026-11-30)
10. Scala 3 Reference (pages: Extension Methods, Macros, Inline, Overload Resolution, Conversions, Opaque Types, Explicit Nulls and others). Scala project. <https://docs.scala-lang.org/scala3/reference/overview.html> (acessado em 2026-11-30)
11. An Overview of the Scala Programming Language, Second Edition. Martin Odersky et al. EPFL, LAMP-REPORT-2006-001. <https://www.scala-lang.org/docu/files/ScalaOverview.pdf> (acessado em 2026-11-30)
12. Download Scala. scala-lang.org. <https://www.scala-lang.org/download/> (acessado em 2026-11-30)
13. LICENSE of the Scala 3 compiler repository. <https://raw.githubusercontent.com/scala/scala3/main/LICENSE> (acessado em 2026-11-30)
14. Community. scala-lang.org. <https://www.scala-lang.org/community/> (acessado em 2026-11-30)
15. The Scala Programming Language (home page). scala-lang.org. <https://www.scala-lang.org/> (acessado em 2026-11-30)
