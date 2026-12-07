---
source: languages/python/README.md
source_sha: a24a5eac6dd6c70db5f3719b6aab430048dbedcf
---
# Python

> Parte de [Hello World em várias linguagens](../../README.md)

**Paradigma:** multiparadigma. O FAQ oficial chama o Python de "an interpreted,
interactive, object-oriented programming language" (tradução livre: "uma
linguagem de programação interpretada, interativa e orientada a objetos"),
que "supports multiple programming paradigms beyond object-oriented
programming, such as procedural and functional programming" [1] (tradução
livre: "oferece suporte a múltiplos paradigmas de programação além da
orientação a objetos, como a programação procedural e a funcional"). Os
programas Hello World deste repositório usam apenas o estilo procedural
(imperativo): as instruções são executadas de cima para baixo.

Ver também: [paradigmas](../../docs/paradigms.md#every-language-and-its-paradigm)
(como este paradigma se compara aos demais) e [comparações](../../docs/comparisons.md)
(esta linguagem lado a lado com as outras linguagens).

## Implementações
| Categoria | Pasta | Toolchain | Situação |
|---|---|---|---|
| cli | [cli/](cli/) | CPython | ✅ |
| desktop | [desktop/](desktop/) | tkinter (biblioteca padrão) | ✅ |
| web | [web/](web/) | Flask | ✅ |

## Histórico
Guido van Rossum iniciou o Python no CWI, nos Países Baixos. O FAQ oficial
apresenta o relato dele [1]:

- Ele "had extensive experience with implementing an interpreted language in
  the ABC group at CWI" (tradução livre: "tinha ampla experiência na
  implementação de uma linguagem interpretada no grupo ABC do CWI"). O ABC é
  "the origin of many Python features, including the use of indentation for
  statement grouping" (tradução livre: "a origem de muitos recursos do
  Python, incluindo o uso de indentação para agrupar instruções").
- Ele trabalhava no grupo do sistema operacional distribuído Amoeba, que
  "needed a better way to do system administration than by writing either C
  programs or Bourne shell scripts" (tradução livre: "precisava de uma
  forma melhor de fazer administração de sistemas do que escrever programas
  em C ou scripts Bourne shell").
- "During the 1989 Christmas holidays, I had a lot of time on my hand, so I
  decided to give it a try." (tradução livre: "Durante as férias de Natal
  de 1989, eu tinha muito tempo livre e decidi tentar.") Em fevereiro de
  1991, ele o publicou na USENET.
- A sintaxe de exceções veio do Modula-3 [1].

O nome vem da série de comédia da BBC "Monty Python's Flying Circus", cujos
roteiros van Rossum lia na época [1]. A história oficial do Python diz que
ele "was created in the early 1990s by Guido van Rossum at Stichting
Mathematisch Centrum (CWI ...) in the Netherlands as a successor of a
language called ABC" [2] (tradução livre: "foi criado no início da década
de 1990 por Guido van Rossum na Stichting Mathematisch Centrum (CWI ...),
nos Países Baixos, como sucessor de uma linguagem chamada ABC"). A Python
Software Foundation (PSF), uma organização sem fins lucrativos criada em
2001 [2], "holds the copyright on Python versions 2.1 and newer" [1]
(tradução livre: "detém os direitos autorais das versões 2.1 e posteriores
do Python").

## Marcos
| Data | Marco | Fonte |
|---|---|---|
| dezembro de 1989 | Início da implementação | [3] |
| 1991-02-20 | Python 0.9.0 publicado no grupo USENET `alt.sources` | [3] |
| 1994-01-26 | Python 1.0.0 | [3] |
| 1995 | O desenvolvimento passa para o CNRI, em Reston, Virgínia (EUA) | [2] |
| maio de 2000 | A equipe principal passa para a BeOpen.com (BeOpen PythonLabs) | [2] |
| 2000-10-16 | Python 2.0 | [4] |
| 2001 | Criação da Python Software Foundation | [2] |
| 2008-12-03 | Python 3.0, "incompatible with the 2.x line of releases" (tradução livre: "incompatível com a linha de versões 2.x") | [5] |
| 2010-07-03 | Python 2.7 final | [6] |
| 2020-01-01 | Fim da vida do Python 2: "no longer supported" (tradução livre: "não mais suportado") | [7] |
| 2025-10-07 | Python 3.14 (a versão usada neste repositório) | [8] |
| 2026-10-09 | Python 3.15, a versão mais recente em 2026-10-30 | [8] |

## Uso no mercado hoje
Cada número abaixo tem data e fonte. Eles mudam a cada ano.

- **Índice TIOBE, outubro de 2026:** o Python é o nº 1, com taxa de 19,23% [9].
  O TIOBE observa que os dados históricos de longo prazo estão
  temporariamente indisponíveis após uma mudança para incluir termos de
  busca em chinês [9].
- **Stack Overflow Developer Survey 2026:** 58,0% de todos os respondentes
  da pergunta sobre linguagens de programação usaram Python (8.184 de
  14.099) [10].
- **IEEE Spectrum Top Programming Languages 2025** (publicado em 2025-09-23):
  o Python ocupa "the top spot" [11] (tradução livre: "o primeiro lugar") no
  ranking "Spectrum" padrão.
- **GitHub Octoverse:** em 2024, "Python overtook JavaScript as the most
  popular language on GitHub" [12] (tradução livre: "o Python ultrapassou o
  JavaScript como a linguagem mais popular do GitHub"). O relatório de 2026
  classifica as linguagens por contribuidores: "TypeScript first, Python
  second, and JavaScript third" [13] (tradução livre: "TypeScript em
  primeiro, Python em segundo e JavaScript em terceiro"). Os dois relatórios
  medem coisas diferentes, portanto os rankings não são diretamente
  comparáveis.

## Importância antes e agora
- **Antes (década de 1990):** o FAQ descreve o Python como uma forma de obter
  "a scripting language with a syntax like ABC but with access to the Amoeba
  system calls" (tradução livre: "uma linguagem de script com sintaxe como a
  do ABC, mas com acesso às chamadas de sistema do Amoeba"), situada entre
  os programas em C e os scripts de shell [1]. A linguagem foi projetada para
  ser extensível, porque a "lack of extensibility was one of its biggest
  problems" do ABC [1] (tradução livre: "falta de extensibilidade era um dos
  maiores problemas").
- **Python 3 (2008):** uma nova versão "incompatible with the 2.x line of
  releases" [5] (tradução livre: "incompatível com a linha de versões 2.x").
  O Python 2 foi suportado até 2020-01-01 [7]; portanto, as duas linhas
  foram mantidas em paralelo por 11 anos.
- **Agora:** os números da pesquisa e do índice acima colocam o Python no
  topo ou perto do topo de todos os rankings de 2025–2026 citados nesta
  página [9][10][11][13]. O GitHub associa a ascensão de 2024 a "the surge
  in data science and machine learning" [12] (tradução livre: "o aumento da
  ciência de dados e do aprendizado de máquina").
- **No ensino:** o FAQ oficial argumenta que "students may be better served
  by learning Python as their first language" (tradução livre: "os
  estudantes podem ser mais bem atendidos ao aprender Python como primeira
  linguagem"), por causa de sua "very simple and consistent syntax and a
  large standard library" [1] (tradução livre: "sintaxe muito simples e
  consistente e biblioteca padrão extensa"). Esta é a visão do próprio
  projeto Python, não um estudo independente.

## Comparação entre as categorias
| | [cli](cli/) | [desktop](desktop/) | [web](web/) |
|---|---|---|---|
| Linhas de código (sem comentários) | 1 | 12 | 5 |
| O que utiliza | `print()` embutido | `tkinter` + `ttk` da biblioteca padrão | Flask, do PyPI |
| Instalação adicional | nenhuma | Tcl/Tk (`python-tk@3.14` / `python3-tk`), incluído nos instaladores do python.org | Flask em um `.venv/` local (`requirements.txt`) |
| Como executa | de cima para baixo e depois termina | laço de eventos `mainloop()` até a janela fechar | laço de servidor `flask run` até Ctrl+C |
| Saída | texto na saída padrão | uma janela nativa | uma página HTML via HTTP em `localhost:8080` |
| Autoverificação `--verify` | igual a uma execução normal | imprime o texto do rótulo quando a janela fica visível e fecha após 2 s | inicia o servidor, obtém `/` com curl e o encerra |

A mesma ideia atravessa as três: a versão cli é uma lista direta de
instruções, enquanto as versões desktop e web entregam o controle a um laço
que aguarda eventos (um clique ou uma requisição HTTP) e chama o código
escrito quando um deles chega. Nenhuma delas precisa de etapa de
compilação, porque o Python é interpretado
(ver [cli/README.md](cli/README.md#why-there-is-no-build-step)).

As três categorias previstas para o Python estão implementadas; por isso,
esta página não tem uma seção "por que não há <categoria>".

## Expressividade e capacidades

Como ler esta seção: cada célula cita uma fonte ou diz "não declarado pelas
fontes oficiais". Os fatos sobre o Python vêm da documentação 3.15.2. A [página de comparação](../../docs/expressiveness.md) coloca
esta linguagem ao lado das outras.

**Bom para:** muitas classes diferentes de problemas, com uma biblioteca padrão que cobre processamento de strings, protocolos de internet, engenharia de software e interfaces com o sistema operacional. O FAQ do Python diz: "Python is a high-level general-purpose programming language that can be applied to many different classes of problems." [1] Guia: [Engenharia de software, do simples ao complexo](../../docs/which-language.md#software-engineering-from-simple-to-complex).

| # | Campo | Resposta |
|---|---|---|
| 1 | Identidade | Criado por Guido van Rossum no CWI no início da década de 1990; publicado pela primeira vez em fevereiro de 1991 (veja História) [1][2]. Versão atual: 3.15.2 [56]. Licença: "licensed under the Python Software Foundation License" [2]. Padrão: não declarado pelas fontes oficiais; a Referência é escrita "in English rather than formal specifications for everything except syntax and lexical analysis" [1]. |
| 2 | Nível de abstração | Nas palavras da Referência: "Objects are Python's abstraction for data. All data in a Python program is represented by objects or by relations between objects." [44] A atribuição religa nomes e modifica objetos mutáveis [47]. Expressões, instruções simples e instruções compostas são capítulos separados [46][47][48]. Trabalho sobre coleções inteiras: compreensões [46], `functools.reduce` e `itertools` [53]. A documentação não declara leis algébricas. |
| 3 | Paradigmas, execução, tipagem | "It supports multiple programming paradigms beyond object-oriented programming, such as procedural and functional programming." [1] "Python is an interpreted language, as opposed to a compiled one, though the distinction can be blurry because of the presence of the bytecode compiler." [49] "Python uses dynamic types." [50] As anotações não são impostas pelo runtime; ferramentas de terceiros podem verificá-las [52]. A documentação não usa a palavra "strong". |
| 5 | Onde é usada e por quê | "a high-level general-purpose programming language that can be applied to many different classes of problems" com "string processing", "internet protocols" e mais [1]. Veja também Uso de mercado hoje. |
| 6 | O que ela pode fazer | Veja "Use quando" abaixo. |
| 7 | Ecossistema | "Pip is the package installer for Python." [58] Governança: "based around a steering council" [57]. |
| 8 | Valor didático | O estudante vê que "All data in a Python program is represented by objects" [44]. |
| 9 | Hello World | implementações [cli](cli/), [desktop](desktop/) e [web](web/) (veja Implementações). |

| Pergunta | Resposta |
|---|---|
| E1 Localidade | Não declarado pelas fontes oficiais nas páginas lidas. |
| E2 Extensão | Verificado estaticamente: não. "Python uses dynamic types." [50] Ferramentas de terceiros podem verificar anotações [52]. |
| E3 Modelagem de domínio | O runtime não impõe anotações [52]. |
| E4 Ocultação de informação | A unidade é o módulo, um arquivo [51]. "Private instance variables that cannot be accessed except from inside an object don't exist in Python"; a convenção é um sublinhado inicial [51]. Existe name mangling para `__spam` [51]. |
| E5 Notação | Os nomes se ligam a objetos; os operadores sobre classes do usuário funcionam por métodos especiais: "This is Python's approach to operator overloading" [44]. A documentação não declara operadores de array elemento a elemento. |
| E6 Concorrência | Threads, processos e corrotinas `async`/`await` [54]. As threads compartilham objetos mutáveis. "the GIL limits the performance gains of threading when it comes to CPU-bound tasks" e as compilações free-threaded "can disable the GIL", mas não são o padrão [54]. |
| E7a Crescimento: vocabulário | Operadores definidos pelo usuário sobre tipos do usuário: sim [44]. Genéricos: sim na sintaxe (`def func[T](arg: T)`) [48], não impostos em tempo de execução [52]. Tipos de valor: não declarado pelas fontes oficiais. |
| E7b Crescimento: regras de significado | Nenhum mecanismo de macros ou de extensão da sintaxe é declarado nos capítulos da Referência lidos. |
| E8 Preço e válvulas de escape | "Interpreted languages typically have a shorter development/debug cycle than compiled ones, though their programs generally also run more slowly." [49] "It is impossible to know in advance which attribute will be referenced at runtime." [50] Válvulas de escape: `ctypes` ("allows calling functions in DLLs or shared libraries") [55] e módulos de extensão nativos [49]. |

**Escala de evidência:** as células de texto de referência vêm da documentação
3.15.2.

**Percepções**

1. O despacho baseado em tipos (`functools.singledispatch`, métodos especiais)
   permite que um novo caso e uma nova operação vivam em arquivos novos, mas o
   runtime "does not
   enforce function and variable type annotations" [52]. Nossa leitura: um
   caso esquecido só aparece quando o programa chega até ele.
2. As threads compartilham objetos mutáveis por padrão. O glossário diz que a
   GIL torna "critical built-in types such as dict" "implicitly safe against concurrent
   access" [49]; a página de threading diz que as compilações free-threaded
   podem desativar a GIL [54]. Essa segurança é uma propriedade de como o
   interpretador é construído, não da linguagem.
3. A Referência não menciona macros, continuações nem unificação. Essas
   células dizem "não declarado"; elas não dizem que o Python não pode fazê-lo.

**Use quando / evite quando:** use para "scripting and rapid application
development in many areas on most platforms" [51]. Evite quando o trabalho
limitado pela CPU precisar usar muitas threads em um único processo:
"the GIL limits the performance
gains of threading when it comes to CPU-bound tasks" [54]. O projeto
não declara nenhuma regra de "evite"; a segunda parte é o limite com fonte
mais próximo.

## Fontes
1. General Python FAQ. Python Software Foundation. <https://docs.python.org/3/faq/general.html> (acessado em 2026-10-30 e 2026-12-01)
2. History and License. Python Software Foundation. <https://docs.python.org/3/license.html> (acessado em 2026-10-30)
3. A Brief Timeline of Python. Guido van Rossum, The History of Python (blog), 2009. <https://python-history.blogspot.com/2009/01/brief-timeline-of-python.html> (acessado em 2026-10-30)
4. Python 2.0. Python Software Foundation. <https://www.python.org/download/releases/2.0/> (acessado em 2026-10-30)
5. Python 3.0 Release. Python Software Foundation. <https://www.python.org/download/releases/3.0/> (acessado em 2026-10-30)
6. PEP 373: Python 2.7 Release Schedule. Python Software Foundation. <https://peps.python.org/pep-0373/> (acessado em 2026-10-30)
7. Sunsetting Python 2. Python Software Foundation. <https://www.python.org/doc/sunset-python-2/> (acessado em 2026-10-30)
8. Status of Python versions. Python Developer's Guide. <https://devguide.python.org/versions/> (acessado em 2026-10-30)
9. TIOBE Index for October 2026. TIOBE Software. <https://www.tiobe.com/tiobe-index/> (acessado em 2026-10-30)
10. 2026 Stack Overflow Developer Survey: Technology (data). Stack Overflow. <https://survey.stackoverflow.co/2026/technology/data> (acessado em 2026-10-30)
11. Top Programming Languages 2025. IEEE Spectrum, 2025-09-23. <https://spectrum.ieee.org/top-programming-languages-2025> (acessado em 2026-10-30)
12. Octoverse 2024. GitHub. <https://github.blog/news-insights/octoverse/octoverse-2024/> (acessado em 2026-10-30)
13. Octoverse 2026. GitHub, 2026-10-28. <https://github.blog/news-insights/octoverse/octoverse-commits-pushes-reach-new-highs-in-2026-as-developers-build-with-agents/> (acessado em 2026-10-30)
14. The Python Language Reference, 3. Data model (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/datamodel.html> (acessado em 2026-11-30)
15. The Python Language Reference, 4. Execution model (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/executionmodel.html> (acessado em 2026-11-30)
16. The Python Language Reference, 6. Expressions (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/expressions.html> (acessado em 2026-11-30)
17. The Python Language Reference, 7. Simple statements (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/simple_stmts.html> (acessado em 2026-11-30)
18. The Python Language Reference, 8. Compound statements (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/compound_stmts.html> (acessado em 2026-11-30)
19. Python glossary (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/glossary.html> (acessado em 2026-11-30)
20. Design and History FAQ (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/faq/design.html> (acessado em 2026-11-30)
21. The Python Tutorial, 6. Modules and 9. Classes (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/tutorial/index.html> (acessado em 2026-11-30)
22. typing: Support for type hints (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/typing.html> (acessado em 2026-11-30)
23. functools and itertools (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/functools.html> (acessado em 2026-11-30)
24. threading and queue (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/threading.html> (acessado em 2026-11-30)
25. ctypes: A foreign function library for Python (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/ctypes.html> (acessado em 2026-11-30)
26. Download Python. Python Software Foundation. <https://www.python.org/downloads/> (acessado em 2026-11-30)
27. PEP 13: Python Language Governance. Python Software Foundation. <https://peps.python.org/pep-0013/> (acessado em 2026-11-30)
28. pip documentation. Python Packaging Authority. <https://pip.pypa.io/en/stable/> (acessado em 2026-11-30)
29. The Python Language Reference, 3. Data model (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/datamodel.html> (acessado em 2026-11-30)
30. The Python Language Reference, 4. Execution model (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/executionmodel.html> (acessado em 2026-11-30)
31. The Python Language Reference, 6. Expressions (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/expressions.html> (acessado em 2026-11-30)
32. The Python Language Reference, 7. Simple statements (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/simple_stmts.html> (acessado em 2026-11-30)
33. The Python Language Reference, 8. Compound statements (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/compound_stmts.html> (acessado em 2026-11-30)
34. Python glossary (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/glossary.html> (acessado em 2026-11-30)
35. Design and History FAQ (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/faq/design.html> (acessado em 2026-11-30)
36. The Python Tutorial, 6. Modules and 9. Classes (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/tutorial/index.html> (acessado em 2026-11-30)
37. typing: Support for type hints (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/typing.html> (acessado em 2026-11-30)
38. functools and itertools (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/functools.html> (acessado em 2026-11-30)
39. threading and queue (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/threading.html> (acessado em 2026-11-30)
40. ctypes: A foreign function library for Python (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/ctypes.html> (acessado em 2026-11-30)
41. Download Python. Python Software Foundation. <https://www.python.org/downloads/> (acessado em 2026-11-30)
42. PEP 13: Python Language Governance. Python Software Foundation. <https://peps.python.org/pep-0013/> (acessado em 2026-11-30)
43. pip documentation. Python Packaging Authority. <https://pip.pypa.io/en/stable/> (acessado em 2026-11-30)
44. The Python Language Reference, 3. Data model (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/datamodel.html> (acessado em 2026-11-30)
45. The Python Language Reference, 4. Execution model (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/executionmodel.html> (acessado em 2026-11-30)
46. The Python Language Reference, 6. Expressions (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/expressions.html> (acessado em 2026-11-30)
47. The Python Language Reference, 7. Simple statements (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/simple_stmts.html> (acessado em 2026-11-30)
48. The Python Language Reference, 8. Compound statements (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/reference/compound_stmts.html> (acessado em 2026-11-30)
49. Python glossary (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/glossary.html> (acessado em 2026-11-30)
50. Design and History FAQ (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/faq/design.html> (acessado em 2026-11-30)
51. The Python Tutorial, 6. Modules and 9. Classes (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/tutorial/index.html> (acessado em 2026-11-30)
52. typing: Support for type hints (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/typing.html> (acessado em 2026-11-30)
53. functools and itertools (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/functools.html> (acessado em 2026-11-30)
54. threading and queue (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/threading.html> (acessado em 2026-11-30)
55. ctypes: A foreign function library for Python (3.15.2 documentation). Python Software Foundation. <https://docs.python.org/3.15/library/ctypes.html> (acessado em 2026-11-30)
56. Download Python. Python Software Foundation. <https://www.python.org/downloads/> (acessado em 2026-11-30)
57. PEP 13: Python Language Governance. Python Software Foundation. <https://peps.python.org/pep-0013/> (acessado em 2026-11-30)
58. pip documentation. Python Packaging Authority. <https://pip.pypa.io/en/stable/> (acessado em 2026-11-30)
