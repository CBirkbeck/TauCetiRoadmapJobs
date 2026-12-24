# Review of NonpositiveCurvatureAndDiscreteGroupsDictionary (pull request #8513 at ee76a09)
**Verdict:** accepted

**Summary.** Accepted: a second, independent full read at the same head found no statement that is false, unsupported or unowned. The four headlines were recomputed (independence of the Busemann cocycle from the ray with its route, the flow factor `e^((s′ − s)t)` against Roblin's formula, both forms of confinement, the building and Davis-realization statements), as were the two sections added to RealSemisimpleLieGroups, and every sampled locator says what the README says. The head is the one the previous review read, so its five small corrections and its format note are all still open; they are restated below (five small corrections, one format note, none blocking). Nothing is left for a human to decide.

## C01 — The definition of confinement in 4.5 cites FG23 §1.2 for the conjugate-limit form, which is not the form FG23 gives there

A reader who opens the citation finds another condition. FG23 §1.2 calls a discrete subgroup `Λ` of a connected centre-free semisimple Lie group confined when some compact `C` has `Λ^g ∩ C ∖ {1} ≠ ∅` for every `g` (FG23 line 56). That is the form the second API item of 4.5 proves equivalent only without small subgroups, and the last Check of 4.5 shows inequivalent otherwise. The citation stands in the first sentence of 4.5 (line 1047) and in the docstring of `IsConfined` (`Suggested.lean`, line 93). "(equivalent, for discrete subgroups of Lie groups, to the definition of FG23, §1.2, by the second item below)" would be accurate in both places.

## C02 — In 2.6 the normalized Bowen–Margulis–Sullivan measure is defined whenever `m_Γ` is finite, which includes `m_Γ = 0`

"When `m_Γ` is finite, the normalized Bowen–Margulis–Sullivan measure is `m_Γ/m_Γ(GX/Γ)`" (line 619). The fourth Check of the same section produces `m = 0` for `⟨z ↦ z + 1⟩` on `ℍ²` and says there is nothing to normalize; the formula is then `0/0`. "When `m_Γ` is finite and nonzero" repairs it.

## C03 — RealSemisimpleLieGroups §5.8 is added by this pull request and by the open revision of RealSemisimpleLieGroups (#6774)

This pull request adds §5.8 "The Jordan projection as asymptotic displacement"; the head of #6774 has a §5.8 "Quaternionic hyperbolic space". The second to merge renumbers its addition and its citations. If #6774 merges first, as the description's merge-order paragraph says, the addition here becomes §5.9, and so do the citations of it in this README (Conventions line 107; 3.2, lines 828 and 835; Layer 3 Dependencies, line 900; scope, line 1663; supplier contracts, line 1778).

## C04 — Two sentences of the description state the buildings results differently from the README

The description says the headline statements include "that a single Coxeter complex is a thin building whose Davis realization has the Davis complex as apartments". The README's headline (Summary, lines 27–29; 6.4, second API item) is about the Davis realization of every building of type `(W, S)` with `S` finite and nonempty. Text that matches: "that a single Coxeter complex is a thin building of its type, and that the apartments of the Davis realization of any building of type `(W, S)` are copies of the Davis complex". The summary block's "the Davis realization over every Coxeter system" likewise omits "with `S` finite and nonempty", which 5.4 and 6.4 require (the last Check of 5.4 shows why rank zero is excluded).

## C05 — The third Check of 6.3 applies strong transitivity to a group that need not act by type-preserving automorphisms

6.3 defines strong transitivity for groups acting by type-preserving automorphisms. A hyperbolic translation of odd translation length exchanges the two vertex types of the tree, so the cyclic group it generates is outside the definition and the Check (line 1440) says nothing about it. "one hyperbolic translation of even translation length" makes the Check test what it means to.

## N01 — The sections added to RealSemisimpleLieGroups cite Quint 2002 inline (§§2.6 and 5.8), but that roadmap's References, which lists its other inline sources (Kostant, Goldman), gets no entry for it, and its Downstream consumers gets no line for this roadmap.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 independence of the ray (headline; Lean) | `ℝ`; `ℝ²` max norm, `c = (t,t)`, `c′ = (t,t+1)`, `x = (0,0)`, `y = (0,10)` | `busemann c = min(y₁,y₂)`: `0, 0`; `busemann c′ = min(y₁,y₂−1)`: `−1, 0`; `β = 0` vs `1` | holds; CAT(0) needed | none |
| 1.1 route | quadrilateral `c(0), c(t), c′(t), c′(0)` in CATZeroSpaces §1.3's form | right side `D² + d₀² + 2·t·t`; left `(t+a′)² + (t+a)²`; so `2t(a+a′) ≤ D² + d₀²`, `A + B ≤ 0` | route valid | none |
| 1.1 continuity route | comparison on `[x₀, c(s)]` at `c(t)`, `s → ∞` | `d² ≤ t² + 2tb + d₀²`; with `e = d − t − b ≥ 0`: `2te ≤ d₀²`; each one-sided bound uses one error term | holds | none |
| 1.2 asymptotic boundary | horoball `{y ≥ 1}`; compact closure; unbounded closed set in compact `X̄` | `{∞}`; `∅`; nonempty | holds; Bis25 pp. 6, 28 use the term | none |
| 1.3 closed convex hull | `Λ = {0, ∞}`; `Λ = {∞}`; three points of `∂ℍ²` | imaginary axis; `Hull = ∅`; ideal triangle | holds; Bis25 p. 24, Kha26 §2.1 p. 7 | none |
| 2.1 critical exponent | finite `Γ`; `F₂` on its tree; `⟨z+1⟩`; non-proper action | `0`; spheres `4·3^{n−1}`, balls `2·3ⁿ − 1`, `δ = log 3`; `Σ n^{−2s}`, `δ = 1/2`; both sides `∞` | holds; Kha26 (2.1) p. 8, Rob03 p. 9, Sul79 p. 175 | none |
| 2.3 rank of a parabolic point | `ℤ^k` on horosphere of `ℍⁿ`; Heisenberg lattice in `H²_ℂ`; no parabolics | `d = 2 arsinh(|v|/2)`, `k_p = k`; dilation moves `log s` in the curvature `−4` complex line, `N ≍ e^{2R}`, `k_p = 4`; `k_max = k_min = δ` | holds; Kha26 §3.1 and after (3.1), p. 10 | none |
| 2.4 conformal densities | ball model at `x = rξ`; `(e^y + e^{2y})/2`; `PSL₂(ℤ)` on `ℍ³` at `(i,1)` | `((1+r)/(1−r))^{n−1}` both sides; `5.0537`, `30.994` vs `25.54`; ratio `(ξ²+1)/(ξ²+2)`, mass `1/√2` | holds; sign agrees with Rob03 p. 9 | none |
| 2.6 flow factor (headline) | density `F(g^τc) = e^{(s−s′)τ}F(c)`; `ℝ` with `e^{s₁x}δ_{+∞}`, `e^{−s₂x}δ_{−∞}` | `(g^τ)_*m = e^{(s′−s)τ}m`; `m = e^{(s₁−s₂)a}da`, pushed to `e^{(s₂−s₁)τ}m` | holds; Rob03 p. 12 `e^{(δ_ν−δ_μ)t}` with `ν` on `c⁻` agrees | C02 |
| 2.6 fourth and fifth Checks | `⟨z+1⟩`, dim `1/2`; `μ = δ_∞`, `ν = (Im x)δ_∞` | `(1+ξ²)^{1/2}ν_o` translation invariant, masses `≥ c/√(1+(|n|+1)²)` diverge; `m = 0` | holds | none |
| 3.1 proximality (touched by supplier §2.6) | `diag(2,2,1/4)`; `(3/2) ⊕ [[1,−1],[1,1]]`; `diag(p,1)`; trivial value on `ℚ` | `Λ²`: `4, 1/2, 1/2`; `3/2 > √2`, `spectralNorm` gives `2, 2, 3/2`; `1 > 1/p`; `U = {[e₁]}` | holds; Qui02 §II.1.1, §II.2.4, §II.2.6 | none |
| 3.2 limit cone | finite `Γ`; `S = ∅`; `⟨diag(e,1,e⁻¹)⟩`; `[[2,1],[0,1/2]]` | `{0}`; `∅`; ray through `(1,0,−1)`, `ι`-fixed; `σ² + σ⁻² = 21/4`, `σ = 2.2477` | holds; LWW26 display before Thm 1.4; Qui02 Thm II.2.6 | none |
| 3.3 growth indicator | finite `Γ`; `u ∈ L_Γ ∖ {0}`; real rank one; change of norm | `−∞` off `0`; infinitely many terms `≥ 1` for `s < 0`, so `ψ ≥ 0`; `δ_Γ‖u‖`; `‖u‖′τ′ = ‖u‖τ` | holds; LWW26 §2.2 p. 9; Qui02 §III.1.2 | none |
| 4.1 invariant random subgroups | abelian `G`; `Sub(ℝ)`; Lie group | every law invariant; `[0, ∞]`; non-discrete closed subgroups contain a one-parameter group, a closed condition | holds; Gel18 Def. 2.1 p. 4, AGV14 Def. 2, FG23 §2.3 | none |
| 4.4 conjugate limits | `ℤ` in `Aff⁺(ℝ)`; normal `N`; compact `G` | conjugates `tℤ`, limits `ℝ` and `{1}`; `{N}`; orbit closed | holds; FG23 §1.2 | none |
| 4.5 confinement (headline; Lean) | trivial `G`; finite `G`, `H = G`; `ℤ_p ⊂ ℚ_p ⋊ ℚ_p^×`; first power leaving `U₀` | both sides false; `C = G ∖ {1}`; conjugates `p^kℤ_p → {1}` yet each meets `ℤ_p` nontrivially; lies in `Ū₀Ū₀ ∖ U₀ ∌ 1` | both forms hold; small-subgroup hypothesis needed | C01 |
| 5.4 Coxeter complex | `ℤ/2`; `D∞`; `S₃`; `S = ∅` | 2 points; line; 6 chambers, 3 + 3 vertices; no chamber vs `|W| = 1` | holds; Dav08 Ex. 5.2.7, Thm 4.1.6 (ii) | none |
| 5.5 Euclidean Coxeter complexes | `ℝ, ±1, ℤ`; `ℝ², T = ℤ×{0}`; `A₂` with `P^∨`; irreducible `W` | walls `½ℤ`; `(x₁+n, −x₂)` reflection only for `n = 0`; `⟨β, α^∨/2⟩ = −1/2`, so `P^∨ ∩ ℝα^∨ = ℤα^∨`; closure of `T` has identity component `0` or `V` | holds; KL97 §4.1.1 pp. 149–150 | none |
| 6.1 thin Coxeter complex (headline) | `𝒜 = {Σ}`; `S₃` with `T = 0`; Heawood graph | B1, B2 by the identity, 2 chambers per panel; not affine; 6-cycles are hexagons of `S₃` | holds; Dav08 Ex. 18.1.3 | none |
| 6.3 strong transitivity | `GL₃(𝔽_q)`; tree automorphisms; `⟨γ⟩` | ordered frames; edge stabilizer transitive on ray pairs; odd length swaps types | holds for even length; EK24 Def. 5.13 p. 22, Ex. 5.4 | C05 |
| 6.4 Davis realization (headline) | `D∞`; `ℤ/2`; three involutions; apartment in a building | subdivided tree; two edges; cosets `{w}`, `{w, ws}`; `R ∩ Σ ⊆ R′ ∩ Σ` gives `J ⊆ J′`, an order embedding | holds; Dav08 §18.2 p. 336 | none |
| 7.2 Weyl sectors | tree; quadrants; tip `1/4` in `D∞` complex; containment of translated cones | rays; `[0,∞)×{0}` is a KL97 sector, not one here; no wall at `1/4`; `ρ(w)Δ ⊆ Δ` forces `ρ(w) = 1` | holds; KL97 §4.1.1 p. 150 | none |
| RealSemisimpleLieGroups §2.6 (added) | `diag(e²,e⁻¹,e⁻¹)`; central `z` in the universal cover of `SL₂(ℝ)`; uniqueness | `λ(g⁻¹) = (1,1,−2) = ι(2,−1,−1)`; `Ad(z) = 1`, `λ = 0`; `exp` injective on real-diagonalizable and on nilpotent operators | holds for any centre | none |
| RealSemisimpleLieGroups §5.8 (added) | `uⁿ`; `[[2,1],[0,1/2]]ⁿ` | `σ₁ − σ₂ = n`, `σ₁ = (n + √(n²+4))/2`; upper entry `(2/3)(2ⁿ − 2⁻ⁿ)`, `σ₁ ≈ 2ⁿ√13/3` | holds | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | metric properness; agrees with proper discontinuity on proper spaces |
| Conventions | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | writes `∂_∞X` for the visual boundary |
| Conventions | CATZeroSpacesPartII §3.1 | yes | yes | `IsCATSpace` |
| Conventions | CATZeroSpacesPartII §3.4 | yes | yes | `ℝ` is CAT(κ) for every κ |
| Conventions | CATZeroSpacesPartII §3.5 | yes | yes | |
| Conventions | CATZeroSpacesPartII §12.2 | yes | yes | compact for proper `X` |
| Conventions | CATZeroSpacesPartII §12.3 | yes | yes | |
| Conventions | RealSemisimpleLieGroups §5.3 | yes | yes | Killing metric |
| Conventions | RealSemisimpleLieGroups §5.5 | yes | yes | rank one |
| Conventions | RealSemisimpleLieGroups §2.6 | yes (added) | yes | |
| Conventions | RealSemisimpleLieGroups §5.8 | yes (added) | yes | C03 |
| Conventions | HigherTeichmullerTheoryDictionary Conventions | yes | yes | `M` meets every component; `P_Θ = Q_{Π∖Θ}` |
| Conventions | HigherTeichmullerTheoryDictionary §3.1 | yes | yes | |
| Conventions | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | `μ(g) = d_𝔞(o, g·o)` |
| Conventions | LatticesInLieGroups §2.2 | yes | yes | compact Hausdorff, conjugation continuous |
| 1.1 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | bounded-distance form of asymptoty |
| 1.1 | CATZeroSpaces §1.3 | yes | yes | Reshetnyak's form, product term `2d(x₁,x₂)d(x₃,x₄)` |
| 1.1 | CATZeroSpaces §2.1 | yes | yes | |
| 1.1 | CATZeroSpaces §3.1 | yes | yes | |
| 1.1 | CATZeroSpacesPartII §12.1 | yes | yes | ray from each point |
| 1.1 | CATZeroSpacesPartII §12.2 | yes | yes | sets `U(c, r, ε)` |
| 1.2 | CATZeroSpacesPartII §12.2 | yes | yes | open embedding, dense image |
| 1.2 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | |
| 1.2 | GeometricTopology §7.1 | yes | yes | `TauCeti.UpperHalfSpace` |
| 1.3 | HigherTeichmullerTheoryDictionary §5.2 | yes | yes | `Hull(A)` |
| 1.3 | CATZeroSpacesPartII §3.3 | yes | yes | `IsCATSpace.mono` |
| 1.3 | CATZeroSpacesPartII §3.5 | yes | yes | |
| 1.3 | CATZeroSpacesPartII §6.5 | yes | yes | complete, simply connected, κ ≤ 0 |
| 1.3 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 1.3 | CATZeroSpacesPartII §12.3 | yes | yes | |
| 1.3 | GromovHyperbolicGroups §4.1 | yes | yes | lines between boundary points |
| 1.3 | CATZeroSpaces §2.1 | yes | yes | |
| 1.3 | CATZeroSpaces §3.1 | yes | yes | |
| 1.3 | CATZeroSpaces §3.3 | yes | yes | |
| 1.3 | CATZeroSpaces §5.2 | yes | yes | flat strip, `D ≥ 0` allowed |
| 1.3 | CoarseGeometryOfGroupsDictionary §3.3 | yes | yes | `d(p,[x,y]) ≤ (x|y)_p + 2δ` in its route |
| 1.3 | GeometricTopology §7.1 | yes | yes | |
| 1.3 | FuchsianOrbifoldsPartII §0.2 | yes | yes | `C_Γ` |
| 2.1 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.2 | HigherTeichmullerTheoryDictionary §5.1 | yes | yes | invariance; cobounded case |
| 2.2 | CATZeroSpacesPartII §12.3 | yes | yes | |
| 2.2 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.2 | FuchsianOrbifoldsPartII §0.1 | yes | yes | |
| 2.2 | FuchsianOrbifoldsPartII §0.2 | yes | yes | |
| 2.3 | CoarseGeometryOfGroupsDictionary §5.3 | yes | yes | Bowditch's form |
| 2.3 | RealSemisimpleLieGroups §5.3 | yes | yes | |
| 2.3 | RealSemisimpleLieGroups §5.5 | yes | yes | rank one iff negative curvature |
| 2.3 | RealSemisimpleLieGroups §5.6 | yes | yes | proper discontinuity |
| 2.3 | CATZeroSpacesPartII §6.5 | yes | yes | |
| 2.3 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 2.3 | GeometricTopology §7.1 | yes | yes | Check |
| 2.3 | RealSemisimpleLieGroups §5.7 | yes | yes | Check |
| 2.3 | BallQuotientsAndComplexHyperbolicLattices §1.5 | yes | yes | Check |
| 2.3 | CoarseGeometryOfGroupsDictionary §5.4 | yes | yes | needs at least 3 points; `Λ_Γ` infinite |
| 2.4 | HigherTeichmullerTheoryDictionary §5.1 | yes | yes | |
| 2.4 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 2.4 | CATZeroSpacesPartII §12.3 | yes | yes | |
| 2.4 | GromovHyperbolicGroups §4.2 | yes | yes | compact metrizable |
| 2.4 | GeometricTopology §7.1 | yes | yes | ball model |
| 2.5 | HigherTeichmullerTheoryDictionary §5.2 | yes | yes | ends distinct |
| 2.5 | GromovHyperbolicGroups §4.1 | yes | yes | |
| 2.5 | CATZeroSpaces §5.2 | yes | yes | |
| 2.5 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | |
| 2.5 | CATZeroSpacesPartII §6.5 | yes | yes | |
| 2.5 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 2.5 | CATZeroSpacesPartII §12.3 | yes | yes | |
| 2.5 | HyperbolicDynamicsAndThermodynamicFormalism §9.3 | yes | yes | |
| 2.6 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.6 | HyperbolicDynamicsAndThermodynamicFormalism §10.4 | yes | yes | cited item |
| 3.1 | RealSemisimpleLieGroups §2.6 | yes (added) | yes | `SL_d` formula |
| 3.1 | RealSemisimpleLieGroups §4.4 | yes | yes | |
| 3.1 | HigherTeichmullerTheoryDictionary §3.1 | yes | yes | |
| 3.1 | HigherTeichmullerTheoryDictionary §4.2 | yes | yes | derivative criterion |
| 3.2 | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | `μ(g⁻¹) = ι(μ(g))`; GGKW17 bound cited there |
| 3.2 | RealSemisimpleLieGroups §2.6 | yes (added) | yes | |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | `|d_𝔞| = d` |
| 3.2 | RealSemisimpleLieGroups §5.6 | yes | yes | |
| 3.2 | RealSemisimpleLieGroups §5.8 | yes (added) | yes | C03 |
| 3.3 | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | |
| 3.3 | RealSemisimpleLieGroups §5.5 | yes | yes | |
| 3.3 | RealSemisimpleLieGroups §5.6 | yes | yes | |
| 4.1 | LatticesInLieGroups §2.2 | yes | yes | `{H ∩ U = {1}}` closed; discrete `G`; `Sub(ℝ)` |
| 4.2 | LatticesInLieGroups §1.1 | yes | yes | proportionality, full support |
| 4.2 | LatticesInLieGroups §2.2 | yes | yes | |
| 4.2 | ProbabilisticAndMetricNumberTheory §4.9a | yes | yes | |
| 4.3 | LatticesInLieGroups §2.2 | yes | yes | metrizable |
| 4.4 | LatticesInLieGroups §2.2 | yes | yes | |
| 4.5 | LatticesInLieGroups §2.1 | yes | yes | generating sets of the Fell topology |
| 4.5 | LatticesInLieGroups §2.2 | yes | yes | |
| 5.2 | DistanceRegularGraphsCodesAndPolygons Layer 8 | yes | yes | `IsThick` |
| 5.3 | ReductiveGroupsPartII §RG2.2.4 | yes | yes | Check |
| 5.5 | ReflectionInvariantTheory §3.1 | yes | yes | simple transitivity on chambers |
| 5.5 | ReductiveGroupsPartII §RG2.1.4 | yes | yes | Check |
| 6.1 | ArithmeticKTheory §3.2 | yes | yes | `titsBuilding`; Check |
| 6.1 | DistanceRegularGraphsCodesAndPolygons Layer 8 | yes | yes | Check |
| 7.1 | CATZeroSpacesPartII §1.1 | yes | yes | `comparisonAngle` |
| 7.1 | CATZeroSpacesPartII §2.1 | yes | yes | |
| 7.1 | ReductiveGroupsPartII §RG2.1.4 | yes | yes | cited item |
| 7.1 | ReductiveGroupsPartII §RG2.2.1 | yes | yes | cited item |
| 7.1 | ReductiveGroupsPartII §RG2.2.2 | yes | yes | cited item |
| 7.2 | ReflectionInvariantTheory §3.1 | yes | yes | |
| RealSemisimpleLieGroups §2.6 | LieGroups Layer 9 | yes | yes | nested under RepresentationTheory; `lieExp` |
| RealSemisimpleLieGroups §5.8 | LieGroups Layer 9 | yes | yes | `CartanInvolution`, `kakDecomposition` |

- Earlier remarks: the previous review had no finding; its C01–C05 and N01 are unrepaired because the head is unchanged, and are restated above.
- Source locators checked against the text: Kha26 §§2.1, 2.2, 2.3 with (2.1) and (2.2), 2.5, 3 and 3.1 (printed pp. 7–10); Rob03 §§1A, 1B, 1C and Théorème 1.1 (pp. 7–13); Sul79 pp. 173–176, Theorem 1, Proposition 11, Corollary 12; Bis25 pp. 6, 24, 28; LWW26 §§1, 2.2 (p. 9); Qui02 §§II.1.1, II.2.4–II.2.7, III.1.2, Théorème IV.2.2; FG23 §§1.2, 2.3, Theorem 1.9; Gel18 Definition 2.1 and §2.1; AGV14 Definition 2; EK24 Definitions 5.1, 5.2, 5.8, 5.13, Example 5.4 (pp. 21–22); Dav08 Theorem 4.1.6, Example 5.2.7, §18.1, Example 18.1.3, §18.2; KL97 §§4.1.1–4.1.2 (pp. 149–151).
- Library declarations opened at the pins: `TauCeti.busemann`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann` (`Topology/MetricSpace/Busemann.lean`), `TauCeti.IsCATZeroSpace`, `PreAbstractSimplicialComplex.IsPure` (`AlgebraicTopology/SimplicialComplex/Pure.lean`), `AbstractSimplicialComplex.Realization`, `Subgroup.IsLattice` (`MeasureTheory/Group/Lattice.lean`), `TauCeti.TitsSystem`, `CoxeterSystem.parabolic`, the affine Weyl group declarations; Mathlib `ClosedSubgroup`, `Module.End.iSup_maxGenEigenspace_eq_top`, `Module.End.exists_isNilpotent_isSemisimple`, `LieDerivation.IsKilling.exists_eq_ad`, `RealRMK.rieszMeasure`, `spectralNorm`. Neither pin has a Chabauty topology, confinement, a Coxeter complex, a visual boundary, horoballs, a critical exponent of a group action or invariant random subgroups.
- Automatic checks: all passed. Dependency check: `depcheck: 117 roadmaps, 526 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3842257c70d2`, with HigherTeichmullerTheoryDictionary, GromovHyperbolicGroups and LatticesInLieGroups read at their open heads.
- Elaboration: `Suggested.lean` gives three `sorry` warnings and nothing else; `#check` of the three theorems matches the README's hypotheses. One-tactic probes (`simp`, `rfl`, `exact?`, `simp` with the definitions unfolded) close none. No `set_option`, no sorry'd data.
- Supplier additions: §§2.6 and 5.8 of RealSemisimpleLieGroups stand at the ends of Layers 2 and 5; no old line changes; no record line, no gap wording; their Quint locators (§II.2.4, §II.2.5) are ones this README gives. No other roadmap, open or on main, states the Jordan projection.
- Filed text: 28 sections compared, with the "Builds on" paragraph and the rules (board issue 41465); departures: none. The rows the earlier reports mark `corrected:` (proximal elements, rank of a parabolic point, Bowen–Margulis–Sullivan measure, building, Davis realization) are carried as corrected; asymptotic rays and CAT(κ) are carried as citations of their owners.
- `metadata.toml`: `topic = "math.GR"`, `core = true`.

Downstream use: FG23 Theorem 1.5 (confined exactly when some nontrivial normal subgroup meets `Λ` in a lattice), 5 clauses: `G` locally compact Hausdorff → Mathlib classes; `Λ` closed and discrete → `ClosedSubgroup`, `DiscreteTopology`; confined → 4.5 `IsConfined`, FG23's own form by `isConfined_iff_exists_isCompact_of_noSmallSubgroups`; `H` nontrivial closed normal → Mathlib `Subgroup.Normal`; `Λ ∩ H` a lattice in `H` → Tau Ceti `Subgroup.IsLattice`. A probe statement of the "if" direction against these elaborates; it needs `[MeasurableSpace G] [BorelSpace G]` and a Haar measure on `H`, which the README's prose does not hide.

Downstream use: the measure data of Kha26 Theorem 1.1, 7 clauses: rank-one `X` with normalized metric → Conventions, RealSemisimpleLieGroups §§5.3, 5.5; `Γ` discrete → RealSemisimpleLieGroups §5.6; non-elementary → 2.2, HigherTeichmullerTheoryDictionary §5.1; geometrically finite → 2.3, CoarseGeometryOfGroupsDictionary §5.4; `δ_Γ` → 2.1; `k_max`, `k_min` → 2.3; Patterson–Sullivan density and normalized `m_Γ` → 2.4, 2.6.

Downstream use: EK24's spherical buildings with a strongly transitive action, 5 clauses: chamber complex → 5.1; `q`-thick → 5.2; type function → 5.3; building → 6.1; strongly transitive → 6.3.

Overlap check: read GeometricallyFiniteKleinianGroups, CATZeroSpacesPartII, HigherTeichmullerTheoryDictionary and GromovHyperbolicGroups (open), and CoarseGeometryOfGroupsDictionary, RealSemisimpleLieGroups and BallQuotientsAndComplexHyperbolicLattices (main); SurfaceSubgroupsOfHyperbolicThreeManifolds was searched by object only. Shared objects:
- critical exponent, conformal densities, convex core: GeometricallyFiniteKleinianGroups §§11.1, 11.2 and 3.2 state them for Kleinian groups on `ℍ³`; the general forms are owned here and the scope section states the relation, with the same sign (`dμ_x/dμ_y = exp(−sβ_ξ(x, y))` there);
- limit sets and `Hull(A)`: owner HigherTeichmullerTheoryDictionary §§5.1–5.2, cited;
- the Chabauty topology: owner LatticesInLieGroups §2.2, cited; restated in Lean under this roadmap's namespace because a roadmap's module is not imported;
- the Davis complex of a right-angled Coxeter group as a cube complex: owners CATZeroCubeComplexes and RightAngledArtinGroupsAndSpecialCubeComplexes, named in the scope section;
- nothing else shared.

Source independence: 24 passages compared with 12 sources, none shared beyond formulas and short definitions (longest run about 10 words, the thickness of a Euclidean building, KL97 §4.1.2). Largest share Dav08, 15 of 102 locators by my count. Contents compared with Dav08 (Chapters 4, 5, 7 and 18): independent; Layers 1–4 have no counterpart there, and the order of Layers 5–7 is forced by the needs of 5.4, 6.1 and 7.1.

Research link: from the README's Downstream consumers and the sources read. Layers 1–2 are the vocabulary of Khalil (2026, exponential mixing for geometrically finite rank-one quotients); Layer 3 that of Lutsko–Weich–Wolf (2026) and Tsouvalas (2026); Layer 4 that of Fraczyk–Gelander (2023); Layers 5–7 that of Evra–Kaufman (2024), Osajda–Przytycki (2025) and Stadler (2024).

Scope: mainstream mathematics — Roblin, Mém. SMF 95 (2003); Sullivan, Publ. IHÉS 50 (1979); Kleiner–Leeb, Publ. IHÉS 86 (1997) (venues read from the Numdam copies); Fraczyk–Gelander, Ann. of Math. 197 (2023), Khalil, JAMS 39 (2026), Davis, Princeton UP (2008) (as the filed DOIs and the texts' own headers give). No cited author is the pull request's author.

## Not verifiable

- BH99, Part II, Chapter 8 (1.1): settled as uncertified; no text read.
- AB08, Chapters 3–6 and Theorem 4.131 (5.4, 6.1, 6.2, 6.3): settled as uncertified; no text read. EK24 §5.1 cites Theorem 4.131 as the README says.
- GGKW17, GL23, OP25, Tso26 and the pages of Dav08 outside the sample (pp. 84, 125–126, 333, 338) were not reopened in this round; no remark rests on them.

## Source issues

- **Error** in Kha26 at §2.3, after (2.2), printed p. 8: the source says the measure built from two conformal densities of dimensions `s₁`, `s₂` is invariant under the geodesic flow; it should be that the flow at time `t` multiplies it by `e^{(s₂ − s₁)t}`, so it is invariant only when `s₁ = s₂` or the measure is zero; affects nothing.
- **Gap** in Rob03 at §1C, printed p. 11: the source says the isometry group, and so `Γ`, acts freely on the space of parametrized geodesics; it should allow isometries fixing a geodesic line pointwise (a rotation about an axis of `ℍ³`); affects nothing.

## For the human reviewers

- none
