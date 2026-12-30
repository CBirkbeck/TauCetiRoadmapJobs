# Review of GeometricSatakeAndFusion (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted with no blocking findings: since the accepted review of `5ec944d` the folder's `README.md` and `Suggested.lean` are unchanged, and the 98 changed lines are the generated `PROGRESS.md` and `STATUS.md` that a merge of `main` brought in. The pull request's own change to this folder is still the 13 rewritten `*Needs:*` lines, whose citations all resolve at this head. One small correction and two format notes are carried over, none blocking. The licence question on one source link remains for a human, and the fingerprint classifications could not be verified.

## C01 — Untouched text: README, Layer GS0, both Dependencies paragraphs omit a supplier cited by their sections

In `TauCetiRoadmap/GeometricSatakeAndFusion/README.md`, the two Dependencies paragraphs of Layer GS0 (lines 426 and 960) do not name AdicCoefficientsAndComparisons, although §§0.1, 0.3, 0.6 and 0.28 cite its §L1.1. A reader of the layer-level record misses that edge. The paragraphs are as on `main`; a separate pull request could append “AdicCoefficientsAndComparisons §L1.1” to both.

## N01 — The rewritten Needs lines keep layer-plus-tag citations beside section ids

In `TauCetiRoadmap/GeometricSatakeAndFusion/README.md`, lines 132 and 1028, the DiamondsAndVStacks and VStackSheavesAndLisseCategories items are still cited as a layer and a tag (“DiamondsAndVStacks D6, `pre-adic-topological-comparison`”), while the AdicCoefficientsAndComparisons items on the same lines now carry section ids. Naming those sections by id as well would make the lines uniform.

## N02 — Untouched text: README §1.3, line 1007, the exceptional-pullback symbol falls outside its code span

The expression renders as `R(p⁻)_*R(q⁻)` followed by “!”. A separate pull request could write `R(p⁻)_*R(q⁻)^!` inside the span.

## Previous findings

- The review of `5ec944d` had no R-numbered findings.
- C01 — not repaired: both GS0 Dependencies paragraphs still omit AdicCoefficientsAndComparisons; carried above as untouched text.
- N01 — not repaired: lines 132 and 1028 still mix section ids with layer-plus-tag citations; carried above.
- N02 — not repaired: §1.3 still has the exceptional-pullback symbol outside the code span; carried above as untouched text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.28 perfect models, through its citation of AdicCoefficientsAndComparisons §L1.1 (`X_perf◇ ≅ X◇`) | `X = Spec 𝔽_p[x]`; test objects `Spa(K, K⁺)` with `K` a perfectoid field of characteristic `p`, and the non-perfect field `𝔽_p(t)` as control | Perfectoid `K`: `Hom(𝔽_p[x], K) = K`; compatible `p`-power root systems in `K` `= K`. Control `𝔽_p(t)`: `𝔽_p(t)` against `𝔽_p`. | Agree on perfectoid tests, differ off them; the supplier's restriction to perfectoid `S` is what §0.28 needs | None |

No statement changed since `5ec944d`; the rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | AdicCoefficientsAndComparisons §L1.1 | yes | yes | read at this head: v-sheaf `X◇` of a characteristic-`p` scheme, functoriality, perfection |
| 0.3 | AdicCoefficientsAndComparisons §L1.1 | yes | yes | same section |
| 0.6 | AdicCoefficientsAndComparisons §L1.1 | yes | yes | same section |
| 0.28 | AdicCoefficientsAndComparisons §L1.1 | yes | yes | `X_perf◇ ≅ X◇`; row above |
| 1.3 | AdicCoefficientsAndComparisons §§L0.1–L0.4 | yes | yes | four headings carry the four tags the line names; text unchanged since the review of `ff00df2` |
| 1.6 | AdicCoefficientsAndComparisons §§L0.1–L0.4 | yes | yes | as for 1.3 |
| 1.10 | AdicCoefficientsAndComparisons §§L1.1, L1.4, L3.1, L3.2, L3.5 | yes | yes | L1.4 comparison pullback as checked in the previous review; supplier text unchanged |
| 1.10 | EtaleDualityAndPerverseSheaves §2.2 | yes | yes | exact functors and recollement |
| 1.11 | EtaleDualityAndPerverseSheaves §§2.1–2.4, §2.2 | yes | yes | supplier text unchanged since `ff00df2` |
| 1.11 | AdicCoefficientsAndComparisons §§L3.1, L3.2 | yes | yes | supplier text unchanged since `ff00df2` |
| 1.12 | EtaleDualityAndPerverseSheaves §§2.1–2.4, §2.7 | yes | yes | §2.7 smooth and affine morphisms |
| 1.12 | AdicCoefficientsAndComparisons §L3.5 | yes | yes | proper support in characteristic `p` |
| 2.2 | AdicCoefficientsAndComparisons §L0.6 | yes | yes | rational coefficients from integral lattices |
| 2.2 | EtaleDualityAndPerverseSheaves §§2.1–2.4 | yes | yes | supplier text unchanged since `ff00df2` |
| 2.6 | EtaleDualityAndPerverseSheaves §2.12 | yes | yes | semismall and small maps |
| 2.6 | AdicCoefficientsAndComparisons §L3.5 | yes | yes | as for 1.12 |
| 2.12 | AdicCoefficientsAndComparisons §§L3.1, L3.2, L3.5 | yes | yes | supplier text unchanged since `ff00df2` |
| 4.7 | AdicCoefficientsAndComparisons §L0.6 | yes | yes | as for 2.2 |

- Change counts: since `5ec944d`, 98 lines in `PROGRESS.md` and `STATUS.md` only (generated, from `main`); `README.md` and `Suggested.lean` have 0 changed lines. Against the merge base `47be388`: 13 README lines replaced, all supplier citations; 0 headings and 0 Lean declarations added or removed. `metadata.toml` keeps `core = true`.
- Cross-roadmap citations resolved: 18 rows above, each heading found at this head; AdicCoefficientsAndComparisons §L1.1 read in full. The cited supplier READMEs (AdicCoefficientsAndComparisons, EtaleDualityAndPerverseSheaves, VStackSheavesAndLisseCategories, DiamondsAndVStacks) have 0 changed lines since `5ec944d`.
- Sources: no source locator lies in a passage changed since `5ec944d`, so none of the seeded sample falls in the changed text; 0 locators reopened.
- Description checked against this head: “In the other changed READMEs only citations change, or names and numbers that belong to one” covers this folder; “91 READMEs and 15 `Suggested.lean` files” and the classification file match the diff against `main` (91, 15, 1). Every changed path lies in a folder the pull request owns or is its record file.
- Automatic checks at this head: all passed (text scanners, the targeted build, the dependency check, the section check, the supplier-gap check). Reruns: `depcheck: 169 roadmaps, 1181 edges, 0 problem(s)`; `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: exit 0, no warnings. The file is unchanged and declares no theorem, so there were 0 signature probes and 0 one-tactic candidates.
- Overlaps: no cited id is dropped by an open pull request and none is defined only by an open revision; the two other open pull requests that touch this folder merge cleanly with this one. The two ids this pull request and another both add (AdicSpacesPartII §R0.23, ReductiveGroups §3A.8) are not cited by this README: the second to merge renumbers its addition and its citations, which concerns those folders' reviews.
- Filed text: none found.

Overlap check: the scope reads of HeckeStacksAndLocalShtukas, GeometricSatakeAndFusionPartII and SheafTheoreticSmithTheory stand from the earlier review; nothing shared changed, since no README text of this folder changed.

Source independence: changed passages only; 0 changed passages of roadmap prose since `5ec944d` to compare (the changed files are generated). Largest share remains FS, 78 of 147 locators, as recorded previously; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headlines are the Fargues–Scholze geometric Satake equivalence over the Fargues–Fontaine curve (FS, 2021, Ch. VI) and Zhu's Witt-vector Satake equivalence (Zhu, 2014), with Bhatt–Scholze projectivity (BS, 2015) in GS0; IgusaVarietiesAndTorsionConcentration consumes them. Rests on the README summary and FS Ch. VI.

Scope: mainstream mathematics — headlines stated in Fargues–Scholze, Astérisque 466 (SMF, 2026), Zhu, Ann. of Math. 185 (2017), 403–492, and Bhatt–Scholze, Invent. Math. 209 (2017), 329–423; venues checked on the SMF sample, Project Euclid and the Stacks project bibliography. No cited author matches the pull request's author. The lowest rung (lattices, Demazure filtrations) is in Tau Ceti.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report was available for this head, so the kinds given in `goals/fingerprint-changes/section-remaining-layers.toml` were not assessed.

## Source issues

- none

## For the human reviewers

- Licence (carried over, untouched by this change): the README's link for GL (References, Source GL) points to `rastrel.github.io/Lourenco/tubengbhd.pdf`; that host has not been confirmed as an author's page. An earlier review read the same text as arXiv:2204.05526v1.
