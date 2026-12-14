# Review of EllipticCurveModularityTotallyReal (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review of a head that leaves this folder unchanged since `6dc83a9` (0 changed lines), together with the pull request's title and description as they stand now: accepted, with no finding. Every sentence of the description about this roadmap agrees with the head, and its counts (24 README files, eight Lean files, 35 new units in 16 suppliers) match the diff against `main`. No small correction and one format note, carried over and not blocking; three questions are left to the humans who approve, as before.

## N01 — Three untouched lines still write ModularCurves' former labels

The Dependencies of Layer 1 (line 558, "ModularCurves §0E") and the contract `From TauCetiRoadmap.ModularCurves` (lines 1453 and 1455, "§0E" and "Layers 3 and 5B") keep the labels that the `*Needs:*` lines of §§1.2 and 2.3 replaced by §0.5 and Layers 0.8, 3.2, 4.1–4.3, 5.2. Both forms resolve, through the table of former labels in ModularCurves (Layer 0E is Layer 0.5); one form throughout would spare a reader the lookup.

## Previous findings

- N01 — not repaired: lines 558, 1453 and 1455 still read "§0E" and "Layers 3 and 5B"; written again above as N01.

The previous report, of `6dc83a9`, has no finding (R) and no small correction (C) to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1, totally real case, as the description and the module docstring report it (proved at the pin, not restated) | k = ℚ with n = 3, n = 4; n = 2 as control | n = 3: `ζ+ζ⁻¹ = −1`, real subfield ℚ, `ℚ(√−3)` CM. n = 4: `ζ+ζ⁻¹ = 0`, `k(i)/k` of degree 2. n = 2: `M = k`, not CM, excluded by `2 < n` | holds; description, README line 178 and the two library theorems agree | none |
| §2.2, the split at ℓ = 5 between GL2ModularityLifting §5.19 and alternative (b), as the description states it | `r̄(G_L) = GL₂(𝔽₅)`; ℓ = 3 | `|GL₂(𝔽₅)| = 480`, `|PGL₂(𝔽₅)| = 120` (≅ S₅), `|PSL₂(𝔽₅)| = 60` (≅ A₅); full image has projective image `PGL₂(𝔽₅)`, so outside §5.19 and under (b); ℓ = 3: no exclusion, §5.19 applies | description's sentence equals §2.2 (lines 605–612) and §5.19's hypothesis at p = 5 | none |

The rows for the statements the change does not touch stand as in the previous review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| none changed | — | — | — | the folder has 0 changed lines since `6dc83a9`; no changed section cites another roadmap |

- Folder against the previous head: `git diff 6dc83a9 e68a414` on the folder is empty; the seeded sample falls in no changed passage, so no source locator was re-read (0 this round).
- Supplier sections the description names for this roadmap, re-resolved at this head (6): GL2ModularityLifting §§5.19–5.22 (headings present; §5.19's hypothesis at `p = 5` read), ComplexMultiplicationAndExplicitReciprocity §1.4, LocalGaloisDeformationRings §4.16, and this README's citations of them (lines 621–685, 801–843, 1138, 1173, 1341–1361). No gap token and no "must provide" line in the README.
- Library declarations opened at the pin (2), in `TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.lean`: `IsCyclotomicExtension.isCMField` and `IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield`, the names on the `*In Tau Ceti:*` line of §1.1 and in the description.
- Elaboration: `Suggested.lean` elaborates with one `declaration uses sorry` warning (line 66, `three_five_switch`) and nothing else; its elaborated type is as in the previous review, no binder lost.
- Dependency check: `depcheck: 26 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. The diff against `main` outside the pull request's own 24 roadmap folders is empty (the files listed as changed since `6dc83a9` outside the folder come from merging `main`).
- Pull request text against this head: title states nothing about this roadmap that the head contradicts. Description: `gap:totally-real-weight-two-lifting` → citation of GL2ModularityLifting §5.19 with alternative (b) in §2.2; §2.4's route through R17.5.13, R17.5.8, R17.5.10, GL2ModularityLifting §5.3, Wiles88 Theorem 1.4.1 and PotentialAutomorphyInfrastructure §2.3; `realCyclotomic_isCMField` removed with the two theorems named; "README files (24) and eight Lean files" (diff: 24 `README.md`, 8 `Suggested.lean`, the eight the description lists); "35 new units in 16 supplier roadmaps" (the table sums to 35 in 16 rows); the new sentence on `AnticyclotomicLocalUnits/Suggested.lean` matches that file and README §4.1. The description has no summary block; what follows the cut of the quoted text was not read.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared beyond the imports recorded in the scope (as in the previous review; the head adds no object). No cited id is dropped by an open pull request and this pull request drops none; the one open pull request whose head conflicts with this one does so in another folder (ComplexMultiplicationAndExplicitReciprocity); SmoothRepresentationsOfLocalGroups §SR.5.4, added by two open pull requests, is not cited here (the second to merge renumbers its addition and its citations).

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; largest share LeHung26, 18 of 51 linked locators; contents not compared, since no layer is added, removed or reordered.

Research link: The endpoint extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to all totally real fields through the prime switch of Le Hung 2026 and OpenAI 2026, with the lifting theorems of Breuil–Diamond 2014 and Kisin 2009 and Wiles' 1988 ordinary families; over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001. Rests on the README and on LeHung26, FLHS15, Kisin09, Wiles88 as read.

## Not verifiable

- Dieulefait–Freitas, Lemma 4.2, as FLHS15 quote it: not among the texts recorded for this roadmap; untouched by the change.
- The part of the description after the cut of the quoted text: outside this check.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26, is a discussion draft of 7 October 2026 whose Theorem 1.1 rests on OpenAI26, also an unrefereed 2026 preprint; its §3.4 takes the mod-five seed from FLHS15, Theorem 3, with no witness condition.
- Published theorem in question: alternative (b) of §2.2 adds a witness hypothesis to FLHS15, Theorem 2 at p = 5 (published), and its route lowers the level of the witness by an argument written in this roadmap, not taken from a source.
- Licence: OpenAI26 is read from a file in a public code repository; no licence is stated in the copy read.
