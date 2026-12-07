---
source: languages/smalltalk/desktop/README.md
source_sha: 8029b9d9495f0ae36a232af31866205ef9ec87e4
---
# Smalltalk · desktop: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Smalltalk](../README.md)

## O que é

Uma aplicação desktop que abre uma janela com `Hello, World!` usando o toolkit
de interface Morphic do Pharo 14. O Pharo 14.0 é baixado automaticamente pelo
`install.sh` para um cache local; não é preciso fazer nenhum download manual.

## Pré-requisitos

| Ferramenta | Versão utilizada | Por que é necessária |
|---|---|---|
| Pharo 14 | 14.0 (baixado pelo install.sh) | Imagem Smalltalk com o toolkit de interface Morphic |
| curl | sistema | Baixa o Pharo de files.pharo.org |
| `shasum`, `unzip` | sistema | Verificam o digest SHA-256 de cada download e depois o descompactam |

## Início rápido

```sh
./install.sh   # download Pharo 14 into ../.cache/pharo14/
./run.sh       # open the Hello World window
```

## Scripts explicados

| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Pergunta antes e depois baixa de files.pharo.org a imagem do Pharo 14 e a VM para o seu sistema em um cache compartilhado, confere o digest SHA-256 de cada ZIP com o `pharo-env.sh`, descompacta os arquivos e grava os launchers `pharo` e `pharo-ui` | O Pharo não está em nenhum gerenciador de pacotes; o projeto Pharo publica a imagem e a VM como arquivos ZIP |
| `run.sh` | Abre a janela Morphic com `pharo-ui Pharo.image st hello.st`; `--verify` define `TF_VERIFY=1`, de modo que a aplicação também imprime a saudação e fecha após cerca de 2 segundos | O Morphic precisa do launcher com interface gráfica; a autoverificação executa o mesmo código da janela |

## Estrutura de pastas

```text
desktop/
├── README.md      this file
├── install.sh     downloads Pharo 14 into ../.cache/pharo14/
├── pharo-env.sh   shared Pharo paths, download URLs and digests (sourced by install.sh and run.sh)
├── run.sh         opens the window; with --verify it also runs the self-check
├── screenshot.png the window, for "Expected output" below
└── hello.st       the Morphic source code
```

Local do cache: `languages/smalltalk/.cache/pharo14/` (ignorado pelo git).
Fonte: [files.pharo.org](https://files.pharo.org/get-files/140/)

## Passo a passo

1. **`greeting := 'Hello, World!'`** — atribui a string de saudação a uma
   variável temporária. No Smalltalk, `:=` é o operador de atribuição. Os
   literais de string usam aspas simples. Compare com
   `let greeting = "Hello, World!"` em JavaScript.

2. **`window := SystemWindow labelled: 'Hello World'`** — cria uma janela com
   título. `SystemWindow` é a classe de janela padrão do framework Morphic do
   Pharo 14. `labelled:` é um método de fábrica do lado da classe que define o
   título da janela. Compare com o `JFrame("Hello World")` do Java ou o
   `tk.Tk()` do Python.

3. **`text := TextMorph new`** — cria um morph de exibição de texto.
   `TextMorph` é um Morph que mostra texto editável ou somente leitura. Todo
   elemento de interface no Morphic é um Morph — um objeto que sabe se
   desenhar e responder a eventos.

4. **`text contents: greeting`** — define o conteúdo do texto. O Smalltalk usa
   mensagens de palavra-chave (mensagens com dois-pontos) para passar
   argumentos: `contents:` é o setter do texto exibido. Compare com
   `label.text = greeting` em Swift.

5. **`window addMorph: text frame: (0 @ 0 corner: 1 @ 1)`** — adiciona o
   TextMorph como filho da área de conteúdo da janela, abaixo da barra de
   título. O quadro é uma fração dessa área (aqui, toda ela). O Morphic usa
   uma árvore de Morphs; cada Morph pode conter sub-Morphs.
   Compare com o `appendChild` do HTML ou o `frame.add(label)` do Java.

6. **`window openInWorld`** — abre a janela no Morphic World (a superfície
   principal de exibição). Depois dessa chamada, o laço de eventos do Pharo
   mantém a janela ativa até que o usuário a feche.

## Por que esta toolchain

O Morphic é o framework de GUI original do Smalltalk, criado no Xerox PARC como
parte do Smalltalk-80. Ele está incluído no Pharo e é a forma padrão de criar
aplicações gráficas em Smalltalk. Todo elemento de interface é um Morph — um
objeto que sabe se desenhar e responder a eventos. Fonte: [Pharo documentation](https://pharo.org/documentation).

### O fluxo de trabalho baseado em imagem

O Pharo é um sistema **baseado em imagem**. Ao contrário da maioria das
linguagens, em que o código-fonte é compilado para um executável, o Pharo
mantém um instantâneo de um sistema em execução (a "imagem") que guarda todos
os objetos, incluindo classes e métodos compilados, como as bibliotecas, o
toolkit de interface e qualquer código que você tenha escrito. A VM é um programa
separado que carrega a imagem. Quando o Pharo é iniciado com
`pharo-ui Pharo.image st file.st`, a VM carrega a imagem e avalia o arquivo
dentro dela. Fonte: [Pharo by Example](https://books.pharo.org/updated-pharo-by-example/).

## Notas por plataforma

| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-19) | Pharo 14.0, baixado pelo install.sh |
| macOS Apple Silicon | ⚠️ não verificado | O `install.sh` baixa `pharo-vm-Darwin-arm64-stable.zip` |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | O `install.sh` baixa `pharo-vm-Linux-x86_64-stable.zip` (somente x86_64); o Xvfb fornece o display. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o download do Pharo não correspondeu ao checksum em `pharo-env.sh`. O ZIP da VM está listado na página de arquivos do Pharo [5]. Execute `./install.sh` e `./run.sh`. |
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

Uma janela com o título "Hello World" abre dentro da janela do Pharo, mostrando
o texto `Hello, World!`. O Pharo também abre sua própria janela de boas-vindas
(Welcome) atrás dela.

![A janela do Pharo com a janela "Hello World" na frente, mostrando o texto "Hello, World!"](screenshot.png)

(Capturada em 2026-11-19 no macOS Intel com `screencapture -x -o -l <window-id> screenshot.png`,
que captura apenas essa janela. Requer a permissão Screen & System Audio
Recording em System Settings → Privacy & Security.)
No modo `--verify`: a janela abre, `Hello, World!` é impresso na saída padrão
(stdout) e o Pharo encerra após cerca de 2 segundos.

## Fontes

1. Pharo by Example (updated). Ducasse, Zagidulin, Hess, Chloupis. <https://books.pharo.org/updated-pharo-by-example/> (acessado em 2026-11-17)
2. Pharo download (get.pharo.org). Pharo Project. <https://get.pharo.org> (acessado em 2026-11-19)
3. Pharo by Example 5. Pharo consortium (2024). <https://books.pharo.org/pharo-by-example/> (acessado em 2026-11-10)
4. Morphic documentation. Pharo Project. <https://pharo.org/documentation> (acessado em 2026-11-10)
5. Pharo 14 files (image and VM ZIPs). Pharo Project. <https://files.pharo.org/get-files/140/> (acessado em 2026-11-19)
