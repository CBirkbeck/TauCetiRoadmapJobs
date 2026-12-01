# Review of BianchiModularForms (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The one changed line repoints the global-number-fields link in the supplier contracts (README line 2478) from a folder that does not exist to the archived roadmap under `Completed/`. The new target exists, and the bullet's citations (Layers 2 and 9 there, and every declaration the bullet names) resolve at that README and in the pinned Tau Ceti. The previous review's only finding (`Doset`) is repaired on `main`. Accepted with no findings, no small corrections and no format notes; nothing is left for a human to decide.

<details><summary>What was checked</summary>

- Previous review (of `32c8acc`): its R01, "`Doset` is not a declaration of the pinned Mathlib", is repaired. README lines 2373–2374 now read "the double coset `DoubleCoset.doubleCoset` and its relation `DoubleCoset.setoid` (`Mathlib/GroupTheory/DoubleCoset.lean`)". Both names are at the pin (`DoubleCoset.lean:37`, `:75`).
- The changed line, and the passages that cite the same supplier (README lines 1289, 1325 in §5.8, and the Tau Ceti list at 2397–2400), were read against `Completed/GlobalNumberFields/README.md` and the pinned Tau Ceti.
- Automatic checks: all passed on this head. Rerun by hand, the gate reports every content counter at 0, and the dependency check reports `depcheck: 42 roadmaps, 354 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean` exits 0 with exactly two `declaration uses sorry` warnings (lines 140, 160). `Suggested.lean` is unchanged.
- The pull request changes nothing outside the 18 roadmap folders it names as its own.
- The seeded sample: none of its fifteen targets falls in the changed line or in a passage the change affects, so no source locator was re-read. The README flags no locator as unverified.
- Automatic checks set aside as false positives: the outside-folder check, rerun by hand without the list of this pull request's folders, names the 17 other roadmap READMEs this pull request revises. They are its own folders, not changes outside it.

</details>

## Verified sound

| Statement | Instances tried and values on each side | Result |
|---|---|---|
| Changed line 2478: the link `../../Completed/GlobalNumberFields/README.md` | From `TauCetiRoadmap/BianchiModularForms/` it resolves to `Completed/GlobalNumberFields/README.md`, present at head and at `e4921d5`. The old target `TauCetiRoadmap/GlobalNumberFields/README.md` is absent at `e4921d5`. | Repairs a broken link |
| Same bullet: "(Layers 2 and 9)" for `Modulus`, `RayClassGroup`, `idealClass`, `RayClassCharacter`, `HeckeCharacter`, `IsFiniteOrder` | The archived README has Layer 2 at line 279 (moduli, `RayClassGroup`, `idealClass`) and Layer 9 at line 508 (`HeckeCharacter`, `RayClassCharacter`, `IsFiniteOrder`). `rayClassQuotient` is in its Layer 7 (line 459), and the bullet gives it no layer. | Sound |
| Cited `HeckeCharacter.isFiniteOrder_iff_exists_rayClassCharacter` (finite order ↔ pullback of a ray class character) | K = ℚ, trivial χ: order 1, and RayClassGroup(1) ≅ Cl(ℤ) = 1, so both sides true. χ = ‖·‖^{it}, t ≠ 0: infinite order, and nontrivial on ℝ_{>0}, which every pullback kills, so both sides false. Odd order-4 χ mod 5: needs 5·∞, \|RayClassGroup(5∞)\| = 4, so both sides true. | Holds |
| Cited `ker_rayClassQuotient` (kernel = `raySubgroup 𝔪`) | K = ℚ, 𝔪 = 1: the target is Cl(ℤ) = 1, so the kernel is C_ℚ. `raySubgroup 1` is the image of Ẑ^× × ℝ^×, which is all of C_ℚ because 𝔸^× = ℚ^×·(Ẑ^× × ℝ_{>0}). | Holds |
| Headline `finrank_H1_sub_cuspidal` (untouched) | K = ℚ(i), 𝔫 = 𝔞 = (1): one cusp. diag(−1,1) fixes ∞ with tr² = 0 ≠ −4 = 4·det, so the right side is 0. GL₂(ℤ[i])^ab is finite, so H¹ = 0 and the left side is 0 − 0 = 0. ℕ-subtraction is safe since `cuspidalH1 ≤ H1`. | Holds |
| Headline `cuspidalH1_sl2Image_eq_bot_iff` (untouched) | K = ℚ(i), discriminant −4: in the list, and H¹_cusp(PSL₂(ℤ[i])) = 0. K = ℚ(√−43), discriminant −43: not in the list, and the cuspidal space is nonzero (Vogtmann). The list has 14 entries, matching d ∈ {1, 2, 3, 5, 6, 7, 11, 15, 19, 23, 31, 39, 47, 71}. | Holds |

- Library declarations opened at the pins: 11. Tau Ceti: `Modulus` (`RayClass/Modulus.lean:98`), `RayClassGroup` (`RayClass/Basic.lean:130`), `idealClass` (`:182`), `RayClassCharacter` (`RayClass/Character/Basic.lean:62`), `HeckeCharacter` (`HeckeCharacter/Basic.lean:70`), `HeckeCharacter.IsFiniteOrder` (`:80`), `isFiniteOrder_iff_exists_rayClassCharacter` (`HeckeCharacter/FiniteOrder.lean:81`), `rayClassQuotient` (`Ideles/Ray/ClassQuotient.lean:214`), `ker_rayClassQuotient` (`:316`). Mathlib: `DoubleCoset.doubleCoset`, `DoubleCoset.setoid`.
- Cross-roadmap citations resolved: 15 relative links in the README, all present at this head (before the change, 14 of 15). GlobalNumberFields Layers 2, 7 and 9 were found as headings.
- Citation resolver: no unresolved cross-roadmap citation. Its eight "Lean names found nowhere" are LMFDB knowl ids in the References (`mf.bianchi.weight2`, `ec.q_curve`, …), not Lean names.
- Elaborated signatures: the three definitions without `[NumberField K]` (`cusps`, `cuspidalHom`, `cuspidalH1`) match the README's statement that they make sense over any field. Both theorems carry `[NumberField K]`, `[IsTotallyComplex K]` and `Fact (finrank ℚ K = 2)`.
- Description against the head: "`BianchiModularForms` (1)" under the archived-links row, "changes no `Suggested.lean`" and "does not add, remove or restate any target" all hold for this folder. No sentence is contradicted, and no change is left unstated.
- Merge base against head: no layer or item removed or retitled (10 layers at both). No heading or Lean declaration changed.

Overlap check: read HilbertModularForms, MaassForms and EllipticCurvePeriodsAndModularParametrizations (main), SiegelModularForms, AutomorphicLFunctionsAndLocalFactors, CongruenceSpectralGap and QuasiRiemannHypothesis (open). HilbertModularForms (README line 2574) and MaassForms (line 1844) defer Bianchi forms to this roadmap. The change moves no ownership; nothing shared.

Source independence: changed passages only; 1 passage compared with 0 sources (a relative link path and a list of library declaration names, which the cited objects force). The arrangement was not compared (no layer added, removed or reordered). The largest share of locators is unchanged since the accepted text.

Research link: the roadmap builds the weight-two Bianchi forms, Hecke theory and `L`-functions that Boxer–Calegari–Gee–Newton–Thorne (2025, Ramanujan and Sato–Tate for Bianchi forms) and the imaginary-quadratic elliptic-curve modularity work use, and it formalizes Cremona's (1984) and Vogtmann's (1985) results; README Summary and References.

## Not verifiable

- Swan 1971 (Adv. Math. 6): recorded `uncertified` in the manifest and cited by locator. The change does not touch the passages that cite it.

## Source issues

- none

## For the human reviewers

- none
