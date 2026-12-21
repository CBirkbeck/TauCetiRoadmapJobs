<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40847#issuecomment-7904832936 -->
Red team round 1 pass b (claude) of 97ecdf3

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory and measure theory (mathematics). The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are located only in LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean, commit 6b1a33c, read). Maintainers' decision 1 names another repository, which LSABC26's own README says it rewrites; the decision is not stretched to it. The Lovász extension is cited through MatroidOptimization §4.2 (venue not verified here). The pull request's author matches no author of the source.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 passages compared with 1 source (four files of LSABC26), none shared beyond formulas and standard names; largest share LSABC26, 16 of 16 source locator paragraphs (61 declarations); contents compared with the section headings of LSABC26's Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent (pairs under "Verified sound").

**Research link:** 5.3 identifies integrated degrees on weighted subsets with the Lovász extension as MatroidOptimization §4.2 states it after Bach's monograph. The other headlines are the calculus of filtrations that LSABC26 (Sernau, after Alpöge et al., 2026) uses from its Gaussian model on; its Sum.lean names Cornut (2018, arXiv 1703.08047) for finite length. Rests on the README and on LSABC26, read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headline targets other than the Lovász extension are located only in an unrefereed Lean repository that the maintainers' decision does not name. No finding (no P1, no P2). Two small corrections and three format notes, none blocking. All 16 README targets and all 25 declarations of `Suggested.lean` were read in full; every statement was recomputed on the instances listed in the table below, every supplier citation was opened at the supplier's current text, every Mathlib declaration was opened at the pin, and all 61 source declarations cited were found in the files the README names.

Source independence: 9 passages compared with 1 source (four files of LSABC26), none shared beyond formulas and standard names; largest share LSABC26, 16 of 16 source locator paragraphs (61 declarations); contents compared with the section headings of LSABC26's Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent (pairs under "Verified sound").

Research link: 5.3 identifies integrated degrees on weighted subsets with the Lovász extension as MatroidOptimization §4.2 states it after Bach's monograph. The other headlines are the calculus of filtrations that LSABC26 (Sernau, after Alpöge et al., 2026) uses from its Gaussian model on; its Sum.lean names Cornut (2018, arXiv 1703.08047) for finite length. Rests on the README and on LSABC26, read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory and measure theory (mathematics). The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are located only in LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean, commit 6b1a33c, read). Maintainers' decision 1 names another repository, which LSABC26's own README says it rewrites; the decision is not stretched to it. The Lovász extension is cited through MatroidOptimization §4.2 (venue not verified here). The pull request's author matches no author of the source.

## C01 — The positivity hypothesis of the Lean bijection of 5.3(a) is not used by the statement it stands in

A reader of `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` (README 5.3(a), `Suggested.lean` line 281) will take `hw : ∀ i, 0 < w i` for a hypothesis the equivalence needs, and an implementer will look for where to use it. It is used nowhere: the predicate `IsSquareIntegrableFiltration` does not ask that `val` make the lattice a continuous rank lattice, its conditions (1)–(4) do not mention `val`, and its two integrability conditions hold for every family a ↦ {i : a ≤ X_i} whatever `w` is, because `val (x a)` is the empty sum for a > max X and `val ⊤ − val (x a) = 0` for a ≤ min X, and the integrands are bounded step functions in between. Instance: α a one-point type and w = 0 (so `val` = 0, not strictly monotone); both sides of the equivalence still hold for x = x^X and fail together for any x not of that form, for example the constant family ⊤, where `iInf_eq_bot` fails and no X exists. The README is right that positivity is what makes the subsets a continuous rank lattice; the Lean statement simply does not depend on it.

The smallest change would be one clause in the docstring (and in the sentence after "Lean:" in 5.3, line 444) saying that positivity makes the lattice a continuous rank lattice and that the equivalence itself holds for every `w`, as the README already says of (b); or the hypothesis could be dropped. Either is fine.

## C02 — "Tau Ceti: no declaration is used" is true at the pin, and worth one more clause for the port

The supplier section on Tau Ceti (line 524) and the Conventions (line 29) say that `lovaszExtension` is restated because the Lean file imports no roadmap. At the pin this is right: I searched the pinned Tau Ceti for a Lovász extension and for a file `Combinatorics/Optimization/LovaszExtension.lean` and found neither. The progress note that travels with an open revision of MatroidOptimization describes a library declaration `TauCeti.lovaszExtension` in a later Tau Ceti. When the pin reaches it, the restated definition should give way to the import, and the reason given ("the Lean file imports no roadmap") would no longer be the reason. Nothing to change now; a clause "at the pinned Tau Ceti no Lovász extension exists" in line 524 would make the sentence checkable.

## N01 — Bare section signs in the Conventions read as this roadmap's own sections

In the Filtrations bullet of the Conventions (line 19), "(§3.2)", "(§3.3)", "(§4.2)", "(§4.3)", "(§5.1)", "(§7.1)", "(§7.2(b))" are sections of ContinuousRankLatticesAndFiltrations, but this roadmap has its own 3.2, 3.3, 4.2, 4.3 and 5.1, on other subjects (its 3.3 is monotone convergence, not truncation). The sentence opens with the roadmap's name, so a careful reader recovers it; writing the name before each sign, as every `*Needs:*` line already does, removes the doubt.

## N02 — A refereed comparison for the convolution exists and is named by the source

LSABC26's Sum.lean header names Cornut, *On Harder–Narasimhan filtrations and their compatibility with tensor products* (2018, arXiv 1703.08047), §§2.2.3, 2.2.9, 2.3.5 and 2.3.7, as the reference for lattices of finite length (LSABC26 Sum.lean lines 27–28 of the extraction). I did not read Cornut's text. A "classical comparison" line at 4.2, of the kind the base roadmap gives for Loc10 and Li21, would connect the headline to refereed literature; it is an offer, since the locators would have to be checked against that text first.

## N03 — The Lean name of 4.1 uses a third word for the integrand

The README calls T the "triangle density" (Conventions, 4.1) and the Summary calls it the "triangle defect"; the Lean theorem is `integrable_and_integral_triangleDefect`. One word in the three places would help a reader match prose to statement.

## Supplier citations of the sections

Suppliers opened: ContinuousRankLatticesAndFiltrations (CRLF), ContinuousRankLatticesAndFiltrationsPartIII (PIII) and LatticeSystemsWithRealScalingAndPlaces (LS) at the heads of their open pull requests; MatroidOptimization (MO) on main. All four precede this roadmap in the merge order or are on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CRLF 1.1 | yes | yes | (ii) strict monotonicity, val ≥ 0 |
| 1.1 | CRLF 1.2 | yes | yes | rd a metric (b) |
| 1.1 | CRLF 1.3 | yes | yes | (b) meets of codirected sets with val the infimum |
| 1.1 | CRLF 3.1 | yes | yes | condition (2) |
| 1.1 | PIII 2.2 | yes | yes | (a) rd of comparable elements, (g) convergence through val |
| 1.2 | CRLF 1.1 | yes | yes | (i), (ii), val(⊥) = 0 |
| 1.2 | CRLF 1.3 | yes | yes | (b) |
| 1.2 | CRLF 3.1 | yes | yes | conditions (3)–(6) |
| 1.2 | PIII 2.3 | yes | yes | (b) val(a ⊔ b) ≤ val(a) + val(b), under val(⊥) = 0 |
| 1.3 | CRLF 1.2 | yes | yes | (a) gives continuity of rel |
| 1.3 | CRLF 5.1 | yes | yes | I(x, y, 0) |
| 1.3 | CRLF 5.2 | yes | yes | ∫ rd ≤ val(⊤)^(1/2)·d |
| 1.3 | PIII 2.1 | yes | yes | (e) |
| 1.4 | CRLF 1.2 | yes | yes | (a) |
| 1.4 | CRLF 3.3 | yes | yes | (b) truncation at A |
| 1.4 | CRLF 5.1 | yes | yes | definition of d, finiteness (b) |
| 2.1 | PIII 1.1 | yes | yes | (a) at (x, x ⊔ y, y, y) gives d(x ⊓ y, y) ≤ d(x, x ⊔ y) |
| 2.2 | LS 1.1 | yes | yes | shifts preserve ⊓, ⊔ |
| 2.2 | LS 1.2 | yes | yes | (b) integrability of ρ_FG on (0, ∞) |
| 2.2 | LS 1.4 | yes | yes | definition of d |
| 2.2 | LS 1.5 | yes | yes | (a) meets and joins of L² points; its inequality is the case F′ = G′ |
| 2.2 | CRLF 1.1 | yes | yes | (i), monotone val |
| 2.2 | PIII 2.1 | yes | yes | (h), with the arguments in the order the route uses |
| 2.3 | LS 2.4 | yes | yes | (a), (b): levelwise order, L² points = L² filtrations, same d |
| 2.3 | PIII 1.1 | yes | yes | (a), (b) |
| 2.3 | CRLF 5.1 | yes | yes | d |
| 2.3 | CRLF 5.3 | yes | yes | d is a metric |
| 3.1 | CRLF 1.2 | yes | yes | (a), (c) |
| 3.1 | CRLF 5.1 | yes | yes | d |
| 3.1 | PIII 2.1 | yes | yes | (e) |
| 3.1 | LS 1.5 | yes | yes | (a), for the particular case |
| 3.1 | LS 2.4 | yes | yes | for the particular case |
| 3.2 | LS 1.1 | yes | yes | shifts are order automorphisms preserving rd |
| 3.2 | LS 1.2 | yes | yes | (b) |
| 3.2 | LS 1.4 | yes | yes | (d) rd ≤ rank^(1/2)·d, stated for L² points |
| 3.2 | CRLF 1.1 | yes | yes | (iii), (iv) |
| 3.2 | CRLF 1.2 | yes | yes | (a), (b) |
| 3.2 | CRLF 1.3 | yes | yes | (a) |
| 3.3 | LS 2.4 | yes | yes | L_𝔏 with first-moment integrability, base const_0 |
| 3.3 | CRLF 1.3 | yes | yes | (d) |
| 3.3 | CRLF 3.1 | yes | yes | condition (2) |
| 3.3 | CRLF 5.1 | yes | yes | d |
| 4.1 | CRLF 1.2 | yes | yes | (b) triangle inequality |
| 4.1 | CRLF 3.3 | yes | yes | (b) shift as a reparametrisation |
| 4.1 | CRLF 4.3 | yes | yes | (a) marginals and total mass; m and M |
| 4.1 | CRLF 4.4 | yes | yes | image measure, with ψ the identity |
| 4.1 | CRLF 5.1 | yes | yes | (c) |
| 4.1 | PIII 2.2 | yes | yes | (a) |
| 4.2 | CRLF 1.3 | yes | yes | (d) distributivity over codirected meets |
| 4.2 | CRLF 3.1 | yes | yes | condition (2) |
| 4.2 | CRLF 3.2 | yes | yes | shift_t x is an L² filtration |
| 4.2 | CRLF 3.3 | yes | yes | dilations 2·x |
| 4.2 | CRLF 7.1 | yes | yes | formula of x ∗ y, x ∗ y ∈ 𝔉(L) |
| 4.2 | CRLF 7.2 | yes | yes | (b); (c) gives Q(x, y; x ∗ y) = 0, recomputed |
| 4.2 | CRLF 8.1 | yes | yes | (d) |
| 4.2 | PIII 2.2 | yes | yes | (c), hypothesis in the order the route uses |
| 4.3 | CRLF 3.1 | yes | yes | condition (2) |
| 4.3 | CRLF 7.1 | yes | yes | formula |
| 5.1 | CRLF 3.2 | yes | yes | finite-step filtrations with levels and values |
| 5.1 | CRLF 3.3 | yes | yes | (b) |
| 5.1 | CRLF 3.4 | yes | yes | images under maps of controlled rank |
| 5.1 | CRLF 8.1 | yes | yes | ID_deg is defined in the opening text of Layer 8 and used in 8.1(b), as the README says |
| 5.2 | CRLF 8.1 | yes | yes | same; (b) for the Check |
| 5.3 | CRLF 1.1 | yes | yes | definition |
| 5.3 | CRLF 1.4 | yes | yes | (b) |
| 5.3 | CRLF 3.1 | yes | yes | conditions (2)–(4) |
| 5.3 | CRLF 3.2 | yes | yes | finite-step, 1_S, shift |
| 5.3 | CRLF 3.3 | yes | yes | dilation |
| 5.3 | CRLF 4.2 | yes | yes | uniqueness of ν |
| 5.3 | CRLF 4.3 | yes | yes | m, M |
| 5.3 | CRLF 5.1 | yes | yes | (b) |
| 5.3 | CRLF 7.1 | yes | yes | convolution |
| 5.3 | MatroidOptimization §4.2 | yes | yes | definition as a sum over the values of w; first Check has the values 2, 0, 4 |

The remark after 3.3 also names PIII §1.2 and CRLF §6.2: both exist and state what the remark says (completeness from monotone Cauchy sequences for a metric with a sorting inequality of some exponent p > 0; completeness of 𝔉(L)).

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, tails | 1_S | τ = 0, val(S), 0 on (−∞,0], (0,1], (1,∞); 2∫ = val(S) = ∫ s² dμ_(1_S) | holds | none |
| Conventions, level gaps | const_1, const_0 | v on 0 < b < a ≤ 1, area 1/2, 2∫G = v = d² | holds | none |
| Conventions, Q and 4.1(b) | expansion by M(u,v) = (‖u‖²+‖v‖²−d²)/2 | ‖x‖²+‖y‖²−‖z‖²−d(x,y)²+d(z,x)²+d(z,y)² | holds | none |
| 1.1(d) | chain [0,1], s = 1, 1/2 at 0, 0 | s_0 = 1/2 ∉ {0,1}; ⨅_(b<0) s_b = 1 ≠ 1/2 | Check sound | none |
| 1.2(a) | two-element lattice, const_2; constants ⊤, ⊥ | ∫ abs(a)τ = 2v, 2·2v = 4v = ‖const_2‖²; tail v on a half-line | holds | none |
| 1.2(b) squeeze | a > 0 and a ≤ 0 | val(s) ≤ val(x)+val(y); v−val(s) ≤ (v−val x)+(v−val y) by (i) | holds | none |
| 1.2 Check, weighted subsets | w = (1,2,3), X = (3/2,−2,1/2) | 9/4 + 8 + 3/4 = 11 | holds | none |
| 1.3(b) Markov | const_1, const_0, 0 < b < a = 1; b = 0 | left v(1−b), right v; left 0 at b = 0 | holds, sharp | none |
| 1.3 Check, Lipschitz | x_a = a^(−5/2), χ = u^(1/3) | ∫ a^(−3/2) < ∞; a^(−5/6) not integrable | holds | none |
| 1.4(b) | a > A, a < −A, abs(a) ≤ A, the point a = b = −A | (a−A)val(x_a); (−A−a)(v−val x_a); 0 off one point | holds | none |
| 1.4 Check, exponential | C = 7/10, A = 13/10 | 2e^(−3/5) = 1.0976, bound 4e^(C−A) | holds | none |
| 2.1(a), (b) | substitutions (x,z,y,y), (x,x,y,x), (x,x⊓y,x⊓y,y) | each side reduced as in the route | holds | none |
| 2.1 Checks | subsets of {1,2}, A = {1}, B = {2}; diagonal projection | 2 against 4; with √: 1+1 = 2; φ(x⊔y) = (1,1) ≠ (1/2,1/2) | hold | none |
| 2.2 (Lean and README) | ℝ, f=0, g=3, f′=2, g′=1; rank 0 (only the base) | 1+1 ≤ 4+4; 0 ≤ 0 | holds | none |
| 2.3 inequality, Pythagoras | K², 1_(ℓ₁), 1_(ℓ₂) | 1/2 + 1/2 = 1; exponent p: 1 ≤ 2^(1−p/2) fails for p > 2 | holds | none |
| 3.1 (Lean and README) | X_n = n·1_[0,1/n²]; truncations | E[X_n²] = 1, Σ(2n+1)/(n+1)² = ∞; x^A between const_0 ⊓ x and const_0 ⊔ x | holds; negative control sound | none |
| 3.2 (Lean and README) | ℝ, F_n = n; min(X,n) with P(X ≥ a) = a^(−2); rank 0 | d = n unbounded; val = 2 − 1/n, d² = 1 + 2 log n; constant sequence | holds | none |
| 3.3 (Lean and README) | const_(−1/n); measure algebra, sup X_n | join ⊤ on a < 0, ⊥ on a ≥ 0, regularised to const_0; [X ≥ a] | holds | none |
| 4.1(a) pointwise identity | a,b > 0 with b < a; a,b ≤ 0 with a ≤ b; all eight atoms of (A,B,C) | both sides val(z)−val(x⊓z)−val(y⊓z)+val(x⊓y) | holds | none |
| 4.1(c) | expansion with the marginals | Q + 2t(m(x)+m(y)−m(z)) + t²·val(⊤) | holds | none |
| 4.1 Checks | X=(1,0,−1), Y=(0,1,1), Z=(1,1,1), w=(1,2,3); three lines | Q = 3; T = 2+2−2 = 2 | hold | none |
| 4.2 formula, T = 0 | two lines; one line twice; X, −X; weighted subsets | const_1; 2·1_ℓ; ⊤ at 0; family of X+Y | holds | none |
| 4.2 route | strong inclusion for t ≤ a and t > a; PIII 2.2(c) rederived | rd(a,c)+rd(c,b) = rd(a,b) from val(a⊓c)+val(b⊓c) = val(c)+val(a⊓b) | holds | none |
| 4.3(b) (Lean and README) | const_0 ∗ const_0 against const_1, const_(−1); X, −X with z_0 = ⊥ | each inclusion alone fails as stated; leastness fails without left-continuity | holds | none |
| 4.3(d) | f collapsing the lines of K² to ℓ₁ | f((x∗y)_1) = K², (u∗v)_1 = ℓ₁ | negative control sound | none |
| 5.1(a) | β₁ ≥ 0 and β₁ < 0; flag of 𝔽₂²; K², ℓ with deg 1, 2 | β₁·deg(⊤) in both cases; 2+3 = 5; −1+4 = 3 = 2+1 | holds | none |
| 5.1(b), (d) | inclusion [0,1] → [0,2]; shift of 1_S | 1 against a divergent integral; deg(S)+c·deg(⊤) both ways | hold | none |
| 5.2(b), (c) | deg = 0, deg′ = 1 off ⊥, const_(−1); spikes deg_n | 0 against −1; ID = 1 for all n | hold | none |
| 5.3(a) (Lean) | α empty; one point with w = 0 | both sides true for the one family; equivalence independent of w | holds; C01 | docstring clause |
| 5.3(b) (Lean and README) | α = {1,2}, χ = 1 on singletons, X = (2,0), (1,1), (−1,3); α empty; χ = 1 | 2, 0, 4; 0 = 0; 0 = 0 | holds | none |

## Verified sound

- Declarations read: 25 of 25 (13 restated definitions, 12 theorems). The 13 restated bodies were compared line by line with the supplier Lean files (ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, MatroidOptimization): identical. I compared the elaborated types of the 25 declarations with the README statements; no binder is lost, since every declaration carries its binders in its own signature and the file has no `variable`. I ran no elaboration myself.
- Targets read: 16 of 16 (1.1–1.4, 2.1–2.3, 3.1–3.3, 4.1–4.3, 5.1–5.3), with all their routes.
- Headline theorems (four groups in the Summary): all stated in `Suggested.lean`; none is forced through a stand-in. No declaration is padding: none follows by one tactic or one library lemma, and none mirrors a Check.
- Checks tested: 50 of 50, all recomputed; none false, none vacuous.
- Supplier citations checked: 73 `*Needs:*` citations (table above), plus the citations in routes, Checks, the scope section and the supplier contracts. None missing, none cited for a statement it does not make.
- Mathlib declarations: 14 opened at the pin, each in the file the README names (`Antitone.countable_not_continuousAt`, `MeasureTheory.StronglyMeasurable.of_countable_not_continuousAt`, `MeasureTheory.Measure.dense_of_ae`, `Antitone.measurable`, `MeasureTheory.Integrable.mono'`, `MeasureTheory.lintegral_prod`, `MeasureTheory.Measure.measurePreserving_swap`, `MeasureTheory.integral_prod`, `MeasureTheory.measurePreserving_prod_add` and `MeasureTheory.measurePreserving_add_prod` (generated additive names, with the shears the README describes), `MeasureTheory.tendsto_integral_of_dominated_convergence`, `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.integral_comp_mul_left_Ioi`, `integral_comp_neg_Iic`).
- Source locators verified: 61 of 61 declarations found in the file the README gives (Basic.lean 21, Metric.lean 21, Sum.lean 13, Lovasz.lean 6), and the README's remarks about the source were checked there: the distance is defined by the plane integral; the sorting rules are stated for metric spaces; dominated convergence is stated between the meet and the join of y and x; leastness of the sum is proved among filtrations by means; additivity, comparison and continuity in the function are for finite filtrations; the step integral has the value 0 when it diverges; the sum is said not to be associative in general.
- Ownership: searched the roadmaps on main and the open roadmap pull requests for the meet-of-joins formula, the sorting inequality of exponent 2, dominated and monotone convergence of filtrations, the level gap and the square defect; no other owner. Part II states the cone and the superadditivity that the README attributes to it (its §§7.2, 7.3, 8.1, 8.2 exist with that content) and is not cited as a supplier. No declaration of `Suggested.lean` has the fully qualified name of a declaration of a readable roadmap.
- Arrangement against LSABC26: Basic.lean ↔ 1.1, 1.2, 1.3, 5.1; Lovasz.lean ↔ 5.2; Metric.lean ↔ 1.2 (one criterion), 1.4, 2.1, 2.3, 3.1, 3.3, 4.1; Sum.lean ↔ 4.1(c), 4.2, 4.3. No layer is a run of one file's sections; Metric.lean's order (sorting rules, gap, distance, three filtrations, convergence) is not the README's (gap, sorting, convergence, square defect), and 2.2, 3.2 and 5.3 have no counterpart.
- Policy: no `set_option`, no `lemma`, no process words or pull-request numbers, no machine paths; the pull request changes only this package's folder; `additions.json` is empty and no gap is declared.

Dependency check:

    depcheck: 58 roadmaps, 201 edges, 0 problem(s)

Sections check:

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Not verifiable

- Cornut (2018), named by the source for finite length: not read, so N02 is an offer only.
- The venue of Bach's monograph, cited by MatroidOptimization §4.2 for the Lovász extension: not opened here.
- Whether the release that LSABC26 says it rewrites carries these notions: not checked in this pass; the Scope line rests on the repository that the README cites.
- That the file elaborates: I ran no Lean in this pass, so this rests on reading the statements against the pinned declarations they use.

## Source issues

- none

## For the human reviewers

- Scope: every headline except 5.3(b) is located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed, machine-written per its README); decision 1 names the release it rewrites, not this repository.
- Scope: LSABC26's Sum.lean header names Cornut, arXiv 1703.08047 (2018), as reference for the finite-length case; the README does not cite it, and I did not read it.
- Licence: LSABC26's README states Apache License 2.0, copyright Anthropic PBC, "except where noted"; the Lean statements here use other carriers and names, and no declaration matches one of its declarations.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "97ecdf39e0ae47c515e09594248a2560f694fb47", "job": "RT-ContinuousRankLatticesAndFiltrationsPartIV~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
