<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34489#issuecomment-7714387106 -->
Review (claude) of 6376642

Verdict: accepted

**Source independence:** 76 passages compared with 18 sources, none copied; the longest shared run is 7 words, in the one-sentence definition of a standard cap (HaslhoferKleinerSurgery line 334); the numbered conditions of 6.3–6.5 follow the items of the definitions they restate; largest share CCMS2020 and DanielsHolgate2022, 17 each of 126 source mentions in the layers; contents compared with CCMS2020 §2.1–§2.9 and DanielsHolgate2022 §2–§3: independent, the layers run smooth flows and entropy, self-similar solutions, Brakke flows, density classes, set flows, surgery, which neither source's order matches, and the order inside Layer 6 is forced by its needs lines (6.2 needs 6.1, 6.3 needs 6.2, 6.4 needs 6.3, 6.5 needs 6.4).

**Research link:** the vocabulary of generic mean curvature flow (Chodosh–Choi–Mantoulidis–Schulze 2024; Chodosh–Mantoulidis–Schulze 2025), flows from cones (Chodosh–Daniels-Holgate–Schulze 2024), ancient flows (Angenent–Daskalopoulos–Sesum 2020; Choi–Haslhofer–Hershkovits–White 2022) and surgery (Haslhofer–Kleiner 2017; Daniels-Holgate 2022); rests on the README's consumers list and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. All six remarks of the first review are repaired, the repaired passages hold up under recomputation, every locator of the fifteen sampled targets was read in its source and supports the statement, `Suggested.lean` elaborates with `sorry` as its only warning, and no theorem in it closes with one tactic. There is no finding; there are three small corrections and no format note, none blocking.

## Repairs of the first review

| remark | repaired passage | state |
|---|---|---|
| F01 (P2), 3.1 admits a first variation with a singular part | 3.1, property 1: "that has no singular part: the generalized boundary measure of V_t vanishes, σ_(V_t) = 0 (Varifolds §4.4; `Euclidean.generalizedBoundaryMeasure`), so that δV_t(X) = −∫ ⟨H_t, X⟩ dμ_t"; the paragraph after the properties now says "Two other forms are recorded"; a last Check gives the static disc and the half-line | repaired |
| C01, 2.2 has no locator | "(Colding–Minicozzi §0, the spheres of radius √(−2nt) about the origin, before (0.3))"; the manifest entry moved from CCMS2020 to ColdingMinicozzi2012 | repaired |
| C02, 4.2 assigns a density at `t = min I` | "off the support with t ∈ I and t > inf I, the times at which the density is defined" | repaired |
| C03, last Check of 3.5 for any self-shrinker | "of a shrinker Σ ∈ 𝒮_n (2.1), continued by 0" | repaired |
| C04, `entropy_sphere_lower_bounds` restates a Check | the declaration is gone from `Suggested.lean` and from the module docstring; 2.3 keeps the bullet without a Lean name; the summary's second headline drops the sentence | repaired |
| N01, "rotated so that its axis passes through 0" | "up to a rotation about 0" | repaired |

The pattern of F01 was looked for in the rest of the package: every place that describes the first variation of a Brakke flow (the second API bullet of 3.1, the needs line of 3.1, the Dependencies of Layer 3, the Scope, the Tau Ceti and Varifolds contracts, the module docstring) now names the boundary measure, and every Check that asserts "is a Brakke flow" has `σ = 0` (table below). The pattern of C02 (a density used at a time where it is not defined) occurs nowhere else: 4.3 restricts to interior times. The pattern of C03 (an arbitrary immersed shrinker where a complete properly embedded one is needed) occurs nowhere else: the neck Check of 3.6 rests on 3.5 with `C_{n−1} ∈ 𝒮_n`.

## C01 — The translate bullet of 2.1 is true only when Σ is itself a self-shrinker, and does not say so

In the second API bullet of 2.1 (line 339), "A translate Σ + v is a self-shrinker exactly when v is tangent to Σ at every point" follows a sentence about shrinkers, but Σ is the section's arbitrary immersed submanifold, and for such Σ the sentence fails: for Σ the sphere of radius `√(2n)` about `c ≠ 0` and `v = −c`, the translate is the centred sphere, a self-shrinker, while v is normal to Σ at `c ± √(2n) c/|c|`. The reason given (`H⃗` unchanged, `(x + v)^⊥ = x^⊥ + v^⊥`) yields `v^⊥ = 0` only after `H⃗ + x^⊥/2 = 0` is used. Write "A translate Σ + v of a self-shrinker Σ is a self-shrinker exactly when …". With that the three examples of the bullet are unchanged.

## C02 — The definition of a tangent flow in 3.5 does not say on which time interval the limit is taken

3.5 (line 611) defines a tangent flow as "the limit (3.4, on growing domains)" of the dilated flows, and 3.4 lets a sequence converge on any `U × I` whose compact subintervals are eventually covered; so the restriction of a tangent flow to `(−1, 0)` is, read literally, another tangent flow. The first Check of 3.5 speaks of "the" tangent flow at a regular point, and 3.6 compares a tangent flow "at every time s < 0", which needs the interval to contain `(−∞, 0)`. The dilated intervals `λ_j²(I − t₀)` increase to `J = (0, ∞)·(I − t₀)`, which is ℝ when t₀ is interior to I and `(−∞, 0]` or `(−∞, 0)` when t₀ is the right end of I. Say that a tangent flow is a limit on `ℝ^N × J`; the blowdown sentence of the same section already fixes its interval in this way.

## C03 — Colding–Minicozzi (0.3) is the self-similar form of the flow, not the equation it is cited for

2.1 (line 321) and the docstring of `IsSelfShrinker` cite Colding–Minicozzi (0.3) for the equation `H⃗ + x^⊥/2 = 0`. Their (0.3) is `M_t = √(−t) M_{−1}` (ColdingMinicozzi2012 lines 93–98); the equation is their (2.1), `H = ⟨x, n⟩/2`, and Lemma 2.2 is the equivalence that the first API bullet of 2.1 states (lines 477–483). Cite "(2.1), with Lemma 2.2 for the form (0.3)" in 2.1 and in the docstring, and extend the manifest's entry for Target 2.1 accordingly. CCMS2020 (2.4) and CMS2023 Definition 1.8, cited beside it, do state the equation.

## Questions for the author

- 1.5 and §6.3b of Varifolds at the head of the open revision of Varifolds state the same Gaussian area for k ≥ 1 (Overlap check below). The first review asked which of the two keeps it once one is on main; the question stands, and is passed to the human reviewers.

## Adversarial table

Rows cover the passages the repairs changed, the sampled targets and the headline theorems.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.1 property 1 with `σ = 0` | static unit disc in ℝ³; plane; triple junction; shrinking sphere | disc: `δV(X) = ∫_∂D ⟨X, x⟩ dH¹`, H = 0, `σ = H¹⌞∂D ≠ 0`, excluded; plane: δV = 0; junction: co-normals `(1,0) + (−½, √3/2) + (−½, −√3/2) = 0`; sphere: closed slice, σ = 0 | as intended | none |
| 3.1 last Check, the disc's support is no weak set flow | n = 2, centred sphere of radius `√(R² − 4t)`, R > 1 | radius R at t = 0 misses D (heat boundary disjoint from `D × [0, ∞)`, track disjoint from `D × {0}`); radius 1 at `t = (R² − 1)/4`, meets ∂D | holds | none |
| 3.1 last Check, properties 2 and 3 for the disc | H = 0 | `∫∫_K 1 dμ dt < ∞`; both sides of the inequality equal `∫ f(·,t₂) dμ − ∫ f(·,t₁) dμ` | holds | none |
| 3.1 Checks (vanishing plane, shrinking sphere) | t₁ < 0 ≤ t₂; n = 1 | plane: reduces to `0 ≤ ∫_P f(·,0)`; sphere: `|H|²μ_t = n²|Sⁿ| r^(n−2)`, for n = 1 of order `(T − t)^(−1/2)`, integrable | holds | none |
| 4.2 bullet with `t > inf I` | I = [0, ∞), X = (x, 0); substitution `u = ρ²/(4r²)` in the radial form | no `t − r² ∈ I`, excluded; `ρⁿ (ρ/2r²) dρ = 2ⁿ rⁿ u^(n/2) du`, so the bound is `Λ π^(−n/2) ∫_{ε²/4r²}^∞ u^(n/2) e^(−u) du → 0` | holds | none |
| 4.2 second Check | shrinking circle at (0, 0) | radius `√2 r` at time `−r²`: `(4πr²)^(−1/2) · 2π√2 r · e^(−1/2) = √(2π/e)` | holds | none |
| 3.5 last Check, Σ ∈ 𝒮_n | Σ a plane through 0; `C_{n−1}`; integrability of `|H|²` near t = 0 | fixed by `D_λ`; (0,0) is in the support since `√(−t) x → 0`; testing the smooth flow with ψ² gives `½∫∫ψ²|H|² ≤ ∫ψ² dμ_{t₁} + 2∫∫|∇ψ|²`, finite by the area bound of 4.1; across 0 the inequality needs `lim ∫ f dμ_t ≥ 0` | holds | none |
| 3.5 dilation identity | `D_(P(X₀),μ) ∘ P` | `(μλR(x − x₀), μ²λ²(t − t₀)) = R ∘ D_(X₀,λμ)` | holds | C02 (interval of the limit) |
| 3.6 neck Check | `Sⁿ⁻¹(√(−2(n−1)t)) × ℝ` at (0,0), ball `B_r(0)` | slice in `B_r(0)` empty for `−s ≥ r²/(2(n−1))`, nonempty for smaller `−s > 0`, empty for s ≥ 0: no fixed Σ, singular | holds | none |
| 2.2 locator and formula | T = 0, a = 0 | `√(2n(T − t)) = √(−2nt)`; `r′ = −n/r` | holds | none |
| 6.3 "up to a rotation about 0" | model radius | `r² = 1 − 2(N−2)τ`, `r′ = −(N−2)/r`, H = (N−2)/s at radius s | holds | none |
| 1.1 flow equation, unaveraged | sphere; n = 2, R = 1; grim reaper | `∂_t F = −(n/r)p = H⃗`; extinction 1/4 (averaged 1/2); normal `(−sin x, cos x)`, speed `cos x`, curvature `sec²x/sec³x` | holds | none |
| Conventions, domain flow | `ρ = R² − 2nt − |x|²` | `∂_tρ = −2n`; `|∇ρ| div(∇ρ/|∇ρ|) = 2|x| · (−n/|x|)` | holds | none |
| 1.2 similarities and rescaled flows | D as a case of P; `e^(τ/2)M_(−e^(−τ))`; `e^(−τ/2)M_(e^τ)`; D₂ on the unit circle | `a = −λx₀`, `b = −λ²t₀`; velocities `y/2 + H`, `−y/2 + H`; domains `τ > −log T`, `τ < log T`; mass `2 · 2π = 4π`; `λⁿ μ(x₀ + A/λ) = r⁻ⁿ μ(x₀ + rA)` | holds | none |
| 1.5 scaling, radial form, area-ratio bound | `u = ρ²/4t₀`; circle; k = 0 | `F_(0,1)(μ_(x₀,r)) = (4πr²)^(−k/2)∫…`; `∫ρᵏ(ρ/2t₀)e^(−ρ²/4t₀)dρ = (4t₀)^(k/2)Γ(k/2+1)`, so `F ≤ Λ/ω_k`; circle `√π u e^(−u²/4)`, maximum `√(2π/e)` at u = √2; m points give ≤ m | holds | none |
| 2.1 shrinker equation, flow form, translates | sphere radius r about c; torus `S¹(√2)²`; translate of an off-centre sphere | `−n/r + (r + ⟨c,ν⟩)/2 = 0` for all ν iff c = 0, r² = 2n; `H⃗ = −x/2`, `x^⊥ = x`; `∂_t(√(−t)f)^⊥ = −x^⊥/(2√(−t))` against `H/√(−t)`; off-centre sphere translated to the centre refutes the unqualified sentence | holds for shrinkers | C01, C03 |
| 2.3 both theorems | j = n; j = 1, n = 2; index set | `(−j/r² + 1/2) y = 0`, `|y| = r ≠ 0`, iff r² = 2j; `{i ≤ j}` has j + 1 ≤ n + 1 elements; Euclidean factor contributes 1 at every centre | holds | none |
| 4.1 four theorems | Λ = 0, ⊤; n = 0; N = 0; N = n; a point with infinite mass | kernel `≥ e^(−1/4)` on `B_R(y)`; Λ = 0 forces μ = 0; ⊤/ω = ⊤; ω₀ = 1 and `R⁰ = 1`; N = 0, n ≥ 1: both sides of the iff force μ = 0; `μHE[0]` is counting measure, a point has entropy 1; N = n: Lebesgue measure, entropy 1 | holds | none |
| 4.3 unit-regular | `v_n`; vanishing plane; multiplicity two | `v_n = 2√π (n/2e)^(n/2)/Γ((n+1)/2)`: `v₁ = √(2π/e)`, `v₂ = 4/e`; Wendel and Stirling at x = n/2 give `v_n ≥ √2 e^(−1/(6n)) > 1`; density 1 at (x, 0) with no two-sided neighbourhood; density 2 | holds | none |
| 4.4 cyclic | closed hypersurface; multiplicity-two plane; triple junction | E the enclosed region; odd set ∅ = ∂*∅; three sign changes around a point impossible | holds | none |
| 5.2 weak set flows | `Γ(0) × {0}`; truncation at a (flows ending before a, crossing a, starting at or after a); static unit sphere | contained in Γ; heat boundary of the restriction lies in the old one; sphere `√(1.21 − 2nt)` hits at `0.21/(2n)` | holds | none |
| 5.3 level set flow | point; sphere `Sⁿ(R)` including the centre and time 0; hyperplane | off-centre spheres with `|p − c| ≠ √(s² + 2nt)`; `√(s² + 2nt) → √(2nt) ≠ R` iff t ≠ T; `s² + 2nt < (s + d)²` iff `2nt < 2sd + d²` | holds | none |
| 5.4, 5.5 outer flows and fattening | closed unit ball, t > 1/(2n); cone | `√(s² + 2nt) > 1 + s` iff `2nt > 1 + 2s`; `F″ = F`; `F_(λ²)(C) = λF_1(C)` | holds | none |
| 6.1 and 6.2, the two noncollapsing theorems | ball; cylinder `B̄ⁿ × ℝ`; n = 2; α = 0; α < 0 | ball: λ_i = 1, H = n, `βn ≤ 2`; inner ball `|1 − ρ| + ρ ≤ 1` iff ρ = α/n ≤ 1; outer ball at distance ≥ 1; cylinder: λ = (0, 1, …, 1), H = n − 1, `β(n − 1) ≤ 1`, ρ = α/(n − 1) ≤ 1; α = 0 gives `{p}`, a boundary point; α < 0 gives ∅; Lean filter `n ≤ i + 2` picks indices n − 2, n − 1 | holds | none |
| 6.3 Checks | capped cylinder; `K♯ = K⁻` | curvature jumps 1 to 0; a convex set against two disjoint nonempty closed pieces | holds | none |
| 6.4 ranges of **α** | ball of radius R, N ≥ 3 | `N − 2 < N − 1`; `1/(N−2) ≤ 2/(N−1)` iff N ≥ 3 | holds | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | Varifolds §4.4 | yes (main) | yes | decomposition `δV(X) = −∫⟨H_V, X⟩ d‖V‖ + ∫⟨η_V, X⟩ dσ_V`, σ_V singular to ‖V‖ and unique; "stationary iff H_V = 0 and σ_V = 0"; dilation law `σ_{V_{x,λ}}(A) = λ^{1−k} σ_V(x + λA)`; half-hyperplane Check with η = −e₁ |
| 3.1 | Varifolds §4.3 | yes (main) | yes | locally bounded first variation, total variation a Radon measure |
| 3.1 | Varifolds §1.3 | yes (main) | yes | weight as push-forward, `Euclidean.weight` |
| 3.1 | Varifolds §2.1, §2.2 | yes (main) | yes | integral varifolds; `V = ∫ δ_{(x, T_xΓ)} d‖V‖(x)`, so V is a function of its weight |
| Layer 3 Dependencies, 3.4 | Varifolds §1.4 | yes (main) | yes | convergence against compactly supported continuous functions |
| contracts | Varifolds §2.3, §3.1, §3.2, §4.1–§4.4 | yes (main) | yes | `[Σ] = v(Σ, 1)`; dilations `V_{x,λ}`; first variation |
| 1.1 | RiemannianGeometry R5a, R5a.2 | yes (main) | yes | R5a: tangent/normal splitting of an isometric immersion and the second fundamental form API; R5a.2: the averaged mean curvature vector, with the Check that the trace without division gives a different value, so the flow's unaveraged H is n times it |
| 1.2 | Varifolds §3.1, §3.2 | yes (main) | yes | §3.1 push-forward `f_#V`; §3.2 `V_{x,λ} = (η_{x,λ})_#V` with `dη_{x,λ} = λ⁻¹·id` and `‖V_{x,λ}‖(A) = λ^{−k}‖V‖(x + λA)`, the normalisation 1.2 quotes with r = 1/λ |
| 6.1 | RiemannianGeometry R5a | yes (main) | yes | second fundamental form of an immersion, used for the boundary hypersurface of a flow of domains |
| 6.1 | RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1, §3.1 | yes (main) | yes | §1.4 `II_q(u, w) = −Hess ρ(dι u, dι w)/\|dρ_q\|`, ball of radius R; §1.5 principal curvatures and the averaged `H = tr S_q / n` (unit ball: all 1, H = 1; solid cylinder: 1 and 0, H = 1/2); §2.1 strictly convex iff every principal curvature positive; §3.1 regular domain `{ρ ≥ 0}`, 0 a regular value |
| 1.5, Scope | Varifolds Layer 6 | yes (main) | subject only | the layer opens "From here on 1 ≤ k ≤ N"; main has no Gaussian area |

Dependency check output: `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. The suppliers RiemannianGeometry, Varifolds, GeometricMeasureTheory, RiemannianManifoldsWithConvexBoundary and CalibratedGeometry are on main or earlier in the merge order; none is on the list of roadmaps never to cite. The package adds nothing to a supplier and declares no gap.

Overlap check: read Varifolds (main, and at the head of its open revision), SingularRicciFlows, MinimalSurfaces (under RiemannianGeometry); the Gaussian area of a measure read in dimension k is stated here in 1.5 and in §6.3b of the open revision of Varifolds (`TauCetiRoadmap/Varifolds/README.md`, line 1305 at that head), with the same factor, scaling law, radial form and bound; main has no statement of it, a revision cannot be cited as a supplier, and 1.5 names Varifolds Layer 6 as the subject's home and adds k = 0, so nothing can change in this package (to the human reviewers); nothing else shared: SingularRicciFlows places mean curvature flow outside its scope, MinimalSurfaces only cites White's regularity paper, and a search of main and of the open roadmaps for self-shrinkers, weak set flows, the level set flow and the entropy found no other statement.

Source independence: 76 passages compared with 18 sources, none copied; the longest shared run is 7 words, in the one-sentence definition of a standard cap (HaslhoferKleinerSurgery line 334); the numbered conditions of 6.3–6.5 follow the items of the definitions they restate; largest share CCMS2020 and DanielsHolgate2022, 17 each of 126 source mentions in the layers; contents compared with CCMS2020 §2.1–§2.9 and DanielsHolgate2022 §2–§3: independent, the layers run smooth flows and entropy, self-similar solutions, Brakke flows, density classes, set flows, surgery, which neither source's order matches, and the order inside Layer 6 is forced by its needs lines (6.2 needs 6.1, 6.3 needs 6.2, 6.4 needs 6.3, 6.5 needs 6.4).

Research link: the vocabulary of generic mean curvature flow (Chodosh–Choi–Mantoulidis–Schulze 2024; Chodosh–Mantoulidis–Schulze 2025), flows from cones (Chodosh–Daniels-Holgate–Schulze 2024), ancient flows (Angenent–Daskalopoulos–Sesum 2020; Choi–Haslhofer–Hershkovits–White 2022) and surgery (Haslhofer–Kleiner 2017; Daniels-Holgate 2022); rests on the README's consumers list and the sources read.

## Verified sound

- **Elaboration.** `Suggested.lean` elaborates at the pins; the only warnings are the eight `sorry` declarations. No `set_option`, no sorry'd data, `theorem` throughout, 15 declarations each with a docstring, every import a module of the pinned Mathlib or Tau Ceti.
- **Padding probe, all eight theorems.** Each was tried on a copy with `simp`, `rfl`, `infer_instance`, `exact?`, `aesop`, `constructor <;> simp`, and `simp` unfolding the file's seven definitions: none closes any of the eight. Read against the README, none restates a definition or computes a small value; `entropy_affineSubspace` is the statement that separates the normalisation by n from the one by N.
- **Signatures against the README.** The 15 elaborated types compared with their statements: every hypothesis stands in its own signature, none lost; generality agrees (Borel measures on `ℝ^N` read in dimension n; `1 ≤ j ≤ n`, `r > 0`, nonempty M with the induced metric; `n ≥ 2`, every real α and β, casts of n to ℝ before the subtraction in `n − 1`).
- **Headline theorems.** Four in the summary. Three are stated (entropy and area ratios, four declarations; generalized cylinders, two; noncollapsing constants, two). The fourth, the singular points of the shrinking sphere, is named in the module docstring as not statable, and the reason holds at the pin: Tau Ceti has `Euclidean.weight`, `Euclidean.HasLocallyBoundedFirstVariation`, `Euclidean.generalizedBoundaryMeasure`, `Euclidean.generalizedMeanCurvature` and `CountablyRectifiable`, but no integral-varifold predicate (the only integer-multiplicity object is `IsIntegerRectifiable.toVarifold` for currents); `Euclidean.IsIntegral` is declared only in the Varifolds roadmap's own Lean file, which cannot be imported.
- **Backticked names of this roadmap.** All 15 are declared in `Suggested.lean`; the deleted `entropy_sphere_lower_bounds` occurs in neither file.
- **Library declarations opened at the pins this round.** Tau Ceti: `Euclidean.generalizedBoundaryMeasure` (`Geometry/MeasureTheory/Varifold/FirstVariation/MeanCurvature.lean`, the singular part of the first-variation measure with respect to the weight; it does not include the co-normal, which is the polar field), `Euclidean.generalizedMeanCurvature` and `Euclidean.firstVariation_eq_neg_integral_add_integral` (same file), `Euclidean.HasLocallyBoundedFirstVariation` (`Varifold/Stationary.lean`), `Euclidean.weight` (`Varifold/Euclidean.lean`), `TauCeti.VarifoldTendsto` (`Varifold/Convergence.lean`), `Euclidean.grassmannian`, `boundaryMeanCurvature` and `boundaryPrincipalCurvatures` (`Riemannian/Boundary/Weingarten/Basic.lean`), `inwardUnitNormal`, `IsLocalRiemannianIsometry`, `immersionMeanCurvatureVector`, `immersionPrincipalCurvatures`, `orthogonalNormalSpace`, `inducedRiemannianMetric`, `scalarRegularSublevelMetric`, `IsRegularValue`, `parabolicRescale`, `imInnerSymplecticForm`, `IsLagrangianMap`, `curveVelocity`, `curveCurvatureVector`, `heatKernel`, `perimeter`, `reducedBoundary`. Mathlib: `MeasureTheory.Measure.euclideanHausdorffMeasure` with `euclideanHausdorffMeasure_zero` (`μHE[0] = μH[0]`, `Geometry/Euclidean/Volume/Measure.lean`), `MeasureTheory.lintegral_eq_lintegral_meas_lt`, `GaussianFourier.integral_rexp_neg_mul_sq_norm`, `Manifold.IsSmoothEmbedding`. For the remaining names of the README the first review's list was relied on.
- **Sampled locators (15 targets, all read).** 1.1: Colding–Minicozzi (0.1)–(0.2), ADS (1.1), CCMS2020 §2.8, LSS §2.2. 1.2: LSS Definitions 2.5 and 2.6 with (2.1), CHHW (7) and footnote 3, CDS §2.7. 1.5: Colding–Minicozzi (0.5), CCMS2020 (2.1). 2.1: CCMS2020 (2.4) and §2.7, CMS2023 Definition 1.8, CCMS2021 §1.3 printed page 4, LSS (2.1); Colding–Minicozzi (0.3) gives the flow form (C03). 2.3: CMS2023 Definition 1.8(3) and Remark 1.7, Lee–Zhu before Definition 2.3 and footnote 3, CCMS2021 printed page 5. 3.5: Colding–Minicozzi §0 printed page 3, CHHW §2 printed page 22 and Definition 1.3, Daniels-Holgate Definition 2.7, Lee–Zhu Definition 2.3, White §4. 4.1: LSS §2.2, CMS2023 in Definition 1.6, CHHW footnote 13. 4.3: CCMS2020 §2.6, CDS §2.4, CHHW §2 and §1.1. 4.4: White §4.1 and Corollary 4.5, CCMS2020 §2.6. 5.2: CCMS2020 §2.3, CDS §2.1, Hershkovits–White (avoidance) Definition 2, Theorem 17 and printed page 3, Ilmanen's lectures printed page 17, Daniels-Holgate Definition 2.14. 5.3: Ilmanen's lectures printed page 17, Hershkovits–White (avoidance) proof of Theorem 19, Definition 20, Proposition 21, Theorem 22, CCMS2020 §2.3. 5.5: CDS §2.1, Hershkovits–White (non-fattening) Definitions 1 and 2. 6.1: Haslhofer–Kleiner before Definition 1.17, Daniels-Holgate Definition 2.16, ADS Definition 1.3. 6.2: Haslhofer–Kleiner (surgery) Definition 1.1, (mean convex) Definition 1.1, ADS Definition 1.1, Daniels-Holgate Definitions 2.15 and 3.3, Andrews Definition 1. 6.3: Haslhofer–Kleiner Conventions 1.2 and 2.1, Definitions 2.2–2.4 and 1.17, Daniels-Holgate Definitions 2.17–2.19 and 3.1, Remark 3.2, §6 printed page 33. For the repairs: White, proof of Lemma 4.3; Lahiri, Notation and Definition 2.5; CCMS2020, proof of Theorem G.2; Colding–Minicozzi §0 before (0.3); CHHW §2, (33).
- **Manifest.** 19 works cited, 19 recorded, one key each, no path; the moved entry for Target 2.2 is right; one entry is to be extended (C03).
- **Form.** No pull-request number, date, process word, LaTeX delimiter, gap or machine path in the README, the Lean file or the manifest.
- Downstream use: "a unit-regular cyclic integral Brakke flow 𝓜 with μ_0 = Hⁿ⌞M and λ(M) ≤ Λ has only cylindrical singular points, and the level set flow of M does not fatten" (the form of CCMS2021 Definition 1.6 and CMS2023 Definition 1.12, from the consumers list), 8 clauses: closed embedded M → 1.1 and Mathlib `Manifold.IsSmoothEmbedding`; λ(M) ≤ Λ → 1.4 (`entropy`); integral Brakke flow → 3.1, now with `σ = 0`; unit-regular → 4.3; cyclic → 4.4; μ_0 = Hⁿ⌞M → Varifolds §2.3; singular and cylindrical points → 3.3, 3.5, 3.6 (C02 for the interval of the tangent flow); non-fattening → 5.3, 5.5. Not statable in Lean at the pins (no integral varifold), as the docstring says, so no scratch statement was written.
- Downstream use: "for an **α**-controlled initial condition K₀ there is an (α, δ, H)-flow starting from K₀" (Haslhofer–Kleiner, existence of flows with surgery, from the consumers list), 5 clauses: α-Andrews → 6.2 (`IsAndrewsIn`); λ₁ + λ₂ ≥ βH and H ≤ γ → 6.1 (`IsUniformlyTwoConvex`); strong δ-necks of curvature H_neck and replacement → 6.3 with the closeness of the Conventions; (α, δ)-flow → 6.4; the three conditions on H → 6.4.

## Not verifiable

- Ilmanen's memoir (Ilmanen1994) is recorded as uncertified and was not read; it is cited for attribution and for the form of the Brakke inequality as CHHW §2 reports it.
- The published versions were not compared with the arXiv versions read; the manifest says so for each.
- The extraction of Lee–Zhu is partly recognised by OCR; Definition 2.3 and the sentence before it are legible, the displayed formula for the cylinders after Definition 2.3 is not.
- Automatic checks set aside as false positives: none.

## Source issues

- **Gap** in CCMS2020 at §2.4, item (1), arXiv page 11: the source asks only for locally bounded first variation with a mean curvature vector; it should also say the first variation has no singular part, as its Theorem G.2 verifies; affects a stated result.
- **Misprint** in CCMS2021 at §1.3, printed page 5: the source prints the index range of the generic shrinkers as j = 1, …, k; it should be j = 1, …, n; affects nothing.
- **Misprint** in LeeZhu2024 at the sentence before Definition 2.3, arXiv page 5: the source lists the cylinders for k = 0, …, n, whose last case is a sphere of radius 0; it should be k = 0, …, n − 1; affects nothing.
- **Misprint** in CDS2023 at §2.4, before the definition of the density ratio, printed page 8: the source bounds the scale by the square root of T₀ − t₀, which is negative; it should be t₀ − T₀; affects nothing.
- **Gap** in HaslhoferKleinerSurgery at Definition 1.17(2): the source speaks of necks "of curvature H_neck" without defining the phrase; it should say the neck radius is (N − 2)/H_neck, as the proof of Theorem 1.21 uses; affects a stated result.
- **Gap** in HershkovitsWhite2020 at §2, before display (2), page 3: the source takes the level set flow of the complement of the region, an open set; it should be the closure of the complement; affects nothing.

The three misprints of DanielsHolgate2022 recorded by the first review (Definitions 3.11(v) and 3.17(v), Example 3.21) were not read again this round.

## For the human reviewers

- Ownership and order: 1.5 here and §6.3b of the open revision of Varifolds (`TauCetiRoadmap/Varifolds/README.md` line 1305 at its head) state the same Gaussian area for k ≥ 1. Whichever reaches main second should cite the other; 1.5 adds only k = 0.
- Expression: the numbered conditions of 6.3, 6.4 and 6.5 follow, item by item, Haslhofer–Kleiner Definitions 2.4, 1.3, 1.17 and Daniels-Holgate Definitions 3.11, 3.17. They restate definitions; counted as forced by the mathematics.
- Scope: the roadmap states definitions and computed examples and, in its own words, "proves none of the theorems of the field"; all 19 sources are research articles or lecture notes on arXiv, 17 of them published in journals.
- Licence: Ilmanen1994 (Mem. Amer. Math. Soc. 520) was not read, no open copy; it is cited by locator for attribution only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "637664283bb13cb900a0fcce4cdb30e2ef1c616f", "job": "REV-PKG-MeanCurvatureFlowDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
