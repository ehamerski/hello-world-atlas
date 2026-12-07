---
source: languages/algol68/cli/README.md
source_sha: 6486324d99e66b63c38071260999003c3cd21b73
---
# ALGOL 68 · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [ALGOL 68](../README.md)

## O que é
Um programa de linha de comando, escrito em ALGOL 68, que imprime uma linha:
`Hello, World!`. O interpretador Algol 68 Genie (o comando `a68g`) lê
`hello.a68`, verifica o código e o executa em uma única etapa [1]. Não há
etapa de compilação separada, então esta pasta não tem `build.sh`.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Algol 68 Genie (`a68g`) | 3.13.4, compilado a partir do arquivo de código-fonte do projeto | executa `hello.a68` |
| Compilador C (Apple clang) e `make` | vindos das Command Line Tools | o `install.sh` compila o `a68g` a partir do código-fonte [1] |
| `curl` | o que acompanha o macOS | o `install.sh` baixa o arquivo de código-fonte |

O projeto publica as versões como arquivos de código-fonte em seu próprio
site [2]. Ele não publica checksum nem assinatura para elas. O
`algol68-env.sh` fixa o digest SHA-256 de `algol68g-3.13.4.tar.gz`,
`625746ccb08e6fbfea1f526400cf21068ab2af34f6b64756ccc20e37e4d2d4f8`, que
dois downloads de `https://algol68genie.nl/algol68g-3.13.4.tar.gz` deram em
2026-11-12. O digest mostra que você compila o mesmo arquivo que foi testado
aqui. Ele não prova que o autor do projeto o assinou. A licença é a GNU
General Public License [2]; o arquivo `COPYING` no arquivo de código-fonte é
a versão 3, e os arquivos-fonte dizem "either version 3 of the License, or
(at your option) any later version" (tradução livre: "a versão 3 da Licença
ou, a seu critério, qualquer versão posterior").

## Início rápido
```sh
./install.sh   # check a68g; if missing, offer to build it into ~/.local/algol68g-3.13.4
./run.sh       # run hello.a68
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se o `a68g` está instalado. Se não estiver, e somente se você responder "y", baixa o arquivo de código-fonte fixado para uma pasta temporária, confere seu SHA-256 e executa `./configure --prefix=... --disable-readline`, `make` e `make install` | O `a68g` é a implementação do ALGOL 68. Não se usa `sudo`: o prefixo é uma pasta no seu diretório home |
| `algol68-env.sh` | É carregado (com `source`) pelos outros scripts. Fixa a versão, a URL, o SHA-256 e a pasta de instalação (`A68G_DIR`, padrão `~/.local/algol68g-3.13.4`) e coloca a pasta `bin` dela no `PATH` | Os scripts encontram o `a68g` sem depender da configuração do seu shell |
| `run.sh` | Executa `a68g hello.a68`. `--verify` executa o mesmo comando e termina sozinho | O `verify-all.sh` precisa de um comando que imprima `Hello, World!` e termine |

Não há `build.sh`: o `a68g` é um interpretador, então executa o arquivo de
código-fonte diretamente [1][2].

`--disable-readline` desliga a biblioteca opcional GNU readline, que apenas
acrescenta edição de linha à entrada do terminal [1]. Na máquina de
desenvolvimento (macOS Intel, Command Line Tools), o `configure` aceitou o
`readline` do sistema (o SDK o traz como a biblioteca `editline` da Apple) e
o código-fonte da 3.13.4 então falhou ao compilar com `use of undeclared
identifier 'RL_VERSION_MAJOR'`. Com `--disable-readline`, ele compila. O
Hello World não lê nenhuma entrada, então nada se perde.

## Estrutura de pastas
```text
cli/
├── README.md        this file
├── install.sh       checks / builds Algol 68 Genie (no sudo)
├── algol68-env.sh   pinned version, URL, SHA-256, install folder (sourced)
├── run.sh           runs hello.a68 with a68g
└── hello.a68        the program (one statement)
```
Referência de organização: a convenção do repositório em [CONTRIBUTING.md](../../../CONTRIBUTING.md#script-contract).
O `a68g` abre um arquivo com o nome que você der e também tenta as extensões
`.a68`, `.a68g` e `.algol68` [1].

## Passo a passo
1. Os **comentários** começam com `#` e terminam no próximo `#`. `CO ... CO` e
   `COMMENT ... COMMENT` fazem o mesmo. Como os símbolos de abertura e de
   fechamento são iguais, os comentários não podem ser aninhados [1] (seção
   4.11). Um `#` dentro de um comentário o encerra, por isso o `hello.a68`
   nunca escreve o símbolo em texto corrido.
2. **O programa tem uma única instrução.** Um programa particular é uma
   cláusula fechada que executa no ambiente padrão [1] (seção 8.7). O
   manual do Genie dá `(print ("Hello world!"))` como um programa completo
   [1]. Não há função `main`.
3. **`print`** é um procedimento do standard prelude. Ele recebe uma linha
   (row) de valores a escrever, declarada como
   `PROC print = ([] SIMPLOUT) VOID` [1]. É por isso que o `hello.a68` tem
   dois pares de parênteses: o par interno monta a linha, e o par externo
   chama `print`.
4. **`new line`** é um valor do standard prelude que passa para a próxima
   linha [1]. Ele fica na linha de valores depois da string, então a saída
   termina com uma quebra de linha. Sem ele, o prompt do shell apareceria
   logo após o texto.
5. **Uma string** é escrita entre aspas duplas [1].
6. Compare com [C](../../c/README.md) e [Pascal](../../pascal/README.md): sem
   chaves, sem `main`, sem linha de include. Para a história da linguagem,
   veja a [visão geral da linguagem](../README.md).

## Por que esta toolchain
- O Algol 68 Genie se descreve como uma nova implementação escrita do zero
  que "implements practically full Algol 68 as defined by the Revised
  Report" [1] (tradução livre: "implementa praticamente todo o Algol 68,
  como definido pelo Revised Report"). O Revised Report é a definição final
  da linguagem [3].
- Sua página inicial o chama de uma das implementações mais completas da
  linguagem, "an interpreter like Python" (tradução livre: "um interpretador
  como o Python"), e lista revisões da versão 3 de 2022 em diante [2].
- O GCC 16 inclui um front end experimental de ALGOL 68, o `ga68` [4]. Ele é
  um compilador, e um compilador precisaria de um `build.sh`. Esta pasta usa
  o interpretador, que dispensa essa etapa.
- A página de downloads do projeto lista a versão 3.14.0 como a versão atual
  (9 de novembro de 2026) [2]. Esta pasta fixa a 3.13.4, a versão testada
  aqui; o arquivo dela ainda é servido na URL de `algol68-env.sh`.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-12) | Algol 68 Genie 3.13.4 compilado com o Apple clang; `install.sh` (verificação e uma compilação limpa em um prefixo vazio, cerca de 1 minuto e 15 segundos), `run.sh` e `run.sh --verify` executam |
| macOS Apple Silicon | ⚠️ não verificado | os scripts não foram executados lá |
| Linux (Debian/Ubuntu) | ✅ verificado em um contêiner (2026-11-25) | O projeto diz que desenvolve o Algol 68 Genie 3 no Debian GNU/Linux [2]. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`; passou. Não executado no CI. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | o `install.sh` para no Windows. O projeto oferece um binário WIN64 pré-compilado para o Windows 11 em um arquivo zip [2]; ele não foi testado. Para seguir o caminho do Linux, use o WSL: `./install.sh` e, em seguida, `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
Execute este comando nesta pasta:
```sh
./run.sh
```
O `./run.sh` imprime uma linha depois de suas mensagens de etapa e termina com status 0:
```text
==> Run the program
    WHY: a68g reads hello.a68 and runs it directly (no build step).
Hello, World!
```
O `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. van der Veer, Marcel (ed.). *Learning Algol 68 Genie* (Algol 68 Genie 3.14, edição de novembro de 2026): seções 4.11 (comentários), 7.3 (`print`), 8.7 (programa particular), 10.5 (instalação genérica, com as opções do `configure`, entre elas `enable-readline`) e o prefácio. Inclui o Revised Report. <https://algol68genie.nl/learning-algol-68-genie.pdf> (acessado em 2026-11-12)
2. van der Veer, Marcel. "The Algol 68 Genie project", downloads, licença e histórico de versões. algol68genie.nl. <https://algol68genie.nl/en/algol-68-genie/> (acessado em 2026-11-12)
3. van Wijngaarden, A. et al. *Revised Report on the Algorithmic Language ALGOL 68*. IFIP Working Group 2.1; edição com errata até 1978. Software Preservation Group. <https://www.softwarepreservation.org/projects/ALGOL/report/Algol68_revised_report-AB-600dpi.pdf> (acessado em 2026-11-12)
4. GCC 16 Release Series: Changes, New Features, and Fixes. GNU Project. <https://gcc.gnu.org/gcc-16/changes.html> (acessado em 2026-11-12)
