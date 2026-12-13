# Review of DerivedModuleAlgebra (pull request #5319 at 6addf30)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the previous review of `35182ab` (0 changed lines), and this round read the pull request's title and description against this head. Every sentence of them that concerns this folder holds: the one new unit is §1.10, standing between §1.9 and §§1.11–1.14; the folder adds no §S.2; §0.26 is on `main` and CohomologyOfGroups cites it in its 6.3, 6.4 and 6.7. There are no findings and no small corrections; one format note is carried over, not blocking, and nothing is left for a human to decide.

## N01 — The guide to the layers still does not place §1.10

"How to read the build" describes Layer 3 as "Sections 1.1–1.9 prove the exactness …" (line 64) and then, in a separate sentence, §§1.11–1.14 (line 69); §1.10 is the one unit of the layer neither sentence covers. Writing "Sections 1.1–1.10" and adding "and the completion of unbounded complexes with bounded torsion" would place it.

## Previous findings

The previous report (of `35182ab`) had no finding and no small correction; its one remark:

- N01 — not repaired: line 64 still reads "Sections 1.1–1.9 prove the exactness of the supplied derived limit and build the tensor–Hom adjunction, …"; written again above as N01.

## Verified sound

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.10 torsion conditions (the unit the description names) | `A = ℤ[q]`, `f = q−1`, `g = 2`, `N = ℤ[q]/(q²−1)` | `f` acts as `(0, −2)`; `f^nN = 0 × 2^nℤ`; `N^∧_f = {(a, β) ∈ ℤ×ℤ₂ : a ≡ β mod 2}`; index of `2N^∧_f` is 2·2 = 4 = `#𝔽₂[f]/(f²)` | True | none |
| §1.10 boundary parameters | `f = 0`; `f = 1` | `f = 0`: `0·x = 0` always, so `c = 1`; `N/0 = N`, completion `N`. `f = 1`: `N/1·N = 0`, completion 0 | True | none |
| Description: "§1.10 … between §1.9 and §§1.11–1.14, the last units of its Layer 3 on `main`", "an identifier the README did not use" | Layer 3 headings at the head and on `main` | head: 1.9, 1.10, 1.11–1.14, then Layer 4; `main`: 1.9, 1.11–1.14, no 1.10 | True | none |
| Description: "no longer adds §S.2 or a sentence on CohomologyOfGroups"; "CohomologyOfGroups cites it in its 6.3, 6.4 and 6.7" | folder diff against `main`; CohomologyOfGroups on `main` | diff: 106 insertions, 0 deletions, one heading (§1.10), one consumer sentence (QWittVectors §9.5); §0.26 in the *Needs* of 6.3, 6.4, 6.7; no roadmap on `main` cites §S.2 | True | none |
| Title, counts and table row | 15 = 9 + 6; ten README files; four `Suggested.lean` | the pull request changes 10 READMEs and 4 `Suggested.lean` (BelyiMaps, K3SurfacesAndSymplecticBoundedness, QWittVectors, SporadicOrders), all named; QWittVectors cites §1.10 in §9.5 and its contract, 0 gap tokens (35 on `main`) | True | none |

The rows for the untouched statements stand as in the previous review, of `35182ab`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 | DerivedModuleAlgebra §0.K.1, §§1.1–1.4 | yes | yes | internal; the unit cites no other roadmap |
| Downstream consumers | QWittVectors §9.5 | yes | yes: its route and *Needs* cite §1.10 | a consumer, not a supplier |

- Source locators: none checked this round; the folder is unchanged, §1.10 cites no source, and the README flags no locator as unverified.
- Library declarations: none newly opened; the folder and the pins are unchanged since the previous review.
- Cross-roadmap citations resolved: QWittVectors on §1.10 (its §9.5 route and *Needs*, its contract line); CohomologyOfGroups on §0.26 (the *Needs* of 6.3, 6.4, 6.7 and two Dependencies lines).
- Record: no layer, heading or line of the README at the merge base is removed or retitled (106 insertions, 0 deletions); `Suggested.lean` is untouched.
- Other pull requests: the one other open pull request changing the folder (the marking of core roadmaps) merges cleanly with this head; no cited id is dropped by an open pull request.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Nothing changes outside the pull request's ten named folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DerivedModuleAlgebra/Suggested.lean` gives 33 "declaration uses `sorry`" warnings and nothing else.
- Automatic checks: all of the worker's pass at this head; a rerun reports only the pull request's nine other folders, which are its own.

Overlap check: read DerivedDeRhamCohomology, EnhancedDerivedSheaves, SpectralSequencesAndConvergencePartII; nothing shared (DerivedDeRhamCohomology states the bounded-torsion completion only for a divided power ring and cites this roadmap's §§1.2–1.5; EnhancedDerivedSheaves compares its sheaf completion with the module completion supplied here).

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share StacksMA, 45 of 208 bracketed citations; contents not compared, since the change adds, removes or reorders no layer.

Research link: §1.10 generalises the completion lemma that QWittVectors §9.5 needs for q-de Rham–Witt complexes (Wagner, Lemma 4.25, per that README), within the derived completion of Bhatt–Scholze 2019 and Stacks §15.93–15.95. Rests on the READMEs and StacksMA.

## Not verifiable

- IllusieCC is settled as uncertified; the change does not touch it.
- The description is quoted to this review only up to its shared-folders list; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- none
