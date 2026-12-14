# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #6303 at ca3a4ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 308 changed lines since `c5d46a6`. Every statement and Check of the sixteen new sections (§6.9, §§7.8–7.12, §§8.8–8.15) was recomputed, as were the rewritten sentences of §§6.3, 7.1, 7.2 and 10.1, the new supplier citations and the library names; none is false, so the change is accepted with no finding. There are five small corrections, none blocking: two about the description, one *Needs:* line, the missing source locators of the new theorem sections, and one about untouched text. Nothing is left for the human reviewers.

## C01 — The description does not say that this roadmap gains two supplier roadmaps

A reader of the description cannot tell that HyperbolicDynamicsAndThermodynamicFormalism now depends on ComplexManifolds and PoincareBendixson. The README adds a contract for each (`### From TauCetiRoadmap.ComplexManifolds — §§1.1–1.2`, line 1303, and `### From TauCetiRoadmap.PoincareBendixson — §2.9`, line 1307), and §§8.13 and 8.15 list them in their *Needs:* lines. The description's bullet for this roadmap covers only §6.3, §10.1 and the Layer 7 introduction. Its Bookkeeping bullet says only that supplier contracts "name the new sections". Adding a supplier is a change the description must state. Append to that bullet: "It gains two suppliers: ComplexManifolds §§1.1–1.2 (realification, for §8.15) and PoincareBendixson §2.9 (sinks, for §8.13), each with a contract."

## C02 — The description misdescribes the new sections of this roadmap in two places

Under "Not included, and open points", the list of "Targets that definitions rely on" names only §8.14 and §8.15 for this roadmap. Two more targets are missing from it:
- The global stable manifold theorem of §8.8 is a target that §§8.11 and 8.12 rely on: they define transverse intersections of W^u and W^s as immersed manifolds.
- The persistence item of §8.10 is a target as well: the robust cycles of §8.12 are defined through the continuations it provides.

The opening paragraph also says that each new section "gives sanity checks". §8.14 (line 874) has no Checks.

The smallest repair:
- Add "§8.8 (global stable and unstable manifolds) and §8.10 (persistence of hyperbolic periodic points)" to that list.
- Write "each new definition gives sanity checks". Alternatively, note that the theorem section §8.14 has none.

## C03 — §8.10 cites PoincareBendixson §2.7 for the maximal invariant set, but neither its *Needs:* line nor the contract lists that section

In §8.10 (line 810), Λ_U(f') is introduced as the maximal invariant set of U "(PoincareBendixson §2.7)". The *Needs:* line (line 824) does not name PoincareBendixson. The contract heading (line 1307) names §2.9 only. Two consequences follow:
- The section that defines the object is not scheduled before §8.10.
- An implementer who reads only the *Needs:* line would define the set a second time instead of reusing PoincareBendixson's `maximalInvariantSet`.

PoincareBendixson §2.7 (line 554 of that README) defines the same set through ℤ-indexed orbits. The smallest repair is to add "PoincareBendixson §2.7" to the *Needs:* line of §8.10, make the contract heading "§§2.7, 2.9", and add one sentence on §2.7 to the contract.

## C04 — The new theorem sections carry no source locator

§8.8 (global stable and unstable manifolds, line 763), §8.14 (strong stable manifolds, line 874), §8.15 (complex structure of stable manifolds, line 887) and the persistence item of §8.10 (line 817) give routes but cite no source. Older theorem sections of this README cite a source, for example §8.6. Without a locator, a reader cannot compare these statements, and their hypotheses, with the literature. The description itself says that one clause of §8.14 was checked only in outline. Either cite the text whose statement each section follows, at a theorem or a printed page, or say in one sentence that the route is the roadmap's own.

## C05 — Untouched text: the README cites sources by line numbers of a text extraction

Throughout `TauCetiRoadmap/HyperbolicDynamicsAndThermodynamicFormalism/README.md`, locators are line numbers of a plain-text extraction rather than theorem, section or printed-page numbers. One example is §6.3, line 308: "(BowenPeriodicPoints1971, lines 71–72 and 105–106)". The References entries give their locators in the same form. A reader holding the published paper cannot resolve these locators: the two cited places are the definitions of W^s and W^u at the start of Bowen's Section 2 and his Definition (2.6), on printed pages 378–379. This pull request rewrote some of the lines that carry such locators, but left the locators unchanged and relies on none of them. For a separate pull request: replace each one with the theorem, section or printed-page number it points to.

## Verified sound

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §6.9 stable sets, rate sets, backward orbits | diag(2, 1/2) on ℝ²; x/(1 + x) on [0, ∞); doubling map of ℝ/ℤ | W^s_(<c)(0) is the axis exactly for c > log(1/2); W^s ≠ W^s_exp without hyperbolicity; W^u(0̂) = ℝ/ℤ | f^n(x, y) = (2^n x, 2^(−n) y); T^n x = x/(1 + nx), subexponential; W^s(0) dyadics; backward orbit ỹ/2^n → 0 | holds |
| §7.8 continuous invariant splittings | diag(2, 1/2) at 0; rotation flow of angle 2πt at 0 | only the axes; no flow-invariant pair of lines | invariant lines are eigenlines; g^(1/4) maps each line to its orthogonal | holds |
| §7.9 uniform contraction | Jordan J = (1/2 1; 0 1/2); field (−2x, 0) | C = 1 not always possible; first axis contracting with C = 1, κ = 2 | ‖J‖ = (1 + √2)/2 ≈ 1.207, ‖J²‖ ≈ 1.059, ‖J³‖ ≈ 0.770; (2n + 1)2^(−n) ≤ (9/4)(3/4)^n, maximum ratio 20/9 at n = 2 | holds |
| §7.10 dominated splittings | diag(2, 3); diag(1/4, 1/2); diag(1, 3, 1/3) | domination without contraction; the inverse of the restriction, not the reciprocal norm | products (2/3)^n, (1/2)^n; ‖(Df^n\|F)⁻¹‖ = 3^n, not dominated, while 1 · ‖Df^n\|F‖⁻¹ = 3^(−n) | holds |
| §7.11 cone fields | A = diag(1/2, 2), γ = 1; adapted metric with λ′ = 1/2 | C_γ into C_(γ/4); expansion √(17/8); expansion bound μ | ‖Av‖² = v₁²/4 + 4v₂² ≥ (17/8)‖v‖² at \|v₁\| = \|v₂\|; μ = (λ′⁻¹ − λ′γ)/(1 + γ) = 3/4 at γ = 1, exceeds 1 iff γ < 2/3 | holds |
| §7.12 partially hyperbolic sets | cat × identity on 𝕋³; diag(1/4, 1/2, 2); cat × Möbius h | constants ordered; contraction and expansion without domination | 0.382 < 1/2 < 9/10 < 1 < 11/10 < 2 < 2.618; 1/4 < 3/10 < 2/5 < 1/2 < 3/5 < 3/2 < 2; h′(−1) = 3, h′(1) = 1/3 | holds |
| §8.8 global stable manifolds | cat map on 𝕋²; constant-roof suspensions of A and −A | W^s(0) injectively immersed, dense, not embedded; W^s(γ) a cylinder or a Möbius band | stable direction (1, −(1 + √5)/2), irrational slope; eigenvalue −(3 − √5)/2 < 0 reverses the line; torus relation (t + 1, y) ∼ (t, g^T y) | holds |
| §8.9 strong stable sets | diag(1/4, 1/2, 2); two origins with diag(1/10, 1/5), diag(1/3, 2); exchange of two copies of ℝ³ | strict inequality needed; no uniform threshold; block length matters | (4^(−jN)a² + b²)^(1/2) → \|b\|; products 2^(−n), 6^(−n), log(1/3) > log(1/5); D(f²) = diag(9/100, 9/50, 9/50), η = 1/2 | holds |
| §8.10 continuations and persistence | g_b(x) = 2x + b, U = (−1, 1); rescaled flow g(at); uniqueness for ε < m/2 | a \|b\|-continuation iff \|b\| < 1; orbit equivalence, not conjugacy | g_b^n x = −b + 2^n(x + b); period T/a; d(f^j p, p) ≤ 2ε < m; contraction constant 1/2; continuity bound 2κ | holds |
| §8.11 homoclinic relation | cat map periodic points; time-one map of x′ = sin x, y′ = −y | equal stable dimensions; one-way intersection | det(A² − I) = −5; derivatives diag(e, 1/e), diag(1/e, 1/e); W^u = (−π, π) × {0} meets W^s = (0, 2π) × ℝ | holds |
| §8.12 heterodimensional cycles | a sink O₂; saddle (0, 0) with sink (π, 0); saddle–sink union of §7.4 | no sink or source in a cycle; the index needs transitivity | W^u(O₂) = O₂; W^u((π, 0)) ∩ W^s((0, 0)) = ∅; dim E^s is 1 and 2 | holds |
| §8.13 hyperbolic sinks | x/2 + x²; x − x³ on (−1, 1); Jordan J; holomorphic multiplier | basin (−1, 1/2); a topological sink that is not hyperbolic; independent of the point of O | T′(1/2) = 3/2, T(−1) = 1/2, minimum −1/16; max \|x − x³\| = 2/(3√3); 1/T(x)² = 1/x² + 2 + O(x²) | holds |
| §8.14 strong stable manifolds (no Checks) | diag(1/4, 1/2, 2) of §8.9; cat suspension of §8.9 | W^ss = W^s_(<c′) under the gap, immersed of dimension dim E | first axis, dimension 1 = dim E; stable line at fixed height; E = E^s recovers §8.8 | holds |
| §8.15 holomorphic stable manifolds | f(z, w) = (z/2, 2w + z²); the real map 2 Re z + (i/2) Im z | W^s a complex curve; E^s complex only for holomorphic f | inverse (a, (b − 4a²)/2); u = w + (4/7)z² has u_(n+1) = 2u_n; real map: E^s = iℝ, not complex | holds |
| Rewritten §§6.3, 10.1, 7.1–7.2, Layer 7 introduction | old and new formulas side by side | the same sets and estimates | §6.3 W^u(p) and §10.1 {y : d(g^t y, Λ) → 0} unchanged; §7.9 with E = E^s, E^u gives §7.1 estimates | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.13 | PoincareBendixson §2.9 | yes, added by this pull request | yes | `IsTopologicalSink` defined there |
| §8.13 Check | ArithmeticDynamics §2.23a | yes, added by this pull request | yes | used only in a Check; Scope says not consumed |
| §8.15 | ComplexManifolds §§1.1–1.2 | yes, on main | yes | realification, derivative with restricted scalars |
| §8.10 statement | PoincareBendixson §2.7 | yes, added by this pull request | yes | not in *Needs:* (C03) |
| Downstream consumers | SubadditiveAndMultiplicativeErgodicTheorems §5.7 | yes | consumes §§7.8, 7.12, 8.9 | partition and gap with c = 0 provided by §8.9 |
| §6.3 changed line | ClassicalErgodicTheory §5.2 | yes, on main | yes | citation unchanged |

- Previous review: no finding and no open small correction to account for.
- Source locators checked against the text: 2 in changed lines (Smale1967 lines 381–473; BowenPeriodicPoints1971 lines 71–72, 105–106). The change adds no new locator.
- Library declarations opened at the pins:
  - Tau Ceti: `Flow.stableSet` (Dynamics/Flow/Stable.lean:78), `TauCeti.SmoothMappingTorus` (Geometry/Manifold/Instances/MappingTorus.lean:289), `Diffeomorph.weakWhitneyTopology` (Geometry/Diffeomorphism/Topology.lean:91), `DifferentiableOn.contDiffOn_of_finiteDimensional` (Analysis/Complex/CauchyIntegralPolydisc.lean:414), `Flow.minimalPeriod` (Dynamics/Flow/ClosedOrbit.lean:204).
  - Mathlib: `Manifold.IsImmersion` (Geometry/Manifold/Immersion.lean:802), `Manifold.IsSmoothEmbedding` (Geometry/Manifold/SmoothEmbedding.lean:70), `spectrum.pow_norm_pow_one_div_tendsto_nhds_spectralRadius` (Analysis/Normed/Algebra/GelfandFormula.lean:139), `Matrix.charpoly_mul_comm` (LinearAlgebra/Matrix/Charpoly/Basic.lean:290), `Relation.EqvGen` (Logic/Relation.lean:405), `Metric.infDist` (Topology/MetricSpace/HausdorffDistance.lean:466).
- Cross-roadmap citations resolved: 6 (table above); none missing.
- Automatic checks: all pass; the dependency check reports `depcheck: 24 roadmaps, 104 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by this pull request) gives 16 `sorry` warnings and no error.
- No whole-layer or range citation pulls a new section into an existing section's needs.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, HolderMapsBetweenManifolds, RiemannianGeometry and HartmanGrobmanTheorem.
  - The stable set of a rest point is Tau Ceti `Flow.stableSet` (cited).
  - The homoclinic set of a toral automorphism is owned by PeriodicPointsOfHyperbolicToralAutomorphisms; it is a different object from §8.11's relation.
  - §§7.8, 7.12 and 8.9 are owned here and imported by SubadditiveAndMultiplicativeErgodicTheorems.
  - Nothing else is shared.
- Source independence: changed passages only. Five passages were compared with four sources (BowenPeriodicPoints1971, BCS2022, ClimenhagaPesin2016, Smale1967), and no wording is shared. The source cited most is BowenRuelle1975, with 48 of 153 mentions. The arrangement was not compared, because no layer is added, removed or reordered. KatokHasselblatt1995 cannot be read.
- Research link: §8.11's homoclinic relation is the relation through which Buzzi, Crovisier and Sarig (2022) organise measures of maximal entropy of surface diffeomorphisms (BCS2022 lines 89–95). §§2.1 and 10.3 are the objects of Tsujii and Zhang (2023). This rests on the README's Downstream consumers and BCS2022.

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are settled as uncertified and were not read.
- The description's statements about its own checking process, such as second readings and checks done "in outline", have nothing in the pull request to compare against.

## Source issues

- none

## For the human reviewers

- none
