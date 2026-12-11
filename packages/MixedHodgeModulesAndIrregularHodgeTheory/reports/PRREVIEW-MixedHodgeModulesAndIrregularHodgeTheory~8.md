# Review of MixedHodgeModulesAndIrregularHodgeTheory (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `88b1f7a`. The change replaces the normal-fan supplier gap in 10.4, 10.7, the Layer 10 dependencies and the supplier contracts by citations of AnalyticToricGeometryPartII §0.8, which this pull request adds. I read §0.8 at this head, confirmed that it states what 10.4 and 10.7 take from it (the normal fan, a regular complete subdivision, `W(⌊tD_Δ⌋) = tΔ ∩ M` for rational `t ≥ 0`), recomputed the sign and rounding conventions on two polytopes and the rank-zero case, and read the Yu and FSY locators of the changed lines in the sources. There is no finding: three small corrections (the Scope section does not name §0.8; five supplier gaps inherited from `main`; a supplier citation in untouched text that resolves to no roadmap) and one format note, none blocking. The folder is unchanged since the previous review, which had no finding; nothing is left for a human to decide.

## C01 — The Scope and ownership bullet on toric inputs does not name §0.8, which 10.4 and 10.7 now cite

Scope and ownership is where a reader looks for the owner of each imported object, and after the change it is the one bookkeeping section that does not say who owns normal fans. Its toric bullet (line 1110) still ends "invariant toric divisors, their character weights and monomial divisor sections are AnalyticToricGeometryPartII §§0.1–0.3", while the Needs lines of 10.4 (line 989) and 10.7 (line 1030), the Layer 10 dependencies (line 1065) and the contracts (line 1200) cite §0.8 as well. Would you add to that bullet: "normal fans of full-dimensional lattice polytopes, their regular complete subdivisions and the polytope of the divisor `D_Δ` are AnalyticToricGeometryPartII §0.8"?

## C02 — Five supplier gaps inherited from `main` are still declared

They are `gap:regular-holonomic-stability` (1.5, 5.1), `gap:holonomic-specializability` (4.2), `gap:rational-complex-local-system-dictionary` (3.1), `gap:normal-semigroup-cohen-macaulay` (10.5) and `gap:toric-rounded-vanishing` (10.7, with its contract at line 1202). The last stands in lines this change rewrites, but the change keeps it as it was on `main`; no roadmap on `main` or in this pull request states the vanishing `H^i(X_Σ, O(⌊D⌋)) = 0` for a nef invariant `ℚ`-divisor, so there is nothing to cite yet. The repair is the same for each: state it as a new section at the end of the supplier's layer (SpringerResolutionAndCharacteristicCycles Layer 9 for the first two, ComplexComparisonPartII Layer C6, GroebnerGeometry Layer 2, AnalyticToricGeometryPartII Layer 0) and cite that section; a statement special to this roadmap would be stated here instead. This does not block.

## C03 — Untouched text: README, 1.1 (line 75), the Layer 1 dependencies (line 155), Scope (line 1107) and the supplier contracts (line 1176) cite StratifiedSpacesAndTameTopology §§7.2–7.3, which is no roadmap on `main` or in an open pull request

1.1 takes its definable Whitney stratifications with Nash strata from that roadmap. No folder of that name is on `main`, no line of the merge order names it, and no open roadmap pull request carries it, so an implementer of 1.1 has no supplier for this input. In a separate change, either cite an owner that is on `main`, or state the semialgebraic Whitney stratification with Nash strata in 1.1 itself with a locator.

## N01 — Untouched text: 48 source locators in 23 paragraphs of the README give line numbers of a text extraction

For example "Yu lines 1336–1342" and "Yu lines 1376 and 1395" in 10.4 (line 989), "Sai90 lines 3249" in Layer 5. A reader holding the published or arXiv text cannot resolve them, and each already has the theorem, equation or printed page beside it. Delete the "<key> line(s) N" parts.

## Verified sound

| Statement | Instances tried | Values on one side | Values on the other side | Result / change |
|---|---|---|---|---|
| 10.4 API: span of `x^m`, `h(m) ≤ a`, is `H⁰(X_Σ, O(⌊aP⌋))` (§§0.3, 0.8) | `φ = x`, `Δ = [0,1]`; `a = 0, 1/2, 1` | `h(m) = m` on `m ≥ 0`: `{0}`, `{0}`, `{0,1}` | `h_Δ(1) = 0`, `h_Δ(−1) = −1`, `D_Δ = D₋`; `⌊aD₋⌋ = 0, 0, D₋`; `W = {0}, {0}, {0,1}` | Equal; no change |
| Same | `Δ = conv((1,0),(0,1),(−1,−1))`; `a = 1, 2` | lattice points of `aΔ`: 4 (area 3/2, B = 3, I = 1); 10 (area 6, B = 6, I = 4) | inward normals `(−1,−1),(2,−1),(−1,2)`, each `h_Δ = −1`; §0.8 (c) on a regular subdivision gives `#W = 4, 10` | Equal; normal fan not regular, (d) needed |
| Same, degenerate | `n = 0`; `a = 0` with `n ≥ 1` | `Δ = {0}`, span `ℂ`; `h(m) = 0` only for `m = 0` | `H⁰(pt) = ℂ`; §0.8: `0Δ = {0}`, `W(0) = {0}` on a complete fan | Equal |
| Rounding in §0.8 (c) as 10.4 uses it | integer `⟨u,v⟩`, `t h = −1/2` | `⟨u,v⟩ ≥ −⌊1/2⌋ = 0` | `⟨u,v⟩ ≥ −1/2` iff `⟨u,v⟩ ≥ 0` | Round-down correct; round-up gives `{0,1} ⊄ [0,1/2]` |
| Pole divisor `P` of 10.4 equals `D_Δ` | `φ = x`; general `φ` | pole order on `D_ρ`: `−min(0, min_supp⟨α,v_ρ⟩)`: 1 on ray `−1`, 0 on `+1` | `−h_Δ(v_ρ) ≥ 0` because `0 ∈ Δ`; `D₋` | Equal, effective |
| 10.4 nondegeneracy against Yu §4 Definition (Yu line 1339) | face `ℓ = c > 0` not through 0; `φ = (x+y)²` | Euler: `Σ ℓ_i θ_i φ_σ = c φ_σ`, so `θ_i φ_σ = 0` forces `φ_σ = 0` | Yu: `f_δ = ∂f_δ/∂x_i = 0`; on the torus `θ_i = x_i ∂_i`; edge `(2,0)–(0,2)` degenerate on `x = −y` | Equivalent |
| 10.7 with Needs §§0.3, 0.8 | `φ = x` on `G_m`; Yu Thm 4.6 (Yu line 1663) | `dlog x`: `h(0) = 0 ≤ 1 − λ` iff `λ ≤ 1` | Yu needs a smooth toric compactification with SNC boundary; §0.8 (d) gives one refining the normal fan | Supported |
| Contract line 1200 against §0.8 | three clauses | normal fan; regular complete refinement; coefficient `−min_{u∈Δ}⟨u,v_ρ⟩` | (a); (d), a subdivision has support `N_ℝ`; (c) `D_Δ = Σ −h_Δ(v_ρ) D_ρ` | Agree |
| Headline 10.6 (unchanged, cited by 10.7) | triangle above; `n = 0` | `dim H² = 3`; `dim H⁰ = 1` | `2!·(3/2) = 3`; `0!·1 = 1` | Equal |
| C01 Scope line 1110 | toric owners named | §§0.1–0.3 only | lines 989, 1030, 1065, 1200 cite §0.8 | Small correction |
| C03 StratifiedSpacesAndTameTopology | `main`, merge order, open-pull-request list | absent from each | cited at lines 75, 155, 1107, 1176 | Untouched-text correction |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.4 | AnalyticToricGeometry Layer 0, items 1, 2, 6 | yes (completed roadmap) | yes: lattices, cones, dual semigroups | clause unchanged |
| 10.4 | AnalyticToricGeometryPartII §§0.1–0.3 | yes | yes: invariant divisors, weights `⟨u,v_ρ⟩ + a_ρ ≥ 0`, monomial sections | on a regular fan every invariant divisor is Cartier |
| 10.4 | AnalyticToricGeometryPartII §0.8 | yes (added by this pull request, line 179) | yes: (a) normal fan, (c) `W(⌊tD_Δ⌋) = tΔ ∩ M`, (d) regular subdivision | statement unchanged since the previous review |
| 10.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.53 | yes | yes, for the first Check only | clause unchanged |
| 10.7 | AnalyticToricGeometry Layer 0 | yes | yes | |
| 10.7 | AnalyticToricGeometryPartII §§0.3, 0.8 | yes | yes for sections and the fan; the rounded vanishing stays a declared gap | C02 |
| Layer 10 Dependencies | the same for 10.4 and 10.7 | yes | agrees with the two Needs lines item for item | |

- Source locators checked against the text: 7, all in the changed lines (Yu §4 Definition p. 25, Yu line 1336; (24) and (25) p. 26, Yu lines 1376, 1395; Prop. 4.3 p. 27, line 1423; Prop. 4.4 p. 29, line 1533; Lemma 4.5 p. 30, line 1549; Thm 4.6 p. 31, line 1663; FSY §4.3.1, FSY line 1474). Printed pages read from the page feet. None of the 15 seeded targets lies in a changed or affected passage except 10.7 and 10.4, covered here; 10.5, 10.6, 10.9 and the others are untouched and unaffected.
- Cross-roadmap citations resolved: 7 (table). §0.8's consumer line for this roadmap (its §§10.4, 10.7) is true. WeilConjectures §6.3 carries the regular projective subdivision of a complete fan that §0.8 (d) applies.
- Earlier findings: the previous review (at bcc3230) had none; its C01–C03 and N01 stand unrepaired, the folder being unchanged since, and are repeated above.
- Automatic checks: all passed; five inherited gaps (C02). Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/MixedHodgeModulesAndIrregularHodgeTheory/Suggested.lean`: one warning (`declaration uses sorry`, line 155), no error. The file is unchanged since the merge base, so no signature, binder or padding question arises from the change; README layers at the merge base: 10, none removed or retitled.
- Pull request text: the row "AnalyticToricGeometryPartII | §0.8, §0.11 | MixedHodgeModulesAndIrregularHodgeTheory (§0.8)" agrees with the head; no sentence about this folder is contradicted. Nothing outside the folders named as the pull request's own is changed.
- Overlap check: read KloostermanMomentsAndPotentialAutomorphy, LefschetzPencilsAndVanishingCycles, KloostermanSheavesAndBesselIsocrystals; the only object the change shares is the normal fan of a lattice polytope, owned by AnalyticToricGeometryPartII §0.8 and cited here. No cited id is dropped by an open pull request; the other open pull requests conflict only in other folders.
- Source independence: changed passages only; 5 passages (10.4 statement, its API bullet, 10.7 statement and route, Layer 10 dependencies, contract line 1200) compared with 2 sources (Yu §4, FSY §4.3.1), none shared; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: 10.6–10.7 are the Newton concentration of Adolphson–Sperber (1997) and Yu's comparison of the Newton and irregular Hodge filtrations (2012, Theorem 4.6), which Fresán–Sabbah–Yu (2018, §4.3.1) use for Hodge numbers of Kloosterman connections; rests on the README's purpose and on Yu §4, FSY §4.3.1 as read.

## Not verifiable

- Fulton's toric text, which Yu cites on p. 26 for sections and vanishing on the toric compactification: not read; the change does not rely on it (the vanishing stays a declared gap).

## Source issues

- **Error** in Yu at §4(a), printed p. 26: the source says that when the origin is interior to the Newton polytope the function on the torus is proper; it should claim only that the Newton filtration is exhaustive, since for `n ≥ 2` the fibres are positive-dimensional affine varieties; affects nothing.

## For the human reviewers

- none
