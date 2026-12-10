# Review of MixedHodgeModulesAndIrregularHodgeTheory (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `88b1f7a`. The change replaces the normal-fan supplier gap in 10.4, 10.7, the Layer 10 dependencies and the supplier contracts with citations of the new AnalyticToricGeometryPartII §0.8. I checked that §0.8 states everything these sections take from it (the normal fan, a regular complete refinement, and `W(⌊tD_Δ⌋) = tΔ ∩ M` for rational `t ≥ 0`), recomputed its sign and rounding conventions against 10.4 on three polytopes, and read the Yu and FSY locators in the changed lines in the sources. There is no finding: three small corrections (one asks the Scope section to name §0.8, one covers the five supplier gaps inherited from `main`, and one is about a dangling supplier citation in untouched text) and one format note, none blocking. The previous review left no open finding, and nothing is left for a human to decide.

## C01 — The Scope and ownership bullet on toric inputs does not name §0.8, which 10.4 and 10.7 now cite

Scope and ownership is the section that records who owns what, and after the change it is the one bookkeeping section that does not name the owner of normal fans. The bullet at line 1110 still lists only "invariant toric divisors, their character weights and monomial divisor sections are AnalyticToricGeometryPartII §§0.1–0.3". The Needs lines of 10.4 (line 989) and 10.7 (line 1030), the Layer 10 dependencies (line 1065) and the contracts (line 1200) all cite §0.8 as well. Would you add to that bullet: "normal fans of full-dimensional lattice polytopes, their regular complete refinements and the polytope of the divisor `D_Δ` are AnalyticToricGeometryPartII §0.8"?

## C02 — Five supplier gaps inherited from `main` are still declared

These are `gap:regular-holonomic-stability` (1.5, 5.1; contract line 1144), `gap:holonomic-specializability` (4.2; line 1142), `gap:rational-complex-local-system-dictionary` (3.1; line 1150), `gap:normal-semigroup-cohen-macaulay` (10.5; line 1208) and `gap:toric-rounded-vanishing` (10.7; line 1202). The last one sits in lines this change rewrites, but the change keeps it as it was. No roadmap on `main` states the toric vanishing for nef `ℚ`-divisors, so nothing can be cited for it yet. The repair is the same for each: state the statement as a new section at the end of the supplier layer and cite that section. The layers are SpringerResolutionAndCharacteristicCycles Layer 9 (the first two), ComplexComparisonPartII Layer C6, GroebnerGeometry Layer 2 and AnalyticToricGeometryPartII Layer 0. A statement special to this roadmap would be stated here instead. This does not block.

## C03 — Untouched text: README, 1.1 (line 75), the Layer 1 dependencies (line 155) and the supplier contracts (line 1176) cite StratifiedSpacesAndTameTopology §§7.2–7.3, a roadmap that does not exist

1.1 takes its definable Whitney stratifications with Nash strata from "StratifiedSpacesAndTameTopology §§7.2–7.3". No roadmap of that name is on `main` (at the merge base or now), in the merge order, or among the open roadmap pull requests. Its pull request was closed unmerged on 2026-11-20, and it survives only as a design-stage package. So an implementer of 1.1 has no supplier for this input. In a separate change, either cite an owner on `main`, or state the semialgebraic Whitney stratification with Nash strata in 1.1 itself, with a locator.

## N01 — Untouched text: 48 source locators in 23 paragraphs of the README give line numbers of a text extraction

Examples are "Kash86 lines 78–85" in 3.1 (line 254), "Yu lines 1336–1342" in 10.4 (line 989) and "AS lines 442–445" in 10.5 (line 1007). A reader holding the published or arXiv version cannot resolve these, and each already gives the theorem, equation or printed page beside it. Delete the "<key> line(s) N" parts.

## Verified sound

| Statement | Instances tried | Values on one side | Values on the other side | Result / change |
|---|---|---|---|---|
| 10.4 API: span of `x^m`, `h(m) ≤ a` is `H⁰(X_Σ, O(⌊aP⌋))` (§§0.3, 0.8) | `φ = x`, `Δ = [0,1]`; `a = 0, 1/2, 1, 3/2` | monomials `m ≥ 0`, `m ≤ a`: `{0}`, `{0}`, `{0,1}`, `{0,1}` | `D_Δ = D₋`; `⌊aD₋⌋ = 0, 0, D₋, D₋`; `W = {0}, {0}, {0,1}, {0,1}` (§0.2) | Equal; no change |
| Same | `φ = x + y + 1/(xy)`, `Δ = conv((1,0),(0,1),(−1,−1))`; `a = 1/2, 1, 2` | `#{m : h(m) ≤ a}` = 1, 4, 10 (Pick for `2Δ`: area 6, boundary 6, interior 4) | rays `(−1,−1),(2,−1),(−1,2)`, all `h = −1`, cone determinants 3; 6 added rays (`h = −1`) give a regular fan; `#W(⌊aD_Δ⌋)` = 1, 4, 10 | Equal; §0.8 (c), (d) cover the non-regular normal fan |
| Same, degenerate | `n = 0`, `φ` constant; `a = 0` | `Δ = {0}`, monomial span `ℂ` | `M = 0`, fan `{0}`, `D_Δ = 0`, `H⁰(pt) = ℂ`; `a < 0` excluded since §0.8 takes `t ≥ 0` | Equal |
| Rounding direction, §0.8 (c) as used in 10.4 | `Δ = [0,1]`, `t = 1/2` | round down: `⌊D₋/2⌋ = 0`, `W = {0} = tΔ ∩ ℤ` | round up: `W(D₋) = {0,1} ⊄ [0, 1/2]` | Round-down is the right convention |
| `P` of 10.4 equals `D_Δ` of §0.8 | `φ = x` on `G_m`; general `φ` | pole order along `D_ρ` is `−min(0, min_supp ⟨α, v_ρ⟩)`; for `x`: 1 on ray `−1`, 0 on `+1` | `−h_Δ(v_ρ) ≥ 0` since `0 ∈ Δ`; `D_Δ = D₋` | Equal; effective |
| 10.4 nondegeneracy equals Yu, §4 Definition, p. 25 | face `σ = Δ ∩ {ℓ = c}` with `0 ∉ σ`; `φ = (x + y)²` | `Σ ℓ_i θ_i φ_σ = c φ_σ`, `c > ℓ(0) = 0` | Yu adds `φ_σ = 0`, implied when `c ≠ 0`; edge `(2,0)–(0,2)` gives common zeros on `x + y = 0` | Equivalent; degenerate example right |
| 10.7, Needs now §§0.3, 0.8 | `φ = x` on `G_m`; Yu Thm 4.6 p. 31 | class of `dlog x`, `h = 0 ≤ 1 − λ` iff `λ ≤ 1`; jump at 1 | Yu Thm 4.6 needs a smooth toric compactification with SNC boundary: §0.8 (d) gives one | Supported |
| 10.4 first Check via PadicDifferentialEquations §RD.6.53 | `E^x` on `G_m` | cokernel of `θ + x` spanned by `1`: dim 1 | `χ = 1·0 − (0 + 1) = −1`, `H⁰ = 0`, so `dim H¹ = 1` | Equal |
| Headline 10.6 `twistedDeRham_concentration_finrank` (unchanged) | triangle above; `n = 0` | `dim H² = 3`; `dim H⁰ = 1` | `2!·(3/2) = 3`; `0!·vol(pt) = 1` | Equal |
| Contract line 1200 against §0.8 | its three clauses | normal fan; regular complete refinement; polytope of divisor with coefficient `−min⟨u, v_ρ⟩` | §0.8 (a); (d) with support `N_ℝ`; (c) `D_Δ = Σ −h_Δ(v_ρ) D_ρ` | Agree |
| C01: Scope line 1110 | toric owners named | §§0.1–0.3 | Needs of 10.4, 10.7 and contracts cite §0.8 | Small correction |
| C03: StratifiedSpacesAndTameTopology §§7.2–7.3 | `main` 5f57983, merge base, merge order, open-PR index | absent from all four | board design package only; its PR closed unmerged on 2026-11-20 | Untouched-text correction |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.4 | AnalyticToricGeometry Layer 0, items 1, 2, 6 | yes (`Completed/AnalyticToricGeometry`) | yes: integral lattices, toric cones, dual semigroups with Gordan | clause unchanged |
| 10.4 | AnalyticToricGeometryPartII §§0.1–0.3 | yes | yes: invariant divisors, `W_Σ(D)` with `⟨u, v_i⟩ + a_i ≥ 0`, global sections `S_A(D)` for Cartier `D` | regular fan, so every invariant divisor is Cartier |
| 10.4 | AnalyticToricGeometryPartII §0.8 | yes (added by this pull request) | yes: (a) normal fan, (c) `W(⌊tD_Δ⌋) = tΔ ∩ M`, (d) regular subdivision | |
| 10.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.53 | yes | yes: algebraic Euler–Poincaré formula on curves, first Check | |
| 10.7 | AnalyticToricGeometry Layer 0 | yes | yes: fans, regular cones | |
| 10.7 | AnalyticToricGeometryPartII §§0.3, 0.8 | yes | yes: global log pole-order sections on a regular refinement | rounded vanishing stays a gap (C02) |
| Layer 10 Dependencies | the same, for 10.4 and 10.7 | yes | matches their Needs lines item for item | |

- Source locators checked against the text: 7 locators in the changed lines (Yu §4 Definition p. 25; (24)–(25) p. 26; Prop. 4.3 p. 27; Prop. 4.4 p. 29 and Lemma 4.5 p. 30; Thm 4.6 p. 31; FSY §4.3.1 p. 35). Each is on the printed page cited and supports the statement. None of the 15 seeded targets falls in a changed or affected passage.
- Cross-roadmap citations resolved: 7, listed in the table above. AnalyticToricGeometryPartII §0.8's downstream line about this roadmap (§§10.4, 10.7) is true. WeilConjectures §6.3 holds the regular projective subdivision that §0.8 (d) cites.
- Earlier findings: the review of 55c249b had no open finding. Its deferred D01 (plan lists four of six gaps) no longer applies, because the plan lists all six and this change closes one of them.
- Automatic checks: every check passed; 5 gaps inherited (C02). Dependency check: `depcheck: 30 roadmaps, 152 edges, 0 problem(s)`, with no UPWARD or CYCLE line; it does not see the StratifiedSpacesAndTameTopology edge of C03, a roadmap in no merge order.
- Elaboration of `TauCetiRoadmap/MixedHodgeModulesAndIrregularHodgeTheory/Suggested.lean`: one warning, `declaration uses sorry` at line 155, and no error. The file is unchanged since the merge base, so its 13 signatures, the binder check and the padding probe of the earlier reviews stand. The downstream-use check is not part of a review of a change.
- Overlap check: read KloostermanMomentsAndPotentialAutomorphy, LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves and ConeComplexesAndSubdivisions (open, at 18c4af8). The one object shared with the change is the normal fan of a lattice polytope, owned by AnalyticToricGeometryPartII §0.8, which this roadmap cites. ConeComplexesAndSubdivisions §§7.1, 7.4 and 8.3 still list this roadmap as a consumer, which that pull request withdraws when it rebases. Kloosterman consumes 10.6 and 10.7 and owns none of their objects. No open pull request drops an id this roadmap cites. The other pull requests that change this roadmap conflict only outside this folder, and the description states the order (this one, then #4355).
- Changes outside the folder: none outside the folders the brief names as this pull request's own.
- Source independence: changed passages only. I compared 5 passages (the 10.4 and 10.7 statements, the 10.4 API bullet, the Layer 10 dependencies, the contract line) with 2 sources (Yu §4; FSY §4.3.1), and none shares wording. The largest share is FSY, about 27 of 107 parenthesised locators. No layer is added, removed or reordered, so the comparison of contents with FSY in the earlier reviews stands.
- Research link: 10.6–10.7 are the Newton concentration and Newton–irregular Hodge comparison of Adolphson–Sperber (1997) and Yu (2012, Theorem 4.6). Fresán–Sabbah–Yu (2018, §4.3.1) use them for the Hodge numbers of Kloosterman connections. This rests on the README's statement of purpose and on FSY §4.3.1 and Yu §4.

## Not verifiable

- Nothing in the changed passages. Fulton's toric text, which Yu cites on p. 26 for the sections and vanishing on `X_tor`, was not read; neither the change nor this review relies on it.

## Source issues

- **Error** in Yu at §4(a), p. 26: the source says that when the origin is interior to the Newton polytope, `f : U → A¹` is proper; it should say only that the Newton filtration is exhaustive, since for `n ≥ 2` the fibres are positive-dimensional closed subvarieties of an affine torus; affects nothing.

## For the human reviewers

- none
