# Review of CotangentLagrangian (pull request #6794 at 03c5028)
Folder: `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/`
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review read (`793ff6f`), that review had no finding, and the title and description, read against this head and against the folder's change from `main`, describe that change correctly. Every sentence of the description about this folder was checked: the renamed pinned relative-Poincaré references, the §4.1 formula η − r*(i*η), the twelve `contMDiff_subtypeVal` replacements in six declarations, the removed Layer 4 anchor, and unchanged statements and visibility. There are no small corrections and no format notes, and nothing is left for a human beyond final approval.

## Previous findings

- none: the previous report, of `793ff6f`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1, pinned `IsOpen.extDeriv_fiberwisePoincareHomotopy`, which the description says §4.1 writes as η − r*(i*η) | E = N = ℝ, s = ℝ², η = dx + dy (degree 1, closed); also η = x dy + y dx | Pin: dKη(x) = η(x) − η(x.1, 0)∘(id × 0). First: Kη = y, dKη = dy; η − r*(i*η) = dy. Second: Kη = xy, dKη = η; i*η = 0, so η − 0 = η | equal in both; the supplier-contract wording "ω − r*ω with r(q, p) = (q, 0)" gives the same form | none |
| §4.7 Weinstein neighbourhood theorem (`exists_diffeomorph_opens_cotangent_of_isLagrangianEmbedding`), one of the six declarations the description names | M = ℝ², Q = ℝ, i(q) = (q, 0), σ = dx ∧ dy | i*σ = 0, dim M = 2 = 2 dim Q; φ(x, y) = (x, ±y) fixes the zero section and pulls dq ∧ dp (either sign) back to dx ∧ dy | holds | none |

The rows for untouched statements stand as in the previous review, of `793ff6f`. The diff since that head is empty for this folder: no statement, section, target or source changed.

- Change since `793ff6f`: 0 lines in the folder (three commits, all in `TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/README.md`, a folder of the pull request's own); nothing changed outside the folders and the record file the pull request owns.
- Pull request text, sentences about this folder, each against the diff from `main`: "update the pinned IsOpen relative-Poincaré references" (4 name replacements in README §4.1, its *Needs:* line and the Tau Ceti contracts); "η − r*(i*η) in §4.1" (one line); "twelve deprecated contMDiff_subtype_val references across six declarations" (12 replaced lines in 6 theorems; 12 occurrences of `contMDiff_subtypeVal` at the head, 0 of the old name); "remove the unused standalone Layer 4 anchor" (one anchor line; no file at this head or on `main` links to it other than `main`'s own copy of the line); "keep their existing statements and visibility" (0 declarations removed, added or restated; header as on `main`). "The modular-functor roadmap no longer depends on CotangentLagrangian": no occurrence of the name in that folder. The title names the modular-functor roadmap; the description states the revision of this folder.
- Library declarations opened at the pin: `IsOpen.extDeriv_fiberwisePoincareHomotopy` and `IsOpen.exists_contDiffOn_relative_primitive` in Tau Ceti `Analysis/Calculus/DifferentialForm/Relative/Basic.lean`; `contMDiff_subtypeVal` in Mathlib `Geometry/Manifold/ContMDiff/Basic.lean`, with `contMDiff_subtype_val` its deprecated alias.
- Elaboration: `lake env lean` on `Suggested.lean` at this head succeeds; eight `sorry` warnings (lines 103, 135, 164, 181, 199, 221, 258, 278) are the only output.
- Automatic checks: all of the worker's checks pass at this head. Dependency check rerun: `depcheck: 178 roadmaps, 1059 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 8ef1ca21368a (CYCLE, UNRESOLVED and HELD block)`.
- Record against the merge base: 0 headings, 0 layers and 0 Lean declarations removed, added or restated. Fingerprint record: 10 units of this folder, all recorded and read as editorial; each is a renamed library pointer, the clearer formula for the pinned identity, a deprecated-alias replacement or the removed anchor line; none changes a hypothesis or a conclusion.
- No changed section cites another roadmap, so no citation table is owed; none of the seeded sample's targets lies in a changed passage since `793ff6f`.
- Filed text: none found.

Overlap check: read ContactGeometry, HamiltonianReduction and IntegrableSystems on main, and the open IntegrableSystems, HamiltonianSystems, SymplecticGeometry and WrappedFukayaCategoriesDictionary heads as in the previous review; the change adds no object, so nothing new is shared: relative symplectic germs stay CotangentLagrangian's, ordinary Moser HeegaardFloer's, the coordinate relative Poincaré lemma Tau Ceti's.

Source independence: changed passages only: 0 changed passages since `793ff6f`, compared with 0 sources; nothing to share. CannasDaSilvaLSG keeps the largest share of the locators (15 of 17 author-name references). No layer added, removed or reordered, so the earlier contents comparison stands.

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
