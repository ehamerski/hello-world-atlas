---
source: languages/objectivec/README.md
source_sha: 474e622eb6e9542339972a0d9845277c3d744e2b
---
# Objective-C

> Parte de [Hello World em várias linguagens](../../README.md)

O Objective-C é uma linguagem de programação orientada a objetos que adiciona
ao C o envio de mensagens no estilo do Smalltalk. A Apple a chama de "the
primary programming language you use when writing software for OS X and iOS"
[2] (tradução livre: "a principal linguagem de programação usada para escrever
software para OS X e iOS"). Ela "became the basis for Apple's Mac OS X and then
iOS platforms" [1] (tradução livre: "tornou-se a base das plataformas Mac OS X
e, depois, iOS da Apple").

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | clang + Foundation | ✅ |
| desktop | [desktop/](desktop/) | clang + AppKit | ✅ |
| web | [web/](web/) | clang + Foundation + BSD sockets | ✅ |

## Histórico e marcos

"The roots of Objective-C began at ITT in the early 1980s in a research group
led by Tom Love" [1] (tradução livre: "as raízes do Objective-C começaram na
ITT, no início da década de 1980, em um grupo de pesquisa liderado por Tom
Love"). Brad Cox, membro desse grupo, escreveu o Object-Oriented Pre-Compiler
(OOPC), "that would translate a Smalltalk-like syntax into C" [1] (tradução
livre: "que traduziria uma sintaxe semelhante à do Smalltalk para C"). Love e
Cox fundaram então, juntos, a Productivity Products International (PPI),
depois Stepstone, e "at PPI, Cox developed OOPC into Objective-C" [1]
(tradução livre: "na PPI, Cox desenvolveu o OOPC até chegar ao Objective-C").
O resumo do artigo não informa um ano único para a primeira versão da
linguagem [1].

| Data | Marco |
|---|---|
| Início da década de 1980 | Brad Cox escreve o Object-Oriented Pre-Compiler (OOPC) na ITT, no grupo de pesquisa liderado por Tom Love [1] |
| Início da década de 1980 | Love e Cox fundam juntos a PPI (depois Stepstone); Cox desenvolve o OOPC até chegar ao Objective-C [1] |
| 1986 | Steve Naroff ingressa na Stepstone, enquanto a NeXT usa o Objective-C em seu sistema operacional NeXTSTEP [1] |
| 1988 | Naroff deixa a Stepstone pela NeXT e adiciona suporte a Objective-C ao compilador GNU GCC [1] |
| 1994 | A Stepstone encerra as atividades, e a NeXT adquire todos os direitos sobre o Objective-C [1] |
| 1997 | A Apple adquire a NeXT, e os direitos passam para a Apple [1] |
| 2008-03-06 | A Apple lança o SDK beta do iPhone, com download gratuito [3] |
| 2009-08-28 | O Mac OS X v10.6 Snow Leopard entra à venda [4] com o Grand Central Dispatch (GCD) [4], que o Snow Leopard integra por meio de "programming language extensions" [5] (tradução livre: "extensões da linguagem de programação"); os blocks estão disponíveis no GCC e no Clang "as shipped with the OS X v10.6 Xcode developer tools" [6] (tradução livre: "como fornecidos com as ferramentas de desenvolvimento Xcode do OS X v10.6") |
| 2011-10-12 | A Apple publica as Transitioning to ARC Release Notes [8]: o Automatic Reference Counting (ARC), com suporte no Xcode 4.2 para o OS X v10.6 e v10.7 (aplicações de 64 bits) e para o iOS 4 e o iOS 5 [7] |
| 2014-06-02 | A Apple lança o SDK do iOS 8 com o Swift, que "coexists with Objective-C code" [9] (tradução livre: "coexiste com código Objective-C") |

Naroff e outros na Apple "added additional features to the language in the late
2000s as the iPhone App Store greatly expanded Objective-C's user base" [1]
(tradução livre: "adicionaram recursos à linguagem no final da década de 2000,
quando a App Store do iPhone ampliou muito a base de usuários do
Objective-C").

## Design e paradigmas

O Objective-C é uma linguagem **orientada a objetos** e **imperativa**. Ela "is
a strict superset of C" [10] (tradução livre: "é um superconjunto estrito do
C"): "inherits the syntax, primitive types, and flow control statements of C
and adds syntax for defining classes and methods" [2] (tradução livre: "herda
a sintaxe, os tipos primitivos e as instruções de controle de fluxo do C e
acrescenta sintaxe para definir classes e métodos"). A linguagem acrescenta:

- **Envio de mensagens no estilo do Smalltalk**: as chamadas de método usam a
  sintaxe de colchetes (`[object method:]`) em vez da notação de ponto. As
  mensagens são despachadas dinamicamente em tempo de execução por meio da
  função `objc_msgSend`.
- **Tipagem dinâmica**: os objetos podem ser declarados como `id` (qualquer
  tipo), e o runtime resolve a classe real em tempo de execução. A Apple
  descreve a linguagem como "providing dynamic typing and binding" [2]
  (tradução livre: "que oferece tipagem e vinculação dinâmicas").
- **Categorias e extensões**: é possível adicionar métodos a classes
  existentes sem criar subclasses. Naroff e outros acrescentaram categorias e
  protocolos na NeXT [1].
- **Protocolos**: interfaces formais que definem contratos de métodos,
  semelhantes às interfaces do Java ou aos protocolos do Swift.
- **Blocks**: "a C language extension for creating anonymous functions" [10]
  (tradução livre: "uma extensão da linguagem C para criar funções anônimas"),
  disponíveis desde o OS X v10.6 e o iOS 4.0 [6].
- **Automatic Reference Counting (ARC)**: "a compiler feature that provides
  automatic memory management of Objective-C objects" [7] (tradução livre:
  "um recurso do compilador que oferece gerenciamento automático de memória
  para objetos Objective-C"). O Clang documenta sua especificação completa
  [10].

O sistema de runtime (`libobjc`) cuida da alocação de objetos, do despacho de
mensagens e do gerenciamento de memória. No macOS e no iOS, é o runtime
Objective-C da Apple. Em outras plataformas, o GNUstep fornece um runtime
compatível.

## Uso no mercado

O guia arquivado da Apple ensina o Objective-C junto com "the framework
classes provided by Cocoa and Cocoa Touch" [2] (tradução livre: "as classes de
framework fornecidas pelo Cocoa e pelo Cocoa Touch"). O Swift, lançado com o
SDK do iOS 8 em 2014, "coexists with Objective-C code, so developers can easily
integrate Swift into their existing apps" [9] (tradução livre: "coexiste com
código Objective-C, de modo que os desenvolvedores podem integrar o Swift com
facilidade a seus aplicativos existentes").

Fora das plataformas da Apple, o projeto [GNUstep] oferece frameworks cujo
núcleo "closely follows Apple's Cocoa APIs" [11] (tradução livre: "segue de
perto as APIs Cocoa da Apple"). O Clang, o front-end do LLVM para "languages in
the C language family (C, C++, Objective C/C++, OpenCL, and CUDA)" [13]
(tradução livre: "linguagens da família C (C, C++, Objective C/C++, OpenCL e
CUDA)"), também compila Objective-C.

## Importância

O Objective-C levou objetos no estilo do Smalltalk aos programadores de C. Cox
o via como "a crucial link in his larger vision of creating a market for
'pre-fabricated' software components ('software-ICs')" [1] (tradução livre:
"um elo crucial em sua visão mais ampla de criar um mercado de componentes de
software 'pré-fabricados' ('software-ICs')"). Por meio da NeXT, ele "became the
basis for Apple's Mac OS X and then iOS platforms" [1] (tradução livre:
"tornou-se a base das plataformas Mac OS X e, depois, iOS da Apple").

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos de Objective-C vêm dos guias arquivados da Apple
[2] [14] [15] [16] [17] [18] [19] [20] [21] [22] [23] [24] [25] [26],
da documentação do Clang [10] [27], do manual do GCC [28] [29], do site do
GNUstep [11] e do resumo do artigo da HOPL [1]. A Apple marca vários
desses guias como aposentados ou não mais atualizados. "Não declarado" significa "não encontrado nas
páginas lidas". A [página de comparação](../../docs/expressiveness.md) põe esta
linguagem ao lado das outras.

**Bom para:** software para as plataformas da Apple, nas palavras do projeto: "Objective-C is the primary programming language you use when writing software for OS X and iOS." [2] Guia: [Aplicativos mobile e desktop](../../docs/which-language.md#mobile-and-desktop-apps).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "The roots of Objective-C began at ITT in the early 1980s in a research group led by Tom Love" [1]. O resumo do artigo não dá um único ano para a primeira versão, e as páginas lidas não nomeiam nenhuma versão atual da linguagem. Licença: não declarada pelas fontes oficiais. Padrão: "Objective-C is defined as a small but powerful set of extensions to the standard ANSI C language." [24] Isso relaciona a linguagem ao ANSI C; um padrão de Objective-C não é declarado pelas fontes oficiais. |
| 2 | Nível de abstração | "Objective-C inherits the syntax, primitive types, and flow control statements of C and adds syntax for defining classes and methods." [2] O estado vive em variáveis e os operadores de C atuam sobre elas: "as well as the standard C operators:" [19] "An instance variable is a variable that exists and holds its value for the life of the object." [16] Trabalho com coleções inteiras: "The NSArray class also offers a variety of methods to sort its collected objects." [19] Essas são classes de framework: "Although the framework classes are separate from the language, their use is tightly wound into coding with Objective-C" [2]. Não foi encontrada uma frase que separe expressões de instruções, e as páginas não declaram leis algébricas. |
| 3 | Paradigmas, execução, tipagem | Objective-C é "a superset of the C programming language and provides object-oriented capabilities and a dynamic runtime" [2]. "This means that the language requires not just a compiler, but also a runtime system to execute the compiled code." [22] A tipagem é ambas: "providing dynamic typing and binding, deferring many responsibilities until runtime" [2] e "Although both firstPerson and secondPerson are statically typed as XYZPerson objects, secondPerson will point, at runtime, to an XYZShoutingPerson object." [15] As páginas lidas não dizem "strong" nem "weak" e não descrevem inferência de tipos. |
| 5 | Onde é usada e por quê | "Objective-C is the primary programming language you use when writing software for OS X and iOS." [2] Fora das plataformas da Apple: "GNUstep is set of frameworks and tools suited for development of advanced GUI desktop applications or server applications" [11]. Números de adoção: ver Uso no mercado. |
| 7 | Ecossistema | "GNUstep core closely follows" as APIs Cocoa da Apple [11]. O guia da Apple ensina a linguagem junto com os frameworks Cocoa [2]. Gerenciador de pacotes: não declarado pelas fontes oficiais nas páginas lidas. |
| 8 | Valor didático | Nossa leitura: o estudante vê que uma mensagem é resolvida em tempo de execução, com o custo e a saída de emergência que o guia do runtime nomeia [23], e que o ARC não tem coletor de ciclos, então um ciclo de retenção fica por conta do programador [10]. Um Hello World de uma linha não mostra nenhuma das duas coisas. |
| 9 | Hello World | Implementações [cli](cli/), [desktop](desktop/) e [web](web/) (ver Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como uma contagem de arquivos editados. Fato relacionado: "The syntax to declare a category uses the @interface keyword, just like a standard Objective-C class description, but does not indicate any inheritance from a subclass." [17] Pesquisadas as páginas sobre categorias [17], protocolos [18] e classes [25]. |
| E2 Extensão | "Any class can indicate that it adopts a protocol, which means that it must also provide implementations for all of the required methods in the protocol." [2] Se um caso esquecido é encontrado antes da execução não é declarado pelas fontes oficiais. |
| E3 Modelagem de domínio | Um conjunto fechado de casos verificado não é declarado pelas fontes oficiais. O guia diz sobre o tipo de objeto genérico: "but you lose compile-time information about the object" [15]. Fato mais próximo: "Objective-C uses angle brackets to indicate conformance to a protocol." [18] Variantes com tag que carregam dados por caso foram procuradas e não encontradas. |
| E4 Ocultação de informação | As unidades são a classe e o arquivo-fonte. "Class extensions are commonly used to hide private behavior for use either within a single source code file, or within the private implementation of a custom framework." [2] Os nomes são mantidos únicos por convenção: "In order to keep class names unique, the convention is to use prefixes on all classes." [21] Níveis de visibilidade para variáveis de instância não foram encontrados nas páginas lidas. |
| E5 Notação | A linguagem usa os operadores de C [19]. "Collection Literals provide a short-hand for creating arrays and dictionaries" [27]. O trabalho com coleções inteiras usa métodos de framework, como ordenação [19]. Operadores do usuário sobre tipos do usuário: não declarados pelas fontes oficiais. A economia de notação não é declarada pelas fontes oficiais. |
| E6 Concorrência | "Objective-C supports multithreading in applications. Therefore, two threads can try to modify the same object at the same time, a situation that can cause serious problems in a program." [26] "To protect sections of code from being executed by more than one thread at a time, Objective-C provides the @synchronized() directive." [26] "OS X and iOS offer a variety of technologies for concurrency, including two task-scheduling mechanisms: Operation queues and Grand Central Dispatch." [20] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre tipos do usuário: não declarado pelas fontes oficiais. Genéricos: não declarado; o ponteiro de objeto genérico é um ponteiro sem tipo [15]. Tipos de valor: não declarado. Palavras do usuário que se parecem com as embutidas: "A category can be declared for any class" [17], então os métodos acrescentados parecem os da própria classe. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macro ou de extensão de sintaxe é declarado nas páginas lidas. Mais próximo: categorias [17] e "Objective-C provides a preprocessor directive, #import, for this purpose." [14] |
| E8 Preço e válvulas de escape | "It does not provide a cycle collector; users must explicitly manage the lifetime of their objects, breaking cycles manually or with weak or unsafe references." [10] Custo do envio de mensagens: "you want to avoid the overhead of messaging each time the method is performed" [23]. Saída de emergência: "you can ask for a pointer to the procedure that implements a method, then use the pointer to call the procedure." [23] A linguagem também contém C: "Objective-C inherits the syntax, primitive types, and flow control statements of C" [2]. Sobre o runtime GNU: "Support for garbage collection with the GNU runtime has been added by using a powerful conservative garbage collector, known as the Boehm-Demers-Weiser conservative garbage collector." [29] |

**Escala de evidência:** cada célula vem dos guias e das páginas de projeto
listados acima, lidos em 2026-12-02. Dezesseis das 25 células de conceitos são
"não declarado pelas fontes oficiais".

**Percepções**

1. "you want to avoid the overhead of messaging each time the method is performed" [23]
   e "you can ask for a pointer to the procedure that implements a method" [23].
   Nossa leitura: o despacho dinâmico tem um custo que o guia do runtime
   admite, e um caminho documentado para contorná-lo.
2. "It does not provide a cycle collector; users must explicitly manage the lifetime of their objects, breaking cycles manually or with weak or unsafe references." [10]
   Nossa leitura: a contagem automática de referências elimina a maior parte
   da contagem manual, não o problema dos ciclos.
3. "In order to keep class names unique, the convention is to use prefixes on all classes." [21]
   Nossa leitura: o guia trata conflitos de nomes por uma regra de
   nomenclatura, e as páginas lidas não descrevem nenhum recurso de namespace.

**Use quando / evite quando:** use para software nas plataformas da Apple:
"Objective-C is the primary programming language you use when writing software
for OS X and iOS." [2] O projeto não declara nenhum não-objetivo; o limite mais
próximo é:
"It does not provide a cycle collector; users must explicitly manage the
lifetime of their objects, breaking cycles manually or with weak or unsafe
references." [10]

## Fontes

1. The Origins of Objective-C at PPI/Stepstone and its Evolution at NeXT. Brad Cox, Steve Naroff and Hansen Hsu, HOPL IV. Program page with the paper's abstract. <https://hopl4.sigplan.org/details/hopl-4-papers/18/The-Origins-of-Objective-C-at-PPI-Stepstone-and-its-Evolution-at-NeXT> (acessado em 2026-11-20)
2. Programming with Objective-C: About Objective-C. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html> (acessado em 2026-11-20)
3. Apple Announces iPhone 2.0 Software Beta. Apple Inc., press release, 2008-03-06. <https://www.apple.com/newsroom/2008/03/06Apple-Announces-iPhone-2-0-Software-Beta/> (acessado em 2026-11-20)
4. Apple to Ship Mac OS X Snow Leopard on August 28. Apple Inc., press release, 2009-08-24. <https://www.apple.com/newsroom/2009/08/24Apple-to-Ship-Mac-OS-X-Snow-Leopard-on-August-28/> (acessado em 2026-11-20)
5. Apple Unveils Mac OS X Snow Leopard. Apple Inc., press release, 2009-06-08. <https://www.apple.com/newsroom/2009/06/08Apple-Unveils-Mac-OS-X-Snow-Leopard/> (acessado em 2026-11-20)
6. Blocks Programming Topics: Introduction. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/Blocks/Articles/00_Introduction.html> (acessado em 2026-11-20)
7. Transitioning to ARC Release Notes. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/releasenotes/ObjectiveC/RN-TransitioningToARC/Introduction/Introduction.html> (acessado em 2026-11-20)
8. Transitioning to ARC Release Notes: Document Revision History. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/releasenotes/ObjectiveC/RN-TransitioningToARC/RevisionHistory.html> (acessado em 2026-11-20)
9. Apple Releases iOS 8 SDK With Over 4,000 New APIs. Apple Inc., press release, 2014-06-02. <https://www.apple.com/newsroom/2014/06/02Apple-Releases-iOS-8-SDK-With-Over-4-000-New-APIs/> (acessado em 2026-11-20)
10. Objective-C Automatic Reference Counting (ARC). Clang documentation, LLVM Project. <https://clang.llvm.org/docs/AutomaticReferenceCounting.html> (acessado em 2026-11-20)
11. GNUstep. <https://www.gnustep.org/> (acessado em 2026-11-20)
12. Objective-C on Wikipedia, used only as a pointer to the sources above. <https://en.wikipedia.org/wiki/Objective-C> (acessado em 2026-11-20)
13. Clang. LLVM Project. <https://clang.llvm.org/> (acessado em 2026-11-20)
14. Programming with Objective-C: Defining Classes. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/DefiningClasses/DefiningClasses.html> (acessado em 2026-12-02)
15. Programming with Objective-C: Working with Objects. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/WorkingwithObjects/WorkingwithObjects.html> (acessado em 2026-12-02)
16. Programming with Objective-C: Encapsulating Data. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/EncapsulatingData/EncapsulatingData.html> (acessado em 2026-12-02)
17. Programming with Objective-C: Customizing Existing Classes. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/CustomizingExistingClasses/CustomizingExistingClasses.html> (acessado em 2026-12-02)
18. Programming with Objective-C: Working with Protocols. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/WorkingwithProtocols/WorkingwithProtocols.html> (acessado em 2026-12-02)
19. Programming with Objective-C: Values and Collections. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/FoundationTypesandCollections/FoundationTypesandCollections.html> (acessado em 2026-12-02)
20. Programming with Objective-C: Working with Blocks. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/WorkingwithBlocks/WorkingwithBlocks.html> (acessado em 2026-12-02)
21. Programming with Objective-C: Conventions. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Conventions/Conventions.html> (acessado em 2026-12-02)
22. Objective-C Runtime Programming Guide: Introduction. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjCRuntimeGuide/Introduction/Introduction.html> (acessado em 2026-12-02)
23. Objective-C Runtime Programming Guide: Messaging. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjCRuntimeGuide/Articles/ocrtHowMessagingWorks.html> (acessado em 2026-12-02)
24. The Objective-C Programming Language: Introduction. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjectiveC/Introduction/introObjectiveC.html> (acessado em 2026-12-02)
25. The Objective-C Programming Language: Objects, Classes, and Messaging. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjectiveC/Chapters/ocObjectsClasses.html> (acessado em 2026-12-02)
26. The Objective-C Programming Language: Threading. Apple Inc., Documentation Archive. <https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjectiveC/Chapters/ocThreading.html> (acessado em 2026-12-02)
27. Objective-C Literals. Clang documentation, LLVM Project. <https://clang.llvm.org/docs/ObjectiveCLiterals.html> (acessado em 2026-12-02)
28. Exceptions (GNU Objective-C Features). GCC manual, Free Software Foundation. <https://gcc.gnu.org/onlinedocs/gcc/Exceptions.html> (acessado em 2026-12-02)
29. Garbage Collection (GNU Objective-C Features). GCC manual, Free Software Foundation. <https://gcc.gnu.org/onlinedocs/gcc/Garbage-Collection.html> (acessado em 2026-12-02)

[GNUstep]: https://www.gnustep.org/
