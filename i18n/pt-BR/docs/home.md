---
source: docs/home.md
source_sha: e42fbf901c9db149426bcb5e388563175b3e45bb
---
# Hello World em várias linguagens de programação

## O que é este site
Este site mostra um programa pequeno, o Hello World, escrito em várias
linguagens de programação. Cada linguagem o escreve da forma mais simples e
direta: como programa de linha de comando, janela desktop, aplicação web
ou, em algumas linguagens, aplicativo mobile.

Cada linguagem também tem uma página com sua história, seus marcos e seu
uso atual. Todo fato dessas páginas cita uma fonte.

## Três pontos de partida
- **[Comece aqui](start-here.md)** para executar um exemplo. A página mostra
  como obter um terminal que executa os scripts e o que cada script faz.
- **[Linguagens](../languages/README.md)** para procurar uma linguagem.
  Busque-a pelo nome, ordene a lista por ano ou filtre-a por paradigma e
  plataforma.
- **[Comparar](comparisons.md)** para ver as diferenças. Leia os programas
  lado a lado, com suas etapas de compilação e seus tamanhos medidos.

## Como funciona
Cada exemplo é uma pasta com seu código e três scripts: `install.sh`
verifica as ferramentas, `build.sh` compila o programa quando a linguagem
exige e `run.sh` o executa. Durante a execução, cada script informa o que
faz e por quê, e pede confirmação antes de instalar qualquer coisa. `run.sh --verify` executa
o programa uma vez e termina sozinho, de modo que `scripts/verify-all.sh`
possa verificar todos os exemplos.

![Quatro scripts em sequência: install.sh verifica as ferramentas, build.sh compila o programa quando a linguagem exige, run.sh o executa, e run.sh --verify o executa uma vez e termina para que verify-all.sh confira a saída.](images/implementation-steps.svg)

Cada exemplo pode ser baixado como arquivo ZIP na página da sua linguagem.
As páginas deste site são construídas a partir dos mesmos arquivos; assim,
o código lido aqui é o código que é executado. `scripts/build-site.sh` lê os
arquivos `README.md` e `meta.yml`, escreve as páginas, constrói o site e
empacota os arquivos ZIP. Para mudar uma página, edite o código-fonte em
Markdown, não a página.

![Os arquivos README.md e meta.yml alimentam generate.mjs, que escreve as páginas que o construtor do site transforma no site, e package-downloads.sh, que empacota um arquivo ZIP para cada exemplo; os dois terminam no site.](images/site-build.svg)

## Licença
O código é distribuído sob a Licença MIT, e o texto e as imagens, sob a
Licença Creative Commons Atribuição 4.0 Internacional (CC BY 4.0). Alguns
arquivos de outros projetos mantêm suas próprias licenças. A página
[Sobre](about.md#licenses) traz os detalhes e explica como citar este
trabalho.
