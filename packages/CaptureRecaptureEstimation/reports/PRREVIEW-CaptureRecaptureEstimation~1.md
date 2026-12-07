# Review of CaptureRecaptureEstimation (pull request #4386 at 3fe9a18)

**Verdict:** needs changes

**Summary.** Needs changes, for one false sentence outside the stated results: the scope section says the recapture count `m = 0` has positive probability, which holds only when `n₁ + n₂ ≤ N`. All eleven stated results were recomputed by exact enumeration and none failed; `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking. Two of the three sources (Darroch 1958 and Seber 1980) could not be read from a legal place, so their locators are unverified, and that is left for the human reviewers.

## R01 (P2) — The scope section says `m = 0` has positive probability, which is false whenever `N < n₁ + n₂`

The last bullet of "Scope and ownership" (README line 452) excludes the Lincoln–Petersen estimator `n₁n₂/m` because it is "undefined at `m = 0`, which has positive probability, so it has no expectation". A reader takes from this that the estimator never has an expectation under the hypergeometric model. That is false in exactly the regime the roadmap's headline lives in.

The mass at `m = 0` is `C(N − n₁, n₂)/C(N, n₂)`, which is positive if and only if `n₁ + n₂ ≤ N`. For `N = 4`, `n₁ = n₂ = 3` the law of `m` has masses `3/4` at `2` and `1/4` at `3`, so `m ≥ 2` always and `E[n₁n₂/m] = (9/2)(3/4) + 3(1/4) = 33/8`. The estimator is defined on the whole support and has an expectation whenever `N < n₁ + n₂`, which is inside the range `N ≤ n₁ + n₂` of 2.1 and 2.2.

The smallest change is to qualify the clause: "it is undefined at `m = 0`, which has positive probability exactly when `n₁ + n₂ ≤ N`, so it has no expectation there". The exclusion itself can stay.

## C01 — The negative control of 3.1 calls a nonempty event empty

The second Check of 3.1 (README line 278) says that without the hypothesis `∑_{J ∋ i} u J = n i` "the event is empty", with the instance `N = 2`, one sample of size `1`, `u {1} = 2`. The event of the statement is a set of families `ι → Set α`, and here it is `{S | S₁ = univ}`, which is not empty. It has probability `0` under the law, because the law charges only samples of size `1`. The values in the Check are right (left side `0`, right side `1/2`), so the control does its job.

Writing "the event has probability `0`" (or "contains no family with the prescribed sizes") makes the sentence match the statement it tests.

## C02 — The Tau Ceti lemma cited for the law of `m` is on `Finset`, while Layer 3 samples are `Set α`, and the README does not say so

"Scope and ownership" (README line 447) cites Tau Ceti's `Finset.map_card_inter_uniformOn_powersetCard` as identifying the law of `m` for a uniform second sample. That lemma is about `uniformOn (s.powersetCard n : Set (Finset α))`. The multi-sample law of the Conventions (line 56) is a product of `uniformOn {t : Set α | t.ncard = n i}`, and MathematicalStatisticsFoundations 9.5 on main writes the same design as `uniformOn {s : Finset (Fin N) | s.card = n}`. So the cited lemma does not apply to the Layer 3 law as it stands, and nothing in the README states that `|S₁ ∩ S₂|` under the two-sample case of that law is hypergeometric. The agreement of 2.3 with 3.4 and of 2.4 with 3.5 is asserted by computation only.

No stated result depends on this. One clause in the scope section would do: that Layer 3 uses `Set α` to match `setBernoulli`, that the cited lemma and MathematicalStatisticsFoundations 9.5 use `Finset`, and that the transfer between the two carriers is not a target here. Alternatively the two-sample identification could be added as a target of Layer 3.

## N01 — The headline list in the module docstring differs from the Summary's

The docstring of `Suggested.lean` (lines 17–21) names 1.1, 2.2, 2.3, 3.1 and 3.4 as the headlines. The README Summary names 2.2, 2.3 with 2.4, the Darroch results 3.1, 3.2, 3.4, 3.5, and 3.6, and treats 1.1 as the tool behind 2.2. Every one of them is stated in the file, so nothing is missing; the two lists would be easier to match if they agreed.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 inverse rising-factorial moments | all `n₁, n₂ ≤ N ≤ 12`, `j ≤ 4` (4095 cases); `N = 5, n = (2,2), j = 1`; `N = 4, n = (2,2), j = 2` | exact sums equal the formula in all 4095; `57/10 = 6·19/20`; `30 = 5·6`; equality with `(N+1)^(j)` iff `N ≤ n₁+n₂` in all | holds | none |
| 2.1 Chapman's bias | all `n₁, n₂ ≤ N ≤ 12` (819 layouts); `N = 5, (2,2)`; `N = 4, (2,2)` | `N − E = (N+1)C(N−n₁,n₂+1)/C(N+1,n₂+1)` in all; `47/10`, bias `−3/10`; mean `4` | holds | none |
| 2.2 Seber's estimator unbiased | 455 layouts with `N ≤ n₁+n₂`, 364 with `N > n₁+n₂`; `N = 4, (2,2)`; `N = 3, (1,1)`; `N = 6, (3,3)` | equal in all 455; unequal in 220 of 364; `7/2 = 7/2`; `4/3 ≠ 8/9`; `31/5 = 31/5` | holds; hypothesis needed | none |
| 2.3 Petersen maximisers | all `1 ≤ m ≤ min(n₁,n₂)`, `n₁, n₂ ≤ 12` (650 cases, 305 ties); `(4,6,3)`; `(5,5,2)`; `(2,5,2)` | argmax set equals `{N ≥ n₁+n₂−m : Nm ≤ n₁n₂ ≤ (N+1)m}` in all; `L(7) = L(8) = 4/7`; `12`; `L(5) = 1`, `L(4) = 0` | holds | none |
| 2.4 no recapture | `n₁, n₂ ≤ 8`, `N < 200`; `(1,1)`; `n₁ = 0` | zero below `n₁+n₂`, strictly increasing after, `L(5000) ≈ 0.9976` for `(3,4)`; `(N−1)/N`; constant `1` | holds; `n₁ ≥ 1` needed | none |
| 3.1 law of capture histories | brute force over all families, `N ≤ 5`, up to 3 samples, sizes `≤ N` (559 layouts); `N = 4, (2,2), r = 3`; `N = 2, (1), u = 2` | every history-count event has mass `N^{↓r}/(∏C(N,nᵢ) ∏u_J!)`; `2/3`; left `0`, right `1/2` | holds | C01 (wording of the control) |
| 3.2 expected unseen count | same 559 layouts, including `N = 0` and no samples; `N = 5, (2,3)`; `N = 1, (2)` | `E U = N∏(1 − nᵢ/N)` in all; `6/5`; left `0`, right `−1` | holds; `nᵢ ≤ N` needed | none |
| 3.3 second factorial moment | same 559 layouts, including `N ≤ 1`, `nᵢ ∈ {N−1, N}`; `N = 4, (1,1,1,1)` | `E[U(U−1)]` equals the product formula in all (both `0` for `N ≤ 1`); `3/4` | holds | none |
| 3.4 Darroch's equation and maximisers | 1050 pairs (sizes, `r`), up to 5 samples, zero sizes included, roots counted by Sturm sequences; `(2,3,4), r = 6`; `(3,3), r = 5`; `(2,2), r = 1` | exactly one root `≥ r` in all, `x = r` in all 215 with `r = max`; argmax set equals `{N ≥ r : N ≤ x ≤ N+1}` in all (82 ties); `48/245 > 9/49 > 4/25`; `8, 9`; root `4/3`, argmax `2` | holds; `nᵢ ≤ r` needed | none |
| 3.5 no animal seen twice | 105 size vectors with two nonempty samples, `N < 400`; `(1,2)`; `(3,0)` | zero below `r`, strictly increasing, and at `N = 399` below `∏nᵢ!` by less than `r²∏nᵢ!/300`; `2/3, 1, 6/5, 4/3 → 2`; constant `6` | holds; two nonempty samples needed | none |
| 3.6 model A given sizes is model B | point masses by hand for general `N, nᵢ, pᵢ`; `p₁ = 0, n₁ = 1` | `∏pᵢ^{nᵢ}(1−pᵢ)^{N−nᵢ} / ∏C(N,nᵢ)pᵢ^{nᵢ}(1−pᵢ)^{N−nᵢ} = ∏C(N,nᵢ)⁻¹`; event null, conditional measure `0` | holds; positivity needed | none |
| Scope: Lincoln–Petersen "has no expectation" | `N = 4, n₁ = n₂ = 3` | `P(m = 0) = C(1,3)/C(4,3) = 0`; `E[n₁n₂/m] = 33/8` | false as written | R01 |
| Layer 2 and Layer 3 Examples | `N = 6, (3,3)`; `(2,2), r = 3` at `N = 3..6` | means `6`, `31/5`, `31/5`; `2/3, 2/3, 3/5, 8/15`, maximisers `3, 4` | holds | none |

Downstream use: 2.2 (from the Summary), 5 clauses: the law of `m` → Tau Ceti `hypergeometricMeasure`; Chapman's estimator → definition here; Seber's statistic → definition here; variance → Mathlib `ProbabilityTheory.variance`; `n₁, n₂ ≤ N ≤ n₁ + n₂` → hypotheses of the statement.

Downstream use: 2.3 (from the Summary), 4 clauses: likelihood in `N` → `petersenLikelihood` on Tau Ceti's law; maximiser → explicit `∀ N'` inequality; `1 ≤ m ≤ min(n₁, n₂)` → hypotheses; `⌊n₁n₂/m⌋` → natural division.

Downstream use: 3.4 (from the Summary), 5 clauses: model B → `multiSampleLaw` on Mathlib `uniformOn` and `Measure.pi`; reduction of the likelihood to `r` → 3.1; `darrochLikelihood` → definition here; the real root → existential with uniqueness on `x ≥ r`; `max nᵢ ≤ r < ∑ nᵢ` → hypotheses.

- Source locators checked against the text: 2 of 16 ([WK, eq. (22)] and the journal reference of [WK], at WK lines 11–12 and 340–341); 14 not verifiable (below).
- Library declarations checked at the pin: 32. Statements read for 6 in `TauCeti/Probability/Distributions/Hypergeometric/Basic.lean`, 1 in `Hypergeometric/Sampling.lean` and 12 in Mathlib (among them `Nat.choose_mul_succ_eq`, `Nat.factorial_mul_ascFactorial`, `variance_sub_const`, `cond_apply`, `Measure.pi_pi`): they say what the supplier contracts say. The other 13 (3 of them core `Nat` lemmas) were confirmed to exist by name.
- Cross-roadmap citations resolved: 2 (StandardDistributions 3.10 and MathematicalStatisticsFoundations, both on main).
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- Elaboration: `Suggested.lean` elaborates, 11 `sorry` warnings and nothing else. Elaborated types compared with the README statements for all 17 declarations: no binder lost, no change.
- One-tactic probe (`rfl`, `simp`, `simp` with the six definitions unfolded, `infer_instance`) on a separate copy of the file: none of the 11 theorems closes. In the same copy, `MeasurableSingletonClass (ι → Set α)` is found by instance search and `multiSampleLaw α n` is a probability measure when every `n i ≤ card α`.
- Duplication: no statement on capture–recapture, Chapman, Seber, Petersen or Darroch in pinned Mathlib or Tau Ceti, on main, or at any open roadmap head searched by object.
- Pull request text: title and description read against the head; no sentence contradicted, 11 theorems and 6 definitions as stated.

Overlap check: read RatioAndRegressionEstimators, PPSSamplingHansenHurwitzMidzuno, ClusterAndSystematicSampling, FiniteSamplingDiscrepancy, MathematicalStatisticsFoundations, GaussianLinearModels (the third list is empty); the simple-random-sampling design is owned by MathematicalStatisticsFoundations 9.5 on `Finset` and is used here only as a Mathlib expression on `Set α` (C02), the vocabulary of maximum likelihood by MathematicalStatisticsFoundations 3.6, the hypergeometric law by Tau Ceti as StandardDistributions 3.10 records; nothing else shared.

Source independence: 3 passages compared with 1 source (WK §3.2 against the attribution sentence of 2.2, the reference entry and the docstring of `seberVarianceEstimator`), none shared; largest share DAR, 9 of 16 locators; contents of DAR not compared, because its text could not be read; SEB could not be read either. The three layers (moments of the hypergeometric law, two samples, several samples) are ordered by the dependency of 2.1 and 2.2 on 1.1.

Research link: Layer 3 is the fixed-size multiple-recapture model and its likelihood equation of Darroch (1958); Layer 2 gives exact forms of the Chapman and Seber estimates that Webster and Kemp (2013) discuss as approximations. Rests on the README's references and WK §3.2; Darroch not read.

## Not verifiable

- [DAR] §2.1 (models A and B, formula (B)), equations (1), (2), (3), §3.1 and §3.1 (i), cited in 3.1–3.6: the reprint the README names is on a university repository the sources service does not classify, and the publisher's page refused the request.
- [SEB] p. 48 (cited in 2.1, 2.2, 2.3) and pp. 49–50 (cited in 3.6): the repository named in the README refused the request.
- The pages "pp. 344–346" of [DAR] and "pp. 48–50" of [SEB] as printed page numbers, for the same reason.

## Source issues

- none

## For the human reviewers

- **Not tested.** DAR carries 9 of the README's 16 source locators and could not be read; neither the wording nor the arrangement of the README was compared with it. SEB (5 locators) was not read either.
- **Licence.** The README read Darroch (1958, Biometrika) in a reprint on the University of Cape Town's repository (README line 510); the sources service has no licence class for that host.
- **Licence.** The README (line 459) says 2.1 restates, in another form, `expectation_chapman` and `chapman_unbiased_iff` of facebookresearch/atlas-lean, `Domains/Biology/Ecology/CaptureRecapture.lean`; that file was not opened in this review.
- **Scope.** Sources are a 1958 Biometrika article, a 1980 technical report and a 2013 article. By the pull request's description, 1.1, 2.2, 2.3, 2.4, 3.3, 3.4 and 3.5 carry proofs written for the README; no refereed proof of 2.2 was read.
