# Review of EtaleDualityAndPerverseSheaves (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The changed line, a consumer note under the Fujiwara–Varshavsky trace formula in §6.5, now cites AutomorphicGaloisRepresentationsPartII §AG2.1a.6 instead of the whole layer AG2.1a; that section exists on `main`, is unchanged at this head and is the one that applies the formula with `U = X`, and the formula's locators in Varshavsky 2007 (arXiv v2) are exact. Accepted with no finding: one small correction (about untouched text) and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, lines 129 and 136, defines `gradedEulerChar` and `gradedDelta` beside the pinned library's definitions of the same names

The pinned Tau Ceti has `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` (`TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`), with the same sums and products over `0 ≤ i ≤ 2d`. Its sign is `Int.negOnePow`, where this file writes `(−1)^i.toNat`. On that range the two agree: for `d = 1` and Betti numbers `1, 0, 1`, both give `1 − 0 + 1 = 2`. So `poincareReciprocityExport` is unaffected, but a reader meets two objects under one name. In a later revision the theorem could be stated with the library's definitions (import `TauCeti.LinearAlgebra.Graded.FrobeniusDuality`), and §8.2 could name them. This was raised against the same text before and is still there.

## N01 — The label `contracting-hecke-trace-formula` after the new id matches nothing in AutomorphicGaloisRepresentationsPartII

In the changed bullet (README line 6977), the id §AG2.1a.6 resolves, but the slug after it is not a heading, anchor or target name in that README, on `main` or at this head. A search for it finds nothing. §AG2.1a.7 of that roadmap glosses §AG2.1a.6 as "(contracting Hecke trace formula)". That gloss could replace the slug, or the slug could go.

## N02 — The changed bullet stands under **Checks.** but checks nothing

The bullet says which roadmaps use the formula (EndoscopicTransferAndUnitaryTraceComparison §§7.10a, 8.5 and AutomorphicGaloisRepresentationsPartII §AG2.1a.6). It belongs in the prose of §6.5 or in `## Downstream consumers` (line 7567).

## Previous findings

The previous report reviewed another open pull request that changes this folder. It raised no finding (P1 or P2). Its other remarks at this head:

- C01 (duplicate graded definitions): not repaired; untouched text, carried here as C01 above.
- N01 and N02 (a Check of §7.6, and the pointer to §F.3 in §7.6): §7.6 is that other pull request's addition and is not at this head; not applicable.
- N03 (the instance name on the `*In Tau Ceti:*` line of §2.1): that line is that other pull request's addition; not applicable.
- D01 (deferred; about that pull request's description): not applicable to this pull request.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Changed bullet: AG2 §AG2.1a.6 applies §6.5's formula with `U = X` | AG2.1a.6 on `main` and at this head; finite étale Hecke `c₂` | `X∖U = ∅`, so invariance and `F|_{X∖U}=0` are vacuous; `d = max{ram(c₂), ram(c₂,∅)} = max{1,1} = 1` | true; of AG2.1a.1–.8 only .6 applies it (.7 cites .6) | N01, N02 |
| Changed bullet: EndoscopicTransfer §§7.10a, 8.5 | both sections on `main` | 7.10a applies the formula with `U = X` to Igusa coefficient correspondences; 8.5 secures `c₁` proper, `c₂` quasi-finite | true | none |
| fujiwaraVarshavskyTraceFormula vs Varshavsky Thm 2.3.2(b) | `X = ℙ¹`, `c = id`, `F = Λ`, `U = X` | LHS `Tr(Frⁿ⎮RΓ_c) = 1 + qⁿ`; RHS `#ℙ¹(𝔽_{qⁿ}) = qⁿ + 1` | agree | none |
| Same, non-proper `X` | `X = 𝔸¹`, `c = id`, `U = X` | LHS `qⁿ` (only `H²_c = Λ(−1)`); RHS `#𝔸¹(𝔽_{qⁿ}) = qⁿ` | agree | none |
| Same, `U ≠ X`, bound of (c) | `X = ℙ¹`, `U = 𝔸¹`, `F = j_!Λ`, `c = id` | `d = max{ram(id⎮𝔸¹), ram(id,{∞})} = 1`; LHS `qⁿ`; RHS `qⁿ` | agree; `{∞}` invariant | none |
| Same, empty `U` | `U = ∅` | `F = 0`; LHS `0`; RHS empty sum `0` | agree | none |
| First Check: Grothendieck–Lefschetz, `ram = 1` | `X₀ = ℙ¹`, `q = 2`, `n = 1` | `q¹ = 2 > d = 1`; LHS `1 + 2 = 3`; RHS `#ℙ¹(𝔽₂) = 3` | true for every `n ≥ 1` | none |
| Weil-structure sentence (Remark 2.3.3(c)) | `ψ : Fr^*F → F`, `c`-morphism `u` | `u∘ψⁿ : c₂!(Frⁿ∘c₁)^*F → c₂!c₁^*F → F`, a `c^{(n)}`-morphism | source and target match | none |
| Locator "2.3.1, Theorem 2.3.2 and Remark 2.3.3, pp. 19–21 (arXiv v2)" | printed running heads of arXiv v2 | §2.3 opens on p. 19; 2.3.1, 2.3.2, 2.3.3 on p. 20; proof on p. 21 | exact | none |
| C01: local vs library `gradedEulerChar` | `d = 1`, `b = (1,0,1)`; `d = 0`, `b₀ = 1` | local `(−1)^{i.toNat}`: `2`, `1`; library `Int.negOnePow`: `2`, `1` | agree on `0 ≤ i ≤ 2d` | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.5, changed bullet | AutomorphicGaloisRepresentationsPartII §AG2.1a.6 | yes (`main`, this head) | yes: Hecke and Kuga-power correspondences, `U = X`, common Frobenius bound | consumer, later in the merge order; slug N01 |
| §6.5, changed bullet | EndoscopicTransferAndUnitaryTraceComparison §7.10a | yes | yes: the formula with `U = X` for Igusa traces | consumer |
| §6.5, changed bullet | EndoscopicTransferAndUnitaryTraceComparison §8.5 | yes | yes: the geometric translation behind the hypotheses (named so in §7.10a) | consumer |
| §6.5, first Check of the formula | EtaleCohomologyFoundations §§F.10.2–F.10.2b | yes | yes: `q`-power pullback is geometric cohomological Frobenius | supplier |
| §6.5, contractingLocalTerms *Needs* | GL2AutomorphicRepresentationsAndTransfer R17.6.3b | yes | yes: contraction and `Tr_β(u) = Tr_β(u⎮Z)` on curves | supplier |
| §6.5, compact-support Weil formula *Needs* | InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2–IG.0.T4 | yes | yes: finite, rational and point-count trace formulas | supplier |
| §6.5, compact-support Weil formula *Needs* | EtaleCohomologyFoundations §§G.1–G.3, F.10.1–F.10.3 | yes | yes: compactification, descent fixed points, perfect traces | supplier |

- Source locators checked against the text: 9, all in Varshavsky-LV-2007, arXiv v2 (Definition 2.1.1 and Remark 2.1.2 on p. 17; Theorem 2.1.3 on pp. 17–18; 2.2.1–2.2.2 on pp. 18–19; Lemma 2.2.3 and Corollary 2.2.4 on p. 19; 2.3.1, Theorem 2.3.2 and Remark 2.3.3 on pp. 20–21; Varshavsky-LV-2007 lines 629–795). All are exact. The text was read from arXiv through the sources service. The roadmap's board manifest does not record this source; no manifest was edited.
- Seeded sample: of the 15 targets, only §6.5 contains changed text, and it was checked as above. The other 14 (§§0.3, 0.7, 2.5, 2.6, 3.3, 3.6, 4.5, 4.6, 5.3, 5.7, 5.9, 5.10, 7.2, 7.4) are untouched and unaffected. The README flags no locator as unverified.
- Library declarations opened at the pins: `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` (`TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`); `heartAbelian` and `instAbelianHeartFullSubcategory` (`TauCeti/CategoryTheory/Triangulated/TStructure/Heart.lean`); `AlgebraicGeometry.Scheme.IdealSheafData` and `IdealSheafData.comap` (Mathlib `AlgebraicGeometry/IdealSheaf/`); `Scheme.ellAdicSheaf` and `Scheme.EllAdicCohomology` (Mathlib `AlgebraicGeometry/Sites/ElladicCohomology.lean`). Neither pin has a carrier for cohomological correspondences, so the module docstring is right that the Layer 6–7 headlines cannot be stated.
- Cross-roadmap citations resolved: 7 (the table above), all on `main`; AutomorphicGaloisRepresentationsPartII and EndoscopicTransferAndUnitaryTraceComparison are unchanged by this pull request. Both consumers name a carrier `TauCeti.EtaleDuality.CohCorr` that neither this README nor the pin declares. That is their text, not this folder's.
- Record: against the merge base, 0 headings and 0 layers are removed, retitled or added, and 0 Lean declarations change.
- Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` with `lake env lean`: 7 `sorry` warnings and no error. There is no `set_option` and no sorried data. The file is unchanged by this pull request.
- Dependency check: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed; the only note is the bare `import Mathlib`, which is form and not raised.
- Other open pull requests: the other revision of this folder keeps the old bullet and changes other lines, so the two merge cleanly here, and the description states the order (whichever merges second is rebased). The marking of core roadmaps merges cleanly. No id this README cites is dropped, and this pull request drops none. Pull-request text: nothing in the title or description is contradicted for this folder. The change falls under "Citations elsewhere that name a single section's title or object now name that section", and it cites AutomorphicGaloisRepresentationsPartII by `main`'s ids, as the description says. The count of 87 changed READMEs matches the diff.

Downstream use: not run; this is a review of a change. The one changed clause, the consumer named for the `U = X` case, resolves to AutomorphicGaloisRepresentationsPartII §AG2.1a.6. That section's hypotheses (`c₁` proper, `c₂` quasi-finite, smooth proper special fibres, a common Frobenius bound) are the formula's hypotheses with `U = X`.

Overlap check: read EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles and FourierDeligneTransform (the closest on `main` and in the open list). None of them owns cohomological correspondences or the Fujiwara–Varshavsky formula; this roadmap owns them (§6.3, §6.5, and the ownership sentence at README line 7569). The change touches no shared object; nothing shared.

Source independence: changed passages only. 1 changed passage (the consumer bullet) and the 4 verified passages of its unit (the definition of contraction, the 2.3.1 construction, the statement of the formula, the Weil-structure sentence) were compared with 1 source, Varshavsky-LV-2007. The changed bullet shares nothing with it. In the others the longest shared run is a formula or a standard name ("Deligne's conjecture"). The largest share of locators is [BBD-1982], 79 of 184 bracketed citations. The diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: §6.5's Fujiwara–Varshavsky formula (Varshavsky 2007, Theorem 2.3.2, extending Fujiwara's proof of Deligne's conjecture) is what AutomorphicGaloisRepresentationsPartII §AG2.1a.6 and EndoscopicTransferAndUnitaryTraceComparison §7.10a apply to PEL and Igusa Hecke correspondences, citing Shin §5.2 and Proposition 5.3. The decomposition theorem rests on BBD 1982. Rests on the README, those consumers' text and Varshavsky-LV-2007.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
