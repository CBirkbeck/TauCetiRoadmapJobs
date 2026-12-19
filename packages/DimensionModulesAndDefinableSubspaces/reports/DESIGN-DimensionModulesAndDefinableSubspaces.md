# DESIGN-DimensionModulesAndDefinableSubspaces

## What the design covers

The design is in `packages/DimensionModulesAndDefinableSubspaces/design/README.md`, with the same plan as data in `design/plan.json`. It has 8 layers, 32 targets (one per section), 84 tests and no gap. There is no parent. The worker's validator (`lanes.design.validate_plan`) returns no problem, and `design_summary` gives "design of DimensionModulesAndDefinableSubspaces: 8 layers, 32 targets, 84 tests, 0 gaps".

- **Layer 1, submodule calculi (1.1–1.3).** The axioms (P0)–(P6); preorder, monotonicity, the universal-property rules and their invariance up to equivalence (1.1); the pseudometric, the contraction of the two operations and completeness (1.2); existence of products (1.3).
- **Layer 2, strict calculi and the module of points (2.1–2.4).** Strictness and covers, with the splitting of sums on a cover (2.1); chains of covers, the filter of almost all chains and almost-all induction (2.2); compatible families, compatible choice, null families, W and points (2.3); the representation theorem, in existence form for the Lean file (2.4).
- **Layer 3, subspaces and the rules of calculation (3.1–3.5).** The modular lattice of subspaces (3.1); products (3.2); rules (3.3); least and greatest subspaces from arity one, images, kernels and preimages with their identities (3.4); three block identities (3.5).
- **Layer 4, relative values (4.1–4.6).** rel and the metric, with the characterisation "real-valued lattice ⇔ complete" (4.1); the relative codimension bound and the exchange inequality (4.2); the codimension count with a well-founded relation (4.3); products (4.4); meets of preimages (4.5); the mass formula and the dimension formulas relative to ⊥ (4.6).
- **Layer 5, the bridge to measured systems (5.1–5.3).** The submodule system of points (5.1); the measured system of a strict calculus with ⊥, ⊤ (5.2); the strict calculus of a strict measured system of finite mass (5.3).
- **Layer 6, dimension modules (6.1–6.2).** Definition, reductions of (R1) and (R4) to arity one, the dimension formulas, the zero ring (6.1); dimension modules = finite-mass systems of mass 1, and consequences through ContinuousRankLatticesAndFiltrations (6.2).
- **Layer 7, maps along a ring map (7.1–7.4).** Lax maps (7.1); reductions along σ (7.2); exact maps (7.3); maps between calculi with ⊥, ⊤, with the mass condition and the comparison with lax and rank-preserving morphisms (7.4).
- **Layer 8, labelled formulas (8.1–8.5).** Formulas (8.1); values (8.2); definable subspaces (8.3); exact maps and definability (8.4); clearing denominators over a localisation (8.5).

### Filed sections → design sections

The consumers cite the filed §§1–7 (F1–F7) of the target. "Imported" marks what a supplier states and the design cites. CRLF is ContinuousRankLatticesAndFiltrations, RMRF RealisationOfMatrixRankFunctionals.

| Filed item | Design |
| --- | --- |
| F1 definition, (P0)–(P6) | 1.1 |
| F1(a) | 1.1(a)–(c) |
| F1(b), (c) | 1.2(a)–(c) |
| F1(d) | 1.3 |
| F2 strict calculi | 2.1 |
| F2 covers, (L1), (L2) | 2.1(a), (b) |
| F2 chains, almost all chains, almost-all induction | 2.2 |
| F2 compatible families, compatible choice, lying in, null families, W, points, (L4), (L5) | 2.3 |
| F2 theorem (a)–(e) | 2.4 |
| F3(a) | 3.1 |
| F3(b) | 3.2 (constructions with ⊥ also CRLF 9.2, identified in 5.1) |
| F3(c) | 1.1(c)–(d) (every calculus) and 3.3 (equalities) |
| F3(d) | 3.4 (⊥, ⊤ from arity one); submodule system: 5.1 with CRLF 9.1 |
| F3(e) | 3.5 |
| F4(a) | 4.1(a)–(c); "ML §§2–3" stated here for the subspace lattice (see "Notions moved down") |
| F4(b) | 4.2(a) |
| F4(c) | 4.3 (well-founded relation) |
| F4(d) | 4.4 |
| F4(e) | 4.5 |
| F5 definition, (R1)–(R4) | 6.1 |
| F5(a) | 6.1(b) (bounds, extremes) and 6.2 (complete lattice: imported, CRLF 10.3 and 1.3) |
| F5(b) | 4.6(c), read in 6.1(b) |
| F5(c) | 4.6(b), read in 6.1(b) |
| F5(d) | 4.6(d), read in 6.1(b) |
| F5(e) | 4.6(e), read in 6.1(b) |
| F5(f) | 4.2(b) (every strict calculus), read in 6.1(b) |
| F5(g) | 6.1(c) |
| F6 lax maps, (a) | 7.1 |
| F6 reductions, (b) | 7.2 |
| F6 exact maps, monoid, (c), equivariance | 7.3 |
| F6(d) | 7.4(a), (b) |
| F6 between dimension modules over R with σ = id | 7.4(c): imported, CRLF 12.4(a) and 12.1 |
| F7 formulas, box, relabelling, the two formulas | 8.1 |
| F7 values, (a) | 8.2(a), (c); with σ = id in a submodule system: imported, RMRF 2.3 (Check of 8.2) |
| F7 definable subspaces, (c) first sentence | 8.3(a); also imported through 8.3(b), CRLF 9.4 |
| F7(b) | 8.4(a) (every exact map) |
| F7(c) transport | 8.4(b) |
| F7(d) | 8.5 (over a localisation) |
| "ML §2", "ML §3" | 4.1(b)–(d), for the subspace lattice |
| "ML §4" | 4.1(e) with CRLF 1.1 and 1.3; 6.2 with CRLF 10.3 and 1.3(d) |

The triage brief's own numbers map as follows: T1 → 1.1–1.3; T2 → 2.1–2.4; T3 → 3.1–3.5 and 5.1; T4 → 4.1–4.5; T5 → 4.6, 6.1 and 6.2 (with 5.2–5.3); T6 → 7.1–7.4; T7 → 8.1–8.5.

### Decisions beyond the triage brief

- **ContinuousRankLatticesAndFiltrationsPartIII is not a supplier.** The brief named it (as CRLF3) for "ML §§2–4". It is a board design whose review asked for changes, and it is not in the merge order. The brief's list of consumable roadmaps does not contain it. So the design states what it needs of ML §§2–3 for the subspace lattice of a strict calculus (4.1(a)–(d)), and reaches ML §4 through ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 (4.1(e)) and §10.3 (6.2). The brief's risk item foresaw this route.
- **Layer 5 is the bridge of G1, made into three sections.** 5.1 is the submodule system (T3(d)); 5.2 the measured system, with completeness in both directions; 5.3 the converse construction. The converse direction of completeness (calculus complete ⇒ CRLF-complete) is proved in 5.2(b) from the triangle inequality of rel, which ContinuousRankLatticesAndFiltrations §10.1 states for every measured system. 5.3(a) proves rank(W^ι) = #ι·rank(W) from rank–nullity, which §10.2 there states in every measured system, because the card formula there is stated for finite-mass systems only.
- **The mass formula (4.6(a)) is new.** In a strict calculus with ⊥ and ⊤, val ⊤_ι − val ⊥_ι = #ι·m. With it, (R4) in arity one suffices once (R3) holds in every arity (6.1(a)). G1's remark that values are fixed only up to a constant per arity is 5.2(c), and a Check of 6.1 shows that (R3) cannot be asked in arity one alone.
- **Dimension formulas relative to ⊥ (4.6).** F5(b)–(e) hold in every strict calculus with ⊥ and ⊤ for val₀ = val − val ⊥ and mass m. Their routes never use completeness. 6.1(b) reads them for dimension modules. This is the generality that the Part II triage (its G3) asks of the base.
- **F5(f) holds in every strict calculus** (4.2(b)): its route uses only (P5) and (P6), and both sides are unchanged by constants per arity.
- **2.2–2.3 hold in every calculus.** Strictness enters only in 2.1(b) and in 2.4(c), (e). The two-object calculus then shows that 2.4(c) needs strictness.
- **4.1(e) is new.** The subspaces of arity ι form a real-valued lattice in the sense of ContinuousRankLatticesAndFiltrations §1.1 exactly when the calculus is complete in arity ι. This is what lets strict calculi without ⊥ or ⊤ (lattice systems at a place, Part II completions) use the directed-join theory of that roadmap's §1.3. The dyadic calculus is the incomplete counterexample.
- **Exact maps are injective isometries (7.3(b)).** This is the calculus form of the injectivity in ContinuousRankLatticesAndFiltrations §12.1.
- **The condition in F6(d) is equal mass (7.4(a)).** Reductions between calculi with ⊥, ⊤ satisfy m_M ≤ m_N, and the inclusions for images and preimages hold always. Equal masses give r⊥ = ⊥ and r⊤ = ⊤, and with them the inclusion for kernels. G4's example A ↦ A × K^ι goes from mass 1 to mass 2. 7.4(b) splits F6(d)'s clause on exact maps: φ⊥ = ⊥ gives images and kernels, and φ⊤ = ⊤ adds preimages.
- **G4 confirmed** (8.4(a)); the route needs only ⊥ in both calculi. **G3 confirmed** (8.5); values need only ⊥, definability needs ⊥ and ⊤. **G5 confirmed** (3.4(a)).
- **Two comparison Checks.** The lattices of a lattice system (LatticeSystemsWithRealScalingAndPlaces §§3.1–3.2) form a strict calculus (Check of 2.1). In a dimension module, t ↦ dim(t⊤) is a Sylvester matrix rank function (Li21, Definition 2.2; Check of 6.1). The Sylvester check replaces the brief's comparison with Li21 Definitions 2.1–2.2 and Theorem 2.4. Definition 3.1 there, a bivariant function on pairs of modules, is not cited, as rel is not an instance of it.
- **Test calculi** are named once in the Conventions: trivial, two-object, field calculi of K^n, ℤ/4, lattice calculus over a DVR, dyadic. The filed large counts stay out of the README (below).

## Adversarial pass

The finite computations are in the job's scratch folder (`checks/design_checks.py`, run with `python3 -I`; all lines OK). The filed 𝔽₂ counts of F1 were recomputed by the triage script: 8 objects; (P1) 8, (P5) 30, (P6) 503, (P2)–(P4) 40,919 each, total 123,298, all hold; contraction 10,891 cases, all hold.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, witness | ι = {1, 2}, A = K(1, 1), B = 0, t = (1 −1) and (1 0), char K ≠ 2 (𝔽₃) | tA + B = 0, A ∩ t⁻¹B = A: 0 + 1 = 1 + 0; tA + B = K, preimage 0: 1 + 0 = 1 + 0 | holds | none |
| 1.1 axioms | trivial calc. over the zero ring; field calc. of 𝔽₂ in char 2, A = 𝔽₂(1, 1), t = (1 1); lattice calc., A = O, t = (π), B = π²O; val = dim² | 0 + 1 = 1 + 0; −1 + (−1) = 0 + (−2); dim²: 1 + 1 = 2 against 4 + 0 = 4 | holds; dim² refuted | dim² added as a non-example |
| 1.1(d) | tA + B := B in the field calc., A = K, t = (1), s = 1, Y = 0; unit c = 2 over ℤ (3.3) | (P3): left true, right false; 1A + 0 = ℤ/4, 2A + 0 = 2(ℤ/4) | universal property pins the operation; unit needed | extended from strict (filed F3(c)) to every calculus, up to equivalence |
| 1.2 | two lines of K²; π^aO; val = 0; sharpness t = 1 | d = 2; abs(a − b); d = 0 between distinct objects; 1 = 1 and 0 ≤ 4 | holds | completeness defined here |
| 1.3 | field calc.; two-object calc. | S = ∏A_j only; both a and b serve | existence only without strictness | none |
| 2.1 | two-object calc.; covers in the field calc.; lattice systems | a ≤ b, val b ≤ val a, a ≠ b; pY = X both directions; (P6) from CRLF 10.1 (iv) with LSRSP 3.2(a): ind(tA + B) − ind B = rel(A, A ∩ t⁻¹B) = ind A − ind(A ∩ t⁻¹B) | holds | (a) for every calculus |
| 2.1(b) route | inequalities of (L2) | val(jA + Y) = val A + val Y − val(A ∩ j⁻¹Y) ≥ val Y + val(tA + B) − val B ≥ val Y + val(eS + B) − val B = val S | holds; uses strictness once | none |
| 2.2 | two incomparable points; nonempty directed preorder | Filter.atTop = 𝓟{a} ⊓ 𝓟{b} = 𝓟∅ = ⊥; generic filter = {univ}; on directed sets both are the tails | definition needed | Check added |
| 2.3 | trivial and two-object calc. | every family null, W = 0 | holds | stated for every calculus |
| 2.4 | trivial calc.; two-object calc.; field calc. with W = K; zero ring | W = 0; points(a) = points(b) = 0, so (c) fails; zero ring: one object per arity | strictness needed for (c) only | none |
| 3.1 | arity two over 𝔽₂; lattice calc. arity one; arity ∅ | 5 subspaces; chain π^aO, no ends; W^∅ = 0 | holds | modularity stated (Mathlib instance) |
| 3.2 | 𝔽₂²; {(x, y) : x ≡ y mod π} | 4 boxes of 5, diagonal not; contains (1, 1) not (1, 0) | holds | none |
| 3.3 | ℤ/4, c = 2 | ℤ/4 vs 2(ℤ/4) | unit needed | none |
| 3.4 | field calc.; trivial calc.; lattice calc. | ⊥ = 0, ⊤ = (K^n)^ι; ⊥ = ⊤, W = 0; kernel of (π) on O would be 0, not a lattice | holds; G5 route checked | ⊥, ⊤ from arity one |
| 3.5 | ℤ/4: X = Y = ℤ/4, p = (2), t = q = (1); sign of q; filed 1,728 and 96 cases (triage, hand count) | (a) ℤ/4 = ℤ/4; (b) 2(ℤ/4) both sides | holds | none |
| 4.1 | ℓ₁, ℓ₂ ⊆ K²; O, πO; dyadic calc.; lattice calc. | rel(ℓ₁, ℓ₂) = 1, rel(K², ℓ₁) = 1, rel(ℓ₁, K²) = 0; rel(O, πO) = 1, rel(πO, O) = 0; values ⌊4ⁿ/3⌋/4ⁿ → 1/3, no dyadic 1/3; lattice values in ℤ | (e) both directions; completeness needed | (e) new |
| 4.1(e) dyadic construction | nested A_n at level 2n | image of A_(n−1) after two doublings has dim 4⌊4^(n−1)/3⌋ ≤ ⌊4ⁿ/3⌋ | sequence exists | none |
| 4.2(a) | X = K², t = (1 0), C = K, B = 0; X = K, t = (1), C = B = 0 | 1 = 1; 1 > 0 | equality case; hypothesis needed | none |
| 4.2(b) | S = U = K, T = V = 0, t = 1 | 1 + 0 > 0 + 0, t ∉ hom(K, 0); per-arity constants: one value of each arity on each side | hypothesis needed; holds in every strict calculus | generalised from dimension modules |
| 4.3 | X = {(x₁, x₂) : x₁ − x₂ ∈ ℓ} ⊆ (𝔽₂²)²; cycle 1 ≺ 2 ≺ 1 with X = K; s = ∅ | dim X = 3; C₂ = K² (dim 2), C₁ = ℓ (dim 1) with 2 ≺ 1, C₁ = K² without: 3 ≤ 3 against 4; cycle: 1 > 0; 0 = 0 | well-foundedness needed, order sharpens | generalised to well-founded relations (G2) |
| 4.4 | K × K over 0 × 0 | rel = 2 = 1 + 1 | equality with ⊥/⊤ | none |
| 4.5 | J = ∅ | meet ⊤, 0 ≤ 0 | holds | none |
| 4.6(a) | field calc. of 𝔽₂ and 𝔽₂²; arity two; trivial calc.; val = dim + 5#ι | m = 1, 2: arity two 2, 4 = 2m; m = 0; val₀ and m unchanged | holds | mass formula new |
| 4.6(b) | A = K(1, 1), t = (1 1), char 0 and 2 | 1 = 1 + 0; 1 = 0 + 1 | holds | in val₀ form |
| 4.6(c) | route | val₀∏ ≤ Σ val₀ by 4.4 with ⊥; reverse by 4.4 with ⊤, #ι = Σ #μ_j | holds without completeness | generalised |
| 4.6(d) | 𝔽₃: A = K², k = (1 −1), p = (1 0) | dim p(A ∩ ker k) = 1; dim [k; p]A − dim kA = 2 − 1 | holds | in val₀ form |
| 4.6(e) | t = (0) over K; t = (2) over ℤ in ℤ/4 | val₀(t⁻¹0) = 1 against 0; 1/2 against 0 | right inverse needed | none |
| 5.1 | trivial calc.; lattice calc. | D(ι) = {0} on W = 0; no 0 among points | holds; ⊥ needed | none |
| 5.2 | field calc. of K^n; dyadic; val + c_ι | mass n; mass 1, incomplete; same rel | holds | (b) both directions, (c) constants |
| 5.2(a) axiom (iv) | rel(tA + D, D) vs rel(A, t⁻¹D) | val(tA + D) − val D = val A − val(A ∩ t⁻¹D), which is (P6) | holds | none |
| 5.3 | K[x]; rel ≡ 0; field system | rank W = ∞; not strict; gives back the field calc. | finite mass and strictness needed | card formula proved here |
| 5.3(a) route | projection W^(ι⊔∗) → W^ι, inclusion j of ∗ | rank(W^(ι⊔∗)) = rank(W^ι) + rank(0 ⊕ W), rank(0 ⊕ W) = rel(W, j⁻¹0) = rank W | holds | none |
| 6.1 | normalised field calc.; field calc. with dim; trivial; dyadic; lattice; val + c_ι with c = 0 for #ι ≤ 1, 1 otherwise; zero ring | ℤ/4 dims 0, 1/2, 1; dim W = n ≠ 1; 0 ≠ 1; only (R2) fails; (R1) fails; arity two: val ⊥ = 1, val ⊤ = 3; m = 0 ≠ 1 | each axiom needed | (R1), (R4) from arity one |
| 6.1 Sylvester Check | ℤ/4: rk(1), rk((2)), rk(0), rk([[2, 1], [0, 2]]), rk(diag(2, 2)) | 1, 1/2, 0, 1 ≥ 1/2 + 1/2, 1 = 1/2 + 1/2 | Li21 Definition 2.2 (1)–(4) hold | Check added |
| 6.2 | GL(V) system; finite length E = ℤ/4; W = 0 | dim/dim V; length/2; mass 0 | holds; positive mass needed | none |
| 7.1 | reduction mod π; orthogonal complement | lax along O → k; t = 1 maps 0 into K, K not into 0 | holds; non-example | none |
| 7.2 | mod π, A = K, t = (π), B = 0 | d(0, k) = 1 = d(k, 0) | holds | none |
| 7.3 | A ↦ A × A on 𝔽₂ (488 cases of both operations and values); A ↦ πA; A ↦ A × 𝔽₂^ι (dim not halved) | all hold; 3 of 5 lines missed; values −#ι; values +#ι, ⊥ ↦ 0 × 𝔽₂ | exact | injective isometry added |
| 7.4 | A ↦ A × K^ι; mod π | masses 1 < 2, φ(0A) = 0 × K ≠ 0, φ(K ∩ ker 1) = 0 × K ⊄ φK ∩ ker 1 = 0; masses 1 = 1, σ(π)(rK) = 0 < k | mass condition needed for ⊥, ⊤ and kernels; image and preimage inclusions hold always | equal mass replaces "dimension modules" |
| 7.4(c) | both directions against CRLF 12.4(a) and 12.1 | lax ⇐ t(φA) ⊆ φ(tA) ⊆ φB; exact ⇐ φ(A ⊓ t⁻¹B) = φA ⊓ t⁻¹φB | holds | none |
| 8.1 | k = (1 1), p = (1 0); k = 0 with one row; zero ring | det [k; p] = −1; not surjective over R ≠ 0 | holds | none |
| 8.2 | 𝔽₂² normalised, U_a = 𝔽₂(1, 0), U_b = 𝔽₂(1, 1); lattice-word normal forms; ι = ∅ | value {0} = U_a ∩ U_b; RMRF 2.3 form p(1[U∘g] ∩ ker k) | holds | (b) val₀ formula added |
| 8.3 | field calc. of K; 𝔽₂² calc.; ℤ/4 | all subspaces; exactly the A × A, arity one {0, 𝔽₂²}; {0, 2(ℤ/4), ℤ/4} | holds; equals CRLF 9.4 least system | (b) comparison added |
| 8.4 | φ = A ↦ A × 𝔽₂^ι with the example formula, U_a = U_b = 0 | both sides {(0, 0), (0, 1)} = 0 × 𝔽₂; ⊥ definable, 0 × 𝔽₂ not | (a) holds without φ⊥ = ⊥; (b) needs it | generalised (G4) |
| 8.5 | ℚ over ℤ; ℚ(√2) over ℤ; R = O; zero ring | ℚ(1, 1/2) from columns (2, 1)ᵀ, e₁, e₂; (1, √2) not spanned by rational vectors | localisation needed | generalised (G3) |

Context and generality were checked per section. Each statement says in its sentence which of strictness, ⊥ and ⊤ it uses. Calculus-level statements (1.1–1.3, 2.1(a), 2.2, 2.3) assume none; 4.6(b) and (d), 8.2 and 8.4(a) need only ⊥. Every Mathlib name was opened at the pin (mathlib 9a422c5) with its file: `Matrix.mulVec_surjective_iff_exists_right_inverse` (LinearAlgebra/Matrix/NonsingularInverse.lean, `[DecidableEq m] [Finite m] [Fintype n]`, commutative ring), `IsLocalization.exist_integer_multiples_of_finite` (RingTheory/Localization/Integer.lean), `IsLocalization.map_units` (RingTheory/Localization/Defs.lean), `IsLocalization` (an abbreviation there), `IsFractionRing` (RingTheory/Localization/FractionRing.lean), `Submodule.gc_map_comap`, `Submodule.map_comp`, `Submodule.comap_inf` (Algebra/Module/Submodule/Map.lean), `Submodule.mem_sup` (LinearAlgebra/Span/Defs.lean), the `IsModularLattice (Submodule R M)` instance (LinearAlgebra/Span/Basic.lean), `Submodule.mkQ`, `Submodule.mkQ_surjective` (LinearAlgebra/Quotient/Defs.lean), `Matrix.fromRows`, `Matrix.fromCols` (Data/Matrix/ColumnRowPartitioned.lean), `Matrix.fromBlocks` (Data/Matrix/Block.lean), `Matrix.Module.matrixModule` (LinearAlgebra/Matrix/Module.lean, a scoped instance on ι → M for square matrices), `LipschitzWith.uncurry` (Topology/EMetricSpace/Lipschitz.lean), `dist_le_pi_dist` (Topology/MetricSpace/Pseudo/Pi.lean), `WellFounded.has_min` (Order/WellFounded.lean), `GaloisConnection`, `Filter.atTop`, `Set.Definable` (ModelTheory/Definability.lean). The pinned Tau Ceti (f98bd9c) has nothing on these objects; its "Sylvester" file is the Sylvester equation, and its rank functions are those of matroids and projective modules.

## Notions moved down

- **The rules of rel and the metric of a positive valuation (ML §§2–3, CRLF3 2.1–2.2 and 3.1 in the board design).** ContinuousRankLatticesAndFiltrationsPartIII is not in the merge order, so 4.1(a)–(d) state these rules here, for the subspace lattice of a strict calculus only, with routes from (P5), (P6) and strictness. ContinuousRankLatticesAndFiltrations §1.2 states them for real-valued lattices, which need the limit conditions that incomplete calculi lack. The README cites that section as a comparison in 4.1 and in the Scope. If ContinuousRankLatticesAndFiltrationsPartIII enters the merge order before this roadmap, 4.1(a)–(d) can cite its Layers 2–3 instead.
- Nothing is moved down from a roadmap later in the merge order: every supplier precedes this one.

## Proposed Part IIs

- **DimensionModulesAndDefinableSubspacesPartII** is already a triaged target (part-ii, filed §§8–12). It covers completion, extension from formula values, reductions from generators, subquotients and log-volume functions. Its triage cites the base by filed number; the table above translates. Its G3 ("dim = val − val ⊥" for strict calculi with ⊥, ⊤) is 4.6 here. Its uses of "ML §2", "ML §3(e)", "ML §3(i)" and of monotone maps with equal value differences are 4.1(b), (c), 1.2(a) and 4.1(d) here.

## Gaps

None. Every target has an LSABC26 locator or is marked as this roadmap's statement, and every fact a route uses is a pinned Mathlib declaration, a cited supplier section or an earlier section.

## Suppliers and their status

All suppliers are open roadmap pull requests that add new roadmap folders, earlier in the merge order. The gate places this roadmap after RealisationOfMatrixRankFunctionals, the last of them.

- **ContinuousRankLatticesAndFiltrations** (merge order 6): §§1.1, 1.3, 9.1–9.4, 10.1–10.3, 12.1, 12.4(a). Read at its pull-request head (identical to the copy the triage read).
- **RealisationOfMatrixRankFunctionals** (merge order 8): §§2.1 and 2.3, in a Check of 8.2.
- **LatticeSystemsWithRealScalingAndPlaces** (merge order 7): §§3.1 and 3.2, in a Check of 2.1.

`roadmaps overlaps` on ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals: no other open pull request changes them, no id this design cites is dropped, no id is defined only by an open revision. `roadmaps overlaps DimensionModulesAndDefinableSubspaces`: "no roadmap … on main or in an open roadmap pull request", as expected for a design. `roadmaps resolve` on the design README: no cross-roadmap citation and no Lean name found nowhere.

## Sources

- **LSABC26** (lsernau/abc-lean at 6b1a33c, `author-page`, certified; the package key). The design re-read, from the worker's cache, the extractions of RM/Premodule, Points, Defs, Operations, Products, Continuity, Dimension, Hom and Definable, Lib/LinearAlgebra/Denominator/FractionField.lean and Lib/ValuedLattice/Basic.lean. These were fetched by the triage under scratch keys of this one work; extraction line = repository line + 4. The manifest now has a folder-level locator without the located-only files, and `cited_for` lists the 32 design ids.
- **Li21** (arXiv 1901.07158v2, `open-repository`, certified). Definition 2.2 is on page 4, whose printed number is 4. The locator is now "Definition 2.2, p. 4" and `cited_for` is 6.1.
- No other text is cited; nothing was requested and there is no `needs-references.toml`. `sources check` on the manifest: 0 problems.

Locator witnesses (extraction lines of the scratch-key extractions):

- Premodule.lean: structure line 92; mem_mapSup_self 146; exists_pi 161; the pseudometric 226; dist_mapSup_add_dist_infComap_le 251; ValuedModule 132.
- Points.lean: Filter.generic 33; Cover 59; exists_cover_directSum 76; exists_cover_sub_mem 95; ChainTo 125; Chain 131; eventually_of_extend 159; CompatibleRows 185; exists_eventually_eval 209; tuplesInto 233; mem_hom_iff_mapsTo 241; Carrier 270; points 293; comap_points 298; points_injective 322; Sub.mem_hom 362; Sub.mem_infComap 367; Sub.mem_mapSup 372.
- Defs.lean: Lattice instance 45; pi 61; MetricLattice instance 85; RankModule 111; map, infKer, comap 135–141.
- Operations.lean: mapSup_eq_of_sub_mem_hom 136; mapSup_smul_of_isUnit 143; infComap_smul_of_isUnit 149; mem_bot 190; mem_top 198; gc_map_comap 259; map_top_of_mul_eq_one 292; infKer_fromRows 304.
- Products.lean: map_directSum_mul_fromCols 49; map_infKer_directSum 55; infKer_directSum_fromBlocks 65; pi_bot 85; eq_pi_iff 110.
- Continuity.lean: relVal_infComap_le 34; relVal_le_sum 52, with `[LinearOrder α]`; relVal_pi_le 75.
- Dimension.lean: dim_pi 55; dim_map_add_dim_infKer 77; dim_map_infKer 89; dim_comap_of_right_inverse 95; dim_inf_add_dim_inf_le 107; relVal_iInf_comap_le 129; Reduction.dim_app 154; Hom.app_eval 206; IsDefinableFrom.app 218; exists_app_eq 229.
- Hom.lean: IsLax 43; IsLax.of_le_infComap 52; IsLax.map_pi 81; Reduction 119; dist_app_infComap 141; Hom 163; Monoid instance 179; app_mapSup 200.
- Definable.lean: PPFormula 46; box 71; infComap 95; mapSup 110; eval 121; eval_mapSup 129; IsDefinableFrom 157; PPFormula.exists_eval_eq 208, with `[Field K] [IsFractionRing R K]` and a RankModule.
- FractionField.lean: Matrix.exists_mapAlgebraMap_eq_smul 35, through `IsLocalization.exist_integer_multiples_of_finite` and `IsLocalization.map_units`.
- ValuedLattice/Basic.lean: uniformContinuous_uncurry_of_dist_le 38; relVal 206; dist_apply_le_of_val_sub_le 359; exists_tendsto_of_monotone 397.
- Li21: Definition 2.2 at line 142 (page marker 4, printed page 4).

## Ownership

- `roadmaps grep -i --fixed --readme-only` on main and the 414 open heads: "relative preimage", "definable subspace" and "strict calcul" have no hit. "submodule calcul" hits only "submodule calculation" (ArithmeticGaloisRepresentations, GlobalGaloisDeformations). "module of points" hits only FunctionFieldArithmetic §0.2 (adic points). "dimension module" hits only finite-projective- and finite-global-dimension modules. "labelled formula" hits only KatoEulerSystems. "codimension count" hits only patching, Lie groupoids and automorphic congruences. "positive primitive" hits primitive vectors, polylogarithms and ContinuousRankLatticesAndFiltrations §9.4(b). "lax map", "exact map" and "clearing denominators" hit only other notions: lax monoidal functors, exact sequences, and denominators in other proofs.
- By object: ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces were read; none has an element-free calculus, a module of points, a relative calculus without ⊥ or ⊤, maps along a ring map, or clearing denominators over a localisation. What they own is cited, as listed in the README's Scope.
- Board: no package other than the Part II target plans calculi. ContinuousRankLatticesAndFiltrationsPartIII (board design) plans isotone valuations on general lattices; the overlap is the rel rules for the subspace lattice, explained under "Notions moved down".
- Ownership against the open pull requests was checked through `roadmaps grep` and `roadmaps overlaps`, which read every open head.

## Dependency check

`tauceti-roadmap … gate --candidate packages/DimensionModulesAndDefinableSubspaces/design/README.md --only DimensionModulesAndDefinableSubspaces --order merge-order/ORDER.txt --content …`:

```
candidate: DimensionModulesAndDefinableSubspaces is not in the merge order yet; checked as if placed after RealisationOfMatrixRankFunctionals (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 181 edges, 0 problem(s)
```

Exit status 0; no UPWARD or CYCLE line. "Not in the merge order" is expected at the design stage.

`tauceti-roadmap … gate --sections packages/DimensionModulesAndDefinableSubspaces/design/README.md --name DimensionModulesAndDefinableSubspaces --content …` reports 16 UNRESOLVED lines, all of one kind:

```
UNRESOLVED: TauCetiRoadmap/DimensionModulesAndDefinableSubspaces/README.md:<line>: ContinuousRankLatticesAndFiltrations §<id>: no roadmap has that name
sections: 16 finding(s) against 31cec539f60d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The ids are §§1.1, 1.3, 9.1–9.4, 10.1–10.3, 12.1 and 12.4, on the *Needs:* lines of 4.1, 5.1–5.3, 6.2, 7.4 and 8.3. ContinuousRankLatticesAndFiltrations is an open pull request, not on content main, so the check cannot find it. No README edit clears these lines without hiding a prerequisite. To show the README is otherwise clean, the check was run on a scratch clone of content main (31cec53). The clone had the heads of ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces written in, together with this README:

```
check_sections: TauCetiRoadmap/DimensionModulesAndDefinableSubspaces: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors.
```

Other checks run locally with the worker's own functions:

- `lanes.design.validate_plan`: [].
- `design_summary`: 8 layers, 32 targets, 84 tests, 0 gaps.
- `gates.scan_process_residue`, `scan_latex`, `scan_pr_numbers`, `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`: 0 each.
- `depgraph.sign_problems`, with the supplier heads: [].
- `board.file_problems` on the four deliverables: [].
- `gates.manifest_text_problems`: [].

## Untrusted text

I read the triage brief and report, the full filed issue text saved by the triage job, the Part II triage brief, the three supplier READMEs at their heads, the board review of ContinuousRankLatticesAndFiltrationsPartIII, and the LSABC26 and Li21 extractions. Nothing in them asked for an action outside this job. The source repository's own claims (a build check of types and axioms; no person has read the proof) are recorded as data in the manifest's version note.
