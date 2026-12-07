# Review of CaptureRecaptureEstimation (pull request #4386 at b8e8668)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the false sentence that `m = 0` always has positive probability) is repaired, and so are its two small corrections and its format note; the repairs introduce no new problem. The changed sentences were recomputed and hold, and `Suggested.lean` elaborates with `sorry` as its only warning. There are no small corrections and no format notes. As before, Darroch (1958) and Seber (1980) could not be read from a legal place, so their locators stay unverified; that, the licence of two reused locations and the scope are left for the human reviewers.

## Previous findings

- R01 — repaired: "undefined at `m = 0`, which for `n₁, n₂ ≤ N` has probability `C(N − n₁, n₂)/C(N, n₂)`, positive exactly when `n₁ + n₂ ≤ N`, and then it has no expectation" (scope section, last bullet).
- C01 — repaired: "without it the event can have probability `0` while the right side is positive … the event is `{S | S₁ = univ}`, which contains no family with the prescribed size `1`" (second Check of 3.1).
- C02 — repaired: "Layer 3 samples are `Set α` … so that lemma does not apply to `multiSampleLaw` as it stands. The statement that `|S₁ ∩ S₂|` is hypergeometric … is not a target here" (scope section, second bullet).
- N01 — repaired: the module docstring of `Suggested.lean` now lists "the headlines, as in the README's Summary": 2.2 (resting on 1.1 and 2.1), 2.3 with 2.4, 3.1, 3.2, 3.4, 3.5 and 3.6.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Scope: mass of `m = 0` is `C(N − n₁, n₂)/C(N, n₂)`, positive iff `n₁ + n₂ ≤ N` | all `n₁, n₂ ≤ 6`, `max ≤ N ≤ 15`; `N = 4, (3,3)`; `N = 5, (2,2)`; `N = 4, (2,2)` | positive iff `n₁ + n₂ ≤ N` in all; `C(1,3)/C(4,3) = 0`; `3/10`; `1/6` | holds | none |
| 3.1, negative control as reworded | `N = 2`, one sample of size `1`, `u {1} = 2` | event `{S | S₁ = univ}`: nonempty, mass `0` under the uniform law on singletons; right side `2^{↓2}/C(2,1)/2! = 1/2` | holds | none |
| Scope: agreement of 3.4 with 2.3 and 3.5 with 2.4 is a comparison of likelihood formulas in `N` | all `n₁, n₂ ≤ 6`, `m ≤ min`, `N ≤ 15`, `r = n₁ + n₂ − m`; `(2,2), m = 1` at `N = 4, 5` | `petersenLikelihood = C(n₁,m)/(n₁!(n₂−m)!) · darrochLikelihood` in all; `2/3 = 2/3`, `3/5 = 3/5` (constant `1`) | holds | none |
| Scope: what the cited Tau Ceti lemma says | statement opened at the pin | `(uniformOn (s.powersetCard n : Set (Finset α))).map (fun u ↦ #(u ∩ t)) = hypergeometricMeasure #s #(s ∩ t) n`: carrier `Finset α`, as the README now says | holds | none |
| Docstring headline list against the Summary | each item of both lists | Summary: 2.2 (via 2.1, 1.1), 2.3, 2.4, 3.1, 3.2, 3.4, 3.5, 3.6; docstring: the same eight, with 1.1 and 2.1 as inputs of 2.2 | agree | none |

The rows for the untouched statements (1.1, 2.1–2.4, 3.1–3.6 and the layer examples) stand as in the previous review, of `3fe9a18`; the diff changes no Lean statement.

- Source locators checked against the text: 0 in this round; the changed passages add or change no source locator. The 14 locators into DAR and SEB remain unverified (below).
- Library declarations opened at the pin: 1, `Finset.map_card_inter_uniformOn_powersetCard` in `TauCeti/Probability/Distributions/Hypergeometric/Sampling.lean`; the file path the README now gives exists and holds the declaration.
- Cross-roadmap citations in the changed passages: 2 (StandardDistributions 3.10 and MathematicalStatisticsFoundations, both on main), unchanged by the diff.
- Dependency check: `depcheck: 48 roadmaps, 208 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- Elaboration: `Suggested.lean` elaborates, 11 `sorry` warnings and nothing else. Only the module docstring changed, so the 17 elaborated types are those compared in the previous review; no binder lost.
- Duplication: a search of the open roadmap heads and main for capture–recapture, Lincoln–Petersen, Darroch and `chapmanEstimator` finds this roadmap only.
- Pull request text: title and description read against this head; no sentence contradicted. The description's boundary sentence already says "positive probability exactly when `n₁ + n₂ ≤ N`"; no section, declaration or supplier changed since the head it describes.
- Changes outside the folder: none.

Overlap check: read RatioAndRegressionEstimators, PPSSamplingHansenHurwitzMidzuno, ClusterAndSystematicSampling, ChernoffBoundsForBoundedSums, FiniteSamplingDiscrepancy, MathematicalStatisticsFoundations, GaussianLinearModels (the third list is empty); the simple-random-sampling design is owned by MathematicalStatisticsFoundations 9.5 on `Finset` and used here only as a Mathlib expression on `Set α`, which the scope section now states; the vocabulary of maximum likelihood by MathematicalStatisticsFoundations 3.6; the hypergeometric law by Tau Ceti as StandardDistributions 3.10 records; ChernoffBoundsForBoundedSums owns tail bounds for sampling without replacement, none of them stated here; nothing else shared.

Source independence: changed passages only; 3 changed passages (the Check of 3.1, the two scope bullets, the module docstring) carry no source locator and were written in reply to the previous review, so none was compared with a source; largest share DAR, 9 of 16 locators; contents of DAR not compared, because its text could not be read; SEB could not be read either. The diff adds, removes and reorders no layer.

Research link: Layer 3 is the fixed-size multiple-recapture model and its likelihood equation of Darroch (1958); Layer 2 gives exact forms of the Chapman and Seber estimates that Webster and Kemp (2013) discuss as approximations. Rests on the README's references and WK §3.2; Darroch not read.

## Not verifiable

- [DAR] §2.1 (models A and B, formula (B)), equations (1), (2), (3), §3.1 and §3.1 (i), cited in 3.1–3.6: not read, as in the previous review (the reprint the README names is on a university repository the sources service does not classify, and the publisher's page refused the request); not attempted again in this incremental round.
- [SEB] p. 48 (cited in 2.1, 2.2, 2.3) and pp. 49–50 (cited in 3.6): not read, as in the previous review (the repository named in the README refused the request).
- The pages "pp. 344–346" of [DAR] and "pp. 48–50" of [SEB] as printed page numbers, for the same reason.

## Source issues

- none

## For the human reviewers

- **Not tested.** DAR carries 9 of the README's 16 source locators and could not be read; neither the wording nor the arrangement of the README was compared with it. SEB (5 locators) was not read either.
- **Licence.** The README's references say Darroch (1958, Biometrika) was read in a reprint on the University of Cape Town's repository; the sources service has no licence class for that host.
- **Licence.** The scope section says 2.1 restates, in another form, `expectation_chapman` and `chapman_unbiased_iff` of facebookresearch/atlas-lean, `Domains/Biology/Ecology/CaptureRecapture.lean`; that file was not opened in this review.
- **Scope.** Sources are a 1958 Biometrika article, a 1980 technical report and a 2013 article. By the pull request's description, 1.1, 2.2, 2.3, 2.4, 3.3, 3.4 and 3.5 carry proofs written for the README; no refereed proof of 2.2 was read.
