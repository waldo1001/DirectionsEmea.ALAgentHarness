---
name: definition-of-done
description: 'Check a change against DEFINITION-OF-DONE.md mechanically: every line gets a command or tool call as evidence, then one word, done or not done. Use when: /done, "is it done?", "can I open a PR?", before handing work to review, after the al-coder agent finishes. Never fixes: reports. D8 publishes to the sandbox and runs the tests, nothing else changes.'
---

# Definition of Done

Run every line of the project's `DEFINITION-OF-DONE.md` (none in the project: the plugin's
`templates/DEFINITION-OF-DONE.md`, path given at session start) and show the evidence. A line without evidence is
red. You report; you do not fix (fixing is the `al-coder` agent's job or the developer's).

## When to use

- `/done`, "is it done?", "ready for a PR?".
- After the `al-coder` agent hands off, and again after every fix.

## Procedure

### 0. Scope

- `BASE` = the base the user gives, else `git merge-base HEAD main`.
- Changed files = `git diff --name-only $BASE` plus `git ls-files --others --exclude-standard`.
- The spec = the path the user gives, else the `specs/*.md` among the changed files. None or
  several: D5 is red and says so.
- Changed AL = changed files ending in `.al`, excluding `*.good.al` / `*.bad.al`.

### 1. D1 - build green

Follow `al-build-validation` on `app/` then `test/`. Green = zero errors in both. Paste its
report line.

### 2. D2 - every new ID assigned and checked

1. New declarations in changed AL: object lines
   `^\s*(table|tableextension|page|pageextension|codeunit|report|reportextension|enum|enumextension|query|xmlport|permissionset|permissionsetextension)\s+(\d+)`
   and field/value lines `^\s*(field|value)\s*\(\s*(\d+)\s*;` that are added since `BASE`
   (`git diff $BASE -- <file>` for tracked files, the whole file for untracked ones).
   Compare with the base declaration: an unchanged ID on an edited or renamed artifact
   is not a new assignment.
2. Each new declaration must match a row in the spec's `## Assigned IDs`, including app
   and scope. Object rows need source evidence from a successful AL next-object-ID tool
   result; field/value rows need the developer's explicit ID decision. A missing source
   is red, not assumed.
3. Object IDs and fields/values added through extensions must fall inside the owning
   app's `idRanges`. Fields of a new table and values of a new enum are scoped to that
   object, not its object-ID range.
4. Check object (type, ID) uniqueness across the owning app. For fields/values, check
   (parent table/enum, ID) across the base object, local extensions and available dependency
   symbols. Missing symbols needed for that check make D2 red.
5. These are local checks only, not a shared reservation or proof of sandbox availability.
   Include that limitation and any relevant tool warnings in the evidence.

Evidence: a table with ID, type, app/scope, file, source evidence, in range yes/no/N/A,
and duplicate check result.

### 3. D3 - no literal UI text

```bash
grep -niE "\b(Error|Message|Confirm)\s*\(\s*(StrSubstNo\s*\(\s*)?'" <changed AL files>
```

Zero hits = green. Every hit is listed as `file:line`.

### 4. D4 - nothing outside the scope

Every changed file must start with `app/` or `test/`, or be the spec itself, or
`specs/README.md` (the spec index). List every other path. (Build output and `.alpackages/` are git-ignored and never show up.)

### 5. D5 - the spec

The spec file exists, its frontmatter has `status: implemented`, `## Open questions` is empty
(or "none"), and `## Assigned IDs` has rows when D2 found new declarations.

### 6. D6 - tests

Only when changed AL in `app/` declares a codeunit, or adds a procedure or event subscriber to
one. Then: a changed file in `test/` with `Subtype = Test` and `[Test]` methods, and every test
name from the spec's `## Tests` table appears as a procedure there. Not applicable = green,
with the reason.

### 7. D7 - company rules

Follow the `company-rules` skill in checking mode on the changed AL. Every rule file in
`rules/` gets its own line: PASS, FAIL or N/A. Any FAIL makes D7 red. A rule added a minute
ago shows up here without any other change.

### 8. D8 - tests ran and passed

1. Find the spec's test codeunit (D6) and its ID.
2. A test run of that codeunit **in this session, after the last change to a `.al` file**
   (for example the final GREEN of the `al-sdd` agent) counts: quote its result.
3. Otherwise run it now: build (D1 already did), publish `app/` then `test/` to the sandbox
   in `.vscode/launch.json` (`al_publish`), then run the codeunit with the first runner the
   session exposes: the built-in `runTests` tool (VS Code), `al_run_tests` (AL MCP server),
   or `al runtests <id> --project test --environmentname <name> --environmenttype Sandbox`.
4. Green = every test named in the spec's `## Tests` ran and passed. A test that did not run
   is red, not skipped.

No sandbox configured or no runner: D8 is red with the reason. Never mark it green on a
build alone.

### 9. Report

```
Definition of Done - specs/<feature>.md   base <short sha>   files <n>
  [x] D1 build green          app 0 errors / test 0 errors (al_build)
  [x] D2 IDs assigned         5 of 5 in Assigned IDs, sources verified, ranges/scopes valid, no local duplicates
  [ ] D3 no literal UI text   app/src/DIRCarrierCheck.Codeunit.al:14  Error('No carrier')
  [x] D4 scope                9 files, all under app/ test/ specs/preferred-carrier.md
  [x] D5 spec                 implemented, 0 open questions
  [x] D6 tests                DIRCarrierTests.Codeunit.al: 3 of 3 spec tests present
  [x] D7 company rules        5 rules: 4 PASS, 1 N/A
         PASS tableextension-pte-suffix   DIRCustomer.TableExt.al:5
         ...
  [x] D8 tests ran            3 of 3 passed, al_run_tests on codeunit 80100 after publish
Verdict: NOT DONE (1 red: D3)
```

Every line carries its evidence. The verdict is one word, **DONE** or **NOT DONE**, and lists
the red lines. Nothing is "mostly done".

## Never

- Never mark a line green without having run its check in this session.
- Never fix while checking. Report, then the developer decides who fixes.
- Never report a test result you did not get from a runner in this session.

## Related

- `al-build-validation` - D1.
- `al-object-id-assignment` - fills the `## Assigned IDs` table D2 compares against.
- `company-rules` - D7.
- `al-reviewer` agent - the judgment calls this checklist deliberately leaves out.