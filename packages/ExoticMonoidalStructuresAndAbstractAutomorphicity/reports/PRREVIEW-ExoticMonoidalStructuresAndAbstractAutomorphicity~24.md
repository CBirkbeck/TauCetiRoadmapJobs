# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines changed since `5d4d636`. The one earlier finding is repaired: the needs line of §12.1, the Dependencies paragraph of Layer 12 and the supplier contract now all cite AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2–AL.2.1.4, which state the Godement–Jacquet integral, its convergence and its meromorphic continuation. One small correction, carried from the earlier review and about text this change does not touch; no format note; nothing is left for a human to decide.

## C01 — Untouched text: four supplier contracts in Exact supplier contracts are still written as gaps

Under Exact supplier contracts, lines 1450, 1452, 1454 and 1508 of the README each say what a supplier "must provide" (the smooth balanced tensor, smooth Tor with residual action, the firm centre enrichment, the ordinary presentable linear tensor). They were on `main` before this change, which does not touch them. A separate pull request can state each as a new section at the end of the supplier's layer (SmoothRepresentationsOfLocalGroups, EnhancedDerivedSheaves) and cite it, or state it in this roadmap where it is special to it.

## Previous findings

- R01 — repaired: line 1389 reads "AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2–AL.2.1.4 (Godement–Jacquet local zeta integrals and continuation)"; the Dependencies paragraph (line 1414) says the same and no longer lists AL.2.1.5.
- C01 — repaired: line 1430 now names §AL.0.6.1 for curve adelic Fourier analysis, §§AL.0.3.1 and AL.0.3.8 for positive characteristic, AnalyticNumberTheoryPartII §5.3g in characteristic zero, and §AL.1.3.2 for Tate's local functional equation.
- C02 — repaired: line 1462 reads "§§AL.2.1.2–AL.2.1.4 for Godement–Jacquet local integrals, convergence and continuation".
- C03 — not repaired: the four "must provide" contracts stand at lines 1450, 1452, 1454 and 1508; written again as C01 above, not blocking.
- N01 — repaired: the layer title after the section ids is replaced by "(Godement–Jacquet local zeta integrals and continuation)".

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §12.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.2 | yes, at this head | yes | integral with exponent `s+(n−1)/2`; its Check gives `s+1/2` at `n=2` |
| §12.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.3 | yes | yes | absolute convergence on `Re(s)>c_π` |
| §12.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.4 | yes | yes | "continues meromorphically"; every `Z/L` entire |
| §12.1 | AutomorphicLFunctionsAndLocalFactors AL.3.1–AL.3.2 (unchanged) | yes | yes | Whittaker realization, local Rankin–Selberg integrals |
| Layer 12 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2–AL.2.1.4 | yes | yes | agrees with the needs line of §12.1 |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes | curve adeles, residue characters, Poisson summation |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1 and AL.0.3.8 | yes | yes | AL.0.3.1 proves lattice duality and inversion in positive characteristic; AL.0.3.8 the partial transforms there |
| Scope and ownership | AnalyticNumberTheoryPartII §5.3g | yes, on main | yes | self-dual measures and inversion at completions of number fields |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes | rank-one local zeta integral and functional equation |

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §12.1 local zeta comparison (cited by the changed needs line, Dependencies and contract) | `n=2` in AL.2.1.2; uniformizer shell; `Φ=0`; trivial representation of `GL₂` | GJ exponent `s+(2−1)/2 = s+1/2`; shell `(s−1/2)+1 = s+1/2`; `Φ=0`: both sides 0; `c_π=1/2`, so continuation needed below it | conventions agree; continuation now cited (AL.2.1.4) | none |
| Scope sentence on Fourier owners | positive characteristic versus characteristic zero; curve adeles versus local | AL.0.3.1: "In positive characteristic, which §5.3g does not cover, prove … here"; §5.3g: `F` a number field, `v` a place; AL.0.6.1: `K=𝔽_q(X)` adeles | each field class has exactly one named owner | none |

The rows of the previous review for untouched statements stand as in the previous review, of `5d4d636`.

- Source locators checked against the text: 0; no sampled target lies in a changed passage and the change alters no locator.
- Supplier sections opened: AL.0.3.1, AL.0.3.8, AL.0.6.1, AL.1.3.2, AL.2.1.2, AL.2.1.3, AL.2.1.4 of AutomorphicLFunctionsAndLocalFactors at this head, and AnalyticNumberTheoryPartII §5.3g on main (9 citations resolved, all present).
- Record: 13 layers at the merge base, 13 at the head; no heading or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 55 roadmaps, 194 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- `Suggested.lean` (unchanged, no named declaration) elaborates with no message; no one-tactic probe or signature comparison applies. The worker's automatic checks all passed.
- Fingerprints: Layer 12, 12.1 and 12.2 are recorded `editorial` and read so. Against `main`, 12.1's needs line narrows the whole layer AL.2 to §§AL.2.1.2–AL.2.1.4; statement, hypotheses and conclusion are unchanged and no route uses AL.2.1.5 or later, so `editorial` is right.
- Changes outside the folder: only the pull request's other roadmap folders and its fingerprint-change record. Title and description agree with this folder's change (whole-layer citations replaced; Fourier suppliers cited directly).
- Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups; nothing shared.

Source independence: changed passages only; 4 passages compared with 0 sources (citation lists and two ownership sentences, no prose from a source), none shared; largest share Dor23, about 46 of 63 locators; no layer added, removed or reordered, so the contents were not compared.

Research link: the roadmap formalises Dor's exotic monoidal structure on smooth GL₂-modules and abstractly automorphic representations over function fields (Dor 2021, 2023), with the Jacquet–Langlands (1970) and Godement–Jacquet zeta integrals compared in Layer 12; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more; the README's sources are Jacquet–Langlands (Springer Lecture Notes in Mathematics 114, 1970) and Dor's arXiv articles (2020, 2021, 2023); venues were not re-verified for this citation-only change.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
