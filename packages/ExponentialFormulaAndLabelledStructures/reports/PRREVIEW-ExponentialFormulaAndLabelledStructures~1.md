# Review of ExponentialFormulaAndLabelledStructures (pull request #3561 at 6386894)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine stated theorems were recomputed by brute force for `n ≤ 6` (set partitions, permutations and all labelled graphs, including the `n = 0`, `k = 0` and `c(0) ≠ 0` cases) and agree with the README and with `Suggested.lean` as elaborated; every Flajolet–Sedgewick locator was read at its printed page and supports the statement. There are two small corrections and no format note, none blocking. Wilf's text could not be read from a legal place here, so its theorem numbers and pages are unverified; that and the way the author read it are left to the human reviewers.

## C01 — The References still cite Flajolet–Sedgewick "Chapter III, p. 204", which no statement of the README uses

A reader who follows the References to that page cannot tell which statement it is meant to support, since no layer, Check or docstring cites it (I did not read the page itself); the count by number of components in 3.1 is attributed, correctly, to the construction `SET_k` of Theorem II.1 (p. 104). The pull request's description itself says that p. 204 "was checked and is no longer cited", which the last clause of the Flajolet–Sedgewick entry of the References (line 613) contradicts. Remove "; Chapter III, p. 204" from that entry, or change the sentence of the description.

## C02 — In 3.1 the first condition of a class closed under components follows from the second

The README presents invariance under isomorphism and the component condition as two independent conditions, and `ComponentClosedGraphClass` carries both as fields, so an implementer who constructs a class proves the first by hand each time (the routes of 3.2, 3.3 and 3.4 each do). It is a consequence: if `φ : G ≃g H`, the components of `H` are the images of those of `G`, and `H.induce (φ C)` is isomorphic to `G.induce C`, so the right-hand side of the second condition is the same statement for `G` and for `H`; hence `Mem G ↔ Mem H`. No stated result changes. The text would be accurate with one sentence after the two conditions saying that the first follows from the second and is kept as a field for convenience; or the field could become a target proved once from the other.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `exponential_formula`, `k` blocks | random integer weights with `c(0)=0`, all `n ≤ 6`, `k ≤ 8`; `n=k=0`; `n=3,k=0`; `c=(0,1,1,…)`, `n=4,k=2` | both sides equal in every case; `n=k=0`: 1 = 1; `n=3,k=0`: 0 = 0; `n=4,k=2`: 2·7 = 14 = 24·(16−2)/24 | holds | none |
| 1.1, `egf (blockProductSum c) = exp C` | same weights, coefficients `0…6` | series equal coefficientwise; constant term 1 on both sides | holds | none |
| 1.1 hypothesis `c(0)=0` | `c=(1,1,…)`, `n=0`, `k=1` | left `1!·0 = 0`, right `0!·c(0) = 1` | hypothesis needed, as the Check says | none |
| 1.2 `mul_blockProductSum` | random integer weights with `c(0) ≠ 0`, `n ≤ 6`; `n=0`; Bell weights `n=3`; connected-graph weights `n=3` | all equal; `n=0`: 0 = 0; 15 = 6+6+3; 24 = 6+6+12 | holds without hypothesis on `c(0)` | none |
| 2.1 `card_finpartition_filter_card_parts` | `#s ≤ 6`, `k ≤ 7`; `s=∅` | partition counts equal the recursion `S(n,k)`; `#s=4`: 1, 7, 6, 1; `∅`: 1 at `k=0`, 0 otherwise | holds | none |
| 2.2 `egf_stirlingSecond_and_bell` | `k ≤ 7`, coefficients `0…6`; `k=0` | `k!·egf S(·,k) = (eˣ−1)^k` coefficientwise; Bell `1,1,2,5,15,52,203` = `n![Xⁿ] exp(eˣ−1)` | holds | none |
| 2.3 `egf_card_perm_cycle_lengths` | eight predicates incl. always, never, only `m=0`, `m≤2`, `m≥2`, `m∣3`, odd, `m=3`; `n ≤ 6` | involutions `1,1,2,4,10,26,76`; derangements `1,0,1,2,9,44,265`; `m∣3`: `1,1,1,3,9,21,81`; never: `1,0,…`; all match the series | holds; `p 0` is irrelevant as the `m ≠ 0` guard says | none |
| 3.1 `ComponentClosedGraphClass` | iso-invariance derived from the component condition; "connected" tested as a non-example | `Fin 0` graph is a member by vacuity; "connected" fails at `n=0` | definition determines the intended classes; first field redundant | C02 |
| 3.1 `ComponentClosedGraphClass.exponential_formula` | six classes (all, 2-regular, bipartite, forests, max degree 1, no isolated vertex), every graph on `≤ 6` vertices, by number of components `k ≤ 7` | `k!·#(members, k components) = n![Xⁿ]D^k` in every cell; forests `1,1,2,7,38,291,2932`; `n=0,k=0`: 1 = 1 | holds | none |
| 3.2 `egf_card_connected` | `n ≤ 6`; `logOf` computed as `∑ (−1)^(j+1)(F−1)^j/j` | connected `0,1,1,4,38,728,26704` = `n![Xⁿ] logOf(∑2^(n choose 2)Xⁿ/n!)`; constant term of the argument is 1 | holds | none |
| 3.3 `card_two_regular` | `m ≤ 6` incl. `m = 0,1,2`; natural-number division | connected `0,0,0,1,3,12,60` = `(m−1)!/2` for `m ≥ 3` (exact), else 0; all `1,0,0,1,3,12,70` = series | holds | none |
| 3.4 `egf_card_colorable_two_sq` | `n ≤ 6` | `β = 1,1,2,7,41,376,5177`; `γ = 1,2,6,26,162,1442,18306`; `(egf β)² = egf γ` coefficientwise | holds | none |
| Forest example of Layer 3 | `n ≤ 4` with Cayley's `1,1,3,16` | `n![Xⁿ]exp T = 1,1,2,7,38` = brute-force forest counts | holds | none |
| References, Chapter III p. 204 | searched the README for a use | none; the description says it is no longer cited | stale pointer | C01 |

- Source locators checked against the text: 11 in Flajolet–Sedgewick (Theorem II.1 pp. 103–104 with the `k!`-to-one argument on p. 103 and its assumption that the component class has no object of size 0; §II.3.1, Figure II.3 p. 107, (13) p. 108, the Bell series p. 109; Proposition II.4 p. 120; Example II.13 p. 122; Note II.22 (53) p. 133; Example II.15 (57) p. 138; Note II.27 p. 138); 0 in Wilf.
- Library declarations opened at the pin: 38 cited Mathlib names resolved, among them `Nat.bell` and `Nat.bell_succ` (`Mathlib/Combinatorics/Enumerative/Bell.lean`, recursion `∑ i ≤ n, choose n i * (n − i).bell`), `Equiv.Perm.card_of_cycleType_singleton` (`Mathlib/GroupTheory/Perm/Centralizer.lean`, hypotheses `2 ≤ n ≤ card α`), `PowerSeries.logOf` (`Mathlib/RingTheory/PowerSeries/Log.lean`, `(log A).subst (f − 1)`), `SimpleGraph.Connected` (includes `Nonempty V`), `MulAction.minimalPeriod_eq_card`, `Equiv.Perm.smul_def`.
- Duplication by object: no theorem in pinned Mathlib or Tau Ceti relates `Finpartition` to `Nat.stirlingSecond` or `Nat.bell`, and neither has an exponential formula or a count of connected, 2-regular or two-colourable labelled graphs.
- Cross-roadmap citations resolved: 5 (SpanningTreesAndShortestPaths §5.2 `card_isTree`, on main; LaplacianSpectraAndSpanningTrees, RungeKuttaOrderTheoryAndBSeries, AsymptoticExpansions §5.5 and §13.6, on main; AnalyticCombinatoricsSingularityAnalysis and EquivariantLayersAndConvolutionalNetworks 1.2 at their open heads, named as boundaries only).
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: nine `sorry` warnings and nothing else. The file has no section variables; the 12 elaborated types were compared with the README statements and agree in generality (`CommRing` with `Algebra ℚ` in 1.1, `CommSemiring` in 1.2, `ℚ` elsewhere).
- One-tactic probes (`simp`, `rfl`, `simp` with the two definitions unfolded) on a copy: none of the nine theorems closes. Headline theorems: the nine of the README, all stated; none is declared not statable.
- Downstream use: restricted-cycle permutation series, 4 clauses: egf → 1.1 `egf`; count of permutations with all `minimalPeriod` in `p` → Mathlib `Equiv.Perm`, `Function.minimalPeriod`; series `∑ Xᵐ/m` → `PowerSeries.mk`; `exp` of it → `(PowerSeries.exp ℚ).subst`. Downstream use: connected labelled graphs, 3 clauses: connected count → `SimpleGraph.Connected`; `2^(n choose 2)` series → `egf`; `log` → `PowerSeries.logOf`. Downstream use: exponential formula for a class, 3 clauses: class → 3.1 `ComponentClosedGraphClass`; components → `SimpleGraph.ConnectedComponent`; `exp D`, `D^k` → Mathlib `PowerSeries`.

Overlap check: read AnalyticCombinatoricsSingularityAnalysis, SwitchingGamesForestCountsAndBracedGrids, WeisfeilerLemanAndFractionalIsomorphism, GraphColouring, SpectralGraphBounds, TuttePolynomialAndArrangements (the third list is empty); nothing shared. Cayley's formula is owned by SpanningTreesAndShortestPaths §5.2 and cited; the Stirling count of partitions of `Fin m` appears in EquivariantLayersAndConvolutionalNetworks only inside a route, not as a target.

Source independence: 14 passages compared with 1 source (FlajoletSedgewick2009), none shared; largest share Wilf1994, about 20 of 31 locators, whose text and table of contents could not be read; contents compared with FlajoletSedgewick2009 Chapter II: independent (Layer 2 draws on parts of §II.3 and §II.4, Layer 3 on a note of §II.5 and an example and a note of §II.6; the order Layer 1 before 2 and 3 is forced by their `*Needs:* 1.1` lines). The README's own Wilf section numbers, in README order, are 3.4, 3.10, 3.6, 3.6, 3.5 and 3.8, 3.3 and 3.4, 3.10, 3.9, 3.11: not that book's order.

Research link: The headline series are the labelled-enumeration input of Flajolet and Sedgewick (2009), whose singularity analysis and saddle-point methods give the asymptotics of the same series `exp(z + z²/2)` and `exp(eᶻ − 1)`; rests on FlajoletSedgewick2009 Chapter II and on the README's scope paragraph naming AnalyticCombinatoricsSingularityAnalysis.

## Not verifiable

- Every Wilf locator (Theorems 3.4.1, 3.8.1, 3.10.1, 3.11.1, 3.12.1, the Fundamental Lemma, (3.4.5), (3.6.1)–(3.6.2), (3.9.1), (3.10.2), (3.11.5), §1.6, §§3.3–3.17 and their pages): the author's page returns HTTP 403 and no other legal copy was found. Target 1.2 has a Wilf locator only; its statement was verified by computation and its route is self-contained.
- The sentence of 3.2 that Wilf notes the series to be divergent: verified for Flajolet–Sedgewick (Example II.15), not for Wilf.
- The three "Related formal work" entries (atlas-lean, math-proof/lemma, cslib-frontier at the stated commits): the repositories were not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Wilf1994 has the largest share of the locators (about 20 of 31) and its text could not be read here; wording and arrangement were compared with Flajolet–Sedgewick only.
- **Licence.** The description says Wilf's Chapter 3 was read from a Wayback Machine snapshot of the author's internet edition, since the author's page returns 403; the References give the author's URL. Whether that snapshot is an acceptable place to read is yours to decide.
- **Scope.** Both sources are textbooks (FlajoletSedgewick2009, Wilf1994); the README cites no research article. The subject is classical labelled enumeration, published and refereed; whether it is within the project's scope is yours to decide.
