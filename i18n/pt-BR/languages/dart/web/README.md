---
source: languages/dart/web/README.md
source_sha: ed6aae9a34f790def31d6a016287c8ef9e00649d
---
# Dart · web: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Dart](../README.md)

## O que é

Um servidor web que responde a toda requisição HTTP para `/` com uma página HTML contendo `Hello, World!`. Ele usa apenas a biblioteca padrão do Dart (`dart:io`), sem framework de terceiros.

## Pré-requisitos

| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Dart SDK | 3.13.7 (verificado em 2026-11-19) | A VM do Dart executa o server.dart |

## Início rápido

```sh
./install.sh   # check / install the Dart SDK (asks before installing)
./run.sh       # start the server (stop with Ctrl+C)
```

Abra <http://localhost:8080/> no navegador.

## Scripts explicados

| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica o comando `dart`; se ele não existir, instala pelo Homebrew ou pelo APT, perguntando antes de cada etapa | A VM do Dart é necessária para executar o server.dart |
| `run.sh` | Executa `dart server.dart`; `--verify` inicia o servidor, faz uma requisição com curl e o encerra | Serve a página HTML em localhost:8080 |

## Estrutura de pastas

```text
web/
├── README.md      this file
├── install.sh     checks / installs the Dart SDK
├── run.sh         runs the server
├── screenshot.png the page in a browser, for "Expected output" below
└── server.dart    the source code
```

Referência de layout: [HttpServer class](https://api.dart.dev/dart-io/HttpServer-class.html) — um único arquivo `.dart` é um servidor completo.

## Passo a passo

1. **`import 'dart:io';`** — `dart:io` é a biblioteca padrão para operações de E/S: arquivos, sockets, HTTP. Ela só está disponível na execução na VM do Dart (não quando o código é compilado para JavaScript no navegador). Referência: [dart:io library](https://api.dart.dev/dart-io/dart-io-library.html).

2. **`final port = ...`** — O número da porta é lido da variável de ambiente `PORT`, com `8080` como padrão. `Platform.environment` é um mapa das variáveis de ambiente. No macOS 12 e posteriores, a porta 5000 costuma estar ocupada pelo serviço AirPlay Receiver; por isso, usa-se a 8080.

3. **`void main() async`** — A função `main` é o ponto de entrada. Ela é declarada `async` porque usa `await` para esperar o servidor iniciar. O modelo `async`/`await` do Dart é semelhante ao do JavaScript. Referência: [Asynchronous programming](https://dart.dev/libraries/async/async-await).

4. **`await HttpServer.bind('localhost', port)`** — `HttpServer.bind` cria um servidor que escuta em `localhost` (127.0.0.1) na porta indicada. Ele retorna um `Future<HttpServer>`, por isso usa-se `await`. O servidor escuta apenas em localhost, não em todas as interfaces de rede.

5. **`await for (final request in server)`** — O servidor é um stream assíncrono de objetos `HttpRequest`. O `await for` processa cada requisição à medida que ela chega. É o equivalente, no Dart, de um laço de eventos baseado em callbacks.

6. **`request.response ...`** — A resposta é configurada com o operador de cascata (`..`), que permite encadear chamadas de método no mesmo objeto. `statusCode` recebe 200 (OK), `contentType` recebe HTML e o corpo é escrito com `write()`. `close()` envia a resposta e fecha a conexão.

## Por que esta toolchain

O HttpServer do `dart:io` é o servidor HTTP de mais baixo nível da biblioteca padrão do Dart. Ele não exige pacotes e funciona em qualquer plataforma que ofereça suporte à VM do Dart (macOS, Linux, Windows). Para servidores maiores, o pacote [Shelf](https://pub.dev/packages/shelf), da equipe do Dart (publicador `tools.dart.dev`), oferece "a model for web server middleware that encourages composition and easy reuse" [5] (tradução livre: "um modelo para middleware de servidor web que incentiva a composição e a reutilização fácil"). Para um exemplo Hello World, a biblioteca padrão basta. Referência: [dart:io documentation](https://api.dart.dev/dart-io/dart-io-library.html).

## Notas por plataforma

| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-19) | Dart SDK 3.13.7, `dart-sdk` do Homebrew |
| macOS Apple Silicon | ⚠️ não verificado | O `dart-sdk` do Homebrew oferece builds para arm64 |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | O Dart é instalado a partir do repositório APT do Google. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. Adicione o repositório do Google [11] e, em seguida, execute `sudo apt-get install dart` [12]. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` não encontrou nenhum Dart SDK e parou. Instale-o com `winget install --id Google.DartSDK`, o comando da página do Dart [12], e, em seguida, execute `./run.sh` no Git Bash ou no WSL. |

**A chave de assinatura do Google é verificada pela impressão digital (fingerprint), não pelo digest.** No Linux,
o `install.sh` grava a chave do repositório APT do Google em
`~/.cache/hello-world-dart/linux_signing_key.pub` e verifica se a chave
primária tem a impressão digital que o Google publica, `EB4C 1BFD 4F04 2F6D DDCC EC91 7721
F63B D38B 4796` [11], antes de adicionar a chave. O Google não publica um digest
do arquivo e assina com subchaves desta chave, rotacionadas periodicamente [11]; por isso,
o arquivo muda com o tempo.

## Saída esperada

O servidor inicia e escuta em `http://localhost:8080/`. Um navegador ou o `curl` mostra:

```html
<html><body><p>Hello, World!</p></body></html>
```

![A página em http://localhost:8080/ exibindo "Hello, World!"](screenshot.png)

(Captura feita em 2026-11-19 com o Google Chrome headless:
`chrome --headless=new --window-size=640,240 --screenshot=screenshot.png http://localhost:8080/`.)

## Fontes

1. dart:io library. Dart Team, Google. <https://api.dart.dev/dart-io/dart-io-library.html> (acessado em 2026-11-20)
2. HttpServer class. Dart Team, Google. <https://api.dart.dev/dart-io/HttpServer-class.html> (acessado em 2026-11-20)
3. Asynchronous programming: futures and async/await. Dart Team, Google. <https://dart.dev/libraries/async/async-await> (acessado em 2026-11-06)
4. The main() function. Dart Team, Google. <https://dart.dev/language/functions#the-main-function> (acessado em 2026-11-06)
5. shelf. Dart Team, Google (publisher tools.dart.dev). <https://pub.dev/packages/shelf> (acessado em 2026-11-20)
11. Linux Software Repositories. Google. <https://www.google.com/linuxrepositories/> (acessado em 2026-11-19)
12. Get Dart. Dart Team, Google. <https://dart.dev/get-dart> (acessado em 2026-11-25)
