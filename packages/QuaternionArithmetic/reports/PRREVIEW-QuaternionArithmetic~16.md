# Review of QuaternionArithmetic (pull request #5144 at 0e8b065)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines in this folder since `4f8d072`; this round reads the pull request's title and description against the head. For this folder they agree with it: one new section (0.8, last unit of Layer 0), the needs line of 3.4 extended by 0.8, entries added to the roadmap's own lists, no Lean change, and the stated conflicts with other open pull requests. No finding and no small correction; one format note on untouched text is carried over. Nothing new is left for a human beyond the standing note on Voight's share of the locators.

## N01 — Untouched text: the supplier contracts give library line numbers that have drifted

Carried from the previous review, unchanged. In *Exact supplier contracts*, line 239 places `map_star_of_algEquiv`, `reducedTrace_eq_of_algEquiv` and `normForm_eq_of_algEquiv` at "lines 106, 93, 114" of `Algebra/Quaternion/AlgEquiv.lean`; at the pin they stand at 111, 98 and 120. Line 286 places `invMap_brauerGroupEquivBr_quaternionClass_eq_half_iff` at "line 79"; it is at 100. The name and file suffice (for a separate pull request).

## Previous findings

The previous review, of `4f8d072`, had no finding (R) and no small correction. Its one remark:

- N01 — not repaired: line 239 still reads "(`Algebra/Quaternion/AlgEquiv.lean`, lines 106, 93, 114)" and line 286 "(line 79)"; written again above as N01.

## Verified sound

| Statement (README line) | Instances tried | Values computed (both sides) | Result |
| --- | --- | --- | --- |
| §0.8: `nrd x = x₀² − a·x₁² − b·x₂² + ab·x₃²` (76–78), cited by the description as "the norm form" | `a = b = −1`, `x = 1+i+j+k`; `x = k` general `a, b` | `x·x̄ = 1+1+1+1 = 4`, formula `1+1+1+1 = 4`; `k·(−k) = −k² = ab`, formula `ab` | holds |
| §0.8: `σ : Q ≃ M₂(A)` exists only if `2, a, b ∈ A^×` (144–146) | Gram matrices of `trd(xy)` on `1,i,j,k` and of `tr(XY)` on matrix units | `diag(2, 2a, 2b, −2ab)`, determinant `−16a²b²`; matrix units: one swap block, determinant `−1`; so `16a²b² = u²`, `u` a unit | holds |
| 3.4 needs line "0.8 for `B̂^×` as a restricted product and `Ô^× = ∏_v O_v^×` in it" (1635–1637), which the description quotes | §0.8 lines 897–926 | §0.8 states `B̂^× ≃ Πʳ(B_v^×, O_v^×)` (907–915) and `Ô^×` as the integral subgroup (922); Layer 0 precedes Layer 3 | holds |
| Description: "the item on Layers 4 and 5 … directly follows the sentence '3.4 also needs §0.8.'" | README 3212–3213 | line 3212 is "3.4 also needs §0.8."; line 3213 opens "**Layer 4** (indefinite) … **Layer 5** (mass)" | agrees |

The rows for the untouched statements stand as in the previous review, of `4f8d072`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.8 | AdelicAlgebraicGroups AA.1.2 *restricted-product-comparison* | yes, on main (§1.2, "Adelic points as a restricted product") | yes | identified, not consumed; supplier unchanged on main since the merge base |
| 3.4 | AdelicAlgebraicGroups AA.5.3; ClassicalArithmeticCompletion 7.72, 7.78; GlobalNumberFields Layers 4, 6; HilbertModularVarietiesAndShimuraCurves §R18.5.16a | yes, on main | yes, as in the previous review | none of these folders changed on main since the merge base |

- **Changed passages:** none in the folder (0 lines since `4f8d072`); the manifest and toolchain pins are unchanged.
- **Library declarations opened at the pin:** 6 (the four of N01 with their lines; `toSubmodule_standardOrder`; `ContinuousMulEquiv.restrictedProductUnits` with `RestrictedProduct.unitsEquiv`).
- **Source locators:** the diff adds none; no target of the seeded sample lies in a changed passage.
- **Cross-roadmap citations resolved:** 6 distinct sections, all on main.
- **Dependency check:** `depcheck: 30 roadmaps, 147 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- **Automatic checks:** all passed at this head. **Elaboration:** `Suggested.lean` exits 0 with 30 `declaration uses sorry` warnings and nothing else.
- **Record:** 11 layers at the merge base and at the head; one heading added (`0.8`); the one line removed against main is the end of 3.4's needs line, which returns with the clause on 0.8 appended.
- **Pull-request text against this head, for this folder:** title; twelve sections in six READMEs (1 + 3 + 2 + 3 + 2 + 1); "README files only (6); no Lean file changes" (the diff against main is six README files, 1673 insertions, 25 deletions, nothing outside the six folders); 0.8 at the end of Layer 0 under an unused id; the lists that gain entries; 3.4's needs line gaining 0.8; the pinned declarations 0.8 names and the `GL_1(B)` case of AA.1.2 "derived … and not consumed" (README 48–49, 362, 915); the seven pull requests conflicting in this README, as the overlap data has them, with the stated resolution; "Every cited roadmap is on `main`". Each agrees with the head; no change of the folder is left unstated.

Overlap check: read ArithmeticFuchsianGroups, AbelianVarietiesOverFiniteFields, HilbertModularForms, and also AdelicAlgebraicGroups; nothing shared beyond the general restricted-product comparison AA.1.2, owned by AdelicAlgebraicGroups, of which §0.8 names its unit-group statement as the `GL_1(B)` instance. Ownership against the heads of the conflicting open pull requests was not checked beyond the overlap data.

Source independence: 0 passages compared (changed passages only: the folder did not change); largest share voight, 186 of 188 bracketed locators; contents not compared, as no layer is added, removed or reordered.

Research link: Layers 5–7 give the Eichler mass and class number formulas and Brandt matrices used by Dembélé and Voight (2013) to compute Hilbert modular forms; Layers 8–9 the Shimura curves `X_0(D;N)` and Rotger's (2004) polarized orders behind the LMFDB pages; §0.8 supplies the `B̂^×` of the dictionary 3.4. Rests on the README summary and References.

## Not verifiable

- The description's account of where each of the seven conflicting pull requests touches this README (the needs line of 3.4 and the build-order item on Layers 4 and 5): their heads were not among the checkouts available; that the seven conflict in this file is confirmed by the overlap data.
- The third-party Lean development the description names as the origin of the list of sections: not part of this folder and not opened.
- The description's statements about the five other folders of the pull request were not checked here; each has its own review.

## Source issues

- none

## For the human reviewers

- Voight's book carries 186 of the 188 bracketed locators. The arrangement was compared with its contents in earlier rounds; this change adds no layer, so it was not compared again.
