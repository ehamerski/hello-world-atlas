---
source: languages/smalltalk/cli/README.md
source_sha: 58829d1e9c1430de04366bbaa25c1b9fdb73fc21
---
# Smalltalk · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Smalltalk](../README.md)

## O que é

Um programa de linha de comando que imprime `Hello, World!` na saída padrão. Usa o GNU Smalltalk (gst), a implementação livre de Smalltalk mantida pelo Projeto GNU.

## Pré-requisitos

| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| GNU Smalltalk (gst) | 3.2.5 | O interpretador Smalltalk que executa o hello.st |

## Início rápido

```sh
./install.sh   # check / install GNU Smalltalk (asks before installing)
./run.sh       # run it
```

## Scripts explicados

| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica o comando `gst`; instala pelo Homebrew ou pelo APT se ele estiver ausente | O interpretador GNU Smalltalk é necessário para executar o hello.st |
| `run.sh` | Executa `gst hello.st` (`--verify` faz o mesmo) | Interpreta e executa o código-fonte Smalltalk |

## Estrutura de pastas

```text
cli/
├── README.md      this file
├── install.sh     checks / installs GNU Smalltalk
├── run.sh         runs the program
└── hello.st       the source code
```

Referência de organização: [GNU Smalltalk manual](https://www.gnu.org/software/smalltalk/manual/) — um único arquivo `.st` é um script completo.

## Passo a passo

1. **`'Hello, World!' displayNl.`** — Esta única linha faz tudo. No Smalltalk, todo valor é um objeto. `'Hello, World!'` é um literal String. `displayNl` é uma mensagem enviada ao objeto string. Ela imprime a string na saída padrão, seguida de uma quebra de linha. O ponto (`.`) encerra a instrução. Referência: [GNU Smalltalk manual](https://www.gnu.org/software/smalltalk/manual/).

2. **Comentários** — No Smalltalk, strings entre aspas duplas que não são atribuídas a uma variável servem como comentários. Este é o estilo tradicional de comentário do Smalltalk, usado desde o Smalltalk-80. Ao contrário da maioria das linguagens, o Smalltalk não tem um caractere especial de comentário; em vez disso, uma expressão string não atribuída é descartada. Referência: [Goldberg and Robson, Smalltalk-80](https://archive.org/details/smalltalk-80).

## Por que esta toolchain

O GNU Smalltalk (gst) é a implementação livre da linguagem Smalltalk, parte do Projeto GNU. Ele oferece suporte ao dialeto padrão do Smalltalk e executa scripts a partir da linha de comando, o que o torna adequado para programas cli. Embora as implementações Smalltalk comerciais (Pharo, VisualWorks, Dolphin) tenham mais recursos, o GNU Smalltalk é a opção mais acessível para aprender e para criar scripts. Referência: [GNU Smalltalk](https://www.gnu.org/software/smalltalk/).

## Notas por plataforma

| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-06) | GNU Smalltalk 3.2.5, `gnu-smalltalk` do Homebrew |
| macOS Apple Silicon | ⚠️ não verificado | O `gnu-smalltalk` do Homebrew oferece builds arm64 |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | Pacote APT `gnu-smalltalk`. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `gnu-smalltalk` não está nas listas de pacotes do Ubuntu 24.04. Em versões que não têm o pacote, compile a partir do código-fonte (veja a página do GNU Smalltalk [2]). Execute `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | Usar o WSL ou compilar a partir do código-fonte. Instale o WSL com `wsl --install` em um PowerShell de administrador [4] e, em seguida, siga os passos do Linux no shell do Ubuntu e execute `./run.sh` ali. |

## Saída esperada

```text
Hello, World!
```

## Fontes

1. GNU Smalltalk manual. GNU Project. <https://www.gnu.org/software/smalltalk/manual/> (acessado em 2026-11-06; cópia arquivada: <https://web.archive.org/web/20250123115149/https://www.gnu.org/software/smalltalk/manual/>, acessada em 2026-11-22)
2. GNU Smalltalk. GNU Project. <https://www.gnu.org/software/smalltalk/> (acessado em 2026-11-06; cópia arquivada: <https://web.archive.org/web/20261103070437/http://www.gnu.org/software/smalltalk/>, acessada em 2026-11-22)
3. Goldberg, A. and Robson, D. Smalltalk-80: The Language and Its Implementation. Addison-Wesley, 1983. <https://archive.org/details/smalltalk-80> (acessado em 2026-11-06)
4. Windows Subsystem for Linux: Install WSL. Microsoft Learn. <https://learn.microsoft.com/windows/wsl/install> (acessado em 2026-11-25)
