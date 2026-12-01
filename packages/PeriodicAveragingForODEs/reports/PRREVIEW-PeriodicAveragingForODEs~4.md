# Review of PeriodicAveragingForODEs (pull request #3395 at 88dfd05)

**Verdict:** accepted

**Summary.** Accepted: the change routes PA2.2 through the nonlinear Carathéodory theorem of DiracScatteringAndNonlinearFourierTransform §1.7 instead of planning its own step-gluing construction, and the specialization (the whole line, constant modulus L, constant majorant M) was checked against that section as it stands on main and holds; the pinned Tau Ceti has only the linear Carathéodory theorem, as the README says. There are two small corrections and three format notes, none blocking. For the human reviewers: the textbook behind Layer 3 still could not be read, and that now includes the new sentences on the choice of primitive.

## C01 — The description does not say that the roadmap now has a roadmap supplier

The description says the supplier contracts "distinguish existing Mathlib/Tau Ceti APIs from the new targets", and lists "global nonautonomous trajectories" among what the roadmap supplies. At this head PA2.2 no longer constructs those trajectories: it specializes DiracScatteringAndNonlinearFourierTransform §1.7 (README lines 88–99 and the contract at lines 235–246), and FlowMatching §1.1 is named as the owner of the finite-interval flow (lines 248–251). A reader of the description would not learn that the roadmap now depends on another roadmap. A sentence that would be right: "Global nonautonomous solutions are obtained by specializing the nonlinear Carathéodory theorem of DiracScatteringAndNonlinearFourierTransform §1.7; PA2.2 owns only the bounded-field specialization, the pointwise derivative and the displacement estimate."

## C02 — The Mathlib ODE contract still lists the local Picard–Lindelöf theorem as a supplier, which no target now uses

In "From Mathlib ODEs" (lines 274–275), `IsPicardLindelof.exists_eq_forall_mem_Icc_hasDerivWithinAt` is said to supply local nonautonomous solutions. That was the input of the gluing construction PA2.2 has given up; the summary paragraph was updated accordingly (it no longer names Picard–Lindelöf) but this contract was not, so the two disagree about what is consumed. Drop the clause, or say that existence now comes from the Carathéodory supplier and only the uniqueness and Grönwall comparison lemmas are consumed from this file.

## N01 — `Suggested.lean` is still not in the house form

It opens with `module` and five `public import Mathlib.<submodule>` lines where the single line `import Mathlib` is expected; its namespace is `PeriodicAveraging` rather than `TauCetiRoadmap.PeriodicAveragingForODEs`; the module docstring calls the file illustrative interfaces. The docstring's sentence on the averaged trajectory now names `flowOfLipschitz` correctly.

## N02 — The items other than PA2.2 carry no dependency lines

The theorem names are now matched to PA1.2–PA4.3 (lines 229–233), and PA2.2 names its supplier in its own text. The other items still have no `*Needs:*` lines.

## N03 — The Mathlib ODE contract still links three open Mathlib pull requests and says "when available"

Lines 283–288. The links and "Adopt the Mathlib interfaces when available" will date; the sentence on `IsIntegralCurve` and `IsIntegralCurveOn` carries the contract alone.

## Previous findings

The previous report had no findings and no small corrections; its three format notes are accounted for.

- N01 — partly repaired: "The averaged trajectory uses the existing Tau Ceti `flowOfLipschitz` API."; imports, namespace and the rest of the module docstring unchanged (N01).
- N02 — partly repaired: "The main theorem interfaces are `primitive_periodic` and `centeredPrimitive_antiperiodic` for PA1.2–PA1.3 … and `reconstruction_bound` for PA4.3."; dependency lines still absent (N02).
- N03 — not repaired: "Related proposed Mathlib developments are [globally Lipschitz flows] … Adopt the Mathlib interfaces when available." (N03).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| PA2.2 as a specialization of DiracScattering §1.7 (`I=ℝ`, `L(t)=L`, `m(t)=M`) | hypotheses of §1.7; `f=sin t` on ℝ; `f=cos x`; constant field `f≡v`; `M<0`; non-complete E | Continuous sections are strongly measurable; L, M locally integrable. `sin t`: `Y=x₀+1−cos t`, §1.7 bound `|t|`, displacement `|cos s−cos t|≤|t−s|`. `cos x`: §1.7 gives `|t|e^{|t|}`, PA2.2 gives `|t|`, so the estimate is PA2.2's own. `f≡v`: equality `‖v‖|t−s|`. `M<0`: vacuous. Elaborated type keeps `[CompleteSpace E]`. | sound |
| `exists_global_timeDependent`, uniqueness clause | y with `HasDerivAt` everywhere | y is continuous, `s↦f(s,y(s))` continuous, so y satisfies the integral equation and §1.7's uniqueness among continuous solutions applies. | sound |
| FlowMatching §1.1 comparison (lines 248–251) | restriction of the PA2.2 solution to `[a,b]` | It is an integral curve on `[a,b]` from `x(a)`; §1.1's uniqueness gives `x(t)=φ t (x(a))`. §1.1's hypotheses (continuous in time, K-Lipschitz on `[a,b]`) are implied. | sound |
| PA3 source paragraph, zero-at-origin choice (lines 111–114) | consistency with PA3.1 only | A primitive of `f−f̄` vanishing at 0, integrated over at most one period, has state Lipschitz constant `2PL`, matching `‖DₓU‖≤2PL`. The attribution to the lemma was not checked. | consistent; source not read |

The rows for the untouched statements stand as in the previous review, of `a53085c`.

- Source locators checked against the text: 0; the one source with locators could not be read (Not verifiable).
- Library declarations and files opened at the pin: Tau Ceti `Analysis/ODE/Caratheodory.lean` (linear equation only: `exists_continuousOn_eq_forall_mem_Icc_eq_picard` line 196, `eqOn_of_forall_mem_Icc_eq_picard` line 219), `Analysis/ODE/UniformTime.lean` line 50 (autonomous, local), `MeasureTheory/Function/StronglyMeasurable/Caratheodory.lean` line 41. None states the nonlinear theorem, so PA2.2 duplicates nothing at the pin.
- Cross-roadmap citations resolved on main: DiracScatteringAndNonlinearFourierTransform §1.7 (README line 340, heading and anchor as linked) and FlowMatching §1.1 (README line 78); PlanarDeformingSwimmers at its open head cites PA2.2 for nonautonomous bounded globally Lipschitz solutions, which PA2.2 still states.
- Dependency check output: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line for this roadmap. DiracScatteringAndNonlinearFourierTransform is on main and earlier in the merge order; FlowMatching is on main.
- Elaboration: `Suggested.lean` elaborates against the pins with `sorry` the only warning (six declarations, lines 49, 61, 71, 88, 99, 133). The elaborated type of `exists_global_timeDependent` was compared with PA2.2: unchanged, completeness in scope.
- One-tactic probes: not rerun; the diff changes no statement, only one docstring and one line of the module docstring.
- Automatic checks: three failed, all about the import lines of `Suggested.lean`, all real, reported as N01.
- Pull request text read against the head: "six explicitly admitted targets" and "Only this roadmap directory is changed" agree with the head; the new supplier is unstated (C01).

Overlap check: read PlanarOrientationDynamics, PlanarDeformingSwimmers, FlowMatching (scope and §1.1), and DiracScatteringAndNonlinearFourierTransform §1.7; nonlinear Carathéodory existence and uniqueness is owned by DiracScatteringAndNonlinearFourierTransform and the finite-interval flow of a time-continuous Lipschitz field by FlowMatching, both now cited and neither restated here; the flow of a globally Lipschitz autonomous field is Tau Ceti's; means, centered primitives, the corrector and the averaging bounds are owned here; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, because the one source with locators, Sanders–Verhulst–Murdock (2007), 2 of 2 locators, could not be read; the new supplier paragraphs were set beside DiracScatteringAndNonlinearFourierTransform §1.7 and FlowMatching §1.1 and share no run of wording; contents not compared (the change adds, removes or reorders no layer).

Research link: First-order periodic averaging as in Sanders, Verhulst and Murdock (2007), §2.8, cited for Layer 3; the README and the description give as its use the fast-oscillation reductions of Gaffney, Dalwadi, Moreau, Ishimoto and Walker (2022) and Walker, Ishimoto, Gaffney, Moreau and Dalwadi (2022). Rests on the README; no source was read.

## Not verifiable

- Sanders, Verhulst and Murdock (2007), Theorem 2.8.1 (pp. 31–32) and Lemma 2.8.4 (pp. 34–35), and the sentences added at this head: that the lemma's Lipschitz bound is for the primitive with vanishing integration constant, and that the centered choice is discussed after the lemma on p. 35. The README's link is not accepted as an author's own page and the publisher's copy is paywalled; a request for the text is recorded.
- The two Physical Review Fluids papers: motivation only, not opened.
- The description's sentence that topic metadata validation passes on 809 roadmaps: not rerun.

## Source issues

- none

## For the human reviewers

- **Scope.** Only Layer 3 carries source locators (one textbook, README lines 109–117); the other two references are physics papers given as motivation. The explicit constants are the author's own and were recomputed in the earlier reviews.
- **Not tested.** The text and contents of Sanders–Verhulst–Murdock (2007) could not be read, so its two locators, the new sentences on the choice of primitive (lines 112–114), the wording and the arrangement were not compared with it.
- **Licence.** README line 310 links a full PDF of the Springer textbook as "Author-hosted text" on a university page; whether that page is an author's own, and whether a roadmap should link it, was not settled.
- **Licence.** The description states that the drafts were prepared with an AI assistant and reviewed by the author; `Suggested.lean` was not compared with any public formalisation of averaging.
