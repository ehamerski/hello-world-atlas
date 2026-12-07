---
source: languages/smalltalk/web/README.md
source_sha: 6f2172c81566c968dfc9cb956aa91f8442fcd8ba
---
# Smalltalk · web: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Smalltalk](../README.md)

## O que é

Um servidor web que responde a toda requisição HTTP para `/` com uma página
HTML que contém `Hello, World!`. Usa o Zinc HTTP Components, a biblioteca HTTP
padrão incluída na imagem do Pharo 14. O Pharo 14.0 é baixado automaticamente
pelo `install.sh` para um cache local.

## Pré-requisitos

| Ferramenta | Versão utilizada | Por que é necessária |
|---|---|---|
| Pharo 14 | 14.0 (baixado pelo install.sh) | Imagem Smalltalk com o Zinc HTTP Components |
| curl | sistema | Baixa o Pharo de files.pharo.org; consulta o servidor no --verify |
| `shasum`, `unzip` | sistema | Verificam o digest SHA-256 de cada download e depois o descompactam |

## Início rápido

```sh
./install.sh   # download Pharo 14 into ../.cache/pharo14/
./run.sh       # start the server (stop with Ctrl+C)
```

Abra <http://localhost:8080/> no navegador.

## Scripts explicados

| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Pergunta antes e depois baixa de files.pharo.org a imagem do Pharo 14 e a VM para o sistema do leitor em um cache compartilhado, confere o digest SHA-256 de cada ZIP com o `pharo-env.sh`, descompacta os arquivos e grava os launchers `pharo` e `pharo-ui` | O Pharo não está em nenhum gerenciador de pacotes; o projeto Pharo publica a imagem e a VM como arquivos ZIP |
| `run.sh` | Sem verificação: executa `pharo server.st` em modo headless; `--verify`: inicia em segundo plano, faz uma requisição com curl e encerra | O launcher headless executa o Pharo sem display |

## Estrutura de pastas

```text
web/
├── README.md      this file
├── install.sh     downloads Pharo 14 into ../.cache/pharo14/
├── pharo-env.sh   shared Pharo paths, download URLs and digests (sourced by install.sh and run.sh)
├── run.sh         starts the server or runs the headless self-check
├── screenshot.png the page in a browser, for "Expected output" below
└── server.st      the Zinc HTTP server source code
```

Local do cache: `languages/smalltalk/.cache/pharo14/` (ignorado pelo git).
Fonte: [files.pharo.org](https://files.pharo.org/get-files/140/)

## Passo a passo

1. **`port := (OSEnvironment current at: 'PORT' ifAbsent: ['8080']) asInteger`** —
   lê a variável de ambiente `PORT` e a converte em inteiro. `OSEnvironment
   current` dá acesso ao ambiente do processo no Pharo 14. `ifAbsent:` é uma
   mensagem de palavra-chave que retorna o valor do bloco quando a chave não
   existe. Compare com `int(os.environ.get("PORT", 8080))` em Python.

2. **`server := ZnServer startOn: port`** — cria e inicia um servidor HTTP
   Zinc. `ZnServer` é a classe principal do Zinc HTTP Components. `startOn:` é
   um método de fábrica do lado da classe que associa o servidor à porta
   indicada e inicia o laço de escuta de forma síncrona. Compare com o
   `http.createServer().listen(port)` do Node.js.

3. **`server onRequestRespond: [:request | ...]`** — registra um bloco tratador.
   O bloco recebe um `ZnRequest` e deve retornar um `ZnResponse`. O Zinc
   encaminha toda requisição recebida a esse bloco. Compare com o
   `app.get('/', ...)` do Express.

4. **`ZnResponse ok: (ZnEntity html: '...')`** — monta a resposta HTTP. `ok:`
   envolve uma entidade em uma resposta 200 OK. `ZnEntity html:` envolve uma
   string em uma entidade `text/html` com o cabeçalho Content-Type correto.
   Compare com o `res.send('<html>...')` do Express.

5. **`Transcript show: ...; nl`** — imprime no Transcript do Pharo (a saída
   padrão em modo headless). O ponto e vírgula (`;`) envia a mensagem seguinte
   ao mesmo receptor (cascata). `nl` acrescenta uma quebra de linha. Compare
   com o `console.log(...)` do JavaScript.

6. **`[ server isRunning ] whileTrue: [...]`** — um laço do Smalltalk que
   executa enquanto o bloco de condição for verdadeiro. `Delay forMilliseconds: 500`
   espera 500 ms a cada iteração para evitar espera ocupada. Isso mantém o
   script ativo até que o processo seja encerrado.

## Por que esta toolchain

O Zinc HTTP Components é a biblioteca HTTP padrão do Pharo Smalltalk. Ele
oferece recursos de cliente e de servidor, incluindo o `ZnServer` para criar
servidores HTTP. O Zinc está incluído por padrão na imagem do Pharo 14, de
modo que não são necessários pacotes adicionais. É o equivalente em Smalltalk
ao módulo `http` do Node.js. Fonte: [Zinc HTTP Components](https://github.com/svenvc/zinc).

### O fluxo de trabalho baseado em imagem

O Pharo é um sistema **baseado em imagem**. Quando o leitor executa
`pharo Pharo.image st server.st`, a VM carrega a imagem (que contém toda a
biblioteca padrão, incluindo o Zinc) e avalia o `server.st` dentro dela. A
imagem fornece todas as classes e métodos sem uma etapa de compilação
separada. Fonte: [Pharo by Example](https://books.pharo.org/updated-pharo-by-example/).

## Notas por plataforma

| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-10) | Pharo 14.0, baixado pelo install.sh |
| macOS Apple Silicon | ⚠️ não verificado | O `install.sh` baixa `pharo-vm-Darwin-arm64-stable.zip` |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | O `install.sh` baixa `pharo-vm-Linux-x86_64-stable.zip` (somente x86_64); modo headless. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o download do Pharo não correspondeu ao checksum em `pharo-env.sh`. O ZIP da VM está listado na página de arquivos do Pharo [5]. Execute `./install.sh` e `./run.sh`. |
| Windows (Git Bash) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` precisa do `shasum` para verificar o download, e o Git Bash do runner não o tem. O `install.sh` baixa `pharo-vm-Windows-x86_64-stable.zip` e inicia o `PharoConsole.exe`; o ZIP está listado na página de arquivos do Pharo [5]. Execute `./run.sh` no Git Bash. |

**Digests de download.** O Pharo não publica checksums; por isso, os digests
SHA-256 do `pharo-env.sh` foram calculados com `shasum -a 256` sobre arquivos
baixados de files.pharo.org em 2026-11-19. A imagem é um build fixo (build 789,
commit `e649a7f87c`). Os ZIPs da VM são os arquivos `stable` que o próprio
get.pharo.org baixa, de modo que seus nomes permanecem os mesmos quando o
Pharo publica uma nova VM. Se um download deixar de corresponder ao seu
digest, o `install.sh` para antes de descompactar qualquer coisa; confira o
novo arquivo e depois atualize o digest no `pharo-env.sh`.

## Saída esperada

O servidor inicia e escuta em `http://localhost:8080/`. Um navegador ou o `curl`
mostra:

```html
<html><body><p>Hello, World!</p></body></html>
```

![A página em http://localhost:8080/ mostrando "Hello, World!"](screenshot.png)

(Capturada em 2026-11-19 com o Google Chrome em modo headless:
`chrome --headless=new --window-size=640,240 --screenshot=screenshot.png http://localhost:8080/`.)

## Fontes

1. Zinc HTTP Components. Sven Van Caekenberghe. <https://github.com/svenvc/zinc> (acessado em 2026-11-17)
2. Pharo by Example (updated). Ducasse, Zagidulin, Hess, Chloupis. <https://books.pharo.org/updated-pharo-by-example/> (acessado em 2026-11-17)
3. Pharo download (get.pharo.org). Pharo Project. <https://get.pharo.org> (acessado em 2026-11-19)
4. ZnServer API. Pharo consortium. <https://pharo.org/documentation> (acessado em 2026-11-10)
5. Pharo 14 files (image and VM ZIPs). Pharo Project. <https://files.pharo.org/get-files/140/> (acessado em 2026-11-19)
