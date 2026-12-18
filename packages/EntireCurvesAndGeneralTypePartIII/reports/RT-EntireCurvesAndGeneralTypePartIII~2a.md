<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38840#issuecomment-7852922512 -->
Red team round 2 pass a (claude) of fce2b69

Verdict: accepted

**Source independence:** 44 passages compared with 2 sources (36 statements and definitions against the code of AAC26, whose cited files carry no prose, and 8 passages against DemaillyCADG), none shared; largest share AAC26, 41 of 44 locators; contents compared with AAC26 (four files of statements, no table of contents): Layer 12 (steps 54–58) stands before Layers 13–16 (steps 4–29), the layers are cut by their mathematics, and the order inside each is forced by the needs lines ((7) needs (6), (9) needs (5), (14) needs (11)–(13), (21) needs (4)–(10), (19), (20), (27) needs (21), (22), (25), (29) needs (26)–(28)): independent.

**Research link:** The headlines are the pluripotential and L² steps of the Alpöge–Anonymous–Claude Lean proof (AAC26, 2026) that a projective variety whose punctured cone has no entire curve is of general type; they use Hörmander's L² estimates as in Demailly (2012). Rests on the README and on AAC26 Space.lean, Brody.lean, EqnRoot.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (unrefereed, GitHub commit 91ea0fd), which carries all five headlines and the central notions. Field: several complex variables. No source author is the pull request's author. Lowest rung: Tau Ceti's Levi form and Weyl's lemma.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; one small correction and one format note, none blocking. The ten repairs of round 1 are all in place at this head and none introduced an error. The full pass was run again: every statement of Layers 12–16 was set beside the statement of the source development it locates (36 statements and definitions in four files), every route and Check was recomputed, the five Lean theorems and 31 definitions were compared with the README and with their elaborated types, and every cited section of a roadmap on main and of EntireCurvesAndGeneralTypePartII at its open head was opened. One matter remains outside what a pass can settle and is recorded for the human reviewers: the base roadmap EntireCurvesAndGeneralType has no text on main, in an open pull request or on the board at this head.

Source independence: 44 passages compared with 2 sources (36 statements and definitions against the code of AAC26, whose cited files carry no prose, and 8 passages against DemaillyCADG), none shared; largest share AAC26, 41 of 44 locators; contents compared with AAC26 (four files of statements, no table of contents): Layer 12 (steps 54–58) stands before Layers 13–16 (steps 4–29), the layers are cut by their mathematics, and the order inside each is forced by the needs lines ((7) needs (6), (9) needs (5), (14) needs (11)–(13), (21) needs (4)–(10), (19), (20), (27) needs (21), (22), (25), (29) needs (26)–(28)): independent.

Research link: The headlines are the pluripotential and L² steps of the Alpöge–Anonymous–Claude Lean proof (AAC26, 2026) that a projective variety whose punctured cone has no entire curve is of general type; they use Hörmander's L² estimates as in Demailly (2012). Rests on the README and on AAC26 Space.lean, Brody.lean, EqnRoot.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (unrefereed, GitHub commit 91ea0fd), which carries all five headlines and the central notions. Field: several complex variables. No source author is the pull request's author. Lowest rung: Tau Ceti's Levi form and Weyl's lemma.

## Round 1 repairs, item by item

| round 1 item | repaired passage at this head | status | witness |
|---|---|---|---|
| a/C01, b/C01 (four headlines in the Summary, five in the Conventions) | Conventions, "Formal statements" (line 25): "states the four headline theorems of the Summary, (4), (58), (21) and (29), and the peak functions with Gaussian decay (19), the L² step on which the bump property (21) rests"; the module docstring of `Suggested.lean` says the same | repaired | the Summary has 4 bullets, the Lean file 5 theorems; the route of (21), step 3, applies (19), and (19) is in the needs line of (21) |
| a/C02 ((11) against SingularHermitianMetricsAndL2Methods §3.2) | Remark of 14.2 (line 365): "with η ≡ 1, in the limit λ → 0"; boundary paragraph (line 741): "with η ≡ 1 and in the limit λ → 0" | repaired | §3.2 on main has the factor (η + λ)^(1/2) on the ∂̄* term; with η ≡ 1 the coefficient is 1 + λ, and (11) has 1 |
| a/C03, b/N01 (two proof files said not to be readable) | source lines of (14) and (26): "proof in AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean" and "proof in AH/PlurisubharmonicWeights/NormIdentityKey.lean", nothing more | repaired | AAC26 DifferentiableOnConstHM.lean line 986 and NormIdentityKey.lean line 1426 are the theorems of the types of the fields for steps 14 and 26 (BirationalData.lean lines 26 and 38); neither file has `sorry` or `axiom` |
| a/C04, b/N02 (file of `measureSpaceOfInnerProductSpace`) | Mathlib contract (line 756): "(`measureSpaceOfInnerProductSpace`, `Mathlib/MeasureTheory/Measure/Haar/OfBasis.lean`; `OrthonormalBasis.volume_parallelepiped`, `Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean`)"; `Real.circleAverage` now carries `Mathlib/MeasureTheory/Integral/CircleAverage.lean` | repaired | both declarations opened at the pin in the files named; `Real.circleAverage` is defined in the file named |
| a/N01 (the Check of (19) uses §3.2(c)) | needs line of (19) (line 503): "for the second Check only, EntireCurvesAndGeneralType §3.2(c)" | repaired | written with the roadmap's name and a sign |
| a/N02, b/N03 (bare section lists of another roadmap) | boundary paragraph: "in SingularHermitianMetricsAndL2Methods §§0.1, 0.3(a), 0.3a, 1.2, 3.1, 3.8, 3.2 and 9.1"; "PDE §3.2a"; route of (19), step 4: "SingularHermitianMetricsAndL2Methods §3.7(a) with the weight Ψ_0" | repaired | all nine sections are headings of that roadmap on main |
| a/N03 (one goal theorem against "two theorems") | Summary (line 3): "and the variant in which the punctured cone is hyperbolic modulo the zero set of a homogeneous form not vanishing on the variety" | repaired | agrees with the Summary of EntireCurvesAndGeneralTypePartII at its open head |
| b/C02 (what steps 6 and 58 of the source state) | (6): "which states the ball mean at the centre of the unit ball of ℝ^d; the sphere means and the comparison with PDE §3.2a are this roadmap's"; (58): "which states (ii) and (iii), the latter without the condition B(t, r) ⊆ U, which shrinking r provides; clause (i) is this roadmap's" | repaired | AAC26 line 96 to line 100 concludes the ball mean at 0 only; AAC26 Brody.lean lines 38–43 conclude class P and the determinant bound only |
| b/N04 (needs lines) | 13.1(e) lists 13.1(a), 13.1(b); (5) lists 12.1(a); (25) lists 13.1(a), 13.1(b); (27) lists 12.1(a); Layer 16 Dependencies lists 12.1(a), 13.1(a), 13.1(b) | repaired | each added item is earlier than its user and is used in the route |
| b/N05 (n = 0 in the route of (20)) | end of the route of (20): "This is the case n ≥ 1, where θ is defined. For n = 0, ℂ^0 is a point of measure 1, G is that point, and k = 1 with y_1 that point and c = 1 serves for every ε and s." | repaired | k·s^0 = 1 ≥ c = 1; one polydisc; distance 0 < ε·s |

No repair changed a hypothesis or a conclusion, and the elaborated types of the 36 declarations are those of round 1.

## C01 — The manifest says that no identifier of the development is reused beyond `pts` and `Cone`; the README says, correctly, that the fields of `Cone` are reused too

The `version_note` of AAC26 in `packages/EntireCurvesAndGeneralTypePartIII/sources.toml` ends "Apart from the notation pts and the structure name Cone, no identifier or line of it is reused." The README's Sources convention (line 28) is the accurate one: it adds the fields of `Cone` "for the equations and the smoothness condition". In `Suggested.lean` the fields `eqn` and `smooth` of `Cone` (lines 68 and 71) and `monic` of `BranchedCoverData` (line 181) carry the development's names (AAC26 Cone.lean lines 21 and 24; EqnRoot.lean line 21), and the body of `IsClassP` is, as the mathematics forces, that of the development's class (AAC26 line 26 to line 27). A reader of the manifest who checks reuse against the licence is told less than the README tells. Make the manifest sentence say what line 28 says, with `monic` added in both.

## N01 — The needs line of 12.3(e) omits the definition its route uses

The route of (e) (line 86) starts from "every supersolution at level δ is smooth", which is the definition EntireCurvesAndGeneralTypePartII §8.2(a); the needs line (line 88) lists §§8.2(b) and 8.3. Add §8.2(a), as the needs line of (58) does.

## Verified sound

Counts: 36 declarations read (5 theorems, 2 structures, 29 definitions); 42 targets read; 47 locators verified (41 into AAC26, each for the file and step or definition it names, with the proof files of steps 14 and 26 opened and the other proof-file names not reopened in this pass; 6 into DemaillyCADG); 61 Checks recomputed; 33 needs lines and 5 Dependencies paragraphs read; 34 supplier citations checked (table below); 59 library names opened at the pins. The pull request changes only the package folder and two reports; `additions.json` is `{"additions": []}` and the README has no gap, no "must provide" line, no pull-request number, no machine path. `Suggested.lean` has no `lemma`, `set_option`, `#eval`, `example`, `True` placeholder or sorry'd data. No Lean was run in this pass (it is read-only); each declaration was compared with its elaborated type as recorded for this head.

Dependency check (output): `depcheck: 45 roadmaps, 151 edges, 0 problem(s)` — no UPWARD, CYCLE or moved line.

Citations in the form the tools read: every list of another roadmap's sections on a needs line, in a Dependencies paragraph and in prose opens with the roadmap's full name and `§` or `§§`; the supplier contracts stand under `### From TauCetiRoadmap.<Name>` headings with a sign on each id. No shorthand for another roadmap remains.

### Headline theorems

From the Summary: (4) the two forms of plurisubharmonicity agree; (58) the viscosity bound of the envelope; (21) the bump property; (29) polynomials with growth bounds. All four are stated (`isPshViscosity_iff_isPshDisc`, `Cone.envelope_viscosity_bound`, `hasBumpProperty_of_detGeViscosity`, `BranchedCoverData.exists_linearIndependent_growth`), with (19) (`exists_peak_function`) as the step on which (21) rests. None goes through a stand-in; the module docstring says every headline is statable. Nothing is padding: the 31 definitions are the carriers and predicates the five statements mention, and no declaration follows from a definition or a library lemma in one step.

### Declarations of `Suggested.lean`

No `variable` binder carries a hypothesis: the only section variables are `{N n : ℕ}` (the two `Cone` namespaces) and `{n : ℕ}` (the two `BranchedCoverData` namespaces), and every theorem carries its hypotheses in its own signature.

| declaration | where | context | compared with | result |
|---|---|---|---|---|
| `Cone` (structure) | carriers | none | AAC26 Cone.lean lines 18–26; PartII's restatement | same fields: `n + 1 + c = N`, homogeneity, independent gradients, local ideal condition |
| `Cone.pts`, `Cone.IsTangent`, `Cone.IsFrame` | carriers | `{N n}` | Cone.lean lines 55–60 | same; a frame is n + 1 independent tangent vectors at y ∈ pts |
| `fsLength`, `gramDet`, `hermForm` | carriers | none | Cone.lean lines 28–32 | (abs(y)²abs(V)² − abs(⟪y,V⟫)²)/abs(y)⁴; `Matrix.gram ℂ B` has entries ⟪B_a, B_b⟫ = Σ conj(B_a)·B_b, the development's matrix |
| `lev` | carriers | `E` complex normed | `TauCeti.re_leviForm_apply` | Re leviForm f y v v = (D²f(v,v) + D²f(iv,iv))/4 for every f, the development's expression (AAC26 line 19 to line 20), junk values included |
| `Cone.IsCurvatureField` | carriers | none | Cone.lean lines 62–67 | `K (c • y) = (‖c‖²)⁻¹ • K y` is the development's `K y = ‖c‖² • K (c • y)` for c ≠ 0 |
| `IsScaleInvariant`, `omega`, `potential`, `frameOf` | carriers | none | Cone.lean lines 34, 38–39, 100–101 | same formulas; `frameOf` is (χ(t), ∂_1χ(t), …, ∂_nχ(t)) by `Fin.cons` |
| `Cone.IsSupersolutionAt`, `Cone.IsSupersolution` | carriers | `{N n}` | Cone.lean lines 103–106; PartII §8.2(a) | Σω < n and e^(−φ(y))·abs(y)^(2(n+1)) < Gram(y, V) |
| `Cone.phiMin` | carriers | `{N n}` | PartII §8.2(b) | infimum in `EReal`, ⊤ when there is no supersolution; the development's is in ℝ (declared in 12.3(e)) |
| `BranchedCoverData`, `evalAt`, `.pts`, `.IsBranch`, `.quotNormSq` | carriers | `{n}` | EqnRoot.lean lines 16–48 | same; Σ_i abs(X_i(p))²/abs(Δ)^(2e) equals the development's Σ_i abs(X_i(p)/Δ^e)² |
| `polydisc` | Layer 12 | none | Conventions | preimage under `WithLp.ofLp` of the ball of `Fin n → ℂ`, the sup-norm ball |
| `IsClassP` | Layer 12 | `E` topological | 12.1(a); AAC26 line 26 | same |
| `DetGeAt` | Layer 12 | none | 12.1(b); AAC26 line 48 | rows `M j`; n = 0: one matrix, det 1, empty sum 0 ≥ 0 |
| `DetGeViscosity` | Layer 12 | none | 12.1(c); AAC26 line 51 | test functions globally smooth, local maximum of w − ψ |
| `Cone.envelopeWeight` | Layer 12 | none | (58) | `(phiMin …).toReal`: on χ(U) the infimum is real by conclusion (i) |
| `Cone.envelope_viscosity_bound` | Layer 12 | all binders explicit | (58); Brody.lean lines 38–43 | hypotheses equal the development's (`DifferentiableOn` on an open set for its `AnalyticOnNhd`); conclusions (ii), (iii) follow from its two by shrinking r; (i) from the bound −D and PartII (43)(i) |
| `IsPshDisc`, `IsPshViscosity` | Layer 13 | `E` complex normed | 13.1(a), (b); AAC26 lines 29–33 | same |
| `isPshViscosity_iff_isPshDisc` | Layer 13 | explicit | (4); AAC26 line 88 | same statement |
| `exists_peak_function` | Layer 15 | explicit | (19); AAC26 lines 158–161 | same: C after (n, l, Λ) and before R and v; Euclidean norm in the Levi bounds, sup norm in the decay |
| `dbarNormSq` | Layer 15 | none | Conventions | Σ_j abs(∂̄g(e_j))², `TauCeti.conjWirtingerDeriv` = (Dg·v + i·Dg(iv))/2 |
| `HasBumpProperty` | Layer 15 | none | 15.4(a); AAC26 lines 168–173 | same; C = 0 allows k = 0 |
| `hasBumpProperty_of_detGeViscosity` | Layer 15 | explicit | (21); AAC26 line 175 | same statement |
| `BranchedCoverData.HasLocalDetBounds` | Layer 16 | `{n}` | 16.1(b)(ii); EqnRoot.lean line 41 | the development's condition with `polydisc ξ r ⊆ U` added; equivalent since U is open |
| `BranchedCoverData.exists_linearIndependent_growth` | Layer 16 | `{n}`, rest explicit | (29); EqnRoot.lean lines 86–92 | same statement: τ and E after C and before m; exponent `b * m` on abs(X/Δ^e)², `⌈m·(a + τ)⌉₊ + E` on 1 + abs(ξ)² |

The measure in (19), 15.4(a) and (21): at the pin `EuclideanSpace ℂ (Fin n)` is a real inner product space through `PiLp` over the real inner product space ℂ, so `measureSpaceOfInnerProductSpace` applies and gives a real orthonormal basis parallelepiped measure 1; the product measure on `Fin n → ℂ` gives the same unit cube measure 1, and both are Haar: the README's claim that they agree holds, and λ(B(y, s)) = (πs²)^n.

### The adversarial pass (values computed on each side)

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 12.1(a) | restriction; composition with continuous g; compact K in open Ω; K empty | upper bound from semicontinuity, lower bound from a finite cover | holds | none |
| 12.1(b) | n = 0; c ≤ 0; n = 1 | n = 0: if c > 1 the sum 0 ≥ 0; c ≤ 0: no M; n = 1: abs(m)²·Lev ≥ 1 for abs(m)² > 1/c iff Lev ≥ c | holds | none |
| 12.1(c) and its Checks | w = abs(z); C² w with ψ = Taylor₂ + ε·abs(z − y)² | Lev = 1/(4·abs(z)) ≥ c iff abs(z) ≤ 1/(4c); nothing touches from above at 0; ψ = 0 from below has Lev 0 < c | holds | none |
| 12.1(c), reading through FiniteDifferenceStabilityAndMethodOfLines §8.1 | F_c ∈ {0, 1}; X ≤ X′ | subsolution means F ≤ 0 at maxima of u − φ; larger X keeps the sums ≥ n, so F_c(X′) ≤ F_c(X): nonincreasing, the convention of §8.1 | holds | none |
| 12.2(d)(i) | W = diag(2, 1/4), c = 1; W = I; W = 0, n = 1; c = 0 | κ = 0.8: μ² = (0.4, 3.2), det 1.28 > 1, trace 0.8 + 0.8 = 1.6 < 2; W = 0: trace 0 < 1 with abs(m) large; c = 0: no M | holds | none |
| 12.2(d)(ii) | rows against columns | Σ_j ⟪M_j, HM_j⟫ = tr(N*HN), N = Mᵀ, abs(det N) = abs(det M) | holds | none |
| (e) | pts empty; C = ℂ², K = 0, δ = 0 | every scale-invariant φ is a supersolution, infimum −∞; every constant is one (0 < 2 + e^γ), infimum −∞; both upper semicontinuous | holds | none |
| (54) | C = ℂ², f = abs(y₁)²/abs(y)²; n = 0, G = y₁y₂ | critical values 0 and 1, so c ∉ {0, −1}; n = 0: c ∉ {−a₁, −a₂}; Df(ay)(aV) = Df(y)(V) | holds | none |
| (55) | φ = 2, ψ = 1, δ = 3; the three ranges of λ | χ = 1 − w·log(1 + e^(−1/w)) ∈ (1 − w·log 2, 1); λ ≤ ε: Lev χ ≤ Lev φ + 2εB·FS ≤ Lev φ + ε₁·FS; λ ≥ 1 − ε: ψ − φ ≤ η/4, χ ≥ ψ − ε₂/2 − (ε₂/4)·log 2; middle: λ(1 − λ) ≥ 3ε/4, Σω ≤ BF₀ − εm₀/(2w) < 0 | holds | none |
| (56) | y = e₁ in ℂ²; ψ = γ > 0, δ = 3 | d = abs(z₂)²/abs(z)²; ring: ψ′ ≥ ψ + σr₁ − 4ε ≥ ψ + 4ε > χ₀ + 2ε; at y: φ ≤ ψ′ + ε = ψ − 3ε | holds | none |
| (58) | n = 1, χ(t) = (1, t), g = 1; U empty; pts empty | Gram(F_χ) = (1 + abs(t)²) − abs(t)² = 1; Gram(y, V) = abs(det M)²·Gram(F_χ(s)) > Gram/c > e^D·abs(y)^(2(n+1)); U empty when pts is empty (frames need χ(t) ∈ pts) | holds | none |
| 13.1(d) | log abs(z₁); max(log abs(z₁), −k) | not of class P; truncation in both forms; §0.1 uses holomorphic discs from a neighbourhood of the closed disc and the line criterion | holds | none |
| 13.1(e) | w = abs(z₁)² − ½·abs(z₂)² | Laplacian 4 − 2 = 2; Lev(e₂) = −½; circle mean w(y) − ½ | holds | none |
| (4) | n = 0; v = 0; ψ_K with y = 0, v = e₁, p = 0 | n = 0: both sides true; Lev(ψ_K; e₁) = −ε, Laplacian 4(K − ε); value at y is w(y) − Re p(0), boundary value ≤ ε in the limit | holds | none |
| (6) | E = ℝ: abs(x), −abs(x); abs(x)² on ℝ^d; dim 0 | 0 ≤ 1/2; ψ = −Kx² touches −abs(x) with Δψ = −2K; 0 ≤ d/(d + 2); dim 0: both sides w(c) | holds | none |
| 13.4(c), (5) | w = abs(z)²; first moment a ≠ 0 at y = −a; n = 0 | w_s = abs(y)² + s²m₂; w_s − w = −2s·abs(a)² + s²m₂ < 0 for s < 2·abs(a)²/m₂; n = 0: ρ = 1 | holds | none |
| (7) | w = c^(1/n)·abs(z)²; c ≤ 0; n = 0 | Levi matrix c^(1/n)·I, det c; ΔQ = 4n; ball-mean expansion t²·ΔU(0)/(4n + 4) | holds | none |
| (8) | H = diag(t, 1/t), c = 1; n = 1 | λ₁ = 1/t ≥ 1/(t + 1/t); exponent 0 would need 1/t ≥ 1 | holds | none |
| (9) | w = abs(z)²; w = abs(z) at 0 | Λ = 1 serves every y; w_s(0) − w(0) = s·m₁ > Λs² for s < m₁/Λ; ∫ρ∫G·tr Lev ≤ ‖ρ‖_∞·π^n·Λ₀ and (121π)^n·‖ρ‖_∞·Λ₀ | holds | none |
| (10) | k = κ(abs(z)²/16 − 1); k_κ = max(log(abs(z)²/16), −κ); n = 0 | ≤ π·e^κ; 16π + 32π(κ/2 − log 4) = 16π(1 + κ − 2·log 4); 4^n·(9π)^n·κ ≤ α gives κ = α/(36π)^n | holds | none |
| (11) | φ = 0, n = 1; φ = a·abs(z)², α = e^((a−c)·abs(z)²) | δα = −c·conj(z)·α; left aπ/(2c − a), right c²π/(2c − a)², a(2c − a) + (a − c)² = c²; wrong sign gives (2a − c)² = 0 at c = 2a | holds | none |
| (12), (13) | weak identities against the development; u = conj(z₂) | ∫βθ = −∫Σα_j∂_jθ; ∂̄₂u = 1 | hold | none |
| 14.4(a), (14) | g = conj(z), φ = abs(z)²; the three weights | F = 1 admissible, 1/2 not; T*f = −e^(−ψ)(Σδ_jf_j + Σ∂_jψ·f_j), (a + b)² ≤ 2a² + 2b²; h = 0 gives π ≤ 2π | holds | none |
| (15), (16) | Ω = ℂ, φ = abs(z)², g = conj(z), w = 0; right side infinite | minimum π = ∫F·e^(−φ): constant 1 sharp; h = 0 | holds | none |
| (17) | v = abs(z)²; v = (Re z)² | P = abs(y)², ∂̄P(u) = y·conj(u); P = y·Re y, Λ = 1/2, abs(∂̄P(u)) = abs(y)·abs(u)/2 | holds | none |
| (19) | v = l·abs(z)², n = 1; ‖y‖_∞ < 1 and ≥ 1; rate β > l | c² = l/(π(1 − e^(−l))); Lev Ψ₀ ≤ Λ + n/abs(z)² ≤ Λ + 16n/9 ≤ Λ + 2n on B_e(y, 1/4); e^(−(l/2)·abs(y)²)·abs(y)^(2n) ≤ C·e^(−(l/8)‖y‖_∞²); β > l forces h_∞ = 0 | holds | none |
| (20) | G closed unit disc; G a point; n = 0; real cubes against polydiscs | k·s² ≈ π/36; k·s² → 0; a point of a real cube of side 3s is within 1.5·√2·s ≈ 2.13s of its centre in ‖·‖_∞, and 3s + 2.13s < 6s; θ·λ(B_e(x, 6√n·s)) < (εs/2)^(2n) < (πε²s²)^n | holds | none |
| 15.4(a) | w = 0, n = 1, C = 1; C = 0; one integral infinite | ∫abs(∂̄g)² = ¼∫abs(∇g)² ≥ (j²/4)·τm·∫abs(g)², so C < 4/j² ≈ 0.69; C = 0: k = 0; an infinite left side fails the strict inequality | holds | none |
| (21) | w = abs(z) + abs(z)²; w = abs(z)², σ = 1/2 | Lev(w_s; 0; 1) = 1 + (1/(4s))·∫ρ/abs(ζ); rescaled Levi form σ² against 1/σ² = 4; k(a) ≥ −(1 + 64n)Λσ² ≥ −κ; count c₀·m^n/(σR)^(2n) ≥ (C + 1)·τ·m^n; support τm(Rs/2)² ≤ 1/4 | holds | none |
| (22) | ψ = Re(a·z); ψ constant; r ≤ 0 | ∂ψ(h) = a·h/2, zero remainder; remainder ≤ nK/(2τm), ratio grows by ≤ e^(nK); empty ball: the hypothesis fails for C > 0 | holds | none |
| 16.1 | P = t, Δ = 1; P = t² − ξ, Δ = 4ξ; m·w; w + a·ℓ | ρ_a = (2 + abs(ξ)²)^(−a²); 4ξ = −4P + 2t·∂_tP; c becomes m^n·c; adding a positive semidefinite matrix keeps det ≥ c | holds | none |
| (25) | Lev(ℓ) at ξ = (1, 0), v = e₁, e₂ | 1/4 = abs(v)²/(1 + abs(ξ)²)², and 1/2; fibres of area ≤ π give C = c₁/ρ_min | holds | none |
| (26) | P = t(t − ξ), Δ = ξ², h = t/ξ; trivial cover | (2t − ξ)² = 4P + ξ²; h is 0 and 1 on the two sheets; e = 0 needs s₁ = 1/ξ; Δ·h = ξ·t; Δ^d = ±N(b)·D₀ | holds | none |
| (27) | trivial cover, w = abs(ξ)²; C′ = 0 | every ξ^j is L²; C′ = 0 only when C = 0, where k = 0 serves | holds | none |
| (28) | trivial cover, h = ξ^q, w = j·ℓ, a = 0 | L² iff j > q + 1; on B(ξ₀, s), s ≤ 1: 1 + abs(ξ)² ≤ (2n + 2)(1 + abs(ξ₀)²); E′ = a² + 2na″² + E·deg Δ | holds | none |
| (29) | trivial cover, w = a·ℓ; a = b = 0; C = 0 | det Lev(aℓ) = a^n·(1 + abs(ξ)²)^(−(n+1)); binom(D + n, n) ≥ (ma)^n/n!; bounded plurisubharmonic on ℂ^n is constant, det 0; E = E′₂₈ + e₂₆·deg Δ does not depend on m | holds | none |
| Conventions | v = (1, i); g = conj(z); ∫e^(−abs(z)²); ∫_𝔻 G | 2 and 1; ∂̄g(v) = conj(v); π; 4∫₀¹ r·log(1/r) dr = 1 | hold | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1(c) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | main | yes | F ≤ 0 at local maxima relative to K, F nonincreasing in the Hessian |
| 12.2(d) | EntireCurvesAndGeneralTypePartII §8.2(e) | open head | yes | comparison; the same three cases in its route |
| 12.3 (e) | EntireCurvesAndGeneralTypePartII §§8.2(b) and 8.3 | open head | yes | invariance of the infimum; (43)(i) for n ≥ 1; N01 |
| (54) | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(iii), 4.3(b)(iv), 4.3(b)(v), 4.3(b)(vi) and 4.5 | no text at this head | not verifiable | (i), (iii), (iv) agree with PartII's contract for the base |
| 12.5 (55) | EntireCurvesAndGeneralTypePartII §§8.2(a) and 8.3 | open head | yes | (43)(iii) both parts; (43)(iv) for a compact S ⊆ pts and a scale-invariant φ that is a supersolution on S |
| (55) | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(ii), 4.3(b)(iii) and 4.5(d)(ii) | no text at this head | not verifiable | all four agree with PartII's contract for the base |
| 12.5 (56) | EntireCurvesAndGeneralTypePartII §§8.2(b) and 8.3 | open head | yes | |
| (56) | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(iii) and 4.5(d)(ii) | no text at this head | not verifiable | agree with PartII's contract |
| 12.6 (58) | EntireCurvesAndGeneralTypePartII §§8.2(a) and 8.2(b) | open head | yes | |
| (58) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(vi), 4.5(d)(iii) and 4.6(f) | no text at this head | not verifiable | 4.5(d)(iii) agrees with PartII's contract; 4.6(f) is step 57 of the development (BirationalData.lean line 69) |
| 13.1(b) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | main | yes | |
| 13.1(d) | SingularHermitianMetricsAndL2Methods §0.1 | main | yes | discs from a neighbourhood of the closed disc; line criterion in a chart |
| 13.1(d) | PDE §3.2a | main | yes | sphere means over every closed ball in Ω |
| 13.1(e) | EntireCurvesAndGeneralType §3.1(b) | no text at this head | not verifiable | (i) agrees with PartII's contract |
| (4) | EntireCurvesAndGeneralType §3.1(b) | no text at this head | not verifiable | as above |
| 13.3 (6) | PDE §3.2a | main | yes | upper semicontinuous with values in [−∞, ∞); a real function bounded below is covered |
| (9) | EntireCurvesAndGeneralType §3.1(b) | no text at this head | not verifiable | as above |
| 14.1 (10) | SingularHermitianMetricsAndL2Methods §1.2 | main | yes | the uniform statement, n ≥ 1, with A = 1 |
| (15) | EntireCurvesAndGeneralType §3.3(d) | no text at this head | not verifiable | the development's notion: smooth exhaustion with nonnegative Levi form (AAC26 line 35 to line 36) |
| 14.5 (15) | SingularHermitianMetricsAndL2Methods §§0.1, 3.1 and 3.8 | main | yes | §3.8 asks φ plurisubharmonic of class C², L²_loc datum, finite right side, and no lower bound on the Levi form; its norm is the supremum that 14.4(a) reads |
| (16) | EntireCurvesAndGeneralType §3.3(d) | no text at this head | not verifiable | |
| 14.5 (16) | SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1 and 3.8 | main | yes | §0.3(a): smooth, plurisubharmonic on U_ε, decreasing to u |
| (19) | EntireCurvesAndGeneralType §3.3(d) | no text at this head | not verifiable | |
| 15.2 (19) | SingularHermitianMetricsAndL2Methods §§3.7 and 3.8 | main | yes | §3.7(a) with A ≥ 0 and A·abs(z − a)² − φ plurisubharmonic, constant n!/(π^n·r^(2n))·e^(Ar²) |
| (19), second Check | EntireCurvesAndGeneralType §3.2(c) | no text at this head | not verifiable | (iii) agrees with PartII's contract |
| (25) | EntireCurvesAndGeneralType §§3.2(c), 4.2(a), 6.1, 6.2(a) and 6.2(b) | no text at this head | not verifiable | 4.2(a) agrees with PartII's contract; 6.2(b) is the development's statement at EqnRoot.lean lines 58–60 |
| (26) | EntireCurvesAndGeneralType §§6.1 and 6.2(a) | no text at this head | not verifiable | the development's EqnRoot.lean lines 52–56 give the bound on the roots |
| (27) | EntireCurvesAndGeneralType §6.2(a) | no text at this head | not verifiable | Z.pts nonempty and a branch through each point: EqnRoot.lean lines 53–54 |
| (28) | EntireCurvesAndGeneralType §§3.2(c), 6.1 and 6.2(a) | no text at this head | not verifiable | ρ_a ≤ 1 and abs(Δ(ξ₀)) ≤ 2·abs(Δ(ξ)) for all large a: EqnRoot.lean lines 54–55 |
| Remark of 14.2; boundary | SingularHermitianMetricsAndL2Methods §3.2 | main | yes, in the limit λ → 0 | as the text now says |
| boundary | SingularHermitianMetricsAndL2Methods §§0.3a, 3.8a and 9.1 | main | n/a | comparison only; the three headings exist |
| boundary | ComplexHessianEquations; HamiltonJacobiAndConservationLaws; PDE | main | yes | each excludes viscosity solutions (of second-order equations, for the second) in its scope |
| boundary | PseudoholomorphicCurveAnalysis §3.2; ComplexKahlerGeometry §3.5 | main | yes | one-variable regularity of ∂̄; Riemann and Hartogs extension |
| Downstream | EntireCurvesAndGeneralTypePartIV | board package, target stage | n/a | named as planned, never as a supplier |

Ownership by object: searched the roadmaps on main and the open heads for viscosity plurisubharmonicity, circled mollifiers, the bump property and the Lean names of this file (no match outside this family), and the pinned Tau Ceti for plurisubharmonic and pseudoconvex declarations (`TauCeti.IsStrictlyPlurisubharmonicAt` and `TauCeti.IsStronglyPseudoconvexAt` are pointwise conditions on C² functions, not the notions here). No declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I can read: the carriers shared with EntireCurvesAndGeneralTypePartII stand in this roadmap's own namespace.

Sources: step k is the field at line 12 + k of AAC26 BirationalData.lean; the fields for steps 4, 19, 21, 29 and 58 (lines 16, 31, 33, 41, 70) have the types whose statements the five Lean theorems reproduce. Read in full: Space.lean (steps 4–17, 19–22 and the nine definitions), EqnRoot.lean (steps 25–29 and the definitions of Layer 16), Brody.lean (steps 54–56, 58), Cone.lean (cones, frames, curvature fields, supersolutions, the infimum). Every departure of the README from the development is declared at its statement: the infimum in [−∞, +∞] (12.3(e)), clause (i) and B(t, r) ⊆ U in (58), general balls and sphere means in (6), the constant 1 for the development's 2 in (15) and (16), the explicit P in (17), B(ξ, r) ⊆ U in 16.1(b). DemaillyCADG: Chapter VII, Theorem 1.2 (printed p. 330) and (2.1) (p. 332); Chapter VIII, Theorem 1.2 (p. 364, introduced there as the abstract existence theorem), (4.2) (p. 370), Theorem 4.5 (p. 371) and the opening of §6 (p. 376, which names the three-weights technique and says it is not applied): all six hold, and the two passages of the route of (14) that follow Demailly's argument share no sentence with it.

## Not verifiable

- EntireCurvesAndGeneralType, cited on 14 needs lines: it is not on main, not an open roadmap pull request, not in the merge order, and at this head the board holds its target and a design review asking for changes, but no design text. The rows marked "no text at this head" could be compared only with what EntireCurvesAndGeneralTypePartII's supplier contract says of the base (§§3.1(b), 3.2(c)(iii), 4.1, 4.2(a), 4.3(b)(i)–(iv), 4.4, 4.5(d)(i)–(iv)) and with the statements of the source development that the base is to state (pseudoconvexity, the branch statements, step 57). §§3.2(c)(ii), 3.3(d), 4.3(b)(v), 4.3(b)(vi), 4.6(f), 6.1 and 6.2 have no text in any roadmap I can cite; their ids may still move.
- EntireCurvesAndGeneralTypePartII was read at the head of its open pull request, not on main.
- The proofs inside AAC26 were not re-derived; routes marked T2 were checked as outlines against the statements.
- Elaboration was not rerun: the pass is read-only. The recorded elaborated types were read.

## Source issues

- none

## For the human reviewers

- **Scope.** Covered by the maintainers' decision 1: all five Lean statements and the central notions are AAC26's (unrefereed Lean development, GitHub commit 91ea0fd); DemaillyCADG (author's version, 2012) is background for (11) and (14) only.
- **Supplier status.** EntireCurvesAndGeneralType, cited on 14 needs lines, is absent from main, the open pull requests and the merge order; the board has only its target and a design review asking for changes. This package cannot be ported before it.
- **Licence.** The five theorems and `IsClassP`, `DetGeAt`, `HasBumpProperty`, `Cone`, `BranchedCoverData` reproduce AAC26's statements term by term (Space.lean, EqnRoot.lean, Brody.lean, Cone.lean; Apache-2.0 per the README), with the fields `eqn`, `smooth`, `monic` under its names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fce2b696dd542a7c863e453fcf4658fdd3b9061a", "job": "RT-EntireCurvesAndGeneralTypePartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
