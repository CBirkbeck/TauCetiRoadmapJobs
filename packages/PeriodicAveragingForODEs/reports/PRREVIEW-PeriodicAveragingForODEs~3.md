# Review of PeriodicAveragingForODEs (pull request #3395 at a53085c)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, PA2.1 now using the existing `TauCeti.flowOfLipschitz` instead of planning a second flow, and the six small corrections are repaired as well. The statements the change touches (the strengthened PA2.2 theorem, the new reconstruction bound of PA4.3, the initial-mismatch hypotheses of PA4.1) were recomputed and hold. There are no small corrections and three format notes, none blocking. For the human reviewers: the textbook locators added to Layer 3 could not be checked, because the linked copy could not be confirmed as an author's own page.

## N01 — `Suggested.lean` is still not in the house form

It opens with `module` and five `public import Mathlib.<submodule>` lines where the single line `import Mathlib` is expected, followed by the two `TauCeti.*` modules; its namespace is `PeriodicAveraging` rather than `TauCetiRoadmap.PeriodicAveragingForODEs`; and the module docstring calls the file illustrative interfaces and says the averaged trajectory uses the global solution API, where the definition now uses `TauCeti.flowOfLipschitz`. Every declaration now has a docstring.

## N02 — The theorem names of the Lean file do not appear in the README, and the items carry no dependency lines

The paragraph that opens "Exact supplier contracts" (lines 221–224) now matches the six definitions to Q, U, f̄ and F̃, but the theorems (`primitive_periodic`, `averaging_bound`, `reconstruction_bound` and the others) are named nowhere in the README, so PA1.2, PA3.3 and PA4.3 cannot be matched to their formal statements by name. The items still have no `*Needs:*` lines.

## N03 — The Mathlib ODE contract links three open Mathlib pull requests and speaks of what to do "when available"

Lines 256–262 are now correct about the pin (they say these are not supplied declarations), but pull-request links and "adopt the Mathlib interfaces when available" will date. The sentence on `IsIntegralCurve` and `IsIntegralCurveOn` carries the contract alone.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| PA2.1, `averagedTrajectory` (now `TauCeti.flowOfLipschitz`) | f independent of τ; time 0 | `f̄=f`, orbit is the flow of f; at `t=0` value `x₀`; equals `ODE.globalSolution` by `flowOfLipschitz_apply` (`rfl`). | sound |
| PA2.2, `exists_global_timeDependent` (Banach, displacement, uniqueness added; `hM` dropped) | `f=sin t` on ℝ; `L=0`; `M<0`; zero space | `x=x₀+1−cos t`, `|x(t)−x(s)|≤|t−s|`, unique. `M<0`: `hb` unsatisfiable, vacuous. Zero space: `x=0`, `M≥0` forced. | sound |
| `hasDerivAt_centeredPrimitive` (proved, `hP` dropped) | `P≤0` | `mean=0`, centered primitive `∫₀ᵗh`, derivative `h t − 0`; proof term elaborates. | sound, marked sanity check |
| PA3.3, `averaging_bound` (`hM` dropped) | `f=sin τ`, `P=2π`, `M=1`, `L=0`; `M<0` | error `ε|cos α−cos(α+t/ε)|≤2ε≤4πε`. `M<0`: vacuous. | sound |
| PA4.1 (both `r→0` and `δ₀→0`) | `L>0`; `L=0`; example 5 | bound `2εPM+δ₀e^{Lt}+(4εPLM+r)(e^{Lt}−1)/L`; `L=0`: `2εPM+δ₀+rt`. Example 5: `f≡0`, `δ₀=1`, bound 1, error 1. | sound |
| PA4.3, `remove_fast_forcing` (proved) | every real ω | `(θ−G(α+ω·))'=F+ωg−ωg=F`; proof term elaborates. | sound, marked sanity check |
| PA4.3, `transformedField`, `reconstruction_bound` | `F≡0`, `g=cos`, `G=sin`; `F=sin τ`, `G=0`; G not centered | First: `θ=θ₀+sin(α+ωt)−sin α`, `z+G` equal, error 0. Second: error `|cos α−cos(α+ωt)|/ω≤2/ω≤4π/ω`. Uncentered G: F̃ still periodic, bounds M, L. | sound |
| Layer 5, example 5 | as stated | residual `‖0−0‖=0`; `‖xε−z‖=1` for all t. | sound |

The rows for the untouched statements stand as in the previous review, of `adf2a3b`.

- Source locators checked against the text: 0 of the 2 added (Theorem 2.8.1, Lemma 2.8.4); see Not verifiable.
- Library declarations opened at the pin: 11 (Tau Ceti `Dynamics/Flow/OfLipschitz.lean` lines 59, 67, 72, 96, 106, 171; `Dynamics/Flow/TimeDependent.lean` lines 50, 78, 184; `Analysis/ODE/GlobalSolution.lean` line 304; Mathlib `Analysis/ODE/Basic.lean` lines 44, 54).
- Cross-roadmap citations resolved: PlanarOrientationDynamics at its open head now cites `TauCeti.flowOfLipschitz` directly (its PO1.2 and Tau Ceti contract) and PA1, PA3.3, PA4.1–PA4.3; PlanarDeformingSwimmers cites PA1.2, PA1.3, PA2.2, PA3, PA4; all exist at this head.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates against the pins with `sorry` the only warning (six declarations, lines 49, 61, 71, 87, 98, 132). Elaborated types of all sixteen declarations compared with the README: the definitions other than `averagedTrajectory` drop `[CompleteSpace E]`, which they do not need; nothing else is lost.
- One-tactic probes: not rerun; the two statements that closed in the previous review are now proved and marked as sanity checks, and the two changed sorried statements (PA2.2, the reconstruction bound) were judged by reading to need the roadmap's own work.
- Automatic checks: three failed, all about the import lines of `Suggested.lean`, all real, reported as N01.
- Pull request text read against the head: "six explicitly admitted targets" and "only this roadmap directory is changed" agree with the head; nothing outside the folder is changed.

Overlap check: read PlanarOrientationDynamics, PlanarDeformingSwimmers, LyapunovStabilityOfODEs (scope, as in the previous review); the flow of a globally Lipschitz field is owned by Tau Ceti and now cited as such by both this roadmap and PlanarOrientationDynamics; means, centered primitives, the corrector and the averaging bounds are owned here; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, because the one source with locators, Sanders–Verhulst–Murdock (2007), 2 of 2 locators, could not be read; contents not compared (the change adds, removes or reorders no layer).

Research link: First-order periodic averaging as in Sanders, Verhulst and Murdock (2007), §2.8, now cited for Layer 3; the README and the description give as its use the fast-oscillation reductions of Gaffney, Dalwadi, Moreau, Ishimoto and Walker (2022) and Walker, Ishimoto, Gaffney, Moreau and Dalwadi (2022). Rests on the README; no source was read.

## Previous findings

- R01 — repaired: "Use the existing `TauCeti.flowOfLipschitz` of the averaged field as its native `Flow ℝ E` … PA2.1 owns the averaged field and its bounds and derivative formula, not a second generic flow".
- C01 — repaired: "The existing `TauCeti.timeDependentFlow` covers globally Lipschitz suspended fields `(t,x)↦(1,f(t,x))`; the theorem here needs only continuity in time."
- C02 — repaired: both statements are proved and marked "Sanity check"; `reconstruction_bound` states the PA4.3 bound.
- C03 — repaired: `hP` and both `hM` are dropped; PA2.2 loses `[FiniteDimensional ℝ E]` and gains the displacement bound and uniqueness.
- C04 — repaired: "For averaging assume ω>0 and set `F̃(τ,x)=F(τ,x+G(τ))` … Let z solve `z'=mean P (fun τ => F̃(τ,z))`, with `z(0)=theta(0)-G(α)`."
- C05 — repaired: Layer 3 cites "Sanders–Verhulst–Murdock §2.8, Theorem 2.8.1 (pp.31–32) … Lemma 2.8.4, equations (2.8.10)–(2.8.11) (pp.34–35)"; the locators could not be checked (Not verifiable).
- C06 — repaired: "These are design references, not declarations supplied by the pin."; the links remain (N03).
- N01 — partly repaired: every declaration has a docstring; imports, namespace and module docstring unchanged (N01).
- N02 — partly repaired: the definitions are matched to Q, U, f̄, F̃ and "PO1" is gone; theorem names and dependency lines are still absent (N02).

## Not verifiable

- Sanders, Verhulst and Murdock (2007), Theorem 2.8.1 (pp. 31–32) and Lemma 2.8.4 (pp. 34–35): the README's link could not be confirmed as an author's own page and the publisher's copy is paywalled, so neither locator was compared with the text; a request for the text is recorded.
- The two Physical Review Fluids papers: motivation only, not opened.
- The description's sentence that topic metadata validation passes on 809 roadmaps: not rerun.

## Source issues

- none

## For the human reviewers

- **Scope.** Only Layer 3 carries source locators (one textbook, README lines 108–113); the other two references are physics papers given as motivation. The explicit constants are the author's own and were recomputed in the two reviews.
- **Not tested.** The text and contents of Sanders–Verhulst–Murdock (2007) could not be read, so its two locators, the wording and the arrangement were not compared with it.
- **Licence.** README line 283 links a full PDF of the Springer textbook as "Author-hosted text" on a university page; whether that page is an author's own, and whether a roadmap should link it, was not settled.
- **Licence.** The description states that the drafts were prepared with an AI assistant and reviewed by the author; `Suggested.lean` was not compared with any public formalisation of averaging.
