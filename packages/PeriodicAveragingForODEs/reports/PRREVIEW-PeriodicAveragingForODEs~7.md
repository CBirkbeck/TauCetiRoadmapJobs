# Review of PeriodicAveragingForODEs (pull request #3395 at 173c309)

**Verdict:** accepted

**Summary.** Accepted: the three small corrections of the previous review are repaired, and the repairs are mathematically correct. PA3.0 is now said to give only the second bound of PA3.3, the joint-derivative step is assigned to the Mathlib lemma that proves it, and `bounded_corrector_bound` remains true without the continuity hypothesis on U. There are no findings and no small corrections; two format notes carried over from the previous review remain, neither blocking. For the human reviewers, the textbook behind Layer 3 still could not be read.

## N01 — `Suggested.lean` is still not in the house form

It opens with `module` and five `public import Mathlib.<submodule>` lines where the single line `import Mathlib` is expected; its namespace is `PeriodicAveraging` rather than `TauCetiRoadmap.PeriodicAveragingForODEs`; the module docstring calls the file illustrative interfaces rather than the roadmap's headline statements.

## N02 — The Mathlib ODE contract still links three open Mathlib pull requests

Lines 357–361. The links and "Follow the resulting Mathlib interfaces as these proposals evolve" will date; the sentence on `IsIntegralCurve` and `IsIntegralCurveOn` carries the contract alone.

## Previous findings

The previous report had no findings; its three small corrections and three format notes are accounted for.

- C01 — repaired: "making the second bound of PA3.3 a corollary. Its sharper Grönwall bound and initial-mismatch variant follow from the same residual comparison" (line 160); both claims recomputed, see the table.
- C02 — repaired: "*Needs (PA3.0):* Mathlib `hasStrictFDerivAt_uncurry_coprod`, chain rules and approximate-trajectory Grönwall comparison"; the calculus contract names the file, and PA3.1 only discharges its hypotheses.
- C03 — repaired: hypothesis `hU` is removed from `bounded_corrector_bound`; the Lean hypotheses now match the README's.
- N01 — not repaired: imports, namespace and module docstring unchanged (N01).
- N02 — not repaired: the three pull-request links remain (N02).
- N03 — repaired: "This is the roadmap's abstraction of the corrected-trajectory argument, with constants derived below; it is not quoted as a theorem from the textbook."

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `bounded_corrector_bound` without `hU` (Lean, line 98) | whether continuity of U is still implied; elaborated type; one-tactic probe | ∂τU=f−F continuous (hf, hFL), DU continuous (hDU), both everywhere: Mathlib lemma gives strict differentiability, so U continuous. `simp`, `rfl`, `simp_all` leave the goal. | true; agrees with README |
| PA3.0 residual and bound, README lines 134–157 | y=z+εU(t/ε,z); L=0; L>0 | y'=f(t/ε,z)+εDU·F(z); ‖y'−f(t/ε,y)‖ ≤ εLK+εJM; L=0: εJM·t; L>0: ε(LK+JM)(e^{Lt}−1)/L ≤ ε(LK+JM)·H·e^{LH}. | true |
| "second bound of PA3.3 a corollary" (line 160) | K=2PM, J=2PL | LK+JM=4PLM; ε(2PM+4PLM·H·e^{LH}) equals PA3.3's second line exactly. | true |
| "sharper bound and initial-mismatch variant follow from the same residual comparison" (lines 160–162) | residual 4εPLM, y(0)=z(0), ‖x(0)−y(0)‖≤δ₀ | ‖x−y‖ ≤ gronwallBound δ₀ L (4εPLM) t = δ₀e^{Lt}+4εPM(e^{Lt}−1); plus ‖y−z‖≤2εPM: PA3.3 line 1 at δ₀=0, extra δ₀e^{LH} otherwise. | true |
| Use of `hasStrictFDerivAt_uncurry_coprod` in PA3.0 and PA3.1 (lines 131, 183, 340) | its hypotheses against PA3.0's | Lemma needs both partials near u and continuity at u; PA3.0 has them everywhere, time partial as `smulRight` of the `HasDerivAt`. Root namespace, 𝕜 RCLike, no completeness or finite dimension. | applies |

The rows for the untouched statements stand as in the previous review, of `ffc20f5`.

- Source locators checked against the text: 0; the changed passages carry none, and the one source with locators could not be read (Not verifiable).
- Library declarations opened at the pin: Mathlib `Analysis/Calculus/FDeriv/Partial.lean` line 62 (`hasStrictFDerivAt_uncurry_coprod`); `Analysis/ODE/Gronwall.lean` line 43 (`gronwallBound`).
- Cross-roadmap citations resolved: none in the changed passages; DiracScatteringAndNonlinearFourierTransform §1.7 and FlowMatching §1.1 are unchanged and none is reported missing.
- Dependency check output: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `Suggested.lean` elaborates against the pins with `sorry` the only warning (seven declarations, lines 49, 61, 71, 88, 98, 120, 154). Elaborated type of `bounded_corrector_bound` compared with PA3.0: `[CompleteSpace E]` kept, no `FiniteDimensional`, nothing lost.
- Automatic checks: three failed, all about the import lines of `Suggested.lean`, all real, reported as N01. No file changed outside the folder.
- Pull request text read against the head: title and description still agree ("a bounded-corrector comparison theorem without periodicity", "seven explicitly admitted targets", "Only this roadmap directory is changed"); the change removes one hypothesis and adds no supplier roadmap.

Overlap check: read PlanarOrientationDynamics, PlanarDeformingSwimmers, FlowMatching; nonlinear Carathéodory existence stays with DiracScatteringAndNonlinearFourierTransform, finite-interval flows with FlowMatching; the bounded-corrector comparison is owned here only; the change moves no object between roadmaps.

Source independence: changed passages only; 4 passages (the PA3.0 dependency line, its provenance sentence, the corollary sentence, the calculus contract) compared with 0 sources, because they carry no locator and the one source with locators, Sanders–Verhulst–Murdock (2007), 2 of 2 locators, could not be read; contents not compared again (the change adds, removes and reorders no layer).

Research link: First-order periodic averaging as in Sanders, Verhulst and Murdock (2007), §2.8, cited for Layer 3; the README and the description give as its use the fast-oscillation reductions of Gaffney, Dalwadi, Moreau, Ishimoto and Walker (2022) and Walker, Ishimoto, Gaffney, Moreau and Dalwadi (2022). Rests on the README; no source was read.

## Not verifiable

- Sanders, Verhulst and Murdock (2007), Theorem 2.8.1 (pp. 31–32) and Lemma 2.8.4 (pp. 34–35), and the README's sentences on the choice of primitive: the README's link is not accepted as an author's own page and the publisher's copy is paywalled. The seeded sample falls in the changed passages only at PA3.0 and PA3.1, which were checked by computation, not against the text.
- The description's sentence that topic metadata validation passes on 809 roadmaps: not rerun.

## Source issues

- none

## For the human reviewers

- **Scope.** Only Layer 3 carries source locators (one textbook, README lines 121–129); PA3.0 now states that it is the roadmap's own abstraction, not a quoted theorem. The other two references are physics papers given as motivation.
- **Not tested.** The text and contents of Sanders–Verhulst–Murdock (2007) could not be read, so its two locators, the sentences on the choice of primitive (lines 124–126), the wording and the arrangement were not compared with it.
- **Licence.** The References section links a full PDF of the Springer textbook as "Author-hosted text" on a university page; whether that page is an author's own, and whether a roadmap should link it, was not settled.
- **Licence.** The description states that the drafts were prepared with an AI assistant and reviewed by the author; `Suggested.lean` was not compared with any public formalisation of averaging.
