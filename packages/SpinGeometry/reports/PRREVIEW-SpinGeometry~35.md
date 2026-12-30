# Review of SpinGeometry (pull request #10436 at b2c28f5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `9f7510f`. Accepted: the corrected hyperlink reaches GeneralizedCohomology §5.5, which states the interfaces the supplier entry names; no mathematical statement, supplier or Lean declaration changes. The destination, its use in G5.0/G6.0, the previous report, overlapping changes, automatic checks and Lean elaboration were checked. There are no findings, small corrections or format notes, and nothing requires a human decision beyond final approval.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Supplier link, README line 2709 | Old and new fragments against GeneralizedCohomology on main | Old fragment: 0 heading/anchor matches. New fragment: 1 heading match, §5.5 at line 3732. | Correct destination; link repaired. |
| G5.5 real Hilbert functional calculus, used by G6.0 | H = ℝ, T = 2 Id; f(t) = 1/(1+t²) | Real f(T) = (1/5)Id; complexification gives (1/5)Id; restriction to conjugation-fixed vectors gives (1/5)Id. | Scalar descent agrees; no statement changed. |
| G5.5 mixed-signature convention, compared in G5.0 | Cl(0,1), basis (1,e); L = left e, C = right e after parity | L = [[0,−1],[1,0]], C = [[0,1],[1,0]]; L² = −I, C² = I, LC+CL = 0. | Negative affiliated and positive external actions agree with the cited convention. |
| G5.5 negative-Clifford index calibration, used by G6.0 | n = 0; one even or odd real kernel line | Degree p−q = 0; even-minus-odd dimensions: 1−0 = +1, 0−1 = −1 in KO⁰ = ℤ. | Supplier and signed-point convention agree. |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, line 2709 | GeneralizedCohomology G5.5 | `TauCetiRoadmap/GeneralizedCohomology/README.md`, §5.5, line 3732, on main | Yes: mixed signatures at 3905; finite-Clifford modules and calculus at 3950; real Hilbert calculus at 3997; regularity at 4055; stabilization at 4098; negative-Clifford index at 4157. | G5.0 uses the convention comparison; G6.0 uses the named operator interfaces with their stated hypotheses. No Needs clause changes. |

The supplied previous report is for #9035 at `e8a1c23`, not this pull request. It has no R finding. Its C01 and C02 were already marked repaired by “twisting compatibility with pullback” and “orientation-preserving diffeomorphisms”; those passages remain in #9035's §4.5. Its optional N01 concerns “the swap f of the two circles”; N02 concerns recording §4.5's inputs and consumer. Neither optional point was repaired there, but §4.5 is absent both at this pull request's merge base and at this head, so neither applies to this change and neither is carried as a remark. The Scope line below is reproduced from that report; its reference to an added notion concerns #9035. This pull request adds no section, target or source and passes the change-only scope test directly.

- Source sample: 0 external locators changed; none of the 15 seeded targets has changed statements or locators. G5.0 was read for compatibility with the linked supplier; its source claims were not re-reviewed.
- Cross-roadmap resolution: 1 corrected citation, resolved on main as above; G5.0/G6.0 comparisons retain their existing hypotheses and ownership.
- Dependency check: `depcheck: 165 roadmaps, 1145 edges, 0 problem(s)`; section check: `sections: 0 finding(s) against 9f7510f0781b (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed, including the targeted build and supplier-gap check; independent elaboration of `TauCetiRoadmap/SpinGeometry/Suggested.lean` succeeded with the sole expected `sorry` warning. Both actual declarations were independently checked with `#check @name`: no required binder is lost; 0 changed library declarations required a new pin audit.
- Record and metadata: replacing only the old fragment by the new reproduces the head README exactly; no heading, item, statement, declaration or outside file changes; 0 fingerprint transitions; `core = true` remains present.
- Pull request text: “Point it to §5.5, which specifies the real Hilbert and finite-Clifford interfaces cited by SpinGeometry” agrees with the diff and destination; its missing-fragment claim is verified by the first table row.
- Earlier open changes: #6810's SpinGeometry text equals the merge-base text; #9035 adds §4.5 before Layer 4's examples and leaves the supplier link unchanged. Neither conflicts with this fragment replacement.
- Filed text: none found.

Overlap check: read SpinRepresentations, SeibergWittenTheory, SpectralManifolds and CharacteristicClasses on main, and the listed open versions (#6810, #10191 and #2772); their scope sections agree with main. SpinRepresentations supplies finite Clifford/Spin algebra; SpinGeometry owns generic Clifford bundles and Dirac geometry; SeibergWittenTheory owns its four-dimensional Spinᶜ applications; SpectralManifolds owns reconstruction; CharacteristicClasses owns characteristic classes and the w₂ comparison. GeneralizedCohomology owns the linked operator interfaces; SpinGeometry consumes them. The correction adds no competing owner.

Source independence: changed passages only — 1 hyperlink compared with its roadmap destination, 0 external source passages and 0 external source locators changed; no wording or reused material added. Largest share among changed source locators: none (0). Contents comparison is not repeated because no layer is added, removed or reordered.

Research link: The README's Summary connects its spin structures and Lichnerowicz formulas to Lawson–Michelsohn (1989), and its real Dirac index to the Atiyah–Bott–Shapiro (1964) genus through TangentialBordism. The corrected supplier link supports the operator interfaces for that existing programme; this connection rests on the README, not a fresh certification of those sources.

Scope: mainstream mathematics — spin geometry: Kirby, The Topology of 4-Manifolds, Springer LNM 1374 (1989), title page verified; Lawson–Michelsohn, Spin Geometry, Princeton University Press 1989, not opened; the added notion is Crowley–Goette–Nordström's equivalence, Invent. Math. 239 (2025), verified on arXiv and publisher record; no cited author matches the PR author.

## Not verifiable

- Lawson–Michelsohn and Atiyah–Bott–Shapiro remain settled as uncertified; no changed passage cites either source.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
