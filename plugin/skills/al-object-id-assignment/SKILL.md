---
name: al-object-id-assignment
description: 'Assign IDs BEFORE writing new AL artifacts: use the AL next-object-ID tool for objects, and explicitly developer-supplied IDs for fields and enum values. Use when: creating an AL object, adding a field or enum value, or removing an assigned artifact. Never invent an ID.'
---

# AL Object ID Assignment

Object IDs come from the AL extension's `al_getnextobjectid` tool. Field and enum-value
IDs must be explicitly supplied by the developer, including members of new tables and
enums. Never derive an ID from a range, the highest existing ID or a previous tool result.

**Local availability is not a shared reservation.** The tool scans the selected project's
syntax, not other branches, installed dependencies or extensions published to the sandbox.
Report relevant tool warnings and coordinate parallel work with the team.

## When to use

- Before creating an AL object, including extensions, stubs and test codeunits.
- Before adding a field or enum value.
- When removing an assigned artifact: update its entry in the spec.

An existing artifact keeps its ID when its implementation or name changes.

## Procedure

### 1. Identify the owning app and member IDs

List the artifacts and their owning project (`app/` or `test/`). Read its `app.json`
for range validation; never use the range to choose an object ID yourself.

For each new field or enum value, obtain the exact ID from the developer, with its
owning table or enum and app. An explicit mapping in the approved spec counts; a guessed
number in a draft does not. Ask for all missing member IDs in one round before writing.
As a subagent without user interaction, stop and return the missing mappings to the
orchestrator instead of guessing.

### 2. Discover the AL tool

Use the session's tool discovery to find `al_getnextobjectid` (AL Language extension in
VS Code, or the AL MCP server via `al launchmcpserver` in other hosts). Read its current
schema rather than assuming parameters or capabilities.

No tool, unsupported object type, failed call or exhausted range: stop, report the error,
and ask the developer to enable the AL tools, load the owning project or resolve the
range issue. Never fall back to a script or a hand-picked object ID.

### 3. Request and save one object at a time

Call the tool for the object's type with `count: 1` and an explicit `projectPath` in the
owning app. Check the call succeeded and returned an ID inside that app's `idRanges`.
Surface relevant warnings; do not use partial results from an unsuccessful call.

Check that no object of the same type and ID is already declared in the owning app.
Then **write and save that object before requesting another ID**. An approved stub is
enough at this stage; it keeps its ID when implemented. Consecutive calls without saving
can return the same ID. Never reuse or increment the result for another object.

If the ID is already declared, stop and report the project/tool mismatch; do not keep
requesting IDs until one looks free.

### 4. Validate developer-supplied member IDs (before saving members)

Before writing a field or enum value, check its ID against the owning table/enum,
including local extensions and available dependency symbols. Extension field/value IDs
must also be inside the extending app's `idRanges`. Members of a new table or enum are
scoped to that object and do not have to be inside the object-ID range.

Missing developer mapping, conflicting ID or unavailable symbols needed to check the
target: stop and report what is missing. Never substitute another number yourself.

### 5. Record assignments and removals

Record each assignment in the spec's `## Assigned IDs` table, including the app, scope
and source evidence: the successful tool result for an object, or the developer's
explicit decision for a field/value. Identify members with their parent table/enum,
so equal numbers in different scopes are not mistaken for duplicates.

When an artifact is dropped or reverted, remove its assignment row and report it.
There is no remote reservation to release. Do not renumber remaining artifacts.

### 6. Report

```text
ID assignment
  Table    "DIR Carrier Rating"        -> <tool result>   (app, al_getnextobjectid)
  field    "DIR Preferred Carrier"     -> <developer ID>  (app, Table 18 "Customer")
  Codeunit "DIR Carrier Tests"         -> <tool result>   (test, al_getnextobjectid)
  Removed: <artifact or none>
  Availability: local project only; no shared reservation
```

## Never

- Never put a guessed numeric ID in code or a spec. New object IDs stay `<AL tool>`
  until implementation; member IDs stay `<developer-provided>` until explicitly supplied.
- Never treat a green build or an assignment table as proof of availability on another
  branch or in the sandbox. Report that limitation.

## Related

- `al-build-validation` - run after the artifact is written.
- `.mcp.json` - registers the AL MCP server for hosts without built-in AL tools.
- `specs/TEMPLATE.md` - the `## Assigned IDs` table checked by `/done`.
