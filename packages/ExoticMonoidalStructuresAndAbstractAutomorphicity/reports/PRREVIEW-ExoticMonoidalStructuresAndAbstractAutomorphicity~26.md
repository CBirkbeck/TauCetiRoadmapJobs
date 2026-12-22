# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review. Since `c72263e` the README and `Suggested.lean` of this roadmap are unchanged; only the generated progress and status files differ, and they are the ones on `main`. The supplier sections cited by the changed lines still exist and still state what is used, after the later edits to AutomorphicLFunctionsAndLocalFactors. One small correction and one format note, both about text this pull request does not touch and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: four supplier contracts in Exact supplier contracts are still written as gaps

Under Exact supplier contracts, lines 1450, 1452, 1454 and 1508 of the README each say what a supplier "must provide" (the smooth balanced tensor, smooth Tor with residual action, the firm centre enrichment, the ordinary presentable linear tensor), so a reader finds no section that states them. They were on `main` before this change. A separate pull request can state each as a new section at the end of the supplier's layer (SmoothRepresentationsOfLocalGroups, EnhancedDerivedSheaves) and cite it, or state it in this roadmap where it is special to it.

## N01 — Untouched text: many locators end in a line number no reader can use

For example "p. 17 (Dor23 line 453)" in §12.1: the line number belongs to a private text extraction, not to the article. The theorem and page beside it suffice; the line numbers can go when the README is next revised.

## Previous findings

- C01 — not repaired: the four "must provide" contracts stand at lines 1450, 1452, 1454 and 1508; written again as C01 above, not blocking.

The previous report had no finding (R) and no format note.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §12.1 local zeta comparison (cited by the changed needs line) | `n=2`, `q=2`, `s=2`, spherical tempered data with both Satake roots 1, `f=1_(O×)` | right side: `Z_GJ=(1−2⁻²)⁻²=16/9`, factor 1; spherical Kirillov integral: `Σ(n+1)2^(−2n)=16/9` | the two normalizations agree | none |
| AL.2.1.3 convergence, as cited by §12.1 | trivial representation of `GL₂`, `Φ=1_(M₂(O))`, `q=2` | `s=2`: `(1−2^(−2.5))⁻¹(1−2^(−1.5))⁻¹≈1.879`; pole at `s=1/2`, so `c_π=1/2` | continuation (AL.2.1.4) is needed and is cited | none |

The rows of the previous review for untouched statements stand as in the previous review, of `c72263e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §12.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.2 | yes, at this head | yes | exponent `s+(n−1)/2`, so `s+1/2` at `n=2` |
| §12.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.3 | yes | yes | absolute convergence for `Re(s)>c_π` |
| §12.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.4 | yes | yes | meromorphic continuation; `Z/L` entire |
| §12.1 | AutomorphicLFunctionsAndLocalFactors AL.3.1–AL.3.2 (unchanged) | yes | yes | headings opened; content as in the previous review |
| Layer 12 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2–AL.2.1.4 | yes | yes | agrees with the needs line of §12.1 |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes | curve adeles, residue characters, Poisson summation |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1 and AL.0.3.8 | yes | yes | duality, inversion and partial transforms in positive characteristic |
| Scope and ownership | AnalyticNumberTheoryPartII §5.3g | yes | yes | self-dual measures and inversion at completions of number fields |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes | `Z(f̂,χ⁻¹,1−s)=γ(s,χ,ψ)Z(f,χ,s)` |

- Changed files since `c72263e`: 2, both generated (progress and status), each identical to the merge base; README and `Suggested.lean` unchanged.
- Source locators checked against the text: 0; no sampled target lies in a changed passage.
- Supplier sections opened again at this head: 8 (seven of AutomorphicLFunctionsAndLocalFactors, one of AnalyticNumberTheoryPartII).
- Record: 13 layers at the merge base, 13 at the head; no heading or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 73 roadmaps, 269 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- `Suggested.lean` (no named declaration) elaborates with no message; the worker's automatic checks all passed at this head.
- Title and description agree with this folder's change; the only changes outside the folder are the pull request's other roadmap folders and its fingerprint-change record.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups; nothing shared.

Source independence: changed passages only; 0 prose passages compared, since the text changed after the previous review is generated status text from `main`; largest share Dor23, about 46 of 63 locators as counted in the previous review; no layer added, removed or reordered, so the contents were not compared.

Research link: the roadmap formalises Dor's exotic monoidal structure on smooth GL₂-modules and abstractly automorphic representations over function fields (Dor 2021, 2023), with the Jacquet–Langlands (1970) and Godement–Jacquet zeta integrals compared in Layer 12; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more; the README's sources are Jacquet–Langlands (Springer Lecture Notes in Mathematics 114, 1970) and Dor's arXiv articles (2020, 2021, 2023); venues were not re-verified for this citation-only change.

## Not verifiable

- The kinds in the pull request's fingerprint-change record: the fingerprint report could not be made for this head, so they were not checked against it.

## Source issues

- none

## For the human reviewers

- none
