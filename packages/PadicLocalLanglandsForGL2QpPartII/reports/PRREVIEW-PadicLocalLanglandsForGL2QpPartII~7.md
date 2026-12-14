# Review of PadicLocalLanglandsForGL2QpPartII (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 44 lines changed since `0bcebc6`: the folder's `README.md` and `Suggested.lean` are unchanged, and the change is the merge of `main`, which regenerates `STATUS.md` and `PROGRESS.md` and moves the library pins (Tau Ceti to `f98bd9c`, Lean to v4.37.0-rc1). The mathematics stands as reviewed: the citation of GL2AutomorphicRepresentationsAndTransfer R16.2.16 in §3.3 resolves to an unchanged section, and the file elaborates at the new pins. There is no finding. Four small corrections (one caused by the new pin, one on the pull request's text, two carried) and two format notes remain, none blocking; nothing is left for a human to decide.

## C01 — At the new pin Tau Ceti has a Robba ring, the function spaces of §1.4 and proofs of §§1.3, 4.3 and 6.3, so "It has no carrier for … p-adic Kirillov models, Robba rings" is out of date

A reader of the supplier contract "From Tau Ceti" (line 1228), or of the closing paragraph of the docstring of `Suggested.lean` ("the pinned Tau Ceti has none of them either", after a list that names "the Robba ring with its `(φ,Γ)`-modules"), would conclude that nothing of this roadmap exists in the library. The merge moved the pin from `2fd255d`, which has none of the following files, to `f98bd9c`, which has `TauCeti.RobbaRing` (`TauCeti/RingTheory/Robba/Basic.lean`), `Representation.mirabolicFinite` and `Representation.one_sub_pow_apply_mem_compactMirabolicFinite` (`TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.lean`, §1.3), `Representation.kirillovFunctions` and `Representation.compactKirillovFunctions` (`TauCeti/RepresentationTheory/Mirabolic/KirillovFunctions.lean`, §1.4), `LinearPMap.exists_extend_eigenbasis` (`TauCeti/LinearAlgebra/LinearPMap/ExtendEigenbasis.lean`, §4.3) and `Representation.nonempty_equiv_of_nonempty_equiv_baseChange_residueField` (`TauCeti/RepresentationTheory/Irreducible/Absolute/Rigidity.lean`, §6.3 for one principal ideal domain). No `(φ,Γ)`-module over that Robba ring, Kirillov map, Banach or locally analytic representation is there, so no headline becomes statable and the file rightly still states nothing.

The smallest change: in line 1228 drop "p-adic Kirillov models, Robba rings" from the list of what is absent, or say that the Robba ring and the function spaces of §1.4 are present and `(φ,Γ)`-modules and the Kirillov map are not; in the docstring say the same of the Robba ring, and that §§4.3 and 6.3 are proved at the pin rather than "statable". The items of §§1.3, 1.4, 4.3 and 6.3 keep their statements and would each gain an `*In Tau Ceti:*` line naming these declarations (for §6.3, with the note that finite products and the variant with the algebra E are not covered).

## C02 — The description says the pull request changes "51 README files and nine Lean files"; at this head it changes eight Lean files

The comparison of this head with its merge base on `main` lists 51 `README.md` files and eight `Suggested.lean` files (ArithmeticLocallySymmetricSpaces, CountingBundlesAndHallAlgebrasOfCurves, GeometricSatakeAndFusionPartII, HodgeClassesForJacquetLanglands, ReductiveGroupsPartII, ReductiveGroupsPartIII, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, ShimuraVarietiesPartII). `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean` no longer differs from `main`, so the sentence that it "drops their three theorems" describes a change `main` already has. "51 README files and eight Lean files" would be right. What the description says of this folder (it is among the consumers; R16.2.16 is listed among the new units of GL2AutomorphicRepresentationsAndTransfer) agrees with the head.

## C03 — Untouched text: README, throughout: source locators given as line numbers of a text extraction cannot be found by a reader holding the published or arXiv version

Carried from the previous review, unchanged. The README has 247 locators of the form "line N" or "lines N–M" (for example "CDN23, Lemme 5.12, line 2574" in §6.3 and "CDN23 lines 2378–2380" in §4.8, which is CDN23 §5.1.2). Where a numbered statement stands beside the line number, the line number can simply be dropped; elsewhere the section, the numbered statement or the printed page would replace it. This is for a separate pull request: the change under review adds no such locator.

## C04 — Three supplier gaps remain declared, as on `main`

`gap:fixed-radius-divisibility` (PadicLocalLanglandsForGL2Qp §6.9), `gap:continuous-galois-tensor-comparison` (PadicHodgeTheory §4.4) and `gap:three-period-line-globalisation` (CompletedCohomologyAndLocalGlobalCompatibility §6.4) are inherited from `main`, not introduced here, and do not block. The repair on offer is the one this pull request applied to the fourth: state each in its supplier as a new section at the end of the layer named, and cite it; or state it in this roadmap if it is special to it.

## N01 — In §3.3's *Needs:* line (line 466) and in the Dependencies of Layer 3 (line 474), R16.2.16 is a second entry for GL2AutomorphicRepresentationsAndTransfer, apart from "R16.1.8, R16.2.10 and R17.3"

Carried. "GL2AutomorphicRepresentationsAndTransfer R16.1.8, R16.2.10, R16.2.16 and R17.3" would list the supplier once.

## N02 — Two ids this pull request adds to suppliers are added by other open pull requests too

AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 and SmoothRepresentationsOfLocalGroups §SR.5.4: the second to merge renumbers its addition and its citations. This roadmap cites neither id; R16.2.16 has no second adder.

## Previous findings

- The previous report had no finding (no R-numbered remark), so there is none to account for.
- Its C01 (line-number locators) — not repaired: the README is byte-identical to the one it read; repeated above as C03.
- Its N01 (R16.2.16 listed apart) — not repaired; repeated above as N01.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| §6.3 rigidity, which the regenerated status text cites as proved | A a field; A = ℤ; A = ℤ_p; A = ℤ localised away from {2,3} | field or PID with infinitely many maximal ideals | pinned theorem asks `Ring.jacobson A = ⊥`: 0 for a field and for ℤ; (p) ≠ 0 for ℤ_p; (6) ≠ 0 for two maximal ideals. Same class of PIDs | agrees |
| §6.3 negative control | O a DVR, χ(p) = 1+p | not isomorphic, so hypothesis needed | (1+p)² = 1+2p+p² ≠ 1, determinants differ; excluded in Lean since jacobson = (p) | agrees |
| §4.8 G-bounded vectors (seeded sample; status text cites it) | ℤ on ℚ_p by n·x = pⁿx, n = −1, −2 | nonzero x not bounded | |p⁻¹x| = p|x|, |p⁻²x| = p²|x|, unbounded; CDN23 §5.1.2 (lines 2378–2380) defines the bounded vectors as stated | holds |
| §3.3 input from R16.2.16 (cited by the only passages this pull request changes) | ζ arbitrary smooth, L finite over ℚ_p | projective and injective in the ζ-category | R16.2.16 at this head is identical to the text read at `0bcebc6`; quantifies over every smooth ζ and every L of characteristic 0 | holds |
| "From Tau Ceti": "no carrier for … Robba rings" | pin `f98bd9c` against old pin `2fd255d` | absent | `TauCeti/RingTheory/Robba/Basic.lean` present at `f98bd9c`, absent at `2fd255d`; likewise the Mirabolic, ExtendEigenbasis and Rigidity files | out of date: C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `0bcebc6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 (and Dependencies of Layers 3 and 7, Scope, supplier contract) | GL2AutomorphicRepresentationsAndTransfer R16.2.16 | yes, at this head (added by this pull request; not on `main`) | yes: decomposition V = V_π ⊕ V′, hence projective and injective, for every smooth ζ and char L = 0 | section text unchanged since `0bcebc6`; its own *Needs:* (SmoothRepresentationsOfLocalGroups SR.0, SR.2.1, SR.3a.1) resolve at this head |

- Change since `0bcebc6` read in full: `STATUS.md` and `PROGRESS.md` only (27 insertions, 17 deletions), both generated and identical to `main`; `README.md` and `Suggested.lean` byte-identical. Against `main` the folder's change is still the 12 README lines of the previous review; no heading or layer removed, retitled or added.
- Library declarations opened at the pin `f98bd9c`: 6 (`TauCeti.RobbaRing`; `Representation.mirabolicFinite`; `Representation.kirillovFunctions`; `Representation.compactKirillovFunctions`; `LinearPMap.exists_extend_eigenbasis`; `Representation.nonempty_equiv_of_nonempty_equiv_baseChange_residueField`). `boundedVectors`, which the status text names, is not at the pin (the status text describes the library tree up to a later commit and says so).
- Source locators checked against the cached texts: 3 (CDN23 §5.1.2, CDN23 line 2378; CDN23 Lemme 5.12, CDN23 line 2574; CDN20 §2.2.1, CDN20 line 1009).
- Cross-roadmap citations resolved: R16.2.10 and R16.2.16 of GL2AutomorphicRepresentationsAndTransfer, and SR.0, SR.2.1, SR.3a.1 of SmoothRepresentationsOfLocalGroups, at this head.
- Dependency check: `depcheck: 24 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. GL2AutomorphicRepresentationsAndTransfer is on `main` and earlier in the merge order (line 109 against 420).
- Automatic checks: all passed on this head in the worker's run; in my run every counter is 0 except the one on changes outside the folder (see below). Elaboration of `TauCetiRoadmap/PadicLocalLanglandsForGL2QpPartII/Suggested.lean` at the new pins exits 0 with no message; the file declares nothing, so the `#check` comparison and the one-tactic probe are empty.
- Changes outside the folder: against the merge base the pull request changes 51 `README.md` and 8 `Suggested.lean` files, all in the roadmap folders named as the pull request's own; nothing else.
- Overlaps: one other open pull request changes this roadmap (the marking of core roadmaps) and merges cleanly; no cited id is dropped or defined only by an open revision.

Overlap check: read PadicLocalLanglandsForGL2Qp, ProetaleCohomologyOfPAdicCurvesAndTowers, LocallyAnalyticRepresentationsOfLocalGroups, CompletedCohomologyAndLocalGlobalCompatibility as in the previous review (the change adds no object); supercuspidal projectivity with characteristic-zero coefficients stays owned by GL2AutomorphicRepresentationsAndTransfer R16.2.16; nothing shared.

Source independence: changed passages only; the change since `0bcebc6` adds no roadmap prose (generated status and progress text only), so 0 passages compared; largest share DLB17, 122 of 266 locators; contents not compared (no layer added, removed or reordered).

Research link: §3.3 is the comparison of Dospinescu–Le Bras (2017, Théorème 1.2) freed from trivial central character, which Colmez–Dospinescu–Nizioł (2023, Proposition 5.7) use in general; the headline theorems are main results of Colmez–Dospinescu–Nizioł (2020, 2023). Rests on the README's References and the cached texts DLB17 and CDN23.

## Not verifiable

- none

Automatic checks set aside as false positives: run by hand without the list of the pull request's own folders, the check on changes outside the folder flags the other roadmap folders this pull request changes; they are the pull request's own and each has its own review.

## Source issues

- none

## For the human reviewers

- none
