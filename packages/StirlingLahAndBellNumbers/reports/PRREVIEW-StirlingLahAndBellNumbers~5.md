# Review of StirlingLahAndBellNumbers (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** Accepted: the incremental repairs introduce no blocking defect, and the three orbit-bijection signatures retain their hypotheses and conclusions. One earlier small correction remains; there are no format notes. The targeted build and dependency checks pass; the source-access limitation and earlier licence observations remain for human review.

## C01 — The local Lah and Eulerian definitions still duplicate the pinned library

The unchanged acceptance file still presents the Lah closed form as work to prove. `TauCeti/Combinatorics/Enumerative/Lah.lean`, lines 55 and 123, defines `Nat.lah` and proves exactly the closed form repeated in `TauCetiRoadmap/StirlingLahAndBellNumbers/Suggested.lean`, line 719. `TauCeti/Combinatorics/Enumerative/Eulerian.lean`, line 394, also defines the Eulerian numbers copied at line 125.

As a follow-up, use these library definitions, remove the admitted restatement of the proved closed form, and name its implementation after the full mathematical statement in README §6.1. Preserve that statement and its id. This carries forward the previous review's nonblocking correction to untouched text.

## Previous findings

The previous review had no P1 or P2 finding.

- C01 — not repaired: the local Lah definition and admitted closed form remain, as does the Eulerian definition; carried above as C01.
- C02 — repaired: README line 293 restores the old Layer 3 anchor; the description now explicitly says that Layer 3 is retitled.
- N01 — repaired: §§3.3–3.6 and References remove the five unchecked secondary locators and their hidden comments, retaining the previously verified Stanley locators.
- N02 — repaired: the Layer 3 Dependencies paragraph now writes `ExponentialFormulaAndLabelledStructures §2.1`.
- N03 — repaired as to argument inference: `variable (N X)` precedes all three orbit bijections. The earlier suggestion to split conjunctions was optional and is not carried as a defect.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §3.5 source-orbit bijection; explicit binders | `(n,m)=(3,2),(2,2),(0,0),(1,0)` | Orbit counts `4,3,1,0`; target multiset counts `4,3,1,0` | Invariant separates orbits | Explicit types only |
| §3.5 target-orbit bijection; explicit binders | Same four cases | Orbit counts `4,2,1,0`; partitions with at most `m` blocks `4,2,1,0` | Fibre partitions separate orbits | Explicit types only |
| §3.5 both-orbit bijection; explicit binders | Same four cases | Orbit counts `2,2,1,0`; integer partitions with at most `m` parts `2,2,1,0` | Fibre sizes separate orbits | Explicit types only |
| §3.3 word count, retained citation | Content `{0,0,1}`; empty content | `001,010,100`: `3=3!/2!`; empty: `1=1` | Holds | Citation removal only |
| §3.3 prescribed fibres, retained citation | `v=(2,1)`; empty source and target | `3=3!/(2!1!)`; empty: `1=1` | Holds | Citation removal only |
| §3.4 separators, retained citation | `(n,k)=(4,2),(0,1)` | `(1,3),(2,2),(3,1)` map to `{1},{2},{3}`; excluded case: `0≠1` | Positive hypotheses necessary | Citation removal only |
| §3.5 orbit-count table, retained citation | `(3,2)`; `(0,0)` | Source `4,0,2`; target `4,0,3`; both `2,0,1`; formulas agree; empty: all `1` | Holds | Citation removal only |
| §3.6 profile refinement, retained citation | `(n,m)=(4,3)`; empty | Profiles `{4},{1,3},{2,2},{1,1,2}`: maps `3,24,18,36`; partition/injection pairs `3,24,18,36`; empty `1=1` | Holds | Citation removal only |
| §6.1 closed form (C01) | `(n,k)=(0,0),(2,1),(1,3)` | `L(n+1,k+1)(k+1)! = 1,12,0`; binomial side `1,12,0` | Matches library | Untouched |
| Eulerian definition (C01) | `n=3`, descents `0,1,2` | Direct permutation counts `1,4,1`; both definitions `1,4,1` | Matches library | Untouched |

Untouched statements stand as in the previous review of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5; Layer 3 Dependencies | ExponentialFormulaAndLabelledStructures §2.1 | Yes, on main and at this head | Yes: partitions of any finite set with `k` blocks number `S(n,k)` | Same statement and hypotheses |

- Computation: all three orbit invariants checked for `0≤n≤4`, `0≤m≤3` (20 size pairs), including invariance, separation and target cardinality; further values appear above.
- Sources: no new locator; five removed secondary citations retain Stanley support checked in the preceding review. Zero source-text locators newly certified this round; retrieval limitation below. The sampled changes are in §§3.3–3.6.
- Library: opened `DomMulAct.smul_apply` (Mathlib/GroupTheory/GroupAction/DomAct/Basic.lean:182), `MulAction.prodOfSMulCommClass` (Mathlib/Algebra/Group/Action/Prod.lean:121), `Sym.card_sym_eq_multichoose` (Mathlib/Data/Sym/Card.lean:105), and the three Tau Ceti declarations cited in C01.
- Cross-roadmap checks: supplier §2.1 resolves on main and head; BellPolynomialsAndRiordanArrays §4.2 still consumes §3.6 for its profile-count evaluation. No supply direction changes.
- Elaboration: direct Lean run succeeds with 46 `sorry` warnings only; independent `#check @name` for the three affected bijections retains both `Fintype` and both `DecidableEq` assumptions, with explicit `N,X`. None closes with `rfl`, `simp` or `infer_instance`. Targeted build succeeds, with an additional module-system advisory about the existing Mathlib import.
- Automatic checks: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`; `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`; supplier-gap check passes. The two scanner exceptions below account for the standalone gate's failure.
- Record and description: no statement, layer or id removed; existing editorial classifications remain appropriate, with Layer 3 strengthened for §§3.3–3.6. `core = true` is present. The description accurately names the additions and retitling. Against the merge base, no change lies outside the declared PR folders and its fingerprint record; intervening generated progress/status changes are inherited from main.
- Filed text: none found.

Overlap check: read the scopes of FiniteOperatorCalculus, RandomMappingsAndFunctionalGraphs, FactorizationStatisticsOfRandomPolynomials, PolymerModelsAndClusterExpansion, EulerAndNorlundPolynomials, BellPolynomialsAndRiordanArrays and ExponentialFormulaAndLabelledStructures; the changed orbit bijections and fibre decomposition remain owned here, the profile-count evaluation by BellPolynomialsAndRiordanArrays §4.2, and the set-partition count by ExponentialFormulaAndLabelledStructures §2.1. No ownership changes in this increment.

Source independence: changed passages only; 0 new source-text comparisons. Five citation removals preserve the mathematical wording and Stanley locators previously checked; the three affected theorem docstrings are unchanged. StA carries all nine retained locators in §§3.3–3.6. No layer was added, removed or reordered, so arrangement was not rechecked. The earlier comparison of eight passages with Stanley stands; his text could not be retrieved this round.

Research link: the twelvefold way, the multinomial counts and the Stirling identities are stated in Stanley (2012), §§1.2 and 1.9, and are used by the Bell-polynomial and Riordan-array theory of BellPolynomialsAndRiordanArrays 4.2, 5.4, 6.4 and by the word statistics of WordAndPermutationStatistics; rests on the README's consumers and on Stanley's text.

Scope: mainstream mathematics — the added sections are stated in R. P. Stanley, Enumerative Combinatorics, vol. 1, 2nd ed., Cambridge University Press, 2012, §§1.2 and 1.9, read in the author's version of 15 July 2011 (title page read; publisher as the README gives it); no cited author or repository owner is the pull request's author.

## Not verifiable

- Stanley's author-version text at the retained locators could not be reread: the sources service refused the author's `rstan` URL during author-name classification. The [author's publication page](https://math.mit.edu/~rstan/ec/ec1/) confirms the work and publisher; the prior review supplies the locator verification, not a fresh comparison here.

Automatic checks set aside as false positives: the process-residue scan flags the deliberately restored old-heading anchor, which preserves links; the rule excluding unrelated changes flags 71 files, but these belong to the explicitly declared sibling roadmap changes and fingerprint record, each covered by its own review, so they do not exceed the permitted scope.

## Source issues

- none

## For the human reviewers

- **Not tested this round.** The retained StA passages were verified in the previous review, but source retrieval failed this round; no new source-text comparison was made.
- **Licence.** The unchanged table of §3.5 has the same four rows and three columns as Stanley's table (author's version, p. 81), with other labels and notation; its twelve values are forced by the mathematics.
- **Licence.** The prior review inspected AxiomMath/EnumerativeCombinatorics, Apache-2.0, commit `21382f1`, `Counting/TwelvefoldWay.lean`: relation-based declarations shared no names with these additions. The README's credit and the mathematical declarations remain unchanged.
