<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47498#issuecomment-8113399023 -->
Review (claude) of 60afa59

Verdict: accepted

**Source independence:** 23 passages compared with 4 sources (19 files), none shared beyond titles; largest share OAI26lib, 17 of 26 locator places; contents compared with OAI26lib's file list: independent, the order being forced by the dependencies of Layers 3 and 4.

**Research link:** The addition, theta-section and local-metric targets supply the elliptic transfer framework in OpenAI (2026), OAI26BSD §3.2, and the canonical-metric comparison in OAI26TSF Definition 2.9. The claimed programme toward L-functions and Tate–Shafarevich finiteness is recorded in the README; this review verifies these interfaces, not those end-goal proofs.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying the theta-model headlines, verified in EC/RR, Weierstrass and MetricExists. The field is arithmetic geometry; the inputs meet existing sigma, theta, Riemann–Roch and height APIs. The added field-general disc law and uniqueness are explicit elementary deductions within that theory.

**Summary.** The design is accepted: all eight findings of the first review are repaired, the repaired passages and the rest of the text survive a second adversarial pass with recomputed values, and no new finding was found. Three small corrections (the setting of a Tau Ceti declaration quoted in a comparison, a Part I citation missing from one `*Needs:*` line, and the word "points" in the Summary's disc headline) and three format notes are left for the package stage; none blocks. Both dependency checks are clean, and the filed text is carried in all sixteen sections.

Throughout, "the README" is `packages/EllipticCurveEnvironmentsPartII/design/README.md`, "the plan" is `packages/EllipticCurveEnvironmentsPartII/design/plan.json`, Part I is EllipticCurveEnvironments as it stands at the head 597216f of pull request 9292, and EC abbreviates `lean/OAI/NumberTheory/RankCircuits/EC` of OAI26lib at commit 25d68c0. Absolute values at a prime p are normalised by |p|_p = 1/p.

## The findings of the first review

| Earlier finding | Repaired passage (quoted from the README unless the plan is named) | Status |
|---|---|---|
| F01, the Summary's monomials are not a basis | Summary, third headline: "the monomials σ^(d−2a−3b)X^aY^b with a ∈ ℕ, b ∈ {0, 1} and 2a + 3b ≤ d form a basis of S(d, 0)". Recount: 1, 1, 2, 3, 4, 5, 6, 7, 8 monomials for d = 0, …, 8, equal to the number of Weierstrass weights of 1.6 and to dim S(d, 0) (1 at d = 0). | repaired |
| F02, an open ball of radius 0 is no subgroup | 2.7a(i): "{P : ρ(P) ≤ r} is a subgroup of W(K) for every real r ≥ 0, and {P : ρ(P) < r} for every real r > 0"; Summary: "every ball {ρ ≤ r} with r ≥ 0"; 2.7 Compare: "each ball {ρ_w ≤ r} with 0 ≤ r < 1"; new Check on r = 0 and r < 0; plan, 2.7a, likewise. | repaired |
| F03, hypotheses lost in the plan | Plan statements: 2.7(b) "for P ≠ 0"; 2.7(c) and 2.7a(iii) "when P + Q ≠ 0"; 3.10(c)–(d) "for P ≠ 0 … (c_w(0) = 0)"; 3.12(d)–(e) "for P, Q ≠ 0", "for P ≠ 0"; 4.14(d) "for P, Q ≠ 0"; 4.14(e) "for P, Q, P + Q ≠ 0 and 0 ≤ r ≤ δ(P), δ(Q), δ(P + Q)". README, route of 3.10(e): "for P = 0 because R(0) = 0 (c_w(0) = 0 plays no part)". | repaired |
| F04, reciprocal minimum at slope zero | Route of 3.10(b): "(a) for (P, Q) gives 1/ρ(P + Q) = max(1/s′, \|m\|); if \|m\| ≤ 1/s′, then ρ(P + Q) = s′ …; otherwise \|m\| > 1/s′ ≥ 1, ρ(P + Q) = 1/\|m\|"; new Check with P = (1, 2), Q = (2, 2) on y² = x³ − 7x + 10. | repaired |
| F05, constants with N = D = 1 | Check of 1.3: "The constant function c is elliptic on T² by (c) with N ≡ c and D ≡ 1 in S(0, 0) …; the choice N = D = 1 satisfies the criterion only for c = 1." | repaired |
| F06, iterates at 0 | Check of 2.8: "its iterates are f_n(x) = x² + 4⁻ⁿ for x ≠ 0 and f_n(0) = 0". | repaired |
| F07, the centre of the zeta expansion | 1.2(a): "for all t near 0, t = 0 included (with 1/0 = 0)", with the two values of g(0) in the route. | repaired |
| F08, the index n = 0 | 3.11(d): "Hence for n ∈ ℕ and P, Q, P′, Q′ ∈ G_n …; Part I defines its Weil pairing for n ≥ 1, and at n = 0 the formula gives χ₀ = 1 on G₀ = T² (Part I 1.1(b)), so that the clause reads g(1) = 1"; the comparison with Tau Ceti's Weil pairing is kept to n ≥ 1. | repaired |
| C01, page of Theorem 3.7(iv) | "Definition 3.6 (p. 25) and Theorem 3.7(iv) (p. 26)"; References and manifest: "Theorem 3.7 (pp. 25–26, clause (iv) on p. 26)". Checked: OAI26BSD line 1180 (statement, page 25), line 1202 (page 26 begins), line 1213 (clause (iv)). | applied |

Each repaired pattern was then looked for in the rest of the design: headline against section (the four Summary bullets against 1.1, 1.4–1.6, 2.7a, 3.13 and 4.14(g)); empty or degenerate sets where a subgroup is asserted (2.7 Compare, 2.7a Compare and Checks, the Examples of Layer 2); statements at the origin (2.7, 3.9, 3.10, 3.12, 4.14, 4.15, every clause read at P = 0 and at lattice points); divisions in routes (2.7(c), 3.10(a)–(c), 1.2(f), 1.4(b), 3.12(e)–(f)); every Check re-evaluated; and each section set beside the filed text. The results are in the table under "Verified sound"; what remains is below.

## C01 — The formal filtration that 2.7a is compared with is declared for the completion of a global-type field at a prime, not for every complete discretely valued field.

A reader of the comparison in 2.7a (line 298) and of the list "Already in the library" (line 603, "the formal filtration of an elliptic curve over a complete discretely valued field") expects a Tau Ceti declaration at that generality and will not find one. At the pin, `WeierstrassCurve.formalPointFiltration` and `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord` (`TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Depth.lean`) are stated for a Dedekind domain A with fraction field F, a height-one prime u, and a Weierstrass curve over the integers of the completion F_u whose base change to F_u is elliptic; the criterion is "P = 0 or exp(k)² ≤ v(x(P))" for k ≠ 0.

The smallest change: in both places say "for K the completion F_u of the fraction field of a Dedekind domain at a height-one prime and an elliptic curve with an integral equation (the setting of the Tau Ceti declarations)". The identity {ρ ≤ |π|^k} = {P = 0 or |x(P)| ≥ |π|^(−2k)} itself is correct for every complete discretely valued K and needs no change; only its attribution to the library does.

## C02 — Section 3.12 uses that σ vanishes exactly on ℤ² but does not cite Part I 2.6 for it.

Clause 3.12(a) asserts "δ_∞(P) = 0 if and only if P = 0", and the routes of (c) and (f) use it ("a zero gives δ_∞([z]) = 0, so z = 0"; "both sides vanishing exactly over 0"). The fact behind it is Part I 2.6(c) (σ(x) = 0 if and only if [x] = 0), which the API of 3.9 cites but 3.12 does not: its `*Needs:*` line (line 460) lists EllipticCurveEnvironments §§1.1, 2.4, 2.5, 3.8 and 3.10. The filed text, §12 of board issue 42588, has "Part I §§1, 4–6, 10" on that line, so the item was lost in the rewriting. No schedule changes (3.12 needs 1.1, which needs Part I §2.6), which is why this is not a finding.

Add "(Part I 2.6(c))" where the zero set is first used in the route of 3.12 and §2.6 to its `*Needs:*` line, to the Dependencies paragraph of Layer 3 and to the plan's prerequisites of 3.12. The route of 3.10(d) uses the same two facts ("σ is odd", "|σ(P̃)| > 0 if and only if P ≠ 0") without a citation; the same parenthesis there would do.

## C03 — The Summary's disc headline speaks of "the nonzero points of y² = x³ + ax + b" without saying that they are the points of Mathlib's group.

The headline admits Δ = 0 (it puts no condition on a, b beyond |a|, |b| ≤ 1), and then the curve has a singular point: on y² = x³ the pair (0, 0) satisfies the equation, would have ρ = 1, and has no sum with any other point. Section 2.7a is exact (it takes Mathlib's `WeierstrassCurve.Affine.Point`, whose affine points are nonsingular), so only the opening is loose. Say "on the nonzero points of the group of nonsingular points of y² = x³ + ax + b" in the fourth bullet of the Summary (line 10).

## N01 — Two pointers of the Conventions name the wrong section of Part I.

In the item "Part I" (line 21) the grids G_n are listed under Part I 1.3 and x, y, ζ under Part I 3.8; Part I defines G_n in 1.1(b) and x, y, ζ in 2.5 (3.8 has their laws). The routes cite them correctly ("ζ(0) = 0 (Part I 2.5)", "G₀ = T² (Part I 1.1(b))").

## N02 — "Good primes (2.7)" in the ownership paragraph reads as if this roadmap defined them.

Good primes are defined in Part I 4.11(b); 2.7(d) owns three consequences (p ∤ Δ, |Δ|_w = 1, smoothness in characteristic p). "The consequences of goodness (2.7(d))" would say what is owned (line 595).

## N03 — The third family of the Check of 2.7 cannot be recomputed as written.

"The 26 points ±nP, ±nQ, iP + jQ on y² = x³ − 7x + 10" gives no ranges for n, i, j. With n ≤ 6 and |i|, |j| ≤ 2 there are 41 distinct points, and the law holds on all of them at 2, 3, 5, 7, 11, 13 and 383; stating the ranges that give 26 would let a reader repeat the count.

## Questions for the author

- Section 2.7a is stated for the short equation y² = x³ + ax + b over every nonarchimedean valued field, characteristics 2 and 3 included, where the short form is no longer the general one. Would a text on Mathlib's point groups state it for a general Weierstrass equation with coefficients of absolute value at most 1? I did not verify that form (the chord argument of 2.7(b) would need the terms in a₁, a₂, a₃), so this is a question, not a request.

## Verified sound

**What was read.** The whole README (17 numbered sections, their routes and Checks, the comparison with the manuscripts, the scope and the supplier contracts), the plan (17 targets, 3 planned additions), the manifest (4 works), the filed text (16 sections and its other fields), the first review and the repair report. There are no maintainer notes for this roadmap.

**Principles.** A Part II of Part I, with no second copy on main; every prime is treated (the bad primes through the doubling limit of 3.10, constant |Δ|²); no algorithm is a target; nothing is copied; there is no Lean file at this stage, hence no `sorry`'d data and no `set_option` to audit. The organisation is the roadmap's own: Layer 3 needs Layers 1 and 2 (3.10 needs 1.1, 2.7, 2.8; 3.12 needs 3.11), Layer 4 needs the metric datum, and these dependency lines force the order.

**Adversarial table.** Exact rational arithmetic unless a row says "numerical"; "numerical" rows use τ = 0.3 + 1.1i, s = 1.3 − 0.4i, the trivial gauge and central differences of step 10⁻⁴.

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Summary basis and 1.6 | d = 0, …, 8 | monomials with b ∈ {0, 1}, 2a + 3b ≤ d: 1, 1, 2, 3, 4, 5, 6, 7, 8; Weierstrass weights: the same; dim S(d, 0): 1, 1, 2, …, 8 | agree; i = 1 never occurs |
| 0.17(b), (d) | n = 12 at 2, 3, 5, ∞; n = 8 at 2; empty family; x = y = 1 at ∞ | 1/4, 1/3, 1, 12 in [1/12, 12]; 1/8 = 1/|8|; 0 ≤ 0 and 0 ≤ r; 2 = 2·max(1, 1) | true; lower bound attained at prime powers |
| 1.1(a), sign (numerical) | u = (0.2, 0.15), v = (0.35, −0.1) | left 0.0399080 + 0.1442998i, right 0.0399080 + 0.1442998i | agree to 10⁻⁷; the reversed difference gives the negative |
| 1.1(e) (numerical) | the same u; lifts (1/2, 0), (0, 1/2), (1/2, 1/2) | σ(2u) = 0.491927 + 0.098241i against −2yσ⁴ = 0.491927 + 0.098240i; −(3x² + A)σ⁴ = −1.0000000, −0.9999998, −0.9999999 against ε(2u) = −1 | agree; sign of the 2-torsion law confirmed |
| 1.1(b), values at 0 (numerical) | z = (0.01, 0.007) | σ²x = 0.99938, σ³y = −0.99912 | X(0) = 1 and Y(0) = −1 are the limits; +ε would not be |
| 1.1(g) | period τ; w = 1/2 | L(w + 1) − L(w) = 0 and L(w + τ) − L(w) = −6.283184i = −2πi numerically; DLMF (23.6.9) with 2ω₁ = 1 gives θ = σ_Λ·exp(−η₁w²), η₁ = η(1)/2 | α = −η(1), and the relation at τ is Legendre's η(1)τ − η(τ) = 2πi |
| 1.2(a) at the centre | P = 0, t = 0; P ≠ 0, t = 0 | 0 − 0 = 0 + L₀(0)/s = 0; ζ(P) = g(0) | holds with t = 0 included; matches EC/Zeta.lean, zeta_near (an "eventually in the neighbourhood filter of 0" statement, with 1/t total) |
| 1.2, Check on the tail | t with Re(t/s) ≠ 0 | tail(it) ∝ Re(t/s), i·tail(t) ∝ i·Im(t/s) | differ; the tail is not ℂ-linear |
| 1.4 | d = −1, 0, 1; [z] = 0 and ≠ 0; n = 0 in (b) | dimensions 0; 1 or 0; 1. Sampling S(0, z) → ℂ⁰ is bijective exactly when S(0, z) = 0 | the exclusions at d = 0 are needed and present |
| 1.5 and the planned pencil section | h₁ = σ², h₂ = X, e = 2, w ≠ 0 and w = 0; general sequence with t = 0, with s = 0; genus one, E = D | 4 → 4 onto; kernel 1, image 3 < 4; kernel {(0, b)} = {(tc, −sc)} with c = −b/s, and symmetrically; image 2 deg D − 1 < 2 deg D | hypothesis [w] ≠ [z] at e = d needed; exactness holds when one of s, t is 0 |
| 2.7(b), ultrametric law | O, ±nP (n ≤ 6) on y² = x³ − 2 from (3, 5) and on y² = x³ − x + 1 from (1, 1); 41 points on y² = x³ − 7x + 10; p = 2, 3, 5, 7, 11, 13, 383 | 14133 ordered pairs, 0 failures; ρ²max(1, \|x\|) = 1 and ρ³max(1, \|y\|) = 1 at 448 point–place pairs; 2P = (129/100, −383/1000), ρ(P) = 1, ρ(2P) = 1/5 over 5 | true on the sample |
| 2.7(c) | the same sample, pairs with ρ(P) = ρ(Q) = 1 | 11484 pairs: slope identity, both distance bounds, \|Δ\| ≤ max(…)², and √\|Δ\|·ρ(P − Q) ≤ max(\|Δx\|, \|Δy\|), 0 failures; the discriminant identity checked on 5 random rational points | true on the sample |
| 2.7(d) | y² = x³ + 1 | Δ = −432 = −2⁴·3³; \|Δ\|₅ = 1, \|Δ\|₃ = 1/27; Part I 4.11(b) asks p ≥ 5 of a good prime | consistent |
| 2.7a | y² = x³ + 5⁻⁶ over ℚ₅, P = (2/25, 3/125); cusp y² = x³; r = 0, r < 0 | 2P = (0, 1/125), ρ(P) = 1/5 < 1 = ρ(2P); with t = x/y, ρ = min(1, \|t\|) and the law is that of K; {ρ ≤ 0} = {0}, {ρ < 0} = ∅ | integrality needed; no condition on Δ needed; radii as repaired |
| 2.8(b) and its Check | f = x² + [x ≠ 0] on ℤ, \|x\|, \|y\| ≤ 30 | upper inequality holds; 4f − 3 ≤ f(2x) holds, 4f − 2 ≤ f(2x) fails (6 > 5 at x = 1); iterates at 1: 2, 5/4, 17/16, 65/64; at 0: 0, 0, 0 | true; B = 3 sharp |
| Planned heights section | f = x² + 1, A = −2, B = 3; A = −3 | upper inequality with A = −2 holds with equality at x = y = 0, fails with A = −3; f(2x) − 4f(x) = −3 = 3A/2 = −B; q = x² = f − B/3 = f + A/2. In general f(0) ≥ −A/2 gives (A − f(0))/3 ≤ A/2 | both bounds attained; the constant A/2 is right |
| 3.9(e) and its Check | bounded quadratic D with D(P) = 1; λ additive, nonzero | D(nP) = n² unbounded; δ·exp(−λ²) at nP is at most Cρ(nP)·exp(−n²λ(P)²) | uniqueness needs the comparison with ρ_w, as the Check says |
| 3.10(a)–(c) | the sample of 2.7 | (a) on 11168 pairs with ρ(P) = ρ(Q), 196 of them with m = 0; (b) on 12320 pairs; (c) at 448 point–place pairs; 0 failures. y² = x³ + 1, P = (2, 3), p = 3: c = 1/3 ≥ 1/27, 2P = (0, 1), c·ρ(2P) = 1/3 = \|2y\|ρ⁴ | true on the sample |
| 3.10(b), slope zero | y² = x³ − 7x + 10, P = (1, 2), Q = (2, 2), p = 5 | m = 0, P + Q = (−3, −2), P − Q = (13, 46), all ρ = 1; 1/max(1, 0) = 1; \|x(P) − x(Q)\| = 1 ≤ 1·1 | repaired route correct |
| 3.10(e) at the origin | P = 0 | R(0) = 0, so R(2·0) = 4R(0); −log\|Δ\| ≤ 0 | safe clause and lower bound hold at 0 without c_w |
| 3.11(b)–(d) | P = 0 (r² = 1); period law; n = 0, 2 | g(Y(u)) = −g(ε(u)) = r³Y(u′) on the lattice; r(x + l) formula from lead(l + u) = μ(l, u)lead(u); t^(2n) = 1 with t^0 = 1; χ₂ ∈ {±1} | true; canonical lifts (Q̃, Q̃′), (P̃, P̃′) are matched pairs, so (d) needs no independence of lifts |
| 3.12(b)–(e) | z = 0; lattice points; Q with x(Q) = 0 | F(0) = 1; F vanishes at nonzero lattice points and nowhere on \|z\| ≤ 1/2; H(0) = δ_∞(Q)δ_∞(−Q)/δ_∞(Q)² > 0 | compactness arguments sound |
| 3.13 | (a, b) = (0, 1) | \|Δ\|² = 186624, n₀ ≥ 186625, C_geo = n₀ + 0 + 1 + 1 ≥ 186627; each law of Part I 4.11(c) matched to a field of the metric | every field of a metrized theta model provided |
| 4.14(e), (f) | s = 1, 2; x = a = b = 1, δ = 1 | 3s⁴ ≤ s¹⁰ and 3s ≤ s⁴ fail at s = 1 (δ³\|y\| = √3 > 1 in the instance) and hold at s = 2 (40 ≤ 1024, 6 ≤ 16); z = 0: H = F = 1 | slack 2 needed at archimedean places |
| 4.14, comparison with Néron functions | doubling of ν = −log δ | δ(2P) = \|2y\|δ(P)⁴ from 1.1(e) and N(2P) = 4N(P); HeightsRationalPointsAndObstructions §0.24 has ν_v(2P) = 4ν_v(P) − log\|ψ₂(P)\|_v and bounded distance from ½log⁺\|x\|_v | same normalisation (ψ₂ = 2y); no ¼log\|Δ\| term on either side |
| 4.15(b) | 2000 random integer tuples, N(x) = x² on ℤ | exponents dx² + 2xz satisfy the addition, translation (z + dy), pull-back (m²d, mz) and power laws; W(d, z, 0) = 1 | true |
| 4.15(d) | f = σ; f ≠ 0 with d = 0; f = 0 with d < 0 | n = 1, P₁ = 0, c = 1; [z] = 0 so W(0, z, ·) = 1 and c = \|c₀\|; 0 = 0·1 | true |

**Sources: the seeded sample.** All sixteen EC files the README cites are readable. Every declaration name in every `Locators:` line was matched to a declaration of its file (235 names; none missing; the locator of 1.3 names its declarations in words). For the fifteen sampled targets the signatures were read again where a hypothesis matters: World.lean v_int_both (n ≠ 0; three bounds); Addition.lean add_sigma′ (both points off the lattice); Zeta.lean zeta_near (neighbourhood of 0, total 1/t); RR.lean finrank_space (0 ≤ d, and d = 0 → [z] ≠ 0), rr (0 < d), pencil_trick (no common zero, 0 < d, d ≤ e, e = d → [w] ≠ [z]); Weierstrass.lean monMap_bijective (every d); Disk.lean rho_ultra (all P, Q), slope_exact (ρ = 1 twice and P + Q ≠ 0); MetricAt.lean MetricAt (the seven fields of 3.9(c), the x-field for P ≠ 0); FiniteMetric.lean raw_double (P ≠ 0), finite_metric (constant |Δ|² as a real square); Ratio.lean phase_natural and chi_natural (n : ℕ, no positivity); ArchMetric.lean arch_x (C ≥ 1, P ≠ 0), arch_metric (one C before the quantifier over g); MetricExists.lean exists_geo (E : Model alone; C = N + |a| + |b| + 1); Metric.lean slack (1, or max(2, C_geo)); Weight.lean cost_factor (f ≠ 0 gives d = n and c > 0). Section 2.7a has no source statement at its generality and says so ("argued here"); its route was checked as mathematics (rows above). DLMF (23.6.9) read at DLMF23 lines 355–357. OAI26BSD: Definitions 3.4–3.6 at lines 1155–1174 (page 25), Theorem 3.7 from line 1180, clause (iv) at line 1213 (page 26), §3.2.2 at line 1218 (page 26), §3.2.3 at line 1270 (page 27), §3.2.4 at line 1305 (page 28). OAI26TSF: Definition 2.7 at line 971 (page 20), Definition 2.9 at line 1047 (page 22). No locator was flagged by the author as unverified.

**Library declarations at the pins** (Mathlib 9a422c5, Tau Ceti f98bd9c). All 61 backticked names of the README exist; two are made by an attribute (`addOrderOf_nsmul_eq_zero` from `pow_orderOf_eq_one`, `Mathlib/GroupTheory/OrderOfElement.lean`; `IsCompact.exists_bound_of_continuousOn` from its primed multiplicative form, `Mathlib/Analysis/Normed/Group/Bounded.lean`). Read for content: `PeriodPair.weierstrassSigma_add_mul_weierstrassSigma_sub` and `PeriodPair.weierstrassSigma_two_mul` (`TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Addition.lean`: the order ℘(v) − ℘(u), and σ(2z) = −℘′(z)σ(z)⁴ for all z); `TauCeti.finrank_thetaSections` (0 < k, 0 < Im τ); the `TauCeti.QuadraticMap.*_of_parallelogram` family (`TauCeti/LinearAlgebra/QuadraticForm/OfParallelogram.lean`: hypothesis `IsSMulRegular N 2`, true for ℝ); `TauCeti.tateLimit` and its five lemmas (`TauCeti/NumberTheory/Height/TateLimit.lean`: none states that the limit is quadratic, and no general statement of that kind is in either library, only the elliptic `WeierstrassCurve.Affine.Point.canonicalHeight_parallelogram_law`); `TauCeti.mem_riemannRochSpace_add_poles_iff` (`TauCeti/FieldTheory/FunctionField/RiemannRoch/Pencil.lean`: the pencil 1, z under 2g − 1 ≤ deg(A − (z)₀), so the general exact sequence is not there); `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff` and `…dim_natCast_zsmul_ofPoint_infinity` (any field, `[W.IsElliptic]`, n ≥ 1 for the dimension); `WeierstrassCurve.weilPairing_torsionGaloisAction` (`[NeZero N]`); `WeierstrassCurve.Affine.addPolynomial_slope` (`Mathlib/AlgebraicGeometry/EllipticCurve/Affine/Formula.lean`: any field, the excluded case is P + Q = 0); `Topology.IsQuotientMap.continuous_iff`; the formal filtration (C01).

**Duplication audit.** By object, in the pinned libraries, the roadmaps on main and the open heads: the lattice sigma function, its laws and the theta dimensions are cited, not restated (ModularCurvesPartII §1.4a; ThetaFunctionsAndUnitsOfCMLattices §1.2(a), "dim Th_m(Λ, χ) = m", and §6.1(c); EllipticFunctionsLiouvilleTheory §§2.1 and 3.1; SpecialFunctionsLame §5.1; all opened on main). The pencil trick is named, not stated, in CanonicalModelsAndGonality §3.7 ("targets of this section"), and no other roadmap on main or open states it. The roadmap has no open pull request, drops no id, and no open pull request drops an id it cites. The facts of 0.17 were filed as a citation of LocalDifferentsThroughEmbeddings §10; that roadmap is a target on the board, neither on main nor in the merge order nor an open pull request, so the notion moves down into this roadmap's 0.17, which says that it belongs with the places of Part I 4.11(a). The move is recorded here; LocalDifferentsThroughEmbeddings, when it is designed, cites 0.17 for the loss factor and the integer bounds.

Overlap check: read EllipticCurveEnvironments (pull request 9292), EllipticFunctionsLiouvilleTheory, SpecialFunctionsJacobiElliptic and ThetaFunctionsAndUnitsOfCMLattices (main), TateShafarevichFiniteness (pull request 9248); theta data, S(d, z), theta models, places, good primes and metrized theta models are owned by EllipticCurveEnvironments and cited; elliptic functions of a lattice and Liouville's theorem by EllipticFunctionsLiouvilleTheory; the laws of the lattice sigma function and the theta dimensions by ThetaFunctionsAndUnitsOfCMLattices; nothing shared with SpecialFunctionsJacobiElliptic or TateShafarevichFiniteness.

**The three planned additions.** (1) The place facts, planned in this roadmap as 0.17 because their home, Part I, is still a pull request: stated in a section of its own that says where it belongs. (2) The base-point-free pencil trick for CanonicalModelsAndGonality, Layer 3, expected id §3.10: the roadmap is on main, its Layer 3 ends at §3.9, the id is free there and at the head of the open pull request 6810 that changes it (its Layer 3 ends at §3.9 too); the statement is general (any function field, any D, E, any s, t not both zero, with the base divisor), exactness was rechecked including s = 0 or t = 0, and the corollary's count ℓ(D + E) = 2 deg E − (deg E − deg D) holds in both cases; listed under its supplier as a section the package adds. (3) Tate's limit under an approximate upper parallelogram inequality for HeightsRationalPointsAndObstructions, Layer 0, expected id §0.36: the layer ends at §0.35, the id is free on main and at the heads of the four open pull requests that change that roadmap (3027, 6810, 7685, 8224: each ends Layer 0 at §0.35); the statement is general and true (rows above); listed likewise. No entry has the supplier `none`, no `gap:` token lacks an entry, and no sentence says a supplier states a planned section today.

**Supplier order.** The dependency check:

```text
candidate: EllipticCurveEnvironmentsPartII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 954 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every `*Needs:*` line was read against its route: each Part I clause a route cites lies in a section on that line, and each own section used is listed, with the one omission of C02. Part I was read at its head for what is used: 1.1(b) (G_n for n ∈ ℕ, G₀ = T²), 1.3(b)–(c) (φ an alternating bicharacter with root-of-unity values; χ_n for n ≥ 1), 2.4(a), 2.5 (σ, ψ_z, x, y, ζ with ζ(0) = 0, lead, S(d, z), regularity), 2.6(b)–(c), 2.7(a)–(d), 3.8(a)–(d), 3.9(a), (b), (f), 3.10(a)–(d), 4.11(a)–(c). No citation is of a roadmap later in the order, and none of the roadmaps that may not be cited as suppliers appears.

**Completeness.** Every section has its hypotheses, a locator, a status and a `*Needs:*` line; every layer ends with Examples and Dependencies; all Checks were evaluated (the table) and each tests something. There is no Lean file at the design stage: this lane does not elaborate, and nothing was probed.

**Headline theorems.** From the Summary: existence and uniqueness of the metric datum (3.13, 3.9(e), 4.14(g)); the addition law with X and Y (1.1); dimension, Weierstrass basis and pencil trick (1.4–1.6); the disc law over every nonarchimedean valued field (2.7a). Each is a statement of a layer with the same hypotheses (C03 aside).

Downstream use: every theta model underlies a metrized theta model with unique δ_w, N_w (the filed headline, §13), 7 clauses: theta model and the action of automorphisms → Part I 3.10(c)–(d); places and the laws of a metrized theta model → Part I 4.11(a), (c); metric at a place over a prime, bad primes included → 3.10(e); metric at every archimedean place with one constant → 3.12(g); one natural constant with |a| + |b| ≤ C_geo → 3.13 with 3.9(d); exactness at good primes and where |x|_w > 1 → 3.9(b)–(c), 2.7(b); uniqueness → 3.9(e), 4.14(g).

Downstream use: the absolute value of a theta section factorises into distances to its zeros (what EllipticCurveEnvironmentsPartIII and EllipticCurveTorsorPointsPartIII take, by the consumer list), 5 clauses: S(d, z) and factorisation into ψ's → Part I 2.5, 2.7(b); dimension and bases → 1.4(c), 1.6(b); δ_w, N_w and the slack → Part I 4.11(c), 4.14(b)–(c); |ψ_z| through δ and N → 4.14(d); weight and the identity → 4.15(b)–(d).

Downstream use: balls of the disc function are subgroups over every nonarchimedean valued field (Summary, fourth headline), 4 clauses: field and absolute value → Mathlib `AbsoluteValue`, `IsNonarchimedean`; group of points and chord formulas → Mathlib `WeierstrassCurve.Affine.Point`, `…addPolynomial_slope`; ρ and its ultrametric law → 2.7a(i); radii → 2.7a(i) as repaired.

**Copyright and wording.** The README was compared with the two manuscripts, the DLMF page and the sixteen EC files by shared word runs, and by reading at the fifteen sampled sections and at eight items of the comparison with the manuscripts. Shared runs of six or more words: the two manuscripts' titles, two quoted section titles, and one seven-word description in item 3 of the comparison; with the Lean files only formula letters and Mathlib lemma names. No table, figure or list is taken over. Arrangement: OAI26lib has the largest share (all 17 `Locators:` lines, against 8 items of the comparison for the manuscripts and one equation of DLMF); it has no table of contents, and its files are grouped here by what the metric construction needs, with the dependency lines named above forcing the order.

Source independence: 23 passages compared with 4 sources (19 files), none shared beyond titles; largest share OAI26lib, 17 of 26 locator places; contents compared with OAI26lib's file list: independent, the order being forced by the dependencies of Layers 3 and 4.

Research link: The addition, theta-section and local-metric targets supply the elliptic transfer framework in OpenAI (2026), OAI26BSD §3.2, and the canonical-metric comparison in OAI26TSF Definition 2.9. The claimed programme toward L-functions and Tate–Shafarevich finiteness is recorded in the README; this review verifies these interfaces, not those end-goal proofs.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying the theta-model headlines, verified in EC/RR, Weierstrass and MetricExists. The field is arithmetic geometry; the inputs meet existing sigma, theta, Riemann–Roch and height APIs. The added field-general disc law and uniqueness are explicit elementary deductions within that theory.

**Fidelity.** Each of the sixteen filed sections was set beside its section of the README, statement, status and `Needs` line. All statements and all T1 statuses are carried. Two filed route steps stand corrected, as the repair report records for §10 (`corrected: F04`, the reciprocal maximum; `corrected: F03`, the safe origin); both were checked against those findings and hold (rows above). The filed additions "to CanonicalModelsAndGonality §3.7" and "to HeightsRationalPointsAndObstructions §0.18" are planned as new sections at the ends of those layers, where an addition goes; the filed citation of LocalDifferentsThroughEmbeddings §10 is carried as the planned section 0.17, that roadmap not being citable (above). The end goal of the filed "Why it matters" opens the Summary. Beyond the filed text the design adds 0.17, 1.1(g), 2.7a, 3.9(e), 4.14(g) and Checks; each was reviewed above and is true.

Filed text: 16 sections compared; departures: none.

## Not verifiable

- Elaboration: not available (this lane does not elaborate); a design has no `Suggested.lean`.
- OAI26lib was read as text; nothing was built, so "proved in the collection's Lean development" rests on the files' declarations and proofs as written.
- The numerical rows are floating-point evidence for signs and normalisations, not proofs.
- The count "26 points" of the Check of 2.7 could not be reproduced for want of ranges (N03); the law itself was checked on a larger set.

Automatic checks set aside as false positives: the two citations reported as found nowhere (CanonicalModelsAndGonality §3.10, HeightsRationalPointsAndObstructions §0.36) are the planned additions.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "60afa59ae23cecfcc7ccf3a9cbd83c94c52cf68c", "job": "REV-DESIGN-EllipticCurveEnvironmentsPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
