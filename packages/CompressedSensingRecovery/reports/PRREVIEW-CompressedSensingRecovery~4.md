# Review of CompressedSensingRecovery (pull request #3315 at 29f7f9a)

**Verdict:** accepted

**Summary.** Accepted: the one remark of the previous review, a format note on pull-request numbers and a merge-order reason in the README, is repaired at this head, and the 16 changed lines change no statement and introduce no false sentence. There are no findings, no small corrections and one format note (an ambiguous "2.3"), not blocking. Foucart–Rauhut still could not be read legally, so its locators and the wording against it remain for the human reviewers.

## N01 — "the form that 2.3 consumes" can be read as the other roadmap's 2.3

In the "Not owned" bullet on Stechkin's inequality (lines 822–824) the sentence names ParametricApproximationAndModelReduction 2.3 and then says 2.2 is stated in "the form that 2.3 consumes". The second 2.3 is this roadmap's own (its *Needs:* line lists 2.2), but read as the other roadmap's section it would say the owner consumes its own special case, which that section does not (it derives 2.2 from its inequality). Would "the form that 2.3 above consumes" do?

## Previous findings

- N01 — repaired: no pull-request number remains in the README or the Lean file; "Not owned" now says 2.2 is "stated here for vectors on a finite index set with a set of s largest entries, the form that 2.3 consumes" (see N01 of this report for the wording).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 `restrictedLpNorm_compl_le` (citing sentence changed) | owner's factor at p = 1, n = s; s = 2, q = 2; x = (4, 3, 2, 1) | (s+1)^(1/q−1) = 0.5774 ≤ s^(1/q−1) = 0.7071; tail √5 ≈ 2.236 ≤ 7.071 | finite p = 1 case, as the sentence says | none |
| "Not owned", Stechkin bullet (changed) | Lean signature of 2.2; *Needs:* of 2.3 | `Fintype ι`, `#S = s`, entries of S dominate those off S; 2.3 needs "1.5, 2.2" | the new reason is true of the statement | N01 (wording) |
| 6.1 `compressiveWidth` (citing sentence changed) | m = 0, ℓ¹ ball of ℝ² in ℓ² | max(‖e₀ − c‖, ‖e₀ + c‖) ≥ 1, value 1 at c = 0, the m = 0 minimal error of the identity | agrees with the cited section | none |

The rows for the untouched statements stand as in the previous review, of `ee73a23`; the diff changes no Lean file.

- Source locators checked against the text: 0 (the diff changes no locator).
- Cross-roadmap citations resolved: 2 changed sentences, both at the open heads: ParametricApproximationAndModelReduction 2.3 states Stechkin's inequality for 0 < p < q and names 2.2 here as its finite case; QuasiMonteCarloSparseGridsAndTractability 4.1 states the minimal error and names 6.1 here.
- Library declarations opened: none new.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 30 `sorry` warnings and no error; one `import Mathlib` and three `TauCeti` modules, no `set_option`; signatures unchanged, so the `#check` comparison and the one-tactic probe of the earlier reviews stand.
- Files changed outside the folder: none.
- Pull request text: the title and description agree with this head (new roadmap, the suppliers, 30 headlines with 30 `sorry`, the two roadmaps named for ownership); the change needs no new sentence.
- Overlap check: read LowRankRandomizedAndTensorApproximation, QuasiMonteCarloSparseGridsAndTractability, ParametricApproximationAndModelReduction, MathematicalStatisticsHighDimensional, RandomProjectionsAndSketching, GaussianComparisonInequalities; shared: Stechkin's inequality, owner ParametricApproximationAndModelReduction 2.3 (named, finite p = 1 case kept here); minimal error with linear information, owner QuasiMonteCarloSparseGridsAndTractability 4.1 (named); one-sided Gaussian concentration, owner LowRankRandomizedAndTensorApproximation 3.2 (consumed); the others as in the previous review.
- Source independence: changed passages only: 4 changed passages compared with the 2 roadmap sections they cite, none shared; no source passage is involved; largest share FR, all locator brackets of the layers, not readable; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: The targets are the recovery theory of Foucart–Rauhut (2013): stable recovery under the restricted isometry property as in Candès–Romberg–Tao (2006), quoted in Nesterov–Nemirovski (2013) §1.2, and the widths of the ℓ¹ ball used in information-based complexity (Novak–Woźniakowski 2008); rests on the README's references and the Nesterov–Nemirovski text read in the first review.

## Not verifiable

- Foucart–Rauhut, *A Mathematical Introduction to Compressive Sensing* (Birkhäuser 2013): the DOI resolves only to the publisher's paywalled page; this covers every Foucart–Rauhut locator of the sample (1.1, 1.2, 1.4, 2.2, 2.3, 3.2, 4.4, 5.3, 5.5, 5.6, 5.7, 6.5); none is changed by this head.
- Novak–Woźniakowski, Lemma 4.3, p. 109, and Theorem 4.4, p. 111 (6.2): the publisher's volume is not open.

Automatic checks set aside as false positives: the Lean section heading "Library declarations cited in the README" was flagged as having no declaration under it; it heads the block of `#check` pins of library declarations, which the form rules allow.

## Source issues

- none

## For the human reviewers

- Not tested: Foucart–Rauhut carries every locator bracket of the layers and could not be read; wording was not compared with it, and its arrangement only with the public chapter list (first review).
- Licence: the README names the author's own public formalisation lean-NASC (Apache-2.0, `NASC/SparseRecovery.lean` at 609a366); its declaration names, carriers (`ι → 𝕜` over `RCLike`) and statements differ from `Suggested.lean`.
