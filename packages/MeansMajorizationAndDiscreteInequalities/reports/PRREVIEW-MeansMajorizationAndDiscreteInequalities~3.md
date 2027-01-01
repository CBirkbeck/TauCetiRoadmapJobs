# Review of MeansMajorizationAndDiscreteInequalities (pull request #10861 at 290dfe9)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 8 changed lines since `ab18e07`. The corrected separable-sum theorem and its additive counterexample are sound, but the changed hypotheses must not be classified as editorial. There is one small correction in untouched text and no format note; elaboration and the automatic checks pass. The cited book's theorem text remains unverified for human review.

## R01 (P2) — The fingerprint record classifies a changed theorem as editorial

Completion of §5.1 would carry forward as though its mathematical statement were unchanged. In `goals/fingerprint-changes/w23-means-separable-schur-convex.toml`, line 6, the transition is `kind = "editorial"`, while its note acknowledges that the converse gains continuity and `n ≥ 2`. The old separable-functions bullet asserted an unrestricted equivalence; `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/README.md`, lines 736–741, now restricts that converse. For example, at `n = 1`, every separable sum is Schur-convex, including `g(t) = −t²`, which is not convex (`g(0) = 0 > −1 = (g(−1)+g(1))/2`). This corrects the proposition, rather than merely its wording. Classify this transition as `strengthened` and retain a note explaining the hypothesis correction.

## C01 — Untouched text: README §6.1, line 901, still uses an undefined affine minorant

The earlier review's C01 is not repaired: the strong-form route still says “`φ ≥ ℓ` makes the negative part `μ`-integrable”, but never defines `ℓ`. The preceding approximation uses `φ_1`, the first supporting line. In a separate pull request, introduce `ℓ` as an affine minorant, for example `φ_1`, or consistently use `φ_1` there. This passage is unchanged and unaffected by the separable-sum correction.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §5.1 direct implication; cited §4.3 | `g(t)=t²`, `x=(1/2,1/2)`, `y=(1,0)` | Totals `1=1`; largest coordinates `1/2≤1`; sums `1/2≤1` | Correct majorization direction | None |
| §5.1 continuous converse | `g(t)=t²`, endpoints `0,1`; weights `t=1/4, √2/2` | Jensen: `1/16≤1/4`; `1/2≤√2/2` | Midpoint iteration gives dyadics; continuity gives every real weight | None |
| §5.1 converse with extra coordinates | `n=3`, `g(t)=t²`, `(1,1,0)≺(0,2,0)` | Prefixes `(1,2,2)≤(2,2,2)`; sums `2≤4`; midpoint inequality `1≤2` | Identical extra coordinates cancel | None |
| §5.1 additive counterexample | Extend `g(1)=0`, `g(√2)=1` ℚ-linearly; `t=√2/2` | At `(t,1−t)≺(0,1)`: sums `0=0`; convexity would require `g(t)=1/2≤0` | Additivity preserves totals without convexity | None |
| §5.1 dimension restriction; R01 | `g(t)=−t²`; `n=0`; `n=1`, `x=y=(1)` | Empty sums `0=0`; singleton sums `−1=−1`; midpoint test `0>−1` | Old converse false; new `n≥2` excludes both dimensions | Reclassify fingerprint |
| §5.1 degenerate intervals | `I={2}`, `n=2`, `g(t)=t²`; also `I=∅` | Singleton-vector sums `8=8`; scalar convexity `4=4`; empty interval has no scalar test pairs | No nonemptiness hypothesis needed | None |
| §6.1 strong form, C01 | `φ(t)=t²`, `μ=δ₀`, `ν=(δ₋₁+δ₁)/2`, choose `ℓ=φ₁=0` | Means `0=0`; negative-part integral `0`; positive-part bound `0≤1−0` | Affine minorant gives the intended estimate | Define symbol separately |

- Source locators verified against theorem text: 0; the changed passage cites Marshall–Olkin–Arnold 3.C.1, p. 92, which remains paywalled; other seeded targets were outside the changed or affected text.
- Library declarations opened: `ConvexOn.sum_map_mulVec_le_of_mem_doublyStochastic`, `TauCeti/Analysis/Convex/DoublyStochasticMatrix.lean:108`, with its scalar, order and finite-index hypotheses; this supplies the averaging inequality used by §4.3.
- Lean: the unchanged `Suggested.lean` elaborates with exit 0 and 44 `sorry` warnings only; a separate copy with all 55 `#check @name` commands also elaborates; the relevant `Majorizes`, Karamata and `SchurConvexOn` signatures retain their hypotheses.
- Automatic checks: all passed, including the targeted build and supplier-gap check; none set aside; no changed Lean declaration requires a new one-tactic padding probe.
- Dependency check output: `depcheck: 150 roadmaps, 1054 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against ab18e07f724e (CYCLE, UNRESOLVED and HELD block)`.
- Record comparison: 6 insertions, 2 deletions; all six layers and all numbered items retained; no Lean change, added supplier, external supplier citation in §5.1, or change outside the folder apart from its own fingerprint record; `core = true` is present.
- Filed text: none found.

The previous review accepted the folder and had no outstanding blocking finding. Its recorded repairs remain: R01, §4.4 chooses a vector “with the largest total”; R02, §6.1 uses the “maximum of supporting lines”; R03, §1.2 uses `w ^ (1−t)` and `w ^ t`; R04, §6.3 consumes `InformationTheory.mul_log_le_klDiv`. None is altered by this change. Its outstanding C01 remains as the nonblocking C01 above.

For the revised converse, apply Schur-convexity to `(m,m,c,…,c)≺(a,b,c,…,c)`, where `m=(a+b)/2`, and cancel the extra summands. This gives midpoint convexity on the interval. Iteration proves the convexity inequality at dyadic weights; continuity on the interval passes to arbitrary weights, including on closed or half-open intervals. The empty interval and singleton interval cause no exception. A discontinuous additive function cannot be convex on ℝ, since a finite convex function is continuous there. No changed claim contradicts the existing Schur–Ostrowski criterion or the symmetric-convex implication used in §5.2.

The headline inventory and Lean declarations are unchanged: means and their comparisons, convexity and integral inequalities, Hardy–Littlewood–Pólya and Karamata, weak majorization and stochastic contraction, Schur–Ostrowski and Muirhead, entropy, convex order and log-sum. The revised separable-functions bullet remains a prose consequence and converse, not a newly introduced headline.

The pull-request title and description accurately identify the correction to an existing §5.1, both added hypotheses and the counterexample; no section, target, declaration or supplier is removed. The one fingerprint transition is the subject of R01.

Overlap check: read OperatorTheory/Majorization (main), StochasticOrders (main and #6810/#9330), EigenvalueAndSingularValueInequalities (main and #6682/#6810), and HardyHilbertAndCarlemanInequalities (#6810). OperatorTheory/Majorization owns sorted weak-majorization and gauge theory; MeansMajorizationAndDiscreteInequalities owns general finite-vector majorization, separable Schur-convexity and the basic convex order, which the stochastic and eigenvalue roadmaps consume; HardyHilbertAndCarlemanInequalities owns the Hardy/Hilbert/Carleman operator inequalities. The object search found no second separable-sum target. The overlapping #6810 retains the base §5.1 text and does not independently revise this target.

Source independence: changed passages only; 0 passages compared with source theorem text, because the one cited source was unavailable. Marshall–Olkin–Arnold has the largest share of changed-passage locators, 1 of 1. Its public contents were accessible, but no layer was added, removed or reordered, so the arrangement was not re-reviewed. No source wording or formalization reuse could be certified from the inaccessible theorem text.

Research link: the README connects finite-vector majorization and convex test functions to Schur–Horn and comparison of experiments. Marshall–Olkin–Arnold (2011) treats matrix inequalities and stochastic majorization, as its [publisher's contents](https://link.springer.com/book/10.1007/978-0-387-68276-1) confirm. The revision repairs that existing analysis library and adds no research target.

Scope: mainstream mathematics — correction only, with no new section, target or source. The cited majorization monograph is Marshall–Olkin–Arnold, Springer, 2011; authors, edition and publisher verified on the [publisher page](https://link.springer.com/book/10.1007/978-0-387-68276-1). Its authors are distinct from bjbraams; the correction uses existing finite-sum and convexity foundations.

## Not verifiable

- Marshall–Olkin–Arnold, 3.C.1, printed p. 92: the sources service returned `uncertified` for DOI 10.1007/978-0-387-68276-1; the publisher provides subscription access, so the locator, hypotheses and wording could not be checked against the theorem text.

## Source issues

- none

## For the human reviewers

- **Not tested.** Marshall–Olkin–Arnold is the only source cited by the changed passage. Its publication details and contents were readable; 3.C.1, p. 92, was not. The source attribution and wording comparison remain uncertified.
