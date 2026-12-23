# FIX-DESIGN-PressureLawsAndTaggedPacketsPartVII~3

The review `REV-DESIGN-PressureLawsAndTaggedPacketsPartVII~2` lists two findings, F01 and F02, which its summary also calls R01 and R02. It also lists one small correction, C01. Both findings are correct and are applied. C01 is also correct and applied. Files changed: `design/README.md` and `design/plan.json`. `sources.toml` is unchanged, since no source was added or dropped.

## F01 (P2) — applied

1.1, Check "Why t = 1/2". Old: "a < lo(r) no longer forces b > hi(r)". New: this implication fails for t > 1/2, and for t < 1/2 the other one fails (a > hi(r) no longer forces b < lo(r)). Added the worked case d = (0.4, 0.1), a = 0.6, b = 0.4.

## F02 (P2) — applied

Bound is now cited from PressureLawsAndTaggedPacketsPartVI §3.11. The Conventions say "is that of …PartVI §3.11" and keep the witness. Scope moves Bound from owned to cited ("widths and Bound"). The contract drops "named … here". The Conventions' Part VI list and the plan's Part VI supplier entry add Bound.

## Evidence for F01 and F02

- **F01.** Here r = r_p > 0 and a + b = r.
  - Case a < lo(r): then b > r − (t − η)r = (1 − t + η)r. This is at least (t + η)r = hi(r) exactly when t ≤ 1/2.
  - Case a > hi(r): then b < (1 − t − η)r. This is at most (t − η)r = lo(r) exactly when t ≥ 1/2.
  - At d = (0.4, 0.1), which is a knife (0 < 0.1 < 0.4, 0.5 < 1), with r = 1: lo = 0.3 and hi = 0.5. a = 0.2 gives b = 0.8 > 0.5, so the first implication still holds. a = 0.6 gives b = 0.4 ∈ [0.3, 0.5]. Then select(x, y) = s_p(xy), as x has rate above hi, so the tie is −select(y, x), and no rate law fixes select(y, x).
  - Statement 1.1(c) and its route (t = 1/2, where both implications hold) are unchanged. No other sentence of the README or the plan states either implication off t = 1/2. I searched for "2tr", "Off t", "t < 1/2", "t > 1/2" and "no longer forces".
- **F02.** Part VI's design was accepted on the board. It is at `packages/PressureLawsAndTaggedPacketsPartVI/design/README.md` on the board's main branch, and Part VI is in the board-main merge order (line 567, before this roadmap's place).
  - Its §3.11 opens: "A constant c ∈ K is *bounded by b in z*, Bound(z, b, c), if c is admissible in z and abs(σ(c)) ≤ e^b at every active σ".
  - Its Conventions say "3.11 names Bound", and its Scope owns "Width and Bound with their laws … (3.11)".
  - The same sentences are at the head of its package pull request (head 58cfae5, §3.11 and Scope).
  - The two definitions agree word for word in content, so no statement or Check here changes.
  - Under the brief's rule, the owner earlier in the merge order keeps the object.
- **Filed text.** The filed (R5) stands under "Recalled from Part VI (stated there …)". It gave this roadmap the name only because Part VI's filed §11(a) stated the condition in words. Carrying it as a citation of the owner keeps it carried. The pointer '"(R5)" for the name Bound means the bullet on Bound below' (Conventions, Numbering) still holds: the bullet is there, now as a citation.

## Pattern repairs (other places changed)

- **F02, beyond the three places the review named:**
  - The Conventions list "What is taken from Part VI": "§3.11(a): widths and their laws" → "§3.11 and its clause (a): widths, Bound and their laws".
  - Downstream consumers, the Part IX and Part X lines: "the name Bound (Conventions)" and "the name Bound" → "the name Bound as the Conventions cite it". The lines therefore no longer present Bound as this roadmap's own.
  - These lines do not name Part VI. Naming a supplier in the consumers list could make the dependency check read a back-edge.
  - Part IX's package already cites Part VI 3.11(a) for this condition ("z-bounded by a"). Its filed text cites "Bound(z, a, c) of Part VII (R5)", and the Conventions bullet still answers that citation.
  - The plan's consumer entries name "Bound" as a word only. As the review advised, they are left unchanged.
- **F01.** The README has no other place, as the search above shows. In plan.json, the test entry "why t = 1/2" of 1.1(c) now carries both cases.

## Small corrections

- **C01, applied.** The Conventions bullet "Modes, widths and Bound" now says the following.
  - PressureLawsAndTaggedPacketsPartV defines modes for a number field.
  - For a field that is not a number field (Layers 1–3 allow any field), modes are read as in PressureLawsAndTaggedPacketsPartVI §3.11: O_K is the integral closure of ℤ in K, and the active embeddings are ring maps K → ℂ, of which a field of positive characteristic has none.
  - Evidence: Part V §4.8(b) at its accepted design opens "A *mode* of a number field K". Part VI §3.11 reads these definitions "for any field K, … with O_K the integral closure of ℤ in K". Part VI's package keeps this reading in §3.11 under "Modes of a field", and its Conventions bullet "Fields" says that Arch K is empty in positive characteristic.
  - Pattern: the clause is in the global Conventions, so it covers every section that takes a mode over a general field, namely 1.4, 2.7 and 3.10(a)–(b). Layer 4 assumes a number field throughout.

## Questions for the author (answered, no finding)

- **Part V's line "PressureLawsAndTaggedPacketsPartVII uses 2.3, 2.4, 2.5 and 4.8".** No use of Part V 2.5 (the germ stage) is intended here.
  - No Needs line, route or contract of this roadmap cites it, and the Conventions say that no ultrafilter enters.
  - The filed text names "Part V §5" only in a parenthetical remark about where the gate step evaluates its watches, not as a need.
  - The line belongs to Part V. Correcting it to "2.3, 2.4 and 4.8" is outside this package (see Notes for the maintainer).

## Checks run

Dependency check (the command of the brief), exit 0:

```
candidate: PressureLawsAndTaggedPacketsPartVII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
depcheck: 96 roadmaps, 413 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The unedited head gives the same 96 roadmaps and 413 edges. One earlier run printed 94/405 while the open-pull-request index was changing; a rerun gave 96/413. The branch's `merge-order/ORDER.txt` does not list Parts V and VI yet, so the check places this roadmap after PressureLawsAndTaggedPackets. I also ran it against a scratch copy of the board-main ORDER, which lists Parts V and VI at lines 566–567. It printed "checked as if placed after PressureLawsAndTaggedPacketsPartVI" and "depcheck: 96 roadmaps, 416 edges, 0 problem(s)": no UPWARD and no CYCLE line.

Section check (the command of the brief), exit 1. Its two summary lines, verbatim:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 41 finding(s) against 776e4eae2b71 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 41 findings have the form `UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVII/README.md:<line>: PressureLawsAndTaggedPacketsPartV(I) §x.y: no roadmap has that name`. They are 13 citations of Part V and 28 of Part VI, on lines 73 (4), 103 (4), 121 (5), 137 (4), 184 (2), 215 (3), 234 (4), 275 (3), 302 (3), 324 (4), 366 (4) and 393 (1). These are the same 41 lines as in the last round: the first round's F01, settled. They disappear once Parts V and VI are on the content repository. The edits add no Needs citation; the new citations of Part VI §3.11 are in the Conventions, Scope and the contracts. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Plan validator (`design.validate_plan`): `[]`. Design summary: "4 layers, 12 targets, 34 tests, 0 gaps", the same as before. plan.json was rewritten in its own format (indent 1, no trailing newline), and the round trip was checked before editing.

No Lean file exists at the design stage, so nothing was elaborated and no `#check` was run.

## Adversarial pass (every statement added or changed)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Check "Why t = 1/2": first implication fails exactly for t > 1/2 (F01) | η = 0.1, r = 1; t = 0.5, 0.6, 0.4, 0.8 | 1 − t + η vs hi: 0.6 = 0.6; 0.5 < 0.7; 0.7 ≥ 0.5; 0.3 < 0.9. t = 0.6, a = 0.4: b = 0.6 ∈ [0.5, 0.7]. t = 0.8, a = 0.6 < lo = 0.7: b = 0.4 < hi = 0.9 | forced for t ≤ 1/2, not forced for t > 1/2 | applied |
| Check "Why t = 1/2": second implication fails exactly for t < 1/2 (F01) | η = 0.1, r = 1; t = 0.5, 0.6, 0.4 | 1 − t − η vs lo: 0.4 = 0.4; 0.3 ≤ 0.5; 0.5 > 0.3. t = 0.4, a = 0.6 > hi = 0.5: b = 0.4 ∈ [0.3, 0.5]. t = 0.6, a = 0.8 > 0.7: b = 0.2 < 0.5 | forced for t ≥ 1/2, not forced for t < 1/2 | applied |
| Check "Why t = 1/2": d = (0.4, 0.1) is a knife and the tie is −select(y, x) (F01) | knife laws; a = 0.6, b = 0.4 | 0 < 0.1 < 0.4, 0.4 + 0.1 = 0.5 < 1. select(x, y) = s_p(xy) (0.6 > hi = 0.5); tie = s_p(xy) − s_p(xy) − select(y, x) = −select(y, x); b = 0.4 in the band, where Part VI §2.7(c) gives no rate law | true; the Check claims only that no law forces vanishing | applied |
| Check "Why t = 1/2": r > 0 is needed (F01) | r = −1, d = (0.4, 0.1) | lo(−1) = −0.3 > hi(−1) = −0.5: the band is empty and Near fails for every a. Points have r_p > 0 | the sentence says "for r > 0" | applied |
| 1.1(c) at t = 1/2 (unchanged; recheck of the route against the new Check) | d = (1/2, 0.1), r = 1; a = 0.3 and a = 0.7 | lo + hi = 0.4 + 0.6 = 1. a = 0.3: b = 0.7 > 0.6, tie = s_p(xy) − 0 − s_p(yx) = 0. a = 0.7: b = 0.3 < 0.4, tie = s_p(xy) − s_p(xy) − 0 = 0 | both implications hold; no contradiction with the Check | none |
| Conventions: Bound is that of Part VI §3.11 (F02) | Part VI §3.11 opening, at its accepted design and at its package head | "c is admissible in z and abs(σ(c)) ≤ e^b at every active σ", in both texts, the same as here | same condition | applied |
| Conventions: witness for Bound (kept; F02) | ℚ(i): c = 1 + i, c = (1 + i)/2, b = 1 | abs(σ(1 + i)) = √2 ≈ 1.414 ≤ e ≈ 2.718 at both embeddings. (1 + i)/2 has minimal polynomial x² − x + 1/2, so it is not integral and not admissible in the wide mode | true | none |
| Conventions: Bound in a focus mode agrees with Part VI's Check "Modes differ" (F02) | c = 1/2, b = −log 2, focus(σ) | 1/2 ∈ O_K[1/2] (2·(1/2) = 1); abs(σ(1/2)) = 0.5 = e^(−0.693) | agrees | none |
| Contract §3.11 and its clause (a), laws used (F02) | difference of width a; sum of n; constant law at c = 1 + i, a = 0 | 2e^a ≤ e^(a+1), as 2 ≤ 2.718; n·e^a ≤ e^b when n ≤ e^(b−a), e.g. n = 2, b = a + 1; √2·e^0 ≤ e^(1+0) | agrees with Part VI §3.11(a) clause by clause | applied |
| Scope: Bound cited, no longer owned (F02) | Part VI Scope; this Scope | Part VI owns "Width and Bound with their laws … (3.11)" (design and package); here Bound now appears only in the cited list | single owner, Part VI | applied |
| Downstream: Parts IX and X take Bound "as the Conventions cite it" (F02 pattern) | Part IX filed text; Part IX package Conventions; Part X filed text | Part IX filed: "Bound(z, a, c) of Part VII (R5)"; Part IX package: "the condition on constants of PressureLawsAndTaggedPacketsPartVI 3.11(a)"; Part X filed: only its own Bound_w | true as reworded | applied |
| Conventions: modes over any field (C01) | K = 𝔽₃(t); K = ℚ(x); K = ℚ; K = ℚ(i) | 𝔽₃(t): no ring map to ℂ (it would send 3 to 0), so Arch K = ∅; O_K = 𝔽₃ (algebraically closed in 𝔽₃(t)); every c ∈ 𝔽₃ has Bound(wide, b, c) for every b. ℚ(x): O_K = ℤ, Arch K infinite (x ↦ any transcendental). ℚ: O = ℤ, Arch = {id}, Part V's reading. ℚ(i): O = ℤ[i], Mathlib `NumberField.RingOfIntegers` | agrees with Part VI §3.11 and its Check "Sums" (no active embedding in positive characteristic); equals Part V's reading on number fields | applied |
| Conventions: "Layers 1–3 allow any field" (C01) | 1.4, 2.7, 3.10; Layer 4 opening | 1.4 and 2.7: "live game over K", K a field (Conventions, Stages); 3.10(a): "over a field K"; Layer 4: "K is a number field throughout" | true | applied |

## Beyond the filed text

- The C01 clause on reading modes over a field that is not a number field, cited to Part VI §3.11.
- The second half of the Check "Why t = 1/2" (the case t < 1/2). Checks are beyond the filed text.

Nothing else is added.

## Notes for the maintainer

- **Placement.** Parts V and VI are now accepted designs, at lines 566 and 567 of the board-main ORDER. The branch's ORDER does not list them, so the dependency check run in this branch places this roadmap after PressureLawsAndTaggedPackets (line 62). Against the board-main ORDER it places it after PressureLawsAndTaggedPacketsPartVI, which is correct. The intake should use that placement: this roadmap's Needs lines cite Parts V and VI.
- **Section check.** The section check still prints its 41 UNRESOLVED lines, since Parts V and VI are not on the content repository. Every cited id exists at their accepted designs (the review's table). In particular, Part VI §3.11 still opens with Width, Bound and the any-field reading of modes at its package head 58cfae5.
- **Names other roadmaps cite.** No section id or clause letter changed. The name Bound now has one owner, PressureLawsAndTaggedPacketsPartVI §3.11. A part of the family that cites "Part VII (R5)" or these Conventions for Bound still finds the bullet, which now names its owner. The Part IX package already cites Part VI 3.11(a) directly.
- **Part V, outside this package.** Part V's Downstream consumers line "PressureLawsAndTaggedPacketsPartVII uses 2.3, 2.4, 2.5 and 4.8" overstates the use: this roadmap uses 2.3, 2.4 and 4.8, and not 2.5. The correction belongs to Part V's package.
- **The plan's supplier notes.** The plan's supplier entries for Parts V and VI still end "triaged, not yet designed". Both are now designed. These notes are bookkeeping in the plan only. This round left them unchanged, apart from adding "and Bound" to Part VI's entry.

## Untrusted text

The review, the sibling designs and the filed texts were read as data. Nothing in them asked for anything outside this job.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Recalled from Part VI, (R5) (the name Bound) | Conventions, "Modes, widths and Bound"; Scope; contract for PressureLawsAndTaggedPacketsPartVI §3.11 | cited: PressureLawsAndTaggedPacketsPartVI §3.11 (F02). Part VI now names the condition Bound itself, with the same content, so the name is carried as a citation of its owner, and no longer as a name this roadmap gives. The filed pointer "(R5)" still resolves to the Conventions bullet |
| Owned elsewhere (Part V §8(b): modes, admissible elements, active embeddings) | Conventions, "Modes, widths and Bound" | cited: PressureLawsAndTaggedPacketsPartV §4.8(b), as before. The added clause says how they are read over a field that is not a number field, citing PressureLawsAndTaggedPacketsPartVI §3.11 (C01). The filed statements of §§4, 7 and 10 "over a field K" are unchanged |
| §1 | 1.1 | same. Only the Check "Why t = 1/2" changes (F01), and the filed §1 has no Check |
