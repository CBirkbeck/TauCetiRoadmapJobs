# Review of DGFloer (pull request #4342 at 85e1ab8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `5dd5f38`. The one changed passage, the third bullet of 4.1 (Brown's model over an arbitrary cell set), was read against the four Tau Ceti declarations it cites: their statements say what the new text says (a semi-free model on the cells attached along the skeletal filtration, exhaustiveness of that filtration, independence of the choices up to homology), and no item, layer or statement of `main` is lost; no finding remains. There are two small corrections (the four declarations are on Tau Ceti's main branch but not at the commit this repository pins; they are stated for `B` and `R` in `Type`, while the README's conventions promise arbitrary universes), two format notes on untouched text and one question; nothing is left for a human to decide.

## C01 — The four declarations the new bullet cites do not exist at the pinned Tau Ceti

A reader who looks up the construction in the library this repository builds against finds none of it. `TauCeti.exists_semifreeModel_pathFromChain`, `TauCeti.brownModel`, `TauCeti.iSup_pathFromChainSkeleton_eq_top` and `TauCeti.nonempty_rowFiniteHomologous_brownModel_brownModel` (third bullet of 4.1, `README.md` lines 954–958) occur nowhere at the pin of `lake-manifest.json` (Tau Ceti `2fd255d`, the pin of `main`); neither does the folder `AlgebraicTopology/DGLocalSystem/Path` that holds them. They do exist on Tau Ceti's main branch (read at `b00e16c`: `TauCeti/AlgebraicTopology/DGLocalSystem/Path/SemifreeModel.lean` and `TauCeti/AlgebraicTopology/DGLocalSystem/Path/Skeleton.lean`), with the statements the bullet gives them, and the description says "Tau Ceti main builds it", so nothing asserted is false.

The names resolve once the pin moves past the commits that added them. Either merge after the pin is advanced, or say in the bullet or the description that the four names are of Tau Ceti's main branch, later than the pin.

## C02 — "Tau Ceti does this directly" holds for `B` and `R` in `Type`, not in the universes the conventions promise

An implementer reading the bullet would take the arbitrary-cell-set comparison of 4.1 as realised in the generality the README sets ("Spaces, modules and bases live in arbitrary universes", Conventions, line 230; the first bullet of 4.1 carries "arbitrary scalar, module and basis universes"). The cited declarations are stated under `{B : Type} [TopologicalSpace B] [T2Space B] {C : Set B} [CWComplex C] {R : Type} [CommRing R]` (`SemifreeModel.lean`, the `variable` line before `cellPathChain`): the space and the coefficient ring are in the lowest universe, and the space is Hausdorff. In the other direction they are more general than 4.1 (`C` need only contain the path component of `b`, so `B` need not be connected).

A clause would do, in the way the README already handles `TauCeti.degreeRaising` in Layer 5: "(for `B` and the coefficient ring in `Type`; the transport to other universes stays owned here)".

## N01 — Untouched text: source locators that are line numbers of a private text extraction

For example "`hatcher-at` lines 7250–7255" in 1.1 (`README.md` line 312); 46 lines of the README carry such a locator, none in the changed bullet. A reader holding the book cannot resolve them. For a separate pull request.

## N02 — Untouched text: layer headings without a preceding blank line

`## Layer 0` and `## Layer 7` (`README.md`), among others. For a separate pull request.

## Questions for the author

- The bullet keeps "the compatibility of the models, their maps and homotopies under subcomplex inclusions, which the direct construction does not give". That is true of the construction cited. On the same Tau Ceti main branch, `TauCeti.BrownModel.exists_rowFiniteContinuationCocycle_map_homotopy` (`TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/DirectMap.lean`) gives, for any based map `φ : B → B'` and Brown models at `b` and `φ b`, a continuation cocycle and a homotopy between the two comparisons; a subcomplex inclusion is such a map. Is the compatibility still owned stricter than this (strict restriction of the cocycle to the cells of the subcomplex, coherence over a chain of inclusions), or is part of it now realised? Not settled here because the README does not say which compatibility the consumers (the relative versions of the fifth bullet) need.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.1 bullet 3: a semi-free model on an arbitrary cell set, attached along the skeletal filtration, quasi-isomorphic onto `C_*(P_b B; A)` | `exists_semifreeModel_pathFromChain` read on Tau Ceti main; `B = pt`; `B = S¹`; infinitely many cells in one dimension; unbounded dimension | Generators `Σ n, cell C n`, index `n`, no finiteness instance; row of an `n`-cell supported on cells of dimension `< n`; `pt`: one generator, `K = R`; `S¹`: `de₁ ∈ R·e₀`, agreeing with the Check `(t − 1)e₀` | true as stated; at Tau Ceti main, not at the pin | C01, C02 |
| "a chain on the based path space lies over a finite skeleton" | `iSup_pathFromChainSkeleton_eq_top`; an infinite-dimensional complex; `B` disconnected | A chain is a finite sum of cubes; the end points of a cube form a compact set, inside a finite-dimensional skeleton; supremum over `q` is `⊤` when `C ⊇` path component of `b`; with `B` connected (4.1) the hypothesis holds | true | none |
| "two choices are homologous" | `nonempty_rowFiniteHomologous_brownModel_brownModel`; two path choices `τ, τ'`; two CW structures `C, C'` | Conclusion: `RowFiniteHomologous` of the two cocycles, for any `C, C'`, `τ, τ'`, `H, H'`; covers paths, characteristic data (CW structure) and representatives (the general `BrownModel.exists_rowFiniteHomologous_homotopy` takes any two models) | true | none |
| "Each chain and differential row has finite support; no completion or product" | generators `(Σ n, cell C n) →₀ loopChainAlgebra` | Finitely supported functions on both sides; rows `M.cocycle.m x` are elements of the same `→₀` module | true | none |
| "Still own the relative version over a CW pair and the compatibility … under subcomplex inclusions, which the direct construction does not give" | the cited file searched for `RelCWComplex` and subcomplex statements | `SemifreeModel.lean` is stated for absolute `CWComplex C`; its only subcomplex is the path component of `b`; no statement about inclusions | true of the cited construction (see the question) | none |
| The record: bullet 3 at the merge base against the head | clause by clause | Base: comparison on arbitrary cell sets, independence of paths, data, representatives, finite supports, bounded filtration range, compatible maps and homotopies under inclusions, relative cell attachments, no finite-type assumption, route by filtered colimit. Head: all kept except the route | no statement removed; only the route shrinks | none |
| Affected untouched text: bullets 2, 4, 5 of 4.1, the four Checks, the scope list (Layers 3–4), DGFloerPartII's citation of 4.1 | each read against the new bullet | "that relative-cell construction" (bullet 4) still refers to bullet 2; no passage names the colimit route; "arbitrary-CW Brown resolution" stays owned here | consistent | none |

- Source locators: the changed bullet carries none; none of the fifteen seeded targets lies in or depends on the change, so none was re-read. The changed wording was searched for in `bdho-cotangent` and `bdho-morse-dg` (no shared phrase).
- Library declarations opened: at the pin, the four names and the folder `DGLocalSystem/Path` are absent, `TauCeti.RowFiniteTwistingCocycle` is present (`Algebra/Homology/DG/Twisted/RowFinite/Basic.lean`); on Tau Ceti main at `b00e16c`, six read: the four cited, `TauCeti.BrownModel.exists_rowFiniteHomologous_homotopy` (`Path/BrownModel/Basic.lean`), `TauCeti.BrownModel.exists_rowFiniteContinuationCocycle_map_homotopy` (`Path/BrownModel/DirectMap.lean`).
- Cross-roadmap citations: the change adds none; DGFloerPartII on main cites "Layer 4 item 5 / §4.1", which keeps its id and subject.
- The record: 12 layers at the merge base, 12 at the head; no heading, item or Lean declaration removed, retitled or added.
- Elaboration of `TauCetiRoadmap/DGFloer/Suggested.lean`: seven `sorry` warnings (lines 83, 109, 142, 165, 195, 218, 244), nothing else. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated.
- Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The change adds no supplier and no `*Needs:*` entry. The automatic checks all pass.
- Nothing changes outside `TauCetiRoadmap/DGFloer/`. The ten other open pull requests that touch this roadmap merge cleanly with this head; no cited id is dropped, and none is defined only by an open revision.
- The description against the head: the three bulleted declarations and their glosses, "drops the mandated colimit route", the two requirements kept, "README only; no change to scope or ownership" all hold; "Tau Ceti main builds it" is accurate (C01).

Previous review (of another pull request on this roadmap, at another head): it had no finding. Its small correction concerned text that is not on this branch. Its two format notes are not repaired and lie in untouched text (N01, N02).

Overlap check: read DGFloerPartII, HeegaardFloer, FukayaTheory, HamiltonianFloerOperations; nothing shared. The Brown resolution over an arbitrary CW complex stays this roadmap's 4.1; DGFloerPartII consumes it by citation.

Source independence: changed passages only: 1 passage (the bullet) compared with 2 sources (`bdho-cotangent` §1.4, `bdho-morse-dg` Chapters 3–4) and with the docstrings of the cited Tau Ceti declarations; none shared with the sources; largest share `bdho-cotangent`, as on `main`; the arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: The headline targets are Theorems A, C, J, K, L and M of Barraud–Damian–Humilière–Oancea (2024), built on their DG Morse homology (2023), Barraud–Cornea (2004) and Abouzaid's Viterbo theorem (2013); the changed bullet is Brown's twisted-tensor-product model that their §1.4 uses. Rests on the README's references.

## Not verifiable

- The four cited declarations could not be elaborated against this repository: they are absent at the pinned Tau Ceti. Their statements were read in the source of Tau Ceti's main branch instead (C01).

## Source issues

- none

## For the human reviewers

- none
