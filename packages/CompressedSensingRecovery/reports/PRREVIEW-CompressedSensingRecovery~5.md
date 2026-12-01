# Review of CompressedSensingRecovery (pull request #3315 at 753e074)

**Verdict:** accepted

**Summary.** Accepted: the one remark of the previous review, a format note on an ambiguous "2.3", is repaired, and the 17 changed lines (three sentences relating Stechkin's bound of 2.2 to its owner) are true and agree with the owner's text and with the pull request's description. There are no findings, no small corrections and no format notes. Foucart–Rauhut still could not be read legally, so its locators and the wording against it remain for the human reviewers.

## Previous findings

- N01 — repaired: "Not owned" now reads "2.2 is stated here for vectors on a finite index set with a set of s largest entries, the form that 2.3 above consumes".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 `restrictedLpNorm_compl_le` (README sentence and docstring changed: "for q > 1 it follows from the finite case p = 1") | owner's factor (n+1)^(1/q−1) at n = s: (s, q) = (2, 2), (1, 1.5), (1, 2); q = 1; x = (4, 3, 2, 1) | 0.5774 ≤ 0.7071; 0.7937 ≤ 1; 0.7071 ≤ 1; q = 1 is outside the owner's range p < q, bound reads 3 ≤ 10 directly; tail √5 ≈ 2.236 ≤ 7.071 | the restriction to q > 1 is right, and q = 1 is covered by "immediate" | none |
| "Not owned", Stechkin bullet (changed) | owner's sentence in ParametricApproximationAndModelReduction 2.3; *Needs:* of 2.3 here | owner: "Its finite case p = 1 implies CompressedSensingRecovery §2.2 for q > 1", with s = n ≥ 1; 2.3 here needs "1.5, 2.2" | both roadmaps say the same; "2.3 above" is this roadmap's | none |

The rows for the untouched statements stand as in the previous review, of `29f7f9a`; the diff changes one docstring and no Lean signature.

- Source locators checked against the text: 0 (the diff changes no locator; no target of the seeded sample falls in a changed passage).
- Cross-roadmap citations resolved: 1, at the open head: ParametricApproximationAndModelReduction 2.3 states Stechkin's inequality for 0 < p < q with the factor (n + 1)^(−(1/p − 1/q)) and derives 2.2 here for q > 1.
- Library declarations opened: none new.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 30 `sorry` warnings and no error; one `import Mathlib` and three `TauCeti` modules, no `set_option`; signatures unchanged, so the `#check` comparison and the one-tactic probe of the earlier reviews stand.
- Automatic checks: all pass except the one set aside below. Files changed outside the folder: none.
- Pull request text: the title and description agree with this head; the description already says "for q > 1, §2.2 here follows from its finite case p = 1".
- Overlap check: read LowRankRandomizedAndTensorApproximation, QuasiMonteCarloSparseGridsAndTractability, ParametricApproximationAndModelReduction, MathematicalStatisticsHighDimensional, RandomProjectionsAndSketching, GaussianComparisonInequalities; shared: Stechkin's inequality, owner ParametricApproximationAndModelReduction 2.3 (named; the finite form on a set of s largest entries kept here as its consequence for q > 1); minimal error with linear information, owner QuasiMonteCarloSparseGridsAndTractability 4.1 (named); one-sided Gaussian concentration, owner LowRankRandomizedAndTensorApproximation 3.2 (consumed); the others as in the previous review.
- Source independence: changed passages only: 3 changed passages compared with the 1 roadmap section they cite, none shared; no source passage is involved; largest share FR, all locator brackets of the layers, not readable; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: The targets are the recovery theory of Foucart–Rauhut (2013): stable recovery under the restricted isometry property as in Candès–Romberg–Tao (2006), quoted in Nesterov–Nemirovski (2013) §1.2, and the widths of the ℓ¹ ball used in information-based complexity (Novak–Woźniakowski 2008); rests on the README's references and the Nesterov–Nemirovski text read in the first review.

## Not verifiable

- Foucart–Rauhut, *A Mathematical Introduction to Compressive Sensing* (Birkhäuser 2013): the DOI resolves only to the publisher's paywalled page; this covers every Foucart–Rauhut locator of the sample (1.1, 1.4, 1.6, 2.4, 3.2, 3.4, 4.3, 5.1, 5.5, 6.5 among them); none is changed by this head.
- Novak–Woźniakowski, Lemma 4.3, p. 109, and Theorem 4.4, p. 111 (6.2): the publisher's volume is not open.

Automatic checks set aside as false positives: the Lean section heading "Library declarations cited in the README" was flagged as having no declaration under it; it heads the block of `#check` pins of library declarations, which the form rules allow.

## Source issues

- none

## For the human reviewers

- Not tested: Foucart–Rauhut carries every locator bracket of the layers and could not be read; wording was not compared with it, and its arrangement only with the public chapter list (first review).
- Licence: the README names the author's own public formalisation lean-NASC (Apache-2.0, `NASC/SparseRecovery.lean` at 609a366); its declaration names, carriers (`ι → 𝕜` over `RCLike`) and statements differ from `Suggested.lean`.
