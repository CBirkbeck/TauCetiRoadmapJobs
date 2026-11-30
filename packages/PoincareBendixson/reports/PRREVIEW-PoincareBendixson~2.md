# Review of PoincareBendixson (pull request #3293 at 8751732)

**Verdict:** accepted

**Summary.** Accepted: this head has no finding. Every statement, Check and route tested holds, including the route for the uniqueness of connecting orbits without finiteness of the equilibria, and the five remarks of the previous review that could be settled in this folder are repaired. There is one small correction (the third alternative of the generalized theorem is weaker in `Suggested.lean` than in README 5.2) and one format note, neither blocking. Left for a human: Teschl's book, which carries 12 of the 16 locator sites, could again not be read through a legal channel, so its locators, wording and arrangement are unchecked; and the ownership of the ω-limit set of a bounded solution still waits on LyapunovStabilityOfODEs (D01).

## C01 — The third alternative of the generalized theorem is weaker in `Suggested.lean` than in README 5.2, and the README's own Check on finiteness does not separate the Lean form

README 5.2 (line 643) states that "exactly one of the following holds" and that in (iii) "`ω(x)` contains an equilibrium and a point that is not one", and names `omegaLimit_trichotomy` for it. The Lean statement (TauCetiRoadmap/PoincareBendixson/Suggested.lean, lines 201–207) is a plain disjunction whose third alternative is `(∃ p ∈ ω, F p = 0) ∧ ∀ y ∈ ω, F y ≠ 0 → …`, with no point at which `F` does not vanish. So a reader who matches the two finds that the Check of 5.2 (line 703), the field `((1 − ‖z‖)³ + i (1 − ‖z‖)) z / (1 + ‖z‖⁴)` whose ω-limit set is the whole circle of equilibria, "none of (i), (ii), (iii) holds", is true for the README's (iii) and false for the Lean's: on a set of equilibria the Lean's third alternative holds vacuously. A single equilibrium likewise satisfies the Lean's first and third alternatives together.

Both forms are true under the finiteness hypothesis (a finite connected set of equilibria is one point, so outside (i) and (ii) a non-equilibrium point exists). The smallest change is to add the conjunct `∃ y ∈ omegaLimit atTop φ {x}, F y ≠ 0` to the third alternative of `omegaLimit_trichotomy`, so that the Lean alternative is the README's (iii) and the Check tests it; or to say in 5.2 that the declared form drops that clause and the exclusivity.

## N01 — Three citations are not carried into the closing lists

The References entry for Teschl gives "§6.3 (Lemmas 6.5, 6.6)" while 1.1 also cites Lemma 6.7, and it does not list the example after Theorem 7.16 (p. 224) that the third Check of 5.5 uses. The Tau Ceti supplier contract lists `Flow.ClosedOrbit.support_mk` and `Flow.ClosedOrbit.IsPrimitive` but not `Flow.ClosedOrbit.ext`, which 2.1 uses for the uniqueness of the primitive closed orbit and names in its *Needs* line.

## Questions for the author

- The description says the roadmap was "checked by an independent Claude Fable 5.2 review against Teschl's text". From which copy and edition was Teschl read? Neither review recorded on this pull request could read the book through a legal channel (the AMS page is not open, and the copy on the author's page is not accepted by the sources service because its address names only a given name), so the 12 Teschl locator sites remain unverified here.
- README 5.3 cites "Theorem 4.1 of Chapter 3 of Smith's monograph"; Feng–Wang–Wu (proof of Theorem 5.1, FengWangWu2017 line 693) write only "Theorem 4.1" of that book, without a chapter. Was the chapter read in Smith's text? The monograph is paywalled and I could not check it.

## Earlier findings

- R01 — not repaired: deferred (D01).
- C01 — repaired. 1.1 now reads "For a flow the first two are Mathlib's `Flow.omegaLimit_image_eq` and `Flow.omegaLimit_omegaLimit`", cites the two lemmas on compact absorbing sets, and 1.1, 2.1 name `Flow.fixed_of_mem_stableSet`, `Flow.eq_of_mem_stableSet_of_periodic`, `Flow.orbit_injective_of_mem_stableSet_of_ne` and their backward versions in the routes, the *Needs* lines and the contracts; each exists at the pin where cited.
- C02 — repaired. 5.2, second bullet: "Suppose only that the forward orbit of `x` is bounded, with no condition on the equilibria of `ω(x)`"; step 1 of the route now proves that `x` is neither an equilibrium nor periodic from `x₋ ≠ x₊`.
- C03 — repaired. `setOf_mapClusterPt_trichotomy` states the second bullet of 5.5 in the shape of `exists_periodic_isIntegralCurve_range_eq`.
- C04 — repaired. The description now reads "for flows and semiflows on a metric space" and "Layer 5, the Poincaré–Bendixson theorem and its generalization, chain transitive sets, equilibria inside periodic orbits, and the same theorems for a solution of a field defined only on a subset".
- N01 — repaired. Each of the 21 theorems of `Suggested.lean` is named at its README item, and 3.1 calls the sides `inside hJ` and `outside hJ` as the Lean declares them.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 limit sets (`omegaLimit_isCompact_isConnected`) | `x + t`; `x e^(−t)`; rotation of ℂ | `x+t`: no compact `K`, ω = ∅; `x e^(−t)`: ω = {0}, α(x) = ∅ for x ≠ 0; rotation: ω = α = circle radius ‖z‖ | holds |
| 1.1 compact limit set forces bounded curve | Hilbert polygon 0, e₁, 0, 2e₂, … | `‖s eₙ − t eₘ‖ = √(s² + t²)`, so cluster set {0}; image unbounded; proper space: shell `dist(·, Ω) = 1` compact | holds; Check true |
| 1.1 library citations | Mathlib Dynamics/OmegaLimit.lean 254, 275, 308, 314, 333, 339 | attraction, nonemptiness, invariance for any time monoid; lines 333, 339 in the group-of-times section | cited as stated |
| 1.2 definition (`IsInternallyChainTransitive`) | A = ∅; fixed point; `Fin (n+2)` points | ∅ vacuous; fixed point: one step, dist 0 < ε; n = 0 gives 1 step, README "n ≥ 1" steps | agrees with README |
| 1.2 ω(x) is chain transitive | route bound; FengWangWu2017 lines 229–236 | `dist(φ s yᵢ, yᵢ₊₁) < ε/3 + δ < ε` with `δ < ε/3`; source states only `a = b` | holds; locator as stated |
| 1.2 no trapping (`eq_of_…_of_trapping`) | `sin x` on [0, π], N = [π/2, π]; T₀ = 0 in Lean | `φ t '' N ⊆ (π/2, π]`, N ≠ A; T₀ = 0: N = U ∩ A clopen in connected A, so N = A | true, also at T₀ = 0 |
| 2.1 orbits and equilibria | `F = 3x^(2/3)`, `φ = (x^(1/3)+t)³`; `F = −x`; rotation | `∂ₜφ = 3(x^(1/3)+t)² = F(φ)`, `φ t 0 = t³ ≠ 0`; `−x`: no period; rotation: minimal period 2π | Checks true |
| 2.1 closed orbits | Tau Ceti ClosedOrbit.lean 216, 344, 373, 415 | `exists_apply_ne` ⇔ `F y ≠ 0`; `IsPrimitive := period = minimalPeriod`; `ext` by support and period | conversion sound |
| 2.2 flow box | constant `F = e`, `ℓ e = 1` | `ℓ(y + t e − p) = ℓ(y − p) + t`, zero at `τ = −ℓ(y − p)`; `ℓ(y − p) > 0` gives `τ < 0` | signs agree |
| 2.3 confined solution | `F = x²`, K = [−1, 0], `γ = −1/(1+t)` | `γ' = (1+t)⁻² = γ²`, γ(0) = −1, γ ∈ [−1, 0), ω = {0}; pin: `uIcc 0 t ⊆ s` suffices for uniqueness | holds |
| 3.1 Jordan curve theorem in a plane (four Lean theorems) | unit circle; ∂[0,1]² sup norm, p = (1/2, 0), r = 1/2 | ball = (0,1) × (−1/2, 1/2), `J ∩ ball` = bottom edge; (1/2, ±1/4) opposite sides; ℂ form `(v (z − p)).im` at LocalSeparation.lean 241 | holds |
| 3.1 `inside`, `outside` | `filledHull` at FilledHull.lean 99; points of J | `x ∈ J`: component in `Jᶜ` empty, bounded, so `J ⊆ filledHull J`; inside excludes J, outside = unbounded component | intended objects |
| 4.1 transversal (`Transversal`, `exists_transversal_mem`) | rotation, p = 1, e = 1, ℓ = Im; finrank 1 | `ℓ(F(1+s)) = 1 + s` > 0 iff s > −1; s = −3/2 gives −1/2; finrank 1: `ker ℓ = 0`, no direction | (−1, ∞) valid; `hP` needed |
| 4.2 arc and segment | `ṙ = r(1−r)/(1+r²)`, θ̇ = 1, x = 1/2 | small θ > 0: arc radius ≈ x₁, points of radius in (x₁, x₂) outside; θ near 2π: radius ≈ x₂, inside | Γ₊ outside, Γ₋ ∋ 0; Check true |
| 4.3 monotonicity (`crossing_monotone`) | rotation; spiral from 1/2; consecutive equal crossings | rotation: s₁ = s₂ = s₃; spiral: strictly increasing to 1; equal consecutive ⇒ period t₂ − t₁, all crossings at t₁ + kπ | three alternatives exhaustive |
| 4.3 `subsingleton_omegaLimit_inter`, two sides of a periodic orbit | spiral; flow box `(−ε, ε) × D` minus `(−ε, ε) × {y}` | ω ∩ Σ = {1}; box minus orbit segment has 2 pieces, both sides meet the box | holds without boundedness |
| 5.1 (three Lean forms) | `(i + (1−r)/(1+r²)) z`; `−z`; constant field | ω = unit circle, T = 2π, `F ≠ 0` there; `−z`: ω = {0}; constant: forward orbit unbounded, ω = ∅ | holds; hypotheses needed |
| 5.2 trichotomy (`omegaLimit_trichotomy`, C01) | `((1−r)³ + i(1−r)) z/(1+r⁴)`; single equilibrium | `dθ/dr = 1/(r(1−r)²)` not integrable at 1, ω = circle of equilibria: README (iii) fails, Lean (iii) holds vacuously | true; Lean (iii) weaker |
| 5.2 uniqueness (`orbit_eq_of_mem_unstableSet_inter_stableSet`) | route steps 1–4; Teschl's field, α = 1/4 | five arcs meet only at y₁, z₁, z₂, y₂, x₊; x₋ in N₋ of both segments; parabola `ẋ = 1 − x² > 0`, base `ẋ = (x²−1)(1−x/2) < 0` | holds without finiteness |
| 5.3 every point periodic (`exists_period_of_…`) | `ṙ = r(1−r)(2−r)/(1+r³)` on 1 ≤ r ≤ 2; route | ṙ < 0 on (1, 2); N = {r ≤ 3/2} traps; route: T₀ = t₂ − t₁ + 1, U = Γ₊, yet `φ t r ∈ Γ₋` for t < t₁ | holds; Check true |
| 5.3 dichotomy (`eq_orbit_or_exists_two_sided`) | rotation, annulus 1 ≤ ‖z‖ ≤ 2 | J radius 3/2; a = 1 ∈ filledHull J \ J; b = 2 ∉ filledHull J | second alternative holds |
| 5.4 (`exists_eq_zero_mem_inside`, `exists_eq_zero_of_filledHull_eq`) | spiral; closed disc under rotation; annulus 1/2 ≤ r ≤ 2 | inside unit circle ∋ 0, `F 0 = 0`; filledHull(disc) = disc ∋ 0; annulus: 0 inside J, not in K | holds |
| 5.5 (`exists_periodic_isIntegralCurve_range_eq`) | `(i + 1 − ‖z‖²) z`; `(y, −x)/(x² + y²)` on P \ {0} | `η = e^(it)`, `η' = i e^(it) = F(η)`; second: speed 1/r tangent to circle, Ω that circle, K ⊆ S | holds; Checks true |
| 5.5 (`setOf_mapClusterPt_trichotomy`) | Teschl's field, α = 1/4, `H = (y+1)(y−1+2x²)/2` | zeros (0,0), (±1,−1), (2,−1); `Ḣ = −4α x² H ≥ 0` inside, H rises from −1/2 to 0; Ω = boundary | third alternative; holds |

- Source locators checked against the text: 2 of 16 (FengWangWu2017 §2, p. 6, lines 229–236; proof of Theorem 5.1, lines 685–699; arXiv v1). Not readable: 12 Teschl sites, 2 Smith sites.
- Library declarations opened at the pins: 28 in Mathlib (among them Dynamics/Flow.lean, Dynamics/OmegaLimit.lean, Analysis/ODE/{Basic, ExistUnique, Gronwall}, Topology/Algebra/MetricSpace/Lipschitz.lean, Analysis/Normed/Module/FiniteDimension.lean) and 43 in Tau Ceti; every cited name exists in the module the contracts give, and no Tau Ceti file states a target of this roadmap (searched Dynamics/Flow/*, Topology/OmegaLimit.lean, the Jordan curve files, by object).
- Cross-roadmap citations resolved: ConformalMapping §5.3 (Completed), PopulationDynamics 2.1 (README line 264) and its scope sentence (line 704), LyapunovStabilityOfODEs 2.2 at its open head (lines 213–222). ConesOfRankKAndMonotoneFlows cites 1.1, 1.2, 2.1, 2.3, 3.1, 5.3, 5.5 here; each holds what it assumes.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 21 `sorry` warnings and nothing else. Elaborated types of all 26 declarations compared with the README: `hP`, `hF`, `hφ` and `[FiniteDimensional ℝ P]` are present in every Layer 4–5 theorem; `Transversal` and `Transversal.carrier` lack only `[FiniteDimensional ℝ P]`, which they do not use. Nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) on a copy: 0 of 21 theorems close.
- Headline theorems (5.1 with 5.5, 5.2 with 5.5 and the uniqueness, 5.4, 5.3 with 1.2): all stated; none is named as not statable and none needs to be.
- Ownership against open pull requests was checked through the roadmap index (297 heads).

Overlap check: read ConesOfRankKAndMonotoneFlows, LyapunovStabilityOfODEs, EvolutionaryGameTheory, ConformalMapping, PlanarTopology (open); Isoperimetry, PopulationDynamics, MathematicalBilliards (main). The ω-limit set of a bounded forward solution: owner this roadmap (1.1, 2.3), LyapunovStabilityOfODEs 2.2 to cite it (D01). `inside` and `outside` of a Jordan curve: owner this roadmap; PlanarTopology, which may not be cited as a supplier, defines them for ℂ with the same bodies (for the human reviewers). ConesOfRankKAndMonotoneFlows only consumes; the others share nothing.

Source independence: 6 passages compared with 1 source (FengWangWu2017: the chain definition of 1.2 and its Lean docstring, the parenthesis of 1.2, the two bullets of 5.3, the summary's chain-transitive bullet), none shared beyond forced terms; largest share Teschl2012, 12 of 16 locators; contents not compared: Teschl's text and table of contents could not be read. Layers 1 and 3 have no counterpart chapter in the source cited most; the order 4.3 → 5.1 → 5.2 → 5.4 is forced by the *Needs* lines (5.1 needs 4.3, 5.2 and 5.4 need 5.1).

Research link: 1.2 and 5.3 are the planar input that Feng–Wang–Wu (2017, proof of Theorem 5.1) use, after Smith (1995), for the Poincaré–Bendixson theorem of semiflows monotone with respect to cones of rank 2; ConesOfRankKAndMonotoneFlows applies them. Rests on README 1.2, 5.3 and FengWangWu2017 lines 685–699.

## Not verifiable

- Teschl2012, all 12 locator sites (1.1, 2.2, 4.1, 4.2, 4.3, 5.1, 5.2, 5.4, 5.5): the sources service found no legal copy; the AMS page is on an unclassified host and the address of the copy on the author's page names only a given name.
- Smith1995 (Chapter 3, Theorem 4.1; the appendix on chain recurrence; cited in 1.2 and 5.3 through Feng–Wang–Wu): a paywalled AMS monograph.
- The published version of Feng–Wang–Wu (SIAM J. Math. Anal. 49, 2017): only arXiv v1 was read; the README says its numbering is the one cited.

Automatic checks set aside as false positives: the citation resolver lists the module path `TauCeti.AlgebraicTopology.Singular.BrouwerFixedPoint` as a name found nowhere, but the module exists at the pin; it lists `Transversal.crossing_monotone` and `Transversal.subsingleton_omegaLimit_inter` as found nowhere, but both are declared in this roadmap's `Suggested.lean`; the signature lister reports `hP`, `hF`, `hφ` as dropped from 13 declarations, but they are present as unnamed hypotheses in every elaborated type.

## Source issues

- none

## For the human reviewers

- Not tested: Teschl2012 has 12 of the 16 locator sites (README lines 126–813); its text and table of contents could not be read, so its locators, the wording and the arrangement were not compared with it.
- Licence: Smith1995 is paywalled and cited at two places only through Feng–Wang–Wu (README lines 190, 724); it could be recorded as uncertified.
- Ownership: PlanarTopology, which may not be cited as a supplier, defines `inside` and `outside` of a Jordan curve in ℂ with the same bodies as 3.1 here (its README lines 451–456); the description asks for an owner to be agreed.
- Ownership: LyapunovStabilityOfODEs 2.2 at its open head (README lines 213–222) still states the ω-limit set of a bounded solution without citing 1.1 and 2.3 here; the settlement lies in that roadmap.
