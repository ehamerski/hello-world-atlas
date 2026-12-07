---
source: languages/ruby/README.md
source_sha: f28189ceb8c92b3031d2a731032b7f1283279cab
---
# Ruby

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** orientado a objetos, com recursos imperativos e funcionais. O
site oficial descreve o Ruby como uma linguagem que "balanced functional
programming with imperative programming" [1] (tradução livre: "equilibrou a
programação funcional com a programação imperativa") e afirma que "In Ruby,
everything is an object" [1] (tradução livre: "No Ruby, tudo é um objeto").
Os programas Hello World deste repositório usam apenas o estilo imperativo: as
instruções são executadas de cima para baixo, e as versões web passam um bloco
(um trecho de código) a um método.

Veja também: [paradigmas](../../docs/paradigms.md#every-language-and-its-paradigm)
(como este paradigma se compara aos outros) e
[comparações](../../docs/comparisons.md) (esta linguagem lado a lado com as
demais).

## Implementações
| Categoria | Pasta | Toolchain | Status |
|---|---|---|---|
| cli | [cli/](cli/) | Ruby (`ruby`) | ✅ |
| desktop | [desktop/](desktop/) | Ruby/Tk (gem `tk`), Tcl/Tk | ✅ |
| web | [web/](web/) | Sinatra, Puma | ✅ |
| web-rails | [web-rails/](web-rails/) | Ruby on Rails, Puma | ✅ |

## Histórico
Yukihiro "Matz" Matsumoto criou o Ruby. O FAQ oficial resume o relato que ele
escreveu em 1999 [2]:

- "Ruby was born on February 24, 1993." (tradução livre: "O Ruby nasceu em 24
  de fevereiro de 1993.") Ele estava "talking with my colleague about the
  possibility of an object-oriented scripting language" (tradução livre:
  "conversando com meu colega sobre a possibilidade de uma linguagem de script
  orientada a objetos").
- Ele conhecia o Perl, mas "didn’t like it really, because it had the smell of
  a toy language" (tradução livre: "não gostava dele de verdade, porque tinha
  cheiro de linguagem de brinquedo"). Conhecia também o Python, mas "didn’t
  think it was a true object-oriented language—OO features appeared to be an
  add-on to the language" (tradução livre: "não achava que fosse uma
  verdadeira linguagem orientada a objetos; os recursos de orientação a
  objetos pareciam um acréscimo à linguagem").
- "I really wanted a genuine object-oriented, easy-to-use scripting language.
  I looked for, but couldn’t find one. So, I decided to make it." (tradução
  livre: "Eu queria muito uma linguagem de script genuinamente orientada a
  objetos e fácil de usar. Procurei, mas não encontrei. Então decidi criá-la.")
- "It took several months to make the interpreter run." (tradução livre:
  "Levou vários meses para fazer o interpretador funcionar.") Ele acrescentou
  "iterators, exception handling, garbage collection" (tradução livre:
  "iteradores, tratamento de exceções, coleta de lixo") e "reorganized the
  features of Perl into a class library" (tradução livre: "reorganizou os
  recursos do Perl em uma biblioteca de classes").
- "I posted Ruby 0.95 to the Japanese domestic newsgroups in Dec. 1995."
  (tradução livre: "Publiquei o Ruby 0.95 nos newsgroups domésticos japoneses
  em dez. de 1995.")

A linguagem recebeu o nome de uma pedra preciosa: "Influenced by Perl, Matz
wanted to use a jewel name for his new language, so he named Ruby after a
colleague’s birthstone" [3] (tradução livre: "Influenciado pelo Perl, Matz
quis usar o nome de uma joia para a sua nova linguagem e, por isso, deu ao Ruby
o nome da pedra de nascimento de um colega").
O site oficial lista as linguagens que Matz combinou: "Perl, Smalltalk,
Eiffel, Ada, and Lisp" [1] (tradução livre: "Perl, Smalltalk, Eiffel, Ada e
Lisp"). Ele atribui ao Smalltalk o mérito de dar "methods and instance
variables to all of its types" (tradução livre: "métodos e variáveis de
instância a todos os seus tipos") e cita Matz sobre os blocos: "in Ruby
closures, I wanted to respect the Lisp culture" [1] (tradução livre: "nas
closures do Ruby, eu quis respeitar a cultura do Lisp").

O Ruby cresceu com a web. A mesma página diz que "Much of the growth is
attributed to the popularity of software written in Ruby, particularly the
Ruby on Rails web framework" [1] (tradução livre: "Grande parte do crescimento
é atribuída à popularidade de software escrito em Ruby, em particular o
framework web Ruby on Rails"). O Rails é um projeto separado, um framework
escrito em Ruby; veja [web-rails](web-rails/README.md#language-and-framework)
para a diferença entre uma linguagem e um framework.

## Marcos
| Data | Marco | Fonte |
|---|---|---|
| 1993-02-24 | O Ruby é concebido (data do próprio Matz, corrigida em uma mensagem posterior) | [2] |
| 1995-12 | O Ruby 0.95 é publicado nos newsgroups japoneses, a primeira versão pública | [2] |
| 2003-08-04 | Ruby 1.8.0 | [4] |
| 2005-12-13 | Ruby on Rails 1.0, anunciado "15 months after the first public release" (tradução livre: "15 meses após a primeira versão pública") | [5] |
| 2006 | "Ruby achieved mass acceptance" (tradução livre: "o Ruby alcançou aceitação em massa"); o TIOBE nomeia o Ruby a linguagem de programação do ano | [1][6] |
| 2007-12-25 | Ruby 1.9.0 | [4] |
| 2013-02-24 | Ruby 2.0.0, "the first stable release of the Ruby 2.0 series" (tradução livre: "a primeira versão estável da série Ruby 2.0") | [7] |
| 2020-12-25 | Ruby 3.0.0, com os objetivos "performance, concurrency, and Typing" (tradução livre: "desempenho, concorrência e tipagem") | [8] |
| 2025-10 | Rails 8.1, a série usada neste repositório | [9] |
| 2025-12-25 | Ruby 4.0.0, que "introduces “Ruby Box” and “ZJIT”" (tradução livre: "introduz o “Ruby Box” e o “ZJIT”") | [10] |
| 2026-09-15 | Ruby 4.0.7, a versão usada neste repositório | [4] |

A página de manutenção lista a data de lançamento de 25 de dezembro para cada
versão secundária, de 2.1 (2013-12-25) a 4.0 (2025-12-25) [11].

## Uso no mercado hoje
Cada número abaixo tem a sua data e a sua fonte. Eles mudam todo ano.

- **Índice TIOBE, outubro de 2026:** o Ruby ocupa a 28ª posição, com uma
  avaliação de 0,53% [12]. O site oficial do Ruby diz, sem indicar o ano, que
  o Ruby "is ranked among the top 10 on most of the indices" [1] (tradução
  livre: "está classificado entre os 10 primeiros na maioria dos índices"); o
  valor de 2026 acima é menor.
- **Stack Overflow Developer Survey 2026:** 5,8% dos respondentes da pergunta
  sobre linguagens de programação usaram o Ruby (823 de 14.099) [13]. Na
  pergunta sobre frameworks web, 5,7% usaram o Ruby on Rails (583 de 10.281)
  [13].
- **"Programming Language of the Year" do TIOBE:** o Ruby o ganhou em 2006
  [6]. O prêmio vai para "the programming language that has the highest rise
  in ratings in a year" [6] (tradução livre: "a linguagem de programação que
  tem o maior aumento de avaliação em um ano").
- **Site do Rails, 2026-11-04:** "There have been many hundreds of thousands of
  apps created with Rails since its inception" e "Over six thousand people
  have contributed code to Rails" [14] (tradução livre: "Centenas de milhares
  de aplicações foram criadas com o Rails desde o seu início" e "Mais de seis
  mil pessoas contribuíram com código para o Rails"). Esta é a declaração do
  próprio projeto Rails, e não uma contagem independente.

## Importância antes e agora
- **Antes (1993–2006):** Matz queria uma linguagem de script orientada a
  objetos e não encontrou nenhuma de que gostasse [2]. Matz publicou a
  primeira versão em newsgroups japoneses, e "highly active mailing lists have
  been established and web pages formed" desde então [2] (tradução livre:
  "foram criadas listas de discussão muito ativas e páginas web"). O site
  oficial data a "aceitação em massa" da linguagem em 2006 [1].
- **Rails:** o Rails 1.0 foi lançado em 2005 [5]. O site do Rails descreve o
  Rails como um "full-stack framework" [14] (tradução livre: "framework
  full-stack"), e o site oficial do Ruby atribui a ele grande parte do
  crescimento do Ruby [1].
- **Agora:** o Ruby está no meio dos rankings de 2026: 28º no TIOBE, 5,8% dos
  respondentes do Stack Overflow [12][13]. Ele mantém um ritmo anual de
  lançamentos [11] e uma versão principal, a 4.0, de dezembro de 2025 [10]. O
  Rails também está atual: a versão 8.1.4.1 foi lançada em 2026-11-04 [14].

## Comparando as categorias
| | [cli](cli/) | [desktop](desktop/) | [web](web/) | [web-rails](web-rails/) |
|---|---|---|---|---|
| Linhas de Ruby (sem comentários) | 1 | 16 (7 são a autoverificação) | 6 | 18 |
| O que usa | `puts`, nativo | gem `tk` (Ruby/Tk) e Tcl/Tk | Sinatra e Puma | Rails (railties, actionpack), Rackup e Puma |
| Instalação extra | nenhuma | Tcl/Tk (`tcl-tk` do Homebrew), um compilador C e a gem em `vendor/bundle` | gems em `vendor/bundle` (`Gemfile`) | gems em `vendor/bundle` (`Gemfile`) |
| Etapa de build | nenhuma | nenhuma para o programa; a gem é compilada pelo `bundle install` | nenhuma | nenhuma |
| Como é executado | de cima para baixo, e então termina | laço de eventos `Tk.mainloop` até a janela fechar | `ruby app.rb`: o Sinatra inicia o Puma, que atende até Ctrl+C | `rackup config.ru`: o Puma chama a aplicação Rails até Ctrl+C |
| Saída | texto na saída padrão | uma janela nativa | uma página HTML via HTTP em `localhost:8080` | a mesma, a partir de um controller do Rails |

A versão cli é uma lista direta de instruções, sem biblioteca e sem etapa de
build. As versões desktop e web entregam o controle a um laço que aguarda
eventos (um clique ou uma requisição HTTP) e chama o seu código quando um
chega. As três que usam uma biblioteca a listam em um `Gemfile`, e o Bundler
instala na pasta do projeto exatamente as versões do `Gemfile.lock`.

As duas versões web mostram a diferença entre um framework pequeno e um grande
na mesma linguagem. O Sinatra precisa de um arquivo e de um bloco por rota. O
Rails separa a rota (`root to: "hello#index"`) do tratador (um método de uma
classe controller) e os conecta por uma convenção de nomes, o que compensa
quando uma aplicação tem muitas rotas, models e views. O
[README do web-rails](web-rails/README.md#language-and-framework) traz a
comparação completa.

As quatro categorias planejadas para o Ruby estão implementadas, de modo que
esta página não tem uma seção "por que não há <categoria>".

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o Ruby vêm da documentação do Ruby 4.0
(páginas de sintaxe e páginas das classes do núcleo) [17] [18] [19] [20] [21]
[22] [23] [24] [25] [26] [27] [28] [29] [30] [31] [32] [33] [34] [35]
[36] [40] [41] [42] e do site do projeto [1] [15] [16] [37]
[38] [39]. As páginas da biblioteca padrão não foram lidas por inteiro; portanto,
"não declarado" significa "não encontrado nas páginas lidas". A
[página de comparação](../../docs/expressiveness.md) coloca esta linguagem ao
lado das outras.

**Bom para:** desenvolvimento web e scripts, nas palavras do projeto: "Ruby is an interpreted object-oriented programming language often used for web development. It also offers many scripting features to process plain text and serialized files, or manage system tasks." [17] Guia: [Engenharia de software, do simples ao complexo](../../docs/which-language.md#software-engineering-from-simple-to-complex), [Back end web](../../docs/which-language.md#web-back-end).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Criado por Yukihiro Matsumoto, que "blended parts of his favorite languages (Perl, Smalltalk, Eiffel, Ada, and Lisp)" [1]. "Since its public release in 1995, Ruby has drawn devoted coders worldwide." [1] Versão atual: "The current stable version is 4.0.10." [15] Licença: "You can redistribute it and/or modify it under either the terms of the 2-clause BSDL (see the file BSDL), or the conditions below:" [16] Padrão: não declarado pelas fontes oficiais; foram pesquisados no site, na página de licença, no README e no FAQ um padrão publicado. Veja História [2]. |
| 2 | Nível de abstração | "In Ruby, everything is an object. Every bit of information and code can be given their own properties and actions." [1] A atribuição cria variáveis: "Assignment creates a local variable if the variable was not previously referenced." [18] As construções de controle são expressões: "All the expressions described here return a value." [19] Trabalho sobre coleções inteiras: "+: Returns an array containing all elements of self followed by all elements of a given array." [32] O módulo Enumerable "provides methods that are useful to a collection class" [42]. A documentação não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "a new language that balanced functional programming with imperative programming" [1]. "Ruby is an interpreted object-oriented programming language often used for web development." [17] As páginas lidas não dizem se o Ruby é tipado estática ou dinamicamente, não usam a palavra "strong" e não descrevem inferência de tipos. Os argumentos são convertidos no momento da chamada: "Implicitly convertible to that class, in which case the called method converts the object" [34]. |
| 5 | Onde é usada e por quê | "Much of the growth is attributed to the popularity of software written in Ruby, particularly the Ruby on Rails web framework." [1] Números de adoção: veja Uso de mercado hoje. |
| 7 | Ecossistema | "Gem: A package management framework for Ruby" [37]; os guias do RubyGems cobrem a instalação e a publicação de gems [38]. "The Ruby Standard Library is a large collection of classes and modules you can require in your code to gain additional features." [37] Comunidade: "This website is proudly maintained by members of the Ruby community." [39] Uma página de governança não foi encontrada nas páginas lidas. |
| 8 | Valor didático | Nossa leitura: o estudante vê que o Ruby não tem tipos primitivos separados dos objetos, que os operadores são métodos [1], e que até uma construção de controle retorna um valor [19], o que um Hello World de uma linha não mostra. |
| 9 | Hello World | implementações [cli](cli/), [desktop](desktop/), [web](web/) e [web-rails](web-rails/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais como contagem de arquivos editados. Pesquisadas as páginas sobre módulos e classes [21], refinamentos [23], Data [25] e correspondência de padrões [41]. Fato relacionado: "Due to Ruby's open classes you can redefine or add functionality to existing classes." [23] |
| E2 Extensão | Não declarado pelas fontes oficiais se um caso esquecido é encontrado antes da execução. Pesquisadas as mesmas páginas. A correspondência de padrões é descrita como "checking the structure and binding the matched parts to local variables" [41]. |
| E3 Modelagem de domínio | Não declarado pelas fontes oficiais que estados ilegais sejam rejeitados antes da execução. Registros: "Class Struct provides a convenient way to create a simple class that can store and fetch values." [24] Valores imutáveis: "it is meant to be a storage for immutable atomic values" [25]. Variantes marcadas (tipos soma) foram procuradas e não encontradas. |
| E4 Ocultação de informação | A unidade é o módulo ou a classe: "A Module is a collection of methods and constants." [40] Visibilidade: "Ruby has three types of visibility. The default is public." [21] "The second visibility is protected." [21] |
| E5 Notação | O trabalho sobre coleções inteiras usa os métodos de Array e Enumerable [32] [42], e as cadeias podem ser preguiçosas: "Enumerator::Lazy is a special type of Enumerator, that allows constructing chains of operations without evaluating them immediately, and evaluating values on as-needed basis." [28] "Ruby's operators are syntactic sugar for methods." [1] Os operadores são nomes de métodos: "Each of these operators accepts only one argument." [20] Closures: "Proc objects are closures, meaning they remember and can use the entire context in which they were created." [26] Aritmética elemento a elemento sobre arrays: não declarado pelas fontes oficiais. |
| E6 Concorrência | Três unidades: "Threads are the Ruby implementation for a concurrent programming model." [29] "Ractors do not share all objects with each other." [30] "Fibers are primitives for implementing light weight cooperative concurrency in Ruby." [31] As threads compartilham objetos, então o estado é protegido: "Thread::Mutex implements a simple semaphore that can be used to coordinate access to shared data from multiple concurrent threads." [36] Os objetos `Ractor` o proíbem: "across ractors, thread-safety concerns such as data-races and race-conditions are not possible." [30] As filas passam valores entre threads: "It is especially useful in threaded programming when information must be exchanged safely between multiple threads." [35] |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre tipos do usuário: sim, "You can redefine them as well." [1] Genéricos: não declarado pelas fontes oficiais. Tipos de valor: não declarado como cópia por valor; Data é um armazenamento imutável [25]. As palavras do usuário parecem nativas: "you could add such a method to Ruby's builtin Numeric class." [1] Uma nova classe numérica implementa "coerce" [33]. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macros ou de extensão da sintaxe é declarado nas páginas lidas. Relacionado, mas não é extensão da sintaxe: "Due to Ruby's open classes you can redefine or add functionality to existing classes." [23] |
| E8 Preço e válvulas de escape | "Unfortunately the scope of such changes is global." [23] "Creating an alternate meaning for the operator may lead to confusion as the user expects plus to add things, minus to subtract things, etc." [20] "On CRuby (the default implementation), the Global Virtual Machine Lock (GVL) is held per ractor, so ractors can run in parallel." [30] Válvulas de escape: "Writing C extensions in Ruby is easier than in Perl or Python, with a very elegant API for calling Ruby from C." [1] Afirmações de desempenho: não declarado pelas fontes oficiais nas páginas lidas. |

**Escala de evidência:** todas as células vêm das páginas da documentação do
Ruby 4.0 e das páginas do site do projeto listadas acima, lidas em 2026-12-01.
A referência completa da biblioteca padrão não foi lida. Onze das 25 células de
conceito são "não declarado pelas fontes oficiais".

**Percepções**

1. "Ruby's operators are syntactic sugar for methods. You can redefine them
   as well." [1] O projeto também avisa que "Creating an alternate meaning
   for the operator may lead to confusion" [20]. Nossa leitura: a linguagem
   dá o poder e deixa a contenção a cargo do programador.
2. "All the expressions described here return a value." [19] Nossa leitura: um
   `if` ou um laço pode ficar à direita de uma atribuição, o que um Hello World
   não mostra.
3. O Ruby tem três unidades de concorrência. "Unlike in threads, ractors can't access
   all the objects available in other ractors." [30] Nossa leitura: apenas os
   objetos `Ractor` proíbem estado compartilhado; threads e fibras compartilham
   objetos.
4. As continuações não fazem parte do núcleo da linguagem: "Continuation objects are
   generated by Kernel#callcc, after having +require+d continuation." [27]
   Nossa leitura: um recurso que precisa de um `require` é uma biblioteca, não
   uma regra de sintaxe.

**Use quando / evite quando:** use para desenvolvimento web e trabalho de
scripts: "It also offers many scripting features to process plain text and
serialized files, or manage system tasks." [17] O projeto não declara nenhuma
frase de "evite quando". O limite com fonte mais próximo é que os objetos
`Ractor`, a unidade para trabalho paralelo, não compartilham a maioria dos
objetos: "Unlike in threads, ractors can't
access all the objects available in other ractors." [30]

## Fontes
1. About Ruby. Ruby community. <https://www.ruby-lang.org/en/about/> (acessado em 2026-11-04)
2. Ruby FAQ: What is the history of Ruby? (a summary of a posting by Matz, ruby-talk:00382, 1999-06-04). Ruby community. <https://www.ruby-lang.org/en/documentation/faq/1/> (acessado em 2026-11-04)
3. Ruby FAQ: Why the name “Ruby”? Ruby community. <https://www.ruby-lang.org/en/documentation/faq/1/> (acessado em 2026-11-04)
4. Ruby Releases. Ruby community. <https://www.ruby-lang.org/en/downloads/releases/> (acessado em 2026-11-04)
<!-- vale off -->
5. Rails 1.0: Party like it's one oh oh! David Heinemeier Hansson, rubyonrails.org, 2005-12-13. <https://rubyonrails.org/2005/12/13/rails-1-0-party-like-its-one-oh-oh> (acessado em 2026-11-04)
<!-- vale on -->
6. TIOBE Index for October 2026, "Programming Language Hall of Fame". TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-04)
7. Ruby 2.0.0-p0 is released. Ruby community, 2013-02-24. <https://www.ruby-lang.org/en/news/2013/02/24/ruby-2-0-0-p0-is-released/> (acessado em 2026-11-04)
8. Ruby 3.0.0 Released. Ruby community, 2020-12-25. <https://www.ruby-lang.org/en/news/2020/12/25/ruby-3-0-0-released/> (acessado em 2026-11-04)
9. Rails 8.1: Job continuations, structured events, local CI. Rails team, rubyonrails.org, 2025-10-22. <https://rubyonrails.org/2025/10/22/rails-8-1> (acessado em 2026-11-04)
10. Ruby 4.0.0 Released. Ruby community, 2025-12-25. <https://www.ruby-lang.org/en/news/2025/12/25/ruby-4-0-0-released/> (acessado em 2026-11-04)
11. Ruby Maintenance Branches. Ruby community. <https://www.ruby-lang.org/en/downloads/branches/> (acessado em 2026-11-04)
12. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-11-04)
13. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (acessado em 2026-11-04)
14. Ruby on Rails. Rails team. <https://rubyonrails.org/> (acessado em 2026-11-04)
15. Download Ruby. Ruby community. <https://www.ruby-lang.org/en/downloads/> (acessado em 2026-12-01)
16. Ruby's License. Ruby community. <https://www.ruby-lang.org/en/about/license.txt> (acessado em 2026-12-01)
17. README, Ruby 4.0 documentation. Ruby community. <https://docs.ruby-lang.org/en/4.0/README_md.html> (acessado em 2026-12-01)
18. Ruby syntax: Assignment (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/assignment_rdoc.html> (acessado em 2026-12-01)
19. Ruby syntax: Control Expressions (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/control_expressions_rdoc.html> (acessado em 2026-12-01)
20. Ruby syntax: Methods (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/methods_rdoc.html> (acessado em 2026-12-01)
21. Ruby syntax: Modules and Classes (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/modules_and_classes_rdoc.html> (acessado em 2026-12-01)
22. Ruby syntax: Exception Handling (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/exceptions_rdoc.html> (acessado em 2026-12-01)
23. Ruby syntax: Refinements (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/refinements_rdoc.html> (acessado em 2026-12-01)
24. class Struct (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Struct.html> (acessado em 2026-12-01)
25. class Data (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Data.html> (acessado em 2026-12-01)
26. class Proc (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Proc.html> (acessado em 2026-12-01)
27. class Continuation (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Continuation.html> (acessado em 2026-12-01)
28. class Enumerator::Lazy (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Enumerator/Lazy.html> (acessado em 2026-12-01)
29. class Thread (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Thread.html> (acessado em 2026-12-01)
30. class `Ractor` (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Ractor.html> (acessado em 2026-12-01)
31. class Fiber (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Fiber.html> (acessado em 2026-12-01)
32. class Array (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Array.html> (acessado em 2026-12-01)
33. class Numeric (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Numeric.html> (acessado em 2026-12-01)
34. Implicit Conversions (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/language/implicit_conversion_rdoc.html> (acessado em 2026-12-01)
35. class Thread::Queue (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Thread/Queue.html> (acessado em 2026-12-01)
36. class Thread::Mutex (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Thread/Mutex.html> (acessado em 2026-12-01)
37. Ruby Standard Library (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/standard_library_md.html> (acessado em 2026-12-01)
38. RubyGems Guides. RubyGems team. <https://guides.rubygems.org/> (acessado em 2026-12-01)
39. Ruby community. Ruby community. <https://www.ruby-lang.org/en/community/> (acessado em 2026-12-01)
40. class Module (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Module.html> (acessado em 2026-12-01)
41. Ruby syntax: Pattern matching (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/syntax/pattern_matching_rdoc.html> (acessado em 2026-12-01)
42. module Enumerable (Ruby 4.0 documentation). Ruby community. <https://docs.ruby-lang.org/en/4.0/Enumerable.html> (acessado em 2026-12-01)
