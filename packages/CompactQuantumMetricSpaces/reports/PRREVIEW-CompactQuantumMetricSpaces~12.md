# Review of CompactQuantumMetricSpaces (pull request #10461 at e896b93)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `9eb0468`. The corrected target of §2.1 (the finite domain of a closed Lip-norm is graph-norm complete when `E` is complete), its one-sentence route and the new polynomial counterexample were recomputed and are true, and the fingerprint record rightly classifies the change as strengthened. Accepted with no finding; two small corrections and no format note, none blocking, and nothing is left for a human to decide.

## C01 — The source's hypothesis is completeness of the unit sublevel set, which also covers incomplete `E`, and the target can carry its locator.

The new sentence of §2.1 (lines 499–500) proves completeness of the graph norm "when the ambient order-unit space `E` is complete". That is true, but the hypothesis that makes the argument work is narrower than completeness of `E`: it is enough that the sublevel sets of `L` are norm complete, that is, closed in the completion `Ē`. This is the hypothesis of the source: Rieffel 1999, Definition 4.5 calls `L` closed when its unit sublevel set is complete for the norm, and the paragraph after it states completeness of `‖a‖ + L(a)` for such `L` (rieffel99 lines 372–380). An instance the head's wording leaves out: `E` the Lipschitz functions on `[0, 1]` with the uniform norm and `L` the Lipschitz constant; `E` is incomplete, the `1`-Lipschitz functions are closed in `C([0, 1], ℝ)`, and the graph norm is the usual complete Lipschitz norm. It is also the reading of the Conventions sentence that a closed Lip-norm has sublevel sets "norm closed in the stated complete ambient order-unit space" (lines 120–121), whereas `IsClosedLipNorm` in §2.1 and in `Suggested.lean` asks only for closedness in `E`.

Nothing stated becomes false, and the missing case follows from the target as written applied to the closure on `Ē` (there `dom L̄ = dom L`), so this does not block. The smallest change would be "Prove that it is complete when the sublevel sets of `L` are norm complete, in particular when `E` is complete (Rieffel 1999, the paragraph after Definition 4.5)"; the route sentence then reads with "converges in the sublevel set" in place of "converges in `E`".

## C02 — The description's "This is false when the ambient order-unit space is not complete" says more than the counterexample shows.

The sentence reads as a statement about every incomplete `E`. The former target fails for some incomplete `E` (the polynomials, as the description shows) and holds for others: on the Lipschitz functions of `[0, 1]` with the uniform norm and the Lipschitz constant the graph norm is complete, and so is the `C¹` norm on `C¹([0, 1], ℝ)` with `‖f′‖_∞`, whose sublevel sets are relatively closed (§1.6, last Check). "This can fail when the ambient order-unit space is not complete" would be right. The README's own wording ("Ambient completeness is needed", with one instance) is not affected.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.1 target: `E` complete, sublevels of `L` closed ⟹ `dom L` complete for `‖a‖ + L(a)` | `E = ℝe`; `E = ℝ²`, `L = |a₁ − a₂|`; `C([0,1])` with Lipschitz constant | `ℝe`: `L = 0`, graph norm = norm. `ℝ²`: finite-dimensional. `C([0,1])`: graph norm = Lipschitz norm, complete. | True; general proof below. | None |
| §2.1 route sentence | Cauchy `(a_n)`, `L(a_n − a_m) ≤ ε` for `n, m ≥ N` | `a_n − a_m → a_n − a` in norm as `m → ∞`; `{L ≤ ε}` closed gives `L(a_n − a) ≤ ε`, so `L(a) ≤ L(a_N) + ε < ∞`. | Route is a proof; uses only closed sublevels, not total boundedness. | None |
| New Check: polynomials on `[0,1]` are an order-unit space, `L(p) = ‖p′‖_∞` | `p = 1`, `p = t`, `p = t²` | `L = 0, 1, 2`; kernel = constants `ℝ·1`; `dom L = E` dense; order-unit norm = uniform norm. | Extended Lipschitz seminorm. | None |
| New Check: sublevels closed in `E`, centered ball totally bounded | `{L ≤ r}` = `r`-Lipschitz polynomials; centered at a state `φ` | Uniform limits in `E` of `r`-Lipschitz are `r`-Lipschitz; `φ(p) = 0`, oscillation ≤ 1 gives `‖p‖ ≤ 1`; equicontinuous, bounded. | Closed in `E`; totally bounded (Arzelà–Ascoli in `C([0,1])`, intrinsic to the subset). | None |
| New Check: increments `(t/2)^k` have graph norm `(k+1)/2^k` | `k = 0, 1, 2, 3` | `‖·‖_∞ = 1, 1/2, 1/4, 1/8`; `‖derivative‖_∞ = k/2^k = 0, 1/2, 1/2, 3/8`; sums `1, 1, 3/4, 1/2 = (k+1)/2^k`. | Equal; `∑ (k+1)/2^k = 4 < ∞`, so Cauchy. | None |
| New Check: uniform limit `2/(2 − t)` is outside `E` | `t = 0, 1` | Geometric series `1/(1 − t/2)`: values `1, 2`; has a pole at `t = 2`, not a polynomial. | A graph-norm limit would be a uniform limit in `E`: none exists. | None |
| Former target (base): completeness with no hypothesis on `E` | The polynomial instance above | Closed Lip-norm in the sense of `IsClosedLipNorm`; graph norm incomplete. | False as written at the base; the correction is needed. | Made by the pull request |
| C01: hypothesis of the source | `E = Lip([0,1])`, uniform norm | `E` incomplete; `{L ≤ 1}` closed in `C([0,1])`; graph norm complete. | Holds outside the head's hypothesis; follows from it through `Ē`. | Offered |
| Fingerprint of §2.1 | Base and head statements | Base: no completeness hypothesis; head: `E` complete, one Check added. | Hypothesis changed: `strengthened` is the right kind. | None |
| Untouched "Graph norm" Check of §2.1 | `f_n(t) = √((t − 1/2)² + 1/n)` | `‖f_n − |t − 1/2|‖_∞ = 1/√n`; `f_n′(1/2) = 0` against limits `±1` nearby. | Consistent with the new target (relative closedness, incomplete `E`, graph norm still complete). | None |

- Sources: seeded target "2.1 Closure and complete closed presentations" opened in rieffel99 at Theorems 4.1 and 4.2, Proposition 4.4 with the polynomial example after it, and Definition 4.5 with the graph-norm paragraph (lines 310–383); the other seeded targets lie in untouched, unaffected sections.
- Libraries: `IsClosedLipNorm` in `TauCetiRoadmap/CompactQuantumMetricSpaces/Suggested.lean` (lines 112–113) carries no completeness of `E`, as §2.1 defines it; no declaration states the graph norm, so no Lean statement is affected.
- Cross-roadmap citations: §2.1 needs only 1.1–1.5 of this roadmap; no changed section cites another roadmap, so the citation table has no row. No untouched passage cites the graph-norm completeness (the phrase occurs in §2.1 alone).
- Dependency check: `depcheck: 165 roadmaps, 1143 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9eb0468f08b8 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean`, 17 `sorry` warnings, no error; the worker's automatic checks all passed, the targeted build and the supplier-gap check included.
- Change audit: 7 layers and all headings kept, 0 Lean declarations changed, no file changed outside the folder beyond the pull request's own fingerprint record; `core = true` present. Title and description agree with the head except for C02.
- Earlier findings: the previous report read another pull request of this folder (the §3.2 Check) and its one finding concerned that pull request's fingerprint record; nothing of it applies to this change.
- Filed text: none found.

Overlap check: read HeisenbergImprimitivity, HilbertModules, SpectralManifolds and VonNeumannAlgebras; nothing shared. SpectralManifolds cites §§3.1 and 3.6 and HeisenbergImprimitivity §6.0, none of them §2.1; the three other open pull requests on this folder merge cleanly with this one and change other sections.

Source independence: changed passages only; 2 passages (the target with its route, the new Check) compared with 1 source, rieffel99 Definition 4.5 and the paragraph after it: no shared wording, the counterexample is not in the source. No layer added, removed or reordered, so the arrangement was not compared.

Research link: the README's purpose and sources place the roadmap in Rieffel's theory of state-space metrics and quantum Gromov–Hausdorff convergence (Rieffel 1998, 1999, 2000), with quantum tori as the headline family; the corrected target is the Banach-space structure of a closed Lip-norm's domain from Rieffel 1999 §4.

Scope: mainstream mathematics — a correction within operator-algebra metric geometry, adding no target or source. Rieffel's headline sources are Documenta Mathematica 3 (1998), 4 (1999), and Memoirs AMS 168, no. 796 (2004), verified from their arXiv publication records ([1998](https://arxiv.org/abs/math/9807084), [1999](https://arxiv.org/abs/math/9906151), [2004](https://arxiv.org/abs/math/0011063)).

## Filed text

Filed text: none found.

## Not verifiable

- The description's link to a run of the fingerprint, goals and section checks on the author's fork was not opened; the same checks were run here on this head instead.

## Source issues

- none

## For the human reviewers

- none
