# Review of MinimalConesAndBernsteinProblem (pull request #7207 at a3036f9)
**Verdict:** accepted

**Summary.** Accepted: there is no finding. The previous finding is repaired: Federer's theorem is now stated in `Suggested.lean`, with a regularity predicate that has a real body, and the five earlier corrections and two format notes are all applied. Every sampled target, Check and headline whose value I computed came out right. There are two small corrections, neither blocking: the existence route of 3.4 uses a Hölder bound for the gradient up to the boundary that its cited supplier section gives in the interior only, and `metadata.toml` lacks the `core` key. One point is left for the human reviewers: Giusti's book, the most-cited source, could not be read.

## C01 — The existence route of 3.4 needs a Hölder bound for `∇u` up to the sphere, and PDE §5.4 gives the interior one only

The route of 3.4 (line 560) lists "a global Hölder bound for `∇u`, the equation being uniformly elliptic on bounded gradients", and the `*Needs:*` line gives PDE §5.4 for it. The Leray–Schauder step that follows works in `C^{1,β}` of the closed ball, so the bound must hold up to the sphere. PDE §5.4 states local boundedness, Hölder continuity and the Harnack inequality for weak solutions in the interior (on balls `B(x₀, R) ⊆ Ω`); neither it nor any other section of PDE states a boundary version. An implementer who reads the `*Needs:*` line would take the step for supplied when its boundary half is new work of the size of §5.4 itself.

The theorem is not affected: it rests on Gilbarg–Trudinger. A sentence would repair the route: say that the boundary estimate is proved here (for the tangential derivatives of `u − φ` after flattening the sphere, which solve a divergence-form equation with zero boundary values, and then for the normal derivative from the equation), with the Gilbarg–Trudinger locator for it.

## C02 — `metadata.toml` lacks `core = true`

The roadmap is differential geometry and geometric analysis, which the repository README's section on filing a roadmap counts as core, and on main the neighbouring `math.DG` roadmaps GeometricCurrents and Varifolds carry the key. Without it the workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## Verified sound

Repair of the previous review, at this head:

- R01 (Federer's theorem absent from the Lean file): repaired. `IsRegularBoundaryPoint` (a real body) and `IsLocalPerimeterMinimizer.hausdorffMeasure_sing_eq_zero` are declared, with `finite_sing_inter_of_finrank_eq_eight` for `n = 8`; 2.2 and 2.4 name them ("`Hˢ(sing ∂F) = 0` for every real `s > n − 8`, with Mathlib's `μH[s]`").
- C01 (coordinate form of Bernstein closed by the general form): repaired; the declaration is gone from the Lean file.
- C02 (`of_tendsto` fixed `Ω`): repaired; it takes `Ω' : ℕ → Opens E` with the eventual-containment hypothesis.
- C03 (2.5 without a locator): repaired, "(Simons 1968; Savin survey, §1)"; checked at SavinSurvey2010 line 108–109.
- C04 (Cozzi–Figalli 6.6 cited for the identity): repaired; the identity is cited to Varifolds §6.1 and Maggi, and Theorem 6.6 to the monotonicity alone.
- C05 (PDE §9.2 adapter): repaired; the route applies BanachAlgebras §8.2 to a map built in 3.4, and PDE §9.2 is no longer cited.
- N01 (names): repaired; every backticked name of the roadmap's own is declared and every declaration is named in the README. N02 (Mooney uncited): repaired; cited in 3.1 and 5.3.

| statement | instances tried | values computed (README side / check side) | result | change |
|---|---|---|---|---|
| 1.1 definition, Checks | `(1,2)` and `(1,3)` in `(0,3)`; quadrant; disc chord | `P=2 > P(∅)=0`; `(1,3)`: competitor keeps one boundary point, `1 ≤ 1`; `2t > √2 t`; `2 sin(θ/2) < θ` | true | none |
| 1.2 volume bound, `le_volume_inter_ball` | ODE; `n=1` excluded by `2 ≤ finrank` | `(m^{1/n})' ≥ ω_n^{1/n}/2` gives `ω_n rⁿ ≤ 2ⁿ m(r)`; Lean inequality is the same | true | none |
| 1.3 `of_tendsto` | `Ω'_k = (Ω − x)/r_k`; `(k,∞) → ∅`; `{x₁<1/k}` | blow-up domains exhaust `E`; limit `∅` is a minimizer; limit `{x₁<0}` | true; Lean matches prose | none |
| 1.4 Simons density | link `S³(1/√2)²`, `n=8` | `(π²/√2)² = π⁴/2`; `7ω₇ = 16π³/15`; `Θ = 15π/32 ≈ 1.473 ≤ 8ω₈/(2ω₇) = 35π/32` | true | none |
| 1.5 tangent cones, rigidity | two vertices `x, y` | `D_x^t ∘ D_y^{1/t}(z) = z + (1−t)(x−y)`; `{x₁<5}/R → {x₁<0}` | true | none |
| 2.2 `IsRegularBoundaryPoint` | `n=0`, `n=1`, point off `∂F`, quadrant corner | `n=0`: `∂F=∅`; `n=1`: one-point graph over `νᗮ={0}`; clause `x ∈ ∂F` excludes empty graphs; corner not `C¹` | determines the object | none |
| 2.3 flatness, `n ≤ 7` | `n=2` sector; `n=8` | corner cut `2t → √2 t`; fails at `n=8` by the Simons region | true | none |
| 2.4 Federer, Lean form | `n ≤ 7` with `s ≤ 0`; `n=8`; `S × ℝᵏ` | `μH[0]` counting and `μH[s]=∞` on nonempty sets for `s<0`, so `sing=∅`; `n=8`: locally finite set, `Hˢ=0` for `s>0`; `dim = k = n−8` | true | none |
| 2.5 entire minimizers | `n=0,1,8` | `n=0`: `∂F=∅`, vacuous; `n=1`: half-lines; `n=8`: Simons region, not a half-space | true | none |
| 3.1 subgraphs | affine `u`; `u=‖x‖²` on `ℝ²` | half-space, normal `(−a,1)/√(1+‖a‖²)`; `(1+4‖x‖²)·4 − 8‖x‖² = 4+8‖x‖²` | true | none |
| 3.2 gradient estimate | affine; scaling `u_λ`; `m=0` in Lean | `‖a‖ ≤ C₁e^{C₂‖a‖}`; both sides invariant; `m=0`: gradient `0` | true | none |
| 3.3 linear growth | `R → ∞` at fixed `x₀`; `C<0` | `(C(1+‖x₀‖+R) − u x₀)/R → C`, so `‖∇u x₀‖ ≤ C₁e^{C₂C}`; `C<0` unsatisfiable | true | none |
| 3.4 Dirichlet problem | map `T`; `τ=0`; `u₁ = 1−‖x‖²` | `u = τTu ⇔ a_ij(∇u)∂_ij u = 0, u=τφ`; `τ=0` gives `0`; `Qu₁ < 0`, `u₁ > 0` inside | true; route thin at the boundary | C01 |
| 4.1 monotone sets | half-space; Simons region; `v : G → EReal` | `F+te = {⟪x,ν⟫ < t⟪e,ν⟫}`, so `F⁺=∅`, `F⁻=E` for `⟪ν,e⟫<0`; normal `∝ (−x,y)`; `F'_+={v=⊤}` | true | none |
| 4.2 monotone cones | `n=8`, `Γ'`; `n=9` cylinder | `∫η' r⁶ dr = −6∫η r⁵ dr ≠ 0`, so `∫_{Γ'∩S} ℓ = 0`, against the sign; `sing` a line for `S×ℝ` | true | none |
| 4.3 `ae_eq_halfSpace_of_monotone` | `n=9`; `n=8` unmonotone | `S×ℝ` and the subgraph of 5.3 monotone, not half-spaces; Simons region | true | none |
| 4.4 Bernstein | `m=0,1`; `x₁x₂`; `m ≥ 8` | constant; `u''=0`; expression `−2x₁x₂ ≠ 0`; false by 5.4 | true | none |
| 5.1 reduced operator | `Φ = a²−b²` | `(ab)⁻³(∂_a(2a⁴b³) − ∂_b(2a³b⁴)) = 8 − 8 = 0` | true | none |
| 5.2 subsolution | `ψ₋ = −2tan 2θ`; `θ = π/2` | `−36sec² + 81 + 36tan² = 45 > 0`; `36ψ'(π/2) = −189`, `−22 < −21/4 < −4` | true (source misprint) | none |
| 5.3 existence, Lean form | `y`-axis; trapping; index maps | `F̄ = H(‖y‖²+(1+A)‖y‖³) ≥ ‖y‖³ = F₀`; `F₀ ≤ s‖z‖/(…) ≤ H(s)`; `castAdd` = `x`, `natAdd` = `y`, positive on `‖x‖<‖y‖` | true | none |
| 5.4 not affine, `m ≥ 8` | projection to 8 coordinates | same value of `(1+‖∇u‖²)Δu − D²u(∇u,∇u)`; vanishes on a spanning cone, nonzero | true | none |
| Lean binders | `#check` of all 20 | every instance binder present; `subgraph` mentions `G` only and needs none | true | none |

- Downstream use: Bernstein's theorem (4.4), 6 clauses: `G` → Mathlib; `finrank ≤ 7` → Mathlib; `C²` → `ContDiff`; equation → `MinimalSurfaceEquationAt`; subgraph minimizing in `WithLp 2 (G × ℝ)` → 3.1, 1.1, `TauCeti.perimeter`; affine → 4.3, 4.1.
- Downstream use: monotone entire minimizers (4.3, used by FlatLevelSetsInPhaseTransitions §4.5), 6 clauses: `E`, `finrank ≤ 8` → Mathlib; minimizer → 1.1; nontrivial → `measureBoundary`; monotone → 4.1 `IsMonotoneIn`; half-space → `IsHalfSpace`; route 1.3–1.5, 2.1–2.4, 4.2.
- Downstream use: entire minimizers for `n ≤ 7` (2.5, used by FlatLevelSetsInPhaseTransitions §4.4 and AllenCahnPhaseTransitions), 5 clauses: as above without monotonicity; route 1.5, 2.3 (GeometricCurrents G6.5).
- Source locators checked against the text: 19. Cozzi–Figalli Prop. 2.4, Lemma 6.1, Cor. 6.2, Thm 6.3, Thm 6.6, Prop. 6.7, Thm 6.8, Cor. 6.9; Savin survey §1, Thms 4.1, 4.2, 5.1; Savin 2009, proof of Thm 2.4 (author's copy); del Pino–Kowalczyk–Wei (3.2), (3.3), Lemma 3.1 with (3.8)–(3.13), Lemma 3.5, (3.44)–(3.46), Thms 3.1–3.2; Mooney §5.2 and §6.2; Maggi's contents (Part III, Chapter 21). All support the statements as written.
- Library declarations opened: `schauder_fixedPoint` in `TauCetiRoadmap/BanachAlgebras/Suggested.lean`; the Tau Ceti perimeter declarations of the `*Needs:*` lines resolve at the pin (the citation check lists none as missing).
- Cross-roadmap citations resolved: 35 rows (table below), all present at this head; the supplier folders are unchanged since the head the previous review read.
- Automatic checks: all passed. `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else. The dependency check prints `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)`. The one-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) closes none of the 13 theorems. Nothing outside the pull request's own folders is changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricMeasureTheory §5.3 | yes | yes | |
| 1.1 | GeometricMeasureTheory §5.4 | yes | yes | frontier bound |
| 1.1 | GeometricMeasureTheory §6.1 | yes | yes | Gauss–Green |
| 1.1 | GeometricCurrents G7 | yes | yes | `simonsRegion`, `perimeter_simonsRegion_le` |
| 1.2 | GeometricMeasureTheory §5.1 | yes | yes | truncation inequality on balls, for almost every radius |
| 1.2 | GeometricMeasureTheory §5.2 | yes | yes | density `1/2` at reduced-boundary points; reduced boundary inside the essential boundary |
| 1.2 | GeometricMeasureTheory §5.4 | yes | yes | Federer's theorem in `Ω`; `P(s; Ω) = Hⁿ⁻¹(∂ᴹs ∩ Ω)` |
| 1.3 | GeometricMeasureTheory §4.2 | yes | yes | BV compactness on bounded Lipschitz domains, applied on balls with closure in `Ω` |
| 1.4 | GeometricMeasureTheory §5.2 | yes | yes | |
| 1.4 | GeometricMeasureTheory §5.3 | yes | yes | |
| 1.4 | GeometricCurrents G6.1 | yes | yes | |
| 1.4 | GeometricCurrents G6.2 | yes | yes | the paragraph this pull request adds: mass equals perimeter, minimality equivalence |
| 1.4 | Varifolds §2.2 | yes | yes | |
| 1.4 | Varifolds §6.1 | yes | yes | |
| 1.4 | Varifolds §9.3 | yes | yes | |
| 1.5 | GeometricCurrents G4i | yes | yes | |
| 1.5 | GeometricCurrents G4j | yes | yes | |
| 1.5 | GeometricCurrents G6.2 | yes | yes | |
| 2.1 | GeometricMeasureTheory §5.3 | yes | yes | |
| 2.2 | GeometricMeasureTheory §5.2 | yes | yes | |
| 2.2 | GeometricCurrents G4k | yes | yes | `C^r`-regular points, `r = 1` |
| 2.2 | GeometricCurrents G6.2 | yes | yes | |
| 2.2 | GeometricCurrents G6.3 | yes | yes | |
| 2.2 | GeometricCurrents G6.4 | yes | yes | |
| 2.3 | GeometricCurrents G6.2 | yes | yes | |
| 2.3 | GeometricCurrents G6.5 | yes | yes | |
| 2.3 | GeometricCurrents G6.6 | yes | yes | |
| 3.1 | GeometricMeasureTheory §2.2 | yes | yes | |
| 3.1 | GeometricMeasureTheory §5.3 | yes | yes | |
| 3.1 | GeometricMeasureTheory §6.2 | yes | yes | |
| 3.1 | MinimalSurfaces §2.1 | yes | yes | RiemannianGeometry/MinimalSurfaces, the folder of this pull request |
| 3.2 | MinimalSurfaces §2.2 | yes | yes | RiemannianGeometry/MinimalSurfaces; derivative bounds on `B_(R/2)` for a gradient bounded on `B_R`, factor `R^(1−k)` |
| 3.2 | MinimalSurfaces §3.5 | yes | yes | RiemannianGeometry/MinimalSurfaces; mean value inequality, `a = 0`, constant depending on `n` only |
| 3.2 | MinimalSurfaces §7.3 | yes | yes | RiemannianGeometry/MinimalSurfaces; `J⟨ν,e⟩ = 0` on a minimal hypersurface |
| 3.3 | PDE §5.4 | yes | yes | Harnack inequality for weak solutions with bounded measurable coefficients |
| 3.4 | PDE §3.2 | yes | yes | |
| 3.4 | PDE §5.4 | yes | partly | interior estimates only; C01 |
| 3.4 | PDE §5.6 | yes | yes | `C^{2,α}` Dirichlet problem, `c ≤ 0` |
| 3.4 | BanachAlgebras §8.2 | yes | yes | `schauder_fixedPoint`, as the contract states it |
| 3.4 | MinimalSurfaces §2.1 | yes | yes | RiemannianGeometry/MinimalSurfaces |
| 3.4 | MinimalSurfaces §2.2 | yes | yes | RiemannianGeometry/MinimalSurfaces |
| 4.1, 4.2 | GeometricMeasureTheory §5.3 | yes | yes | |
| 4.2 | MinimalSurfaces §7.3 | yes | yes | RiemannianGeometry/MinimalSurfaces |
| 4.2 | PDE §3.2 | yes | yes | |
| 5.4 | GeometricCurrents G7 | yes | yes | `simonsRegion m` and `perimeter_simonsRegion_le` for `m ≥ 4`, used at `m = 4` |

Overlap check: read GeometricCurrents (main and its open revision), GeometricMeasureTheory, Varifolds, RiemannianGeometry/MinimalSurfaces, GaussianIsoperimetryAndClusters, and FlatLevelSetsInPhaseTransitions and AllenCahnPhaseTransitions of this pull request. Shared objects and owners: the Simons region and its minimality (GeometricCurrents G7, cited); the set–current correspondence (GeometricCurrents G6.2, cited); Bernstein over `ℝ²` (MinimalSurfaces §7.6, cited); nothing else shared.

Source independence: 12 passages compared with 6 sources (Cozzi–Figalli, Savin survey, Savin 2009, del Pino–Kowalczyk–Wei, Mooney, Maggi's contents), none shared beyond forced formulas; largest share Giusti, 11 of about 49 locators; contents compared with Maggi (read) and Cozzi–Figalli (read): independent; Giusti's contents could not be read, and against the chapter scopes the References give no layer maps one to one onto a run of chapters.

Research link: Layers 2 and 4 are the theorems on entire and monotone minimizers that Savin 2009 (Theorems 2.3–2.4) uses for De Giorgi's conjecture in `n ≤ 8`. Layer 5 is the Bombieri–De Giorgi–Giusti graph that del Pino–Kowalczyk–Wei 2011 (§3) refine for counterexamples in `N ≥ 9`. This rests on those sources as read.

Scope: mainstream mathematics — Simons, Ann. of Math. 88 (1968); Bombieri–De Giorgi–Giusti, Invent. Math. 7 (1969) (both from DKW's and Savin's bibliographies); Savin, Ann. of Math. 169 (2009) (journal page); del Pino–Kowalczyk–Wei, Ann. of Math. 174 (2011); Cozzi–Figalli, Springer LNM 2186 (2017) (CVGMT record). No cited author matches `kim-em`.

## Not verifiable

- Giusti 1984 (Birkhäuser book): no legal copy; the locators of 1.1, 1.4, 1.5, 2.1, 2.3, 2.4, 3.1, 4.1, 4.2 and 4.4 were not checked.
- Maggi 2012 (Cambridge book): only the contents and an extract are readable; Chapter 28 (1.4, 2.1) was not checked.
- Gilbarg–Trudinger (Springer book): Theorems 16.5 (3.2) and 16.8 (3.4) not checked.
- Alberti–Ambrosio–Cabré 2001, Miranda 1977 (4.1, 4.2): no legal copy; not checked.
- Moser 1961 and Bombieri–De Giorgi–Miranda 1969 (3.3), L. Simon 1989 (5.4), Bombieri–De Giorgi–Giusti 1969 (5.3, read only as recalled by del Pino–Kowalczyk–Wei): paywalled; not checked.

## Source issues

- **Misprint** in DelPinoKowalczykWei2011 at Lemma 3.1, proof, pp. 10–11 (arXiv v2): the source gives `ψ'(π/2) = −21`; it should be `−21/4`, since at `π/2` equation (3.8) reads `9ψ' + 9(21 + 3ψ') = 0`; affects nothing.
- **Misprint** in CozziFigalli2017 at Theorem 6.8, p. 24 (CVGMT preprint): the source says non-flat minimizing cones exist for `n > 8`; it should be `n ≥ 8`, as the Simons cone it then gives lies in `ℝ⁸`; affects nothing.

## For the human reviewers

- Not tested: Giusti's *Minimal Surfaces and Functions of Bounded Variation* has the largest share of locators (11 of about 49), and neither its text nor its contents page could be read. The checks of wording and of arrangement were not made against it.
