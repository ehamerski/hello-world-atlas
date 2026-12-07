---
source: languages/r/cli/README.md
source_sha: 7ed3e40e8d56a13642deb46c597b08a029970045
---
# R · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [R](../README.md)

## O que é
Um programa de linha de comando, escrito em R, que imprime uma linha: `Hello, World!`.
O R é interpretado [1]: não há etapa de compilação. O comando `Rscript` lê o
`hello.R`, avalia-o e termina [2]. Ele difere do comando `R`, que
inicia uma sessão interativa com um prompt [3]. O `R` interativo também
imprime um banner de versão ao iniciar; o `Rscript` não imprime nenhum, de modo que a saída
é exatamente uma linha.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| R (`Rscript`) | 4.6.2 (fórmula `r` do Homebrew, compilada a partir do código-fonte) | executa o `hello.R` |
| Homebrew | qualquer versão recente | instala o `r` (somente se o `Rscript` não estiver instalado) |

O Homebrew verifica o SHA-256 do arquivo de código-fonte antes de compilar. Para a
versão 4.6.2, a fórmula lista
`c297040f6392b1dac6e5c0eb398422cfdaedf540ae2205edb9ad0d10cb10ee00` para
`R-4.6.2.tar.gz` [4]. A fórmula não lista nenhuma bottle para macOS Intel; por isso,
`brew install r` compila o R na sua máquina e também instala as
dependências da fórmula, que incluem a GNU compiler collection [4]. A compilação leva
vários minutos.

## Início rápido
```sh
./install.sh   # check / install Rscript (asks before running brew install r)
./run.sh       # run it
```
O R não tem etapa de compilação; por isso, não há `build.sh`.

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se o `Rscript` está instalado e se é a versão 4.6.2. Se não estiver, oferece `brew install r` | O R precisa de seu interpretador. O `r-env.sh` fixa a versão e encontra a pasta do Homebrew; assim, nenhuma configuração do shell é necessária |
| `run.sh` | Executa `Rscript hello.R`. O `--verify` executa a mesma verificação e termina por conta própria | O `Rscript` executa um arquivo de forma não interativa [2]; o `verify-all.sh` precisa de um comando que imprima `Hello, World!` e termine |

## Estrutura de pastas
```text
cli/
├── README.md      this file
├── install.sh     checks / installs Rscript (Homebrew formula r)
├── r-env.sh       pinned version, source SHA-256, Homebrew path (sourced)
├── run.sh         runs hello.R
└── hello.R        the program (one expression)
```
Referência de layout: a convenção do repositório em [CONTRIBUTING.md](../../../CONTRIBUTING.md#script-contract).
Os scripts em R são arquivos de texto simples que o `Rscript` executa [2].

## Passo a passo
1. **Comentários** começam com `#` e vão até o fim da linha.
2. **Sem função `main`.** O `Rscript` avalia as expressões do arquivo de cima
   para baixo [2].
3. **`writeLines("Hello, World!")`** escreve os elementos de um vetor de caracteres
   na saída padrão. Por padrão, ela escreve o separador `"\n"` após cada
   linha de texto [5]. A única string passada aqui é uma linha; por isso, o programa
   imprime o texto e uma quebra de linha.
4. **Outras formas de imprimir.** `cat("Hello, World!\n")` escreve o texto como foi dado
   [6]; assim, você mesmo acrescenta a quebra de linha. `print("Hello, World!")` mostra o
   valor como o console o faz, com as aspas e o prefixo `[1]`, como
   `Rscript -e 'print("Hello, World!")'` mostra.

Diferenças em relação a outras linguagens: sem `main`, sem ponto e vírgula, sem etapa de compilação.
Compare com [Python](../../python/README.md) e [Ruby](../../ruby/README.md), as
outras linguagens interpretadas daqui.

A diferença entre os dois comandos:

| Comando | O que faz | Fonte |
|---|---|---|
| `R` | inicia uma sessão interativa e exibe um prompt | [3] |
| `Rscript` | um front-end para scripts: executa um arquivo de forma não interativa e termina | [2] |

## Por que esta toolchain
- O manual do R descreve o `Rscript` como um front-end alternativo ao
  `R CMD BATCH` para executar um arquivo com argumentos. O `Rscript` escreve a saída do R na
  saída padrão e no erro padrão, de modo que o shell pode redirecioná-la [2]. Isso
  se adequa a um programa que imprime uma linha.
- A fórmula `r` do Homebrew empacota a versão 4.6.2 (licença
  GPL-2.0-or-later) [4]. Os manuais do R 4.6.2 são datados de 2026-10-29 [7].
- O CRAN também oferece um instalador para Windows [8]. Esta pasta usa o
  Homebrew porque ele verifica o SHA-256 do arquivo de código-fonte [4].

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-11) | R 4.6.2 da fórmula do Homebrew; `install.sh` e `run.sh --verify` executam a partir de um shell limpo (`env -i`) |
| macOS Apple Silicon | ⚠️ não verificado | O Homebrew lista uma bottle para Apple Silicon [4]; os scripts não foram executados ali |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | os scripts usam o Homebrew no Linux. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `install.sh` precisa do Homebrew, que o Ubuntu não tem. Para instalar o R manualmente, execute `sudo apt install --no-install-recommends r-base` [9] e, em seguida, `./run.sh`. |
| Windows (Git Bash / WSL) | ✅ verificado no CI (2026-11-25) | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25; passou com o R 4.6.2 da imagem do runner. O `install.sh` não instala o R no Windows; o CRAN oferece um instalador para Windows [8]. O WSL não foi verificado. |

## Saída esperada
Execute este comando nesta pasta:
```sh
./run.sh
```
Ele imprime uma linha depois de suas mensagens de etapa e termina com código de saída 0:
```text
==> Run the program
    WHY: 'Rscript hello.R' starts R without a session and evaluates the file.
Hello, World!
```
O `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. R FAQ, section 2.1 "What is R?". Kurt Hornik and the R Core Team. CRAN. <https://cran.r-project.org/doc/FAQ/R-FAQ.html> (acessado em 2026-11-11)
2. An Introduction to R, appendix B, section B.4 "Scripting with R". R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-intro.html> (acessado em 2026-11-11)
3. An Introduction to R, section 1.5 "Using R interactively". R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-intro.html> (acessado em 2026-11-11)
4. Homebrew formula `r` (version 4.6.2, source SHA-256, bottles, dependencies). Homebrew. <https://formulae.brew.sh/formula/r> (acessado em 2026-11-11)
5. `writeLines`: Write Lines to a Connection. R documentation, package base. R Core Team. <https://stat.ethz.ch/R-manual/R-patched/library/base/html/writeLines.html> (acessado em 2026-11-11)
6. `cat`: Concatenate and Print. R documentation, package base. R Core Team. <https://stat.ethz.ch/R-manual/R-patched/library/base/html/cat.html> (acessado em 2026-11-11)
7. R Installation and Administration, for R 4.6.2 (2026-10-29). R Core Team. CRAN. <https://cran.r-project.org/doc/manuals/r-release/R-admin.html> (acessado em 2026-11-11)
8. Download R-4.6.2 for Windows. CRAN. <https://cran.r-project.org/bin/windows/base/> (acessado em 2026-11-11)
9. Ubuntu Packages for R. CRAN. <https://cran.r-project.org/bin/linux/ubuntu/> (acessado em 2026-11-25)
