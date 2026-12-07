---
source: languages/typescript/README.md
source_sha: 2bb90013bdbd7f69f5c91c761a11cabb8e42f3a5
---
# TypeScript

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** multiparadigma, orientada a objetos. O JavaScript é descrito
por seu padrão como "an object-oriented programming language" [2] (tradução
livre: "uma linguagem de programação orientada a objetos"), e os programas em
TypeScript podem misturar objetos, funções e instruções simples da mesma
forma. Sobre o JavaScript, o TypeScript acrescenta verificação estática de
tipos opcional: seus criadores o chamam de "a superset of JavaScript that
combines type checking and static analysis, explicit interfaces, and best
practices into a single language and compiler" (tradução livre: "um superconjunto
do JavaScript que combina verificação de tipos e análise estática, interfaces
explícitas e boas práticas em uma única linguagem e compilador"), e "types are
optional" (tradução livre: "os tipos são opcionais") [1]. Um Hello World não
precisa de classe nem de função `main`, como no
[Node.js](../node/README.md).

Veja também: [paradigmas](../../docs/paradigms.md#every-language-and-its-paradigm)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
outras linguagens).

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Node.js + TypeScript 7.0.2 (`tsc`) | ✅ |
| web | [web/](web/) | Node.js + TypeScript 7.0.2 (`tsc`), `node:http` | ✅ |

## Histórico
O TypeScript foi anunciado em 2012-10-01 pela Microsoft. O anúncio descreve
"a new programming language that solves a very specific problem – getting
JavaScript development to scale" (tradução livre: "uma nova linguagem de
programação que resolve um problema muito específico: fazer o desenvolvimento
em JavaScript escalar") e traz um link para o download de uma "early preview"
(tradução livre: "versão preliminar"), a especificação da linguagem e o
código-fonte do compilador [1]. O compilador foi publicado sob a licença
Apache 2.0, e a especificação da linguagem, sob o Open Web Foundation Final
Specification Agreement [1]. Anders Hejlsberg apresentou a linguagem no vídeo
introdutório ao qual o anúncio faz referência [1]. Hejlsberg é "Microsoft
Technical Fellow and lead architect of TypeScript" [3] (tradução livre:
"Microsoft Technical Fellow e arquiteto-chefe do TypeScript").

O objetivo do projeto era que "all JavaScript code is already TypeScript
code" (tradução livre: "todo código JavaScript já é código TypeScript"): os
tipos são opcionais, e o compilador apaga as anotações e escreve JavaScript
padrão [1]. O TypeScript 1.0 veio em 2014-04-02 [4]. A versão 2.0
(2016-09-22) acrescentou o modo `--strictNullChecks`, que é opcional porque
quebra código existente [5]. A versão 5.0 surgiu em 2023-03-16 [6].

Em 2025-03-11, Hejlsberg anunciou "a native port of the TypeScript compiler
and tools" (tradução livre: "uma versão nativa do compilador e das
ferramentas do TypeScript"), com o objetivo de reduzir a maioria dos tempos
de compilação em "10x" [3]. O TypeScript 6.0 (2026-03-23) foi "the last
release based on the current JavaScript codebase" (tradução livre: "a última
versão baseada na atual base de código em JavaScript") [7]. O TypeScript 7.0
(2026-07-08) é a versão nativa, escrita em Go, e fornece o comando `tsc` [8].

O Node.js pode executar arquivos TypeScript sem um compilador desde que a
remoção de tipos (type stripping) chegou na versão v22.6.0. A remoção de tipos
substitui a sintaxe de tipos por espaços em branco e não faz verificação de
tipos [9].

## Marcos
| Data | Marco | Fonte |
|---|---|---|
| 2012-10-01 | A Microsoft anuncia o TypeScript com uma versão preliminar, a especificação da linguagem e o código-fonte do compilador | [1] |
| 2014-04-02 | TypeScript 1.0 | [4] |
| 2016-09-22 | TypeScript 2.0: `--strictNullChecks` | [5] |
| 2023-03-16 | TypeScript 5.0 | [6] |
| 2025-03-11 | Anders Hejlsberg anuncia a versão nativa do compilador | [3] |
| 2025-11-11 | Node.js 25.2.0: a remoção de tipos é estável (também na 24.12.0) | [9][13] |
| 2026-03-23 | TypeScript 6.0, a última versão baseada na base de código em JavaScript | [7] |
| 2026-07-08 | **TypeScript 7.0 (utilizado aqui)**: compilador nativo, `tsc` | [8] |

## Uso no mercado hoje
Cada número abaixo tem data e fonte. Eles mudam a cada ano.

- **Stack Overflow Developer Survey 2026:** 43,8% de todos os respondentes
  usaram TypeScript (6.171 de 14.099) na pergunta sobre linguagens de
  programação. O JavaScript foi usado por 62,0% [10].
- **Índice TIOBE, novembro de 2026:** o TypeScript ocupa a 41ª posição, com
  taxa de 0,26% [11].

## Importância antes e agora
- **Então (2012):** o JavaScript saiu do navegador, e "applications of
  unprecedented size" (tradução livre: "aplicações de tamanho sem
  precedentes") eram escritas nele [1]. O TypeScript oferecia verificação de
  tipos e ferramentas para esses programas sem sair do JavaScript [1].
- **Agora:** a página inicial do TypeScript o descreve como "JavaScript with
  syntax for types" [12] (tradução livre: "JavaScript com sintaxe para
  tipos"), e a pesquisa do Stack Overflow de 2026 conta 43,8% dos respondentes
  como usuários [10]. O próprio compilador passou para código nativo na
  versão 7.0 [8].

## Comparação entre as categorias
| | [`cli`](cli/) | [`web`](web/) |
|---|---|---|
| Linhas de TypeScript (sem comentários, sem linhas em branco) | 2 | 9 |
| Biblioteca | nenhuma (`console` é um global do Node.js) | `node:http`, embutido no Node.js |
| Pacotes instalados | `typescript`, `@types/node` | os mesmos dois |
| Etapa de compilação | `tsc -p .` | `tsc -p .` |
| O que o Node.js executa | `build/hello.js` | `build/server.js` |
| Quem controla o laço | nada é agendado, portanto o programa termina após `console.log` | o laço de eventos do Node.js, mantido ativo pelo servidor que escuta |
| Saída | texto em stdout | HTML do servidor |

Cada pasta tem seu próprio `package.json`, arquivo de bloqueio (lock file) e
`node_modules/` (34 MB no macOS Intel, medido com `du -sh` em 2026-11-11).

O que permanece igual: as duas versões têm uma etapa de compilação, as duas
executam como JavaScript no Node.js, e as duas usam as mesmas configurações do
compilador. Compare com o [Node.js](../node/README.md), em que nenhuma versão
tem etapa de compilação.

## Por que não há versão desktop
O TypeScript compila para JavaScript [12]; portanto, uma janela desktop exige
um framework JavaScript como o Electron, que a versão
[desktop do Node.js](../node/desktop/README.md) já mostra; uma versão em
TypeScript repetiria essa versão com uma etapa de compilação a mais.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o TypeScript vêm do TypeScript Handbook [14],
do README do projeto [25], da página de objetivos de projeto [26] e da entrada
no registro npm [27]. O próprio Handbook diz que "is not a complete language
specification" [14], e o TypeScript é um superconjunto do JavaScript; por isso
muitos fatos que pertencem ao JavaScript não são declarados nas páginas do
TypeScript, e essas células dizem isso. O perfil do Node.js traz os fatos do
ECMAScript. A página de objetivos de projeto foi editada pela última vez em
2020. A [página de comparação](../../docs/expressiveness.md) coloca esta
linguagem ao lado das outras.

**Bom para:** código JavaScript que precisa de tipos e de suporte do editor. A página inicial diz: "TypeScript is a strongly typed programming language that builds on JavaScript, giving you better tooling at any scale." [12] Diz também que o código "converts to JavaScript, which runs anywhere JavaScript runs" [12]. Guia: [Engenharia de software, do simples ao complexo](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Back end web](../../docs/which-language.md#web-back-end).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Anunciado pela Microsoft em 2012-10-01; Anders Hejlsberg o apresentou (veja História) [1]. Versão atual: 7.0.2 [27]. Licença: "Apache-2.0" [27]. Padrão: nenhum declarado; o Handbook "is not a complete language specification" [14]. |
| 2 | Nível de abstração | Os objetivos de projeto dizem que o TypeScript deve "Impose no runtime overhead on emitted programs." [26] Ele "compiles to readable, standards-based JavaScript" [25], e "Type annotations never change the runtime behavior of your program." [15] As variáveis mantêm a atribuição do JavaScript: "const is an augmentation of let in that it prevents re-assignment to a variable" [23]. As páginas lidas não descrevem operações sobre coleções inteiras, a separação entre expressões e instruções nem leis algébricas; não declarado pelas fontes oficiais. |
| 3 | Paradigmas, execução, tipagem | O código-fonte é transpilado para JavaScript: "TypeScript code converts to JavaScript, which runs anywhere JavaScript runs" [12]. "The goal of TypeScript is to be a static typechecker for JavaScript programs" [14]. A página inicial diz "TypeScript is a strongly typed programming language that builds on JavaScript" [12], enquanto o Handbook diz que o sistema de tipos "is said to not be "sound"" [21]; registramos ambos. O sistema de tipos é estrutural [16]. Inferência local: "there are several places where type inference is used" [22]. |
| 5 | Onde é usada e por quê | "TypeScript adds optional types to JavaScript that support tools for large-scale JavaScript applications for any browser, for any host, on any OS." [25] Veja também Importância antes e agora. |
| 7 | Ecossistema | "TypeScript is available as a package on the npm registry available as "typescript"." [24] O projeto não acrescenta biblioteca padrão: seus não-objetivos incluem "Provide additional runtime functionality or libraries." [26] Uma página dedicada de governança: não declarado pelas fontes oficiais. |
| 8 | Valor didático | Nossa leitura: os tipos são uma etapa separada da execução do programa, já que "Type annotations never change the runtime behavior of your program." [15] |
| 9 | Hello World | implementações [cli](cli/) e [web](web/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais nas páginas lidas. |
| E2 Extensão | As uniões discriminadas estão no Handbook: "TypeScript considers that to be a discriminated union, and can narrow out the members of the union." [17] |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais nas páginas lidas. |
| E4 Ocultação de informação | O módulo é um arquivo: "any file containing a top-level import or export is considered a module" [20]. As classes têm `public`, `protected` e `private`; "The default visibility of class members is public." [19] Nossa leitura da página de classes do Handbook: o `private` do TypeScript é apenas uma verificação em tempo de compilação. |
| E5 Notação | Nenhum operador definido pelo usuário é declarado; não declarado pelas fontes oficiais. Os arranjos são tipados como `number[]` ou `Array<number>`, e existem tuplas [16]. |
| E6 Concorrência | Não declarado pelo TypeScript: o projeto não fornece um runtime, e seus não-objetivos incluem "Provide additional runtime functionality or libraries." [26] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário em tipos do usuário: não declarado pelas fontes oficiais. Genéricos: sim, "being able to create a component that can work over a variety of types rather than a single one" [18]. Tipos de valor: não declarado pelas fontes oficiais. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macros ou de extensão da sintaxe é declarado nas páginas lidas. |
| E8 Preço e válvulas de escape | Os objetivos de projeto rejeitam a solidez: um não-objetivo é "Apply a sound or "provably correct" type system. Instead, strike a balance between correctness and productivity." [26] Válvulas de escape: "a special type, any, that you can use whenever you don't want a particular value to cause typechecking errors" [16], e as asserções de tipo [16]. Outro não-objetivo: "Aggressively optimize the runtime performance of programs." [26] |

**Escala de evidência:** as células de texto de referência vêm de [14], [15],
[16], [17], [18], [19], [20], [21], [22], [23], [12], [24], [25], [26] e [27]
(lidas em 2026-11-30). Catorze das 25 células de conceito são "não declarado
pelas fontes oficiais" nas páginas do próprio TypeScript.

**Percepções**

1. "Type annotations never change the runtime behavior of your program." [15]
   Nossa leitura: a verificação vive apenas na etapa de compilação.
2. Os objetivos de projeto dizem que o sistema de tipos não pretende ser
   sólido [26], e o Handbook diz o mesmo [21].
3. O TypeScript não acrescenta runtime [26]; por isso threads, canais e
   operadores sobre tipos do usuário não são declarados em suas próprias
   páginas. Nossa leitura: eles dependem do ambiente hospedeiro.

**Use quando / evite quando:** use para grandes bases de código JavaScript:
"TypeScript is a language for application-scale JavaScript." [25] Evite quando
precisar de um sistema de tipos sólido ou de informação de tipos em tempo de
execução: os objetivos de projeto listam como não-objetivos "Apply a sound or
"provably correct" type system." e "Add or rely on run-time type information in
programs" [26]. O projeto não declara nenhuma frase de quando evitar; esses
não-objetivos são o limite mais próximo com fonte.

## Fontes
1. TypeScript: JavaScript Development at Application Scale. Microsoft, 2012-10-01 (archive of an MSDN blog). <https://learn.microsoft.com/en-us/archive/blogs/somasegar/typescript-javascript-development-at-application-scale> (acessado em 2026-11-11)
2. ECMAScript Language Specification (Overview). Ecma TC39. <https://tc39.es/ecma262/> (acessado em 2026-11-11)
3. A 10x faster TypeScript. Anders Hejlsberg, TypeScript blog, 2025-03-11. <https://devblogs.microsoft.com/typescript/typescript-native-port/> (acessado em 2026-11-11)
4. Announcing TypeScript 1.0. TypeScript blog, 2014-04-02. <https://devblogs.microsoft.com/typescript/announcing-typescript-1-0/> (acessado em 2026-11-11)
5. Announcing TypeScript 2.0. TypeScript blog, 2016-09-22. <https://devblogs.microsoft.com/typescript/announcing-typescript-2-0/> (acessado em 2026-11-11)
6. Announcing TypeScript 5.0. TypeScript blog, 2023-03-16. <https://devblogs.microsoft.com/typescript/announcing-typescript-5-0/> (acessado em 2026-11-11)
7. Announcing TypeScript 6.0. TypeScript blog, 2026-03-23. <https://devblogs.microsoft.com/typescript/announcing-typescript-6-0/> (acessado em 2026-11-11)
8. Announcing TypeScript 7.0. TypeScript blog, 2026-07-08. <https://devblogs.microsoft.com/typescript/announcing-typescript-7-0/> (acessado em 2026-11-11)
9. Modules: TypeScript. Node.js v26 Documentation. <https://nodejs.org/api/typescript.html> (acessado em 2026-11-11)
10. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (acessado em 2026-11-11)
11. TIOBE Index for November 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-11)
12. TypeScript: JavaScript with syntax for types (home page). Microsoft. <https://www.typescriptlang.org/> (acessado em 2026-11-11)
13. Node.js 25.2.0 (Current). Node.js Blog, 2025-11-11. <https://nodejs.org/en/blog/release/v25.2.0> (acessado em 2026-11-11)
14. The TypeScript Handbook (intro). Microsoft. <https://www.typescriptlang.org/docs/handbook/intro.html> (acessado em 2026-11-30)
15. Handbook: The Basics. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/basic-types.html> (acessado em 2026-11-30)
16. Handbook: Everyday Types. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/everyday-types.html> (acessado em 2026-11-30)
17. Handbook: Narrowing. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/narrowing.html> (acessado em 2026-11-30)
18. Handbook: Generics. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/generics.html> (acessado em 2026-11-30)
19. Handbook: Classes. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/classes.html> (acessado em 2026-11-30)
20. Handbook: Modules. Microsoft. <https://www.typescriptlang.org/docs/handbook/2/modules.html> (acessado em 2026-11-30)
21. Handbook: Type Compatibility. Microsoft. <https://www.typescriptlang.org/docs/handbook/type-compatibility.html> (acessado em 2026-11-30)
22. Handbook: Type Inference. Microsoft. <https://www.typescriptlang.org/docs/handbook/type-inference.html> (acessado em 2026-11-30)
23. Handbook: Variable Declaration. Microsoft. <https://www.typescriptlang.org/docs/handbook/variable-declarations.html> (acessado em 2026-11-30)
24. Download TypeScript. Microsoft. <https://www.typescriptlang.org/download/> (acessado em 2026-11-30)
25. microsoft/TypeScript README. Microsoft (GitHub). <https://raw.githubusercontent.com/microsoft/TypeScript/main/README.md> (acessado em 2026-11-30)
26. TypeScript Design Goals (project wiki, last edited 2020-02-26). Microsoft (GitHub). <https://github.com/microsoft/TypeScript/wiki/TypeScript-Design-Goals> (acessado em 2026-11-30)
27. npm registry metadata for `typescript` (latest). npm. <https://registry.npmjs.org/typescript/latest> (acessado em 2026-11-30)
