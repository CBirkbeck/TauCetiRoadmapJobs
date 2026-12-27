# Review of ExtractionOfGaussianFlagsPartVI (pull request #9390 at 7a6c6d1)
**Verdict:** accepted

**Summary.** Possibly out of scope: headline 2.5(f), for every S ≥ 1 and every monotone 1-Lipschitz c, is wider than the collection's lemma and has no refereed source. Accepted: this incremental re-review finds no finding. The one finding of the previous review is repaired: the prediction identity for finitely exchangeable families is now stated in this roadmap as section 4.18, with a route and Checks that I recomputed and found correct, and every passage that cited the missing section of PolyaUrnsAndExchangeableSequences now cites 4.18. The small correction and the format note are repaired too; there are no new small corrections or format notes. The dependence on ExtractionOfGaussianFlagsPartV, which has no roadmap text, stays on the board's record as deferred and is for a person to sequence.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — repaired: "### 4.18 A prediction identity for finitely exchangeable families" states (a)–(c) with its route and needs; the Summary, the Classification of 4.12 and Scope cite 4.18; the PolyaUrnsAndExchangeableSequences contract block is gone.
- C01 — repaired: the list of downstream consumers no longer has an entry for ExtractionOfGaussianFlagsPartV; it names ExtractionOfGaussianFlags, its Parts II–IV, VerticalFluxReductionPartIII and the end goals.
- N01 — repaired: "Comparison: OAI26TSF §13.2.6 (p. 366) states additivity for disjoint and complementary blocks."

## Verified sound

Adversarial pass (the statement the diff adds and the passages it changes):

| statement | instances tried | values computed (this README / the other side) | result | change |
| --- | --- | --- | --- | --- |
| 4.18(a) integrability | exchange of coordinates i and k | X_i and X_k have one law, so ∫ abs(h(X_i)) = ∫ abs(h(X_k)) < ∞ | holds | none |
| 4.18(b) E[h(X_k) given ℐ] = η_k | three draws without replacement, n = 3, k = 1; two fair independent coins, n = 2, k = 0; n = 1, k = 0; k = n − 1 | on {X_0 = 1}: 1/2 = 1/2; on {X_0 = 0}: 1 = 1; coins on {X_0 + X_1 = 1}: 1/2 = 1/2; n = 1: h(X_0) = h(X_0); k = n − 1: ℐ = σ(X), both sides h(X_(n−1)) | holds | none |
| 4.18(b), wrong variant (mean over all n terms) | the draws, on {X_0 = 0} | whole mean 2/3 against E[X_1 given ℐ] = 1 | excluded by the first Check | none |
| 4.18(b) without exchangeability | X_0 = 1, X_1 = 0 constant, n = 2, k = 0 | ℐ trivial; E[X_0 given ℐ] = 1 against η_0 = 1/2 | negative control holds | none |
| 4.18(c) | the draws, ζ = indicator of {X_0 = 1}; B = D × Λ^(n−k); k = 0 | E[ζX_1] = 1/3, E[ζX_2] = 1/3, E[ζη_1] = (2/3)(1/2) = 1/3; B invariant since the permutations fix coordinates below k; at k = 0 the past is trivial | holds | none |
| 4.18 route | pairs (X_k, X), (X_i, X) with Λⁿ carrying the invariant sets; measurability of η_k | on rectangles A × B: P(X_k ∈ A, X ∈ B) = P(X_i ∈ A, X∘τ ∈ B) = P(X_i ∈ A, X ∈ B); preimages under an invariant measurable function are invariant | holds; hypotheses of the two cited lemmas met (finite measure, a.e. measurable Y, Y′) | none |
| 4.18 Classification (k = 0) | against `ExchangeableFamily.isRelativeCondExp_sampleMean` at the pin | pin: finite measure, exchangeable family on a finite index type, M the sample mean, conclusion: M is a relative conditional expectation of each ξ_j given σ(M); README: the same for h(X_i), i < n | agrees | none |
| 4.12 Classification | where the identity is stated | section 4.18 of this README exists and states it; "not an instance of it" still true (values in R, no measure) | resolves | none |
| comparisons of 2.5 and 2.7 (pages) | OAI26TSF §13.2.6 | boundaries shifted uniformly within half a mesh: p. 367 (OAI26TSF line 18296); additivity for disjoint blocks and cuts from complementary blocks: p. 366 (lines 18234, 18267) | both locators right | none |

The rows for the untouched statements stand as in the previous review, of `c12214a`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.18 | Exchangeability Layer 0 (prose only: where the statement belongs; no needs line cites a roadmap) | yes | not used | completed roadmap on main; its Layer 0 is "sequence laws, finite marginals, and symmetry notions"; the needs line of 4.18 names library declarations only |

- Source locators: 2 changed page locators checked against OAI26TSF (pp. 366 and 367 of §13.2.6); the start of §13.2.6 on p. 365, still given in the comparison of 3.9 and in the References, is right.
- Library declarations opened at the pins: Mathlib `MeasurableSpace.invariants` (MeasureTheory/MeasurableSpace/Invariants.lean; one map f, sets with f⁻¹(s) = s), `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq` and `MeasureTheory.condExp_condExp_of_le` (MeasureTheory/Function/ConditionalExpectation/Basic.lean; each asks σ-finiteness of the trimmed measure, as the contract says); Tau Ceti `TauCeti.Probability.ExchangeableAt` (Probability/Exchangeability/Basic.lean; no measurability in the definition, which 4.18 assumes separately), `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` (MeasureTheory/Function/ConditionalExpectation.lean), `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean` (Probability/Exchangeability/SampleMean.lean). The five contract entries describe them correctly.
- Duplication: a search of the roadmaps on main and at the open heads for the identity finds it in this README only; the pinned Tau Ceti has the case k = 0 given the sample mean, which the Classification of 4.18 cites.
- Cross-roadmap citations: the diff adds none and removes the four of PolyaUrnsAndExchangeableSequences §1.6; no mention of that roadmap remains in the README. The folder PolyaUrnsAndExchangeableSequences does not differ from main, and nothing outside this roadmap's folder is changed.
- Automatic checks: the worker's checks all passed. My runs: the dependency check printed "depcheck: 164 roadmaps, 941 edges, 0 problem(s)", with no UPWARD or CYCLE line; the section check printed "sections: 0 finding(s)", with ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV read at their open heads (4.18 has its needs line and its Dependencies entry).
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the diff changes its module docstring only (4.18 named as statable but no headline), no declaration, no `set_option`, no sorry'd data. The two elaborated types are those of the previous review.
- Pull request text: read against this head. The description states that Layer 4 also states the prediction identity, that no route uses it and that it belongs to Layer 0 of the completed Exchangeability roadmap; it names no PolyaUrnsAndExchangeableSequences dependency. Nothing in it is contradicted by the head.
- Filed text: one section compared (the identity filed with §12, board issue 42168, and the Classification of §12); departures: none. The statement (hypotheses, ℐ, the three conclusions) and the route are carried as filed, in 4.18 of this roadmap instead of as an addition to PolyaUrnsAndExchangeableSequences, as finding R01 of the previous review asked; its status "proved in §12, beside the residue-ray argument" is carried as a T1 route.
- Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIII, ExtractionOfGaussianFlagsPartIV and SamplingFromExpandingNetsPartII (open; no roadmap on main is close); the extraction theorem is stated by ExtractionOfGaussianFlags (§2.8) and proved here (5.17), each citing the other for its part; nothing else shared.

Source independence: changed passages only: 3 passages compared with 2 sources (the two comparison sentences of 2.5 and 2.7 against OAI26TSF §13.2.6, pp. 366–367, and the text of 4.18 against the Tau Ceti files it names), none shared; 4.18 cites no external source and its wording is the roadmap's own; largest share OAI26lib, 17 of 34 locators; the arrangement was not compared again, since the diff adds a section and no layer.

Research link: 5.17 is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), one input of that collection's route to finiteness of Tate–Shafarevich groups and to zeros and ranks of elliptic L-functions (README Summary; OAI26TSF §13, read); 4.13 is a Lindeberg replacement with conditional moments as in Chatterjee (2006), Theorem 1.1 (read).

Scope: POSSIBLY OUT OF SCOPE — Field: mathematics. Headlines 5.16(c) and 5.17 and the central notions are carried by github.com/openai/math at 25d68c0 (Second.lean, Main.lean, Play/, Launch/; unrefereed, read), which the maintainers' decision 1 covers. Headline 2.5(f), for every S ≥ 1 and every monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean (Notch.pay: c = chop, S = skips); neither development states it and no refereed source does. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its header, concerns replacement only. No cited author matches the pull request's author. A maintainer has ruled this pull request in scope.

## Not verifiable

- ExtractionOfGaussianFlagsPartV §§1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23 and 4.24 (52 citations): no roadmap text exists, on main, in an open pull request or as a design on the board (D01).
- The HyperfiniteLengthCategories family (43 citations) has no folder in the content repository; it was read in accepted designs on the board by the previous review and not read again, the diff touching none of these citations.

## Source issues

- none

## For the human reviewers

- Scope: headline 2.5(f) (`Suggested.lean`), for every S ≥ 1 and monotone 1-Lipschitz c, generalises the collection's Launch/Step.lean `Notch.pay` (c = chop, S = skips); no refereed source states it. Decision 1 covers the other headlines.
- Scope: the new section 4.18 (README) is written here from two Tau Ceti declarations and cites no source; it carries the identity filed with §12 and is no headline.
- Sequencing (D01, D02): six suppliers have no pull request: HyperfiniteLengthCategories and its Parts II, III, IV and VI (accepted board designs, in the merge order) and ExtractionOfGaussianFlagsPartV (filed target only, no merge-order line).
