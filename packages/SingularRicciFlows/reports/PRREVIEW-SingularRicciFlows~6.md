# Review of SingularRicciFlows (pull request #4719 at 2e2622e)

**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review is one import line of `Suggested.lean`, which follows the pinned Tau Ceti's move of the sectional-curvature module to `…Curvature.Sectional.Basic`; the file elaborates with `sorry` as its only warning and no statement changed. There are no findings, no small corrections and no format notes; two facts are left for the human reviewers, as before.

## Previous findings

- none to account for: the previous review, of `57171a6`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed (Lean file / library at the pin) | Result | Change |
|---|---|---|---|---|
| `metricSectional` (the one definition that uses the re-pointed import), against `CovariantDerivative.sectionalCurvature` | orthonormal `u, v`; `(2u, 3v)`; `u = v`; unit sphere | Library body: `⟪R(u,v)v,u⟫ / det Gram(u,v)`. Orthonormal: Gram `1`, value `⟪R(u,v)v,u⟫`, `+1` on the unit sphere. `(2u,3v)`: `36/36`, unchanged. `u = v`: `0/0 = 0`, junk as the docstring says. | same object as before the move | none |
| `IsAlmostFlat` (consumer of `metricSectional`) | dependent pair; disconnected `M` | dependent pairs excluded by `LinearIndependent ℝ ![u, v]`, so the junk value is never read; disconnected: `metricDiam = ⊤`, predicate false | unchanged | none |

The rows for the statements the change does not touch stand as in the previous review, of `57171a6`.

- Library declarations opened at the pin: 1 (`CovariantDerivative.sectionalCurvature`, in `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Sectional/Basic.lean`); the former module `…/Curvature/Sectional.lean` no longer exists at the pin, so the old import could not resolve and the new one is the right one.
- Elaboration of `Suggested.lean`: `sorry` the only warnings (two, at `ricciFlow_tendsto_hyperbolic` and `ricciFlow_almostFlat_stable`). No declaration's text changed, so the elaborated signatures and the one-tactic probe stand as in the previous review.
- The README names no module path of the moved file (it cites the declaration `CovariantDerivative.sectionalCurvature` by name only), so the move makes no sentence of it wrong.
- Source locators: none in the changed line; the seeded sample does not fall in it. No locator is flagged unverified by the README.
- Automatic checks: all pass. Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- No change outside the folder against the base (the files that differ from the previous head come from merging main); no other open pull request changes this roadmap; no cited id is dropped by an open pull request.
- Pull-request text: title and description agree with the head (a new roadmap; suppliers Poincare3D and RicciFlow; consumer DiffeomorphismGroupsOfThreeManifolds); an import path is nothing they describe.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds (open), Poincare3D (main), RicciFlow (main), RiemannianGeometry (main), as in the previous review; the change adds no object and no supplier; nothing shared beyond the cited sections (least sphere area: Poincare3D §9.5; prime decomposition and the Poincaré conjecture: GeometricTopology §§8.2, 8.6).

Source independence: changed passages only; the change is one import line, with no prose and no source locator, so 0 passages compared with 0 sources. Largest share Bamler–Kleiner 2019, as in the previous review; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 3, 5 and 6 are Kleiner–Lott's existence theorem (2017), Bamler–Kleiner's uniqueness and stability theorems (2022) and their families theorem (2019), the inputs of Bamler–Kleiner's generalized Smale conjecture papers (2017, 2023) and their contractibility paper (2019). Basis: the README overview and Bamler–Kleiner 2019 §§1, 3, 4 and 8.

## Not verifiable

- Ye 1993, Ehrlich 1974, Bryant's 2005 notes, Kleiner–Lott 2008 §§87–91, Bamler's papers A–D: not opened this round; the passages citing them are unchanged since the previous review.
- The route of §7.2 and §7.3 for items 3 and 7 is in no source; it was checked by argument in the earlier reviews, not against a published proof, and is unchanged.

## Source issues

- none

## For the human reviewers

- The existence and asymptotics of the Bryant soliton (§2.2) rest on R. Bryant's 2005 notes on the author's web page, which are unpublished; the properties used are also in Bamler–Kleiner 2022, Lemma B.1.
- §7.2's uniform time of the first essential surgery and §7.3's induction for items 3 and 7 are the roadmap's own route, in no cited source (the README says so in both places); the earlier reviews checked them and found no error.
