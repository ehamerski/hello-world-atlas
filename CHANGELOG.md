# Changelog

Every notable change to this repository is listed here, newest first.
The format follows [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/),
and releases follow [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html).
What counts as the public interface for a version number is described in
[CONTRIBUTING.md](CONTRIBUTING.md#versions-and-the-public-interface).

Version 1.0.0 is the first published release. The work before it was
grouped into candidates that were never published as releases: `r1-c1`
(with its pre-releases `r1-c1-rc.1` and `r1-c1-rc.2`) and `r1-c2`. Their
entries stay below as a record of how the repository grew.

## [Unreleased]

## [1.0.3] - 2026-12-31

### Security

- **Vite 8.3.8 or later in the JavaScript front ends.** The C# Angular, Java React and Go Vue examples build with a Vite version that fixes advisory GHSA-p4f5-76q4-ffq7 (remote code execution through a network-exposed development server): 8.3.8 in the Angular example (through Angular 22.3) and 8.4.6 in the React and Vue examples. Vite runs only while an example is built or served for development, not in the built pages.
- **domutils 4.1.2, parse5 8.1.1 and postcss-selector-parser 7.2.1 in the build tools.** The website build and the C# Angular example's build use versions that fix advisories GHSA-42h4-gpjh-8xhf, GHSA-67qx-9g9r-35qr, GHSA-5pwf-qwq7-cwxj, GHSA-f3vc-4w2g-4762, GHSA-pvqx-4ghw-x6gp, GHSA-qx47-vpjg-465w (domutils), GHSA-wp8c-jm64-5g84 (parse5) and GHSA-67xj-gfww-g738 (postcss-selector-parser). The website pins css-select 7.0.0 with an npm `overrides` entry, because Astro's SVG optimizer still asks for css-select 6, which needs the older domutils. These packages run only while the site or the example is built, not in the published pages.
- **semver 7.8.6 in the Node.js desktop example, the Portugol example and the C# Angular example's build tools.** It fixes advisory GHSA-rfgr-cjwv-66j6 (slow regular expression in range parsing).
- **Plug 1.21.0 and `hpax` 1.1.1 in the Elixir web example.** They fix advisories GHSA-5jv6-8w5h-28gw and GHSA-6r8m-cqfq-8qpg (memory exhaustion from crafted query or multipart input) and GHSA-98gh-x2cw-f3v8 (uploaded files readable by other local users) in Plug, and GHSA-7989-xcgc-c464, GHSA-q77q-96f5-6mh9 and GHSA-w8f2-6855-r9xf (HTTP/2 header compression) in `hpax`.
- **golang.org/x/text 0.39.0 in the Go desktop example.** It fixes advisory GHSA-jpjm-c3r5-q96r (endless loop on invalid input).

## [1.0.2] - 2026-12-11

### Fixed

- **The README platform summary matches [Platform support](docs/platform-support.md).** It now gives the GitHub Actions runs from 2026-12-08 to 2026-12-10: 99 of 103 implementations verified on Linux and 95 of 103 on Windows.

### Security

- **css-what 8.1.0 in the build tools.** The website build (through Astro's SVG optimizer) and the C# Angular example's build use css-what 8.1.0, which fixes advisories GHSA-4x64-245j-54h4, GHSA-2xp8-p559-r942 and GHSA-9j36-46c5-8qff. The website pins it with an npm `overrides` entry, because the optimizer still asks for css-what 7. css-what runs only while the site or the example is built, not in the published pages.

## [1.0.1] - 2026-12-10

### Changed

- **Every implementation is verified in CI on Linux and Windows.** Each README's Platform notes table gives the date (2026-12-08 to 2026-12-10) of the latest passing GitHub Actions run, except for the documented limits: 99 of 103 on Linux and 95 of 103 on Windows. The notes describe what each `install.sh` does on those systems, and [Platform support](docs/platform-support.md) lists the limits.
- **Library updates.** Newer releases of Fyne 2.8.4 (Go desktop), eframe 0.38.0 (Rust desktop), Puma 8.1.4 (Ruby web and Rails), Kotlin 2.5.0 with Compose Multiplatform 1.13.0 and the Compose BOM 2026.12.00 (Kotlin desktop, web and Android, and the Flutter Android module), and Astro 7.4.14 with Playwright 1.65.2 (the website). The pages name the new versions.
- The workflows that build and deploy the website use `actions/setup-node` 7.2.0.

### Fixed

- **GNU Smalltalk build on Windows.** GNU Smalltalk on Windows is configured for the host `x86_64-pc-cygwin`, which matches the MSYS2 `gcc` that builds it. `configure` guessed a `mingw` host, so `libtool` wrote its `gst` wrapper with `_spawnv (_P_WAIT, …)`, which the MSYS2 headers do not declare.
- **Disk space, linkers and Vapor on Linux and Windows.** The Flutter Android build on Linux frees disk space on the runner before it downloads the SDK and NDK, because it stopped with "No space left on device". GNU Cim (Simula) on Windows links with MSYS2's `gcc`, the compiler that built its library, instead of the runner's MinGW `gcc`. GNU Smalltalk on Windows calls `cygwin_conv_path`, which replaces `cygwin_conv_to_posix_path`, a function current MSYS2 runtimes no longer export. The Swift Vapor example is skipped on Windows: Vapor 4 depends on AsyncHTTPClient, which does not build there (it calls `strptime`).
- **More CI fixes for Linux and Windows.** OCaml on Windows now installs MSYS2's `flexdll` package, which provides the `flexlink` linker that `ocamlopt` calls. QCL on Windows extracts its source into a fixed folder instead of `mktemp -d`, whose path differs between Git Bash and MSYS2. GNU Cim (Simula) on Windows uses a `C:/…` install path, because the generated C files include `cim.h` by absolute path and the Windows compiler cannot open an MSYS-style `/c/…` path. GNU Smalltalk on Windows includes `<windows.h>` before the `snprintfv` header, which fixes the `BOOLEAN` type conflict. The Swift Vapor build on Windows defines `_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH` so that the MSVC STL accepts the Clang 21 that Swift 6.4.3 ships. The Flutter Android emulator on Linux starts with a 2 GB data partition because it stopped with "not enough disk space" on the CI runner.
- **Build and runtime fixes for Linux and Windows.** Objective-C (cli, web) uses GNUstep's Foundation on Linux (apt) and MSYS2's clang64 packages on Windows, and the web server uses Winsock on Windows. GNU Cim (Simula) finds `libcim.so` when it runs on Linux and builds with MSYS2 on Windows. GNU Smalltalk 3.2.5 is built from the official source on Linux and Windows, and the Pharo VM downloads (Smalltalk desktop and web) are pinned to versioned files whose digests do not change. Swift installs the official 6.4.3 toolchain on Windows. The Lua web example builds `luasocket` with MSYS2's compiler on Windows. The Android apps (Kotlin and Flutter) install Gradle, Flutter and the Android tools on Linux and open `/dev/kvm` for the emulator; they are not run on Windows runners, which GitHub does not offer hardware-accelerated Android virtualization for.
- **Install scripts for Linux and Windows.** `install.sh` now installs the toolchain on Linux and Windows (Git Bash) where it used to stop with a "not verified" message: Racket, Eiffel (Gobo), Julia, Zig and TypeScript (Node.js 24) download the official archive and check its SHA-256 digest; QCL installs its build tools with apt on Linux and MSYS2 on Windows; Dart, Algol 68 Genie, Scala and Harbour (dBASE) use the project's Windows archive; Free Pascal and Lazarus (Delphi) use Chocolatey; OCaml uses MSYS2 on Windows and apt on Linux without Homebrew.
- **More Linux and Windows build fixes.** The Flutter installer unpacks the Linux `.tar.xz` archive with `tar`. The Android emulator and `avdmanager` (Flutter and Kotlin Android) share one AVD folder through `ANDROID_AVD_HOME`. Objective-C finds GNUstep's headers in the per-architecture folder that Ubuntu 26.04 uses, runs its Windows programs with the MSYS2 libraries first on `PATH`, and passes the Winsock-typed option value to `setsockopt`. OCaml on Windows sets `OCAMLLIB` so `ocamlopt` finds its standard library. QCL on Windows downloads its source with MSYS2's curl. GNU Cim and GNU Smalltalk build on Windows with small compiler-flag and one-line source fixes, and the Swift Vapor build passes `-Xcc -DCNIOEXTRAS_Z_SOLO` on Windows.
- **Operating-system limits are documented.** The Objective-C and Swift desktop apps (AppKit and SwiftUI) are Apple frameworks, so their READMEs say they are not available on Linux and Windows, and `ci/skip.yml` lists them with Apple's documentation as the source.

## [1.0.0] - 2026-12-07

### Added

- **Expressiveness and abilities, a pilot for seven languages.** The pages of C, Haskell, Julia, Python, Prolog, Rust and Zig have a new section that shows what each language makes local, checked or costly, with every cell sourced to the language's own documentation and dated. A new [Expressiveness](docs/expressiveness.md) page compares the seven side by side: short facts and a table of 25 programming concepts, each marked native, library, absent or not stated. The `meta.yml` schema has a new optional `expressiveness` key.
- **Expressiveness and abilities, wave 1: eight more languages.** C++, Java, C#, Go, Kotlin, Swift, TypeScript and Node.js (JavaScript) now have the same section as the pilot languages: identity, level of abstraction, what the language makes local, checked or costly, sourced insights and a "use it when / avoid it when" line. Where the official sources are silent, a cell says "not stated by official sources". The [comparison page](docs/expressiveness.md) now shows 15 languages.
- **Expressiveness and abilities, wave 2: eight more languages.** OCaml, F#, Scala, Elixir, Erlang, Common Lisp, Clojure and Racket now have the same section, written from official sources only. Each profile starts with a sourced "Good for" line that says which kinds of job the language suits. The [comparison page](docs/expressiveness.md) now shows 23 languages.
- **Expressiveness and abilities, wave 3: eight more languages.** Ruby, Perl, PHP, Lua, R, Dart, Smalltalk and Objective-C now have the same section, written from official sources only, each with a sourced "Good for" line. The [comparison page](docs/expressiveness.md) now shows 31 languages.
- **Guide: which language for which job.** A new page lists, for eight kinds of job (software engineering from simple to complex, math and physics, web back end, mobile and desktop apps, systems and embedded, data and statistics, teaching first programming, legacy and business systems), the languages whose profiles support it. Each point quotes the "Good for" line of a profile, advice is labeled "our reading", and every profile's "Good for" line links back to its guide sections.
- **Expressiveness and abilities, wave 4: eight more languages.** Ada, Fortran, COBOL, Pascal, Delphi, ALGOL 68, Simula and Eiffel now have the same section, written from official sources only, each with a sourced "Good for" line. The [comparison page](docs/expressiveness.md) now shows 39 languages.
- **Expressiveness and abilities, wave 5: the last eight languages.** Assembly (x86-64), Bash, BASIC, Clipper, dBASE, QCL and Visual Basic now have the same section, written from official sources only, each with a sourced "Good for" line. Pseudocode has an adapted section, because it is not a language with an implementation. All 47 languages now have a profile, and the [comparison page](docs/expressiveness.md) shows all of them.
- **The expressiveness study in Portuguese.** The Portuguese site has the comparison page, the guide "Qual linguagem para qual tarefa" and the "Expressividade e capacidades" section of all 47 languages; quotations from sources stay in their original language.
- **Comparisons in smaller pages, a learning path and a paradigm summary.** The Comparisons page is split into an overview and one page each for the command-line programs, the web servers and front ends, the desktop windows and the mobile apps, all in the menu. [Start here](docs/start-here.md) has a table "Choose a learning path": pick what you want to learn, read three implementations in order, then open the matching comparison. The Paradigms page opens with a table of every paradigm tag, how many languages carry it and which. The seven real languages whose source is shown without colors (ALGOL 68, BASIC, Clipper, dBASE, Eiffel, QCL, Simula) and the pseudocode folders say on their pages that the site's code highlighter has no grammar for them.
- **Translating: what is specific to Polish, Japanese and German.** [Translating the website](docs/contributing/translating.md) now lists, with sources, what to check before adding a further locale: Starlight's built-in texts, search, plural forms, line breaking and long words.
- **Easier navigation.** The menu lists the 47 languages by their names ("C#", "Objective-C") with one link each, instead of folder names with a sub-menu. On an implementation page the order is now What this is, Quick start, Source files, Anatomy, then the rest. Measured facts opens with the table under its own heading, and the method follows. Links that used a file name as text ("CONTRIBUTING.md") now say what they lead to, tables no longer repeat the heading above them as a caption, and the "Part of Hello World in many languages" line is gone from Start here. Implementation pages for languages the site's code highlighter does not know say that the source is shown without colors.
- **Run it online.** The fact card of 12 languages (Dart, Fortran, Go, Haskell, Java, Kotlin, OCaml, Prolog, Ruby, Rust, Scala, TypeScript) links to the language's own online playground, each one with its official source and the date it was read. Start here also explains how to open the repository in GitHub Codespaces, which uses the reader's own free quota.
- **The G in the agentic method diagram is explained.** A line under the diagram says that the circle with a G is a gate, the point where a person approves a step.
- **Page width follows the screen.** The text column now grows with the window (from 45 rem up to 90 rem) instead of staying narrow, the "On this page" column keeps the width of the menu on the left instead of growing, and the text is centred whether or not that column is shown. Pages with a wide figure or table (genealogy, implementations, measured facts, side by side) may use up to 100 rem.
- **Matrix status as an icon, with a legend.** The implementations matrix shows each status as an icon only; a legend above the table names every icon, and screen readers still hear the status in words. Cells no longer break in the middle.
- **"On this page" only when it helps.** A page with fewer than two headings of its own no longer shows the "On this page" column, so the text gets the room. The implementations matrix and the genealogy diagram use a wider text column, and the language picker fits the name of the language.
- **Cards instead of wide tables on phones.** On a screen narrower than 40 rem the Languages table view, the implementations matrix, Measured facts and the Genealogy influence list show each row as a card with the column name before each value, so nothing scrolls sideways. Wider screens keep the tables.
- **Terminal images and two diagrams.** Every command-line page and language page now shows a terminal window with what `./run.sh` prints, and the home page shows the Python one next to its title. The text in each image is the captured output of the program, so it matches what you see when you run it. The home page also has two diagrams: the scripts of one example (`install.sh`, `build.sh`, `run.sh`) and how the site is built from the repository. Every image has alt text, and each diagram is described in the text beside it.
- **Fact card on every language page.** Each language page now opens with a short card: year of first release, designers, paradigms, code lines and run time of the command-line program, the implementations as badges, and links to the language's place in the genealogy and to how the numbers were measured. The numbers come from `meta.yml` and the measured facts, so the card cannot drift from them.
- **Implementations matrix.** The "All implementations" page is now a table with one row per language and one column per category (command line, desktop, web server, web front end, mobile). Each cell links to the implementation and names its status in words. You can search by name and filter by category, status and paradigm, and copy a link to the filtered view. The folder layout and `meta.yml` schema that used to share that page are now on [Language folders and meta.yml](languages/README.md#metayml-schema).
- **Dart desktop.** A new implementation, [Dart desktop](languages/dart/desktop/README.md), opens a Flutter window on macOS that shows `Hello, World!`. It reuses the Flutter SDK of the Dart mobile folder. The README says plainly that it runs on a Mac only, that Linux and Windows are not verified, and that Flutter is phasing out Intel Macs.
- **Visual Basic desktop.** A new implementation, [Visual Basic (VB.NET) desktop](languages/visual-basic/desktop/README.md), opens an Avalonia window that shows `Hello, World!`. It uses the same three Avalonia packages as the C# desktop folder, at an earlier version. The README says plainly that it works but that Avalonia's documentation does not name Visual Basic and Microsoft does not plan new workloads for it.
- **Platform notes a student can follow.** Every Linux and Windows row in the Platform notes tables now gives an install route (a command or an official download page, with a source), and a row that is not verified gives the run command. [Platform support](docs/platform-support.md) has new "Run it on Linux" and "Run it on Windows" walk-throughs, and `check-language.sh` rejects a row that only says "not run".
- **Linux checks in a container.** `scripts/linux-container/run.sh` runs `verify-all.sh --install` in a clean Ubuntu 24.04 container, so a Linux check needs only Docker. The Linux rows in the Platform notes tables now say what that run did: 11 implementations passed, and the others list why they failed.
- **F# web.** A new implementation, [F# web](languages/fsharp/web/README.md), serves `<p>Hello, World!</p>` with an ASP.NET Core minimal API written in F# 10. It was built with the [agentic inputs](agentic/README.md) only.
- **The agentic method.** A new page, [The agentic method](docs/agentic/method.md), describes the six-step process (spec, plan, tasks, implement, verify, review) with a human gate at each step, a flow diagram, and lessons learned from building this repository with AI agents.
- **Agent roles and instruction files.** A new page, [Agent roles and instruction files](docs/agentic/agents.md), defines four roles (planner, implementer, verifier, reviewer), what each may do, and the instruction files of Claude Code, GitHub Copilot, OpenAI Codex, Gemini CLI side by side, with a folder layout and an example role file.
- **Skills and MCP servers.** A new page, [Skills and MCP servers](docs/agentic/skills-mcp.md), explains how to write a skill, how to add an MCP server, where to find official skills and servers, and a checklist for judging them before use. It adds a short note on the Agent2Agent protocol and a working example skill, [`agentic/skills/new-hello-world`](agentic/skills/new-hello-world/SKILL.md).
- **Cloud options.** A new page, [Cloud options](docs/agentic/cloud.md), compares four hosted coding agents (Claude Code on the web, GitHub Copilot cloud agent, Codex cloud and Jules), three GitHub Actions that run an agent in CI, and three managed agent platforms, with start points, network rules, plans and what each means for the agentic method. Every row cites the vendor page and the date it was read; none of the options was run.
- **Agent frameworks.** A new page, [Agent frameworks](docs/agentic/frameworks.md), compares eleven open-source frameworks (LangChain and LangGraph, CrewAI, Microsoft Agent Framework, OpenAI Agents SDK, Claude Agent SDK, Google ADK, LlamaIndex, Pydantic AI, smolagents, Mastra and AWS Strands Agents) in two dated tables, explains the state-graph and role-based styles, and links two Hello World examples, [`agentic/frameworks/langgraph`](agentic/frameworks/langgraph/README.md) and [`agentic/frameworks/crewai`](agentic/frameworks/crewai/README.md).
- **Coding tool guides.** A new page, [Coding tools](docs/agentic/tools.md), lists one guide each for [Claude Code](docs/agentic/tools/claude-code.md), [GitHub Copilot](docs/agentic/tools/github-copilot.md), [OpenAI Codex](docs/agentic/tools/openai-codex.md) and [Gemini CLI](docs/agentic/tools/gemini-cli.md). Every guide has the same six sections (install, instruction file, run the spec, verify, review, limits) and says which steps were tried and which were not.
- **Agentic inputs and templates.** A new [`agentic/`](agentic/README.md) folder holds a spec template (language, category, operating system, toolchain preference, constraints) and a prompt pack with one prompt each for plan, implement, verify and review, so a reader can ask any AI coding tool for a new implementation by changing the inputs.
- **Multi-agent setups.** A new page, [Multi-agent setups](docs/agentic/multi-agent.md), compares subagents, parallel sessions in worktrees, cross-session messages and agent teams, explains how agents hand work to each other and where a person approves, and walks through a tried example with Claude Code subagents (two implementers in parallel worktrees, then a verifier and a reviewer), with what to avoid.

### Changed

- **Library updates.** Newer patch and minor releases of Avalonia (C# desktop), Fyne (Go desktop), JavaFX and Spring Boot (Java), Ktor, Logback and the Android Gradle plugin and Compose (Kotlin), Sinatra, Puma and Rack (Ruby), Bandit (Elixir), the Gradle wrapper of Dart's Android build, and Astro and Starlight (website). The Rack update fixes published security advisories. The Kotlin Android app now compiles against Android 37.1, which the new Compose libraries require.
- The manual `ci-matrix` workflow has two new boxes: `os` runs it on Linux only, Windows only or both, and `job_timeout` caps each job's minutes. In the `languages` box, folders joined by commas (for example `dart/cli,dart/web`) run as one job.
- Dependabot now checks once a month, with one grouped pull request per package ecosystem, instead of up to two pull requests per folder every week.

### Fixed

- **Phone Home page has a menu and the pickers.** On a phone, the Home page now has the menu button, the theme picker and the language picker, as every other page does. On a language page, the first row of the fact card lines up: all labels and all values share one line.
- **`check-language.sh` ignores installed packages.** The Markdown shape check now reads only files git tracks when it is given a language folder, so Markdown inside git-ignored folders such as `languages/ruby/web-rails/vendor/` no longer fails the check after `install.sh` ran. Outside a git checkout it skips any `vendor/` folder.
- **Kotlin Android disk costs and two desktop tables.** The [Kotlin Android](languages/kotlin/mobile-android/README.md) README showed eight unfilled placeholder values in its disk and time table; it now lists the sizes measured on the development machine and no times, and its Linux row says what `install.sh` does. In the [Go desktop](languages/go/desktop/README.md) and [Rust desktop](languages/rust/desktop/README.md) READMEs, the Ubuntu container result sat in the Requirements table and the next paragraph rendered as a table row; both are fixed. `check-language.sh` now rejects an unfilled double-angle-bracket placeholder and a text line that directly follows a table.
- **Linux notes read as full sentences.** Eleven Linux rows in the Platform notes tables (Bash, ALGOL 68, Dart, Delphi, F#, Visual Basic and Scala) began with a stray full stop or space after an edit. They now begin with a complete sentence, and a check fails any note that starts with punctuation. The Portuguese pages follow.
- **Portuguese pages catch up with the English pages.** The Portuguese Home, Start here, Agentic method, language reference, the playground key in twelve language files and the site's own strings now match the English text, including the matrix, the fact card, the learning path, the Codespaces option and the image descriptions.
- **Java desktop builds after a JavaFX update.** `build.sh` now deletes `target/lib` before it packs, so an older JavaFX jar left from an earlier build no longer stops the app from starting.
- **Platform support gives the latest full check.** [Platform support](docs/platform-support.md) now reports the full macOS run of 2026-12-07 (103 passed, 1 documented only) instead of the run of 2026-11-02.
- **Platform support lists the 2026-11-25 checks.** [Platform support](docs/platform-support.md) now says what the manual Windows run and the Linux container run of 2026-11-25 checked, so it agrees with the implementation READMEs.
- **Smaller corrections.** The Gemini CLI guide lists the three Vertex AI sign-in options, the Codex guide counts its install commands correctly, the cloud options page names OpenAI's maturity labels and Jules's plan limits, the Visual Basic desktop README says its Avalonia version is older than the C# folder's, and the essay counts 104 implementations.

### Security

- **Updated pinned packages.** [Rust web](languages/rust/web/README.md) uses `serde_json` 1.0.157, and [Haskell web](languages/haskell/web/README.md) uses `crypton-x509` 1.11.1 and `unordered-containers` 0.2.21.1; each fixes published advisories.
- **Known advisories in the CrewAI example.** The [CrewAI example](agentic/frameworks/crewai/README.md) pins an older crewai release; a fresh install resolves packages with 20 known vulnerabilities (7 packages). Its README says it is for local learning only and should be updated before any other use.

## [r1-c2] - 2026-11-22

Second candidate, never published. Implementations moved to new folders, so
links and scripts that use the old paths need updating (see **Changed**).
The new languages arrived in two sets, listed in the order they were added.

### Added
- **Finding languages on the website.** The Languages page has a search
  box that also finds other names a cited source uses (for example
  "golang" or "PLT Scheme"), a sort order (name, first released, most
  implementations), filters where several values can be ticked, with a
  count for each value, a table view, and a link that keeps the search,
  filters, sort order and view. The new optional `other_names` key in
  `meta.yml` holds the other names.
- **Second set of languages (17).** Ruby, Perl, Lua, Kotlin, Clojure,
  Erlang, Elixir, Swift, Objective-C, Dart, Smalltalk, Eiffel, Simula,
  Delphi, Visual Basic, dBASE and QCL, each with a language overview, its
  facts and sources, and a cli, desktop or web implementation where the
  language has one. Ruby also has a Rails web app.
- **Mobile apps.** A native Android app in Kotlin
  (`languages/kotlin/mobile-android`), a native iOS app in Swift
  (`languages/swift/mobile-ios`) and a Flutter app in Dart
  (`languages/dart/mobile-flutter`), each with a `run.sh --verify` that
  starts an emulator or simulator and checks the text on screen.
- **Third set of languages (10).** TypeScript, Scala, F#, OCaml, Julia, R,
  Zig, Bash, Racket and ALGOL 68. The repository now holds 47 languages and
  101 implementations.
- **Website.** Every README and `meta.yml` is turned into a static website
  (`scripts/build-site.sh`), with a page per language and per
  implementation, a language comparison, a timeline, a family tree of
  languages, measured run times and line counts, and the essay "Off the
  record".
- **Brazilian Portuguese translation** (partial) of the pages under
  `i18n/pt-BR/`, with `scripts/check-translations.sh` to show which pages
  are current. The home page, the reader pages and part of the language
  pages are translated; the other language pages are shown in English with
  a notice, and the *Languages* page says how many they are.
- **Downloads.** One ZIP per implementation, holding its scripts and the
  shared helpers they need (`scripts/package-downloads.sh`,
  `scripts/check-downloads.sh`), with a `SHA256SUMS` file.
- **Checks.** `scripts/check-language.sh` (one language is complete),
  `scripts/check-prose.sh` (Vale style rules), `scripts/check-sources.sh`
  (every cited URL answers), `scripts/gen-readme.py` (the language tables
  are generated from `meta.yml`) and `scripts/check-product.sh`.
- **Approved list.** `languages/APPROVED.txt` lists every language and its
  category folders. `scripts/check-language.sh`, `scripts/gen-readme.py`,
  `scripts/build-site.sh`, `scripts/package-downloads.sh` and
  `scripts/export-public.sh` fail when a listed language or folder is
  missing, or a folder is not listed (`scripts/approved.py`).
- **Continuous integration** on Linux and Windows (Git Bash), with a
  per-system skip list in `ci/skip.yml` and per-folder timeouts in
  `ci/timeouts.yml`.
- `scripts/stop-all.sh` stops every web server, window or verify run that
  the repository left running.
- `LICENSE` (MIT, for code), `LICENSE-docs` (CC BY 4.0, for prose and
  images), `CITATION.cff` and this changelog. Each license is in its own
  file, so GitHub can recognize both.
- `NOTICE` lists the files that come from other projects and their
  licenses: the Gradle Wrapper and the Flutter template files of the Dart
  mobile app, and the website fonts. Every download ZIP includes it.

### Changed
- **Folder layout.** Every language moved from the top level to
  `languages/<language>/`, so an implementation is now at
  `languages/<language>/<category>/` (for example `python/cli` is now
  `languages/python/cli`). Scripts in an implementation now source
  `../../../scripts/common.sh`.
- `scripts/verify-all.sh` gives each implementation its own port and
  cleans up after it, so one failed run no longer breaks the next.
- The pages about sources, paradigms and comparisons were rewritten for
  readers, and `docs/start-here.md` now lists the toolchains for each
  system, including the Android SDK and Xcode.
- Library updates: Puma 8.1.1 in the Ruby web apps, Logback 1.6.7 in the
  Kotlin web app, Avalonia 12.1.6 in the C# desktop app, the Maven
  Compiler Plugin 3.16.0 in the Java cli and desktop apps, and Gradle
  9.9.1, the Android Gradle Plugin 9.5.1 and Kotlin 2.4.21 in the Flutter
  app's Android build. JavaFX stays on 21.0.13: newer versions need a
  newer JDK than 21.
- **Platform claims.** "Verified in CI" now carries the date of the last
  passing CI run, 2026-11-06, and covers only the implementations in that
  run (67 on Linux, 66 on Windows). Newer implementations are marked not
  verified in CI; their macOS result is in each README's Platform notes.
- `CONTRIBUTING.md` points to the generated table in `languages/README.md`
  for the current languages and categories, and its layout lists every
  published folder and script. The README and `CITATION.cff` mention the
  mobile apps, and the paradigms page is described as the four core
  paradigms plus concurrency and quantum.
- `scripts/check-language.sh` also fails when a web, desktop or mobile
  folder has no screenshot and does not say why. The Dart, Objective-C,
  Smalltalk and Swift web and desktop folders now have one.
- The site records the Node.js version it is built with in `site/.nvmrc`
  (26), and the workflows read it from there.
- **Website home and navigation.** The website has its own home page
  (`docs/home.md`): what the site is, three ways in (Start here, Languages,
  Compare), how the examples work and the licenses. The repository README
  stays the front page on GitHub, and its links now say where they go
  instead of showing file paths. Every page has Languages, Compare and
  About links in its header, and a short site title on narrow screens.
  Language and implementation pages show a breadcrumb (Languages > Python
  > cli) in place of the "Part of" line, and each language page opens with
  one sentence that gives its year and designers.
- **Smaller page fixes.** On the Languages page a ticked filter value no
  longer shows a count. The Measured facts page opens with what the numbers
  are and their date. Links built by the Languages, Compare, Measured facts
  and Genealogy pages use the site's link color. The menu says "Languages
  (search and filter)" and "Comparisons", and lists "Off the record". The
  Genealogy diagram says that it scrolls sideways, and a keyboard can
  scroll it. Long paragraphs on the About and Paradigms pages and in the
  Zig program's comments are split.
- `scripts/build-site.sh` runs the unit tests of the Languages page
  (`npm test` in `site/`).

### Removed
- The top-level language folders (`ada/`, `c/`, `python/` and the others);
  they live under `languages/` now.
- `docs/source-policy.md`; its rules are in `docs/sources.md`.
- The specification and validation report from `docs/`; they were notes on
  how the repository is maintained, not reading for students.

### Fixed
- Two source links that no longer answered, in the Java and pseudocode
  pages, now point to archived copies.
- Sources on www.gnu.org (Bash, C web, Simula and Smalltalk pages) now
  also give an archived copy, for when that site does not answer.
- **Swift.** The web server now listens on `PORT` (`PORT=9000 ./run.sh`),
  and `run.sh --verify` stops it even when the check fails. The desktop
  window stays open until you quit the app. All Swift scripts follow the
  same shape as the other implementations, and the comments now explain
  `print`, `libswiftCore.dylib` and `-parse-as-library` correctly.
- **Swift language page.** The milestone table follows the release
  headings of the Swift CHANGELOG and runs up to Swift 6.4; every fact has
  a numbered source, claims without a source are gone, and Market usage
  gives dated Stack Overflow and TIOBE figures. The influences on the
  Genealogy page quote Chris Lattner's home page. The web walkthrough
  matches `main.swift`, and Swift links point to their final addresses.
- **Objective-C language page.** Grand Central Dispatch and blocks now date
  from Mac OS X v10.6 Snow Leopard (2009), and Apple's acquisition of NeXT
  from 1997. Every row of the milestone table has a numbered source (the
  HOPL IV paper, Apple press releases and Apple's archived documentation),
  and rows without a source are gone. No source gives one founding year,
  so the tables no longer say 1984; the timeline notes that the language
  began at ITT in the early 1980s.
- **Website.** A local build links source files to the public repository
  (`hello-world-atlas`, branch `main`) when `REPO_URL` is not set. Code
  blocks in BASIC, Fortran, NASM and Eiffel no longer cause build
  warnings, and the not-found page has its own text.
- **Dart.** `run.sh` in the web app starts the server again without
  `--verify` (it stopped with `exec: PORT=8080: not found`). The Flutter
  app's Platform notes say that its iOS side is not built or run.
- **Dart language page.** Null safety is dated 2021 (Dart 2.12), Market
  usage gives TIOBE and PYPL figures for November 2026, the paradigm is
  cited to the Dart documentation, and Flutter dates without a source are
  gone. The cli and web pages name the tested SDK version with its date,
  no longer recommend an archived framework, and Dart and Flutter links
  point to their final addresses.
- **dBASE language page.** The page is now named dBASE, dated 1981 (the
  introduction of dBASE II) and credits Wayne Ratliff, who wrote it as
  Vulcan before Ashton-Tate sold it as dBASE II. Dates come from
  Ashton-Tate's own documents in the Computer History Museum and from
  J.-P. Martel's history of dBASE, the milestones run to dBASE for
  Windows 5.0 (1994), and each source says what it is cited for. The
  DOSBox source has an archived copy.
- **Visual Basic, Delphi, QCL and other pages.** Visual Basic and Delphi
  now give dated usage figures from the TIOBE Index (November 2026) and the
  2026 Stack Overflow Developer Survey. The Delphi pages state in one
  sentence that the examples use the Delphi dialect compiled by Free Pascal.
  QCL lists the 0.6.7 release (22 December 2022) from its author's page.
  Simula, QCL and Eiffel say plainly that no current usage survey lists
  them; Julia and Bash explain their missing categories by what the
  language ships with; spelling on the Delphi and Flutter pages is US
  English.
- **Objective-C.** The desktop window's text is readable in dark mode.
- **Smalltalk.** The desktop window shows the text below its title bar,
  not on top of it.
- **Implementations tables.** The table on each language page now shows
  the toolchain and status from the language's `meta.yml`, the same as the
  generated tables. The Dart mobile app and the Smalltalk desktop and web
  apps show verified, and the Objective-C page has the table it lacked.
  `scripts/check-language.sh` now fails when a table differs from
  `meta.yml`.
- **Visual Basic language page.** The history starts with Visual Basic 1.0
  (1991) and ends with Visual Basic 17.13 and Microsoft's plan not to evolve
  the language, all from Microsoft sources. Support for the Visual Basic 6.0
  IDE ended on 2008-04-08, and the VB6 runtime is still supported on
  Windows. The Wikipedia and O'Reilly sources are gone.
- **Delphi language page.** The 1995 launch and Anders Hejlsberg's role
  come from Embarcadero and Microsoft, and the page names the current
  Delphi 13.2, its platforms and the free Community Edition. On Windows,
  the cli `install.sh` now links to the Free Pascal download, as the
  desktop one does.
- **Simula, QCL, Racket, R, Julia, Eiffel and ALGOL 68 pages.** Simula
  dates Nygaard's start to around 1960/61 and Dahl joining in January 1962,
  and links archived copies of the two ACM sources. The QCL history comes
  from the author's page and theses, with releases up to 0.6.7, and its
  cli `install.sh` finds GNU readline with Homebrew on any Mac and the
  system readline on Linux. Racket credits its quote to the Racket Guide
  and dates Racket 8.0 to 2021. The R page explains that `tcltk` is part of
  R and needs Tcl/Tk. Julia uses 1.13.4. The Eiffel page says why Gobo
  26.03 is used and that this build does not check contracts at run time.
  The ALGOL 68 page explains collateral elaboration and the parallel clause.
- **Current figures and versions.** Market usage on the OCaml, Zig,
  Racket, F#, Scala, Bash, Lua, R and Julia pages comes from the 2026 Stack
  Overflow survey, and the Smalltalk page from the TIOBE Index for November
  2026. The AI page dates its 2025 survey figures. The Zig history covers
  the releases up to 0.16.0. Scala uses 3.10.1, and the .NET folders use
  SDK 10.0.404; the F# page explains that .NET 10 is the long-term support
  release and .NET 11 a standard-term one. TypeScript is listed as
  multi-paradigm and object-oriented, with optional static types.
- The Objective-C and Smalltalk desktop apps open their window in
  `run.sh --verify` too, print `Hello, World!` and close after about
  2 seconds, like the other desktop apps.
- ShellCheck reports no errors or warnings on any script.
- **Kotlin language page.** The page no longer says that there is no
  Android app; the Android app is in `mobile-android/`, listed in the
  implementations table.

### Security
- The Gradle Wrapper in the Flutter app is the official Gradle 9.9.1 JAR
  (its checksum matches the one Gradle publishes), and the Gradle download
  is now checked against its published checksum.
- `SECURITY.md` says how to report a vulnerability privately through
  GitHub. Dependabot watches the website, the workflows and the
  implementations' lockfiles; workflow actions are pinned to commit
  hashes, and only the release workflow starts on a tag. Plug is updated
  to 1.20.4 in the Elixir web app.
- Updated dependencies with known advisories: `golang.org/x/image` 0.43.0
  for the Go desktop app, and fewer Rust desktop crates (no AccessKit or
  Wayland features). The Haskell web app pins `http2` 5.4.14; its README
  explains the one advisory in `base` that has no fix.
- No install script pipes a download into a shell any more. The Smalltalk
  scripts download the Pharo image and VM only after asking, and check
  their SHA-256 digests; the C# scripts check the digest of
  `dotnet-install.sh`. The rustup, GHCup and Dart installers are saved to a
  file you can read before they run, and library downloads in `install.sh`
  (`clojure -P`, `mix deps.get`, `dotnet restore`) ask first.
- `golang.org/x/net` 0.55.0 in the Go desktop app fixes
  GHSA-qxp5-gwg8-xv66, GHSA-vvgc-356p-c3xw and GHSA-5cv4-jp36-h3mw. The
  website packages are updated (Astro 7.4.12, Starlight 0.43.1), and
  `npm audit --omit=dev` reports no known vulnerability in the website or
  in any implementation's `package-lock.json`.
- The `url` crate in the Rust desktop app is updated to 2.5.9, which fixes
  RUSTSEC-2026-0592 (a stack overflow in `Url::origin()` on nested `blob:`
  URLs).

## [r1-c1] - 2026-11-02

First candidate, never published, with the same content as r1-c1-rc.2.

## [r1-c1-rc.2] - 2026-11-02

### Added
- A validation report of the first pre-release, linked from the README.

## [r1-c1-rc.1] - 2026-11-02

First pre-release of the first candidate.

### Added
- Hello World in 20 languages: pseudocode (Portugol, PSeInt and the
  textbook style of CLRS), C, C++, Java, C#, Go, Python, Node.js, Rust,
  PHP, Haskell, Lisp, Prolog, Pascal, COBOL, Clipper, BASIC, Fortran, Ada
  and assembly, in 47 implementations across cli, desktop and web, with
  React, Vue and Angular front ends and a Java Swing window.
- An `install.sh`, `build.sh` (compiled languages) and `run.sh` in every
  implementation, each explaining its steps, and `run.sh --verify` for an
  automatic check.
- A README for every language with its history, milestones, market usage
  and cited sources, and pages about paradigms and comparisons.
- `scripts/verify-all.sh` to check every implementation and
  `scripts/check-links.sh` to check every relative link.

[Unreleased]: https://github.com/ehamerski/hello-world-atlas/compare/v1.0.3...HEAD
[1.0.3]: https://github.com/ehamerski/hello-world-atlas/compare/v1.0.2...v1.0.3
[1.0.2]: https://github.com/ehamerski/hello-world-atlas/compare/v1.0.1...v1.0.2
[1.0.1]: https://github.com/ehamerski/hello-world-atlas/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/ehamerski/hello-world-atlas/releases/tag/v1.0.0
