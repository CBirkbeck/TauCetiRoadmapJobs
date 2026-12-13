# Review of LocalGaloisDeformationRings (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 changed lines since `9df4214`. All eight changed lines only respell citations of three suppliers by the ids their headings carry (AdelicAlgebraicGroups §3.4 and §4.4, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.3 and §R07.5.10, IntegralHeckeAndGaloisDeterminants Layers 0–1); each resolves to a section that states what is used, and no statement changes. No finding: accepted, with two format notes, not blocking. Nothing is left for the human reviewers.

## N01 — Another open pull request adds a different §SR.5.4 to SmoothRepresentationsOfLocalGroups

This pull request's §SR.5.4 of SmoothRepresentationsOfLocalGroups, cited by the same consumer that cites §1.26, shares its id with the §SR.5.4 that #4856 adds there. The second to merge renumbers its addition and its citations. Nothing in LocalGaloisDeformationRings changes.

## N02 — One citation of IntegralHeckeAndGaloisDeterminants keeps the older spelling

In the paragraph on Tau Ceti's Kummer maps just before the supplier contracts (line 4220) the supplier's layers are still written "Layers IHG.0–IHG.1", while the Needs line of 3.7.2 now writes "Layers 0–1" for the same two layers. Both resolve (the supplier's build guide uses the prefixed form); one spelling would read better.

## Previous findings

The previous report had no finding (R) and no small correction; its one remark is accounted for here.

- N01 — not repaired (nothing to repair in this folder): both #4856 and this pull request still add a §SR.5.4 to SmoothRepresentationsOfLocalGroups; written again as N01.

## Verified sound

**Adversarial table.** The diff changes no statement; the rows are for statements the changed citations point at.

| statement | instances tried | values computed | result |
|---|---|---|---|
| AdelicAlgebraicGroups §3.4, class-number finiteness, as used by 2.27 and 6.30 | `GL₁/ℚ`, `U=Ẑ^×`; `GL₁/ℚ(√−5)`, maximal `U` | `ℚ^×\𝔸_f^×/Ẑ^×` = class group of ℤ, 1 class; class number 2: finite in both, any linear `G`, no compactness at ∞ needed | covers the definite unitary use |
| AdelicAlgebraicGroups §4.4, level quotients and stabilizers | `G_a/ℚ`, integral `U^p` | `Γ=ℤ[1/p]`, dense in `ℚ_p`: stabilizers not discrete in general; 6.30 asks only for prime-to-`p` finite stabilizers at small `U` | consistent with 6.30's wording |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.3 against the weight-family Check of 3.5 | `s_m=(p−1)p^m`; `s=1/2`, `p` odd | `⟨ε⟩^{s_m}=ε^{s_m}` since `ω^{p−1}=1`: integer exponent, crystalline; `T_{s_m}=(1+p)^{s_m}−1`, valuation `m+1`, distinct, →0; `x↦x^{1/2}` on `1+p^kℤ_p` is no integer power: not Hodge–Tate | criterion gives exactly what the Check uses |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.5.10 as used by 4.2 | heading and first sentence | the section proves `savittResidualTypes` for potentially crystalline `ρ:G_{ℚ_p}→GL₂(E)` of tame type: the residual classification 4.2 imports | same object, same base field `ℚ_p` |
| IntegralHeckeAndGaloisDeterminants Layers 0–1 as used by 3.7.2 | rank 2, determinant `δε` | Layer 0: determinant polynomial laws; Layer 1: Cayley–Hamilton algebras and reconstruction; 3.7.2 uses a degree-2 law with determinant `δε` and its Cayley–Hamilton action | both layers used, nothing beyond them |

The rows for the untouched statements stand as in the previous review, of `9df4214`.

**Citations of the changed text.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.27 | AdelicAlgebraicGroups §3.4, §4.4 | yes, on main | yes: class-number finiteness; double cosets, level quotients, stabilizers | same sections as before, respelled |
| 2.27 | DeformationAndDerivedPatchingAlgebra Layer 5, §6.7 | yes, at this pull request's head (the folder is its own) | yes: balanced modules and ring-module patching; generic and special components, module cycles `Z_D(M)` | citation untouched by the diff |
| 2.27 | SmoothRepresentationsOfLocalGroups SR.0, SR.1.2, SR.5 | yes, at this pull request's head (the folder is its own) | yes: the smooth category; level algebras and the double-coset ring; integral local families for `GL_n` | citation untouched by the diff |
| 3.5 | PadicLocalLanglandsForGL2Qp §0.4 | yes, on main | yes: reduced `O`-torsion-free potentially semistable and crystalline quotients of the framed ring, with the finite local algebra criterion and uniqueness | citation untouched by the diff |
| 3.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.3 | yes, on main | yes: Hodge–Tate iff locally algebraic with integer exponents | used by the Check only, as the line says |
| 3.7.2 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes, on main | yes: determinant laws, Cayley–Hamilton algebras | |
| 3.7.2 | PadicLocalLanglandsForGL2Qp §§3.1–3.3, 5.2, 5.4–5.6, 5.12 | yes, on main | yes: Montréal functor and the mod `p` dictionary; blocks; `R^{ps,δ}_B` as a degree-two determinant-law ring (also at `p=2`); the `R=T` comparisons; Kisin rings | citation untouched by the diff |
| 4.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.5.10 | yes, on main | yes: `savittResidualTypes` | roadmap name now written before the id |
| 6.30 (text and Needs) | AdelicAlgebraicGroups §3.4 (`Reduction.finite_classes`), §4.4 | yes, on main | yes; the name is declared in that roadmap's `Suggested.lean` and on §3.4's record line | |
| Exact supplier contracts, two entries | AdelicAlgebraicGroups §3.4, §4.4 | yes, on main | yes, as for 2.27 and 6.30 | |

- Source locators checked against the text, 3: of the seeded sample only 3.5 lies in a changed passage (its Needs line). Wang–Erickson, Theorems 6.1, 6.4 and 6.6 (arXiv 1501.05629v4, printed pp. 46, 48, 49): quotients of `A` with the factorization criterion for finite `E`-algebras, semistable in `[0,h]`, of Hodge type `v`, and potentially semistable or crystalline of given Galois type; proof of 6.6 through a Galois `L/K` with `I_L ⊆ ker T` and `N=0`. They support 3.5 as written.
- Library and supplier declarations opened, 1: `Reduction.finite_classes` (`TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean`).
- Cross-roadmap citations resolved, 12 (the table above): eight respelled by the diff, all on main, and four untouched ones of the same sections (two on main, two at this pull request's head); every supplier is earlier in the merge order.
- Record: against the merge base the folder still changes by 19 insertions and 1 deletion (§1.26 and one consumer sentence); no heading, layer, id or tag is removed or renamed. The 16 lines changed since `9df4214` are those of main, brought in by the merge.
- Pull request's text against the head: the row for §1.26 and its consumer stands; the sentences on this folder are unchanged and true. The description counts five changed Lean files and 24 READMEs; this head has four and 24, and the pull request's current head, two commits later in other folders (this folder is identical there), has five. No sentence about this folder is contradicted.
- Overlap check: read PotentialAutomorphyInfrastructurePartII, GlobalGaloisDeformations, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting, PotentialModularityAndCompatibleSystems, PadicLocalLanglandsForGL2Qp, LocalGaloisDeformationRingsPartII as in the previous review; nothing shared, and the change touches no ownership. The other open pull requests that change this folder merge cleanly in it; the one reported conflict is in another folder.
- Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`.
- Automatic checks: all passed on this head for this folder (the other folders the pull request changes are its own). `lake env lean` on the unchanged `Suggested.lean`: exit 0, three `sorry` warnings only.

Source independence: changed passages only; the 8 changed lines are citations of other roadmaps and hold no prose from a source; 1 passage (3.5's statement) compared with 1 source (Wang–Erickson §6): no shared wording. Largest share BIP23 for the pull request's own addition; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is Böckle–Iyengar–Paškūnas's theorem (Forum Math. Pi, 2023) that framed local deformation rings at `p` are complete intersections whose components are indexed by characters of `μ_{p∞}(K)`; CompletedCohomologyAndLocalGlobalCompatibilityPartII uses it for density of crystalline points and faithfulness of patched modules. Rests on §1.26, BIP23 §1 and that roadmap's §§4.1–5.2.

## Not verifiable

- [KisinPST], (2.7.5)–(2.7.7) and Theorem (2.5.5), cited by 3.5: the publisher's page refused the sources service and no other legal copy was tried; the locators are untouched by this change and are corroborated by Wang–Erickson's attributions at Theorems 6.1 and 6.6.
- BIP23 corrigendum (Forum Math. Pi 12 (2024), e5): only arXiv v2 is readable through the sources service, so whether it touches Corollaries 3.38, 4.19 or 4.21–4.22 was not checked.

## Source issues

- none

## For the human reviewers

- none
