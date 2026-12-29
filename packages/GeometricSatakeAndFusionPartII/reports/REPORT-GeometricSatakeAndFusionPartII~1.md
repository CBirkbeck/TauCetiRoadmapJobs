Triage (claude) of REPORT-GeometricSatakeAndFusionPartII~1 at 019f53b
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is still present on main in `TauCetiRoadmap/GeometricSatakeAndFusionPartII/README.md`, Layer 6, §6.5 "The Drinfeld EL local-model comparison", first paragraph. That paragraph defines M_Dr, for an O_F-algebra R, as the functor of all O_D⊗_(O_F)R-linear quotients O_D⊗_(O_F)R↠M with M finite projective of R-rank n, with no condition on graded pieces. The second paragraph of the same section ("Flat Drinfeld and Eisenstein models") defines M_r by the rank condition (R_r) and the Eisenstein condition (E_r), and says that the Drinfeld rank function (r = 1 at φ₀, 0 elsewhere, E = F) "gives M_Dr"; it then proves M_r flat, normal, with geometric generic fibre P^(n−1). So §6.5 gives M_Dr two definitions, and the comparison theorem (canonical local model ≅ M_Dr⊗_(O_F)O_E) and §6.6 use the flat one. `Suggested.lean` has no declaration for this item, so no pinned statement is involved.

**The two definitions differ for n ≥ 3 (checked by hand).** Let k be a field over the residue field of the unramified degree-n extension F̃ ⊂ D, viewed as an O_F-algebra with π = 0. Write O_D = O_F̃[Π], Π^n = π, Πa = σ(a)Π. Then O_F̃⊗_(O_F)k = ∏_(j∈Z/n) k with idempotents e_j, and A = O_D⊗_(O_F)k = ⊕_j Λ_j, where Λ_j = e_jA has k-basis Π^m e_(j−m), 0 ≤ m ≤ n−1, so dim Λ_j = n, Π maps Λ_j to Λ_(j+1), and Π^m: Λ_j → Λ_(j+m) has rank n−m (it kills exactly the basis vectors with exponent ≥ n−m, since Π^n = 0). A left ideal is a family of subspaces N_j ⊂ Λ_j with ΠN_j ⊂ N_(j+1); the quotient has graded ranks c_j = codim N_j.

- n = 3: take N = A·e_0, i.e. N_0 = Λ_0, N_1 = ΠΛ_0 (dim 2), N_2 = Π²Λ_0 (dim 1); ΠN_2 = Π³Λ_0 = 0 ⊂ N_0. The quotient has graded ranks (0, 1, 2) (the reporter's (0, 2, 1) up to the labelling of the grading), total rank 3 = n. So it is a k-point of the functor of the first paragraph.
- n ≥ 3 in general: N_0 = Λ_0, N_1 = ΠΛ_0, N_2 = Π²Λ_0, and for 3 ≤ j ≤ n−1 any hyperplane N_j ⊂ Λ_j containing ΠN_(j−1) (possible, as dim ΠN_(j−1) ≤ n−1). Graded ranks (0, 1, 2, 1, …, 1), total 0+1+2+(n−3) = n.
- n = 2: the only possibilities with total 2 are (1,1), (0,2), (2,0); (0,2) needs ΠΛ_0 ⊂ N_1 = 0, but ΠΛ_0 has dimension 1; likewise (2,0). So the ranks are forced to be (1,1) and the two definitions agree for n = 2, which is why the §6.5 checks (all with n = 2) did not detect the problem.

For an O_F̃-algebra R, each graded piece M_j = e_jM is a direct summand of the projective R-module M, so the graded ranks are locally constant on Spec R, and the functor of the first paragraph (after the finite étale base change to O_F̃) is a disjoint union of open and closed subfunctors indexed by rank vectors. Where π is invertible Π is an isomorphism Λ_j → Λ_(j+1) and M_j → M_(j+1), so all graded ranks are equal, hence all 1. The component with rank vector (0,1,2,1,…,1) therefore has non-empty special fibre and empty generic fibre: the functor of the first paragraph is not flat over O_F for n ≥ 3, it is not the M_r of the second paragraph for the Drinfeld function (which is proved flat there and carries (R_r), all graded ranks 1), and it cannot be isomorphic to the canonical local model, which is flat. Flatness is insensitive to the finite étale base change O_F → O_F̃, so this holds over O_F.

**Sources read.** SW §21.7 (p. 204; SW line 7813–7817) uses the same wording, but as a description of the R-points of the closed subscheme M^loc(G,μ) ⊂ M^(loc,naive)(G,μ), which already carries the determinant/rank condition of the naive model and the Eisenstein conditions; SW does not define the Drinfeld model as the unrestricted quotient functor. RZ17 Definition 3.3 (p. 8; RZ17 line 420) states the rank condition (R_r) on the pieces L_ψ̃, and RZ17 Definition 3.8 builds it into M_r. The README's first paragraph turned SW's description into a definition and dropped the rank condition that SW inherits from the ambient model.

**From the reporter.** Only the lead (rank vector (0,2,1) for n = 3, and that n = 2 is unaffected); both were re-derived above. The linked pull request was not needed and was not relied on; the reporter states the counterexample is not formalized.

## Correction

Layer 6, §6.5, first paragraph, `TauCetiRoadmap/GeometricSatakeAndFusionPartII/README.md` (item LM.6/drinfeld-comparison). Restate the definition of M_Dr in the theorem statement so that it agrees with the second paragraph:

> … where M_Dr, for an O_F-algebra R, parametrizes O_D⊗_(O_F)R-linear quotients O_D⊗_(O_F)R↠M with M finite projective over R and satisfying the rank condition (R_r) of the next paragraph for the Drinfeld function: after the finite étale base change to O_F̃⊗_(O_F)R, with F̃ ⊂ D unramified of degree n over F, each of the n graded pieces of M for the idempotents of O_F̃⊗_(O_F)O_F̃ is locally free of rank 1 (so M has R-rank n). For n = 2 the rank condition follows from R-rank 2; for n ≥ 3 it does not, and without it the functor is not flat.

Nothing else in the statement changes: the comparison theorem, the Eisenstein remark, the locators and the *Needs* line stay. The SW locator remains correct once the rank condition is stated, since SW's sentence describes points of M^loc(G,μ) inside the naive model.

Two small accompanying changes in the same section, same file:

- Second paragraph, the sentence "The Drinfeld rank function, r_φ₀=1 and r_φ=0 otherwise, has E=F and gives M_Dr": keep, and say explicitly that for this function (E_r) forces L_ψ = 0 for ψ ≠ ψ₀ and ι(π) = φ₀(π) on L_ψ₀, so M_r is the functor of quotients of O_D⊗_(O_F)R with (R_r), the M_Dr of the statement.
- **Checks**: add one for n = 3 recording the excluded point: over a field k containing the residue field of F̃ with π = 0, the left ideal of O_D⊗_(O_F)k generated by one idempotent of O_F̃⊗k has quotient of k-rank 3 with graded ranks (0,1,2); graded ranks are locally constant and equal (1,1,1) where π is invertible, so this quotient lies in no flat closure and is excluded by (R_r).

§6.6 uses M_Dr only for n = 2, where the two definitions coincide; it needs no change. `Suggested.lean` is unaffected.
