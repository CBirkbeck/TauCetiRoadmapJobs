# Review of RandomClosedSetsAndBooleanModels (pull request #3439 at 06ec2b3)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new one arises. Lyapunov's convexity theorem (3.2) and the atomless clause of 3.3 are now stated for every finite measure without atoms, with Sierpiński's theorem of SchattenClassesAndSchurMultipliers §7.1 in place of the embedding into `ℝ`; both earlier small corrections and the format note are repaired as well, and the rewritten Check of 5.4 and route of 5.2 were recomputed. There is one small correction, not blocking, and no format note. For the humans, as before: Schneider–Weil, Molchanov, Kiderlen and Chiu et al. could not be read.

## C01 — "It is stronger than null singletons" holds for σ-finite measures, not for every measure

The Conventions paragraph on atomless measures (line 124) introduces "a measure `P`" and says that having no atoms is stronger than null singletons. Every use in the roadmap is for a finite measure, where this is true even when singletons are not measurable: if the outer measure of `{x}` is positive and finite, a measurable hull `B` of `{x}` with the same measure is an atom, since a measurable `C ⊆ B` either contains `x` and has full measure or misses `x` and then `B \ C` has full measure.

For a measure that is not σ-finite it can fail. On `ℝ × T`, `T` uncountable, take the sets with Borel slices that are supported on countably many `t`, and their complements, with the sum of the Lebesgue measures of the slices; add one point `x` and declare a set to contain `x` exactly when its trace is of the second kind. No set is an atom (every set of positive measure contains a set of smaller positive finite measure), and every measurable set containing `x` has infinite measure. Writing "for a σ-finite measure it is stronger than null singletons" makes the sentence exact; no statement changes.

## Previous findings

- R01 — repaired: "for a finite measure without atoms on any measurable space, `{∫_A f dP : A measurable}` is convex and compact"; Lean hypothesis `(hP : ∀ A, ¬ P.IsAtom A)`, and the same in the second disjunct of 3.3. Step 1 cites Sierpiński's theorem; the sentence in Beyond is gone.
- C01 — repaired: the Check of 5.4 now has radius `ρ_M = δ/(4M)`, centres on a segment of length `δ/2`, and the estimate `(c δ / (2 s)) ∑ 2 · 3^{-m} 4^m / m = ∞`.
- C02 — repaired: the route of 5.2 expands by inclusion–exclusion over the lattice cubes meeting `W` and bounds each term inside one cube; 5.3 refers to it.
- N01 — repaired: 4.2 cites "Last–Penrose, (17.8)" in the Sources line and in the volume-fraction bullet.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 `convex_and_isCompact_setIntegral_range` (restated) | `P = 0`; Dirac on one point; countable–cocountable; Lebesgue, `f = (1,x)`; `d = 0` | range `{0}`; whole space an atom, range `{0,f}`; whole space an atom, range `{0,1}`; region between `t²/2` and `t - t²/2`; `{0}` | holds; hypothesis excludes both negative controls | none |
| 3.2 route, steps 1 and 3 | `A` with `P(A) = 0`; restriction to `{⟨f,u⟩ = 0}` | `n` null pieces; restriction of a finite atomless measure is atomless (supplier §7.1, first bullet) | every input is a supplier item | none |
| 3.3 `convex_selectionExpectation` (second disjunct restated) | one-point `Ω`, `X = {0,1}`; Lebesgue `[0,1]`, `X = {0,1}` | both disjuncts fail, `E X = {0,1}` not convex; `E X = closure{P(A)} = [0,1]`, `h = max(0,u)` on both sides | holds | none |
| Conventions, atomless measures | finite measure with non-measurable singleton; non-σ-finite example of C01 | hull of `{x}` is an atom; no atoms, outer measure of `{x}` is `∞` | true for σ-finite measures | C01 |
| 4.2 volume fraction locator | Last–Penrose text lines 8189–8197 | (17.8) is `P(x ∈ Z) = 1 - exp(-γ ∫ λ_d(K) Q(dK))`, printed p. 181; Proposition 17.4 follows at line 8198 | locator right | none |
| 5.2 route for integrability | `W` covered by `n` cubes; term `K = W ∩ ⋂ C_z` | `K` convex inside one cube; `N(Z ∩ K) ≤ N(Z ∩ C_z)`; `2^n - 1` terms, each bounded by `(2^{N(Z ∩ C_z)} - 1) V_j(K)` | integrable termwise | none |
| 5.4 negative control for isotropy | `M = 1`; `M = m ≥ 2`; corner fit of two clusters | spacing `δ/(2(m-1)) > 2ρ_m = δ/(2m)`; deviation `< δ/2`, separation `> s - δ > 1`; `E 2^M = 4`; fit needs `s + √2 δ < √2`, implied by `δ < (√2 - s)/2`; cut probability `δ/(2ms)`; series `∑ (4/3)^m / m = ∞` | holds | none |

The rows for the statements the change does not touch stand as in the previous review, of `ac278b6`.

- Source locators checked against the text: 1 (Last–Penrose (17.8), its text line 8196, printed p. 181), confirmed.
- Library declarations opened at the pin: `MeasureTheory.Measure.IsAtom` (`TauCeti/MeasureTheory/Measure/Atom.lean`, the definition after the module docstring: measurable, positive measure, measurable subsets null or of full measure), which is what the Conventions say; `MeasureTheory.Measure.exists_subset_measure_eq_of_nullSingleton` (`TauCeti/MeasureTheory/Measure/AtomlessStandardBorel/Transport.lean`, line 115). The pinned Tau Ceti has no Lyapunov convexity theorem.
- Cross-roadmap citations resolved: SchattenClassesAndSchurMultipliers §7.1 on main, lines 1286–1325 of its README: the convention, Sierpiński's theorem with the `n` equal pieces, restriction for σ-finite measures and the standard Borel equivalence are all there, as cited. That roadmap is on main and earlier in the merge order.
- Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no upward or cyclic line. The pull request changes nothing outside this folder.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with 39 `sorry` warnings and nothing else; the new import `TauCeti.MeasureTheory.Measure.Atom` exists at the pin and `#check @MeasureTheory.Measure.IsAtom` resolves.
- One-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`) on the two restated theorems: neither closes; `hP` is an explicit binder of 3.2, so no hypothesis is lost.
- The pull request's title and description agree with this head: the description names the supplier SchattenClassesAndSchurMultipliers §7.1, the second Tau Ceti import, and 39 `sorry`.
- Overlap check: read SchattenClassesAndSchurMultipliers (Layer 7) and FairDivision (scope) this round; IntegralGeometryOfConvexBodies, InfiniteVolumeGibbsPointProcesses, SpatialCoxAndClusterProcesses, SpatialPointProcessFoundations, VariationalAnalysisAndMetricRegularity as read in the previous review; atomless measures and Sierpiński's theorem are owned by SchattenClassesAndSchurMultipliers and cited here; Lyapunov's convexity theorem is owned here (FairDivision excludes it; no other roadmap states it).

Source independence: changed passages only; 1 passage compared with 1 source (the volume-fraction bullet of 4.2 with Last–Penrose, lines 8189–8197), nothing shared beyond the formula; the other changed passages (3.2, 5.2, 5.4) have no readable source and no wording of the supplier's §7.1; no layer added, removed or reordered, so the arrangement was not compared again; largest share Schneider–Weil, whose text and contents could not be read.

Research link: Layers 2 and 4–6 state the Choquet–Matheron theorem, the capacity, covariance and identifiability of the Boolean model (Last–Penrose 2018, Chapters 17 and 19) and Miles' formulas with the stereological section formulas (Schneider–Weil 2008), the mean-value theory that stochastic geometry and stereology use; rests on the README's sources and on Last–Penrose's text.

## Not verifiable

- Molchanov, p. 240 (Lyapunov's theorem stated without proof) and Theorem 2.1.30, cited in the changed passages of 3.2–3.3: Springer, paywalled, not in the sources cache.
- Schneider–Weil, Theorem 9.2.1 and Lemma 9.2.2, cited in the changed route of 5.2: Springer, paywalled, not in the sources cache.
- The other items listed as not verifiable in the previous review (Schneider–Weil, Molchanov, Kiderlen, Chiu et al., the lean-MSSS repository) stand unchanged.

## Source issues

- none

## For the human reviewers

- Not tested: Schneider–Weil has the largest share of the locators in `TauCetiRoadmap/RandomClosedSetsAndBooleanModels/README.md`; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- Licence: the README's section on prior formalization names lean-MSSS, a repository of the pull request's author, at commit 6826ba2 as proving 2.1–2.2 and 4.1–4.4; the repository and its licence were not read.
- Not tested: Molchanov, Kiderlen and Chiu et al. could not be read; the wording of Layers 3 and 5 was not compared with them.
