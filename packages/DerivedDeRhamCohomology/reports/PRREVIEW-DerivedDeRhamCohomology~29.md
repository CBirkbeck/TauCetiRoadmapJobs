# Review of DerivedDeRhamCohomology (pull request #9143 at a24b44a)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of an unchanged folder. The description's rebase paragraph names a supplier addition that Part VI no longer makes; Part II now supplies the cited p-rank equality. There are two small corrections and three format notes, including the earlier nonblocking remarks. The earlier licence question remains for human reviewers.

## C01 — Untouched text: §0.23 and its Lean targets still omit their existing implementations

This belongs in a separate pull request. In `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, lines 296–320, §0.23 lacks its implementation references, while `Suggested.lean`, lines 64–81, restates the results with `sorry`. The pinned `TauCeti/FieldTheory/Frobenius/PBasis.lean`, line 195, supplies `TauCeti.isPBasis_iff_fintype`; `TauCeti/RingTheory/Kaehler/PBasis.lean`, lines 107, 251 and 268, supplies the differential basis, finiteness equivalence and degree formula. A later revision would retain the README statements, name these implementations and remove their admitted restatements.

## C02 — The description's rebase paragraph attributes the p-rank addition to Part VI after it moved to Part II

The promised rebase would look for a section that its named pull request no longer adds. The paragraph beginning “In `TauCetiRoadmap/DerivedDeRhamCohomology`” includes Part VI among four competing §0.27 additions and says the route will cite “clause (a) of the section ResolutionInPositiveCharacteristicPartVI adds to Layer 0”.

At #9165 head `00fcf61`, that folder has no addition; `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md`, lines 1872–1875 and 2060–2069, instead cites Part II's *p-bases of rings*, clause (f). That clause explicitly states the finite-extension p-rank equality in #9181's `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, lines 453–454. Say that the three competing additions are Parts V, III and II, that the second to merge renumbers its addition and citations, and that the rebase will cite Part II's clause (f). The current local derivation in §0.27 is unchanged.

## N01 — The roadmap's own lists do not record §0.27

In `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, the downstream list at line 5382 and Tau Ceti list at line 5591 still omit the users ResolutionInPositiveCharacteristicPartVII §§2.1 and 4.1 and the four declarations cited by §0.27. One entry in each would record them.

## N02 — Untouched text: the module overview omits the appended §0.27 statements

The list at `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`, lines 11–16, still omits the two targets at lines 202–222. Updating this existing paragraph belongs to a later revision.

## N03 — §0.27 does not name its two Lean targets

In `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, lines 417–423, naming `DerivedDeRham.isPBasis_iInf_of_directed` and `DerivedDeRham.isPBasis_iInf_frobeniusChain` beside clauses (1) and (2) would connect them to `Suggested.lean`.

## Previous findings

The previous report had no P1 or P2 finding. Its nonblocking remarks are accounted for below.

- C01 — not repaired: §0.23 and the admitted differential targets are unchanged; retained as C01 for a separate pull request.
- C02 — partly repaired: the description promises renumbering and reuse, but now names the wrong supplier addition; updated as C02.
- N01 — not repaired: the downstream and Tau Ceti lists still omit §0.27; retained as N01.
- N02 — not repaired: the module overview is unchanged; retained as N02 for a later revision.
- N03 — not repaired: §0.27 still gives neither appended theorem name; retained as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Finite-extension p-rank equality, §0.27 route (3), cited in the description | `K = 𝔽₃(t)`, `L = 𝔽₃(t⁹)`; also `K = 𝔽₄`, `L = 𝔽₂` | Rational: `[K:K³] = [L:L³] = 3`, tower `9·3 = 3·9 = 27`. Finite fields: both Frobenius degrees `1`. | Equality holds; Part II clause (f) supplies it after rebase | Correct description's supplier |

The rows for untouched statements stand as in the previous review of `a24b44a`.

- Incremental diff: 0 lines; base-to-head: 84 insertions, 0 deletions, one section and two theorems added; no removed layer or changed fingerprint.
- PR prose: the title, supplier-addition summary, section placement, two declarations, one import and eleven consumer citations match; the obsolete Part VI attribution is C02. No changes outside the three declared folders.
- Previous remarks: five checked at their current passages; four pinned declarations reopened at the locations in C01; two appended elaborated signatures retain their explicit hypotheses.
- Seeded source sample: no changed target or locator to recheck; no new source comparison. The previous mathematical and one-tactic checks stand.
- Automatic checks: the supplied checks passed; the rerun has only the three outside-folder false positives below. Dependency output: `depcheck: 163 roadmaps, 907 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 689413f35e3f (CYCLE, UNRESOLVED and HELD block)`.
- Lean: targeted build passed (ten admitted-target warnings and a module-system import advisory); direct elaboration passed with exactly ten `sorry` warnings and no others. No PR file changed.
- Filed text: none found.

Overlap check: the previous audit of CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology and PrismaticCohomologyPartII stands for the unchanged folder. Reopened the additions in #7897, #9170 and #9181; their §0.27 titles remain distinct. Part II clause (f) owns the shared finite-extension p-rank equality after rebase; #9165 now consumes it and adds no section here.

Source independence: changed passages only; 0 changed roadmap passages and 0 new sources compared. No layer was added, removed or reordered since the previous review; its wording and arrangement assessment stands.

Research link: Layers 2–6 develop Bhatt's (2012) p-adic derived de Rham cohomology (README summary, Bhatt12). The added §0.27 extends the p-basis theory of §0.23 (Matsumura §26); ResolutionInPositiveCharacteristicPartVII §§2.1 and 4.1 use it for the defect-field and Frobenius-chain steps toward Abhyankar equality (openai/math, Resolution/Arcs). Rests on both READMEs.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”). openai/math at 25d68c0 carries clause (1) as `isPBasis_iInf` (finite families) and clauses (2)–(3) in codimension one as `FrobeniusTower.pBasis_iInf`, `pow_mem`, `finiteDimensional` and `FrobeniusStep.pBasis`. The arbitrary-family forms are the supplier's generality, derived from §0.23. Field: characteristic-p field theory. CBirkbeck is not an author of openai/math.

## Filed text

Filed text: none found.

## Not verifiable

- No new source verification was needed for the empty incremental diff. The previous limitations remain: Matsumura §26 and Stacks Tags 07P1–07P2 were not opened, and no refereed source for the arbitrary-family form of §0.27(2) was opened.

Automatic checks set aside as false positives: the rule against changes beyond the declared roadmap folders flags three files of ResolutionInPositiveCharacteristicPartVII, but that roadmap is explicitly included in this pull request and has its own review, so those changes do not exceed the declared scope.

## Source issues

- none

## For the human reviewers

- `Suggested.lean` lines 202–207 (`isPBasis_iInf_of_directed`) have the same statement shape as openai/math `isPBasis_iInf` (`lean/OAI/RingTheory/Frobenius/Field.lean`, commit 25d68c0). The name and binder names differ, and the index here is arbitrary rather than finite. That OAI file carries no licence header.
