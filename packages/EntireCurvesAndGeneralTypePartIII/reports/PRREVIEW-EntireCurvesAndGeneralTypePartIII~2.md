# Review of EntireCurvesAndGeneralTypePartIII (pull request #7264 at f522cb6)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and a second, independent pass over every statement, Check and route found no false or unsupported mathematics, no statement of `Suggested.lean` that differs from the README, and no supplier section on main or in EntireCurvesAndGeneralTypePartII that fails to state what is used. There are no small corrections and no format notes; the previous small correction is repaired in the description. The one earlier finding, that the first part EntireCurvesAndGeneralType is not yet in the repository, is deferred and still stands, and it is why this pull request cannot merge yet. One licence question is left for the human reviewers.

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 — repaired. The description's dependencies paragraph now reads "Two of its prerequisites are not on main", names EntireCurvesAndGeneralTypePartII and EntireCurvesAndGeneralType with the sections each supplies, says of the latter "It is neither on main nor an open roadmap pull request, and it is not in the merge order", and names EntireCurvesAndGeneralTypePartIV as "the one consumer named". The validation paragraph says the dependency check "does not see the edge to EntireCurvesAndGeneralType".

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 12.1(b), (c) det ≥ c | n = 1; c ≤ 0; w = \|z\| | \|m\|²·L ≥ 1 for all \|m\|² > 1/c iff L ≥ c; c ≤ 0 no M qualifies; Lev \|z\| = 1/(4\|z\|) ≥ c iff \|z\| ≤ 1/(4c) | holds | none |
| 12.1(c) C² case | ψ = Taylor₂ + ε\|z − y\|² | w − ψ = o(\|z − y\|²) − ε\|z − y\|², maximal at y; sums differ by ε·Σ\|M_j\|² → 0 | holds | none |
| 12.2(d)(i) | W = diag(2, 1/4), c = 1; W definite, det < c; W singular; n = 1, W = 0 | tr = 0.8 + 0.8 = 1.6 < 2 with \|det M\|² = 1.28; κ-witness: tr = nκ < n, \|det M\|² = κⁿ/det W > 1/c; n = 1: tr = 0, \|det\|² = μ₁² | holds | none |
| 12.3(e) | C = ℂ², K = 0, δ = 0 and 3 | ω = −(2 − δ)·FS, Gram = FS·\|y\|⁴: constant γ works iff δ < 2 + e^γ; δ = 0 all γ, δ = 3 γ > 0 | holds | none |
| (54) | f = \|y₁\|²/\|y\|² on ℂ²; n = 0 | critical values {0, 1}; c ∉ {0, −1} regular; n = 0: need c ∉ {−a₁, −a₂} | holds; matches step 54 | none |
| (55) | φ = 2, ψ = 1, δ = 3; regions λ ≤ ε, ≥ 1 − ε, between | χ = 1 − w·log(1 + e^(−1/w)); κ″ = λ(1 − λ)/w; middle: Σω ≤ B·F₀ − (ε/2w)·m₀ < 0; outer: χ ≥ φ − w·log 2, Lev χ ≤ Lev φ + 2εB·FS | holds | none |
| (56) | regions d < r₁, [r₁, r₂], > r₂ | ψ′ ≥ ψ − 4ε ≥ ψ − η₀; ψ′ ≥ ψ + σr₁ − 4ε ≥ ψ + 4ε > χ₀ + ε; ψ′ ≥ ψ + M − 4ε; at y: φ ≤ ψ − 3ε | holds; source's eventual hypothesis equivalent | none |
| (58) headline | n = 1, χ = (1, t), g = 1 | Gram(F_χ) = 1; c = 1/(2e^D(1 + \|t\|²)²); witness Gram = \|det M\|²·Gram(F_χ) > e^D\|y\|^(2(n+1)) ≥ e^(−φ′(y))\|y\|^(2(n+1)) | holds; Lean = README = step 58 plus clause (i) | none |
| 13.1(e), Checks | \|z₁\|² − ½\|z₂\|²; \|z₁\| | Laplacian 4 − 2 = 2 > 0 but Lev(e₂) = −½, circle mean w(y) − ½; Lev \|z₁\| = \|v₁\|²/(4\|z₁\|) ≥ 0 | holds | none |
| (4) headline | ψ_K = Re p(ζ) − ε\|ζ\|² + K\|u\|²; n = 0; v = 0 | Lev(ψ_K; z; v) = −ε; on \|u\| = ρ value ≤ sup w + const − Kρ²; limit gives w(y) ≤ Re p(0) + ε; n = 0 both sides true | holds; Lean = step 4 | none |
| (6) | \|x\|, −\|x\| on ℝ; \|x\|² on ℝ^d; dim 0 | 0 ≤ ½; ψ = −Kx² has Δ = −2K < 0 and 0 > −½; mean d/(d + 2); Δ(H − ε\|z − x\|²) = −2ε·dim E | holds | none |
| (5), 13.4(c) | \|z\|², circled and not | w_s = \|y\|² + s²m₂; first moment a ≠ 0: at y = −a, w_s − w = −2s\|a\|² + s²m₂ < 0 | holds | none |
| (7), (8) | c^(1/n)\|z\|²; H = diag(t, 1/t) | Δ\|ξ\|² = 4n on ℝ^(2n); ball mean expansion t²ΔU/(4n + 4); λ₁ = 1/t ≥ t/(t² + 1) = c/Λ | holds | none |
| (9) | \|z\|², \|z\| on the unit disc | m₂s² ≤ s², Λ = 1; s·m₁ > Λs² near 0; route bounds n·πⁿ‖ρ‖Λ₀s² and (121π)ⁿ‖ρ‖Λ₀ recomputed; B(y, τ) ⊆ B(y₀, 0.61r) | holds; = step 9 | none |
| (10) | κ(\|z\|²/16 − 1); max(log(\|z\|²/16), −κ); n = 0 | ≤ πe^κ; 16π + 16π(κ − log 16) = 16π(1 + κ − 2 log 4); 4ⁿ(9π)ⁿκ ≤ α iff κ ≤ α/(36π)ⁿ | holds | none |
| (11) | n = 1, φ = a\|z\|², α = e^((a−c)\|z\|²) | left aπ/(2c − a); right c²π/(2c − a)²; gap (c − a)²; wrong sign gives 0 against π/3 at c = 2a | holds | none |
| (13) | conj(z₂) on ℂ²; n = 1 | ∂̄₂u = 1; Δφ = 4Σ∂̄_j∂_jφ; pinned Tau Ceti lemma is for functions on ℂ only | holds; not a duplicate | none |
| (14), 14.4(a) | Ω = ℂ, φ = \|z\|², g = conj(z), F = 1 | \|∂̄g(v)\|² = \|v\|² = Lev φ; h = 0 gives π ≤ 2π; F = ½ not admissible | holds; = step 14 | none |
| (15), (16) | same data, w = 0 | conj(z) ⟂ holomorphic functions, least norm π = ∫F·e^(−φ): constant 1 sharp; source has 2 and interiors of compacts | holds; stronger than source, by SingularHermitianMetricsAndL2Methods §3.8 | none |
| (17) | \|z\|²; (Re z)² | P = \|y\|², \|∂̄P(u)\| = \|y\|\|u\|; P = y·Re y, Re P = (Re y)², Λ = ½ | holds | none |
| (19) (Lean) | v = l\|z\|², n = 1; ‖y‖_∞ ≥ 1 | c² = l/(π(1 − e^(−l))); Lev(n·log\|z\|²) ≤ 16n/9 ≤ 2n where ‖z‖_∞ ≥ ¾; e^(−(l/2)\|y\|²)\|y\|^(2n) ≤ C·e^(−(l/4)\|y\|²) | holds; C uniform in R; Lean = step 19 | none |
| (20) | closed unit disc; a point; route constants | π/(36s²) centres; point: k·s² → 0; θ·λ(B_e(x, 6√n·s)) < (εs/2)^(2n) < (πε²s²)ⁿ; cube half-diagonal 1.5√2·s < 3s | holds | none |
| 15.4(a), (21) headline | w = 0 on a disc; \|z\| + \|z\|²; route constants | ∫\|∂̄g\|² = ¼∫\|∇g\|² ≥ (j₀²/4)τm∫\|g\|², so C < 4/j₀² ≈ 0.69; k(a) ≥ −(1 + 64n)Λσ² ≥ −κ; count c₀mⁿ/(σR)^(2n) ≥ (C + 1)τmⁿ | holds; Lean = step 21 | none |
| (22) | ψ = Re(az); ψ constant | \|factor\|² = e^(mτ·Dψ(y_i)(z − y_i)); remainder ≤ nK/(2τm), factor in [e^(−nK/2), e^(nK/2)] | holds | none |
| 16.1, (25) | trivial cover; P = t² − ξ; ℓ at ξ = (1, 0) | ρ_a = (2 + \|ξ\|²)^(−a²); 4ξ = −4P + 2t·∂_tP; Lev ℓ = ¼ (e₁), ½ (e₂); C = c₁/ρ_min | holds; = EqnRoot.lean | none |
| (26) | P = t(t − ξ), Δ = ξ²; P = t² − ξ | (2t − ξ)² = 4P + ξ²; h = t/ξ needs s₁ = 1/ξ, Δ·h = ξt; double cover: s₁ = (h₊ − h₋)/(2√ξ) = O(\|ξ\|^(−½)), removable, e = 0 | holds | none |
| (27), (28) | trivial cover, w = \|ξ\|²; h = ξ^q, w = jℓ | all ξ^j are L²; L² iff j > q + 1; projection argument: ‖g − R(h)‖ ≥ ‖g‖ against ≤ ‖g‖/2 | holds | none |
| (29) headline | trivial cover, w = aℓ; a = b = 0 | det Lev = aⁿ(1 + \|ξ\|²)^(−(n+1)); binom(D + n, n) ≥ (ma)ⁿ/n!; W_m ≤ mA + ⌈m(a + τ)⌉ℓ − bm·log\|X/Δ^e\|²; a = b = 0 forces w constant | holds; Lean = step 29 | none |
| Conventions | G; λ; FS | ∫_𝔻 G = 4∫₀¹ r·log(1/r) dr = 1; λ(B(y, s)) = (πs²)ⁿ; FS = π·Re H_y(V, V) | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1 | FiniteDifferenceStabilityAndMethodOfLines §8.1 | main | yes | subsolution relative to K, F nonincreasing in the Hessian |
| 12.3(e) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) and 8.3 | open head, earlier in the order | yes | infimum in [−∞, +∞], scale invariance, (43)(i) |
| 12.4 (54) | EntireCurvesAndGeneralType §§4.3(b)(i), (iii)–(vi) and 4.5 | not in the repository | in the board design, yes | deferred (D01) |
| 12.5 (55) | EntireCurvesAndGeneralTypePartII §§8.2(a) and 8.3 | open head | yes | (43)(iii), (43)(iv) with compact S and C² perturbations |
| 12.5 (55) | EntireCurvesAndGeneralType §§4.3(b)(i)–(iii) and 4.5(d)(ii) | not in the repository | in the board design, yes | deferred (D01) |
| 12.5 (56) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) and 8.3 | open head | yes | as for (55) |
| 12.5 (56) | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(iii) and 4.5(d)(ii) | not in the repository | in the board design, yes | deferred (D01) |
| 12.6 (58) | EntireCurvesAndGeneralTypePartII §§8.2(a) and 8.2(b) | open head | yes | supersolution at a point; infimum |
| 12.6 (58) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(vi), 4.5(d)(iii) and 4.6(f) | not in the repository | in the board design, yes | deferred (D01) |
| 13.1(a)–(b) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | main | yes | as for 12.1 |
| 13.1(d) | SingularHermitianMetricsAndL2Methods §0.1 | main | yes | disc definition and the line characterisation |
| 13.1(d) | PDE §3.2a | main | yes | sphere-mean subharmonicity on open sets |
| 13.1(e), 13.2 (4), 13.6 (9) | EntireCurvesAndGeneralType §3.1(b) | not in the repository | in the board design, yes | deferred (D01) |
| 13.3 (6) | PDE §3.2a | main | yes | closed balls inside the open ball |
| 14.1 (10) | SingularHermitianMetricsAndL2Methods §1.2 | main | yes | uniform statement, n ≥ 1; n = 0 treated apart |
| 14.4(a) | SingularHermitianMetricsAndL2Methods §3.8 | main | yes | the norm with 0/0 = 0 |
| 14.5 (15) | SingularHermitianMetricsAndL2Methods §§0.1, 3.1 and 3.8 | main | yes | C² criterion, continuous exhaustion, estimate with constant 1 |
| 14.5 (15), (16) | EntireCurvesAndGeneralType §3.3(d) | not in the repository | in the board design, yes | deferred (D01) |
| 14.5 (16) | SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1 and 3.8 | main | yes | 0.3(a): radial regularisations decrease to u |
| 15.2 (19) | SingularHermitianMetricsAndL2Methods §§3.7 and 3.8 | main | yes | 3.7(a) with A = Λ and with A = Λ + 2n |
| 15.2 (19) | EntireCurvesAndGeneralType §§3.3(d) and 3.2(c) | not in the repository | in the board design, yes | deferred (D01); 3.2(c) for the second Check only |
| 16.1 | EntireCurvesAndGeneralType §§6.1 and 6.2(a) | not in the repository | in the board design, yes | deferred (D01) |
| 16.2 (25) | EntireCurvesAndGeneralType §§3.2(c), 4.2(a), 6.1, 6.2(a) and 6.2(b) | not in the repository | in the board design, yes | deferred (D01) |
| 16.3 (26) | EntireCurvesAndGeneralType §§6.1 and 6.2(a) | not in the repository | in the board design, yes | deferred (D01) |
| 16.4 (27) | EntireCurvesAndGeneralType §6.2(a) | not in the repository | in the board design, yes | deferred (D01) |
| 16.5 (28) | EntireCurvesAndGeneralType §§3.2(c), 6.1 and 6.2(a) | not in the repository | in the board design, yes | deferred (D01) |

Downstream use: (58), 11 clauses: cone C → EntireCurvesAndGeneralType §4.1 (D01), restated as `Cone`; curvature field → its §4.4 (D01), `Cone.IsCurvatureField`; δ, U open → Mathlib; χ, g holomorphic → Mathlib `DifferentiableOn`; frame F_χ → its §4.1 (D01), `frameOf`, `Cone.IsFrame`; supersolutions → EntireCurvesAndGeneralTypePartII §8.2(a); φ_min,δ → its §8.2(b), `Cone.phiMin`; Φ_(δ,φ) → EntireCurvesAndGeneralType §4.5 (D01), `potential`; class P → 12.1(a); det ≥ c in the viscosity sense → 12.1(c); polydisc → Conventions.

Downstream use: (29), 9 clauses: Z → EntireCurvesAndGeneralType §6.1 (D01), `BranchedCoverData`; branches → its §6.1 (D01), `BranchedCoverData.IsBranch`; local determinant bounds → 16.1(b)(ii); X/Δ^e → its §6.1 (D01), `BranchedCoverData.quotNormSq`; ℓ → Conventions; S and deg_t → Mathlib `Polynomial`, `MvPolynomial`; values S(p) → `evalAt`; independence → Mathlib `LinearIndependent`; ceiling → Mathlib `Nat.ceil`. EntireCurvesAndGeneralTypePartIV at its head cites §§12.1, 12.6, 16.1(b)(ii) and 16.6, all of which exist here.

Downstream use: (21), 6 clauses: polydisc → Conventions; class P → 12.1(a); \|w\| ≤ b → hypothesis; det ≥ c > 0 → 12.1(c); bump property → 15.4(a), `HasBumpProperty`; \|∂̄g\|² → `dbarNormSq` on `TauCeti.conjWirtingerDeriv`.

- Source locators checked against the text: the 15 sampled targets and steps 4–17, 19–22, 25–29, 54–56, 58, each read against AAC26 (Space.lean, EqnRoot.lean, Brody.lean) with the step number read off the field order of BirationalData.lean (AAC26 BirationalData.lean lines 16–41 and 66–70); the six DemaillyCADG locators at printed pp. 330, 332, 364, 370, 371, 376.
- Library declarations opened at the pins: 86 backticked library names all occur at the pins; statements read for `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero` (Analysis/Complex/RiemannExtension.lean), `TauCeti.addHaar_image_criticalPoints_eq_zero` (Analysis/Calculus/Sard/OutermostStratum.lean), `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (Analysis/PDE/PoissonIntegral/Ball.lean), `TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq` (Analysis/Complex/Wirtinger/Weyl.lean, functions on ℂ), `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow` (Mathlib Analysis/Complex/Liouville.lean).
- Cross-roadmap citations resolved: SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 0.3a, 1.2, 3.1, 3.2, 3.7, 3.8, 3.8a, 9.1; PDE §3.2a; FiniteDifferenceStabilityAndMethodOfLines §8.1; EntireCurvesAndGeneralTypePartII §§8.2, 8.3 at its head; the 62 citations of EntireCurvesAndGeneralType against its design on the board; boundary claims about ComplexHessianEquations, OptimalTransport, HamiltonJacobiAndConservationLaws, PDE, PseudoholomorphicCurveAnalysis §3.2 and ComplexKahlerGeometry §3.5.
- Elaboration of `Suggested.lean` at the pins: 5 `sorry` warnings and nothing else. Every declaration carries its hypotheses in its own signature; the five theorem types were compared with the README statements and agree. One-tactic probe (`rfl`, `simp`, `trivial`, `infer_instance`): none closes any of the 5 theorems.
- Dependency check output: `depcheck: 46 roadmaps, 153 edges, 0 problem(s)`, with no UPWARD or CYCLE line; it does not see EntireCurvesAndGeneralType (D01).
- Automatic checks: all passed; none set aside.
- Pull request text against the head: adds one new folder (README, `Suggested.lean`, `metadata.toml` with `topic = "math.CV"`, `core = true`), nothing outside it; the description's counts and its statements on prerequisites agree with the head.

Overlap check: read EntireCurvesAndGeneralTypePartII, EntireCurvesAndGeneralTypePartIV, SingularHermitianMetricsAndL2Methods, ComplexHessianEquations, PDE and OptimalControlAndHamiltonJacobi. Shared objects and owners: supersolutions and their infimum (EntireCurvesAndGeneralTypePartII §8.2, cited); plurisubharmonic functions with values in [−∞, ∞), Skoda's and Hörmander's estimates (SingularHermitianMetricsAndL2Methods §§0.1, 1.2, 3.8, cited); subharmonic functions (PDE §3.2a, cited); viscosity sub- and supersolutions come from FiniteDifferenceStabilityAndMethodOfLines §8.1 (cited). ComplexHessianEquations and PDE exclude viscosity solutions. A search of all open heads and main for the bump property, circled mollifiers, the viscosity form and det ≥ c found them only here and, as a consumer, in EntireCurvesAndGeneralTypePartIV. Nothing is doubly owned.

Source independence: 24 passages compared with 2 sources (the sampled and remaining step statements against AAC26's Lean, which has no prose; 6 DemaillyCADG locators; further passages: the Derivatives convention, the bullets of 12.1(c), 13.4(c), the route of (11), steps 3–4 of (14)), none shared. Largest share: AAC26, 41 of 47 locators. Contents compared with AAC26 (the step order of BirationalData.lean and its three statement files): independent. Layers 13–16 keep the step order 4–29 because the needs lines force it ((5) needs 13.1(e), (7) needs (6), (14) needs (11)–(13), (21) needs (4)–(10), (19), (20), (27) needs (21), (22), (25), (29) needs (26)–(28)); Layer 12 gathers steps 54–58 with definitions from another file, and Layers 13–15 split one file by subject.

Research link: (58) and (29) are steps 58 and 29 of the Alpöge–Anonymous–Claude (2026) Lean proof that a projective variety whose punctured cone carries no entire curve is of general type, and (14)–(16) are Hörmander's weighted L² estimates (Demailly, CADG, Ch. VIII); rests on the README and AAC26, BirationalData.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published, personal and fit tests: headlines (4), (21), (29), (58) are steps 4, 21, 29, 58 of AAC26 (Space.lean, Brody.lean, EqnRoot.lean), unrefereed. Field: mathematics, several complex variables. No author match: CBirkbeck against Alpöge, Sutherland, Demailly.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `Cone` keeps AAC26's structure name and its `eqn` and `smooth` fields (AH/HyperbolicCones/Cone.lean); `IsClassP`, `DetGeAt`, `DetGeViscosity`, `IsPshDisc`, `HasBumpProperty` and `BranchedCoverData` restate Space.lean and EqnRoot.lean definitions, renamed. The README gives AAC26 as Apache-2.0.
