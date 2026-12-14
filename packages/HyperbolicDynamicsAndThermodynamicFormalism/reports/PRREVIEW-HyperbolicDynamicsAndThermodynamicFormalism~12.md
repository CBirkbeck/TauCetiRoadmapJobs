# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #6303 at ca3a4ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 308 changed lines since `c5d46a6`. Every definition, API item, route and Check of the fourteen new sections (§6.9, §§7.8–7.12, §§8.8–8.15) was recomputed, together with the rewritten sentences of §§6.3, 7.1, 7.2 and 10.1, the two new supplier contracts and every library name the new text cites; no statement is false and no layer or item of the README on `main` is removed, so the change is accepted with no finding. There are five small corrections, none blocking: two about the description, one about a *Needs:* line, one about the missing source locators of the new theorem sections, and one about untouched text. Nothing is left for the human reviewers.

## C01 — The description does not say that this roadmap gains two suppliers

A reader of the description cannot tell that HyperbolicDynamicsAndThermodynamicFormalism now depends on ComplexManifolds and PoincareBendixson. The README adds a contract for each (`### From TauCetiRoadmap.ComplexManifolds — §§1.1–1.2`, line 1303, and `### From TauCetiRoadmap.PoincareBendixson — §2.9`, line 1307), and the *Needs:* lines of §8.15 and §8.13 cite them. The description's bullet for this roadmap speaks only of §6.3, §10.1 and the Layer 7 introduction, and its Bookkeeping bullet says only that supplier contracts "name the new sections and their library material"; the corresponding change to MathematicalBilliards has a bullet of its own. Add to the bullet for this roadmap: "It gains two suppliers, each with a contract: ComplexManifolds §§1.1–1.2 (realification, for §8.15) and PoincareBendixson §2.9 (sinks, for §8.13)."

## C02 — The description's account of this roadmap's new sections is incomplete in two places

Under "Not included, and open points", the list "Targets that definitions rely on" names §8.14 and §8.15 for this roadmap. Two more theorems are stated as targets and relied on by definitions: the global stable manifold theorem of §8.8, on which §§8.11 and 8.12 rest (transverse intersection is defined through the immersions of §8.8), and the persistence item of §8.10, which gives the continuation of a periodic point. The opening paragraph also says that each new section "gives sanity checks"; §8.14 (line 874) has none.

The smallest repair: add "§8.8 (global stable and unstable manifolds) and §8.10 (persistence of a hyperbolic periodic point)" to that list, and write "each new definition gives sanity checks".

## C03 — §8.10 uses PoincareBendixson §2.7 in its statement, but neither its *Needs:* line nor the contract lists that section

§8.10 (line 808) introduces Λ_U(f') as "the maximal invariant set of U for f' (PoincareBendixson §2.7)". Its *Needs:* line (line 824) names no other roadmap, and the contract heading (line 1307) names §2.9 only. An implementer who schedules from the *Needs:* line would define the set again instead of using the `maximalInvariantSet` that PoincareBendixson §2.7 defines (through ℤ-indexed orbits in the set, which for a diffeomorphism is the set of §8.10). Add "PoincareBendixson §2.7" to the *Needs:* line of §8.10, make the contract heading "§§2.7, 2.9", and add one sentence on §2.7 to the contract.

## C04 — The new theorem sections cite no source

§8.8 (global stable and unstable manifolds, line 763), §8.14 (strong stable manifolds, line 874), §8.15 (complex structure of stable manifolds, line 887) and the persistence item of §8.10 (line 817) each give a route but no locator, whereas the older theorem sections of this README each cite one (§8.2 and §8.6, for example). The routes do derive the statements from §§8.1–8.3, and I found no step that fails, but a reader cannot compare the hypotheses with the literature: in particular the continuity clause of the third item of §8.14, which the description says was checked only in outline. Either cite the text whose statement each section follows, by theorem number or printed page, or say in one sentence in each section that the statement is derived here from the sections its *Needs:* line cites.

## C05 — Untouched text: `TauCetiRoadmap/HyperbolicDynamicsAndThermodynamicFormalism/README.md` cites its sources by line numbers of a text extraction

Throughout the README, and in its References entries, a locator is a line number of a plain-text extraction, not a theorem, section or printed page: §6.3, line 308, reads "(BowenPeriodicPoints1971, lines 71–72 and 105–106)". A reader holding the published paper cannot resolve these; the two places meant here are the definitions of W^s and W^u at the start of Bowen's Section 2 and his Definition (2.6). This pull request rewrote some sentences that carry such locators and left the locators as they were. For a separate pull request: replace each by the theorem, section or printed-page number it points to.

## Verified sound

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §6.9 stable sets, rate sets, backward orbits | diag(2, 1/2); x/(1 + x) on [0, ∞); doubling map; periodic orbit with separation m | W^s_(<c)(0) the axis iff c > log(1/2); W^s ≠ W^s_exp; W^u(0̂) = ℝ/ℤ; W^s(O) = ⊔ W^s(p) | rate of (0, b) is log(1/2); T^n x = x/(1 + nx), rate 0; ỹ/2^n → 0; d(Tq_n, q_(n+1)) < 2m/3 < m | holds |
| §7.8 continuous invariant splittings | diag(2, 1/2) at 0; rotation flow of angle 2πt; bounded projections | only the two axes; no flow-invariant line pair; projections bounded | invariant lines are eigenlines; g^(1/4) sends a line to its orthogonal; limit components sum to 0 with one of norm 1 | holds |
| §7.9 uniform contraction | J = (1/2 1; 0 1/2); field (−2x, 0) | C = 1 impossible, N = 3 works; C = 1, κ = 2 | ‖J‖ = (1 + √2)/2 ≈ 1.207, ‖J²‖ = (2 + √5)/4 ≈ 1.059, ‖J³‖ = (3 + √10)/8 ≈ 0.770; max (2n + 1)(2/3)^n = 20/9 ≤ 9/4 | holds |
| §7.10 dominated splittings | diag(2, 3); diag(1/4, 1/2); diag(1, 3, 1/3); pairwise criterion | (2/3)^n; (1/2)^n; inverse of restriction, not reciprocal norm | ‖(Df^n\|F)⁻¹‖ = 3^n against ‖Df^n\|F‖⁻¹ = 3^(−n); block bound P²k²Cλ^n for sums | holds |
| §7.11 cone fields | A = diag(1/2, 2), γ = 1 and γ = 10; adapted metric, λ′ = 1/2 | C_γ ↦ C_(γ/4); μ = (17/8)^(1/2); API bound | min of (s/4 + 4)/(s + 1) on [0, 1] is 17/8; μ = 3/4 at γ = 1, > 1 iff γ < 2/3; (1, 10): 29 < 101 | holds |
| §7.12 partially hyperbolic sets | cat × id on 𝕋³; diag(1/4, 1/2, 2); cat × Möbius h; f⁻¹ | constant chains; domination fails; functions for f⁻¹ | 0.382 < 1/2 < 9/10 < 1 < 11/10 < 2 < 2.618; h′(z) = (3/4)/(1 + z/2)², 3 at −1, 1/3 at 1; (3/2.618)^n, (1.146)^n grow; ν̂ < γ̂ < γ⁻¹ < ν⁻¹ | holds |
| §8.8 global stable manifolds | cat map; suspensions of A and −A; injectivity of the quotient map | W^s(0) dense injectively immersed line; cylinder or Möbius band | stable direction (1, −(1 + √5)/2); eigenvalue −(3 − √5)/2 < 0; g^s p ∈ W^s(p) forces s ∈ Tℤ; relation matches (t + 1, y) ∼ (t, φy) | holds |
| §8.9 strong stable sets | diag(1/4, 1/2, 2); two origins diag(1/10, 1/5), diag(1/3, 2); exchange of two copies of ℝ³; flow block change | strict inequality; no uniform threshold; N = 1 fails, N = 2 works; K^(3j) bound | (4^(−jN)a² + b²)^(1/2) → \|b\|; 2^(−n), 6^(−n), log(1/3) > log(1/5); D(f²) = diag(9/100, 9/50, 9/50), η = 1/2, (3/2)^j; T′ > 3T log K / r | holds |
| §8.10 continuations, persistence | g_b(x) = 2x + b on (−1, 1); rescaled flow; contraction map Φ | \|b\|-continuation iff \|b\| < 1; τ = t/a; unique fixed point | g_b^n x = −b + 2^n(x + b); ‖DΦ‖ ≤ κ · 1/(2κ) = 1/2, \|Φ(0)\| ≤ r/4, \|Φ(z)\| ≤ 3r/4; fixed points differ by ≤ 2κ sup; 2ε < m | holds |
| §8.11 homoclinic relation | cat map periodic orbits; time-one map of x′ = sin x, y′ = −y | all related; one-way intersection does not relate | det(A² − I) = −5; derivatives diag(e, 1/e), diag(1/e, 1/e); W^u(saddle) = (−π, π) × {0}, W^s(sink) = (0, 2π) × ℝ; agrees with BCS2022 line 94 | holds |
| §8.12 heterodimensional cycles | sink O₂; saddle and sink of §8.11; union of §7.4's last Check; dimension count | no sink in a cycle; four distinct orbits; index needs transitivity | W^u(O₂) = O₂; W^u((π, 0)) ∩ W^s((0, 0)) = ∅; dim E^s = 1 and 2; two transverse intersections force equal indices | holds |
| §8.13 hyperbolic sinks | x/2 + x²; x − x³; J; adapted inner product; z² | basin (−1, 1/2); topological sink not hyperbolic; \|L\|′ ≤ θ′ | T′(1/2) = 3/2, T(−1) = 1/2, min −1/16; max 2/(3√3); 1/T² = 1/x² + 2 + 3x² + …; \|Lv\|′² = θ′²(\|v\|′² − \|v\|² + θ′^(−2q)\|L^q v\|²) | holds |
| §8.14 strong stable manifolds (no Checks) | diag(1/4, 1/2, 2); two-point set diag(1/10, 1/5), diag(1/100, 1/8) | W^ss = W^s_(<c′) for χ(E) < c′ ≤ c | first axis for log(1/4) < c′ ≤ log(1/2); leaf rate ≤ χ(E) < c′, other points ≥ χ(F) ≥ c | holds |
| §8.15 holomorphic stable manifolds | (z/2, 2w + z²); (z/2, 2w + \|z\|²); 2 Re z + (i/2) Im z | W^s a holomorphic curve; needs f holomorphic | inverse (2a, (b − 4a²)/2); u = w + (4/7)z², u′ = 2u; tangent h ↦ −(8/7) Re(z̄₀h) not ℂ-linear; E^s = iℝ | holds |
| Rewritten §§6.3, 10.1, 7.1, 7.2, Layer 7 introduction | old and new sentences side by side | same sets and estimates | W^u(p) and {y : d(g^t y, Λ) → 0} unchanged; Lean basin still `Metric.infDist`; §7.9 with E = E^s, E^u gives §7.1's estimates | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.13 | PoincareBendixson §2.9 | yes, added by this pull request | yes | `IsTopologicalSink`, set form of forward stability, first Check x − x³ |
| §8.13 (Check) | ArithmeticDynamics §2.23a | yes, added by this pull request | yes | attracting iff \|λ\| < 1, superattracting included; Check only |
| §8.15 | ComplexManifolds §§1.1–1.2 | yes, on main | yes | realified model and manifold; derivative with scalars restricted; tangent bundles identified |
| §8.10 (statement) | PoincareBendixson §2.7 | yes, added by this pull request | yes | `maximalInvariantSet`; absent from *Needs:* (C03) |
| Downstream consumers | SubadditiveAndMultiplicativeErgodicTheorems §5.7 | yes | yes, its *Needs:* cites §§7.8, 7.12, 8.9 here | consumer, not a supplier |
| §6.3 (changed line) | ClassicalErgodicTheory §5.2 | yes, on main | yes | citation unchanged |

- Previous review (same head): no finding; its five small corrections are still open and are restated above after re-verification.
- Record: no heading, layer or item of the README at the merge base is removed or retitled; the 20 deleted lines are rewritten in place and were each compared.
- Source locators checked against the text: 4 in changed lines (Smale1967 lines 381–473; BowenPeriodicPoints1971 lines 71–72 and 105–106; BowenRuelle1975 lines 25–34 and 94–95) and BCS2022 lines 92–95 for §8.11's definition. The new sections add no locator. Of the seeded sample, §§7.1, 7.8, 7.10, 8.11, 8.14, 8.15 and 10.1 fall in changed or affected text.
- Library declarations opened at the pins (16): Mathlib `Metric.infDist`, `Flow.reverse`, `Manifold.IsImmersion` (Geometry/Manifold/Immersion.lean), `Manifold.IsSmoothEmbedding`, `Matrix.charpoly_mul_comm` (square matrices), `LinearMap.charpoly`, `spectrum.pow_norm_pow_one_div_tendsto_nhds_spectralRadius`, `Function.minimalPeriod`, `Relation.EqvGen`, `ContractingWith`; Tau Ceti `Flow.stableSet` (trajectories converging to the point itself), `Flow.minimalPeriod`, `TauCeti.SmoothMappingTorus` (`mk φ (t + 1) x = mk φ t (φ x)`), `Diffeomorph.weakWhitneyTopology` (compact source), `DifferentiableOn.contDiffOn_of_finiteDimensional`. Every file path in the two library contracts exists at the pins, and the three Tau Ceti declarations the change adds also exist at the commit the contract names.
- Cross-roadmap citations resolved: 6 (table above); none missing.
- Dependency check: `depcheck: 24 roadmaps, 104 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass. No file outside the folders the pull request owns is changed.
- Elaboration of `Suggested.lean` (unchanged by this pull request): 16 `sorry` warnings, no error, no `set_option`.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, HolderMapsBetweenManifolds, RiemannianGeometry, HartmanGrobmanTheorem; nothing shared. The stable set of a rest point is Tau Ceti's `Flow.stableSet` (cited); HartmanGrobmanTheorem and PeriodicOrbitsAndThePoincareMap leave stable manifolds of periodic orbits out; no roadmap on main or open states dominated splittings, partial hyperbolicity, strong stable sets, the homoclinic relation or heterodimensional cycles. §§7.8, 7.12 and 8.9 are owned here and imported by SubadditiveAndMultiplicativeErgodicTheorems §5.7.
- Source independence: changed passages only; 5 passages compared with 4 sources (BowenPeriodicPoints1971, BowenRuelle1975, Smale1967, BCS2022), none shared; largest share BowenRuelle1975, 46 of 133 mentions; arrangement not compared, since no layer is added, removed or reordered. KatokHasselblatt1995 could not be read.
- Research link: §8.11's homoclinic relation is the one by which Buzzi, Crovisier and Sarig (2022) organise measures of maximal entropy of surface diffeomorphisms (BCS2022 lines 92–95); §§2.1 and 10.3 concern the flows of Tsujii and Zhang (2023). Rests on the README's Downstream consumers and on BCS2022.

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read; no changed statement rests on a new locator into them.
- The description's statements about how it was checked (second readings, comparison with arXiv versions, counts of the tree-wide graph of needs) have nothing in the pull request to compare with.
- Ownership against open pull requests was checked by search of their READMEs at their heads; of the two nearest open roadmaps only the README text was read, not their Lean files.

## Source issues

- none

## For the human reviewers

- none
