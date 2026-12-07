---
source: docs/start-here.md
source_sha: 7ed526f3f6f57d034bf9c134376ff987e3d4f76c
---
# Comece aqui

> Parte de [Hello World em várias linguagens](../README.md)

Todo exemplo deste repositório é executado da mesma forma, em qualquer
sistema operacional: abra um terminal na pasta do exemplo e execute seus
scripts. Esta página mostra como obter um terminal capaz de executá-los e o
que os scripts fazem.

## 1. Obtenha o código
- **Um exemplo:** no site, abra a página de uma linguagem e clique em
  **Download ZIP** ao lado do exemplo. Descompacte o arquivo. O ZIP mantém os
  caminhos do repositório; assim, o exemplo fica em
  `languages/<language>/<category>/` dentro da pasta descompactada, ao lado
  do `scripts/common.sh` compartilhado.
- **Tudo:** clone o repositório com o Git.
- **Nada instalado:** abra o repositório no
  [GitHub Codespaces](https://codespaces.new/ehamerski/hello-world-atlas), um
  ambiente de desenvolvimento que roda no navegador. Toda conta pessoal do
  GitHub tem uma cota mensal gratuita de tempo de computação e de
  armazenamento do Codespaces; o que você usa sai da sua própria cota, não
  deste repositório
  ([GitHub Docs: About billing for GitHub Codespaces](https://docs.github.com/en/billing/managing-billing-for-your-products/managing-billing-for-github-codespaces/about-billing-for-github-codespaces),
  lido em 2026-11-27). O link segue o
  [formato de link de criação rápida](https://docs.github.com/en/codespaces/setting-up-your-project-for-codespaces/setting-up-your-repository/facilitating-quick-creation-and-resumption-of-codespaces)
  do GitHub.
- **Uma linguagem, no navegador:** para algumas linguagens, o próprio projeto
  da linguagem mantém um playground no navegador. A página da linguagem o
  lista em **Run it online** quando existe um.

## 2. Abra um terminal que execute scripts `sh`
Os scripts são scripts POSIX `sh` ([CONTRIBUTING.md](../CONTRIBUTING.md#script-contract)).

| Sistema | Terminal | Situação |
|---|---|---|
| macOS (Intel) | Terminal (em Aplicativos → Utilitários) | verificado: a máquina de desenvolvimento |
| macOS (Apple Silicon) | Terminal | documentado, não verificado |
| Linux | qualquer terminal | verificado no CI no Ubuntu em 2026-11-06 para as implementações que existiam então; as mais novas não foram verificadas no CI ([Platform support](platform-support.md#linux-and-windows-in-ci)) |
| Windows | **Git Bash**, que acompanha o [Git for Windows](https://gitforwindows.org/), ou um shell Linux no [WSL](https://learn.microsoft.com/en-us/windows/wsl/install) | Git Bash: verificado no CI em 2026-11-06 para as implementações que existiam então; as mais novas não foram verificadas no CI. WSL: documentado, não verificado. Cada README também lista os comandos nativos do Windows |

### O que cada sistema usa para instalar uma toolchain
O `install.sh` mostra o comando de instalação para o sistema em que é executado:

| Sistema | Gerenciador de pacotes que os scripts usam | Observações |
|---|---|---|
| macOS | [Homebrew](https://brew.sh/) | Algumas ferramentas vêm do fornecedor, quando não existe pacote no Homebrew ou a versão é diferente; o README de cada exemplo indica quais (por exemplo, Zig, Julia e Racket são descompactados do download oficial para `~/.local`). |
| Debian e Ubuntu | `apt` | As **Notas por plataforma** do README informam os nomes dos pacotes. |
| Windows (Git Bash) | `winget` e o instalador de cada fornecedor | Cada README também lista os comandos nativos do Windows. |

Algumas linguagens levam muito mais tempo para instalar do que outras, porque
um pacote é compilado a partir do código-fonte ou é grande: QCL, OCaml e R
(compilados a partir do código-fonte aqui) e o Android SDK são exemplos. Leia
os **Prerequisites** do README antes de responder sim; o `install.sh` sempre
pergunta primeiro.

## 3. Execute os três scripts
```sh
cd languages/<language>/<category>   # e.g. languages/python/cli
./install.sh                         # check the toolchain; asks before installing anything
./build.sh                           # compile (compiled languages only)
./run.sh                             # run it
```
- O `install.sh` verifica se a toolchain está instalada. Quando algo falta,
  ele mostra o comando de instalação para o sistema do usuário (por exemplo,
  com o [Homebrew](https://brew.sh/) no macOS ou o `apt` no Debian e no
  Ubuntu) e pergunta antes de executá-lo. Se a resposta for não, ele apenas
  exibe o comando. Ele nunca executa `sudo` sem exibi-lo antes.
- O `build.sh` existe apenas quando a linguagem é compilada.
- O `run.sh` exibe `Hello, World!` (cli), abre uma janela (desktop) ou inicia
  um servidor web em `http://localhost:8080/` (web; altere a porta com
  `PORT=...`).

Cada script informa o que faz e por que o faz enquanto é executado. O README
de cada exemplo explica o código passo a passo ("Step-by-step walkthrough") e
traz "Notas por plataforma" para cada sistema operacional.

## 4. As categorias e o que elas abrem
O nome da pasta indica o que o `run.sh` faz:

| Pasta (categoria) | `run.sh` | Para saber além disso |
|---|---|---|
| `cli` | exibe `Hello, World!` no terminal | nada mais é necessário |
| `desktop` | abre uma janela | exige uma sessão gráfica (no Linux, um display) |
| `web`, `web-*` | inicia um servidor em `http://localhost:8080/` (um front-end em outra porta, veja [Comparisons](comparisons.md#web-with-a-separate-front-end)) | encerre com Ctrl+C |
| `mobile-*` | inicia um telefone virtual e executa a aplicação nele | exige o Android SDK ou o Xcode: veja a seção 5 |

## 5. Aplicações móveis: Android SDK e Xcode
Os três exemplos `mobile` ([`kotlin/mobile-android`](../languages/kotlin/mobile-android/README.md),
[`dart/mobile-flutter`](../languages/dart/mobile-flutter/README.md) e
[`swift/mobile-ios`](../languages/swift/mobile-ios/README.md)) são executados
em um **dispositivo virtual**; por isso, exigem mais do que um compilador.

**Android** (Kotlin com Jetpack Compose e Dart com Flutter)
- Você precisa de um JDK e do **Android SDK**: as ferramentas de linha de
  comando, uma plataforma, as build-tools, o emulador e uma imagem de sistema.
  O `install.sh` verifica cada item e pergunta antes de baixar qualquer coisa.
- Se você já tem um SDK, por exemplo o do Android Studio, defina `ANDROID_HOME`
  com a pasta dele antes de executar o `./install.sh`; o script então o usa
  ([`kotlin/mobile-android`](../languages/kotlin/mobile-android/README.md)).
  Sem essa variável, o SDK vai para `~/.local/android-sdk`.
- O SDK e o emulador ocupam a maior parte dessa pasta
  ([`kotlin/mobile-android`](../languages/kotlin/mobile-android/README.md)).
- A imagem de sistema precisa corresponder à sua CPU. Os scripts indicam a
  imagem Intel (`x86_64`), que é a usada pelo Mac verificado. Em um Mac Apple
  Silicon, a imagem e as ferramentas de linha de comando precisam ser as
  arm64; por isso, o README marca essa plataforma como **não verificada** e
  informa o que alterar.
- No Linux, o emulador usa KVM e, no Windows, precisa de um hipervisor; ambos
  **não foram verificados** para essas pastas (veja as **Notas por plataforma** de
  cada README).

**iOS** (Swift com SwiftUI)
- Você precisa de um **Mac** com o **aplicativo Xcode completo**, da Mac App
  Store ou de [developer.apple.com/xcode](https://developer.apple.com/xcode/).
  As Command Line Tools sozinhas não incluem o iOS SDK nem o Simulator
  ([`swift/mobile-ios`](../languages/swift/mobile-ios/README.md#what-this-is)).
- O `install.sh` apenas **verifica** a presença do Xcode, do iOS Simulator SDK
  e do `simctl`. Ele nunca instala o Xcode: você mesmo o instala e talvez
  precise instalar um runtime do iOS Simulator no Xcode.
- A aplicação é executada no iOS Simulator, não em um telefone real.
- O iOS não pode ser compilado no Linux nem no Windows.

Para saber o que de fato foi executado e onde, leia [Platform support](platform-support.md).

## 6. Escolha um roteiro de estudo
Escolha o que você quer aprender, leia as três implementações na ordem
indicada e depois abra a comparação. A ordem vem do
[caminho guiado pelos passo a passo](comparisons.md#a-guided-path-through-the-walkthroughs);
é uma sugestão deste repositório, não um currículo padronizado.

| Você quer aprender | Leia estas três, nesta ordem | Depois compare |
|---|---|---|
| Scripting, sem etapa de compilação | [`python/cli`](../languages/python/cli/README.md#step-by-step-walkthrough), [`ruby/cli`](../languages/ruby/cli/README.md#step-by-step-walkthrough), [`lua/cli`](../languages/lua/cli/README.md#step-by-step-walkthrough) | [os programas cli](comparisons.md#the-cli-hello-world-in-every-language) |
| Linguagens compiladas e a máquina | [`c/cli`](../languages/c/cli/README.md#step-by-step-walkthrough), [`cpp/cli`](../languages/cpp/cli/README.md#step-by-step-walkthrough), [`assembly/cli`](../languages/assembly/cli/README.md#step-by-step-walkthrough) | [do código-fonte ao programa em execução](comparisons.md#from-source-to-running-program) |
| Orientação a objetos | [`simula/cli`](../languages/simula/cli/README.md#step-by-step-walkthrough), [`smalltalk/cli`](../languages/smalltalk/cli/README.md#step-by-step-walkthrough), [`swift/cli`](../languages/swift/cli/README.md#step-by-step-walkthrough) | [de onde veio a orientação a objetos](paradigms.md#where-object-orientation-came-from) |
| O paradigma funcional | [`haskell/cli`](../languages/haskell/cli/README.md#step-by-step-walkthrough), [`lisp/cli`](../languages/lisp/cli/README.md#step-by-step-walkthrough), [`ocaml/cli`](../languages/ocaml/cli/README.md#step-by-step-walkthrough) | [funcional](paradigms.md#functional) |
| Linguagens em uma mesma máquina virtual | [`java/cli`](../languages/java/cli/README.md#step-by-step-walkthrough), [`kotlin/cli`](../languages/kotlin/cli/README.md#step-by-step-walkthrough), [`scala/cli`](../languages/scala/cli/README.md#step-by-step-walkthrough) | [o que os programas cli têm em comum](comparisons.md#what-the-cli-programs-have-in-common-and-where-they-differ) |
| Processos concorrentes | [`erlang/cli`](../languages/erlang/cli/README.md#step-by-step-walkthrough), [`elixir/cli`](../languages/elixir/cli/README.md#step-by-step-walkthrough), [`go/cli`](../languages/go/cli/README.md#step-by-step-walkthrough) | [concorrente](paradigms.md#concurrent-processes-messages-and-the-actor-model) |
| Um servidor ou uma janela | [`python/web`](../languages/python/web/README.md#step-by-step-walkthrough), [`python/desktop`](../languages/python/desktop/README.md#step-by-step-walkthrough), [`java/web-react`](../languages/java/web-react/README.md#step-by-step-walkthrough) | [web](comparisons.md#web-one-page-twenty-six-servers) e [desktop](comparisons.md#desktop-one-label-twenty-windows) |

## 7. Para onde ir em seguida
- Está começando a programar? Siga o
  [roteiro guiado pelos passo a passo](comparisons.md#a-guided-path-through-the-walkthroughs).
- Tem curiosidade sobre as ideias por trás das linguagens? Leia a página
  sobre [paradigmas](paradigms.md).
