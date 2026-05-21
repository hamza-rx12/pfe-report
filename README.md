# PFE Report — From UiPath RPA to Autonomous AI Agents

LaTeX source for an end-of-studies project report (*Projet de Fin d'Études*, PFE),
submitted for the **State Engineering degree** (*Ingénieur d'État*) at ENSAH.

**Title:** *From UiPath RPA to Autonomous AI Agents: Design and Implementation of a
Containerised Browser Agent for Enterprise Workflow Automation.*

---

## 1. Subject

The report documents the **App Layer** of a migration that replaces a UiPath
Robotic Process Automation estate with autonomous AI agents. The migration is
organised into three layers:

- a **Business Layer** — error-handling and email-driven processes;
- an **App Layer** — the browser-driving execution engine *(the subject of this report)*;
- an **OS Layer** — system-level remediation.

The App Layer is delivered as **brag**, a production-grade, containerised browser
agent that drives a real browser through its accessibility tree. It has two
execution paths — an LLM-driven agent loop for unknown workflows, and
deterministic replay of agent-authored **Domain Skill Manifests (DSM)** for known
ones — exposes an **Agent-to-Agent (A2A)** protocol surface, and ships with
**brag-ui**, a SvelteKit observability console.

Source code being documented (not part of this repo):
`~/Git/brag` and `~/Git/brag-ui`.

## 2. Academic context

| | |
|---|---|
| School | École Nationale des Sciences Appliquées d'Al-Hoceima (ENSAH) |
| University | Université Abdelmalek Essaâdi |
| Degree | Engineering degree — *Ingénieur d'État* |
| Specialisation | *Ingénierie des Données* (Data Engineering) |
| Host company | Neo Tech IT — Casablanca |
| Client | Orange |
| Academic supervisor | Dr. Achraf Boumhidi |
| Company supervisor | Mr. Fayçal Benhayoun |
| Internship period | 2 February – 30 July 2026 |
| Academic year | 2025/2026 |

All of the above lives in `metadata.tex` — a single source of truth that feeds the
title page and PDF metadata. Fields not yet confirmed (defense date, jury) are
marked `[CONFIRM: ...]`.

## 3. School formatting rules

- Length: **60–80 pages**.
- Body font: Times New Roman — set as TeX Gyre Termes — **12 pt**.
- Line spacing: **1.5** (lists and reference tables are single-spaced).
- Line width: **16 cm**.
- Citations: **numbered `[n]`**, in citation order.

Reference material from the school is kept in `data/` (see §8): `Guide PFE_2026.pdf`,
`Consignes.pdf`, and `modele_pfe.*`. A validated report from a previous year in the
same field is `data/pfe_model.pdf`.

## 4. Repository layout

```
main.tex              entry point — XeLaTeX, report class, 12pt
metadata.tex          cover-page / metadata fields (single source of truth)
latexmkrc             latexmk configuration
Makefile Dockerfile   Dockerised build
preamble/
  packages.tex        package set
  style.tex           visual style — headings, accent colour, custom commands
  acronyms.tex        abbreviations (\gls / \newacronym)
  todos.tex           TODO marker commands
front/
  titlepage.tex dedication.tex acknowledgments.tex
  abstract_en.tex abstract_fr.tex   (English abstract + French résumé)
  lists.tex           ToC, lists of figures/tables, abbreviations, TODOs
chapters/
  00_introduction.tex
  01_company.tex          Host Company
  02_project.tex          Project Description
  03_state_of_art.tex     State of the Art
  04_design.tex           Design
  05_implementation.tex   Implementation
  06_results.tex          Results and Analysis
  07_conclusion.tex       Conclusion and Perspectives
back/
  annexes.tex bibliography.tex
refs/references.bib   bibliography — grows as sources are cited
assets/               figures, diagrams, logos, code listings
data/                 private source material — git-ignored (see §8)
build/                compiler output — git-ignored
```

## 5. Building the PDF

The report is **always built inside Docker** so that no TeX distribution is
installed on the host. The engine is **XeLaTeX**, driven by `latexmk`, with
`biber` for the bibliography.

```sh
make image    # one-time: build the Docker image
make pdf      # compile build/main.pdf
make watch    # rebuild automatically on file changes
make clean    # remove build artifacts
make todos    # count outstanding TODO markers per file
make wc       # approximate word / page count per chapter
make shell    # open a shell inside the build container
```

## 6. Working conventions

These are the standing instructions for writing and maintaining the report.

- **Language.** The report is in **English**. French is kept only for recognised
  institutional terms (*Ingénieur d'État*, *Projet de Fin d'Études*, the
  university and school names, the *pôle* division names) or where an English
  term would be ambiguous.
- **Content quality.** Content must be **engineer-grade** — the depth and rigour
  expected of a near-graduation engineer. No filler; richer does not mean more
  complicated.
- **Cite real sources.** Whenever the report discusses a tool, protocol, or
  concept, look up its real documentation or paper and add it to
  `refs/references.bib`. Do not cite from memory.
- **No fabrication.** Facts about the host company, the client, the supervisors,
  and the project must be real. When a fact is missing, flag it with a TODO
  marker or ask — never guess.
- **Modular structure.** One file per chapter; front/back matter split out;
  assets under `assets/`; private source material under the git-ignored `data/`.
- **TODO-driven workflow.** Draft chapters with TODO markers and knock them down
  as prose, figures, references, and measurements come in (see §7).
- **Dockerised build.** Never install a TeX distribution on the host.
- **Title page.** Follows the school's official model (`data/modele_pfe.*`).
- **Commits.** Commit messages do **not** carry a `Co-Authored-By` trailer.

## 7. TODO workflow

Chapters are drafted with categorised markers (defined in `preamble/todos.tex`);
all of them are collected by `\listoftodos`.

| Command | Kind | Use |
|---|---|---|
| `\twrite{...}` | prose to write | yellow, inline |
| `\tfig{...}`   | figure to add | blue, margin |
| `\tref{...}`   | reference to cite | red, margin |
| `\tdata{...}`  | measurement / value to fill | green, margin |
| `\trev{...}`   | passage to review | orange, inline |

Run `make todos` to see how many remain. Remove all markers before final
submission.

## 8. Source material (`data/`, git-ignored)

The `data/` folder holds private inputs that must not be committed:

- `brag — Project Progress Report.pdf` — technical material on the brag project.
- `Compte_Rendu_Migration_RPA_vers_AgentAI.*` — migration notes.
- `Guide PFE_2026.pdf`, `Consignes.pdf` — the school's official rules.
- `modele_pfe.*` — the school's title-page / report model.
- `pfe_model.pdf`, `Rapportpfe_Reda_Mountassir*.pdf`, `pfe-5.pdf` — validated
  reports from previous years, used as calibration references.

## 9. Design system

A single accent colour ties the document together — defined in `preamble/style.tex`:

- `accent` — deep navy `#1F3B5C`; `accentsoft` — light tint `#EEF1F6`.
- **Number-led chapter openers:** a filled accent square with the chapter number,
  a `CHAPTER` label, the title, and an accent rule.
- Accent-coloured section headings, running-header rule, and title-page accents.
- A flat accent panel closes each chapter (`\chapterconclusion`).

Custom commands:

- `\chapterintro{...}` — chapter overview, set under the opener rule.
- `\chapterconclusion{...}` — closing summary panel.
- `\smartfigure{path}{width}{caption}{label}` — includes the image if it exists,
  otherwise draws a labelled placeholder box so the document still compiles.
