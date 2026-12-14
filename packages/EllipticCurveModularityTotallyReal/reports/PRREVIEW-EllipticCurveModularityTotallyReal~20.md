# Review of EllipticCurveModularityTotallyReal (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 47 lines changed since `3d2f4bb`, together with the pull request's title and description: accepted, with no finding. The change repairs the earlier small correction: §1.1 keeps its statement and names the two Tau Ceti theorems that prove it, and `Suggested.lean` no longer restates it; the conjunction of the two theorems was elaborated against the pin and gives the removed statement exactly. The description agrees with this head in every sentence about this roadmap. No small correction and one format note (carried over, not blocking); three questions are left to the humans who approve, as before.

## N01 — Three untouched lines still write ModularCurves' former labels

The Dependencies of Layer 1 (line 558, "ModularCurves §0E") and the contract `From TauCetiRoadmap.ModularCurves` (lines 1453 and 1455, "§0E" and "Layers 3 and 5B") keep the labels that the `*Needs:*` lines of §§1.2 and 2.3 replaced by §0.5 and Layers 0.8, 3.2, 4.1–4.3, 5.2. Both forms resolve, through the table of former labels in ModularCurves; one form throughout would spare a reader the lookup.

## Previous findings

- C01 — repaired: §1.1 now reads "over an arbitrary totally real base the pinned Tau Ceti proves both halves, by the two theorems named below", carries the `*In Tau Ceti:*` line, and `Suggested.lean` states only `three_five_switch`.
- N01 — not repaired: lines 558, 1453 and 1455 still read "§0E" and "Layers 3 and 5B"; written again above as N01.

The previous report, of `3d2f4bb`, has no finding (R) to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1, totally real case, against the two Tau Ceti theorems the changed text names | k = ℚ, n = 3; n = 4; n = 2 and n = 1 as controls; the full statement in Lean | n = 3: `ζ+ζ⁻¹ = −1`, L = ℚ, M = ℚ(√−3) CM with real subfield ℚ. n = 4: `ζ+ζ⁻¹ = 0`, L = k, M = k(i), degree 2. n ≤ 2: M = k, not CM, excluded by `2 < n`. Lean: the removed signature closes by the pair of the two theorems, `NeZero n` from `2 < n` | holds; README, docstring and library agree | none |
| §1.1, the removed declaration's hypotheses against the library's | which binders each side has | removed statement: `NumberField k`, `IsTotallyReal k`, `NumberField M`, `2 < n`; library: `IsTotallyReal k`, `NumberField M`, `2 < n` (CM half), `NeZero n` (subfield half): the library's are weaker | the README's statement is covered | none |

The rows for the statements the change does not touch stand as in the previous review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | no other roadmap (Mathlib and Tau Ceti declarations only) | — | — | the changed passages add no cross-roadmap citation |
| scope and contract passages changed (headline paragraph, `From Mathlib`) | §1.1 of this roadmap | yes | yes: §1.1 carries the statement and the `*In Tau Ceti:*` line | internal |

- Source locators checked against the text: 1. LeHung26 §3.2 (LeHung26 line 237): `M = K(μ_3p)`, `L = K(ζ+ζ⁻¹)`, L/K abelian and totally real, as §1.1 cites it for `n = 3p`. This is the sampled target 1.1, the only sampled target the change touches.
- Library declarations opened at the pin: 2, in `TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.lean`: `IsCyclotomicExtension.isCMField` (root namespace; `[IsTotallyReal k] [NumberField K] [IsCyclotomicExtension {n} k K]`, `2 < n`) and `IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield` (same variables, `[NeZero n]`). A probe importing that module alone proves the removed signature of `realCyclotomic_isCMField` by `⟨IsCyclotomicExtension.isCMField k M hn, hζ.toSubfield_adjoin_add_inv_eq_maximalRealSubfield⟩`; it elaborates with no message.
- Elaboration: `Suggested.lean` elaborates with one `declaration uses sorry` warning (line 66, `three_five_switch`) and nothing else. Its elaborated type is unchanged from the previous head; no binder lost. One-tactic probe: not repeated for `three_five_switch`, which the change does not touch.
- Record against `main`: 4 layers, 0 removed or retitled; 1 heading added (`From TauCetiRoadmap.LocalGaloisDeformationRings`); 1 Lean declaration removed (`realCyclotomic_isCMField`), its item kept in §1.1 with the statement and the library names. No backticked `realCyclotomic_isCMField` remains in the README.
- Dependency check: `depcheck: 29 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. No gap token and no "must provide" contract in the README.
- Automatic checks: all passed at this head. Nothing outside the pull request's own roadmap folders differs from `main` (the diff against `main` excluding them is empty).
- Pull request text, read in full against this head: the sentences on this roadmap hold. `gap:totally-real-weight-two-lifting` is a citation of GL2ModularityLifting §5.19 with alternative (b) stated in §2.2 (lines 608, 621, 628); §2.4 proves residual modularity mod 3 in parallel weight two through R17.5.13, R17.5.8, R17.5.10, GL2ModularityLifting §5.3, Wiles88 Theorem 1.4.1 and PotentialAutomorphyInfrastructure §2.3 (lines 801–832); the field of definition of CM endomorphisms is cited from ComplexMultiplicationAndExplicitReciprocity §1.4; LocalGaloisDeformationRings §4.16 is named as a supplier the pull request adds to this roadmap, and that section is on `main`; `realCyclotomic_isCMField` is reported removed with the two theorems named; "README files (24) and eight Lean files" matches the diff (24 and 8). The description has no summary block. The title names no fact about this roadmap that the head contradicts.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared beyond the imports recorded in the scope (as in the previous review; the change adds no object). No cited id is dropped by an open pull request and this pull request drops none; the one open pull request whose head conflicts with this one does so in another folder; SmoothRepresentationsOfLocalGroups §SR.5.4, added by two open pull requests, is not cited here (the second to merge renumbers its addition and its citations).

Source independence: changed passages only; 3 passages compared with 1 source (the reworded sentences of §1.1, the scope paragraph and the module docstring against LeHung26 §3.2), none shared; largest share LeHung26, 18 of 51 linked locators; contents not compared, since no layer is added, removed or reordered.

Research link: The endpoint extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to all totally real fields through the prime switch of Le Hung 2026 and OpenAI 2026, with the lifting theorems of Breuil–Diamond 2014 and Kisin 2009 and Wiles' 1988 ordinary families; over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001. Rests on the README and on LeHung26, FLHS15, Kisin09, Wiles88 as read.

## Not verifiable

- Dieulefait–Freitas, Lemma 4.2, as FLHS15 quote it: not among the texts recorded for this roadmap; untouched by the change.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26, is a discussion draft of 7 October 2026 whose Theorem 1.1 rests on OpenAI26, also an unrefereed 2026 preprint; its §3.4 takes the mod-five seed from FLHS15, Theorem 3, with no witness condition.
- Published theorem in question: alternative (b) of §2.2 adds a witness hypothesis to FLHS15, Theorem 2 at p = 5 (published), and its route lowers the level of the witness by an argument written in this roadmap, not taken from a source.
- Licence: OpenAI26 is read from a file in a public code repository; no licence is stated in the copy read.
