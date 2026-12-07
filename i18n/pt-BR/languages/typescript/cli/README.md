---
source: languages/typescript/cli/README.md
source_sha: 8c8d7fcc22a62e1d3a97742396c10528233f0629
---
# TypeScript · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [TypeScript](../README.md)

## O que é
Um programa em TypeScript que imprime `Hello, World!` e termina. O TypeScript
é "JavaScript with syntax for types" e "TypeScript code converts to
JavaScript" [1] (tradução livre: "JavaScript com sintaxe para tipos" e "o
código TypeScript é convertido em JavaScript"). O compilador do TypeScript,
`tsc`, verifica os tipos em `src/hello.ts` e escreve `build/hello.js`. Em
seguida, o Node.js executa esse arquivo JavaScript.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Node.js 24 ou mais recente, com npm | Node.js 26.8.2, npm 12.2.1 (nvm) | executa o `tsc` e o programa compilado; o npm baixa o compilador |
| TypeScript (pacote `typescript`) | 7.0.2 (fixado em `package-lock.json`) | o compilador, `tsc` |
| `@types/node` | 26.6.6 (fixado em `package-lock.json`) | declarações de tipos para o global `console` do Node.js [2] |

O pacote `typescript` 7.0.2 declara `"engines": {"node": ">=16.20.0"}` e a
licença Apache-2.0 [3]. Este exemplo exige o Node.js 24 ou mais recente porque
essa é uma linha de suporte de longo prazo atual [4].

## Início rápido
```sh
./install.sh   # check Node.js and npm, install the compiler into node_modules/ (asks first)
./build.sh     # compile src/hello.ts to build/hello.js
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | 1. Verifica a presença do Node.js 24+ e do npm e mostra como instalá-los, se faltarem. 2. Executa `npm ci`, que instala em `node_modules/` as versões exatas de `package-lock.json`. A etapa 2 pede confirmação antes. | O `tsc` é um pacote do registro do npm, não faz parte do Node.js. O `npm ci` serve para "any situation where you want to make sure you're doing a clean install of your dependencies" [5] (tradução livre: "qualquer situação em que se queira ter certeza de fazer uma instalação limpa das dependências"). |
| `build.sh` | Executa `npx tsc -p .`. | A opção `-p` compila "the project given the path to its configuration file, or to a folder with a 'tsconfig.json'" [6] (tradução livre: "o projeto indicado pelo caminho do seu arquivo de configuração ou de uma pasta com um 'tsconfig.json'"). O resultado é `build/hello.js`. |
| `run.sh` | Executa `node build/hello.js`. `--verify` faz o mesmo: o programa sempre termina por conta própria. | O Node.js executa JavaScript, portanto executa o arquivo compilado. |
| `typescript-env.sh` | É carregado (sourced) pelos três scripts. Define a versão mais antiga aceita do Node.js e localiza `node` e `npm` quando não estão no `PATH`. | Os scripts funcionam a partir de um shell com um `PATH` curto. |

## Estrutura de pastas
```text
cli/
├── README.md            this file
├── install.sh           checks Node.js and npm, installs the compiler
├── build.sh             compiles src/hello.ts to build/hello.js
├── run.sh               runs build/hello.js
├── typescript-env.sh    shared settings (sourced, not run)
├── package.json         the project: pinned compiler and type declarations
├── package-lock.json    the exact version and integrity value of every installed package
├── tsconfig.json        the compiler settings (strict mode, input and output folders)
├── src/
│   └── hello.ts         the program
├── build/               created by build.sh; not committed
└── node_modules/        created by install.sh; not committed
```
- **`package.json`** lista o compilador em `"devDependencies"`, o lugar dos
  pacotes de que o projeto precisa apenas durante o desenvolvimento [7]. As
  versões são exatas (`7.0.2`, não `^7.0.2`), de modo que todos os estudantes
  instalam o mesmo compilador.
- **`package-lock.json`** registra um valor `integrity` para cada pacote:
  "A `sha512` or `sha1` Standard Subresource Integrity string for the
  artifact that was unpacked in this location" [8] (tradução livre: "Uma
  string Standard Subresource Integrity `sha512` ou `sha1` do artefato que foi
  descompactado neste local"). O `npm ci` falha se o arquivo de bloqueio não
  corresponder ao `package.json` [5].
- **`tsconfig.json`** é o arquivo que `tsc -p .` lê [6]. `"strict": true`
  ativa toda a família de opções estritas de verificação de tipos [9].
  `"types": ["node"]` é necessário porque "by default `types` is set to `[]`"
  (tradução livre: "por padrão, `types` é definido como `[]`") desde o
  TypeScript 6.0 [9]. `"outDir": "build"` envia os arquivos `.js` para
  `build/` [9]. `"noEmitOnError": true` não grava nenhuma saída quando há erro
  de tipo [9]. `"module": "nodenext"` é a configuração que a documentação do
  TypeScript recomenda "for modern Node.js projects" [9] (tradução livre:
  "para projetos Node.js modernos").

## Passo a passo
Abra [`src/hello.ts`](src/hello.ts) ao lado desta lista.

1. **`const message: string = "Hello, World!"`** declara uma constante com uma
   anotação de tipo. O compilador rejeita qualquer valor que não seja uma
   string. A anotação existe apenas para o `tsc`: ela é removida da saída.
   Compare com o [Python](../../python/README.md) e o
   [Node.js](../../node/README.md), que não verificam nada antes de o
   programa executar.
2. **`console.log(message)`** "prints to `stdout` with newline" [10]
   (tradução livre: "imprime em `stdout` com quebra de linha"). O nome
   `console` vem do Node.js. O `tsc` o conhece porque `@types/node` o declara
   [2].
3. **Sem função `main` e sem classe.** O arquivo é o programa e executa de
   cima para baixo, como no [Node.js](../../node/cli/README.md).
4. **A saída.** `build/hello.js` é o mesmo programa sem a anotação de tipo.
   Execute `cat build/hello.js` para comparar.

## Por que esta toolchain
- **O compilador, `tsc`:** o TypeScript 7.0 é "a 10x faster native port of
  TypeScript" (tradução livre: "uma versão nativa do TypeScript 10 vezes mais
  rápida"), construído em Go, e `npm install -D typescript` fornece "the new
  `tsc` executable" (tradução livre: "o novo executável `tsc`") [11]. O pacote
  `typescript` no npm tinha a tag `latest` na 7.0.2 em 2026-11-11 [3].
- **Por que compilar?** O Node.js pode executar arquivos TypeScript
  diretamente: "By default Node.js will execute TypeScript files that
  contains only erasable TypeScript syntax. Node.js will replace TypeScript
  syntax with whitespace, and no type checking is performed" [12] (tradução
  livre: "Por padrão, o Node.js executa arquivos TypeScript que contêm apenas
  sintaxe TypeScript apagável. O Node.js substitui a sintaxe do TypeScript por
  espaços em branco, e nenhuma verificação de tipos é realizada"). A remoção
  de tipos se tornou estável no Node.js 25.2.0 e 24.12.0 [12]. Este exemplo usa
  o compilador pelos seguintes motivos:
  - A remoção de tipos não faz verificação de tipos [12]. O compilador faz, e
    esse é o principal motivo para usar TypeScript.
  - O Node.js "ignores `tsconfig.json` files" [12] (tradução livre: "ignora
    arquivos `tsconfig.json`"), portanto ignora o modo estrito desta pasta.
  - O compilador escreve um arquivo `.js`, de modo que o resultado deixa de
    depender de como uma versão do Node.js trata arquivos `.ts`.
  Para experimentar a remoção de tipos, execute `node src/hello.ts`. Ele
  imprime a mesma saída, sem verificação.
- **O TypeScript 6.0** é "the last release based on the current JavaScript
  codebase" [13] (tradução livre: "a última versão baseada na atual base de
  código em JavaScript"); o TypeScript 7.0 "is made to be compatible with
  TypeScript 6.0's type-checking and command-line behavior" [11] (tradução
  livre: "foi feito para ser compatível com a verificação de tipos e o
  comportamento de linha de comando do TypeScript 6.0").

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-11) | Node.js 26.8.2 (nvm), npm 12.2.1, TypeScript 7.0.2, `@types/node` 26.6.6. |
| macOS Apple Silicon | ⚠️ não verificado | Os mesmos comandos do Intel. O pacote `typescript` lista um pacote nativo separado para `darwin-arm64` [3]. |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | O `install.sh` não instala o Node.js: se a versão 24 ou mais recente estiver ausente, imprime os passos do nodejs.org [14] e para. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `install.sh` não instala o Node.js 24. Em seguida, execute `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` não encontrou o Node.js 24 ou mais recente e parou. Ele imprime `winget install --id OpenJS.NodeJS.LTS -e` [15]. Em seguida, execute `./run.sh` no Git Bash ou no WSL. |

No macOS, se o Node.js estiver ausente, o `install.sh` oferece
`brew install node` [16].

## Saída esperada
Execute estes comandos nesta pasta:
```sh
./install.sh && ./build.sh && ./run.sh
```
O último comando imprime:
```text
==> Run the program
    WHY: 'node build/hello.js' runs the compiled JavaScript.
Hello, World!
```
O próprio programa imprime apenas a última linha. Execute
`node build/hello.js` para ver somente essa linha.

## Fontes
1. TypeScript: JavaScript with syntax for types (home page). Microsoft. <https://www.typescriptlang.org/> (acessado em 2026-11-11)
2. @types/node ("TypeScript definitions for node"). DefinitelyTyped, npm registry. <https://github.com/DefinitelyTyped/DefinitelyTyped/tree/master/types/node> (acessado em 2026-11-11)
3. typescript (package metadata: dist-tags, engines, license, platform packages). npm registry. <https://registry.npmjs.org/typescript> (acessado em 2026-11-11)
4. Node.js Releases. OpenJS Foundation. <https://nodejs.org/en/about/previous-releases> (acessado em 2026-11-11)
5. `npm ci`. npm Docs. <https://docs.npmjs.com/cli/commands/npm-ci> (acessado em 2026-11-11)
6. TypeScript compiler options: CLI commands, `--project`. Microsoft. <https://www.typescriptlang.org/docs/handbook/compiler-options.html> (acessado em 2026-11-11)
7. package.json (`devDependencies`). npm Docs. <https://docs.npmjs.com/cli/configuring-npm/package-json> (acessado em 2026-11-11)
8. package-lock.json. npm Docs. <https://docs.npmjs.com/cli/configuring-npm/package-lock-json> (acessado em 2026-11-11)
9. Reference for `tsconfig.json`: `strict`, `outDir`, `types`, `module`, `noEmitOnError`. Microsoft. <https://www.typescriptlang.org/tsconfig/> (acessado em 2026-11-11)
10. Console: `console.log()`. Node.js v26 Documentation. <https://nodejs.org/api/console.html> (acessado em 2026-11-11)
11. Announcing TypeScript 7.0. Microsoft, TypeScript blog, 2026-07-08. <https://devblogs.microsoft.com/typescript/announcing-typescript-7-0/> (acessado em 2026-11-11)
12. Modules: TypeScript. Node.js v26 Documentation. <https://nodejs.org/api/typescript.html> (acessado em 2026-11-11)
13. Announcing TypeScript 6.0. Microsoft, TypeScript blog, 2026-03-23. <https://devblogs.microsoft.com/typescript/announcing-typescript-6-0/> (acessado em 2026-11-11)
14. Download Node.js. OpenJS Foundation. <https://nodejs.org/en/download> (acessado em 2026-11-11)
15. `OpenJS.NodeJS.LTS` manifests. microsoft/winget-pkgs (GitHub). <https://github.com/microsoft/winget-pkgs/tree/master/manifests/o/OpenJS/NodeJS/LTS> (acessado em 2026-11-11)
16. node (Homebrew formula). Homebrew. <https://formulae.brew.sh/formula/node> (acessado em 2026-11-11)
