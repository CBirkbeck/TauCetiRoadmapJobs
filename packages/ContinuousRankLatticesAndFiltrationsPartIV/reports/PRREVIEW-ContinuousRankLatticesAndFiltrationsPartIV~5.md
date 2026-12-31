# Review of ContinuousRankLatticesAndFiltrationsPartIV (pull request #7652 at e083750)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, which is about ownership and not about the mathematics: this head states shift lattices, their L² points, their distance and the shift lattice of decreasing families as its own, while the open roadmap LatticeSystemsWithRealScalingAndPlaces, earlier in the merge order, states and owns the same objects, and neither names the other. The mathematics of the new text of 2.2 and 2.3, and of every other section, was recomputed and holds; the build, the dependency check and the section check pass. There is one small correction and one format note. The licence of the Lean development the statements are located in is left for a human.

## R01 (P2) — Shift lattices, their L² points and distance, and the shift lattice of decreasing families have two owners: this roadmap and LatticeSystemsWithRealScalingAndPlaces

A reader who needs a shift lattice finds two roadmaps that each define it and each claim it, and an implementer formalising both builds the same definitions and the same six lemmas twice, with nothing saying which is the one to cite.

The scope section here (line 515) says "This roadmap owns: … shift lattices: their L² points and shifted relative ranks, the distance of L² points as a metric, the closure of the L² points under meets and joins and the bound of rd by rank^(1/2)·d, and the shift lattice of decreasing families", and the module docstring of `Suggested.lean` (lines 37–38) calls `IsShiftLattice`, `IsSquareIntegrablePoint` and `shiftDist` "this roadmap's own definitions". LatticeSystemsWithRealScalingAndPlaces (open pull request #7030, `TauCetiRoadmap/LatticeSystemsWithRealScalingAndPlaces/README.md` at its head 48696c9), which the merge order places before this roadmap, states all of it in its Layer 1, "Shift lattices and their L² points":

- its 1.1 (line 41) is the definition and the facts of 2.2(a) here (the shifts preserve ⊓, ⊔, rel and rd; rank ≥ 0);
- its 1.2 (line 64) is the L² points and ρ_FG with the properties of 2.2(b), (c);
- its 1.4 (line 108) is the distance, with (b) the metric and (d) rd ≤ rank^(1/2)·d, that is 2.2(e), (f);
- its 1.5(a) (line 139) is the closure under meets and joins of 2.2(d);
- its 2.4 (line 237) is the shift lattice of decreasing left-continuous families with integrable val(y_a) − val(⊤)·[a < 0], whose L² points are the L² filtrations, with ρ_xy = I(x, y, r) and the same distance: 2.3(d), (e) here.

Its `Suggested.lean` (lines 192–212) declares the three definitions with the same fields. The README here does not mention that roadmap, and that roadmap does not mention this one. What is this roadmap's alone is the four-point inequality of 2.2 and the monotone convergence of 3.2: that roadmap has only the three-point inequality (its 1.5(a)) and completeness (its 2.2).

The smallest change is to cite the owner, as the head before this one did: in 2.2, 2.3, 3.2 and 3.3, cite LatticeSystemsWithRealScalingAndPlaces §§1.1, 1.2, 1.4, 1.5 and 2.4 for the definitions and for (a)–(f) and 2.3(d), (e) on the `*Needs:*` lines, in the layer's Dependencies and in the supplier contracts; drop the ownership item of line 515 and the sentence of line 521; and say in the Lean docstring that the three definitions are restated from that roadmap. If instead this roadmap is to be the owner, so that it does not wait for that pull request, the ownership has to move in both texts: that roadmap's 1.1, 1.2, 1.4(b), (d), 1.5(a) and 2.4 cite 2.2 and 2.3 here, this roadmap comes before it in the merge order, and the scope section here names it as the consumer. Either is sound; two unlinked owners is not.

## C01 — The Summary does not say what the roadmap is a supplier for, and the description names an end goal the README does not give

The description's block says "It is a supplier. The end goal is the theorems of the Alpöge et al. proofs in their readable Lean edition: abc with an explicit constant, effective Mordell, Vojta's conjecture in bounded degree", with counts of 35 theorem files and 33 through the Witt vanishing theorem. The README's Summary opens with what the roadmap builds and names no end goal; only the section on downstream consumers (line 508) says that the source development's steps from the Gaussian model to the Witt vanishing theorem compute with L² filtrations. A reader of the README alone cannot tell that it serves anything, and the two counts appear nowhere in the folder.

The Summary's first two sentences would say what the files support: that the calculus is what the steps from the Gaussian model to the Witt vanishing theorem of LSABC26 use, towards its theorems (abc with an explicit constant, Vojta's conjecture in bounded degree), no roadmap being named for them yet. The description's block then follows the README, without the counts or with a locator for them.

## N01 — The Check "A pointwise inclusion does not make T vanish" of 4.1 still does not say that the three lines are distinct

In the third Check of 4.1 (line 352), T(a, b) = 2 + 2 − 2 = 2 is for three distinct lines of K²; with ℓ₃ = ℓ₁ ≠ ℓ₂ the stated inclusions hold and T = 0 + 2 − 2 = 0. "Three distinct lines" would settle it.

## Previous findings

The previous review (of ab9806e) had no finding.

- Its format note on the Check of 4.1, "T(a, b) = 2 + 2 − 2 = 2": not repaired (line 352 is unchanged); carried as N01.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §§1.1, 1.2, 1.3 and 3.1 | yes | yes | strict increase of val; rd a metric; 1.3(c) completeness; condition (2) |
| 1.1 | ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 4.2 | yes | yes | 2.2(g) comparable families; 4.2(a) monotone nets, no ⊥ or ⊤ assumed |
| 1.2 | ContinuousRankLatticesAndFiltrations §§1.1, 1.3 and 3.1 | yes | yes | 1.3(b) codirected meets with val; conditions (3)–(6) |
| 1.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | yes | yes | (b) subadditivity under val(⊥) = 0 |
| 1.3 | ContinuousRankLatticesAndFiltrations §§1.2, 5.1 and 5.2 | yes | yes | 5.2 is the bound by val(⊤)^(1/2)·d; I(x, y, r) defined in 5.1 |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (e) monotonicity of rel |
| 1.4 | ContinuousRankLatticesAndFiltrations §§1.2, 3.3 and 5.1 | yes | yes | truncation as stated in 3.3(b); 5.1(b) finiteness |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (a) for a pseudometric and every p > 0 |
| 2.2 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.2 | yes | yes | both stated for real-valued lattices, no bounds assumed |
| 2.2 | ContinuousRankLatticesAndFiltrationsPartIII §§2.1 and 2.2 | yes | yes | 2.1(b), (d), (e), (f), (h) and 2.2(a), for an isotone valuation on any lattice |
| 2.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (a), (b) |
| 2.3 | ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 3.1, 3.2, 5.1 and 5.3 | yes | yes | 1.3(d) has b ⊔ ⨅ a_i = ⨅ (b ⊔ a_i) for codirected families |
| 3.1 | ContinuousRankLatticesAndFiltrations §§1.2 and 5.1 | yes | yes | 1.2(c) joint continuity |
| 3.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (e) |
| 3.2 | ContinuousRankLatticesAndFiltrations §§1.1, 1.2 and 1.3 | yes | yes | 1.3(a) stated for real-valued lattices |
| 3.3 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1 and 5.1 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.2, 3.3, 4.3, 4.4 and 5.1 | yes | yes | 4.3(a) marginals and mass; 4.4 image measures; 5.1(c) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (a) |
| 4.2 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 3.3, 7.1, 7.2 and 8.1 | yes | yes | 7.2(b), (c); 8.1(d) |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (c), with the hypothesis in the form used |
| 4.3 | ContinuousRankLatticesAndFiltrations §§3.1 and 7.1 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 3.4 and 8.1 | yes | yes | ID_deg is in the opening text of Layer 8, as the README says |
| 5.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1, 1.4, 3.1, 3.2, 3.3, 4.2, 4.3, 5.1 and 7.1 | yes | yes | 4.2 uniqueness; moments after 4.3 |
| 5.3 | MatroidOptimization §4.2 | yes (on main) | yes | same formula and same Lean body |

The first two roadmaps were read at the heads of the open pull requests that add them (6aa627a and 10dd52d).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Decreasing families | chain [0,1] with s = 1, 1/2 at 0, 0; s_a = [X ≥ a] | ⨅_(b<0) s_b = 1 ≠ 1/2 and {0,1} closed; limits [X ≥ a], [X > a] at rd P(X = a) | holds | none |
| 1.2 Tails | {⊥ < ⊤}, const_2; w = (1,2,3), X = (3/2, −2, 1/2); constant ⊤ | v·c²/2 = 2v, 4v = ‖const_2‖²; 9/4 + 8 + 3/4 = 11; tail v on (0, ∞) | holds | none |
| 1.3 Lipschitz, Markov | const_1, const_0, b → 0 and b = 0; x_a = a^(−5/2), χ = u^(1/3) | v(1 − b) ≤ v, 0 at b = 0; ∫a^(−3/2) = 2 finite, a^(−5/6) not integrable | holds | none |
| 1.4 Plane integral, truncation | const_1, const_0; C = 7/10, A = 13/10 | G = v on a triangle of area 1/2, 2∫G = v; 2e^(−3/5) = 1.0976, bound 4e^(C−A) | holds | none |
| 2.1 Consequences | quadruples (x,z,y,y), (x,x,y,x), (x,x⊓y,x⊓y,y), (x,x⊔y,y,y) | each reduces to the line of the route; {1,2}: 1 + 1 = 2 against 4; projection: d = 0 < √2 | holds | none |
| 2.2 (a)–(f), new text | ℝ³ and the one-direction flow, 40 000 random F, G, h; rank 0; two added rules of rel | σ(0) − σ(h) ≤ h·rank: 0 violations; rank 0: L² points = {o}, both sides 0; rules: difference val((a⊔b)⊓(a⊔c)) − val(a) ≥ 0 | holds | R01 (ownership only) |
| 2.2 Sorting inequality | ℝ, 20 000 random quadruples; f = 0, g = 3, f′ = 2, g′ = 1 | 0 violations; 1 + 1 ≤ 4 + 4 | holds | none |
| 2.3 Filtrations; (d), (e), new text | two lines of K²; exponent p = 3; const in L_0; X with P(X ≥ a) = a^(−2) | 1/2 + 1/2 = 1; 1 ≤ 2^(−1/2) false; 2∫_0^1 v(1 − r) dr = v; E[X] = 2, E[min(X,n)²] = 1 + 2·log n | holds | R01 (ownership only) |
| 3.1 Dominated convergence | spikes n·1_[0,1/n²]; truncation at a = −A | E[X_n²] = 1; Σ(2n+1)/(n+1)² = ∞; (x^A)_(−A) = ⊤ so A > abs(a) is needed, as written | holds | none |
| 3.2 Monotone convergence, L² points | ℝ with F_n = n; min(X, n) in L_0 | d = n unbounded; val_0 = 2 − 1/n < 2 with d² = 1 + 2·log n | holds | none |
| 3.3 Monotone convergence, filtrations | const_(−1/n) | d = v^(1/2)/n; levelwise join ⊥ at 0, limit const_0 has ⊤ at 0 | holds | none |
| 4.1 Square defect | pointwise identity T/2 = six level gaps on weighted subsets of 4 points, 20 000 random (w, X, Y, Z, a, b) incl. integer ties; w = (1,2,3) | 0 mismatches; Q = 3·(−1)² = 3; (c): coefficients 2t(m(x)+m(y)−m(z)) + t²·val(⊤) | holds | N01 |
| 4.2 Meet of joins | weighted subsets, 5 000 random (X, Y, c) at exact breakpoints; 1_ℓ twice; two lines | meet = {i : c ≤ X_i + Y_i}: 0 mismatches; ℓ on (0, 2]; const_1 | holds | none |
| 4.3 Extremal properties | x = y = const_0 against const_1, const_(−1); f sending lines to ℓ₁ | z_1 = ⊤ > ⊥; x_0 ⊓ y_0 = ⊤ > z_0 = ⊥; f(K²) = K² > ℓ₁ = (2·1_(ℓ₁))_1 | holds | none |
| 5.1 Finite-step formula | flag in 𝔽₂²; negative level, deg(K²) = 1, deg(ℓ) = 2 | 1·2 + 3·1 = 5; −1 + 4 = 3 = 2 + 1 directly | holds | none |
| 5.2 Convergence, comparison | deg = 0, deg′ = 1 off ⊥, x = const_(−1); spiking deg_n | 0 against −1; n·(1/n) = 1 while deg_n → 0 | holds | none |
| 5.3 Lovász extension | 3 000 random (χ, X) on 4 points; χ = 1 on singletons of {1,2}; empty α | 0 mismatches; 2, 0, 4; both sides 0 | holds | none |
| Lean, 10 theorems | `simp`/`aesop` and `rfl` in place of each `sorry` | none closes | not padding | none |

- Source locators: 66 declarations of LSABC26 found in the files the README names (Basic.lean 22, Metric.lean 24 with the two instances, Sum.lean 14, Lovasz.lean 6), and the downstream file read; 6 Cor18 locators read (LSABC26 Metric.lean lines 46, 57, 65, 135, 303, 323, 371, 418, 453; Cor18 lines 229, 246, 308, 341, 344, 399, 545).
- Library declarations opened at the pin: 15 Mathlib names of the supplier contracts, each in the file the README gives; the two shears are `(x, x + y)` and `(x + y, y)` as described. No Lovász extension, shift lattice or real-valued lattice in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved: 25 rows above, all found and stating what is used.
- Automatic checks: all passed at this head; dependency check `depcheck: 164 roadmaps, 1140 edges, 0 problem(s)`; section check `sections: 0 finding(s)` (citations read at the open heads of ContinuousRankLatticesAndFiltrations and ContinuousRankLatticesAndFiltrationsPartIII). No change outside the folder; `core = true` present.
- Elaboration: `Suggested.lean` elaborates with 10 `sorry` warnings and nothing else; the 23 elaborated signatures were compared with the README statements, no binder lost; the Lean statements are unchanged since the previous head (comments only).
- Downstream use: the sorting inequality on 𝔉(L) with closure under levelwise ⊓ and ⊔, 4 clauses: continuous rank lattice → ContinuousRankLatticesAndFiltrations §1.1; L² filtrations → its §3.1; closure → 2.3(e); inequality and Pythagoras → 2.3, 2.3(b). Written in scratch against `Suggested.lean`: elaborates, no extra hypothesis.
- Downstream use: convolution under a join-preserving map, 4 clauses: x ∗ y → ContinuousRankLatticesAndFiltrations §7.1; formula → 4.2; inclusions and extremality → 4.3(a), (b); map → 4.3(d). Scratch statement elaborates. Limits: 3.1 and 3.3, both stated in Lean.
- Filed text: none found.
- Pull request text: title and prose agree with the head (new roadmap; suppliers now the base roadmap and Part III; shift lattices defined here); C01 is the one remark.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces, DimensionModulesAndDefinableSubspaces; shift lattices, their L² points and distance and the shift lattice of filtrations are shared with LatticeSystemsWithRealScalingAndPlaces, which is their owner (R01); convolution, distance and integrated degrees: ContinuousRankLatticesAndFiltrations; the cone and the truncation limit: Part II; nothing else shared.

Source independence: 10 passages compared with 2 sources, none shared beyond formulas of a few words; largest share LSABC26, about 75 of about 85 locators; contents compared with LSABC26's four files: independent (Metric.lean feeds all five layers and Basic.lean Layers 1, 2 and 5, so no layer corresponds to a file).

Research link: the README's comparison is Cornut (2018), where ℝ-filtrations of a finite-length modular lattice carry this distance, sum and degree extension for Harder–Narasimhan theory; the L² generality and the meet-of-joins formula are those of the Lean development LSABC26 (Sernau, after Alpöge et al., 2026). Rests on the README and both sources.

Scope: in scope by a maintainers' decision — a maintainer's decision that this pull request is in scope meets the test of published mathematics, which fails on its own: the headlines are located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed), and 2.2, 3.2 and 5.3(b) are the roadmap's own statements. Field: lattice theory and integration. Cor18 read as arXiv 1703.08047v2. No cited author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- The description's counts, 35 theorem files importing this calculus and 33 through the Witt vanishing theorem: the README of LSABC26 lists the theorems and the steps but no import graph.
- Cor18's journal pagination: read as arXiv 1703.08047v2, whose numbering the README cites.

## Source issues

- none

## For the human reviewers

- Licence: the statements are located in lsernau/abc-lean (src/Lib/ValuedLattice/RealFiltration), restated on other carriers with other names and binders; its NOTICE says Apache 2.0 and its README "Copyright 2026 Anthropic PBC".
