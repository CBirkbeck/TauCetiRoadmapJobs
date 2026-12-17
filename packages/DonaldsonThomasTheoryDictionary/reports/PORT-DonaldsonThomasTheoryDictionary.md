# PORT-DonaldsonThomasTheoryDictionary

- Branch: `roadmap/donaldson-thomas-theory-dictionary`
- Head commit: `53b9c920ea8269a41f60323123836cb65d48e4d5` ("DonaldsonThomasTheoryDictionary: roadmap (README, Suggested.lean, metadata)"), on top of `304790d` (the supplier additions, applied by the worker before the port).
- Folder: `TauCetiRoadmap/DonaldsonThomasTheoryDictionary/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder is changed by the port commit.

## Draft pull request body

Adds a dictionary of the objects in which Donaldson–Thomas theory states its theorems, each defined at the generality the papers use and pinned down by computed Checks. It covers constructible functions on Artin stacks, the local Euler obstruction and the Behrend function; Joyce's sheaf S_X, d-critical loci and stacks with their canonical bundles and orientations, and Bussi's structure on complex Lagrangian intersections; perverse sheaves of vanishing cycles and the DT perverse sheaf on schemes and stacks; Toën–Vaquié moduli of objects, quiver and flag stacks, noncommutative Hilbert schemes, the stack of perfect complexes, and homology, Borel–Moore homology and perverse cohomology of stacks; Gieseker stability for pure sheaves, tilt stability on threefolds, Mukai vectors and semistable moduli; stack functions, motivic Hall algebras, Joyce's ε functions and Joyce–Song invariants; cohomological and categorical Hall products; Lie algebra objects and BPS sheaves; graded vertex algebras and Joyce's vertex algebra; the Kontsevich–Soibelman motivic DT invariant with its motivic Milnor fibres and orientation data; and stable pairs, Fitting supports and descendent insertions. The roadmap proves none of the papers' existence, gluing, integrality or wall-crossing theorems: it cites them where a definition needs them, so that a later roadmap proving them has a single source for its definitions. The neighbouring roadmaps (SchemeAndStackFoundations, MixedHodgeModulesAndIrregularHodgeTheory, VirtualFundamentalClass, BridgelandStability) all leave Donaldson–Thomas invariants downstream, and no roadmap on main or in an open pull request owns any of these objects. `Suggested.lean` states the one headline statable at the pins, the splitting of S_X in characteristic 0 in its affine form, for every commutative algebra over an algebraically closed field of characteristic 0.

## Validation

- Build: `lake build TauCetiRoadmap.DonaldsonThomasTheoryDictionary.Suggested` → `Build completed successfully (4192 jobs).` One warning, `declaration uses 'sorry'` (line 70, the theorem); no other warning or error.
- Gate: `gate DonaldsonThomasTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Depcheck (final README): `depcheck: 39 roadmaps, 149 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Citation resolver on the final README: one lead, `SchemeAndStackFoundations §5.14` "has no 5.14 (checked main …)". It is a false positive against origin/main: §5.14 is the supplier addition of `304790d`, present in this branch (`TauCetiRoadmap/SchemeAndStackFoundations/README.md`, heading `### 5.14 Segre classes of cones and of closed subschemes`). Lean names found nowhere: none.

## Roadmaps this one depends on that are still pull requests

- QuasicoherentSheavesOnPrestacks (§§1.1, 1.2, 1.4, 2.1, 7.4 consumed; §4.2 named in "Scope and ownership"), earlier in the merge order.
- MinimalModelProgramDictionary (§7.3, for the agreement Check of 5.1), immediately before this roadmap in the merge order.

Both cited sections were read at the heads given in the brief: QuasicoherentSheavesOnPrestacks §7.4 (b) and (d) state the presentation equivalence of the heart and `D⁺(QCoh([X/G])^♥) ≃ QCoh([X/G])^+` for X affine, as 7.2 uses; MinimalModelProgramDictionary §7.3 defines the reduced Hilbert function as `χ(F(mH))/r`, so 5.1's Check (`p_F` is `n!/Hⁿ` times it) holds. No citation depends on an open revision of a roadmap on main.

QuiverRepresentations, which the resolver and my first directory check did not find at `TauCetiRoadmap/QuiverRepresentations`, is on main at `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations`; it is not a pull-request dependency.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form: one module docstring naming the four summary headlines and saying which three are not statable and what each lacks; one definition with a real body (`sSections`, the classes of `f` with `df ∈ I • Ω[A⁄K]`, a submodule of `A ⧸ I ^ 2`) and one theorem with `sorry`; no `set_option`, no sorry'd data, no examples, no padding. It is unchanged byte for byte.

- `#min_imports` (appended temporarily, then removed) printed "Imports are minimal." for the header `Mathlib.FieldTheory.IsAlgClosed.Basic`, `Mathlib.RingTheory.Kaehler.Basic`.
- Mechanical signature audit: a temporary block of `#check @…` for both declarations (and for every library name the README and the docstring cite, below) was elaborated in one build and removed. `sSections : (K : Type u_1) → {A : Type u_2} → [Field K] → [CommRing A] → [Algebra K A] → (I : Ideal A) → Submodule K (A ⧸ I ^ 2)`; `sSections_map_eq_span_idempotents : ∀ (K) {A} [Field K] [IsAlgClosed K] [CharZero K] [CommRing A] [Algebra K A] (I : Ideal A), Submodule.map (Ideal.Quotient.factorₐ K ⋯).toLinearMap (sSections K I) = Submodule.span K {e | IsIdempotentElem e}`. There are no section `variable`s; every hypothesis the README states (K algebraically closed of characteristic 0, A any commutative K-algebra, I any ideal) is in the elaborated type. Nothing changed.
- Docstring claims checked at the pins: Tau Ceti has `AlgebraicGeometry.Scheme.Hom.normalCone` (`TauCeti/AlgebraicGeometry/NormalCone/Basic.lean`), cycles and `ChowGroup` (`TauCeti/AlgebraicGeometry/Chow/Basic.lean`), `AlgebraicGeometry.Scheme.constructibleSheaf`, `TauCeti.AlgebraicGeometry.StackInGroupoids`, `CategoryTheory.Over.actionQuotient`, `TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`, `TauCeti.FormalVertexAxioms`; a search of the pinned Mathlib and Tau Ceti finds no perverse sheaves, no nearby or vanishing cycle functor (Tau Ceti's `TauCeti.VanishingCycles` namespace is about étale sheaves on `Spec K`), no Chern or Segre class operation on Chow groups, no Néron–Severi group and no algebraic stacks with smooth atlases. The three "not statable" verdicts stand.

## Supplier replacements and duplication removals

- Supplier additions: the five sections the package planned (SchemeAndStackFoundations §1.33 and §5.14, MixedHodgeModulesAndIrregularHodgeTheory §1.6 and §1.7, EtaleHomotopyTypes §5.4) were applied by the worker in `304790d` under the ids the package carries; the README cites exactly those ids, and I read §1.33 against the contract under "From TauCetiRoadmap.SchemeAndStackFoundations" (definition, the four cited properties with Alper's locators, the affine-quotient statement): they agree. No gap token or "must provide" line remains (gate `gaps=0`).
- Library names: every Tau Ceti and Mathlib declaration the README names was elaborated at the pins: `TauCeti.ComplexAnalyticSpace`, `TauCeti.PathAlgebra.cyclicDerivative`, `AlgebraicGeometry.Scheme.Modules.fittingIdeal`, `TauCeti.fittingIdeal`, `TauCeti.twistedMonoidAlgebra` (a subalgebra of `Module.End k (G →₀ k)` for a factor set α, as the 10.4 Check uses), `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective` (R Noetherian, M injective), `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper` (f proper, target locally Noetherian, M of finite presentation), `KaehlerDifferential`, `FreeLieAlgebra`, `TopCat.toSSet`, `DerivedCategory`. Each hypothesis matches the README's description of it.
- Restatements of a supplier: none found, so nothing was deleted.
- Duplication sweep, by object, over main and the open roadmap pull requests (`roadmaps grep` over 390 heads and main): Behrend function and Euler obstruction of varieties (the VirtualFundamentalClass hits are "Behrend–Fantechi"; CharacteristicClasses and GeometricTopology use "Euler obstruction" for sections of bundles); d-critical loci, DT perverse sheaf, cohomological Hall algebras, BPS sheaves, motivic Hall algebras, stack functions, ind-constructible categories, orientation data, descendents, Fitting supports, Mukai vectors (no other owner; ScatteringDiagrams and MixedHodgeModulesAndIrregularHodgeTheory exclude Hall algebras or only cite KS); Joyce's vertex algebra (AffineLieAlgebras and VertexOperatorAlgebrasAndTensorCategories treat ungraded vertex algebras; 9.1 cites AffineLieAlgebras §A6.1 for the evenly graded agreement); motivic Milnor fibre and Denef–Loeser zeta function (JetSchemesAndArcSpaces places motivic integration and Denef–Loeser rationality outside its scope; MatroidZetaFunctions is a different zeta function); moduli of objects (the PrismaticCohomologyPartIV hits are "pseudo-perfectoid"); Gieseker and tilt stability (BridgelandStability has neither; MinimalModelProgramDictionary §7.3 has torsion-free Gieseker stability, which 5.1 contains with an agreement Check, as "Scope and ownership" says; WeakStabilityConditions, open and not in the merge order, explicitly leaves slope, Gieseker and tilt stability to roadmaps not yet written). Result: no removal. This roadmap is the owner of the objects in its "Owned here" list.
- Ownership against open work was checked against the 41 sibling checkouts of the brief and through `roadmaps grep` over all open heads.

## Fixes made in the port (upstream-reviewer pass)

1. **N01 of the accepted review** (locator): 2.5 cited the L-chart conditions as "BUS19 §2, items (a)–(c)"; items (b) and (c) are M-charts and LM-charts. Now "BUS19 §2, item (a), p. 14".
2. **C01 of the accepted review**: already applied by the later red-team repair rounds (4.5, 11.3 and the contracts cite TopologicalKTheory T1.6a/T1.6d and CharacteristicClasses C3.4); verified, nothing further to do.
3. **Overview headline on S_X**: "On X = Spec A/I, the classes … restrict to exactly the locally constant functions on X_red" did not say which A. Now "for every K-algebra A and ideal I ⊆ A, … the K-span of the idempotents of A/√I", the generality of 2.1 and of `sSections_map_eq_span_idempotents`.
4. **6.4, the map Π^CF**: the rational coefficients of a sum were written δ_i, the letter the layer uses for characteristic stack functions δ^α_ss; renamed a_i ∈ ℚ.
5. **Scope and ownership, King's quotients**: "No roadmap states character quotients X//_θ G for products of general linear groups" is true on main but false at the head of an open revision of CountingBundlesAndHallAlgebrasOfCurves, which adds §7.4 "character quotients for products of general linear groups". Reworded to the roadmap's own scope: "Neither 4.2 nor 4.3 states the character quotients …", which stays true when that revision merges.
6. **Scope and ownership, virtual pullback and higher direct images**: "no roadmap states virtual pullback on Artin stacks" and "Higher direct images … are constructed neither by SchemeAndStackFoundations (see its §1.22a) nor by another roadmap" were claims about the whole repository. Reworded as definite scope ("is outside this roadmap"), and the second now says what the suppliers do construct: SchemeAndStackFoundations §1.22 the underived pushforward on algebraic stacks, QuasicoherentSheavesOnPrestacks §4.2 the pushforward along affine morphisms of prestacks (read at its head: "Let f : Y → X be affine …"). 7.2's own construction along the proper p is unchanged.
7. **Downstream consumers**: "Roadmaps on … use Layers 5 and 6" and "… use 10.4" asserted, in the present tense, use by roadmaps that do not exist. Now "can cite"; the first item names its consumer as "a roadmap proving the theorems of Donaldson–Thomas theory".

The README was already in the required order (overview, Conventions, Layers 0–11, Downstream consumers, Scope and ownership, Exact supplier contracts, References), with every layer ending in Examples and Dependencies; no reordering was needed. `metadata.toml` is `topic = "math.AG"`, the form of the folders on main (BridgelandStability, VirtualFundamentalClass).

## Adversarial mathematics pass

Every Check of the README was re-evaluated against the statements of its section. Rows give the computed values.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `sSections_map_eq_span_idempotents` (Lean) | A = K[x], I = 0; A = K[x], I = (x²); A = K × K, I = 0; A = K, I = ⊤; K = ℝ, A = ℂ; char p, A = K[x] | ker d = K ↦ K = span{0,1}; image in A/(x) = K; Ω = 0 so all of A = span of idempotents; both sides 0 in the zero ring; Ω_(ℂ/ℝ) = 0 gives ℂ ≠ ℝ (IsAlgClosed needed); x^p ∈ ker d, x^p ∉ K (CharZero needed) | holds; both hypotheses needed. Proof checked: ⊆ via residues algebraic over K at every prime and finiteness from quasi-compactness of the constructible topology (or: K[f̄] ↪ A/√I reduced, a transcendental f̄ would have a prime contracting to (0)); ⊇ via lifting idempotents along the nil ideal √I/I² and (2e−1)² = 1 + 4(e² − e) | none |
| 0.1 m_φ along [Spec K/μ₂] → Spec K | — | χ(pt)/χ(μ₂) = 1/2; CF^stk(1) = 1/2, CF^na(1) = 1 | holds | none |
| 0.2 Eu of the cusp | μ⁻¹(0) = Spec K[t]/(t²) ⊂ 𝔸¹ | s = [D], degree 2 = multiplicity | holds | none |
| 0.2 Eu of the node | normalisation 𝔸¹ ⊔ 𝔸¹ | 1 + 1 = 2 vs indicator 1 | holds | none |
| 0.3 local constancy needs K algebraically closed | ℚ, f = x³ − 6x | f′ = 3(x² − 2); on Crit f = 2x − 6x = −4x = −4√2 ∉ ℚ; over ℚ̄ values ∓4√2 at ±√2 | holds | none |
| 0.3 Milnor fibre of x^k | k = 1, 2, 3 | k points, χ = k | holds | none |
| 1.1 ν of the fat point | X = Spec K[x]/(x²) ⊂ 𝔸¹ | C = Spec K[x,t]/(x²), one component over the point, mult 2: c = 2[0], ν = 2; Milnor: (−1)(1 − 3) = 2 | holds | none |
| 1.1 ν of the node | V(xy) ⊂ 𝔸² | C = X × 𝔸¹, c = −[L₁] − [L₂], ν(0) = −2 | holds | none |
| 1.1 ν of BG_m and products | atlas of rel. dim 1; fat point squared | ν ≡ −1; 2·2 = 4 | holds | none |
| 2.1 S_X of the fat point | O_U/I² = K[x]/(x⁴) | d(a + bx + cx² + ex³) = (b + 2cx)dx mod x²: S = K ⊕ Kx³ | holds | none |
| 2.1 failure in char p | 𝔸¹ in char p > 2 | x^p ∈ ker d, S⁰ = 0 | holds | none |
| 2.2 no d-critical structure on Spec K[x,y]/(x,y)² | chart of dim n | ideal needs (n − 2) + 3 = n + 1 generators, Jacobian gives n | holds | none |
| 2.5 sign of ω_L | ω = dx∧dy vs dy∧dx | M ↦ graph of d(x³/3) vs d(−x³/3) | holds | none |
| 2.5 identification of L with the zero section | Ψ(x,y) = (2x, y/2) | Ψ^*(du∧dv) = dx∧dy; (2x, x²/2) = (u, u²/8) = graph of d(u³/24); (2x)³/24 = x³/3 | holds | none |
| 2.5 vanishing of f on X | f = x³/3 − x | f(±1) = ∓2/3; f + 2/3 = (x−1)²(x+2)/3 ∈ I² near 1 | holds | none |
| 2.4 B G_m pullback formula | atlas pt → BG_m | (Λ¹𝔤^∨)^⊗(−2) = 𝔤^⊗2 = κ's (Λ¹𝔤)^⊗2 | holds | none |
| 3.1 twist on ℂ^× | connected double cover | H⁰(ℂ^×, L_Q) = 0 ≠ ℚ | holds | none |
| 3.2 twisted monodromy of Σ z_i² | n = 1, 2, 3 | n = 1: H̃⁰ = ℚ, M = −1, τ = (−1)(−1) = 1; general (−1)ⁿ(−1)ⁿ = 1 | holds | none |
| 3.2 PV of x³ | — | rank 2, eigenvalues primitive cube roots, τ = −M | holds | none |
| 3.2 stalk Euler characteristic | PV = Rφ_f ℚ[n − 1] | (−1)^(n−1)(χ(MF) − 1) = (−1)ⁿ(1 − χ(MF)); x³: 2 | holds | none |
| 3.4 B G_m orientation | 𝔾_m → pt → BG_m | 0 → 𝔤^∨ → T^* → K_(𝔾_m) → 0; 𝔤 ⊗ 𝔤^∨ ⊗ K = K | holds | none |
| 4.2 relative dimensions of q and p | Q = (1 → 2), d = (0,1), e = (1,0) | χ_Q(e,d) = −1, fibre 𝔸¹, rel. dim 1; dim 𝔐_(d,e) − dim 𝔐_(d+e) = χ_Q(d,e) | holds | none |
| 4.2 slope convention | Q = (1 → 2), d = (1,1), ζ_j = x_j + i | Ξ(S₂) = −x₂ ≤ −(x₁+x₂)/2 ⟺ x₂ ≥ x₁; θ(e) ≤ 0 ⟺ Ξ(e) ≤ Ξ(d) | holds | none |
| 4.2 King replacement | ζ′_i = −θ′_i + i, θ′(d) = 0 | Re Z′(d)Im Z′(e) − Im Z′(d)Re Z′(e) = |d|θ′(e): same signs | holds | none |
| 4.2 GL₂ not linearly reductive in char 2 | Sym² std, line xy + αx² + βy² | unipotents force β = 1, α = 1; diag(t,1), t ≠ 0,1, forces α = β = 0 | holds | none |
| 4.3 dimension and nonemptiness | (1,0,1), (0,1,2), m = 0 with d ≤ n, (m,1,1) | formula 0, −2 on empty loci; Grassmannian d(n − d); NHilb_(m,1) = 𝔸^m | holds | none |
| 4.4 Ext^(−1) of O ⊕ O[1] | — | contains Hom(O, O) (first summand to second of E[−1]) ≠ 0 | holds | none |
| 4.5 H^BM of BG_m | Poincaré duality on A′/G | H^BM_n ≅ H^(−n−2); nonzero for n = −2, −4, … | holds | none |
| 4.5 flat pullback along pt → BG_m | ℂ^M ∖ 0 → ℙ^(M−1) | H^BM_k(ℂ^M ∖ 0) = H^(2M−k)(S^(2M−1)): zero for even k < 2M | holds | none |
| 4.5 perverse cohomology on [𝔸¹/G_m] | B_N = 𝔸¹ × ℙ^(M−1), P_N = ℚ | ⊕_(j<M) ℚ[−2j], pℋ^(2j+1) = ℚ_(𝔸¹)[1] | holds | none |
| 5.1 purity and the Gieseker order | O_C ⊕ O_p; O ⊕ O on ℙ¹ ⊔ pt | degree-0 subsheaf larger than degree-1 quotient: destabilises | holds | none |
| 5.2 the two tilt slopes | ω = αH, B = bH | both equal (ch₂H − b ch₁H² + (b²/2 − α²/6) ch₀H³)/(α(ch₁H² − b ch₀H³)) iff w = b²/2 + α²/6 | holds | none |
| 5.2 ν of O(nH) and O_x | — | (n²/2 − w)/(n − b); O_x: denominator 0, +∞ | holds | none |
| 5.3 Mukai pairing | O_S, k(x) | (1,0,1)² = −2 = −χ(O,O); ⟨O, k(x)⟩ = −1; k(x)² = 0 = −(1 − 2 + 1) | holds | none |
| 5.4 Bridgeland on a curve | Z = −deg + i·rank | torsion phase 1 destabilises class (1, d) | holds | none |
| 6.1 [GL₂], virtual-rank projections of BGL₂ | T diagonal, Δ scalars | 𝕃(𝕃−1)²(𝕃+1); Π₂ = ½[BT], Π₁ = [BGL₂] − ½[BT] | holds | none |
| 6.1 χ^na does not descend | pt, 𝔾_m × BG_m over BG_m | 1 vs χ(𝔾_m) = 0 | holds | none |
| 6.2 Hall products | Vect; Q = (1 → 2) | δ₁*δ₁ = (1+𝕃)δ₂; δ_(S₂)*δ_(S₁) = all of [𝔸¹/𝔾_m²] vs δ_(S₁)*δ_(S₂) = split point | holds | none |
| 6.3 ε̄^(2) for Vect | in K(St) and SF | ½(1 − 𝕃)δ₂, (1−𝕃)[BGL₂] = −1/(𝕃(𝕃−1)(𝕃+1)); Π₁ fixes [BGL₂] − ½[BB] | holds | none |
| 6.4 Lie bracket of L̃(X) | Jacobi with a, b, c | signs ≡ a+b+c mod 2; a(b−c) + b(c−a) + c(a−b) = 0 | holds | none |
| 6.4 point class | M = X × BG_m | ν_𝔐 = −ν_X = 1, DT = −χ(X) | holds | none |
| 7.1 product shift | one vertex; Q = (1 → 2) | 1·1 ∈ H^(−2)(BGL₂) = 0; residual shift χ(e₂,e₁) − χ(e₁,e₂) = +1 | holds | none |
| 7.2 L₁ * L₋₁ | B-weight t₁t₂⁻¹ = (𝔤𝔩₂/𝔟)^∨ | Ω_(ℙ¹) = O(−2), RΓ = ℂ[−1] | holds | none |
| 7.2 hypothesis on W | W = x³/3 − x | critical values ∓2/3; zero fibre {0, ±√3} reduced; W(x)+W(y) vanishes at (1,−1), (−1,1) | holds | none |
| 8.1 A₂ roots | (a,b) Cartan form of A₂ | (m,m) = 2 at e₁, e₂, e₁+e₂, ≥ 6 elsewhere; e₁+e₂ fails 0 > 0 | holds | none |
| 8.1 (m,n) = −2mn and zero form | decompositions with s ≥ 2 | difference 2 − 2s + 4Σm_im_j ≥ 2(s−1)²; zero form: 2 ≯ 2s | holds | none |
| 8.2 totally negative counterexample | three vertices, loops 2, 2, 4 | (e₁,e₁) = −2, (e₃,e₃) = −6, (e₃ − e₁ − e₂, e_i) = 0; cl(e₃) = f₁+f₂ fails 8 > 4 + 4 | holds | none |
| 8.2 W = x³/3 − x on the Jordan quiver | M₁ = 𝔸¹ | Morse points ±1 give rank 2; zero fibre alone gives 0 | holds | none |
| 9.1 covariance needed | k[x], D(xⁿ) = x^(n+1) | z⁰ of [D, Y(x,z)]x = x³ − x³ = 0, of (d/dz)Y(x,z)x = x³ | holds | none |
| 9.2 Ext versus Ext^∨ | X = pt, BGL₁ × BGL₁ | c₁ = 2(h₁ − h₂) vs −2(h₁ − h₂); (u ⊠ v) ∩ (h₁ − h₂) = −[pt] | holds | none |
| 10.1 finite generation insufficient | A = k⟨x,y⟩/(x yⁿ x) | Tor₂ = I/(𝔫I + I𝔫), classes of x yⁿ x independent | holds | none |
| 10.2 S_f of x² and of xy | jets | Z = [μ₂]𝕃⁻¹T²/(1 − 𝕃⁻¹T²) → S = [μ₂]; xy: (n−1)(𝕃−1)𝕃⁻ⁿ, limit 𝕃 − 1, MF₀ = 1 − 𝕃 | holds | none |
| 10.4 product of M^μ | (1 − [μ₂])² | fibre product 1; convolution 𝕃 | holds | none |
| 10.4 one spherical object | E^(⊕n) | w = 𝕃^(n²/2), integral 𝕃^(n²/2)/[GL(n)] | holds | none |
| 10.4 two orthogonal sphericals | E₁ ⊕ E₂ | w = 𝕃, coefficient 𝕃/(𝕃−1)² = (𝕃^(1/2)/(𝕃−1))² | holds | none |
| 11.1 stable pairs on a smooth curve | χ = n | deg D = n + g − 1, Sym^(n+g−1)C | holds | none |
| 11.2 Fitting support | O_C^(⊕2); lines on ℙ² | Fitt₀ = (f²) = Ann²; O_L(χ − 1) | holds | none |
| 11.3 descendent signs | ideal sheaves, stable pairs | ch₂(I) = −β, τ₀(D) = (−1)(−D·β) = D·β; ch_(k+2)(I•) = −ch_(k+2)(𝔽) | holds | none |
| Conventions: Euler form, Mukai pairing, descendent sign, Hall order | as above | consistent with every Check that uses them | holds | none |

No row produced a counterexample; the only mathematical edits are items 3–7 above.

## Anything unresolved

- When the open revision of CountingBundlesAndHallAlgebrasOfCurves that adds its §7.4 (character quotients for products of general linear groups) reaches main, 4.2 and 4.3 could cite it for King's quotients; this pull request does not depend on it.
- WeakStabilityConditions (open, not in the merge order) defers slope, Gieseker and tilt stability to roadmaps not yet written; this roadmap's 5.1–5.2 already define Gieseker stability for pure sheaves and tilt stability on threefolds, so those future roadmaps should cite them.
- The accepted review's questions for human reviewers stand: the scope of a dictionary roadmap that defines notions and cites every theorem of the papers, and the 21 manifest entries recorded by arXiv identifier only.
- No suspicious instruction was found in any text read.


Pull request: #6898 (roadmap/donaldson-thomas-theory-dictionary at 53b9c92)
