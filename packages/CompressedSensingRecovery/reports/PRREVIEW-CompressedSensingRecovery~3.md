# Review of CompressedSensingRecovery (pull request #3315 at ee73a23)

**Verdict:** accepted

**Summary.** Accepted: all seven findings of the previous review (four false sentences beside the results in Layers 1 and 4, and three objects with an unnamed second owner) are repaired at this head, and the repairs introduce no new problem; each new Check and route was recomputed and each new cross-roadmap citation resolved. There are no small corrections and one format note, not blocking. Foucart–Rauhut still could not be read legally, so its locators (including the new one, Proposition 2.3, p. 42) and the wording against it remain for the human reviewers.

## N01 — Pull-request numbers and a merge-order remark in the README

Lines 229, 631, 823–824 and 831 carry "(#3325)" and "(#3238)", and "Not owned" says 2.2 is "a target here because this roadmap precedes #3325 in the merge order". A reader a year on cannot follow either. Cite the roadmaps by name and section only (as the same sentences already do), and replace the reason by a timeless one, for instance "2.2 is its finite case p = 1, stated here with its explicit constant".

## Previous findings

- R01 — repaired: 1.5 now says "On ker A the term τ‖Av‖ vanishes, so the robust property with any τ implies the stable property", with τ = 0 as a negative control (fails at v = e_j, j ∈ S: 1 ≤ 0).
- R02 — repaired: the first Check of 1.1 now says the property "fails at S = {0}" and holds at S = {1}, "since ‖v_(Sᶜ)‖₁ = 2|t| > |t| = ‖v_S‖₁".
- R03 — repaired: the Check of 4.3 is now "For ε < 2 the hypothesis on m is unsatisfiable at m = 0", and records that for ε ≥ 2(eN/s)^s it holds there and the claim is trivial.
- R04 — repaired: 4.2 now says "For 1 ≤ m < s the second event is empty, and at m = 0, or m = s with t = 0, the bound is checked directly", with a new Check for m = s, t = 0.
- R05 — repaired: 5.3 gives the Welch bound as "the coherence form of the relative bound of EquiangularLinesAndTwoGraphs 4.3", with the two-case derivation; the section is in *Needs:*, the supplier contracts and "Not owned".
- R06 — repaired: 2.2 says it "is the finite case p = 1 of the inequality that ParametricApproximationAndModelReduction 2.3 … states for 0 < p < q"; "Not owned" names that section as the owner, and that roadmap's 2.3 names 2.2 in return.
- R07 — repaired: 6.1 says the compressive width "is the minimal worst-case error with m linear functionals of QuasiMonteCarloSparseGridsAndTractability 4.1 … that section owns the general notion"; a Check at m = 0 pins the agreement; that roadmap's 4.1 names 6.1.
- C01 — repaired: 6.1 states d^m(B₁ᴺ, ℓᵖ) = c_m(id : ℓ¹_N → ℓᵖ_N) for SNumbers SN-A08, notes the non-closed subspaces in infinite dimension, and 6.3 has a Check (c₁ = 2^(−1/2)).
- C02 — repaired: 4.2 says the first conclusion "is also a corollary of LowRankRandomizedAndTensorApproximation §3.4" for m ≥ 1, t > 0, and why the route through GaussianComparisonInequalities 5.1 and 5.3 is kept.
- N01 — repaired: "(recomputed in Python)" is gone; the two unused Mathlib names left the contract and the unlisted `Submodule.Quotient.mk` pin left the Lean file.
- Question (the locator of 2.2) — answered by the author: the constant-1 form is now cited as Proposition 2.3 with p = 1, p. 42, and Theorem 2.5 as the sharpening; not checked against the book (below).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Check (changed) | A = (1 2), v = t(2, −1), S = {0}, S = {1} against the Lean body of `HasRestrictedNullspace` | S = {0}: ‖v_(Sᶜ)‖₁ = |t| ≤ 2|t| with v ≠ 0, fails; S = {1}: 2|t| ≤ |t| forces t = 0, holds | Check true; agrees with 1.2, 1.4 | none |
| 1.5 Checks (changed) | v ∈ ker A; τ = 0, v = e₁, S = {1}, ρ = 1/2 | on ker A the two bodies coincide; left 1, right (1/2)·0 + 0 = 0 | both Checks true | none |
| 1.6 Check (changed) | η = 0 | ‖Ax − y‖ ≤ 0 gives y = Ax; constraint Az = y; bound 2(1+ρ)/(1−ρ)σ_s + 0 | equals 1.3 | none |
| 2.2 `restrictedLpNorm_compl_le` (docstring, citation changed) | owner's factor at p = 1, n = s; s = 2, q = 2 | (s+1)^(1/q−1) ≤ s^(1/q−1) as 1/q − 1 ≤ 0; 0.5774 ≤ 0.7071 | corollary as claimed | none |
| 4.2 remark and Check (changed) | 1 ≤ m < s; m = 0; m = s, t = 0; §3.4 upper tail on the sphere | threshold 1 − √(s/m) − t < 0 ≤ σ_min; bound exp(0) = 1; 1 + a(s)/√m ≤ 1 + √(s/m) | true | none |
| 4.3 Check (changed) | m = 0; N = s = 1, η = 1, ε = 2e; ε < 2 | hypothesis ⇔ ε ≥ 2(eN/s)^s; 2(1 + log(1/e)) = 0 ≤ 0; s log(eN/s) ≥ s > 0, log(2/ε) > 0 | true | none |
| 5.3 `welch_bound` (route, docstring changed) | mμ² < 1; mμ² ≥ 1; N = 1; m = 0; Mercedes frame | N − Nmμ² ≤ m − mμ² ⇔ N − m ≤ mμ²(N−1); (N−m)/(m(N−1)) ≤ 1/m; Lean value 0; no unit column; 2(3/4)/(1/2) = 3 | route sound | none |
| 6.1 `compressiveWidth` (docstring, Check changed) | m = 0, ℓ¹ ball of ℝ² in ℓ²; d^m against SN-A08 | max(‖e₀ − c‖, ‖e₀ + c‖) ≥ 1, sup at c = 0 is 1; both use rank(X ⧸ M) ≤ n, c₀ = ‖T‖ | true | none |
| 6.2 route (changed) and infinite-dimensional remark | K = −K, x ∈ K ∩ ker A; L with rank(E ⧸ L) ≤ m | max(‖x − Δ0‖, ‖−x − Δ0‖) ≥ ‖x‖; E ⧸ L embeds linearly in ℝᵐ, no closedness used | true | none |
| 6.3 Check (added) | L = span(a, b), |a| + |b| = 1 | √(a² + b²) minimal at a = b = 1/2: 2^(−1/2); c₀ = 1 | true | none |

The rows for the untouched statements stand as in the previous review, of `096fd4a`; the diff changes no Lean statement (three docstrings and three removed `#check` lines).

- Source locators checked against the text: 0 new (the one changed locator, Foucart–Rauhut Proposition 2.3, p. 42, is in the unreadable book).
- Cross-roadmap citations resolved: 6 new or changed (EquiangularLinesAndTwoGraphs 4.3 and SNumbers SN-A08 on main; ParametricApproximationAndModelReduction 2.3, QuasiMonteCarloSparseGridsAndTractability 4.1, LowRankRandomizedAndTensorApproximation 3.2 and 3.4 at their open heads); each states what is attributed to it.
- Library declarations: none new; the contract list lost two names and the Lean file three pins.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 30 `sorry` warnings and no error; no `set_option`, imports `Mathlib` and three existing `TauCeti` modules; signatures unchanged, so the `#check` comparison and the one-tactic probe of the previous review stand.
- Files changed outside the folder: none.
- Pull request text: the description lists EquiangularLinesAndTwoGraphs 4.3 and SNumbers SN-A08, the two pull requests named for ownership, and 30 headlines with 30 `sorry`; it agrees with this head.
- Overlap check: read LowRankRandomizedAndTensorApproximation, QuasiMonteCarloSparseGridsAndTractability, ParametricApproximationAndModelReduction, MathematicalStatisticsHighDimensional, RandomProjectionsAndSketching, GaussianComparisonInequalities, and by object EquiangularLinesAndTwoGraphs and SNumbers; shared: the relative (Welch) bound, owner EquiangularLinesAndTwoGraphs 4.3 (cited); Stechkin's inequality, owner ParametricApproximationAndModelReduction 2.3 (named, finite p = 1 case kept here); minimal error with linear information, owner QuasiMonteCarloSparseGridsAndTractability 4.1 (named); Gelfand numbers, owner SNumbers SN-A08 (compared).
- Source independence: changed passages only: 9 changed passages compared with the 5 roadmap sections they cite, none shared; the one source they cite, FR, could not be read, so wording against it was not compared; largest share FR, all locator brackets of the layers; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: The targets are the recovery theory of Foucart–Rauhut (2013): stable recovery under the restricted isometry property as in Candès–Romberg–Tao (2006), quoted in Nesterov–Nemirovski (2013) §1.2, and the widths of the ℓ¹ ball used in information-based complexity (Novak–Woźniakowski 2008); rests on the README's references and the Nesterov–Nemirovski text read in the previous review.

## Not verifiable

- Foucart–Rauhut, *A Mathematical Introduction to Compressive Sensing* (Birkhäuser 2013): the DOI resolves only to the publisher's paywalled page; this covers the changed locator of 2.2 (Proposition 2.3, p. 42, and Theorem 2.5, p. 43) and every other Foucart–Rauhut locator of the sample (1.1, 1.2, 1.5, 2.3, 2.4, 3.4, 4.4, 5.3, 5.4, 5.5, 5.7, 6.5, 6.6).
- Novak–Woźniakowski, Lemma 4.3, p. 109, and Theorem 4.4, p. 111 (6.2): the publisher's volume is not open.

Automatic checks set aside as false positives: the Lean section heading "Library declarations cited in the README" was flagged as having no declaration under it; it heads the block of `#check` pins of library declarations, which the form rules allow.

## Source issues

- none

## For the human reviewers

- Not tested: Foucart–Rauhut carries every locator bracket of the layers and could not be read; wording was not compared with it, and its arrangement only with the public chapter list (previous review).
- Licence: the README names the author's own public formalisation lean-NASC (Apache-2.0, `NASC/SparseRecovery.lean` at 609a366); its declaration names, carriers (`ι → 𝕜` over `RCLike`) and statements differ from `Suggested.lean`.
