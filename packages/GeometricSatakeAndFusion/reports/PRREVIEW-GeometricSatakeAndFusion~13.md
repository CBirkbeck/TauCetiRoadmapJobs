# Review of GeometricSatakeAndFusion (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted with no blocking findings: the folder is unchanged since the accepted review of `ff00df2`, and the title and description accurately cover its citation-only revision. One small correction and two format notes remain from that review, none blocking. The earlier licence question remains for human review; fingerprint classifications could not be verified.

## C01 — Untouched text: README, Layer GS0, both Dependencies paragraphs omit a supplier cited by their sections

In `TauCetiRoadmap/GeometricSatakeAndFusion/README.md`, lines 426 and 960 omit AdicCoefficientsAndComparisons although §§0.1, 0.3, 0.6 and 0.28 cite §L1.1. The layer-level record therefore misses that edge. This is unchanged on the base; a separate pull request could append “AdicCoefficientsAndComparisons §L1.1” to both paragraphs.

## N01 — The rewritten Needs lines retain layer-plus-tag citations beside section ids

In `TauCetiRoadmap/GeometricSatakeAndFusion/README.md`, lines 132 and 1028, naming the DiamondsAndVStacks and VStackSheavesAndLisseCategories sections by id would match the section-id form adopted for AdicCoefficientsAndComparisons; this is the previous review's unchanged format note.

## N02 — Untouched text: README §1.3, line 1007, the exceptional-pullback symbol falls outside its code span

In `TauCetiRoadmap/GeometricSatakeAndFusion/README.md`, the expression displays as `R(p⁻)_*R(q⁻)` followed by “!”. A separate pull request could write `R(p⁻)_*R(q⁻)^!` within the span.

## Previous findings

- The review of `ff00df2` had no R-numbered findings.
- C01 — not repaired: both GS0 Dependencies paragraphs still omit AdicCoefficientsAndComparisons; carried above as untouched text.
- N01 — not repaired: section-id and layer-plus-tag supplier citations still coexist in the rewritten Needs lines.
- N02 — not repaired: §1.3 still places the exceptional-pullback symbol outside the code span; carried above as untouched text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.10 restriction comparison, whose supplier citation the description covers | Split GL₂, μ=(1,0), p=2, Λ=𝔽₃; geometric stalk of the constant complex Λ[1] | Generic stalk: H⁻¹=𝔽₃, all other Hⁱ=0. Special stalk: H⁻¹=𝔽₃, all other Hⁱ=0. | Pullback preserves the shift and unit on both fibres | None |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

- Change counts: 0 lines since `ff00df2`; against the merge base, 13 README lines replaced, all supplier citations; 0 headings or Lean declarations added or removed. Metadata retains `core = true`.
- Description checked: “In the other changed READMEs only citations change, or names and numbers that belong to one” covers this folder; the stated 91 READMEs, 15 Lean files and one classification file match Git's diff. All changed paths belong to the brief's named folders or record.
- Sources: 1 locator reopened, FS Corollary VI.6.7, printed p. 214; no seeded target or source passage changed since `ff00df2`, so the settled sample was not repeated.
- Supplier evidence: AdicCoefficientsAndComparisons §L1.4, lines 870–899, still supplies the comparison pullback, its unit and geometric stalks; its file, EtaleDualityAndPerverseSheaves, VStackSheavesAndLisseCategories and the library pins are unchanged since `ff00df2`.
- Automatic checks at this head: all passed, including the targeted build, dependency, section and supplier-gap checks; no false positives set aside. Direct reruns: `depcheck: 166 roadmaps, 1130 edges, 0 problem(s)`; `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Direct Lean elaboration: exit 0, no warnings. Suggested.lean is unchanged and declares nothing; 0 signature probes or one-tactic candidates, and 0 new library declarations required inspection.
- Overlap data report no dropped cited ids or ids available only in an open revision; the other changes to this folder merge cleanly. No new ownership claim is introduced here.
- Filed text: none found.

Overlap check: the previous scope reads of HeckeStacksAndLocalShtukas, GeometricSatakeAndFusionPartII and SheafTheoreticSmithTheory stand; no ownership changed in this zero-line re-review.

Source independence: changed passages only; 0 changed passages to compare. One supporting passage (§1.10) was reopened beside FS VI.6.7, with no shared expression beyond standard mathematical terms. Largest share remains FS, 78 of 147 locators, as recorded previously; no layer was added, removed or reordered, so arrangement was not rechecked.

Research link: the headlines are the Fargues–Scholze geometric Satake equivalence over the Fargues–Fontaine curve (FS, 2021, Ch. VI) and Zhu's Witt-vector Satake equivalence (Zhu, 2014), with Bhatt–Scholze projectivity (BS, 2015) in GS0; IgusaVarietiesAndTorsionConcentration consumes them. Rests on the README summary and FS Ch. VI.

Scope: mainstream mathematics — headlines stated in Fargues–Scholze, Astérisque 466 (SMF, 2026), Zhu, Ann. of Math. 185 (2017), 403–492, and Bhatt–Scholze, Invent. Math. 209 (2017), 329–423; venues checked on the SMF sample, Project Euclid and the Stacks project bibliography. No cited author matches the pull request's author. The lowest rung (lattices, Demazure filtrations) is in Tau Ceti.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the head conflicts with the branch it merges into, so no merge-based fingerprint report was available; the record's kinds were not assessed.

## Source issues

- none

## For the human reviewers

- Licence (carried over, untouched by this change): the README's link for GL (References, Source GL) points to `rastrel.github.io/Lourenco/tubengbhd.pdf`; that host has not been confirmed as an author's page. An earlier review read the same text as arXiv:2204.05526v1.
