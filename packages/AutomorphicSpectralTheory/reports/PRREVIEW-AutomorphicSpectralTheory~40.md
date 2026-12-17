# Review of AutomorphicSpectralTheory (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of 71 changed lines since `05a3627`: no finding. The 71 lines are the generated `PROGRESS.md` and `STATUS.md`, brought in by merging `main` and identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, the pins are unchanged, and every sentence of the description that names this roadmap agrees with the head. No small correction; two carried format notes, neither blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged (Scope and ownership, line 3809). "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here". SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies say that §1.12 uses §1.11, which the needs line of §1.12 does not list

Carried; both lines are unchanged and are `main`'s text. "The function-field section normalization of §1.12 uses the character torus of §1.11 …" (Layer 1 dependencies, line 1413), while the *Needs:* line of §1.12 (line 1054) lists §§4.11, 4.12, 1.10a and 1.10b only. Adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `05a3627` had no finding.

The other remarks of that review:

- N01, N02 — not repaired; written again above (`README.md` is unchanged since `05a3627`).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.7, rank-one limit and its Check (cited by the changed `STATUS.md` and `PROGRESS.md`): limit of `c₊(z)/(z/v)+c₋(z)/(−z/v)` is `v·(c₊′(0)−c₋′(0))` | `v=2`, `c₊=z`, `c₋=0`; `c₊=c₋=1`; `c₊=1`, `c₋=0` | First: `z/(z/2)+0 = 2 = 2·(1−0)`. Second: `v/z − v/z = 0 = v·0`. Third: `v/z`, no limit, excluded by `c₊(0)=c₋(0)` as the third Check says | agree | none |
| Conventions, rank one: `θ_P(z)=z/v`, `θ_P̄(z)=−z/v` against §6.7's `θ_P(λ)=vol⁻¹∏λ(α∨)` and §3.1's one-coroot value | one coroot `α∨`, `Δ_P̄={−α}` | §6.7: `λ(α∨)/v = z/v`; for `P̄`: `λ(−α∨)/v = −z/v`; §3.1 line 1859: `ν(α∨)/vol(𝔞/ℤα∨)`, the same | agree | none |
| Description: the Layer 4 dependencies are the only conflict with #3027 in this README | three-way merge on the true merge base with #3027 at `5181fd7` | 1 conflict block, lines 2655–2659 of the merged text, directly under the Layer 4 `### Dependencies` heading (line 2653) | true | none |
| Description: `main` is merged in; unit list §§0.52, 2.26, 2.27, 4.21, 4.22 | trial merge with `main` at `7b4b437`; diff against the merge base `b7f7393` | 0 conflicts in the folder; `README.md` only, 116 insertions, 10 deletions, 5 headings added, 0 removed, 8 layers kept | true | none |

The rows for the untouched statements stand as in the previous review, of `05a3627`.

No changed section cites another roadmap (`README.md` did not change), so there is no table of supplier citations this round.

- Change since `05a3627`: `PROGRESS.md` (+9) and `STATUS.md` (+41, −21), both generated and both byte-identical to `main` at `7b4b437`; `README.md`, `Suggested.lean`, `lake-manifest.json` and `lean-toolchain` unchanged. The folder's diff against `main` is `README.md` alone.
- The ten sections the two generated files name (§§1.23, 2.25, 3.1, 3.2, 3.17a, 6.4, 6.5, 6.7, 6.8, 6.9) are all headings of the README at this head. The Tau Ceti declarations they link (`ArthurFamily`, `Truncation`, `orbitalMeasure`) are later than the pin `f98bd9c` (its `RepresentationTheory/Automorphic/` holds `Bessel` only) and concern neither sorried statement of `Suggested.lean` (`analytic_fredholm`, `green_kernel_continuation`).
- Seeded sample: no target lies in a changed passage; no source locator was re-read this round.
- Description read from the live text (65,889 characters, at head `1fc8d0f`): every sentence naming this roadmap (the AL.0.6.1 sentence, the unit list, the sentences on consumers, the first-citation note, the paragraphs on #3027 and #4628, the shared-folder line). None contradicted. The title's count (178) is the pull request's as a whole and was not recounted.
- Changes outside `TauCetiRoadmap/`, against `main` (three-dot): none; the `.github` files in the change since `05a3627` are `main`'s, merged in. The pull request touches 51 roadmap folders, the 51 the description counts.
- Dependency check: `depcheck: 41 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids. The ids that two open pull requests both add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7; IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11) are cited nowhere in this README: the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared with 0 sources (the changed files are generated status text that cites no source); largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

Scope: mainstream mathematics — headline targets are stated in Mœglin–Waldspurger (Ann. Sci. ÉNS 22, 1989), Franke (Ann. Sci. ÉNS 31, 1998) and Arthur (Compositio Math. 40, 1980; Clay Math. Proc. 4, 2005); venues read on the cached texts' title pages; no cited work is the pull request author's.

## Not verifiable

- The description's statements about the other folders of the pull request and its counts of gaps and units: each folder has a review of its own; not recounted here.
- The prose of the generated `STATUS.md` and `PROGRESS.md` about Tau Ceti beyond the pin: the declarations they link are not in the pinned library, so their statements were not opened. The files are `main`'s and no part of this pull request's own change.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
