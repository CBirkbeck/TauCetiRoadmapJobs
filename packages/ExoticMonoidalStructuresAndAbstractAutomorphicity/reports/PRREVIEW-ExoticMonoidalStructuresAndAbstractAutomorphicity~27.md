# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review. Since `b41d2ab` this roadmap's folder is unchanged (0 lines); the supplier sections that the pull request's four changed lines cite still exist and still state what is used, and the title and description agree with this folder's change. One small correction and one format note, both about text this pull request does not touch and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: four supplier contracts in Exact supplier contracts are still written as gaps

Under Exact supplier contracts, lines 1450, 1452, 1454 and 1508 of the README each say what a supplier "must provide" (the smooth balanced tensor, smooth Tor with residual action, the firm centre enrichment, the ordinary presentable linear tensor), so a reader finds no section that states them. They were on `main` before this change. A separate pull request can state each as a new section at the end of the supplier's layer (SmoothRepresentationsOfLocalGroups, EnhancedDerivedSheaves) and cite it, or state it in this roadmap where it is special to it.

## N01 — Untouched text: many locators end in a line number no reader can use

For example "p. 17 (Dor23 line 453)" in §12.1, line 1379: the line number belongs to a private text extraction, not to the article. The theorem and page beside it suffice; the line numbers (63 of them) can go when the README is next revised.

## Previous findings

- C01 — not repaired: the four "must provide" contracts stand at lines 1450, 1452, 1454 and 1508; untouched text, written again as C01 above, not blocking.
- N01 — not repaired: "p. 17 (Dor23 line 453)" stands at line 1379; untouched text, written again as N01 above, not blocking.

The previous report had no finding (R).

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| AL.1.3.2 Tate local functional equation, cited by the changed Scope sentence | `q=3`, `s=2`, χ trivial, ψ unramified, `f=1_O` so `f̂=1_O` | `Z(f,2)=(1−3⁻²)⁻¹=9/8`; continued `Z(f̂,−1)=(1−3)⁻¹=−1/2`; `γ(2)=(1−3⁻²)/(1−3)=−4/9`; `γ·Z(f)=−1/2` | both sides `−1/2` | none |
| §12.1 local zeta comparison, whose needs line the pull request changed | `n=2`, `q=3`, `s=1`, spherical, Satake roots 1, 1 | Godement–Jacquet side `(1−3⁻¹)⁻²=9/4`; Kirillov side `Σ(n+1)3^(−n/2)·3^(−n/2)=Σ(n+1)3^(−n)=9/4` | exponents `s+1/2` and `s−1/2` agree | none |

The rows of the previous review for untouched statements stand as in the previous review, of `b41d2ab`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §12.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.2 | yes, at this head | yes | integral with `|det g|^(s+(n−1)/2)` |
| §12.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.3 | yes | yes | absolute convergence for `Re(s)>c_π` |
| §12.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.4 | yes | yes | continued integrals span the ideal of `L(s,π)` |
| §12.1 | AutomorphicLFunctionsAndLocalFactors AL.3.1–AL.3.2 (unchanged) | yes | yes | headings AL.3.1.1–AL.3.2.3 present |
| Layer 12 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2–AL.2.1.4 | yes | yes | agrees with the needs line of §12.1 |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes | curve additive analysis |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1 and AL.0.3.8 | yes | yes | local Schwartz–Bruhat space; partial transforms in positive characteristic |
| Scope and ownership | AnalyticNumberTheoryPartII §5.3g | yes | yes | local characters, self-dual measures, Fourier inversion at number-field places |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes | rank-one zeta integral and functional equation |

- Folder change since `b41d2ab`: 0 lines; AutomorphicLFunctionsAndLocalFactors and AnalyticNumberTheoryPartII are also unchanged since `b41d2ab`.
- Source locators checked against the text: 0; no sampled target lies in a changed passage.
- Supplier headings opened again at this head: 9 (eight of AutomorphicLFunctionsAndLocalFactors, one of AnalyticNumberTheoryPartII).
- Record: 13 layers at the merge base, 13 at the head; no heading or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 156 roadmaps, 815 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- `Suggested.lean` (no named declaration) elaborates with no message; the worker's automatic checks all passed at this head; `core = true` is set.
- Title and description read against this head: the description's Fourier-supplier bullet (AnalyticNumberTheoryPartII §5.3g, §AL.0.3.1 retained in positive characteristic) and its narrowing of layer citations match this folder's 4 changed lines; no section, declaration or supplier roadmap is removed here. Changes outside the folder: only the pull request's other roadmap folders and its fingerprint-change record.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups; nothing shared.

Source independence: changed passages only; 0 prose passages compared, since the folder did not change after the previous review; largest share Dor23, about 46 of 63 locators as counted earlier; no layer added, removed or reordered, so the contents were not compared.

Research link: the roadmap formalises Dor's exotic monoidal structure on smooth GL₂-modules and abstractly automorphic representations over function fields (Dor 2021, 2023), with the Jacquet–Langlands (1970) and Godement–Jacquet zeta integrals compared in Layer 12; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more; the README's sources are Jacquet–Langlands (Springer Lecture Notes in Mathematics 114, 1970) and Dor's arXiv articles (2020, 2021, 2023); venues were not re-verified for this citation-only change.

## Not verifiable

- The kinds in the pull request's fingerprint-change record: the fingerprint report could not be made for this head, so they were not checked against it.

## Source issues

- none

## For the human reviewers

- none
