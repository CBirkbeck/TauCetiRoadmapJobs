# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #9941 at 6c4f0aa)
**Verdict:** accepted

**Summary.** Accepted: the seven-line update correctly records the inputs and consumer of §RD.3.56, with no new mathematical claim or blocking finding. One inherited small correction remains, with no format notes; the previously deferred numbering issue remains on the board. No additional decision is requested of the human reviewers.

## C01 — Untouched text: README.md's Layer RD.3 overview describes an earlier ending

The guide in `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/README.md`, lines 5120–5121, says the layer “ends with Kummer isocrystals and the counterexample to full faithfulness without Frobenius”. Sections RD.3.54–RD.3.55 already followed those topics at the merge base, and RD.3.56 follows them here. A separate revision can update the guide to include dense-open convergence, the consecutive-slope bound and henselianity of weakly complete rings; this PR leaves the inherited wording alone.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: README lines 14088, 14562, 14648 and 14820–14821 now record the consumer, root criterion, relative weak-completeness input and both uses of SchemeAndStackFoundations §0.14.
- C02 — not repaired: deferred (D01).
- C03 — not repaired: the Layer RD.3 overview at lines 5120–5121 retains the inherited ending; carried as nonblocking C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| RD.3.56, cited by the updated lists | `A=ℤ/9`, `p=3`, `f=T(T−1)+3`; smooth algebra `A[X]` | `f(7)=45≡0`; `7−1=6∈3A`. The reduction `X↦2` has lifts `X↦2,5,8`. | Root in `1+pA` and smooth lifts exist; uniqueness is not asserted. No change. |

The other adversarial rows stand as in the previous review of `e1bce95`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| RD.3.56; updated supplier list | AdicSpacesPartIV §F1.19 | Yes, README lines 6444–6462 | Yes: relative linear growth, sums, separatedness and radical containment | The same PR supplies this section; D01 remains deferred. |
| RD.3.56; updated supplier list | SchemeAndStackFoundations §0.14 | Yes, main and head, README lines 1445–1481 | Yes: henselian characterisations and smooth-algebra lifting | Hypotheses cover arbitrary commutative rings. |
| RD.3.56; updated library list | `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add` | Yes, `TauCeti/RingTheory/Henselian/RootCriterion.lean:90` | Yes: radical containment and polynomial roots imply henselianity | Degree bound, coefficient ideal and root congruence are explicit. |
| Updated consumer list | AbelianDualityAndLiftingPartII §3.5(d) | Yes, README lines 620–627 | Yes: explicitly uses RD.3.56 | A consumer, not a prerequisite. |

- Changed passages: all 5 list entries checked; 0 statements, layers, sources or Lean declarations added or altered since `e1bce95`; the seeded source sample has no changed target to reopen.
- References: 2 supplier sections, 1 consumer section and 1 pinned declaration opened; 0 new external source locators. Existing Lean signatures and headline coverage are unchanged.
- Fingerprints: the folder's 1 transition is correctly editorial; comparing the whole Tau Ceti supplier subsection shows only the root-criterion citation added, with no new proof obligation.
- Preservation and scope: the base-to-head diff adds RD.3.56 and list entries; no old layer or target is removed. Metadata retains `core = true`; the outside-path diff is empty after the five authorised folders and the record are excluded.
- PR text: the title names the principal roadmap; the supplier-additions paragraph accurately describes this folder's new section and list repairs. No removed target, new supplier roadmap or Lean change is concealed.
- Automatic checks: the worker reports no targeted-build, dependency, section or supplier-gap failure; the two outside-folder hits are addressed below. Independent targeted build and direct Lean elaboration exit 0, each with only 14 `sorry` warnings.
- Filed text: none found.

Dependency-check output: `depcheck: 169 roadmaps, 1187 edges, 0 problem(s)`.

Section-check output: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.

Overlap check: read the main scopes of PadicDifferentialEquationsAndRigidCohomologyPartII, PadicHodgeTheory and CrystallineCohomology; the update introduces no shared object. Ownership remains AdicSpacesPartIV for relative weak completeness, SchemeAndStackFoundations for general henselian-pair theory, and RD.3.56 for its weak-completeness consequence. The earlier open-head audit stands; no cited id is reported dropped.

Source independence: changed passages only; 5 list entries compared against the two suppliers, the consumer and the pinned root criterion; no copied source expression or reused material. Largest external-source share in changed text: none, 0 locators. No layer is added, removed or reordered, so the arrangement comparison is unchanged.

Research link: the README places the roadmap around Kedlaya's local monodromy, slope filtration, finiteness and p-adic Weil II. The addition supplies henselian lifting for weakly complete rings to AbelianDualityAndLiftingPartII §3.5(d); Arabia (2001), §3.2 and §3.4, connects its classical weak-completion specialisation with Monsky–Washnitzer cohomology.

Scope: mainstream mathematics — number theory; headline targets in Kedlaya, Ann. of Math. 160 (2004) and Compositio Math. 142 (2006), journal pages read earlier; added §RD.3.56 is unsourced, derived, generalising §RD.3.38(1) on Monsky–Washnitzer weak completions (Arabia, Comment. Math. Helv. 76 (2001) §3.2, read); no cited author is the pull request's author.

## Not verifiable

- The carried-forward Scope line's journal-venue verification belongs to the earlier review; no new source is introduced or requires verification here.

Automatic checks set aside as false positives: the rule against changes beyond the PR's authorised folders flags two AdicSpacesPartIV files because of added library `#check` commands; AdicSpacesPartIV is explicitly authorised and reviewed separately, so neither flag identifies a change beyond this PR's permitted scope.

## Source issues

- none

## For the human reviewers

- none
