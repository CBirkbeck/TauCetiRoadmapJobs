# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #7284 at 5d4d636)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 6 changed lines since `7bd4391`. The three changed citation passages (the needs line of §12.1, the Dependencies paragraph of Layer 12, one sentence of Scope and ownership) were read against AutomorphicLFunctionsAndLocalFactors at this head, with the passages they affect. One finding: the narrowed needs line of §12.1 no longer cites the section that supplies the meromorphic continuation its statement uses, and disagrees with the layer's Dependencies paragraph. Three small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — The needs line of §12.1 cites AL.2.1.2 and AL.2.1.3 only, but the statement of §12.1 uses the meromorphic continuation of the Godement–Jacquet integral, which is AL.2.1.4

The work is scheduled from the needs lines, so §12.1 can now be started with a supplier that gives the integral only on its half-plane, while its statement is an identity of continued functions. The statement of §12.1 (line 1377) ends "initially take a common domain of absolute convergence and then the supplied meromorphic extensions", and the supplier contract (line 1462) says the Godement–Jacquet layer is consumed "for local integrals, convergence and continuation". In AutomorphicLFunctionsAndLocalFactors at this head, AL.2.1.2 defines `Z(s,β,Φ)` "in its absolute-convergence half-plane" and AL.2.1.3 proves absolute convergence for `Re(s)>c_π` with the derivatives there; neither continues `Z`. The continuation is AL.2.1.4, whose stated theorem says the integral "continues meromorphically" and whose L-factor is defined from "all continued `Z`". The old citation of the whole of AL.2 covered it; the new one does not.

The layer's own Dependencies paragraph (line 1414) lists "AL.2.1.2, AL.2.1.3, AL.2.1.4 and AL.2.1.5" and then says the dependencies are the needs lines above, which cite only the first two: the two statements of what Layer 12 takes from AL.2.1 disagree. Smallest change: write `AutomorphicLFunctionsAndLocalFactors AL.2.1.2–AL.2.1.4` on the needs line of §12.1. No statement, route or Check of Layer 12 uses the functional equation AL.2.1.5 (the comparison is an equality of two integrals at the same `s`); either drop it from the Dependencies paragraph or, if a use is intended, name it on the needs line of the section that uses it.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §12.1 | AutomorphicLFunctionsAndLocalFactors AL.2.1.2 | yes, at this head | yes | the integral with exponent `s+(n−1)/2`; `n=2` gives `s+1/2`, as §12.1 writes |
| §12.1 | AutomorphicLFunctionsAndLocalFactors AL.2.1.3 | yes | yes | absolute convergence on `Re(s)>c_π` |
| §12.1 | AutomorphicLFunctionsAndLocalFactors AL.2.1.4 (not cited on the needs line) | yes | yes | meromorphic continuation; R01 |
| §12.1 | AutomorphicLFunctionsAndLocalFactors AL.3.1–AL.3.2 (unchanged) | yes | yes | AL.3.2.1 Check `n=2, m=1`: exponent `s−1/2`, as §12.1 writes |
| Layer 12 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.2.1.4 | yes | yes | used by §12.1; R01 |
| Layer 12 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.2.1.5 | yes | no use found in Layer 12 | R01 |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors AL.0.6.1 | yes | curve adeles, residue characters, Poisson summation only | C01 |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors AL.1.3.2 | yes | rank-one local zeta integral and functional equation | C01 |

## C01 — The scope sentence now places Fourier analysis in AL.0.6.1, which is the curve adelic analysis only

In Scope and ownership (line 1430) the head reads "Fourier analysis and scalar zeta theory belong to AutomorphicLFunctionsAndLocalFactors §§AL.0.6.1 and AL.1.3.2", and the next sentence says again what AL.0.6.1 owns. AL.0.6.1 is "Curve additive analysis" (completion-valued adeles of a function field, residue characters, Poisson summation). The local Fourier analysis this roadmap consumes is, by its own contracts (lines 1462 and 1464) and by the needs lines of §§0.4, 1.1 and 4.2, AL.0.1, AL.0.3.1 and AL.0.3.8, with AnalyticNumberTheoryPartII §5.3g in characteristic zero. A reader looking for the owner of the local Fourier model is sent to the wrong section. A sentence that would be right: "Local Fourier analysis belongs to AutomorphicLFunctionsAndLocalFactors AL.0.1, AL.0.3.1 and AL.0.3.8 and to AnalyticNumberTheoryPartII §5.3g, and the rank-one local zeta theory to its AL.1.3.2."

## C02 — The supplier contract still cites the whole layer AL.2, which the changed needs line no longer does

In Exact supplier contracts (line 1462), "AL.2, Godement–Jacquet standard functions, for local integrals, convergence and continuation" was left as it was, so the contract and the needs line of §12.1 now name different things, and the description's "Replace whole-layer and multi-layer citations … with the specific results each roadmap uses" does not hold for this folder. With R01 repaired, the matching contract text is "AL.2.1.2–AL.2.1.4, the Godement–Jacquet zeta integral, its convergence and the standard local L-factor, for local integrals, convergence and continuation".

## C03 — Untouched text: four supplier contracts in Exact supplier contracts are still written as gaps

Lines 1450, 1452, 1454 and 1508 of the README each state what a supplier "must provide" (smooth balanced tensor, smooth Tor with residual action, firm centre enrichment, ordinary presentable linear tensor). They were on `main` before this change and the change does not touch them; a separate pull request can state each as a new section at the end of the supplier's layer (SmoothRepresentationsOfLocalGroups, EnhancedDerivedSheaves) and cite it, or state it in this roadmap where it is special to it.

## N01 — The label after the new section ids is the title of the layer

"AL.2.1.2 and AL.2.1.3, Godement–Jacquet standard functions" (lines 1389 and 1414) keeps the title of Layer AL.2 after ids of sections titled "The Godement–Jacquet zeta integral" and "Convergence of the matrix zeta integral"; the section titles, or no label, would match.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §12.1 local zeta comparison (cited by all three changed passages) | `n=2` in AL.2.1.2; `n=2, m=1, j=0` in AL.3.2.1; uniformizer shell; `Φ=0` | GJ exponent `s+(2−1)/2 = s+1/2`; RS exponent `s−(2−1)/2 = s−1/2`; shell: `(s−1/2)+1 = s+1/2`; `Φ=0`: both sides 0 | conventions of the supplier sections agree with §12.1 | none |
| §12.1, domain of the identity | half-plane versus continued | AL.2.1.2, AL.2.1.3: `Re(s)>c_π` only (trivial rep of `GL₂`: `c_π=1/2`); continuation stated in AL.2.1.4 | needs line lacks the continuation's section | R01 |
| Scope sentence, owner of Fourier analysis | AL.0.6.1 against AL.0.1, AL.0.3.1, AL.0.3.8 | AL.0.6.1: global function-field adeles; local Schwartz–Bruhat and compact-open identities are AL.0.1 and AL.0.3.1 | pointer too narrow | C01 |

- Source locators checked against the text: 0; no sampled target lies in a changed or affected passage, and the change alters no locator.
- Supplier sections opened at this head: AL.0.6.1, AL.1.3.2, AL.2.1.2, AL.2.1.3, AL.2.1.4, AL.2.1.5, AL.3.2.1, AL.3.2.2 of AutomorphicLFunctionsAndLocalFactors (8 citations resolved, all present).
- Record: 13 layers at the merge base, 13 at the head, no heading or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 52 roadmaps, 183 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- `Suggested.lean` (unchanged, no named declaration) elaborates with no message; no one-tactic probe or signature comparison applies.
- Changes outside the folder: only the pull request's other roadmap folders.
- Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups; nothing shared (the change moves no ownership; the Godement–Jacquet, Fourier and rank-one zeta sections stay with AutomorphicLFunctionsAndLocalFactors).
- Downstream use: §12.1 local zeta comparison, 4 clauses: Godement–Jacquet integral → AL.2.1.2; its convergence → AL.2.1.3; its meromorphic extension → AL.2.1.4 (not on the needs line, R01); Jacquet–Langlands integral with convergence and continuation → AL.3.1–AL.3.2.

Source independence: changed passages only; 3 passages compared with 0 sources (the changed text is citation lists and one ownership sentence, no prose from a source), none shared; largest share Dor23, about 46 of 63 locators; no layer added, removed or reordered, so the contents were not compared.

Research link: the roadmap formalises Dor's exotic monoidal structure on smooth GL₂-modules and abstractly automorphic representations over function fields (Dor 2021, 2023), with the Jacquet–Langlands (1970) and Godement–Jacquet zeta integrals compared in Layer 12; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more; the README's sources are Jacquet–Langlands (Springer Lecture Notes in Mathematics 114, 1970) and Dor's arXiv articles (2020, 2021, 2023); venues were not re-verified for this citation-only change.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
