# Review of ModularForms (pull request #3534 at 2a3a11d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `c5393aa`. The new subsection of §9.1 (the reflected conjugate `f^ρ`, the Fourier, Sturm and imaginary-axis criteria, and its Checks) was recomputed statement by statement and is correct as written; the two readable new sources (Rankin, Booker) support what they are cited for, no layer or item of the README on `main` is removed, and `Suggested.lean` is unchanged and elaborates. Accepted, with four small corrections (two of them about untouched text) and three format notes, none blocking. Two points are left to the human reviewers: the status of the cited outside Lean file and of one publisher-hosted link.

## C01 — The new subsection does not say that `f^ρ` and its coefficient identity are already in the pinned Tau Ceti

An implementer reading "put f^ρ(z)=conj f(−z̄)" and "Apply the bound … to f and f^ρ at the same level" would rebuild the conjugate form, although the pin has it: `ModularForm.conj` (for any `𝒢' ≤ J⁻¹𝒢J`, which is the hypothesis "J normalizes Γ" when `𝒢' = 𝒢`), `ModularForm.conj_apply`, `ModularForm.qExpansion_conj` (coefficients conjugated, for every positive strict period `h`) and `ModularForm.conj_mem_modFormCharSpace` (nebentypus χ goes to χ⁻¹), all in `TauCeti/NumberTheory/ModularForms/Conjugate.lean`; the newform case is `HeckeRing.GL2.Newform.isSelfDual_iff_forall_im_coeff_eq_zero` in `Newforms/SelfDual.lean`. I stated the Fourier and the Sturm criterion against these declarations and `ModularForm.eq_of_sturm_bound`, and both elaborate, so the three criteria are new but their carrier is not. The subsection also has no `*Needs:*` line of its own (the one before it, line 819, lists neither the Sturm bound nor the conjugate form).

The smallest change: one sentence saying that `f^ρ` is the pinned `ModularForm.conj`, and a `*Needs:*` line after the Checks naming those declarations, `ModularForm.eq_of_sturm_bound` and Mathlib's `ModularFormClass.qExpansion_inj`.

## C02 — "Restriction to a subgroup preserves and reflects the condition" holds by definition

In the first paragraph of the subsection (line 826). Fixedness is defined as an equality of functions on the upper half-plane, and restriction to a subgroup does not change the function, so as a target this asks an implementer for nothing. If it is meant as a sanity check that the definition is level-free, it would read better as a remark ("the condition does not depend on the group") than as a "Prove that".

## C03 — Untouched text: the Sturm declarations carry a `TauCeti.` prefix they do not have at the pin (README, the supplier table at line 85 and the Tau Ceti contracts, lines 1522–1524)

The new Sturm criterion sends the reader to this bound. In `TauCeti/NumberTheory/ModularForms/SturmBound.lean` the three theorems are declared in the root namespace `ModularForm`; `#check @TauCeti.ModularForm.eq_of_sturm_bound` fails at the pin and `#check @ModularForm.eq_of_sturm_bound` succeeds. The names are `ModularForm.sturm_bound_finiteIndex`, `ModularForm.sturm_bound_finiteIndex_SL2Z` and `ModularForm.eq_of_sturm_bound`. For a separate pull request.

## C04 — Untouched text: "EllipticPeriods §2.4" names a roadmap that is neither on `main` nor in an open pull request (README, downstream consumers, line 1338)

A reader who looks for that consumer finds nothing. Say that it is a planned roadmap, or name the roadmap that does consume the comparison `g₂ = (4π⁴/3)E₄`. For a separate pull request.

## N01 — The new subsection is written in TeX (`$f^\rho$`, `\mathrm{GL}_2(\mathbb R)`, `\lfloor…\rfloor`), the rest of the README in Unicode

Lines 823–850. On the project site the delimiters are shown raw. Write it as the neighbouring sections do: `f^ρ(z) = conj f(−z̄)`, Γ₁(N), `0 ≤ n ≤ ⌊max(0,kd)/12⌋`, χ=χ⁻¹.

## N02 — Two citations of the subsection could point where a reader can follow them

The identity theorem is cited by a link into a publisher's sample chapter with a PDF page (`#page=22`); the input an implementer uses is Mathlib's `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq` (`Mathlib/Analysis/Analytic/IsolatedZeros.lean`), and the book is cited well enough by "Ch. 2, Theorem 4.8". The Booker entry in the references has no year and no arXiv number in its text (arXiv:2512.05945v1, 2025).

## N03 — Untouched text: the literal self-duality item of §9.1 (lines 800–804) is realised at the pin and could say so

`HeckeRing.GL2.Newform.IsSelfDual`, `HeckeRing.GL2.Newform.isSelfDual_iff_forall_im_coeff_eq_zero` and `HeckeRing.GL2.Newform.IsSelfDual.inv_χ` (`Newforms/SelfDual.lean`) are its first two bullets; an `*In Tau Ceti:*` line after the item would record it. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `f^ρ(z)=conj f(−z̄)` is a weight-k form on J⁻¹ΓJ | f=Σaₙq_hⁿ, h>0 real; J=diag(−1,1) | conj(e^{2πin(−z̄)/h})=e^{2πinz/h}, so f^ρ=Σ conj(aₙ)q_hⁿ; equals pinned `ModularForm.conj_apply` | true | C01: name the pinned form |
| Restriction preserves and reflects fixedness | Γ'≤Γ, same function | both sides are the same equality of functions | true by definition | C02 |
| Agreement with literal self-duality on newforms | Δ; a form with a coefficient i | Δ: all aₙ∈ℤ, fixed, and `conj`=self; coefficient i: conj gives −i, neither holds | true (both are "all aₙ real") | none |
| Nonzero fixed form of nebentypus χ has χ=χ⁻¹ | quartic χ mod 5; f=0 | f^ρ has nebentypus conj χ=χ⁻¹; χ(2)=i≠−i so the two character spaces meet in 0; f=0 is fixed for every χ | true; "nonzero" needed | none |
| Fourier criterion, any positive strict period h | E₄, iE₄, iΔ; h=1 and h=2 at full level | E₄: a₀=1 real, fixed; iE₄: a₀=i; iΔ: a₁=i; expansion in q₂ has the same coefficients at even exponents | true in both directions | none |
| Sturm criterion, 0≤n≤⌊max(0,kd)/12⌋ | d=1: k=−2, 0, 4, 12; Γ₀(2), k=2 (d=3) | k=−2: f=0, bound 0; k=0: f=c, fixed iff a₀=c real; k=4: bound 0; k=12: bound 1, E₁₂+iΔ has a₀=1 real and a₁=65520/691+i, not fixed; Γ₀(2): bound 0, dim M₂=1 | true; bound equals `(k*d).toNat/12` of `ModularForm.eq_of_sturm_bound` | none |
| Imaginary-axis criterion | E₄, iΔ, a non-modular holomorphic f | f^ρ(iy)=conj f(iy); E₄(iy)∈ℝ; iΔ(iy)∈iℝ∖{0}; {iy} has limit points in ℍ, connected | true; only holomorphy used | none |
| Checks: Eₖ fixed; E₄ against iE₄ at n=0; iΔ needs n=1 | k=4, 12 | ⌊4/12⌋=0, ⌊12/12⌋=1; a₀(iΔ)=0, a₁(iΔ)=i | all true, each tests an endpoint | none |

- Source locators checked against the text: 4 (Rankin p. 257, the definition of f^K, the real-coefficient criterion and the name "real modular form", `Ano` lines 82–89; Booker abstract, Theorem 1.1, Remark 1.2(4), `Boo25` lines 7–8, 22–27, 49–52).
- Library declarations opened at the pin: `ModularForm.conj`, `ModularForm.conj_apply`, `ModularForm.qExpansion_conj`, `ModularForm.conj_mem_modFormCharSpace` (`TauCeti/NumberTheory/ModularForms/Conjugate.lean`); `HeckeRing.GL2.Newform.IsSelfDual` and its coefficient criterion (`Newforms/SelfDual.lean`); `ModularForm.eq_of_sturm_bound` (`SturmBound.lean`); Mathlib `ModularFormClass.qExpansion_inj`, `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`.
- Scratch statements: the Fourier criterion (`ModularForm.conj hJ f = f ↔ ∀ n, ((qExpansion h f).coeff n).im = 0`, with `0 < h`, `h ∈ 𝒢.strictPeriods`, `hJ : 𝒢 ≤ ConjAct.toConjAct J⁻¹ • 𝒢`) and the Sturm criterion (with `[𝒢.IsFiniteRelIndex 𝒮ℒ] [DiscreteTopology 𝒢.strictPeriods]`) both elaborate; no hypothesis beyond the README's was needed.
- README at the merge base against the head: 12 layers, none removed or retitled; 37 lines added, none deleted; no file changed outside the folder.
- `Suggested.lean`: unchanged; elaborates with 11 `sorry` warnings and nothing else. No declaration added, so no one-tactic probe and no signature comparison was due. The new criteria are items of §9.1, not headline theorems of the roadmap.
- Dependency check: `depcheck: 22 roadmaps, 98 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier.
- Automatic checks: the only failures are of form, TeX delimiters and TeX-only syntax in the new subsection (N01).
- Pull-request text against the head: title and description agree with the change (an extension of §9.1, Rankin, Booker and AINTLIB cited); nothing to correct.

Overlap check: read HalfIntegralWeightModularForms, MaassForms, EisensteinIdealAndRationalTorsion, BianchiModularForms, ThetaSeries; nothing shared (MaassForms' reflection `z ↦ −z̄` acts on Maass forms without conjugation, BianchiModularForms' conjugate form is for Bianchi forms; no roadmap states a real-coefficient criterion for holomorphic forms).

Source independence: changed passages only: 4 passages compared with 2 sources (Rankin, Booker), none shared beyond the terms "real modular form" and "self-dual"; largest share of the new locators Booker, 3 of 6; no layer added, removed or reordered, so the arrangement was not compared. Stein–Shakarchi and Sturm were not read.

Research link: The subsection ties the roadmap's self-dual newforms to forms with real Fourier coefficients, as in Rankin 1982 (real modular forms at full level) and Booker 2025 (sign patterns of real-coefficient cusp forms in new subspaces); it rests on those two texts as read and on the README's §9.1.

## Not verifiable

- Stein–Shakarchi, *Complex Analysis*, Ch. 2, Theorem 4.8: the linked publisher file is on a host the sources service does not classify; not read. The statement used is Mathlib's identity theorem, opened at the pin.
- Sturm 1987 (classical bound): recorded as uncertified; cited by locator only.
- Diamond–Shurman §§5.9, 6.5 (the seeded target "9.1 Galois transport and self-duality", untouched text): recorded as uncertified.
- The other seeded targets lie in passages the change neither touches nor affects; not re-read.

## Source issues

- none

## For the human reviewers

- **Licence.** The references cite a Lean file of the outside repository AINTLIB (`projects/LeanModularForms/LeanModularForms/Issues/Issue55.lean`, the author's own); its page shows no licence. `Suggested.lean` is unchanged, so no declaration is adapted from it.
- **Licence.** The identity-theorem link (README line 844) points to a sample chapter on the publisher's asset host, which the sources service could not classify.
- **Scope.** Booker's paper is an arXiv preprint of December 2025 (`Boo25` line 60); Rankin 1982 is refereed and states the full-level criterion.
