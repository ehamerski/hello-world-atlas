---
source: languages/objectivec/web/README.md
source_sha: c16e94f655ca1dd2eb46f6f426813e79e593dab1
---
# Objective-C · web: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Objective-C](../README.md)

## O que é

Um servidor HTTP/1.1 mínimo que escuta em `localhost:8080` e responde a cada
requisição com `Hello, World!` em uma página HTML. Construído com BSD sockets
e Foundation, sem bibliotecas ou frameworks adicionais.

## Pré-requisitos

| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Clang | 21.0.0 (Apple clang) | Compila o código-fonte Objective-C |
| Framework Foundation | sistema macOS | NSString, NSLog |
| GNUstep (somente Linux) | GNUstep (`gnustep-devel`) | Runtime compatível com o Foundation no Linux |

## Início rápido

```sh
./install.sh   # check the toolchain
./build.sh     # compile server.m → server
./run.sh       # start the server (stop with Ctrl+C)
```

Abra <http://localhost:8080/> no navegador.

## Scripts explicados

| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica o suporte a ObjC do clang e o Foundation (ou o GNUstep no Linux) | O compilador e o Foundation são pré-requisitos do build.sh |
| `build.sh` | Executa `clang -framework Foundation server.m -o server` (macOS) ou o equivalente do GNUstep (Linux) | Compila o server.m em um executável nativo |
| `run.sh` | Executa `./server`; `--verify`: inicia em segundo plano, faz uma requisição com curl e encerra | O binário do servidor inicia o laço de aceitação; o --verify comprova que ele responde |

## Estrutura de pastas

```text
web/
├── README.md      this file
├── install.sh     checks the toolchain
├── build.sh       compiles server.m → server
├── run.sh         starts the server
├── screenshot.png the page in a browser, for "Expected output" below
└── server.m       the HTTP server source code
```

Fonte: [Foundation framework](https://developer.apple.com/documentation/foundation),
[POSIX socket API](https://pubs.opengroup.org/onlinepubs/9799919799/basedefs/sys_socket.h.html)

## Passo a passo

1. **`signal(SIGINT, handle_signal)`** — registra um tratador de sinal para
   Ctrl+C (SIGINT) e SIGTERM. O tratador fecha o socket do servidor para que
   `accept()` retorne imediatamente, permitindo que o laço principal termine
   de forma limpa. Compare com o `process.on('SIGINT', ...)` do Node.js.

2. **`socket(AF_INET, SOCK_STREAM, 0)`** — cria um socket TCP/IPv4. `AF_INET`
   especifica o IPv4; `SOCK_STREAM` especifica o TCP (fluxo de bytes
   confiável e ordenado). O descritor de arquivo retornado (`g_server_fd`)
   identifica o socket em todas as chamadas seguintes. Compare com o
   `socket.socket()` do Python.

3. **`setsockopt(..., SO_REUSEADDR, ...)`** — permite que o servidor associe
   novamente a mesma porta logo após ser reiniciado, sem esperar o período
   TIME_WAIT do kernel (normalmente 60 s). Sem isso, reiniciar o servidor
   rapidamente falha com "Address already in use". Compare com o
   `socket.SO_REUSEADDR` do Python.

4. **`bind(g_server_fd, &addr, sizeof(addr))`** — associa o socket ao endereço
   `127.0.0.1:PORT`. Associar a 127.0.0.1 (INADDR_LOOPBACK) significa que
   somente conexões locais são aceitas. Compare com o
   `server.listen(PORT, '127.0.0.1')` do Node.js.

5. **`listen(g_server_fd, 10)`** — marca o socket como passivo (pronto para
   aceitar conexões). O segundo argumento (10) é o backlog: o número máximo de
   conexões pendentes na fila antes que o kernel comece a recusar novas.

6. **`NSString *response = [NSString stringWithFormat: ...]`** — monta a
   resposta HTTP com a `NSString` do Foundation. A resposta inclui a linha de
   status HTTP, os cabeçalhos (`Content-Type`, `Content-Length`,
   `Connection: close`), uma linha em branco e o corpo HTML. `%lu` formata o
   tamanho em bytes; `%@` insere a string do corpo. Compare com o sprintf do C
   ou a interpolação de strings do Swift.

7. **`accept(g_server_fd, NULL, NULL)`** — bloqueia até que um cliente se
   conecte e retorna um novo descritor de arquivo para essa conexão. O laço
   principal aceita uma conexão por vez (thread única), o que basta para uma
   demonstração.

8. **`recv(client_fd, buf, ...)`** — lê a requisição HTTP em um buffer. O laço
   lê até encontrar `\r\n\r\n` (o fim dos cabeçalhos HTTP) ou até que o buffer
   fique cheio. O corpo da requisição não é lido (requisições GET não têm
   corpo).

9. **`write(client_fd, resp_bytes, resp_len)`** — envia a resposta HTTP. Os
   bytes da resposta vêm de `[response UTF8String]`, que retorna um ponteiro
   para string C válido dentro do bloco `@autoreleasepool`.

10. **`close(client_fd)`** — fecha a conexão. Como a resposta inclui
    `Connection: close`, o navegador sabe que não deve reutilizar a conexão.

## Por que esta toolchain

Os BSD sockets são a API de rede padrão do POSIX, disponível no macOS, no
Linux e na maioria dos sistemas do tipo Unix. O Foundation oferece o
tratamento de strings do Objective-C (NSString) e o registro de logs (NSLog).
Juntos, eles permitem que o programa sirva HTTP sem nenhuma biblioteca ou
framework de terceiros. Isso mantém a lista de dependências mínima e deixa o
modelo HTTP explícito.

No Linux, o [GNUstep] fornece uma implementação compatível do Foundation, de
modo que o mesmo código-fonte compila com flags de linker diferentes. Fonte:
[GNUstep](https://www.gnustep.org/).

## Notas por plataforma

| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-10) | Clang 21.0.0, Foundation pelas Xcode CLI tools |
| macOS Apple Silicon | ⚠️ não verificado | Mesmos comandos; binário universal |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | GNUstep (`apt-get install gnustep-devel`). Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, nenhum `clang` foi instalado. Em seguida, execute `./build.sh` e `./run.sh`; veja [6] para o pacote. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | Requer o GNUstep pelo WSL. Instale o WSL com `wsl --install` em um PowerShell de administrador [7], abra o shell do Ubuntu, siga os passos do Linux e execute `./build.sh` e `./run.sh` ali. |

## Saída esperada

```
$ curl -i http://localhost:8080/
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8
Content-Length: 46
Connection: close

<html><body><p>Hello, World!</p></body></html>
```

O navegador mostra: **Hello, World!**

![A página em http://localhost:8080/ mostrando "Hello, World!"](screenshot.png)

(Capturada em 2026-11-19 com o Google Chrome em modo headless:
`chrome --headless=new --window-size=640,240 --screenshot=screenshot.png http://localhost:8080/`.)

## Fontes

1. POSIX socket API. The Open Group. <https://pubs.opengroup.org/onlinepubs/9799919799/basedefs/sys_socket.h.html> (acessado em 2026-11-10)
2. Foundation framework. Apple Inc. <https://developer.apple.com/documentation/foundation> (acessado em 2026-11-10)
3. HTTP/1.1 response format. RFC 9110. <https://www.rfc-editor.org/rfc/rfc9110> (acessado em 2026-11-10)
4. GNUstep — open-source Cocoa. <https://www.gnustep.org/> (acessado em 2026-11-10)
5. Clang compiler user manual. LLVM Project. <https://clang.llvm.org/docs/UsersManual.html> (acessado em 2026-11-10)
6. Package `gnustep-devel` (trixie). Debian. <https://packages.debian.org/stable/gnustep-devel> (acessado em 2026-11-25)
7. Windows Subsystem for Linux: Install WSL. Microsoft Learn. <https://learn.microsoft.com/windows/wsl/install> (acessado em 2026-11-25)
