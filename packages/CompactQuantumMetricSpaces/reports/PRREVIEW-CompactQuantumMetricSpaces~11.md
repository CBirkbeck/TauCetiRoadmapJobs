# Review of CompactQuantumMetricSpaces (pull request #10445 at 16bfb46)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 6 changed lines since `3cf388c`. The corrected envelope, Lipschitz bound and piecewise uniform error in §3.2 are true, but the fingerprint record must classify the changed mathematical claim as strengthened. There is one P2 finding, no small corrections and no format notes; no additional question requires a human decision.

## R01 (P2) — The changed conclusion of §3.2 cannot carry an editorial fingerprint classification.

The record would carry completion of §3.2 forward without checking its corrected mathematical claim. In `goals/fingerprint-changes/CompactQuantumMetricSpaces-fx1.toml`, line 6 says `kind = "editorial"`, justified by “The density target is unchanged.” But the Check in `TauCetiRoadmap/CompactQuantumMetricSpaces/README.md`, lines 681–684, changes hypotheses and conclusions: at `r = 1/4`, the former formula gives error `1` and maximizer `4`, whereas the new statement gives error `3/4` and maximizer `1`; it also explicitly covers `r = 0`. This is more than rewording the same assertion, even though the density theorem stays unchanged. Set this record's kind to `strengthened` and update its note to identify the corrected Check. Keep the corrected README mathematics.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.2: infimum equals `min(rx, √x)` | `r = 0, 1/4, 2`; `x = 1/16` | Endpoint candidates `(rx, √x)` are `(0,1/4)`, `(1/64,1/4)`, `(1/8,1/4)`; infima equal `0,1/64,1/8`. | Equal; concavity on `[0,x]`, monotonicity on `[x,1]` reduce to endpoints. | None |
| §3.2: the envelope is `r`-Lipschitz | `r = 0,1/4,2`; for `r=2`, pairs `(0,1/4)`, `(1/4,1)` | Secant slopes are `0,1/4`; at `r=2`, `2` and `2/3`, both at most `2`. | General bound follows by taking infima in the triangle inequality. | None |
| §3.2: endpoint error `1−r` | `r = 0,1/4,1/2`, maximizer `x=1` | Errors `1,3/4,1/2` equal `1−r`; derivative `1−2rt ≥ 0` on `[0,1]`. | Equal, including zero slope. | None |
| §3.2: interior error `1/(4r)` | `r = 1/2,3/4,1,2` | Maximizers `1,4/9,1/4,1/16`; errors `1/2,1/3,1/4,1/8` equal `1/(4r)`. | Equal; breakpoint formulas agree. | None |
| §3.2: maximize `t−rt²`, `t=√x` | `r=2`, `t=0,1/4,1` | Quadratic values `0,1/8,−1`; actual errors `0,1/8,0`; both maxima `1/8`. | Error is the positive part; maximum is unchanged because the quadratic is zero at `t=0`. | None |
| §3.2: classical closed Lip-norm headline | Singleton; two points at distance `1`, values `(0,1)` | Singleton: `L=0`, scalar quotient `0`; two points: `L=1`, centered unit ball `{(0,t): −1≤t≤1}`. | Fits the unchanged compactness and kernel claims. | None |
| Fingerprint classification, R01 | Base and head at `r=1/4` | Base: error `1`, maximizer `4`; head: error `3/4`, maximizer `1∈[0,1]`. | Conclusion changes. | `editorial` → `strengthened` |

For the general maximum, when `r>0`, completing the square gives `t−rt² = 1/(4r)−r(t−1/(2r))²`. Its vertex belongs to `[0,1]` exactly when `r≥1/2`; otherwise the maximum is at `1`. The envelope calculation above also covers the switch between its linear and square-root branches.

- Sources: the in-scope seeded target is §3.2; opened rieffel99 §8, printed pp. 19–21, including Theorem 8.1 and Lemma 8.2; the elementary corrected Check was computed independently.
- Libraries: opened `BoundedContinuousFunction.arzela_ascoli`, `Mathlib/Topology/ContinuousMap/Bounded/ArzelaAscoli.lean:113`, with its standing compactness binder at line 31, and `TauCeti.infConv`, `TauCeti/Analysis/Convex/InfimalConvolution.lean:59`; neither introduces a competing new target here.
- Signatures: a scratch copy with `#check @classicalLip` and `#check @exists_closedLipNorm_classicalLip` (fully qualified) elaborated; the latter retains `MetricSpace`, `CompactSpace` and `Nonempty`. No Lean declaration changed.
- Checks: the worker reports all automatic checks passing, including the targeted build and supplier-gap check; independent `lake env lean` also passed, with exactly 17 `sorry` warnings and no errors.
- Dependency output: `depcheck: 163 roadmaps, 1126 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against 3cf388c14d24 (CYCLE, UNRESOLVED and HELD block)`.
- Citations: §3.2 has zero direct cross-roadmap needs; its three local prerequisites, §§3.1, 1.4 and 2.1, and its Mathlib input resolve. Consumers §§3.3 and 5.3 still use the unchanged closed Lip-norm theorem.
- Change audit: all seven layers and all headings preserved; zero Lean changes, supplier changes or outside files beyond the declared fingerprint record; `core = true` present. The title and description accurately describe the correction.
- Filed text: none found.

Earlier findings: the supplied previous report accepted the original roadmap and left no open finding. Its R01–R03 concerned that earlier pull request's validation, supplier list and addition-versus-revision description; those passages are absent from this correction's description, whose title begins “fix: the uniform error for small slopes”. They remain closed, not repair requests for this revision. R04 remains repaired: §5.1 specifies “the full product finite domain”, and §5.2 calls a bridge “a continuous seminorm `N` on `E × F`”; neither passage changes here.

The relevant headline remains `exists_closedLipNorm_classicalLip` in `Suggested.lean`, lines 186–189. The other headlines, declarations and seeded targets are untouched and unaffected; their mathematical review is not reopened by this Check correction.

Overlap check: read HeisenbergImprimitivity, HilbertModules and SpectralManifolds on main, HilbertModules (#6810), SpectralManifolds (#6810, #10191), and VonNeumannAlgebras (#3027, #10191). CompactQuantumMetricSpaces owns the classical Lip-norm adapter; SpectralManifolds consumes its §§3.1 and 3.6. HilbertModules owns module theory; VonNeumannAlgebras owns C*-states and compact ergodic actions; HeisenbergImprimitivity §3.1 cites OperatorAlgebraDynamics for twisted group C*-algebras. No ownership changes arise here. The CompactQuantumMetricSpaces README exposed for #6810 equals main's, so it introduces no competing edit to this Check. The open-roadmap object search found no second owner of the corrected example.

Source independence: changed passages only; one four-line Check compared with one source, rieffel99 §8: no borrowed prose or reusable source material. Largest explicit source-citation share before References: rieffel00, 38 of 68 named Rieffel citations. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: the README's classical calibration feeds Rieffel's theory of state-space metrics and quantum Gromov–Hausdorff convergence of quantum tori; rieffel99 §8 and rieffel00 abstract and §1 connect these constructions. The correction preserves that programme.

Scope: mainstream mathematics — a correction within operator-algebra metric geometry, adding no target or source. Rieffel's headline sources are Documenta Mathematica 3 (1998), 4 (1999), and Memoirs AMS 168, no. 796 (2004), verified from their arXiv publication records ([1998](https://arxiv.org/abs/math/9807084), [1999](https://arxiv.org/abs/math/9906151), [2004](https://arxiv.org/abs/math/0011063)).

The scope check concerns the correction only: it adds no personal mathematical notion; its cited author is Marc A. Rieffel, not the pull-request handle journeyseeker29-dotcom. Its lowest inputs are existing continuous-function, metric and Arzelà–Ascoli APIs. No maintainers' exception is needed.

## Not verifiable

- None within the changed passages.

## Source issues

- **Misprint** in rieffel99 at Lemma 8.2, proof, printed p. 20: the source says the finite suprema converge pointwise to `f`; it should be `g`, the supremum defined in the statement; affects nothing.

## For the human reviewers

- none
