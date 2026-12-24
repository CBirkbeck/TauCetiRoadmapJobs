<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43645#issuecomment-8030875785 -->
Review (claude) of 3675697

Verdict: accepted

**Source independence:** 12 passages compared with 7 sources (AG15, BDT20, Lus03, AGKRRV, GLC1, BW25, DWZ08) in this round, none shared beyond what the mathematics forces (the functor description of AGKRRV §1.4.2 and the clauses of BDT20, Definition 6.1); largest share DWZ08, about 55 of 230 locators; contents compared with DWZ08: independent (only Layer 5 draws on it, §§5.11 and 5.12 are not in it, §5.9 precedes §5.10 against its order, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is the one the *Needs:* lines force).

**Research link:** the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025) and Færgeman and Raskin (2025) state their main theorems; this rests on the filed text and on the sources read.

**Scope:** mainstream mathematics — headline definitions are in Ann. of Math. 192 (2020), 200 (2024), 201 (2025), 203 (2026), Invent. Math. 237 (2024), 242 (2025), J. Amer. Math. Soc. 38 (2025), Duke Math. J. 173 (2024), Forum Math. Pi 13 (2025), Selecta Math. 14 (2008); venues as given by the DOIs of the filed text and the manifest, not opened at the publishers.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: both findings of the second round are repaired, each repair holds against its source and on the instance that refuted the original, and the adversarial pass over the repaired passages, the fifteen sampled targets and the headline statements found no false or unsupported statement. There are three small corrections (two in §7.6, one in the list of downstream consumers) and one format note, none blocking; the package stage applies them.

## Earlier findings, one by one

- **F01 (§7.8, `IndCoh_N` of a stack as an ind-completion): repaired.** §7.8 now reads "for `𝒴` it is the limit of the `IndCoh(Z)` over the affine schemes `Z` with a smooth map to `𝒴`, along `!`-pullback (AG15, §1.5.4 and (8.3))" and "`IndCoh_N(𝒴)` is the full subcategory of `IndCoh(𝒴)` of the objects whose pullback to every affine `Z` smooth over `𝒴` lies in `IndCoh_{N ×_𝒴 Z}(Z)` (AG15, (8.4))", with the ind-completion kept for affine charts (Corollary 4.3.3) and for global complete intersection stacks (Corollaries 9.2.7 and 9.2.8). Read at the text: (8.3) and (8.4) (AG15 lines 3501 and 3522), §8.2.2 (line 3510), Definitions 4.1.4 and 4.1.5 and Lemma 4.1.7 (lines 1551 to 1559), Theorem 4.2.6 (line 1586), Corollary 4.3.3 (line 1597), §8.1.5 and §8.3.1 (lines 3480, 3613), Corollary 8.2.8 (line 3573), §8.2.11, Corollary 8.2.12 and Remark 8.2.13 (lines 3595 to 3608), the standing hypothesis of §9 (line 3922: quasi-compact with affine diagonal), §9.1.1 and §9.2.1 (lines 3925, 3975), Corollaries 9.2.7 and 9.2.8 (lines 4080, 4135), §11.1.6 (line 4853). Each carries what the README says of it. The new Check recomputed: on `⊔_n Spec e`, `IndCoh = ∏_n Vect`, `⊕_n δ_n = c = (e, e, …)`, `Hom(c, c) = ∏_n e` against `colim_m Hom(c, ⊕_{n ≤ m} δ_n) = ⊕_n e`, so `c` is not compact; the example is not quasi-compact, so it does not meet the complete-intersection clause.
- **F02 (§5.7, step (ii) of the splitting route): repaired.** The step now reads "it turns `λ_l x_l² + x_l w_l`, up to cyclic equivalence, into `λ_l x_l² + x_l w′_l + S_{1,l}` with `S_{1,l} = −(4λ_l)⁻¹ w_l² − (2λ_l)⁻¹ w_l w′_l ∈ 𝔪^{2d+2}`". Recomputed with `δ = (2λ)⁻¹w`: `λ(x − δ)² + (x − δ)(w + w′) ∼ λx² − 2λxδ + λδ² + xw + xw′ − δw − δw′ = λx² + xw′ − (4λ)⁻¹w² − (2λ)⁻¹ww′`. On the instance of the second round (`w = xy + y²`, `λ = 1`): `w′ = −wy/2` and `φ(W) ∼ x² − xwy/2 − w²/4 + w²y/4`, the value of the new Check. Depths: `w′_l ∈ 𝔪^{2d+1}` by DWZ08, (2.4) (line 362), `w_l w′_l ∈ 𝔪^{3d+2} ⊆ 𝔪^{2d+2}`.
- **C01 (definition of families cited to passages that only refer to it): applied.** §1.6 cites "(Lus84, §4.2)" for the definition and keeps Lus14, §0.1 and BDT20, §1.2 for the use; §1.4 cites the same book's §4.1; the manifest records Lus84 as uncertified with those locators.
- **C02 (two locators into Etingof and Ma): applied.** §4.1 cites EM10, §2.2 (EM10 lines 237 to 242: a semisimple `s` with `rank(1 − s) = 1`); §4.2 cites Proposition 3.5 for PBW (line 656).
- The second round's question (the Tannakian conditions of §7.10) was answered in the repair report from AG15, Remark 10.2.4; the text is unchanged and I raise nothing on it.

The repaired patterns were looked for elsewhere: no other category of this design is defined as an ind-completion on a stack (§6.3 already separates `Ind(Shv_N(X)_constr)` from `Shv_N(X)`), and no other passage states the substitution identity of §5.7.

## C01 — The compatibility condition of §7.6 uses a bundle `V_x` that the roadmap defines only on the de Rham stack

§7.6 defines a spectral action in two cases, `QCoh(LS_Ǧ)` on `D(Bun_G)` and `QCoh(LS^restr_Ǧ)` on `Shv_Nilp(Bun_G)`, and states compatibility for both through "the tautological vector bundle `V_x` on `LS_Ǧ`". That bundle is defined in §7.10, for `char k = 0` and `e = k`; §7.5 defines no `V_x` on `LS^restr_H`, and in the Betti and étale contexts `LS_Ǧ` does not exist. An implementer of the second case has no object to state the condition with.

One sentence in §7.5 or §7.6 settles it: on `LS^restr_H`, `V_x` is the image of `V` under `Rep(H) → QCoh(S) ⊗ QLisse(X) → QCoh(S)`, the second map being the `*`-fibre at `x`, which §6.1 already states to be symmetric monoidal; in the de Rham context it is the pullback of the `V_x` of §7.10. The source states the compatibility in families (AGKRRV, §14.3.3, with the objects of its §8.4.9); the pointwise form is its fibre at `x`.

## C02 — The existence theorem cited in §7.6 for D-modules is stated for half-twisted D-modules

§7.6 cites "Gaitsgory and Raskin, Theorem 1.2.4 and §1.2.5, for D-modules". That theorem is about the category of D-modules on `Bun_G` twisted by the gerbe of square roots of the determinant line bundle (GLC1 lines 455 to 465 and 501 to 506); the source identifies it with `D(Bun_G)` in its (1.1) and remarks (Remark 1.1.6) that with the untwisted category the Hecke functors see a twist of `Rep(Ǧ)`. A reader who opens the locator finds a different category from the one in the sentence. Add "for the half-twisted category, identified with `D(Bun_G)` as in GLC1, (1.1)" to the citation; the definition is unchanged.

## C03 — Two suppliers are listed as downstream consumers

The list of downstream consumers says "DonaldsonThomasTheoryDictionary and ZigzagPreprojective use the completed Jacobian algebras and the cyclic derivatives of §§5.2–5.3". Both are suppliers of those sections (§5.2 needs ZigzagPreprojective §6.1, §5.3 needs DonaldsonThomasTheoryDictionary §4.2), neither cites this roadmap (ZigzagPreprojective on main; DonaldsonThomasTheoryDictionary at the head of its open pull request, where §4.2 states the uncompleted `kQ/(∂_a W)`), and neither could without a cycle. The `consumers` list of `design/plan.json` names the same two, and ModularCharactersAndBlocksPartII and ClusterAlgebras, which are suppliers as well. Say instead what the sections add to those roadmaps' objects ("the completed form of the Jacobi algebra of DonaldsonThomasTheoryDictionary §4.2 and of the potentials of ZigzagPreprojective §6.1"), and keep as consumers the later roadmaps the other bullets describe.

## N01 — Wording of the third Check of §7.8

"On a stack that is not quasi-compact, `IndCoh_N(𝒴)` is not the ind-completion of `Coh_N(𝒴)`" reads as a statement about every such stack; the Check proves it for one. "need not be" says what is shown.

## Questions for the author

- §1.6 states that the families of a product are the products of the families of the factors, with no locator. Is it meant as part of the definition as Lusztig gives it (Lus84, §4.2, which I could not read) or as a consequence? If the second, a locator would help.

## Verified sound

Adversarial table (values computed in this round; S = sampled target, R = passage the repair changed, H = headline of the Summary).

| statement | instance | computed | result |
|---|---|---|---|
| §1.1 Schur elements | `M_n(K)`, `τ = trace` and `n⁻¹·trace`; `K[S₃]` | `Σ tr(E_ij) E_ji = Σ E_ii = 1`; `n`; `6, 6, 3` | agrees with Lus03 Prop. 19.2 (b), (e) |
| §1.2 canonical trace (S) | `A₁` | `T_s² = (v − v⁻¹)T_s + 1`, `τ = 1`; Schur elements `Σ_w v^{2ℓ(w)} = 1 + v²`, `Σ_w v^{−2ℓ(w)} = 1 + v⁻²` | agrees; Lus03 §20.1 (c), §§20.2–20.4 read |
| §1.3 generic degree (S, H) | `sgn`; `S₃`; `B₂` | `P_W(t)/P_W(t⁻¹) = t^N`; `(1+t)(1+t+t²)/(t⁻¹+1+t) = t + t²`, sum `1 + 2(t+t²) + t³ = P_W`; `1 + t(t+1)² + t(t²+1) + t⁴ = (1+t)(1+t+t²+t³)` | agrees |
| §1.4 `a`-invariant (R: citation) | `A₁`; Cor. 20.7 | `f = f_♠ v^{−2a} + …`, so `D_E` has order `2a` in `v`; `1 + v⁻²` gives `a(sgn) = 1`; `m₊v − m₋v⁻¹ ∈ ℂ[v]` forces `m₋ = 0` | agrees |
| §1.5 truncated induction (S) | `B₂`, `⟨s⟩`, `sgn`; `J = ∅` | `Ind = sgn + ε + ρ` (dimension 4), `a = 4, 1, 1` against `a(sgn_{⟨s⟩}) = 1`, so `j = ρ + ε`; regular representation, `a = 0` only for `1`, multiplicity 1 | agrees with Lus03 §20.15 |
| §1.6 families (S, H) | `A₁`; `B₂`; full induction on `B₂` | `{1}, {sgn}`; `ρ ~ ε` and `ρ ~ ε′` through the two `j(sgn)`, `1` and `sgn` alone since `N = 4 > N_J = 1`; `Ind(1) = 1 + ε′ + ρ`, `Ind(sgn) = sgn + ε + ρ` join all five | agrees |
| §1.7 dual families (S) | `B₂`; `S_n` | `ε′ ⊗ sgn`: `s ↦ −1, t ↦ 1`, the other linear character; `ρ ⊗ sgn ≅ ρ`; `a(ρ) = 1 ≠ N − 1 = 3` | agrees; BDT20 §1.3 (line 201) |
| §2.1 dual pair (S) | `SL₂`/`PGL₂`; `𝔾_m` | orders `q(q² − 1)`, centres of order 2 and 1 for `q` odd; `q − 1` on both sides | agrees |
| §2.2, §2.3 | `SL₂(q)`, `q` odd, split involution of `PGL₂` | `(q² − 1)/(2(q − 1)) = (q + 1)/2`; `⟨χ, R⟩ = 1 = ⟨J(χ), Ind_T^{N(T)} 1⟩` with `ε_G ε_{C°} = 1` | agrees |
| §2.5 Kawanaka datum (S) | `GL_n`, `φ(u) = u − 1` | `φ(uv) − φ(u) − φ(v) = (u−1)(v−1)`, of weight `≥ 2i ≥ i + 1`; `[u, v] − 1 = [u−1, v−1] +` terms of weight `≥ 3i`, so `c_i = 1` | agrees with BDT20 Def. 6.1 (lines 956 to 967), Lemmas 6.3 and 6.5 |
| §2.6 | `GL₂(q)` | `q(q−1)²(q+1)` and `(q−1)²(q+1)`; `ζ(1) = q^{dim/2}` from the index `q^{dim}` | agrees |
| §3.3 `≥_b` (S) | `ℓ = 5`, `S₃` | `C_A(1) = A ≤ H`; `Z(S₃) = 1`, so `(S₃, S₃, 1) ≥_c (S₃, S₃, sgn)` and not `≥_b` | agrees |
| §3.5 (H) | `A₅`, `ℓ = 5`; `SL₂(5)` | `1, 3, 3, 4` against `1, 1, 2, 2`; `8 = 8`, four faithful on each side (`2, 2, 4, 6`; two linear and two of degree 2 of the dicyclic group of order 20) | agrees |
| §4.1 (R: locator) | `ℤ/2`; `ℤ/3` | `α^∨ − ½(1 − λ⁻¹)·2α^∨ = λ⁻¹α^∨`; `λ = ζ⁻¹, ζ` | agrees |
| §4.2 Cherednik algebra (S, H) | `S₂` on `ℂ²`; `y ↦ λy`; `ℏ` | `t − c·1·1·s`, `−c·1·(−1)s = cs`; `[λy, x] = λ(t − …)`; fibre `H_{t,tc}` | agrees |
| §5.3 Jacobian algebra (S) | `x^{n+1}`; `xyz − xzy`; `x² − x³` | `(n+1)xⁿ`; `yz − zy`, `zx − xz`, `xy − yx`; `x(2 − 3x)`: `k × k` against `k` | agrees |
| §5.7 step (ii) (R) | `W = x² + x(xy + y²)` | above | agrees |
| §5.7 Checks | `W = (x + x²)y` | `∂_x W^{(2)} = y`, `∂_y W^{(2)} = x`, `r = 2`; inverse series `x − x² + 2x³ − …` | agrees |
| §5.9, Layer 5 examples | 3-cycle, `W = (abc)²`, mutation at 2 | `(a[bc])² + [bc]c*b*` has no term of degree 2; the 2-cycle `a, [bc]` stays | degenerate, as stated |
| §5.11 Hessian corank (S) | `x²` and `xy` in characteristic 2; `x² + y³` | `H = (0)`, corank 1; `(0 1; 1 0)`, rank 2; `diag(2, 0)`, corank 1 | agrees |
| §5.12 corank (H) | `xy + yx`; `x² + y³` | `C + Cᵀ = (0 2; 2 0)`: corank 0, or 2 in characteristic 2, where `∂_x f = 2y = 0` and `𝔪/𝔪²` has dimension 2; `k[y]/(y²)` | agrees with BW25 Def. 4.3, Remark 4.4 |
| §6.1 | `D_{𝔸¹}` | compact, so a filtered colimit of holonomic objects would make it a retract of one | agrees |
| §6.3 singular support (S) | `D/D(x∂ − ½)`; `pt/G` | symbol `xξ`: zero section and `T*_0`; `𝔤*[−1]` has no `H⁰` | agrees |
| §7.5 restricted local systems (S) | `X = pt`; `H = 1` | `QLisse(pt) = Vect`, `pt/H`; a point | agrees with AGKRRV §1.4.2, Example 1.4.3, Main Theorem 1.4.5, Lemma 4.1.4, Proposition 4.1.8 (lines 1275 to 1290, 2406 to 2441) |
| §7.6 spectral action (S) | trivial `V`; `V ⊗ W` | `O`; `V_x ⊗ W_x` | definition as filed; C01, C02 |
| §7.7 | `PGL₂` | `dim = 1 − g`, shift `[g − 1]` | agrees |
| §7.8 (S, R) | `⊔_n pt`; `(pt ×_ǧ pt)/Ǧ` | above; `U = X = pt/Ǧ`, `V = ǧ/Ǧ` a vector bundle over `X` with its zero section | agrees |

Library at the pin, opened this round: `LinearMap.BilinForm.exists_orthogonal_basis` (Mathlib/LinearAlgebra/QuadraticForm/Basic.lean, with `Invertible (2 : K)`), `LinearMap.BilinForm.dualBasis` (Mathlib/LinearAlgebra/BilinearForm/Properties.lean), `CoxeterSystem.lengthParity` (Mathlib/GroupTheory/Coxeter/Length.lean), `RootPairing.pairing_same` (Mathlib/LinearAlgebra/RootSystem/Defs.lean), `Representation.ind` (Mathlib/RepresentationTheory/Induced.lean); Tau Ceti `gradedCompletion` and `toGradedCompletion` (TauCeti/RingTheory/GradedAlgebra/Completion.lean), `pathSpan` and `grade` (TauCeti/RepresentationTheory/Quiver/PathAlgebra/Grading.lean), `CoxeterMatrix.HeckeAlgebra.basisTw`, `lift`, `Tw_mul_Tw` and the quadratic relation (TauCeti/GroupTheory/Coxeter/Hecke), `CoxeterSystem.parabolic` (TauCeti/GroupTheory/Coxeter/Parabolic/Basic.lean), `poincarePolynomial` and `eval_one_poincarePolynomial` (TauCeti/GroupTheory/Coxeter/Poincare.lean), the cyclic derivative declarations (TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean), `cyclicQuotient` (TauCeti/Algebra/Algebra/CyclicQuotient.lean), `ginzburgThreeDifferential`, `gelfandGraev`, `IsProjectiveInertiaExtension.tensorRep`. Tau Ceti has no completed path algebra (searched by object), so the planned section is not a duplicate.

Supplier citations resolved now: RepresentationTheory/QuiverRepresentations Layer 0 has the single section §0.1 on main, so §0.2 is free; SpringerResolutionAndCharacteristicCycles §11.3 constructs the equal-parameter Hecke algebra with `(T_s − v)(T_s + v⁻¹) = 0`; EnhancedDerivedSheaves E5:presentability.1 and E5:presentability.2 (limits of presentable categories) exist; LanglandsParameterStacks §§1.16 and 1.17 exist; DonaldsonThomasTheoryDictionary §4.2 states the Jacobi algebra `kQ/(∂_a W)` at the head of its open pull request; GlobalShtukasAndFunctionFieldLanglands §1.7 is the classical Satake category. None of the roadmaps that may not be cited as suppliers is cited.

Planned additions. The completed path algebra: the supplier is on main, the statement is at its generality (any finite quiver over a field), it belongs to its Layer 0, no roadmap on main or open and neither library states it (QuiverRepresentationsPartII does not; the "completed path algebra" of AnabelianGeometryAndNonabelianChabauty is another object), and the README lists it under the supplier as a section the package adds. The Hessian corank: stated in §5.11, which says where it belongs; its owner, RightEquivalenceOfFormalPowerSeries, is still a pull request.

Dependency check:

```
candidate: RepresentationTheoryOfGroupsAndAlgebrasDictionary is not in the merge order yet; checked as if placed after DonaldsonThomasTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 113 roadmaps, 522 edges, 0 problem(s)
```

Sections check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)
sections: 0 finding(s) against 9f030c76cf5e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, SpringerResolutionAndCharacteristicCycles, ModularCharactersAndBlocksPartII, KloostermanSheavesAndBesselIsocrystals (scope for the shared objects) and relied on the earlier rounds' reading of RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups and TannakaDualityForStacks, whose scopes the overlap list shows unchanged; the uncompleted Jacobi algebra is DonaldsonThomasTheoryDictionary's and the completed one this roadmap's; geometric Lusztig series are DeligneLusztigTheory's and rational series this roadmap's; the equal-parameter Hecke algebra of a Weyl group is SpringerResolutionAndCharacteristicCycles' and Schur elements, generic degrees and families this roadmap's; Gelfand–Graev representations are ReductiveGroups' and the generalized ones this roadmap's; the perverse Satake categories are GlobalShtukasAndFunctionFieldLanglands' and KloostermanSheavesAndBesselIsocrystals' and the full spherical Hecke category this roadmap's; the Hessian corank is RightEquivalenceOfFormalPowerSeries' and §5.11 states it because that roadmap is not a supplier; nothing else is shared.

Downstream use: Jordan decomposition of characters (the filed definition, used by Spa25), 7 clauses: `(G, F)` → Conventions item 6 and ReductiveGroups Layer 7a; dual pair → §2.1; semisimple `s` → ReductiveGroups Layer 4; `E(G^F, [s])` → §2.2; `Uch` of the disconnected centralizer → §2.2; `R_{T*}^G(s)` and the signs → §2.1 and DeligneLusztigTheory §§1.2, 1.7; the bijection, its two formulas and equivariance → §2.3.

Downstream use: nondegenerate quiver with potential (the filed definition, used by CG24), 6 clauses: finite quiver over `k` → Layer 5, opening; `k⟨⟨Q⟩⟩` → the planned section of RepresentationTheory/QuiverRepresentations; potential up to cyclic equivalence → §5.1; premutation → §5.8; reduced part → §5.7; 2-acyclicity along every sequence → §5.9.

Downstream use: the enhanced Whittaker coefficient on tempered D-modules (FR25, §1.2.4), 6 clauses: `D(Bun_G)` → §6.2 and EndoscopicTransferAndUnitaryTraceComparison §3.1; the action of `H^sph_x` → §7.1; the tempered part → §§7.8, 7.9; `coeff` → §7.7; the spectral action on `D(Bun_G)` → §7.6 with `V_x` of §7.10 (the restricted variant: C01); `QCoh(LS_Ǧ)` → §7.10.

Headline statements of the Summary: generic degrees and the families `{1}`, `{sgn}` (§§1.3, 1.6), the count of `ℓ′`-degree characters and `≥_b ⇒ ≥_c` (§§3.3, 3.5), `H_{λt,λc} ≅ H_{t,c}` and `H_{0,0}` (§4.2), the corank (§5.12); each is stated in its layer with the same hypotheses and has a row above. A design has no `Suggested.lean`.

Filed text: 28 sections compared; departures: none. The rows `corrected: F02` (reduced part, board issue 41466) and `corrected: F03` (sheaves with nilpotent singular support) of the earlier repairs stand; this round's repairs changed no filed statement (§7.9's filed Needs are §7.8, which on `(pt ×_ǧ pt)/Ǧ` is the ind-completion as before; the filed statement of the splitting with loops is unchanged).

Source independence: 12 passages compared with 7 sources (AG15, BDT20, Lus03, AGKRRV, GLC1, BW25, DWZ08) in this round, none shared beyond what the mathematics forces (the functor description of AGKRRV §1.4.2 and the clauses of BDT20, Definition 6.1); largest share DWZ08, about 55 of 230 locators; contents compared with DWZ08: independent (only Layer 5 draws on it, §§5.11 and 5.12 are not in it, §5.9 precedes §5.10 against its order, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is the one the *Needs:* lines force).

Research link: the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025) and Færgeman and Raskin (2025) state their main theorems; this rests on the filed text and on the sources read.

Scope: mainstream mathematics — headline definitions are in Ann. of Math. 192 (2020), 200 (2024), 201 (2025), 203 (2026), Invent. Math. 237 (2024), 242 (2025), J. Amer. Math. Soc. 38 (2025), Duke Math. J. 173 (2024), Forum Math. Pi 13 (2025), Selecta Math. 14 (2008); venues as given by the DOIs of the filed text and the manifest, not opened at the publishers.

## Not verifiable

- Elaboration: not available (this lane does not elaborate); a design has no Lean file.
- Lusztig's 1984 book (§§4.1, 4.2), Digne and Michel §11.5 and Definition 11.1.10, Geck and Malle Definition 1.5.17 and Theorem 2.6.22 and Carter Chapter 4 are recorded as uncertified and were not read; the statements cited to them were checked on instances (`A₁`, `B₂`, `SL₂(q)`) only.
- Locators outside this round's sample and the repaired passages (CS26, LNY24, RY24, Bei16, FGV01, Gec17, CG24, FR25, Ber21, EG02, BAL24, DG16, Spa25, Ruh22, Ruh25) were not opened again; for them I rely on the rows with computed values and the locator list of the second round.
- Ownership against open pull requests was checked by search over their heads and by reading the closest roadmaps, not by reading every open roadmap.

## Source issues

- **Gap** in BW25 at Theorem 4.5, printed page 16: the source says the splitting for `d` loops is the splitting theorem of Derksen, Weyman and Zelevinsky; it should give an argument for loops, since that theorem assumes a quiver without loops (DWZ08, (4.1)); affects the proof.

## For the human reviewers

- The venues on the `Scope:` line come from the DOIs in the filed text and the manifest; the cached texts are the arXiv versions, and AGKRRV, GLC1, EM10, DG16, Gec17 and FGV01 are listed in the design's References as arXiv preprints only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3675697b4d714ae53599b66966c6a6954ca1d6e4", "job": "REV-DESIGN-RepresentationTheoryOfGroupsAndAlgebrasDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
