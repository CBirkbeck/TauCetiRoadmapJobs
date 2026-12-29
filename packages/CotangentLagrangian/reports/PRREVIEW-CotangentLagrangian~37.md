# Review of CotangentLagrangian (pull request #6794 at 175b610)
Folder: `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/`
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review read (`b8c1963`), that review had no finding, and the title and description as they stand now, including the section added for the latest repair, describe the folder's change from `main` correctly. The sentences about this folder were checked again against this head: the renamed pinned relative-Poincaré references, the §4.1 formula η − r*(i*η), the twelve `contMDiff_subtypeVal` replacements in six declarations, the removed Layer 4 anchor, and unchanged statements and visibility. There are no small corrections and no format notes, and nothing is left for a human beyond final approval.

## Previous findings

- none: the previous report, of `b8c1963`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1, pinned `IsOpen.extDeriv_fiberwisePoincareHomotopy`, which the description says §4.1 writes as η − r*(i*η) | E = N = ℝ, s = ℝ²; η = p dq + q dp; η = f(q) dq; η = dp (degenerate: purely normal) | Pin: dKη(x) = η(x) − η(x.1, 0)∘(id × 0). First: Kη = qp, dKη = η, i*η = 0. Second: Kη = 0, dKη = 0 = η − r*(i*η). Third: Kη = p, dKη = dp, i*η = 0 | equal in all three; the second excludes "dKη = η" without the correction term | none |

The rows for untouched statements stand as in the previous review, of `b8c1963`. The diff since that head is empty for this folder: no statement, section, target or source changed.

- Change since `b8c1963`: 0 lines in the folder. The one commit since changes `TauCetiRoadmap/GeometricTopology/README.md`, `TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/README.md` and one digest of the pull request's own fingerprint record; the diff against `main` outside the pull request's own folders and that record is empty.
- Pull request text, each sentence about this folder against the diff from `main` (38 lines: 18 insertions, 20 deletions): "It also revises GeometricTopology and SymplecticGeometry/CotangentLagrangian" (true); "update the pinned IsOpen relative-Poincaré references" (5 occurrences of the `IsOpen.` names in README §4.1, its *Needs:* line and the Tau Ceti contracts; 0 of the `Convex.` names left); "η − r*(i*η) in §4.1" (README lines 974 and 981); "twelve deprecated contMDiff_subtype_val references across six declarations" (12 occurrences of `contMDiff_subtypeVal` at the head, 0 of the old name); "remove the unused standalone Layer 4 anchor" (0 occurrences of the anchor at the head); "keep their existing statements and visibility" (0 declarations removed, added or restated). "The modular-functor roadmap no longer depends on CotangentLagrangian": 0 occurrences of the name in that folder. The section "Latest review repair (175b6109)", added since the last reading, names GeometricTopology §§1.7.3 and 9.3.8 and the modular-functor consumer only; it names no file, section or supplier of this folder, and its sentence that no *Needs:* line, Lean prototype or target statement changes agrees with the empty diff here.
- Library declarations opened at the pin: `IsOpen.extDeriv_fiberwisePoincareHomotopy` and `IsOpen.exists_contDiffOn_relative_primitive` in Tau Ceti `Analysis/Calculus/DifferentialForm/Relative/Basic.lean` (hypotheses: open, stable under scaling the normal coordinate by t ∈ [0, 1], closed C¹ form); `contMDiff_subtypeVal` in Mathlib `Geometry/Manifold/ContMDiff/Basic.lean`, with `contMDiff_subtype_val` its deprecated alias.
- Elaboration: `lake env lean` on `Suggested.lean` at this head succeeds; eight `sorry` warnings (lines 103, 135, 164, 181, 199, 221, 258, 278) are the only output.
- Automatic checks: all of the worker's checks pass at this head. Dependency check rerun: `depcheck: 168 roadmaps, 1150 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`.
- Record against the merge base (`ece7efb`): 0 headings, 0 layers and 0 Lean declarations removed, added or restated. Fingerprint record: 10 units of this folder (Layer 3, 3.0, 3.0a, 3.1, 4.1, 4.2, 4.4, 4.5, 4.7, 4.8), all recorded and read as editorial; each is a renamed library pointer, the clearer formula for the pinned identity, a deprecated-alias replacement in a signature or the removed anchor line; none changes a hypothesis or a conclusion.
- No changed section cites another roadmap, so no citation table is owed; none of the seeded sample's targets lies in a passage changed since `b8c1963`.
- Filed text: none found.

Overlap check: read ContactGeometry, HamiltonianReduction and IntegrableSystems on main, and the open IntegrableSystems, HamiltonianSystems, SymplecticGeometry and WrappedFukayaCategoriesDictionary heads as in the previous review; the change adds no object, so nothing new is shared: relative symplectic germs stay CotangentLagrangian's, ordinary Moser HeegaardFloer's, the coordinate relative Poincaré lemma Tau Ceti's.

Source independence: changed passages only: 0 changed passages since `b8c1963`, compared with 0 sources; nothing to share. CannasDaSilvaLSG keeps the largest share of the locators (15 of 17 author-name references). No layer added, removed or reordered, so the earlier contents comparison stands.

Research link: Layer 4 is Weinstein's Lagrangian neighbourhood theorem (1971) and Gotay's coisotropic embedding theorem (1982), consumed by FukayaTheory and HeegaardFloer. This rests on the README's sources and downstream consumers.

Scope: mainstream mathematics — the pull request adds §2.5 to a roadmap on `main`; its statement is in Gilmer–Masbaum, Forum Math. 25 (2013) 1067–1106 (journal reference read on the arXiv record of 0912.4706) and Kashiwara–Schapira, Sheaves on Manifolds, Springer 1990, §A.3 (as cited on `main`, not opened). No cited author matches the pull request's author.

The Scope line is written again from the previous report, as the diff adds no section, target or source; the §2.5 it names was withdrawn from this folder at an earlier head.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
