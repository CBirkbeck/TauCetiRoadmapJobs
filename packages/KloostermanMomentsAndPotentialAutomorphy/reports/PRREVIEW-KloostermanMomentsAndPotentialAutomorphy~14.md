# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains. The 43 changed lines update generated progress and status files inherited from main; the README and Suggested.lean are identical to the previously accepted head. One inherited small correction and one format note remain, neither blocking; no question requires a human decision.

## C01 — Untouched text: README.md retains six inherited supplier gaps

The contracts in `TauCetiRoadmap/KloostermanMomentsAndPotentialAutomorphy/README.md` still request results instead of citing statements supplied elsewhere: higher-thickness Picard–Lefschetz (line 2806), the toric Hodge bound (2812), toric ordinarity (2825), irregular stationary phase (2878), the Nori weight filtration (2963), and the orthogonal-motive root number (2968). These are the six inherited gaps identified in the previous review; this increment changes none of them.

In a separate pull request, state each result in its named supplier at the end of the relevant layer and cite it, or state it here if it is special to this roadmap.

## N01 — The supplier name would make “its Layer AG2.5” unambiguous

In `TauCetiRoadmap/KloostermanMomentsAndPotentialAutomorphy/README.md`, §11.2, line 2328, “AutomorphicGaloisRepresentationsPartII Layer AG2.5” would make the reference explicit, as the section's Needs line already does.

## Previous findings

The report at `5ec944d` had no findings.

- C01 — not repaired: the same six supplier-gap contracts remain at lines 2806–2968; the change since the previous head touches neither them nor their uses.
- N01 — not repaired: §11.2, line 2328, still reads “and its Layer AG2.5 does the same at `ℓ ≠ 2`”.

## Verified sound

The following computations check statements cited by the generated updates; those updates are identical to main at the merge base and introduce no roadmap target.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.5, integrality of moments | Nontrivial character of `𝔽₂`; `k = 1,2,3,4` | `Kl₂(1)=1`; recurrence gives moments `−1,−1,3,−1`, all rational integers. | agrees | none |
| §1.5, integrality and character independence | The two nontrivial characters of `𝔽₃`; `k = 1,2,3,4` | Both give Kloosterman values `−1,2`; moments `−1,−1,−1,−10` in each case. | agrees | none |
| §0.2, restriction of the trace character | `𝔽₂ ⊂ 𝔽₄` and `𝔽₂ ⊂ 𝔽₈`, evaluated at `1` | Traces `0,1`; character values `1,−1 = (−1)²,(−1)³`. Only the degree-two restriction is trivial. | agrees | none |
| §10.4, normalized Euler product and factor removal | `L₂(T)=1+T`, other factors `1`; `s=0` | Coefficients supported at `1,2`, both `1`; series `2 =` product `2`; removing the factor gives `2/2=1`. | agrees | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

- Change attribution: README.md and Suggested.lean are byte-identical to `5ec944d`; PROGRESS.md and STATUS.md are byte-identical to merge base `47be388`. All remaining PR paths belong to the folders or fingerprint record assigned in this review.
- Source check: FSY §1.1, printed pp. 2–3, supports §1.5 and its low-moment examples; none of the fifteen seeded targets or its locators changed.
- Lean: direct elaboration passed with exactly five `sorry` warnings; no declaration changed. No new library declaration or supplier Needs citation requires a signature or ownership audit.
- Automatic checks: the worker reports all passed, including the targeted build, dependency, section and supplier-gap checks; six inherited gaps remain nonblocking.
- Dependency check rerun: `depcheck: 161 roadmaps, 1142 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Section-check rerun: the checker did not finish within 300 seconds and checked nothing; this is a tooling failure, not a finding. The worker’s same-head run passed.
- PR text and overlaps: the description correctly records the ArtinRepresentations supplier and stationary-phase correction; no statement, layer or supplier changed in this increment. No cited id is dropped or depends on an open revision; the other change to this folder merges cleanly. Addition-id collisions in other folders belong to their reviews.
- Filed text: none found.

Overlap check: read KloostermanSheavesAndBesselIsocrystals (reductive-group Bessel objects; scalar moment objects belong here), MixedHodgeModulesAndIrregularHodgeTheory (general exponential Hodge and Fourier theory), and PadicDifferentialEquationsAndRigidCohomology (rigid coefficients and comparison theory); this increment introduces no competing owner.

Source independence: changed passages only; 1 inherited progress paragraph on integrality compared with FSY §1.1, with no copied expression found. Largest share remains FSY (62 of 70 parenthesised locators, count retained from the previous review). No layer was added, removed or reordered; arrangement was not compared again.

Research link: the roadmap proves the theorems of Fresán–Sabbah–Yu (2018) on the motives, Hodge numbers and functional equations of the `L`-functions of symmetric-power moments of Kloosterman sums, by potential automorphy, after Yun (2013). The changed citations supply the local constants behind FSY §5.3 and Lemma 5.40. Rests on the README summary and on FSY.

Scope: mainstream mathematics — number theory; the headline targets are in Fresán–Sabbah–Yu, Duke Math. J. 171 (2022), and Yun, Compositio Math. 151 (2015), venues read from the DOIs the manifest records; no cited author matches the pull request's author; the diff adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- Each section must cite existing prerequisites without dependency cycles; the independent rerun checking these requirements exceeded its 300-second limit, so it could not confirm that the sections can be scheduled in dependency order.
- Fingerprint classifications: the worker could not produce the fingerprint report at this head; the record's kinds were not inferred.
- The implementation-status assertions inherited from main are not certified against their reported Tau Ceti commit by this incremental review.

## Source issues

- none

## For the human reviewers

- none

