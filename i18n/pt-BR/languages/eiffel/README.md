---
source: languages/eiffel/README.md
source_sha: 57e8f715c24a1fa7bdcfe96e5c872e64d36a6a89
---
# Eiffel

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** orientado a objetos [1], construído em torno do Design by Contract
(projeto por contrato) [1]: cada rotina declara suas pré-condições, suas
pós-condições e o invariante de classe.

Ver também: [paradigmas](../../docs/paradigms.md#object-oriented)
(como este paradigma se compara aos demais) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
outras linguagens).

## Implementações

| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | Gobo Eiffel 26.03 (gec, bottle do Homebrew) | ✅ |

## Histórico

O Eiffel foi projetado em 1985 por Bertrand Meyer, o principal projetista de
suas primeiras versões, com Jean-Marc Nerson. A primeira implementação veio da
Interactive Software Engineering Inc. (hoje Eiffel Software) e foi lançada
comercialmente em 1986 [1]. O método de construção de software de Meyer, e a
notação que o sustenta, é o núcleo da linguagem [1].

A linguagem foi descrita pela primeira vez em documentos técnicos da Eiffel
Software, que se transformaram no livro *Eiffel: The Language* (1990–1991) de
Meyer. As duas edições de *Object-Oriented Software Construction* (1988 e 1997)
também descrevem seus conceitos [1]. Outras implementações se seguiram, entre
elas Eiffel/S, Visual Eiffel, EiffelStudio, Eiffel Envision e SmartEiffel [1]. A
ECMA International padronizou a linguagem como ECMA-367: primeira edição em
junho de 2005, segunda edição em junho de 2006 [1].

## Marcos

| Ano | Marco | Fonte |
|---|---|---|
| 1985 | Eiffel projetado (Meyer, com Nerson) | [1] |
| 1986 | Primeira implementação lançada comercialmente pela Interactive Software Engineering | [1] |
| 1988 | Primeira edição de *Object-Oriented Software Construction* | [1] |
| 1990–1991 | *Eiffel: The Language*, de Meyer | [1] |
| 1997 | Segunda edição de *Object-Oriented Software Construction* | [1] |
| 2005 | ECMA-367, primeira edição (junho) | [1] |
| 2006 | ECMA-367, segunda edição (junho) | [1] |
| 2026 | O Gobo Eiffel 26.10 é lançado (2026-10-19) | [4] |

## Uso no mercado hoje

A ECMA-367 (2006) afirma que o Eiffel é usado em toda a indústria, incluindo
bancos e finanças, defesa e aeroespacial, saúde, redes e telecomunicações,
projeto assistido por computador e programação de jogos [1]. Essa é uma
afirmação de 2006. Nenhuma pesquisa de uso atual lista o Eiffel, por isso esta
página não apresenta nenhum número de uso mais recente.

## Importância antes e agora

O Design by Contract é a ideia mais conhecida da linguagem. O padrão o chama de
"the centerpiece of the Eiffel method" (tradução livre: "a peça central do
método Eiffel"): clientes e fornecedores (chamadores e rotinas) concordam com
obrigações explicitadas por asserções [1]. O programa cli aqui usa uma
pré-condição (`require`), uma pós-condição (`ensure`) e uma asserção rotulada,
para que o leitor possa ver os três papéis [1].

## Comparação entre as categorias

Somente a categoria `cli` está implementada. O programa é uma única classe com
uma rotina de criação. O padrão da linguagem define a linguagem; ele não define
um framework de janelas nem web, por isso este repositório não adiciona nenhum
dos dois.

## Por que não há versão desktop

Nenhuma versão desktop está implementada. O padrão descreve a linguagem, não uma
biblioteca de interface gráfica, e este repositório não adiciona uma para o
Eiffel.

## Por que não há versão web

Nenhuma versão web está implementada, pelo mesmo motivo: o padrão não define um
framework web, e este repositório não adiciona um para o Eiffel.

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos da linguagem vêm da ECMA-367, o padrão do Eiffel
[1]; sua descrição geral (capítulo 7) é informativa e sua definição da
linguagem é o capítulo 8. O padrão não cobre concorrência, por isso essas
células vêm da documentação da Eiffel Software em eiffel.org e são marcadas
como tal: as páginas do Eiffel Tutorial [10] [11] [12] [13], a nota sobre a
linguagem de expressões [14], as páginas de concorrência e SCOOP [15] [16], a
página do repositório de pacotes [17], a classe ARRAY do EiffelBase [18], a
página de propósito do site [19] e as páginas sobre asserções [20]. Os fatos do
compilador vêm do projeto Gobo: seu site [2], a fórmula do Homebrew [3], a
página de versão [4], a documentação do compilador [5] [6] [7] [8] e a página
do repositório [9]. "Não declarado" significa "não encontrado nas páginas
lidas".

**Bom para:** sistemas de missão crítica em que a produtividade do programador e a qualidade do produto importam, nas palavras do padrão: "Eiffel is particularly suited for mission-critical developments in which programmer productivity and product quality are essential." [1] Guia: [Engenharia de software, do simples ao complexo](../../docs/which-language.md#software-engineering-from-simple-to-complex).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | "The principal designer of the first versions of the language was Bertrand Meyer." [1] "Other people closely involved with the original definition included Jean-Marc Nerson." [1] "Eiffel was originally designed, as a method of software construction and a notation to support that method, in 1985." [1] "The first implementation, from Eiffel Software (then Interactive Software Engineering Inc.), was commercially released in 1986." [1] Padrão: "The text of this Second Edition is identical to the text of the ISO standard." [1] "which has approved it as the ISO standard 25436." [1] Compilador usado aqui: a fórmula do Homebrew lista "stable ✅ 26.03" [3]; a versão mais recente lida é "Gobo Eiffel 26.10" [4]. Licença do compilador: "License: MIT" [3] O padrão não declara licença para a linguagem. |
| 2 | Nível de abstração | "The expanded class POINTER describes addresses of data beyond the control of Eiffel systems." [1] O estado vive em variáveis e existem laços: "An entity such as acc that programs can directly modify is called a variable." [1] "The effect of a Loop is the effect of executing the Compound of its Initialization, then its Loop_body." [1] Saltos são deixados de fora: "No goto instructions or similar control structures (break, exit, multiple-exit loops) which break the simplicity of the control flow and make it harder or impossible to reason about the software" [10] As operações sobre coleções inteiras estão na biblioteca: "Here you can use a single iteration routine of LIST and similar classes of EiffelBase, do_all , for both purposes" [12] Para arranjos: "Apply action to every item, from first to last." [18] Instruções e expressões são mantidas separadas: "No side-effect expression operators (such as +=) confusing computation and modification." [10] As páginas lidas não declaram leis algébricas; as leis declaradas são contratos. |
| 3 | Paradigmas, execução, tipagem | "Object-oriented design is the construction of software systems as structured collections of abstract data type implementations, or "classes"." [1] O compilador usado aqui pretende ser "compliant with the ECMA Eiffel standard" [5]. Compilado por esse compilador: "gec translates your Eiffel programs into C code." [6] "This C code is then passed to a back-end C compiler to generate an executable." [6] Tipagem: "Eiffel is strongly typed for readability and reliability." [1] Verificada antes da execução: "Static typing means that the compiler makes sure there is at least one such version." [1] Verificada também durante a execução: "It is possible to check at run time whether the type of an object conforms to a certain expectation, for example if the object comes from a database or a network." [10] A inferência de tipos não é declarada no padrão; a nota sobre a linguagem de expressões a lista entre as extensões que "have been proposed." [14] As conversões entre tipos são declaradas: "This can be done through a safe Eiffel type conversion mechanism called convertibility." [13] |
| 5 | Onde é usada e por quê | "Eiffel today is used throughout the world for industrial applications in banking and finance, defense and aerospace, health care, networking and telecommunications, computer-aided design, game programming, and many other application areas." [1] Esta é uma declaração de 2006. "In addition, Eiffel is a popular medium for teaching programming and software engineering in universities." [1] Números de adoção: não declarado pelas fontes oficiais. |
| 7 | Ecossistema | Gerenciador de pacotes: "IRON provides an easy-to-use facility for using and sharing packages of quality Eiffel components, automating many of the tasks involved." [17] O IRON pertence às ferramentas do EiffelStudio, não ao Gobo. Biblioteca padrão: "The Kernel Library, providing essential abstractions, is standardized across implementations." [10] O Gobo traz suas próprias bibliotecas: "Gobo Eiffel already consists of nineteen Eiffel libraries:" [9] Comunidade: "In 2002 Ecma International formed Technical Group 4 (Eiffel) of Technical Committee 39 (Programming and Scripting Languages), known as TC39-TG4." [1] "Eiffel.org is independent from any organization, commercial entity, or single person." [19] O site do Gobo diz: "ECMA Eiffel standard committee member since 2002." [2] |
| 8 | Valor didático | Nossa leitura: o estudante vê que a classe é o único módulo e que a ocultação é escolhida feature por feature [10], que um contrato (`require`, `ensure`) faz parte da rotina [1], que as variantes de um tipo de dados vêm da herança e não de um tipo união [10], e que a concorrência é um modelo separado, o SCOOP, fora do padrão [15], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | implementação [cli](cli/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como contagem de lugares editados. Relacionado, para uma mudança de representação: "Choosing between these techniques is the business of class ACCOUNT, not anybody else's." [1] "Because such implementation choices are often changed over the lifetime of a project, it is essential to protect clients against their effects." [1] |
| E2 Extensão | Acrescentar um caso é aberto: "Redefinition, polymorphism and dynamic binding support a development mode in which every module is open and incremental." [1] Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes da execução em geral; para classes deferred: "You may not instantiate a deferred class" [1]. |
| E3 Modelagem de domínio | A modelagem é citada como um uso: "At the analysis stage, deferred classes describe not software objects, but objects from the external reality's model" [1] "The Eiffel mechanisms are just as attractive for such modeling." [1] |
| E4 Ocultação de informação | "The basic modular unit, called the class, describes one implementation of an abstract data type" [1] "An Eiffel system is made entirely of classes, serving as the only module mechanism." [10] "A class describes a data structure, accessible to clients through an official interface comprising some of the class features." [1] "Each class author decides, for each feature, whether it is available to all client classes, to specific clients only, or just for internal purposes." [10] "Otherwise the feature is available only to NONE. It is then said to be secret." [1] |
| E5 Notação | "focusing on readability, not overwhelming the reader with symbols, and using simple keywords, each based on a single English word" [1] "These techniques make it possible to use well-established conventions of mathematical notation and traditional programming languages in full application of object-oriented principles." [1] "At most one feature per class may have a bracket alias." [1] Arranjos: "A synonym is infix "@" , so that you may also write more tersely, for the same result, my_array @ 25 ." [11] Operadores sobre arranjos inteiros além da iteração item a item: não declarado pelas fontes oficiais. |
| E6 Concorrência | O padrão não descreve concorrência. O modelo em eiffel.org é o SCOOP: "Eiffel offers a higher-level mechanism: SCOOP (Simple Concurrent Object-Oriented Programming), which greatly simplifies the writing of concurrent applications and avoids many of the typical pitfalls of concurrency such as "data races"." [15] "One of the key ideas in SCOOP is to prohibit simultaneous access to shared memory." [16] "In SCOOP you are guaranteed that a data race, meaning a read and write access to the same memory with nondeterministic ordering, can never happen." [16] Threads são o nível mais baixo: "Thread libraries are at a lower level of abstraction than modern programming languages, requiring you to manage the interaction of threads manually through such techniques as mutual exclusion semaphores." [15] Compilador usado aqui: o SCOOP é habilitado por uma configuração [6], com uma lacuna declarada: "SCOOP using preconditions as wait conditions is not supported yet" [7] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário: sim: "A feature is an operator feature if its Extended_feature_name fn includes an Operator alias" [1] Genéricos: sim: "To make a class generic is to give it formal generic parameters representing arbitrary types" [1] Tipos de valor: sim: "A type T is expanded if and only if it is not a Formal_generic_name and the base class of its deanchored form is an expanded class." [1] Palavras do usuário como primitivas: "Every type is based on a class, including basic types such as integer, boolean, real, character, string, array." [10] |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macros ou de extensão da sintaxe é declarado. A palavra "macro" aparece apenas para tipos: "It reflects the role of anchoring as what programmers might call a macro mechanism, a notational convenience to define types in terms of others." [1] |
| E8 Preço e válvulas de escape | Verificar contratos é uma escolha: "The implementation provides several levels of assertion monitoring: preconditions only, postconditions etc." [1] "no : assertions have no run-time effect." [20] Válvula de escape: "Eiffel is a "pure" O-O language, not a hybrid between object principles and earlier approaches such as C, and at the same time an open framework for combining software written in various languages." [1] A velocidade é declarada como objetivo: "The language enables implementors to produce high efficiency compilers, so that systems developed with Eiffel may run under speed and space conditions similar to those of programs written in lower-level languages traditionally focused on efficient implementation." [1] Para o compilador usado aqui: "--finalize Compile with optimizations turned on." [6] "Note that no effort has been made yet to optimize the generated C code." [8] "User-defined expanded classes creation procedure `default_create` is not called" [7] |

**Escala de evidência:** todas as células vêm da ECMA-367, da documentação da
Eiffel Software em eiffel.org e das páginas do projeto Gobo listadas acima,
lidas em 2026-12-02. Nove das 25 células de conceito são "não declarado pelas
fontes oficiais". A concorrência (SCOOP) é documentada pela Eiffel Software, não
pelo padrão.

**Percepções**

1. "No union types (or record type with variants), which force the explicit enumeration of all variants; in contrast, inheritance is an open mechanism which permits the addition of variants at any time without changing existing code." [10]
   Nossa leitura: onde outras linguagens usam um tipo variante etiquetado, o Eiffel usa uma classe e seus descendentes.
2. "SCOOP is classified as a message passing concurrency model, because there is no shared memory." [16]
   Nossa leitura: a concorrência do Eiffel é um modelo separado, com regiões, descrito fora do padrão.
3. "no : assertions have no run-time effect." [20]
   Nossa leitura: os contratos fazem parte do texto do programa, mas se são verificados quando ele executa é uma configuração de build.

**Use quando / evite quando:** use para sistemas de missão crítica:
"Eiffel is particularly suited for mission-critical developments in which
programmer productivity and product quality are essential." [1] O padrão e as
páginas do compilador não declaram nenhum não-objetivo; o limite mais próximo do
compilador usado aqui é: "SCOOP using preconditions as wait conditions is not supported
yet" [7].

## Fontes
1. ECMA-367, *Eiffel: Analysis, Design and Programming Language*, 2nd edition, June 2006. ECMA International. <https://www.ecma-international.org/wp-content/uploads/ECMA-367_2nd_edition_june_2006.pdf> (acessado em 2026-11-10)
2. Gobo Eiffel. <https://www.gobosoft.com/> (acessado em 2026-11-10)
3. Homebrew formula `gobo` (version 26.03, license MIT). <https://formulae.brew.sh/formula/gobo> (acessado em 2026-11-10)
4. Gobo Eiffel 26.10, GitHub release, published 2026-10-19. Gobo Eiffel project. <https://github.com/gobo-eiffel/gobo/releases/tag/gobo-26.10> (acessado em 2026-11-20)
5. Gobo Eiffel Compiler (gec) documentation. Gobo Eiffel project. <https://www.gobosoft.com/eiffel/gobo/tool/gec/doc/index.html> (acessado em 2026-12-02)
6. Using gec. Gobo Eiffel Compiler documentation. <https://www.gobosoft.com/eiffel/gobo/tool/gec/doc/usage.html> (acessado em 2026-12-02)
7. Limitations of gec. Gobo Eiffel Compiler documentation. <https://www.gobosoft.com/eiffel/gobo/tool/gec/doc/limitations.html> (acessado em 2026-12-02)
8. Future Work. Gobo Eiffel Compiler documentation. <https://www.gobosoft.com/eiffel/gobo/tool/gec/doc/future.html> (acessado em 2026-12-02)
9. Gobo Eiffel project (repository page). GitHub. <https://github.com/gobo-eiffel/gobo> (acessado em 2026-12-02)
10. ET: General Properties. Eiffel Tutorial, eiffel.org. <https://www.eiffel.org/doc/eiffel/ET-_General_Properties> (acessado em 2026-12-02)
11. ET: Genericity and Arrays. Eiffel Tutorial, eiffel.org. <https://www.eiffel.org/doc/eiffel/ET-_Genericity_and_Arrays> (acessado em 2026-12-02)
12. ET: Agents. Eiffel Tutorial, eiffel.org. <https://www.eiffel.org/doc/eiffel/ET-_Agents> (acessado em 2026-12-02)
13. ET: Other Mechanisms. Eiffel Tutorial, eiffel.org. <https://www.eiffel.org/doc/eiffel/ET-_Other_Mechanisms> (acessado em 2026-12-02)
14. Eiffel as an expression language. eiffel.org. <https://www.eiffel.org/doc/eiffel/Eiffel_as_an_expression_language> (acessado em 2026-12-02)
15. Concurrency. eiffel.org, Solutions and Libraries. <https://www.eiffel.org/doc/solutions/Concurrency> (acessado em 2026-12-02)
16. Regions and Processors. SCOOP documentation, eiffel.org. <https://www.eiffel.org/doc/solutions/Regions_and_Processors> (acessado em 2026-12-02)
17. IRON: Eiffel package repository. eiffel.org. <https://www.eiffel.org/doc/solutions/IRON-_Eiffel_package_repository> (acessado em 2026-12-02)
18. EiffelBase class ARRAY, flat contract view. eiffel.org. <https://www.eiffel.org/files/doc/static/trunk/libraries/base/array_flatshort.html> (acessado em 2026-12-02)
19. Purpose. eiffel.org. <https://www.eiffel.org/purpose> (acessado em 2026-12-02)
20. ET: Design by Contract (tm), Assertions and Exceptions. Eiffel Tutorial, eiffel.org. <https://www.eiffel.org/doc/eiffel/ET-_Design_by_Contract_%28tm%29%2C_Assertions_and_Exceptions> (acessado em 2026-12-02)
