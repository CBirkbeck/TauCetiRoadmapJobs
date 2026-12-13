# Review of EtaleDualityAndPerverseSheaves (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed line, a consumer note under the Fujiwara–Varshavsky trace formula in §6.5, now cites AutomorphicGaloisRepresentationsPartII §AG2.1a.6 instead of the whole layer AG2.1a; that section exists on `main`, is identical at this head, and is the one that applies the formula with `U = X`, and the formula's locators in Varshavsky 2007 (arXiv v2) are exact. Accepted with no finding: one small correction (about untouched text) and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, lines 129 and 136, defines `gradedEulerChar` and `gradedDelta` beside the pinned library's definitions of the same names

The pinned Tau Ceti has `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` (`TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`), with the same sum and product over `0 ≤ i ≤ 2d`. Its sign is `Int.negOnePow`, where this file writes `(−1)^i.toNat`. On that range the two agree: for `d = 1` and Betti numbers `1, 0, 1`, both give `1 − 0 + 1 = 2`. So `poincareReciprocityExport` is unaffected, but a reader meets two objects under one name. In a later revision the theorem could be stated with the library's definitions (import `TauCeti.LinearAlgebra.Graded.FrobeniusDuality`), and §8.2 could name them. This pull request does not touch the file; the remark is for a separate one.

## N01 — The label `contracting-hecke-trace-formula` after the new id matches nothing in AutomorphicGaloisRepresentationsPartII

In the changed bullet (README line 6977), the id §AG2.1a.6 resolves, but the slug after it is not a heading, anchor or target name in that README, on `main` or at this head; in the whole tree it occurs only in this bullet. §AG2.1a.7 of that roadmap glosses §AG2.1a.6 as "(contracting Hecke trace formula)". That gloss could replace the slug, or the slug could go.

## N02 — The changed bullet stands under **Checks.** but checks nothing

The bullet says which roadmaps use the formula (EndoscopicTransferAndUnitaryTraceComparison §§7.10a, 8.5 and AutomorphicGaloisRepresentationsPartII §AG2.1a.6). It would sit better in the prose of §6.5 or under `## Downstream consumers`.

## Previous findings

The previous report read the same folder text (the folder, AutomorphicGaloisRepresentationsPartII and the pins are unchanged since the head it read). It raised no finding (P1 or P2). Its other remarks at this head:

- C01 (duplicate graded definitions): not repaired; untouched text, carried as C01 above.
- N01 (the slug after §AG2.1a.6): not repaired; "§AG2.1a.6 / contracting-hecke-trace-formula" still stands at line 6977; carried as N01.
- N02 (a consumer note under **Checks.**): not repaired; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Changed bullet: AG2 §AG2.1a.6 applies §6.5's formula with `U = X` | AG2.1a.6 on `main` and at this head (identical); finite étale Hecke `c₂` | `X∖U = ∅`: invariance and `F|_{X∖U}=0` vacuous; `d = max{ram(c₂), ram(c₂,∅)} = max{1,1} = 1` | true; of AG2.1a.1–.8 only .6 applies it (.7 cites .6) | N01, N02 |
| Changed bullet: EndoscopicTransfer §§7.10a, 8.5 | both sections on `main` | 7.10a applies the formula with `U = X`, `c₁` proper, `c₂` quasi-finite; 8.5 gives the fixed-point trace and the bound `qⁿ > d(a)` | true | none |
| fujiwaraVarshavskyTraceFormula vs Varshavsky Thm 2.3.2(b) | `X = ℙ¹`, `c = id`, `F = Λ`, `U = X` | LHS `Tr(Frⁿ⎮RΓ_c) = 1 + qⁿ`; RHS `#ℙ¹(𝔽_{qⁿ}) = qⁿ + 1` | agree | none |
| Same, non-proper `X` | `X = 𝔸¹`, `c = id`, `U = X` | LHS `qⁿ` (only `H²_c = Λ(−1)`); RHS `#𝔸¹(𝔽_{qⁿ}) = qⁿ` | agree | none |
| Same, `U ≠ X`, bound of (c) | `X = ℙ¹`, `U = 𝔸¹`, `F = j_!Λ`, `c = id` | `d = max{1, ram(id,{∞})} = 1`; LHS `qⁿ`; RHS `qⁿ` | agree; `{∞}` invariant | none |
| Same, empty `U` | `U = ∅` | `F = 0`; LHS `0`; RHS empty sum `0` | agree | none |
| First Check: Grothendieck–Lefschetz, `ram = 1` | `X₀ = ℙ¹`, `q = 2`, `n = 1` | `2¹ > d = 1`; LHS `1 + 2 = 3`; RHS `#ℙ¹(𝔽₂) = 3` | true for every `n ≥ 1` | none |
| Weil-structure sentence (Remark 2.3.3(c)) | `ψ : Fr^*F → F`, `c`-morphism `u` | `u∘ψⁿ : c₂!(c₁^{(n)})^*F → c₂!c₁^*F → F`, a `c^{(n)}`-morphism | source and target match | none |
| Locator "2.3.1, Theorem 2.3.2 and Remark 2.3.3, pp. 19–21 (arXiv v2)" | printed running heads of arXiv v2 | §2.3 opens on p. 19; 2.3.1, 2.3.2, 2.3.3 on p. 20; proof on p. 21 | exact | none |
| C01: local vs library `gradedEulerChar` | `d = 1`, `b = (1,0,1)`; `d = 0`, `b₀ = 1` | local `(−1)^{i.toNat}`: `2`, `1`; library `Int.negOnePow`: `2`, `1` | agree on `0 ≤ i ≤ 2d` | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.5, changed bullet | AutomorphicGaloisRepresentationsPartII §AG2.1a.6 | yes (`main`, this head) | yes: Hecke and Kuga-power correspondences, `U = X`, common Frobenius bound | consumer, not a supplier; slug N01 |
| §6.5, changed bullet | EndoscopicTransferAndUnitaryTraceComparison §7.10a | yes (`main`) | yes: the formula with `U = X` for Igusa traces | consumer |
| §6.5, changed bullet | EndoscopicTransferAndUnitaryTraceComparison §8.5 | yes (`main`) | yes: the geometric translation behind the hypotheses (named so in §7.10a) | consumer |
| §6.5, first Check of the formula | EtaleCohomologyFoundations §§F.10.2–F.10.2b | yes | yes: geometric cohomological Frobenius normalisation | supplier; untouched line |
| §6.5, contracting local terms (*Needs:*) | GL2AutomorphicRepresentationsAndTransfer R17.6.3b | yes (`main`; unchanged at this head) | yes: contraction near `Z`, `β` over `Z`, the local term equals that of the restriction to `Z`, integrated terms for proper `β`, nonreduced fixed schemes included | supplier; untouched lines; its consumer list names this roadmap |
| §6.5, compact-support Frobenius trace formula (*Needs:*) | InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2–IG.0.T4 | yes (`main`; unchanged at this head) | yes: finite-coefficient, rational constructible and constant-sheaf point-count trace formulas for descended coefficients, all powers of Frobenius | supplier; untouched lines |

- Source locators checked against the text: 4, all in Varshavsky-LV-2007, arXiv v2 (2.3.1 at Varshavsky-LV-2007 line 737, Theorem 2.3.2 line 749, Remark 2.3.3 line 763, proof lines 775–790; Lemma 1.5.4 line 569 on p. 15). All exact; hypotheses of 2.3.2(b),(c) and the definition of `RΓ_c(u)` agree with §6.5 as written.
- Seeded sample: none of the 15 targets (§§0.3, 0.6, 1.1, 1.3, 2.7, 2.9, 3.6, 4.3, 4.7, 5.4, 5.6, 5.8, 7.1, 7.3, 8.2) holds changed or affected text; §8.2 was opened for C01 only. The README flags no locator as unverified.
- Library declarations opened at the pins: `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta` (`TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`). The ten backticked names the citation tool could not find (for example `VanishingCycles.etaleTraceFormulaFinite`) stand in untouched text and are not part of this change.
- Cross-roadmap citations resolved: 6 (the table above), all on `main`; AutomorphicGaloisRepresentationsPartII at this head is byte-identical to `main`'s, and EndoscopicTransferAndUnitaryTraceComparison is unchanged by this pull request.
- Record: against the merge base, 0 headings and 0 layers are removed, retitled or added, and 0 Lean declarations change.
- Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` with `lake env lean`: 7 `sorry` warnings and no error; no `set_option`, no sorried data; the file is unchanged by this pull request, so no signature comparison changed.
- Dependency check: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed; the only note is the bare `import Mathlib`, which is form and not raised.
- Other open pull requests and the pull request's text: the two other open pull requests that change this folder are named for it in the description's shared-folders list ("Also changed by"), with the order rule stated; no id this README cites is dropped and this pull request drops none. The change falls under the description's sentence that citations naming a single section's object now name that section, by `main`'s ids for AutomorphicGaloisRepresentationsPartII. The description's count of 87 changed READMEs matches the diff (87 files, all `README.md`, all in the folders the pull request owns).

Downstream use: not run; this is a review of a change. The one changed clause, the consumer named for the `U = X` case, resolves to AutomorphicGaloisRepresentationsPartII §AG2.1a.6, whose hypotheses (`c₁` proper, `c₂` quasi-finite, smooth proper special fibres, `q^r` above `ram(c₂)`) are the formula's with `U = X`.

Overlap check: read EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles and FourierDeligneTransform (the closest on `main` and in the open list; the results-and-headings list is empty). None owns cohomological correspondences or the Fujiwara–Varshavsky formula; this roadmap owns them (§§6.3, 6.5). The change touches no shared object; nothing shared.

Source independence: changed passages only. 1 changed passage (the consumer bullet) and the 3 passages of its unit read at their locators (the 2.3.1 construction, the statement of the formula, the Weil-structure sentence) compared with 1 source, Varshavsky-LV-2007; the changed bullet shares nothing with it, and in the others the longest shared run is a formula or a standard name. Largest share of locators: [BBD-1982], as in the folder on `main`; the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: §6.5's Fujiwara–Varshavsky formula (Varshavsky 2007, Theorem 2.3.2, generalising Fujiwara's proof of Deligne's conjecture) is what AutomorphicGaloisRepresentationsPartII §AG2.1a.6 and EndoscopicTransferAndUnitaryTraceComparison §7.10a apply to PEL and Igusa Hecke correspondences, after Shin. Rests on the README, those consumers' text and Varshavsky-LV-2007.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
