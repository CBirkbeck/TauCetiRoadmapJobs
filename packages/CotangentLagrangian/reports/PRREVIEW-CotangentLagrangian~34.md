# Review of CotangentLagrangian (pull request #6794 at 793ff6f)
Folder: `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/`
**Verdict:** accepted

**Summary.** Accepted: the previous report had no finding, and both of its small corrections are repaired. The redundant second `public section` line is gone from `Suggested.lean`, so the file's header is again the one on `main`, and the description now lists the §4.1 formula, the twelve `contMDiff_subtypeVal` replacements and the removed Layer 4 anchor, and says that statements and visibility are unchanged. The change alters no statement; there are no small corrections and no format notes, and nothing is left for a human beyond final approval.

## Previous findings

- none: the previous report, of `bf06185`, had no finding.
- Its small correction C01 — repaired: `Suggested.lean` lines 66–68 read "`@[expose] public section` / `open scoped Manifold ContDiff` / `namespace TauCetiRoadmap.SymplecticGeometry`", as on `main`; the description now says "The exported signatures keep their existing statements and visibility." No new problem introduced.
- Its small correction C02 — repaired: the description now says the cotangent edits "write the fibre-scaling differential as η − r*(i*η) in §4.1", "replace twelve deprecated contMDiff_subtype_val references across six declarations" and "remove the unused standalone Layer 4 anchor"; each matches the diff against `main` (12 replacements counted in 6 theorems).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.7 Weinstein neighbourhood theorem (`exists_diffeomorph_opens_cotangent_of_isLagrangianEmbedding`), the last theorem under the changed header | M = ℝ², Q = ℝ, i(q) = (q, 0), σ = dx ∧ dy; also M = Q = a point | i*σ = 0, dim M = 2 dim Q; φ(x, y) = (x, ±y) sends (q, 0) to the zero covector at q and pulls the canonical form dq ∧ dp (either sign convention) back to dx ∧ dy; point case: both sides 0 | holds | none |
| §4.1, pinned `IsOpen.extDeriv_fiberwisePoincareHomotopy` as the description now states it | ℝ², Q the x-axis, η = dx + dy | Kη = y; dKη = dy; η − r*(i*η) = (dx + dy) − dx = dy | equal | none |

The rows for untouched statements stand as in the previous review, of `bf06185`. The diff changes no Lean statement: it removes one `public section` line and a blank line.

- Changed passage: the two deleted lines of `Suggested.lean`; header compared with `main`'s (`@[expose] public section` at line 66 in both); no `section`/`end` left unbalanced (one `namespace`, one `end`).
- Elaboration: `lake env lean` on `Suggested.lean` at this head succeeds; eight `sorry` warnings (lines 103, 135, 164, 181, 199, 221, 258, 278) are the only output, as at `bf06185`.
- Library declarations confirmed at the pin: `IsOpen.extDeriv_fiberwisePoincareHomotopy` and `IsOpen.exists_contDiffOn_relative_primitive` in Tau Ceti `Analysis/Calculus/DifferentialForm/Relative/Basic.lean`; `contMDiff_subtypeVal` resolves (the file elaborates with it).
- Automatic checks: all of the worker's checks pass at this head. Dependency check rerun: `depcheck: 174 roadmaps, 1012 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 8ef1ca21368a (CYCLE, UNRESOLVED and HELD block)`.
- Record against the merge base: 0 headings, 0 layers and 0 Lean declarations removed, added or restated; nothing changed outside the folders the pull request owns.
- Fingerprint record: 10 units of this folder, all recorded and read as editorial; each change is a renamed library pointer, the clearer formula for the pinned identity, a deprecated-alias replacement or the removed anchor line; none changes a hypothesis or a conclusion.
- Pull request text: the sentences on CotangentLagrangian checked against the diff from `main`; "The modular-functor roadmap no longer depends on CotangentLagrangian" checked (no mention of CotangentLagrangian in that roadmap's README). No changed section cites another roadmap, so no citation table is owed; seeded sample: none of the sampled targets lies in the changed lines.
- Filed text: none found.

Overlap check: read ContactGeometry, HamiltonianReduction and IntegrableSystems on main, and the open IntegrableSystems, HamiltonianSystems, SymplecticGeometry and WrappedFukayaCategoriesDictionary heads as in the previous review; the change adds no object, so nothing new is shared: relative symplectic germs stay CotangentLagrangian's, ordinary Moser HeegaardFloer's, the coordinate relative Poincaré lemma Tau Ceti's.

Source independence: changed passages only: 1 changed passage (two deleted Lean header lines, no prose) compared with 0 sources; nothing to share. CannasDaSilvaLSG keeps the largest share of the locators (15 of 17 author-name references). No layer added, removed or reordered, so the earlier contents comparison stands.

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
