---
source: languages/qcl/cli/README.md
source_sha: f93ea86c92ea50091d2b1a957fa8ec8d4ce8ad2b
---
# QCL · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [QCL](../README.md)

## O que é
Um programa em QCL que imprime o texto `Hello, World!`. Ele usa apenas a parte clássica do
QCL (um procedimento e `print`), por isso não precisa de qubits. O interpretador `qcl` lê o arquivo
e o executa. O interpretador é um simulador: ele roda em um computador comum.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Interpretador QCL (`qcl`) | arquivo 0.6.7 (o interpretador informa 0.6.4), compilado a partir do código-fonte | executa o `hello.qcl` |
| GNU readline (fórmula `readline` do Homebrew) | 8.3.6 | a linha de comando do QCL; o readline do próprio macOS não tem uma função que o QCL chama |
| Compilador C++, `make`, `flex`, `bison` | das Command Line Tools | compilam o QCL a partir do código-fonte |
| `curl`, `shasum` | ferramentas do sistema macOS | baixam e verificam o arquivo do código-fonte (somente se o QCL estiver ausente) |

## Início rápido
```sh
./install.sh   # check / build QCL 0.6.7 (asks before building it)
./build.sh     # check the syntax of hello.qcl
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica `$QCL_PREFIX/bin/qcl`. Se ele estiver ausente, instala o `readline` se for preciso (Homebrew no macOS; no Linux imprime o comando `apt-get`), baixa o arquivo do QCL 0.6.7, confere o seu digest SHA-256, executa `make` (recurso de plotagem desligado) e copia o `qcl` e o `lib/` para `~/.local/qcl-0.6.7` | O QCL é distribuído como código-fonte, por isso é compilado aqui |
| `build.sh` | Executa `qcl -q -n -I lib --syntax=y hello.qcl` e falha se a saída tiver uma linha começando com `!` | O QCL encerra com status 0 mesmo diante de um erro de sintaxe, por isso a saída é verificada |
| `run.sh` | Executa `qcl -q -n -b 2 -I lib hello.qcl </dev/null` | `-q` oculta o banner, `-n` ignora o `default.qcl`, `-b 2` define 2 qubits, e `</dev/null` impede que o QCL fique esperando comandos digitados |
| `qcl-env.sh` | Define a versão, a URL, o digest, a pasta de instalação e a pasta do readline (carregado com `source`, não executado) | compartilhado pelos três scripts |

## Estrutura de pastas
```text
cli/
├── README.md       this file
├── install.sh      checks / builds QCL 0.6.7
├── qcl-env.sh      URL, SHA-256 digest, install folder (sourced)
├── build.sh        syntax check of hello.qcl
├── run.sh          runs hello.qcl
└── hello.qcl       the program (classical QCL: a procedure and print)
```
Referência de estrutura: a convenção do repositório em [CONTRIBUTING.md](../../../CONTRIBUTING.md#script-contract).
O manual e os exemplos do QCL estão no arquivo do código-fonte (`lib/`).

## Passo a passo
O `hello.qcl`, em ordem:

1. **`/* ... */` e `//`** são comentários. O arquivo começa com um comentário de bloco que
   explica o programa.
2. **`procedure hello() { ... }`** define um procedimento. Seu corpo fica entre chaves. A
   sintaxe é a usada nos exemplos do arquivo do código-fonte (`lib/deutsch.qcl`).
3. **`print "Hello, World!";`** escreve o texto. No QCL, cada `print` começa sua
   saída com `: ` e a termina com um espaço, de modo que a linha impressa é `: Hello, World! `.
   O texto em si é literal.
4. **`hello();`** chama o procedimento. As instruções terminam com `;`.

Diferenças em relação às outras linguagens deste repositório: o QCL é um interpretador que
também tem operadores quânticos (por exemplo `qureg`, `H` e `measure`, usados nos
exemplos, mas não aqui). O formato de saída (prefixo `: `) é próprio do interpretador.

## Por que esta toolchain
- O **QCL** é uma linguagem de programação quântica e um simulador, com código-fonte de Bernhard
  Oemer [1]. É a parte clássica de uma linguagem quântica, o que serve bem a um primeiro programa.
- O **Qiskit** (IBM, Apache-2.0) e o **Q#** (Microsoft) estão entre os sistemas de
  programação quântica de hoje [2][3]. Não são usados aqui, porque precisam do Python ou do
  Microsoft Quantum Development Kit.
- **Compilação a partir do código-fonte:** nenhum gerenciador de pacotes distribui o QCL. O
  Makefile do próprio arquivo é usado, com dois ajustes: sem o recurso de plotagem (que precisa
  da libplotter do GNU) e com o GNU readline do Homebrew.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-10) | `build.sh` e `run.sh`; QCL compilado a partir do arquivo com o readline do Homebrew. O comando de plotagem não é compilado |
| macOS Apple Silicon | ⚠️ não verificado | o `install.sh` obtém a pasta do readline de `brew --prefix readline`; não executado |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | o `install.sh` compila o mesmo arquivo com o readline do sistema (`libreadline-dev`, com `flex`, `bison` e um compilador C++) e imprime dicas de `apt-get`. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, a verificação parou porque faltava o `flex`, embora o `install.sh` o liste. Execute `./build.sh` e `./run.sh` depois da instalação. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | o `install.sh` para e aponta para o WSL. Instale o WSL com `wsl --install` em um PowerShell de administrador [5], abra o shell do Ubuntu, execute `sudo apt-get install build-essential flex bison libreadline-dev` e, em seguida, `./install.sh`, `./build.sh` e `./run.sh` ali. |

## Saída esperada
`./run.sh` (depois de `./build.sh`) imprime uma linha e encerra com status 0:
```text
: Hello, World! 
```
O prefixo `: ` e o espaço final são acrescentados pelo `print` do QCL. O texto `Hello, World!`
é impresso literalmente. O `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. QCL source archive, `qcl-0.6.7.tgz` (README, `qcl.cc` and `lib/*.qcl`). Bernhard Oemer. <https://tph.itp.tuwien.ac.at/~oemer/tgz/qcl-0.6.7.tgz> (acessado em 2026-11-10)
2. Qiskit documentation (IBM) and the Qiskit repository (Apache-2.0). <https://quantum.cloud.ibm.com/docs/en/guides/tools-intro> and <https://github.com/Qiskit/qiskit> (acessado em 2026-11-10)
3. Q# overview. Microsoft Learn. <https://learn.microsoft.com/azure/quantum/qsharp-overview> (acessado em 2026-11-10)
4. GNU readline, Homebrew formula. <https://formulae.brew.sh/formula/readline> (acessado em 2026-11-10)
5. Windows Subsystem for Linux: Install WSL. Microsoft Learn. <https://learn.microsoft.com/windows/wsl/install> (acessado em 2026-11-25)
