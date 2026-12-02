# Review of PeriodicAveragingForODEs (pull request #3395 at be60b2a)

**Verdict:** accepted

**Summary.** Accepted: the one changed paragraph, the Mathlib ODE supplier contract, now says that existence comes from the nonlinear Carathéodory supplier and that Mathlib supplies only uniqueness and Grönwall comparison, which agrees with PA2.2 and with the pinned Mathlib; the description now names the roadmap supplier. Both small corrections of the previous review are repaired; three format notes remain, none blocking. For the human reviewers, the textbook behind Layer 3 still could not be read.

## N01 — `Suggested.lean` is still not in the house form

It opens with `module` and five `public import Mathlib.<submodule>` lines where the single line `import Mathlib` is expected; its namespace is `PeriodicAveraging` rather than `TauCetiRoadmap.PeriodicAveragingForODEs`; the module docstring calls the file illustrative interfaces.

## N02 — The items other than PA2.2 carry no dependency lines

PA2.2 names its supplier in its own text; the other items still have no `*Needs:*` lines, so an implementer cannot see item by item what each consumes.

## N03 — The Mathlib ODE contract still links three open Mathlib pull requests and says "when available"

Lines 283–288. The links and "Adopt the Mathlib interfaces when available" will date; the sentence on `IsIntegralCurve` and `IsIntegralCurveOn` carries the contract alone.

## Previous findings

The previous report had no findings; its two small corrections and three format notes are accounted for.

- C01 — repaired: the description now reads "Global nonautonomous solutions specialize the nonlinear Carathéodory theorem of DiracScatteringAndNonlinearFourierTransform §1.7; PA2.2 owns the bounded-field specialization, pointwise derivative and displacement estimate."
- C02 — repaired: "Existence is supplied by the nonlinear Carathéodory roadmap contract above. `ODE_solution_unique_univ` and interval variants in `Mathlib/Analysis/ODE/ExistUnique.lean` supply uniqueness comparisons." No mention of Picard–Lindelöf remains in the folder.
- N01 — not repaired: imports, namespace and module docstring unchanged (N01).
- N02 — not repaired: dependency lines still absent outside PA2.2 (N02).
- N03 — not repaired: "Related proposed Mathlib developments are [globally Lipschitz flows] … Adopt the Mathlib interfaces when available." (N03).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Mathlib ODE contract (lines 274–280): existence from DiracScattering §1.7, uniqueness and Grönwall from Mathlib | `ODE_solution_unique_univ` with `s t = univ`, field L-Lipschitz in state; `dist_le_of_approx_trajectories_ODE` with `δ=0`, exact vs. ε-approximate curve | Uniqueness needs `HasDerivAt` everywhere and equality at one time: PA2.2's solutions have both, so `f=g`. Grönwall: `gronwallBound 0 K ε (t−a) = ε(e^{K(t−a)}−1)/K` for K>0, `ε(t−a)` at K=0. Named file locations correct. | sound |
| PA2.2 (cited by the changed text) | consistency of "existence supplied above" with lines 88–99 and 235–246 | PA2.2 specializes §1.7 with `I=ℝ`, constant L, M; no target uses a local Picard–Lindelöf step; summary paragraph agrees. | sound |

The rows for the untouched statements stand as in the previous review, of `88dfd05`; the diff changes no statement.

- Source locators checked against the text: 0; no seeded sample target falls in the changed passage, and the one source with locators could not be read (Not verifiable).
- Library declarations opened at the pin: Mathlib `Analysis/ODE/ExistUnique.lean` line 341 (`ODE_solution_unique_univ`) with interval variants at lines 194, 209, 252, 279; `Analysis/ODE/Gronwall.lean` lines 162 and 188.
- Cross-roadmap citations resolved on main: DiracScatteringAndNonlinearFourierTransform §1.7 (README line 340, heading as linked).
- Dependency check output: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `Suggested.lean` elaborates against the pins with `sorry` the only warning (six declarations, lines 49, 61, 71, 88, 99, 133). Elaborated signatures and one-tactic probes not rerun: the diff does not touch the Lean file.
- Automatic checks: three failed, all about the import lines of `Suggested.lean`, all real, reported as N01.
- Pull request text read against the head: title and description agree with the head, including the supplier sentences, "six explicitly admitted targets" and "Only this roadmap directory is changed" (no file changed outside the folder).

Overlap check: read PlanarOrientationDynamics, PlanarDeformingSwimmers, FlowMatching; ownership as in the previous review (nonlinear Carathéodory existence and uniqueness with DiracScatteringAndNonlinearFourierTransform, finite-interval flows with FlowMatching, both cited); the change moves no object; nothing else shared.

Source independence: changed passages only; 1 passage compared with 0 sources, because it cites only library declarations and the one source with locators, Sanders–Verhulst–Murdock (2007), 2 of 2 locators, could not be read; contents not compared (the change adds, removes or reorders no layer).

Research link: First-order periodic averaging as in Sanders, Verhulst and Murdock (2007), §2.8, cited for Layer 3; the README and the description give as its use the fast-oscillation reductions of Gaffney, Dalwadi, Moreau, Ishimoto and Walker (2022) and Walker, Ishimoto, Gaffney, Moreau and Dalwadi (2022). Rests on the README; no source was read.

## Not verifiable

- Sanders, Verhulst and Murdock (2007), Theorem 2.8.1 (pp. 31–32) and Lemma 2.8.4 (pp. 34–35), and the README's sentences on the choice of primitive: the README's link is not accepted as an author's own page and the publisher's copy is paywalled.
- The two Physical Review Fluids papers: motivation only, not opened.
- The description's sentence that topic metadata validation passes on 809 roadmaps: not rerun.

## Source issues

- none

## For the human reviewers

- **Scope.** Only Layer 3 carries source locators (one textbook, README lines 109–117); the other two references are physics papers given as motivation. The explicit constants are the author's own and were recomputed in the earlier reviews.
- **Not tested.** The text and contents of Sanders–Verhulst–Murdock (2007) could not be read, so its two locators, the sentences on the choice of primitive (lines 112–114), the wording and the arrangement were not compared with it.
- **Licence.** README line 310 links a full PDF of the Springer textbook as "Author-hosted text" on a university page; whether that page is an author's own, and whether a roadmap should link it, was not settled.
- **Licence.** The description states that the drafts were prepared with an AI assistant and reviewed by the author; `Suggested.lean` was not compared with any public formalisation of averaging.
