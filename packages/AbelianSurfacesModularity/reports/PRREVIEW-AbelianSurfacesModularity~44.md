# Review of AbelianSurfacesModularity (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** The citation repair is correct: the named supplier gives the continuation and functional equation used in §0.3, with hypotheses covering its GL₄ application. No findings or small corrections remain; one existing format note is nonblocking. Nothing additional requires a human decision, although fingerprint verification was unavailable.

## N01 — Existing source locators include extraction line numbers

In `TauCetiRoadmap/AbelianSurfacesModularity/README.md`, the References (lines 1260–1266) and some Layer 9 locators still include extraction line numbers unavailable to readers of the cited publications. Retain the theorem numbers and printed pages and omit the extraction line numbers.

## Previous findings

The previous report had no findings. Its other remarks:

- C01 — repaired: the route of §0.3, line 93, now says “AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 gives the analytic conclusion”, agreeing with its Needs line and supplier contract.
- N01 — not repaired: the References still include extraction line numbers; carried as N01 above, without blocking acceptance.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.3 analytic conclusion supplied by §AL.2.4.1 | GL₄; unitary twist; s=0,1,2 | u=s−1/2 gives −1/2,1/2,3/2; reflecting u and adding 1/2 gives 2,1,0, equal to 2−s | Correct centre 1; n=4≥2 satisfies the supplier's entire clause | Citation repaired |
| §0.3 normalization and excluded rank-one case | n=4 and n=2; n=1 trivial character | (1−4)/2=−3/2; (1−2)/2=−1/2; Γ_ℝ(s)ζ(s) has residues −1,+1 at 0,1 | Rank-one poles do not contradict the n≥2 conclusion | None |

Untouched statements stand as in the previous review, of `c72263e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | Yes, main and head | Yes: completed standard function, continuation and functional equation; entire for n≥2 | Unitary cuspidal GL₄ twist satisfies hypotheses |
| §0.3 | GSp4NonregularModularityLifting §§2.5–2.6 and 2.9 | Yes, main and head | Yes: attachment and pure general-type comparison, including de Rham places above p | Statements unchanged |
| §0.3 | EndoscopicTransferAndUnitaryTraceComparison §11.1 | Yes, main and head | Yes: general-type transfer and all-place parameter comparison | Transfer statement unchanged |
| §0.3 | NeronModelsAndSemistableAbelianVarieties §§5.0a–5.6 and 6.10 | Yes, main | Yes: local factors, conductors and strict compatibility of H¹ | Covers bad places and coefficient-prime comparisons |
| §0.3 | FaltingsFinitenessAndIsogenyTheorems R28.4 | Yes, main | Yes: semisimplicity, Tate comparison and isogeny criterion | Relevant units R28.4.5–R28.4.7 |
| §0.3 | AutomorphicFormsOnReductiveGroups §§2.3–2.7 | Yes, main | Yes: real induction, archimedean parameters and globalization | No change to this input |
| §0.3 | ModularityAndLanglandsExtensions §§3.9, 3.26 and 3.28 | Yes, main and head | Yes: classification, transfer and reducibility outside general type | k=l=2 satisfies k≥l≥2 and equal parity |
| §0.3 | ArithmeticGaloisRepresentations §5.3 | Yes, main | Yes: semisimple recognition from almost-all Frobenius polynomials | Continuous representations over characteristic-zero coefficient fields |

- Sources: BCGP25 Theorem A, p. 3, §1.8.22, p. 15, and Remark 1.8.26, p. 16, read for the affected conclusion and wording; no new source locator. All seeded targets lie outside the change.
- Library declarations opened: 0; no library name changed. `Suggested.lean` has 0 declarations, so signature and one-tactic probes are inapplicable; direct elaboration passed without output.
- Cross-roadmap citations: all 8 supplier entries above resolved; §AL.2.4.1 has the same statement at head and on main.
- Record and PR text: exactly one citation replacement since `c72263e`; no changed theorem, layer or Lean declaration. The title and description's first bullet cover it. All other changed files belong to the folders and fingerprint record designated as this PR's own. Metadata has `core = true`.
- Dependency check: `depcheck: 65 roadmaps, 261 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every supplied check passed, including the supplier-gap check; targeted build rerun passed: `Build completed successfully (18358 jobs).` No checks set aside.
- Filed text: none found.

Overlap check: read the scope of OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII; the repaired citation leaves the global standard L-function with AutomorphicLFunctionsAndLocalFactors. No new ownership overlap. The PR description orders this PR before #4629, the overlapping revision.

Source independence: changed passages only: 1 passage compared with 1 source, BCGP25; the replacement is a supplier citation, with no copied source expression. Largest share remains BCGP25, 174 of 213 source mentions as recorded at `c72263e`; arrangement not rechecked because no layer changed.

Research link: The roadmap plans the modularity theorems for abelian surfaces over ℚ of Boxer–Calegari–Gee–Pilloni (2025), building on their potential modularity paper (2021) and on the genus-2 Sato–Tate classification of Fité–Kedlaya–Rotger–Sutherland (2012); README statement of purpose and BCGP25 §1.1.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Headline sources: BCGP25 (arXiv 2502.20645v1, read; preprint) with BCGP21 (arXiv 1812.09269v3, read; cited by the README as the 2021 potential-modularity paper); venues not re-verified at publishers in this review of a change. No cited author matches the pull request's author.

## Not verifiable

- Fingerprint changes: the fingerprint report could not be made because this head conflicts with the branch it merges into; the record's change kinds were not verified.

## Source issues

- none

## For the human reviewers

- none
