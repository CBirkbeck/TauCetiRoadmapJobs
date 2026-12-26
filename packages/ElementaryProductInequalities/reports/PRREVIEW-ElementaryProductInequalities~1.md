# Review of ElementaryProductInequalities (pull request #4799 at 3d0c2b2)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every one of the twelve statements was recomputed on degenerate and boundary instances, every proof route was followed step by step, the file elaborates with `sorry` as its only warning, and every cited Mathlib and Tau Ceti declaration exists at the pins with the stated hypotheses. There are six small corrections and no format note, none blocking. Left for a human: the five locators into Bromwich could not be checked against the text (no copy the sources service accepts), and five Lean names coincide with names the README credits to outside repositories.

## C01 — The remark in 1.1 that equal entries give Bernoulli's inequality holds only when `x² ≥ 0`, which a partially ordered ring does not give

In 1.1 (line 61) the sentence "With all `xᵢ` equal to one `x ≥ −1` this is Bernoulli's inequality" follows a sentence about linearly ordered rings but reads as a remark on 1.1 itself, which is stated over partially ordered rings. There the pairwise hypothesis becomes `0 ≤ x²`, which can fail, and Bernoulli fails with it: in `ℝ[t]` ordered by "all coefficients nonnegative", `x = t − 1 ≥ −1`, yet `(1 + x)² − (1 + 2x) = t² − 2t + 1` has a negative coefficient. Adding "when `x² ≥ 0`, as in a linearly ordered ring" makes the sentence exact; the instance would also serve as a Check that the pairwise hypothesis is needed even for equal entries.

## C02 — The `*Needs:*` lines of 3.2 and 3.4 name a paragraph of prose where the routes use four Mathlib declarations

Both lines (308 and 367) give "the exponential upper bound of "Already available"" as a need. That bound is neither a section nor a declaration, so the dependency cannot be read from the line, by a person or by a tool. The derivation the README gives does compile at the pin (checked: `Finset.sum_neg_distrib`, `Real.exp_sum`, `Finset.prod_le_prod₀`, `Real.one_sub_le_exp_neg`). Either list those four names on the two lines, or, since 3.2, 3.4 and the Layer 2 example all use the bound, give it a section number of its own in Layer 2 and cite that.

## C03 — Six targets carry no locator into the literature

1.1, 1.5, 1.6, 2.1, 3.3 and 3.4 are marked "(Proved here.)" with a complete route and no source. The routes are correct (each was checked), so nothing is unsupported, but a reader cannot place the statements. The reference list says Bromwich, Art. 38 holds inequalities (1)–(6) while the layers cite only (2), (3) and (4): if (1) is the nonnegative case of 1.1, cite it there; a textbook locator for the same-sign form of 1.1, for the Bonferroni inequalities behind 1.5 and for AM–GM by Bernoulli (1.6) would complete the set.

## C04 — The second statement of 3.3 and the statement of 3.4 are true without their summability hypothesis

For `aᵢ ≥ 0` not summable, `1 + ∑' aᵢ ≤ ∏' (1 + aᵢ)` reads `1 ≤ 1` (the README says so, lines 336–338). For `aᵢ ∈ [0, 1]` not summable, 3.4 reads `∏' (1 − aᵢ) ≤ 1`, and the product converges to a value in `[0, 1]` by the route of 3.2, so it also holds; the text of 3.4 (line 359) says only that the right side would be a junk value. The hypothesis is thus the author's choice in both, not a need. Would it be better to drop it in `one_add_tsum_le_tprod_one_add` and `tprod_one_sub_le_exp_neg_tsum`, as Mathlib does for statements that survive the junk values, or to keep it and say in 3.4, as 3.3 does, that the statement is true without it?

## C05 — The pointer to GlobalHolomorphicFunctions places analytic orders in its Layer 1.5, which is the uniform-tail product criterion

In "Not owned here" (lines 433–436): "with locally uniform products and analytic orders in its Layer 1.5". At main, GlobalHolomorphicFunctions §1.5 is the uniform-tail criterion for products of functions; analytic orders of the products are in its §1.2. The pointer to §1.4 and the declaration name are right. Write "uniform convergence of products in its §1.5 and analytic orders in its §1.2".

## C06 — `metadata.toml` has no `core = true` line

The roadmap is real analysis (`topic = "math.CA"`), which the repository's README counts as core; the neighbouring MeansMajorizationAndDiscreteInequalities, same topic, has the line. Without it, workers that choose a roadmap for themselves pass this one over. Add `core = true` after the topic.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `one_add_sum_le_prod_one_add_of_mul_nonneg` | `s = ∅`; one index; `(−1,−1)`; `(−1/2,1/2)`; `(−4,−4,−4)`; `ℝ[t]`, `x = (t−1,t−1)` | `1≤1`; `1+x≤1+x`; `−1≤0`; `1>3/4` (pairwise fails); `−11>−27` (`≥−1` fails); `2t−1 ≰ t²` (pairwise fails) | true; both hypotheses needed; induction step uses only `1+xⱼ≥0`, `xⱼxᵢ≥0` | C01 |
| 1.1 remark, `−2` relaxation over a linear order | `(−2,−2)`; `(−3/2,−1/2)` | `−3≤1`; `−1≤−1/4` | true as argued (two cases checked) | none |
| 1.2 `one_sub_sum_le_prod_one_sub` | `∅`; `(1/2,1/2,1/2)`; `(1,1)`; `(4,4,4)` | `1≤1`; `−1/2≤1/8`; `−1≤0`; `−11>−27` | true; instance `x=−a` of 1.1 | none |
| 1.3 `prod_one_sub_le_inv_one_add_sum` | `∅`; `(1/2,1/2)`; `(1)`; `(2,2)` | `1≤1`; `1/4≤1/2`; `0≤1/2`; `1>1/5` | true; `P(1+∑a)≤PQ=∏(1−a²)≤1` | none |
| 1.4 `prod_one_add_le_inv_one_sub_sum` | `∅`; `(1/4,1/4)`; `(1)` | `1≤1`; `25/16≤2`; `2>0⁻¹=0` | true; strict `∑a<1` needed | none |
| 1.5 `neg_one_pow_mul_prod_one_sub_sub_le` | `∅` all `m`; `(1/2,1/2)`, `m=0,1,2`; `(3,3)`, `m=0`; `(−1/2)`, `m=0`; `(1,1)`, `m=1` | `0`; `3/4, 1/4, 0`; `−3`; `−1/2`; `0−(1−2)=1≥0` | true; recurrence `Eₘ(insert)=Eₘ+bⱼEₘ₋₁`, `E₀(insert)=E₀+bⱼP` rederived | none |
| 1.6 `prod_le_sum_div_card_pow` | `∅`; `(1,4)`; `(2,2,2)`; `(0,5)`; `(−1,−1,1)` | `1≤(0/0)⁰=1`; `4≤25/4`; `8=8`; `0≤25/4`; `1>−1/27` | true; Bernoulli step gives `(B/A)ⁿ⁺¹≥zⱼ/A` | none |
| 2.1 `exp_neg_sum_sub_sum_sq_le_prod_one_sub` | `∅`; `(1/2)`; `(1/2,1/2)`; `(9/10)` | `1≤1`; `0.4724≤0.5`; `0.2231≤0.25`; `0.1809>0.1` | true; `−log(1−x)−x ≤ x²/(2(1−x)) ≤ x²` on `[0,1/2]` | none |
| Exponential upper bound ("Already available") | the two-line derivation, elaborated at the pin | compiles without error for `aᵢ≤1` on `s` | true as stated | C02 |
| 3.1 `multipliable_one_add_iff_summable` | `ι` empty; `1/(n+1)²`; `1/(n+1)`; `(−1,1,1,…)` | both sides true; both true; partial products `n+1`, both false; product `0` converges, not summable | true; nonnegativity needed | none |
| 3.2 `tprod_one_sub_pos_iff` | `ι` empty; `1/(n+2)²`; `1/(n+2)`; `(1,0,…)`; `(2,2,0,…)` | `1>0`; partial `(n+2)/(2(n+1))→1/2`; partial `1/(n+1)→0`; `0`; `1>0` but `a₀<1` fails | true; `aᵢ≤1` needed; value never junk | none |
| 3.3 `one_sub_tsum_le_tprod_one_sub` | `1/(n+2)²`; `1/(n+2)` without summability | `0.355≤0.5`; `1≰0` | true; summability needed | none |
| 3.3 `one_add_tsum_le_tprod_one_add` | `2⁻ⁿ⁻¹`; non-summable `a≥0` | `2≤2.384`; `1+0≤1` | true, also without summability | C04 |
| 3.4 `tprod_one_sub_le_exp_neg_tsum` | `1/(n+2)²`; `(2,2,0,…)`; `1/(n+2)` without summability | `0.5≤0.5247`; `1>e⁻⁴`; `0≤e⁰=1` | true, also without summability | C04 |
| Layer 1 and 2 examples | `aᵢ=1/n`, `n=1,2,3` | `(1−1/n)ⁿ = 0, 1/4, 8/27 ∈[0,1/2]`; `(1+1/n)ⁿ = 2, 9/4, 64/27 ≥ 2`; `n=2`: `e^{−3/2}=0.223≤1/4≤e⁻¹` | agree with 1.1–1.3, 2.1 | none |

- Source locators checked against the text: 1 of 6 (Wiśniewska §1, inequality (2), with its reference to p. 210 of Mitrinović; Wisniewska2025 lines 22–32); the 5 into Bromwich not readable.
- Library declarations opened at the pins: 47 by `#check` (39 Mathlib, 8 Tau Ceti: `Real.neg_log_one_sub_sub_le` in `TauCeti/Analysis/SpecialFunctions/Log/NegLogOneSub.lean`, four in `TauCeti/Algebra/Order/BigOperators/ProdSubProd.lean`, one in `TauCeti/Analysis/Normed/Ring/Ultra.lean`, two in `TauCeti/Analysis/Normed/Ring/InfiniteProd.lean`); and the remaining cited Mathlib names by their source files; all exist, hypotheses as the README gives them.
- Duplication by object: the pinned Mathlib and Tau Ceti were searched for the twelve statements (names and shapes); none found. `simp` and `exact?` close none of the twelve.
- Cross-roadmap pointers resolved at main: 3 (GlobalHolomorphicFunctions §1.4 and its declaration; MeansMajorizationAndDiscreteInequalities Layer 1; ComplexHessianEquations §2.1); one inexact (C05). No `*Needs:*` line cites another roadmap, so the table `| section | cites | found | states what is used? | note |` has no row.
- Elaboration: `Suggested.lean` elaborates, 12 `sorry` warnings and nothing else; the twelve elaborated types were compared with the README statements, no binder lost, generality equal.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`. The section check is unavailable in this checkout and was not run.
- Headline theorems (the six bullets of the Summary): all stated in `Suggested.lean`; none is padding by the one-tactic probe.
- Filed text: none found.

Downstream use: 1.1 (Weierstrass inequality for factors of one sign), 4 clauses: ordered commutative ring → Mathlib `IsOrderedRing`; finite sum and product → Mathlib `Finset.sum`, `Finset.prod`; `−1 ≤ xᵢ` on `s` → hypothesis; pairwise products → hypothesis.
Downstream use: 1.5 (Bonferroni for a product), 4 clauses: ordered commutative ring → Mathlib; `bᵢ ∈ [0,1]` on `s` → hypotheses; truncation → `Finset.powerset` filtered by card; sign → `(−1)^(m+1)`.
Downstream use: 3.2 (positivity of `∏' (1 − aᵢ)`), 3 clauses: unconditional product → Mathlib `tprod`; summability → Mathlib `Summable`; `aᵢ ∈ [0,1]`, `aᵢ < 1` → hypotheses. The README names no consumer roadmap; its own headlines are its goal.

Overlap check: read ExplicitExpLogBounds (open), GlobalHolomorphicFunctions, MeansMajorizationAndDiscreteInequalities and ComplexHessianEquations (main); nothing shared: the first disclaims finite-product inequalities, the second owns the normed majorant (§1.4, not restated here), the last two own power means and Maclaurin, not the polynomial AM–GM of 1.6.

Source independence: 1 passage compared with 1 source (Wiśniewska §1 against 1.2), nothing shared beyond the formula; largest share Bromwich, 5 of 6 locators; Bromwich's text and contents could not be read, so wording and arrangement were not compared with it (three layers of eleven sections against two cited articles).

Research link: the Weierstrass inequalities are the tool of the classical convergence theory of infinite products (Bromwich 1908, Art. 38–39, per the README); Wiśniewska (2025, read) describes inequality 1.2 as the object of continuing extensions and cites Mitrinović, *Analytic Inequalities*, for it. Rests on the README and that preprint.

Scope: mainstream mathematics — classical real analysis. Bromwich, *Infinite Series* (Macmillan, 1908) carries 1.2–1.4, 3.1, 3.2: venue from the README, text not readable here. Wiśniewska, arXiv:2512.04650v1 (read; unrefereed), cites Mitrinović, *Analytic Inequalities* (Springer) for 1.2. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Bromwich, Art. 38 inequalities (2), (3), (4) and Art. 39 (the locators of 1.2, 1.3, 1.4, 3.1, 3.2): the sources service accepts no copy at the address the README gives (the host is in no licence class), and no other legal copy was found; the statements themselves were checked by computation.
- The counts of independent projects and the repositories, commits and declarations listed under "Prior formalization": outside repositories were not opened.
- The description's paragraph on Tau Ceti after the pin: those declarations are not in the pinned Tau Ceti, and only the pin was read.
- The section check: unavailable in this checkout.

## Source issues

- **Misprint** in Wisniewska2025 at reference [6], printed page 11: the source says Mitrinović's *Analytic Inequalities* appeared with Springer in 1990; it should be 1970; affects nothing.

## For the human reviewers

- Not tested: Bromwich holds 5 of the README's 6 locators (1.2, 1.3, 1.4, 3.1, 3.2); neither its text nor its contents page could be read, so wording, arrangement and locators were not compared with it.
- Licence: the README links a scan of Bromwich (1908) at archive.org; the sources service puts that host in no licence class. The book is from 1908; whether the scan is an acceptable place to read it is yours to settle.
- Reuse: five `Suggested.lean` names (`prod_one_sub_le_inv_one_add_sum`, `prod_one_add_le_inv_one_sub_sum`, `one_sub_sum_le_prod_one_sub`, `one_add_tsum_le_tprod_one_add`, and `tprod_one_sub_pos_iff` up to a suffix) are names README lines 452–542 credit to outside repositories; those files were not opened.
