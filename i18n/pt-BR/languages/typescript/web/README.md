---
source: languages/typescript/web/README.md
source_sha: a9f655a4951ec265ec7a6ed87032c36b503b160a
---
# TypeScript · web: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [TypeScript](../README.md)

## O que é
Um pequeno servidor web escrito em TypeScript apenas com o módulo `http` que
o Node.js inclui. Quando um navegador solicita `http://localhost:8080/`, o
servidor responde `Hello, World!` como `text/html`. O compilador do
TypeScript, `tsc`, verifica os tipos em `src/server.ts` e escreve
`build/server.js`. O Node.js executa esse arquivo JavaScript. O servidor
envia a página por conta própria; não há um front-end separado.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Node.js 24 ou mais recente, com npm | Node.js 26.8.2, npm 12.2.1 (nvm) | executa o `tsc` e o servidor; o npm baixa o compilador |
| TypeScript (pacote `typescript`) | 7.0.2 (fixado em `package-lock.json`) | o compilador, `tsc` |
| `@types/node` | 26.6.6 (fixado em `package-lock.json`) | declarações de tipos para `node:http`, `process` e `console` [1] |
| `curl` | `curl` do sistema | apenas para `./run.sh --verify` e para testes manuais |

Este exemplo exige o Node.js 24 ou mais recente porque essa é uma linha de
suporte de longo prazo atual [2]. O pacote `typescript` 7.0.2 declara
`"engines": {"node": ">=16.20.0"}` [3].

## Início rápido
```sh
./install.sh   # check Node.js and npm, install the compiler into node_modules/ (asks first)
./build.sh     # compile src/server.ts to build/server.js
./run.sh       # serve on http://localhost:8080 until Ctrl+C
```
Abra <http://localhost:8080/> em um navegador ou, em um segundo terminal,
execute `curl -i http://localhost:8080/`. Use outra porta com
`PORT=9000 ./run.sh`.

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | 1. Verifica a presença do Node.js 24+ e do npm e mostra como instalá-los, se faltarem. 2. Executa `npm ci`, que instala em `node_modules/` as versões exatas de `package-lock.json`. A etapa 2 pede confirmação antes. | O `tsc` é um pacote do registro do npm, não faz parte do Node.js. O `npm ci` serve para "any situation where you want to make sure you're doing a clean install of your dependencies" [4] (tradução livre: "qualquer situação em que se queira ter certeza de fazer uma instalação limpa das dependências"). |
| `build.sh` | Executa `npx tsc -p .`. | A opção `-p` compila "the project given the path to its configuration file, or to a folder with a 'tsconfig.json'" [5] (tradução livre: "o projeto indicado pelo caminho do seu arquivo de configuração ou de uma pasta com um 'tsconfig.json'"). O resultado é `build/server.js`. |
| `run.sh` | Executa `node build/server.js`. `--verify` o inicia em segundo plano, obtém a página uma vez com `curl` e depois o encerra. | O Node.js executa JavaScript, portanto executa o arquivo compilado. A verificação automática permite que o `scripts/verify-all.sh` teste o servidor sem esperar por Ctrl+C. |
| `typescript-env.sh` | É carregado (sourced) pelos três scripts. Define a versão mais antiga aceita do Node.js e localiza `node` e `npm` quando não estão no `PATH`. | Os scripts funcionam a partir de um shell com um `PATH` curto. |

## Estrutura de pastas
```text
web/
├── README.md            this file
├── install.sh           checks Node.js and npm, installs the compiler
├── build.sh             compiles src/server.ts to build/server.js
├── run.sh               starts the server
├── typescript-env.sh    shared settings (sourced, not run)
├── package.json         the project: pinned compiler and type declarations
├── package-lock.json    the exact version and integrity value of every installed package
├── tsconfig.json        the compiler settings (strict mode, input and output folders)
├── screenshot.png       the page, for "Expected output" below
├── src/
│   └── server.ts        the program
├── build/               created by build.sh; not committed
└── node_modules/        created by install.sh; not committed
```
- **`package.json`** lista o compilador em `"devDependencies"`, para os
  pacotes de que o projeto precisa apenas durante o desenvolvimento [6]. As
  versões são exatas (`7.0.2`, não `^7.0.2`).
- **`package-lock.json`** registra um valor `integrity` para cada pacote:
  "A `sha512` or `sha1` Standard Subresource Integrity string for the
  artifact that was unpacked in this location" [7] (tradução livre: "Uma
  string Standard Subresource Integrity `sha512` ou `sha1` do artefato que foi
  descompactado neste local"). O `npm ci` falha se o arquivo de bloqueio não
  corresponder ao `package.json` [4].
- **`tsconfig.json`** é o arquivo que `tsc -p .` lê [5]. `"strict": true`
  ativa toda a família de opções estritas de verificação de tipos [8].
  `"types": ["node"]` é necessário porque "by default `types` is set to `[]`"
  (tradução livre: "por padrão, `types` é definido como `[]`") desde o
  TypeScript 6.0 [8]. `"outDir": "build"` envia os arquivos `.js` para
  `build/` [8]. `"module": "nodenext"` é a configuração que a documentação do
  TypeScript recomenda "for modern Node.js projects" [8] (tradução livre:
  "para projetos Node.js modernos").

## Passo a passo
Abra [`src/server.ts`](src/server.ts) ao lado desta lista.

1. **`import { createServer } from "node:http"`** carrega uma função do módulo
   `http`. O prefixo `node:` nomeia um módulo embutido no Node.js, portanto o
   npm não baixa nada para ele. Compare com a versão
   [web do Node.js](../../node/web/README.md), que precisa do pacote Express.
   Os tipos do módulo vêm de `@types/node` [1].
2. **`const port: number = Number(process.env.PORT ?? 8080)`** lê a variável
   de ambiente `PORT` e recorre a 8080 como padrão. Os valores de
   `process.env` são strings ou `undefined`. O `??` usa o lado direito quando
   o lado esquerdo é `undefined`, e `Number(...)` converte o texto em número.
   A anotação `: number` faz o `tsc` rejeitar qualquer outro tipo.
3. **`createServer((_request, response) => { ... })`** cria o servidor. A
   função executa uma vez para cada requisição. O `http.createServer` aceita
   um `requestListener` opcional [9]. O `tsc` infere os tipos dos dois
   parâmetros a partir das declarações em `@types/node`, portanto eles não
   precisam de anotação.
4. **`response.writeHead(200, { "Content-Type": "text/html; charset=utf-8" })`**
   envia o cabeçalho da resposta. "The status code is a 3-digit HTTP status
   code" [9] (tradução livre: "O código de status é um código de status HTTP
   de 3 dígitos"). O último argumento contém os cabeçalhos [9]; aqui ele
   define `Content-Type` como `text/html`, como mostra a saída de `curl -i`
   abaixo.
5. **`response.end("Hello, World!")`** envia o corpo. "The method,
   `response.end()`, MUST be called on each response" [9] (tradução livre: "O
   método `response.end()` DEVE ser chamado em cada resposta").
6. **`server.listen(port, "127.0.0.1", callback)`** inicia o servidor. O
   `http.Server` estende `net.Server` [9], e o host `"127.0.0.1"` mantém o
   servidor restrito a este computador. O callback executa quando o servidor
   está pronto.
7. **Nenhum laço para escrever.** O `listen` retorna imediatamente, e o
   arquivo termina, mas o programa continua em execução porque o servidor
   aberto mantém o Node.js à espera de requisições. A versão [cli](../cli/)
   não tinha nada para esperar, portanto terminava.

## Por que esta toolchain
- **`node:http` e nenhum framework:** a página precisa de uma rota, e o módulo
  embutido é suficiente. A versão [web](../../node/web/README.md) do Node.js
  usa o Express, que acrescenta roteamento; esta versão mostra o que o
  Node.js oferece sem ele.
- **`tsc` e Node.js:** o TypeScript 7.0 é "a 10x faster native port of
  TypeScript" (tradução livre: "uma versão nativa do TypeScript 10 vezes mais
  rápida"), e `npm install -D typescript` fornece "the new `tsc` executable"
  (tradução livre: "o novo executável `tsc`") [10]. O Node.js também pode
  executar um arquivo `.ts` diretamente. Ele "will replace TypeScript syntax
  with whitespace, and no type checking is performed" e "ignores
  `tsconfig.json` files" [11] (tradução livre: "substituirá a sintaxe do
  TypeScript por espaços em branco, e nenhuma verificação de tipos será
  realizada" e "ignora arquivos `tsconfig.json`"). Este exemplo usa o
  compilador para que os tipos sejam verificados e o modo estrito seja
  aplicado. Veja [../cli](../cli/README.md#why-this-toolchain).
- **Saída em CommonJS:** o `package.json` tem `"type": "commonjs"`, e o
  compilador escreve uma chamada `require("node:http")` para a linha
  `import`, como mostra `build/server.js`.
- **A porta 8080** é a convenção deste repositório para toda implementação
  web.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-11) | Node.js 26.8.2 (nvm), npm 12.2.1, TypeScript 7.0.2, `@types/node` 26.6.6. |
| macOS Apple Silicon | ⚠️ não verificado | Os mesmos comandos do Intel. O pacote `typescript` lista um pacote nativo separado para `darwin-arm64` [3]. |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | O `install.sh` não instala o Node.js: se a versão 24 ou mais recente estiver ausente, imprime os passos do nodejs.org [12] e para. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `install.sh` não instala o Node.js 24. Em seguida, execute `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` não encontrou o Node.js 24 ou mais recente e parou. Ele imprime `winget install --id OpenJS.NodeJS.LTS -e` [13]. Em seguida, execute `./run.sh` no Git Bash ou no WSL. |

No macOS, se o Node.js estiver ausente, o `install.sh` oferece
`brew install node` [14].

## Saída esperada
`./run.sh` (o servidor continua em execução até Ctrl+C):
```text
==> Start the web server on http://localhost:8080
    WHY: 'node build/server.js' listens on 127.0.0.1 (this computer only) and answers GET /.
    Open http://localhost:8080/ in your browser. Stop with Ctrl+C.
Listening on http://localhost:8080/ (Ctrl+C to stop)
```
Em um segundo terminal:
```sh
curl -i http://localhost:8080/
```
```text
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8
Date: Wed, 11 Nov 2026 19:19:23 GMT
Connection: keep-alive
Keep-Alive: timeout=5
Transfer-Encoding: chunked

Hello, World!
```
O navegador mostra: **Hello, World!**

![A página em http://localhost:8080/ mostrando "Hello, World!"](screenshot.png)

(Captura feita em 2026-11-11 com o Google Chrome 157 em modo headless:
`chrome --headless=new --window-size=640,240 --screenshot=screenshot.png http://localhost:8080/`.)

## Fontes
1. @types/node ("TypeScript definitions for node"). DefinitelyTyped, npm registry. <https://github.com/DefinitelyTyped/DefinitelyTyped/tree/master/types/node> (acessado em 2026-11-11)
2. Node.js Releases. OpenJS Foundation. <https://nodejs.org/en/about/previous-releases> (acessado em 2026-11-11)
3. typescript (package metadata: dist-tags, engines, license, platform packages). npm registry. <https://registry.npmjs.org/typescript> (acessado em 2026-11-11)
4. `npm ci`. npm Docs. <https://docs.npmjs.com/cli/commands/npm-ci> (acessado em 2026-11-11)
5. TypeScript compiler options: CLI commands, `--project`. Microsoft. <https://www.typescriptlang.org/docs/handbook/compiler-options.html> (acessado em 2026-11-11)
6. package.json (`devDependencies`). npm Docs. <https://docs.npmjs.com/cli/configuring-npm/package-json> (acessado em 2026-11-11)
7. package-lock.json. npm Docs. <https://docs.npmjs.com/cli/configuring-npm/package-lock-json> (acessado em 2026-11-11)
8. Reference for `tsconfig.json`: `strict`, `outDir`, `types`, `module`. Microsoft. <https://www.typescriptlang.org/tsconfig/> (acessado em 2026-11-11)
9. HTTP: `http.createServer()`, `response.writeHead()`, `response.end()`, `http.Server`. Node.js v26 Documentation. <https://nodejs.org/api/http.html> (acessado em 2026-11-11)
10. Announcing TypeScript 7.0. Microsoft, TypeScript blog, 2026-07-08. <https://devblogs.microsoft.com/typescript/announcing-typescript-7-0/> (acessado em 2026-11-11)
11. Modules: TypeScript. Node.js v26 Documentation. <https://nodejs.org/api/typescript.html> (acessado em 2026-11-11)
12. Download Node.js. OpenJS Foundation. <https://nodejs.org/en/download> (acessado em 2026-11-11)
13. `OpenJS.NodeJS.LTS` manifests. microsoft/winget-pkgs (GitHub). <https://github.com/microsoft/winget-pkgs/tree/master/manifests/o/OpenJS/NodeJS/LTS> (acessado em 2026-11-11)
14. node (Homebrew formula). Homebrew. <https://formulae.brew.sh/formula/node> (acessado em 2026-11-11)
