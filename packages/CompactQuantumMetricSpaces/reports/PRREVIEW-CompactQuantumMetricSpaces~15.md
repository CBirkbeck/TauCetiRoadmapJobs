# Review of CompactQuantumMetricSpaces (pull request #10461 at c7cbafc)
**Verdict:** accepted

**Summary.** Accepted: the revised graph-norm completeness hypothesis and its proof route are correct, and both previous small corrections are repaired. There are no findings, one small correction to the pull request title, and no format notes. Nothing further is left for a human to decide beyond final approval.

## C01 — The title still presents ambient completeness as necessary.

The title, “completeness of the graph norm needs a complete ambient space”, describes the earlier hypothesis rather than the result now stated in §2.1, lines 499–503 of `TauCetiRoadmap/CompactQuantumMetricSpaces/README.md`. On the Lipschitz functions of `[0,1]` with the uniform norm, the ambient space is incomplete but every finite Lipschitz sublevel is norm complete, and the graph norm is complete (Rieffel 1999, Definition 4.5 and the following paragraph). The description now states this distinction correctly. A matching title would be “fix: graph-norm completeness under norm-complete sublevels in CompactQuantumMetricSpaces 2.1”.

## Previous findings

The previous review had no blocking findings.

- C01 — repaired: §2.1, lines 500–503, assumes norm-complete sublevel sets, cites the paragraph after Definition 4.5, and takes the norm limit inside one complete sublevel.
- C02 — repaired: the description now says “This can fail when the ambient order-unit space is not complete.”

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.1 graph-norm completeness | `E = ℝ`, `L = 0`; `E = ℝ²`, `L(a) = abs(a₁ − a₂)` | On `ℝ`, graph norm = `abs(a)`. At `(1,0)`, sum norm = `2`, maximum norm = `1`; both spaces complete. | Degenerate and finite-dimensional cases agree. | None |
| §2.1 route: one complete sublevel supplies the limit | Graph-Cauchy `(a_n)`; choose finite `R ≥ sup_n L(a_n)` | `a_n ∈ {L ≤ R}`, `a_n → a` there; `L(a_n−a_m) ≤ ε` yields `L(a_n−a) ≤ ε`. | Norm and seminorm differences both tend to zero; `L(a) ≤ R`. | None |
| Broader hypothesis and C01 | `E = Lip([0,1])` with uniform norm; `f_n(t) = √(t+1/n)` | `‖f_n−√t‖∞ = 1/√n`; `Lip(f_n) = √n/2`; `Lip(√t) = ∞`. Finite sublevels are complete; graph norm is complete. | Ambient incompleteness does not obstruct the revised target. | Retitle PR |
| Revised Check: relative closedness is insufficient | Polynomial `p_n(t) = Σ_{k=0}^n (t/2)^k` | Graph-tail bound `(n+3)/2^n → 0`; uniform limit `2/(2−t)` has endpoint values `1,2` and is not polynomial. | Closed sublevels in `E` do not guarantee graph completeness. | None |

The rows for untouched statements stand as in the previous review of `e896b93`.

- Sources: 1 locator checked, Rieffel 1999, Definition 4.5 and its following graph-norm paragraph, printed p. 11; the remaining seeded targets are unchanged and do not depend on the revised graph-norm hypothesis.
- Libraries: 2 declarations opened: `LinearPMap.IsClosed`, `Mathlib/Topology/Algebra/Module/LinearPMap.lean:59`; `TauCeti.ExtendedLipschitzSeminorm.isClosedLipNorm_iff`, `TauCeti/Analysis/QuantumMetric/ClosedLipNorm.lean:40`. Neither asserts graph-norm completeness.
- Dependencies: §2.1 cites only its own §§1.1–1.5; 0 cross-roadmap citations in the changed section. The uses of §2.1 retain their closure and recovery inputs; the revised completeness theorem preserves its former complete-ambient case.
- Checks: all automatic checks passed at this head, including the targeted build and supplier-gap check. Dependency rerun: `depcheck: 165 roadmaps, 1143 edges, 0 problem(s)`. Section rerun: `sections: 0 finding(s) against 9eb0468f08b8 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: independent `lake env lean` elaboration passed with 17 `sorry` warnings and no errors; 0 Lean declarations changed, and no signature states the graph-norm target.
- Change record: all 7 layers and their ids retained; no outside change except the PR's own fingerprint record; §2.1 is correctly classified `strengthened` (changed hypothesis and required counterexample); `core = true` remains present.
- Filed text: none found.

Overlap check: read the scopes of HeisenbergImprimitivity, HilbertModules, SpectralManifolds and VonNeumannAlgebras on main; none owns the revised Lip-norm graph-completeness target. CompactQuantumMetricSpaces retains that target; the ownership search found it only in this roadmap's versions. No layer, supplier, or Lean declaration changes in this re-review.

Source independence: changed passages only; 2 passages (the revised target and route, the revised counterexample introduction) compared with 1 source, rieffel99 Definition 4.5 and its following paragraph: no copied expression; rieffel99 supplies the one locator added by the diff. No layer was added, removed or reordered; the arrangement comparison stands as in the previous review.

Research link: the README's purpose and sources place the roadmap in Rieffel's theory of state-space metrics and quantum Gromov–Hausdorff convergence (Rieffel 1998, 1999, 2000), with quantum tori as the headline family; the corrected target is the Banach-space structure of a closed Lip-norm's domain from Rieffel 1999 §4.

Scope: mainstream mathematics — a correction within operator-algebra metric geometry, adding no target or source. Rieffel's headline sources are Documenta Mathematica 3 (1998), 4 (1999), and Memoirs AMS 168, no. 796 (2004), verified from their arXiv publication records ([1998](https://arxiv.org/abs/math/9807084), [1999](https://arxiv.org/abs/math/9906151), [2004](https://arxiv.org/abs/math/0011063)).

## Filed text

Filed text: none found.

## Not verifiable

- The description's linked external CI run was not opened; the supplied checks at this head and independent local checks were used instead.

## Source issues

- none

## For the human reviewers

- none
