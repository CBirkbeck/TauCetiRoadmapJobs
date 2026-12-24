# Review of NonpositiveCurvatureAndDiscreteGroupsDictionary (pull request #8513 at ee76a09)
**Verdict:** accepted

**Summary.** Accepted. There are no findings: every statement tested holds. That covers the independence of the Busemann cocycle from the ray and its route, the flow factor `e^((s′ − s)t)` of the product of two conformal densities, the compact-set form of confinement and Fraczyk–Gelander's form under no small subgroups, the building and Davis-realization headlines, and the two sections added to RealSemisimpleLieGroups. Every sampled locator says what the README says. There are five small corrections (a citation of FG23 §1.2 for a definition it does not give, a 0/0 in the normalized Bowen–Margulis–Sullivan measure, a RealSemisimpleLieGroups id that an open revision also adds, the description's version of the buildings headline, and a Check outside its definition's hypotheses) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The definition of confinement in 4.5 and the docstring of `IsConfined` cite FG23 §1.2 for the conjugate-limit form, which is not the definition given there

A reader who follows the citation finds a different condition. FG23 §1.2 defines a discrete subgroup `Λ` of a connected centre-free semisimple Lie group to be confined when some compact `C` has `Λ^g ∩ C ∖ {1}` nonempty for every `g`. That is the form this roadmap proves equivalent only under the small-subgroups hypothesis (second API item of 4.5), and shows inequivalent without it (last Check of 4.5, the `ℚ_p` affine group). The citation sits in the first sentence of 4.5 (line 1047) and in the docstring of `IsConfined` (`Suggested.lean`, line 92). It would be accurate to write "(equivalent, for discrete subgroups of Lie groups, to the definition of FG23, §1.2; second item below)" in both places.

## C02 — In 2.6 the normalized Bowen–Margulis–Sullivan measure is defined whenever `m_Γ` is finite, including `m_Γ = 0`, a case the section's own fourth Check produces

Line 619 reads "When `m_Γ` is finite, the normalized Bowen–Margulis–Sullivan measure is `m_Γ/m_Γ(GX/Γ)`". For `Γ = ⟨z ↦ z + 1⟩` on `ℍ²` the fourth Check of 2.6 shows `m = 0`, so the formula is `0/0`, and the Check itself says there is nothing to normalize. The fix is "When `m_Γ` is finite and nonzero".

## C03 — RealSemisimpleLieGroups §5.8 is added both by this pull request and by the open revision of RealSemisimpleLieGroups (#6774)

This pull request adds §5.8 as "The Jordan projection as asymptotic displacement". #6774 adds a §5.8 "Quaternionic hyperbolic space" (its README, line 1131). The second to merge renumbers its addition and its citations. The description's merge-order paragraph puts #6774 first. In that case this addition becomes §5.9, and so do this README's citations of it at lines 107, 828, 835, 900, 1663 and 1778.

## C04 — The description narrows the buildings headline to a single Coxeter complex

The description says the headline statements include "that a single Coxeter complex is a thin building whose Davis realization has the Davis complex as apartments". The README's headline (Summary, lines 27–29; 6.4) is about the Davis realization of every building of type `(W, S)`, not only the thin one. The right text would be: "that a single Coxeter complex is a thin building of its type, and that the apartments of the Davis realization of any building of type `(W, S)` are copies of the Davis complex".

## C05 — The third Check of 6.3 applies the definition to a group that need not act by type-preserving automorphisms

6.3 defines strong transitivity for groups acting by type-preserving automorphisms. A hyperbolic translation of the `(q + 1)`-regular tree of odd translation length exchanges the two vertex types, so `⟨γ⟩` is then outside the definition, and the Check (line 1440) says nothing about it. Saying "one hyperbolic translation of even translation length" makes the Check test what it means to.

## N01 — The addition to RealSemisimpleLieGroups cites Quint 2002 in §§2.6 and 5.8 but adds no entry to that roadmap's References, and no line naming this roadmap under its Downstream consumers.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 independence of the ray (headline; Lean) | `ℝ`; `ℝ²` with max norm, `c(t) = (t,t)`, `c′(t) = (t,t+1)` | `β_{+∞}(0,1) = 1 = busemann 1 − busemann 0`; max norm at `x = (0,0)`, `y = (0,10)`: `β = 0` vs `1`, ray distance `1` | holds; CAT(0) needed, as stated | none |
| 1.1 route | quadrilateral inequality on `c(0), c(t), c′(t), c′(0)` | `2t(a + a′) + a² + a′² ≤ D² + d₀²`, so `A + B ≤ 0`, `b′ = b − A` | route valid; completeness unused | none |
| 1.1 continuity route | `ℝⁿ`, `x₀ = 0` | `|y − tv| − t + ⟨y,v⟩ ≤ |y|²/2t` iff `(⟨y,v⟩ − |y|²/2t)² ≥ 0` | holds | none |
| 2.4 Checks | ball model `r ξ`; `PSL₂(ℤ)` on `ℍ³`, `x = (i,1)`; `(e^y + e^{2y})/2` | `((1+r)/(1−r))^{n−1}` both sides; ratio `(ξ²+1)/(ξ²+2)`, mass `1/√2`; `5.0537`, `30.9936` vs `25.54` | holds | none |
| 2.6 flow factor (headline) | `ℝ`, `μ_x = e^{s₁x}δ_{+∞}`, `ν_x = e^{−s₂x}δ_{−∞}`; `ℍ²`, `μ = δ_∞`, `ν = (Im x)δ_∞` | `m = e^{(s₁−s₂)a}da`, flow pushes to `e^{(s₂−s₁)τ}m`; `μ_o×ν_o = δ_{(∞,∞)}`, `m = 0` | factor holds; "only then" needs `m ≠ 0`, as stated | C02 (normalization) |
| 2.6 against Rob03 | Rob03 p. 12: `m_{ν,μ}`, `ν` on `u⁻`, `(g^t)_* = e^{(δ_ν − δ_μ)t}` | README `m_{μ,ν}` has `ν` (dim `s′`) on `c⁻`: `e^{(s′−s)t}` | agrees; ends exchanged, as the README says | none |
| 2.6 fourth Check | `⟨z ↦ z+1⟩`, `o = i`, dim `1/2` | `e^{β_ξ(i,i+1)} = (1+ξ²)/(1+(ξ−1)²)`; `(1+ξ²)^{1/2}ν_o` invariant; masses `≥ c/(|n|+2)` diverge | holds | none |
| 3.1 proximality | `diag(2,2,1/4)`; `(3/2) ⊕ [[1,−1],[1,1]]`; `diag(p,1)` over `ℚ_p`; trivial value on `ℚ` | `Λ²`: `4, 1/2, 1/2`; moduli `1.5 > 1.414`, spectralNorm gives `2, 2, 3/2`; `1 > 1/p`; `U = {[e₁]}` | holds | none |
| 3.2 limit cone | finite `Γ`; `⟨diag(e,1,e⁻¹)⟩`; `S = ∅`; `[[2,1],[0,1/2]]` | `{0}`; `|n|(1,0,−1)`, `ι`-fixed; `∅`; `σ² + σ⁻² = 21/4`, `σ ≈ 2.2477`, `σ₁(gⁿ) ≈ 2ⁿ√13/3` | holds; Qui02 Théorème II.2.6 as cited | none |
| 3.3 growth indicator | finite `Γ`; real rank one; `u ∉ L_Γ` | `−∞` off `0`; `δ_Γ‖u‖` for `u > 0`, `−∞` for `u < 0`; `ψ > −∞ ⟹ ψ ≥ 0` | holds; LWW26 §2.2 p. 9 as cited | none |
| 4.3 stationary random subgroups | `μ = δ_g`, `g = diag(2,1/2)`; `gᵏ SL₂(ℤ) g⁻ᵏ` | `⟨g⟩` normalized, not normal; entries `[[a,4ᵏb],[4⁻ᵏc,d]]` give `U⁻`, `U⁺`; total variation `2/(2N+1)` | holds | none |
| 4.5 confinement (headline; Lean) | normal `N`; `ℤ ⊂ Aff⁺(ℝ)`; `ℚ_p ⋊ ℚ_p^×`, `H = ℤ_p` | `C = {n}`; `tℤ → {1}`; `p^kℤ_p → {1}` yet `ℤ_p` meets each in `p^k` or `ℤ_p` | both forms hold; NSS needed | C01 (citation) |
| 4.5 compact-set route | basic neighbourhoods of `{1}` | `1 ∉ K_i`, `1 ∈ U_j`, and `U_j`-sets contain every subgroup | true for every topological group | none |
| 5.1 chamber complex | triangle boundary; two triangles at a vertex; `0`-dimensional on two vertices | 3 chambers, 3 panels; pure, graph disconnected; `#(C∩D) = 0 = d` | holds; EK24 Def. 5.1 p. 21 | none |
| 5.2 thickness | `C_n`; `(q+1)`-tree; Heawood; tetrahedron boundary; `3/4` tree | `2`; `q+1`; `3`; `2`; `3` or `4` | holds; EK24 "q-thick" is exactly `q+1` | none |
| 5.3 type functions | line at `ℤ`; triangle boundary; Bruhat–Tits tree | shift `1` swaps parity; three pairwise adjacent vertices, two types; `ϖL` changes `ω(det)` by `2` | holds; EK24 Def. 5.8 p. 22 | none |
| 5.4 Coxeter complex | `ℤ/2`; `D∞`; `S₃`; `S = ∅` | 2 points, empty panel; line; 6 chambers, 3+3 vertices; no vertex vs `|W| = 1` | holds | none |
| 5.5 Euclidean Coxeter complexes | `ℝ,{±1},ℤ`; `ℝ,{±1},ℝ`; `ℝ²`, `T = ℤ×{0}`; `A₂` with `P^∨` | walls `½ℤ`; every point; `x₁ ∈ ½ℤ` and `x₂ = 0`; `P^∨ ∩ ℝα^∨ = ℤα^∨`, index 3 | holds; KL97 §4.1.1 pp. 149–150 | none |
| 6.1 thin Coxeter complex (headline) | `Σ(W,S)`, `𝒜 = {Σ}`; `S₃` linear, `T = 0` | B1, B2 hold trivially, panels in 2 chambers; `T = 0` spans nothing, so not affine | holds | none |
| 6.2 residues | `J = ∅`, `J = S`; tree; Fano plane | single chambers; everything; stars of `q+1`; 7 points, 7 lines, 3 chambers each | holds; Dav08 §18.1 pp. 329–330 | none |
| 6.3 strong transitivity | `GL₃(𝔽_q)`; tree automorphisms; `⟨γ⟩` hyperbolic | ordered frames; edge stabilizer transitive on ray pairs; invariant line = axis; odd length swaps types | holds for even length | C05 |
| 6.4 Davis realization (headline) | `D∞`; `ℤ/2`; free Coxeter group on three involutions | barycentric subdivision of tree; `{C₁,C₂,whole}` gives 2 edges; cosets `{w}`, `{w,ws}` give subdivided 3-regular tree | holds; Dav08 §18.2 p. 336 | none |
| 7.2 Weyl sectors | tree; quadrants in `ℝ²`; `Ã₂`; tip `1/4` in `D∞` complex | rays, subrays; `[0,∞)×{0}` is a KL97 sector, not one here; `W_aff(1/4)` trivial, so KL97 sector is `ℝ` | holds | none |
| RealSemisimpleLieGroups §2.6 (added) | `diag(e²,e⁻¹,e⁻¹)`; central `z` of universal cover of `SL₂(ℝ)` | `λ = (2,−1,−1)`, `λ(g⁻¹) = (1,1,−2) = ι(λ(g))`; `Ad(z) = 1`, `λ(z) = 0` | holds; uniqueness via `exp` injective | none |
| RealSemisimpleLieGroups §5.8 (added) | `uⁿ`; `[[2,1],[0,1/2]]ⁿ` | `σ₁ = (n + √(n²+4))/2`, `2 log σ₁ = 2 log n + o(1)`; upper entry `(2/3)(2ⁿ − 2⁻ⁿ)` | holds | C03 (id) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | CATZeroSpacesPartII §3.1 | yes | yes | `IsCATSpace`, perimeter `< 2D_κ` |
| Conventions | CATZeroSpacesPartII §3.4 | yes | yes | model spaces; `ℝ` is CAT(κ) for every κ |
| Conventions | HigherTeichmullerTheoryDictionary Conventions | yes | yes | `M` meets every component |
| 1.1 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | asymptoty by finite Hausdorff distance, equivalent for unit-speed rays |
| 1.1 | CATZeroSpaces §1.3 | yes | yes | quadrilateral inequality |
| 1.1 | CATZeroSpaces §2.1 | yes | yes | Busemann convexity |
| 1.1 | CATZeroSpaces §3.1 | yes | yes | convex sets |
| 1.1 | CATZeroSpacesPartII §12.1 | yes | yes | ray from each point |
| 1.1 | CATZeroSpacesPartII §12.2 | yes | yes | sets `U(c, r, ε)` |
| 1.2 | CATZeroSpacesPartII §12.2 | yes | yes | open dense embedding |
| 1.2 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | Gromov bordification |
| 1.2 | GeometricTopology §7.1 | yes | yes | upper half-space |
| 1.3 | HigherTeichmullerTheoryDictionary §5.2 | yes | yes | `Hull(A)` |
| 1.3 | CATZeroSpacesPartII §3.3 | yes | yes | monotonicity in κ |
| 1.3 | CATZeroSpacesPartII §3.5 | yes | yes | κ < 0 hyperbolic |
| 1.3 | CATZeroSpacesPartII §6.5 | yes | yes | Hadamard manifolds |
| 1.3 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 1.3 | CATZeroSpacesPartII §12.3 | yes | yes | visual = Gromov boundary |
| 1.3 | GromovHyperbolicGroups §4.1 | yes | yes | lines; Hausdorff `≤ 2δ` |
| 1.3 | CATZeroSpaces §2.1 | yes | yes | continuity of segments |
| 1.3 | CATZeroSpaces §3.1 | yes | yes | |
| 1.3 | CATZeroSpaces §3.3 | yes | yes | projections |
| 1.3 | CATZeroSpaces §5.2 | yes | yes | flat strip |
| 1.3 | CoarseGeometryOfGroupsDictionary §3.3 | yes | yes | `d(p,[x,y]) ≤ (x|y)_p + 2δ` |
| 1.3 | GeometricTopology §7.1 | yes | yes | |
| 1.3 | FuchsianOrbifoldsPartII §0.2 | yes | yes | `C_Γ` |
| 2.1 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | metrically proper |
| 2.2 | HigherTeichmullerTheoryDictionary §5.1 | yes | yes | cobounded gives `Λ = ∂X` |
| 2.2 | CATZeroSpacesPartII §12.3 | yes | yes | |
| 2.2 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.2 | FuchsianOrbifoldsPartII §0.1 | yes | yes | |
| 2.2 | FuchsianOrbifoldsPartII §0.2 | yes | yes | Nielsen core |
| 2.3 | CoarseGeometryOfGroupsDictionary §5.3 | yes | yes | Bowditch's form |
| 2.3 | RealSemisimpleLieGroups §5.3 | yes | yes | Killing metric, Hadamard |
| 2.3 | RealSemisimpleLieGroups §5.5 | yes | yes | rank one, negative curvature |
| 2.3 | RealSemisimpleLieGroups §5.6 | yes | yes | proper discontinuity |
| 2.3 | CATZeroSpacesPartII §6.5 | yes | yes | |
| 2.3 | CATZeroSpacesPartII §12.2 | yes | yes | |
| 2.3 | GeometricTopology §7.1 | yes | yes | Check |
| 2.3 | RealSemisimpleLieGroups §5.7 | yes | yes | Check |
| 2.3 | BallQuotientsAndComplexHyperbolicLattices §1.5 | yes | yes | Heisenberg group; Check |
| 2.3 | CoarseGeometryOfGroupsDictionary §5.4 | yes | yes | needs ≥ 3 points; `Λ_Γ` infinite |
| 2.4 | HigherTeichmullerTheoryDictionary §5.1 | yes | yes | |
| 2.4 | CATZeroSpacesPartII §12.2 | yes | yes | compact for proper X |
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
| 2.5 | HyperbolicDynamicsAndThermodynamicFormalism §9.3 | yes | yes | geodesic flows |
| 2.6 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | |
| 2.6 | HyperbolicDynamicsAndThermodynamicFormalism §10.4 | yes | yes | Anosov flow is a basic set; cited item |
| 3.1 | RealSemisimpleLieGroups §2.6 | yes (added) | yes | Jordan projection; `SL_d` formula |
| 3.1 | RealSemisimpleLieGroups §4.4 | yes | yes | `G/P` |
| 3.1 | HigherTeichmullerTheoryDictionary §3.1 | yes | yes | `P_Θ = Q_{Π∖Θ}` |
| 3.1 | HigherTeichmullerTheoryDictionary §4.2 | yes | yes | derivative criterion |
| 3.2 | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | `μ(g⁻¹) = ι(μ(g))`; GGKW17 bound |
| 3.2 | RealSemisimpleLieGroups §2.6 | yes (added) | yes | |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | `|d_𝔞| = d` |
| 3.2 | RealSemisimpleLieGroups §5.6 | yes | yes | |
| 3.2 | RealSemisimpleLieGroups §5.8 | yes (added) | yes | id also added by #6774 (C03) |
| 3.3 | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | |
| 3.3 | RealSemisimpleLieGroups §5.5 | yes | yes | |
| 3.3 | RealSemisimpleLieGroups §5.6 | yes | yes | |
| 4.1 | LatticesInLieGroups §2.2 | yes | yes | `{H ∩ U = {1}}` closed; discrete `G` |
| 4.2 | LatticesInLieGroups §1.1 | yes | yes | uniqueness, full support |
| 4.2 | LatticesInLieGroups §2.2 | yes | yes | conjugation continuous |
| 4.2 | ProbabilisticAndMetricNumberTheory §4.9a | yes | yes | |
| 4.3 | LatticesInLieGroups §2.2 | yes | yes | metrizable |
| 4.4 | LatticesInLieGroups §2.2 | yes | yes | |
| 4.5 | LatticesInLieGroups §2.1 | yes | yes | `{F ∩ K ≠ ∅}` closed |
| 4.5 | LatticesInLieGroups §2.2 | yes | yes | |
| 5.2 | DistanceRegularGraphsCodesAndPolygons Layer 8 | yes | yes | `IsThick` |
| 5.3 | ReductiveGroupsPartII §RG2.2.4 | yes | yes | tree; Check |
| 5.5 | ReflectionInvariantTheory §3.1 | yes | yes | chambers |
| 5.5 | ReductiveGroupsPartII §RG2.1.4 | yes | yes | Check |
| 6.1 | ArithmeticKTheory §3.2 | yes | yes | `titsBuilding`; Check |
| 6.1 | DistanceRegularGraphsCodesAndPolygons Layer 8 | yes | yes | Check |
| 7.1 | CATZeroSpacesPartII §1.1 | yes | yes | `comparisonAngle` |
| 7.1 | CATZeroSpacesPartII §2.1 | yes | yes | Alexandrov angle |
| 7.1 | ReductiveGroupsPartII §RG2.1.4 | yes | yes | cited item |
| 7.1 | ReductiveGroupsPartII §RG2.2.1 | yes | yes | cited item |
| 7.1 | ReductiveGroupsPartII §RG2.2.2 | yes | yes | cited item |
| 7.2 | ReflectionInvariantTheory §3.1 | yes | yes | simple transitivity |
| RealSemisimpleLieGroups §2.6 | LieGroups Layer 9 | yes | yes | `CartanInvolution`, `lieExp` |
| RealSemisimpleLieGroups §5.8 | LieGroups Layer 9 | yes | yes | |

- Source locators checked against the text: 73. Rob03 8, Kha26 10, Sul79 6, Qui02 8, LWW26 2, GGKW17 2, FG23 4, GL23 1, Gel18 2, AGV14 1, EK24 6, Dav08 13 (printed pages confirmed), OP25 2, KL97 4, Bis25 3, Tso26 1.
- Library declarations opened at the pins: 35, among them `TauCeti.busemann` and `TauCeti.tendsto_busemannApprox` (`Topology/MetricSpace/Busemann.lean`), `TauCeti.IsCATZeroSpace` and `TauCeti.IsGeodesicSegment.dist_sq_le` (`Topology/MetricSpace/CATZero.lean`), `TauCeti.UpperHalfPlane.idealConvexHull`, `Subgroup.IsLattice`, `CoxeterSystem.parabolic`, `RootPairing.extendedAffineWeylGroup`, Mathlib `ClosedSubgroup`, `spectralNorm`, `Module.End.iSup_maxGenEigenspace_eq_top`, `LieDerivation.IsKilling.exists_eq_ad`. No visual boundary, building, Coxeter complex, invariant random subgroup or conformal density exists at either pin.
- Cross-roadmap citations resolved: 91 in `*Needs:*` lines and Conventions (table above), plus 8 in the scope section (CATZeroCubeComplexes §10.5, RightAngledArtinGroupsAndSpecialCubeComplexes §0.8, ScalarCurvatureAndHyperbolicVolume §0.5, GeometricallyFiniteKleinianGroups §§3.2, 11.1, 11.2 at their open heads; RandomClosedSetsAndBooleanModels §1.1, AdelicAlgebraicGroups §3.4 on main). The sign claim against GeometricallyFiniteKleinianGroups §11.2 holds: its `β_∞(x,y) = log(t_y/t_x)`.
- Automatic checks: all passed. Dependency check: `depcheck: 112 roadmaps, 504 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3842257c70d2`, with HigherTeichmullerTheoryDictionary, GromovHyperbolicGroups and LatticesInLieGroups read at their open heads.
- Elaboration: `Suggested.lean` gives three `sorry` warnings and nothing else. `#check` of all six declarations matches the README's statements and generality. One-tactic probes (`simp`, `aesop`, `grind`) close none. A downstream probe stating FG23 Theorem 1.5's "if" direction against `IsConfined` and Tau Ceti's `Subgroup.IsLattice` elaborates.
- Supplier additions: §2.6 and §5.8 of RealSemisimpleLieGroups stand at the ends of Layers 2 and 5 with ids free on main. They have no record lines and no gap wording. Their Quint locators are ones this README gives.
- Filed text: 28 sections compared (board issue 41465); departures: none. The filed lattice citation "AdelicAlgebraicGroups §3.4" is carried. That section is adelic reduction theory, which this README cites for arithmetic lattices, and the general lattice notion is Tau Ceti's `Subgroup.IsLattice`, as the rule on citing the library requires.

Downstream use: FG23 Theorem 1.5 (confinement against lattices in normal subgroups), 5 clauses: `G` locally compact Hausdorff → Mathlib classes; `Λ` closed discrete → `ClosedSubgroup`, `DiscreteTopology`; confined → 4.5 `IsConfined`, FG form by `isConfined_iff_exists_isCompact_of_noSmallSubgroups`; `H` nontrivial closed normal → Mathlib `Subgroup.Normal`; `Λ ∩ H` a lattice in `H` → Tau Ceti `Subgroup.IsLattice`, LatticesInLieGroups §1.1.

Downstream use: Kha26 Theorem 1.1's measure data, 7 clauses: rank-one `X` with normalized metric → Conventions, RealSemisimpleLieGroups §§5.3, 5.5; `Γ` discrete → RealSemisimpleLieGroups §5.6; non-elementary → 2.2, HigherTeichmullerTheoryDictionary §5.1; geometrically finite → 2.3, CoarseGeometryOfGroupsDictionary §5.4; `δ_Γ` → 2.1; `k_max`, `k_min` → 2.3; Patterson–Sullivan density and normalized `m_Γ` → 2.4, 2.6, with finiteness cited for real hyperbolic space and a hypothesis otherwise.

Downstream use: EK24's spherical buildings with a strongly transitive action, 5 clauses: chamber complex → 5.1; `q`-thick → 5.2; type function → 5.3; building → 6.1; strongly transitive → 6.3.

Overlap check: read GeometricallyFiniteKleinianGroups, CATZeroSpacesPartII, HigherTeichmullerTheoryDictionary, SurfaceSubgroupsOfHyperbolicThreeManifolds and GromovHyperbolicGroups (open), and CoarseGeometryOfGroupsDictionary, RealSemisimpleLieGroups and BallQuotientsAndComplexHyperbolicLattices (main). Shared objects:
- critical exponent, conformal densities and convex core: GeometricallyFiniteKleinianGroups states the Kleinian special cases in §§11.1, 11.2 and 3.2; the general forms are owned here, and this roadmap's scope states the relation;
- limit sets and `Hull(A)`: owner HigherTeichmullerTheoryDictionary §§5.1–5.2, cited;
- the Chabauty space: owner LatticesInLieGroups §2.2, cited, and restated in Lean under this roadmap's own namespace;
- nothing else shared.

Source independence: 26 passages compared with 18 sources, none shared beyond formulas and one-line definitions (longest run about 10 words, KL97 §4.1.2's thickness of a Euclidean building). Largest share Dav08, 16 of 126 locators. Contents compared with Dav08 (Chapters 4–7 and 18): independent; Layers 1–4 have no counterpart there, and Layers 5–7 follow EK24 and KL97 in the order their dependency lines force.

Research link: from the README's Downstream consumers and the sources at their locators. Layers 1–2 are the vocabulary of Khalil (2026, exponential mixing for geometrically finite rank-one quotients). Layer 3 is that of Lutsko–Weich–Wolf (2026) and Tsouvalas (2026), Layer 4 that of Fraczyk–Gelander (2023), and Layers 5–7 that of Evra–Kaufman (2024), Osajda–Przytycki (2025) and Stadler (2024).

Scope: mainstream mathematics — Roblin, Mém. SMF 95 (2003); Sullivan, Publ. IHÉS 50 (1979); Kleiner–Leeb, Publ. IHÉS 86 (1997) (Numdam copies); Fraczyk–Gelander, Ann. of Math. 197 (2023); Khalil, JAMS 39 (2026) (publisher DOI redirects); Davis, Princeton UP (2008); Abramenko–Brown, Springer GTM 248 (2008). No cited author is the pull request's author.

## Not verifiable

- BH99, Part II, Chapter 8 (1.1, Busemann functions of CAT(0) spaces): settled as uncertified; no legal copy.
- AB08, Chapters 3–6 and Theorem 4.131 (5.4, 6.1, 6.2, 6.3): settled as uncertified; no legal copy. EK24 §5.1 cites Theorem 4.131 as the README says.

## Source issues

- **Error** in Kha26 at §2.3, (2.2), printed p. 8: the source says the product measure of two conformal densities of arbitrary dimensions `s₁`, `s₂` is invariant under the geodesic flow; it should be: the flow at time `t` multiplies it by `e^{(s₂ − s₁)t}`, so it is invariant only when `s₁ = s₂` (or it is zero); affects nothing (the README states the correct factor, with Roblin's formula).

## For the human reviewers

- none
