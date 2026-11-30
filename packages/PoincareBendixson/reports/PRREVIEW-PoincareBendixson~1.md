# Review of PoincareBendixson (pull request #3293 at dbd41fc)

**Verdict:** needs changes

**Summary.** Changes are needed for one ownership finding. LyapunovStabilityOfODEs 2.2 already claims the ω-limit set of a bounded forward solution of an ODE. That is the C¹ special case of what 1.1 and 2.3 here own, and this roadmap's Scope says that special case is "taken from here". On the mathematics: every statement, Check and route tested holds, including all Lean signatures, and none of them is padding. There are four small corrections (library facts restated without citation, a generality mismatch in the uniqueness theorem, an unstated variant of a headline, and two sentences of the description) and one format note. Teschl's book, which has 12 of the 16 locator sites, could not be read through a legal channel, so its locators and the wording and arrangement checks against it are left to a human.

## R01 (P2) — The ω-limit set of a bounded forward solution has two owners: this roadmap (1.1, 2.3) and LyapunovStabilityOfODEs 2.2

As it stands, two roadmaps plan the same theorems. They are the nonemptiness, compactness and attraction of the ω-limit set of a forward solution confined to a compact set, and the fact that every point of it lies on a complete solution inside it. Neither roadmap cites the other. The Scope and ownership paragraph here (README lines 795–801) claims the general statement and says that statements "for narrower classes of fields, such as continuously differentiable fields on the whole space, are special cases of 1.1 and 2.3 and are taken from here". At the head of the open pull request #2748, the LyapunovStabilityOfODEs README states that special case itself and marks it "Proved here, after Teschl" (TauCetiRoadmap/LyapunovStabilityOfODEs/README.md, 2.2, lines 213–250). The case is: a C¹ field on a finite-dimensional space and a bounded forward solution γ. The statement: Ω is nonempty and compact, γ is eventually in every ε-thickening of Ω, and `Ω ⊆ completeOrbitSet f Ω`. Its Scope (lines 561–565) lists "the invariance of the ω-limit set of a bounded forward solution" among the things it owns, and it does not mention PoincareBendixson. So the sentence here describes a citation that the other roadmap does not make.

The smallest change on this side is to name LyapunovStabilityOfODEs 2.2 in that paragraph and record the owner agreed with its author. This roadmap needs the general form (a field locally Lipschitz on a set `S`, for 5.5 and for ConesOfRankKAndMonotoneFlows), so the natural settlement is that this roadmap owns it and LyapunovStabilityOfODEs 2.2 cites 1.1 and 2.3, coming after this roadmap in the merge order. The pull request description should say the same in place of "also uses limit sets".

## C01 — Parts of 1.1 and 2.1 are pinned library theorems, restated as "Proved here" without citation

The Scope says that this roadmap owns limit-set theory "beyond what Mathlib's `omegaLimit` file contains" (lines 787–788), but 1.1 asks for several facts that the file has. Mathlib/Dynamics/OmegaLimit.lean has `nonempty_omegaLimit_of_isCompact_absorbing` (line 275) and `eventually_mapsTo_of_isCompact_absorbing_of_isOpen_of_omegaLimit_subset` (line 254). For every time monoid, these are the nonemptiness and the attraction clause of the third bullet of 1.1. For flows, `Flow.omegaLimit_image_eq` (line 333) and `Flow.omegaLimit_omegaLimit` (line 339) give `ω(φ s x) = ω(x)` and `ω(y) ⊆ ω(x)`. Tau Ceti has three more:

- `Flow.fixed_of_mem_stableSet` (TauCeti/Dynamics/Flow/Stable.lean:123): a forward limit of a real flow is fixed (1.1, fourth bullet).
- `Flow.eq_of_mem_stableSet_of_periodic` (line 292): a point with a forward limit is not periodic (half-orbit bullet of 2.1).
- `Flow.orbit_injective_of_mem_stableSet_of_ne` (line 319): the orbit of such a point is injectively parametrized (same bullet).

No target is wholly in the libraries. Would you name these in the routes, the *Needs* lines and the supplier contracts? The semiflow forms stay as targets, since the two Mathlib lemmas for flows need a group of times.

## C02 — The uniqueness of connecting orbits is narrower in the README than in `Suggested.lean`

README 5.2 (line 623) states the uniqueness "In case (iii)", that is, with finitely many equilibria in `ω(x)`. `orbit_eq_of_mem_unstableSet_inter_stableSet` (Suggested.lean, lines 229–234) has no finiteness hypothesis. Both are true. The route of steps 1–4 uses only that `x` is neither an equilibrium nor periodic, and that follows from `p ≠ q`. If `x` were an equilibrium, `ω(x) = {x}` would force `p = q`. If `x` were periodic, `y₁` would be a periodic point with a forward limit, hence that limit (`Flow.eq_of_mem_stableSet_of_periodic`), and again `p = q`. Would you drop "In case (iii)" and state the bullet for any bounded forward orbit, so that the README has the Lean's generality?

## C03 — The subset form of the generalized theorem is statable but neither stated nor named in `Suggested.lean`

The summary's second headline is stated "Under the same hypotheses" as the first, which include a field defined only on a set. README 5.5, second bullet, states that form. `Suggested.lean` states the first headline in both forms (`omegaLimit_eq_orbit_of_forall_ne_zero` and `exists_periodic_isIntegralCurve_range_eq`), but the second only for flows (`omegaLimit_trichotomy`). Its docstring does not say why. Either state the 5.5 trichotomy, in the shape of `exists_periodic_isIntegralCurve_range_eq`, or say in the module docstring that the forms for a field on a set follow from 2.3 and are not restated.

## C04 — Two sentences of the pull request description do not match the head

"Layer 1, limit sets and chain transitivity: the topological dynamics of ω-limit sets for a flow on a topological space": the head works on metric spaces (README lines 50 and 112, `[MetricSpace X]` in the Lean), and internal chain transitivity needs the metric. Suggested: "for flows and semiflows on a metric space".

"Layer 5, the Poincaré–Bendixson theorems, following Teschl": parts of 5.3 and 5.4 are not Teschl's, and 5.5 cites no source. 5.3 is the step that Feng–Wang–Wu take from Smith's monograph, and 5.4 is proved "by a different route" (line 721). A layer is also not described as following a source. Suggested: "Layer 5, the Poincaré–Bendixson theorem and its generalization, chain transitive sets, and equilibria inside periodic orbits".

## N01 — Most `Suggested.lean` theorems are not named in the README

21 of the 25 declarations (for example `omegaLimit_trichotomy` and `Transversal.crossing_monotone`) appear nowhere in the README. README 3.1 calls the sides `TauCeti.IsJordanCurve.inside` and `outside`, while the Lean declares `inside` and `outside` in the roadmap's namespace. The docstrings' section numbers let a reader match them, but naming each declaration in its README item would make the link direct.

## Questions for the author

- From which edition were the Teschl theorem numbers and pages read? The README cites the AMS edition (GSM 140, 2012, pp. 193–226). The free version on the author's page may number differently, and neither could be read through the legal channels available to this review.
- Does Teschl's Lemma 7.15 assume finitely many fixed points in `ω(x)`? This bears on C02, and the same obstacle stopped me from checking it.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 ω-limit set compact, connected, invariant (`omegaLimit_isCompact_isConnected`) | `x + t` on ℝ; `x e^(−t)`; rotation of ℂ | `x+t`: forward orbit in no compact set, ω = ∅; `x e^(−t)`: ω = {0}, `φ t '' {0} = {0}`; rotation: ω = circle radius ‖z‖ | holds; compactness needed |
| 1.1 compact limit set forces bounded curve | ℓ² polygon through 0, e₁, 0, 2e₂, … | cluster set {0} (eₙ → 0 weakly); image unbounded; proper space: shell `dist(·, Ω) = 1` compact | holds; Check true |
| 1.1 library parts (C01) | Mathlib OmegaLimit.lean 254, 275, 333, 339 | attraction and nonemptiness for any time monoid; image and ω(ω) lemmas need `AddCommGroup τ` | cite; semiflow forms stay |
| 1.2 ICT of ω(x) (`isInternallyChainTransitive_omegaLimit`) | periodic orbit; FengWangWu2017 lines 229–236 | one step `a → b` in time ≥ T; route bound `ε/3 + δ < ε` with `δ < ε/3`; FWW state only `a = b` | holds; locator as stated |
| 1.2 no trapping (`eq_of_…_of_trapping`) | `sin x` on [0, π], N = [π/2, π]; T₀ = 0 | `φ t '' N ⊆ (π/2, π]`, N ≠ A so A not ICT; T₀ = 0: N = U ∩ A clopen in connected A ⇒ N = A | true, also at T₀ = 0 |
| 1.2 annulus Check | rotation, 1 ≤ ‖z‖ ≤ 2 | radial jumps < ε after rotations of time ≥ T join any two radii | ICT; Check true |
| 2.1 equilibria need Lipschitz | `F = 3x^(2/3)`, `φ = (x^(1/3) + t)³` | `∂ₜφ = 3(x^(1/3)+t)² = F(φ)`; `F 0 = 0`, `φ t 0 = t³ ≠ 0` | Check true |
| 2.1 half orbits as arcs (C01) | `F = −x`, y = 1 | `{e^(−t) : t ≥ 0} ∪ {0} = [0, 1]`, injective path; 0 fixed | holds |
| 2.1 closed orbits | Tau Ceti ClosedOrbit.lean 216–420 | `PeriodicTrajectory` needs `∃ t, φ t y ≠ y` ⇔ `F y ≠ 0`; `ClosedOrbit.ext` by support and period | conversion sound |
| 2.2 flow box | constant `F = e`, `ℓ e = 1` | `ℓ(y + t e − p) = ℓ(y−p) + t = 0` ⇒ `τ y = −ℓ(y−p)`; `ℓ(y−p) > 0` ⇒ `τ < 0` | signs agree |
| 2.3 confined solution (R01) | `F = x²`, K = [−1, 0], `γ = −1/(1+t)` | `γ' = (1+t)^(−2) = γ²`; γ ∈ [−1, 0); ω = {0}; G Lipschitz equal to F on K | holds |
| 3.1 JCT in a plane (four Lean theorems) | unit circle in ℂ; ∂[0,1]² sup norm, p = (1/2, 0), ℓ = y, r = 1/2 | inside open disc, outside ‖z‖ > 1; `J ∩ ball = {y = 0}`; (1/2, ±1/4) on opposite sides | holds |
| 3.1 functionals on ℂ | `ℓ = a Re + b Im` | `v = b + a i`: `(v z).im = a Re z + b Im z` | claim true |
| 4.1 transversal (`Transversal`, `exists_transversal_mem`) | rotation, p = 1, e = 1, ℓ = Im | `ℓ(F(1+s)) = 1 + s`: > 0 iff s > −1; s = −1.5 gives −0.5 | (−1, ∞) valid, (−2, ∞) not |
| 4.2 arc and segment | `ṙ = r(1−r)/(1+r²)`, θ̇ = 1, x = 1/2 | above (x₁, x₂) the arc has radius ≈ x₁ ⇒ outside = Γ₊; below ≈ x₂ ⇒ inside = Γ₋ ∋ 0 | Check true |
| 4.3 monotonicity (`crossing_monotone`) | rotation; spiral from 1/2 | rotation s₁ = s₂ = s₃; spiral sₙ strictly increasing to 1 | alternatives exhaustive |
| 4.3 subsingleton (`subsingleton_omegaLimit_inter`) | spiral, positive axis | ω ∩ Σ = {1}; a monotone sequence has at most one limit point | holds without boundedness |
| 5.1 PB (three Lean forms) | `(i + (1−r)/(1+r²))z`; `−z`; constant field | ω(z) = unit circle, T = 2π, F ≠ 0 on it; `−z`: ω = {0}, hypothesis fails; constant: orbit unbounded | holds; hypotheses needed |
| 5.2 trichotomy (`omegaLimit_trichotomy`) | `((1−r)³ + i(1−r))z/(1+r⁴)` | `ṙ = r(1−r)³/(1+r⁴)`, `θ̇ = (1−r)/(1+r⁴)`, `dθ/dr = 1/(r(1−r)²)` not integrable; ω = circle of equilibria | finiteness needed; Check true |
| 5.2 uniqueness (C02) | Teschl's example, α = 1/4 | equilibria (0,0), (±1,−1), (2,−1); on the parabola `ẋ = 1 − x² > 0`; on the base `ẋ = (x²−1)(1−x/2) < 0` | one orbit each way; holds |
| 5.3 every point periodic (`exists_period_of_…`) | `ṙ = r(1−r)(2−r)/(1+r³)` on 1 ≤ r ≤ 2 | 1 < r < 2 ⇒ ṙ < 0; N = {1 ≤ r ≤ 3/2} traps, so A is not ICT | holds; Check true |
| 5.3 dichotomy (`eq_orbit_or_exists_two_sided`) | rotation, annulus 1 ≤ ‖z‖ ≤ 2 | J radius 3/2; a = 1 ∈ filledHull J \ J; b = 2 ∉ filledHull J | second alternative holds |
| 5.4 equilibrium inside (`exists_eq_zero_mem_inside`) | spiral; rotation | inside of unit circle ∋ 0, F 0 = 0; Brouwer at pin needs compact convex nonempty | holds |
| 5.4 filled set (`exists_eq_zero_of_filledHull_eq`) | closed disc, rotation | filledHull(disc) = disc; 0 ∈ K, F 0 = 0 | satisfiable, holds |
| 5.5 subset PB (`exists_periodic_isIntegralCurve_range_eq`) | `(i + 1 − ‖z‖²)z`, γ from z₀ | `η = e^(it)`: `η' = i e^(it) = F(η)`; for r > 1, `ṙ = r − r³` blows up backward | holds; Check true |
| 5.5 subset trichotomy (C03) | Teschl's example | via 2.3 with G = F polynomial on K; ω = boundary, case (iii) | holds; not in Lean |

- Source locators checked against the text: FengWangWu2017 §2, p. 6 (lines 229–236) and proof of Theorem 5.1 (lines 685–699), numbering of arXiv v1. Not readable: 12 Teschl sites and 2 Smith sites.
- Library declarations opened at the pins: 19 in Mathlib (Dynamics/Flow.lean, Dynamics/OmegaLimit.lean, Analysis/ODE/{Basic, ExistUnique, Gronwall}, Topology/Algebra/MetricSpace/Lipschitz, Analysis/Normed/Module/FiniteDimension, Topology/Algebra/Module/FiniteDimension) and 31 in Tau Ceti (Dynamics/Flow/{OfLipschitz, ClosedOrbit, Stable, ConnectingOrbit}, Topology/{OmegaLimit, FilledHull, JordanCurve/Basic, JordanCurve/Path}, Analysis/Normed/Module/FilledHull, Analysis/Complex/PlaneSeparation/{Inside, JordanCurve, LocalSeparation}, Analysis/Complex/Conformal/Jordan/Complement, AlgebraicTopology/Singular/BrouwerFixedPoint). Every cited name exists in the module the supplier contracts give.
- Cross-roadmap citations resolved: ConformalMapping §5.3 (Completed, README line 787), PopulationDynamics 2.1 (line 264) and its scope sentence on Poincaré–Bendixson (line 704). The consumer ConesOfRankKAndMonotoneFlows cites 1.1, 1.2, 2.1, 2.3, 3.1, 5.3 and 5.5 here, and each holds what it assumes.
- Automatic checks: all passed. Dependency check output: `depcheck: 47 roadmaps, 415 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on Suggested.lean gives 20 `sorry` warnings and nothing else. I compared the elaborated types of all 25 declarations with the README: `hP`, `hF` and `hφ` are present in every Layer 4–5 theorem. `Transversal` and `Transversal.carrier` lack `[FiniteDimensional ℝ P]`, which they do not use. Nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`) on a copy of the file: 0 of 20 theorems close.
- Ownership against open pull requests was checked through the roadmap index (299 heads), not through sibling checkouts.

Overlap check: read ConesOfRankKAndMonotoneFlows, LyapunovStabilityOfODEs, EvolutionaryGameTheory, PlanarTopology (open); ConformalMapping (Completed), PopulationDynamics, Isoperimetry, MathematicalBilliards (main). Shared objects:
- The ω-limit set of a bounded forward ODE solution: owned both here (1.1, 2.3) and by LyapunovStabilityOfODEs 2.2 (R01).
- `inside` and `outside` of a Jordan curve: PlanarTopology defines them for ℂ with the same bodies. The owner is this roadmap, since PlanarTopology may not be cited as a supplier.
- ConesOfRankKAndMonotoneFlows only consumes this roadmap. The other roadmaps share nothing with it.

Source independence: 6 passages compared with 1 source (FengWangWu2017: the chain definition of 1.2 and its docstring, the parenthesis of 1.2, the two bullets of 5.3, the summary's chain-transitive bullet); no wording shared beyond forced terms. Largest share Teschl2012, 12 of 16 locator sites. Contents not compared: Teschl's text and table of contents could not be read. The order 4.3 → 5.1 → 5.2 → 5.4 is forced by the *Needs* lines (5.1 needs 4.3, 5.2 needs 5.1, 5.4 needs 5.1).

Research link: 1.2 and 5.3 are the planar input that Feng–Wang–Wu (2017, proof of Theorem 5.1) use, after Smith (1995), for the Poincaré–Bendixson theorem of semiflows monotone with respect to rank-2 cones. This rests on README 1.2 and 5.3 and on FengWangWu2017 lines 685–699, and ConesOfRankKAndMonotoneFlows applies it.

## Not verifiable

- Teschl2012, all 12 locator sites (1.1, 2.2, 4.1, 4.2, 4.3, 5.1, 5.2, 5.4, 5.5): the sources service refused the author's page because its URL names only the given name, and the AMS landing page is on an unclassified host.
- Smith1995 (Chapter 3, Theorem 4.1; appendix on chain recurrence; cited in 1.2 and 5.3 through Feng–Wang–Wu): a paywalled AMS monograph.
- The published version of Feng–Wang–Wu (SIAM J. Math. Anal. 49, 2017): only arXiv v1 was read, and the README says its numbering is the one cited.

Automatic checks set aside as false positives: the citation resolver reports the module path `TauCeti.AlgebraicTopology.Singular.BrouwerFixedPoint` as a name found nowhere, but it is a module that exists at the pin. The signature lister reports `hP`, `hF` and `hφ` as dropped from 13 declarations, but they are present as unnamed hypotheses in every elaborated type.

## Source issues

- none

## For the human reviewers

- Not tested: Teschl2012 has 12 of the 16 locator sites. Its text and table of contents could not be read through the sources service, so wording and arrangement were not compared with it (README lines 122–776).
- Licence: Smith1995 is paywalled, cited at two places only through Feng–Wang–Wu; it could be recorded as uncertified.
- Ownership: PlanarTopology, which the project does not allow as a supplier, defines `inside` and `outside` of a Jordan curve in ℂ with the same bodies as 3.1 here (its README lines 451–456). The pull request description asks for an owner to be agreed.
