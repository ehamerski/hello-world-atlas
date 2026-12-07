---
source: languages/swift/README.md
source_sha: 1375f79d884778c398c6e303bd9d2d9c6c6eef34
---
# Swift

> Parte de [Hello World em várias linguagens](../../README.md)

O Swift é "a safe and fast programming language that combines the best in
modern language thinking with wisdom from a diverse open source
community" [11] (tradução livre: "uma linguagem de programação segura e
rápida, que combina o melhor do pensamento moderno sobre linguagens com a
sabedoria de uma comunidade diversa de código aberto"). A Apple o apresentou
em 2014 como "Swift, a powerful new programming language" [1] (tradução
livre: "Swift, uma nova e poderosa linguagem de programação") e o tornou
código aberto em 2015 [2].

## História e marcos

Chris Lattner "started work on the Swift Programming Language … in July of
2010" (tradução livre: "iniciou o trabalho na linguagem de programação Swift
… em julho de 2010"), e "it became a major focus for the Apple Developer
Tools group in July 2013" [3] (tradução livre: "ela se tornou um foco
importante do grupo Apple Developer Tools em julho de 2013"). Ele trabalhou
na Apple "from July 2005 to January 2017" [3] (tradução livre: "de julho de
2005 a janeiro de 2017"). O Swift extrai "ideas from Objective-C, Rust,
Haskell, Ruby, Python, C#, CLU, and far too many others to list" [3]
(tradução livre: "ideias do Objective-C, Rust, Haskell, Ruby, Python, C#,
CLU e de muitas outras linguagens, demais para listar").

As datas das versões numeradas até a 6.0 são os títulos de versão do
CHANGELOG do Swift [4]. A partir da 6.1, o CHANGELOG não tem datas; por isso,
as datas são as das publicações de lançamento em swift.org.

| Data | Marco |
|---|---|
| 2014-06-02 | A Apple anuncia o Swift com o iOS 8 SDK [1] |
| 2014-09-15 | Swift 1.0 (Xcode 6.0) [4] |
| 2015-09-17 | Swift 2.0 (Xcode 7.0): tratamento de erros (`throw`, `catch`), a instrução `guard`, verificação de disponibilidade com `#available` [4] |
| 2015-12-03 | O Swift passa a ser código aberto sob a licença Apache 2.0 com exceção para a biblioteca de runtime, para as plataformas Apple e para o Linux; o Swift.org é lançado [2] |
| 2016-09-13 | Swift 3.0 (Xcode 8.0): as APIs do Objective-C são importadas com nomes no estilo do Swift (SE-0005) [4] |
| 2017-09-19 | Swift 4.0 (Xcode 9.0) [4] |
| 2019-03-25 | Swift 5.0 (Xcode 10.2): estabilidade da ABI, de modo que o runtime do Swift acompanha os sistemas operacionais da Apple [5]; o tipo `Result` (SE-0235) [4] |
| 2021-09-20 | Swift 5.5 (Xcode 13.0): async/await (SE-0296) e actors (SE-0306) [4] |
| 2023-09-18 | Swift 5.9 (Xcode 15.0): "a new macro system" (tradução livre: "um novo sistema de macros") [4] |
| 2024-09-17 | Swift 6.0 (Xcode 16.0): o modo de linguagem Swift 6, que "prevents the risk of data races at compile time" (tradução livre: "evita o risco de condições de corrida de dados em tempo de compilação") [4] |
| 2025-03-31 | Swift 6.1: package traits [6] |
| 2025-09-15 | Swift 6.2: `InlineArray`, "a new fixed-size array with inline storage" (tradução livre: "um novo array de tamanho fixo com armazenamento embutido") [7] |
| 2026-03-24 | Swift 6.3: o atributo `@c` expõe funções e enumerações do Swift para o C [8] |
| 2026-09-15 | Swift 6.4: o Swift Build é o sistema de compilação padrão do Swift Package Manager [9] |

Em 2026-11-20, a versão mais recente no GitHub era `swift-6.4.2-RELEASE`,
publicada em 2026-10-30 [10].

## Projeto e paradigmas

O livro do Swift lista como a linguagem "defines away large classes of common
programming errors" [11] (tradução livre: "elimina por definição grandes
classes de erros comuns de programação"):

- "Variables are always initialized before use." (tradução livre: "As variáveis sempre são inicializadas antes do uso.")
- "Array indices are checked for out-of-bounds errors." (tradução livre: "Os índices de array são verificados quanto a erros de limite.")
- "Integers are checked for overflow." (tradução livre: "Os inteiros são verificados quanto a estouro.")
- "Optionals ensure that `nil` values are handled explicitly." (tradução livre: "Os opcionais garantem que os valores `nil` sejam tratados de forma explícita.")
- "Memory is managed automatically." (tradução livre: "A memória é gerenciada automaticamente.")
- "Error handling allows controlled recovery from unexpected failures." (tradução livre: "O tratamento de erros permite a recuperação controlada de falhas inesperadas.")

O Swift tem "powerful features like type inference and pattern matching" [11]
(tradução livre: "recursos poderosos, como inferência de tipos e
correspondência de padrões"), e "Swift code is compiled and optimized to get
the most out of modern hardware" [11] (tradução livre: "o código Swift é
compilado e otimizado para extrair o máximo do hardware moderno"). O anúncio
da Apple em 2015 o descreve como uma linguagem que combina "the performance
and efficiency of compiled languages with the simplicity and interactivity of
popular scripting languages" [2] (tradução livre: "o desempenho e a
eficiência das linguagens compiladas com a simplicidade e a interatividade
das linguagens de script populares").

## Uso no mercado hoje
Cada número abaixo tem data e fonte. Eles mudam a cada ano.

- **Stack Overflow Developer Survey 2026:** 5,9% de todos os respondentes da
  pergunta sobre linguagens de programação usaram Swift (831 de 14.099) [13].
- **Índice TIOBE, novembro de 2026:** o Swift é o nº 18, com taxa de 0,89% [14].

Além das plataformas Apple, a versão de código aberto oferece suporte ao
Linux [2], e o Swift.org descreve o objetivo "to create the best available
language for uses ranging from systems programming to mobile and desktop
apps, scaling up to highly distributed cloud services" [12] (tradução livre:
"de criar a melhor linguagem disponível para usos que vão da programação de
sistemas a aplicativos móveis e desktop, escalando até serviços de nuvem
altamente distribuídos"). No servidor, o [Vapor] "provides a safe, performant
and easy to use foundation to build HTTP servers, backends and APIs in Swift"
[15] (tradução livre: "oferece uma base segura, de alto desempenho e fácil de
usar para construir servidores HTTP, back-ends e APIs em Swift").

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Swift 6 (swiftc) | ✅ |
| desktop | [desktop/](desktop/) | SwiftUI + AppKit | ✅ |
| web | [web/](web/) | Vapor 4 | ✅ |
| mobile-ios | [mobile-ios/](mobile-ios/) | SwiftUI + iOS Simulator (Xcode completo) | ✅ |

Os programas desktop e mobile-ios compartilham o mesmo código SwiftUI `View`.
As diferenças estão na plataforma: uma janela do macOS (desktop) e um app iOS
em tela cheia que exige o Xcode completo e um iOS Simulator (mobile-ios).
As Command Line Tools sozinhas compilam apenas a versão para macOS.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos de Swift vêm de The Swift Programming Language
[16] (o livro, atualizado para o Swift 6.4), das páginas do swift.org [17] [18],
de uma proposta do Swift Evolution [19] e da documentação do gerenciador de
pacotes [20]. Os documentos descrevem o Swift 6.4.
A [página de comparação](../../docs/expressiveness.md) põe esta linguagem ao
lado das outras.

**Bom para:** programação de sistemas, aplicativos mobile e desktop e serviços de nuvem. A página About Swift diz que Swift é "Suitable for everything from systems programming, through mobile and desktop apps, to cloud services." [17] Guia: [Aplicativos mobile e desktop](../../docs/which-language.md#mobile-and-desktop-apps), [Sistemas e embarcados](../../docs/which-language.md#systems-and-embedded).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Criador e ano da primeira versão: não declarados pelo livro nem pelas páginas do swift.org lidas; ver História para os anúncios datados [1][3]. Versão atual: 6.4.3 [17]; "Swift 6.4 ... Released 2026-09-15" [18]. Licença: "Apache License Version 2.0" com uma exceção de biblioteca de runtime [21]. Padrão: nenhum declarado; o livro é a referência da linguagem e a linguagem evolui por meio de propostas [18]. |
| 2 | Nível de abstração | Nas palavras do livro: "Swift code is compiled and optimized to get the most out of modern hardware." [16] Variáveis são valores nomeados: "You declare constants with the let keyword and variables with the var keyword." [16] Instruções e expressões são separadas: "Simple statements are the most common and consist of either an expression or a declaration." [16] O trabalho com coleções inteiras está na biblioteca: "Functional programming patterns, e.g., map and filter" [17]. As páginas lidas não declaram leis algébricas. |
| 3 | Paradigmas, execução, tipagem | As páginas não nomeiam uma lista de paradigmas; descrevem estruturas com métodos, closures, genéricos, padrões funcionais e classes com herança [17]. Compilada [16]. "This kind of checking makes Swift a type-safe language." [16] "Values of one type are never implicitly converted to another type." [16] O livro não usa a palavra "strongly". Inferência: "Swift can almost always infer the type to be used for that constant or variable" [16] (nossa leitura: local). |
| 5 | Onde é usada e por quê | "Suitable for everything from systems programming, through mobile and desktop apps, to cloud services." [17] Ver também Importância antes e agora. |
| 7 | Ecossistema | "The Swift Package Manager lets you share your code as a package, depend on and use other shared packages, as well as build, test, document, and run your code." [20] Governança: "Swift is growing and evolving, guided by a community-driven process referred to as the Swift evolution process." [18] |
| 8 | Valor didático | Não declarado pelas fontes oficiais nas páginas lidas. |
| 9 | Hello World | Implementações [cli](cli/), [desktop](desktop/), [mobile-ios](mobile-ios/) e [web](web/) (ver Implementações).  |

| Pergunta | Resposta |
|---|---|
| E1 Localidade |  "Enumerations similar to these are known as discriminated unions, tagged unions, or variants in other programming languages." [16] |
| E2 Extensão | Não declarado pelas fontes oficiais nas páginas lidas. |
| E3 Modelagem de domínio |  A proposta diz: "An instance of a noncopyable type always has unique ownership, unlike normal Swift types which can be freely copied." [19] |
| E4 Ocultação de informação | "Swift's access control model is based on the concept of modules, source files, and packages." [16] "Swift provides six different access levels for entities within your code." [16]: open, public, package, internal, `fileprivate` e private. "This feature enables you to hide the implementation details of your code, and to specify a preferred interface through which that code can be accessed and used." [16] |
| E5 Notação | "Swift makes it easy to provide tailored implementations of these operators and to determine exactly what their behavior should be for each type you create." [16] Operadores personalizados com símbolos próprios podem ser declarados [16].  |
| E6 Concorrência | "Swift has built-in support for writing asynchronous and parallel code in a structured way." [16] O livro diz: "When you use the language-level support for concurrency, Swift detects and prevents data races, and most data races produce a compile-time error." [16] Ele também diz que algumas corridas "can't be detected until your code is running" [16].  |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre tipos do usuário: sim, incluindo novos símbolos de operador [16]. Genéricos: sim [16]. Tipos de valor: sim, "All structures and enumerations are value types in Swift." [16] Os tipos básicos são tipos de biblioteca que você pode estender: "named types, defined and implemented in the Swift standard library using structures" [16]. |
| E7b Crescimento: regras de significado | Macros: "Macros transform your source code when you compile it, letting you avoid writing repetitive code by hand." [16] "Swift has two kinds of macros", independentes (freestanding) e anexadas (attached) [16], e "Expanding a macro is always an additive operation" [16]. |
| E8 Preço e válvulas de escape | "By default, Swift prevents unsafe behavior from happening in your code." [16] Saídas de emergência: "unsafe unowned references for cases where you need to disable runtime safety checks" [16], e ponteiros inseguros nos pontos de chamada [16]. Modificadores de propriedade como `borrowing` e `consuming` "impact only the relative efficiency of particular usage patterns, not correctness" [16]. |

**Escala de evidência:** as células de texto de referência vêm de [16] (livro do
Swift 6.4), [17], [18], [19] e [21] (lidos em 2026-11-30), e [20] (lido em 2026-12-07). Oito das 25
células de conceitos são "não declarado pelas fontes oficiais".

**Percepções**

1. "Values of one type are never implicitly converted to another type." [16]
    O livro também lista algumas conversões de ponteiro no ponto de chamada,
   então a regra tem uma exceção estreita [16].
2. Tipos não copiáveis têm propriedade única: "An instance of a noncopyable type always has unique ownership, unlike normal Swift types which can be freely copied." [19] Nossa leitura: é a mesma ideia da verificação de movimentação do Rust, mas aqui é opcional por tipo.
3. O livro descreve uma verificação em tempo de compilação para corridas de dados [16], e diz que algumas corridas "can't be detected until your code is running" [16].
4. "Error handling in Swift doesn't involve unwinding the call stack" [16]:
   uma diferença de custo declarada em relação às exceções de outras linguagens.

**Use quando / evite quando:** use quando você quer uma linguagem ao mesmo
tempo acessível e rápida: "Swift is a general-purpose programming language
that's approachable for newcomers and powerful for experts. It is fast,
modern, safe, and a joy to write." [17] Evite para código que precisa alcançar
os frameworks da Apple a partir de outras plataformas: o runtime do Objective-C "is required
to access Apple platform frameworks such as UIKit and AppKit", e "On other
platforms, such as Linux, no Objective-C runtime is present" [17]. O
projeto não declara nenhuma frase de quando evitar; este é o limite mais
próximo com fonte.

## Fontes

1. Apple Releases iOS 8 SDK With Over 4,000 New APIs. Apple Inc., press release, 2014-06-02. <https://www.apple.com/newsroom/2014/06/02Apple-Releases-iOS-8-SDK-With-Over-4-000-New-APIs/> (acessado em 2026-11-20)
2. Apple Releases Swift as Open Source. Apple Inc., press release, 2015-12-03. <https://www.apple.com/newsroom/2015/12/03Apple-Releases-Swift-as-Open-Source/> (acessado em 2026-11-20)
3. Chris Lattner's Homepage. Chris Lattner. <https://nondot.org/sabre/> (acessado em 2026-11-20)
4. Swift CHANGELOG. The Swift Project on GitHub. <https://github.com/swiftlang/swift/blob/main/CHANGELOG.md> (acessado em 2026-11-20)
5. Swift 5 Released! Swift.org, 2019-03-25. <https://www.swift.org/blog/swift-5-released/> (acessado em 2026-11-20)
6. Swift 6.1 Released. Swift.org, 2025-03-31. <https://www.swift.org/blog/swift-6.1-released/> (acessado em 2026-11-20)
7. Swift 6.2 Released. Swift.org, 2025-09-15. <https://www.swift.org/blog/swift-6.2-released/> (acessado em 2026-11-20)
8. Swift 6.3 Released. Swift.org, 2026-03-24. <https://www.swift.org/blog/swift-6.3-released/> (acessado em 2026-11-20)
9. Swift 6.4 Released. Swift.org, 2026-09-15. <https://www.swift.org/blog/swift-6.4-released/> (acessado em 2026-11-20)
10. Releases. The Swift Project on GitHub. <https://github.com/swiftlang/swift/releases> (acessado em 2026-11-20)
11. The Swift Programming Language, "About Swift". Swift.org. <https://docs.swift.org/latest/documentation/the-swift-programming-language/aboutswift/> (acessado em 2026-11-20)
12. Swift on Server. Swift.org. <https://www.swift.org/documentation/server/> (acessado em 2026-11-20)
13. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
14. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-20)
15. Vapor. Vapor.codes. <https://vapor.codes/> (acessado em 2026-11-20)
16. The Swift Programming Language (livro para o Swift 6.4). The Swift Project, swift.org. <https://docs.swift.org/swift-book/documentation/the-swift-programming-language/> (acessado em 2026-11-30)
17. About Swift. The Swift Project, swift.org. <https://www.swift.org/about/> (acessado em 2026-11-30)
18. Swift Evolution. The Swift Project, swift.org. <https://www.swift.org/swift-evolution/> (acessado em 2026-11-30)
19. Swift Evolution proposal SE-0390: Noncopyable structs and enums. The Swift Project (GitHub). <https://github.com/swiftlang/swift-evolution/tree/main/proposals> (acessado em 2026-11-30)
20. Swift Package Manager documentation. The Swift Project, swift.org. <https://docs.swift.org/latest/documentation/packagemanagerdocs/> (acessado em 2026-12-07)
21. Swift compiler license file. The Swift Project (GitHub). <https://raw.githubusercontent.com/swiftlang/swift/main/LICENSE.txt> (acessado em 2026-11-30)

[Vapor]: https://vapor.codes/
