# Review of ContinuousRankLatticesAndFiltrationsPartIV (pull request #7652 at ab9806e)
**Verdict:** accepted

**Summary.** Accepted: no finding. All 16 sections, their Checks and the 10 Lean statements were recomputed and hold, including the pointwise identity behind the square defect (4.1) and the meet-of-joins formula (4.2) on its degenerate cases; every source locator and every supplier section cited was opened and states what is used. There is one small correction (a sentence of the description) and one format note, neither blocking. Left for a human: the licence of the Lean development the statements are located in.

## C01 — The description calls every other roadmap named in the README a consumer, and one is neither

The description says "everything else named in the README is a consumer, not a prerequisite". The README also names ContinuousRankLatticesAndFiltrationsPartII, under "Related statements elsewhere" in the scope section (lines 499–500): it builds the cone of L² filtrations and owns the CAT(0) geometry, and it neither uses this roadmap nor is used by it. A reader of the description would take it for a consumer and look for a dependency that does not exist. The sentence would be right as "everything else named in the README is a consumer or a related roadmap, not a prerequisite".

## N01 — The Check "A pointwise inclusion does not make T vanish" of 4.1 does not say that the three lines are distinct

In the third Check of 4.1 (line 317) the value T(a, b) = 2 + 2 − 2 = 2 is for three distinct lines ℓ₁, ℓ₂, ℓ₃ of K²; with two of them equal T is 0. The Check of 2.3 says "for distinct lines"; the same two words here would make the computation unambiguous.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: tail, level gap | τ of 1_S; G for const_1, const_0, both orientations | 2∫ a·val(S) on (0,1] = val(S) = ‖1_S‖²; G = v on 0<b<a≤1, 2∫G = v = d²; other orientation v on unbounded region | holds | none |
| 1.1 Decreasing families | chain [0,1], s = 1, 1/2 at 0, 0; [X ≥ a] | ⨅_(b<0) s_b = 1 ≠ 1/2, {0,1} closed, fails only at 0; limits [X≥a], [X>a], rd = P(X=a) | holds | none |
| 1.2 Tails | {⊥<⊤}, const_c, c = 2 and c < 0; w=(1,2,3), X=(3/2,−2,1/2); constant ⊤ | ∫abs(a)τ = v·c²/2 both signs, 4v = ‖const_2‖²; 9/4+8+3/4 = 11 = Σw·X²; tail v on (0,∞) | holds | none |
| 1.3 Lipschitz, Markov | const_1, const_0, b→0 and b=0; x_a = a^(−5/2), χ = u^(1/3); χ = val | v(1−b) ≤ v, at b=0 left side 0; ∫a^(−3/2) < ∞ but a^(−5/6) not integrable; c·v and abs(c)·v = v^(1/2)·d | holds | none |
| 1.4 Plane integral, truncation | measure algebra; a > A, a < −A, abs(a) ≤ A incl. a = b = −A; C=7/10, A=13/10 | area of Y<b<a≤X is (X−Y)²/2; inner integrals (a−A)val(x_a), (−A−a)(val⊤−val x_a), 0; 2e^(−3/5) = 1.0976 | holds | none |
| 2.1 Consequences | quadruples (x,z,y,y), (x,x,y,x), (x,x⊓y,x⊓y,y); {1,2} with count and with its root; diagonal projection | each quadruple reduces as stated; 1+1 = 2 vs 4 (exp. 1), 1+1 = 2 (root); φ(x⊔y) = (1,1) ≠ (1/2,1/2), d(φx,φy) = 0 < √2 | holds; pseudometric suffices on X | none |
| 2.2 Shift lattices | ℝⁿ, f=0,g=3,f′=2,g′=1; one-direction flow on ℝ²; rank 0 | 1+1 ≤ 4+4; L² iff second coordinate 0, d² = (a−a′)²; rank 0 forces only the base | holds | none |
| 2.3 Filtrations | two lines of K²; x′=y′=const_0 at exponent p; 1_ℓ ⊔ 1_ℓ | 1/2+1/2 = 1 = d²; 1 ≤ 2^(1−p/2) fails for p > 2; join 1_ℓ, convolution 2·1_ℓ | holds | none |
| 3.1 Dominated convergence | G_(w_i,x) on both half-planes; spikes n·1_[0,1/n²]; truncations at a = −A | ≤ G_(v,u) and ≤ G_(u,v); E[X_n²] = 1, Σ(2n+1)/(n+1)² = ∞; (x^A)_(−A) = ⊤, so A > abs(a) needed, as written | holds | none |
| 3.2 Monotone convergence, L² points | ℝ, F_n = n; min(X,n) with P(X≥a) = a^(−2); bound from (iii) is the lub | d = n, no bound; val = 2−1/n, d² = 1+2·log n; val(b⊓c) ≥ val(b) gives b ≤ c | holds | none |
| 3.3 Monotone convergence, filtrations | const_(−1/n); one-point lattice | levelwise join ⊥ at 0, limit const_0 has ⊤ at 0; d = v^(1/2)/n; trivial case d = 0 | holds | none |
| 4.1 Square defect | pointwise identity T/2 = six level gaps, 400 000 random and boundary (a,b,X,Y,Z); w=(1,2,3); three distinct lines | 0 mismatches; Q = 3·(−1)² = 3; expansion of (b) equals Q; T = 2+2−2 = 2 | holds | N01 |
| 4.2 Meet of joins | two lines, c ≤ 1 and c > 1; X, −X at c = 0; 1_ℓ twice; Q(x,y;x∗y) by 7.2(c) | K² then ℓ₁ ⊓ ℓ₂ = 0, so const_1; ⊤ against inner joins ⊥; ℓ on (0,2]; 2S−2S = 0 | holds | none |
| 4.3 Extremal properties | const_1 and const_(−1) against const_0 ∗ const_0; z with z_0 = ⊥; f collapsing lines | lower holds / upper fails at 1; upper holds / lower fails at 0; [X=a] null; f(K²) = K² vs ℓ₁ | holds | none |
| 5.1 Finite-step, maps, shifts | flag in 𝔽₂²; β₁ = −1 with deg(ℓ) = 2; [0,1] ⊂ [0,2]; shift_c 1_S | 1·2+3·1 = 5; −1+4 = 3 = 2+1; ∫(1−2) over a ≤ 0 diverges; c·deg⊤+deg S both ways | holds | none |
| 5.2 Convergence, dependence | deg′ = 1 off ⊥, const_(−1); spiking deg_n on uniform X | 0 vs −1; ID = n·(1/n) = 1 while deg_n → 0 | holds | none |
| 5.3 Lovász extension | α empty; χ on {1,2} at (2,0), (1,1), (−1,3); summation by parts; w not positive; w=(1,2) | both sides 0; 2, 0, 4 both ways; t_m·deg U_m + Σ(t_j−t_(j+1))·deg U_j; (1)–(4) do not involve val; 4+2 = 6 | holds | none |
| Lean: 10 theorems | README statement against elaborated type, binder by binder | same hypotheses and conclusions; 3.1 ties the metric by `hd`; 5.3 for every `w`, as line 444 says | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §§1.1, 1.2, 1.3 and 3.1 | yes, at its open head | yes | strict monotonicity; rd a metric; §1.3(c) completeness; condition (2) |
| 1.1 | ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 4.2 | yes, at its open head | yes | §2.2(g) comparable families; §4.2(a) monotone nets |
| 1.2 | ContinuousRankLatticesAndFiltrations §§1.1, 1.3 and 3.1 | yes | yes | §1.3(b) val of a codirected meet; conditions (3)–(6) |
| 1.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | yes | yes | (b) subadditivity with val(⊥) = 0 |
| 1.3 | ContinuousRankLatticesAndFiltrations §§1.2, 5.1 and 5.2 | yes | yes | continuity of rel; I(x, y, 0); the L¹ bound |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (e) monotonicity of rel |
| 1.4 | ContinuousRankLatticesAndFiltrations §§1.2, 3.3 and 5.1 | yes | yes | truncation in §3.3(b); definition of d and §5.1(b) |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (a) at (x, x⊔y, y, y) gives d(x⊓y, y) ≤ d(x, x⊔y) |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §§1.1, 1.2, 1.4 and 1.5 | yes, at its open head | yes | shifts preserve ⊓, ⊔; §1.2(b) integrability; definition of d; §1.5(a) sublattice |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | val modular and increasing |
| 2.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (h), for an isotone valuation |
| 2.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes | yes | (b): L² points are the L² filtrations, distance is d |
| 2.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (a), (b) |
| 2.3 | ContinuousRankLatticesAndFiltrations §§5.1 and 5.3 | yes | yes | d; d is a metric |
| 3.1 | ContinuousRankLatticesAndFiltrations §§1.2 and 5.1 | yes | yes | §1.2(c) continuity of ⊓ |
| 3.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (e) |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §§1.5 and 2.4 | yes | yes | for the particular case only, as the Dependencies say |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §§1.1, 1.2 and 1.4 | yes | yes | §1.4(d) rd ≤ rank^(1/2)·d |
| 3.2 | ContinuousRankLatticesAndFiltrations §§1.1, 1.2 and 1.3 | yes | yes | (iii), (iv); §1.3(a) the bound is the least one |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes | yes | elements: left-continuous decreasing families with integrable val − c·1_(a<0) |
| 3.3 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1 and 5.1 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.2, 3.3, 4.3, 4.4 and 5.1 | yes | yes | §4.3(a) marginals and mass; §4.4 image measures; §5.1(c) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (a) |
| 4.2 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 3.3, 7.1, 7.2 and 8.1 | yes | yes | §1.3(d) codirected law; §7.2(b); §8.1(d) |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (c), with exactly the hypothesis (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b |
| 4.3 | ContinuousRankLatticesAndFiltrations §§3.1 and 7.1 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 3.4 and 8.1 | yes | yes | ID_deg is defined in the opening text of Layer 8, as the README says |
| 5.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1, 1.4, 3.1, 3.2, 3.3, 4.2, 4.3, 5.1 and 7.1 | yes | yes | §1.4(b) measure algebra; uniqueness of §4.2 |
| 5.3 | MatroidOptimization §4.2 | yes, on main | yes | the sum over values; rules for indicators, w + c, c·w |

- Source locators checked against the text: 70 LSABC26 declarations (Basic.lean, Lovasz.lean, Metric.lean, Sum.lean, and the header of RankModule/Filtration.lean), all present, 40 read with their statements; Cor18 2.2.3, 2.2.4, 2.2.9, 2.2.10 (Lemma 3 and its proof), 2.3.1, 2.3.7 in arXiv v2, all as described.
- Library declarations opened at the pin: the 14 Mathlib names of the supplier contracts, each in the file named (`measurePreserving_prod_add` and `measurePreserving_add_prod` are the additive forms generated in `MeasureTheory/Group/Prod.lean`, checked with `#check`); no Lovász extension in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: the 30 rows above; the 13 restated definitions have the bodies of the suppliers' Lean files (compared textually).
- Dependency check: `depcheck: 60 roadmaps, 214 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder. `core = true` with topic `math.RA` is right.
- Elaboration: `Suggested.lean` elaborates with 10 `sorry` warnings and nothing else; it has no `variable` line, and the elaborated types were compared with the README. One-tactic probe (`simp`, `rfl`, `exact?`): 10 of 10 stay open.
- Headlines: 2.2, 2.3, 3.1, 3.2, 3.3, 4.1(a), 4.2 (formula and vanishing defect), 5.3(a), (b) are stated; Pythagoras and the extremal properties are three-line corollaries of stated theorems and the docstring says so; none is declared not statable.
- Downstream use: sorting inequality for filtrations (2.3), 4 clauses: continuous rank lattice → ContinuousRankLatticesAndFiltrations §1.1; L² filtrations → its §3.1; levelwise ⊓, ⊔ → Mathlib's pointwise lattice; d → its §5.1. Downstream use: limits (3.1, 3.3), 4 clauses: almost-every-level convergence for rd → its §1.2(b); bounds u, v → hypotheses; bounded distance to const_0 → its §§3.2, 5.1; the limit family → 3.3.
- Downstream use: convolution (4.2, 4.3), 3 clauses: x ∗ y → ContinuousRankLatticesAndFiltrations §7.1; meet over all real a → its §1.3(d); the two inclusions → 4.3(a). All three are in `Suggested.lean` or follow from it as the docstring says.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces, DimensionModulesAndDefinableSubspaces; convolution, d and ID_deg are owned by the first and cited; the cone and the truncation limit by PartII (a Check only here); the three-point inequality by LatticeSystemsWithRealScalingAndPlaces §1.5(a), which 2.2 extends; nothing is owned twice.

Source independence: 12 passages compared with 2 sources, none shared; largest share LSABC26, 70 of 78 locators; contents compared with LSABC26 (four files): independent — Layer 1 draws on two files, the rules of 2.1 open the source's metric file while its square defect precedes its sorting instance, and Layer 5 comes last here.

Research link: the README's comparison is Cornut (2018), where ℝ-filtrations of a finite-length modular lattice carry this distance, sum and degree extension for Harder–Narasimhan theory; the L² generality and the meet-of-joins formula are those of the Lean development LSABC26 (Sernau, after Alpöge et al., 2026). Rests on the README and both sources.

Scope: in scope by a maintainers' decision — a maintainer's decision that this pull request is in scope meets the test of published mathematics, which fails on its own: the headlines are located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed), and 2.2, 3.2 and 5.3(b) are the roadmap's own statements. Field: lattice theory and integration. Cor18 read as arXiv 1703.08047v2. No cited author matches the pull request's.

## Not verifiable

- The description's count "Each of its 35 theorem files has this calculus among its imports, 33 of them through the Witt vanishing theorem": the import graph of the source repository was not read; the README does not make this claim.
- Cor18's journal pagination (Confluentes Math. 10 (2018), 3–49): the arXiv v2 text was read, whose numbering the README uses; the journal's page was not opened this round.

## Source issues

- none

## For the human reviewers

- Licence: the statements are located in lsernau/abc-lean (src/Lib/ValuedLattice/RealFiltration), restated on other carriers with other names and binders; its NOTICE says Apache 2.0 and its README "Copyright 2026 Anthropic PBC".
