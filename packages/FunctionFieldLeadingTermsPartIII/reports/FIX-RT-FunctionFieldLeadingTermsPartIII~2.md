# FIX-RT-FunctionFieldLeadingTermsPartIII~2

Both red-team passes (~2a and ~2b) accept the roadmap and report no finding (no P1, no P2). ~2a lists
one small correction (C01). ~2b lists no small correction and no format note. C01 has its own section
below. Only the References entry for KT03 and the KT03 `locator` in `sources.toml` changed.

## RT-FunctionFieldLeadingTermsPartIII~2a/C01 (small correction) — applied

References, KT03: "the main theorem of Chapter I, p. 541, as OAI26TCD cites it" → "p. 541 (and pp. 537,
541 for the conditional theorem in general), as OAI26TCD cites it". `sources.toml` locator:
"the main theorem of Chapter I, stated in the introduction (p. 541)" → "p. 541; pp. 537, 541 (the pages
OAI26TCD cites, in its §1.1 and §13.2)".

## Evidence for the item above

OAI26TCD gives page numbers only, "[39, p. 541]" in §1.1 (OAI26TCD line 50) and "[39,
pp. 537, 541]" in §13.2 (lines 3135–3136). Neither "main theorem" nor "Chapter I" occurs in it next to
[39]. KT03 was not read (it is paywalled and recorded as uncertified), so the old description of p. 541
rested on no text that was opened. Pattern search: "Chapter I" and "main theorem" occur nowhere else in
the README, in `Suggested.lean` or in the unit `additions/dwork-trace-laurent-windows.md`. The
Provenance section (README, "This is the section on the manuscript …") already cites the pages only,
and the new entry agrees with it.

## Other remarks of the reviews

- "For the human reviewers" in both passes (licence of the restated OAI26lib declarations, the
  licence class of the OpenAI sources, the untested OAI26lib files): these list no finding, and
  nothing changed for them.
- Both passes say that two corrections from an earlier package round, which that round marked not
  actionable, are still not actionable: the citation of §RD.6.100 by its layer, and the unsigned
  AbelianDualityAndLiftingPartII ids. Neither is raised, and nothing changed.

## Checks

**Elaboration.** I ran `lake env lean packages/FunctionFieldLeadingTermsPartIII/Suggested.lean` from
the content checkout. It gave two warnings `declaration uses 'sorry'`, at line 59
(`dwork_trace_formula_window`) and line 90 (`readouts_at_every_prime`), and no errors. The file is
unchanged in this round.

**Elaborated signatures.** I put `#check @name` for all four declarations (`windowMatrix`,
`dwork_trace_formula_window`, `Readout`, `readouts_at_every_prime`) into one scratch file and
elaborated it once. Each type is the same as the one recorded for the head, with every binder in its
own signature, and each matches README 2.6(a), 3.9(b) and 3.9(e). Nothing changed.

**Dependency check** (final text):

    depcheck: 168 roadmaps, 1162 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check** (final text):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 8ed44a0); NeronModelsAndHeightsPartII (#9835 at 0cb9f20); CrystalsAndSyntomicWindows (#9840 at d3b83dd); AbelianDualityOnTori (#9832 at 63da615); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 123463e); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (#9849 at 435acd9); FunctionFieldLeadingTermsPartII (#9869 at 26b8165); FunctionFieldLeadingTermsPartIV (#9893 at 0c284aa); CrystalsAndSyntomicWindowsPartIII (#9802 at 4dbecf5)
    sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Moved supplier heads.** Three heads moved after the reviews read them:
NeronModelsAndHeightsPartII (6b51b47 → 0cb9f20), FunctionFieldLeadingTermsPartIV (ba41abd → 0c284aa)
and CrystalsAndSyntomicWindowsPartIII (5628443 → 4dbecf5). For each, `git diff --stat <old> HEAD` over
the roadmap's own folder is empty: the new commits are merges of main and changes to other folders.
So every section cited from them still says what the reviews checked.

**Adversarial pass** (the one changed statement; no mathematics changed):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| References, KT03: OAI26TCD cites p. 541 and pp. 537, 541 | OAI26TCD §1.1 (line 50), §13.2 (lines 3135–3136), reference [39] (lines 3845–3846) | §1.1: "[39, p. 541]"; §13.2: "[39, pp. 537, 541]"; [39] is Invent. Math. 153 (2003), 537–592; "main theorem" and "Chapter I" occur 0 times next to [39] | new wording matches the source; old wording did not | the entry and the `locator` changed |
| Provenance section, the same pages | README Provenance against the new entry | both give p. 541 for §1.1 and pp. 537, 541 for §13.2 | consistent | none |

## Beyond the filed text

Nothing added in this round.

## Doubts about the filed text

None.

## Notes for the maintainer

- KT03 is the family's shared key. The manifests of DivisorClassesOnSurfacesOverFiniteFields and
  FunctionFieldLeadingTermsPartIV on the board still have the locator "the main theorem of Chapter I
  …" for KT03, which OAI26TCD does not support either. They are outside this package and were not
  edited.
- No Lean name, section id or heading changed, so no other roadmap is affected.
- Ownership against open pull requests: no ownership changed in this round, so I made no new search.

## Filed text

none touched (the change is to the References entry and the manifest locator of KT03; the new
wording agrees with the page citations "[39, p. 541]" and "[39, pp. 537, 541]" of filed §11, which the
Provenance section carries unchanged)
