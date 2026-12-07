---
source: languages/julia/cli/README.md
source_sha: 04b30bc5c4b49c291dfc3ad5af46d11305569e18
---
# Julia · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Julia](../README.md)

## O que é
Um programa de linha de comando, escrito em Julia, que imprime uma linha:
`Hello, World!`. Não há etapa de compilação. O programa `julia` lê o `hello.jl`,
compila cada função com seu compilador "just-in-time" (JIT) na primeira vez
em que o programa a chama e a executa [1]. O programa é um script: `julia hello.jl` executa
o arquivo [2].

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Julia (`julia`) | 1.13.4, tarball oficial `julia-1.13.4-mac64.tar.gz` | lê, compila e executa o `hello.jl` |
| `curl`, `shasum`, `tar` | do macOS | apenas para o `install.sh`, quando o Julia não está instalado: baixar, verificar, descompactar |

A página de downloads do Julia listava a 1.13.4 como a versão estável em
2026-11-20 (lançada em 2026-11-13) [3]. O tarball tem cerca de 275 MB. O `julia-env.sh` fixa seu digest
SHA-256, `c84de0fcb4268841f296fd56c47c27383d81358033428389b0d1882b110b9bcd`,
que é o digest do arquivo que o projeto Julia publica para esta
versão [4]. O `install.sh` o verifica antes de descompactar.

## Início rápido
```sh
./install.sh   # check Julia; if it is missing, ask, then download, check and unpack it
./run.sh       # run hello.jl
```
Não há `build.sh`: o Julia não tem uma etapa de compilação separada.

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Procura o `julia` em `~/.local/julia-1.13.4`. Se ele não existir, pergunta, baixa o tarball oficial, verifica seu digest SHA-256 e o descompacta ali. Sem `sudo` | O `hello.jl` precisa do interpretador do Julia. O tarball é um Julia completo e não precisa de instalador |
| `julia-env.sh` | É carregado (sourced) pelos outros dois. Define a versão, a URL, o digest, a pasta de instalação e coloca a pasta no início do `PATH` | Assim, os dois scripts encontram o mesmo Julia, qualquer que seja o `PATH` do seu shell. Defina `JULIA_PREFIX` para usar outra pasta |
| `run.sh` | Executa `julia --startup-file=no hello.jl`. O `--verify` faz o mesmo e termina por conta própria | O `--startup-file=no` ignora o seu próprio `startup.jl` [5]; assim, suas configurações não alteram a saída |

### Verificando a assinatura manualmente
O projeto Julia também assina cada tarball com GPG. Desde a v1.13.0-rc2, a chave
tem a impressão digital (fingerprint) `64B779A570972FFF7BFC2B54EAD471E1A1F2C10A` [6]. O `install.sh`
não verifica a assinatura; para verificá-la por conta própria:
```sh
curl -fLO https://julialang.org/assets/juliareleases.asc
curl -fLO https://julialang-s3.julialang.org/bin/mac/x64/1.13/julia-1.13.4-mac64.tar.gz
curl -fLO https://julialang-s3.julialang.org/bin/mac/x64/1.13/julia-1.13.4-mac64.tar.gz.asc
gpg --import juliareleases.asc
gpg --fingerprint 64B779A570972FFF7BFC2B54EAD471E1A1F2C10A
gpg --verify julia-1.13.4-mac64.tar.gz.asc julia-1.13.4-mac64.tar.gz
```
Em 2026-11-20, isso imprimiu `Good signature from "Julia Release Signing Key"`
com essa impressão digital. O `gpg` também imprime "This key is not certified with a
trusted signature": isso é normal até que você mesmo certifique a chave;
por isso, compare a impressão digital com a da página do Julia [6].

## Estrutura de pastas
```text
cli/
├── README.md      this file
├── install.sh     checks / installs Julia (official tarball, no sudo)
├── julia-env.sh   pinned version, URL, SHA-256, install folder (sourced)
├── run.sh         runs hello.jl
└── hello.jl       the program (one statement)
```
Um arquivo-fonte do Julia tem a extensão `.jl`, e `julia script.jl` o executa [2].
O Julia não exige uma estrutura de projeto para um único script.

## Passo a passo
1. **Comentários** começam com `#` e vão até o fim da linha.
2. **`println("Hello, World!")`** chama `println`, uma função de `Base`. O Julia
   carrega `Base` antes do seu código; por isso, nenhum `import` é necessário [7]. A documentação
   da função afirma que ela imprime seus argumentos seguidos de uma quebra de linha, em `stdout`
   quando nenhum outro fluxo é informado [8]. É por isso que a saída termina com uma quebra de linha.
3. **Aspas duplas** criam uma string. Aspas simples criam um caractere
   (um `Char`), como em `'x'` [9].
4. **Sem `main` e sem classe.** As instruções de nível superior do arquivo são executadas
   em ordem. Compare com [C](../../c/README.md) e [Java](../../java/README.md).
5. **A primeira chamada compila.** O Julia compila uma função na primeira vez em que o programa
   a chama [1]; por isso, até este programa de uma linha inicia o compilador.

## Por que esta toolchain
- O `julia` é a implementação de referência da linguagem, publicada pelo
  projeto Julia. O manual descreve a linguagem como compilada por JIT e
  implementada com LLVM [1].
- O tarball não precisa de instalador nem de `sudo`; por isso, instala-se em uma pasta pessoal.
  O projeto Julia publica um digest e uma assinatura GPG para ele [4][6].
- A página de downloads do Julia listava a 1.13.4 como a versão estável em 2026-11-20 e a 1.10.13
  como a versão de suporte de longo prazo [3]. Esta pasta usa a versão estável.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-20) | Julia 1.13.4 a partir do tarball oficial; `install.sh`, `run.sh` e `run.sh --verify` executam, cada um com código de saída 0 |
| macOS Apple Silicon | ⚠️ não verificado | o tarball fixado é para Intel; o `install.sh` para e informa isso. O Julia publica outros tarballs [10] |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | o mesmo: escolha o tarball e o digest do Linux em [10] e coloque-os no `julia-env.sh`. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `install.sh` não tem um caminho para Linux. Quando o `julia` estiver no `PATH`, execute `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` baixa o Julia apenas para macOS e Linux e para no Windows. Veja a página de downloads do Julia [3] e execute `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
Execute estes comandos nesta pasta:
```sh
./install.sh
./run.sh
```
`./install.sh` encontra o Julia e termina com código de saída 0:
```text
==> 1/2 Check whether Julia is installed
    WHY: julia reads and runs hello.jl; without it the program cannot run.
[ok] Julia found: julia version 1.13.4 (/Users/<you>/.local/julia-1.13.4/bin/julia)
```
`./run.sh` imprime uma linha depois de suas mensagens de etapa e termina com código de saída 0;
`./run.sh --verify` imprime o mesmo:
```text
==> Run the program
    WHY: julia compiles and runs hello.jl; --startup-file=no ignores your startup.jl.
Hello, World!
```
O `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. Julia Documentation, Introduction, "Julia Compared to Other Languages" (Julia 1.13). The Julia Project. <https://docs.julialang.org/en/v1.13/> (acessado em 2026-11-12)
2. Julia Documentation, Command-line Interface, "Using arguments inside scripts" (`julia script.jl`). The Julia Project. <https://docs.julialang.org/en/v1.13/manual/command-line-interface/> (acessado em 2026-11-12)
3. Install Julia (stable release 1.13.4, November 13, 2026; long-term support release 1.10.13). The Julia Project. <https://julialang.org/downloads/> (acessado em 2026-11-20)
4. SHA-256 checksums for Julia 1.13.4. The Julia Project. <https://julialang-s3.julialang.org/bin/checksums/julia-1.13.4.sha256> (acessado em 2026-11-20)
5. Julia Documentation, Command-line Interface, switch `--startup-file={yes*|no}` (Julia 1.13). The Julia Project. <https://docs.julialang.org/en/v1.13/manual/command-line-interface/> (acessado em 2026-11-12)
6. Manual Downloads (GPG signing key, fingerprint, and per-platform tarballs). The Julia Project. <https://julialang.org/downloads/manual-downloads/> (acessado em 2026-11-12)
7. Julia Documentation, Base, Essentials (`Base` is the module loaded by default). The Julia Project. <https://docs.julialang.org/en/v1.13/base/base/> (acessado em 2026-11-12)
8. Julia Documentation, I/O and Network, `println` (Julia 1.13). The Julia Project. <https://docs.julialang.org/en/v1.13/base/io-network/> (acessado em 2026-11-12)
9. Julia Documentation, Strings, "Characters" (Julia 1.13). The Julia Project. <https://docs.julialang.org/en/v1.13/manual/strings/> (acessado em 2026-11-12)
10. Manual Downloads, platform list. The Julia Project. <https://julialang.org/downloads/manual-downloads/> (acessado em 2026-11-12)
