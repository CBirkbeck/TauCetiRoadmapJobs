# Review of BianchiModularForms (pull request #3391 at 673e3d9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The one changed line repoints the global-number-fields link in the supplier contracts (README line 2478) from a folder that does not exist to the archived roadmap under `Completed/`; the new target exists, and the bullet's citations (Layers 2 and 9 there, and every declaration the bullet names) resolve at that README and in the pinned Tau Ceti. The folder is identical to the one the previous review accepted (the new commit touches another roadmap only). Accepted with no findings, no small corrections and no format notes; nothing is left for a human to decide.

<details><summary>What was checked</summary>

- Previous review (of `7e07ecc`): it had no findings, small corrections or format notes, so there is nothing to repair. Between `7e07ecc` and this head the folder has no change; the commit in between edits `TauCetiRoadmap/ClassicalArithmeticCompletion/README.md` only.
- The changed line, and the passages that cite the same supplier (README lines 1289 and 1325 in §5.8, and the Tau Ceti list at 2397–2400), were read against `Completed/GlobalNumberFields/README.md` and the pinned Tau Ceti.
- Automatic checks: all passed on this head. The dependency check, rerun by hand, reports `depcheck: 42 roadmaps, 354 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean` exits 0 with exactly two `declaration uses sorry` warnings (lines 140, 160). `Suggested.lean` is unchanged.
- The pull request changes nothing outside the 18 roadmap folders it names as its own.
- The seeded sample: none of its fifteen targets falls in the changed line or in a passage the change affects, so no source locator was re-read. The README flags no locator as unverified.

</details>

## Verified sound

| Statement | Instances tried and values on each side | Result |
|---|---|---|
| Changed line 2478: the link `../../Completed/GlobalNumberFields/README.md` | From `TauCetiRoadmap/BianchiModularForms/` it resolves to `Completed/GlobalNumberFields/README.md`, present at head. The old target `TauCetiRoadmap/GlobalNumberFields/README.md` is absent at `e4921d5`. | Repairs a broken link |
| Same bullet: "(Layers 2 and 9)" for `Modulus`, `RayClassGroup`, `idealClass`, `RayClassCharacter`, `HeckeCharacter`, `IsFiniteOrder` | Archived README: Layer 2 at line 279 (moduli, ray class carriers), Layer 9 at line 508 (Hecke and ray class characters). `rayClassQuotient` is in Layer 7 (line 469); the bullet gives it no layer. | Sound |
| Cited `HeckeCharacter.isFiniteOrder_iff_exists_rayClassCharacter` | K = ℚ, χ = 1: order 1; pullback from RayClassGroup(1) = 1; both true. χ = ‖·‖^{it}, t ≠ 0: infinite order (`isFiniteOrder_normPow_iff`: s = 0 only); nontrivial on ℝ_{>0}, which pullbacks kill; both false. | Holds |
| Cited `ker_rayClassQuotient` (kernel = `raySubgroup 𝔪`) | K = ℚ, 𝔪 = 1: target Cl(ℤ) = 1, kernel all of C_ℚ; `raySubgroup 1` is the image of Ẑ^× × ℝ^×, all of C_ℚ since 𝔸^× = ℚ^×·(Ẑ^× × ℝ_{>0}). | Holds |
| Headline `finrank_H1_sub_cuspidal` (untouched) | K = ℚ(i), 𝔫 = 𝔞 = (1): one cusp; diag(−1,1) fixes ∞ with tr² = 0 ≠ −4 = 4·det, so right side 0. GL₂(ℤ[i])^ab finite, so H¹ = 0, left side 0 − 0 = 0. | Holds |
| Headline `cuspidalH1_sl2Image_eq_bot_iff` (untouched) | 14 listed discriminants = those of d ∈ {1, 2, 3, 5, 6, 7, 11, 15, 19, 23, 31, 39, 47, 71}: −4, −8, −3, −20, −24, −7, …, −71. d = 43 (−43) not listed; cuspidal space nonzero there. | Holds |

- Library declarations opened at the pins: 11. Tau Ceti: `Modulus` (`RayClass/Modulus.lean:98`), `RayClassGroup` (`RayClass/Basic.lean:130`), `idealClass` (`:182`), `RayClassCharacter` (`RayClass/Character/Basic.lean:62`), `HeckeCharacter` (`HeckeCharacter/Basic.lean:70`), `IsFiniteOrder` (`:80`), `isFiniteOrder_iff_exists_rayClassCharacter` (`HeckeCharacter/FiniteOrder.lean:81`), `rayClassQuotient` (`Ideles/Ray/ClassQuotient.lean:214`), `ker_rayClassQuotient` (`:316`). Mathlib: `DoubleCoset.doubleCoset` (`GroupTheory/DoubleCoset.lean:37`), `DoubleCoset.setoid` (`:75`).
- Cross-roadmap citations resolved: every relative link of the README has its target at this head (0 missing). GlobalNumberFields Layers 2, 7 and 9 found as headings.
- Citation resolver: no unresolved cross-roadmap citation. Its eight "Lean names found nowhere" are LMFDB knowl ids (`mf.bianchi.weight2`, `ec.q_curve`, …), not Lean names.
- Elaboration: exit 0, two `sorry` warnings, nothing else. Signatures: both theorems carry `[IsTotallyComplex K]` and `Fact (finrank ℚ K = 2)` explicitly; no change to compare.
- Description against the head: "`BianchiModularForms` (1)" in the archived-links row, "changes no `Suggested.lean`" and "does not add, remove or restate any target" all hold for this folder. No sentence is contradicted and no change is left unstated.
- Merge base against head: 10 layers at both; no layer or item removed or retitled; no heading or Lean declaration changed.
- Source locators checked against the text: 0 (the change touches no sourced statement).

Overlap check: read HilbertModularForms, MaassForms and EllipticCurvePeriodsAndModularParametrizations (main), SiegelModularForms, AutomorphicLFunctionsAndLocalFactors, CongruenceSpectralGap and QuasiRiemannHypothesis (open). HilbertModularForms (README line 2574) and MaassForms (line 1844) defer Bianchi forms to this roadmap. The change moves no ownership; nothing shared.

Source independence: changed passages only; 1 passage compared with 0 sources (a relative link path, which the cited folder forces), none shared. The arrangement was not compared (no layer added, removed or reordered); the largest share of locators is unchanged from the text on `main`.

Research link: the roadmap builds the weight-two Bianchi forms, Hecke theory and `L`-functions used by the imaginary-quadratic elliptic-curve modularity work, and states Cremona's (1984) and Vogtmann's (1985) results on cuspidal cohomology of Bianchi groups; README Summary and References.

## Not verifiable

- Swan 1971 (Adv. Math. 6): recorded `uncertified` and cited by locator. The change does not touch the passages that cite it.

## Source issues

- none

## For the human reviewers

- none
