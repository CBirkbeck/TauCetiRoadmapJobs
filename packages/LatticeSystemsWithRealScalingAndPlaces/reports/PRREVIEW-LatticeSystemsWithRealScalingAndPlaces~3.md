# Review of LatticeSystemsWithRealScalingAndPlaces (pull request #7030 at f68dd28)
**Verdict:** accepted

**Summary.** Possibly out of scope: every headline and central notion has the unrefereed AAC26 Lean repository as its only source. Accepted: no statement, Check or route was found false, the fifteen sampled sections agree with the source files they cite, and the Lean file elaborates with `sorry` as its only warning and states every headline the README names. There are four small corrections (three about the pull request's description, one about the reduction to mass 1 being absent from the Lean file) and one format note, none blocking. Three points are left to the human reviewers: the scope, the closeness of the Lean structures to those of AAC26, and the two theorems that ContinuousRankLatticesAndFiltrationsPartII states as well.

## C01 — The description says that neighbouring roadmaps cite this one for the Hadamard space of L² filtrations and for squared Busemann limits; at their heads none does.

The summary block ends its second paragraph with "Neighbouring roadmaps cite it for the Hadamard space of L² filtrations and squared Busemann limits." A reader takes from this that the neighbour imports the two theorems. At its head, ContinuousRankLatticesAndFiltrationsPartII states both itself (its 3.1, squared Busemann limits, and its 7.2(a), the L² filtrations form a Hadamard space), lists squared Busemann limits among what it owns, and its only mention of this roadmap (in Downstream consumers) says that this roadmap "uses nothing here" and states the two results itself. No other open roadmap or roadmap on main cites 2.2, 2.4 or 12.1.

The smallest change is to the sentence: "ContinuousRankLatticesAndFiltrationsPartII states the Hadamard space of L² filtrations and squared Busemann limits as well; this roadmap, earlier in the merge order, is the one to cite for them (Scope and ownership)."

## C02 — The description says that everything named in the README other than the suppliers is a consumer; the README also names neighbours that are neither.

The Dependencies paragraph of the description ends "everything else named in the README is a consumer, not a prerequisite." Under "Boundaries with neighbours" the README names ContinuousRankLatticesAndFiltrationsPartII, ReductiveGroupsPartII, ArithmeticDynamics, AnabelianGeometryAndNonabelianChabauty, TropicalAndBerkovichArithmetic, SlopesOfHermitianVectorBundles, ClassicalArithmeticCompletion, GibbsMeasuresAndTheIsingModel and MetzlerMatricesAndPositiveSystems, and under "Not here" RealisationOfMatrixRankFunctionals, which "neither uses nor is used by this roadmap". None of these is a consumer.

Write "everything else named in the README is a consumer or a neighbouring roadmap, not a prerequisite."

## C03 — The opening paragraph of the description announces a list that is not there.

The first paragraph of the prose ends "On top of this the roadmap builds:" and the next paragraph begins "Roadmap folder …". A reader looks for the items and finds none. Either end the sentence where the list was meant to stand, for instance "On top of this the roadmap builds lattice systems and closed systems over a commutative ring, the closed system of real filtrations of a module of finite length, and places, the pairing b and local heights", or drop the sentence; the summary block already says the same.

## C04 — The reduction to mass 1 (9.1) is what the description says the planned consumers rest on, it is statable at the pins, and the Lean file leaves it out as "not a headline".

The description's summary says that the two planned consumers "rest on its systems and the reduction to mass 1", and Downstream consumers gives 9.1–9.3 as what the representation theorem of EntropyProfilesAndGaussianModelsPartII would use. The Conventions (Formal statements) and the module docstring of `Suggested.lean` say that 9.1 serves later roadmaps and is not a headline, and state nothing for it. An implementer who reads the Lean file as the acceptance test therefore finds no test of the one construction a named consumer depends on.

The statement is writable against the definitions the file already has. In a copy of the file, with the binders of `IsClosedSystem.exists_saturation`, this elaborates:

```lean
theorem IsClosedSystem.exists_reduction (h : IsClosedSystem D rel o L shift C scale) :
    ∃ (W' : Type v) (_ : AddCommGroup W') (_ : Module R W')
      (D' : (ι : Type) → Set (Submodule R (ι → W')))
      (rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞)
      (e : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W)),
      IsStrictCompleteSystem D' rel' ∧ rel' Unit ⊤ ⊥ = 1 ∧ ∀ (ι : Type) [Finite ι],
        (∀ X ∈ D' ι, ∀ Y ∈ D' ι, (e ι X ≤ e ι Y ↔ X ≤ Y)) ∧
        e ι '' D' ι = {S | S ∈ C ι ∧ scale ι 1 (coordPower o ι) ≤ S ∧ S ≤ coordPower o ι} ∧
        ∀ X ∈ D' ι, rel' ι X ⊥ = ENNReal.ofReal (closedLocalRank rel o scale ι (e ι X)) := by
  sorry
```

It would be natural to add 9.1 in this style, with the two formulas for images and preimages, beside `IsLatticeSystem.exists_isClosedSystem`. If it is left out by choice, the docstring would say that it is statable and why it is not counted among the headlines, and the description would not present it as what the consumers rest on.

## N01 — The *Needs:* line of 5.4 does not list 3.2.

The purity step of 5.4(a) applies the directed distributive law "in L(ι)", by the route of ContinuousRankLatticesAndFiltrations 1.3(d). That route needs L(ι) to be a real-valued lattice, which is 3.2(c); 3.2 reaches 5.4 only through 5.1. Add 3.2 to the line and to the layer's Dependencies.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 measure of a pair (sampled) | ℝⁿ; F and shift_s F; reflection | μ = Σ δ_(F_i−G_i); μ = rank·δ_s, first moment s·rank; AAC26 CG/MeasureMassUnivIntegrableData.lean lines 19–25, 38 | agrees | none |
| 1.4 distance, `shiftDist`, `IsShiftLattice.exists_metricSpace` | shift formula in ℝⁿ; equality case of (e); flow in one direction | ∫(a+s)² dμ expands to the formula; μ = δ_(−2φ), d² = 4φ² = δ·rd; distance abs(a − a′) | agrees | none |
| 1.5 meets, joins, morphisms (sampled) | ℝⁿ; swap and base-moving map on ℝ² | equality coordinatewise; (1,0) ↦ (0,1) and (0,0) ↦ (1,−1), not L²; AAC26 CG/SubmoduleEqTop.lean line 62, CG/Isometry.lean line 68 | agrees | none |
| 2.1, 2.2 `completeSpace_and_isCATZeroSpace`, `isLUB_range_inf_shift_of_isGeodesicSegment` | ℝⁿ; three lines of K²; H = γ(τ); rank 0 | M_τ = (1−τ)F + τG; 1/4 ≤ 3/4; right side at γ(τ) is τ(1−τ)D²·0 = 0; one point | agrees | none |
| 2.4 filtrations as a shift lattice | two one-step filtrations of K²; heavy tail on [0, 1] | ρ(r) = max(1−r, 0)/2, d² = 1; join const_(1/2), at distance 1/2 from each end; first moment finite, second infinite | agrees | none |
| 3.2 `IsLatticeSystem.isShiftLattice` (sampled) | E = K, ι = 2, lines ℓ ≠ ℓ′; empty ι | ind 1, 1, 0, 2 and rel(A, B) = 1; rank 0, one lattice; AAC26 LSD/LatticeSystem.lean lines 91–146, 151 | agrees | none |
| 3.3 split sequences, products (sampled) | Y = ℓ₁, D = ℓ₂, ker p = ℓ₃; D = 0 | left 1, right 0 without D ⊆ Y; 1 = 1 with it; AAC26 LSD/LatticeSystem.lean lines 166–169, 198, 220 | agrees | none |
| 4.1 `IsClosedSystem` (sampled) | S = ℓ on (−∞, 0] in K² | trunc_φ S = K² then ℓ on (−φ, 0]; rel of truncations φ ↑ ∞; AAC26 LSD/ClosedSubmoduleSystem.lean lines 19–37, over ℤ | agrees | none |
| 4.3 truncation (sampled) | S of 4.1; A = shift_1(o) | ∞ and φ; trunc_φ A = A iff φ ≥ −1; AAC26 LSD/SIdentity2.lean lines 77–93, LSD/SMembership.lean lines 114–117 | agrees | none |
| 5.2 `rel_scale_eq_mul_scalingRate`, modularity, rank–nullity | S = K² on (−∞, −1], ℓ on (−1, 0]; shift_1(o) | N_S(φ) = φ, then 2φ − 1; rate 2; 2 + 0 = 1 + 1; 2 = 1 + 1; rate(shift_1 o) = 1 | agrees | none |
| 5.4 `IsClosedSystem.exists_saturation` | same S; ℓ on (−∞, −1] | sat S = o², lr 2 = rate; saturation ℓ on (−∞, 0], lr 1 = rate | agrees | N01 |
| 6.1 `isClosedSystem_finiteLength` | (L6), (C3), (C5), (L4), completeness, images; E = ℤ/4; empty ι | s·card ι; indicator identity; monotone convergence; integer integrable tail vanishes; union regularised on the left; length 2 | agrees | none |
| 7.2 `IsClosedSystem.rel_coordPower_map_eq` | diag(2, 3); [[1, 1], [1, −1]]; v = 0; ℓ = 4 | v₂(6) = 1; v₂(−2) = 1, v₃(−2) = 0; p·o^ι = o^ι; multiplicity of 4 not additive | agrees | none |
| 8.2 induced action on X (sampled) | automorphism of E; shift_1 | [y] ↦ [h·y] preserves d; shift_1 does not fix o; AAC26 SRI/ClosedSubmoduleSystemAction.lean lines 107–117 | agrees | none |
| 9.1 reduction (sampled) | E = K, one coordinate; trial statement | subspaces K on (−∞, a], −1 ≤ a ≤ 0, rank a + 1; rank ⊤ = card ι; AAC26 FMS/Lift.lean lines 44–52, 84, 164 | agrees | C04 |
| 10.1 `IsLatticeSystem.exists_isClosedSystem` (sampled) | lattice system of 6.1; tails dropped | e = identity; (C7) fails for e(A); AAC26 TFR/ShiftPreorder.lean lines 45–60, TFR/SubEqApp.lean line 21, over ℤ | agrees | none |
| 11.2 `IsClosedSystem.exists_isFiltrationLattice` (sampled) | const_c; 1_ℓ; s ≡ ⊤; general s by the two monotone limits | shift_c(o), ind c; ind 1/2; no closed bound; M ⊆ trunc_n(U) for all n; AAC26 FH/CmpPure.lean line 63 | agrees | none |
| 11.3 monotonicity, translation, joins (sampled) | non-exact realisation through ℓ₀ | n(1_(ℓ₁) ⊔ 1_(ℓ₂)) = shift_1(o) ≠ n(1_(ℓ₁)) + n(1_(ℓ₂)); AAC26 FH/CmpPure.lean lines 83, 92, 100 | agrees | none |
| 11.4 `IsClosedSystem.latticeDist_le_filtrationDist` | exact and non-exact realisations; y′ = const_0 | 1 = 1; 0 < 1; hypothesis of (b) holds since r(⊤) = o; AAC26 FH/CmpPure.lean lines 132, 146, 158 | agrees | none |
| 12.1 `exists_tendsto_sqBusemann` (sampled) | ℝ; tripod; max norm on ℝ²; c = 0; λ = 0 | cn − n²/(2t) → cn; minus the distance; 0, −1/2, 0 and 1 ≤ 0 false; limit 0; AAC26 CG/HstTendstoCoeAtTop.lean lines 80, 103, 128, 135 | agrees | none |
| 12.3 `integral_centred_mul_le_sqBusemann` | y = z = 1_ℓ; distinct lines; Reshetnyak with x₁ = n′, x₂ = n, x₃ = γ(t), x₄ = γ′(t) | b_y(ev y) = 1/4; M = −1/4 from d² = 1 = 1/2 − 2M; bound 2·d(n, n′)·d(γ t, γ′ t) | agrees | C01 |
| 13.1 bracket and local height (sampled) | S = r(ℓ), n = ev(1_(ℓ′)) | B_(1/2) = 1/4 − 0 and 1/4 − 1/2; h(S, o) = 0; AAC26 FH/BoundedDegree.lean lines 43, 53, 58 | agrees | none |
| 13.3 sums, maps, sections (sampled) | three lines; projection of o²; diagonal | 0 ≤ 0 and −1/2 ≤ 0; 2·ind n ≤ 2·ind n; c against 2c; AAC26 FH/BoundedDegree.lean lines 124, 142, 160 | agrees | none |
| 13.5 local heights compute b (sampled) | two lines; const_c; S = o² | both sides ±1/4; 0 = 0; h = ∓2c against bound 2c; AAC26 SRI/GeometryPlace.lean line 112, SRI/GrpOverStep.lean line 225 | agrees | none |
| 6.2, 12.5 `isRealisation_unitStep_and_unitBracket` | E = K; E = K² | X a line, d = abs(c − e); d([1_(ℓ₁)], [1_(ℓ₂)]) = 1, ind 1/2 = m | agrees | none |

Downstream use: the Hadamard space of L² points (2.2; README summary), 5 clauses: shift lattice → 1.1 over ContinuousRankLatticesAndFiltrations 1.1; L² points → 1.2; d a metric → 1.4(b); complete and CAT(0) → 2.2(a) with CATZeroSpaces 1.1 and `TauCeti.IsCATZeroSpace`; geodesic point as a least upper bound → 2.1(a), 2.2(b) with `TauCeti.IsGeodesicSegment`. All in the Lean file.

Downstream use: the closed system around a lattice system (10.1; Downstream consumers, both planned consumers), 5 clauses: lattice system → 3.1 over ContinuousRankLatticesAndFiltrations 10.1; chain and tails → 3.1; closed system → 4.1; order isomorphisms preserving rel and o^ι → 10.1; compatibility with shifts, images under matrices with a right inverse, A ∩ t⁻¹B and ⊕ → 10.1. In the Lean file, with the module quantified in the universe of W.

Downstream use: the pairing bound M(y°, z°) ≤ b_y(ev z) (12.3(d); summary and "later roadmaps"), 7 clauses: continuous rank lattice of total rank 1 → ContinuousRankLatticesAndFiltrations 1.1; realisation → 11.1; L² filtrations and centring → ContinuousRankLatticesAndFiltrations 3.1, 7.2(d); n(y) → 11.2; X → 3.4; b_y → 12.1, 12.3(a); mixed moment → ContinuousRankLatticesAndFiltrations 4.3. In the Lean file, which elaborates as written.

Supplier citations of the sections (all are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations 1.1 | yes, at the head of its open pull request | yes | real-valued and continuous rank lattices; modularity; rel(a, b) = 0 exactly when a ≤ b |
| 1.2 | ContinuousRankLatticesAndFiltrations 1.1 | yes, at the head of its open pull request | yes | real-valued and continuous rank lattices; modularity; rel(a, b) = 0 exactly when a ≤ b |
| 1.2 | ContinuousRankLatticesAndFiltrations 1.2 | yes, at the head of its open pull request | yes | triangle inequality and monotonicity of rel; rd a metric, val 1-Lipschitz; joint Lipschitz bound for ⊔ and ⊓ |
| 1.4 | ContinuousRankLatticesAndFiltrations 1.2 | yes, at the head of its open pull request | yes | triangle inequality and monotonicity of rel; rd a metric, val 1-Lipschitz; joint Lipschitz bound for ⊔ and ⊓ |
| 1.4 | ContinuousRankLatticesAndFiltrations 5.3 | yes, at the head of its open pull request | yes | d is a metric, by the integrated triangle inequality d(x,z)² ≤ d(x,y)²/s + d(y,z)²/t |
| 2.1 | ContinuousRankLatticesAndFiltrations 1.1 | yes, at the head of its open pull request | yes | real-valued and continuous rank lattices; modularity; rel(a, b) = 0 exactly when a ≤ b |
| 2.1 | ContinuousRankLatticesAndFiltrations 1.2 | yes, at the head of its open pull request | yes | triangle inequality and monotonicity of rel; rd a metric, val 1-Lipschitz; joint Lipschitz bound for ⊔ and ⊓ |
| 2.1 | ContinuousRankLatticesAndFiltrations 1.3 | yes, at the head of its open pull request | yes | directed joins with val the supremum; completeness of rd; complete lattice and the directed distributive law |
| 2.2 | ContinuousRankLatticesAndFiltrations 1.2 | yes, at the head of its open pull request | yes | triangle inequality and monotonicity of rel; rd a metric, val 1-Lipschitz; joint Lipschitz bound for ⊔ and ⊓ |
| 2.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes, at the head of its open pull request | yes | directed joins with val the supremum; completeness of rd; complete lattice and the directed distributive law |
| 2.2 | CATZeroSpaces 1.1 | yes, on main | yes | on a complete pseudometric space, CN points for all pairs give CAT(0), (ii) ⇒ (i) |
| 2.3 | CATZeroSpaces 3.1 | yes, on main | yes | geodesically convex sets |
| 2.4 | ContinuousRankLatticesAndFiltrations 1.1 | yes, at the head of its open pull request | yes | real-valued and continuous rank lattices; modularity; rel(a, b) = 0 exactly when a ≤ b |
| 2.4 | ContinuousRankLatticesAndFiltrations 1.3 | yes, at the head of its open pull request | yes | directed joins with val the supremum; completeness of rd; complete lattice and the directed distributive law |
| 2.4 | ContinuousRankLatticesAndFiltrations 3.1 | yes, at the head of its open pull request | yes | L² filtrations, conditions (1)–(6) |
| 2.4 | ContinuousRankLatticesAndFiltrations 4.2 | yes, at the head of its open pull request | yes | existence and uniqueness of the joint rank measure; the rank measure μ_x |
| 2.4 | ContinuousRankLatticesAndFiltrations 4.3 | yes, at the head of its open pull request | yes | mass and marginals of ν_(x,y); the moments m and M |
| 2.4 | ContinuousRankLatticesAndFiltrations 5.1 | yes, at the head of its open pull request | yes | I(x, y, r), d, d² = ∫ (s − t)² dν, the second moment and d² = M(x,x) + M(y,y) − 2M(x,y) |
| 3.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes, at the head of its open pull request | yes | submodule systems over a commutative ring |
| 3.1 | ContinuousRankLatticesAndFiltrations 9.2 | yes, at the head of its open pull request | yes | A ⊕ B, products and powers are distinguished |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 3.3 | ContinuousRankLatticesAndFiltrations 9.2 | yes, at the head of its open pull request | yes | A ⊕ B, products and powers are distinguished |
| 3.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 4.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 4.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 4.5 | ContinuousRankLatticesAndFiltrations 9.1 | yes, at the head of its open pull request | yes | submodule systems over a commutative ring |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 5.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 5.4 | ContinuousRankLatticesAndFiltrations 1.2 | yes, at the head of its open pull request | yes | triangle inequality and monotonicity of rel; rd a metric, val 1-Lipschitz; joint Lipschitz bound for ⊔ and ⊓ |
| 5.4 | ContinuousRankLatticesAndFiltrations 1.3 | yes, at the head of its open pull request | yes | directed joins with val the supremum; completeness of rd; complete lattice and the directed distributive law |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.4(a) | yes, at the head of its open pull request | yes | submodules of a finite-length module with val the length form a continuous rank lattice |
| 6.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes, at the head of its open pull request | yes | submodule systems over a commutative ring |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.4 | yes, at the head of its open pull request | yes | submodules of a finite-length module with val the length form a continuous rank lattice |
| 6.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes, at the head of its open pull request | yes | L² filtrations, conditions (1)–(6) |
| 6.2 | ContinuousRankLatticesAndFiltrations 4.3 | yes, at the head of its open pull request | yes | mass and marginals of ν_(x,y); the moments m and M |
| 6.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes, at the head of its open pull request | yes | I(x, y, r), d, d² = ∫ (s − t)² dν, the second moment and d² = M(x,x) + M(y,y) − 2M(x,y) |
| 7.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes, at the head of its open pull request | yes | rank of a finite-mass system; rank(W^ι) = card ι · mass; rank–nullity |
| 9.1 | ContinuousRankLatticesAndFiltrations 12.3 | yes, at the head of its open pull request | yes | sub-quotient A/B of a strict complete system, of mass rel(A, B), finite mass not assumed |
| 9.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3 | yes, at the head of its open pull request | yes | morphisms and group actions of submodule systems |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.1 | yes, at the head of its open pull request | yes | rank-preserving morphisms and actions of finite-mass systems |
| 10.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes, at the head of its open pull request | yes | measured systems, axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 10.1 | ContinuousRankLatticesAndFiltrations 11.6 | yes, at the head of its open pull request | yes | completion to a strict complete system by a rel-preserving morphism with dense image |
| 11.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes, at the head of its open pull request | yes | directed joins with val the supremum; completeness of rd; complete lattice and the directed distributive law |
| 11.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes, at the head of its open pull request | yes | L² filtrations, conditions (1)–(6) |
| 11.2 | ContinuousRankLatticesAndFiltrations 4.3 | yes, at the head of its open pull request | yes | mass and marginals of ν_(x,y); the moments m and M |
| 11.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes, at the head of its open pull request | yes | I(x, y, r), d, d² = ∫ (s − t)² dν, the second moment and d² = M(x,x) + M(y,y) − 2M(x,y) |
| 11.2 | ContinuousRankLatticesAndFiltrations 10.3 | yes, at the head of its open pull request | yes | Sub(ι) of a finite-mass system is a continuous rank lattice |
| 11.2 | ContinuousRankLatticesAndFiltrations 12.3 | yes, at the head of its open pull request | yes | sub-quotient A/B of a strict complete system, of mass rel(A, B), finite mass not assumed |
| 11.4 | ContinuousRankLatticesAndFiltrations 3.2 | yes, at the head of its open pull request | yes | const_c, one-step and finite-step filtrations, shift_c |
| 11.4 | ContinuousRankLatticesAndFiltrations 4.3 | yes, at the head of its open pull request | yes | mass and marginals of ν_(x,y); the moments m and M |
| 11.4 | ContinuousRankLatticesAndFiltrations 5.1 | yes, at the head of its open pull request | yes | I(x, y, r), d, d² = ∫ (s − t)² dν, the second moment and d² = M(x,x) + M(y,y) − 2M(x,y) |
| 11.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes, at the head of its open pull request | yes | (a) finite-step filtrations are dense |
| 12.2 | CATZeroSpaces 3.1 | yes, on main | yes | geodesically convex sets |
| 12.2 | ContinuousRankLatticesAndFiltrations 3.3 | yes, at the head of its open pull request | yes | reparametrisations; the dilation with (t·x)_a = x_(a/t) and 0·x = const_0 |
| 12.2 | ContinuousRankLatticesAndFiltrations 4.4 | yes, at the head of its open pull request | yes | joint measures of reparametrised filtrations as image measures |
| 12.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes, at the head of its open pull request | yes | I(x, y, r), d, d² = ∫ (s − t)² dν, the second moment and d² = M(x,x) + M(y,y) − 2M(x,y) |
| 12.2 | ContinuousRankLatticesAndFiltrations 7.2 | yes, at the head of its open pull request | yes | (d) the shift by −m(y) is centred at total rank 1 |
| 12.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes, at the head of its open pull request | yes | mass and marginals of ν_(x,y); the moments m and M |
| 12.3 | ContinuousRankLatticesAndFiltrations 4.4 | yes, at the head of its open pull request | yes | joint measures of reparametrised filtrations as image measures |
| 12.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes, at the head of its open pull request | yes | I(x, y, r), d, d² = ∫ (s − t)² dν, the second moment and d² = M(x,x) + M(y,y) − 2M(x,y) |
| 12.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes, at the head of its open pull request | yes | (a) finite-step filtrations are dense |

- Source locators checked against the text: 15 sampled sections, in 24 files of AAC26; all hold with the hypotheses the README states, and each generalisation beyond the source is marked as the roadmap's own in its section.
- Library declarations opened at the pin: 10 of Tau Ceti (`Topology/MetricSpace/CATZero.lean`, `CATZero/Geodesic.lean`, `Length.lean`, `Busemann.lean`, `Analysis/GradientFlow/GeodesicConvex.lean`), 21 of Mathlib by name and file; none missing.
- Cross-roadmap citations resolved: 66, in 30 *Needs:* items (63 into ContinuousRankLatticesAndFiltrations at the head of its open pull request, 3 into CATZeroSpaces on main); none missing.
- Restated supplier definitions: 9 compared with the supplier's Lean file, 9 identical.
- Elaboration: `sorry` the only warning, 16 of them; the file has no `variable` line, so no declaration can lose a binder; every signature was read against its README statement, three also by `#check`.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `tauto`, `aesop`): 0 of 16 theorems close.
- Dependency check: `depcheck: 38 roadmaps, 127 edges, 0 problem(s)`; no change outside the folder; the automatic checks all passed.
- Duplication by object: no shift lattice, squared Busemann limit, lattice system or closed system in the pinned Mathlib or Tau Ceti.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and CATZeroSpaces (on main and its open revision). Shared: squared Busemann limits of constant-speed rays (12.1 here, 3.1 of Part II) and the Hadamard property of L² filtrations (2.2 with 2.4 here, 7.2(a) of Part II); owner this roadmap, which is earlier in the merge order, so the citation is owed by Part II and nothing changes here. Nothing shared with the other three.

Source independence: 21 passages compared with 1 source (15 sampled sections and 6 definitions or docstrings), none shared in prose, the source being Lean code without prose; largest share AAC26, all locators; contents compared with the folder layout of AAC26: independent (Layers 1–2 and 12.1 draw on one folder, Layers 4–5, 8, 9, 11–13 on three, in another order). The Lean structures follow the source's field by field: see the human reviewers.

Research link: none found in refereed literature. The README ties the targets to AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026, unrefereed) and to planned roadmaps of the same family; the Hadamard-space layer rests on CATZeroSpaces. This rests on the README.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: order theory, CAT(0) geometry and modules over a commutative ring, so mathematics. Every headline and central notion (shift lattice, lattice and closed system, place, local height) is located only in AAC26, a GitHub repository of machine-written Lean proofs, commit 91ea0fd, 2026, unrefereed by its own account and the README's; five sections have no source. Its authors do not match the pull request's author. No refereed source states the headlines; the lowest rung is near Tau Ceti's CAT(0) and Busemann files.

## Not verifiable

- 10.1 over a commutative ring: the source proves it over ℤ. The five tower files the README names were checked (four are stated over a commutative ring, the fifth uses no integer lemma); the rest of the source's proof chain was not read.
- Refereed literature for the headline notions: not searched for again in this round; the README's one reference is unrefereed.
- Library near-matches by docstring search: the search service failed, and 33 of 55 declarations were not searched; the pins were searched by object instead.

## Source issues

- none

## For the human reviewers

- Scope: every headline and central notion is located only in AAC26 (README References; GitHub repository AndrewVSutherland/alpoge-anon-claude, unrefereed), and 2.4, 4.5, 6.1, 6.2, 12.5 have no source. A maintainer has ruled it in scope.
- Licence: `IsLatticeSystem`, `IsClosedSystem`, `IsPureSubspace`, `IsShiftLattice`, `IsSquareIntegrablePoint` follow AAC26's `LatticeSystem`, `ClosedSubmoduleSystem`, `IsPure`, `ShiftLattice`, `L2Point` field by field (LSD/LatticeSystem.lean, LSD/ClosedSubmoduleSystem.lean, SS/MeasuredSystems/RealValuedLattice.lean, CG/L2Point.lean); the manifest records Apache-2.0.
- Coordination: ContinuousRankLatticesAndFiltrationsPartII (open, same author, later in the merge order) states 12.1 and the Hadamard property of L² filtrations as its own 3.1 and 7.2(a). One of the two pull requests has to cite the other before both merge.
