---
source: languages/visual-basic/README.md
source_sha: d86938a4146f70ab022992f513350c7f0e1f77e2
---
# Visual Basic (VB.NET)

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** orientado a objetos e imperativo (o VB.NET executa no runtime do .NET) [1].

> Esta pasta trata do VB.NET no .NET 10 SDK (`cli`, `desktop` e `web`). O IDE do Visual
> Basic 6.0 não tem mais suporte e o runtime do VB6 tem suporte somente no
> Windows [3]; por isso, o VB6 aparece na história abaixo e não é compilado aqui.

Veja também: [paradigmas](../../docs/paradigms.md#object-oriented)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
demais linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | .NET 10 SDK (`dotnet`), VB.NET | ✅ |
| desktop | [desktop/](desktop/) | .NET 10 SDK, Avalonia 12 em VB.NET | ✅ |
| web | [web/](web/) | .NET 10 SDK, ASP.NET Core minimal API em VB.NET | ✅ |

## História

O Visual Basic é uma linguagem e um ambiente de desenvolvimento da Microsoft.
Bill Gates demonstrou o Visual Basic 1.0 no Windows World, em Atlanta, em 20 de
maio de 1991 [4]. Sua última versão clássica, o Visual Basic 6.0 (VB6),
executava no Windows. O suporte ao IDE do Visual Basic 6.0 terminou em
2008-04-08; o runtime do VB6 ainda tem suporte nas versões do Windows que têm
suporte [3].

O Visual Studio .NET 2002 trouxe a primeira versão do Visual Basic .NET [2].
O VB.NET executa no .NET, e esta pasta implementa o VB.NET, não o VB6.

Hoje, a versão atual é o Visual Basic 17.13, com o Visual Studio 2026 [2].
Em 2020, a equipe do .NET escreveu: "Going forward, we do not plan to evolve Visual
Basic as a language" [6] (tradução livre: "Daqui em diante, não planejamos
evoluir o Visual Basic como linguagem"). A estratégia de linguagens da
Microsoft diz que o Visual Basic "will generally adopt a consumption-only approach and avoid new syntax" e
"won't be extended to new workloads" [5] (tradução livre: "em geral adotará uma
abordagem somente de consumo e evitará nova sintaxe" e "não será estendido a novas cargas de trabalho").

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1991 | Bill Gates demonstra o Visual Basic 1.0 no Windows World (20 de maio) | [4] |
| 2002 | Visual Studio .NET 2002: a primeira versão do Visual Basic .NET | [2] |
| 2008 | O suporte ao IDE do Visual Basic 6.0 termina (8 de abril) | [3] |
| 2020 | A equipe do .NET declara que não planeja evoluir o Visual Basic como linguagem | [6] |
| 2026 | Visual Basic 17.13, a versão atual, com o Visual Studio 2026 | [2] |

## Uso no mercado hoje

Cada número abaixo tem data e fonte. Eles mudam a cada ano.

- **Índice TIOBE, novembro de 2026:** "Visual Basic" é o nº 9, com taxa de
  1,88% (−1,43% em relação a um ano antes); era o nº 7 em novembro de 2025 [10].
  O TIOBE conta o Visual Basic .NET sob o nome "Visual Basic" e lista o
  "Classic Visual Basic" separadamente, no nº 22, com 0,69% [10].
- **Stack Overflow Developer Survey 2026:** 4,0% de todos os respondentes (557 de
  14.099) usaram "Visual Basic (.Net)", e 3,9% (552) usaram VBA [11].

Os dois números medem coisas diferentes: o TIOBE conta resultados de
mecanismos de busca, e a pesquisa do Stack Overflow conta os desenvolvedores
que a responderam. O ecossistema .NET ao qual o VB.NET pertence é descrito na
[visão geral do C#](../csharp/README.md).

## Importância antes e agora

O VB.NET é orientado a objetos: uma classe pode herdar de outra com a instrução
`Inherits` [7]. O .NET SDK que compila os programas desta pasta executa em
macOS, Linux e Windows [8].

## Comparando as categorias

`cli` é um programa de console que usa `Console.WriteLine`. `desktop` abre uma janela do Avalonia
(`hello-desktop-vb.vbproj`). `web` é uma minimal API
do ASP.NET Core que responde a `GET /` com o texto. As três compartilham o .NET SDK, mas diferem nos
arquivos de projeto: `vbcli.vbproj` usa `Microsoft.NET.Sdk`, e `vbweb.vbproj` usa
`Microsoft.NET.Sdk.Web`.

## Por que a versão desktop usa o Avalonia

O WinForms, a biblioteca de GUI dos programas desktop em VB.NET, está documentado como uma
biblioteca do Windows [9]; por isso, ele não pode executar na máquina de desenvolvimento macOS. O `desktop` usa
o Avalonia no lugar, o toolkit também usado pelo [C# desktop](../csharp/desktop/README.md). A
documentação do Avalonia diz para escrever a UI "in C# or F# with XAML" [12] (tradução livre: "em C# ou F# com XAML") e não cita o Visual
Basic; assim, esta pasta funciona, mas não é uma linguagem do Avalonia documentada oficialmente.
A estratégia da Microsoft diz que é "unlikely that support for new workloads, such as web
front ends or cross-platform UI frameworks, will be added" para o Visual Basic [5] (tradução livre: "improvável que o suporte a novas cargas de trabalho, como front-ends web ou frameworks de UI multiplataforma, seja adicionado").
Os formulários do VB6 não são compilados aqui (o IDE do VB6 não tem mais suporte, e o runtime do VB6
tem suporte somente no Windows [3]).

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". As fontes são a documentação do Visual Basic no Microsoft
Learn: a página inicial [1], a estratégia da linguagem [5], a lista "What's
new" [2] e as páginas de referência e de guia de programação sobre as
instruções e os recursos nomeados nas células (por exemplo [7], [13], [14],
[18], [19] e [23]). Páginas lidas em 2026-12-04. Esta pasta compila VB.NET,
então as células descrevem o VB.NET, não o Visual Basic 6.0. A Microsoft
hospeda a Visual Basic Language Specification, mas apenas sua página inicial
foi lida [22]; "não declarado" significa "não encontrado nas páginas lidas".
Sem laboratório: respondido apenas com texto oficial. A
[página de comparação](../../docs/expressiveness.md) põe esta linguagem ao lado
das outras.

**Bom para:** construir aplicativos .NET com segurança de tipos, nas palavras do fornecedor: "Using Visual Basic makes it fast and easy to create type-safe .NET apps." [1] Guia: [Aplicativos mobile e desktop](../../docs/which-language.md#mobile-and-desktop-apps), [Sistemas legados e comerciais](../../docs/which-language.md#legacy-and-business-systems).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "Visual Basic is an object-oriented programming language developed by Microsoft." [1] A linguagem .NET: "The first release of Visual Basic .NET" está listada sob o Visual Studio .NET 2002 [2]. Versão: "Visual Basic 17.13 / Visual Studio 2026" [2]. Licença: não declarada pelas fontes oficiais. Padrão: não declarado pelas fontes oficiais como padrão de um órgão de normalização; a Microsoft diz "The Visual Basic Language Specification is the authoritative source for answers to all questions about Visual Basic grammar and syntax." [22] O site da especificação contém a versão 11: "This site contains the Visual Basic 11 specification." [22] |
| 2 | Nível de abstração | "Using Visual Basic makes it fast and easy to create type-safe .NET apps." [1] "Visual Basic will remain a straightforward and approachable language with a stable design." [5] Variáveis são armazenamento: "Declares and allocates storage space for one or more variables." [29] A unidade de trabalho pode ser uma coleção inteira: "LINQ enables you to query data from a SQL Server database, XML, in-memory arrays and collections, ADO.NET datasets, or any other remote or local data source that supports LINQ." [17] "You can work with the array as a unit, and the ability to iterate its elements frees you from needing to know exactly how many elements it contains at design time." [28] Expressões e instruções são separadas: "The body of a single-line function must be an expression that returns a value, not a statement." [23] Leis algébricas: não declaradas pelas fontes oficiais. |
| 3 | Paradigmas, execução, tipagem | "Visual Basic is an object-oriented programming language developed by Microsoft." [1] Execução: "Early bound objects allow the compiler to allocate memory and perform other optimizations before an application executes." [15] O runtime é nomeado, não descrito como máquina virtual ou JIT: "The common language runtime can assign storage based on the current characteristics of the platform on which your application is executing." [21] A tipagem é verificada em tempo de compilação: "Generic types enforce compile-time type checking." [13] e uma chave muda o quanto ela é estrita: "Restricts implicit data type conversions to only widening conversions, disallows late binding, and disallows implicit typing that results in an Object type." [18] O padrão do Visual Studio para novos projetos é a configuração frouxa: "The initial default setting in VB Defaults is Off." [18] A ligação tardia é verificada em tempo de execução: "Early binding reduces the number and severity of run-time errors because it allows the compiler to report errors when a program is compiled." [15] Inferência: "If an initializer is specified and a data type is not specified in an As clause, type inference is used to infer the data type from the initializer." [29] Força no sentido de Cardelli e Wegner: não declarada pelas fontes oficiais. |
| 5 | Onde é usada e por quê | "Using Visual Basic makes it fast and easy to create type-safe .NET apps." [1] "We will continue to invest in the experience in Visual Studio and interop with C#, especially in core Visual Basic scenarios such as Windows Forms and libraries." [5] Números de adoção: não declarados pelas páginas da Microsoft lidas; ver Uso no mercado hoje acima. |
| 7 | Ecossistema | Gerenciador de pacotes: não declarado pelas fontes oficiais. Bibliotecas: "The core libraries of .NET will support Visual Basic, and many of the improvements to the .NET Runtime and libraries will automatically benefit Visual Basic." [5] "The System.Collections.Generic namespace provides dictionaries, lists, queues, and stacks." [13] Comunidade: a página inicial lista "Visual Basic on Q&A" [1]. Governança: "Issues on the specification should be created in the dotnet/vblang repository." [22] |
| 8 | Valor didático | Nossa leitura: o estudante vê que uma chave do compilador move a linguagem entre um modo verificado e um modo frouxo [18], que uma estrutura é um tipo de valor e uma classe um tipo de referência [24], e que as threads vêm de uma biblioteca enquanto a linguagem acrescenta uma instrução de lock [30], nada disso um Hello World de uma linha mostra. |
| 9 | Hello World | Implementações [cli](cli/), [desktop](desktop/) e [web](web/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais. |
| E2 Extensão | Não declarado pelas fontes oficiais como uma questão de acrescentar um caso e uma função. Para classes, as páginas declaram como uma classe derivada muda o comportamento antigo sem editar a classe base: "If an inherited property or method has to behave differently in the derived class it can be overridden." [7] Acrescentar uma nova função sobre classes antigas: não declarado pelas fontes oficiais. |
| E3 Modelagem de domínio | O que o verificador garante: "Type Safety. Generic types enforce compile-time type checking." [13] Tipos abstratos: "MustInherit modifier - Specifies that the class is intended for use as a base class only." [7] Variantes com tag: não declaradas pelas fontes oficiais. Uma estrutura é "a composite value type that you can customize" [24]. |
| E4 Ocultação de informação | "Class and module member variables (outside any procedure) default to private access, and structure member variables default to public access." [29] "Module members default to Public access, except variables and constants, which default to Private access." [20] Uma classe derivada não pode expor mais do que sua base: "To prevent exposing restricted items in a base class, the access type of a derived class must be equal to or more restrictive than its base class." [7] |
| E5 Notação | "Visual Basic's natural language syntax enables programmers and non-programmers to read code and engage in meaningful discussions." [5] "Query expression syntax resembles the syntax of SQL; therefore, you may find much of the syntax familiar." [17] Operadores sobre tipos do usuário são chamados como os embutidos: "You invoke an operator procedure implicitly by using the operator symbol in an expression." [14] Operadores aritméticos sobre arrays inteiros: não declarados pelas fontes oficiais. |
| E6 Concorrência | As threads são uma biblioteca, e a linguagem tem uma instrução de lock: "The most common use of SyncLock is to protect data from being updated by more than one thread simultaneously." [30] "The Task Parallel Library and PLINQ provide APIs for task and data parallelism in multi-threaded programs." [27] Trabalho assíncrono sem threads extras: "Cooking breakfast is a good example of asynchronous work that isn't parallel." [16] "The Await keyword provides a nonblocking way to start a task, then continue execution when the task completes." [16] Os dois se encontram em uma regra: "You can't use the Await operator in a SyncLock block." [30] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: sim, "An operator procedure is a series of Visual Basic statements that define the behavior of a standard operator (such as *, <>, or And) on a class or structure you have defined." [14] Genéricos: sim, "You can define and use generic classes, structures, interfaces, procedures, and delegates." [13] Tipos de valor: sim, "Also, classes are reference types and structures are value types." [24] Palavras do usuário como primitivas: operadores sim [14]; outras palavras: não declaradas pelas fontes oficiais. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macro ou de extensão de sintaxe é declarado nas páginas lidas. O fornecedor não planeja nenhuma sintaxe nova para a própria linguagem: "Visual Basic will generally adopt a consumption-only approach and avoid new syntax." [5] "A consumption-only approach means Visual Basic code can access .NET APIs and types built on new .NET runtime features, but the language won't add syntax to define types that use those features." [5] |
| E8 Preço e válvulas de escape | "Early-bound objects are significantly faster than late-bound objects and make your code easier to read and maintain by stating exactly what kind of objects are being used." [15] "Generic types save execution time and reduce run-time errors." [13] "Catching exceptions at run time creates additional overhead, and is likely to be slower than pre-checking to avoid exceptions." [19] Saída de emergência: "By contrast, an object is late bound when it is assigned to a variable declared to be of type Object." [15] Um limite: "Visual Basic doesn't allow you to author methods with reference return values, but it does allow you to consume and modify the reference return values." [2] Custo de flexibilidade dos tipos estáticos: não declarado pelas fontes oficiais. |

**Escala de evidência:** cada célula vem das páginas do Microsoft Learn listadas
acima, lidas em 2026-12-04. A própria Visual Basic Language Specification não
foi lida. Dez das 25 células de conceitos são "não declarado pelas fontes
oficiais", catorze são nativas da linguagem, e uma (threads) vem da biblioteca
.NET. As células nativas incluem sobrecarga [25] e conversões implícitas de
ampliação [26]. O compilador e o runtime se comportam como as páginas dizem;
nada foi executado.

**Percepções**

1. "Restricts implicit data type conversions to only widening conversions, disallows late binding, and disallows implicit typing that results in an Object type." [18]
   Nossa leitura: uma chave move a linguagem entre um modo verificado e um modo frouxo, e o padrão do Visual Studio para novos projetos é o frouxo.
2. "Visual Basic will generally adopt a consumption-only approach and avoid new syntax." [5]
   Nossa leitura: os novos recursos do .NET chegam ao Visual Basic por uso, não por sintaxe nova; os valores de retorno por referência são o caso concreto [2].
3. "Every module has exactly one instance and does not need to be created or assigned to a variable." [20]
   Nossa leitura: um módulo é um lugar para procedimentos e variáveis sem objeto, ao lado de classes e estruturas.

**Use quando / evite quando:** use para aplicativos .NET, nas palavras do
fornecedor:
"Using Visual Basic makes it fast and easy to create type-safe .NET apps." [1]
Evite, pelo próprio plano do fornecedor, para novos tipos de aplicativo: "Visual Basic won't be
extended to new workloads." [5] "It's unlikely that support for new workloads,
such as web front ends or cross-platform UI frameworks, will be added." [5]

## Fontes

1. Visual Basic documentation (VB.NET). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/> (acessado em 2026-11-10)
2. "What's new for Visual Basic" (primeira versão do Visual Basic .NET com o Visual Studio .NET 2002; versão atual Visual Basic 17.13). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/whats-new/> (acessado em 2026-11-20)
3. "Support Statement for Visual Basic 6.0" (IDE sem suporte desde 8 de abril de 2008; runtime com suporte durante o ciclo de vida de suporte das versões do Windows). Microsoft Learn. <https://learn.microsoft.com/previous-versions/visualstudio/visual-basic-6/visual-basic-6-support-policy> (acessado em 2026-11-20)
4. "Happy 20th Birthday Visual Basic!", Visual Basic Team blog, 20 May 2011. Microsoft. <https://devblogs.microsoft.com/vbteam/happy-20th-birthday-visual-basic/> (acessado em 2026-11-20)
5. Visual Basic language strategy. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/getting-started/strategy> (acessado em 2026-11-20)
6. "Visual Basic support planned for .NET 5.0", .NET Blog, 11 March 2020. Microsoft. <https://devblogs.microsoft.com/vbteam/visual-basic-support-planned-for-net-5-0/> (acessado em 2026-11-20)
7. Inheritance basics (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/objects-and-classes/inheritance-basics> (acessado em 2026-11-20)
8. .NET SDK installation and the dotnet-install script. Microsoft Learn. <https://learn.microsoft.com/dotnet/core/tools/dotnet-install-script> (acessado em 2026-11-10)
9. Windows Forms (WinForms) documentation. Microsoft Learn. <https://learn.microsoft.com/dotnet/desktop/winforms/> (acessado em 2026-11-10)
10. TIOBE Index for November 2026 (Visual Basic, Classic Visual Basic). TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-20)
11. 2026 Stack Overflow Developer Survey: programming languages (dados). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
12. Welcome to Avalonia. Avalonia Docs. <https://docs.avaloniaui.net/docs/welcome> (acessado em 2026-11-25)
13. Generic types in Visual Basic. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/data-types/generic-types> (acessado em 2026-12-04)
14. Operator procedures (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/procedures/operator-procedures> (acessado em 2026-12-04)
15. Early and late binding (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/early-late-binding/> (acessado em 2026-12-04)
16. Asynchronous programming with Async and Await (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/concepts/async/> (acessado em 2026-12-04)
17. Introduction to LINQ in Visual Basic. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/linq/introduction-to-linq> (acessado em 2026-12-04)
18. Option Strict statement. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/option-strict-statement> (acessado em 2026-12-04)
19. Try...Catch...Finally statement. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/try-catch-finally-statement> (acessado em 2026-12-04)
20. Module statement. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/module-statement> (acessado em 2026-12-04)
21. Data type summary (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/data-types/> (acessado em 2026-12-04)
22. Language specification (Visual Basic), página inicial. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/reference/language-specification/> (acessado em 2026-12-04)
23. Lambda expressions (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/procedures/lambda-expressions> (acessado em 2026-12-04)
24. Structure statement. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/structure-statement> (acessado em 2026-12-04)
25. Procedure overloading (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/procedures/procedure-overloading> (acessado em 2026-12-04)
26. Widening and narrowing conversions (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/data-types/widening-and-narrowing-conversions> (acessado em 2026-12-04)
27. Managed threading basics (.NET). Microsoft Learn. <https://learn.microsoft.com/dotnet/standard/threading/managed-threading-basics> (acessado em 2026-12-04)
28. Arrays in Visual Basic. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/programming-guide/language-features/arrays/> (acessado em 2026-12-04)
29. Dim statement (Visual Basic). Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/dim-statement> (acessado em 2026-12-04)
30. SyncLock statement. Microsoft Learn. <https://learn.microsoft.com/dotnet/visual-basic/language-reference/statements/synclock-statement> (acessado em 2026-12-04)
