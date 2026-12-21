<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40847#issuecomment-7906555147 -->
Red team round 2 pass b (claude) of 7968a2d

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory and measure theory. The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are located only in LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean, read). Decision 1 names another repository, which LSABC26 says it rewrites; it is not stretched. Cornut (Confluentes Math. 10, 2018, venue from the manifest, not read) has the finite-length objects only. The author matches no source author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 2 sources (12 with LSABC26, 4 with Cor18), none shared beyond formulas and standard names, longest shared run 4 words; largest share LSABC26, 64 of 70 locators; contents compared with the section headings of LSABC26's Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent.

**Research link:** The headlines carry to continuous rank lattices the ℝ-filtrations of modular lattices of finite length, with their sum, lattice and distance (Cornut 2018, arXiv 1703.08047v2, 2.2.3, 2.2.9, 2.3.7), as LSABC26 (Sernau, after Alpöge et al., 2026) uses them from its Gaussian model on; 5.3 recovers the Lovász extension of MatroidOptimization §4.2. Rests on the sources, read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline but the Lovász identification is located only in an unrefereed Lean repository that the maintainers' decision does not name. No finding (no P1, no P2). Every item of the two earlier passes is repaired at this head, and no repair introduced an error. One small correction and one format note, neither blocking. I read all 564 lines of the README and all 289 of `Suggested.lean`, recomputed every Check, opened every cited supplier section, every Mathlib declaration at the pin and every source locator, and tested the main identities by machine in a non-distributive lattice.

Source independence: 16 passages compared with 2 sources (12 with LSABC26, 4 with Cor18), none shared beyond formulas and standard names, longest shared run 4 words; largest share LSABC26, 64 of 70 locators; contents compared with the section headings of LSABC26's Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent.

Research link: The headlines carry to continuous rank lattices the ℝ-filtrations of modular lattices of finite length, with their sum, lattice and distance (Cornut 2018, arXiv 1703.08047v2, 2.2.3, 2.2.9, 2.3.7), as LSABC26 (Sernau, after Alpöge et al., 2026) uses them from its Gaussian model on; 5.3 recovers the Lovász extension of MatroidOptimization §4.2. Rests on the sources, read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory and measure theory. The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are located only in LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean, read). Decision 1 names another repository, which LSABC26 says it rewrites; it is not stretched. Cornut (Confluentes Math. 10, 2018, venue from the manifest, not read) has the finite-length objects only. The author matches no source author.

## Earlier findings, verified at this head

The earlier passes raised no finding; their small corrections and format notes stand as follows.

| item | state | witness at this head |
|---|---|---|
| pass a, C01 (1.1(a) rebuilt a limit the supplier owns) | repaired | The route of 1.1(a), README line 48, now ends "So the first converges to the greatest lower bound g = ⨅_(b<a) s_b of its terms and the second to their least upper bound ⨆_(b>a) s_b (ContinuousRankLatticesAndFiltrationsPartIII §4.2(a))"; the needs line (53), the Dependencies paragraph (139) and the supplier contracts (546) name §4.2. The supplier's §4.2(a) states convergence of monotone nets with bounded val in a metric lattice with complete metric, with no ⊥ or ⊤ assumed, which covers both nets. |
| pass a, C02 = pass b, C01 (unused positivity in the Lean form of 5.3(a)) | repaired | `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` takes `(w : α → ℝ)` with no positivity hypothesis; README line 444 says "The bijection holds for every w : α → ℝ" and why. Recomputed: α empty (one family, one X), w = 0, w = (1, −1) with X = (0, 2) (a·val is −a on (0, 2], bounded), the constant family ⊤ (fails (4) on both sides). |
| pass a, C03 (the extremal statement of 4.3(b) in the Lean file) | repaired | The declaration is gone (11 theorems remain); 4.3(b) keeps its statement and Checks; README line 32 and the module docstring say that 4.3(b) follows from 4.2; `IsGreatest` and `IsLeast` left the Mathlib contract line. |
| pass b, C02 (Tau Ceti and the Lovász extension) | repaired | "The pinned Tau Ceti has no Lovász extension, so the companion Lean file restates `lovaszExtension` from MatroidOptimization" (line 524). At the pin, no file of Tau Ceti contains a Lovász extension or a Choquet integral (the only matches for "Choquet" are the Choquet–Deny theorem, Phelps's book title and capacitability). |
| pass a, N02 = pass b, N03 (two names for T) | repaired | "triangle defect" throughout; "triangle density" occurs nowhere. |
| pass b, N01 (bare section signs) | repaired | Every section sign of the Conventions carries its roadmap's name; the only signs without one stand in list items that open with the roadmap's name or under a "From" heading. |
| pass a, N03 = pass b, N02 (Cornut not cited) | repaired | Four "Classical comparison" sentences (2.3, 4.2, 5.1, 5.3), a Conventions clause, a References entry and a manifest entry. I opened all six locators (below); each sentence says what the text says, and none claims a headline for it. |
| pass a, N01 (supplier sections used by Checks only are not on the needs lines) | not applied, with a reason | The reason given (a needs line lists what the statement and route need; each Check names its section inline) holds, and the one forward reference, from a Check of 3.3 to 5.3, creates no cycle (5.3 needs 4.2 and 5.1, not 3.3). Not raised again. |

## C01 — The Pythagoras identity of 2.3(b) in the Lean file follows from the sorting inequality stated just before it

`filtrationDist_inf_sq_add_filtrationDist_sup_sq_eq` is the route of 2.1(b) applied to `filtrationDist_inf_sq_add_filtrationDist_sup_sq_le`: the inequality at (x, x, y, x), at (x, x ⊓ y, x ⊓ y, y) and at (x, x ⊔ y, y, y), with d(u, u) = 0 and the symmetry of d, which both hold by unfolding `filtrationDist` (for decreasing u, rel(u_a, u_(a−r)) = 0 when r > 0). The only further input is that x ⊓ y and x ⊔ y are L² filtrations (LatticeSystemsWithRealScalingAndPlaces §§1.5 and 2.4). The source proves it in three lines from its sorting instance (LSABC26 Metric.lean lines 57–61). This is the situation of 4.3(b), whose Lean statement was removed because it follows from 4.2 in a few lines.

The author would either remove it from `Suggested.lean` (the README keeps 2.3(b), the "Lean:" sentence of 2.3 and the list of stated sections in the Conventions then name the inequality alone), or keep it as the form in which consumers use the inequality; it is a headline of the Summary, so keeping it is defensible. I verified the identity itself on 60 random pairs (below).

## N01 — The manifest gives Cornut's article the year 2017 and the README 2018

`sources.toml` has `year = 2017` for Cor18 beside `venue = "Confluentes Mathematici 10 (2018), no. 2, 3-49"`, and the References entry says 2018; the arXiv version read is dated 8 November 2019. One year for the entry would do (the journal's, 2018).

## Checks of direction and sections

Dependency check, with the movable placement:

```text
depcheck: 59 roadmaps, 208 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The suppliers are ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartIII and LatticeSystemsWithRealScalingAndPlaces, the three roadmaps directly before this one in the merge order, and MatroidOptimization, on main. ContinuousRankLatticesAndFiltrationsPartII, later in the order, is named only under "Related statements elsewhere".

Section check:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The package adds nothing to a supplier (`additions.json` is `{"additions": []}`) and states no gap. The pull request changes only this package's folder. 2.2 and 3.2, whose subject is the supplier LatticeSystemsWithRealScalingAndPlaces, a roadmap that is still a pull request, are stated here, each with the sentence saying in which roadmap and layer it belongs, as the rule for such a supplier asks.

## Supplier citations

Each of the 74 items of the sixteen needs lines that cites another roadmap, opened at the head of its open pull request (the three filtration roadmaps) or on main (MatroidOptimization).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes (open head) | yes | strict increase of val, for (b) |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | rd is a metric: limits are unique |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (c) rd complete; (d) the complete-lattice structure of the meets and joins |
| 1.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | condition (2) |
| 1.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open head) | yes | (g) convergence of comparable families through val |
| 1.1 | ContinuousRankLatticesAndFiltrationsPartIII §4.2 | yes (open head) | yes | (a) monotone nets with bounded val converge to their least upper or greatest lower bound; no ⊥ or ⊤ assumed |
| 1.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes (open head) | yes | strict increase, val(⊥) = 0 |
| 1.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (b) meet of a chain with the infimum of val |
| 1.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | conditions (3)–(6) |
| 1.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | yes (open head) | yes | (b) val(a ⊔ b) ≤ val(a) + val(b) when val(⊥) = 0 |
| 1.3 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | (a) triangle inequality of rel, hence continuity |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | I(x, y, 0) |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.2 | yes (open head) | yes | ∫ rd(x_a, y_a) da ≤ val(⊤)^(1/2)·d(x, y) |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes (open head) | yes | (e) monotonicity of rel in each argument |
| 1.4 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | (a) continuity of rel |
| 1.4 | ContinuousRankLatticesAndFiltrations §3.3 | yes (open head) | yes | (b) the truncation, same three cases |
| 1.4 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | definition of d through I; (b) for finiteness |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes (open head) | yes | (a); at (x, x ⊔ y, y, y) the inequality itself gives d(x ⊓ y, y) ≤ d(x, x ⊔ y) |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.1 | yes (open head) | yes | shifts preserve ⊓ and ⊔ |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.2 | yes (open head) | yes | (b) ρ_FG integrable on (0, ∞) |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.4 | yes (open head) | yes | definition of d |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.5 | yes (open head) | yes | (a) meets and joins of L² points are L² points; its inequality is the case F′ = G′ |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes (open head) | yes | (i) and (ii): val is an isotone valuation |
| 2.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes (open head) | yes | (h), in the form rel(a ⊓ a′, b ⊓ b′) + rel(a ⊔ a′, b ⊔ b′) ≤ rel(a, b) + rel(a′, b′) |
| 2.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes (open head) | yes | (a) pointwise order, pointwise joins left-continuous; (b) L² points = L² filtrations, same d |
| 2.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes (open head) | yes | (a), (b) |
| 2.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | d |
| 2.3 | ContinuousRankLatticesAndFiltrations §5.3 | yes (open head) | yes | d is a metric |
| 3.1 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | (a) continuity of rel; (c) continuity of ⊓ |
| 3.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | d |
| 3.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes (open head) | yes | (e) |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §1.5 | yes (open head) | yes | particular case only |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes (open head) | yes | particular case only |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.1 | yes (open head) | yes | order automorphisms, rd preserved, rank ≥ 0 |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.2 | yes (open head) | yes | (b) |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.4 | yes (open head) | yes | (d) rd ≤ rank^(1/2)·d |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes (open head) | yes | conditions (iii), (iv) |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | (a) |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (a) the bound of (iii) is the least upper bound |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes (open head) | yes | the carrier: left-continuous decreasing families with val(y_a) − c·1_(a<0) integrable, base const_0 |
| 3.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (d) codirected distributive law |
| 3.3 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | conditions (1), (2) |
| 3.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | d |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | (b) triangle inequality of rd |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes (open head) | yes | (a), (b): shifts and const_0 as reparametrisations, in 𝔉(L) |
| 4.1 | ContinuousRankLatticesAndFiltrations §4.3 | yes (open head) | yes | (a) marginals and total mass |
| 4.1 | ContinuousRankLatticesAndFiltrations §4.4 | yes (open head) | yes | image measures |
| 4.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | (c) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open head) | yes | (a) rd(u, v) = val(u) + val(v) − 2val(u ⊓ v) |
| 4.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (d) |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | condition (2) |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.2 | yes (open head) | yes | shifts are L² filtrations |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes (open head) | yes | dilations 2·x, 2·y |
| 4.2 | ContinuousRankLatticesAndFiltrations §7.1 | yes (open head) | yes | the formula |
| 4.2 | ContinuousRankLatticesAndFiltrations §7.2 | yes (open head) | yes | (b) additivity of m; (c) gives Q(x, y; x ∗ y) = 0, recomputed |
| 4.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes (open head) | yes | (d) |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open head) | yes | (c), with exactly the hypothesis (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b |
| 4.3 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | condition (2) |
| 4.3 | ContinuousRankLatticesAndFiltrations §7.1 | yes (open head) | yes | formula; x ∗ y ∈ 𝔉(L) |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.2 | yes (open head) | yes | finite-step filtrations |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes (open head) | yes | (b) dilations |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.4 | yes (open head) | yes | images |
| 5.1 | ContinuousRankLatticesAndFiltrations §8.1 | yes (open head) | yes | ID_deg: opening text of Layer 8, first used in (b); the README says so |
| 5.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes (open head) | yes | as for 5.1 |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes (open head) | yes | the definition, for the weighted subsets |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.4 | yes (open head) | yes | (b) |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | conditions (2)–(4) |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.2 | yes (open head) | yes | finite-step filtrations, 1_S, shifts |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.3 | yes (open head) | yes | dilations |
| 5.3 | ContinuousRankLatticesAndFiltrations §4.2 | yes (open head) | yes | uniqueness of ν |
| 5.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes (open head) | yes | m and M |
| 5.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | (b) |
| 5.3 | ContinuousRankLatticesAndFiltrations §7.1 | yes (open head) | yes | the convolution, for x^X ∗ x^Y |
| 5.3 | MatroidOptimization §4.2 | yes (main) | yes | same formula and same first Check (2, 0, 4) |

The thirteen restated Lean definitions have the bodies of the suppliers' own Lean files, line for line: `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`, `relRank`, `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv`, `degreeIntegral` in ContinuousRankLatticesAndFiltrations; `IsShiftLattice`, `IsSquareIntegrablePoint`, `shiftDist`, `constFiltration` in LatticeSystemsWithRealScalingAndPlaces; `lovaszExtension` in MatroidOptimization. Each is in its own roadmap's namespace, so no fully qualified name is declared twice.

## Declarations of the Lean file

The file has no `variable`, `include` or `section` binder: every declaration carries its own binders, so none can lose one. Types as elaborated (read, not re-elaborated; no Lean was run in this pass).

| declaration | README | context in its own signature | agrees with the README? |
|---|---|---|---|
| 13 restated definitions | Conventions | `[Lattice L]`, `[BoundedOrder L]` or `[CompleteLattice L]` as in the supplier; `[Fintype α]` for `lovaszExtension` | yes, bodies identical to the suppliers' |
| `IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le` | 2.2 | `[Lattice L]`, `h : IsShiftLattice val rank shift base`, four L² points | yes; rank 0: the only L² point is the base, 0 ≤ 0 |
| `filtrationDist_inf_sq_add_filtrationDist_sup_sq_le` | 2.3 | `[CompleteLattice L]`, `hL`, four L² filtrations; ⊓, ⊔ pointwise on `ℝ → L` | yes |
| `filtrationDist_inf_sq_add_filtrationDist_sup_sq_eq` | 2.3(b), first identity | same, two filtrations | yes (C01) |
| `tendsto_filtrationDist_of_ae_tendsto_of_ae_mem_Icc` | 3.1 | `[CompleteLattice L] [MetricSpace L]`, `hd : dist = rankDist val`, `hlim` and `hbd` almost everywhere, `hbd` uniform in i | yes; the metric is tied to rd, so the topology is not arbitrary |
| `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone` | 3.2, increasing | `hmono`, `hF`, `hbdd : BddAbove (range …)` | yes |
| `isSquareIntegrableFiltration_iInf_iSup_and_tendsto_of_monotone` | 3.3, increasing | `hmono` pointwise, `hbdd` against `constFiltration 0` | yes; the limit is the left-regularised join |
| `integrable_and_integral_triangleDefect` | 4.1(a) with Q as in (b) | three L² filtrations; integral on `ℝ × ℝ` | yes; the right side expands to Q (computed below) |
| `supConv_eq_iInf_sup` | 4.2 | two L² filtrations, every c | yes |
| `rankDist_add_rankDist_supConv` | 4.2, vanishing of T | all a, b | yes |
| `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` | 5.3(a) | `[Fintype α]`, any `w` | yes, at the generality the README now states |
| `degreeIntegral_sub_eq_lovaszExtension` | 5.3(b) | any `χ : Set α → ℝ`, any `X` | yes; α empty gives 0 = 0 |

Headline theorems of the Summary: the meet-of-joins formula with the square defect and the vanishing of T; the sorting inequality of exponent 2 for shift lattices and for filtrations, with Pythagoras; monotone and dominated convergence; the bijection and the Lovász identification of 5.3. All are stated; the extremal properties of 4.3(b) are named in the module docstring as following from 4.2. No `set_option`, no sorry'd data, no `lemma`, no `#check` or `#eval`, imports by module, 289 lines.

## The adversarial pass

Machine test, in the lattice of subspaces of 𝔽₂³ with val the dimension (modular, not distributive), on random finite-step filtrations with integer levels in [−3, 3] and exact rational arithmetic: the sorting inequality of 2.3 on 60 random quadruples; Pythagoras on 60 pairs; ∫ T = ‖x‖² + ‖y‖² − ‖z‖² − d(x, y)² + d(z, x)² + d(z, y)² on 25 triples; ⨅_a (x_a ⊔ y_(c−a)) = ⨅_(c′<c) ⨆_b (x_b ⊓ y_(c′−b)) at every c in a quarter-integer grid for 25 pairs; T = 0 at z = x ∗ y on a grid for the same pairs. No failure. The pointwise identity of the route of 4.1(a) was tested as a formal identity on 2000 random values of val at x_a, y_b, z_(a+b) and their pairwise meets, over 49 sign and order cases of (a, b): it holds.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, tails | 1_S | τ = 0, val(S), 0 on a ≤ 0, (0, 1], a > 1; 2∫_0^1 a·val(S) da = val(S), the mass val(S) of μ at 1 | holds | none |
| Conventions, level gaps | const_1, const_0, val(⊤) = v | b < a: v iff 0 < b < a ≤ 1; a ≤ b: needs b ≤ 0 and a > 1, impossible; 2·v/2 = v | holds | none |
| 1.1(d) | chain [0, 1], s = 1, 1/2, 0 for a < 0, = 0, > 0 | in {0, 1} off 0; ⨅_(b<0) s_b = 1 ≠ 1/2 | Check correct | none |
| 1.2(a) | {⊥ < ⊤}: const_c, constants ⊤ and ⊥; val(⊤) = 0 | v·c²/2; c = 2: 2v, ‖const_2‖² = 4v; tails v on a half-line; one point: trivial | holds | none |
| 1.2(b) | squeeze for a > 0 and a ≤ 0; constant ⊤ above const_0 | val(s_a) ≤ val(x_a) + val(y_a); codimension likewise; tail v on (0, ∞) | holds | none |
| 1.2, weighted subsets | w = (1, 2, 3), X = (3/2, −2, 1/2) | 9/4 + 8 + 3/4 = 11 | holds | none |
| 1.3(a) | χ = val, const_c, const_0 | c·v; abs(c)·v = v^(1/2)·(v^(1/2)·abs(c)) | equality | none |
| 1.3(b) | const_1, const_0, 0 < b < a = 1; b = 0 | v·(1 − b) ≤ v; 0 at b = 0 | sharp | none |
| 1.3, Lipschitz Check | x_a = a^(−5/2) for a > 1, χ = u^(1/3) | ∫_1^∞ a^(−3/2) finite; a^(−5/6) not integrable | correct | none |
| 1.4(a) | b = a − r in both I | I(x, y, ·) fills b < a with rel(x_a, y_b); I(y, x, ·) fills a < b with rel(y_b, x_a) | holds | none |
| 1.4(b) | a > A; a < −A; abs(a) ≤ A; a = b = −A; A = 0 | (a − A)·val(x_a); (−A − a)·(val(⊤) − val(x_a)); 0; one point of value val(⊤) − val(x_(−A)); x^0 = const_0 | holds | none |
| 1.4, exponential | C = 7/10, A = 13/10 | 4·e^C·∫_A^∞ (a − A)e^(−a) da = 4e^(C−A); 2e^(−0.6) = 1.09762 | correct | none |
| 2.1(a), (b), (c) | the four substitutions | (x, z, y, y); (x, x, y, x); (x, x ⊓ y, x ⊓ y, y); (x, x ⊔ y, y, y) reduce as claimed; the chain of (c) closes with d a metric on X′ only | holds | none |
| 2.1 Checks | subsets of {1, 2}; projection of ℝ² | 1 + 1 = 2 against 4; φ(1, 1) = (1, 1) against (1/2, 1/2), d(φx, φy) = 0 < √2 | correct | none |
| 2.2 | ℝ: f = 0, g = 3, f′ = 2, g′ = 1; flow in one direction; rank 0 | 1 + 1 ≤ 4 + 4; L² points (a, 0): rel((a, b), shift_r o) → b⁺ and rel(o, shift_r(a, b)) → b⁻ force b = 0, d² = (a − a′)²; base only | holds | none |
| 2.2, route | PartIII §2.1(h) at (F, G, shift_r F′, shift_r G′) and at (F′, G′, shift_r F, shift_r G) | the two ρ inequalities, summed and integrated, are the statement | holds | none |
| 2.3 | 1_(ℓ₁), 1_(ℓ₂) in K², normalised; exponent p; 𝔽₂³ by machine | const_0 and const_1; 1/2 + 1/2 = 1; 1 ≤ 2^(1−p/2) iff p ≤ 2 | holds | none |
| 3.1 | domination on both half-planes; spikes n·1_([0, 1/n²]); truncations | rel((w_i)_a, x_b) ≤ rel(v_a, u_b) = G_(v,u); rel(x_b, (w_i)_a) ≤ rel(v_b, u_a) = G_(u,v); E[X_n²] = 1; Σ n²(1/n² − 1/(n+1)²) ~ Σ 2/n | holds; Checks correct | none |
| 3.2 | ℝ, F_n = n; min(X, n) with P(X ≥ a) = a^(−2); decreasing case | d(n, 0)² = 2∫_0^n (n − r) dr = n²; 2 − 1/n and 1 + 2 log n; ρ_(F_n F) ≤ ρ_(F_0 F), ρ_(F F_n) = 0 | holds | none |
| 3.3 | const_(−1/n); membership of the regularised join in the carrier | d = v^(1/2)/n; join ⊥ at 0, limit ⊤ at 0; squeezed between x_0 and the bound of 3.2, so val(y_a) − c·1_(a<0) integrable | holds | none |
| 4.1(b) | expansion | Mxx + Myy − Mzz − (Mxx + Myy − 2Mxy) + (Mzz + Mxx − 2Mzx) + (Mzz + Myy − 2Mzy) = Q | holds | none |
| 4.1(a) | formal identity, 2000 random values; 𝔽₂³, 25 triples | T/2 equals the six-term sum; ∫ T equals the right side of (b) exactly | holds | none |
| 4.1(c) | each term | +2t·m(x) + t²·val(⊤) + 2t·m(y) − 2t·m(z) | holds | none |
| 4.1 Checks | X = (1, 0, −1), Y = (0, 1, 1), Z = (1, 1, 1), w = (1, 2, 3); three lines, dimension | X + Y − Z = (0, 0, −1), Q = 3; 2 + 2 − 2 = 2 | correct | none |
| 4.2 | two lines; one line twice; X and −X; weighted subsets; 𝔽₂³, 25 pairs | K² for c ≤ 1, 0 after; K², ℓ, 0 on c ≤ 0, (0, 2], c > 2; ⊤ at c = 0; {c ≤ X_i + Y_i}; equality of the two formulas on the grid | holds | none |
| 4.2, route | left-continuity; squeeze at c/2; strong inclusion for t ≤ a and t > a; equal means | ⨅_(c′<c)(x_a ⊔ y_(c′−a)) = x_a ⊔ y_(c−a); both bounds; 0 ≤ 2t·(m(x) + m(y) − m(s)) + t²·val(⊤) for all t forces the coefficient to 0, also when val(⊤) = 0 | holds | none |
| 4.2, Q = 0 from the supplier | §7.2(c) | 2(Mxx + Myy + 2Mxy) − 2(Mxx + Mxy) − 2(Myy + Mxy) = 0 | holds | none |
| 4.3 | const_1 and const_(−1) against x = y = const_0; z_0 = ⊥ for X, −X; f sending every line to ℓ₁ | each fails exactly one inclusion; z fails left-continuity only; f((x ∗ y)_1) = K² against (2·1_(ℓ₁))_1 = ℓ₁ | holds; Checks correct | none |
| 5.1(a) | const_c, c of either sign; 1_S, also S = ⊤, ⊥; flag of 𝔽₂²; β₁ = −1 | c·deg(⊤); deg(S); 1·2 + 3·1 = 5 = 1 + 4; −1 + 4 = 3 = 2 + 1 | holds | none |
| 5.1(b), (c), (d) | [0, 1] ⊂ [0, 2]; a = tb; c > 0 and c < 0 | 1 against a divergent integral of −1; factor t; the strip of length abs(c) contributes c·deg(⊤), and its integrand is integrable when ID_deg(x) converges | holds | none |
| 5.2 | deg′ = 1 off ⊥, const_(−1); spikes deg_n | 0 against −1; n·(1/n) = 1 with deg_n(⊤) = deg_n(⊥) = 0 | Checks correct | none |
| 5.3(a) | α empty; w not positive; X ↦ x^X injective; t = 0; indicator | one family; integrability for every w; x^0 = const_0; x^(1_S) = 1_S | holds | none |
| 5.3(b) | summation by parts; X = (2, 0), (1, 1), (−1, 3); χ = 1; X + c | t_m·deg(U_m) + Σ_(j<m) (t_j − t_(j+1))·deg(U_j); 2, 0, 4; 0; c·(χ(α) − χ(∅)) as in MatroidOptimization §4.2 | holds | none |
| Cor18 comparisons | pairing against M; sum against the meet of joins | mass at (γ_i, δ_j) is r_(i,j) − r_(i+1,j) − r_(i,j+1) + r_(i+1,j+1) by modularity, the mass of ν; for two lines both formulas give const_1 | agree | none |

## Verified sound

- 24 declarations read (13 restated definitions, 11 theorems); 16 numbered sections read in full, each with its parts, route, needs line, Checks and source note; the Conventions, the scope section, the supplier contracts and the References.
- 50 Checks recomputed, all correct.
- 74 supplier citations of the needs lines checked (table above); the five Dependencies paragraphs and the supplier contracts agree with them. Citations in prose also resolve: LatticeSystemsWithRealScalingAndPlaces §1.5, Checks (ℝ with its translations), §1.4, Checks (the flow in one direction, d Euclidean), §2.2(a); ContinuousRankLatticesAndFiltrations §§2.1, 6.2, 6.3, 8.2, Checks; ContinuousRankLatticesAndFiltrationsPartIII §1.2; ContinuousRankLatticesAndFiltrationsPartII §§7.2, 7.3, 8.1, 8.2 for what the scope section says they state.
- 14 Mathlib declarations opened at the pin in the files the contracts name; `MeasureTheory.measurePreserving_prod_add` and `MeasureTheory.measurePreserving_add_prod` are the additive forms generated in `MeasureTheory/Group/Prod.lean`. `TauCeti.FiniteMeasuredSets` is at the pin.
- 70 source locators verified: 64 declaration citations of LSABC26, each found in the file named (Basic.lean, Lovasz.lean, Metric.lean, Sum.lean), and the six of Cor18 (2.2.3 at Cor18 line 229, 2.2.4 at 246, 2.2.9 at 308, with the remark on associativity at line 341, 2.2.10 and the formula in the proof of Lemma 3 at 344–375, 2.3.1 at 399, 2.3.7 at 545). What the README says the source does differently is so: the sum defined as the meet of joins, "not associative in general" (Sum.lean lines 54–60); leastness among filtrations through means (Sum.lean lines 261–265); the sorting statements for metric spaces (Metric.lean line 40); dominated convergence between y and x (Metric.lean lines 415–420); the step integral with value 0 when it diverges (Basic.lean lines 271–276). The outline steps named under the downstream consumers are steps 3 and 8 of the source's own table (LSABC26 lines 111 and 117).
- Ownership, searched by object on main, at the heads of the open roadmap pull requests and in the board's packages: a meet of joins of two filtrations, a sorting inequality of exponent 2, monotone or dominated convergence of filtrations or of L² points, a level gap, a square or triangle defect, a Lovász extension. The sorting inequality of exponent p is only in ContinuousRankLatticesAndFiltrationsPartIII (cited), the Lovász extension only in MatroidOptimization (cited), the finite staircase identity only in ContinuousRankLatticesAndFiltrations §2.1 (named in the scope section, and used as such by ArakelovDegreesOnArithmeticGaussianGeometriesPartII). No second owner.
- Arrangement: the layers do not follow the source's files. Layer 1 joins "Left continuity" and "Tails" of Basic.lean with "Exponential tails", "The integrand" and "The distance" of Metric.lean; Layer 2 is the head of Metric.lean with one instance from its "Three filtrations" and the shift-lattice statement; Layer 3 is its last section; Layer 4 joins "Three filtrations" with Sum.lean; Layer 5, last, is "The mean" of Basic.lean with Lovasz.lean, the second file. The order 1.4 → 3.1, 2.2 → 2.3, 3.2 → 3.3, 4.1 → 4.2 → 4.3 and 4.2, 5.1 → 5.3 is forced by the needs lines.
- Policy: no pull-request number, process word, machine path, gap, HTML comment or extraction line number in the README, the Lean file or the manifest; every section has a source note or says that the statement is the roadmap's own.

## Not verifiable

- That `Suggested.lean` elaborates at the pins: no Lean was run in this pass. I read the file and the elaborated types.
- The journal of Cornut's article: the arXiv text names none; the manifest records Confluentes Math. 10 (2018) with a DOI.
- The numbering of the published version of Cornut's article against arXiv v2: the README cites v2 and says so.
- The venue of the Lovász extension as MatroidOptimization §4.2 cites it (Bach's monograph): not opened.

## Source issues

- none

## For the human reviewers

- Scope: every headline but 5.3(b) is located only in LSABC26 (GitHub lsernau/abc-lean, unrefereed, machine-written by its own description). Decision 1 names the release it rewrites; the texts of that release held here contain no sorting lattice, level gap or triple gap.
- Scope: Cornut's article (Cor18) carries the finite-length objects only (2.2.3, 2.2.9, 2.3.7), none of the headline theorems; its journal venue stands in `sources.toml` from metadata and was not read.
- Scope: the pull request's author (CBirkbeck) matches no source author (Sernau; Alpöge et al.; Cornut). The README marks as its own the shift-lattice statements 2.2 and 3.2, the identification in 4.2 and the statement of 5.3(b).
- Licence: LSABC26's README (line 134) states Apache License 2.0, copyright Anthropic PBC, "except where noted"; `sources.toml` records the source as an author page.
- Licence: `integrable_and_integral_triangleDefect` shares its stem with `RealFiltration.integrable_and_integral_tripleGap` (LSABC26, src/Lib/ValuedLattice/RealFiltration/Metric.lean); the carriers and the statement's form differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7968a2dff9ec4c375d97ef6c13c9070dccbb1073", "job": "RT-ContinuousRankLatticesAndFiltrationsPartIV~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
