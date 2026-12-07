---
source: languages/dart/cli/README.md
source_sha: 8fd5875c42bff38562b080081a1899d20af5d461
---
# Dart · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Dart](../README.md)

## O que é

Um programa de linha de comando que imprime `Hello, World!` na saída padrão. Ele usa apenas a biblioteca padrão do Dart, sem framework nem pacote de terceiros.

## Pré-requisitos

| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Dart SDK | 3.13.7 (verificado em 2026-11-06) | A VM do Dart executa o hello.dart diretamente |

## Início rápido

```sh
./install.sh   # check / install the Dart SDK (asks before installing)
./run.sh       # run it
```

## Scripts explicados

| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica o comando `dart`; se ele não existir, instala pelo Homebrew ou pelo APT, perguntando antes de cada etapa | A VM do Dart é necessária para executar o hello.dart |
| `run.sh` | Executa `dart hello.dart` (`--verify` faz o mesmo) | Compila e executa o programa em uma única etapa |

## Estrutura de pastas

```text
cli/
├── README.md      this file
├── install.sh     checks / installs the Dart SDK
├── run.sh         runs the program
└── hello.dart     the source code
```

Referência de layout: [The Dart language](https://dart.dev/language) — um único arquivo `.dart` é um programa completo.

## Passo a passo

1. **`void main()`** — Todo programa Dart precisa ter uma função `main`. Ela é o ponto de entrada, análoga a `int main()` em C ou a `public static void main(String[] args)` em Java. O Dart não exige a anotação do tipo de retorno (`void`), mas ela é uma boa prática. Referência: [The main() function](https://dart.dev/language/functions#the-main-function).

2. **`print('Hello, World!');`** — `print` é uma função de nível superior de `dart:core`, que é importada automaticamente. Ela converte o argumento em uma string, grava-a na saída padrão e acrescenta uma quebra de linha. Ao contrário do `printf` do C, ela não exige uma string de formato para uma saída simples.

## Por que esta toolchain

O Dart SDK (dart.dev) é a distribuição oficial do Google. Ele inclui a VM do Dart para executar programas, a ferramenta de linha de comando `dart` e o compilador de front-end, que o `dart compile kernel` também expõe. Para um programa cli simples, nenhuma ferramenta adicional é necessária. O SDK está disponível para macOS, Linux e Windows. Referência: [Get Dart](https://dart.dev/get-dart).

## Notas por plataforma

| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-06) | Dart SDK 3.13.7, `dart-sdk` do Homebrew |
| macOS Apple Silicon | ⚠️ não verificado | O `dart-sdk` do Homebrew oferece builds para arm64 |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | O Dart é instalado a partir do repositório APT do Google. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. Adicione o repositório do Google [7] e, em seguida, execute `sudo apt-get install dart` [3]. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` não encontrou nenhum Dart SDK e parou. Instale-o com `winget install --id Google.DartSDK`, o comando da página do Dart [3], e, em seguida, execute `./run.sh` no Git Bash ou no WSL. |

**A chave de assinatura do Google é verificada pela impressão digital (fingerprint), não pelo digest.** No Linux,
o `install.sh` grava a chave do repositório APT do Google em
`~/.cache/hello-world-dart/linux_signing_key.pub` e verifica se a chave
primária tem a impressão digital que o Google publica, `EB4C 1BFD 4F04 2F6D DDCC EC91 7721
F63B D38B 4796` [7], antes de adicionar a chave. O Google não publica um digest
do arquivo e assina com subchaves desta chave, rotacionadas periodicamente [7]; por isso,
o arquivo muda com o tempo.

## Saída esperada

```text
Hello, World!
```

## Fontes

1. The Dart language. Dart Team, Google. <https://dart.dev/language> (acessado em 2026-11-06)
2. The main() function. Dart Team, Google. <https://dart.dev/language/functions#the-main-function> (acessado em 2026-11-06)
3. Get Dart. Dart Team, Google. <https://dart.dev/get-dart> (acessado em 2026-11-06)
4. dart:core library. Dart Team, Google. <https://api.dart.dev/dart-core/dart-core-library.html> (acessado em 2026-11-20)
7. Linux Software Repositories. Google. <https://www.google.com/linuxrepositories/> (acessado em 2026-11-19)
