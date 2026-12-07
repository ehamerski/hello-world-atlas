---
source: docs/platform-support.md
source_sha: 867b162e3649de3d8a090f7ac2c208233f938cc2
---
# Suporte a plataformas

Esta página informa onde se sabe que os programas deste repositório
funcionam, como isso é verificado e o que não é verificado. Para executar os
programas na sua própria máquina, consulte [Executar no Linux](#executar-no-linux) e
[Executar no Windows](#executar-no-windows).

## Resumo
| Plataforma | Situação |
|---|---|
| macOS em Intel (x86-64) | ✅ verificado na máquina de desenvolvimento (as Notas por plataforma de cada README informam a data) |
| macOS em Apple Silicon | ⚠️ não verificado, exceto a [aplicação iOS em Swift](../languages/swift/mobile-ios/README.md) em um runner de CI |
| Linux (Ubuntu, x86-64) | ✅ verificado no CI em 2026-11-06: as 67 implementações dessa execução. ⚠️ Não verificadas no CI: as implementações adicionadas depois dela |
| Windows (Git Bash) | ✅ verificado no CI em 2026-11-06: as 66 implementações dessa execução (a [aplicação desktop em Lua](../languages/lua/desktop/README.md) foi ignorada). ⚠️ Não verificadas no CI: as implementações adicionadas depois dela |
| Windows (WSL) | ⚠️ não verificado |

**Verificado** significa que a implementação foi instalada, compilada e
executada nessa plataforma e exibiu `Hello, World!`. **Verificado no CI**
significa que a mesma verificação foi executada em uma máquina virtual
hospedada pelo GitHub, na data informada (veja
[Linux e Windows no CI](#linux-e-windows-no-ci)). **Não verificado**
significa que o README fornece os comandos para essa plataforma, extraídos da
documentação oficial da toolchain, mas ninguém os executou nela ainda. O
README de cada implementação tem uma tabela **Notas por plataforma** com a situação
exata, a data e os comandos de cada plataforma.

## Como uma implementação é verificada
O `scripts/verify-all.sh` executa cada pasta de implementação como um
leitor a executaria e só a aprova quando todas as etapas terminam com
status 0 e a saída contém `Hello, World!`:
1. `install.sh`, que verifica a toolchain (e pergunta antes de instalar
   qualquer coisa);
2. `build.sh`, para as linguagens compiladas;
3. `run.sh --verify`, uma autoverificação que termina por conta própria:

| Categoria | O que o `run.sh --verify` faz |
|---|---|
| cli | executa o programa; ele exibe `Hello, World!` |
| desktop | abre a janela; o programa exibe `Hello, World!` e fecha a janela após cerca de 2 s |
| web | inicia o servidor, obtém a página com `curl`, exibe a resposta e encerra o servidor |

É possível executá-lo manualmente, para todas as pastas ou para uma só:
```sh
scripts/verify-all.sh
scripts/verify-all.sh python/cli
```

As implementações web são executadas em portas livres próprias (a partir de
18000, de modo que um servidor iniciado na 8080 não interfere), e o
`verify-all.sh` encerra tudo o que cada pasta deixa em execução, inclusive
quando você pressiona Ctrl+C.

## Executar no Linux
Estes passos seguem a documentação oficial de cada ferramenta (consulte
[Fontes](#fontes)). Eles não são um resultado de teste. Os comandos do Linux
foram executados somente onde esta página informa: em um contêiner Ubuntu 24.04,
por `scripts/linux-container/run.sh`, para as implementações cuja linha de Linux
no README informa isso.

1. Instale o Git. O livro Pro Git indica este comando para sistemas baseados em
   Debian, como o Ubuntu [1]:
   ```sh
   sudo apt install git-all
   ```
2. Atualize as listas de pacotes e, em seguida, instale o que for necessário.
   O `apt-get update` "is used to resynchronize the package index files from
   their sources" (tradução livre: "é usado para ressincronizar os arquivos de
   índice de pacotes a partir de suas fontes"); o `apt-get install` aceita um ou
   mais nomes de pacote [2]:
   ```sh
   sudo apt-get update
   sudo apt-get install <package>
   ```
   O README de cada implementação informa o pacote na linha de Notas por
   plataforma.
3. Clone o repositório e abra a pasta de uma implementação:
   ```sh
   git clone <repository-url>
   cd <repository-folder>/languages/<language>/<category>
   ```
4. Execute os três scripts:
   ```sh
   ./install.sh && ./build.sh && ./run.sh
   ```
   As linguagens compiladas têm um `build.sh`; as demais não têm, portanto
   ignore esse passo para elas.

**O que o `install.sh` pergunta.** Ele verifica se a toolchain está presente.
Se uma ferramenta ou um pacote estiver ausente, ele imprime o comando de
instalação e pergunta `Run it now? [y/N]` antes de executar qualquer coisa. Se
você responder não, ele imprime o comando para que você mesmo o execute e, em
seguida, execute `./install.sh` novamente. Defina `TF_NONINTERACTIVE=1` e ele
nunca pergunta: apenas informa e imprime os comandos. Defina `TF_ASSUME_YES=1`
e ele responde sim a todas as perguntas.

**Programas web.** Um programa web escuta na porta indicada na variável `PORT`
e na 8080 quando `PORT` não está definida. Para usar outra porta:
```sh
PORT=9000 ./run.sh
```
Em seguida, abra `http://localhost:9000/` em um navegador. Encerre o servidor
com Ctrl+C.

**Programas desktop.** Eles abrem uma janela, portanto precisam de uma sessão
gráfica. Em uma máquina sem ela, como um servidor ou um contêiner, as
verificações no CI usam um display X virtual (Xvfb) por meio do `xvfb-run`;
consulte [Linux e Windows no CI](#linux-e-windows-no-ci) e
`scripts/linux-container/`.

## Executar no Windows
Há duas rotas. Ambas executam os mesmos arquivos `.sh`.

- **Git Bash.** O Git for Windows "provides a BASH emulation used to run Git
  from the command line" (tradução livre: "fornece uma emulação do BASH usada
  para executar o Git na linha de comando") [3]. Você instala o Git for Windows
  e abre o Git Bash. Os scripts são executados nele.
- **WSL.** O Windows Subsystem for Linux permite "install a Linux distribution
  (such as Ubuntu...) and use Linux applications, utilities, and Bash
  command-line tools directly on Windows" (tradução livre: "instalar uma
  distribuição Linux (como o Ubuntu...) e usar aplicações, utilitários e
  ferramentas de linha de comando Bash do Linux diretamente no Windows") [4].
  Dentro dele, você segue [Executar no Linux](#executar-no-linux).

| | Git Bash | WSL |
|---|---|---|
| O que você obtém | Uma emulação do Bash que acompanha o Git for Windows [3] | Uma distribuição Linux, Ubuntu por padrão [4] |
| Instalação | Baixar o Git for Windows [3] | `wsl --install` em um PowerShell de administrador e, em seguida, reiniciar [4] |
| Toolchains | Instaladores do Windows, por exemplo com o `winget` [5] | Pacotes do Linux com o `apt-get`, como nos passos do Linux |
| Verificado aqui | Sim, no CI em 2026-11-06 para as implementações dessa execução | Não |
| Escolha quando | Você quer as versões das ferramentas para Windows | Você quer os passos do Linux e os nomes dos pacotes do Linux |

**Git Bash.** Baixe o Git for Windows na página oficial ou instale-o com o
winget [3][6]:
```sh
winget install --id Git.Git -e --source winget
```
A página do Git for Windows observa que o pacote `Git.Git` do winget não é
mantido pelo projeto Git for Windows e pode divergir da última versão oficial
[3]. Abra o Git Bash e, em seguida, clone e execute como no Linux:
```sh
git clone <repository-url>
cd <repository-folder>/languages/<language>/<category>
./install.sh && ./build.sh && ./run.sh
```

**Instalar toolchains com o winget.** O `winget` busca e instala aplicações com
`winget search <appname>` e `winget install <appname>` [5]. Ele está disponível
no Windows 10 versão 1809 ou posterior e no Windows 11 [5]. Alguns instaladores
pedem direitos de administrador [5]. Depois de uma instalação, abra uma nova
janela do Git Bash para que ela enxergue o novo `PATH`.

**Finais de linha.** O Pro Git informa que, no Windows, definir `core.autocrlf`
como `true` converte LF em CRLF no checkout [7]. Um script de shell com finais
de linha CRLF falha no `sh`, por isso o `.gitattributes` do repositório mantém
LF em todo checkout. Você não precisa de nenhuma configuração própria.

**WSL.** Em um PowerShell de administrador, execute `wsl --install` e, em
seguida, reinicie o computador. Isso habilita o WSL e instala o Ubuntu. Ao abrir
o Ubuntu pela primeira vez, você cria um nome de usuário e uma senha [4]. Em
seguida, siga [Executar no Linux](#executar-no-linux) dentro da janela do
Ubuntu.

**Programas web.** Use `PORT` exatamente como no Linux. Com o WSL, a documentação
da Microsoft informa que uma aplicação em execução na distribuição Linux é
acessível a partir de um navegador do Windows em `localhost` [8]. A mesma página
observa que isso vale no modo NAT padrão.

**Comandos exatos por plataforma.** O README de cada implementação tem uma
tabela de **Notas por plataforma** com uma linha para o Linux e outra para o
Windows. Essa linha informa o comando de instalação dessa toolchain e o comando
de execução. Leia-a antes de começar.

## Última verificação completa
A última verificação completa foi executada em 2026-12-07 no macOS 26.7.3,
Intel x86-64, com o `scripts/verify-all.sh` sobre todas as pastas. Cada
`install.sh` apenas verificou o que estava instalado e não instalou nada. A
primeira passada resultou em:

```text
Summary: 98 passed, 5 failed, 0 skipped on macos-intel, 1 documented only
```

Quatro das cinco falhas foram locais, não do repositório: as bibliotecas já
instaladas na máquina eram mais antigas que as versões fixadas nos arquivos de
lock atualizados (Elixir web, Ruby web, Ruby on Rails e Visual Basic desktop).
Cada uma passou ao ser executada de novo com
`scripts/verify-all.sh --install <folder>`, que permite ao `install.sh` baixar
as versões fixadas. A quinta foi um defeito real: depois de uma atualização do
JavaFX, o aplicativo desktop de Java encontrou duas versões da mesma biblioteca
em sua pasta de build e não iniciou. O `build.sh` desse aplicativo agora limpa essa pasta primeiro,
e o aplicativo passa. Resultado depois da correção e das novas execuções:

```text
103 passed, 0 failed, 1 documented only
```

A única pasta **somente documentada** é o
[pseudocódigo CLRS](../languages/pseudocode/clrs/README.md): é uma notação de
livro didático, sem interpretador, de modo que não há o que executar. A
situação atual de cada implementação está na tabela de
[todas as implementações](../languages/README.md#all-implementations).

## Linux e Windows no CI
O workflow [`.github/workflows/ci-matrix.yml`](../.github/workflows/ci-matrix.yml)
executa a mesma verificação no GitHub Actions, um job por linguagem e por
sistema:

```sh
scripts/verify-all.sh --install languages/<language>
```

O `--install` permite que o `install.sh` instale, sem perguntar, o que
estiver faltando, porque cada runner é uma máquina virtual nova, descartada
após o job. No Linux, os programas desktop desenham em um display X virtual
(Xvfb). Algumas toolchains já estão nas imagens dos runners (por exemplo, Go,
.NET, Node.js, PHP, Python e Rust). Para essas, o `install.sh` apenas
verifica a versão encontrada; em uma máquina sem elas, ele exibe as etapas de
instalação e para, como informam as Notas por plataforma de cada README.
As pastas que não podem ser executadas em um sistema são listadas, com o
motivo e uma fonte, em [`ci/skip.yml`](../ci/skip.yml), e o `verify-all.sh`
as exibe como ignoradas. Há uma: a aplicação desktop em Lua no Windows. O
runner não tem GPU, e o LÖVE exige OpenGL 2.1 ou posterior.

A última execução aprovada foi em 2026-11-06, no branch `develop`; ela
executou todas as implementações que existiam nesse dia. Das execuções
posteriores, uma verificou algumas implementações e é descrita abaixo da
tabela; as outras pararam antes de executar qualquer implementação;
portanto, não verificam nada:

| Rótulo do runner | Imagem | Resultado |
|---|---|---|
| `ubuntu-latest` | Ubuntu 26.04, x86-64 | 67 aprovadas, 0 reprovadas, 1 somente documentada |
| `windows-latest` | Windows Server 2025, Git Bash | 66 aprovadas, 0 reprovadas, 1 ignorada, 1 somente documentada |

Duas verificações menores foram executadas em 2026-11-25:

- **Windows, no CI.** Uma execução manual do mesmo workflow, em um branch do
  repositório, executou 13 jobs de linguagem em `windows-latest`. Quatro foram
  aprovados: `bash`, `fsharp`, `r` e `visual-basic`, que cobrem Bash cli, F#
  cli e web, R cli e Visual Basic cli e web. Os outros nove falharam, e o
  README de cada implementação afetada diz o motivo (por exemplo, que o
  `install.sh` encontrou uma toolchain ausente). Essas implementações **não
  foram verificadas** no Windows.
- **Linux, em um contêiner.** O `scripts/linux-container/run.sh` executou
  `verify-all.sh --install` em um contêiner Ubuntu 24.04 (x86-64) para 32
  implementações. Onze foram aprovadas; a linha de Linux de cada uma das
  outras diz o que a interrompeu.

As implementações adicionadas depois de 2026-11-06 e não cobertas por nenhuma
das duas verificações (por exemplo, as pastas de
Dart, Swift, Objective-C e Smalltalk) **não foram verificadas no CI**: suas
linhas de Linux e Windows informam **não verificado**, e a linha de macOS
Intel informa o resultado na máquina de desenvolvimento. Uma implementação
aprovada em 2026-11-06 pode ter mudado desde então; a linha de macOS Intel
dela informa a data da última verificação. A tabela Notas por plataforma de cada
README informa qual caso se aplica.

Os rótulos dos runners e o software de cada imagem estão listados no
repositório [GitHub Actions runner images](https://github.com/actions/runner-images).
No Windows, o `bash` em um workflow é o Git Bash que acompanha a imagem
([workflow syntax: `defaults.run.shell`](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#defaultsrunshell)).

## Limites conhecidos
- **Três plataformas verificadas.** O macOS em Intel é verificado na máquina
  de desenvolvimento; o Linux (Ubuntu em x86-64) e o Windows (Git Bash) foram
  verificados no CI em 2026-11-06, para as implementações que existiam então.
  O macOS em Apple Silicon, outras distribuições Linux, o Linux em ARM e o WSL
  são documentados, não testados.
- **A máquina já tinha as toolchains.** O clone limpo foi executado em um
  computador que já tinha os compiladores instalados. O `install.sh` instalou
  todas as dependências de cada projeto (npm, Maven, Cargo, NuGet e outras) no
  clone novo e sugere a instalação no sistema para tudo o que estiver
  faltando. Uma máquina sem nenhuma toolchain não foi testada.
- **As janelas desktop são verificadas pelo próprio programa.** O
  `run.sh --verify` abre e fecha a janela automaticamente. As capturas de tela
  dos READMEs desktop foram feitas e conferidas visualmente.
- **Os números de mercado envelhecem.** Os números do TIOBE e do Stack
  Overflow nas páginas das linguagens são datados ("October 2026", "2026") e
  cada fonte tem sua data de acesso, como exige [Sobre as fontes](sources.md).

Se executar uma implementação em uma plataforma marcada como **não
verificada**, informe o resultado; consulte
[CONTRIBUTING.md](../CONTRIBUTING.md).

## Fontes
Os passos dos dois guias vêm destas páginas. Cada uma foi lida em 2026-11-25.

1. Pro Git, "Installing Git". <https://git-scm.com/book/en/v2/Getting-Started-Installing-Git> (acessado em 2026-11-25)
2. `apt-get(8)`, Ubuntu 24.04 (noble) manual pages. <https://manpages.ubuntu.com/manpages/noble/man8/apt-get.8.html> (acessado em 2026-11-25)
3. Git for Windows, "Download for Windows" and home page. <https://git-scm.com/install/windows> and <https://gitforwindows.org> (acessado em 2026-11-25)
4. "Install WSL". Microsoft Learn. <https://learn.microsoft.com/en-us/windows/wsl/install> (acessado em 2026-11-25)
5. "Use WinGet to install and manage applications". Microsoft Learn. <https://learn.microsoft.com/en-us/windows/package-manager/winget/> (acessado em 2026-11-25)
6. Mesma página de [3], a entrada do winget nas opções de instalação.
7. Pro Git, "Git Configuration". <https://git-scm.com/book/en/v2/Customizing-Git-Git-Configuration> (acessado em 2026-11-25)
8. "Accessing network applications with WSL". Microsoft Learn. <https://learn.microsoft.com/en-us/windows/wsl/networking> (acessado em 2026-11-25)
