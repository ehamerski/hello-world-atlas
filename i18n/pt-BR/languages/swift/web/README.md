---
source: languages/swift/web/README.md
source_sha: cb77f7e5bb586ca9c4b3b4b1c67381d3327256ee
---
# Swift · web: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Swift](../README.md)

## O que é
Um servidor web em <http://localhost:8080/> que responde a `GET /` com o
texto simples `Hello, World!`, como as outras versões web (por exemplo, o
[Python](../../python/web/)). Qualquer outro caminho recebe a resposta de
erro embutida do Vapor: status `404` com o corpo JSON
`{"error":true,"reason":"Not Found"}`.

Ele é escrito com o **Vapor**: "Vapor provides a safe, performant and easy
to use foundation to build HTTP servers, backends and APIs in Swift" [1]
(tradução livre: "O Vapor oferece uma base segura, de alto desempenho e fácil
de usar para construir servidores HTTP, back-ends e APIs em Swift"). O
projeto é um **Swift Package**: "The Swift Package Manager lets you share
your code as a package, depend on and use other shared packages, as well as
build, test, document, and run your code" [2] (tradução livre: "O Swift
Package Manager permite compartilhar o código como um pacote, depender de
outros pacotes compartilhados e usá-los, além de compilar, testar, documentar
e executar o código"). O Swift compila tudo em um único executável nativo.

Compare primeiro a versão [cli](../cli/): nela, a `main` chama `print()` uma
única vez. Aqui, a `main` inicia um servidor que trata muitas requisições. O
programa continua sendo compilado para código nativo; ver o
[passo a passo](#passo-a-passo).

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Swift (`swift`) | 6.3.2 (ferramentas de linha de comando do Xcode) | compila o Vapor e a aplicação |
| Swift Package Manager (`swift package`) | incluído no Swift | baixa o Vapor e compila o pacote |
| Vapor | 4 (`from: "4.0.0"` no `Package.swift`; resolvido para 4.122.3 em 2026-11-20) | o framework web |
| curl | curl do sistema | apenas para `./run.sh --verify` e para testes manuais |

O Swift e o SPM vêm das Command Line Tools do Xcode no macOS [3].
`from: "4.0.0"` permite que o SPM escolha a versão 4 mais recente do Vapor; a
versão escolhida é gravada em `Package.resolved` na primeira compilação.

## Início rápido
```sh
./install.sh   # check Swift and SPM
./build.sh     # download Vapor and build (first build: a few minutes)
./run.sh       # serve on http://localhost:8080/ until Ctrl+C
```
Em seguida, abra <http://localhost:8080/> ou execute `curl http://localhost:8080/`.
Use outra porta com `PORT=9000 ./run.sh`.

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica `swift --version` e se o SPM consegue descrever o pacote. | O Vapor é um pacote Swift, portanto o SPM precisa funcionar. |
| `build.sh` | Executa `swift build`, que resolve as dependências, baixa o Vapor e compila a aplicação em `.build/debug/App`. | Como o `cargo build` do Rust ou o `npm run build` do Node, o SPM gerencia toda a compilação. |
| `run.sh` | Executa `.build/debug/App serve --port "$PORT"` (`PORT` tem como padrão `8080`), que inicia o servidor Vapor. `--verify` o inicia em segundo plano, espera até que responda, obtém a página uma vez com `curl` e depois o encerra. | O executável é o servidor: não há um programa de servidor separado para instalar. |

**Onde ficam os arquivos.** A saída da compilação vai para `.build/`, junto
com o código-fonte baixado do Vapor e de suas dependências
(`.build/checkouts/`).

## Estrutura de pastas
```text
web/
├── README.md              this file
├── install.sh             checks Swift and SPM
├── build.sh               swift build
├── run.sh                 starts the server (or checks it with --verify)
├── Package.swift          Swift Package Manager manifest
├── screenshot.png         the page in a browser, for "Expected output" below
└── Sources/
    └── App/
        └── main.swift     the web application
```
- `Package.swift` declara a dependência do Vapor e o alvo executável [2].
- `Sources/App/main.swift` é o ponto de entrada: o SPM o compila como o alvo
  `App` e o executa com `swift run App`.

## Passo a passo

1. **`import Vapor`** — importa o framework Vapor. O compilador liga as
   bibliotecas do Vapor ao executável. Compare com o `import flask` do Python
   ou com o `import "net/http"` do Go.

2. **`@main struct HelloWeb`** com **`static func main() async throws`**
   — o ponto de entrada. O `@main` vai em um tipo "to indicate that it
   contains the top-level entry point for program flow" [4] (tradução livre:
   "para indicar que ele contém o ponto de entrada de nível superior para o
   fluxo do programa"); `async` permite que ele espere pelo servidor sem
   bloquear uma thread, e `throws` repassa qualquer erro de inicialização
   para cima, de modo que o programa pare com ele.

3. **`let app = try await Application.make()`** — cria a aplicação Vapor. O
   Vapor configura os padrões (registro de logs, middleware, o servidor
   HTTP). Compare com o `app = Flask(__name__)` do Flask.

4. **`app.get { req in "Hello, World!" }`** — registra um tratador de rota
   para `GET /`. O closure recebe uma `Request` e devolve uma string; o Vapor
   a transforma em uma resposta HTTP com status 200 e tipo de conteúdo
   `text/plain`. Compare com o
   `app.get("/", (req, res) => res.send("Hello, World!"))` do Express.

5. **`try await app.execute()`** — executa o comando informado na linha de
   comando (`serve` por padrão), que inicia o servidor. O Vapor usa a porta
   8080, a menos que o comando `serve` receba outra porta com `--port`; ele
   não lê uma variável de ambiente `PORT`. O `run.sh` repassa a `PORT` como
   `serve --port "$PORT"`, de modo que `PORT=9000 ./run.sh` serve na porta
   9000 [5]. A chamada retorna quando o servidor para (por exemplo, após
   Ctrl+C).

## Por que esta toolchain
A página inicial do Vapor mostra o mesmo padrão deste programa:
`Application.make()`, uma rota e depois `app.execute()` [1]. Em 2026-11-20, o
[repositório vapor/vapor no GitHub](https://github.com/vapor/vapor) tinha
cerca de 26.000 estrelas.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-19) | Swift 6.3.2 pelas ferramentas de linha de comando do Xcode |
| macOS Apple Silicon | ⚠️ não verificado | O Swift é nativo no Apple Silicon; os mesmos comandos se aplicam |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | Instalar o Swift a partir de swift.org; o Vapor executa no Ubuntu. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `install.sh` apenas imprime os passos de instalação e não instala o Swift. No Ubuntu, instale o Swiftly com `curl -O https://download.swift.org/swiftly/linux/swiftly-$(uname -m).tar.gz`, `tar zxf swiftly-$(uname -m).tar.gz` e `./swiftly init` [6]. Em seguida, execute `./build.sh` e `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | GitHub Actions `windows-latest` (Windows Server 2025), Git Bash, `verify-all.sh --install` em 2026-11-25: falhou, o `install.sh` não encontrou o `swift` e parou. Executar pelo WSL (Swift para Linux). Via nativa: `winget install --id Swift.Toolchain -e --source winget` [7], depois dos componentes do Visual Studio listados ali. Em seguida, execute `./build.sh` e `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
```text
Hello, World!
```
O servidor envia texto simples, portanto o navegador mostra a linha como ela
é:

![A página em http://localhost:8080/ exibindo "Hello, World!" como texto simples](screenshot.png)

(Captura feita em 2026-11-19 com o Google Chrome headless:
`chrome --headless=new --window-size=640,240 --screenshot=screenshot.png http://localhost:8080/`.)


## Fontes
1. Vapor. Vapor.codes. [vapor.codes](https://vapor.codes/) (acessado em 2026-11-20)
2. Swift Package Manager. Swift.org. [docs.swift.org/latest/documentation/packagemanagerdocs](https://docs.swift.org/latest/documentation/packagemanagerdocs/) (acessado em 2026-11-20)
3. Swift on macOS. Apple Inc. [developer.apple.com/swift](https://developer.apple.com/swift/) (acessado em 2026-11-06)
4. The Swift Programming Language, "Attributes". Swift.org. [docs.swift.org/latest/documentation/the-swift-programming-language/attributes](https://docs.swift.org/latest/documentation/the-swift-programming-language/attributes/) (acessado em 2026-11-20)
5. Server. Vapor documentation. [docs.vapor.codes/advanced/server](https://docs.vapor.codes/advanced/server/) (acessado em 2026-11-19)
6. Swift on Linux. Swift.org. [swift.org/install/linux](https://www.swift.org/install/linux/) (acessado em 2026-11-25)
7. Install Swift on Windows. Swift.org. [swift.org/install/windows](https://www.swift.org/install/windows/) (acessado em 2026-11-25)
