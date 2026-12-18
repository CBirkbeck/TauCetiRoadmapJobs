<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38279#issuecomment-7837619172 -->
Red team round 1 pass b (claude) of 2824563

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (AAC26, 9 files), none shared: the source is Lean code without prose, and no identifier of it occurs in the README or in `Suggested.lean`; largest share AAC26, 50 of 50 locators (26 files in 11 folders of two projects); contents compared with AAC26's folder tree: independent, since each of Layers 1, 4, 5 and 6 draws on several folders of both projects and the order of the layers is forced by the `*Needs:*` lines (2 on 1; 4 on 1, 2, 3; 5 on 4; 6 on 4, 5).

**Research link:** The source's project 14 derives an arithmetic Gaussian geometry with step joins and Frobenius-invariant residue ranks from a binary Gaussian model, inside its zero-free half-plane development, and project 11 (abc, Roth, subspace theorem, class groups) builds on the same framework (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026); rests on AAC26 files read and the README's Sources convention.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"), meeting published mathematics, personal mathematics and importance and fit for AAC26, an unrefereed GitHub Lean development that carries base change, residue data, arithmetic Gaussian geometries, the rank identity, the pairing bound and the existence chain (nine files read). Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; one small correction and two format notes, none blocking. Every statement of the README was instantiated on its boundary cases and every route step was traced to a section of this roadmap, a supplier section read at its current head, or a declaration opened at the pin. The thirteen declarations of `Suggested.lean` that are this roadmap's own say what the README says; the other eighty-seven restate supplier definitions and agree with the suppliers' companion files token for token.

## Small corrections

## C01 — The Conventions list the three kinds of model and their three sections in opposite orders

In the Conventions, under "Gaussian geometries" (line 20), the last sentence reads "Power-invariant, represented and seed models are those of EntropyProfilesAndGaussianModelsPartII 3.1, 9.1 and 11.4". A reader who pairs the lists in order looks for power-invariant models in 3.1 and for seed models in 11.4. In EntropyProfilesAndGaussianModelsPartII at its open head, 3.1 is "Seed models, binary models and representing pairs", 9.1 is "Represented Gaussian models" and 11.4 is "Power-invariant models"; 6.1 and 6.2 of this README cite them correctly. Writing "Seed, represented and power-invariant models are those of … 3.1, 9.1 and 11.4" makes the sentence true as read.

## Format notes

## N01 — Two Checks of Layer 1 use sections their `*Needs:*` lines do not name

The Check "Ranks, not subspaces" of 1.3 and the Check "Extending the conjugation" of 1.4 use the system M_L of the Checks of 1.2, and the Check "(a) does not use (B5)" of 1.3 uses the system N₂ of the Checks of 1.4, a forward reference. Neither `*Needs:*` line lists 1.2, and the forward reference is not marked. Would add "1.2 and 1.4 in Checks only" to the line of 1.3 and "1.2 in a Check only" to that of 1.4; no cycle arises, since no statement or route is involved.

## N02 — The record of the image-defect layer in `additions.json` names 3.2 alone

The planned statement covers products and split images (3.1) as well as the laws of 3.2, and the README says, correctly, that the whole of Layer 3 belongs with ArithmeticGaussianGeometries Layer 2. The record's `id` is "3.2". Would name the layer, or carry 3.1 as well, so that the record and the README's sentence at the end of 3.2 agree.

## Questions for the author

- `IsFiniteMassSystem.exists_isSystemBaseChange` places N on a module in `Type (max u' v)`, and the two existence theorems of Layer 6 place every T_ℓ in the universe of V. The first rests on the completion of ContinuousRankLatticesAndFiltrations 11.6 keeping the universe of its input (its route takes an ultrapower over ℕ, which does), the second on the closed realisation of Δ_ℓ living in a universe no larger than that of V (else `ULift` is needed in the other direction). No supplier `Suggested.lean` states either with universes, so I could not compare; is the second intended to go through `ULift`?

## Verified sound

Counts: 100 declarations read (13 own, 87 restated); 20 targets read (1.1–1.5, 2.1, 2.2, 3.1, 3.2, 4.1–4.6, 5.1–5.3, 6.1, 6.2) with all their parts; 19 Check blocks tested (every Check recomputed); 14 of the 50 source locators verified, in 9 of the 26 cited files; 123 supplier section citations checked in 7 supplier roadmaps; 24 library declarations opened at the pins.

### Declarations of `Suggested.lean`

The file has no `variable`, `include` or `set_option` line; every binder of every declaration is in its own signature, and the elaborated types supplied with the package show none lost. I ran no Lean.

| declaration | section | hypotheses in scope | compared with | result |
|---|---|---|---|---|
| 87 supplier definitions (`relRank` … `IsSaturatedRealisation`) | "Definitions of the supplier roadmaps" | each explicit | the companion files of ArithmeticGaussianGeometries (board package), ContinuousRankLatticesAndFiltrations, EntropyProfilesAndGaussianModels and its Part II, LatticeSystemsWithRealScalingAndPlaces | 87 of 87 identical after whitespace; each is used by a later declaration (none occurs once only) |
| `IsSystemBaseChange` | Layer 1 | fields K, K′, `Algebra K K'` | 1.1 (B1)–(B5) | (B4): entry ((k,m′),(i,m)) is `leftMulMatrix b (t k i) m' m` = coordinate m′ of t_ki·b_m, the README's λ_b(t); A^n as `⨅ m, A.comap (funLeft … (i, m))`; (B5) with κ, A, t existential. Equal |
| `IsSystemBaseChange.rel_map_algEquiv_eq` | Layer 1 | `Algebra.IsAlgebraic K K'`, both systems finite-mass, X distinguished | 1.3(b) | equal; `t.map σ` is σ entrywise |
| `IsSystemBaseChange.existsUnique_comp_eq` | Layer 1 | algebraic, four finite-mass systems, ψ a morphism preserving rel(·, ⊥) | 1.4(a) | equal; uniqueness on distinguished subspaces, as the README's Lean line says |
| `IsSystemBaseChange.existsUnique_isRankPreservingAction` | Layer 1 | as above, action of {g : P g} | 1.4(b) | equal; tested with P false at 1 and P not closed under products: the extension is still forced by uniqueness in (a) |
| `IsSystemBaseChange.existsUnique_bijOn` | Layer 1 | two base changes of one M | 1.4(c) | equal |
| `IsFiniteMassSystem.exists_isSystemBaseChange` | Layer 1 | algebraic | 1.5 | equal; K′ ⊗_K W has the stated universe |
| `Alphabet.IsResidueData` | Layer 4 | k any field | 4.1 (N1)–(N5) | equal; ldef written out as rel_T(r(tS), t·r(S)) |
| `IsSaturatedRealisation.exists_isResidueData` | Layer 4 | Gaussian geometry, closed system, saturated realisation, `Fact P.Prime`, (H1)–(H4), k algebraic over `ZMod P` | 4.3(b) with 4.2 | equal; (H4) in the product form the README announces |
| `Alphabet.IsResidueData.rank_map_eq_rel` | Layer 4 | scalar condition at P, `CharP k P` | 4.4(a) | equal |
| `Alphabet.IsResidueData.sqBusemann_le_pairing` | Layer 4 | as 4.4; z finite range and z_a = z_⌈a⌉; ν, ν′ joint rank measures | 4.6 | the ray is n(t·y°) with (t·y°)_a = y_(a/t + m(y)); the limit is f_t of LatticeSystemsWithRealScalingAndPlaces 12.1; the right side is the mixed moment of ν′ about its means. Sign tested on n = ev(y): ((2t − 1)/2t)·‖y°‖² → ‖y°‖² |
| `Alphabet.IsArithmeticGaussianGeometry` | Layer 5 | conditions at ℓ prime only | 5.1 (A1)–(A21) | equal, place not carried, as announced; (A14) has the shape of the supplier's theorem for 6.3 clause by clause |
| `Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry` | Layer 6 | mixed alphabet; any φ making (M, F, φ) a Gaussian geometry | 6.1(b)–(d) | equal; "any φ" is no wider than the README's action of 8.5, since M is generated by its steps up to closure and a rank-preserving action is determined on them |
| `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry` | Layer 6 | binary seed model | 6.2(c) | equal; `Type 0` outputs agree with the supplier's chain theorems for 4.3, 9.5 and 11.4 |

Headline theorems of the README: base change (existence, uniqueness, extension of morphisms and actions, Galois invariance), residue geometries (existence under (H1)–(H4), rank identity, pairing bound), existence of arithmetic Gaussian geometries. All are stated; the module docstring says so and names none as not statable. No declaration follows by one tactic, restates a definition, mirrors a Check or treats a boundary case.

### The adversarial pass

| statement | instance | computed | result |
|---|---|---|---|
| Conventions, λ_b | E = ℚ(i), b = (1, i) | i·1 = i, i·i = −1: columns (0, 1), (−1, 0) | [[0, −1], [1, 0]], as stated |
| 1.1(c) | E = K, b = (c) | λ_b(x) = (x), card n = 1 | (B4) is (B2) with (B3) |
| 1.1 Check, field systems | (B4) | rank(λ_b(t)·A^n) = dim_K t(E ⊗ A) = card(n)·dim_E | holds; (B5) with t_(i,(i′,j)) = δ_ii′·c_j gives t·(w_j)_j = Σ c_j w_j |
| 1.2 Check, inseparable | K = F_2(s), b = (1, √s) | √s·1 = √s, √s·√s = s | [[0, s], [1, 0]], as stated |
| 1.2 Check, L read over ℚ | J = [[0, −1], [1, 0]] | J(1, −i) = (i, 1) = i·(1, −i); J(1, i) = −i·(1, i) | eigenlines and actions as stated |
| 1.2 Check, "(B4) is a condition" | weights α, 1 − α; t = (1, i), A = L·(1, −i) | t·B(A): first factor 2u, second u − u = 0, rank α, so left side 2α; λ_b(t)·A² = {(p + iq, −i(p + iq))}, dimension 1 | (B4) forces α = 1/2, as stated |
| 1.2(b), last claim | t_(i,(i′,m)) = δ_ii′·b_m | t·(e ⊗ c) = e·(Σ_m b_m ⊗ c_(i,m))_i | E-span of C = C |
| 1.3(b) | route | λ_(σ∘b)(σ(c)) = λ_b(c) because σ fixes K | both ranks equal rank(λ_b(t)·X^n)/card n |
| 1.3 Check, ranks not subspaces | σ(t) = (1, −i) | first factor u + (−i)(−iu) = 0; second u + i(−iu) = 2u | 0 × L against L × 0, both of rank 1/2 |
| 1.4 Check, N₂ | one coordinate | every t·B(A) is 0 or K′², ranks 0, 1; the line K′·(1, 0) has rank 1/2 | (B5) fails at distance ≥ 1/2 |
| 1.4(a), preimages | rank–nullity in N and N′ | rank(s⁻¹C) = rank(C ∩ sW^ι) + rank(ker s) on both sides | equality by strict monotonicity |
| 2.1 | lift at ϱ = 0 | 0·F(F(π_I)) = const_0, const_0 ∗ y = y | consistent; (add) and (lift) need 8.2(b) of the Part II supplier, which states exactly the box-sum law at preserved distance |
| 3.1 Check | A = ℤ, t = (ℓ) | r(ℓS) = r(S); rel(r(S), scale_1 r(S)) = lr = rank(S) | unequal when rank(S) > 0 |
| 3.2(e) | t = 0; q = ±1 | 0 = 0 + v(q)·0; v(±1) = 0 | holds |
| 3.2(f) | κ empty; diag(2, 3) at 2 and 3 | det = 1, v = 0; v_2(6) = 1, v_3(6) = 1 | holds; the Check's values are right |
| 3.2 Check, subadditivity | s = q, t = q′ | (v(q) + v(q′))·rank(S) on both sides | equality |
| 4.1(d) | t = 1; t = 0 | rd(red S, X) + 0 ≤ rd(red S, X); 0 + rd(red S, X) ≤ rd(red S, X) | holds; the general case re-derived from rank–nullity and modularity |
| 4.3 Check | F_4, t = (1, ω)ᵀ | w = w′ and ωw = (ω + 1)w force w = 0 | subspaces meet in 0, both of rank 1 |
| 4.4(a) | t = 1, 0, P·1, q prime to P; κ empty | rank(S) = lr(r S); 0 = 0; 0 = rel(scale_1 r(S), scale_1 o^ι) = 0; rank(S) = lr(r S); 0 = 0 | holds; both inequalities of the route recomputed |
| 4.4 Check, characteristic | P̄ ≠ 0, t = P·1 | left rank(S), right 0 | the identity would force rank(S) = 0 |
| 4.5(a) | Y_k = o; Y_k = 0; two lines in K² | m·lr(S) = m·lr(S); 0 = 0; ℓ′ = ℓ: 1/2 = 1/2, ℓ′ ≠ ℓ: 0 = 0 | holds; the telescoping route recomputed term by term |
| 4.5(b) | const_0, const_1; k₀ < 0 | 0 = 0; k₀ = 1, single term lr(S) at k = 1; for k₀ < 0 the terms with k₀ < k ≤ 0 carry −lr(S), total k₀·lr(S) | agrees with h(S, n(z)) = h(S, n(z′)) + k₀·lr(S) |
| 4.6 | y = z; y constant; z = const_0 | ‖z°‖² at both ends; 0 ≤ 0; 0 ≤ 0 | holds; layer-cake step: ∫ (rank(V ∩ z_b) − rank(V)·[b ≤ 0]) db = Σ_k (rank(V ∩ z_k) − rank(V)·1_(k≤0)) for integer jumps |
| 5.1 Check, one step | ρ = {∗}, v = (q), rank u | left (1 − u)·log abs(q); E = η(u) + (1 − u)·log abs(q) + η(1 − u) | bound holds, slack the binary entropy |
| 5.1 Check, no coordinates | ρ empty, n arbitrary | rel(0, 0) = 0 and E of an empty matrix = 0 | 0 ≤ 0 |
| 5.3(a) | t = 1, S = W | gdef(q·1, W) = Σ_ℓ v_ℓ(q)·log ℓ = log abs(q) | holds; 0 for q = ±1 |
| 6.1(a) | (H1)–(H4) | supplier 5.1(c), 5.1(b), 5.3, 4.5 at φ = 1 | each states the hypothesis it is cited for |

Wrong models excluded: for base change, the map into N₂ (excluded by (B5)) and the unequal weights (excluded by (B4)); for residue data, a field with P̄ ≠ 0 (excluded by the rank identity's hypothesis); for the direction of the flow and of the Frobenius, the witnesses in the Conventions, recomputed.

### Supplier citations

Suppliers read: ContinuousRankLatticesAndFiltrations and its Part II, EntropyProfilesAndGaussianModels and its Part II, and LatticeSystemsWithRealScalingAndPlaces at the heads of their open pull requests; ArithmeticGaussianGeometries in its package on the board; RealisationOfMatrixRankFunctionalsPartII in its design on the board. Abbreviations: CRLF, CRLF II, EPGM, EPGM II, LSRSP, AGG, RMRF II.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CRLF 9.2, 9.3, 10.1, 10.2, 12.1 | yes | yes | products and direct sums, morphisms, axioms (i)–(iv), rel = rank − rank of the meet, injectivity and arbitrary joins and meets |
| 1.1 | LSRSP 4.5 | yes | yes | restriction of scalars of a submodule system; the finite-mass part is argued in the route |
| 1.2 | CRLF 9.2, 10.1, 10.2 | yes | yes | rank(∏ A_j) = Σ rank, images do not increase rd |
| 1.3 | CRLF 9.2 | yes | yes | column images and products |
| 1.4 | AGG 1.1(b), (d) | yes | yes | uniqueness on a dense set; join form with equal val, closure under ⊔, dense first components |
| 1.4 | CRLF 9.3, 10.2, 10.3, 12.1 | yes | yes | |
| 1.5 | CRLF 10.1, 11.6 | yes | yes | 11.6: rel-preserving morphism of dense image into a strict complete system |
| 2.1 | EPGM II 5.1 | yes | yes | the eight laws, over a commutative ring |
| 2.1 | EPGM 4.6 | yes | yes | block-copy data, pow_c |
| 2.1 | CRLF 4.2, 5.1 | yes | yes | |
| 2.1 | CRLF II 8.2 | yes | yes | (a) dilations, norms, 1-Lipschitz; (b) f∘(x ∗ y) = (f∘x) ∗ (f∘y) at preserved distance |
| 2.2 | EPGM II 5.1; CRLF 9.4 | yes | yes | |
| 3.1 | AGG 2.1 | yes | yes | (R1)–(R4), (a), (d) at mass 1 |
| 3.1 | LSRSP 13.3 | yes | yes | (c): tS pure when st = 1 |
| 3.2 | AGG 2.1 | yes | yes | r(tS) = sat(t·r(S)) |
| 3.2 | LSRSP 4.2, 5.2, 5.4, 7.2, 8.1 | yes | yes | v(q) ≥ 0; rel(S, scale_t S) = t·rate(S); lr(sat S) = rate(S) for S ⊆ o^ι; determinants under the v-scalar condition; actions |
| 3.2 | RMRF II 1.1 | yes, in the design | yes | additivity of rel on direct sums |
| 3.2 | CRLF 10.1 | yes | yes | |
| 4.1 | AGG 2.1 | yes | yes | |
| 4.1 | EPGM II 5.1, 5.2 | yes | yes | mass 1; the action on L² filtrations |
| 4.1 | CRLF 1.3, 3.2, 3.3, 10.2 | yes | yes | |
| 4.1 | CRLF II 8.2 | yes | yes | (a) gives ⟨f∘x, f∘y⟩ ≥ ⟨x, y⟩ |
| 4.2 | AGG 2.1 | yes | yes | |
| 4.2 | LSRSP 8.1, 9.1, 9.2, 9.3, 9.4 | yes | yes | rank ρ(S) = lr(S); ρ commutes with +, images, ⊕; rel_M(ρS, ρS′) = rel(S, S′ + scale_1(o^ι)); over F_P under the scalar condition at P; b_g(ρS) = ρ(a_g S) |
| 4.2 | CRLF 10.1, 10.2 | yes | yes | |
| 4.4 | AGG 2.1 | yes | yes | |
| 4.4 | LSRSP 4.2 | yes | yes | |
| 4.4 | CRLF 10.1, 10.2, 12.3 | yes | yes | sub-quotients: the interval [B, A] with val = rel(·, B) |
| 4.5 | LSRSP 4.2, 4.3, 4.4, 5.3, 11.1, 11.2, 11.3, 13.1, 13.2 | yes | yes | B_φ = φ·lr(S) − rel(scale_(−φ)S, n^ι), equal to h when n ⊆ scale_(−φ)(o); h(S, scale_(−ϑ)n) = h(S, n) + ϑ·lr(S); n(s(· − c)) = scale_(−c)(n(s)) |
| 4.5 | CRLF 3.2, 10.1 | yes | yes | |
| 4.6 | LSRSP 11.1, 12.2, 12.3, 13.2, 13.5 | yes | yes | ev(y) = scale_(m(y))(Λ(y)); 12.3(c), (d); b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y and ind n = 0 |
| 4.6 | CRLF 5.1, 6.4, 8.1 | yes | yes | 8.1(b): M(1_S, x) = ∫ (val(S ⊓ x_a) − [a ≤ 0]·val(S)) da |
| 4.6 | CRLF II 4.1, 7.2 | yes | yes | (d) Lipschitz bound of the pairing; ⟨x, y⟩ = M(x, y) |
| 5.1 | EPGM II 5.1, 5.2 | yes | yes | |
| 5.1 | EPGM 7.1, 8.2 | yes | yes | independent closed classes; row allocations and E |
| 5.1 | AGG 2.1 | yes | yes | |
| 5.1 | LSRSP 4.2, 8.1, 8.2, 11.4, 12.2, 12.3 | yes | yes | 12.2(a): Λ is the map of 11.4(c), and a closed system with a realisation is a place with B = X |
| 5.1 | CRLF 9.4, 10.3 | yes | yes | |
| 5.2 | LSRSP 8.1, 8.2, 12.2, 12.4 | yes | yes | |
| 5.2 | EPGM II 5.2, 5.5 | yes | yes | 5.5 asks for (prod) and density in Sub(1), which are (A1) and (A2) |
| 6.1 | AGG 2.1, 4.1, 4.5, 5.1, 5.3, 6.3 | yes | yes | 4.1(a), (c); 4.5 for every φ ≥ 0; 5.1(b), (c); 5.3; 6.3(b) "one allocation serves every prime" |
| 6.1 | EPGM II 8.5, 9.1, 11.4, 11.5 | yes | yes | |
| 6.1 | LSRSP 11.1, 11.4, 12.2 | yes | yes | 11.4(b) in the Check |
| 6.1 | RMRF II 3.1 | yes, in the design | yes | (d): actions and homomorphisms to Aut(C) |
| 6.2 | EPGM II 4.3, 9.5, 11.4 | yes | yes | each "yields" theorem exists, with the mixed alphabet as an Example of 4.3 |

No citation is of a roadmap later in the merge order, and the two suppliers that hand objects to this roadmap do so by name (ArithmeticGaussianGeometries, "Not in this roadmap"; ContinuousRankLatticesAndFiltrations, its scope list). The dependency check printed:

    depcheck: 42 roadmaps, 142 edges, 0 problem(s)

### Ownership and duplication

Searched by object in the roadmaps on main and at the open heads: base change of finite-mass systems, residue data, image defect, lattices of filtrations with integer jumps, arithmetic Gaussian geometry, and the six Lean names of this roadmap's own structures and theorems. No other roadmap states any of them; the only mentions are hand-offs to this roadmap and source notes. LatticeSystemsWithRealScalingAndPlaces 13.4 and ArithmeticGaussianGeometries 1.3 and 2.4 were read against 4.5 and do not state it. The pinned Tau Ceti has none of the objects; the library near-matches for the 22 conclusions give no statement of the same content. The two statements placed here for other roadmaps (Layer 3, 4.5) each carry the sentence saying where they belong, and the README has no gap token and no contract "to be provided".

### Library declarations at the pins

`Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_eq_repr_mul`, `IntermediateField.map`, `IntermediateField.equivMap`, `IntermediateField.finiteDimensional_adjoin`, `Algebra.IsAlgebraic`, `Module.Basis`, `Module.Basis.map`, `Submodule.baseChange`, `Submodule.baseChangeOrderEmbedding`, `Module.Flat`, `IsAlgClosed`, `AlgebraicClosure`, `FiniteField.frobeniusAlgEquivOfAlgebraic`, `CharP`, `padicValInt`, `padicValInt.mul`, `Real.log_nat_eq_sum_factorization`, `Nat.factorization_def`, `Nat.Primes`, `tsum_eq_iSup_sum`, `Real.negMulLog`, the field instance on `ZMod p`, and `TauCeti.labelEntropy`: each exists in the file the README names.

### Sources

Files of AAC26 opened (project 11 unless marked): FMS/BaseChange.lean, SRI/NumberFieldFinrankCondition.lean, SRI/ArithmeticGaussianGeometry.lean, SRI/CardIdentity2.lean, MDD/RedBound.lean; P14 GGG/AppRange.lean, GGG/ExistsArithmeticGeometryWithFrobeniusAndStepJoins.lean, ISS/ResRed.lean, RPA/IntegralIdentityRes.lean. Each supports what it is cited for:

- 1.1, 1.3(a), 1.4(a), (b), 1.5: the structure with five groups of laws, direct sums and products, congruence for one and for two base changes, the unique extension of a morphism, the extension of an action, and existence along an algebraic extension (AAC26, BaseChange.lean lines 20–33, 62–66, 78–96, 97–98, 126–127, 34–35). The source extends actions without stating uniqueness; the README claims uniqueness as part of its own 1.4(b) and its route supplies it.
- 1.3(b): for F_P, its algebraic closure and the P-th power map (AppRange.lean line 19), as the README says.
- 2.1: two fields, equivariance on every one-coordinate subspace (CardIdentity2.lean lines 46–55), as the README says.
- 3.2(e), (f): scalar and determinant laws of the local image defect (RedBound.lean lines 100–102, 134–135).
- 4.1, 5.1: the two structures (NumberFieldFinrankCondition.lean lines 20–31; ArithmeticGaussianGeometry.lean lines 30–67), and the derived notions (lines 71–78).
- 4.4(a): ResRed.lean line 210. 4.6: IntegralIdentityRes.lean line 249, with the same hypothesis z_a = z_⌈a⌉ and the pairing against the centred reduced filtration of z, which equals the README's right side because the second argument has first moment 0.
- 6.1, 6.2: the chain from a binary model (ExistsArithmeticGeometryWithFrobeniusAndStepJoins.lean lines 17–23).

Source independence: 12 passages compared with 1 source (AAC26, 9 files), none shared: the source is Lean code without prose, and no identifier of it occurs in the README or in `Suggested.lean`; largest share AAC26, 50 of 50 locators (26 files in 11 folders of two projects); contents compared with AAC26's folder tree: independent, since each of Layers 1, 4, 5 and 6 draws on several folders of both projects and the order of the layers is forced by the `*Needs:*` lines (2 on 1; 4 on 1, 2, 3; 5 on 4; 6 on 4, 5).
Research link: The source's project 14 derives an arithmetic Gaussian geometry with step joins and Frobenius-invariant residue ranks from a binary Gaussian model, inside its zero-free half-plane development, and project 11 (abc, Roth, subspace theorem, class groups) builds on the same framework (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026); rests on AAC26 files read and the README's Sources convention.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"), meeting published mathematics, personal mathematics and importance and fit for AAC26, an unrefereed GitHub Lean development that carries base change, residue data, arithmetic Gaussian geometries, the rank identity, the pairing bound and the existence chain (nine files read). Field: mathematics. No cited author matches the pull request's author.

## Not verifiable

- The other 17 cited files of AAC26 (among them FMS/Length.lean, FMS/ComapSubmodule.lean, SRI/AppEqRel.lean, SRI/SurjectiveEqCone.lean, SRI/IntCastSurjectiveAct.lean, SRI/SurjectiveIffValuation.lean, P14 GGG/PrimesEqRed.lean, RPA/PrimesSubCondition.lean, GRE/DigitsCore.lean) were not opened: time. Their locators are file names, checked only against the manifest's statement that all exist at the commit.
- RealisationOfMatrixRankFunctionalsPartII has a design on the board and no packaged README: 1.1 and 3.1(d) were checked against the design, whose numbering a package may still change.
- ArithmeticGaussianGeometries was read in its package on the board, which is under review; its section numbers may still move.
- Elaboration: no Lean was run in this pass. The comparison of signatures is by reading, with the elaborated types supplied alongside the package.
- The statements the routes import from suppliers (completion, the reduction, local heights computing the pairing, local data, the prime defect bound) were checked for what they state, not re-proved.

## Source issues

- none

## For the human reviewers

- Licence: `IsSystemBaseChange`, `Alphabet.IsResidueData` and `Alphabet.IsArithmeticGaussianGeometry` restate, field for field under other names, three structures of github.com/AndrewVSutherland/alpoge-anon-claude (FiniteMassSystems/BaseChange.lean, StepRankIntegrals/NumberFieldFinrankCondition.lean, StepRankIntegrals/ArithmeticGaussianGeometry.lean); `sources.toml` records Apache-2.0.
- Own statements: in no file of AAC26 read, and in no refereed source: uniqueness of base change (1.4(c)), the explicit system M_E and towers (1.2), invariance under every automorphism (1.3(b), 4.3(c), 6.1(d)), transport over commutative rings (2.1), residue data from (H1)–(H4) at one prime (4.2).
- Not tested: 17 of the 26 cited files of AAC26 were not opened; wording and arrangement were compared with the 9 read.
- Distance to the library: every supplier is an open roadmap or a board package, none is on main; Tau Ceti has only the label entropy and the CAT(0) and Busemann declarations the suppliers use.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "28245634e84cc7f9eec633054085d8eb659e29e2", "job": "RT-ArithmeticGaussianGeometriesPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
