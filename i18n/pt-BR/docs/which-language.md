---
source: docs/which-language.md
source_sha: 5b129316cc8fa11fef65f10ab70c6d60343f3782
---
# Qual linguagem para qual tarefa

Escolha um tipo de tarefa e veja quais linguagens têm um perfil que a
sustenta. Cada ponto abaixo cita a linha **Bom para** da seção
[Expressividade e capacidades](expressiveness.md) de uma linguagem, e cada
célula dessa seção cita uma fonte oficial. A página não classifica as
linguagens: os maiores estudos concluem que o efeito de uma linguagem sobre os
defeitos é "exceedingly small" (Berger e outros, 2019; a referência completa está nas
[Fontes](expressiveness.md#sources) dessa página), e uma linha "Bom para"
diz o que os autores ou mantenedores de uma linguagem afirmam, não o que é
melhor.

Conselhos que as fontes não declaram são marcados como **Nossa leitura**. Onde
um perfil não nomeia uma tarefa, esta página também não nomeia.


- [Engenharia de software, do simples ao complexo](#engenharia-de-software-do-simples-ao-complexo)
- [Matemática e física](#matemática-e-física)
- [Back end web](#back-end-web)
- [Aplicativos mobile e desktop](#aplicativos-mobile-e-desktop)
- [Sistemas e embarcados](#sistemas-e-embarcados)
- [Dados e estatística](#dados-e-estatística)
- [Ensino de programação para iniciantes](#ensino-de-programação-para-iniciantes)
- [Sistemas legados e comerciais](#sistemas-legados-e-comerciais)
- [O que esta página não pode dizer](#o-que-esta-página-não-pode-dizer)


## Engenharia de software, do simples ao complexo

Três degraus, de um script que une programas até um sistema que precisa continuar funcionando. O degrau é nossa leitura; cada linha cita o que o perfil diz.


**Simples: scripts, cola entre programas e protótipos rápidos**

- [Bash](../languages/bash/README.md#expressiveness-and-abilities): "automate their common tasks".
- [Lua](../languages/lua/README.md#expressiveness-and-abilities): "configuration, scripting, and rapid prototyping".
- [Perl](../languages/perl/README.md#expressiveness-and-abilities): "quick prototyping, system utilities, software tools, system management tasks".
- [Ruby](../languages/ruby/README.md#expressiveness-and-abilities): "scripting features to process plain text and serialized files, or manage system tasks".
- [Python](../languages/python/README.md#expressiveness-and-abilities): "applied to many different classes of problems".
- [Common Lisp](../languages/lisp/README.md#expressiveness-and-abilities): "fast prototyping capabilities".


**Intermediário: serviços e aplicações**

- [Java](../languages/java/README.md#expressiveness-and-abilities): "many services and applications are built".
- [C#](../languages/csharp/README.md#expressiveness-and-abilities): "You can write apps for phone, desktop, and laptop computers and servers.".
- [Go](../languages/go/README.md#expressiveness-and-abilities): "Use Go for a variety of software development purposes".
- [Kotlin](../languages/kotlin/README.md#expressiveness-and-abilities): "can be used for any kind of development".
- [Clojure](../languages/clojure/README.md#expressiveness-and-abilities): "suitable in those areas where Java is suitable".
- [TypeScript](../languages/typescript/README.md#expressiveness-and-abilities): "better tooling at any scale".


**Complexo: sistemas grandes, de longa duração ou de alta garantia**

- [Haskell](../languages/haskell/README.md#expressiveness-and-abilities): "including building large systems".
- [Prolog](../languages/prolog/README.md#expressiveness-and-abilities): "more than one million lines of Prolog code".
- [Eiffel](../languages/eiffel/README.md#expressiveness-and-abilities): "programmer productivity and product quality are essential".
- [OCaml](../languages/ocaml/README.md#expressiveness-and-abilities): "static analysis tools, compilers, financial systems".
- [Erlang](../languages/erlang/README.md#expressiveness-and-abilities): "Distributed, reliable, soft real-time concurrent systems".
- [Ada](../languages/ada/README.md#expressiveness-and-abilities): "safety critical".
- [Smalltalk](../languages/smalltalk/README.md#expressiveness-and-abilities): "mission-critical applications".

Nossa leitura: os degraus descrevem quanto o texto oficial diz sobre tamanho e risco, não o quão difícil uma linguagem é. Uma linguagem "simples" pode rodar um sistema grande, e uma "complexa" pode rodar um script.

## Matemática e física

Arrays numéricos, simulação e computação quântica.

- [Fortran](../languages/fortran/README.md#expressiveness-and-abilities): "fast arithmetic computation over large numeric arrays".
- [Julia](../languages/julia/README.md#expressiveness-and-abilities): "scientific and numerical computing".
- [Racket](../languages/racket/README.md#expressiveness-and-abilities): "mathematics and scientific simulation software".
- [Simula](../languages/simula/README.md#expressiveness-and-abilities): "simulation as the standard application package".
- [QCL](../languages/qcl/README.md#expressiveness-and-abilities): "complete implementation and simulation of quantum algorithms".

Nossa leitura: Fortran e Julia declaram o trabalho numérico como seu propósito. Racket, Simula e QCL chegam a esta tarefa por meio de simulação ou de algoritmos, então confira o perfil antes de escolher uma.

## Back end web

Servidores, aplicações web e serviços de rede.

- [PHP](../languages/php/README.md#expressiveness-and-abilities): "especially suited for web development".
- [Ruby](../languages/ruby/README.md#expressiveness-and-abilities): "often used for web development".
- [Node.js (JavaScript)](../languages/node/README.md#expressiveness-and-abilities): "designed to build scalable network applications".
- [Elixir](../languages/elixir/README.md#expressiveness-and-abilities): "message-oriented and web real-time systems".
- [Go](../languages/go/README.md#expressiveness-and-abilities): "easier than ever to build services with Go".
- [Java](../languages/java/README.md#expressiveness-and-abilities): "many services and applications are built".
- [Kotlin](../languages/kotlin/README.md#expressiveness-and-abilities): "back end".
- [Scala](../languages/scala/README.md#expressiveness-and-abilities): "busy websites".
- [F#](../languages/fsharp/README.md#expressiveness-and-abilities): "web, cloud, data-science, apps and more".
- [OCaml](../languages/ocaml/README.md#expressiveness-and-abilities): "web development".
- [Perl](../languages/perl/README.md#expressiveness-and-abilities): "web programming".
- [TypeScript](../languages/typescript/README.md#expressiveness-and-abilities): "runs anywhere JavaScript runs".

Nossa leitura: PHP, Ruby e Elixir nomeiam a web em suas próprias palavras. Java, Go e Kotlin nomeiam serviços de forma mais ampla. TypeScript é para o lado JavaScript (veja o perfil dela).

## Aplicativos mobile e desktop

Aplicativos para celulares, tablets e computadores desktop.

- [Swift](../languages/swift/README.md#expressiveness-and-abilities): "mobile and desktop apps".
- [Dart](../languages/dart/README.md#expressiveness-and-abilities): "a client-optimized language for developing fast apps on any platform".
- [Kotlin](../languages/kotlin/README.md#expressiveness-and-abilities): "Android".
- [Objective-C](../languages/objectivec/README.md#expressiveness-and-abilities): "writing software for OS X and iOS".
- [Delphi](../languages/delphi/README.md#expressiveness-and-abilities): "Rapid application development is a core philosophy".
- [C#](../languages/csharp/README.md#expressiveness-and-abilities): "You can write apps for phone, desktop, and laptop computers and servers.".
- [Visual Basic (VB.NET)](../languages/visual-basic/README.md#expressiveness-and-abilities): "create type-safe .NET apps".
- [Zig](../languages/zig/README.md#expressiveness-and-abilities): "desktop applications".

Nossa leitura: Swift e Objective-C estão ligadas às plataformas da Apple por seus próprios documentos. Dart, Kotlin e C# nomeiam várias plataformas. Delphi e Visual Basic são para trabalho desktop com uma ferramenta visual.

## Sistemas e embarcados

Sistemas operacionais, dispositivos e software de tempo real.

- [C](../languages/c/README.md#expressiveness-and-abilities): "The Linux kernel is written in the C programming language".
- [C++](../languages/cpp/README.md#expressiveness-and-abilities): "a bias towards systems programming".
- [Rust](../languages/rust/README.md#expressiveness-and-abilities): "run on embedded devices".
- [Zig](../languages/zig/README.md#expressiveness-and-abilities): "operating system kernels, embedded devices and real-time software".
- [Ada](../languages/ada/README.md#expressiveness-and-abilities): "embedded real-time systems".
- [Assembly (x86-64)](../languages/assembly/README.md#expressiveness-and-abilities): "writing x86-64 code by hand".
- [Swift](../languages/swift/README.md#expressiveness-and-abilities): "systems programming".
- [Erlang](../languages/erlang/README.md#expressiveness-and-abilities): "telecommunication systems".

Nossa leitura: C, C++, Rust, Zig e Ada declaram a tarefa. Assembly é o nível mais baixo aqui e prende você a uma família de processadores. Swift e Erlang nomeiam o trabalho de sistemas ao lado de outras tarefas.

## Dados e estatística

Estatística, gráficos e grandes conjuntos de dados.

- [R](../languages/r/README.md#expressiveness-and-abilities): "a system for statistical computation and graphics".
- [Scala](../languages/scala/README.md#expressiveness-and-abilities): "analyze huge data sets".
- [F#](../languages/fsharp/README.md#expressiveness-and-abilities): "data-science".
- [Julia](../languages/julia/README.md#expressiveness-and-abilities): "scientific and numerical computing".
- [Fortran](../languages/fortran/README.md#expressiveness-and-abilities): "large numeric arrays".

Nossa leitura: R é a única linguagem aqui cujo perfil nomeia a estatística. As outras nomeiam o trabalho com dados como uma tarefa entre várias.

## Ensino de programação para iniciantes

Linguagens cujas próprias fontes dizem que foram feitas para ensinar.

- [BASIC](../languages/basic/README.md#expressiveness-and-abilities): "It was ideal for introducing beginners to programming".
- [Pascal](../languages/pascal/README.md#expressiveness-and-abilities): "Ideal for teaching.".
- [ALGOL 68](../languages/algol68/README.md#expressiveness-and-abilities): "aid in teaching them to students".
- [Haskell](../languages/haskell/README.md#expressiveness-and-abilities): "suitable for teaching, research, and applications".
- [Prolog](../languages/prolog/README.md#expressiveness-and-abilities): "student assignments".
- [Pseudocode](../languages/pseudocode/README.md#expressiveness-and-abilities): "clear, consistent and unambiguous".

Nossa leitura: BASIC e Pascal foram pensadas para iniciantes. Haskell e Prolog também servem à pesquisa e à indústria. Pseudocódigo é para ler, não para executar. O guia não as classifica; escolha pelo curso que você ensina.

## Sistemas legados e comerciais

Processamento de dados comerciais e ferramentas comerciais mais antigas.

- [COBOL](../languages/cobol/README.md#expressiveness-and-abilities): "designed to solve business problems".
- [Clipper](../languages/clipper/README.md#expressiveness-and-abilities): "well suited to corporate and commercial applications development".
- [dBASE](../languages/dbase/README.md#expressiveness-and-abilities): "English-like, high-level procedural programming language".
- [Delphi](../languages/delphi/README.md#expressiveness-and-abilities): "Rapid application development is a core philosophy".
- [Visual Basic (VB.NET)](../languages/visual-basic/README.md#expressiveness-and-abilities): "create type-safe .NET apps".

Nossa leitura: os perfis dizem "business" ou "commercial", não "legacy". Agrupamos estas linguagens porque suas seções de História as situam em décadas anteriores; confira a seção de História de cada uma para ver as datas.

## O que esta página não pode dizer

- **Ela repete afirmações, não as testa.** As linhas "Bom para" são o que as
  fontes oficiais dizem sobre a linguagem. As linhas não são medições.
- **Uma tarefa tem mais de uma resposta.** O suporte de bibliotecas, as
  habilidades da equipe e a plataforma-alvo costumam decidir mais do que a
  linguagem.
- **Apenas programas pequenos.** Quando um perfil relata uma execução, ela é de
  um programa pequeno, então diz pouco sobre um sistema grande.
- **Linguagens na mesma coluna são próximas.** Veja as
  [tabelas de comparação](expressiveness.md#comparison-tables) antes de tratar
  duas linhas como uma diferença real.
