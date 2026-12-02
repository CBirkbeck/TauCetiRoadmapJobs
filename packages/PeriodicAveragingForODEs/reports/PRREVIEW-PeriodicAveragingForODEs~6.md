# Review of PeriodicAveragingForODEs (pull request #3395 at ffc20f5)

**Verdict:** accepted

**Summary.** Accepted: the new bounded-corrector comparison PA3.0 is true as stated in the README and in `Suggested.lean` (the residual `ε(LK+JM)` and the bound were recomputed, including at L=0), its nonperiodic Check is correct, and with the PA3.1 bounds K=2PM, J=2PL it reproduces the constant of PA3.3 exactly. There are three small corrections (what "corollary" covers, a Mathlib lemma that already gives the joint derivative, a redundant hypothesis) and three format notes, none blocking. For the human reviewers, the textbook behind Layer 3 still could not be read.

## C01 — PA3.0 as stated gives only the second bound of PA3.3, so "making PA3.3 a corollary" says more than it delivers

In PA3.0, line 157. PA3.0 concludes `ε(K + (LK+JM)·H·exp(LH))`; with K=2PM and J=2PL this is `ε(2PM + 4PLM·H·exp(LH))`, the second line of PA3.3. The first line of PA3.3, `2εPM + gronwallBound 0 L (4εPLM) t`, is strictly sharper (at ε=P=M=L=H=t=1: 2+4(e−1) ≈ 8.87 against 2+4e ≈ 12.87), and the variant with initial mismatch δ₀ is not covered either, since PA3.0 assumes equal initial values. An implementer who proves only the PA3.0 statement cannot derive those two from it.

Either write "making the second bound of PA3.3 a corollary", or state PA3.0 with the `gronwallBound 0 L (ε(LK+JM)) t` form and an initial mismatch, from which all of PA3.3 follows.

## C02 — The step from continuous partial derivatives to the joint derivative is in the pinned Mathlib, and PA3.0 needs it before PA3.1

The chain rule in PA3.0 is applied to an arbitrary U with continuous partial derivatives, but the README assigns the joint-differentiability step to PA3.1 (line 178, and lines 334–336 of the Mathlib calculus contract), which comes later and treats only the periodic primitive. The pinned Mathlib already has it: `hasStrictFDerivAt_uncurry_coprod` in `Mathlib/Analysis/Calculus/FDeriv/Partial.lean` (line 62) gives strict differentiability of the uncurried map from partial derivatives that exist near a point and are continuous there.

Name that declaration in the Mathlib calculus contract and in the dependency line of PA3.0; PA3.1 then only checks its hypotheses for the periodic primitive.

## C03 — `bounded_corrector_bound` assumes continuity of U, which its other hypotheses imply

In `Suggested.lean`, hypothesis `hU` (line 102). U has both partial derivatives everywhere, and they are jointly continuous (`f − F` by `hf` and `hFL`, `DU` by `hDU`), so U is differentiable and hence continuous by the lemma named in C02. The README does not list this hypothesis. Dropping `hU` makes the Lean statement match the prose; keeping it is harmless.

## N01 — `Suggested.lean` is still not in the house form

It opens with `module` and five `public import Mathlib.<submodule>` lines where the single line `import Mathlib` is expected; its namespace is `PeriodicAveraging` rather than `TauCetiRoadmap.PeriodicAveragingForODEs`; the module docstring calls the file illustrative interfaces.

## N02 — The Mathlib ODE contract still links three open Mathlib pull requests

Lines 349–354. The links and "Follow the resulting Mathlib interfaces as these proposals evolve" will date; the sentence on `IsIntegralCurve` and `IsIntegralCurveOn` carries the contract alone.

## N03 — PA3.0 has no locator and does not say whose statement it is

The Layer 3 source paragraph covers the periodic theorem; a reader cannot tell whether PA3.0 is taken from the textbook or is the roadmap's own abstraction of that proof. One clause saying which (with a locator if a source states it) would settle it.

## Previous findings

The previous report had no findings; its three format notes are accounted for.

- N01 — not repaired: imports, namespace and module docstring unchanged (N01).
- N02 — repaired: every item PA1.1–PA4.3 now opens with its own dependency line, for example "*Needs (PA3.3):* PA3.0–PA3.2."
- N03 — partly repaired: "Adopt … when available" became "Follow the resulting Mathlib interfaces as these proposals evolve"; the three pull-request links remain (N02).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| PA3.0, README lines 133–157 | y=z+εU(t/ε,z); L=0; L>0; U(0,·)=0 dropped | y'=f(t/ε,z)+εDU·F(z); residual ≤ εLK+εJM; y(0)=z(0). L=0: εJM·t. L>0: ε(LK+JM)(e^{Lt}−1)/L ≤ ε(LK+JM)·H·e^{LH}. Without U(0,·)=0, y(0)≠x(0). | true |
| `bounded_corrector_bound` (Lean) | elaborated type against README; binders; one-tactic probe | Same hypotheses and constant; L,M,K,J in ℝ≥0; `[CompleteSpace E]` present, no `FiniteDimensional`; extra `hU` (C03). `simp` leaves goals. | agrees; C03 |
| Check of PA3.0, lines 166–170 | f=sin τ+sin(√2τ), F=0, phase α | U=1−cos τ+(1−cos√2τ)/√2; Uα=cos α−cos(α+τ)+(cos√2α−cos√2(α+τ))/√2, sup norm ≤ 2+2/√2=2+√2; xε(t)−xε(0)=εU(t/ε). | true, tests nonperiodicity |
| PA3.3 from PA3.0 with PA3.1 data | K=2PM, J=2PL, F=f̄ | LK+JM=2PLM+2PLM=4PLM; bound ε(2PM+4PLM·H·e^{LH}) equals PA3.3 line 2; line 1 at all parameters 1: 8.87 < 12.87. | line 2 only (C01) |
| Almost-periodic paragraph, lines 159–164 | mean-zero almost-periodic f with unbounded primitive | Σ 2⁻ᵏ sin(4⁻ᵏτ) has primitive Σ 2ᵏ(1−cos 4⁻ᵏτ), unbounded; so boundedness of U is a genuine extra hypothesis, as the text says. | true |
| Dependency lines added (PA1.1–PA4.3) | each against its item's route | No item cites a later one; PA3.0 needs the joint-derivative step assigned to PA3.1, which Mathlib supplies (C02). | sound; C02 |

The rows for the untouched statements stand as in the previous review, of `be60b2a`.

- Source locators checked against the text: 0; the changed passages carry none, and the one source with locators could not be read (Not verifiable).
- Library declarations opened at the pin: Mathlib `Analysis/ODE/Gronwall.lean` lines 43 (`gronwallBound`), 162, 188; `Analysis/Calculus/FDeriv/Partial.lean` line 62; Tau Ceti `Dynamics/Flow/OfLipschitz.lean` (`TauCeti.flowOfLipschitz`).
- Cross-roadmap citations resolved: DiracScatteringAndNonlinearFourierTransform §1.7 and FlowMatching §1.1, unchanged by the diff; none found missing.
- Dependency check output: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `Suggested.lean` elaborates against the pins with `sorry` the only warning (seven declarations, lines 49, 61, 71, 88, 98, 121, 155). Elaborated type of `bounded_corrector_bound` compared with PA3.0; nothing lost.
- Automatic checks: three failed, all about the import lines of `Suggested.lean`, all real, reported as N01. No file changed outside the folder.
- Pull request text read against the head: title and description agree, including "a bounded-corrector comparison theorem without periodicity", "seven explicitly admitted targets" and "Only this roadmap directory is changed".
- Ownership of the new object: no other roadmap, open or on main, and no pinned library file states a bounded-corrector comparison; PlanarOrientationDynamics and PlanarDeformingSwimmers cite this roadmap for it.

Overlap check: read PlanarOrientationDynamics, PlanarDeformingSwimmers, FlowMatching, and AlmostPeriodicityAndBohrSets for the new almost-periodic paragraph; nonlinear Carathéodory existence stays with DiracScatteringAndNonlinearFourierTransform, finite-interval flows with FlowMatching, means of almost periodic functions with AlmostPeriodicityAndBohrSets (this roadmap assigns none); the bounded-corrector comparison is owned here only.

Source independence: changed passages only; 3 passages (PA3.0 statement, its route, its Check) compared with 0 sources, because they carry no locator and the one source with locators, Sanders–Verhulst–Murdock (2007), 2 of 2 locators, could not be read; contents not compared again (the change adds an item, no layer).

Research link: First-order periodic averaging as in Sanders, Verhulst and Murdock (2007), §2.8, cited for Layer 3; the README and the description give as its use the fast-oscillation reductions of Gaffney, Dalwadi, Moreau, Ishimoto and Walker (2022) and Walker, Ishimoto, Gaffney, Moreau and Dalwadi (2022). Rests on the README; no source was read.

## Not verifiable

- Sanders, Verhulst and Murdock (2007), Theorem 2.8.1 (pp. 31–32) and Lemma 2.8.4 (pp. 34–35), and the README's sentences on the choice of primitive: the README's link is not accepted as an author's own page and the publisher's copy is paywalled. The seeded sample targets could therefore be checked only by computation, not against the text.
- The two Physical Review Fluids papers: motivation only, not opened.
- The description's sentence that topic metadata validation passes on 809 roadmaps: not rerun.

## Source issues

- none

## For the human reviewers

- **Scope.** Only Layer 3 carries source locators (one textbook, README lines 121–129); the new PA3.0 has none and appears to be the author's own abstraction. The other two references are physics papers given as motivation.
- **Not tested.** The text and contents of Sanders–Verhulst–Murdock (2007) could not be read, so its two locators, the sentences on the choice of primitive (lines 124–126), the wording and the arrangement were not compared with it.
- **Licence.** README line 375 links a full PDF of the Springer textbook as "Author-hosted text" on a university page; whether that page is an author's own, and whether a roadmap should link it, was not settled.
- **Licence.** The description states that the drafts were prepared with an AI assistant and reviewed by the author; `Suggested.lean` was not compared with any public formalisation of averaging.
