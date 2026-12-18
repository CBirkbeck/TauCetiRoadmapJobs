# Review of ArithmeticGaussianGeometriesPartII (pull request #7255 at 7864ba0)
**Verdict:** accepted

**Summary.** Accepted; no findings: base change of finite-mass systems, transport of Gaussian geometries, the image-defect laws, residue data with the rank identity and the pairing bound, arithmetic Gaussian geometries and the existence chain hold against the suppliers and all 15 sampled targets in the source, with every Check recomputed. Three small corrections and one format note, none blocking: the pull-request description omits that the base roadmap ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII must reach main first and leaves two sentences unfinished, and one *Needs:* line is misread by the repository's citation reader. The human reviewers decide the merge order and a licence point.

## C01 — The description says every prerequisite is on main or in the merge order, but two suppliers are in neither

A reader approving this pull request would take it to depend only on the eight open pull requests listed in the merge-order paragraph. The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README, however, has supplier contracts `### From TauCetiRoadmap.ArithmeticGaussianGeometries` (line 722) and `### From TauCetiRoadmap.RealisationOfMatrixRankFunctionalsPartII` (line 763), and cites them on the *Needs:* lines of 1.4, 3.1, 3.2, 4.1–4.4, 5.1 and 6.1. Neither roadmap is on main or has an open pull request; both are board packages at the design stage. Neither appears in the merge-order paragraph.

Suggested text: "Besides the open pull requests below, the README cites ArithmeticGaussianGeometries, its base (§§1.1, 2.1, 4.1, 4.5, 5.1, 5.3, 6.3), and RealisationOfMatrixRankFunctionalsPartII (§§1.1, 3.1). Neither has a pull request yet, and both must reach main before this one. Every other roadmap the README names that is not on main is a consumer."

## C02 — Two sentences of the description introduce content that never follows

The prose ends "Such a geometry is a Gaussian geometry over ℚ with the following data:" and the next paragraph starts on the folder's file list. Likewise "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." introduces a list that is not there. For the first, either end the sentence at "an arithmetic Gaussian geometry" or give the data, as the summary block already does. For the second, either give the list or drop the sentence.

## C03 — On the *Needs:* line of 4.2, "§§4.2, 4.3" is not attributed to EntropyProfilesAndGaussianModels

The line reads "EntropyProfilesAndGaussianModels §4.6 (in (H4)), and §§4.2, 4.3 in a Check" (line 379). The bracketed aside ends the citation for the repository's reader, so the two sections are not read as EntropyProfilesAndGaussianModels §§4.2, 4.3. Under the README convention, a section sign with no roadmap name refers to this roadmap's own sections, so a reader can take them as this roadmap's 4.2 (the section itself) and 4.3 (which needs 4.2). The Dependencies paragraph of Layer 4 (line 500) names them correctly, so only the *Needs:* line is affected. Suggested text: "EntropyProfilesAndGaussianModels §4.6 (in (H4)), and EntropyProfilesAndGaussianModels §§4.2, 4.3 in a Check".

## N01 — The supplier definitions restated in Suggested.lean are not named in the README

Apart from `colSpan` (and `IsSaturatedRealisation` as the prefix of a theorem name), none of the 87 supplier definitions restated in `Suggested.lean` (`relRank` … `IsClosedSystemIso`) is named in the README. Where the supplier contracts already say "restated in Suggested.lean", the Lean names could be listed, so that the README and the Lean file agree name for name.

## Verified sound

Abbreviations in this section: CRLF = ContinuousRankLatticesAndFiltrations, LSWRSP = LatticeSystemsWithRealScalingAndPlaces, EPGM II = EntropyProfilesAndGaussianModelsPartII.

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Conventions λ_b, Frobenius witnesses | E = ℚ(i), b = (1, i); F_4 = F_2(ω) | Columns are the coordinates of i·1 = (0, 1) and i·i = (−1, 0), so [[0, −1], [1, 0]], matching Mathlib `leftMulMatrix_eq_repr_mul`; ω ↦ ω² = ω + 1 | true |
| 1.1 (B4), 1.1(c) | E = K with b = (c); field systems K ⊂ K′ | λ_b(t) = t; rank(λ_b(t)·A^n) = dim_K = n·dim_E = n·dim_K′ | true |
| 1.2 Check "(B4) is a condition" | L = ℚ(i), t = (1, i), A = L(1, −i), weights α, 1 − α | t·B(A) = {(u + iu′)(1, −i)} = V₊, so card(n)·rank = 2α; λ_b(t)·A² = L(1, −i), rank 1 | (B4) forces α = 1/2; Check true |
| 1.2 inseparable Check | K = F_2(s), b = (1, √s) | λ(√s) = [[0, s], [1, 0]] | true; no separability used |
| 1.3(b) Galois invariance (headline) | ℚ(i), σ = conjugation, t = (1, i); t over F_P with Frobenius | σ(t)·B(A) = V₋ while t·B(A) = V₊, both of rank 1/2; σ(t) = t | true; subspaces differ, ranks agree |
| 1.4(a)–(c) (headlines) | N₂: all K′-subspaces of (K′²)^ι, rank dim/2 | in one coordinate t·B₂(A) ∈ {0, K′²}, ranks {0, 1}; the line K′(1, 0) has rank 1/2 and rd ≥ 1/2 to both | without (B5) uniqueness fails; route via ArithmeticGaussianGeometries 1.1(d) checked |
| 1.4(b) Check | conjugation on the ℚ(i) system | σ(V₊) = V₋; for A = L(1, i), B(σA) ≠ B(A), so the identity is not the extension | true |
| 1.5 existence (headline) | M = field system of F_P, K′ = F̄_P; universe of N | N₀ = all subspaces (finitely many vectors lie in a finite subfield), completion trivial; the ultrapower completion (CRLF 11.6) keeps the module's universe | true; the Lean universe max u′ v is right |
| 2.1 transport | ϱ = 0 lift; f = id | (const_0 ∗ y)_c = ⋀_(c′<c) y_(c′) = y_c by left continuity | true |
| 3.1(b) Check | A = ℤ, K = ℚ, t = (ℓ), scalar condition at ℓ | r(ℓS) = r(S); ℓ·r(S) = scale_1 r(S); rel = lr = rank S > 0 | an integral left inverse is needed; true |
| 3.2(b), (e) | s = q·1, t = q′·1 | LHS (v(q) + v(q′))·rank S; RHS v(q)·rank(q′S) + v(q′)·rank S, equal since q′S = S | equality; true |
| 3.2(f) | p = diag(2, 3) at 2; p = [[1, 1], [1, −1]] at 2 and 3 | v_2(6) = 1; det = −2, so v_2 = 1 and v_3 = 0; source RedBound `mulEqPadicValInt` has the same hypothesis tS = W^κ | true |
| 4.1(d) | t = 0, t = 1, general | 0 + rd ≤ rd + 0; general case via rank t(D ∩ X) ≤ rank(tD ∩ tX) | true |
| 4.2 (H1) Check | trivial scalar condition, ℚ read over ℤ | the reduction lies over ℚ (LSWRSP 9.3(b)) and Sub(1) is the chain [0, 1] (LSWRSP 9.1, Checks) | (H1) needed; true |
| 4.3(b), (c) (headline) | F_2 ⊂ F_4, t = (1, ω)ᵀ, S = W | t·W ∩ σ(t)·W = 0 because ω ≠ ω + 1; ranks 1 = 1 | true |
| 4.4(a) rank identity (headline) | t = P·1; t = q·1 with P ∤ q; char k ≠ P | 0 = rel(scale_1 rS, scale_1 o) = 0; rank S = lr(rS); P̄ ≠ 0 would give rank(red W) = 0, against (N1) | true; CharP needed; both inequalities of the route recomputed (u = [t \| P·1], Y = (S ⊕ W^κ) ∩ ker[t \| −P]) |
| 4.4(b) | S‴ = S | rank(red S) = rel(trunc_1 rS, scale_1 o) = lr(rS) | true |
| 4.5(a) | Y_k = o; Y_k = 0; two lines ℓ′ = ℓ and ℓ′ ≠ ℓ in K² | m·lr = m·lr; 0 = 0; 1/2 = 1/2; h = 1/2 − 1/2 = 0 = RHS | true |
| 4.5(b) | z = const_0 and const_1; k₀ < 0 and k₀ ≥ 0 | 0 = 0; lr = lr; in both cases the RHS is Σ_(k>k₀) + k₀·lr(S), as in the route | true |
| 4.6 pairing bound (headline) | z = const_0; y = z; y = const_c | 0 ≤ 0; ‖z°‖² = ‖z°‖² (LSWRSP 12.3, Checks); 0 ≤ 0; M(1_V, w) = Σ_k(rank(V ∩ w_k) − rank V·1_(k≤0)) by CRLF 8.1(b) | true |
| 5.1 (A14) | ρ = {∗}, n = 1, v = (q), rank U = u; u = 0 | (1 − u)·log abs(q) ≤ η(u) + (1 − u)·log abs(q) + η(1 − u); equality at u = 0; E ≥ 0, so `ENNReal.ofReal` never truncates | true |
| 5.1 (A5) | q = ℓ; q = −1 | rel(o, ℓo) = 1; −C = C | true |
| 5.2(a), (b) | const_c | g·const_c = const_c, ev = o fixed by every a_g; EPGM II 5.5 needs (A1), (A2) and the mixed alphabet | true |
| 5.3(a) | q·1 on W; q = ±1 | gdef = Σ_ℓ v_ℓ(q)·log ℓ = log abs(q); 0 | true |
| 6.1(b)–(d) (headline) | t over F_P; Lean φ any action | σ(t) = t; any rank-preserving φ equivariant on steps equals the action of 8.5 on DM, by density and rd-isometry | true |
| 6.2(a)–(c) (headlines) | binary → mixed → represented → power-invariant | EPGM II 4.3, 9.5, 11.4, 11.5 exist with these hypotheses; their Lean outputs are in `Type`, as 6.2's are | true |

- Source locators: all 49 AAC26 locators of the README checked, in 25 files at commit 91ea0fd fetched through the sources service (projects 11 and 14). They cover the 15 sampled targets and 1.1, 1.5, 3.1, 5.3. Every file states what it is cited for, including the hypothesis tS = W^κ of 3.2(f) (RedBound `mulEqPadicValInt`), the u = [t | P·1] route of 4.4 (ResRed `grpOverBound_19`) and the integer-jump pairing bound of 4.6 (DigitsCore `PrimesRangeCondition`).
- Library declarations opened at the pin, 17: `Algebra.leftMulMatrix` and `leftMulMatrix_eq_repr_mul` (LinearAlgebra/Matrix/ToLin.lean); `IntermediateField.map` and `equivMap` (FieldTheory/IntermediateField/Basic.lean); `finiteDimensional_adjoin` (…/Adjoin/Basic.lean); `Module.Basis.map`; `Submodule.baseChange` (LinearAlgebra/TensorProduct/Tower.lean); `Submodule.baseChangeOrderEmbedding` (RingTheory/Flat/FaithfullyFlat/Basic.lean); `FiniteField.frobeniusAlgEquivOfAlgebraic`, whose map is c ↦ c^q; `charP_of_injective_algebraMap`; `Real.log_nat_eq_sum_factorization`; `Nat.factorization_def`; `tsum_eq_iSup_sum`; `Real.negMulLog`; `AlgebraicClosure`; `Nat.Primes`; Tau Ceti `TauCeti.labelEntropy`. Tau Ceti has no submodule systems.
- Cross-roadmap citations: 133 (section, supplier section) citations on *Needs:* lines resolved (table below), at the open heads of ContinuousRankLatticesAndFiltrations, its Part II, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModels and its Part II, and in the accepted design READMEs of ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII on the board.
- Automatic checks: all passed. Dependency check: "depcheck: 42 roadmaps, 144 edges, 0 problem(s)", with no UPWARD or CYCLE line. The sign check of supplier lines reports nothing; the misreading of C03 comes from the bracketed aside.
- Elaboration of `Suggested.lean`: about 3 s, with the 12 `sorry` warnings only. There is no `variable`, `include`, `set_option` or sorry'd data. `#check @` of the 12 theorems and the 3 own structures agrees with the README statements.
- One-tactic probe: none of the 12 theorems closes with `rfl | trivial | simp | aesop`, so none is padding. Every headline of the Summary is stated; none needs a stand-in.
- Restated definitions: 84 are identical, up to whitespace, to the suppliers' companion files at their heads. The 3 taken from ArithmeticGaussianGeometries (`IsClosedSystemHom`, `IsClosedSystemIso`, `IsSaturatedRealisation`) have no readable companion file.
- Downstream probe: the global scalar law of 5.3(a), stated against `Alphabet.IsArithmeticGaussianGeometry` in a copy of the file, elaborates with no extra hypothesis.

Downstream use: arithmetic Gaussian geometry (5.1), the object consumed by the planned Arakelov-degree and filtered-binary-form roadmaps, 9 clauses: Gaussian geometry over ℚ → EntropyProfilesAndGaussianModelsPartII §5.1 (other alphabets per the Conventions); (A1) independence → EntropyProfilesAndGaussianModels §7.1 with ContinuousRankLatticesAndFiltrations §9.4; (A2) density → ContinuousRankLatticesAndFiltrations §§10.3, 12.5 (`IsRankDense`); (A3), (A4) place with B = X → LatticeSystemsWithRealScalingAndPlaces §§12.2, 3.4; (A5) → LatticeSystemsWithRealScalingAndPlaces §4.2 and `padicValInt`; (A6)–(A11) → ArithmeticGaussianGeometries §2.1 with 1.1(a); (A12), (A13) → LatticeSystemsWithRealScalingAndPlaces §8.1 (Lean via RealisationOfMatrixRankFunctionalsPartII §3.1(d)); (A14) → EntropyProfilesAndGaussianModels §8.2, `tsum_eq_iSup_sum`; (A15)–(A21) → 4.1, `IsAlgClosed`, `Algebra.IsAlgebraic`.

Downstream use: existence from a binary seed model with exact two-step joins and Galois-invariant residue ranks (6.2(c)), 6 clauses: binary seed model → EntropyProfilesAndGaussianModelsPartII §3.1; passage to the mixed alphabet → §4.3 there; represented model → §9.5 there; power-invariant model → §11.4 there; Gaussian geometry → §11.5 there; local and residue data at every prime → ArithmeticGaussianGeometries §§5.1, 5.3, 4.5, 6.3, then 4.2, 4.3(b), 1.5 and 6.1; stated as `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry`.

Downstream use: Galois invariance of residue ranks with the explicit base change (4.3(c), 1.2), for the planned Frobenius prime-sum roadmap, 4 clauses: base change → 1.1, 1.5; finite explicit form → 1.2 with `Algebra.leftMulMatrix`; invariance → 1.3(b) (`IsSystemBaseChange.rel_map_algEquiv_eq`); residue data of the form B∘red → 4.3(a), (b).

Overlap check: read EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations. Shared objects and their owners:
- Gaussian geometries: EntropyProfilesAndGaussianModelsPartII, cited here.
- Places and local heights: LatticeSystemsWithRealScalingAndPlaces, cited here. The new bound of 4.5 is placed here by plan, with the sentence saying it belongs with that roadmap's Layer 13.
- Base change of finite-mass systems: this roadmap. ContinuousRankLatticesAndFiltrations assigns it to the later roadmaps of the family (its Scope and ownership).

Nothing else is shared, and no open roadmap or main roadmap states base change of systems, residue data or arithmetic Gaussian geometries.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | ⊕, products |
| 1.1 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv), strict, complete |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, rel = rank − rank(meet) |
| 1.1 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving ⇒ rel, joins, mass |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §4.5 | yes | yes | restriction of scalars |
| 1.2 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | ⊕, products |
| 1.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv), strict, complete |
| 1.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, rel = rank − rank(meet) |
| 1.3 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | ⊕, products |
| 1.4 | ArithmeticGaussianGeometries §1.1 | yes (board design README) | yes | (b) uniqueness, (d) join form |
| 1.4 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms |
| 1.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, rel = rank − rank(meet) |
| 1.4 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) continuous rank lattice |
| 1.4 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving ⇒ rel, joins, mass |
| 1.5 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv), strict, complete |
| 1.5 | ContinuousRankLatticesAndFiltrations §11.6 | yes | yes | completion, dense image, same universe |
| 2.1 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | joint measure from quadrant masses |
| 2.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | distance via joint measure |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (a) Lipschitz, ⟨⟩ increases; (b) ∗ kept; (d) actions |
| 2.1 | EntropyProfilesAndGaussianModels §4.6 | yes | yes | block copies pow_c |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §5.1 | yes | yes | Gaussian geometries (mixed alphabet) |
| 2.2 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated families |
| 2.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, rel = rank − rank(meet) |
| 2.2 | EntropyProfilesAndGaussianModelsPartII §5.1 | yes | yes | Gaussian geometries (mixed alphabet) |
| 3.1 | ArithmeticGaussianGeometries §2.1 | yes (board design README) | yes | (R1)–(R4); (a), (d) |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §5.3 | yes | yes | (b) = t·lr for pure S |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §13.3 | yes | yes | (c) split images pure |
| 3.2 | ArithmeticGaussianGeometries §2.1 | yes (board design README) | yes | (R1)–(R4); (a), (d) |
| 3.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv), strict, complete |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §4.2 | yes | yes | purity, lr, v-scalar, v ≥ 0 |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §5.2 | yes | yes | (b) rel(S, scale_t S) = t·rate |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §5.4 | yes | yes | (a) lr(sat S) = rate S |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes | yes | rel(o, pY) = v(det p) + rel(o, Y) |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | actions on closed systems |
| 3.2 | RealisationOfMatrixRankFunctionalsPartII §1.1 | yes (board design README) | yes | rel additive on ⊕ |
| 4.1 | ArithmeticGaussianGeometries §2.1 | yes (board design README) | yes | (R1)–(R4); (a), (d) |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | rank continuous along chains |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | constants, finite-step |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | reparametrisations |
| 4.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, rel = rank − rank(meet) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (a) Lipschitz, ⟨⟩ increases; (b) ∗ kept; (d) actions |
| 4.1 | EntropyProfilesAndGaussianModelsPartII §5.1 | yes | yes | Gaussian geometries (mixed alphabet) |
| 4.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | 𝒢 acts on L² filtrations |
| 4.2 | ArithmeticGaussianGeometries §2.1 | yes (board design README) | yes | (R1)–(R4); (a), (d) |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv), strict, complete |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, rel = rank − rank(meet) |
| 4.2 | EntropyProfilesAndGaussianModels §4.2 | yes | yes | zero, D_ξ (Check); read as unattributed on the Needs line (C03) |
| 4.2 | EntropyProfilesAndGaussianModels §4.3 | yes | yes | supports (Check); read as unattributed on the Needs line (C03) |
| 4.2 | EntropyProfilesAndGaussianModels §4.6 | yes | yes | block copies pow_c |
| 4.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | F(zero) = const_0 |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §6.1 | yes | yes | finite-length system (Checks) |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | actions on closed systems |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.1 | yes | yes | reduction e, mass 1 |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.2 | yes | yes | ρ: rank = lr, rel formula |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.3 | yes | yes | (a) over F_P under scalar cond. |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §9.4 | yes | yes | induced action b_g(ρS) = ρ(a_g S) |
| 4.3 | RealisationOfMatrixRankFunctionalsPartII §3.1 | yes (board design README) | yes | (d) actions = homs to Aut(C) |
| 4.4 | ArithmeticGaussianGeometries §2.1 | yes (board design README) | yes | (R1)–(R4); (a), (d) |
| 4.4 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv), strict, complete |
| 4.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, rel = rank − rank(meet) |
| 4.4 | ContinuousRankLatticesAndFiltrations §12.3 | yes | yes | sub-quotient, interval [B, A] |
| 4.4 | LatticeSystemsWithRealScalingAndPlaces §4.2 | yes | yes | purity, lr, v-scalar, v ≥ 0 |
| 4.4 | LatticeSystemsWithRealScalingAndPlaces §4.4 | yes | yes | (c) scale_t preserves rel |
| 4.5 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | constants, finite-step |
| 4.5 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv), strict, complete |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §4.2 | yes | yes | purity, lr, v-scalar, v ≥ 0 |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §4.3 | yes | yes | (c) closed between lattices is lattice |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §4.4 | yes | yes | (c) scale_t preserves rel |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §5.3 | yes | yes | (b) = t·lr for pure S |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §6.1 | yes | yes | finite-length system (Checks) |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §11.1 | yes | yes | realisations, r(⊤)=o, r(⊥)=0 |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §11.2 | yes | yes | n(s) as finite sum |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §11.3 | yes | yes | (b) translation |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §13.1 | yes | yes | (a),(b) h = φ·lr − rel(scale_(−φ)S, n) |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces §13.2 | yes | yes | (b) h(S, scale_(−ϑ)n) = h + ϑ·lr |
| 4.6 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | marginals, mixed moment M |
| 4.6 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | distance via joint measure |
| 4.6 | ContinuousRankLatticesAndFiltrations §6.4 | yes | yes | finite-step dense |
| 4.6 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | layer-cake M(1_S,x) |
| 4.6 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | (d) ⟨z,·⟩ is ‖z‖-Lipschitz |
| 4.6 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | pairing = M(x, y) |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §3.4 | yes | yes | X and its distance |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §11.1 | yes | yes | realisations, r(⊤)=o, r(⊥)=0 |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §11.2 | yes | yes | n(s) as finite sum |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §12.1 | yes | yes | squared Busemann limit |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | places; ind ev = 0; (a) B = X |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §12.3 | yes | yes | b_y; (c) continuity; (d) lower bound |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §13.2 | yes | yes | (b) h(S, scale_(−ϑ)n) = h + ϑ·lr |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces §13.5 | yes | yes | b_y(n) = ∫ h(r(y_β), n) |
| 5.1 | ArithmeticGaussianGeometries §2.1 | yes (board design README) | yes | (R1)–(R4); (a), (d) |
| 5.1 | ArithmeticGaussianGeometries §6.3 | yes (board design README) | yes | prime defect bound; Checks |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated families |
| 5.1 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) continuous rank lattice |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (a) Lipschitz, ⟨⟩ increases; (b) ∗ kept; (d) actions |
| 5.1 | EntropyProfilesAndGaussianModels §7.1 | yes | yes | independent closed classes |
| 5.1 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | row allocations, E(v, w) |
| 5.1 | EntropyProfilesAndGaussianModelsPartII §5.1 | yes | yes | Gaussian geometries (mixed alphabet) |
| 5.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | 𝒢 acts on L² filtrations |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §4.2 | yes | yes | purity, lr, v-scalar, v ≥ 0 |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes | yes | rel(o, pY) = v(det p) + rel(o, Y) |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | actions on closed systems |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | isometries of X fixing o |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §11.4 | yes | yes | Λ; (b) equality under exact joins |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | places; ind ev = 0; (a) B = X |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces §12.3 | yes | yes | b_y; (c) continuity; (d) lower bound |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (a) Lipschitz, ⟨⟩ increases; (b) ∗ kept; (d) actions |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | 𝒢 acts on L² filtrations |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.5 | yes | yes | fixed filtrations constant |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | actions on closed systems |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | isometries of X fixing o |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | places; ind ev = 0; (a) B = X |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces §12.4 | yes | yes | equivariance |
| 5.3 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | places; ind ev = 0; (a) B = X |
| 6.1 | ArithmeticGaussianGeometries §2.1 | yes (board design README) | yes | (R1)–(R4); (a), (d) |
| 6.1 | ArithmeticGaussianGeometries §4.1 | yes (board design README) | yes | (a) normal; (c) bounded defect |
| 6.1 | ArithmeticGaussianGeometries §4.5 | yes (board design README) | yes | power invariance of local ranks |
| 6.1 | ArithmeticGaussianGeometries §5.1 | yes (board design README) | yes | (b) equivariance; (c) scalar cond. |
| 6.1 | ArithmeticGaussianGeometries §5.3 | yes (board design README) | yes | r(U + U′) = r U + r U′ |
| 6.1 | ArithmeticGaussianGeometries §6.3 | yes (board design README) | yes | prime defect bound; Checks |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §8.5 | yes | yes | action on step-generated M |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §9.1 | yes | yes | represented models: prod, density |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §11.4 | yes | yes | power-invariant models; existence |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §11.5 | yes | yes | ⇒ Gaussian geometry over ℚ |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | actions on closed systems |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §11.1 | yes | yes | realisations, r(⊤)=o, r(⊥)=0 |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §11.4 | yes | yes | Λ; (b) equality under exact joins |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | places; ind ev = 0; (a) B = X |
| 6.1 | RealisationOfMatrixRankFunctionalsPartII §3.1 | yes (board design README) | yes | (d) actions = homs to Aut(C) |
| 6.2 | EntropyProfilesAndGaussianModelsPartII §4.3 | yes | yes | limit seed model on countable N |
| 6.2 | EntropyProfilesAndGaussianModelsPartII §9.5 | yes | yes | seed ⇒ represented |
| 6.2 | EntropyProfilesAndGaussianModelsPartII §11.4 | yes | yes | power-invariant models; existence |

## Not verifiable

- ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII have no pull request and no package README under review. Their citations were resolved against the accepted design READMEs on the board, and a later package text could renumber them.
- The definitions `IsClosedSystemHom`, `IsClosedSystemIso` and `IsSaturatedRealisation` of `Suggested.lean` are said to follow the companion file of ArithmeticGaussianGeometries, which no checkout holds. They were checked against the design README's 2.1 and against RealisationOfMatrixRankFunctionalsPartII 3.1, with which they agree.

## Source issues

- none

Source independence: 22 passages compared with 1 source (25 files of AAC26, Lean code without prose), and none shares wording beyond what the formulas force; largest share AAC26, 49 of 49 locators. Contents compared with AAC26's folder tree (projects 11 and 14): independent. No layer follows a folder's file order, Layers 4–6 each draw on three or more folders of both projects, and the layer order is the one the *Needs:* lines force (4.1 needs 2.1, 2.2 and Layer 3; 5.1 needs 4.1; 6.1 needs 4.2, 4.3, 5.1).

Research link: Layers 1–6 restate the base-change, residue-geometry and existence part of the Alpöge–Anonymous–Claude Lean development (2026). That part lies in project 11 (FMS, SRI, MDD), and project 14 on L-function zeros uses it (GGG, ISS, RPA: Frobenius-invariant residue ranks, pairing bound). This line rests on the README's source lines and the 25 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for AAC26 (GitHub, commit 91ea0fd, 25 files read), which carries every headline: FMS/BaseChange, SRI/ArithmeticGaussianGeometry, P14 ISS/ResRed, RPA, GGG/PrimesEqRed. Field: mathematics. The source's authors (Alpöge, Anonymous, Claude; Sutherland) differ from the pull request's author.

## For the human reviewers

- Merge order: two suppliers this README cites, ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII, are board design packages with no pull request. The merge-order paragraph lists neither (see C01).
- Licence: `sources.toml` records AAC26 as Apache-2.0 (NOTICE: Alpöge; Sutherland); its LICENSE file was not opened. `Alphabet.IsArithmeticGaussianGeometry` (`Suggested.lean` lines 1462–1530) follows the field order of the source's structure `ArithmeticGaussianGeometry` (SRI/ArithmeticGaussianGeometry.lean), with different field and binder names.
