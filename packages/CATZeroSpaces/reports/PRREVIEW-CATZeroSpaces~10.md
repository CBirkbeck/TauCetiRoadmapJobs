# Review of CATZeroSpaces (pull request #9380 at 0371f12)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review found no blocking defect in the unchanged folder or discrepancy in the description of its addition. Two small corrections and three format notes remain from the previous review, none blocking; two other points remain deferred. No new question requires a human decision.

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — Untouched text: README §4.1, lines 511–512, overlooks Chebyshev-centre existence on proper spaces

The sentence “Tau Ceti has no existence or uniqueness theorem for Chebyshev centres” misdescribes the pin. `TauCeti.exists_isFrechetBarycenter` and `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter`, in `TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`, lines 287 and 170, give existence for probability measures on proper metric spaces with radius finite somewhere and a.e.-strongly measurable distance functions. In a separate pull request, replace the blanket claim with this qualified existence statement.

## C02 — Untouched text: README supplier contracts, line 814, give an extra Cauchy file pointer

`cauchySeq_tendsto_of_complete` is declared in `Mathlib/Topology/UniformSpace/Cauchy.lean`, line 430, rather than the additionally listed `Mathlib/Topology/MetricSpace/Cauchy.lean`. Drop the latter pointer in a separate pull request.

## N01 — The two added declarations are outside the roadmap namespace

In `TauCetiRoadmap/CATZeroSpaces/Suggested.lean`, lines 254 and 267 follow the namespace's end at line 248. Qualify their names with `TauCetiRoadmap.CATZeroSpaces`.

## N02 — Layer 1's dependency summary omits the addition's inputs

In `TauCetiRoadmap/CATZeroSpaces/README.md`, line 265, append that §1.4 uses §1.3 and Mathlib's `Equiv.sum_comp` and `Finset.expect`; its own needs line already names these correctly.

## N03 — Untouched text: README Checks and references retain drafting history

In `TauCetiRoadmap/CATZeroSpaces/README.md`, the “checked” phrases at lines 144–145 and 393 and “not consulted” at lines 899 and 901 could be removed in a separate pull request, retaining the mathematical checks and citations.

## Previous findings

The previous report had no R-numbered findings. Its nonblocking remarks are accounted for below.

- C01 — not repaired: deferred (D01).
- C02 — not repaired: deferred (D02).
- C03 — not repaired: §4.1 still says “no existence or uniqueness theorem”; retained as C01 here.
- C04 — not repaired: the supplier entry still lists both Cauchy files; retained as C02 here.
- N01 — not repaired: both added theorems still follow `end TauCetiRoadmap.CATZeroSpaces`.
- N02 — not repaired: Layer 1's dependency summary still opens “Tau Ceti only”.
- N03 — not repaired: the cited Checks and references retain the same drafting phrases.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.4(ii), named in the description; first added Lean theorem | Rectangle {0,2} × {0,3}; squared distance; coordinate flips g,h | E(g)=4; E(h)=9; E(gh)=13; LHS=26, RHS=26 | Equality; commuting hypothesis satisfied | none |
| §1.4(iii); second added Lean theorem | Same rectangle; list [g,h] | Product energy=13; sum of factor energies=4+9=13 | Equality | none |
| §4.1 library claim touched by C01 | Probability measure (δ₋₁+δ₃)/2 on ℝ | Radius at 1=2; at −1=4; minimum=2 | Proper-space existence applies | separate PR |

The other adversarial rows for untouched statements stand as in the previous review of `0371f12`.

- Change checked: 0 lines since the previous head; all 853 base README lines and 248 base Lean lines remain in order, with 48 and 26 added lines respectively; no change outside the two authorized folders.
- Description checked: the supplier-addition paragraph accurately names §1.4, its location, both declarations and its consumer; no section, declaration or supplier is removed. The title names the primary roadmap. The stated shared-folder order remains #8409, #8408, then #9380.
- Citations checked: the consumer's §1.3 comparison and supplier contract at line 558 identify the finite inequality and distinguish its residue-average application; no changed section introduces a cross-roadmap prerequisite.
- Library evidence reopened: the three declarations cited in C01–C02; the two added elaborated signatures retain all field, finiteness, symmetry, quadrilateral, commutation, involution and empty-list hypotheses.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; no failed check was set aside. Rerun: `depcheck: 169 roadmaps, 964 edges, 0 problem(s)`.
- Section-check rerun: `sections: 0 finding(s) against 2db788d5db68 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration rerun: `lake env lean` on `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` succeeds with 22 `sorry` warnings and no other diagnostics; 0 new external locators require verification.
- Filed text: none found.

Overlap check: unchanged audit retained from the previous review, which read ContinuousRankLatticesAndFiltrationsPartII, CATZeroSpacesPartII, MetricPoincareInequalities, LatticeSystemsWithRealScalingAndPlaces, InjectiveMetricSpacesAndTightSpans, OperatorMonotoneFunctionsAndMatrixMeans, OptimalTransport and CoarseGeometryOfGroupsDictionary. CATZeroSpaces owns the general averaged inequality; the cube specialization is a consumer. The positive-definite metric belongs to OperatorMonotoneFunctionsAndMatrixMeans, the native CAT(0) and proper-space barycentre foundation to OptimalTransport/Tau Ceti, and the visual boundary to CoarseGeometryOfGroupsDictionary. No changed passage reopens that audit.

Source independence: changed passages only; 0 changed folder passages and 0 new source locators, so no new source comparison or largest-share calculation applies. No layer was added, removed or reordered since the previous review; its wording, reuse and arrangement assessment stands.

Research link: The README links §1.3 to Sato's quadrilateral characterization (2009); §1.4 supplies its averaged form. ContinuousRankLatticesAndFiltrationsPartII §5.1 identifies the cube specialization as Enflo type 2. ExtractionOfGaussianFlagsPartIII §1.3 uses the involution estimate for flag energies. This connection is recorded from the READMEs.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published mathematics for the added 1.4: openai/math carries (i) and the involution case (iii) as `cost_inv` and `cost_enflo` (`Current/Action.lean` at 25d68c0, read); (ii) is their common general form, proved by the same averaging of 1.3's quadrilateral inequality (Sato, Arch. Math. 93, 2009). Field: mathematics. No cited author is CBirkbeck.

## Not verifiable

- External source texts and publication venues were not reopened: no section, target or source changed. The previous research-link and scope lines are carried unchanged.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
