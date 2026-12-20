<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39930#issuecomment-7877093276 -->
Review (claude) of 103cb0e

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory and measure theory. The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are carried only by LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean, commit 6b1a33c); maintainers' decision 1 names another repository, which LSABC26 says it rewrites. The Lovász extension is refereed mathematics (cited through MatroidOptimization §4.2; venue not verified here). The pull request's author matches no author of the source.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 1 source (5 files of it), none copied; one example shares its three numbers with a docstring (C03); largest share LSABC26, 16 of 16 source notes; contents compared with the section headings of its files Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent.

**Research link:** 5.3 recovers the Lovász extension of a set function as MatroidOptimization §4.2 states it after Bach's monograph; the other headlines are the calculus of filtrations that LSABC26 (Sernau after Alpöge et al., 2026) uses for filtrations of modules with a real rank. Rests on the README, MatroidOptimization §4.2 and the docstrings of LSABC26, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 1.4(b) says the level gap of x and its truncation vanishes whenever abs(a) ≤ A, and it does not at the point (−A, −A)

   An implementer who follows the route proves, for abs(a) ≤ A, that `G_(x,x^A)(a, b) = 0` for every b, and that is false; what is true, and what statement (b) needs, is that the integral over b is 0. The sentence is in the route of 1.4, part (b) (line 116): "For abs(a) ≤ A it vanishes, as x_a and x_b are comparable in the right order."

   At a = b = −A the level gap is taken in its second branch (a ≤ b), so it is `rel((x^A)_(−A), x_(−A)) = rel(⊤, x_(−A)) = val(⊤) − val(x_(−A))`, because the truncation is ⊤ at every level ≤ −A. This is positive as soon as x_(−A) ≠ ⊤. Instance: the two-element lattice with val(⊤) = v > 0, x = const_(−1) and A = 0, so x^0 = const_0; then `G_(x,x^0)(0, 0) = rel(⊤, ⊥) = v`. For every other b the claim holds (for b < a the gap is `rel(x_a, x_b)` or `rel(x_a, ⊤)`, both 0; for a ≤ b ≤ A with b > −A it is `rel(x_b, x_a) = 0`; for b > A it is `rel(⊥, x_a) = 0`).

   Smallest change: "For abs(a) ≤ A it vanishes for every b other than b = a = −A, a single point, so its integral over b is 0." On the instance this gives `∫ G_(x,x^0)(0, b) db = 0 = (abs(0) − 0)⁺·τ_x(0)`, which is statement (b). The statement of 1.4(b) itself is correct as written and needs no change.

**Summary.** Possibly out of scope: every headline but the Lovász extension is carried only by an unrefereed Lean repository that no maintainers' decision names. The design needs changes, for one reason only: a sentence in the route of 1.4(b) is false at one point of the plane (R01, a three-word repair); no stated result, Check or supplier citation is wrong. I recomputed every statement and Check of the sixteen sections, opened every cited source declaration, every cited section of the four suppliers and every cited Mathlib declaration at the pin, and found them as the README says. There are three small corrections and two format notes, none blocking.

## C01 — The route of 1.2(b) applies the first criterion, which asks for a bound at every a, to a bound known for almost every a

In the route of 1.2, part (b) (line 71), the squeeze criterion is proved by "apply the first criterion with g(a) = abs(a)·(τ_x(a) + τ_y(a)) and R = 0". The first criterion of (b) (line 61) assumes `abs(w(a))·τ_s(a) ≤ g(a)` whenever abs(a) > R, at every such a, while the squeeze gives `τ_s ≤ τ_x + τ_y` only almost everywhere. The conclusion is right (the source's version, `Antitone.integrable_mul_of_mem_uIcc`, assumes the squeeze at every a; the almost-everywhere form follows from `MeasureTheory.Integrable.mono'`, which is already on the Needs line), but the step as written does not apply.

Smallest change: either state the first criterion with "for almost every a with abs(a) > R", or end the route with "then abs(a)·τ_s(a) is dominated almost everywhere by the integrable function abs(a)·(τ_x(a) + τ_y(a)), and it is measurable (Mathlib `MeasureTheory.Integrable.mono'`)".

## C02 — The Needs line of 4.2 omits ContinuousRankLatticesAndFiltrations §3.1, whose condition (2) the route uses

The route of 4.2 proves left-continuity of s "by the distributive law over codirected meets (ContinuousRankLatticesAndFiltrations §1.3(d)) and condition (2) for y" (line 322), and the comparison step uses the definition of 𝔉(L). The Needs line (line 327) lists §§1.3, 3.2, 3.3, 7.1, 7.2 and 8.1 of that roadmap but not §3.1, so a scheduler reading the line does not see the dependency (it holds only through 1.2). Add §3.1 to the Needs line of 4.2 and to the sentence for 4.2 in the Dependencies of Layer 4 (line 371).

## C03 — The flag example of 5.1 has the numbers of the example in the source's docstring

The first Check of 5.1 (line 395) uses a filtration that is the plane up to 2, a line on (2, 5] and 0 after, with first moment 7. The docstring of the structure `RealFiltration` in the source gives the same example with the same three numbers (LSABC26, RealFiltration/Basic.lean, the structure RealFiltration; LSABC26 line 117 of the text of that file). One example is not a list or a table, and the arithmetic is forced once the numbers are chosen, but nothing obliges the roadmap to take the source's numbers. Other levels would do, for example the plane up to 1 and a line on (1, 4], with first moment `1·2 + 3·1 = 5`.

## N01 — In the route of 1.3(b), "integrable by (a) with χ = val" names the wrong function

Part (a) with χ = val gives integrability of `val(x_c) − val(y_c)`, not of `rd(x_c, y_c)`. What the step needs is in the route of (a): `rd(x_c, y_c) ≤ τ_x(c) + τ_y(c)`, integrable by 1.2(c). Or apply (a) with χ = val to x and x ⊓ y, which gives `rel(x_c, y_c)` directly (line 94).

## N02 — 5.1(b) holds by unfolding the two definitions

The two integrands of 5.1(b) are equal term by term once f(⊤) = ⊤ (line 387), so as a target it asks an implementer for nothing beyond the Check that f(⊤) = ⊤ is needed. It is useful as a rule of the calculus; at the package stage it should stay in the README and not be stated in the Lean file.

## Questions for the author

- 5.3(b) is to be stated against the Lovász extension of MatroidOptimization §4.2, whose Lean form takes a function on `Finset α`. The convention on formal statements takes L with a complete-lattice structure. I found no complete-lattice instance on `Finset α` in the pinned Mathlib by searching for one pattern only, so I do not raise it: which carrier is meant for the subsets of α (`Set α` with the set function transported, or `Finset α` with a structure built in the file)? It changes no statement.
- The Downstream consumers paragraph says the source's "steps from the Gaussian model on" compute with these filtrations. The module docstring of src/New/Foundations/RankModule/Filtration.lean says "steps 3 to 8"; I did not check which step is the Gaussian model.

## Supplier citations

Every section is new, so every citation on a Needs line is listed. CRLF = ContinuousRankLatticesAndFiltrations, read at the head of its open new-roadmap pull request; CRLF3 = ContinuousRankLatticesAndFiltrationsPartIII, read in its accepted board package; LS = LatticeSystemsWithRealScalingAndPlaces, read at the head of its open new-roadmap pull request; MatroidOptimization is on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CRLF §1.1 | yes | yes | (ii) strict monotonicity, val ≥ 0 on a continuous rank lattice |
| 1.1 | CRLF §1.2 | yes | yes | (b) rd is a metric |
| 1.1 | CRLF §1.3 | yes | yes | (b) meets of codirected sets, val the infimum |
| 1.1 | CRLF3 §2.2 | yes | yes | (a) rd of comparable elements, (g) convergence through val |
| 1.2 | CRLF §1.1 | yes | yes | val(⊥) = 0, strict monotonicity |
| 1.2 | CRLF §1.3 | yes | yes | (b) meet and join of a chain |
| 1.2 | CRLF §3.1 | yes | yes | conditions (1)–(6) |
| 1.2 | CRLF3 §2.3 | yes | yes | (b) val(a ⊔ b) ≤ val(a) + val(b) when val(⊥) = 0 |
| 1.3 | CRLF §1.2 | yes | yes | (b) triangle inequality for rd, continuity |
| 1.3 | CRLF §5.1 | yes | yes | I(x, y, r) at r = 0 |
| 1.3 | CRLF §5.2 | yes | yes | ∫ rd(x_a, y_a) da ≤ val(⊤)^(1/2)·d(x, y) |
| 1.3 | CRLF3 §2.1 | yes | yes | (e) monotonicity of rel in each argument |
| 1.4 | CRLF §1.2 | yes | yes | (a) rel 1-Lipschitz in each argument, hence continuous |
| 1.4 | CRLF §3.3 | yes | yes | (b) the truncation, with the same three ranges |
| 1.4 | CRLF §5.1 | yes | yes | the definition of d through I, and (b) finiteness |
| 2.1 | CRLF3 §1.1 | yes | yes | (a) at (x, x ⊔ y, y, y) gives d(x ⊓ y, y) ≤ d(x, x ⊔ y) |
| 2.2 | LS §1.1 | yes | yes | shifts preserve ⊓, ⊔, rel |
| 2.2 | LS §1.2 | yes | yes | (b) ρ_FG integrable on (0, ∞) |
| 2.2 | LS §1.4 | yes | yes | d² = 2∫_0^∞ (ρ_FG + ρ_GF) |
| 2.2 | LS §1.5 | yes | yes | (a) meets and joins of L² points are L² points; its inequality is the case F′ = G′ |
| 2.2 | CRLF §1.1 | yes | yes | (i), (ii): val is an isotone valuation |
| 2.2 | CRLF3 §2.1 | yes | yes | (h), in the order (a, a′, b, b′) = (F, G, shift_r F′, shift_r G′) |
| 2.3 | LS §2.4 | yes | yes | (a) pointwise order and operations, (b) L² points = 𝔉(L), distance = d |
| 2.3 | CRLF3 §1.1 | yes | yes | (a), (b) |
| 2.3 | CRLF §5.3 | yes | yes | d is a metric |
| 3.1 | CRLF §1.2 | yes | yes | (a) continuity of rel, (c) the order is closed |
| 3.1 | CRLF3 §2.1 | yes | yes | (e) |
| 3.1 | LS §1.5 | yes | yes | (a), for x ⊓ y, x ⊔ y ∈ 𝔉(L) |
| 3.1 | LS §2.4 | yes | yes | (a), (b) |
| 3.2 | LS §1.1 | yes | yes | val(base) = 0; shifts are order automorphisms preserving rd |
| 3.2 | LS §1.2 | yes | yes | definition of L² points; (b) |
| 3.2 | LS §1.4 | yes | yes | (d) rd ≤ rank^(1/2)·d |
| 3.2 | CRLF §1.1 | yes | yes | (iii), (iv) |
| 3.2 | CRLF §1.2 | yes | yes | (a) |
| 3.2 | CRLF §1.3 | yes | yes | (a) the bounds of (iii), (iv) are least and greatest |
| 3.3 | LS §2.4 | yes | yes | elements of the shift lattice, base const_0, L² points, distance |
| 3.3 | CRLF §1.3 | yes | yes | (d) joins and meets exist |
| 3.3 | CRLF §3.1 | yes | yes | condition (2) |
| 4.1 | CRLF §1.2 | yes | yes | (b) triangle inequality for rd |
| 4.1 | CRLF §3.3 | yes | yes | (b) shift_c = (s ↦ s + c)∘x |
| 4.1 | CRLF §4.3 | yes | yes | (a) total mass and marginals |
| 4.1 | CRLF §4.4 | yes | yes | image measure under (φ, ψ) |
| 4.1 | CRLF §5.1 | yes | yes | (c) d² = M(x, x) + M(y, y) − 2M(x, y) |
| 4.1 | CRLF3 §2.2 | yes | yes | (a) rd(u, v) = val(u) + val(v) − 2val(u ⊓ v) |
| 4.2 | CRLF §1.3 | yes | yes | (d) joins distribute over codirected meets |
| 4.2 | CRLF §3.2 | yes | yes | shift_c(x) is an L² filtration |
| 4.2 | CRLF §3.3 | yes | yes | (b) (t·x)_a = x_(a/t), dilations are L² filtrations |
| 4.2 | CRLF §7.1 | yes | yes | the sup-convolution formula |
| 4.2 | CRLF §7.2 | yes | yes | (b) additivity of m; (c) for the remark |
| 4.2 | CRLF §8.1 | yes | yes | (d) x ≤ y and m(y) ≤ m(x) give x = y |
| 4.2 | CRLF3 §2.2 | yes | yes | (c), with exactly the hypothesis (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b |
| 4.3 | CRLF §3.1 | yes | yes | condition (2) |
| 4.3 | CRLF §7.1 | yes | yes | the formula |
| 5.1 | CRLF Layer 8 | yes | yes | the definition of ID_deg in the layer's opening text |
| 5.1 | CRLF §3.2 | yes | yes | finite-step filtrations with levels β_i and values S_i |
| 5.1 | CRLF §3.3 | yes | yes | (b) dilations |
| 5.1 | CRLF §3.4 | yes | yes | images under maps of controlled rank |
| 5.2 | CRLF Layer 8 | yes | yes | ID_deg |
| 5.3 | CRLF §1.1 | yes | yes | definition of a continuous rank lattice |
| 5.3 | CRLF §1.4 | yes | yes | (b) measure algebras |
| 5.3 | CRLF §3.1 | yes | yes | conditions (2)–(4) |
| 5.3 | CRLF §3.2 | yes | yes | finite-step filtrations, 1_S |
| 5.3 | CRLF §3.3 | yes | yes | dilations |
| 5.3 | CRLF §4.2 | yes | yes | uniqueness of the joint rank measure |
| 5.3 | CRLF §5.1 | yes | yes | (b), (c) |
| 5.3 | MatroidOptimization §4.2 | yes, on main | yes | the same sum over the values of w; indicator, w + c, c·w and dependence on f |

No section relies on a result named only in prose. No supplier gap is declared and none is hidden: 2.2 and 3.2, which belong to the theory of shift lattices, are stated in this roadmap with a sentence naming LatticeSystemsWithRealScalingAndPlaces Layers 1 and 2 as their place, which is the rule for a supplier that is still a pull request.

## Verified sound

**Principles.** No route-specific shortcut (2.1 is stated for any lattice with a pseudometric, 2.2 and 3.2 for every shift lattice, Layer 5 for arbitrary functions). No roadmap is planned again: the base's filtrations, distance, convolution and integrated degree are cited, and the source's second definition of the sum is turned into a theorem (4.2) about the base's convolution. Supply runs one way. No algorithm, no copied passage, no machine path, no pull-request number in the README or the plan.

**Sources (the whole sample, 15 targets, and 3.3).** I fetched the four cited files of LSABC26 at the commit of the manifest and the file named under the downstream consumers, and found each of the 61 declarations cited by name, and the instances cited by description, in the file the README names, with the statement the README attributes to it. In particular: the structure `RealFiltration` has the four fields of 1.2(a) (decreasing, left-continuous, integrable abs(a)·tail); `Antitone.integrable_mul_tail` has the continuous weight, the integrable g and the radius R of 1.2(b); `relVal_step_mul_le` has b ≤ a; `integral_levelGap_truncate` and `dist_truncate_sq_le` give `(abs(a) − R)⁺·tail` and `4·exp(C − R)`; `IsSortingLattice.map_sup_and_inf` has the three hypotheses of 2.1(c); `tendsto_of_tendsto_step` is the particular case of 3.1 and `exists_tendsto_of_monotone_or_antitone` assumes a bounded range; `tripleGap_eq` is the six-term identity of 4.1(a) with the same two shears; the `ConeAdd` instance defines the sum by the meet of joins and bounds it through the dilations by 2; `sup_inf_le_iInf_sup`, `normSqAddSub_shift`, `mean_coneAdd`, `le_coneAdd`, `coneAdd_le`, `eq_coneAdd_of_step_mem_uIcc`, `map_step_coneAdd_le` are 4.2 and 4.3; `lovasz_shift` assumes integrability, as 5.1(d) does; `IsFinite.lovasz_mono` assumes agreement at ⊥ and ⊤. The README's own remarks on where it differs from the source (metric versus pseudometric in 2.1, shift lattices in 2.2 and 3.2, leastness without means in 4.3, one integral with junk value 0 in 5.1) are accurate. No locator was flagged as unverified by the author.

**Adversarial table.** Values are computed by me; v = val(⊤).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a)–(d) | chain [0, 1] with s = 1, 1/2, 0 at a < 0, = 0, > 0; level sets [X ≥ a] | ⨅_(b<0) s_b = 1 ≠ 1/2 = s_0 and s_0 ∉ {0, 1}; limits [X ≥ a], [X > a] at distance P(X = a) | (d) fails without left-continuity, as the Check says; statements hold | none |
| 1.2(a) | two-element lattice, const_c; constant family ⊤ | ∫ abs(a)·τ = v·c²/2, at c = 2: 2v and 2·2v = 4v = ‖const_2‖²; constant ⊤ has τ = v on (0, ∞), not integrable | holds; the wrong model (drop (5)–(6)) is excluded | none |
| 1.2(b), Check | subsets of {1, 2, 3}, w = (1, 2, 3), X = (3/2, −2, 1/2) | 1·9/4 + 2·4 + 3·1/4 = 11 on both sides | holds | C01 on the route |
| 1.3(a) | χ = val, const_c against const_0; χ = u^(1/3) on [0, 1] with x_a = a^(−5/2) | c·v, abs(c)·v = v^(1/2)·(abs(c)·v^(1/2)); a^(−5/6) not integrable on (1, ∞) | equality case and non-example hold | N01 on the route |
| 1.3(b) | const_1, const_0, b → 0 and b = 0 | v·(1 − b) → v = ∫ rel; at b = 0, rel(⊤, ⊤) = 0 | holds, sharp | none |
| 1.4(a) | const_1, const_0, both orientations | G = v on 0 < b < a ≤ 1, area 1/2, 2∫G = v = d²; the reversed branch is v on an unbounded region | holds; orientation pinned | none |
| 1.4(b) | const_(−1) with A = 0 at a = 0; general a > A, a < −A | ∫ G(0, b) db = 0 = (0 − 0)⁺·τ; but G(0, 0) = v; (a − A)·val(x_a) and (−A − a)·(v − val(x_a)) | statement holds; one sentence of the route false at (−A, −A) | R01 |
| 1.4 Check (exponential tails) | C = 7/10, A = 13/10 | 2∫(abs(a) − A)⁺·e^(C − abs(a)) da = 4e^(C−A); the integral is 2e^(−3/5) ≈ 1.0976 | holds | none |
| 2.1(a), (b) | quadruples (x, z, y, y), (x, x, y, x), (x, x ⊓ y, x ⊓ y, y); subsets of {1, 2} with count and with its square root | 2 ≠ 4 for the count; 1 + 1 = 2 for the square root | hold; exponent 1 excluded | none |
| 2.1(c) | projection of ℝ² onto the diagonal at (1, 0), (0, 1) | φ(x ⊔ y) = (1, 1), φx ⊔ φy = (1/2, 1/2), d(φx, φy) = 0 < √2 | hypothesis needed | none |
| 2.2 | ℝ: f = 0, g = 3, f′ = 2, g′ = 1; F′ = G′; rank 0 | 1 + 1 ≤ 4 + 4; reduces to LS §1.5(a); only the base is an L² point | holds | none |
| 2.3 | two lines of K², normalised dimension; x′ = y′ = const_0 with exponent p | 1/2 + 1/2 = 1 = d(x, y)²; 1 ≤ 2·(1/2)^(p/2) fails exactly for p > 2 | holds; exponent sharp | none |
| 3.1 | X_n = n·1_([0, 1/n²]); truncations | E[X_n²] = 1; E[(sup X_n)²] = Σ (2n + 1)/(n + 1)² = ∞; x^A between const_0 ⊓ x and const_0 ⊔ x at every level | holds; domination needed | none |
| 3.2 | ℝ with F_n = n; filtrations of min(X, n), P(X ≥ a) = a^(−2) | d(F_n, 0) = n unbounded; val = 2 − 1/n, d² = 1 + 2·log n | holds; both hypotheses needed; decreasing case checked (val bounded below by the same Lipschitz bound) | none |
| 3.3 | const_(−1/n) | levelwise join is ⊤ on a < 0 and ⊥ on a ≥ 0; regularised limit const_0 | holds; regularisation needed | none |
| 4.1(a) | 200 random triples of weighted-subset filtrations, every (a, b) on a half-integer grid including a = b, a = 0, a + b = 0; measure algebra | T = 2·(six terms) at every grid point; pointwise 1_(A≠C) + 1_(C≠B) − 1_(A≠B) ∈ {0, 2} | holds for all a, b | none |
| 4.1(b), (c) | random variables; weighted subsets X = (1, 0, −1), Y = (0, 1, 1), Z = (1, 1, 1), w = (1, 2, 3) | both sides of (b) equal X² + Y² + Z² + 2XY − 2ZX − 2ZY; (c) is (X + t + Y − Z)²; Q = 3·1 = 3 | hold | none |
| 4.1 Check (three lines) | ℓ₁, ℓ₂, ℓ₃ in K², dimension | 2 + 2 − 2 = 2 although 0 ≤ ℓ₃ ≤ K² | weak inclusion insufficient, as said | none |
| 4.2 | two lines; one line twice; X uniform, Y = −X; v = 0 | joins all K² for c ≤ 1, ℓ₁ on 0 < a < min(1, c − 1) and ℓ₂ on max(1, c − 1) < a < c for c > 1, meet 0: const_1; ℓ on 0 < c ≤ 2: 2·1_ℓ; ⊤ at c = 0; quadratic 2tD + t²v ≥ 0 forces D = 0 also when v = 0 | holds; agrees with the base's Checks of 7.1 | C02 on the Needs line |
| 4.3(b), Check | x = y = const_0 with const_1 and const_(−1) | const_1: lower inclusion holds, upper fails at level 1; const_(−1): upper holds, lower fails at a = b = 0 | each inclusion alone insufficient | none |
| 4.3(d) | f collapsing all lines of K² to ℓ₁ | f((x ∗ y)_1) = K², (u ∗ v)_1 = ℓ₁ | join-preservation needed | none |
| 5.1(a) | levels 2 < 5 in 𝔽₂²; levels −1 < 1 with deg(K²) = 1, deg(ℓ) = 2; β₁ < 0 in general | 2·2 + 3·1 = 7; −1 + 4 = 3 = 2 + 1 directly | holds for either sign of β₁ | C03 on the numbers |
| 5.1(b)–(d) | inclusion [0, 1] → [0, 2] with const_1; shift of 1_S | 1 against a divergent integral of −1; deg(S) + c·deg(⊤) both ways | hold | N02 |
| 5.2(a)–(c) | deg′ = 1 off ⊥ at const_(−1); spikes deg_n on the uniform variable | 0 against −1; n·(1/n) = 1 with deg_n → 0 pointwise | hold; hypotheses needed | none |
| 5.3(a) | w = (1, 2), X = (0, 1), Y = (2, 0); t = 0 | 1·4 + 2·1 = 6; 0·x = const_0 = x^0 | holds | none |
| 5.3(b) | {1, 2}, χ = 1 on singletons, 0 otherwise, at (2, 0), (1, 1), (−1, 3); constant χ; summation by parts in general | 2, 0, 4 on both sides, as in MatroidOptimization §4.2; 0 for constant χ | holds; normalisation by χ(∅) pinned | none |

**Conventions with a witness.** Tails (`2∫ abs(a)·τ_(1_S) = val(S)`), level gaps (the triangle 0 < b < a ≤ 1), shifts (`m(shift_c x) = m(x) + c·val(⊤)`, the base's 7.2(b)) each carry a computed witness, recomputed above; the direction of rel agrees with CRLF3 §2.1 (rel(0.7, 0.3) = 0.4).

**Library declarations opened at the pin (15 of 15).** `Antitone.countable_not_continuousAt` (Topology/Order/Monotone.lean), `MeasureTheory.StronglyMeasurable.of_countable_not_continuousAt` (MeasureTheory/Function/StronglyMeasurable/Basic.lean), `MeasureTheory.Measure.dense_of_ae` (MeasureTheory/Measure/OpenPos.lean), `Antitone.measurable` (MeasureTheory/Constructions/BorelSpace/Order.lean), `MeasureTheory.Integrable.mono'` (MeasureTheory/Function/L1Space/Integrable.lean), `MeasureTheory.lintegral_prod` and `MeasureTheory.Measure.measurePreserving_swap` (MeasureTheory/Measure/Prod.lean), `MeasureTheory.integral_prod` (MeasureTheory/Integral/Prod.lean), `MeasureTheory.measurePreserving_prod_add` and `MeasureTheory.measurePreserving_add_prod` (MeasureTheory/Group/Prod.lean, the shears (x, y) ↦ (x, x + y) and (x + y, y), under left and right invariance), `MeasureTheory.tendsto_integral_of_dominated_convergence` (MeasureTheory/Integral/DominatedConvergence.lean), `MeasureTheory.lintegral_liminf_le` (MeasureTheory/Integral/Lebesgue/Add.lean), `MeasureTheory.integral_comp_mul_left_Ioi` (MeasureTheory/Integral/IntegralEqImproper.lean), `integral_comp_neg_Iic` (MeasureTheory/Measure/Lebesgue/Integral.lean, in the root namespace as written), `LipschitzWith`. Each exists in the file the README names.

**Duplication audit.** By object, in the pinned Mathlib and Tau Ceti: no sorting inequality, no filtration of a lattice indexed by ℝ, no Lovász extension or Choquet integral of a set function (the pinned Tau Ceti has `TauCeti.IsSubmodular` only). In the roadmaps on main and at the open heads: "sorting inequality" occurs in no README but the board package of Part III; the meet-of-joins formula for filtrations, the square defect, dominated and monotone convergence of filtrations and the tail form of the definition occur nowhere; the one hit for "meet of joins" (ArakelovDegreesOnArithmeticGaussianGeometriesPartII) is the finite staircase identity of the base's §2.1 applied to two flags, a different statement. The base's §6.3 (closed conditions on filtrations) is about limits of sequences of filtrations and is not 1.1(d). Part II's §8.1(e) states that truncations converge; here that is a Check of 3.1 and not a target, and 1.4(b) is the exact tail formula, which Part II does not state. The Lovász extension is cited from MatroidOptimization §4.2 and not restated; 5.3(b) is the comparison. The overlap facts: no open pull request changes this roadmap, drops an id it cites or defines one only in a revision; nothing here is a second copy.

Overlap check: read ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrationsPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII and ArithmeticGaussianGeometriesPartII (their scope sections); L² filtrations, d, m, M, convolution and ID_deg: ContinuousRankLatticesAndFiltrations; shift lattices, L² points and the levelwise lattice of filtrations: LatticeSystemsWithRealScalingAndPlaces; the cone, superadditivity for all filtrations and the functional calculus: ContinuousRankLatticesAndFiltrationsPartII; nothing this roadmap owns is owned elsewhere.

**Supplier order.** Output of the dependency check:

    candidate: ContinuousRankLatticesAndFiltrationsPartIV is not in the merge order yet; checked as if placed after LatticeSystemsWithRealScalingAndPlaces (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 181 edges, 0 problem(s)

No UPWARD and no CYCLE line. The three roadmap suppliers stand at places 6, 7 and 8 of the merge order and MatroidOptimization is on main. ContinuousRankLatticesAndFiltrationsPartII (place 507) is named only under Scope, as the owner of neighbouring statements, never as a supplier; I checked that no route uses its §§7.2, 7.3, 8.1 or 8.2.

Output of the section check: 65 lines, all of the one form

    UNRESOLVED: TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIV/README.md:<line>: <Roadmap> §<id>: no roadmap has that name
    sections: 65 finding(s) against 79f459f1a554

45 for ContinuousRankLatticesAndFiltrations, 9 for ContinuousRankLatticesAndFiltrationsPartIII and 11 for LatticeSystemsWithRealScalingAndPlaces; none for MatroidOptimization. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. These 65 are the 65 rows of the table above that cite a roadmap not yet on main: each cited section exists where the table says. They clear when the three suppliers reach main and are not defects of this README.

**Completeness.** Every section has its hypotheses, a Needs line and a locator or the words "this roadmap's"; every layer has Examples and Dependencies agreeing with the Needs lines (but C02). All 49 Check bullets were recomputed; each is true and each excludes a named wrong variant or pins a value. The organisation is the roadmap's own (below). The Lean form is not available (this lane does not elaborate; a design has no Lean file).

**Headline theorems.** (1) the meet-of-joins formula with its two extremal properties and the square defect as an integral (4.1, 4.2, 4.3); (2) the sorting inequality of exponent 2 for L² points and for 𝔉(L), with Pythagoras (2.1–2.3); (3) monotone and dominated convergence (3.1–3.3); (4) the Lovász extension (5.3). Each statement of the Summary is made by a section with the same hypotheses. All four are statable once the definitions of the suppliers are restated, as the convention on formal statements says; nothing is padding at this stage (N02 for the package).

Downstream use: `(x ∗ y)_c = ⨅_a (x_a ⊔ y_(c−a))` (4.2; from the Summary and the Downstream consumers paragraph), 5 clauses: L a continuous rank lattice → CRLF §1.1; its complete-lattice structure, for ⨅ over ℝ → CRLF §1.3(d); x, y ∈ 𝔉(L) → CRLF §3.1; x ∗ y → CRLF §7.1; every real c → no hypothesis.
Downstream use: the sorting inequality of exponent 2 on 𝔉(L) (2.3), 4 clauses: 𝔉(L) → CRLF §3.1; levelwise ⊓ and ⊔ stay in 𝔉(L) → LS §§1.5(a), 2.4; d → CRLF §5.1; the inequality's shape → CRLF3 Conventions.
Downstream use: `ID_(χ−χ(∅))(x^X)` is the Lovász extension of χ at X (5.3(b)), 5 clauses: subsets of α with weights as a continuous rank lattice → 5.3 with CRLF §1.1; x^X ∈ 𝔉(L) → 5.3(a); ID_deg → CRLF Layer 8; convergence → 5.1(a); the Lovász extension → MatroidOptimization §4.2.
No Tau Ceti roadmap is named as a consumer; the plan lists none (see the human reviewers).

**Copyright.** Wording: I set the 16 source notes and 8 further passages (the definitions of tail, level gap and square defect in the Conventions, the routes of 2.1(c), 3.2 and 4.2, the Checks of 4.1 and 5.1, the opening of Layer 5) beside the docstrings and comments of the source at their declarations. None reproduces a sentence of the source or follows one clause by clause; what is shared is formulas, the probabilistic reading of level sets, and the numbers of one example (C03). Arrangement: the five layers do not follow the four files. Layer 1 takes from the first third of Basic.lean and the middle of Metric.lean; Layer 2 from the top and the middle of Metric.lean; Layer 3 from its end; Layer 4 from the middle of Metric.lean and from Sum.lean; Layer 5 from the middle of Basic.lean and from Lovasz.lean, which the source places before the metric. The order of the layers is forced where it is fixed at all (3.1 needs 1.4; 4.1 needs 1.4; 4.2 needs 1.2 and 4.1; 5.2 needs 1.3; 5.3 needs 4.2), and Layer 2 needs no earlier layer. Reuse: nothing but C03.

Source independence: 24 passages compared with 1 source (5 files of it), none copied; one example shares its three numbers with a docstring (C03); largest share LSABC26, 16 of 16 source notes; contents compared with the section headings of its files Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent.

Research link: 5.3 recovers the Lovász extension of a set function as MatroidOptimization §4.2 states it after Bach's monograph; the other headlines are the calculus of filtrations that LSABC26 (Sernau after Alpöge et al., 2026) uses for filtrations of modules with a real rank. Rests on the README, MatroidOptimization §4.2 and the docstrings of LSABC26, which I read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory and measure theory. The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are carried only by LSABC26, an unrefereed GitHub Lean repository (lsernau/abc-lean, commit 6b1a33c); maintainers' decision 1 names another repository, which LSABC26 says it rewrites. The Lovász extension is refereed mathematics (cited through MatroidOptimization §4.2; venue not verified here). The pull request's author matches no author of the source.

## Not verifiable

- The Lean form: there is no Lean file at the design stage, and this lane does not elaborate.
- That the cited source files compile: they are machine-written and I read them as text; the manifest notes that the repository's own check file does not cover them. Every statement taken from them was recomputed here independently of that.
- ContinuousRankLatticesAndFiltrationsPartIII is read in its accepted board package, not on main or in an open pull request; its section numbers can still move when it is ported.

Automatic checks set aside as false positives: the 65 UNRESOLVED lines of the section check and the one cross-roadmap citation reported as found nowhere (ContinuousRankLatticesAndFiltrationsPartIII §2.2); the cited roadmaps are open new-roadmap pull requests or an accepted board package, earlier in the merge order, and each cited section exists there.

## Source issues

- none

## For the human reviewers

- Scope: all sixteen sections cite only LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, machine-written, unrefereed); maintainers' decision 1 names a different repository, which LSABC26 says it rewrites.
- Scope: "Downstream consumers" (README line 461) names no roadmap of the repository, only a file of LSABC26, and the plan lists no consumer.
- Licence: sources.toml records LSABC26 as an author page of its repository owner; C03 reports one numerical example that coincides with a docstring of that repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "103cb0e97a32d40b9667d69fcb2d6f5907cb6f5a", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartIV", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
