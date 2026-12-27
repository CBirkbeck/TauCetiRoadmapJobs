# Review of MetaplecticAutomorphicForms (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: the roadmap folder is unchanged since the previous review, and the pull request's title and description, read against the folder's change from the merge base, state nothing that this head contradicts and leave out no change a reader must know of. No findings, no small corrections and no format notes. Nothing is left for a human to decide beyond final approval.

## Previous findings

- (none) — the previous report, of `7ae4c71`, has no finding, small correction or format note; the three points it records as repaired (R01, C01, N01) stand, since the folder's text is identical at this head.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 7.32 route: K-Bessel kernel from AnalyticNumberTheoryPartI §2.1a (re-pointed from Layer AL.0) | ν=1/2 and ν=−1/2, x=1 | ∫₀^∞exp(−cosh t)cosh(t/2)dt = 0.4610685 numerically; √(π/2)·e⁻¹ = 0.4610685; cosh even, so ν=−1/2 gives the same. | Supplier's kernel is the K-Bessel function used | none |
| 6.x denominators: unramified Tate computation from AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | q=5, ω trivial (t=1), s=1, test function 1_O | Σ_{n≥0}5⁻ⁿ = 1.25; L(1,1) = (1−1/5)⁻¹ = 1.25; normalized value 1. | Supplier states the factor used | none |
| Layers 0, 2–4: positive-characteristic Fourier inversion from §AL.0.3.1 | F=𝔽₅((t)), ν=0, φ=1_{tO} | First transform (1/5)·1_{t⁻¹O}; second (1/5)·vol(t⁻¹O)·1_{tO} = (1/5)(5)·1_{tO} = 1_{tO} = φ(−x). | Inversion holds with self-dual measure | none |

The rows for untouched statements stand as in the previous review, of `7ae4c71`.

Supplier citations of the sections the pull request changes, resolved again against the suppliers as they are at this head (the pull request changes AutomorphicLFunctionsAndLocalFactors too):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layers 0, 2, 3, 4, 6 | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | yes | Local Schwartz–Bruhat spaces and Fourier inversion over every local field. |
| 4.1a, Layer 4 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes | Curve additive analysis. |
| Layer 3 | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.5, AL.1.3.1, AL.1.3.4, AL.1.3.5; §AL.1.3 | yes | yes | Headings present, one each. |
| 6.x (doubling denominators), Layer 6 | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.3.1, AL.1.3.2, AL.1.4.2, AL.2.1.4, AL.2.1.5 | yes | yes | §AL.1.2.1 read: `z(s,ω;1_O)=L(s,ω)`. |
| 7.x, Layer 7 | AutomorphicLFunctionsAndLocalFactors §AL.1.4.2; AnalyticNumberTheoryPartI §§2.1a, 2.3a | yes | yes | §2.1a read: defines the K-Bessel kernel with its integral formulas. |
| Layer 8 targets | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.3, AL.1.3.4, AL.1.3.5, AL.2.2.4, AL.2.2.5, AL.3.2.3, AL.3.3.6, AL.3.3.7, AL.3.5.3, AL.3.6.1, AL.3.6.2; §AL.2.2 | yes | yes | Headings present, one each. |
| 4.5, 5.x, 6.x, Layers 4–6 | AnalyticNumberTheoryPartII §§5.3g, 5.3h | yes | yes | Units present; the section check resolves them. |

- Change since `7ae4c71`: 0 lines in the folder (the two heads give identical files); no section, target, source or Lean declaration added, removed or restated. Against the merge base the folder changes by 29 insertions and 28 deletions, all in `README.md`, all citation lines; 0 headings and 0 layers removed, retitled or added.
- Title and description against that change: the first two bullets of the description cover this folder (whole-layer citations narrowed to sections; AnalyticNumberTheoryPartII §5.3g for number-field completions with §AL.0.3.1 retained for positive characteristic); "Some supplier summaries still cite whole layers" is true here (Scope and ownership, "Layer AL.0", line 3527). AnalyticNumberTheoryPartI and PartII were suppliers at the merge base (1 and 15 citations there), so no supplier is added or dropped.
- Merge order: the description states an order for the one open pull request whose head conflicts in this folder's README (#3027). The conflict reported with #2772 lies in `TauCetiRoadmap/Polylogarithms/README.md`, which this pull request does not change; #6810 merges cleanly.
- Source locators rechecked: 0 (no locator or target changed; no seeded target lies in a changed passage). Library declarations newly opened: 0 (Lean file unchanged).
- Cross-roadmap citations resolved: 23 section ids of AutomorphicLFunctionsAndLocalFactors, 2 of AnalyticNumberTheoryPartI and 2 of AnalyticNumberTheoryPartII, at this head.
- Automatic checks: all passed, including the targeted build, the dependency check, the section check and the supplier-gap check. Independent elaboration of `TauCetiRoadmap/MetaplecticAutomorphicForms/Suggested.lean`: four `sorry` warnings only. Independent runs: `depcheck: 156 roadmaps, 899 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Changes outside the folder: none beyond the roadmap folders named as the pull request's own and its fingerprint-change record; `core = true` present in `metadata.toml`.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII and ThetaKernelsForUnitaryDualPairs; nothing shared beyond what the previous review records (Tate theory, epsilon factors and Rankin–Selberg factors stay with AutomorphicLFunctionsAndLocalFactors; no ownership changes).

Source independence: 0 passages compared with 0 sources (changed passages only: none since `7ae4c71`); largest share BFH90, 92 of 271 locators, unchanged from the previous review; arrangement not compared again because no layer is added, removed or reordered.

Research link: The roadmap builds the Weil representation, metaplectic covers and theta correspondence (Weil 1964; Howe 1989; Kudla 1996) through to the genus-two Jacobi–Eisenstein analysis of Bump–Friedberg–Hoffstein (1990), which the README's downstream consumers use for nonvanishing of quadratic twists; README overview and BFH90 §7.

Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only). Headline sources: Bump–Friedberg–Hoffstein, Invent. Math. 102 (1990), verified on the GDZ record; Gross–Zagier, Invent. Math. 84 (1986), and Howe, Trans. AMS 313 (1989), verified from their first pages.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: the fingerprint report could not be made at this head, so the kinds the pull request's record gives were not checked and none is inferred.
- Conflicts with #3027 and #2772: their heads were not available to merge here; the files in conflict are as the overlap tool lists them, not re-merged.

## Source issues

- none

## For the human reviewers

- none
