# Review of MeansMajorizationAndDiscreteInequalities (pull request #10861 at 629d14b)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review, in which the folder is unchanged since `290dfe9` and the one earlier finding is repaired, since the fingerprint record now classifies the corrected §5.1 as `strengthened`. The separable-sum statement of §5.1 was recomputed and stands. There is one small correction, on untouched text of §6.1, and no format note; neither blocks. For a human: the Marshall–Olkin–Arnold locator of the changed passage could not be read against the book.

## C01 — Untouched text: README §6.1, line 901, uses an affine minorant `ℓ` that is never introduced

In the strong-form step of the proof route, “`φ ≥ ℓ` makes the negative part `μ`-integrable” uses a symbol the section does not define; the preceding step works with `φ_1`, the first supporting line, which is the evident candidate. A reader has to guess that `ℓ` is an affine function below `φ`. This pull request neither changes nor affects the passage, so it is for a separate pull request: introduce `ℓ` as an affine minorant of `φ` (for example `φ_1`), or write `φ_1` throughout. Another open pull request of the same author, “Means 6.1: define the affine minorant in the route of the strong form”, addresses exactly this and merges cleanly with this one.

## Previous findings

- R01 — repaired: `goals/fingerprint-changes/w23-means-separable-schur-convex.toml`, line 6, now reads `kind = "strengthened"`, with the note that the converse gains “g continuous and n at least 2, without which it is false”; the check reads it as strengthened.
- C01 (small correction of the previous report) — not repaired, and not this pull request's text: written again as C01 above.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §5.1 separable sums, direct half (cites §4.3) | `g(t)=|t|`, `x=(0,0)`, `y=(1,−1)` | Totals `0=0`; largest coordinate `0≤1`; `∑g`: `0≤2` | Holds, direction `x ≺ y` as in Conventions | None |
| §5.1 converse, continuity and `n ≥ 2` | `g(t)=−|t|`, `n=2`, same pair; then `n=1` | `n=2`: `0 ≤ −2` false, so not Schur-convex; `n=1`: `x≺y` forces `x=y`, `−|x|=−|x|` | Non-convex continuous `g` is rejected at `n=2`; at `n=1` it would pass, so `n ≥ 2` is needed | None |
| §5.1 additive counterexample | ℚ-linear `g`, `g(1)=1`, `g(√2)=0` | `g(x₁)+g(x₂)=g(x₁+x₂)`, equal at `x≺y`; convex on ℝ would force `g(√2)=√2≠0` | Sentence true | None |
| Fingerprint record, §5.1 | Old text at `n=1`, `g(t)=−t²` | Old “exactly when” gives convex; `g(0)=0 > −1=(g(−1)+g(1))/2` | Statement changed, so `strengthened` is the right kind | None |
| §6.1 strong form (C01) | `φ(t)=t²`, `μ=δ₀`, `ν=(δ₋₁+δ₁)/2`, `ℓ=0` | Means `0=0`; `∫φ⁻dμ=0`; `∫φ⁺dμ=0 ≤ 1−0` | Route sound once `ℓ` is an affine minorant | Define the symbol, separately |

The rows for untouched statements stand as in the previous review, of `290dfe9`.

- The folder's diff since `290dfe9` is empty; only the pull request's own fingerprint record changed (two lines: the kind and its note). No file outside the folder is changed.
- Source locators checked against the text: 0 (see Not verifiable); the seeded sample falls outside the changed passage except §5.1, whose one locator is the unreadable one.
- Library declarations opened: `SchurConvexOn` and `Majorizes` in `TauCetiRoadmap/MeansMajorizationAndDiscreteInequalities/Suggested.lean` (`SchurConvexOn s φ` is `∀ x ∈ s, ∀ y ∈ s, Majorizes x y → φ x ≤ φ y`), agreeing with the README's definition; no Lean declaration is changed, and the separable-sum bullet is a prose target.
- Cross-roadmap citations in the changed passage: none (it cites §4.3 of this roadmap only), so no supplier-citation table is owed.
- Elaboration: `Suggested.lean` elaborates with 44 `sorry` warnings and nothing else. Automatic checks: all passed (the targeted build, the supplier-gap check included); none set aside.
- Dependency check: `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ab18e07f724e (CYCLE, UNRESOLVED and HELD block)`.
- Pull request text: the title and description describe this head (the two halves stated separately, continuity and `n ≥ 2` on the converse, the additive counterexample); no section, declaration or supplier is removed; `core = true` is present. Fingerprints: one transition, §5.1, recorded and read as `strengthened`; none editorial, none unclassified.
- Filed text: none found.

Overlap check: read OperatorTheory/Majorization (main), StochasticOrders (main and its open revisions), EigenvalueAndSingularValueInequalities (main and its open revisions); nothing shared beyond what the previous review recorded (finite-vector majorization and separable Schur-convexity are owned here and consumed there). The two other open pull requests that change this roadmap merge cleanly with this head.

Source independence: changed passages only; 0 passages compared with source text, because the one source the changed passage cites (Marshall–Olkin–Arnold, 1 of 1 locators) could not be read; no layer is added, removed or reordered, so the arrangement was not compared again.

Research link: the README connects finite-vector majorization and convex test functions to Schur–Horn and comparison of experiments. Marshall–Olkin–Arnold (2011) treats matrix inequalities and stochastic majorization, as its [publisher's contents](https://link.springer.com/book/10.1007/978-0-387-68276-1) confirm. The revision repairs that existing analysis library and adds no research target.

Scope: mainstream mathematics — correction only, with no new section, target or source. The cited majorization monograph is Marshall–Olkin–Arnold, Springer, 2011; authors, edition and publisher verified on the [publisher page](https://link.springer.com/book/10.1007/978-0-387-68276-1). Its authors are distinct from bjbraams; the correction uses existing finite-sum and convexity foundations.

## Filed text

Filed text: none found.

## Not verifiable

- Marshall–Olkin–Arnold, 3.C.1, printed p. 92: the book is behind the publisher's subscription (DOI 10.1007/978-0-387-68276-1, recorded as uncertified by the previous review); the locator and hypotheses of the direct half could not be checked against the theorem text.

## Source issues

- none

## For the human reviewers

- **Not tested.** Marshall–Olkin–Arnold is the only source cited by the changed passage. Its publication details and contents were readable; 3.C.1, p. 92, was not. The source attribution and wording comparison remain uncertified.
