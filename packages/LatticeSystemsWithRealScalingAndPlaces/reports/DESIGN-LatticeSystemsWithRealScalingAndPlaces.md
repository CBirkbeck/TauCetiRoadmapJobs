# DESIGN-LatticeSystemsWithRealScalingAndPlaces

The design has 13 layers, 47 targets, 113 tests and no gaps. Every filed statement T1–T12 is planned, with the triage decisions G1–G6 applied. One notion is moved down (12.1), and no Part II is proposed.

## Coverage

The README publishes the table from the filed §§1–12 to its sections, under "Numbering of the filed statement". By target:

| Filed | Design |
| --- | --- |
| T1 (§1) shift lattices, L² points, the measure, the distance, meets and morphisms | 1.1–1.5 |
| T2 (§2) the Hadamard space, val along geodesics | 2.1–2.3 |
| G5 filtrations as a shift lattice | 2.4 (an example section of its own) |
| T3 (§3) lattice systems, chain and tails, the log index, split sequences, X | 3.1–3.4 |
| T4 (§4) closed systems, truncation, scaling, rate, purity, saturation | 4.1–4.4, 5.1–5.4 |
| G1 restriction of scalars | 4.5 |
| T5 (§5) actions | 8.1, 8.2 |
| T6 (§6) the lattice of a filtration and Λ | 11.1–11.4 |
| T7 (§7) places, ev, the pairing b | 12.1–12.4 |
| T8 (§8) local heights | 13.1–13.5 |
| T9 (§9) scalars and determinants | 7.1, 7.2 |
| T10 (§10) reduction | 9.1–9.4 |
| T11 (§11) the closed system around a lattice system | 10.1 |
| T12 (§12) real filtrations of a module of finite length | 6.1, 6.2, 12.5 |

The consumers' citations are all covered by the README table: for RealisationOfMatrixRankFunctionalsPartII §3, §3(a), (b), (d), §4, §4(a), (b), §5, §5(b), §11, §12, chain, tails (3.1) and the two named scalar conditions (4.2); for EntropyProfilesAndGaussianModelsPartII §§3, 4, 10, 11 and §10(a) (9.1, 9.3).

## Triage decisions applied

- **G1 (closed systems over any commutative ring).** Applied to Layers 4, 5, 8 and 10–13. Restriction of scalars is 4.5, with a complete route. T11 (10.1) stays over R: no step of its outlined route uses a property of ℤ (the towers, the measured system, the completion of ContinuousRankLatticesAndFiltrations 11.6 and the embedding are all over R).
- **G2 (the v-scalar condition).** Applied in 4.2, 7.1 and 7.2. The forced consequences v(±1) = 0 and v ≥ 0 are stated in 4.2. The condition at a prime ℓ is v = `padicValInt` ℓ, and the trivial one is v = 0. A Check in 4.2 shows why ℓ must be prime.
- **G3 (Λ = n on all L² filtrations).** Applied: 11.2(b) gives n(y) for every L² filtration, 11.4(a), (b) carry no ⊤/⊥ hypothesis, and 11.4(c) states Λ(y) = n(y) for every y. The filed sentence saying this was not asserted is withdrawn. The triage route was checked step by step (11.4, Route) and holds.
- **G4 (modules of finite length).** Applied in 6.1, 6.2 and 12.5. 6.1(b) adds that no v-scalar condition with v ≠ 0 holds: q·o is qE on (−∞, 0], while scale_(v(q))(o) is E on (−∞, −v(q)] and 0 on (−v(q), 0], so equality for v(q) > 0 forces qE = 0 and qE = E at once. The extension to arbitrary complete strict finite-mass systems of mass 1 was not added, since no complete route for the left-continuity of images of decreasing families was found.
- **G5 (filtrations as a shift lattice).** Applied as 2.4, matched against the definition of L² filtrations in ContinuousRankLatticesAndFiltrations 3.1 (decreasing, left-continuous, ⊤ for small and ⊥ for large arguments, finite second moment). The geodesic description is a Check ("Consequence"); 2.4 states only the instance.
- **G6.** 1.3 says "exactly one" measure. Chain and tails are named conditions in 3.1, and 4.4(d) shows every closed system has them. The closed subspaces of filed T9(a) are renamed S, S′ (7.1). n(s), sat and the reduction are existence-and-uniqueness statements (Conventions, Partial objects).

## Changes to filed statements and routes

- **ContinuousRankLatticesAndFiltrationsPartII is not a supplier.** The merge-order list of the brief contains ContinuousRankLatticesAndFiltrations but not its Part II, so the triage's citations of CRL2 1.1, 3.1, 4.1 and 7.2 had to be replaced:
  - geodesic points of filtrations (CRL2 1.1) come from 2.1–2.2 through the instance 2.4;
  - squared Busemann limits (CRL2 3.1) are stated here as 12.1 (see "Notions moved down");
  - the norm is ‖x‖ = d(x, const_0), with ‖x‖² = M(x, x) from ContinuousRankLatticesAndFiltrations 4.3 and 5.1, so no cone structure (CRL2 4.1) is needed;
  - the pairing bound 12.3(d) uses the mixed moment M(y°, z°) of ContinuousRankLatticesAndFiltrations 4.3 in place of ⟨y°, z°⟩ (CRL2 4.1, 7.2), with the route through the distance identity of ContinuousRankLatticesAndFiltrations 5.1(c);
  - Reshetnyak's inequality (CATZeroSpaces 1.3) is taken from Tau Ceti directly, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`.
- **T10 over R (9.1).** G1 kept T10 at ℤ because the two coefficient changes were unoutlined source steps. The design gives them complete routes, so it states the reduction (9.1) and the reduction map (9.2) over R, as the sub-quotient of o over scale_1(o) (ContinuousRankLatticesAndFiltrations 12.3). The coefficient changes (9.3) stay at ℤ with the two named conditions and are proved directly: P·o = scale_1(o) kills the module at a prime P, and under the trivial condition 7.1 gives injectivity of every nonzero integer. No lifting lemma is needed.
- **9.4 over F_P and ℚ.** The induced action is also stated in the two coefficient rings of 9.3; the source has it over ℤ only.
- **11.3(c) without ⊤.** The filed join statement assumed both families take the value ⊤. The route (two inclusions through 11.3(a) and the sum being an upper bound) does not use it, so the hypothesis is dropped. A Check shows comparability is still needed.
- **3.3(a) stated.** The rank–nullity identity for nested distinguished subspaces, used in the filed route of T3(c), is stated as 3.3(a), with a Check that D ⊆ Y is needed.
- **5.2 splitting and modularity.** The splitting rel(S, scale_φ o^ι) = rel(S, trunc_φ B) + rel(B, scale_φ o^ι) for closed B ⊆ S and the modular identity for nested pairs are stated in the route of 5.2; they also give 13.2(e).
- **Local heights: routes completed.** The filed status gave T8(a)–(f) and (h) unoutlined source routes. The design gives complete routes for 13.1, 13.2 (including the squeezed bound (e)), 13.3(c) and 13.4, and outlines only 13.3(a), (b), naming the finiteness bookkeeping in the limit comparisons, and 13.5, naming the local identity.
- **13.4(d) with the constant 2φ.** The filed constant 4φ holds but is not sharp. The route through 1.4(e) with δ = 2φ gives 2φ, attained at scale_φ(o) and scale_(−φ)(o). A Check records the filed constant.
- **12.3(c), (e) for all points.** As the filed text, beyond the source's points of log index 0.
- **12.1 for every speed c ≥ 0.** The ray ξ ↦ ev(ξ·y) has speed ‖y°‖, which is 0 for constant y, so 12.1 covers rays of every constant speed c ≥ 0, with b_γ = 0 when c = 0.

## Adversarial pass

There is one row per section. K is a field; in 𝔏_(K²) with normalised dimension, ℓ, ℓ′, ℓ₁, ℓ₂, ℓ₃ are distinct lines of val 1/2. "The system of 6.1" is the finite-length system. "Holds" means the statement survived as written in the README.

| Section | Attack | Computed witness | Outcome |
| --- | --- | --- | --- |
| 1.1 | is the real flow needed; flows moving one coordinate; rank 0 | ℤ with integer translations: no order automorphism raises val by 1/2; ℝ² with shift_s(a, b) = (a + s, b), rank 1, base (0, 0) satisfies all clauses | holds; ℓ-adic lattices recorded as a non-example |
| 1.2 | are the integrability conditions restrictive; rank 0; reflection sign | one-direction flow: rel((a, b), shift_r o) = max(a − r, 0) + max(b, 0), integrable on (0, ∞) iff b = 0; rank 0 forces F = o; ℝⁿ: ρ_FG(r) = Σ max(F_i − G_i − r, 0) | holds |
| 1.3 | uniqueness; first moment | ℝⁿ: μ_FG = Σ δ at F_i − G_i; μ_(shift_s F, F) = rank·δ_s with first moment s·rank | holds ("exactly one", G6) |
| 1.4 | equality cases of (d) and (e); shift formula | ℝⁿ with F − G = c(1, …, 1): rd = n·abs(c) = n^(1/2)·d; rank 1, F = shift_(−φ) o, G = shift_φ o: μ = δ_(−2φ), d² = 4φ² = 2φ·rd | holds |
| 1.5 | is preserving the base needed in (b) | swap (a, b) ↦ (b, a) on the one-direction flow preserves ⊓, val, base but sends the L² point (1, 0) to (0, 1), not L² | holds; non-example recorded |
| 2.1 | Euclidean case; comparable points; the outlined grid estimate | ℝⁿ: M_τ = (1 − τ)F + τG, (b) is the parallelogram identity with equality; F ≤ G in the flow: M_τ the affine interpolation | holds; (b) outlined |
| 2.2 | flatness; uniqueness of geodesics | three lines in K²: d(H, M_(1/2))² = 1/4 < 1/2 + 1/2 − 1/4 = 3/4, so not flat; shift lines have speed rank^(1/2) | holds |
| 2.3 | is val affine or only convex; rank 0 | slope argument: s ↦ 2s(val F − val M_τ) ≤ 2sτ(val F − val G) for all real s forces equality; rank 0: X = {o}, level set at c ≠ 0 empty | holds |
| 2.4 | left-continuity of joins; L² points vs L¹ elements; midpoint of two lines | density ∝ abs(a)^(−3) outside [−1, 1]: finite first, infinite second moment, so in L_𝔏 but not L²; two lines: the join over s of the meets is ⊤ on (−∞, 1/2] and 0 after, i.e. const_(1/2), at distance 1/2 from each of 1_(ℓ₁), 1_(ℓ₂), whose distance is 1 | holds |
| 3.1 | W = 0; integer shifts; does a closed system give chain and tails | W = 0: (L6) gives 0 = 1; ℓ-adic lattices fail (L5); finite-length system with A = [K on (−∞, a]]: rel(A, shift_φ o) = max(a − φ, 0), 0 once φ ≥ abs(a) | holds |
| 3.2 | modularity of ind; finiteness | 6.1, ι = 2, A, B = K² on (−∞, 0], ℓ resp. ℓ′ on (0, 1]: ind 1, 1, A ∩ B = o² ind 0, A + B = shift_1 o² ind 2, rel(A, B) = 1 = 1 − 0 | holds |
| 3.3 | rank–nullity without D ⊆ Y | field system on K², p with kernel ℓ₃, Y = ℓ₁, D = ℓ₂: rel(Y, D) = 1 but right side 0; with D = 0 ⊆ Y both sides 1 | hypothesis D ⊆ Y kept, Check added |
| 3.4 | X for E = K; o ∈ X | d(shift_s o, o) = abs(s), ind shift_s o = s | holds |
| 4.1 | (C5) with infinite values; truncation of non-lattices | S, S′ = ℓ, ℓ′ on (−∞, 0]: rel(trunc_φ S, trunc_φ S′) = φ increasing to ∞ = rel(S, S′) | holds |
| 4.2 | non-prime ℓ in the source's form; sign of v | ℓ = 4: 2·S = S, 4·S = scale_1 S, so scale_1 o = 4·o = o, against ind scale_1 o = −1; v(q) < 0 would need q·o = scale_(v(q)) o ⊋ o, while q·o ⊆ o | v ≥ 0 stated; primality Check added |
| 4.3 | rel(o, S) for non-lattices; truncations of lattices | S = ℓ on (−∞, 0]: rel(o², S) = ∞, rel(o², trunc_φ S) = φ; trunc_φ(shift_1 o) = shift_1 o for φ ≥ −1 | holds |
| 4.4 | direction of the flow; inverse | 6.1, E = K: scale_1 o = K on (−∞, −1], ind −1; scale_(−t) scale_t S = S | holds |
| 4.5 | do distinguished subspaces change along ℤ → ℚ | ℤ·(1, 0) ⊆ ℚ² is a ℤ-submodule but not distinguished; the distinguished subspaces stay the ℚ-subspaces | holds |
| 5.1 | greatest lower bounds of decreasing families | scale_t(o): a closed T below all has trunc_n T = scale_n o, so T = 0 | holds |
| 5.2 | non-pure subspaces; modularity; rank–nullity | S = K² on (−∞, −1], ℓ on (−1, 0]: N_S(φ) = φ (φ ≤ 1), 2φ − 1 (φ ≥ 1), rate 2, rel(S, scale_(1/2) S) = 1; lines on (−∞, −1]: 2 + 0 = 1 + 1; g with kernel ℓ: 1 + 1 = 2 | holds |
| 5.3 | is linearity of N_S the test | the S of 5.2: N_S(2) = 3 ≠ 2·N_S(1) = 2, not pure | holds |
| 5.4 | saturation of images | ℓ′ on (−∞, −1], g with kernel ℓ: gS = scale_1 o, sat(gS) = o = sat(g·sat S); S of 5.2: sat = o², lr 2 = rate | holds |
| 6.1 | which scalar conditions hold; torsion; length vs dimension | E = ℤ/4: chain 0 ⊂ 2ℤ/4 ⊂ ℤ/4 with val 0, 1/2, 1; 2 neither injective nor surjective, no condition; E = ℚ, ℓ prime: ℓ·o = o ≠ scale_1 o; K^N: trivial condition iff char K = 0 | holds; v ≠ 0 excluded in (b) |
| 6.2 | is every lattice an L² point; E = K | X = L(1) since every lattice is squeezed (13.4(a)); E = K: X a line, d([const_c], [const_e]) = abs(c − e); two lines: d = 1, ind [1_ℓ] = 1/2 = m(1_ℓ) | holds |
| 7.1 | injectivity; scalar condition | t = (1, −1): o² ∩ ker t = diagonal o ≠ 0; E = F₂ over ℤ: t = 2 injective on ℤ but o ∩ ker t = o; t = (1, 2)ᵀ: s = adj(tᵀt)tᵀ = (1, 2) gives st = det(tᵀt) = 5, and s = (1, 0) gives st = 1 | holds |
| 7.2 | diagonal, non-diagonal, trivial v | rel(o, ℓ·o) = 1; diag(2, 3) at 2: 1 + 0 = v₂(6) = 1; [[1, 1], [1, −1]], det −2: 1 at 2, 0 at 3; v = 0: p·o^ι = o^ι | holds |
| 8.1 | are shifts actions | shift_1 preserves rel but moves o | holds |
| 8.2 | isometry on X | automorphism h of E: d([h·y], [h·y′]) = d([y], [y′]) | holds |
| 9.1 | the reduction for E = K; mass | closed subspaces between scale_1 o and o are K on (−∞, a], −1 ≤ a ≤ 0, rank a + 1: Sub_M(1) = chain [0, 1]; rank(⊤) = lr(o^ι) = card ι | holds over R |
| 9.2 | ranks of images; injectivity | E = K²: ρ(ℓ on (−∞, 0]) has rank 1/2, ρ(ℓ on (−∞, −1/2]) rank 1/4; ρ(0) = ρ(scale_1 o^ι) | holds |
| 9.3 | neither condition | E = ℤ/4: module not killed by a prime, 2 not bijective | holds |
| 9.4 | rank preservation | E = K², h moves the subspace on (−1, 0], rank 1/2 to rank 1/2 | holds (also over F_P, ℚ) |
| 10.1 | are chain and tails needed | both hold in every closed system (4.4(d)) and are transported by e; the system of 6.1 is its own closed system | holds; outlined |
| 11.1 | exactness of realisations | fixed line ℓ₀: ⊤ ↦ o, 0 ↦ 0, lines ↦ [ℓ₀ on (−∞, 0]] is a realisation; r(ℓ₁ + ℓ₂) = o ≠ r(ℓ₁) + r(ℓ₂) | holds; exactness stays a hypothesis |
| 11.2 | integrability; finite steps; one step | s ≡ ⊤: no closed upper bound, integral diverges; y = 1_ℓ in 6.1: n(y) = K² on (−∞, 0], ℓ on (0, 1], ind 1/2 = m(1_ℓ) | holds |
| 11.3 | comparability in (c); ⊤ hypothesis | non-exact realisation: n(1_(ℓ₁)) + n(1_(ℓ₂)) has ℓ₀ on (0, 1], but n(1_(ℓ₁) ⊔ 1_(ℓ₂)) = shift_1 o; n(const_c ⊔ const_e) = shift_(max(c, e)) o | holds without ⊤ |
| 11.4 | strictness without exactness | non-exact realisation: d(n(1_(ℓ₁)), n(1_(ℓ₂))) = 0 < 1; finite-length realisation: 1 = 1 | holds (G3) |
| 12.1 | speed 0; trees vs flats; is (c) sharp | ℝ, γ(t) = ct: f_t(n) = cn − n²/(2t) → cn, (c) an equality; ℝ²: b = x; tripod: b = distance to O on the first leg, minus it on the others, not affine | holds |
| 12.2 | ev of constants; one step | ev(const_c) = o; ev(1_ℓ) = K² on (−∞, −1/2], ℓ on (−1/2, 1/2], at distance ‖1_ℓ°‖ = 1/2 | holds |
| 12.3 | the pairing at its own point; two lines | b_y(ev y) = ‖y°‖² = 1/4 by (d) and (e) together; y = 1_ℓ, z = 1_(ℓ′): b_y(ev z) = M(y°, z°) = −1/4 | holds |
| 12.4 | trivial g, σ; automorphisms | identities give nothing; a_h with σ(y) = h·y satisfy the hypotheses | holds |
| 12.5 | exactness; E = K | r(S + S′) = r(S) + r(S′), so Λ is an isometry; Λ(const_c) = shift_c o | holds |
| 13.1 | sign of the bracket | z = K² on (−∞, −1/2], ℓ′ on (−1/2, 1/2]: B_(1/2) = 1/4 − 0 = 1/4 if ℓ′ = ℓ, 1/4 − 1/2 = −1/4 if not | holds |
| 13.2 | normalisations; sharpness of (e) | h(o, shift_c o) = c; h(r(ℓ), shift_c o) = c/2; S = 0, S′ = o, n = scale_(−φ) o: difference φ = φ·(1 − 0) | holds; (e) sharp |
| 13.3 | projection; permutation; S = S′ = S″ | o², first projection: 2·ind n ≤ ind n + ind n; swap preserves h(o², n) = 2·ind n | holds; (a), (b) outlined |
| 13.4 | constant in (d); equality in (c) | x = scale_φ o, x′ = scale_(−φ) o: d² = 4φ², rel(x′, x) = 2φ, rel(x, x′) = 0, so 4φ² = 2φ·2φ; x = shift_c o, x′ = o: rel = c = d | 2φ replaces 4φ |
| 13.5 | two lines; constants; layer formula | y = 1_ℓ, n = ev(1_(ℓ′)): both sides 1/4 or −1/4; const_c: both 0; layer formula for F = shift_c o and ind H = 0: both sides equal −d(H, o)²/(2ξ), and in general through the reflection 1.2(c) | holds; outlined |

## Suppliers

- **ContinuousRankLatticesAndFiltrations** (earlier in the merge order): §§1.1–1.4, 3.1–3.3, 4.2–4.4, 5.1, 5.3, 6.4, 7.2, 9.1–9.3, 10.1–10.3, 11.6, 12.1, 12.3. The numbers were checked against its accepted package README.
- **CATZeroSpaces** (on main): §1.1 (the midpoint criterion on a complete space) and §3.1 (geodesically convex sets).
- **Tau Ceti** at the pin: the CAT(0) predicate, geodesic segments and their uniqueness, Reshetnyak's inequality, convexity of the squared distance, Busemann functions and their approximants.
- **Mathlib** at the pin: Stieltjes measures, right derivatives of convex functions, the Lebesgue integral and Tonelli, Hölder, `Module.length` and its additivity, Smith normal form over a principal ideal domain, determinants and adjugates, `padicValInt`.

No supplier is among the roadmaps the brief excludes.

## Notions moved down

- **12.1 Squared Busemann limits of constant-speed rays.** Its owner is CAT(0) metric theory: CATZeroSpaces excludes the boundary at infinity, and ContinuousRankLatticesAndFiltrationsPartII states it (its 3.1) but is not earlier in the merge order. It is planned here in a section of its own, whose locator paragraph says where it belongs, and it rests only on Tau Ceti Busemann functions and convexity of the squared distance.

## Proposed Part IIs

None. The later roadmaps of the family the filed text names (saturated realisations of finite-mass systems, local systems at primes, arithmetic Gaussian geometries, the asymptotic place, Arakelov degrees) are listed under Downstream consumers as roadmaps that would use this one; they are not parts of it.

## Gaps

None. Every target has a locator in AAC26. 4.5, 6.1, 6.2 and 12.5 have no source statement; their locators say so and name the nearest file, and their routes are complete.

## Ownership checks

- **Shift lattices, lattice and closed systems, places, local heights of pure subspaces.** `roadmaps grep` on main and the open roadmap pull requests finds no other owner. "shift lattice" and "squared Busemann" have no match. The matches for "lattice system" and "closed system" are other senses (statistical mechanics, positive systems, lattice systems of O-modules on Hilbert modular varieties, scattering diagrams), and those for "local height" are arithmetic local heights (AnabelianGeometryAndNonabelianChabauty, ArakelovGeometryAndAbelianHeightsPartII, HeightsRationalPointsAndObstructions, AdelicAlgebraicGroups, AutomorphicLFunctionsAndLocalFactors). The neighbours named in the triage were rechecked: the cone theorem for filtrations (ContinuousRankLatticesAndFiltrationsPartII 7.2) is not re-planned, since 2.4 states only the instance; Bruhat–Tits lattices (ReductiveGroupsPartII) have integer shifts only and are a non-example (1.1, 3.1); Weil and canonical local heights and Arakelov slopes are different objects (Conventions, Names); ClassicalArithmeticCompletion 3.3 and 3.40 are comparisons for 7.2 only.
- **Squared Busemann limits.** Moved down (above).

## Sources

- **AAC26** is the only manifest entry, under the same key as in ContinuousRankLatticesAndFiltrations. Its `cited_for` lists the 47 design sections. The manifest passes `sources check` with 0 problems.
- The files named in the locators were read through the sources service at commit 91ea0fd.
- Nothing was requested and no source was unreadable.

## Mechanical checks

The plan validator and design summary:

```text
validate_plan: []
design_summary: design of LatticeSystemsWithRealScalingAndPlaces: 13 layers, 47 targets, 113 tests, 0 gaps
```

The plan's target ids match the README's sections one to one, and every `roadmap:` prerequisite is among the declared supplier sections.

The dependency check (gate, `--only LatticeSystemsWithRealScalingAndPlaces`):

```text
candidate: LatticeSystemsWithRealScalingAndPlaces is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
depcheck: 40 roadmaps, 150 edges, 0 problem(s)
```

The full gate on a scratch copy of the README, with a placeholder `Suggested.lean` and `metadata.toml`:

```text
gate LatticeSystemsWithRealScalingAndPlaces: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: LatticeSystemsWithRealScalingAndPlaces (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

Both failures are artefacts of the scratch copy: the roadmap is not yet in the merge order, and the copy is not a git checkout.

`roadmaps resolve` on the README:

```text
Checked against main (e8b01b4) and 386 open roadmap pull requests at their heads (index of 2026-12-17T08:23:57Z). Only what is found nowhere is listed; these are leads to check, not verdicts.
Cross-roadmap citations found nowhere: None.
Lean names found nowhere: None.
```

The resolver does not check library names. Every backticked Mathlib and Tau Ceti name in the README, and every `mathlib:` and `tauceti:` prerequisite in plan.json, was checked by hand against the pinned trees (Mathlib 9a422c5, Tau Ceti f98bd9c) and found with its namespace and file. The check made one correction: `ConvexOn.continuousOn` does not exist, and the README cites `ConvexOn.continuousOn_interior`.
