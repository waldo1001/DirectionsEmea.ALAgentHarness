---
bc-version: [all]
domain: style
keywords: [tableextension, naming, prefix, affix, field, procedure]
technologies: [al]
countries: [w1]
application-area: [all]
---

# New fields and procedures in a tableextension start with the configured affix

## Description

Every **new** field and every **new** procedure in a `tableextension` starts with the prefix
configured in `app/AppSourceCop.json` under `mandatoryAffixes`. For example, with the current
`DIR` affix, use `"DIR Preferred Carrier"` for a field and `DIRCheckPreferredCarrier()` for a
procedure. Do not add a `PTE` suffix.

Applies to tableextensions only. Not to base tables of the app, not to pages, page
extensions or codeunits, and not to existing fields you only modify. The extension object
itself is named with the affix as usual (for example, `"DIR Customer"`).

Check: every `field(<id>; "<name>"; ...)` and every `procedure` declared in a
`tableextension` starts with a configured mandatory affix (case-sensitive).

## Best Practice

With `DIR` in `mandatoryAffixes`, use `field(50100; "DIR Preferred Carrier"; Code[20])`
and `procedure DIRCheckPreferredCarrier()`. Captions stay clean
(`Caption = 'Preferred Carrier'`): the prefix is for developers, not for users.

See sample: [`tableextension-affix-prefix.good.al`](tableextension-affix-prefix.good.al).

## Anti Pattern

No configured prefix, a `PTE` suffix, or the wrong affix case. Without the prefix, the field
is no longer recognisable as an extension field and can collide with a field Microsoft adds
to the base table with the same name in a later version.

See sample: [`tableextension-affix-prefix.bad.al`](tableextension-affix-prefix.bad.al).