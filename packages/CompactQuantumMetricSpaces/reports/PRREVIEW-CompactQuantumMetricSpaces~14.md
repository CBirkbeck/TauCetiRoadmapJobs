# Review of CompactQuantumMetricSpaces (pull request #10445 at 593f6d2)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `16bfb46`; the one earlier finding is repaired, since the fingerprint record now classifies the corrected Check of §3.2 as strengthened. The corrected mathematics of that Check was recomputed and holds. There is one small correction (the description still calls the record editorial) and no format note; nothing is left for a human to decide.

## C01 — The description calls the fingerprint record editorial, and the record now says strengthened.

A reader of the description expects a record that carries the completion of §3.2 over unchanged, which is not what the pull request does. Its last sentence of prose reads “The patch includes the editorial fingerprint record.”, while `goals/fingerprint-changes/CompactQuantumMetricSpaces-fx1.toml`, line 6, has `kind = "strengthened"`. The text that would be right: “The patch includes the fingerprint record, which classifies the change to §3.2 as strengthened.”

## Previous findings

- R01 — repaired: the record for `CompactQuantumMetricSpaces.3.2` now has `kind = "strengthened"`, and its note names the corrected Check (“the uniform error there is 1 - r, attained at 1, not 1/(4r)”) and that the density theorem is unchanged. The repair introduced nothing new in the folder.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.2 Check: `f_r(x) = min(rx, √x)` for `f = √` on `[0,1]` | `r = 0, 1/4, 1`; `x = 1/4` | Infimum over `y`: endpoints `y=0`, `y=x` give `(0, 1/2)`, `(1/16, 1/2)`, `(1/4, 1/2)`; infima `0, 1/16, 1/4`. | Equal: concave in `y` on `[0,x]`, increasing on `[x,1]`. | None |
| §3.2 Check: error `1 − r` for `0 ≤ r ≤ 1/2`, at `x = 1` | `r = 0, 1/4, 1/2` | `t − rt²` at `t=1`: `1, 3/4, 1/2`; derivative `1 − 2rt ≥ 0` on `[0,1]`. | Equal, zero slope included. | None |
| §3.2 Check: error `1/(4r)` for `r ≥ 1/2`, at `x = 1/(4r²)` | `r = 1/2, 1, 2` | Vertex `t = 1/(2r) = 1, 1/2, 1/4 ∈ [0,1]`; values `1/2, 1/4, 1/8`; at `r=1/2` both formulas give `1/2`. | Equal; the two ranges agree at the breakpoint. | None |
| Fingerprint record of §3.2 (previous R01) | Base and head at `r = 1/4` | Base text: error `1` at `x = 4 ∉ [0,1]`; head: `3/4` at `x = 1`. Record: `strengthened`. | The conclusion of the Check changed; the kind matches. | None |

The rows for the untouched statements stand as in the previous review, of `16bfb46`.

- Change since `16bfb46`: 0 lines in the folder; only `goals/fingerprint-changes/CompactQuantumMetricSpaces-fx1.toml` changed (kind and note). No file changed outside the folder and that record.
- Fingerprint report: 1 transition, `CompactQuantumMetricSpaces.3.2`, `5025a56755ab` → `7339a3e46a68`, record strengthened, check reads strengthened, 0 problems with the record file.
- Automatic checks: all passed at this head, the targeted build, the dependency check, the section check and the supplier-gap check included.
- Dependency check, run again: `depcheck: 165 roadmaps, 1143 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against 3cf388c14d24 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CompactQuantumMetricSpaces/Suggested.lean` gives 17 `sorry` warnings and no error; no Lean declaration changed, so no `#check` comparison was repeated.
- Citations: the changed Check cites no other roadmap, so no table of supplier citations is owed; §3.2's needs (§§3.1, 1.4, 2.1 and Mathlib `BoundedContinuousFunction.arzela_ascoli`) are unchanged since the previous review.
- Overlaps: three other open pull requests change this roadmap (#6810, #10461, #10467); each merges cleanly with this one; no cited id is dropped anywhere. `core = true` is present.
- Filed text: none found.

Overlap check: read HeisenbergImprimitivity, HilbertModules and SpectralManifolds on main, and the open HilbertModules, SpectralManifolds and VonNeumannAlgebras lists as in the previous review; nothing shared changes: CompactQuantumMetricSpaces owns the classical Lip-norm of §3.2, and no other roadmap states the corrected example.

Source independence: changed passages only; no passage of the folder changed since `16bfb46`; the one four-line Check of the pull request was compared with one source, rieffel99 §8, in the previous review: none shared. Largest share rieffel00, 38 of 68 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the README's classical calibration feeds Rieffel's theory of state-space metrics and quantum Gromov–Hausdorff convergence of quantum tori; rieffel99 §8 and rieffel00 abstract and §1 connect these constructions. The correction preserves that programme.

Scope: mainstream mathematics — a correction within operator-algebra metric geometry, adding no target or source. Rieffel's headline sources are Documenta Mathematica 3 (1998), 4 (1999), and Memoirs AMS 168, no. 796 (2004), verified from their arXiv publication records ([1998](https://arxiv.org/abs/math/9807084), [1999](https://arxiv.org/abs/math/9906151), [2004](https://arxiv.org/abs/math/0011063)).

## Filed text

Filed text: none found.

## Not verifiable

- None within the changed passages.

## Source issues

- none

## For the human reviewers

- none
