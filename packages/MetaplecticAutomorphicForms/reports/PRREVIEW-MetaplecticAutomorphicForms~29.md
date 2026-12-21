# Review of MetaplecticAutomorphicForms (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** Accepted: the citation repairs supply the omitted references without changing any mathematical statement. The previous small correction and format note are repaired; no findings, small corrections or format notes remain. Nothing requires a separate human decision beyond final approval.

## Previous findings

- R01 — repaired: the earlier repair remains intact; Layers 0, 2 and 3 retain AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 for local Fourier analysis over every local field.
- C01 — repaired: Layer 3 and the supplier table now include §AL.1.2.5; Layer 4 includes §AL.0.3.1; Layer 8 includes §§AL.1.2.3, AL.1.3.4, AL.1.3.5 and AL.3.5.3 (README lines 1202, 1344, 3517, 3574).
- N01 — repaired: the Layer 3 Dependencies now say “§AL.1.3”, and Scope and ownership says “Layer AL.0” (README lines 1202, 3527).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.45: nonzero functional supplied by §AL.1.2.5 | Split real pair; η=ν=1; φ(x,y)=exp(−π(x²+y²)); a=2 | Evaluation after φ(x,y)↦φ(x/2,2y): 1; η(2)φ(0,0)=1. Zero functional evaluates to 0. | Nonzero equivariant functional | Citation restored in summary/table |
| Layer 4: local Fourier input §AL.0.3.1 | F=𝔽₃((t)); residue character; O=𝔽₃[[t]] | ν=0, O dual=O, vol(O)=1; Fourier(1_O)=1_O; second transform=1_O(−x)=1_O(x). | Positive-characteristic input retained | Citation restored |
| Layer 8: ramified inputs §§AL.1.2.3, AL.1.3.4, AL.1.3.5 | ℚ₃ quadratic unit character, ω(3)=1, ν=0, c=1, s=1/2; negative standard character | Z(ω⁻¹1_O×)=1; L=1; Gauss=(e^(−2πi/3)−e^(−4πi/3))/√3=−i; ε=3⁰(−i)=−i. | Character and measure conventions agree | Citations restored |

The rows for untouched statements stand as in the previous review, of `c72263e`.

New or corrected supplier references, resolved against the supplier on main:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 3 Dependencies; supplier table | AutomorphicLFunctionsAndLocalFactors §AL.1.2.5 | yes | yes | Lines 700–726: nonzero eigendistributions for every quasi-character; supplies 3.45's split case. |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3 | yes | yes | Singular sign repaired; local epsilon-factor section unchanged. |
| Layer 4 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | yes | Lines 278–308: Schwartz–Bruhat spaces and positive-characteristic Fourier inversion; already cited by 4.5. |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 | yes | yes | Lines 665–681: ramified Tate distributions and normalized standard vector; used by 8.87. |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 | yes | yes | Lines 819–848: normalized ramified Gauss integral and Fourier support; used by 8.87. |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.5 | yes | yes | Lines 850–860: epsilon factors with conductor and Haar conventions; used by 8.87. |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes | yes | Lines 1713–1721: global Rankin–Selberg unfolding over number fields; already cited by 8.79a. |
| Scope and ownership | AutomorphicLFunctionsAndLocalFactors Layer AL.0 | yes | yes | Layer designation repaired; no ownership or mathematical change. |

- Source locators rechecked: 0; no locator or target changed, and none of the seeded targets lies in the changed passages.
- Library declarations newly opened: 0; Lean signatures and library citations are unchanged. No new padding or binder issue is introduced.
- Cross-roadmap references: six restored section ids checked in the supplier on main, together with the two corrected section/layer designations and the consuming targets 3.45, 4.5, 8.79a and 8.87.
- Record and scope: no section, target, source or Lean declaration added or removed; no change outside the authorised folders; `core = true` present.
- Pull-request title and description still describe the citation-only revision; the stated merge order covers #3027, and the overlap report shows #2772 merges cleanly.
- All worker automatic checks passed, including the targeted build, dependency, section and supplier-gap checks. Independent elaboration of `TauCetiRoadmap/MetaplecticAutomorphicForms/Suggested.lean` passed with four `sorry` warnings only.
- Independent dependency output: `depcheck: 66 roadmaps, 245 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory and ThetaKernelsForUnitaryDualPairs; the changed references leave eigendistributions, ramified Tate factors and Rankin–Selberg unfolding with AutomorphicLFunctionsAndLocalFactors. No ownership changes; the other overlap conclusions stand as in the previous review.

Source independence: 0 passages compared with 0 sources (changed passages only: supplier ids and citation designations); largest share BFH90, 92 of 271 locators, unchanged from the previous review; arrangement not compared again because no layer is added, removed or reordered. No source prose or reused material is added.

Research link: The roadmap builds the Weil representation, metaplectic covers and theta correspondence (Weil 1964; Howe 1989; Kudla 1996) through to the genus-two Jacobi–Eisenstein analysis of Bump–Friedberg–Hoffstein (1990), which the README's downstream consumers use for nonvanishing of quadratic twists; README overview and BFH90 §7.

Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only). Headline sources: Bump–Friedberg–Hoffstein, Invent. Math. 102 (1990), verified on the GDZ record; Gross–Zagier, Invent. Math. 84 (1986), and Howe, Trans. AMS 313 (1989), verified from their first pages.

## Not verifiable

- Fingerprint changes: the report could not be made because the head conflicts with the branch it merges into; no fingerprint kinds inferred from the record.

## Source issues

- none

## For the human reviewers

- none
