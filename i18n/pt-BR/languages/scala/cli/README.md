---
source: languages/scala/cli/README.md
source_sha: fb177ac60ce18767d284387c81cde9068f9a1225
---
# Scala · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Scala](../README.md)

## O que é
Um programa de console, escrito em Scala 3, que imprime uma linha: `Hello, World!`.
O compilador do Scala, `scalac`, traduz o programa para bytecode da Java Virtual Machine (JVM),
e o comando `scala` o executa na JVM [1][7].

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| JDK (`java`) | Eclipse Temurin 21.0.8 | O Scala 3.8 e posteriores exigem o JDK 17 ou posterior [3] |
| Scala 3 (`scalac`, `scala`) | 3.10.1, descompactado em `~/.local/scala3-3.10.1-x86_64-apple-darwin` | compila e executa o programa [4][5] |
| `curl`, `shasum`, `tar` | ferramentas do sistema macOS | baixam, verificam e descompactam o arquivo do Scala (somente se o Scala não estiver instalado) |

## Início rápido
```sh
./install.sh   # check the JDK and Scala (asks before installing)
./build.sh     # compile hello.scala into build/
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se há o JDK 17 ou posterior. Verifica se há o `scalac`. Se o Scala não estiver instalado, baixa o arquivo oficial, verifica seu checksum SHA-256 e o descompacta em `~/.local`. Pergunta antes de cada download ou instalação e nunca usa `sudo` por conta própria. Se nenhum JDK for encontrado, mostra o comando do Homebrew para o Temurin 21 e pergunta antes | O Scala executa na JVM e precisa de um compilador |
| `scala-env.sh` | Define a versão do Scala, o checksum do arquivo e a pasta de instalação, e coloca `scalac` e `scala` no `PATH` (carregado com source, não executado) | compartilhado pelos três scripts, para que encontrem o Scala sem depender do `PATH` do seu shell |
| `build.sh` | Cria `build/` e executa `scalac -d build hello.scala` | a JVM executa bytecode, não código-fonte Scala |
| `run.sh` | Executa `scala run --main-class hello --classpath build`. `--verify` executa o mesmo comando e termina | o `verify-all.sh` precisa de um comando que imprima `Hello, World!` e termine |

## Estrutura de pastas
```text
cli/
├── README.md       this file
├── install.sh      checks the JDK, checks or installs Scala
├── scala-env.sh    version, checksum, install folder, PATH (sourced)
├── build.sh        scalac -d build hello.scala
├── run.sh          scala run --main-class hello --classpath build
├── hello.scala     the program
├── build/          class files written by build.sh, ignored by git
└── .gitignore      ignores build/, .bsp/, and .scala-build/
```
O `scala run` cria `.bsp/` e `.scala-build/` na pasta atual. O Git
ignora ambas.

## Passo a passo
O `hello.scala` em ordem:

1. **`@main`** é uma anotação do Scala 3. Ela transforma o método seguinte
   no ponto de entrada do programa [2].
2. **`def hello(): Unit =`** define um método chamado `hello`. `Unit` é o
   tipo de retorno que significa "nenhum valor útil", como `void` em Java. O `=`
   inicia o corpo do método.
3. **`println("Hello, World!")`** imprime o texto e uma quebra de linha. Não precisa
   de importação nem de `System.out`.
4. O corpo é a linha indentada. O Scala 3 lê a indentação, portanto o
   programa não precisa de chaves nem de ponto e vírgula.

Diferenças em relação a outras linguagens deste repositório:

- No Scala 2, o ponto de entrada era um `object` com um método `main`, ou um
  `object` que estendia `App`. O Scala 3 substitui a abordagem com `App` por
  `@main` [2]. Este programa é um método de nível superior e não tem classe nem objeto.
- O método anotado não precisa de uma classe ao redor. O compilador gera uma classe
  chamada `hello` para ele, e o `run.sh` usa esse nome em `--main-class hello`.

Veja a comparação de linguagens em [docs/comparisons.md](../../../docs/comparisons.md).

## Por que esta toolchain
- O Scala 3.10.1 é um lançamento do Scala 3 que o projeto Scala publicou em
  2026-11-11 [5]. O código Scala executa na JVM [7].
- A documentação do Scala recomenda o instalador Coursier (`cs setup`) para
  uma configuração completa [4]. Esta pasta usa, em vez disso, o arquivo de lançamento oficial.
  Ele é um arquivo simples, não precisa de instalador e tem um checksum que o GitHub
  mostra ao lado do download [5].
- `scalac` é o compilador e `scala` é o executor [4]. O comando `scala`
  é o Scala CLI, que executa classes compiladas com `run` [6].
- A opção `-d` define a pasta de saída [8]. Com o Scala 3.10.1, a pasta
  precisa existir: sem `build/`, o `scalac` informa que ela "does not exist or
  is not a directory or .jar file" (tradução livre: "não existe ou não é um diretório nem um arquivo .jar"). O `build.sh` a cria.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-20) | Scala 3.10.1, Eclipse Temurin 21.0.8; `install.sh`, `build.sh`, `run.sh` e `run.sh --verify` executados a partir de um shell limpo |
| macOS Apple Silicon | ⚠️ não verificado | O `scala-env.sh` lista o arquivo `aarch64-apple-darwin` e seu digest, da página de lançamento [5]; não executado |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | O `scala-env.sh` lista os arquivos para Linux e seus digests [5]; o `install.sh` mostra `sudo apt-get install -y openjdk-21-jdk` e pergunta antes. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` lista arquivos do Scala apenas para macOS e Linux e para no Windows. O lançamento tem um arquivo para Windows, e a documentação do Scala oferece um instalador para Windows [4]. Depois da instalação, execute `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
Execute `./run.sh` depois de `./build.sh`. O programa imprime uma linha e termina com
status 0:

```text
Hello, World!
```
O `./run.sh` também imprime suas próprias linhas de etapa antes da saída do programa.

## Fontes
1. Hello, World! Scala 3 Book. Scala project. <https://docs.scala-lang.org/scala3/book/taste-hello-world.html> (acessado em 2026-11-11)
2. Main methods in Scala 3. Scala 3 Book. Scala project. <https://docs.scala-lang.org/scala3/book/methods-main-methods.html> (acessado em 2026-11-11)
3. JDK compatibility. Scala documentation. Scala project. <https://docs.scala-lang.org/overviews/jdk-compatibility/overview.html> (acessado em 2026-11-11)
4. Getting started with Scala 3. Scala documentation. Scala project. <https://docs.scala-lang.org/getting-started/install-scala.html> (acessado em 2026-11-11)
5. Release 3.10.1. scala/scala3. GitHub. <https://github.com/scala/scala3/releases/tag/3.10.1> (acessado em 2026-11-20)
6. `run` command. Scala CLI documentation. VirtusLab. <https://scala-cli.virtuslab.org/docs/commands/run/> (acessado em 2026-11-11)
7. Scala 3 Book, "Scala features". Scala project. <https://docs.scala-lang.org/scala3/book/scala-features.html> (acessado em 2026-11-11)
8. Compiler options. Scala 3 migration guide. Scala project. <https://docs.scala-lang.org/scala3/guides/migration/compiler-options.html> (acessado em 2026-11-11)
