<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37153#issuecomment-7801338112 -->
Review (claude) of dd65404

Verdict: needs_changes

**Source independence:** 27 passages compared with 1 source, none shared (the source is Lean code without prose; the README uses its terminology, as it says, and none of its statements' wording); largest share AAC26, 43 of 43 locators; contents compared with the folder structure of AAC26: independent.

**Research link:** none found in the refereed literature. The README names no published result; its one source is AAC26 (Alpöge, Anonymous and Claude, 2026, readable edition by Sutherland), a machine-written Lean development whose project folders concern abc, Roth, the subspace theorem and class groups. This rests on the source's folder names and the README's list of consumers.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 6.1(b) puts the two intervals the wrong way round, against the roadmap's own witness for the direction of the scaling flow

   An implementer who follows the route of 6.1(b) (line 635) is told that `q·o = scale_(v(q))(o)` "would need `qE = E` on `(−v(q), 0]` and `qE = 0` on `(−∞, −v(q)]`". With the roadmap's convention `scale_t[V] = [V_(·+t)]` (6.1, data) and `o = E` on `(−∞, 0]`, the subspace `scale_v(o)` is `E` on `(−∞, −v]` and `0` on `(−v, 0]`; this is also the witness in the Conventions ("`scale_1(o)` is `K` on `(−∞, −1]`") and the Check of 4.4. Since `q·o` is `qE` on `(−∞, 0]`, equality needs `qE = E` on `(−∞, −v(q)]` and `qE = 0` on `(−v(q), 0]`: the reverse of what is written. Tested on `E = K`, `v(q) = 1`: `scale_1(o)` is `K` on `(−∞, −1]`, so the sentence as written would have `qK = 0` exactly where `scale_1(o)` is `K`.

   The conclusion `E = 0`, and so statement (b), is unaffected. The smallest change: exchange the two intervals in that sentence.

2. **F02** (P2) The bound `abs(h(S, n)) ≤ max(card ι·rel(n, o), rel(o, n))` stated in 13.5 is false for two or more coordinates

   Layer 13 fixes `S` pure in ι coordinates, and the sentence under the statement of 13.5 (line 1202) gives the bound with `card ι` on one term only. From 13.2(a), (d) one gets `h(S, n) ≤ card ι·rel(n, o)` and `−h(S, n) ≤ card ι·rel(o, n)`, so the factor belongs on both terms. Instance: `S = o^ι` with `card ι = 2` and `n = scale_c(o)`, `c > 0`. Then `h(S, n) = card ι·ind(n) = −2c` by 13.2(a), while `rel(n, o) = 0` and `rel(o, n) = c`, so the right side is `c < 2c`. A formaliser who registers the bound as written registers a false lemma.

   In 13.5 itself only `S = r(y_β)` in one coordinate is used, where the bound holds. The smallest change: write `max(rel(n, o), rel(o, n))` and say "for `S` in one coordinate", or put `card ι` on both terms.

**Summary.** The design is mathematically sound in its stated results: every headline statement and every sampled target survived the instances I computed, the supplier sections and library declarations it cites all exist and state what is used, and the supply direction is clean. Two sentences assert false mathematics and must be corrected before acceptance: a step in the route of 6.1(b) that contradicts the roadmap's own convention for the scaling flow, and a bound in 13.5 that fails in two or more coordinates. Both repairs are one line each. There are five small corrections and five format notes, none blocking.

## C01 — Four locators in Layer 2 point at files that do not contain the statement

A reader who opens the cited files for 2.2, 2.3 and 2.4 does not find the results. In AAC26, the file CG/IntegralIdentityIdentity.lean holds exactly four results: the complete CAT(0) instance on the L² points, the identification of the geodesic point with the least upper bound of the shifted meets (2.2(a), (b)), the affinity of val along geodesics (its theorem at extraction line 37) and the closed convex level sets (line 51), that is 2.3(a), (b). The README cites this file only in 2.1, "for the mean-value lemma", and the file has no mean-value lemma. For 2.3 it cites CG/IsLUBLeDist.lean (the comparison inequality only) and CG/IsClosedConvexNonempty.lean, which contains definitions only (44 lines, no theorem about val). For 2.4 it cites CG/L2Point.lean "for the shift-lattice structure", but that file treats an abstract shift lattice and says nothing about filtrations.

The routes of 2.2–2.4 are the README's own and are complete, so no result depends on this. Cite CG/IntegralIdentityIdentity.lean in 2.2 and 2.3, move the mean-value lemma of 2.1 to the file that has it, and mark 2.4 "No source" as 4.5, 6.1, 6.2 and 12.5 are marked. The same two file names stand in the plan's locator for 2.3.

## C02 — The Check "The base must be preserved" in 1.5 exhibits a map that preserves the base

The swap `(a, b) ↦ (b, a)` fixes the base `(0, 0)`; as the Check itself says, what it fails to preserve is the shifts. So the Check shows that the shifts are needed in 1.5(b) and says nothing about the base. A witness for the base: on the flow in one direction, `f(a, b) = (a + 1, b − 1)` preserves ⊓, val and every shift, moves the base to `(1, −1)`, and sends the L² point `(0, 0)` to `(1, −1)`, which is not an L² point since its second coordinate is not 0 (1.2, Checks). Either retitle the Check "The shifts must be preserved" or add this second witness.

## C03 — Three Checks hold for every candidate and so test nothing

"Equality in (a)" of 13.3 reads `2h(S, n) ≤ 2h(S, n)`, true of any function `h`. "(c) for a permutation" uses `S = o²`, which the swap fixes, so it reads `h(S, n) = h(S, n)`. "The identity" in 12.4 says that the identities give nothing.

A Check of 13.3(a) that could fail, computed in the place of 12.5 with `E = K²`: `S = r(ℓ₁)`, `S′ = r(ℓ₂)`, `S″ = o`, so `S ∩ S′ = 0`, `rel(S″, S + S′) = 0`, and `n = ev(1_(ℓ′))`. By the Check of 13.1 the left side is `1/4 − 1/4 = 0` if `ℓ′` is `ℓ₁` or `ℓ₂` and `−1/4 − 1/4 = −1/2` otherwise; the right side is `h(o, n) + h(0, n) = ind(n) = 0`. A bracket with the opposite sign would give `+1/2 > 0` and fail. For (c), the swap applied to `r(ℓ) ⊕ 0` tests something.

## C04 — Two roadmaps are described in the present tense as existing, and they are only planned

"Downstream consumers" says that RealisationOfMatrixRankFunctionalsPartII "builds closed systems" and "cites the filed numbering", and "Not here" says that it "owns the realisation of shift-preorder functionals"; EntropyProfilesAndGaussianModelsPartII "uses" Layers 3–5 and 9. Neither is on main, in an open roadmap pull request, or a package on the board; RealisationOfMatrixRankFunctionals and ContinuousRankLatticesAndFiltrationsPartII, also said to "own" material, are board folders holding a filed target only. A reader looking for these texts finds none. Say that they are planned, as ContinuousRankLatticesAndFiltrations does in its own "Downstream consumers" ("is planned to use"), and that the named material is outside this roadmap.

## C05 — The reason given for stating 12.1 here rests on a text that does not exist and on the merge order

The locator paragraph of 12.1 and "Owned here" say that squared Busemann limits "belong to the metric theory of CAT(0) spaces" and are stated here because ContinuousRankLatticesAndFiltrationsPartII, "which states it", is not earlier in the merge order. That roadmap has no text (it is a filed target), so "which states it" cannot be checked, and the argument as written invites the reply that the statement should then go to CATZeroSpaces. The sound reason is already in the text: CATZeroSpaces leaves the boundary at infinity out of its scope ("Not treated here", its Scope section), Tau Ceti has the Busemann function of an isometric ray, and 12.1 is the form this roadmap needs (speed `c ≥ 0` including `c = 0`, the squared normalisation, inequality (c)). Give that reason and drop the other.

## N01 — The text refers a dozen times to "the filed statement", which a reader cannot open

The table "Numbering of the filed statement", "The filed verification" (6.1), "The filed case" (6.1), "The filed constant" (13.4), "in the filed statement" (7.1, 12.4) and the three mentions of "the merge order" are process words. Would a neutral wording do ("for a field `K` and `E = K^N`"; "the source has the constant 4φ"), with the numbering table kept, if the consumers need it, under a heading that says what document it maps?

## N02 — The Summary's gloss of "real-valued lattice" omits the monotone-sequence conditions

"A lattice with a modular, strictly monotone rank val" leaves out conditions (iii) and (iv) of ContinuousRankLatticesAndFiltrations 1.1, on which completeness in 2.2 rests. A clause such as "and limits of bounded monotone sequences" would make the headline true as read cold.

## N03 — "Geodesic line" in the Check "Shift lines" of 2.2

`s ↦ shift_s(F)` has speed `rank^(1/2)`; CATZeroSpaces calls a geodesic line an isometry `ℝ → X`, which this curve is only for rank 1 or after reparametrisation.

## N04 — The rate is used outside its domain of definition in the route of 5.4(a)

4.2 defines `rate(S)` for closed `S ⊆ o^ι`; the route applies it to `scale_(−t)(S)` and `o^ι + scale_(−t)(S)` with the remark "defined by scaling". One sentence in 4.2 or 5.2 extending the definition to all closed `S` by the same formula would cover the use.

## N05 — The manifest lists four sections as citing AAC26 that the README marks "No source"

`cited_for` of the manifest entry includes 4.5, 6.1, 6.2 and 12.5, and after C01 would wrongly include 2.4 too.

## Questions for the author

- No closed system satisfying the scalar condition at a prime is exhibited: 6.1(b) shows that the roadmap's one family of models never satisfies it. So 7.2 for `v = v_ℓ`, 9.3(a) and 9.4 over `F_P` have no instance in the text, and the Checks of 7.2 are conditional. Does a model exist that a Check could name (the source's place at a prime, perhaps), and which roadmap is to construct it? I could not verify existence from the files I read.
- 13.5 is stated for finite-step `y`. For `n` squeezed by `φ`, 13.2(e) gives `abs(h(r(y_β), n)) ≤ φ·min(val(y_β), 1 − val(y_β))`, which is integrable for every L² filtration, and both sides are continuous in `y` (12.3(c)). Is the restriction to finite-step `y` needed?
- 10.1 does not say whether a scalar condition can be arranged in the closed system `T`; the first named consumer uses both 10.1 and the scalar conditions. Is that left to the consumer?

## Verified sound

**Dependency check.** Output of the gate:

    candidate: LatticeSystemsWithRealScalingAndPlaces is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
    depcheck: 38 roadmaps, 143 edges, 0 problem(s)

No UPWARD or CYCLE line. The two suppliers are ContinuousRankLatticesAndFiltrations (earlier in the merge order; read at its package README) and CATZeroSpaces (on main). None is on the excluded list. No `gap:` token and no "must provide" line; the design plans no supplier addition.

**Principles.** No route-specific shortcut found (closed systems are over any commutative ring, with the source's restriction to ℤ lifted and 4.5 added; the coefficient changes of 9.3 are over ℤ because the scalar conditions are); no re-planned roadmap; no algorithm; no Lean file at this stage, so no `sorry`'d data or `set_option` to check. This lane does not elaborate.

**Adversarial table** (sampled targets, headline theorems, and the targets the findings touch).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.4(a)–(e) | ℝⁿ; rank 1 with `F = shift_(−φ)o`, `G = shift_φ o` | `d² = 2∫(max(a,0)²/2 + max(−a,0)²/2)dμ = ∫a²dμ`; shift formula `∫(a+s)² = d² + 2s(val F − val G) + s²·rank`; `μ = δ_(−2φ)`, `rd = 2φ`, `d² = 4φ² = δ·rd` at `δ = 2φ` | holds | none |
| 1.2(c) reflection | ℝⁿ | `Σ max(F_i − G_i + r, 0) = Σ max(G_i − F_i − r, 0) + Σ(F_i − G_i) + nr` | holds | none |
| 1.2 Check, flow in one direction | `(a, b)` | `rel((a,b), shift_r o) = max(a − r, 0) + max(b, 0)`, `rel(o, shift_r(a,b)) = max(−a − r, 0) + max(−b, 0)`; integrable iff `b = 0` | holds | none |
| 1.5(b) | `f(a,b) = (a+1, b−1)`; swap | first moves base, image of `(0,0)` not L²; swap fixes base | statement holds; Check mislabelled | C02 |
| 2.1(b), 2.2 (headline 1) | ℝⁿ; three lines of `K²`; `H = F`, `H = γ(τ)` | `M_τ = (1−τ)F + τG`; at `H = F`: `d(F, M_τ)² ≤ τ²D²`; at `H = γ(τ)`: `(1−τ)τ²D² + τ(1−τ)²D² − τ(1−τ)D² = 0`; `K²`: `1/4 ≤ 1/2 + 1/2 − 1/4 = 3/4` | holds | none |
| 2.3(a) | `H = shift_s F` in 2.1(b) | left `d(F,M)² + 2s(val F − val M) + s²·rank`; right `s²·rank + τ²D² + 2sτ(val F − val G)`; slopes equal | holds | locator, C01 |
| 2.3(b) | rank 0 | X = {o}, level set at `c ≠ 0` empty; rank > 0: `shift_(c/rank)(o)` has val `c` | holds | none |
| 2.4 | `const_e`; two lines of `K²`; `c = 0` | `val(shift_s y) = val(y) + sc`; `val(const_e) = ce`; `I(1_(ℓ₁), 1_(ℓ₂), r) = (1 − r)/2` on `[0,1]`, so `d² = 2·(1/4 + 1/4) = 1`; meet at `τ = 1/2`, `s > 0`: ⊤ to `−s/2`, `ℓ₂` on `(−s/2, min(s/2, 1 − s/2)]`; join `const_(1/2)`; `d(1_(ℓ₁), const_(1/2))² = 2·(1/16 + 1/16) = 1/4` | holds | locator, C01 |
| 3.2 (headline 2a) | 6.1 with `E = K`, ι = 2 | `ind A = ind B = 1`, `ind(A ∩ B) = 0`, `ind(A + B) = 2`; `ind(shift_s A) − ind(shift_s o) = ind A` from (L5) | holds | none |
| 3.3(a), (b) | field system on `K²`, `Y = ℓ₁`, `D = ℓ₂`; coordinate splitting | left 1, right 0 without `D ⊆ Y`; `p·o^ι = o^κ` from `ps = 1`, `j⁻¹o^ι = o^μ` from `rj = 1` | holds | none |
| 4.2 | ℓ = 4; sign of `v` | `padicValInt 4 2 = 0`, `padicValInt 4 4 = 1`, so `o = 2·(2·o) = scale_1(o)`, against `ind = −1` | holds | none |
| 4.5 | ℤ → ℚ on the field system | `ℤ·(1,0)` not distinguished; integers act through ℤ → R′ → R | holds | none |
| 5.2, 5.3, 5.4 (headline 2b) | `S = K²` on `(−∞,−1]`, ℓ on `(−1,0]` | `N_S(φ) = φ` (φ ≤ 1), `2φ − 1` (φ ≥ 1); `rel(S, scale_1 S) = 1 + 1 = 2`; `rel(S, scale_(1/2)S) = 1/2 + 1/2`; `rate(gS) + rate(S ∩ ker g) = 1 + 1`; `sat S = o²`, `lr = 2` | holds | none |
| 6.1(b) | `E = K`, `v(q) = 1` | `scale_1(o) = K` on `(−∞,−1]`, 0 on `(−1,0]`; `q·o = qK` on `(−∞,0]` | statement holds; route sentence reversed | R01 |
| 6.2 | `E = K`; `E = K²` | X a line, `d = abs(c − e)`; `ind[1_ℓ] = 1/2`; `∫(val y_a − 1_(a<0))da` on both sides | holds | none |
| 7.1, 7.2 (headline 2c) | `t = (1,2)ᵀ`; `p = [[1,1],[1,−1]]`; ι empty; `v = 0` | `st = 1` with `s = (1,0)`; `rel(o, pY) = rel(o, p·o) + rel(p·o, pY)`; det −2 gives 1 at 2, 0 at 3; empty: `v(1) = 0 = rel(0,0)` | holds | none |
| 9.1, 9.2 | `E = K`; `E = K²` | closed between `scale_1 o` and `o`: `K` on `(−∞,a]`, rank `a + 1`; `ρ(ℓ on (−∞,−1/2])` has rank `(1/2)·(1/2) = 1/4` | holds | none |
| 9.3 | `E = ℚ` over ℤ; `E = ℤ/4` | `q·scale_1(o) = scale_1(o)`, `o ∩ ker q = 0` by 7.1; ℤ/4: 2 not bijective, not killed by a prime | holds | none |
| 9.4 | preimages | `a_g(o^ι ∩ t⁻¹eY) = o^ι ∩ t⁻¹a_g(eY)` from 8.1 with `S = o^ι` | holds | none |
| 11.1 | non-exact realisation through `ℓ₀` | `lr = 1/2 = val(ℓ)`; `r(ℓ₁ + ℓ₂) = o ≠ r(ℓ₁) + r(ℓ₂)` | holds | none |
| 11.2 | `const_c`; `1_ℓ`; `s ≡ ⊤`; least-bound argument | `∫(1_(β≤c) − 1_(β<0)) = c`; `ind = 0 + 1·(1/2)`; `rel(shift_β o, o) = β` unbounded against `rel(U, o) < ∞`; `M ⊆ trunc_n(U)` for all `n` | holds | none |
| 11.4 (headline 3a) | finite-length and non-exact realisations | `rel(F, shift_u G) = ind F − ind(F ∩ shift_u G) ≤ I(y, y′, u)`; distances `1 = 1` and `0 < 1` | holds | none |
| 12.1 | ℝ; speed 0; tripod; `γ(λt)` | `f_t(n) = cn − n²/(2t)`; `(1 − 1/t)d(n,γ0)² + c² − 2f_t(n)`; `f_t^λ = λ·f_(λt)`; Tau Ceti `busemann` is `sup_t (t − d(γt, x))` | holds | wording, C05 |
| 12.3 (headline 3b) | `y = 1_ℓ`, `z = 1_(ℓ′)` | Reshetnyak with `(n, n′, γt, γ′t)`; `f_t(ev z) ≥ M − ‖z°‖²/(2t)`; `M(y°, z°) = (1/4 + 1/4 − 1)/2 = −1/4` | holds | none |
| 12.5 (headline 4) | `E = K`, `K²` | sup of `[y_β on (−∞, β]]` is `[y]`; exactness holds | holds | none |
| 13.1 | `S = r(ℓ)`, `n = [K² to −1/2, ℓ′ to 1/2]` | `B_(1/2) = 1/4 − 0` or `1/4 − 1/2` | holds | none |
| 13.2(e) | `S = 0`, `S′ = o`, `n = scale_(−φ)o` | `rel(P′, P + n^ι) ≤ rel(S′, trunc_(2φ)S) = 2φ·Δlr`, difference in `[−φΔ, φΔ]`; sharp at φ | holds | none |
| 13.3(a) | three lines of `K²` | left `0` or `−1/2`, right `0` | holds | Check, C03 |
| 13.4 | `x = scale_φ o`, `x′ = scale_(−φ)o` | `x ⊆ shift_φ o ⊆ shift_(2φ)x′`, so `d² ≤ 2φ·rd`; `4φ² = 2φ·2φ` | holds | none |
| 13.5 bound | `S = o²`, `n = scale_c(o)` | `abs(h) = 2c`, right side `c` | false as written | R02 |
| 13.5 identity | `y = 1_ℓ`, `n = [K² to −a, ℓ to a]` (ind 0) | `h(r(ℓ), n) = a/2`; `f_t(n) = (ta − a²)/(2t) → a/2` | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 2.1, 2.4 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | conditions (i)–(iv); `rel(a,b) = 0` iff `a ≤ b` |
| 1.2, 1.4, 2.1, 2.2, 5.4 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | triangle for rel, rd a metric, val 1-Lipschitz, joint Lipschitz (c) |
| 2.1, 2.2, 2.4, 5.4, 11.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (b) directed joins, (c) completeness, (d) distributive law |
| 6.1, 6.2 | ContinuousRankLatticesAndFiltrations 1.4 | yes | yes | (a) modules of finite length |
| 2.4, 6.2, 11.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | conditions (1)–(6) |
| 11.4 | ContinuousRankLatticesAndFiltrations 3.2 | yes | yes | constants, finite-step filtrations, shifts |
| 12.2 | ContinuousRankLatticesAndFiltrations 3.3 | yes | yes | dilation as a reparametrisation |
| 2.4 | ContinuousRankLatticesAndFiltrations 4.2 | yes | yes | rank measure |
| 2.4, 6.2, 11.2, 11.4, 12.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | moments m and M, symmetry |
| 12.2, 12.3 | ContinuousRankLatticesAndFiltrations 4.4 | yes | yes | measures of dilated filtrations |
| 2.4, 6.2, 11.2, 11.4, 12.2, 12.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | I, d, and `d² = M(x,x) + M(y,y) − 2M(x,y)` |
| 1.4 | ContinuousRankLatticesAndFiltrations 5.3 | yes | yes | the route of the triangle inequality |
| 11.4, 12.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | (a) density |
| 12.2 | ContinuousRankLatticesAndFiltrations 7.2 | yes | yes | (d) centring at total rank 1 |
| 3.1, 4.5, 6.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | submodule systems |
| 3.1, 3.3 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | direct sums, products, powers |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | morphisms and actions |
| 3.1–3.3, 4.1, 4.3, 5.1, 5.2, 6.1, 7.1, 9.1, 9.2, 10.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (i)–(iv), strict, complete, contractions |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank of a finite-mass system |
| 11.2 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | Sub(ι) a continuous rank lattice |
| 10.1 | ContinuousRankLatticesAndFiltrations 11.6 | yes | yes | completion |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | rank-preserving actions |
| 9.1, 11.2 | ContinuousRankLatticesAndFiltrations 12.3 | yes | yes | sub-quotient `A/B` with `rel(A,B) < ∞`, finite mass not assumed |
| 2.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete space; same on main and at the open revision |
| 2.3, 12.2 | CATZeroSpaces 3.1 | yes | yes | geodesically convex sets; the Check on ranges of lines |

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.IsCATZeroSpace` and `IsGeodesicSegment.dist_sq_le`, `IsCATZeroSpace.dist_sq_add_dist_sq_le` (Topology/MetricSpace/CATZero.lean; the class extends the geodesic-space class and has no completeness field); `IsGeodesicSegment` (Topology/MetricSpace/Length.lean); `IsGeodesicSegment.eqOn_of_isCATZeroSpace` (Topology/MetricSpace/CATZero/Geodesic.lean); `convexAlongGeodesics_dist_sq` (Analysis/GradientFlow/GeodesicConvex.lean); `busemann`, `busemannApprox`, `tendsto_busemannApprox`, `lipschitzWith_busemann` (Topology/MetricSpace/Busemann.lean; the function is the supremum of `t − d(γ t, x)`, as the Conventions say). Mathlib: all 30 names of the supplier contracts exist, among them `StieltjesFunction.measure`, `MeasureTheory.Measure.ext_of_Ioc`, `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`, `ConvexOn.monotoneOn_rightDeriv`, `exists_hasDerivAt_eq_slope`, `Module.length_eq_add_of_exact`, `Submodule.exists_smith_normal_form_of_rank_eq`, `padicValInt.mul` (which needs the prime as a `Fact`, as 4.2 uses it).

**Sources: the seeded sample.** The author flagged no locator as unverified. I read 27 files of AAC26 through the sources service, under the existing key; the manifest is as the author recorded it.

- 1.4: CG/L2Point.lean, CG/Isometry.lean, CG/AddBound.lean, CG/SubmoduleEqTop.lean. The definition of the distance, the measure identity (a), the metric and shift invariance (b), the shift formula (c), the bound (d) and the final bound of (e) are there. Confirmed.
- 2.3: the statement is in CG/IntegralIdentityIdentity.lean, not in the two files cited (C01). The mathematics is confirmed; the source's level-set statement assumes the set nonempty, which the README replaces by `rank > 0`.
- 2.4: not in the source (C01); verified by computation against ContinuousRankLatticesAndFiltrations 3.1 and 5.1.
- 3.2, 3.3: LSD/LatticeSystem.lean. Axioms (L1)–(L7), the log index, modularity, strict monotonicity, monotone limits, the shift-lattice structure, the split exact sequence, products and powers: confirmed, over any commutative ring. 3.3(a) is the README's own statement of a step the source uses.
- 4.5, 6.2, 12.5: marked "No source"; verified by computation.
- 9.3, 9.4: FMS/Lift.lean and SRI/DepSubalgebraEndDegreeDepData.lean. The reduction over ℤ, the coefficient changes to ℚ under the trivial condition and to `ZMod P` under the condition at a prime, and the induced action for a coefficient field onto which the integers surject: confirmed. The README's statement of 9.4 over ℚ is new, as it says.
- 11.1, 11.2, 11.4: FH/CmpPure.lean, SRI/ExistsIsLUB.lean, SRI/ClosedSubPurePureData.lean, and StepIntegrals/DistIdentity.lean of project 14. Realisations, `r(⊤) = o`, `r(⊥) = 0`, existence of the bound with its log index, the inequality with the integrated relative rank, 1-Lipschitz, equality under comparability and under exactness: confirmed, with the source's hypothesis that the families take the values ⊤ and ⊥, which the README removes by its own route (checked above).
- 12.1: CG/HstTendstoCoeAtTop.lean. Convergence, inequality (c), the Lipschitz bound, the mixed bound behind 12.3(c) and the scaling (d): confirmed, in the source for a complete CAT(0) space; the README's route through Tau Ceti's Busemann function needs no completeness.
- 13.4: FH/BoundedDegree.lean. (a), (b), (c) confirmed; (d) is there with the constant 4φ, and the README's 2φ follows from 1.4(e) as computed.
- Also read for the definitions and for 10.1: SS/MeasuredSystems/RealValuedLattice.lean, LSD/ClosedSubmoduleSystem.lean (axioms (C1)–(C7), purity, local rank, both scalar conditions), TFR/SubEqApp.lean (the statement of 10.1 over ℤ), GBE/RelEqPadicValInt.lean (7.1, 7.2), SRI/GeometryPlace.lean (places).

**Duplication audit.** No shift lattice, L² point, lattice system, log index or local height of a pure subspace in the pinned Mathlib or Tau Ceti, on main, or in the open roadmap pull requests (searched by object and by name). Tau Ceti has the Busemann function of an isometric ray and its Lipschitz bound; 12.1 uses them and adds concavity, the squared normalisation and inequality (c), which neither library has. ContinuousRankLatticesAndFiltrations places "Hadamard spaces and cones over them, the CAT(0) cone of L² filtrations" with its planned Part II; this design proves the Hadamard property for shift lattices in general and records the filtrations as the instance 2.4, without the cone structure. Part II has no text, so there is no second owner now; its design will have to cite 2.2, 2.4 and 12.1 here.

Overlap check: read CATZeroSpaces (main and its open revision), InjectiveMetricSpacesAndTightSpans, HigherTeichmullerTheoryDictionary, ManifoldOptimization; nothing shared. The open revision of CATZeroSpaces keeps 1.1 and 3.1 and its scope sentence on the boundary at infinity.

**Completeness.** Every target has its hypotheses, a route or a named outline, a `*Needs:*` line and either a locator or "No source". Every layer has its dependencies. The four outlined routes (2.1(b), 10.1, 13.3(a), (b), 13.5) are named in the Conventions with the step that carries the difficulty. The organisation is the roadmap's own: the layers draw on the source's folders in mixed order (Layers 1–2 on one folder, Layer 5 and 8 on another, Layer 7 on a third), and the order is forced by the dependency lines (3 needs 1; 4 needs 3; 5 needs 4; 9 needs 5 and 7; 11 needs 5; 12 needs 11 and 2; 13 needs 12).

**Headline theorems** (from the Summary): the Hadamard space of L² points with its geodesics (2.1, 2.2); the shift lattice of a lattice system (3.2), modularity, rank–nullity and saturation of the rate (5.2, 5.4), determinants (7.2); the map `y ↦ n(y)` and the pairing (11.4, 12.3); real filtrations of a module of finite length (6.1, 6.2, 12.5). Each is stated in a layer with the same hypotheses. There is no Lean file at this stage.

Downstream use: reduction under the trivial scalar condition (named consumer, 9.1–9.3), 5 clauses: closed system over ℤ → 4.1; trivial scalar condition → 4.2; finite-mass system of mass 1 → ContinuousRankLatticesAndFiltrations 10.1 and 9.1; the embedding `e` and the map `ρ` → 9.1, 9.2; coefficients in ℚ → 9.3(b).

Downstream use: the closed system around a lattice system (named consumer, 10.1), 4 clauses: lattice system over R → 3.1; chain and tails → 3.1; closed system → 4.1; the isomorphisms `e_ι` and their compatibilities → 10.1 (the images `tA + B` and preimages `s⁻¹A` follow from the listed ones, since `tA + B` is the image of `A ⊕ B` under a matrix with a right inverse).

Downstream use: local heights compute the pairing (later roadmaps, 13.5), 6 clauses: place → 12.2; realisation → 11.1; finite-step filtration → ContinuousRankLatticesAndFiltrations 3.2; `n ∈ X` with `ind n = 0` → 3.4, 3.1; `b_y` → 12.3; `h` → 13.1.

Source independence: 27 passages compared with 1 source, none shared (the source is Lean code without prose; the README uses its terminology, as it says, and none of its statements' wording); largest share AAC26, 43 of 43 locators; contents compared with the folder structure of AAC26: independent.

Research link: none found in the refereed literature. The README names no published result; its one source is AAC26 (Alpöge, Anonymous and Claude, 2026, readable edition by Sutherland), a machine-written Lean development whose project folders concern abc, Roth, the subspace theorem and class groups. This rests on the source's folder names and the README's list of consumers.

## Not verifiable

- The four outlined routes (2.1(b), 10.1, 13.3(a), (b), 13.5) were checked on instances and against the source's statements, not step by step: the source's proofs run through further files that I did not read.
- The source's hypothesis in its statement of 10.1 and the structure it concludes are defined in files I did not open; I confirmed only that the statement has the shape of 10.1, over ℤ.
- The remark in 12.3 that the source has (c) and (e) only at log index 0 was not checked.
- The licence of AAC26 (Apache-2.0 in the manifest) was not opened.

## Source issues

- **Gap** in AAC26 at LSD/ClosedSubmoduleSystem.lean, the scalar condition at ℓ: the source states the condition for an arbitrary natural number ℓ; it should require ℓ prime, since for ℓ = 4 no closed system satisfies it; affects nothing.

## For the human reviewers

- **Scope.** The only source is AAC26, a machine-written, unrefereed Lean development (the manifest's `version_note`). No refereed text is cited for any headline theorem, and I found none for shift lattices or closed systems.
- **Scope.** The named consumers (RealisationOfMatrixRankFunctionalsPartII, EntropyProfilesAndGaussianModelsPartII) exist only as filed targets; no later theory with a text could be named.
- **Licence.** The manifest records AAC26 as Apache-2.0 from its NOTICE file; I did not open that file. The README reuses the source's terminology and none of its identifiers.
- **Ownership to come.** ContinuousRankLatticesAndFiltrations assigns the Hadamard space of L² filtrations to its planned Part II; this design proves it as 2.2 with 2.4. Part II will need to cite rather than restate.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dd65404b6f85a934ff9b3a333073b013c88ee7d2", "job": "REV-DESIGN-LatticeSystemsWithRealScalingAndPlaces", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
