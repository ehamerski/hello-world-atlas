---
source: languages/eiffel/cli/README.md
source_sha: 97871b601210df52324984a487d2328048549449
---
# Eiffel · cli: Hello, World!

> Parte de [Hello World em várias linguagens](../../../README.md) ·
> Visão geral da linguagem: [Eiffel](../README.md)

## O que é
Um programa de linha de comando, escrito em Eiffel, que imprime uma linha:
`Hello, World!`. O compilador `gec`, do Gobo, verifica o programa e o transforma
em um programa nativo (`build/hello`). O programa também mostra o **Design by
Contract** (projeto por contrato): a rotina `say` declara o que exige de quem a
chama (`require`), e a consulta `greeting` declara o que promete em troca (`ensure`).
Esta compilação (`gec hello.e`, sem arquivo ECF) não verifica esses contratos em
tempo de execução: uma versão de teste de `greeting` que devolvia uma string vazia
executou e imprimiu uma linha vazia, sem violação de asserção.

## Pré-requisitos
| Ferramenta | Versão utilizada (macOS Intel) | Por que é necessária |
|---|---|---|
| Compilador Gobo Eiffel (`gec`) | 26.03 (fórmula `gobo` do Homebrew, bottle) | compila o `hello.e` para um programa nativo |
| Compilador C (Apple clang) | das Command Line Tools | o `gec` o chama para gerar o executável |
| Homebrew | qualquer versão recente | instala o `gobo` (somente se o `gec` estiver ausente) |

## Início rápido
```sh
./install.sh   # check / install gec (asks before running brew install gobo)
./build.sh     # compile hello.e to build/hello
./run.sh       # run it
```

## Scripts explicados
| Script | O que faz | Por que é necessário |
|---|---|---|
| `install.sh` | Verifica se o `gec` está no PATH. Se não estiver, oferece `brew install gobo` | O Eiffel precisa de um compilador; o bottle do Homebrew já vem compilado |
| `build.sh` | Executa `gec ../hello.e` dentro de `build/` | O `gec` dá ao programa o nome da classe raiz (`hello`) e grava seus próprios arquivos na pasta atual, por isso o trabalho fica em `build/` |
| `run.sh` | Executa `build/hello`. `--verify` faz a mesma verificação e encerra sozinho | O `verify-all.sh` precisa de um comando que imprima `Hello, World!` e encerre |

## Estrutura de pastas
```text
cli/
├── README.md      this file
├── install.sh     checks / installs gec (Homebrew formula gobo)
├── build.sh       compiles hello.e (in build/)
├── run.sh         runs build/hello
├── hello.e        the program (one class, HELLO)
└── build/         generated files, ignored by git
```
Referência de estrutura: a convenção do repositório em [CONTRIBUTING.md](../../../CONTRIBUTING.md#script-contract).
Por convenção, o arquivo recebe o nome da classe em minúsculas (`hello.e` para `class HELLO`).

## Passo a passo
1. **`class HELLO`** e **`create make`**. Uma classe é a unidade do Eiffel. A
   cláusula `create` nomeia a rotina de criação `make`, que executa primeiro.
2. **`make`** chama `say (greeting)`. O corpo de uma rotina fica entre `do` e
   `end`; o Eiffel não tem chaves.
3. **`greeting: STRING`** é uma consulta (uma rotina que devolve `Result`). Sua
   cláusula `ensure` vem **depois** de `do`. `not_empty: not Result.is_empty` é uma
   pós-condição rotulada: ela deve ser verdadeira quando a rotina retorna.
4. **`say (a_text: STRING)`** tem uma cláusula `require` antes de `do`:
   `text_attached: a_text /= Void` é uma pré-condição. Ela diz que quem chama
   deve fornecer uma string de verdade (não `Void`), de modo que a rotina não
   precisa verificar isso.
5. **`io.put_string`** e **`io.put_new_line`** escrevem o texto. `io` é um
   objeto padrão que o kernel do Gobo define como `io: STD_FILES` (arquivo
   instalado `library/free_elks/src/elks/kernel/any.e`, linha 284 no Gobo 26.03).

O Design by Contract, em uma frase: a **pré-condição** de uma rotina obriga
quem a chama, sua **pós-condição** obriga a rotina, e um **invariante** de classe deve
valer para todo objeto visto de fora (ECMA-367, seção 8.9). O compilador do Gobo
verifica em tempo de compilação os tipos dos argumentos (tipos `attached`).
Diferenças em relação a outras linguagens: não há função `main`, não há chaves e
a atribuição usa `:=`. Compare com [Java](../../java/README.md) e
[Python](../../python/README.md).

## Por que esta toolchain
- A linguagem é definida pelo padrão ECMA-367 (ECMA International, 2ª
  edição, junho de 2006) [1]. O `gec` a compila: o programa aqui foi compilado e
  executado com ele.
- O **Gobo** tem licença MIT, é distribuído como bottle do Homebrew, e a versão 26.03
  é a utilizada aqui (`brew info gobo`) [2][3]. O Homebrew distribui a 26.03; o
  projeto Gobo já lançou versões mais novas (26.10 em 2026-10-19 [5]), que esta
  pasta não testou.
- O **EiffelStudio** é o IDE da Eiffel Software [1][4]. Ele não é necessário para
  este programa de linha de comando; a linguagem é a mesma.

## Notas por plataforma
| Plataforma | Situação | Notas |
|---|---|---|
| macOS Intel | ✅ verificado (2026-11-10) | `install.sh` (gec já presente), `build.sh`, `run.sh --verify` |
| macOS Apple Silicon | ⚠️ não verificado | o bottle do Gobo existe para outros sistemas; não executado aqui |
| Linux (Debian/Ubuntu) | ⚠️ não verificado | o `install.sh` para e aponta para gobosoft.com. Executado em um contêiner Ubuntu 24.04 (x86_64) em 2026-11-25 com `verify-all.sh --install`: falhou, o `install.sh` não tem caminho para Linux. Instale o Gobo Eiffel manualmente a partir de [2] e, em seguida, execute `./run.sh`. |
| Windows (Git Bash / WSL) | ⚠️ não verificado | não executado; os scripts têm como alvo o sh POSIX. Instale o Gobo Eiffel manualmente a partir de [2] (arquivos de release: [5]) e, em seguida, execute `./run.sh` no Git Bash ou no WSL. |

## Saída esperada
`./run.sh` (depois de `./build.sh`) imprime uma linha e encerra com status 0:
```text
==> Run the program
    WHY: build/hello is the native program that build.sh made from hello.e.
Hello, World!
```
O `cli` não tem captura de tela: a saída é o texto acima.

## Fontes
1. ECMA-367, *Eiffel: Analysis, Design and Programming Language*, 2nd edition, June 2006. ECMA International. <https://www.ecma-international.org/wp-content/uploads/ECMA-367_2nd_edition_june_2006.pdf> (acessado em 2026-11-10)
2. Gobo Eiffel 26.03, documentation and license files (installed by Homebrew). Gobo Eiffel project. <https://www.gobosoft.com/> (acessado em 2026-11-10)
3. Homebrew formula `gobo` (version, license MIT). <https://formulae.brew.sh/formula/gobo> (acessado em 2026-11-10)
4. Eiffel Software, EiffelStudio. <https://www.eiffel.org/> (acessado em 2026-11-10)
5. Gobo Eiffel 26.10, GitHub release, published 2026-10-19. Gobo Eiffel project. <https://github.com/gobo-eiffel/gobo/releases/tag/gobo-26.10> (acessado em 2026-11-20)
