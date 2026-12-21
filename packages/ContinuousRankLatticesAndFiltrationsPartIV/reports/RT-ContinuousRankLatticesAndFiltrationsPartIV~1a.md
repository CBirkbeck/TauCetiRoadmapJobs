<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40847#issuecomment-7904812842 -->
Red team round 1 pass a (claude) of 97ecdf3

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory and measure theory. The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are carried only by LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean). Maintainers' decision 1 names another repository, which LSABC26 says it rewrites; the 813 texts of that release held here contain none of these notions. Cornut (arXiv 1703.08047v2, journal not verified) has the finite-length objects, not these theorems. The author matches no source author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 13 passages compared with 1 source (five files of it), none copied, longest shared run 4 words; largest share LSABC26, 17 of 17 source notes; contents compared with the section headings of its Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent.

**Research link:** The headlines extend to continuous rank lattices the ℝ-filtrations of modular lattices of finite length, with their sum, lattice and CAT(0) metric (Cornut, arXiv 1703.08047v2, 2.2.3, 2.2.9, 2.3.7, Proposition 6), which LSABC26 (Sernau, after Alpöge et al., 2026) names as its reference; 5.3 recovers the Lovász extension of MatroidOptimization §4.2. Rests on sources I read, not on the README.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headline theorems are located only in an unrefereed, machine-written GitHub Lean repository, which the maintainers' decision does not name. No finding (P1 or P2): every statement, Check, route, supplier citation and source locator I could test holds. Three small corrections and three format notes, none blocking.

## C01 — Part (a) of 1.1 is the convergence of monotone nets that ContinuousRankLatticesAndFiltrationsPartIII §4.2(a) already states, and 1.1 proves it again without citing it

An implementer who follows the route of 1.1(a) proves a second time, for the nets b ↑ a and b ↓ a, what the supplier owns in general. ContinuousRankLatticesAndFiltrationsPartIII §4.2(a) (at the head of its open pull request) reads: in a metric lattice whose metric is complete, every decreasing net with val bounded below converges to the greatest lower bound of its terms, and dually; by its §4.1 these lattices are the real-valued ones. The family (s_b)_(b<a), indexed by b increasing to a, is such a decreasing net, and (s_b)_(b>a), indexed by b decreasing to a, is an increasing one with val ≤ val(⊤). The route of 1.1(a) instead rebuilds the limit from ContinuousRankLatticesAndFiltrations §1.3(b) and ContinuousRankLatticesAndFiltrationsPartIII §2.2(a) (README line 48), and the needs line (line 53) names only §2.2 of that roadmap.

Smallest change: let the route of (a) read "the two nets are monotone with val in [0, val(⊤)], so they converge to their meet and their join (ContinuousRankLatticesAndFiltrationsPartIII §4.2(a))", and add `ContinuousRankLatticesAndFiltrationsPartIII 4.2` to the needs line of 1.1, to the Dependencies paragraph of Layer 1 and to the supplier contracts. The statement of 1.1(a) can stay as the form in which 1.1(b)–(d) use it.

## C02 — The Lean statement of 5.3(a) carries the positivity of the weights, but its truth does not use it

In `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` (Suggested.lean line 281) the hypothesis `hw : ∀ i, 0 < w i` is not needed: `IsSquareIntegrableFiltration val x` asks nothing of `val` beyond the two integrability conditions, a family with conditions (1)–(4) in `Set α` is a ↦ {i | a ≤ X i} for X i = sup {a | i ∈ x a} whatever w is, and for such a family a ↦ a·val(x a) vanishes outside a bounded interval for every w (for instance w = 0, or w = (1, −1) on a two-point α: both sides of the equivalence hold for exactly the same x). The README says of 5.3(b) that it "needs no weights" (line 444), which leads a reader to think that (a) does.

The hypothesis is the README's standing one (it is what makes the subsets a continuous rank lattice), so it may stay; then one clause after the sentence of line 444 would say that the equivalence of (a) also holds for every w, positivity being the setting and not an input. Or drop `hw` from the Lean statement.

## C03 — `isGreatest_and_isLeast_supConv` asks an implementer for nothing beyond `supConv_eq_iInf_sup`

The declaration (Suggested.lean line 269) has two halves. The `IsLeast` half holds by unfolding `supConv`, in every complete lattice and for every x and every antitone y, with none of `hL`, `hx`, `hy`: x a ⊓ y b ≤ x a ⊓ y (c′ − a) for c′ < a + b gives the lower inclusion, ⨅_(c″<c) ⨅_(c′<c″) = ⨅_(c′<c) gives left-continuity, and for z in the set each term x β ⊓ y (c′ − β) lies below z c′, so (x ∗ y)_c ≤ ⨅_(c′<c) z c′ = z c. This is the route of 4.3(b) itself (README line 359). The `IsGreatest` half is `supConv_eq_iInf_sup` read termwise: the greatest z with z (a + b) ≤ x a ⊔ y b is c ↦ ⨅ a, x a ⊔ y (c − a) by the definition of a meet.

The acceptance test is therefore already carried by `supConv_eq_iInf_sup` and `rankDist_add_rankDist_supConv`. The author would either delete this declaration from `Suggested.lean` (the README keeps 4.3(b) and its Checks as they are, without the "Lean:" pointer, and the list of stated sections in the Conventions loses "4.3(b)"), or keep it and say in its docstring that it is the form of 4.2 in which consumers use it. The first is the usual treatment of a statement that follows from another in a few lines.

## N01 — Checks use supplier sections that the needs line of their section does not list

The measure algebra of ContinuousRankLatticesAndFiltrations §1.4(b) is used in Checks of 1.1, 1.4, 3.1, 3.2, 4.1, 4.2, 4.3 and 5.2, and is on the needs line of 5.3 only; likewise ContinuousRankLatticesAndFiltrationsPartIII §2.2 in the Checks of 2.1 and 5.2, ContinuousRankLatticesAndFiltrations §7.1 in those of 2.3 and §7.2 in those of 4.3, LatticeSystemsWithRealScalingAndPlaces §§1.5 and 2.4 in those of 3.2, and 5.3 of this roadmap in a Check of 3.3. The supplier contracts do say "used in Checks" for §1.4(b). Marking these on the needs lines as used by the Checks only would make each section's list complete; no cycle arises (the suppliers are earlier, and 5.3 does not need 3.3).

## N02 — One object has two names

The Summary (line 7) calls rd(x_a, z_(a+b)) + rd(z_(a+b), y_b) − rd(x_a, y_b) the "triangle defect", the Conventions, 4.1 and 4.2 call it the "triangle density", and the Lean name is `integrable_and_integral_triangleDefect`. One name throughout would let a reader match the three.

## N03 — A published comparison for the finite-length case is available and not cited

The header comments of the source's Metric.lean and Sum.lean (LSABC26 Metric.lean lines 29–30, Sum.lean lines 27–28) name Cornut, *On Harder–Narasimhan filtrations and their compatibility with tensor products* (arXiv 1703.08047), for lattices of finite length. I read the arXiv version 2: its 2.2.3 defines the sum of two ℝ-filtrations as a join of meets, 2.2.9 the levelwise lattice of filtrations, 2.3.7 the distance, and Propositions 6 and 7 the CAT(0) property and completeness. A "Classical comparison" line with these locators (as the base roadmap gives Loc10) at 2.3, 3.3 and 4.2 would tie the roadmap to the literature. It states none of the headline theorems here (no meet-of-joins formula, no sorting inequality, no convergence theorem), so it is a comparison and not a source.

## Checks of direction and sections

Dependency check (`gate --depcheck … --movable --pr 40847`):

```text
depcheck: 57 roadmaps, 197 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The merge order has ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartIII and LatticeSystemsWithRealScalingAndPlaces directly before this roadmap; MatroidOptimization is on main. ContinuousRankLatticesAndFiltrationsPartII, which is later in the order, is named only under "Related statements elsewhere", never on a needs line or in the supplier contracts.

Section check (`gate --sections`):

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The package adds nothing to a supplier (`additions.json` is `{"additions": []}`), states no gap, and the pull request changes only this package's folder.

## Supplier citations

Abbreviations in this table only: CRLF = ContinuousRankLatticesAndFiltrations, PIII = ContinuousRankLatticesAndFiltrationsPartIII, LS = LatticeSystemsWithRealScalingAndPlaces (each read at the head of its open pull request); MatroidOptimization is written in full and was read on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CRLF 1.1 | yes | yes | strict increase of val, used in (b) |
| 1.1 | CRLF 1.2 | yes | yes | rd is a metric, (b) |
| 1.1 | CRLF 1.3 | yes | yes | (b): meets of codirected sets with their val |
| 1.1 | CRLF 3.1 | yes | yes | condition (2) |
| 1.1 | PIII 2.2 | yes | yes | (a) rd of comparable elements, (g) convergence through val; see C01 for §4.2 |
| 1.2 | CRLF 1.1 | yes | yes | strict increase, val(⊥) = 0 |
| 1.2 | CRLF 1.3 | yes | yes | (b) |
| 1.2 | CRLF 3.1 | yes | yes | conditions (3)–(6) |
| 1.2 | PIII 2.3 | yes | yes | (b) subadditivity under val(⊥) = 0 |
| 1.3 | CRLF 1.2 | yes | yes | (a): rel is Lipschitz for rd by its triangle inequality |
| 1.3 | CRLF 5.1 | yes | yes | I(x, y, 0) |
| 1.3 | CRLF 5.2 | yes | yes | ∫ rd ≤ val(⊤)^(1/2)·d |
| 1.3 | PIII 2.1 | yes | yes | (e) |
| 1.4 | CRLF 1.2 | yes | yes | continuity of rel |
| 1.4 | CRLF 3.3 | yes | yes | (b): the truncation, with the same three cases |
| 1.4 | CRLF 5.1 | yes | yes | the definition of d, and (b) for finiteness |
| 2.1 | PIII 1.1 | yes | yes | (a) at (x, x ⊔ y, y, y) gives d(x ⊓ y, y) ≤ d(x, x ⊔ y) |
| 2.2 | LS 1.1 | yes | yes | shifts preserve ⊓ and ⊔ |
| 2.2 | LS 1.2 | yes | yes | (b) integrability of ρ_FG on (0, ∞) |
| 2.2 | LS 1.4 | yes | yes | the definition of d |
| 2.2 | LS 1.5 | yes | yes | (a): meets and joins of L² points; its inequality is the case F′ = G′ |
| 2.2 | CRLF 1.1 | yes | yes | modularity and monotonicity of val |
| 2.2 | PIII 2.1 | yes | yes | (h) |
| 2.3 | LS 2.4 | yes | yes | (a), (b): pointwise order, L² points = L² filtrations, same distance |
| 2.3 | PIII 1.1 | yes | yes | (a), (b) |
| 2.3 | CRLF 5.1 | yes | yes | d |
| 2.3 | CRLF 5.3 | yes | yes | d is a metric |
| 3.1 | CRLF 1.2 | yes | yes | (a), (c) |
| 3.1 | CRLF 5.1 | yes | yes | d |
| 3.1 | PIII 2.1 | yes | yes | (e) |
| 3.1 | LS 1.5 | yes | yes | for the particular case only |
| 3.1 | LS 2.4 | yes | yes | for the particular case only |
| 3.2 | LS 1.1 | yes | yes | shifts preserve rd; order automorphisms |
| 3.2 | LS 1.2 | yes | yes | (b) |
| 3.2 | LS 1.4 | yes | yes | (d) rd ≤ rank^(1/2)·d |
| 3.2 | CRLF 1.1 | yes | yes | conditions (iii), (iv) |
| 3.2 | CRLF 1.2 | yes | yes | (a); the Lipschitz bound for rel is one step from its triangle inequality |
| 3.2 | CRLF 1.3 | yes | yes | (a): the bound of (iii) is the least upper bound |
| 3.3 | LS 2.4 | yes | yes | the carrier L_𝔏 is as the route describes it |
| 3.3 | CRLF 1.3 | yes | yes | (d) |
| 3.3 | CRLF 3.1 | yes | yes | conditions (1), (2) |
| 3.3 | CRLF 5.1 | yes | yes | d |
| 4.1 | CRLF 1.2 | yes | yes | (b) triangle inequality of rd |
| 4.1 | CRLF 3.3 | yes | yes | (b) shift as a reparametrisation |
| 4.1 | CRLF 4.3 | yes | yes | (a) marginals and total mass; the moments |
| 4.1 | CRLF 4.4 | yes | yes | image measures |
| 4.1 | CRLF 5.1 | yes | yes | (c) |
| 4.1 | PIII 2.2 | yes | yes | (a) |
| 4.2 | CRLF 1.3 | yes | yes | (d) codirected distributive law |
| 4.2 | CRLF 3.1 | yes | yes | condition (2) |
| 4.2 | CRLF 3.2 | yes | yes | shifts are L² filtrations |
| 4.2 | CRLF 3.3 | yes | yes | dilations |
| 4.2 | CRLF 7.1 | yes | yes | the formula |
| 4.2 | CRLF 7.2 | yes | yes | (b); (c) gives Q(x, y; x ∗ y) = 0, recomputed |
| 4.2 | CRLF 8.1 | yes | yes | (d) |
| 4.2 | PIII 2.2 | yes | yes | (c), with exactly the hypothesis (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b |
| 4.3 | CRLF 3.1 | yes | yes | condition (2) |
| 4.3 | CRLF 7.1 | yes | yes | formula, and x ∗ y is an L² filtration |
| 5.1 | CRLF 3.2 | yes | yes | finite-step filtrations |
| 5.1 | CRLF 3.3 | yes | yes | (b) |
| 5.1 | CRLF 3.4 | yes | yes | images |
| 5.1 | CRLF 8.1 | yes | yes | ID_deg is defined in the opening text of Layer 8 and first used in §8.1(b); the README says so |
| 5.2 | CRLF 8.1 | yes | yes | as above |
| 5.3 | CRLF 1.1 | yes | yes | |
| 5.3 | CRLF 1.4 | yes | yes | (b) |
| 5.3 | CRLF 3.1 | yes | yes | conditions (2)–(4) |
| 5.3 | CRLF 3.2 | yes | yes | |
| 5.3 | CRLF 3.3 | yes | yes | |
| 5.3 | CRLF 4.2 | yes | yes | uniqueness |
| 5.3 | CRLF 4.3 | yes | yes | m and M |
| 5.3 | CRLF 5.1 | yes | yes | (b) |
| 5.3 | CRLF 7.1 | yes | yes | |
| 5.3 | MatroidOptimization §4.2 | yes (main) | yes | same formula; its first Check gives 2, 0, 4, as here |

The thirteen restated Lean definitions have, character for character, the bodies of the suppliers' `Suggested.lean` files (`IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`, `relRank`, `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv`, `degreeIntegral` in ContinuousRankLatticesAndFiltrations; `IsShiftLattice`, `IsSquareIntegrablePoint`, `shiftDist`, `constFiltration` in LatticeSystemsWithRealScalingAndPlaces; `lovaszExtension` in MatroidOptimization), each in its own roadmap's namespace, so no fully qualified name is declared twice.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, tails | 1_S | τ = 0, val(S), 0 on a ≤ 0, (0, 1], a > 1; 2∫abs(a)τ = val(S) = M(1_S, 1_S) | holds | none |
| Conventions, level gaps | x = const_1, y = const_0, val(⊤) = v | b < a: rel = v iff a ≤ 1 and b > 0; a ≤ b: never; 2∫G = v = d² | holds | none |
| 1.1(d) | chain [0, 1], s = 1, 1/2, 0 at a < 0, 0, > 0 | s_a ∈ {0, 1} off a = 0, s_0 = 1/2, ⨅_(b<0) = 1 | Check correct | none |
| 1.2(a) | L = {⊥ < ⊤}, const_c; constant ⊤ | ∫abs(a)τ = v·c²/2; c = 2: 2v, ‖const_2‖² = 4v; constant ⊤: τ = v on (0, ∞) | holds | none |
| 1.2, weighted subsets | w = (1, 2, 3), X = (3/2, −2, 1/2) | 9/4 + 8 + 3/4 = 11 | holds | none |
| 1.3(a) | χ = val, const_c, const_0, c of either sign | c·v, abs(c)·v, v^(1/2)·v^(1/2)·abs(c) | equality | none |
| 1.3(b) | const_1, const_0, 0 < b < a = 1; b = 0 | left v(1 − b), right v; at b = 0 left 0 | sharp | none |
| 1.3, non-Lipschitz | x_a = a^(−5/2), χ = u^(1/3) | a·a^(−5/2) integrable, a^(−5/6) not | Check correct | none |
| 1.4(a) | substitution b = a − r in both I | half-planes b < a and a < b, as stated | holds | none |
| 1.4(b) | a > A, a < −A, abs(a) ≤ A, the point a = b = −A | (a − A)val(x_a); (−A − a)(val(⊤) − val(x_a)); 0; one point of value val(⊤) − val(x_(−A)) | holds | none |
| 1.4, exponential | C = 7/10, A = 13/10 | 2∫ = 4e^(C−A); the integral is 2e^(−3/5) = 1.0976… | holds | none |
| 2.1(a), (b), (c) | the four substitutions of the route | (x, z, y, y); (x, x, y, x); (x, x ⊓ y, x ⊓ y, y); (x, x ⊔ y, y, y) each reduce as claimed | holds, with a pseudometric on X | none |
| 2.1 Checks | subsets of {1, 2}; projection of ℝ² | 1 + 1 = 2 against 4; φ(1, 1) = (1, 1) against (1/2, 1/2) | correct | none |
| 2.2 | ℝⁿ: f = 0, g = 3, f′ = 2, g′ = 1; rank 0 | 1 + 1 ≤ 4 + 4; rank 0: only L² point is the base, 0 ≤ 0 | holds | none |
| 2.3 | 1_(ℓ₁), 1_(ℓ₂) in K² | 1/2 + 1/2 = 1; exponent p: 1 ≤ 2^(1−p/2) fails iff p > 2 | holds | none |
| 3.1 | domination by (v, u) and (u, v) in the two half-planes; X_n = n·1_([0, 1/n²]) | rel(w_a, x_b) ≤ rel(v_a, u_b), rel(x_b, w_a) ≤ rel(v_b, u_a); E[X_n²] = 1; Σ n²(1/n² − 1/(n+1)²) ~ Σ 2/n | holds; Check correct | none |
| 3.2 | ℝ with F_n = n; min(X, n) with P(X ≥ a) = a^(−2); rank 0 | d(n, 0)² = 2∫_0^n (n − r) dr = n²; E = 2 − 1/n, E[·²] = 1 + 2 log n | holds; both Checks correct | none |
| 3.3 | const_(−1/n) | d = v^(1/2)/n; levelwise join ⊥ at 0, limit ⊤ at 0 | holds | none |
| 4.1(b) | expansion with d(u, v)² = ‖u‖² + ‖v‖² − 2M(u, v) | the six terms give Q | holds | none |
| 4.1(a), the pointwise identity of the route | all 8 values of (x_a, y_b, z_(a+b)) in a two-element lattice, 49 sign and order cases of (a, b), by machine; these 7 functions span the formal identity | T/2 equals the six-term sum in all 392 cases | holds | none |
| 4.1(c) | E[(X + t + Y − Z)²] | Q + 2t(m(x) + m(y) − m(z)) + t²·val(⊤) | holds | none |
| 4.1 Checks | X = (1, 0, −1), Y = (0, 1, 1), Z = (1, 1, 1), w = (1, 2, 3); three lines | 3·(−1)² = 3; 2 + 2 − 2 = 2 | correct | none |
| 4.2 | two lines; one line twice; X and −X; weighted subsets | const_1; K², ℓ, 0 on c ≤ 0, (0, 2], c > 2; ⊤ at c = 0; {c ≤ X_i + Y_i} | holds | none |
| 4.2, strong inclusion | t ≤ a and t > a | both give (x_a ⊔ s_(a+b)) ⊓ y_b ≤ x_t ⊔ y_(a+b−t) | holds | none |
| 4.3(b) | const_1 and const_(−1) against x = y = const_0; z_0 = ⊥ for X, −X | each fails exactly one inclusion; z fails left-continuity only | holds | C03 |
| 4.3(d) | f sending every line to ℓ₁ | f((x ∗ y)_1) = K², (u ∗ v)_1 = ℓ₁ | Check correct | none |
| 5.1(a) | const_c for c of either sign; 1_S; flag of 𝔽₂²; β₁ = −1 | c·deg(⊤); deg(S); 1·2 + 3·1 = 5; −1 + 4 = 3 = 2 + 1 | holds | none |
| 5.1(b) | [0, 1] ⊂ [0, 2], const_1 | 1 against a divergent integral of −1 | Check correct | none |
| 5.2 | deg′ = 1 off ⊥, const_(−1); deg_n spikes | 0 against −1; n·(1/n) = 1 | Checks correct | none |
| 5.3(a) | α empty; α a point; w not positive | one family, one X; const_X; equivalence unchanged | holds | C02 |
| 5.3(b) | summation by parts; α = {1, 2}, X = (2, 0), (1, 1), (−1, 3); χ = 1; α empty | t_m·deg(α) + Σ(t_j − t_(j+1))·deg(U_j); 2, 0, 4; 0; 0 = 0 | holds | none |

Lean against README, for the twelve theorems: I ran no Lean (this pass is read-only) and compared the elaborated type of each of the 25 declarations with its README statement. Each theorem carries its own binders (`hL`, the filtration hypotheses, the metric of 3.1 tied to rd by `hd`), none depends on a section variable, and the generality is the README's: complete-lattice structure and predicate on functions ℝ → L for filtrations, an arbitrary lattice with `IsShiftLattice` for 2.2 and 3.2, `Set α` over a `Fintype` for 5.3. The only difference found is C02.

## Verified sound

- 25 declarations read (13 restated definitions, 12 theorems); 16 numbered sections read in full, with every part, route and needs line.
- 50 Checks recomputed; all correct.
- 73 supplier citations on needs lines checked against the cited sections (table above); every cited section exists and states what is used. The supplier contracts and the five Dependencies paragraphs agree with the needs lines.
- 14 Mathlib declarations opened at the pin, each in the file the supplier contracts name: `Antitone.countable_not_continuousAt`, `MeasureTheory.StronglyMeasurable.of_countable_not_continuousAt`, `MeasureTheory.Measure.dense_of_ae`, `Antitone.measurable`, `MeasureTheory.Integrable.mono'`, `MeasureTheory.lintegral_prod`, `MeasureTheory.integral_prod`, `MeasureTheory.Measure.measurePreserving_swap`, `MeasureTheory.measurePreserving_prod_add` (the shear (x, y) ↦ (x, x + y)), `MeasureTheory.measurePreserving_add_prod` ((x, y) ↦ (x + y, y)), `MeasureTheory.tendsto_integral_of_dominated_convergence`, `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.integral_comp_mul_left_Ioi`, `integral_comp_neg_Iic`.
- 67 source locators verified in LSABC26: the 62 declarations the sixteen source notes name are in the files named (22 in Basic.lean, 21 in Metric.lean, 13 in Sum.lean, 6 in Lovasz.lean), and so are the structure `RealFiltration`, the lattice of filtrations, the instance of the sorting inequality of exponent 2 (Metric.lean line 371), the sum defined as a meet of joins with its bounds through 2·x and 2·y (Sum.lean lines 56–71) and the header of RankModule/Filtration.lean. What the README says the source does differently is so: the distance defined by the plane integral (Metric.lean line 197), monotone convergence proved for filtrations with a levelwise limit regularised on the left (lines 453–489), leastness proved among filtrations through means (Sum.lean lines 242–263), the step integral as one integral with value 0 when it diverges (Basic.lean lines 271–276), additivity and comparison for finite filtrations only (Lovasz.lean lines 56–79), the sum not associative in general (Sum.lean line 55).
- Headline theorems: the four of the Summary (meet of joins with the square defect and the extremal properties; the sorting inequality of exponent 2 with Pythagoras; monotone and dominated convergence; the bijection and the Lovász extension of 5.3) are all stated in `Suggested.lean`, and its docstring says so. No `set_option`, no sorry'd data, no `lemma`, imports by module, one module docstring, a docstring on every declaration.
- Ownership: searched the open roadmap pull requests and main, by object, for a meet of joins, a sorting inequality, monotone and dominated convergence of filtrations, a level gap or square defect, and the Lovász extension. The sorting inequality of exponent p is only in ContinuousRankLatticesAndFiltrationsPartIII (cited), the Lovász extension only in MatroidOptimization (cited), the finite staircase case only in ContinuousRankLatticesAndFiltrations §2.1 (named in the scope section); ContinuousRankLatticesAndFiltrationsPartII §§7.2, 7.3, 8.1, 8.2 state what the scope section says they state, and none of the sixteen sections here. LatticeSystemsWithRealScalingAndPlaces §2.2(a) states completeness of the L² points; 3.2 here states the least upper bound and convergence of a bounded monotone sequence, which that section does not. Sections 2.2 and 3.2, which belong to a roadmap that is still a pull request, are stated here with the sentence saying where they belong, as the rule for such a supplier asks.
- Policy: no pull-request number, process word, machine path or gap in the README or the Lean file.

## Not verifiable

- That `Suggested.lean` elaborates under the pins: no Lean was run in this pass; I read the elaborated types and the file, and did not elaborate it again.
- The journal of Cornut's article: the arXiv text names none.
- The refereed venue of the Lovász extension as MatroidOptimization §4.2 cites it (Bach's monograph): not opened here.

## Source issues

- none

## Copyright, licences and scope

Wording: thirteen passages put beside the source: the statement and the route of 2.1(c) (Metric.lean lines 63–68), 1.1(d) (Basic.lean line 245), 1.3(b) (Basic.lean lines 330–331), the level-gap convention (Metric.lean lines 131–134), the statement of 3.1 (Metric.lean lines 415–417), 3.3 (Metric.lean lines 451–452), the measure-algebra Check and the route of 4.1 (Metric.lean lines 300–302 and 312–316), 4.3(b) and (d) (Sum.lean lines 18–19 and 101–102), the opening of Layer 5 (Basic.lean lines 271–274), the downstream paragraph (RankModule/Filtration.lean lines 11–18) and the docstring of `integrable_and_integral_triangleDefect` (Metric.lean line 322). None reproduces the source; the longest shared run outside formulas is four words ("a triangle of area", in the Check of 4.1). The route of 2.1(c) uses the source's letters u, v, m, M for the same four points, in sentences of its own.

Arrangement: all 17 source notes are to LSABC26. Its four files run: Basic (left continuity, tails, filtrations, their lattice, indicators, the step integral and the mean, shifts, constants, scaling, finite filtrations, truncation), Lovasz, Metric (sorting lattices of exponent 2, exponential tails, the integrand, the distance, the law of cosines, three filtrations, convergence), Sum. The layers do not follow them: Layer 1 joins the first two sections of Basic with three of Metric; Layer 2 takes the head of Metric and an instance from its middle, and adds the shift-lattice statement; Layer 3 is the end of Metric; Layer 4 joins "three filtrations" of Metric with Sum; Layer 5, last, is the middle of Basic with Lovasz. The order 1.4 → 3.1, 2.2 → 2.3, 3.2 → 3.3, 4.1 → 4.2 → 4.3 → 5.3 is forced by the needs lines.

Reuse: no table, figure or list is taken over. One Lean name shares its stem with the source (reported below).

Source independence: 13 passages compared with 1 source (five files of it), none copied, longest shared run 4 words; largest share LSABC26, 17 of 17 source notes; contents compared with the section headings of its Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent.

Research link: The headlines extend to continuous rank lattices the ℝ-filtrations of modular lattices of finite length, with their sum, lattice and CAT(0) metric (Cornut, arXiv 1703.08047v2, 2.2.3, 2.2.9, 2.3.7, Proposition 6), which LSABC26 (Sernau, after Alpöge et al., 2026) names as its reference; 5.3 recovers the Lovász extension of MatroidOptimization §4.2. Rests on sources I read, not on the README.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory and measure theory. The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are carried only by LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean). Maintainers' decision 1 names another repository, which LSABC26 says it rewrites; the 813 texts of that release held here contain none of these notions. Cornut (arXiv 1703.08047v2, journal not verified) has the finite-length objects, not these theorems. The author matches no source author.

## For the human reviewers

- **Scope.** Every headline but the Lovász extension is located only in LSABC26 (GitHub lsernau/abc-lean, unrefereed, machine-written by the README's own reference entry); decision 1 names alpoge-anon-claude, not this repository.
- **Scope.** Authors named by the source: Sernau, Alpöge et al., with Claude. None is the pull request's author (CBirkbeck). The statements of 2.2, 3.2 for shift lattices and of 5.3(b) are marked in the README as the roadmap's own.
- **Licence.** LSABC26's repository README (line 134) states Apache License 2.0, copyright Anthropic PBC; `sources.toml` records the source as an author page.
- **Licence.** `integrable_and_integral_triangleDefect` shares its stem with `RealFiltration.integrable_and_integral_tripleGap` (LSABC26, src/Lib/ValuedLattice/RealFiltration/Metric.lean); the statements are on different carriers.
- **Scope.** Cornut's article, the source's own reference for finite length, is not cited by the README (N03); I read its arXiv version only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "97ecdf39e0ae47c515e09594248a2560f694fb47", "job": "RT-ContinuousRankLatticesAndFiltrationsPartIV~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
