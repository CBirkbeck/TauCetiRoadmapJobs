# Review of AdelicImagesAndModularCurves (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 34 changed lines since `37ab830`. The whole change is the merge of `main` into the branch, which brings the two generated files `STATUS.md` and `PROGRESS.md` of this folder to their state on `main`; `README.md` and `Suggested.lean` are unchanged, every supplier section they cite still exists under its id after the merge, and the description's paragraph on this roadmap still agrees with the folder's change against the new merge base. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report, of `37ab830`, has no finding, small correction or format note to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1, the order of the non-split Cartan subgroup, which the changed `STATUS.md` cites: `p^{2(k−1)}(p² − 1)` over `ℤ/p^k`, and `N² ∏_{p ∣ N}(1 − p⁻²)` at level `N` | `p^k = 3`, `4`; `N = 12`; the split shape at `p^k = 4` as the wrong variant | `𝔽₉ˣ`: 8 = `3⁰·8`. `ℤ/4[x]/(x²+x+1)`: 16 elements, 4 in `2R`, 12 units = `2²·3`. `N = 12`: `12·8 = 96 = 144·(3/4)·(8/9)`. Split at 4: `2² = 4 ≠ 12` | formula holds; the ratio `m^{2(r−1)}` of the status text is `|1 + mR/m^r R|` for `R` free of rank 2 | none |
| 6.4 at `N = 25`, cited by the description (finiteness by KatoEulerSystems §7.9) | even characters of `(ℤ/25)ˣ` by order; genus of `X₁(25)` | orders 1, 2, 5, 10 carry 1, 1, 4, 4 even characters; dimensions `0 + 0 + 4·1 + 4·2 = 12` = genus of `X₁(25)` | the order-5 forms are one orbit, `dim A_f = 4`; §7.9 has no condition on the character | none |

The rows for the untouched statements stand as in the previous review, of `37ab830`.

No section of the README changed, so no supplier citation of a changed section is to be tabulated. Because the merge moved the base, the sections the description names were resolved again on the merged tree:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | EffectiveDiophantineMethods §§3.30–3.31 | yes | yes | supplier README unchanged since `37ab830` |
| 6.4 | KatoEulerSystems §7.9 | yes | yes | unchanged |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.1.4, R28.6.7 | yes | yes | unchanged |
| 7.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.32 | yes | yes | unchanged |
| 7.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | README unchanged; only its generated status files moved |
| 7.4 | NeronModelsAndSemistableAbelianVarieties §§1.9, 5.0a | yes | yes | unchanged |
| 3.4 | SerreModularityByCompatibleSystems §S6.3 | yes, at this head | yes | the id is given by this pull request |

- The change since `37ab830`: `STATUS.md` (27 lines) and `PROGRESS.md` (7 lines), both generated; against `main` the folder differs in `README.md` and `Suggested.lean` only (97 insertions, 86 deletions, as before), so the two files are `main`'s own.
- Record: 8 layers at the new merge base `05dde72`, 8 at the head, none removed or retitled; one heading removed (`### Supplier gaps`), one added (`### 7.4 …`); 0 Lean declarations removed, added or restated; `gap:` occurs 0 times in the README.
- Source locators checked: 0 new; no sampled target lies in a changed passage, and the README flags no locator as unverified.
- Library declarations: the pins (`lake-manifest.json`, `lean-toolchain`) did not move since `37ab830`. The two order theorems the new status text links (`natCard_cartan_zmod_pow`, `natCard_cartan_zmod_prime_pow_of_no_root`) are not in the pinned Tau Ceti, so 2.1 has no declaration to name at this pin.
- Cross-roadmap citations resolved: 11 section ids (table above), all present on the merged tree.
- Dependency check: `depcheck: 38 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed on this head; the bare `import Mathlib` note is about form. `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: 25 `declaration uses sorry` warnings, no other warning, no error.
- Pull request text: the paragraph "In AdelicImagesAndModularCurves no layer is divided, and text is also rewritten …" was read in the live description (title "Divide the remaining large layers into sections"); it is word for word the paragraph checked at `37ab830`, and each of its eight clauses still matches the diff against the new merge base. Against `main` the pull request changes 104 files, all under `TauCetiRoadmap/` in folders of its own; the files listed as changed outside the folder since `37ab830` are `main`'s, brought in by the merge.

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, ArithmeticGaloisRepresentations, BianchiModularForms; owners as in the previous review (gonality and models of `X_H` — CanonicalModelsAndGonality; Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4; the large residual image of abelian surfaces with `End = ℤ` — this roadmap's 7.4). Nothing new is shared. The one other open pull request changing this folder (the marking of core roadmaps) merges cleanly with this head; no id this README cites is dropped by an open pull request. The ids that two open pull requests both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups 3A.8) are in other folders of the pull request; this README cites none of them.

Source independence: changed passages only; the changed passages are generated status text, no passage of the README or of `Suggested.lean` changed, so 0 passages compared. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), its analogue for abelian surfaces (Serre 1986; Dieulefait 2002), the image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), and Mazur's torsion theorem (1977). Rests on the README Summary and References.

## Not verifiable

- Bray–Holt–Roney-Dougal 2013, Table 8.12 (cited by 7.3, untouched): not in the sources at hand, so the `PGSp₄` form of Mitchell's list, a target of 7.4, was read in Dieulefait 2002, §2.1 only, which states it without proof.
- The description is longer than the copy quoted to the reviewer; the paragraph on this roadmap was read in the live description, in full.

Automatic checks set aside as false positives: the listing of names found nowhere reports nineteen dotted names such as `ec.q.serre_invariants` and `modcurve.point_degree` as Lean names; they are identifiers of LMFDB knowls quoted in code font, not declarations. The listing of elaborated signatures reports one definition as having lost a section binder; it is `adelicTateModule`, whose type mentions neither hypothesis, and the theorem about it carries both.

## Source issues

- none

## For the human reviewers

- none
