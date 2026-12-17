<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37004#issuecomment-7800481234 -->
Red team round 2 pass b (claude) of a0a5aef

Verdict: accepted

**Source independence:** 13 passages compared with 3 sources (README 1.1, 8.1, 10.2, 11.4, 11.6, 12.3, 12.5, 13.1, 13.2 and 13.3 against the AAC26 files cited there; 10.1 against Li21 Definition 3.1; 1.1 and 1.2 against Loc10 Definition 3 and Lemma 4), none shared: AAC26 is Lean code and the README is prose in its own notation; largest share AAC26, 114 of 118 locators; contents compared with AAC26's folders (MeasuredSystems, FiniteMassSystems, LatticeSystemsAndDegrees, L2Filtrations, MetricUltralimits): independent, five folders against thirteen layers, and Layers 1, 3, 8, 10, 11, 12 and 13 each cite two or more folders.

**Research link:** the headline targets are the lattice, filtration and submodule-system framework of the Lean development of Alpöge, Anonymous and Claude (readable edition Sutherland, 2026, unrefereed); relative sizes are compared with Li's bivariant Sylvester rank functions (2021), the rank distance with Lochmann's valuation metrics (2010), and 1.4(c) places finite von Neumann algebras among the examples. Rests on the README's References and the three texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and two format notes, none blocking. Second pass: every round-1 remark is repaired at this head and no repair introduced an error; the full pass was run again on all 47 targets and all 34 declarations, and nothing was refuted.

Source independence: 13 passages compared with 3 sources (README 1.1, 8.1, 10.2, 11.4, 11.6, 12.3, 12.5, 13.1, 13.2 and 13.3 against the AAC26 files cited there; 10.1 against Li21 Definition 3.1; 1.1 and 1.2 against Loc10 Definition 3 and Lemma 4), none shared: AAC26 is Lean code and the README is prose in its own notation; largest share AAC26, 114 of 118 locators; contents compared with AAC26's folders (MeasuredSystems, FiniteMassSystems, LatticeSystemsAndDegrees, L2Filtrations, MetricUltralimits): independent, five folders against thirteen layers, and Layers 1, 3, 8, 10, 11, 12 and 13 each cite two or more folders.

Research link: the headline targets are the lattice, filtration and submodule-system framework of the Lean development of Alpöge, Anonymous and Claude (readable edition Sutherland, 2026, unrefereed); relative sizes are compared with Li's bivariant Sylvester rank functions (2021), the rank distance with Lochmann's valuation metrics (2010), and 1.4(c) places finite von Neumann algebras among the examples. Rests on the README's References and the three texts read.

## Round-1 remarks at this head

| round-1 remark | repaired passage at a0a5aef | status |
|---|---|---|
| pass a F01 and pass b F01 (P2): "total rank 1", "mass 1", "a copy of ℝ" without excluding the zero space | 1.4(a): "For V ≠ 0, normalised dimension dim/dim V gives total rank 1", with the new Check "The zero space in (a)"; 12.1 Check: "For a nonzero finite-dimensional space V over K"; 13.2 Check: "For n ≥ 1 and the field system of K^n"; 13.3 Check: "For nonzero finite-dimensional spaces V, V′"; 6.2 Check: "when val(⊤) > 0 the constants form a closed copy of ℝ, and when val(⊤) = 0 they all coincide with the one L² filtration" | repaired; recomputed at V = 0 (one-point lattice, val(⊤) = 0, excluded by the new hypothesis) and at V = K (dim/1, total rank 1) |
| pass a C01: normality cited from V4.Normality | route of 1.4(c): "normality, which VonNeumannAlgebras V4.Core defines as preservation of bounded increasing nets"; the *Needs* line, the "Stated elsewhere" list and the contract cite V4.Core for normality and V4.Normality for the tracial predicate | repaired; V4.Core and V4.Normality opened on main and say this |
| pass a C02 and pass b C02: the Lean rank–nullity statement is three rewrites | the declaration is gone from `Suggested.lean`; module docstring: "apart from rank–nullity in a measured system (README 10.2) … kept in the README only"; Conventions: "Every headline statement is in the Lean file, apart from rank–nullity in a measured system (10.2)"; 10.2 keeps the statement | repaired; the three steps (axiom (iv) with D = 0, then (ii), then (iii) for 0 ⊆ A ∩ ker t ⊆ A) rechecked by hand |
| pass a C03: excluded subjects assigned to roadmaps that cannot be opened | Scope: "planned for later roadmaps of the source family (… and roadmaps planned under the names ArithmeticGaussianGeometriesPartII … and EntropyProfilesAndGaussianModels with its Part II …)" | repaired |
| pass b C01: the pinned Mathlib has the square-matrix action | Conventions: "For square matrices, κ = ι with decidable equality on ι, `matrixAct t` is the action of t through Mathlib's scoped instance `Matrix.Module.matrixModule` … the roadmap uses rectangular matrices, so it keeps `matrixAct`"; same in the Mathlib contract | repaired; both names are in `Mathlib/LinearAlgebra/Matrix/Module.lean` at the pin |
| pass a N01 and pass b N01: *Needs* omissions and the guide sentence | 8.1 and 6.4 list 3.2; 3.4: "This case is a forward example: the Checks of 10.3 apply 3.4 to it"; 4.3: "This is a forward reference, and (a)–(e) do not use the moments"; guide: "apart from one Check of 10.3"; 5.1 lists 3.1 and 12.1 lists 9.3 | repaired; no cycle (5.1(c)'s convergence uses only the marginals of 4.3(a)) |

No repair introduced an error: each changed sentence was recomputed (rows 1.4, 6.2, 12.1, 13.2, 13.3 of the table below).

## C01 — 13.3 states independence over a commutative ring, and the source's definition is over a field

13.3 says "The source states independence without the mass hypothesis", which a reader takes to mean that the mass hypothesis is the only difference. The source's definition (AAC26, P/Framework/BinaryFormFiltrations/LocalConditionsAtPoints/Indep.lean; AAC26 line 19 of that file's extraction) is for a finite-mass system over a field, in the lowest universe; 13.3 is for a commutative ring R. The statements (a) and (b) are proved in 13.3 itself and hold over any commutative ring (W ⊠ W = W in one coordinate gives mass = mass², and strictness gives W = 0 at mass 0), so nothing is false. The source line would say so, as 4.1 and 11.2 already do for their own generality: "The source states independence over a field and without the mass hypothesis; the statement over a commutative ring is this roadmap's."

## N01 — The filtration of the Check "Bounded increments are needed" of 3.4 is given only for a > 1

"x_a = min(1, a^(−3)) for a > 1" leaves x_a undefined for a ≤ 1 (and for a ≤ 0 the formula is not a value in [0, 1]). With x_a = 1 for a ≤ 1 the Check computes as claimed: (5) is ∫_0^1 a da + ∫_1^∞ a^(−2) da < ∞ and the image has a·a^(−3/2) = a^(−1/2), not integrable. Write "x_a = 1 for a ≤ 1 and a^(−3) for a > 1".

## N02 — The *Needs* line of 5.3 omits 4.3

The separation step of 5.3 uses rel(x_a, y_a) = ν{s ≥ a > t}, which is 4.3(c), and its Check uses 4.3(b); the line lists 1.2 and 5.1 only. No cycle arises (4.3 precedes 5.1).

## The adversarial pass: computed instances

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 modularity | x ≤ z, u = x ⊔ (y ⊓ z), v = (x ⊔ y) ⊓ z | val(u) = val(x) + val(y ⊓ z) − val(x ⊓ y); val(v) = val(x ⊔ y) + val(z) − val(y ⊔ z) = the same | true | none |
| 1.1 Check pentagon | 0 < a < c < 1, b | (i) gives val(a) = val(1) + val(0) − val(b) = val(c), against (ii) | true | none |
| 1.1 Check subgroups of ℤ | 3ℤ, 2ⁿℤ; val(nℤ) = Σ_p 2^(−p)2^(−v_p(n)) | join ℤ, meet 3·2ⁿℤ; limit gives val(ℤ) = val(3ℤ); for the weight: gcd/lcm give min/max of v_p, values on 2ⁿℤ tend to Σ_(p≠2) 2^(−p) > 0 = val(0) | true; (iv) independent of (i)–(iii) | none |
| 1.1 Check chains; integer ranks | ℚ ∩ [0, 1], ℕ; `TauCeti.RankDegree` (fields `rank_strictMono`, `rank_sup_add_rank_inf` at the pin) | rational approximations of 1/√2 have no bound of val 1/√2; bounded monotone ℕ-sequences are stationary | true | none |
| 1.2(a), (c) | general; [0, 1] with (0.1, 0.6, 0.3, 0.9); two lines in K² | (a ⊓ b) ⊔ (b ⊓ c) ≤ b with meet ≤ a ⊓ c; one-variable bound sums to val(a ⊔ b) − val(a ⊓ b) by (i) on (a ⊔ b, c) and (a ⊓ b, c); 0.3 + 0.2 = 0.5 = 0.2 + 0.3; 0 ≤ 4 | true | none |
| 1.3(b), (c), (d), (e) | D = [0, 1/2); three lines of K²; ℕ; empty directed set in `isLUB_inf_image` | rel(x, b) ≤ val(e) − val(e_n) → 0; join 1/2; ℓ₃ ⊓ (ℓ₁ ⊔ ℓ₂) = ℓ₃ ≠ 0; s = ⊥ and the image is empty, least upper bound ⊥ = b ⊓ ⊥ | true | none |
| 1.4(a)–(c) | V = 0, K, K²; Lebesgue on ℝ; M₂(ℂ); ℓ∞ on two points | V = 0 excluded; K² lines 1/2; classes of [0, n] unbounded, no ⊤; projections of M₂(ℂ): 0, 1/2, 1 | true | none |
| 2.1 staircase | m = 1; m = 2; [0, 1] with u = (0.8, 0.3), w = (0.5, 0.9); pentagon u = (c, a), w = (b, 1) | u₁ ⊓ w₁ both sides; (u₁ ⊓ w₁) ⊔ (u₂ ⊓ w₂) = u₁ ⊓ (u₂ ⊔ w₁) ⊓ w₂ by two modular laws; 0.5 = 0.5; a ≠ c | true; modularity needed | none |
| 2.2 meet formula | two lines, s = {(2, 1), (1, 2)}, t = {(2, 2)}; empty s | E(s) = K², E(t) = 0, right side 0; empty join ⊥ | true | none |
| 3.1 Checks | X square-integrable; Cauchy; X = 0 with strict level sets; val(⊤) = 0 | ∫_0^∞ aμ(X ≥ a) da = E[(X⁺)²]/2; tail 1/(πa); meet at 0 is ⊤ ≠ ⊥; ⊤ = ⊥ | true | none |
| 3.2 | 1_⊤, 1_⊥, shift of const; p = 1; one-point lattice | const_1, const_0, const_(c+e); const_(β₁) | true | none |
| 3.3 | φ = s + c, constant, ts, clamp, θ + δ⌊(s − θ)/δ⌋, −s, s³; U_a open and closed; inf U_a → ±∞ | U_a = [a − c, ∞), ℝ or ∅, [a/t, ∞), ℝ / [a, ∞) / ∅, [θ + δ⌈(a − θ)/δ⌉, ∞), (−∞, −a] (join ⊤, (4) fails); density abs(s)^(−4): E[X²] < ∞, E[X⁶] = ∞; left-continuity in both cases of the route; bounds b ≥ a/C − 1 and b < 1 + a/C | true | none |
| 3.4 | f with val′∘f = val; interval map; doubling; f ≡ ⊤; √ on [0, 1] | C = 1, 1, 2; (4) fails; a·a^(−3/2) not integrable | true | N01 |
| 4.1 | product; diagonal; G = 1 on {a + b ≤ 0, a ≤ 1, b ≤ 1}; G = 1 on {a < 0, b < 0}; G = 1 − σ(a) − σ(b) | rectangle sum 1 − 1 − 1 + 0 = −1; limit 1 against value 0 at a = 0; G(3, 3) = 1 − 2·0.9526 = −0.905; joint left-continuity from (b) and (c): G(a_n, b_n) − G(a, b_n) ≤ G(a_n, b₁) − G(a, b₁) → 0; coupling {Y ≥ b} = ⋂_(c<b) {u < g_c} | true; each hypothesis needed | none |
| 4.2, 4.3 | 1_(ℓ₁), 1_(ℓ₂) with normalised dimension; x = y = 1_ℓ | ν(Q(1, 1)) = 0, ν(Q(1, 0)) = ν(Q(0, 1)) = 1/2, ν(Q(0, 0)) = 1, so ν = (δ_(1,0) + δ_(0,1))/2; (δ_(0,0) + δ_(1,1))/2; ν([1, ∞) × (−∞, 1)) = 1/2 = rel(ℓ₁, ℓ₂); M = 0 and 1/2; μ_(1_S) = (val(⊤) − val(S))δ₀ + val(S)δ₁ | true | none |
| 4.4 | x = 1_ℓ, φ = 2s, ψ = id; shift | (δ_(0,0) + δ_(2,1))/2; m(shift_c x) = m(x) + c·val(⊤) | true | none |
| 5.1–5.3 | constants; two lines; const_0, const_1, const_2 | I(x, y, r) = ∫ max(s − t − r, 0) dν; 2∫_0^∞ max(u − r, 0) dr = max(u, 0)²; d² = val(⊤)(c − e)²; 1/2 + 1/2 = 1 = rd(ℓ₁, ℓ₂); ∫ rd = 1 = val(⊤)^(1/2)d; 4 = 2 + 2 with s = 1/2 | true | N02 |
| 6.1–6.4 | const_(−1/n) → const_0; uniform X with δ = 1/n; 𝒮 = {⊥, ⊤} | d = val(⊤)^(1/2)/n, value ⊥ against ⊤ at a = 0; E[(X − ⌊nX⌋/n)²] = 1/(3n²); d² ≤ 2A∫ rd on [−A, A] | true | none |
| 7.1, 7.2 | two lines; 1_ℓ ∗ 1_ℓ; X uniform and Y = −X; const_c; val(⊤) = 2 | c′ < 1: join contains ℓ₂ and ℓ₁, so K²; c′ > 1: 0; const_1; law (δ₀ + δ₂)/2 = 2·1_ℓ; N₀ = ⊥ against (x ∗ y)₀ = ⊤; n_c ≤ N_c ≤ n_(c″); x ∗ const_c = shift_c x; m = 2, shifts give 0 and −2 = 2(1 − 2) | true | none |
| 8.1 | z = 1_(ℓ₁), 1_(ℓ₃); S = ℓ₁, T = ℓ₂ | M(1_S, x) = ∫ t dσ_(x,S); 1/2 + 0 ≥ 1/2 + 0; 1/2 > 0 + 0; d(1_S, 1_T)² = rel(S, T) + rel(T, S) | true | none |
| 8.2, 8.3 | deg = val; deg = −val²; deg ≡ 1; ties in β + γ; level beyond β_p | g(D) ≤ Σ_(r∈D) w(r) from supermodularity on (D ∩ D_k, D_(k−1)); −1/4 − 1/4 = −1/2 against −1; divergent; tied grid points are incomparable, so initial segments stay upper sets; F({β ≥ c}) = x_c including ∅ ↦ ⊥ | true | none |
| 9.1–9.4 | W = K; W = 0; ℤ/4; ℤ/2 × ℤ/4 with (a, b) ↦ (a, b + 2a); empty ι | lines K·(v₁, v₂) as column images; 2W = W[2] = {0, 2}; the map is linear of order 2 and moves (1, 0) to (1, 2); W^∅ = 0; rectangle products of dimension 1 and 2 | true | none |
| 10.1, 10.2 | field system; K[x]; rel ≡ 0; A = K·(1, 1), t = (1 1) in char ≠ 2 and char 2 | monotonicity, triangle, four contractions from (i)–(iv); 1 = 1 + 0 and 1 = 0 + 1; rank(A + D) − rank(D) = rank(A) − rank(A ∩ D) | true | none |
| 10.3 and its Lean statement | finite length; ι empty; power map | card(∅)·mass = 0; rel(A, B) = rank(A) − rank(A ∩ B) finite, so `ENNReal.ofReal` loses nothing | true | none |
| 11.1–11.3 | ψ the inclusion; ψ ≡ F^ι; total preorder; inclusion | K = 0; K = F; zero system; φ injective; ψ(tA) = tψ(A) + K^κ; preimages pass to F/K because ψ(B′) ⊇ K^κ | true | none |
| 11.4, 11.5 | [0, 1] with a_(n,i) = ⊥ for n < i, ⊤ for n ≥ i; fields; unbounded masses | each a_n has val 0, coordinatewise join has val 1, diagonal bound ⊥; diagonal bound without completeness of the M_i: rel(B, A_k) ≤ ρ_∞ − ρ_k → 0; mass 1; rel(W, 0) = ∞ | true | none |
| 11.6 | M complete and strict; rel ≡ 0; c = 0 | image closed; N zero; ψ(W) = ψ(0) forces P = 0 | true | none |
| 12.1–12.5 | GL(V), V ≠ 0; K × K; K[x] with A = K[x]_(≤3), B = K[x]_(≤1); V = K² ⊇ ℓ ⊇ 0; 𝒰 = {ℓ} | mass 1; mass 2 with the diagonal not distinguished; mass 2 in an infinite-mass strict complete ambient; lax map ℓ′ ↦ V/ℓ × 0, ℓ ↦ 0 × ℓ, rank telescopes; ℓ′ ⊓ ℓ″ = 0 against V/ℓ × 0; generated family {0, ℓ, K²}: ℓ ⊗ X ⊕ ℓ′ ⊗ Y with Y ⊆ X ⊆ K | true | none |
| 13.1–13.3 | K^n with n ≥ 1; e₁₁, e₂₂; ℤ/2 × ℤ/4; V ⊗ V′ with V, V′ ≠ 0; mass 2 | ρ = rank/n; 1/2, 1/2, 1, 0; rd(graph f, graph g) = 2 mass − 2(mass − ρ(f − g)); S ⊠ T = (A′ ⊗ V′^κ) ∩ (V^ι ⊗ B′) = A′ ⊗ B′; mass = mass² fails at 2 | true | C01 |
| `Suggested.lean`, 16 theorems | each against its README section, binders and instances | no section `variable`; every hypothesis is in the signature; `filtrationDist` uses integrals that converge for L² filtrations (the integrand is ν{s ≥ a > t + r}, a difference of monotone functions of a); `exists_surjective_isSystemHom` has W′ in `Type (max u v)` as 11.2 says | README and Lean agree | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4(c) | VonNeumannAlgebras Layer 2 | yes, on main | yes | complete projection lattice, Vigier's theorem with the supremum as strong limit, Kaplansky's parallelogram law |
| 1.4(c) | VonNeumannAlgebras V4.Core | yes, on main | yes | normality of a bounded positive functional as preservation of bounded increasing positive nets, `IsNormalFunctional` |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes, on main | yes | "own the tracial predicate" |
| 1.4(c) | VonNeumannAlgebras Layer 5 | yes, on main | yes | `exists_faithful_tracialState` for a II₁ factor and the trace-range theorem |
| 1.4(c), Scope | VonNeumannAlgebras V5.LatticeFinite | yes, on main | yes (named as owner, not used) | P(M) modular exactly when M is finite |
| 8.2 | MatroidOptimization 4.2–4.3 | yes, on main | comparison only | Lovász extension and base polytope |
| 8.2 | CooperativeGames 2.3 | yes, on main | comparison only | marginal vectors of convex games |
| 4.1, Scope | CopulasAndDependenceBounds | yes, on main | boundary only | its scope section leaves the function-level characterisation of copulas aside |

Dependency check:

```
depcheck: 38 roadmaps, 143 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. VonNeumannAlgebras, the only roadmap supplier, is the line before this roadmap in the merge order and is on main.

## Verified sound

- Declarations read: 34 (8 structures, 9 definitions, 1 instance, 16 theorems), each compared with its README section and with its elaborated signature. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder, no hypothesis containing its conclusion; every definition has a real body.
- Targets read: 47 (1.1 to 13.3), every line of the README, with every Check and worked example recomputed (table above).
- Headlines of the Summary: four groups; all stated in `Suggested.lean` except rank–nullity in a measured system, which the module docstring names with the reason (three applications of the axioms). No stand-in. Padding probe: no remaining declaration follows by one tactic or one library lemma.
- Locators verified: Li21 Definition 3.1 and Theorem 3.3 (Li21 lines 231 and 290), Loc10 Definition 3 and Lemma 4 (Loc10 lines 129 and 140), and all 59 distinct AAC26 files the README cites are present at the cited paths; 16 of them opened and matched to the section that cites them (RealValuedLattice, FiniteMassSubmoduleSystemSub, Indep, KillScalar, FinrankLeMinpoly, ExistsLimSig, GenClosure, IccSub, WittVector, SizeBound, TransitionMap, ShiftIsCompl, Length, ComapSubmodule2, SubBot, FramePre).
- Library names: 62 Mathlib and Tau Ceti declarations of the supplier contracts found at the pins in the files named, among them `Module.length_eq_add_of_exact`, `Submodule.height_strictMono`, `MeasureTheory.Measure.ext_of_Ici`, `MeasureTheory.ext_of_generate_finite`, `MeasureTheory.Measure.rnDeriv_le_one_of_le`, `Matrix.Module.matrixModule`, `TauCeti.FiniteMeasuredSets.dist_mk_mk`, `TauCeti.RankDegree`, `TauCeti.IsSubmodular`.
- Checks tested: all Check items of the 47 sections; none false, none vacuous.
- Sibling citations checked: 8 (table above). Ownership by object searched in the roadmaps on main and at the open heads for bivariate survival and distribution functions, 2-increasing functions, rank distances and metric lattices, submodule systems, Sylvester rank functions, positive primitive subgroups, sup-convolution and ultraproducts of lattices: no second owner. No pinned Mathlib or Tau Ceti declaration states a target of this roadmap.
- The pull request changes only the package folder; `additions.json` is empty and no gap is declared. No pull-request number, process word or machine path in the README or the Lean file.

## Not verifiable

- 11.2 and 11.5(a) are outlines, as the Conventions say; the witness construction and the elimination lemma of 11.2 were checked only on the boundary instances above and against the shape of the source's theorem.
- The other 43 AAC26 files were confirmed to exist at the cited paths but not opened; their sections were checked mathematically.
- Whether the published version of Li21 keeps the arXiv numbering (the README cites the arXiv numbering and says so).
- ContinuousRankLatticesAndFiltrationsPartII, LatticeSystemsWithRealScalingAndPlaces and RealisationOfMatrixRankFunctionals exist on the board as target files only, so the lists under "Downstream consumers" ("is planned to use") could not be checked against a text.
- No Lean was elaborated in this pass; signatures were read from the file and from the elaborated types supplied with it.

## Source issues

- none

## For the human reviewers

- **Scope.** 114 of 118 source locators point to AAC26, which the README's References call machine-written and unrefereed (a Lean repository at one commit); Li21 and Loc10 are comparisons on which no statement rests.
- **Licence.** The structures of `Suggested.lean` restate, renamed, AAC26's definitions (its RealValuedLattice, SystemsOfSubmodules and MeasuredSubmoduleSystem files; repository AndrewVSutherland/alpoge-anon-claude); `sources.toml` records Apache-2.0.
- **Licence.** `sources.toml` records AAC26 as `author-page` with authors Alpöge and Sutherland, while the README's reference adds "Anonymous and Claude"; whether the editor's repository counts as an author's page is a human's call.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a0a5aef02eda130600147b1938592f8986fcae3f", "job": "RT-ContinuousRankLatticesAndFiltrations~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
