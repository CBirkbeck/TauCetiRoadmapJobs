# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at 4023b84)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 430 changed lines since `66d1f26`. The three findings of the previous review are repaired at this head: §3.1 now states and routes the conjugate-dual epsilon identities, the finite sets of §§6.3a–6.5 contain the places above 2, and the theta sign of §3.8 uses ψ_C as its supplier does; each was recomputed and each cited section reopened. One finding remains, introduced by the repair: the route of identity (b) in §3.1 rests in dimension one on the Fröhlich–Queyrut value, which no cited section supplies, although NonordinaryCMSpecialValues §1.3 on `main` states it. There are no small corrections and no format notes; one earlier question for the author stands, and one point is left for the human reviewers.

## R01 (P2) — The dimension-one case of identity (b) in §3.1 uses the Fröhlich–Queyrut value, which none of the cited sections states

The new paragraph of §3.1 (line 452) proves ε(1/2,M,ψ_E)=1 for conjugate-orthogonal M by reducing to two inputs: "in dimension one, the Fröhlich–Queyrut value ε(1/2,χ,ψ_F∘Tr_(E/F))=χ(e)", and in even dimension Deligne's formula with inductivity and the spin criterion. The second input has suppliers (ArtinRepresentations §§2.4 and 6.3). The first has none: it is named through the proof in ggp, which quotes it from Fröhlich–Queyrut without proof (ggp p. 18; ggp line 657), and that paper is not among the References. For characters, which are every conjugate-orthogonal parameter of U(1) and the base of the reduction, (b) is exactly this theorem, so an implementer of §3.1 has a theorem to prove with neither a supplier nor a source text. The README's own rule (line 21) is that a proof uses only listed targets, pinned declarations or cited supplier sections.

The sections cited do not give it. ArtinRepresentations §2.4 has the laws for sums, additive characters, duality and unramified twists; §6.2 is the global statement that orthogonal Artin representations have root number 1; §6.3 applied to the two-dimensional orthogonal `Ind χ` (determinant ω, not 1) gives `W(χ,ψ_F∘Tr)=exp(2πi c_K(w₂(Ind χ)))`, and identifying that class with χ(e) is a computation Lemma 5.3 of ggp does not cover (it assumes even dimension of M). The value itself is right: for ℂ/ℝ and χ(z)=(z/z̄)^k the factor is i^(2|k|)=(−1)^k=χ(i).

The statement exists on `main`: NonordinaryCMSpecialValues §1.3, "The local Fröhlich–Queyrut theorem", for a quadratic field extension E/F of local fields of characteristic zero (ℂ/ℝ included), ψ_E=ψ_F∘Tr and a quasi-character χ of E^× trivial on F^×, with conclusion ε(1/2,χ,ψ_E)=χ(Δ) for every trace-zero Δ. That roadmap does not cite this one, so the citation creates no cycle. Smallest repair: cite NonordinaryCMSpecialValues §1.3 at the words "the Fröhlich–Queyrut value" in §3.1, add it to the *Needs:* line of §3.1 and to the Layer 3 Dependencies, and give it a subsection of the supplier contracts. (Stating the dimension-one case as a target of §3.1 with Fröhlich–Queyrut's own locator would also do, but would restate what `main` already has.)

## Questions for the author

- In the third comparison of §3.8 (line 702) the equal-rank criterion is still written with conj((ψ₀)_C), while the signature formula of the same section now has ψ_C. Is the conjugation there intended (xue-real Proposition 3.6, p. 1019)? The extraction of xue-real loses overbars, so the character in that proposition could not be read. The passage is untouched by this pull request.

## Previous findings

- R01 of the review of `a2703e5` (the epsilon identities of §§3.1–3.2 not in AL.4.2.5) — repaired, except for the dimension-one input, which is R01 above. §3.1 now states "(a) ε(1/2,M,ψ_E)ε(1/2,(M^c)^∨,ψ_E)=1 for every M … (b) ε(1/2,M,ψ_E)=1 when M is conjugate-orthogonal (ggp, Propositions 5.1(2) and 5.2(2), p. 17)", with ArtinRepresentations §§2.4 and 6.3 and AL.1.3.1, AL.1.4.3 in the *Needs:* lines of §§3.1 and 3.2, the Layer 3 Dependencies and a new contract subsection; the seven *Needs:* labels and the AL.4.2.5 contract sentence no longer claim epsilon identities.
- R02 (unit-test fundamental lemma in every residue characteristic) — repaired: the contract consumes "the group form of the unit-test matching at unramified places of odd residue characteristic"; §6.4 chooses "finite S containing the infinite places, the places above 2 and all bad places"; §6.3a restricts its independence sentence to sets containing the places above 2; §6.5 says how a set S omitting a dyadic place is handled (enlarge, then return by the spherical evaluation of §5.3, which holds in residue characteristic 2).
- R03 (conj(ψ_C) in the equal-rank theta sign of §3.8) — repaired: "θη(e_i)=ε(1/2,φ_iχ_A⁻¹,ψ_C)η(e_i)", as MetaplecticAutomorphicForms §3.47(1).
- C01 (three contract sentences speaking of requests) — repaired: lines 1467, 1474 and 1556 now name the sections.
- N01 (line numbers of a private extraction in about 180 locators) — repaired: none remains, and the sentence of References that explained them is gone; the two locators that had only a line number are now "bp-arch Proposition 4.8.1(i), p. 115".
- The earlier question on §3.8's third comparison stands (above). The earlier question on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; §3.11a did not change in this round.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 (a): ε(M)ε((M^c)^∨)=1, ψ_E trivial on F | general M; ψ_E∘c=ψ_E⁻¹ | ε(M^c,ψ∘c)=ε(M,ψ); ε(N,ψ)ε(N^∨,ψ⁻¹)=1 with N=M^c: product 1. ggp line 611–615 | True | none |
| §3.1 (a) route: duality law plus change of character at −1 | ε(M^∨,ψ⁻¹)=det M^∨(−1)ε(M^∨,ψ) | ε(M,ψ)ε(M^∨,ψ)=det M(−1); ggp line 598–601 | Agrees | none |
| §3.1: value depends on the N(E^×)-orbit of ψ_E | ψ_E(a·), a∈F^×, M conjugate-dual | factor det M(a); det M conjugate-dual, so det M restricted to F^× is 1 or ω, trivial on norms | True | none |
| §3.1 (b), dimension one | χ trivial on F^×; ψ_E=ψ_F(Tr(e·)); ℂ/ℝ, χ=(z/z̄)^k | ε(χ,ψ_E)=χ(e)·χ(e)=χ(e²)=1 as e²∈F^×; ℂ/ℝ: i^(2\|k\|)=(−1)^k=χ(i) | True; the input χ(e) has no supplier | R01 |
| §3.1 (b), E=ℂ by AL.1.3.1 (3.29) and AL.1.4.3 | χ_κ=(z/\|z\|)^κ, ψ_E=ψ_std(β·), β=−i; κ=2, −2, 4; κ=1 as control | χ_κ(−i)·i^\|κ\|: κ=2: (−1)(−1)=1; κ=−2: 1; κ=4: 1; κ=1: (−i)(i)=1, κ=−1: −1 (not orthogonal) | True for even κ | none |
| §3.1 (b), even dimension, against ArtinRepresentations §6.3 | N=Ind M, det N=1 | W(N)=exp(2πi c_K(w₂)); ggp line 675–686 reduces to ε(N)=det M(e)ω(−1)^(dim M/2) | Supplied (finite image: an irreducible conjugate-dual Weil representation has finite image, η^(2d) of finite order) | none |
| §3.2 change of ψ_E against ArtinRepresentations §2.4 | ψ(t·), t∈F^×, tempered M | W multiplied by det M(t)/\|det M(t)\|=det M(t) | Agrees with the stated character det(φ_V^(s=−1)⊗φ_W)(t) | none |
| §3.8 equal-rank sign against MetaplecticAutomorphicForms §3.47(1) | k odd, k=1, −1, ψ_ℂ=exp(2π(z−z̄)) | (−i)^k·i^\|k\|: k=1: +1; k=−1: −1; §3.47 Check: sgn κ | Same formula on both sides | none |
| §6.4 with EndoscopicTransferAndUnitaryTraceComparison §4.13, §6.31 | F=ℚ, E=ℚ(√−3), v=2 inert unramified | S now contains 2; §4.13 group form: odd residue characteristic; §6.31: S contains places above 2 | Agree | none |
| §6.5 added sentence | S omitting dyadic v, data unramified at v | J_(σ_v)(unit) by §5.3 is the unramified factor times volume, so product over S∪{v} with L^(S∪{v}) equals product over S with L^S | Consistent | none |
| Contract: U(n) of Mathlib against ReductiveGroupsPartII §RG2.0a.4 | standard form Σ c(x_i)y_i, n=0 | Gram identity: g*g=1; n=0: trivial group on both sides | Agree | none |
| Description: ArtinRepresentations §§2.4 and 6.3 "new suppliers, the latter for §3.1's epsilon identities" | head | subsection "From TauCetiRoadmap.ArtinRepresentations" present; cited in §§3.1, 3.2, Layer 3 | Agree | none |

The rows for the statements that did not change since `a2703e5` stand as in the previous review.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§3.1, 3.2 | ArtinRepresentations §2.4 | yes (on main) | yes | local constants of Weil–Deligne pairs, exact sequences, inductivity in degree zero, additive-character, duality and unramified-twist laws |
| §3.1 | ArtinRepresentations §6.3 | yes (on main) | yes | Deligne's formula, finite image |
| §§3.1, 3.2 | AutomorphicLFunctionsAndLocalFactors AL.1.3.1 | yes | yes | (3.29), ε(s,ω,ψ)ε(1−s,ω⁻¹,ψ)=ω(−1), over ℝ, ℂ and nonarchimedean fields |
| §3.1 | AutomorphicLFunctionsAndLocalFactors AL.1.4.3 | yes | yes | complex angular character of weight κ has i^\|κ\| |
| §3.1 | (none) for the Fröhlich–Queyrut value | — | no | NonordinaryCMSpecialValues §1.3 on main states it: R01 |
| §§3.1, 3.2, 3.11a, 4.3, 5.1, 5.3, 6.5 | AutomorphicLFunctionsAndLocalFactors AL.4.2.5 | yes | yes | conjugate-self-dual parameters with sign, Asai laws, adjoint identification; no epsilon claim is made of it any more |
| §3.8 | MetaplecticAutomorphicForms §3.47 | yes | yes | sign with ψ_ℂ, signature count |
| §3.8 | MetaplecticAutomorphicForms §3.46 | yes | yes | |
| §§6.3a, 6.4 | EndoscopicTransferAndUnitaryTraceComparison §4.13 | yes | yes | group form in odd residue characteristic, as now consumed |
| §6.4 | same, §6.31 | yes | yes | S contains the places above 2 |
| §§6.3a, 6.4, 6.5 | same, §§4.15, 4.16, 11.15 | yes | yes | |
| §§3.1, 3.2, 3.6–3.10, 4.3 | same, §11.5 | yes | yes | conditional on its §11.0d, which the contract retains |
| §§4.3, 4.4, 5.1, 6.4, 6.5, 7.1, 7.3, 7.4 | same, §11.6 | yes | yes | conditional on §11.0e |
| §3.6 | same, §4.12 | yes | yes | |
| §§1.1, 1.3, 3.4 | ReductiveGroupsPartII §RG2.0a.4 | yes | yes | |
| §§2.1–2.4, 3.3, 3.10–3.11a, 5.1a, 5.2 | SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2 | yes (on main) | yes | |
| §2.4 | SmoothRepresentationsOfLocalGroups §SR.3.5 | yes | yes | |
| §5.3 | SmoothRepresentationsOfLocalGroups §SR.4.6 | yes | yes | |
| §§5.1, 5.1a, 5.3 | AutomorphicLFunctionsAndLocalFactors AL.4.2.6 | yes | yes | |
| §§4.4, 5.1, 6.1, 6.1a, 7.2 | same, AL.5.3.3 | yes | yes | |
| §§6.1, 6.1a | same, AL.5.1.3 | yes | yes | |
| §§4.1, 5.4, 5.5, 6.1, 6.1a, 6.2a, 6.4, 7.3, 7.4 | AdelicAlgebraicGroups §2.9 | yes | yes | |
| §§4.1, 4.2, 5.3, 6.1 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes | |
| §§6.1–6.4 | AutomorphicSpectralTheoryPartII §§0.5, 0.11, 2.15a, 3.1, 3.3–3.4, 3.8–3.10, 4.3, 5.3, 5.8 | yes | yes | §§0.11 and 5.8 new in this pull request |
| §1.1 | GeometryOfNumbersAndQuadraticArithmetic §2.9 | yes | yes | `SignedHermitianSpace` and its adjoint over any commutative field with involution; the odd-residue hypotheses bind only its classification results |
| §1.1 | MetaplecticAutomorphicForms §3.2a | yes | yes |  |
| §1.1 | ReductiveGroupsPartII §RG2.0a.4 | yes | yes | Hermitian modules over quadratic étale algebras and the unitary group scheme |
| §1.2 | ReductiveGroups Layers 0, 3, 5, 7 | yes (on main) | yes | cited by layer: points functor, subgroups and quotients, unipotent radical, structure theory |
| §1.3 | GeometryOfNumbersAndQuadraticArithmetic §2.9 | yes | yes | `SignedHermitianSpace` and its adjoint over any commutative field with involution; the odd-residue hypotheses bind only its classification results |
| §1.3 | MetaplecticAutomorphicForms §3.2a | yes | yes |  |
| §1.3 | ReductiveGroupsPartII §RG2.0a.4 | yes | yes | Hermitian modules over quadratic étale algebras and the unitary group scheme |
| §1.3 | ReductiveGroups Layers 0, 3, 5, 7 | yes (on main) | yes | cited by layer: points functor, subgroups and quotients, unipotent radical, structure theory |
| §2.1 | AutomorphicFormsOnReductiveGroups §§2.7, 2.23 | yes | yes |  |
| §2.1 | SmoothRepresentationsOfLocalGroups §SR.0.4 | yes | yes |  |
| §2.1 | NoncommutativeGeometry §N1 (N1.Tensor) | yes (on main) | yes | completed projective tensors, universal property, bilinear forms as the dual |
| §2.1a | AutomorphicFormsOnReductiveGroups §§0.1a, 2.7, 2.23 | yes | yes |  |
| §2.1a | SmoothRepresentationsOfLocalGroups §SR.0.4 | yes | yes |  |
| §2.1a | AutomorphicLFunctionsAndLocalFactors AL.0.3.1 | yes | yes | |
| §2.1a | ReductiveGroups Layers 0, 3, 7 | yes (on main) | yes | cited by layer: points functor, subgroups and quotients, unipotent radical, structure theory |
| §2.2 | AutomorphicFormsOnReductiveGroups §§2.7, 2.23 | yes | yes |  |
| §2.2 | NoncommutativeGeometry §N1 (N1.Tensor) | yes (on main) | yes | completed projective tensors, universal property, bilinear forms as the dual |
| §2.3 | SmoothRepresentationsOfLocalGroups §SR.0.4 | yes | yes |  |
| §2.4 | SmoothRepresentationsOfLocalGroups §§SR.0.4, SR.3.5, SR.5.5 | yes | yes |  |
| §2.5 | AutomorphicFormsOnReductiveGroups §§2.7, 2.11, 2.23, 2.24 | yes | yes |  |
| §2.5 | NoncommutativeGeometry §N1 (N1.Tensor) | yes (on main) | yes | completed projective tensors, universal property, bilinear forms as the dual |
| §2.7 | AutomorphicSpectralTheory §2.26 | yes | yes |  |
| §2.7 | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (no section) | yes | not a supplier citation | named as a consumer of this section |
| §2.7a | AutomorphicFormsOnReductiveGroups §§0.1a, 2.7, 2.11, 2.23, 2.24 | yes | yes |  |
| §2.7a | SmoothRepresentationsOfLocalGroups §§SR.0.4, SR.3.5, SR.5.5 | yes | yes |  |
| §2.7a | AutomorphicSpectralTheory §2.26 | yes | yes |  |
| §2.7a | AutomorphicLFunctionsAndLocalFactors AL.0.3.1 | yes | yes | |
| §2.7a | NoncommutativeGeometry §N1 (N1.Tensor) | yes (on main) | yes | completed projective tensors, universal property, bilinear forms as the dual |
| §2.7a | ReductiveGroups Layers 0, 3, 7 | yes (on main) | yes | cited by layer: points functor, subgroups and quotients, unipotent radical, structure theory |
| §3.1 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes |  |
| §3.1 | ArtinRepresentations §§2.4, 6.3 | yes (on main) | yes |  |
| §3.1 | ModularityAndLanglandsExtensions §3.13 | yes | yes | component group `S_ϱ` modulo the Galois-fixed dual centre, quasi-split classical groups |
| §3.1 | AutomorphicLFunctionsAndLocalFactors AL.1.3.1, AL.1.4.3, AL.4.2.5 | yes | yes | |
| §3.2 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes |  |
| §3.2 | ArtinRepresentations §2.4 | yes (on main) | yes |  |
| §3.2 | AutomorphicLFunctionsAndLocalFactors AL.1.3.1, AL.4.2.5 | yes | yes | |
| §3.2a | AutomorphicFormsOnReductiveGroups §§0.1a, 0.3 | yes | yes |  |
| §3.2a | AutomorphicSpectralTheory §2.26 | yes | yes |  |
| §3.2a | AutomorphicLFunctionsAndLocalFactors AL.0.3.1 | yes | yes | |
| §3.3 | AutomorphicFormsOnReductiveGroups §§2.7, 2.23 | yes | yes |  |
| §3.3 | SmoothRepresentationsOfLocalGroups §SR.0.4 | yes | yes |  |
| §3.3 | AutomorphicSpectralTheory §§2.26, 2.27 | yes | yes |  |
| §3.3 | NoncommutativeGeometry §N1 (N1.Tensor) | yes (on main) | yes | completed projective tensors, universal property, bilinear forms as the dual |
| §3.3a | AutomorphicFormsOnReductiveGroups §2.7 | yes | yes |  |
| §3.3a | AutomorphicSpectralTheory §2.26 | yes | yes |  |
| §3.3a | EndoscopicTransferAndUnitaryTraceComparison §§2.1, 2.3, 2.6, 2.16 | yes | yes |  |
| §3.4 | GeometryOfNumbersAndQuadraticArithmetic §2.9 | yes | yes | `SignedHermitianSpace` and its adjoint over any commutative field with involution; the odd-residue hypotheses bind only its classification results |
| §3.4 | MetaplecticAutomorphicForms §3.2a | yes | yes |  |
| §3.4 | ReductiveGroupsPartII §RG2.0a.4 | yes | yes | Hermitian modules over quadratic étale algebras and the unitary group scheme |
| §3.5 | AutomorphicSpectralTheory §§2.26, 2.27 | yes | yes |  |
| §3.6 | EndoscopicTransferAndUnitaryTraceComparison §§4.12, 11.5 | yes | yes |  |
| §3.7 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes |  |
| §3.8 | MetaplecticAutomorphicForms §§3.46, 3.47 | yes | yes |  |
| §3.8 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes |  |
| §3.9 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes |  |
| §3.10 | AutomorphicFormsOnReductiveGroups §§2.6, 2.7 | yes | yes |  |
| §3.10 | SmoothRepresentationsOfLocalGroups §§SR.0.4, SR.5.4 | yes | yes |  |
| §3.10 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes | yes |  |
| §3.10 | AutomorphicLFunctionsAndLocalFactors AL.3.1.1, AL.3.1.2, AL.3.3.11 | yes | yes | |
| §3.11 | AutomorphicFormsOnReductiveGroups §§2.6, 2.7 | yes | yes |  |
| §3.11 | SmoothRepresentationsOfLocalGroups §SR.0.4 | yes | yes |  |
| §3.11 | AutomorphicLFunctionsAndLocalFactors AL.3.1.1, AL.3.1.2, AL.3.2.2, AL.3.2.3, AL.3.3.11, AL.3.8.1, AL.3.8.3 | yes | yes | |
| §3.11a | GeometryOfNumbersAndQuadraticArithmetic §2.9 | yes | yes | `SignedHermitianSpace` and its adjoint over any commutative field with involution; the odd-residue hypotheses bind only its classification results |
| §3.11a | MetaplecticAutomorphicForms §§3.2a, 3.46, 3.47 | yes | yes |  |
| §3.11a | ReductiveGroupsPartII §RG2.0a.4 | yes | yes | Hermitian modules over quadratic étale algebras and the unitary group scheme |
| §3.11a | AutomorphicFormsOnReductiveGroups §§0.1a, 0.3, 2.6, 2.7, 2.23 | yes | yes |  |
| §3.11a | SmoothRepresentationsOfLocalGroups §§SR.0.4, SR.2.3, SR.3.3, SR.5.4 | yes | yes |  |
| §3.11a | SmoothRepresentationsOfLocalGroupsPartII §3.7 | yes (on main) | yes | Rodier heredity, with the one-generic-constituent clause in characteristic zero |
| §3.11a | AutomorphicSpectralTheory §§2.26, 2.27 | yes | yes |  |
| §3.11a | EndoscopicTransferAndUnitaryTraceComparison §§2.1, 2.3, 2.6, 2.16, 4.12, 11.5 | yes | yes |  |
| §3.11a | ArtinRepresentations §§2.4, 6.3 | yes (on main) | yes |  |
| §3.11a | AutomorphicLFunctionsAndLocalFactors AL.0.3.1, AL.1.3.1, AL.1.4.3, AL.3.1.1, AL.3.1.2, AL.3.2.2, AL.3.2.3, AL.3.3.11, AL.3.8.1, AL.3.8.3, AL.4.2.5 | yes | yes | |
| §3.11a | NoncommutativeGeometry §N1 (N1.Tensor) | yes (on main) | yes | completed projective tensors, universal property, bilinear forms as the dual |
| §4.1 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes |  |
| §4.1 | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §4.1 | GlobalNumberFields Layers 4–6, 8 | yes (completed, on main) | yes | finite and full adeles, ideles, finite extensions of adeles |
| §4.1 | RestrictedProducts Layers 0–3 | yes (completed, on main) | yes | cited by layer |
| §4.2 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes |  |
| §4.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.5, 11.6 | yes | yes |  |
| §4.3 | AutomorphicLFunctionsAndLocalFactors AL.4.2.5 | yes | yes | |
| §4.4 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes |  |
| §4.4 | EndoscopicTransferAndUnitaryTraceComparison §§11.5, 11.6 | yes | yes |  |
| §4.4 | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §4.4 | AutomorphicLFunctionsAndLocalFactors AL.4.2.5, AL.5.3.3 | yes | yes | |
| §4.4 | GlobalNumberFields Layers 4–6, 8 | yes (completed, on main) | yes | finite and full adeles, ideles, finite extensions of adeles |
| §4.4 | RestrictedProducts Layers 0–3 | yes (completed, on main) | yes | cited by layer |
| §5.1 | EndoscopicTransferAndUnitaryTraceComparison §11.6 | yes | yes |  |
| §5.1 | AutomorphicLFunctionsAndLocalFactors AL.4.2.5, AL.4.2.6, AL.5.3.3 | yes | yes | |
| §5.1a | AutomorphicFormsOnReductiveGroups §§2.6, 2.7, 2.23 | yes | yes |  |
| §5.1a | SmoothRepresentationsOfLocalGroups §SR.0.4 | yes | yes |  |
| §5.1a | AutomorphicLFunctionsAndLocalFactors AL.3.1.1, AL.3.1.2, AL.3.1.4, AL.3.2.2, AL.3.2.3, AL.3.3.11, AL.3.8.1, AL.3.8.3, AL.4.2.6 | yes | yes | |
| §5.1a | NoncommutativeGeometry §N1 (N1.Tensor) | yes (on main) | yes | completed projective tensors, universal property, bilinear forms as the dual |
| §5.2 | AutomorphicFormsOnReductiveGroups §§2.7, 2.23 | yes | yes |  |
| §5.2 | SmoothRepresentationsOfLocalGroups §SR.0.4 | yes | yes |  |
| §5.2 | NoncommutativeGeometry §N1 (N1.Tensor) | yes (on main) | yes | completed projective tensors, universal property, bilinear forms as the dual |
| §5.3 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes |  |
| §5.3 | SmoothRepresentationsOfLocalGroups §SR.4.6 | yes | yes |  |
| §5.3 | AutomorphicLFunctionsAndLocalFactors AL.3.1.4, AL.3.2.2, AL.3.2.3, AL.3.8.1, AL.3.8.3, AL.4.2.5, AL.4.2.6 | yes | yes | |
| §5.4 | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §5.5 | AutomorphicFormsOnReductiveGroups §§2.6, 2.7, 2.23, 4.8 | yes | yes |  |
| §5.5 | SmoothRepresentationsOfLocalGroups §§SR.0.4, SR.4.6 | yes | yes |  |
| §5.5 | EndoscopicTransferAndUnitaryTraceComparison §11.6 | yes | yes |  |
| §5.5 | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §5.5 | AutomorphicLFunctionsAndLocalFactors AL.3.1.1, AL.3.1.2, AL.3.1.4, AL.3.2.2, AL.3.2.3, AL.3.3.11, AL.3.8.1, AL.3.8.3, AL.4.2.5, AL.4.2.6, AL.5.3.3 | yes | yes | |
| §5.5 | NoncommutativeGeometry §N1 (N1.Tensor) | yes (on main) | yes | completed projective tensors, universal property, bilinear forms as the dual |
| §6.1 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes |  |
| §6.1 | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3, 3.4, 3.8, 3.9, 3.10 | yes | yes |  |
| §6.1 | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §6.1 | AutomorphicLFunctionsAndLocalFactors AL.3.2.2, AL.3.2.3, AL.3.8.1, AL.3.8.3, AL.5.1.3, AL.5.3.3 | yes | yes | |
| §6.1a | AutomorphicSpectralTheory §§2.4, 2.14 | yes | yes |  |
| §6.1a | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3, 3.4, 3.8, 3.9, 3.10 | yes | yes |  |
| §6.1a | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §6.1a | AutomorphicLFunctionsAndLocalFactors AL.3.2.2, AL.3.2.3, AL.5.1.3, AL.5.3.3 | yes | yes | |
| §6.2 | AutomorphicSpectralTheory §0.52 | yes | yes |  |
| §6.2 | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3, 3.4, 3.8, 3.9, 3.10 | yes | yes |  |
| §6.2a | AutomorphicSpectralTheory §§3.1, 3.2, 6.4, 6.5 | yes | yes |  |
| §6.2a | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3, 3.4, 3.8, 3.9, 3.10 | yes | yes |  |
| §6.2a | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §6.3 | AutomorphicSpectralTheoryPartII §§2.15a, 3.1, 3.3, 3.4, 3.8, 3.9, 3.10 | yes | yes |  |
| §6.3a | AutomorphicSpectralTheory §2.27 | yes | yes |  |
| §6.3a | AutomorphicSpectralTheoryPartII §§0.5, 0.11, 4.3, 5.3, 5.8 | yes | yes |  |
| §6.3a | EndoscopicTransferAndUnitaryTraceComparison §§4.13, 4.15, 4.16, 11.15 | yes | yes |  |
| §6.4 | AutomorphicSpectralTheoryPartII §§0.5, 0.11, 4.3, 5.3, 5.8 | yes | yes |  |
| §6.4 | EndoscopicTransferAndUnitaryTraceComparison §§4.13, 4.15, 4.16, 6.31, 11.6 | yes | yes |  |
| §6.4 | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §6.5 | AutomorphicFormsOnReductiveGroups §4.8 | yes | yes |  |
| §6.5 | AutomorphicSpectralTheory §§0.52, 2.4, 2.14, 2.27, 3.1, 3.2, 6.4, 6.5 | yes | yes |  |
| §6.5 | AutomorphicSpectralTheoryPartII §§0.5, 0.11, 2.15a, 3.1, 3.3, 3.4, 3.8, 3.9, 3.10, 4.3, 5.3, 5.8 | yes | yes |  |
| §6.5 | EndoscopicTransferAndUnitaryTraceComparison §§4.13, 4.15, 4.16, 6.31, 11.6, 11.15 | yes | yes |  |
| §6.5 | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §6.5 | AutomorphicLFunctionsAndLocalFactors AL.3.2.2, AL.3.2.3, AL.3.8.1, AL.3.8.3, AL.4.2.5, AL.5.1.3, AL.5.3.3 | yes | yes | |
| §7.1 | EndoscopicTransferAndUnitaryTraceComparison §11.6 | yes | yes |  |
| §7.1 | PeriodsAndSpecialValues (no section) | yes | not a supplier citation | named as the consumer of the export `GGP.8` |
| §7.2 | AutomorphicLFunctionsAndLocalFactors AL.5.3.3 | yes | yes | |
| §7.3 | EndoscopicTransferAndUnitaryTraceComparison §11.6 | yes | yes |  |
| §7.3 | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §7.4 | EndoscopicTransferAndUnitaryTraceComparison §11.6 | yes | yes |  |
| §7.4 | AdelicAlgebraicGroups §2.9 | yes | yes | Artin–Tate convergence factors and Gross's measures |
| §7.4 | AutomorphicLFunctionsAndLocalFactors AL.5.3.3 | yes | yes | |
| §7.4 | PeriodsAndSpecialValues (no section) | yes | not a supplier citation | named as the consumer of the export `GGP.8` |

The rows from §4.13 downwards were resolved at `a2703e5`; no supplier folder changed since, and each heading was found again at this head. The rows that name one section each list every roadmap cited in a section the change touches; in most of them the change is only the form of a source locator and the citation is word for word that of the merge base. For these each cited heading was found at this head (or on `main`, where noted) and its subject read against the use; the citations the change itself adds or alters are the grouped rows above. Two rows name a consumer, which is no supplier citation.

- Source locators checked against the text: 33. ggp Propositions 5.1(2), 5.2(2) (p. 17), Lemma 5.3 (p. 18), §5 (p. 16), Theorem 6.1 (p. 20), Theorem 15.1 and Corollary 15.2 (pp. 61, 63), §§12, 14, 18, 22, 24 (pp. 44, 57, 71, 86, 89–90); agrs Theorems 2, 2′; sun-zhu Theorem A; harris Proposition 2.1; bpcz §§1.1.6, 2.3.2, 10.1.6, 10.2, 10.3.1, Proposition 5.1.5.1, Theorem 1.1.6.1; bp-arch Propositions 4.8.1 (p. 115), 7.1.1, Lemma 7.1.2, Theorems 11.4.1–11.4.3 (p. 273); bp-unitary-tempered 17.1.1 (p. 100); xue-real Theorem 2.2, Propositions 2.3–2.4; zhang-period Proposition 4.10, (3.23)–(3.25). All twelve seeded sections that carry source locators are covered.
- Library declarations opened: 0; `Suggested.lean` declares nothing and did not change.
- Cross-roadmap citations resolved at this head: the rows above; ArtinRepresentations is identical on `main` and at this head.
- Automatic checks: the worker's run at this head passed all of them; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: against the merge base 0 headings removed, 5 added (§§2.7a, 3.11a and three contract subsections); no layer removed, retitled or added; 0 Lean declarations changed. Nothing outside `TauCetiRoadmap/` changes, and the other folders changed are the pull request's own.
- Pull request text: the title and the sentences on this roadmap (the §2.7 sentence, "all 34 contracts become citations", the suppliers named, ArtinRepresentations §§2.4 and 6.3 as new suppliers for §3.1) agree with the head.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. No other roadmap, open or on `main`, states the conjugate-orthogonal identity of §3.1; the Fröhlich–Queyrut theorem is owned by NonordinaryCMSpecialValues §1.3 (R01). The pull request that renames "moment map" conflicts on the downstream-consumers entry and the two need an order; the one marking core roadmaps merges cleanly; no cited id is dropped. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4 and AlgebraicModuliForArithmeticGeometry §7.10.3 are each added by another open pull request too: the second to merge renumbers its addition and its citations.

- Downstream use: not rerun (a review of the change); the export `GGP.8` of §7.4 is untouched apart from locator form.

Source independence: changed passages only; 3 passages compared with 2 sources (ggp §5, pp. 16–19, against the new paragraph of §3.1; bp-fundamental p. 3 against the §4.13 contract sentence), none shared beyond formulas and standard names; largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

## Not verifiable

- Fröhlich–Queyrut's paper is not in the manifest and was not read; R01 rests on ggp p. 18, on the cited supplier sections and on NonordinaryCMSpecialValues §1.3.
- xue-real Proposition 3.6: the extraction loses overbars, so the conjugation of the additive character could not be read there (the question above).
- Rodier's and Mœglin–Waldspurger's papers behind bp-arch Proposition 4.8.1(i) are not in the manifest; xue-bessel is waived.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
