---
source: languages/delphi/desktop/README.md
source_sha: 838ac4fa85358bd97566bbc7781eb9ddf01acd9e
---
# Delphi · desktop: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Delphi](../README.md)

> 🔶 O código-fonte está no dialeto Delphi do Object Pascal, compilado pelo
> Free Pascal 3.2.2 (`{$mode delphi}`) com a biblioteca de componentes Lazarus
> 4.8 (LCL); o Embarcadero Delphi em si não é utilizado.

## O que é
Um programa desktop, escrito no dialeto Delphi, que abre uma janela com o
título `Hello, World!` e o mesmo texto em seu centro. A janela é um formulário,
uma classe que herda de `TForm`, e o texto é um componente `TLabel`.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Free Pascal (`fpc`) | 3.2.2 (instalador oficial para macOS, SHA-256 verificado) | compila o programa; o Lazarus o chama |
| Lazarus `lazbuild` | 4.8 (arquivo de código-fonte, SHA-256 verificado, `make lazbuild`) | lê `hello.lpi` e compila a LCL e o programa |
| Ferramentas de linha de comando da Apple | do macOS | o linker e o montador que o `fpc` chama |

## Início rápido
```sh
./install.sh   # check / install Free Pascal 3.2.2 and lazbuild 4.8 (asks before each install)
./build.sh     # build hello.lpi into build/hello (the first build also compiles the LCL)
./run.sh       # open the window; close it to end the program
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica o `fpc` e depois o `lazbuild`. No macOS, instala o Free Pascal a partir do instalador oficial e compila o `lazbuild` a partir do arquivo de código-fonte do Lazarus 4.8 (`make lazbuild`). Os dois downloads são conferidos com SHA-256 | o projeto é compilado pela própria ferramenta de build do Lazarus |
| `build.sh` | Executa `lazbuild --lazarusdir=… --pcp=… --bm=Default hello.lpi` | o `lazbuild` lê o arquivo do projeto, de modo que as units, os pacotes e o widget set não precisam ser digitados à mão |
| `run.sh` | Executa `build/hello`. `--verify` define `TF_VERIFY=1`: o programa imprime `Hello, World!` e fecha a janela após cerca de 2 segundos | o `verify-all.sh` precisa poder terminar por conta própria |
| `lazarus-env.sh` | Define as versões do Free Pascal e do Lazarus, os digests, as pastas e as opções do `lazbuild` (carregado com source, não executado) | compartilhado pelos três scripts |

## Estrutura de pastas
```text
desktop/
├── README.md          this file
├── install.sh         checks / installs fpc and lazbuild
├── lazarus-env.sh     versions, SHA-256 digests, folders (sourced)
├── build.sh           runs lazbuild on hello.lpi
├── run.sh             runs build/hello (--verify = TF_VERIFY=1)
├── hello.lpi          the Lazarus project (LCL, Cocoa widget set, build mode Default)
├── hello.lpr          the program (Delphi dialect, one form class)
├── screenshot.png     the window on macOS (used below)
└── build/             generated files, ignored by git
```
Referência do formato do projeto: os projetos de exemplo no arquivo de
código-fonte do Lazarus 4.8 (`examples/pen_brush/project1.lpi`).

## Passo a passo
O `hello.lpr`, em ordem:

1. **`program hello;`** e **`{$mode delphi}{$H+}`**. O modo seleciona o dialeto
   Delphi; `{$H+}` faz de `String` uma string longa.
2. **`uses Interfaces, ...`**. `Interfaces` deve ser a primeira unit: ela
   conecta a LCL ao widget set Cocoa no macOS. As demais units são os
   formulários, os controles, os gráficos e os controles padrão da LCL, além
   dos auxiliares de `SysUtils`.
3. **`TMainForm = class(TForm)`** declara a janela. Seus campos guardam o
   rótulo e um temporizador, e `CloseTimerFired` é um tratador de evento (um
   método).
4. **`constructor TMainForm.Create`** chama `inherited Create` primeiro,
   define o título e o tamanho e cria um `TLabel` com `Parent := Self` (um
   componente filho pertence ao seu formulário pai).
5. **`GetEnvironmentVariable('TF_VERIFY') = '1'`**: no modo de verificação, o
   programa imprime a linha e inicia um `TTimer` que chama `Close` após 2
   segundos.
6. **`Application.CreateForm(TMainForm, MainForm)`** cria o formulário, e
   **`Application.Run`** executa o laço de eventos até o formulário principal
   fechar.

Diferenças em relação a outras linguagens neste repositório: a janela é uma
classe com métodos de evento (não uma função), e o arquivo do projeto
(`hello.lpi`) é separado do código-fonte. Compare com o
[desktop do Pascal](../../pascal/desktop/README.md), que usa a mesma LCL.

## Por que esta toolchain
- **O Lazarus** é um IDE gratuito e uma biblioteca de componentes (LCL) para o
  Free Pascal [1][2].
- **O Free Pascal 3.2.2** compila o programa [3]; o Lazarus 4.8 é lançado com
  ele [2].
- **O Delphi** (Embarcadero; edições pagas e uma Community Edition gratuita
  [4]) é o produto que dá nome ao dialeto. Ele não é utilizado aqui [4].

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-10) | `build.sh`, `run.sh --verify` e a captura de tela da janela abaixo. O `install.sh` executou pelo caminho rápido (lazbuild presente) |
| macOS Apple Silicon | ⚠️ não verificado | os mesmos passos; não executado |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | O `install.sh` instala `fpc`, `lazarus` e `libgtk2.0-dev` com `apt-get`. O arquivo do projeto seleciona o Cocoa, portanto o `hello.lpi` precisa ser alterado para `gtk2` antes (não testado). Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | o `install.sh` para e aponta para as páginas de download do Free Pascal e do Lazarus. Não executado. Baixe o Free Pascal e o Lazarus nas páginas de [2] e [3] e, em seguida, execute `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
`./run.sh` abre esta janela (a barra de título e o texto são ambos `Hello, World!`):

![A janela da LCL do Lazarus com o título "Hello, World!" e o texto "Hello, World!" centralizado nela](screenshot.png)

A captura de tela foi feita em 2026-11-10 no macOS Intel com
`screencapture -x -o -l <window-id> screenshot.png`, que captura somente
aquela janela (o identificador da janela foi encontrado com um pequeno script
Swift que lê a lista de janelas).

`./run.sh --verify` imprime a linha e termina após cerca de 2 segundos:
```text
Hello, World!
```

## Fontes
1. Lazarus home page (LCL, Lazarus 4.8). Lazarus. <https://www.lazarus-ide.org/> (acessado em 2026-11-10)
2. Lazarus downloads (the source archive used by install.sh, "Lazarus 4.8 which is accompanied by FPC 3.2.2"). Lazarus. <https://www.lazarus-ide.org/index.php?page=downloads> (acessado em 2026-11-10)
3. Free Pascal home page and User's Guide (compiler modes, Delphi mode). Free Pascal. <https://www.freepascal.org/> and <https://gitlab.com/freepascal.org/fpc/documentation/-/blob/main/tex/user.tex> (acessado em 2026-11-10)
4. Embarcadero Delphi product page. Embarcadero Technologies. <https://www.embarcadero.com/products/delphi> (acessado em 2026-11-20)
