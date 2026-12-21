<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40847#issuecomment-7906397579 -->
Red team round 2 pass a (claude) of 7968a2d

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory and measure theory. The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are carried only by LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean, read). Decision 1 names another repository, which LSABC26 says it rewrites; the 816 texts of that release held here have L² filtrations but none of these theorems. Cornut (arXiv version read; journal from the manifest's DOI, not opened) has the finite-length objects only. The author matches no source author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 11 passages compared with 2 sources (five files of LSABC26, and Cor18), none shared; largest share LSABC26, 16 of 20 source notes; contents compared with the section headings of LSABC26's Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent.

**Research link:** The headlines carry to continuous rank lattices the ℝ-filtrations of modular lattices of finite length, with their sum, levelwise lattice and distance (Cornut, 2018, arXiv 1703.08047v2, 2.2.3, 2.2.9, 2.3.7), which LSABC26 (Sernau after Alpöge et al., 2026) names as its reference; 5.3 recovers the Lovász extension of MatroidOptimization §4.2. Rests on the sources read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headline theorems are located only in an unrefereed, machine-written Lean repository that the maintainers' decision does not name. Accepted as to content: no finding (P1 or P2) in this second pass; one format note, not blocking. Every remark of the first round is repaired at this head, and no repair introduced an error. The whole README (564 lines) and the whole Lean file (289 lines) were read again, every Check recomputed, every supplier citation resolved against the supplier as it is now, and every source locator opened.

## Round 1: each remark against this head

Neither first-round pass raised a finding; they made five small corrections and six format notes (three of them shared).

- **Pass a, C01 (1.1(a) rebuilt a limit that ContinuousRankLatticesAndFiltrationsPartIII §4.2(a) states): repaired.** The route of 1.1(a) now reads "L with rd is a metric lattice whose metric is complete (ContinuousRankLatticesAndFiltrations §1.3(c)) … So the first converges to the greatest lower bound g = ⨅_(b<a) s_b of its terms and the second to their least upper bound ⨆_(b>a) s_b (ContinuousRankLatticesAndFiltrationsPartIII §4.2(a))" (README line 48). The need `ContinuousRankLatticesAndFiltrationsPartIII 4.2` is on the needs line of 1.1 (line 53), in the Dependencies paragraph of Layer 1 (line 139) and in the supplier contracts (line 546). Checked against the supplier: its §4.2 assumes a metric lattice with complete metric and no ⊥ or ⊤, and states the convergence of increasing nets with val bounded above and of decreasing nets with val bounded below; the two nets of 1.1(a) have val in [0, val(⊤)]. No new error.
- **Pass a, C02 = pass b, C01 (unused positivity in the Lean statement of 5.3(a)): repaired.** `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` now has `(w : α → ℝ)` and no positivity hypothesis (Lean lines 274–278), and the README says "Neither needs the weights to be positive. The bijection holds for every w : α → ℝ … Positivity is what makes L a continuous rank lattice, which the rest of (a) uses" (line 444). Recomputed: α empty (one family, one X, both sides true); w = 0 on a point (val ≡ 0, both integrands 0); w = (1, −1), X = (0, 2) (a·val(x_a) = −a on (0, 2], 0 after; the other integrand 0); the constant family ⊤ on a point (⨅ = ⊤ ≠ ∅ fails (4), and no X gives it). No new error.
- **Pass a, C03 (`isGreatest_and_isLeast_supConv` followed from 4.2 in a few lines): repaired.** The declaration is gone from the Lean file; 4.3(b) keeps its statement and Checks with no Lean pointer; the list of stated sections in the Conventions no longer has 4.3(b) and says "the extremal properties of 4.3(b), which follow in a few lines from the formula of 4.2 and the definition of convolution" (line 32); the module docstring says the same (Lean lines 49–51); `IsGreatest` and `IsLeast` have left the Mathlib contract (line 520). No README sentence still points at the deleted name.
- **Pass a, N01 (Check-only supplier sections on needs lines): not applied, with a reason that holds.** The repair keeps needs lines to what a statement and its route need, since each item is scheduled as a prerequisite, and the Checks cite their sections in place. I do not raise it again.
- **Pass a, N02 = pass b, N03 (two names for T): repaired.** "triangle defect" throughout (Summary line 7, Conventions lines 22 and 33, 4.1 line 297, 4.2 line 327, both docstrings); "density" no longer occurs.
- **Pass b, C02 (Tau Ceti and the Lovász extension): repaired.** "The pinned Tau Ceti has no Lovász extension, so the companion Lean file restates `lovaszExtension` from MatroidOptimization" (line 524). Checked at the pin: the only occurrences of the name Lovász in Tau Ceti are two bibliography lines of its graph-regularity files.
- **Pass b, N01 (bare section signs): repaired.** Every section sign in running prose now follows its roadmap's name (Conventions lines 18–26, Layer 5 line 385, the paragraph on shift lattices line 485). The remaining bare signs stand in list items that open with the roadmap's name or under a "From …" heading.
- **Pass a, N03 = pass b, N02 (a published comparison): repaired, and the new locators hold.** Four "Classical comparison" sentences cite Cor18. Opened in the arXiv text, version 2: 2.2.3 defines the dilation and the sum as a join of meets over γ₁ + γ₂ = γ (Cor18 lines 229–245); 2.2.4 gives, for a finite Boolean lattice, the bijection with functions on the atoms, as a bijection of the structures with scalar multiplication and sum (lines 246–264); 2.2.9 gives the levelwise meet and join and says that the sum is not associative (lines 308–343); the proof of Lemma 3 in 2.2.10 has the formula γ₁·deg(1) + Σ_(i≥2) (γ_i − γ_(i−1))·deg(f(γ_i)), which is 5.1(a) (lines 371–375); 2.3.1 defines the pairing and 2.3.7 the distance by d² = ‖f‖² + ‖g‖² − 2⟨f, g⟩ (lines 399–420, 545–555). Each sentence says no more than its locator: none attributes a headline of this roadmap to Cor18.

## N01 — The Conventions' description of a shift lattice leaves out the two conditions on the base point

The bullet "Shift lattices" (line 23) lists the rank and the flow and ends with "a base point o"; the route of 3.2 (line 253) then uses val(o) = 0 in its first step, which a reader finds only in LatticeSystemsWithRealScalingAndPlaces §1.1. Adding "with val(o) = 0 and o ≤ shift_s(o) for s ≥ 0" to the bullet would make the route readable from this README.

## Checks of direction and sections

Dependency check, with the options this pass was given (the merge order, the package's README, movable):

```text
depcheck: 59 roadmaps, 208 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartIII and LatticeSystemsWithRealScalingAndPlaces stand directly before this roadmap in the merge order, and MatroidOptimization is on main. ContinuousRankLatticesAndFiltrationsPartII, later in the order, is named only under "Related statements elsewhere" and on no needs line, Dependencies paragraph or supplier contract.

Section check:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The package adds nothing to a supplier (`additions.json` is `{"additions": []}`), states no gap, and the pull request changes only this package's folder (README.md, Suggested.lean, additions.json, metadata.toml, sources.toml and three reports). Every cross-roadmap item of a needs line or a Dependencies paragraph carries the full roadmap name directly before its id; none is a list after a single opener or a shorthand.

## Supplier citations

Every cross-roadmap item of the sixteen needs lines, resolved in this pass against the supplier as it is now: the three open suppliers at the heads of their pull requests, MatroidOptimization on main. 74 rows (52, 10, 11 and 1).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes (open head) | yes | strict increase of val: comparable elements of equal val coincide |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | rd is a metric, for which the limits are taken |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (c) rd is complete; (d) the complete-lattice structure of the ⨅ and ⨆ |
| 1.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | condition (2), which (b) reads as left-continuity |
| 1.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open head) | yes | (g) convergence of a family comparable with its limit, through val |
| 1.1 | ContinuousRankLatticesAndFiltrationsPartIII §4.2 | yes (open head) | yes | (a) monotone nets with bounded val converge to their meet or join; no ⊥ or ⊤ needed |
| 1.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes (open head) | yes | strict increase and val(⊥) = 0: an element of val 0 is ⊥ |
| 1.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (b) the meet of a chain has val the infimum |
| 1.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | conditions (3)–(6) |
| 1.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | yes (open head) | yes | (b) val(a ⊔ b) ≤ val(a) + val(b) when val(⊥) = 0 |
| 1.3 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | (a) triangle inequality and monotonicity of rel, whence its continuity |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | I(x, y, r), at r = 0 |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.2 | yes (open head) | yes | ∫ rd(x_a, y_a) da ≤ val(⊤)^(1/2)·d(x, y) |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes (open head) | yes | (e) rel increases in the first and decreases in the second argument |
| 1.4 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | (a) continuity of rel |
| 1.4 | ContinuousRankLatticesAndFiltrations §3.3 | yes (open head) | yes | (b) the truncation at A, with the same three ranges |
| 1.4 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | the definition of d through I, and (b) for finiteness |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes (open head) | yes | (a) at (x, x ⊔ y, y, y): d(x ⊓ y, y) ≤ d(x, x ⊔ y); pseudometric allowed, p > 0 |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.1 | yes (open head) | yes | shifts preserve ⊓ and ⊔ |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.2 | yes (open head) | yes | (b) ρ_FG integrable on (0, ∞) for L² points |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.4 | yes (open head) | yes | the formula of d |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.5 | yes (open head) | yes | (a) meets and joins of L² points are L² points |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes (open head) | yes | (i), (ii): val is modular and increasing |
| 2.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes (open head) | yes | (h), in the supplier's order (a, a′, b, b′) = (F, G, shift_r F′, shift_r G′) |
| 2.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes (open head) | yes | (a) pointwise meets and joins; (b) L² points = L² filtrations, same d |
| 2.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes (open head) | yes | (a), (b) contraction bounds and uniform continuity |
| 2.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | the distance d |
| 2.3 | ContinuousRankLatticesAndFiltrations §5.3 | yes (open head) | yes | d is a metric on 𝔉(L′) |
| 3.1 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | (a) continuity of rel; (c) continuity of ⊓, whence the closed order |
| 3.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | the distance d |
| 3.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes (open head) | yes | (e) monotonicity of rel, for the domination |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §1.5 | yes (open head) | yes | (a) x ⊓ y and x ⊔ y are L² points (particular case) |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes (open head) | yes | (b) identification, for the particular case |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.1 | yes (open head) | yes | shifts preserve the order and rd; val(base) = 0 |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.2 | yes (open head) | yes | (b) ρ integrable for L² points; the definition of L² points |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.4 | yes (open head) | yes | (d) rd ≤ rank^(1/2)·d; the formula of d |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes (open head) | yes | (iii), (iv), for a real-valued lattice without ⊥, ⊤ |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | (a) rel moves by at most rd in each argument |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (a) the bound of (iii) is the least upper bound |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes (open head) | yes | (a), (b): L_𝔏 with pointwise order, base const_0, distance d |
| 3.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (d) complete lattice; meets and joins of chains |
| 3.3 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | condition (2) for the x_n |
| 3.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | the distance d |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.2 | yes (open head) | yes | (b) triangle inequality for rd: T ≥ 0 |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes (open head) | yes | (b) shift_t as a reparametrisation |
| 4.1 | ContinuousRankLatticesAndFiltrations §4.3 | yes (open head) | yes | (a) total mass val(⊤) and marginals |
| 4.1 | ContinuousRankLatticesAndFiltrations §4.4 | yes (open head) | yes | image measures under reparametrisation |
| 4.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | (c) d² = M(x, x) + M(y, y) − 2M(x, y) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open head) | yes | (a) rd(u, v) = val(u) + val(v) − 2val(u ⊓ v) |
| 4.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes (open head) | yes | (d) b ⊔ ⨅ a_i = ⨅ (b ⊔ a_i) for codirected families |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | condition (2) for y |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.2 | yes (open head) | yes | shift_t x is an L² filtration |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes (open head) | yes | (b) the dilation 2·x, with value x_(c/2) at c |
| 4.2 | ContinuousRankLatticesAndFiltrations §7.1 | yes (open head) | yes | the formula of x ∗ y, and x ∗ y ∈ 𝔉(L) |
| 4.2 | ContinuousRankLatticesAndFiltrations §7.2 | yes (open head) | yes | (b) m(x ∗ y) = m(x) + m(y) |
| 4.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes (open head) | yes | (d) x ≤ y and m(y) ≤ m(x) give x = y |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open head) | yes | (c) triangle equality under (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b |
| 4.3 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | condition (2) for x ∗ y |
| 4.3 | ContinuousRankLatticesAndFiltrations §7.1 | yes (open head) | yes | the formula of x ∗ y |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.2 | yes (open head) | yes | finite-step filtrations: levels β_i, values ⊤ = S₁ ≥ … ≥ S_p |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes (open head) | yes | (b) (t·x)_a = x_(a/t), 0·x = const_0 |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.4 | yes (open head) | yes | images under monotone maps of controlled rank fixing ⊥, ⊤ |
| 5.1 | ContinuousRankLatticesAndFiltrations §8.1 | yes (open head) | yes | ID_deg: defined in the opening text of Layer 8, first used in §8.1(b), as the README says |
| 5.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes (open head) | yes | ID_deg, as for 5.1; (b) for the Checks |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes (open head) | yes | the definition of a continuous rank lattice |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.4 | yes (open head) | yes | (b) measure algebra of a finite measure |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.1 | yes (open head) | yes | conditions (1)–(4) |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.2 | yes (open head) | yes | finite-step filtrations, 1_S, shifts |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.3 | yes (open head) | yes | (b) dilations |
| 5.3 | ContinuousRankLatticesAndFiltrations §4.2 | yes (open head) | yes | uniqueness of ν_(x,y) from its values on quadrants |
| 5.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes (open head) | yes | (a) marginals, for m |
| 5.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes (open head) | yes | (b), (c) d² and M as integrals against ν |
| 5.3 | ContinuousRankLatticesAndFiltrations §7.1 | yes (open head) | yes | x ∗ y, through 4.2 of this roadmap |
| 5.3 | MatroidOptimization §4.2 | yes (main) | yes | the sum over the values t of w of t·(f{t ≤ w} − f{t < w}); on main |

The Dependencies paragraphs of the five layers and the supplier contracts repeat these items and agree with them. Three statements that the routes take from the suppliers were recomputed here rather than read off: the order of the variables in ContinuousRankLatticesAndFiltrationsPartIII §2.1(h), which is rel(a ⊓ a′, b ⊓ b′) + rel(a ⊔ a′, b ⊔ b′) ≤ rel(a, b) + rel(a′, b′), so that the route of 2.2 substitutes correctly; the case F′ = G′ = H of 2.2, which is the inequality of LatticeSystemsWithRealScalingAndPlaces §1.5(a) term for term; and the route of 3.3, where the lattice of LatticeSystemsWithRealScalingAndPlaces §2.4 consists of the decreasing left-continuous families with a ↦ val(y_a) − c·1_(a<0) integrable, ordered pointwise, with base const_0, as 3.3 says.

The restated definitions were compared with the suppliers' Lean files character by character: `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`, `relRank`, `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv` and `degreeIntegral` with ContinuousRankLatticesAndFiltrations; `IsShiftLattice`, `IsSquareIntegrablePoint`, `shiftDist` and `constFiltration` with LatticeSystemsWithRealScalingAndPlaces; `lovaszExtension` with MatroidOptimization on main. The bodies are identical. No declaration of this file has the fully qualified name of a declaration of another roadmap (the namespace is this roadmap's).

## The declarations

The file has no `variable` and no `include`; every declaration carries its own binders, so none can lose one. 13 definitions and structures, 11 theorems.

| declaration | README | carrier and hypotheses in its own signature | agrees with the README |
|---|---|---|---|
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`, `relRank` | Conventions | `[Lattice L]` (`[BoundedOrder L]` for the second), `val : L → ℝ` | yes; bodies of the supplier |
| `IsSquareIntegrableFiltration`, `supConv`, `degreeIntegral` | Conventions | `[CompleteLattice L]` | yes |
| `constFiltration`, `filtrationDist` | Conventions | `[Lattice 𝔏] [BoundedOrder 𝔏]`; `[Lattice L]` | yes |
| `IsShiftLattice`, `IsSquareIntegrablePoint`, `shiftDist` | Conventions | `[Lattice L]`, `val`, `rank`, `shift`, `base` | yes |
| `lovaszExtension` | 5.3 | `[Fintype α]`, `f : Finset α → ℝ` | yes |
| `IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le` | 2.2 | `h : IsShiftLattice …`, four L² points | yes |
| `filtrationDist_inf_sq_add_filtrationDist_sup_sq_le` | 2.3 | `[CompleteLattice L]`, `hL`, four L² filtrations, pointwise ⊓ and ⊔ on `ℝ → L` | yes |
| `filtrationDist_inf_sq_add_filtrationDist_sup_sq_eq` | 2.3(b), first identity | `hL`, two L² filtrations | yes |
| `tendsto_filtrationDist_of_ae_tendsto_of_ae_mem_Icc` | 3.1 | `[CompleteLattice L] [MetricSpace L]`, `hd : dist = rankDist val`, `hx hu hv hw`, two almost-everywhere hypotheses | yes |
| `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone` | 3.2, increasing | `h`, `Monotone F`, L² points, `BddAbove` of the distances to the base | yes |
| `isSquareIntegrableFiltration_iInf_iSup_and_tendsto_of_monotone` | 3.3, increasing | `hL`, `Monotone x`, L² filtrations, `BddAbove` of the distances to `constFiltration 0` | yes |
| `integrable_and_integral_triangleDefect` | 4.1(a) with Q as in (b) | `hL`, three L² filtrations, Lebesgue measure on `ℝ × ℝ` | yes |
| `supConv_eq_iInf_sup` | 4.2 | `hL`, two L² filtrations, `c` | yes |
| `rankDist_add_rankDist_supConv` | 4.2 | `hL`, two L² filtrations, `a b` | yes |
| `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` | 5.3(a) | `[Fintype α]`, `w : α → ℝ` arbitrary, `x : ℝ → Set α` | yes, at the generality line 444 states |
| `degreeIntegral_sub_eq_lovaszExtension` | 5.3(b) | `[Fintype α]`, `χ : Set α → ℝ`, `X` | yes |

I ran no Lean (this pass is read-only); I compared the elaborated type of each of the 24 declarations, as recorded for this head, with its README statement.

Headline theorems of the Summary: the meet-of-joins formula with the vanishing triangle defect and the square defect as an integral (stated: three theorems); the sorting inequality of exponent 2 for shift lattices and for filtrations, with Pythagoras (stated: three); monotone convergence in a shift lattice and for filtrations, and dominated convergence (stated: three); the bijection and the Lovász extension on weighted subsets (stated: two). The extremal properties named in the first headline are not stated, and the module docstring says why. Nothing is padding by the one-tactic probe: the shortest derivation, that of Pythagoras from the inequality, needs two instances of the inequality, a contraction bound, and the closure of L² filtrations under levelwise meets and joins, which is a theorem of another roadmap.

## The adversarial pass

Recomputed in this pass, independently of the first round.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: tails, level gaps | 1_S; const_1 against const_0, total rank v | τ = 0, val(S), 0 on a ≤ 0, (0, 1], a > 1, so 2∫abs(a)τ = val(S); G = v exactly on 0 < b < a ≤ 1, so 2∫G = v = d² | holds | none |
| 1.1 | chain [0, 1], s = 1, 1/2, 0 for a < 0, a = 0, a > 0; [X ≥ a] | limits at 0 are 1 and 0, s_0 = 1/2 ∉ {0, 1}; left limit [X ≥ a], right limit [X > a], distance P(X = a) | holds | none |
| 1.2(a), (b) | two-element lattice, const_c, the constant ⊤; w = (1, 2, 3), X = (3/2, −2, 1/2); squeeze for a ≤ 0 | v·c²/2, at c = 2: 2v and ‖const_2‖² = 4v; constant ⊤ has τ = v on (0, ∞); 9/4 + 8 + 3/4 = 11; val(⊤) − val(x ⊓ y) = (val(⊤) − val x) + (val(⊤) − val y) − (val(⊤) − val(x ⊔ y)) | holds | none |
| 1.3 | const_1, const_0; x_a = a^(−5/2), χ = u^(1/3); χ = val on const_c | left v(1 − b) → v, right v; ∫a^(−3/2) < ∞ and ∫a^(−5/6) = ∞; c·v, abs(c)·v = v^(1/2)·(v^(1/2)·abs(c)) | holds, sharp | none |
| 1.4(b) | a > A; a < −A; abs(a) ≤ A; a = b = −A; A = 0; exponential tails | (a − A)·val(x_a); (−A − a)·(val(⊤) − val(x_a)); 0; one point of value val(⊤) − val(x_(−A)); x^0 = const_0; 2·2e^C∫_A^∞(a − A)e^(−a) da = 4e^(C−A), and 2e^(−3/5) = 1.0976… | holds | none |
| 2.1 | the four quadruples of the routes; subsets of {1, 2}; projection of ℝ² | (x, z, y, y) gives d(x, y)² + d(y, z)² ≤ d(x, z)²; (x, x, y, x) and (x, x ⊓ y, x ⊓ y, y) with d(x ⊓ y, y) ≤ d(x, x ⊔ y) give equality; 1 + 1 = 2 against 4; φ(1, 1) = (1, 1) against (1/2, 1/2) | holds with a pseudometric on X | none |
| 2.2 | ℝⁿ at f = 0, g = 3, f′ = 2, g′ = 1; the flow in one direction; rank 0 | 1 + 1 ≤ 4 + 4; L² points (a, 0), since the two integrands tend to max(b, 0) and max(−b, 0); only the base, 0 ≤ 0 | holds | none |
| 2.3 | 1_(ℓ₁), 1_(ℓ₂) in K² | meet const_0, join const_1; 1/2 + 1/2 = 1 = 1/2 + 1/2 − 2·0; exponent p: 1 ≤ 2^(1−p/2) fails exactly for p > 2 | holds | none |
| 3.1 | the two half-planes of the domination; X_n = n·1_([0, 1/n²]) | rel((w_i)_a, x_b) ≤ rel(v_a, u_b) = G_(v,u)(a, b) for b < a; rel(x_b, (w_i)_a) ≤ rel(v_b, u_a) = G_(u,v)(a, b) for a ≤ b; E[X_n²] = 1; Σ n²(1/n² − 1/(n+1)²) ~ Σ 2/n | holds | none |
| 3.2 | ℝ, F_n = n; min(X, n) with P(X ≥ a) = a^(−2); each step of the route | d(n, 0)² = 2∫_0^n (n − r) dr = n²; E = 2 − 1/n, E[·²] = 1 + 2 log n; val(F_n) ≤ val(F_n ⊔ o) − val(F_n ⊓ o) as val(F_n ⊓ o) ≤ 0; ρ_(F F_n) ≤ ρ_(F F_0) | holds | none |
| 3.3 | const_(−1/n); the lattice of the supplier's §2.4 | d = v^(1/2)/n; levelwise join ⊥ at 0, regularised value ⊤; ⨅_(b<a)⨆_n(x_n)_b ≤ ⨅_(b<a) F_b = F_a for the least upper bound F of 3.2 | holds | none |
| 4.1(a), the pointwise identity of the route | 400 000 random points (X, Y, Z, a, b), half of the coordinates on a grid with ties, in the Boolean model where the seven values of val are independent | T/2 equals the six-term sum at every point | holds | none |
| 4.1(a), (b), (c) | E[(X + Y − Z)²]; shift by t | ‖x‖² + ‖y‖² − ‖z‖² − d(x, y)² + d(z, x)² + d(z, y)² after substituting 2M = ‖·‖² + ‖·‖² − d²; Q + 2t(m(x) + m(y) − m(z)) + t²·val(⊤) | holds | none |
| 4.2 | two lines; one line twice; X and −X; both cases t ≤ a and t > a of the strong inclusion; the quadratic in t | const_1; K², ℓ, 0 on c ≤ 0, (0, 2], c > 2; ⊤ at c = 0; (x_a ⊔ s) ⊓ y_b ≤ x_t ⊔ y_(a+b−t) in both; 2tδ + t²v ≥ 0 for all t forces δ = 0 | holds | none |
| 4.3 | const_1, const_(−1) against x = y = const_0; z_0 = ⊥ for X, −X; f collapsing the lines of K² | each fails exactly one inclusion; z fails left-continuity only; f((x ∗ y)_1) = K² against (u ∗ v)_1 = ℓ₁ | holds | none |
| 5.1 | const_c, c of either sign; 1_S; the flag of 𝔽₂²; β₁ = −1 with deg(K²) = 1, deg(ℓ) = 2; shift_c for c > 0 and c < 0; [0, 1] in [0, 2] | c·deg(⊤); deg(S); 2 + 3 = 5; −1 + 4 = 3 = 2 + 1; deg(x_b) integrable on a bounded interval, value + c·deg(⊤); 1 against a divergent integral of −1 | holds | none |
| 5.2 | deg′ = 1 off ⊥ at const_(−1); deg_n = n on the classes x_a, 0 < a < 1/n | 0 against −1; n·(1/n) = 1 while deg_n → 0 pointwise | holds | none |
| 5.3(a) | α empty; a point with w = 0; w = (1, −1); w = (1, 2), X = (0, 1), Y = (2, 0) | see the first section; d² = 1·4 + 2·1 = 6 | holds for every w | none |
| 5.3(b) | α a point, X = c of either sign; α = {1, 2}, χ = 1 on singletons, X = (2, 0), (1, 1), (−1, 3); χ = 1; α empty | c·(χ(α) − χ(∅)) on both sides; 2, 0, 4; 0 = 0; 0 = 0 | holds | none |

## Verified sound

- 24 declarations read; 16 numbered sections read in full (statement, route, needs line, Checks, source note); 50 Checks recomputed, all correct.
- 74 supplier citations resolved (table above); the three open suppliers were read at the present heads of their pull requests (6bd1b31, 941929c and 48696c9), and every cited section is there under its number.
- 14 Mathlib declarations opened at the pin in the files the supplier contracts name; `MeasureTheory.measurePreserving_prod_add` is (x, y) ↦ (x, x + y) and `MeasureTheory.measurePreserving_add_prod` is (x, y) ↦ (x + y, y), as the contract says, so the two shears of 4.1 are the second and the first followed by the swap.
- 67 source locators opened: all 61 declarations named in the sixteen LSABC26 source notes are in the file each note names (21 in Basic.lean, 21 in Metric.lean, 13 in Sum.lean, 6 in Lovasz.lean); the instance of the sorting inequality of exponent 2 is at Metric.lean line 371 and is proved by integrating the pointwise inequality, as the notes of 2.2 and 2.3 say; the sum is defined as a meet of joins at Sum.lean lines 54–60; the header of RankModule/Filtration.lean speaks of steps 3 to 8, which the repository's README numbers from the Gaussian model to the Witt vanishing theorem, as the paragraph on downstream consumers says. Six Cor18 locators opened (first section above).
- Ownership, by object, against main, the open roadmap pull requests and the board's packages in this checkout: a meet of joins of filtrations, a sorting inequality of exponent 2, monotone or dominated convergence of filtrations or L² points, a level gap or square defect, integrated degrees with their rules, the Lovász extension. The sorting inequality of exponent p is only in ContinuousRankLatticesAndFiltrationsPartIII, the Lovász extension only in MatroidOptimization, the finite staircase identity only in ContinuousRankLatticesAndFiltrations §2.1; all three are cited. ContinuousRankLatticesAndFiltrationsPartII §§7.2, 7.3, 8.1 and 8.2 state what the scope section says and none of the sixteen sections (its §8.1(e), convergence of truncations, appears here only as a Check of 3.1). Sections 2.2 and 3.2 belong to a roadmap that is still a pull request and are stated here with a sentence saying where they belong, as the rule for that case asks.
- Policy: no pull-request number, process word, machine path, extraction line number or gap in the README or the Lean file; `theorem` only; no `set_option`, no sorry'd data, no `#check`; imports by module.

## Not verifiable

- That the Lean file elaborates: no Lean was run in this pass.
- The numbering of the published version of Cornut's article: only the arXiv version 2 was read, and the README says that its numbering is the one used.
- Bach's monograph behind MatroidOptimization §4.2: not opened here; the citation is the supplier's.

## Source issues

- none

## Copyright, licences and scope

Wording. Eleven passages put beside the sources: the statements of 2.1(a) and 2.1(c) (LSABC26 Metric.lean lines 43–45 and 63–64), 1.1(d) (Basic.lean line 245), 3.1 (Metric.lean lines 415–417), 3.3 (Metric.lean lines 451–452), 4.3(b) and (d) (Sum.lean lines 97 and 101–102), the opening of Layer 5 (Basic.lean lines 271–274), the paragraph on downstream consumers (RankModule/Filtration.lean lines 11–18), and the comparison sentences of 4.2 and 5.3 (Cor18 lines 229–240 and 262–264). None reproduces a source. No run of more than three consecutive words is shared outside formulas; "the greatest … z with z_(a+b) ≤ x_a ⊔ y_b for all a, b" in 4.3(b) is a statement the formula forces.

Arrangement. LSABC26 has 16 of the 20 source notes (the other four are the comparisons with Cor18). Its files run Basic, Lovasz, Metric, Sum. Layer 1 joins the opening sections of Basic with the level gap and the truncation formula of Metric; Layer 2 is the head of Metric with one instance from its middle and a statement of this roadmap's own; Layer 3 is the end of Metric; Layer 4 joins the three-filtration section of Metric with Sum; Layer 5 joins the middle of Basic with Lovasz. No layer is a file or a run of sections of one. The needs lines force 1.4 before 3.1 and 4.1, 2.2 before 2.3, 3.2 before 3.3, and 4.1 before 4.2 before 4.3 and 5.3.

Reuse. No table, figure or list is taken over. One theorem name shares its stem with a declaration of the source (below, for the human reviewers).

Source independence: 11 passages compared with 2 sources (five files of LSABC26, and Cor18), none shared; largest share LSABC26, 16 of 20 source notes; contents compared with the section headings of LSABC26's Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent.

Research link: The headlines carry to continuous rank lattices the ℝ-filtrations of modular lattices of finite length, with their sum, levelwise lattice and distance (Cornut, 2018, arXiv 1703.08047v2, 2.2.3, 2.2.9, 2.3.7), which LSABC26 (Sernau after Alpöge et al., 2026) names as its reference; 5.3 recovers the Lovász extension of MatroidOptimization §4.2. Rests on the sources read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory and measure theory. The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are carried only by LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean, read). Decision 1 names another repository, which LSABC26 says it rewrites; the 816 texts of that release held here have L² filtrations but none of these theorems. Cornut (arXiv version read; journal from the manifest's DOI, not opened) has the finite-length objects only. The author matches no source author.

## For the human reviewers

- **Scope.** Every headline except 5.3(b) is located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed, machine-written by its own README); decision 1 names the release it rewrites, not this repository.
- **Scope.** The release named by decision 1, as far as its texts are held here (816 files), has the central notions (L² filtrations) and none of this roadmap's headline theorems: no sorting inequality, Lovász extension or square defect was found in them.
- **Scope.** Source authors: Sernau, Alpöge et al., with Claude; Cornut. None is the pull request's author (CBirkbeck). The README marks the shift-lattice statements 2.2 and 3.2 and the route of 5.3(b) as the roadmap's own.
- **Licence.** LSABC26's README (line 134) states Apache License 2.0, copyright Anthropic PBC, "except where noted"; `sources.toml` records the repository as an author page.
- **Licence.** `integrable_and_integral_triangleDefect` shares its stem with `RealFiltration.integrable_and_integral_tripleGap` (LSABC26, src/Lib/ValuedLattice/RealFiltration/Metric.lean); the two statements are on different carriers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7968a2dff9ec4c375d97ef6c13c9070dccbb1073", "job": "RT-ContinuousRankLatticesAndFiltrationsPartIV~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
