# Review of CompactQuantumMetricSpaces (pull request #10461 at c7cbafc)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, the one earlier small correction (the title) is repaired, and the title and description now agree with the change at this head. There are no findings, no small corrections and no format notes. Nothing is left for a human to decide beyond final approval.

## Previous findings

The previous review had no blocking findings.

- C01 — repaired: the title now reads “fix: graph-norm completeness under norm-complete sublevels in CompactQuantumMetricSpaces 2.1”, which is the hypothesis §2.1 states.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.1 graph-norm completeness under norm-complete sublevels (the statement the title and description describe) | Graph-Cauchy `(a_n)`, `R = sup L(a_n) < ∞`; `E = ℝ²`, `L(a) = abs(a₁ − a₂)` at `(1,0)` | `a_n → a` in `{L ≤ R}`; `L(a_n − a_m) ≤ ε` gives `L(a_n − a) ≤ ε` by closedness. On `ℝ²`: sum norm `2`, max norm `1`. | Holds; complete `E` is the special case (closed subset of complete space). | None |
| Description's counterexample, and the Check of §2.1 it describes | Polynomials on `[0,1]`, `L(p) = ‖p′‖_∞`, increment `(t/2)^k` | `‖(t/2)^k‖_∞ = 1/2^k`; `‖k t^{k−1}/2^k‖_∞ = k/2^k`; sum `(k+1)/2^k`, summable. Limit `2/(2−t)`: not a polynomial. Kernel: `p′ = 0` gives constants. | Description and Check agree with each other and are correct. | None |
| Title: “under norm-complete sublevels” | `E = Lip([0,1])`, uniform norm (incomplete ambient space) | Sublevels `{Lip ≤ R}` are uniformly closed in `C([0,1])`, so complete; the graph norm is complete although `E` is not. | Title states the hypothesis of §2.1, not ambient completeness. | None |

The rows for untouched statements stand as in the previous review, of `c7cbafc`.

- Title and description against the head, sentence by sentence: 6 claims checked (the failure without ambient completeness; the counterexample and its increment value `(k + 1)/2^k`; the new hypothesis and its special case; the one-sentence route; the counterexample added as a Check; no Lean file changed), 0 contradicted. The change is 11 insertions and 2 deletions in §2.1 of the README, with no heading, layer, supplier or Lean declaration added or removed, so the text leaves no such change unstated.
- Sources: 1 locator checked, Rieffel 1999, Definition 4.5 and the paragraph after it, printed p. 11 (`rieffel99` lines 372–380): closedness is given there as completeness of the unit sublevel for the norm, and completeness of the sum norm is asserted for a closed seminorm; this supports the hypothesis as §2.1 states it.
- Dependencies: §2.1 needs only §§1.1–1.5 of this roadmap; 0 cross-roadmap citations in the changed section, so no citation table is owed. Dependency rerun: `depcheck: 165 roadmaps, 1143 edges, 0 problem(s)`. Section rerun: `sections: 0 finding(s) against 9eb0468f08b8 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head, the targeted build and the supplier-gap check included. Independent `lake env lean` elaboration of `TauCetiRoadmap/CompactQuantumMetricSpaces/Suggested.lean`: 17 `sorry` warnings, no error.
- Change record: 7 layers at the merge base, 7 at the head, no id dropped or retitled; the only file changed outside the folder is the pull request's own fingerprint record; §2.1 is recorded `strengthened`, which is right (a hypothesis changed and a counterexample is now required); `core = true` is present.
- Overlaps: three other open pull requests change this roadmap (one on §3.2, one on §0.1, one on other folders); each merges cleanly with this one and none touches §2.1.
- Filed text: none found.

Overlap check: read HeisenbergImprimitivity, HilbertModules, SpectralManifolds and VonNeumannAlgebras; nothing shared (none states graph-norm completeness of a Lip-norm's domain; CompactQuantumMetricSpaces owns it).

Source independence: changed passages only; no passage changed since the previous review, whose comparison stands (2 passages compared with 1 source, rieffel99 Definition 4.5 and the following paragraph, none shared); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the README's purpose and sources place the roadmap in Rieffel's theory of state-space metrics and quantum Gromov–Hausdorff convergence (Rieffel 1998, 1999, 2000), with quantum tori as the headline family; the corrected target is the Banach-space structure of a closed Lip-norm's domain from Rieffel 1999 §4.

Scope: mainstream mathematics — a correction within operator-algebra metric geometry, adding no target or source. Rieffel's headline sources are Documenta Mathematica 3 (1998), 4 (1999), and Memoirs AMS 168, no. 796 (2004), verified from their arXiv publication records ([1998](https://arxiv.org/abs/math/9807084), [1999](https://arxiv.org/abs/math/9906151), [2004](https://arxiv.org/abs/math/0011063)).

## Filed text

Filed text: none found.

## Not verifiable

- The description's linked external check run was not opened; its claim that the fingerprint, goals and section checks pass was compared with the checks run locally at this head, which pass.

## Source issues

- none

## For the human reviewers

- none
