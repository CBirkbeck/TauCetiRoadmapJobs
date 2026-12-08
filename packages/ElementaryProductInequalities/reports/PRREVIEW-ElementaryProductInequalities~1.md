# Review of ElementaryProductInequalities (pull request #4799 at 3d0c2b2)

**Verdict:** accepted

**Summary.** Accepted: no finding. All twelve statements were recomputed on degenerate and boundary instances and each route was checked step by step; the Lean signatures agree with the README, every cited library declaration exists at the pins, and the two cross-roadmap citations resolve. There are five small corrections, none blocking: three hypotheses the statements do not need (the sign condition in 2.1, summability in 3.4 and in the second statement of 3.3), a route input that has no id, six targets without a source locator, and no named consumer. The Bromwich locators could not be read from a legal copy, and the scope (elementary inequalities, each proved in full in the README) is left to the human reviewers.

## C01 — Statement 2.1 holds for every `aᵢ ≤ 1/2`; the hypothesis `0 ≤ aᵢ` is not needed

The Summary says the inequalities are asked for "in the generality in which they are true", and the README points out that the matching upper bound needs "no sign condition"; the lower bound needs none either, so a user with factors `1 − aᵢ > 1` would have to re-prove it. With `f(x) = log(1 − x) + x + x²` one has `f(0) = 0` and `f′(x) = x(1 − 2x)/(1 − x)`, negative for `x < 0` and positive on `(0, 1/2)`, so `f ≥ 0` on `(−∞, 1/2]`, that is `exp(−x − x²) ≤ 1 − x` there. Instance: `a = (−1)` gives `e⁰ = 1 ≤ 2`; `a = (−3)` gives `e^{−6} ≤ 4`.

The smallest change: drop `ha₀` from `exp_neg_sum_sub_sum_sq_le_prod_one_sub` and "`0 ≤`" from 2.1 (lines 243 and 254), and add the case `x ≤ 0` to the route. One route for it from the pin: Mathlib `Real.one_sub_inv_le_log_of_pos` at `1 − x` gives `−log(1 − x) ≤ (1 − x)⁻¹ − 1`, and `(1 − x)⁻¹ ≤ 1 + x + x²` because `(1 + x + x²)(1 − x) = 1 − x³ ≥ 1`. The Check at `9/10` still separates the bound `1/2`.

## C02 — Statement 3.4 and the second statement of 3.3 are true without the summability hypothesis

Both texts present summability as required ("so the statement assumes summability", line 359; "so summability is assumed there too", line 338), and a caller must then supply it. For 3.4: if `0 ≤ aᵢ ≤ 1` and `a` is not summable, the product converges (route of 3.2) and is not positive (3.2), so it is `0`, and `0 ≤ e⁰ = 1`; instance `aₙ = 1/(n + 2)`. For `one_add_tsum_le_tprod_one_add`: if `a ≥ 0` is not summable the product diverges (3.1) and the statement reads `1 + 0 ≤ 1`; I checked this junk-value case in Lean at the pin. The first statement of 3.3 does need it, as the README shows.

This is the author's choice to make. Either drop `ha : Summable a` from the two declarations, as the pinned `TauCeti.norm_tprod_one_add_le_exp_tsum` does for the non-multipliable case by a case split, or keep it and say in 3.3 and 3.4 that the statement remains true without it and that the hypothesis is kept so that only the convergent case is asserted.

## C03 — The exponential upper bound that 3.2, 3.4 and the Layer 2 example rest on has no id

The `*Needs:*` lines of 3.2 and 3.4 (lines 308 and 367) and the Dependencies of Layer 3 cite "the exponential upper bound of 'Already available'", which is neither a target, nor a supplier section, nor a pinned declaration: it is a two-line derivation in a list of library facts, so an implementer of Layer 3 has nothing to point at and each will write a private copy, which is the duplication the roadmap sets out to end (the README counts 16 such copies). The derivation itself is right: I elaborated the two lines at the pin under `∀ i ∈ s, a i ≤ 1`.

The smallest change would be to give it an item of its own in Layer 2 (say 2.2, statement and the two-line route, in the README only; it need not enter `Suggested.lean`) and to cite that id from 3.2 and 3.4.

## C04 — Six targets carry no source locator, and the Wiśniewska reference is attached to none

1.1, 1.5, 1.6, 2.1, 3.3 and 3.4 are marked "(Proved here.)" with no locator, and the second entry of the References is cited by no item of the layers, so a reader cannot tell what it supports. I read it: its §1, inequality (2), is `∏ (1 − aᵢ) ≥ 1 − ∑ aᵢ` for `aᵢ ∈ (0, 1)` and `n ≥ 2`, with the reference to Mitrinović, p. 210, as the References say. That is statement 1.2 on the open interval, not 1.1.

Cite it at 1.2 beside Bromwich ("Wiśniewska, §1, (2), there for `aᵢ ∈ (0, 1)`, `n ≥ 2`"), and give 1.5 and 1.6 a locator in a standard reference for the Bonferroni inequalities and for the Bernoulli-inequality proof of AM–GM; for 1.1, 2.1, 3.3 and 3.4, where the README's proof is the source, "(Proved here.)" would then be a statement of fact rather than a gap.

## C05 — The README names no statement in Tau Ceti that would use these inequalities

The motivation is the number of re-proofs in outside Lean projects; no roadmap or library area of Tau Ceti is named as a consumer, so a reader cannot check that the shapes chosen fit a use. One exists on main: ArithmeticStatisticsPartIV §3.5 bounds `∏_{i≥3} (1 − 3^{−i})` below by `1 − ∑_{i≥3} 3^{−i}`, which is the first statement of 3.3 as written (factors in `[0, 1]`, a summable geometric series from Mathlib). Naming that use, and any other the author knows, in a short "Downstream consumers" paragraph would settle it.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 one-sign Weierstrass | `s = ∅`; `(−1,−1)`; `(−1/2,1/2)`; `(−4,−4,−4)`; `(−2,−2,−2)` | `1≤1`; `−1≤0`; `1>3/4` fails (sign); `−11>−27` fails (`<−1`); `−5≤−1` (remark on `−2`) | true; both hypotheses needed; induction step recomputed | none |
| 1.2 Weierstrass product | `∅`; `(1/2,1/2,1/2)`; `(1,1)`; `(4,4,4)` | `1≤1`; `−1/2≤1/8`; `−1≤0`; `−11>−27` fails | true; is 1.1 at `x=−a` and 1.5 at `m=1` | none |
| 1.3 `∏(1−a) ≤ (1+∑a)⁻¹` | `∅`; `(1/2,1/2)`; `(1,1)`; `(2,2)` | `1≤1`; `1/4≤1/2`; `0≤1/3`; `1>1/5` fails | true; `P(1+∑a) ≤ PQ ≤ 1` rechecked | none |
| 1.4 `∏(1+a) ≤ (1−∑a)⁻¹` | `∅`; `(1/4,1/4)`; `(1)` | `1≤1`; `25/16≤2`; `2>0⁻¹=0` fails | true; `∑a<1` needed, junk inverse excluded | none |
| 1.5 Bonferroni | `∅`; `(1/2,1/2)`, `m=0,1,2`; `(3,3)`, `m=0`; `(−1/2)`, `m=0` | `0`; `3/4, 1/4, 0`; `−3<0`; `−1/2<0` | true; recursion `Eₘ(insert) = Eₘ + bⱼEₘ₋₁` and `E₀ + bⱼP` recomputed | none |
| 1.6 AM–GM, product form | `∅`; `(1,4)`; `(2,2,2)`; `(0,5)`; `(−1,−1,1)` | `1≤(0/0)⁰=1`; `4≤25/4`; `8=8`; `0≤25/4`; `1>−1/27` fails | true; Bernoulli step gives `(B/A)ⁿ⁺¹ ≥ zⱼ/A` | none |
| 2.1 exponential lower bound | `∅`; `(1/2)`; `(9/10)`; `(−1)`; `(1/2,1/2)` | `1≤1`; `0.4724≤0.5`; `0.181>0.1` fails; `1≤2`; `0.2231≤0.25` | true; also true for `a<0` | C01 |
| 3.1 `Multipliable (1+a) ↔ Summable a` | `1/(n+1)²`; `1/(n+1)`; `(−1,1,1,…)`; `ι` empty | both true; partial products `n+1`, both false; product `0` converges, not summable; both true | true in both directions; `a ≥ 0` needed | none |
| 3.2 positivity of `∏'(1−a)` | `1/(n+2)²`; `1/(n+2)`; `(1,0,…)`; `(2,2,0,…)` | `1/2>0`, summable; partial `1/(n+1)→0`; `0`, summable, `a₀=1`; `1>0` but `a₀<1` fails | true both directions; product never the junk `1` | none |
| 3.3 `1−∑'a ≤ ∏'(1−a)` | `1/(n+2)²`; `1/(n+2)` without summability | `0.355≤0.5`; `1≤0` fails | true; summability needed | none |
| 3.3 `1+∑'a ≤ ∏'(1+a)` | `2⁻ⁿ⁻¹`; non-summable `a≥0` | `2≤2.384`; `1+0≤1` holds | true; summability not needed | C02 |
| 3.4 `∏'(1−a) ≤ exp(−∑'a)` | `1/(n+2)²`; `(2,2,0,…)`; `1/(n+2)` without summability | `0.5≤0.5247`; `1>e⁻⁴` fails; `0≤1` holds | true; summability not needed | C02 |
| Exponential upper bound ("Already available") | the two tactic lines at the pin; `a=(−1)` | elaborates under `a i ≤ 1` on `s`; `2≤e` | true; no id | C03 |
| Layer examples | `aᵢ=1/n`, `n=1,2`; Layer 2 at `n=2` | `0≤0≤1/2`, `2≤2`; `0≤1/4≤1/2`, `2≤9/4`; `0.2231≤0.25≤0.3679` | agree with 1.1–1.3, 2.1 | none |

- Downstream use: ArithmeticStatisticsPartIV §3.5, `∏_{i≥3}(1 − 3^{−i}) ≥ 1 − ∑_{i≥3} 3^{−i}`, 3 clauses: factors in `[0,1]` → arithmetic; summable → Mathlib `tsum_geometric_of_lt_one`; conclusion → 3.3 `one_sub_tsum_le_tprod_one_sub`.
- Downstream use: positivity criterion for `∏'(1 − aᵢ)` (3.2), 4 clauses: `aᵢ ∈ [0,1]` → hypotheses; convergence → route of 3.2 (Mathlib `tendsto_atTop_ciInf`); "if" → Mathlib `tprod_one_add_ne_zero_of_summable`; "only if" → exponential upper bound (C03) and Mathlib `summable_of_sum_le`.
- Source locators checked against the text: 1 of 6 (Wiśniewska §1 (2) and its reference to Mitrinović p. 210, `Wisniewska2025` lines 22–32 and 334); the 5 Bromwich locators not read.
- Library declarations opened at the pins: 51 Mathlib names and 8 Tau Ceti names of the supplier contracts, all found by `#check`; statements read for `Real.prod_one_add_le_exp_sum` (`Mathlib/Analysis/Complex/Exponential.lean`), `Real.geom_mean_le_arith_mean` (`Mathlib/Analysis/MeanInequalities.lean`), `one_add_mul_le_pow`, `tendsto_atTop_ciInf`, `summable_of_sum_le`, `multipliable_one_sub_of_summable`, `tprod_one_add_ne_zero_of_summable`, `Real.neg_log_one_sub_sub_le` (`TauCeti/Analysis/SpecialFunctions/Log/NegLogOneSub.lean`) and the Tau Ceti product bounds.
- Duplication by object: the pinned Mathlib and Tau Ceti were searched for `1 ± ∑` against `∏ (1 ± ·)`, Bonferroni, a power form of AM–GM and criteria for `∏' (1 ± ·)`; none of the twelve statements is there.
- Cross-roadmap citations resolved on main: GlobalHolomorphicFunctions 1.4 (with the name cited) and 1.5; ComplexHessianEquations §2.1 (Maclaurin); MeansMajorizationAndDiscreteInequalities (scope read).
- Supplier order: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no upward or cyclic edge; the roadmap consumes Mathlib and Tau Ceti only.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else; `#check @name` of all 12 declarations compared with the README, no binder lost, no difference. One-tactic probe: `simp`, `rfl` and `exact?` close none of the 12.
- Automatic checks: all passed on this head; no change outside the folder.
- Pull-request text: read against the head; no sentence contradicted, and it states that the roadmap is new.

Overlap check: read ExplicitExpLogBounds, HausdorffSummability, MeansMajorizationAndDiscreteInequalities; nothing shared (ExplicitExpLogBounds lists the one-variable bound `e^(−x−x²) ≤ 1 − x` as available and leaves finite products to this roadmap; this roadmap leaves one-variable bounds out).

Source independence: 6 passages compared with 1 source (Wiśniewska §1), none shared; largest share Bromwich, 5 of 5 locators in the layers; its text and contents could not be read, so wording and arrangement were not compared with it. From the locators alone, two of its articles carry 5 of 12 targets across two of three layers, which is not a one-to-one mapping.

Research link: H. Wiśniewska (2025, arXiv) generalises the classical Weierstrass inequality, statement 1.2 here; this rests on the README's References and the text read. The README otherwise motivates the targets only by re-proofs in outside Lean formalisations, naming no published result that uses them.

## Not verifiable

- Bromwich 1908, Art. 38 inequalities (2), (3), (4) and Art. 39, pp. 95–97 (cited for 1.2, 1.3, 1.4, 3.1, 3.2): the only copy named is a scan on a host the sources service does not accept, and it found no other legal copy; the statements themselves were verified by computation.
- The declarations credited under "Prior formalization" (repository, commit, file, name) and the counts of independent projects: the outside repositories were not opened.
- The pull-request description's account of Tau Ceti main after the pin: only the pin was read; none of the declarations it names is in the pinned Tau Ceti.

## Source issues

- **Misprint** in Wisniewska2025 at reference [6], printed page 11: the source says Mitrinović's *Analytic Inequalities* appeared with Springer in 1990; it should be 1970; affects nothing.

## For the human reviewers

- Scope: the subject is elementary inequalities; every target has a complete proof of a few lines in the README, the roadmap defines no object, and its sources are a 1908 textbook and one 2025 arXiv preprint.
- Scope: the stated motivation is counts of re-proofs in outside Lean repositories (README, "Prior formalization"); the README names no later theory or Tau Ceti roadmap that uses the targets.
- Licence: the README credits outside formalisations whose names coincide with declarations here (for example `prod_one_sub_le_inv_one_add_sum`, `one_sub_sum_le_prod_one_sub`, `one_add_tsum_le_tprod_one_add`, in google-deepmind/formal-papers and others); their statements and licences were not compared.
- Not tested: Bromwich, the source with the largest share of locators, could not be read; wording and arrangement were not checked against it. Its scan is on archive.org, a host the sources service does not classify.
