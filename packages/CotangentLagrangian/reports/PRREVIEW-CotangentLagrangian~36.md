# Review of CotangentLagrangian (pull request #6794 at b8c1963)
Folder: `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/`
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review read (`03c5028`), that review had no finding, and the title and description as they stand now, read against this head and against the folder's change from `main`, describe that change correctly. Each sentence of the description about this folder was checked again: the renamed pinned relative-Poincaré references, the §4.1 formula η − r*(i*η), the twelve `contMDiff_subtypeVal` replacements in six declarations, the removed Layer 4 anchor, and unchanged statements and visibility; the repair notes added to the description since concern the modular-functor roadmap only and say nothing this folder contradicts. There are no small corrections and no format notes, and nothing is left for a human beyond final approval.

## Previous findings

- none: the previous report, of `03c5028`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1, pinned `IsOpen.extDeriv_fiberwisePoincareHomotopy`, which the description says §4.1 writes as η − r*(i*η) | E = N = ℝ, s = ℝ²; η = p dq + q dp (closed); η = f(q) dq (closed, tangential only) | Pin: dKη(x) = η(x) − η(x.1, 0)∘(id × 0). First: Kη = ∫₀¹ q·p dt = qp, dKη = η; i*η = 0, so η − 0 = η. Second: Kη = 0, dKη = 0; r*(i*η) = f dq = η, so η − η = 0 | equal in both; the second separates the formula from "dKη = η" without the correction term | none |

The rows for untouched statements stand as in the previous review, of `03c5028`. The diff since that head is empty for this folder: no statement, section, target or source changed.

- Change since `03c5028`: 0 lines in the folder. The commits since are two repairs of `TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/`, a merge of `main`, and a refresh of one digest in the pull request's own fingerprint record (the GeometricTopology entry); the pull request changes nothing outside the folders and the record file it owns (the diff against `main` outside them is empty).
- Pull request text, sentences about this folder, each against the diff from `main` (38 lines: 18 insertions, 20 deletions): "It also revises GeometricTopology and SymplecticGeometry/CotangentLagrangian" (true); "update the pinned IsOpen relative-Poincaré references" (4 name replacements in README §4.1, its *Needs:* line and the Tau Ceti contracts; 0 occurrences of the `Convex.` names left); "η − r*(i*η) in §4.1" (one line); "twelve deprecated contMDiff_subtype_val references across six declarations" (12 occurrences of `contMDiff_subtypeVal` at the head in 6 theorems, 0 of the old name); "remove the unused standalone Layer 4 anchor" (one anchor line; no README on `main` or at an open head links to it, only copies of `main`'s own line); "keep their existing statements and visibility" (0 declarations removed, added or restated). "The modular-functor roadmap no longer depends on CotangentLagrangian": no occurrence of the name in that folder. The sections "Latest review repair" and "Previous C01/C02 repair", added since the last reading, name no file, section or supplier of this folder.
- Library declarations opened at the pin: `IsOpen.extDeriv_fiberwisePoincareHomotopy`, `IsOpen.extDeriv_fiberwisePoincareHomotopy_eq` and `IsOpen.exists_contDiffOn_relative_primitive` in Tau Ceti `Analysis/Calculus/DifferentialForm/Relative/Basic.lean` (hypotheses: open, stable under scaling the normal coordinate, closed C¹ or C^r form; the README's "open convex" is a special case); `contMDiff_subtypeVal` in Mathlib `Geometry/Manifold/ContMDiff/Basic.lean`, with `contMDiff_subtype_val` its deprecated alias.
- Elaboration: `lake env lean` on `Suggested.lean` at this head succeeds; eight `sorry` warnings (lines 103, 135, 164, 181, 199, 221, 258, 278) are the only output.
- Automatic checks: all of the worker's checks pass at this head. Dependency check rerun: `depcheck: 168 roadmaps, 1150 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`.
- Record against the merge base (`ece7efb`): 0 headings, 0 layers and 0 Lean declarations removed, added or restated. Fingerprint record: 10 units of this folder (Layer 3, 3.0, 3.0a, 3.1, 4.1, 4.2, 4.4, 4.5, 4.7, 4.8), all recorded and read as editorial; each is a renamed library pointer, the clearer formula for the pinned identity, a deprecated-alias replacement in a signature or the removed anchor line; none changes a hypothesis or a conclusion.
- No changed section cites another roadmap, so no citation table is owed; none of the seeded sample's targets lies in a passage changed since `03c5028`.
- Filed text: none found.

Overlap check: read ContactGeometry, HamiltonianReduction and IntegrableSystems on main, and the open IntegrableSystems, HamiltonianSystems, SymplecticGeometry and WrappedFukayaCategoriesDictionary heads as in the previous review; the change adds no object, so nothing new is shared: relative symplectic germs stay CotangentLagrangian's, ordinary Moser HeegaardFloer's, the coordinate relative Poincaré lemma Tau Ceti's.

Source independence: changed passages only: 0 changed passages since `03c5028`, compared with 0 sources; nothing to share. CannasDaSilvaLSG keeps the largest share of the locators (15 of 17 author-name references). No layer added, removed or reordered, so the earlier contents comparison stands.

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
