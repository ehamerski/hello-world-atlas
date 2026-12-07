---
source: languages/dart/README.md
source_sha: e3caf8f70c64bb6bd54990cfb80f60d39fd7acc8
---
# Dart

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** orientado a objetos [1]

Veja também: [paradigmas](../../docs/paradigms.md#object-oriented)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
demais linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Dart SDK | ✅ |
| desktop | [desktop/](desktop/) | Flutter 3.47.9 (macOS) | ✅ |
| web | [web/](web/) | `dart:io` HttpServer | ✅ |
| mobile | [mobile-flutter/](mobile-flutter/) | Flutter 3.47.9 (Android) | ✅ |

## História

Lars Bak, da equipe do Dart no Google, apresentou uma versão preliminar do Dart em 2011-10-10, como uma linguagem baseada em classes e com tipagem opcional para a criação de aplicações web [2]. Seus objetivos de projeto declarados eram uma linguagem estruturada e, ao mesmo tempo, flexível para a programação web, que parecesse familiar e executasse com alto desempenho em todos os navegadores web modernos [2]. A primeira versão estável, o Dart 1.0, foi publicada em 2013-11-14 [4].

O Dart também é a linguagem do Flutter, o toolkit de interface de usuário do Google para criar apps móveis, web, desktop e embarcados a partir de uma única base de código [5]. O Dart 2 foi anunciado em 2018-02-22 como uma reformulação da linguagem, otimizada para o desenvolvimento no lado do cliente, para web e dispositivos móveis, com tipagem forte entre os novos recursos [6]. O Dart 2.0 foi lançado em 2018-08-07 [3].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 2011 | Versão preliminar do Dart apresentada (2011-10-10) | [2] |
| 2013 | Dart 1.0 lançado (2013-11-14) | [4] |
| 2018 | Dart 2 anunciado (2018-02-22); Dart 2.0 lançado (2018-08-07) | [6], [3] |
| 2021 | O Dart 2.12 ativa a null safety sólida por padrão (2021-03-03) | [3] |
| 2023 | Dart 3.0 lançado (2023-05-10) com records, patterns e modificadores de classe | [7] |

## Uso no mercado hoje

Cada número abaixo tem data e fonte. Eles mudam todo mês.

- **Índice TIOBE, novembro de 2026:** o Dart é o nº 20, com taxa de 0,74% [8].
- **Índice PYPL, novembro de 2026:** o Dart é o nº 20, com participação de 0,49% [9].

## Importância antes e agora

O Dart foi apresentado em 2011 como uma linguagem para a programação web estruturada que executa em todos os navegadores web modernos [2]. Hoje, a página inicial do Flutter descreve o Flutter como "powered by Dart, a language optimized for fast apps on any platform" [5] (tradução livre: "movido pelo Dart, uma linguagem otimizada para apps rápidos em qualquer plataforma").

## Comparando as categorias

A versão cli (`dart hello.dart`) executa diretamente na VM do Dart e usa apenas `dart:core`. A versão web usa `dart:io`, que oferece recursos de rede, incluindo suporte a servidor HTTP. Ambas usam o mesmo Dart SDK e o mesmo modelo de compilação: o comando `dart` compila para um formato intermediário (kernel) e o executa na VM. Nenhuma das versões exige uma etapa de compilação separada nem pacotes de terceiros.

A versão mobile (`mobile-flutter`) é diferente. Ela é um app Flutter e,
por isso, precisa do Flutter SDK e do Android SDK, e o `build.sh` empacota o
app em um APK para Android [11]. O código Dart continua sendo da mesma
linguagem. A tela é construída com widgets do Flutter (`MaterialApp`,
`Scaffold`, `Text`) em vez de uma linha de saída ou de uma resposta HTTP.

A versão desktop (`desktop`) é o mesmo tipo de app Flutter, compilado para uma
janela nativa do macOS em vez de um APK. Ela precisa do Xcode, que o comando
`flutter build macos` chama [12]. A pasta contém apenas o projeto para macOS,
portanto só executa em um Mac. O Flutter também pode ter como alvo o Windows e o
Linux [10], mas esses alvos exigem pastas de projeto e toolchains próprias (o
Visual Studio no Windows [13] e os pacotes de desenvolvimento GTK no Linux [14]),
que são descritas no [README do desktop](desktop/README.md#platform-notes) e não
verificadas. O Flutter está abandonando gradualmente os Macs Intel, por isso a
pasta desktop fixa o Flutter 3.47.9 [15].

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos de Dart vêm das páginas da linguagem e da visão
geral em dart.dev [16] a [32], [36] e [38], dos arquivos do SDK [33] [34], da
página da especificação da linguagem [35] e do anúncio de 2011 [2]. A
referência da API não foi lida, então "não declarado" significa "não
encontrado nas páginas lidas". A
[página de comparação](../../docs/expressiveness.md) põe esta linguagem ao lado
das outras.

**Bom para:** aplicativos cliente para celular, desktop e web, nas palavras do projeto "a client-optimized language for developing fast apps on any platform" [16]. Guia: [Aplicativos mobile e desktop](../../docs/which-language.md#mobile-and-desktop-apps).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "By Lars Bak, Software Engineer, Dart Team" [2], que escreveu: "Today we are introducing an early preview of Dart, a class-based optionally typed programming language for building web applications." [2] O SDK estável na data de leitura é o 3.14.2 [33]. Licença: o arquivo de licença do SDK diz "Redistribution and use in source and binary forms, with or without modification, are permitted provided that the following conditions are met:" [34] Padrão: "The Dart 3 language specification is in progress and not yet up to date for the current release and language features." [35] Ver História [2]. |
| 2 | Nível de abstração | "Managing memory: Dart uses a managed memory model, where unused memory is reclaimed by a garbage collector (GC)." [16] Variáveis podem ser reatribuídas: "If you never intend to change a variable, use final or const, either instead of var or in addition to a type." [22] A linguagem nomeia instruções e expressões como categorias separadas: "Patterns are a syntactic category in the Dart language, like statements and expressions." [38] Operadores sobre coleções inteiras e leis para raciocinar sobre programas: não declarados pelas fontes oficiais. |
| 3 | Paradigmas, execução, tipagem | "Dart is an object-oriented language with classes and mixin-based inheritance." [1] "Dart includes both a Dart VM with just-in-time (JIT) compilation and an ahead-of-time (AOT) compiler for producing machine code." [16] "Its web compilers translate Dart into JavaScript or WebAssembly." [16] "Although most type checks in Dart are static (compile-time), some type checks are dynamic (runtime)." [16] "Dart is strongly typed, type annotations are optional because Dart can infer types." [17] "The analyzer can infer types for fields, methods, local variables, and most generic type arguments." [18] |
| 5 | Onde é usada e por quê | "Dart is a client-optimized language for developing fast apps on any platform." [16] "Dart also forms the foundation of Flutter." [16] Números de adoção: ver Uso no mercado hoje [8] [9]. |
| 7 | Ecossistema | "To get Dart packages, you use the pub package manager." [32] "The Dart team supports only the latest stable release of the SDK." [37] |
| 8 | Valor didático | Nossa leitura: o estudante vê que todo programa Dart roda dentro de um isolate, uma unidade com memória própria e laço de eventos próprio [23], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | Implementações [cli](cli/), [desktop](desktop/), [web](web/) e [mobile-flutter](mobile-flutter/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como uma contagem de arquivos editados. Pesquisadas as páginas de classes e de modificadores de classe. Classes seladas são nomeadas como mecanismo: "This allows you to create a switch over those subtypes that is statically ensured to be exhaustive." [19] |
| E2 Extensão | "Exhaustiveness checking is a feature that reports a compile-time error if it's possible for a value to enter a switch but not match any of the cases." [28] Para classes seladas: "This allows the compiler to alert you when a switch does not exhaustively handle all possible subtypes in its cases" [19]. |
| E3 Modelagem de domínio | As variantes são declaradas com o modificador sealed: "To create a known, enumerable set of subtypes, use the sealed modifier." [19] Registros: "Records are an anonymous, immutable, aggregate type." [20] "Dart has built-in sound null safety. This means values can't be null unless you say they can." [16] |
| E4 Ocultação de informação | A unidade é a biblioteca: "Libraries not only provide APIs, but are a unit of privacy: identifiers that start with an underscore (_) are visible only inside the library." [24] "Dart uses underscores instead of access modifier keywords like public, protected, or private." [24] |
| E5 Notação | Operadores sobre arrays inteiros: não declarados pelas fontes oficiais; pesquisadas a visão geral, o tour da linguagem e a página de tipos embutidos. Usuários podem definir operadores: "Most operators are instance methods with special names. Dart allows you to define operators with the following names:" [25] "Extensions can define not just methods, but also other members such as getter, setters, and operators." [36] |
| E6 Concorrência | "Instead of threads, all Dart code runs inside isolates." [23] "Isolates can only communicate to each other via message passing." [23] "No shared state between isolates means concurrency complexities like mutexes or locks and data races won't occur in Dart." [23] A página acrescenta: "That said, isolates don't prevent race conditions all together." [23] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: sim [25]. Genéricos: "Generics let you share a single interface and implementation between many types, while still taking advantage of static analysis." [26] Tipos de valor: não declarado pelas fontes oficiais; o mais próximo é "Records are real values; you can store them in variables, nest them, pass them to and from functions, and store them in data structures such as lists, maps, and sets." [20] Palavras do usuário se parecem com as embutidas: "Extension methods add functionality to existing libraries." [36] |
| E7b Crescimento: regras de significado | Macros: não declarado pelas fontes oficiais; pesquisadas todas as páginas da linguagem listadas acima em busca de "macro". |
| E8 Preço e válvulas de escape | "Short-lived isolates are convenient to use, but require performance overhead to spawn new isolates and to copy objects from one isolate to another." [23] Saídas de emergência: "The Dart typing system is also flexible, allowing the use of a dynamic type combined with runtime checks, which can be useful during experimentation or for code that needs to be especially dynamic." [16] "Dart mobile, command-line, and server apps running on the Dart Native platform can use the dart:ffi library to call native C APIs, and to read, write, allocate, and deallocate native memory." [30] |

**Escala de evidência:** cada célula vem das páginas de dart.dev [16] a [32],
[36] e [38], dos arquivos do SDK [33] [34], da página da especificação [35] e
do anúncio de 2011 [2], lidos em 2026-12-01. A referência da API não foi lida.
Onze das 25 células de conceitos são "não declarado pelas fontes oficiais".

**Percepções**

1. "Instead of threads, all Dart code runs inside isolates." [23] A página
   explica o motivo: "shared-state concurrency is error prone and can lead to
   complicated code." [23] Nossa leitura: a concorrência em Dart é, antes de
   tudo, troca de mensagens, então quem conhece threads e locks encontra um
   modelo diferente.
2. "To create a known, enumerable set of subtypes, use the sealed modifier."
   [19] Combinada com a verificação de exaustividade [28], nossa leitura é que
   um caso esquecido em um switch sobre uma classe selada é um erro de tempo
   de compilação, não uma surpresa em tempo de execução.
3. "Although most type checks in Dart are static (compile-time), some type
   checks are dynamic (runtime)." [16] Nossa leitura: Dart mistura os dois,
   então a palavra "estática" sozinha não a descreve.
4. "Dart uses underscores instead of access modifier keywords like public,
   protected, or private." [24] Nossa leitura: a privacidade é por biblioteca,
   não por classe.

**Use quando / evite quando:** use para aplicativos cliente, nas palavras do
projeto: "Dart is a client-optimized language for developing fast apps on any
platform." [16] O projeto não declara nenhuma frase de quando evitar. O limite
mais próximo com fonte é uma nota de plataforma: "Only the Dart Native platform implements
isolates." [23]

## Fontes

1. Classes. Dart Team, Google. <https://dart.dev/language/classes> (acessado em 2026-11-20)
2. Dart: a language for structured web programming. Lars Bak, Google Code Blog, 2011-10-10. <https://web.archive.org/web/20121114043040/http://googlecode.blogspot.com/2011/10/dart-language-for-structured-web.html> (cópia arquivada da postagem do blog, acessada em 2026-11-17)
3. Dart SDK changelog. Dart Team, Google. <https://github.com/dart-lang/sdk/blob/main/CHANGELOG.md> (acessado em 2026-11-20)
4. Dart 1.0: A stable SDK for structured web apps. Lars Bak, Dart News & Updates, 2013-11-14. <https://news.dartlang.org/2013/11/dart-10-stable-sdk-for-structured-web.html> (acessado em 2026-11-17)
5. Flutter - Build apps for any screen. Google. <https://flutter.dev> (acessado em 2026-11-20)
6. Announcing Dart 2: Optimized for Client-Side Development. Anders Thorhauge Sandholm, The Dart Blog, 2018-02-22. <https://dart.dev/blog/announcing-dart-2-optimized-for-client-side-development> (acessado em 2026-11-17)
7. Announcing Dart 3. Michael Thomsen, The Dart Blog, 2023-05-10. <https://dart.dev/blog/announcing-dart-3> (acessado em 2026-11-17)
8. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-20)
9. PYPL PopularitY of Programming Language index, November 2026. Pierre Carbonnelle. <https://pypl.github.io/PYPL.html> (acessado em 2026-11-20)
10. Desktop support for Flutter. Flutter Team, Google. <https://docs.flutter.dev/platform-integration/desktop> (acessado em 2026-11-20)
11. Build and release an Android app. Flutter Team, Google. <https://docs.flutter.dev/deployment/android> (acessado em 2026-11-12)
12. Set up macOS development. Flutter Team, Google. <https://docs.flutter.dev/platform-integration/macos/setup> (acessado em 2026-11-20)
13. Set up Windows development. Flutter Team, Google. <https://docs.flutter.dev/platform-integration/windows/setup> (acessado em 2026-11-20)
14. Set up Linux development. Flutter Team, Google. <https://docs.flutter.dev/platform-integration/linux/setup> (acessado em 2026-11-20)
15. Build and release a macOS app. Flutter Team, Google. <https://docs.flutter.dev/platform-integration/macos/building> (acessado em 2026-11-25)
16. Introduction to Dart. Dart Team, Google. <https://dart.dev/overview> (acessado em 2026-12-01)
17. Dart language tour. Dart Team, Google. <https://dart.dev/language> (acessado em 2026-12-01)
18. The Dart type system. Dart Team, Google. <https://dart.dev/language/type-system> (acessado em 2026-12-01)
19. Class modifiers. Dart Team, Google. <https://dart.dev/language/class-modifiers> (acessado em 2026-12-01)
20. Records. Dart Team, Google. <https://dart.dev/language/records> (acessado em 2026-12-01)
21. Functions. Dart Team, Google. <https://dart.dev/language/functions> (acessado em 2026-12-01)
22. Variables. Dart Team, Google. <https://dart.dev/language/variables> (acessado em 2026-12-01)
23. Concurrency in Dart. Dart Team, Google. <https://dart.dev/language/concurrency> (acessado em 2026-12-01)
24. Libraries and imports. Dart Team, Google. <https://dart.dev/language/libraries> (acessado em 2026-12-01)
25. Methods. Dart Team, Google. <https://dart.dev/language/methods> (acessado em 2026-12-01)
26. Generics. Dart Team, Google. <https://dart.dev/language/generics> (acessado em 2026-12-01)
27. Error handling. Dart Team, Google. <https://dart.dev/language/error-handling> (acessado em 2026-12-01)
28. Branches. Dart Team, Google. <https://dart.dev/language/branches> (acessado em 2026-12-01)
29. Built-in types. Dart Team, Google. <https://dart.dev/language/built-in-types> (acessado em 2026-12-01)
30. C interop using dart:ffi. Dart Team, Google. <https://dart.dev/interop/c-interop> (acessado em 2026-12-01)
31. Extension types. Dart Team, Google. <https://dart.dev/language/extension-types> (acessado em 2026-12-01)
32. How to use packages. Dart Team, Google. <https://dart.dev/tools/pub/packages> (acessado em 2026-12-01)
33. Dart SDK stable channel VERSION file (versão 3.14.2, datada de 2026-12-01). Dart Team, Google. <https://storage.googleapis.com/dart-archive/channels/stable/release/latest/VERSION> (acessado em 2026-12-01)
34. Dart SDK LICENSE. Dart project authors. <https://raw.githubusercontent.com/dart-lang/sdk/main/LICENSE> (acessado em 2026-12-01)
35. Dart language specification. Dart Team, Google. <https://dart.dev/resources/language/spec> (acessado em 2026-12-01)
36. Extension methods. Dart Team, Google. <https://dart.dev/language/extension-methods> (acessado em 2026-12-01)
37. Get the Dart SDK. Dart Team, Google. <https://dart.dev/get-dart> (acessado em 2026-12-01)
38. Patterns. Dart Team, Google. <https://dart.dev/language/patterns> (acessado em 2026-12-01)
