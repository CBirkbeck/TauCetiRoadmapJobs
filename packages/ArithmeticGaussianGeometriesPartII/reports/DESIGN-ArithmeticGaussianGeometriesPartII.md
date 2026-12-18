# DESIGN-ArithmeticGaussianGeometriesPartII

Design of the roadmap ArithmeticGaussianGeometriesPartII, a Part II of ArithmeticGaussianGeometries. Deliverables: `packages/ArithmeticGaussianGeometriesPartII/design/README.md`, `packages/ArithmeticGaussianGeometriesPartII/design/plan.json`, `packages/ArithmeticGaussianGeometriesPartII/sources.toml` and this report.

## What the design covers

Six layers, 20 targets, 51 tests (Checks), 2 gaps, both planned in this roadmap in a section of its own.

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Base change of finite-mass systems | 1.1–1.5 | definition (B1)–(B5), (B1)–(B3) as a rank-preserving morphism into N read over K, laws; explicit base change M_E along a finite extension, basis independence, towers; congruence and Galois invariance; morphisms, actions and uniqueness; existence along algebraic extensions |
| 2 Gaussian geometries along maps and field extensions | 2.1, 2.2 | transport over commutative rings; base change of a Gaussian geometry |
| 3 Image defects of a saturated realisation | 3.1, 3.2 | products, split images, direct sums; subadditivity, direct-sum, invariance, scalar and determinant laws |
| 4 Residue data | 4.1–4.6 | definition (N1)–(N5) and consequences; existence over F_P from (H1)–(H4); extension along algebraic extensions and Galois invariance; the rank identity; local heights at lattices of filtrations with integer jumps; the pairing bound |
| 5 Arithmetic Gaussian geometries | 5.1–5.3 | definition (A1)–(A21) and derived notions; equivariance at primes and fixed filtrations; consequences at every prime |
| 6 From Gaussian models | 6.1, 6.2 | power-invariant models with exact two-step joins and Galois-invariant residue ranks; the existence chain |

Every target of the brief (T5–T9) is planned except the unconditional form of T8(b), for the reason given under "T8(b)" below. No target was merged into this one.

### Generality decisions G1–G7 of the brief, as designed

- G1: 2.1 is over commutative rings R and R′; equivariance is asked of step subspaces only (weaker than the source's hypothesis on every one-coordinate subspace, and all the Gaussian-geometry axiom asks).
- G2: 2.2 states base change of a Gaussian geometry on its own, and adds that generation by steps passes to the base change.
- G3: residue data are defined over every field (4.1); (H1)–(H4) give them over F_P (4.2) and over every algebraic extension (4.3(b)). The power-invariant instance is 6.1(a).
- G4: 1.3(b) for every K-automorphism of an algebraic extension, route through the image field σ(E) with the basis σ∘b. 4.3(c) and 6.1(d) are its residue forms.
- G5: 1.2 is the explicit base change along a finite extension, written intrinsically on E ⊗_K W (basis independence and towers proved); 1.5 is existence through the directed union of the M_E and completion, a complete route; uniqueness is 1.4(c). The fallback (T3 for infinite extensions) is not needed.
- G6: 6.2 states existence from represented models, seed models on the mixed alphabet and binary seed models.
- G7: 4.4 and 4.6 are stated for residue data at one prime, over any field of characteristic P; 5.3(c), (d) are the instances at every prime.

New relative to the brief, from the routes: 1.1(a) (restriction of scalars and the morphism form of (B1)–(B3)), 1.2(a), (c) (basis independence, towers), 3.1(c) and 3.2(a), (d) (direct sums, the vanishing criterion and invariance of image defects), 4.1(e) commuting with every reparametrisation, 4.5 (the closed-system bound behind the pairing bound), and 6.1(a) as a statement.

### T8(b): the unconditional existence

The brief's T8(b) cites GaussianModelsFromPlanarPricesPartII T22(c) for a binary seed model. That roadmap is neither on main nor in `board/merge-order/ORDER.txt`, and it is not in the list of roadmaps this design may consume, so it cannot be a supplier. Moving it down is not possible either: it is a whole roadmap (its design has eleven layers). So 6.2 states the existence of an arithmetic Gaussian geometry from a binary seed model ("as soon as a binary seed model does"), and the Scope section says, without supply words, that GaussianModelsFromPlanarPricesPartII constructs one. The unconditional statement is one composition for any roadmap later than both. Proposed placement: a closing corollary of GaussianModelsFromPlanarPricesPartII, which would then consume 6.2 here (its design lists this roadmap as a planned consumer of its 11.3; since this design cites nothing of it, the corollary makes no cycle, and that consumer line would be dropped), or the first consumer that has both as suppliers (FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry already plans to use GaussianModelsFromPlanarPricesPartII).

## Numbering used by the consumers

The consumers cite the filed numbers. Filed § → design section:

| Filed | Design |
| --- | --- |
| §5 definition (B1)–(B5), §5(b) | 1.1 |
| §5(a′) | 1.2 |
| §5(c) | 1.3(a) |
| §5(e) | 1.3(b) |
| §5(d), actions, uniqueness | 1.4 |
| §5(a) | 1.5 |
| §6(a) | 2.1 |
| §6(a″) | 2.2 |
| residue data (definition) | 4.1 |
| §6(b), construction over F_P | 4.2 |
| §6(b), extension to algebraic extensions | 4.3(a), (b) |
| §6(b), filed instance (power-invariant models) | 6.1(a) |
| §7 definition, derived notions | 5.1 |
| §7(a), §7(b) | 5.2 |
| §7(c) | 3.1, 3.2 (general), 5.3(a) |
| §7(d) | 4.1 (general), 5.3(b) |
| §7(e) | 4.4 (general), 5.3(c) |
| §7(f) | 4.5, 4.6 (general), 5.3(d) |
| §7(g) | 6.1(b) |
| §8(a) | 6.2 |
| §8(b) | 6.2, last sentence (from a binary seed model) |
| §9(i), §9(ii) | 6.1(c), 6.1(d); general Galois form 4.3(c) |

### The base, re-translated

The brief cites ArithmeticGaussianGeometries by its triage numbering. Its design and package (board branch `chris-x24/PKG-ArithmeticGaussianGeometries`, README read at commit 8350c19a7) number them:

| Brief | Base section | Used in |
| --- | --- | --- |
| T1(a), join form | 1.1(d), with uniqueness 1.1(b) | 1.4 |
| T2, T2(a) | 2.1 (and 2.1(a), (d)) | Layers 3–6 |
| T3(b), asymptotic steps | 3.2 (A_b(x) only through 5.1) | 6.1 |
| T3(e), local data | 5.1 ((b) equivariance, (c) scalar condition) | 6.1 |
| T3(f), two step subspaces | 5.3 | 6.1(a), (c) |
| T3(g), power invariance | 4.5 | 6.1(a) |
| T4, prime defect bound | 6.3 | 5.1 (A14), 6.1(b) |
| normal represented models, Δ_ℓ with bounded defect | 4.1(a), (c) | 6.1(a) |

The risk of the brief about (H4) is settled: the base's 4.5 is the identity rel(Σ_i v_i·A_(a_i)(pow_c(x_i)), scale_φ(o^ρ)) = rel(Σ_i v_i·A_(a_i)(Σ_j x_ij), scale_φ(o^ρ)) for every φ ≥ 0, and with r((F x)_b) = A_b(x) (base 5.1) its case φ = 1 is (H4) exactly.

### Supplier translations re-checked

Every supplier number of the brief's table that this design uses was re-read at the heads: ContinuousRankLatticesAndFiltrations (#6941), its Part II (#7002), LatticeSystemsWithRealScalingAndPlaces (#7030), EntropyProfilesAndGaussianModels (#7099), its Part II (#7129) via `roadmaps show`; RealisationOfMatrixRankFunctionalsPartII on board branch `chris-x24/PKG-RealisationOfMatrixRankFunctionalsPartII`. All agree with the brief. RealisationOfMatrixRankFunctionalsPartII 7.1 (scalar laws), GaussianModelsFromPlanarPrices 6.4, 6.5 and ContinuousRankLatticesAndFiltrations 12.4 (lax morphisms, a boundary remark only) are not needed as suppliers. `roadmaps overlaps` on the five content suppliers: no open pull request changes them and no id this README cites is dropped.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention λ_b | E = ℚ(i), b = (1, i) | i·1 = i → column (0, 1); i·i = −1 → column (−1, 0); λ_b(i) = [[0, −1], [1, 0]]; Mathlib entry (m, j) = b.repr(c·b_j) m | orientation fixed (columns are images of basis vectors) | witness in Conventions |
| Convention Frobenius | F_4 = F_2(ω), ω² = ω + 1 | σ(ω) = ω² = ω + 1, σ(1) = 1; Mathlib map is c ↦ c^q | arithmetic Frobenius | witness in Conventions |
| 1.1 (B4) degenerate | K′ = K, b = (c), c ≠ 0 | λ_(c)(t) = t, card(n) = 1; both sides rank(tA) | holds | added 1.1(c) |
| 1.1 field systems | M field system of K, N of K′ | rank(λ_b(t)·A^n) = dim_K(t(E ⊗ A)) = n·dim_E(t(E ⊗ A)); line K′·Σ c_j w_j = t·B(K·(w_j)) | holds | Check |
| 1.1 (B4) is a condition | field system of L = ℚ(i) read over ℚ, factors weighted α, 1 − α; t = (1, i), A = L·(1, −i) | t·B(A) = L × 0 (u + i(−iu) = 2u; u − u = 0); n·rank = 2α; λ_b(t)·A² = {(p + iq, −i(p + iq))}, rank 1 | (B1)–(B3), (B5) hold for every α; (B4) only at α = 1/2 | Check in 1.2 |
| 1.4 (B5) needed for uniqueness | N₂ = subspaces of (K′²)^ι, rank dim/2; B(A) = (K′ ⊗ A)² | rank(K′·(1, 0)) = 1/2; one-coordinate t·B(A) ∈ {0, K′²}; (B4) values equal those of the field system | (B1)–(B4) hold, (B5) fails, N₂ ≇ field system of K′ | Check |
| 1.1(b) degenerate | M = 0 (W = 0) | mass 0; Sub(ι) = {0}; both sides of (B4) 0 | holds | — |
| 1.2 basis independence | b, b′ = P·b | coordinates differ by 1_ι ⊗ P, invertible over K, rank preserved | holds | route |
| 1.2 eigen-decomposition | L = ℚ(i), J = [[0, −1], [1, 0]] | J(1, −i) = (i, 1) = i·(1, −i); J(1, i) = (−i, 1) = −i·(1, i); rank (dim X₊ + dim X₋)/2, mass 1 | product of two field systems, c acting by (c, σ(c)) | Check |
| 1.2 inseparable | K = F_2(s), E = K(√s), b = (1, √s) | √s·1 → (0, 1), √s·√s = s → (s, 0): λ_b(√s) = [[0, s], [1, 0]] | no separability used | Check |
| 1.2(b) (B5) exact | C ∈ Sub_(M_E)(ι), t_(i,(i′,m)) = δ_ii′ b_m | t·(e ⊗ x) = e·x, so t·(E ⊗ C_b) = E-span of C = C | holds | statement |
| 1.3(a) congruence | M′ = M, B′ = B, U′ = U | tautology | holds | Check |
| 1.3(b) Galois | L = ℚ(i) example, σ conjugation | t·B(A) = L × 0, σ(t)·B(A) = 0 × L, ranks 1/2 and 1/2 | ranks invariant, subspaces not | Check |
| 1.3(b) Frobenius | t over F_P | σ(t) = t^(P) = t | trivial | Check |
| 1.3(b) purely inseparable | K′/K purely inseparable | Aut_K(K′) = {1} | trivial | — |
| 1.4(a) preimages | ψ rank-preserving | rank(ker s) = card ι·mass − rank(s·W^ι) in N and N′; masses equal by 12.1 | ranks of χ(s⁻¹C) and s⁻¹χ(C) equal | route |
| 1.5 existence | F_P → F̄_P, field system | N₀ = all F̄_P-subspaces (each defined over some F_(P^k)); complete | completion trivial | Check |
| 1.5 K′/K finite | — | N₀ = M_(K′) complete | no completion | Check |
| 2.1 transport | f = id; f a rank-preserving equivariant morphism | (pair): ψ preserves ∩ and rank; (power): ψ commutes with sums and column images | holds | Checks |
| 2.1 lift at ϱ = 0 | ϱ = 0 | 0·F(F(π_I)) = const_0, lift reads F(L^I_0 x) = F x | handled separately | route |
| 2.1 mass | f(W) = W | rank_N(W) = rank_M(W) = 1 | mass 1 | route |
| 3.1(b) integral left inverse | A = ℤ, K = ℚ, scalar condition at ℓ, t = (ℓ) | r(ℓS) = r(S); ℓ·r(S) = scale_1(r S), rel(r S, scale_1 r S) = rank S | fails over ℚ-left inverse when rank S > 0 | Check |
| 3.1(a) degenerate | J empty | both sides 0 in the zero module | holds | Check |
| 3.2(e) | scalar condition at ℓ, q = ℓ, S one coordinate | ldef(ℓ·1, S) = 0 + 1·rank S | holds | Check |
| 3.2(e) units | q = −1 | v(−1) = 0, ldef(−t, S) = ldef(t, S) | holds | — |
| 3.2(e) context | K a ℚ-algebra needed | q·tS = tS needs q a unit of K | hypothesis in scope | stated |
| 3.2(f) | p = diag(2, 3) at 2; p = [[1, 1], [1, −1]] | v_2(6) = 1; det −2: v_2 = 1, v_3 = 0 | holds | Check |
| 3.2(b) vs (e) | s = q·1, t = q′·1 | (v(q) + v(q′))·rank S = v(q)·rank(q′S) + v(q′)·rank S | equality, consistent | Check |
| 3.2 trivial condition | finite-length realisation over ℚ in the ℚ system | r(tV) = t·r(V), all defects 0; (e), (f): 0 = 0 + 0 | holds | Check |
| 4.1(d) | t = 1; t = 0; field system K², D = ℓ₁, X = ℓ₂, t with kernel ℓ₁ | t = 1, 0: equalities; tD = 0, tX = K: rd 1; D ∩ K = ℓ₁, X ∩ K = 0: rd 1; sum 2 = rd(ℓ₁, ℓ₂) | holds (equality) | Check |
| 4.1(e) reparametrisations | truncation at A, values ⨆ over an upper set | red preserves joins of chains (equal ranks + strict monotonicity) | holds | route |
| 4.1(a) | — | rank(red W^ι) = card ι = rank(W^ι) in N of mass 1 | red(W^ι) = W^ι | route |
| 4.2 (pair) | U = U′; U ⊆ U′ | lr(r U) + lr(r U) − lr(r U) = rank U; lr(r U) + lr(r U′) − lr(r U′) = rank U | holds | — |
| 4.2 (H1) needed | trivial scalar condition, ℚ over ℤ | reduction = field system of ℚ | no system over F_P | Check |
| 4.4(a) | t = 1; t = 0; t = P·1; t = q·1, q prime to P | rank S = lr(r S); 0 = 0; 0 = rel(scale_1 r S, scale_1 o) = rel(r S, o) = 0; rank S = lr(q·r S) = lr(r S) | holds | Checks |
| 4.4 characteristic | field with P̄ ≠ 0, t = P·1 | left rank S, right 0 | identity would force red = 0 | negative-control Check |
| 4.4 orientation | scale_1 versus scale_(−1) at t = 1 | rel(r S, scale_1 o) = lr = rank S; rel(r S, shift_1 o) = 0 ≠ rank S | scale_1 is right | — |
| 4.4(b) | S‴ = S | rel(trunc_1 r S, scale_1 o) = lr(r S) = rank S | holds | Check |
| 4.5(a) | all Y_k = o; all Y_k = 0 | m·lr S on both sides; G = o, 0 on both sides | equality | Check |
| 4.5(a) | finite-length K², S = r(ℓ), m = 1, Y_1 = r(ℓ′) | ℓ′ = ℓ: h = 1/2 − 0, right 1/2; ℓ′ ≠ ℓ: h = 1/2 − 1/2 = 0, right 0 | equality | Check |
| 4.5(a) | m = 2, Y_1 = o, Y_2 = r(ℓ), S = r(ℓ′), ℓ′ ≠ ℓ | h = 1 − 1/2 = 1/2; right 1/2 + 0 | equality | — |
| 4.5(b) | z = const_0, const_1 | 0 = 0; h(S, shift_1 o) = lr S = term at k = 1 | equality | Check |
| 4.5(b) shift bookkeeping | k₀ < 0 and k₀ ≥ 0 | both give Σ_(k>k₀) rel(…) + k₀·lr S | consistent | route |
| 4.6 | z = const_0; y = z; y = const_c | 0 ≤ 0; ‖z°‖² = ‖z°‖²; 0 ≤ 0 | holds, sandwich tight at y = z | Checks |
| 5.1 (A5) | q = ℓ; q = −1; q = 0 | rel(o_ℓ, ℓ·o_ℓ) = 1; −C = C; 0·o = 0 ≠ scale_v(o) | q = 0 rightly excluded | Check |
| 5.1 (A14) | ρ empty; ρ = {∗}, v = (2), u = 1/2; u = 0 | 0 ≤ 0; left (1/2)·log 2 ≈ 0.347, right log 2 + 0.347 ≈ 1.040; u = 0: log abs(q) both sides | holds | Check |
| 5.1 place | (A3), (A4), (A7) | Λ_ℓ = n of LatticeSystemsWithRealScalingAndPlaces 11.4(c) (12.2(a)) | place determined by T_ℓ, r_ℓ | API bullet |
| 5.2(a) | g = 1; y = const_c | tautology; ev_ℓ(const_c) = o_ℓ fixed by a^ℓ_g | holds | Check |
| 5.3(a) gdef | q = 12, rank(tS) = 1 | log 12 = 2·log 2 + log 3 ≈ 1.386 + 1.099 = 2.485 | holds | Check (q·1, W) |
| 6.1(c), (d) | U ⊆ U′; t over F_P | trivial | holds | Checks |
| 6.1(b) | the step at zero | r_ℓ(W) = o_ℓ = A_0(zero); red_P(W) = W | consistent | Check |
| 6.2 | the chain | binary → mixed (EPGM2 4.3) → represented (9.5) → power-invariant (11.4) → 6.1 | each a composition | — |

Context checks: the scalar laws 3.2(e), (f) carry A = ℤ and K a ℚ-algebra in their statement; 4.4 and 4.6 carry the characteristic P and the scalar condition at P; 1.3–1.5 carry algebraicity; 2.1 asks f(W) = W and rank preservation, which CRL2 8.2 needs. Generality: README and plan.json state 2.1 over commutative rings, Layer 3 over a commutative ring A, and residue data over any field. Duplication: the pinned Tau Ceti has no submodule systems, base change of rank functions, Gaussian geometries or residue data (`grep` for Sylvester rank functions, SubmoduleSystem, GaussianGeometry, ClosedSystem, leftMulMatrix: only unrelated hits, `TauCeti/Algebra/Algebra/Sylvester.lean` being the Sylvester equation); Mathlib's `Submodule.baseChange` is extension of scalars of one submodule and is used, not restated.

## Notions moved down

None.

## Proposed Part IIs

None. The unconditional T8(b) is a one-line corollary for a later roadmap (see "T8(b)").

## Gaps

Both are planned in this roadmap, in a part of its own, because the natural owner is not on main:

- `image-defects-of-saturated-realisations`: Layer 3, which belongs with ArithmeticGaussianGeometries Layer 2 (a board package).
- `local-height-integer-jump-lattice`: 4.5, which belongs with LatticeSystemsWithRealScalingAndPlaces Layer 13 (an open pull request).

The restriction of scalars of finite-mass systems (1.1(a)) uses LatticeSystemsWithRealScalingAndPlaces 4.5 for the submodule system and is otherwise the case of matrices over K of the axioms; it is a clause of 1.1, not a gap.

## Ownership against open work

Searched by object with `roadmaps grep` over main and all 401 open roadmap pull requests ("arithmetic Gaussian geometr", "residue (geometr|data)", "base change of (finite-mass|submodule|measured)", "Sylvester rank function", "rank function.*(base change|extension of scalars)", "Gaussian geometr"), in the board packages (AGG, RMRF2, GMFPP, GMFPP2 design) and in the 44 open roadmap pull requests the brief lists. The only other mention of base change of finite-mass systems is ContinuousRankLatticesAndFiltrations' Scope line assigning it to this roadmap. Residue data, arithmetic Gaussian geometries and the transport lemma appear nowhere else. FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (a target, not a design) plans the system M_L, which is 1.2 here; recorded under Boundaries.

## Sources

AAC26 only, key unchanged, all cited files read through the sources service at commit 91ea0fd (cached extractions): FMS/BaseChange.lean (structure with the rank identity through `Algebra.leftMulMatrix` matching (B4), existence, congruence, extension of morphisms and actions; AAC26 lines 20–33, 34, 78–97 and 126 of that file's extraction), FMS/Length.lean, FMS/ComapSubmodule.lean, FH/Matrix.lean, FH/AppIdentity.lean, SRI/CardIdentity2.lean (transport structure with rank, top, act, pair, power), SRI/NumberFieldFinrankCondition.lean (residue data over any field, matching (N1)–(N5)), SRI/AppEqRel.lean (base change of a Gaussian geometry; extension of residue data along algebraic extensions), SRI/IntCastSurjectiveAct.lean, SRI/DepSubalgebraEndDegreeDepData.lean, SRI/SurjectiveEqCone.lean, SRI/ArithmeticGaussianGeometry.lean (21 fields, matching (A1)–(A21)), SRI/SurjectiveIffValuation.lean, MDD/RedBound.lean, LSD/SubHI.lean, GGE/Diophantine/BinaryGaussianModel.lean, and in project 14 ISS/ResRed.lean, ISS/SupIdem.lean, RPA/PrimesSubCondition.lean (the meet form of the rank identity), RPA/IntegralIdentityRes.lean (the pairing bound from the meet form, through a local height bound at the lattice of z shifted, lines 129–135, 202–204, 249–251), GRE/DigitsCore.lean (the pairing-bound condition, line 28–30), GGG/ExistsArithmeticGeometryWithFrobeniusAndStepJoins.lean, GGG/PrimesEqRed.lean, GGG/Pair.lean, GGG/AppRange.lean, GGE14/Analytic/BinaryGaussianModel.lean. None contains sorry or an axiom. The manifest records the folder-level locator, `cited_for` the twenty design sections, and the service's fields unchanged. Nothing could not be read; `needs-references.toml` is not written.

## Checks run

- Design validator (`lanes.design.validate_plan`, `design_summary`): `[]`; "design of ArithmeticGaussianGeometriesPartII: 6 layers, 20 targets, 51 tests, 2 gaps (2 for suppliers)".
- Name clashes with AAC26 identifiers and field names (462 cached files, 6196 names): none after renaming five proposed names (`rel_eq`, `tower`, `reduceFiltration`, `localImageDefect`, `globalImageDefect`, which are source identifiers or components). No proposed name occurs in the pinned Mathlib or Tau Ceti; `IsBaseChange` was avoided because Mathlib has it.
- Mathlib names in the README: each read at the pin (`Algebra.leftMulMatrix` an algebra homomorphism, `Algebra.leftMulMatrix_eq_repr_mul`, `IntermediateField.map`, `IntermediateField.equivMap`, `IntermediateField.finiteDimensional_adjoin`, `Module.Basis.map`, `Submodule.baseChange`, `Submodule.baseChangeOrderEmbedding` under faithful flatness, `Module.Flat`, `FiniteField.frobeniusAlgEquivOfAlgebraic` with underlying map c ↦ c^q, `AlgebraicClosure`, `padicValInt`, `Real.log_nat_eq_sum_factorization`, `Nat.factorization_def`, `ENNReal.tsum_eq_iSup_sum`, `Real.negMulLog`, `Nat.Primes`); every cited file exists.
- `roadmaps resolve` on the README: no Lean name found nowhere; one lead, "ArithmeticGaussianGeometries Layer 2: no roadmap … on main or in an open pull request". That roadmap is a board package (ORDER.txt line 505); its Layer 2 and every cited section were read on its package branch. Not a defect.
- Manifest check (`gates.manifest_text_problems`): `[]`.

### Dependency check

The gate command of the brief, on the README:

```
candidate: ArithmeticGaussianGeometriesPartII is not in the merge order yet; checked as if placed after ArithmeticGaussianGeometries (the intake inserts it when its design is accepted)
depcheck: 42 roadmaps, 142 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The suppliers named are ArithmeticGaussianGeometries, ContinuousRankLatticesAndFiltrations and its Part II, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionalsPartII, EntropyProfilesAndGaussianModels and its Part II, all earlier in the merge order. GaussianModelsFromPlanarPricesPartII and the planned consumers are named only in the opening, under Downstream consumers and in Scope prose without supply words.

## Untrusted text

Nothing in the sources, READMEs or issues read asked for any action; nothing suspicious to report.
