# Review of SamplingAndDiscreteFourierAnalysis (pull request #9158 at afc263f)
**Verdict:** accepted

**Summary.** Possibly out of scope: the rank bounds of §2.5 cite no source and no refereed statement of them was found; a maintainer has ruled this pull request in scope. Accepted, with no finding: an incremental re-review of the 6 lines added since `095dbb5`, two sentences in the Dependencies paragraphs of Layers 1 and 2, which repair the previous review's first small correction and agree word for word in content with the *Needs:* lines of 1.3 and 2.5. The pull request's title and description were read against this head. Two small corrections remain, one on the description and one on untouched text, none blocking; no format notes. The two points for the human reviewers stand.

## C01 — The description says nothing outside the roadmap folder changes apart from the supplier additions, but the pull request also adds a fingerprint-change record

The Validation paragraph ends "apart from the supplier additions to SamplingAndDiscreteFourierAnalysis, nothing outside the folder changes". The head also adds `goals/fingerprint-changes/SamplingAndDiscreteFourierAnalysis-1e8fb5c0.toml`, which classifies as editorial the eight fingerprint transitions that the two new Dependencies sentences cause (Layers 1 and 2 and sections 1.1, 1.2, 2.1–2.4). A reader of the description would not expect that file. One added clause would do: "… and the fingerprint-change record `goals/fingerprint-changes/SamplingAndDiscreteFourierAnalysis-1e8fb5c0.toml` for the two Dependencies sentences". Everything else the description says of this folder (the two sections and their layers, two definitions with real bodies and three theorems with `sorry`, the two Dependencies sentences) agrees with the head.

## C02 — Untouched text: Scope and ownership, lines 757–758, says Parseval and the convolution theorem are absent from the pinned libraries

The sentence "Parseval's identity and the convolution theorem for `ZMod.dft` are not in the pinned libraries" is out of date: the pinned Tau Ceti has `ZMod.sum_inner_dft_dft`, `ZMod.sum_norm_sq_dft` and `ZMod.dft_addRingConvolution` in `TauCeti/Analysis/Fourier/ZMod.lean`. A separate pull request would drop the sentence and name these declarations on *In Tau Ceti:* lines under 1.1 and 1.2, keeping both items. This pull request leaves that text alone.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (R); its three small corrections are accounted for.

- C01 (previous) — repaired: Layer 1's Dependencies now ends "1.3 needs Mathlib `ZMod.dft`, `ZMod.dft_dft`, `ZMod.stdAddChar`, `Polynomial.cyclotomic`, …"; Layer 2's "2.5 needs 1.3 and Mathlib `LinearMap.pi`, `Submodule.pi`, …". No new problem introduced.
- C02 (previous) — not repaired: deferred (D01)
- C03 (previous) — not repaired: untouched text, not the pull request's; written again as C02 above, for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Layer 1 Dependencies sentence against the *Needs:* line of 1.3 | the seven names, one by one | both list `ZMod.dft`, `ZMod.dft_dft`, `ZMod.stdAddChar`, `Polynomial.cyclotomic`, `Polynomial.aeval`, `cyclotomic.dvd_X_pow_sub_one`, the product formula: 7 = 7, none extra | agrees | none |
| Layer 2 Dependencies sentence against the *Needs:* line of 2.5 | 1.3 and the seven names | both: 1.3, `LinearMap.pi`, `Submodule.pi`, rank–nullity, `Module.length`, its additivity, `card_roots'`, the Lagrange vanishing lemma: 8 = 8 | agrees | none |
| 1.3(i), which the new Layer 1 sentence's cyclotomic names serve | `N = 4`, `a = 2`: `k = 2`, `d = 2` | `Ψ = 1 + X² = Φ_4`; `∑_(z<4) ζ^(2z) = 2(1 + ζ²) = 0`; `X⁴ − 1 = (X² − 1) Ψ` | true | none |
| 2.5(ii), whose use of 1.3 the new Layer 2 sentence records | `N = 2`, `v = u = −1`, char `≠ 2`, `f = 1, 1` at delays `0, 1`, `T = 1` | `C(x) = (x, x)`, rank 1; `R(0) = 2`, `R(1) = 1 − 1 = 0`, sum of ranks 1; `dftEnd v (x, x) = (2x, 0)`, injective by 1.3(ii) | `1 ≤ 1`, true; 2.5 does need 1.3 | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `095dbb5`.

The changed passages (two Dependencies paragraphs) cite no other roadmap, so there is no table of supplier citations this round; the three comparisons of §§1.3 and 2.5 are untouched.

- Library declarations opened at the pin, 13: `Polynomial.cyclotomic`, `Polynomial.cyclotomic.dvd_X_pow_sub_one`, `Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd` (all in `Mathlib/RingTheory/Polynomial/Cyclotomic/Basic.lean`), `Polynomial.aeval`, `ZMod.dft_dft`, `ZMod.stdAddChar`, `Submodule.pi` and `LinearMap.pi` (`Mathlib/LinearAlgebra/Pi.lean`), `LinearMap.finrank_range_add_finrank_ker`, `Module.length`, `Module.length_eq_add_of_exact`, `Polynomial.card_roots'`, `Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero`: every name of the two new sentences exists.
- Source locators: the change adds none; the seeded sample falls wholly outside the changed passages.
- Fingerprint changes: 8 units, all recorded editorial; each changed only through the Dependencies paragraph of its layer gaining a sentence about the new section, with no statement, hypothesis or conclusion altered; editorial is right for all 8.
- Merge base against head: 6 layers, none removed, retitled or added; no item removed; 207 insertions, 0 deletions.
- Elaboration: `Suggested.lean` gives 20 `sorry` warnings and nothing else; the file did not change since `095dbb5`.
- Automatic checks: all passed at this head. My runs: `depcheck: 164 roadmaps, 886 edges, 0 problem(s)`; `sections: 0 finding(s) against 85cdec696334`. No supplier gap reported. No change outside the folder beyond the pull request's own new roadmap and its fingerprint-change record.
- Pull request's text: title and description read against this head; one small correction (C01). The other open pull request that touches this roadmap (#6810) merges cleanly.
- Filed text: none found.

Overlap check: read ExponentialRieszBasesAndKadec, FastAndNonequispacedFourierTransforms, FourierTransformPositivityInversionAndClassicalPairs, PowerSpectraAndWienerKhinchin (the third list is empty); nothing shared; the change adds no object.

Source independence: changed passages only; 2 passages compared (the two Dependencies sentences, lists of library names) with no source, none shared; largest share vkg2014, about half of the locators, none added; contents not compared, no layer added, removed or reordered.

Research link: Layer 3 states Tao's uncertainty principle for prime order (Tao, 2005) and Donoho–Stark (1989); Layer 6 is the Shannon sampling theory of Unser's survey (2000). The added §§1.3 and 2.5 are the classical forms of SamplingFromExpandingNets 4.19–4.20, on the way to its sampling theorem. Rests on the README's references and the consumer's README.

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for what the change adds: §2.5's rank bounds cite no source and I found no refereed statement; the consumer's analogue rests on the OpenAI collection's formal library, which carries the form for flags, not this classical one, so decision 1 does not plainly cover it. A maintainer has ruled this pull request in scope. The roadmap's headlines are refereed: Tao, Math. Res. Lett. 12 (2005); Vetterli–Kovačević–Goyal, Cambridge University Press (2014); Unser, Proc. IEEE 88 (2000), venues as the previous review verified them.

## Not verifiable

- The seeded sample's targets were not reread at their locators: no source text of this roadmap is held, and all lie in untouched text outside the 6 changed lines.
- The targeted build was not rerun by me; I elaborated the file directly, and the automatic targeted build passed at this head.
- The part of the description that describes the other roadmap of this pull request (its dependencies and merge order) was not checked here; that folder has a review of its own.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Scope: §2.5 cites no source and no refereed statement of its bounds was found; SamplingFromExpandingNets names §§1.3 and 2.5 "for comparison only" in its README, its routes being complete without them.
- The generated status file records all six layers of this roadmap as done; the addition reopens it with two targets (1.3, 2.5) and five `Suggested.lean` declarations, three with `sorry`.
