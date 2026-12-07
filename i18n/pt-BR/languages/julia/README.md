---
source: languages/julia/README.md
source_sha: 0c4c29651c0b4987c6e5a6b2ddae7b377f8aae1b
---
# Julia

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** multiparadigma. O manual do Julia afirma que a linguagem combina recursos da programação imperativa, da programação funcional e da programação orientada a objetos [1]. Seu recurso central é o despacho múltiplo (multiple dispatch): o compilador escolhe o método de uma função a partir dos tipos de todos os seus argumentos [2].

Veja também: [paradigmas](../../docs/paradigms.md) (como os paradigmas se comparam) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
demais linguagens).

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Julia 1.13.4 (tarball oficial, `julia --startup-file=no`) | ✅ |

## História
Quatro pessoas projetaram o Julia: Jeff Bezanson, Stefan Karpinski, Viral B. Shah e Alan Edelman [3]. Elas trabalhavam com computação científica e usavam Matlab, R, Python, C e outras linguagens. O anúncio delas afirma que cada linguagem é "perfect for some aspects of the work and terrible for others" (tradução livre: "perfeita para alguns aspectos do trabalho e péssima para outros") e que elas queriam a velocidade do C junto com o dinamismo do Ruby [3].

O Julia está em desenvolvimento desde 2009, e seus autores anunciaram uma versão pública em fevereiro de 2012 [2]. O anúncio é datado de 2012-02-14 [3]. Ele afirma que os autores começaram "about two and a half years ago" (tradução livre: "há cerca de dois anos e meio") [3].

Os autores descrevem o projeto no artigo "Julia: A Fresh Approach to Numerical Computing" [2][4]. O artigo cita duas ideias: o despacho múltiplo e a programação genérica. Ele também cita a compilação "just-in-time" (JIT) com o framework de compiladores LLVM como parte da implementação [2]. O manual do Julia afirma o mesmo: a linguagem usa compilação JIT, implementada com LLVM, e, opcionalmente, compilação antecipada (ahead-of-time) [1].

O Julia 1.0 foi lançado em 2018. O anúncio o chama de "the culmination of nearly a decade of work" (tradução livre: "a culminação de quase uma década de trabalho") [5]. Este repositório usa o Julia 1.13.4, a versão estável que a página de downloads do Julia listava em 2026-11-20 (lançada em 2026-11-13) [6]. A mesma página lista o Julia 1.10.13 como a versão de suporte de longo prazo [6].

## Marcos
| Ano | Marco | Fonte |
|---|---|---|
| 2009 | O Julia está em desenvolvimento, conforme os autores relatam em seu artigo | [2] |
| 2012 | Versão pública anunciada: "Why We Created Julia", 2012-02-14 | [3] |
| 2014 | O artigo "Julia: A Fresh Approach to Numerical Computing" é submetido ao arXiv (2014-11-06) | [4] |
| 2017 | O artigo é publicado na SIAM Review, volume 59, número 1, páginas 65–98 | [7] |
| 2018 | O Julia 1.0 é lançado (2018-08-08) | [5] |
| 2026 | O Julia 1.13.4 é lançado (2026-11-13) | [6] |

## Uso no mercado hoje
- Índice TIOBE, novembro de 2026: o Julia está na posição 23, com taxa de 0,68% [8]. A manchete do TIOBE desse mês afirma que o Julia voltou ao grupo dos 20 primeiros em outubro de 2026 e saiu dele de novo em novembro [8].
- Stack Overflow Developer Survey 2026: 1,5% de todos os respondentes (211 de 14.099) citaram o Julia entre as linguagens com as quais haviam feito desenvolvimento extensivo no último ano [9].

## Importância antes e agora
Em 2012, os autores queriam uma única linguagem tão rápida quanto o C e tão utilizável quanto as linguagens dinâmicas que usavam no dia a dia [3]. O artigo declara o objetivo: programas dinâmicos não precisam ser lentos, e não é necessário prototipar em uma linguagem e reescrever em outra para obter velocidade [2]. Hoje, o manual descreve o Julia como uma linguagem dinâmica flexível, apropriada para a computação científica e numérica, com desempenho comparável ao das linguagens tradicionais de tipagem estática [1].

## Comparando as categorias
Existe apenas a categoria `cli`: o tarball oficial do Julia não tem toolkit para janelas nem servidor web; por isso, `desktop` e `web` exigiriam pacotes adicionais (veja as duas seções abaixo). O `hello.jl` não tem etapa de compilação: o `julia` compila cada função na primeira vez em que o programa a chama e, em seguida, executa o programa [1]. A pasta `cli` mostra como instalar o Julia a partir do tarball oficial e executar o arquivo. Veja [cli/README.md](cli/README.md).

## Por que não há versão desktop
Não há versão desktop porque a biblioteca padrão do Julia não tem toolkit para janelas. O manual lista os módulos da biblioteca padrão, de `ArgTools` a `UUIDs`, e nenhum deles é um toolkit gráfico [10]. Uma janela desktop exige um pacote adicional, e este repositório limita cada implementação à toolchain do tarball oficial do Julia.

## Por que não há versão web
Não há versão web porque a biblioteca padrão do Julia não tem servidor web. O manual lista `Sockets` para conexões de rede e `Downloads` para obter arquivos, e nenhum módulo de servidor HTTP [10]. Uma página web servida por HTTP exige um pacote adicional, e este repositório limita cada implementação à toolchain do tarball oficial do Julia.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o Julia vêm do manual do Julia v1.13. A
[página de comparação](../../docs/expressiveness.md) coloca esta linguagem ao
lado das outras.

**Bom para:** computação científica e numérica. O manual diz que o Julia é "a flexible dynamic language, appropriate for scientific and numerical computing" [11] Guia: [Matemática e física](../../docs/which-language.md#math-and-physics), [Dados e estatística](../../docs/which-language.md#data-and-statistics).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Fundada por Jeff Bezanson, Alan Edelman, Stefan Karpinski e Viral B. Shah [22]; anunciada pela primeira vez em 2012 (veja História). A versão estável atual é o Julia 1.13.4, e a 1.10.14 é a versão de suporte de longo prazo [21]. Licença: "made available under the MIT license" [21]. Padrão: não declarado pelas fontes oficiais. |
| 2 | Nível de abstração | Nas palavras do manual: "The core language imposes very little; Julia Base and the standard library are written in Julia itself, including primitive operations like integer arithmetic" [11]. A atribuição "liga" (binds) um nome a um valor [14] e existem structs mutáveis [12]. As construções de controle retornam valores: "if blocks also return a value" [11]. O manual declara "a first-class array implementation" [17]. Não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "It is multi-paradigm, combining features of imperative, functional, and object-oriented programming." [11] Compilada por "type inference and just-in-time (JIT) compilation (and optional ahead-of-time compilation), implemented using LLVM" [11]. "Describing Julia in the lingo of type systems, it is: dynamic, nominative and parametric." [12] O manual não usa a palavra "strong" e não declara até onde vai a inferência. |
| 5 | Onde é usada e por quê | "a flexible dynamic language, appropriate for scientific and numerical computing, with performance comparable to traditional statically-typed languages" [11]. Números de adoção: não declarado pelas fontes oficiais. |
| 6 | O que ela pode fazer | Veja "Use quando" abaixo. |
| 7 | Ecossistema | "Welcome to the documentation for Pkg, Julia's package manager." [23] Governança: "An informal consensus process is used to review and merge pull requests" [22]. |
| 8 | Valor didático | O estudante vê o despacho múltiplo (multiple dispatch), que escolhe um método pelos tipos de todos os argumentos [13]. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais nas páginas lidas. |
| E2 Extensão | Verificado estaticamente: não; o sistema de tipos é dinâmico [12]. |
| E3 Modelagem de domínio | O sistema de tipos é dinâmico [12]. "It is not possible to violate the invariants provided by the type's constructors." [12] |
| E4 Ocultação de informação | A unidade é o módulo: "Modules in Julia help organize code into coherent units." [19] Um módulo marca nomes como exportados ou públicos [19]. Os nomes ainda podem ser alcançados prefixando o nome do módulo [19]; portanto, o módulo não sela uma representação. |
| E5 Notação | "Julia, like most technical computing languages, provides a first-class array implementation." [17] A sintaxe com ponto aplica uma função elemento a elemento [20]. |
| E6 Concorrência | Tasks, threads com `Threads.@spawn` e `Threads.@threads`, canais e processos distribuídos [18]. O manual avisa: "Although Julia's threads can communicate through shared memory, it is notoriously difficult to write correct and data-race free multi-threaded code. Julia's Channels are thread-safe and may be used to communicate safely." [18] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre tipos do usuário: sim: "to extend addition to new user-defined data types, you define new methods for the + function" [11]. Genéricos: sim [12]. Tipos de valor: sim, "Composite objects declared with struct are immutable" [12]. As palavras da biblioteca parecem nativas: "Julia Base and the standard library are written in Julia itself" [11]. |
| E7b Crescimento: regras de significado | "true Lisp-style macros operating at the level of abstract syntax trees" [16]. O mesmo capítulo manda usar `eval` e novas macros "as a last resort" [16]. |
| E8 Preço e válvulas de escape | "Because Julia's compiler is different from the interpreters used for languages like Python or R, you may find that Julia's performance is unintuitive at first." [11] "The first time a julia method is called it (and any methods it calls, or ones that can be statically determined) will be compiled." [20] Válvula de escape: chamar funções C e Fortran a partir do Julia [15]. |

**Escala de evidência:** as células de texto de referência vêm do manual v1.13.

**Percepções**

1. O Julia não tem herança de implementação: "concrete types may not subtype
   each other: all concrete types are final and may only have abstract
   types as their supertypes." [12] O comportamento vai em métodos escolhidos
   pelos tipos de todos os argumentos [13].
2. A notação sobre arranjos inteiros faz parte da superfície da linguagem
   (sintaxe com ponto [20]).
3. A velocidade e a latência de partida vêm do mesmo projeto: a primeira
   chamada de um método o compila [20].

**Use quando / evite quando:** use para trabalho numérico que precisa ao mesmo
tempo de facilidade e velocidade: o manual diz que o Julia oferece "ease and
expressiveness for high-level numerical computing" [11] com "performance
comparable to traditional statically-typed languages" [11]. Evite quando a
latência de partida importar ou quando precisar de verificações estáticas: a
primeira chamada de um método é compilada [20] e o sistema de tipos é
dinâmico [12]. O projeto não declara nenhuma regra de "evite"; esta é nossa
leitura dessas duas frases.

## Fontes
1. Julia Documentation, Introduction (Julia 1.13). The Julia Project. <https://docs.julialang.org/en/v1.13/> (acessado em 2026-11-11)
2. Bezanson, J., Edelman, A., Karpinski, S., Shah, V. B. "Julia: A Fresh Approach to Numerical Computing". arXiv:1411.1607, version 4, 2015-07-19. <https://arxiv.org/abs/1411.1607> (acessado em 2026-11-11)
3. Bezanson, J., Karpinski, S., Shah, V. B., Edelman, A. "Why We Created Julia", 2012-02-14. The Julia Project. <https://julialang.org/blog/2012/02/why-we-created-julia/> (acessado em 2026-11-11)
4. arXiv listing of reference 2, with its submission history (submitted 2014-11-06). Cornell University. <https://arxiv.org/abs/1411.1607> (acessado em 2026-11-11)
5. "Announcing the release of Julia 1.0", 2018-08-08. The Julia Project. <https://julialang.org/blog/2018/08/one-point-zero/> (acessado em 2026-11-11)
6. Install Julia (stable release 1.13.4, November 13, 2026; long-term support release 1.10.13). The Julia Project. <https://julialang.org/downloads/> (acessado em 2026-11-20)
7. Bezanson, J., Edelman, A., Karpinski, S., Shah, V. B. "Julia: A Fresh Approach to Numerical Computing". SIAM Review 59(1), 65–98, 2017, DOI 10.1137/141000671, bibliographic record from the Crossref API. Crossref. <https://api.crossref.org/works/10.1137/141000671> (acessado em 2026-11-11)
8. TIOBE Index for November 2026. TIOBE Software BV. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-11)
9. 2026 Stack Overflow Developer Survey: Technology, languages (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data/languages> (acessado em 2026-11-20)
10. Julia Documentation, Standard Library (table of contents of the Julia 1.13 manual). The Julia Project. <https://docs.julialang.org/en/v1.13/> (acessado em 2026-11-11)
11. Julia Documentation v1.13 (Introduction; Julia Compared to Other Languages). The Julia Project. <https://docs.julialang.org/en/v1.13/> (acessado em 2026-11-30 e 2026-12-01)
12. Julia manual v1.13: Types. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/types/> (acessado em 2026-11-30)
13. Julia manual v1.13: Methods. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/methods/> (acessado em 2026-11-30)
14. Julia manual v1.13: Variables. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/variables/> (acessado em 2026-11-30)
15. Julia manual v1.13: Calling C and Fortran Code. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/calling-c-and-fortran-code/> (acessado em 2026-11-30)
16. Julia manual v1.13: Metaprogramming. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/metaprogramming/> (acessado em 2026-11-30)
17. Julia manual v1.13: Single- and multi-dimensional Arrays. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/arrays/> (acessado em 2026-11-30)
18. Julia manual v1.13: Multi-Threading. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/multi-threading/> (acessado em 2026-11-30)
19. Julia manual v1.13: Modules. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/modules/> (acessado em 2026-11-30)
20. Julia manual v1.13: Performance Tips. The Julia Project. <https://docs.julialang.org/en/v1.13/manual/performance-tips/> (acessado em 2026-11-30)
21. Install Julia. The Julia Project. <https://julialang.org/downloads/> (acessado em 2026-11-30)
22. Julia Governance. The Julia Project. <https://julialang.org/governance/> (acessado em 2026-11-30)
23. Pkg.jl: Introduction. The Julia Project. <https://pkgdocs.julialang.org/v1/> (acessado em 2026-11-30)
