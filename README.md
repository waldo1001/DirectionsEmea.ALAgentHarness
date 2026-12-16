# AL Agent Harness

## Note de relase

04/12/2026 : suppression dépendances bc-observatory@bc-observatory dans plugin.json

## Installer plugin annexe

### BCQuality (bcobservability -optionnel-)

[microsoft/BCQuality: Quality skills and knowledge for Business Central development. The shared bar for humans and agents alike.](https://github.com/microsoft/bcquality)

Dans VS Code / Terminal :

```
copilot plugin install microsoft/BCQuality
copilot plugin list
```

### BCobservability as MCP

[waldo1001/waldo.BCObservatory: BC Observatory: an agent-first, cross-referenced knowledge base of Microsoft Dynamics 365 Business Central (docs, code, guidelines, videos, blogs)](https://github.com/waldo1001/waldo.BCObservatory)

**En tant que Plugin :**

Dans VS Code / Terminal :

```shell
copilot plugin install waldo1001/waldo.BCObservatory:plugin       # the same plugin in GitHub Copilot CLI
```

**En tant que MCP :**

[MCP BC Observatory](https://waldo1001.github.io/waldo.BCObservatory/mcp/#install-vscode)

## Installation "AL Agent Harness" en tant que plugin

1. Dans VS Code.
2. Recherche la commande (Ctrl + Shift + P) : *Chat: Install Plugin from Source*
3. Saisis l'adresse du dépôt GitHub contenant le plugin : *https://github.com/talent-bs/ALAgentHarness*
4. Valide l'installation.

*Vérifier que le pugin est installé*
![1796377236425](image/README/1796377236425.png)

*et activé*

![1796379023595](image/README/1796379023595.png)

## Mettre à jour le plugin

Pensez à mettre réguliérement le plugin pour avoir les dernières modifications.

1. Dans VS Code.
2. Lance la commande (Ctrl + Shift + P)  : *Chat : update plugins*

## Organisation de votre dépôt AL

## Architecture du dépôt Business Central

```text
/
+-- .azuredevops/
   +-- ci/
       +-- build.yml
       +-- renew-container.yml
+-- docs/
   +-- specs/
+-- app/
   +-- src/
   +-- app.json
+-- test/
   +-- src/
   +-- app.json
+-- rules/
+-- .gitignore
```

## Exemple d'utilisation

### Rédiger les spécifications (Exemple 1)

![1796379488149](image/README/1796379488149.png)

![1796379833640](image/README/1796379833640.png)

### Développer des tests (exemple 2)

*(Session Cost : 107.1 Credits)*

(Duration : 1 h)

#### **al-spec**

![1797415095186](image/README/1797415095186.png)

![1797415305289](image/README/1797415305289.png)

#### al-coder

![1797415325272](image/README/1797415325272.png)

![1797415258395](image/README/1797415258395.png)

#### Test dans Business Central - AL Test Tool

![1797415484777](image/README/1797415484777.png)

### Enfreindre les règles

Si pour un projet, vous souhaitez mettre en place des règles spécifiques,
Alors ajouter dans le dossier /rules  les règles spécifiques.

- myCustomRule.md
- myCustomRule.good.al
- myCustomRule.bad.al

### Other information from fork - to review

A harness for coding agents working on Business Central AL. Clone it, use it Monday.

An agent without a harness writes decent AL - and nothing checks any of it. It picks its own
object IDs without checking availability, decides the design without asking, never compiles and never runs
its tests. The model is fine. It just has no idea what we consider done. A harness tells it: the always-on file,
the guardrails, the skills it loads on demand, the agents that run your process, and a
definition of done a machine can check.

This repo was built live at Directions EMEA 2026 ("Stop Inventing Your Own Way .. Let's Build
the AL Agent Harness Together"). It is what works for us, not The Truth. Take what you
believe in, delete the rest.

## What is in here

Three parts, one commit per step, a branch and a tag per step.

| Part | Step | Branch / tag                        | Adds                                                                                                                                        |
| ---- | ---- | ----------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| A    | 00   | `step-00-intro`                   | the sample app, the test app, VS Code config. No harness.                                                                                   |
| A    | 01   | `step-01-instructions`            | `AGENTS.md` (+ a thin `CLAUDE.md`), the Never-list, a permission deny list, a hook that blocks hardcoded UI text                        |
| A    | 02a  | `step-02a-objectid-regex`         | a first skill: a regex "ID oracle" script - the joke                                                                                        |
| A    | 02b  | `step-02b-objectid-al-tool`       | the same skill on the AL extension's `al_getnextobjectid` (and its limitation)                                                            |
| A    | 03   | `step-03-objectid-mcp`            | AL MCP workflow: save each object before requesting the next ID; developer supplies field/enum-value IDs                                    |
| A    | 04   | `step-04-agents-build-validation` | build validation skill (build, diagnose, fix) + the `al-build-fixer` agent                                                                |
| A    | 05   | `step-05-knowledge`               | BC knowledge: the BC Observatory plugin (Observatory, Code Atlas, Learn), BCQuality, the `al-lookup` agent                                |
| B    | 06   | `step-06-specs`                   | `specs/`, the interactive `al-spec` agent, `/spec`                                                                                    |
| B    | 07   | `step-07-coding`                  | the `al-coder` agent (subagent, applies BCQuality)                                                                                        |
| B    | 08   | `step-08-dod`                     | `DEFINITION-OF-DONE.md`, `/done`, the `al-reviewer` agent                                                                             |
| C    | 09   | `step-09-company-rules`           | `rules/` (example rules from one partner) + company rules skill                                                                           |
| C    | 10   | `step-10-sdd`                     | the `al-sdd` agent (spec -> test -> RED -> business logic -> GREEN -> mutation -> RED -> GREEN), DoD with tests run, `/pr`, chat export |
| C    | 11   | `step-11-plugin`                  | the whole harness as a Claude Code plugin (`plugin/` + `.claude-plugin/marketplace.json`)                                               |

- **Part A - what every BC dev needs.** No opinions. Object IDs, a green build, BC knowledge.
- **Part B - the process.** Spec, code, done. Opinionated, but partner-neutral.
- **Part C - make it yours.** Your company rules, your tooling, your plugin. This is the part
  that should never be generic.

`main` is the final state (step 11). Prefer a plugin over a clone?

```bash
claude plugin marketplace add waldo1001/waldo.BCObservatory
claude plugin marketplace add waldo1001/DirectionsEmea.ALAgentHarness
claude plugin install al-agent-harness@al-agent-harness   # brings bc-observatory along
```

## Prerequisites

| What                            | Why                                                      | Install                                                                                                     |
| ------------------------------- | -------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- |
| Claude Code                     | the agent host this repo is built for                    | [https://claude.com/claude-code](https://claude.com/claude-code) (Copilot: see `docs/PORTING.md`)            |
| VS Code + AL Language extension | editing, F5, symbols                                     | Marketplace:`ms-dynamics-smb.al`                                                                          |
| Node.js 20+                     | the hook script,`npx` MCP servers                      | [https://nodejs.org](https://nodejs.org)                                                                       |
| `al` CLI                      | build fallback, AL MCP server, test runs                 | `dotnet tool install --global microsoft.dynamics.businesscentral.development.tools --prerelease`          |
| BCQuality                       | curated BC/AL knowledge and the `al-code-review` skill | in Claude Code:`/plugin marketplace add microsoft/BCQuality` then `/plugin install bcquality@bcquality` |
| A BC SaaS sandbox               | publishing and running tests                             | fill `environmentName` in `.vscode/launch.json`                                                         |
| GitHub CLI                      | `/pr` opens the pull request                           | [https://cli.github.com](https://cli.github.com), then `gh auth login`                                       |

## Clone it

Object IDs use `al_getnextobjectid` from the AL extension (or the AL MCP server).
Save each new object before requesting another ID: the tool does not reserve IDs.
It checks the local project only, not other branches or deployed extensions.
The developer explicitly supplies IDs for every new field and enum value; the spec
records their app, parent table/enum and source decision before approval. Missing IDs
block implementation rather than being guessed.

```bash
git clone <this repo> al-agent-harness
cd al-agent-harness
git fetch --all --tags
claude            # approve the project MCP servers when asked
```

## Demo it

`demo.sh` walks the steps so nobody types branch names on stage.

```bash
./demo.sh list        # all steps, current one marked
./demo.sh goto 00     # start at the empty repo
./demo.sh next        # one step forward (prints the step title)
./demo.sh prev        # one step back
./demo.sh reset       # stash local edits (recoverable) and go back to step 00
```

The carrier task used in both demo runs is in `docs/TASK.md`. The full talk flow is in
`docs/DEMO-FLOW.md`.

## Make it yours

1. Change the affix in `app/AppSourceCop.json` and the ranges in each app's `app.json`
   (or point the harness at your own app folders and delete `app/` and `test/`).
2. Empty `rules/` and write your own rules: one short article plus a `.good.al` and a
   `.bad.al` per rule. The company rules skill and `/done` pick them up automatically.
3. Read `AGENTS.md` and delete every line you do not believe in. Keep it short.
4. Replace `/pr` with whatever talks to your shop (GitHub, Azure DevOps, Jira, ...).
5. Switching tools is mechanical: `AGENTS.md`, `rules/`, `specs/` and the skills are shared
   markdown. Only agents, commands, MCP config and hooks are tool-specific. See
   `docs/PORTING.md`.
