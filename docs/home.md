# Hello World in many programming languages

## What this site is
This site shows one small program, Hello World, written in many
programming languages. Each language writes it in the simplest and most
direct way: as a command-line program, a desktop window, a web application
or, for a few languages, a mobile app.

Every language also has a page with its history, its milestones and its
use today. Every fact on those pages cites a source.

## Three ways in
- **[Start here](start-here.md)** if you want to run an example. It shows
  how to get a terminal that runs the scripts, and what each script does.
- **[Languages](../languages/README.md)** if you look for one language. Find
  it by name, sort the list by year, or filter it by paradigm and platform.
- **[Compare](comparisons.md)** if you want to see the differences. Read the
  programs side by side, with their build steps and measured sizes.

## How it works
Each example is a folder with its code and three scripts: `install.sh`
checks the tools, `build.sh` compiles the program when the language needs
it, and `run.sh` runs it. Each script says what it does and why while it
runs, and it asks before it installs anything. `run.sh --verify` runs the
program once and ends by itself, so `scripts/verify-all.sh` can check every
example.

![Four scripts in a row: install.sh checks the tools, build.sh compiles the program when the language needs it, run.sh runs it, and run.sh --verify runs it once and exits so verify-all.sh can check the output.](images/implementation-steps.svg)

Each example can be downloaded as a ZIP file from its language page. The
pages of this site are built from the same files, so the code you read here
is the code that runs. `scripts/build-site.sh` reads the `README.md` and
`meta.yml` files, writes the pages, builds the site and packs
the ZIP files. To change a page, edit the Markdown source, not the page.

![The README.md and meta.yml files feed generate.mjs, which writes the pages that the site builder turns into the website, and package-downloads.sh, which packs one ZIP file for each example; both end in the website.](images/site-build.svg)

## License
The code is released under the MIT License, and the text and images under
the Creative Commons Attribution 4.0 International License (CC BY 4.0). A
few files from other projects keep their own licenses. The
[About](about.md#licenses) page gives the details and explains how to cite
this work.
