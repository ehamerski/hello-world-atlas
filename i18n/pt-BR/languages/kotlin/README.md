---
source: languages/kotlin/README.md
source_sha: b77a86ecf06d6a9d7d6f41e8a65cf6136e79a7a7
---
# Kotlin

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** multiparadigma, orientado a objetos e funcional. O FAQ do
Kotlin diz: "Kotlin has both object-oriented and functional constructs. You
can use it in both OO and FP styles, or mix elements of the two." [1]
(tradução livre: "Kotlin tem construções orientadas a objetos e funcionais.
Você pode usá-la nos estilos OO e FP, ou misturar elementos dos dois.")
Ela também é "statically typed" [1] (tradução livre: "de tipagem estática"):
o compilador verifica os tipos antes de o programa ser executado.

Veja também: [paradigmas](../../docs/paradigms.md#object-oriented) (como este
paradigma se compara aos outros) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
demais).

## Implementações
| Categoria | Pasta | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | JDK 21, `kotlinc` 2.4.21 | ✅ |
| desktop | [desktop/](desktop/) | Compose Multiplatform, Gradle | ✅ |
| web | [web/](web/) | Ktor (Netty), Gradle | ✅ |
| mobile (Android) | [mobile-android/](mobile-android/) | Jetpack Compose, Android Gradle plugin, emulador Android (x86_64) | ✅ |

## Histórico
A JetBrains, empresa que faz o IntelliJ IDEA, desenvolve o Kotlin [1][2]. O
FAQ do Kotlin diz: "The project started in 2010 and was open source from
very early on. The first official 1.0 release was in February 2016." [1]
(tradução livre: "O projeto começou em 2010 e teve código aberto desde muito
cedo. A primeira versão oficial 1.0 saiu em fevereiro de 2016.")

A JetBrains apresentou a linguagem em um post intitulado "Hello World",
escrito por Dmitry Jemerov: "Today at the JVM Language Summit, JetBrains is
unveiling the new project we've been working on for almost a year now. The
project is Kotlin, a new statically typed programming language for the JVM."
[2] (tradução livre: "Hoje, na JVM Language Summit, a JetBrains apresenta o
novo projeto em que trabalhamos há quase um ano. O projeto é o Kotlin, uma
nova linguagem de programação de tipagem estática para a JVM."). O post
informa o objetivo: "a language which is productive enough for today's
environment and at the same time simple enough for every programmer to
learn" (tradução livre: "uma linguagem produtiva o bastante para o ambiente
de hoje e, ao mesmo tempo, simples o bastante para que todo programador a
aprenda"), e promete que o compilador e as ferramentas seriam lançados "as
open-source under the Apache 2 license" (tradução livre: "como código aberto
sob a licença Apache 2") quando a linguagem chegasse à fase beta [2]. Ele
também diz: "since we're a development tools company, we're building
first-class IDE support for Kotlin in parallel with the language itself" [2]
(tradução livre: "como somos uma empresa de ferramentas de desenvolvimento,
estamos construindo suporte de primeira classe em IDE para o Kotlin em
paralelo com a própria linguagem").

O post da versão 1.0, de Andrey Breslav, define a linguagem como "a
pragmatic programming language for the JVM and Android that combines OO and
functional features and is focused on interoperability, safety, clarity,
and tooling support" [3] (tradução livre: "uma linguagem de programação
pragmática para a JVM e o Android, que combina recursos OO e funcionais e é
voltada a interoperabilidade, segurança, clareza e suporte de
ferramentas"). Ele acrescenta: "Being a general-purpose language, Kotlin
works everywhere where Java works: server-side applications, mobile
applications (Android), and desktop applications." [3] (tradução livre:
"Por ser uma linguagem de propósito geral, o Kotlin funciona em todo lugar
onde o Java funciona: aplicações do lado do servidor, aplicações móveis
(Android) e aplicações desktop.")

O Kotlin para a JVM "produces Java-compatible bytecode" [1] (tradução
livre: "produz bytecode compatível com Java"). É por isso que a pasta
[cli](cli/) termina com `java -jar`. O FAQ também diz que "Kotlin is 100%
interoperable with the Java programming language" [1] (tradução livre:
"Kotlin é 100% interoperável com a linguagem de programação Java"). As
pastas de [Java](../java/README.md) e estas pastas usam o mesmo JDK 21.

A mesma linguagem tem como alvo mais do que a JVM. O FAQ lista "the JVM,
Android, JavaScript, Wasm, and Native" [1] (tradução livre: "a JVM,
Android, JavaScript, Wasm e Native").

## Marcos
| Data | Marco | Fonte |
|---|---|---|
| 2010 | O projeto Kotlin começa na JetBrains | [1] |
| 2011-07 | A JetBrains apresenta o Kotlin na JVM Language Summit (o endereço do post traz o mês) | [2] |
| 2016-02 | Kotlin 1.0, a primeira versão oficial | [1][3] |
| 2017-05-17 | A equipe do Android anuncia "that we are officially adding support for the Kotlin programming language" (tradução livre: "que estamos adicionando oficialmente suporte à linguagem de programação Kotlin") | [4] |
| 2019-05-07 | Google I/O 2019: "Android development will become increasingly Kotlin-first" (tradução livre: "o desenvolvimento Android será cada vez mais Kotlin-first") | [5] |
| 2026-06-03 | Kotlin 2.4.0, a linha de versões deste repositório | [6] |
| 2026-10-08 | **Kotlin 2.4.21, a versão usada neste repositório** | [6] |

## Uso no mercado hoje
Cada número abaixo tem sua data e sua fonte. Eles mudam a cada ano.

- **Stack Overflow Developer Survey 2026:** 10,8% de todos os respondentes
  da pergunta sobre linguagens de programação usaram Kotlin (1.524 de
  14.099) [7].
- **Índice TIOBE, outubro de 2026:** Kotlin ocupa a 32ª posição, com uma
  avaliação de 0,48% [8].
- **Android (documentação do Kotlin, acessada em 2026-11-04):** "Over 50% of
  professional Android developers use Kotlin as their primary language,
  while only 30% use Java as their main language" (tradução livre: "Mais de
  50% dos desenvolvedores Android profissionais usam Kotlin como linguagem
  principal, enquanto apenas 30% usam Java como linguagem principal"), e
  "over 95% of the top thousand Android apps use Kotlin" (tradução livre:
  "mais de 95% dos mil principais aplicativos Android usam Kotlin") [9]. A
  página não informa o ano desses números. O Android Developers Blog
  informou "Over 50% of professional Android developers now use Kotlin" em
  maio de 2019 [5] (tradução livre: "Mais de 50% dos desenvolvedores
  Android profissionais agora usam Kotlin").

Os números vêm de medidas diferentes: uma pesquisa com desenvolvedores, um
índice e uma contagem de desenvolvedores e aplicativos Android. Eles não
são diretamente comparáveis.

## Importância antes e agora
- **Antes (2011):** a JetBrains buscava uma linguagem para a JVM que fosse
  "productive enough for today's environment" e "simple enough for every
  programmer to learn" [2] (tradução livre: "produtiva o bastante para o
  ambiente de hoje" e "simples o bastante para que todo programador a
  aprenda"). Na versão 1.0, em 2016, a interoperabilidade com Java era um
  foco declarado: "any Java library can be used in Kotlin, too; and vice
  versa" [3] (tradução livre: "qualquer biblioteca Java também pode ser
  usada em Kotlin, e vice-versa").
- **Android (2017–2019):** o Google adicionou suporte oficial ao Kotlin no
  Android em 2017 [4] e tornou o desenvolvimento Android Kotlin-first em
  2019 [5]. A documentação do Kotlin diz que o desenvolvimento Android é
  "Kotlin-first since Google I/O in 2019" [9] (tradução livre:
  "Kotlin-first desde a Google I/O de 2019").
- **Hoje (2026):** o Kotlin é usado por 10,8% dos respondentes do Stack
  Overflow em 2026 [7]. O framework de interface da JetBrains, o Compose
  Multiplatform, usa o Kotlin para criar "shared UIs across Android, iOS,
  desktop, and web" [10] (tradução livre: "interfaces compartilhadas entre
  Android, iOS, desktop e web"), e o Ktor é o framework da JetBrains para
  servidores e clientes em Kotlin [11]. As pastas [desktop](desktop/) e
  [web](web/) usam esses dois.
- **No ensino:** um Hello World em Kotlin é `fun main() { println("Hello,
  World!") }` [12]. Ele não precisa de classe, de `static` nem de array de
  argumentos, que o Java 21 exige (veja o [cli de Java](../java/cli/README.md#step-by-step-walkthrough)).

## Comparando as categorias
| | [cli](cli/) | [desktop](desktop/) | [web](web/) |
|---|---|---|---|
| Linhas de Kotlin (sem comentários, sem imports e sem linhas em branco) | 3 | 13 (8 são a autoverificação) | 10 |
| Biblioteca | nenhuma (`println`) | Compose Multiplatform 1.12.2 | Ktor 3.6.2 com o motor Netty |
| Ponto de entrada | `main` imprime e retorna | `main` → `application { Window { Text } }` | `main` → `embeddedServer(...).start(wait = true)` |
| Ferramenta de build | `kotlinc` | Gradle | Gradle |
| Saída da compilação (`build.sh`) | `build/hello.jar` | `build/classes/` (tarefa `classes` do Gradle) | `build/libs/hello-web-all.jar` |
| Como é executado | `java -jar` | `gradle run` | `java -jar`, atende até Ctrl+C |
| Saída | texto na saída padrão | uma janela nativa | HTML vindo do servidor |
| Instalação extra | o compilador (zip da JetBrains) | Gradle | Gradle |

O que permanece igual: toda versão da tabela é código Kotlin compilado para
bytecode da JVM e executado na JVM, e por isso toda pasta tem um `build.sh`.
Compare com as versões em [Python](../python/README.md), que não têm nenhum. O que
muda é qual código executa o laço principal. O cli executa `main` e
termina. Na versão desktop, o Compose aguarda eventos da janela até que
`exitApplication()` seja chamada. Na versão web, o Netty aguarda requisições
HTTP. O cli usa o compilador diretamente porque um único arquivo não
precisa de um projeto. As outras duas usam o Gradle porque precisam de
bibliotecas da internet, que o Gradle baixa.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos de Kotlin vêm da documentação do Kotlin [13]
(versão 2.4.21) e da especificação da linguagem
Kotlin [14]. A especificação é a versão 1.9-rfc+0.1 e diz que "is
still in progress and has experimental stability level", então as células que
se apoiam só nela dizem isso.  A
[página de comparação](../../docs/expressiveness.md) põe esta linguagem ao lado
das outras.

**Bom para:** back end, web no lado do cliente, Android e bibliotecas Multiplatform. O FAQ diz que Kotlin "can be used for any kind of development" e nomeia essas quatro áreas [13]. Guia: [Engenharia de software, do simples ao complexo](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Back end web](../../docs/which-language.md#web-back-end), [Aplicativos mobile e desktop](../../docs/which-language.md#mobile-and-desktop-apps).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "It's developed by JetBrains." [13] "The project started in 2010 and was open source from very early on. The first official 1.0 release was in February 2016." [13] Designers originais: ver Histórico [3]. Versão atual: 2.4.21, "published on October 8, 2026" [13]. Licença: "It is developed under the Apache 2.0 license" [13]. Padrão: nenhum declarado; a especificação do próprio projeto é experimental [14]. |
| 2 | Nível de abstração | Nas palavras da especificação: "Kotlin is a multiplatform, statically typed, general-purpose programming language." [14] Variáveis são mutáveis com `var` [13]. Uma expressão pode ser usada como instrução ou como expressão [14]. O trabalho com coleções inteiras está na biblioteca padrão: "The Kotlin standard library offers a broad variety of functions for performing operations on collections." [13] As páginas lidas não declaram leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "Kotlin has both object-oriented and functional constructs. You can use it in both OO and FP styles, or mix elements of the two." [13] "When targeting the JVM, Kotlin produces Java-compatible bytecode." [13] "Kotlin is an open-source statically typed programming language" [13]. As páginas lidas não usam a palavra "strong". Números: "Kotlin requires explicit conversions to avoid silent data loss and unexpected behavior." [13] Inferência: "Kotlin can infer the return type for single-expression functions" [13]. |
| 5 | Onde é usada e por quê | "Kotlin can be used for any kind of development, be it backend, client-side web, Android, or multiplatform library." [13] Ver também Importância antes e agora. |
| 7 | Ecossistema | "On the JVM side, the main build tools include Gradle and Maven." [13] As páginas lidas não nomeiam nenhum gerenciador de pacotes próprio do Kotlin. Governança: "All changes to the Kotlin Programming Language are overseen by the Lead Language Designer" [13]. |
| 8 | Valor didático | Não declarado pelas fontes oficiais nas páginas lidas. |
| 9 | Hello World | Implementações [cli](cli/), [desktop](desktop/), [mobile-android](mobile-android/) e [web](web/) (ver Implementações).  |

| Pergunta | Resposta |
|---|---|
| E1 Localidade |  "All direct subclasses of a sealed class are known at compile time." [13] |
| E2 Extensão | Não declarado pelas fontes oficiais nas páginas lidas. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais nas páginas lidas. |
| E4 Ocultação de informação | As unidades são o arquivo, o pacote e o módulo [13]. "There are four visibility modifiers in Kotlin: private, protected, internal, and public. The default visibility is public." [13] Uma declaração privada "will only be visible inside the file that contains the declaration", e uma internal é "visible everywhere in the same module" [13]. |
| E5 Notação | "Kotlin allows you to provide custom implementations for the predefined set of operators on types." [13]  Nenhum operador de array elemento a elemento foi encontrado. |
| E6 Concorrência | Corrotinas sobre threads: "While the suspend keyword is part of the core Kotlin language, most coroutine features are available through the kotlinx.coroutines library." [13] A especificação diz: "Kotlin Core does not specify the semantics of the code running in concurrent environments." [14] Estado nomeado e concorrência se combinam; a documentação avisa: "It presents all the usual parallelism problems." [13]  |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre tipos do usuário: sim, mas com "predefined symbolic representation" [13], então sem símbolos novos. Genéricos: sim [13]. Tipos de valor: não declarado pelas fontes oficiais em geral; as value classes inline envolvem um único valor [13]. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macro ou de extensão de sintaxe é declarado nas páginas lidas. Ferramentas próximas: convenções de operadores [13] e o symbol processing, "a framework for Kotlin source code generation" [13]. |
| E8 Preço e válvulas de escape | Custos declarados: apagamento de tipos, então "there is no general way to check whether an instance of a generic type was created with certain type arguments at runtime" [13]. Saídas de emergência: a conversão insegura, "If a cast fails with the as operator, a ClassCastException is thrown at runtime." [13], e chamadas para Java, em que "Any reference in Java may be null" [13]. |

**Escala de evidência:** as células de texto de referência vêm de [13] (Kotlin
2.4.21, lido em 2026-11-30) e [14] (especificação 1.9-rfc+0.1). Oito das 25
células de conceitos são "não declarado pelas fontes oficiais".

**Percepções**

1. Tipos selados fecham o conjunto de casos em tempo de compilação [13].
2. A referência da linguagem deixa o modelo de concorrência para a plataforma
   e uma biblioteca [13] [14]. 
3. "These operators have predefined symbolic representation (like + or *) and
   precedence." [13] Nossa leitura: tipos do usuário podem usar `+` e `*`  mas
   não podem introduzir novos símbolos de operador.
4. A garantia de nulidade do Kotlin termina na fronteira com Java: "Any reference in Java
   may be null, which makes Kotlin's requirements of strict null-safety
   impractical for objects coming from Java." [13]

**Use quando / evite quando:** use para o desenvolvimento do dia a dia na JVM
e além: "One of the main ideas behind Kotlin is being pragmatic, i.e.,
being a programming language useful for day-to-day development" [14]. Evite
depender da especificação formal: ela "has experimental stability level"
[14]. O projeto não declara nenhuma frase de quando evitar; este é o limite
mais próximo com fonte.

## Fontes

1. Kotlin FAQ. JetBrains. <https://kotlinlang.org/docs/faq.html> (acessado em 2026-11-04)
2. Hello World. Dmitry Jemerov, The JetBrains Blog, 2011. <https://blog.jetbrains.com/kotlin/2011/07/hello-world-2/> (acessado em 2026-11-04)
3. Kotlin 1.0 Released: Pragmatic Language for the JVM and Android. Andrey Breslav, The JetBrains Blog, 2016. <https://blog.jetbrains.com/kotlin/2016/02/kotlin-1-0-released-pragmatic-language-for-jvm-and-android/> (acessado em 2026-11-04)
4. Android Announces Support for Kotlin. Android Developers Blog, 2017-05-17. <https://android-developers.googleblog.com/2017/05/android-announces-support-for-kotlin.html> (acessado em 2026-11-04)
5. Google I/O 2019: Empowering developers to build the best experiences on Android + Play. Android Developers Blog, 2019-05-07. <https://android-developers.googleblog.com/2019/05/google-io-2019-empowering-developers-to-build-experiences-on-Android-Play.html> (acessado em 2026-11-04)
6. Kotlin releases. JetBrains. <https://kotlinlang.org/docs/releases.html> (acessado em 2026-11-04)
7. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (acessado em 2026-11-04)
8. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-04)
9. Android overview. JetBrains (Kotlin documentation). <https://kotlinlang.org/docs/android-overview.html> (acessado em 2026-11-04)
10. Compose Multiplatform. JetBrains. <https://kotlinlang.org/compose-multiplatform/> (acessado em 2026-11-04)
11. Ktor. JetBrains. <https://ktor.io/> (acessado em 2026-11-04)
12. Kotlin command-line compiler. JetBrains. <https://kotlinlang.org/docs/command-line.html> (acessado em 2026-11-04)
13. Kotlin documentation (páginas: FAQ, Data classes, Sealed classes and interfaces, Lambdas, Coroutines basics, Shared mutable state and concurrency, Operator overloading, Visibility modifiers, Numbers, Arrays, Sequences e outras). JetBrains. <https://kotlinlang.org/docs/> (acessado em 2026-11-30)
14. Kotlin language specification, version 1.9-rfc+0.1 (experimental). JetBrains. <https://kotlinlang.org/spec/> (acessado em 2026-11-30)
