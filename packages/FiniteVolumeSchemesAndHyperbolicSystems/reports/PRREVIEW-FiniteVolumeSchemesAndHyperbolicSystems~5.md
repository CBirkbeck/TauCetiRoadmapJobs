# Review of FiniteVolumeSchemesAndHyperbolicSystems (pull request #3254 at d4da6c6)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 2 lines changed since d15933c finds the
change correct and nothing new. The change parenthesizes the `L¹` integral on the right-hand side
of the flux-stability estimate of 6.1 in `Suggested.lean`; before it, the additive term
`t · min(TV u₀, TV v₀) · K` sat inside the integral over `ℝ`, so the bound was `∞` whenever that
term was positive, and the Lean statement now says what the README says. There are no findings, no
small corrections and no format notes. As before, no cited source could be read legally, so every
source locator is unverified; that and the declared prior formalization are left to the human
reviewers.

## Previous findings

- none to account for: the previous report, of `d15933c`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.1 stability in the flux (`lintegral_sub_le_of_flux`), as changed | `f(u) = u`, `g = 0`, `K = 1`, `M = 1`, `u₀ = v₀` the indicator of `[0, 1]`, `0 < t ≤ 1` | left: `‖u₀(· − t) − u₀‖₁ = 2t`; right: `0 + t · min(2, 2) · 1 = 2t` | true, with equality: the constant is sharp | none |
| the same, before the change (binder body of `∫⁻ x, …` extends over `+`) | same data, `t > 0` | right side was `∫⁻ x, (0 + 2t) = ∞`; left `2t` | held trivially; weaker than README 6.1 | repaired at this head |
| the same, junk values of `ℝ≥0∞` | `K = 0` with `essVar u₀ = essVar v₀ = ∞` (`∞ · 0 = 0`); `K > 0`, infinite variation | right side `‖u₀ − v₀‖₁` (then `f − g` is constant on `[−M, M]`, so this is the `L¹` contraction for one flux on the range of the data); right side `∞` | true in both | none |
| elaborated type against README 6.1 (lines 428–431) | `#check @` type of the declaration | `(∫⁻ x, ‖u₀ x − v₀ x‖ₑ) + ENNReal.ofReal t * min (essVar u₀) (essVar v₀) * ↑K`; README: `∫⁻ |u₀ − v₀| + t · min(essVar u₀, essVar v₀) · K` | agree | none |

The rows for the untouched statements stand as in the previous review, of `d15933c`.

- Source locators checked against the text: 0 (none readable; the change adds or alters no locator).
- Library declarations opened at the pin: none new; the change names none. The precedence of the `∫⁻ x, …` binder was confirmed from the elaborated type, not from memory.
- Other integrals of `Suggested.lean` read for the same slip (an additive term after a binder body): lines 60–61, 76–78, 178–179, 485–487, 517–518 and 910 are parenthesized or end with the integral; none has it.
- Cross-roadmap citations resolved: the route of the changed statement cites HamiltonJacobiAndConservationLaws §6.4, on main, unchanged from the previous review.
- Dependency check: `depcheck: 1 roadmaps, 0 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `TauCetiRoadmap/FiniteVolumeSchemesAndHyperbolicSystems/Suggested.lean`: 43 `sorry` warnings, no error, no other warning; no file changed outside the folder.
- Pull request text read against this head: title and description still agree with it (suppliers on main, 43 `sorry`, six proved Checks, the five Tau Ceti imports); the change alters nothing they describe.

Overlap check: read LaxEquivalenceAndFiniteDifferenceSchemes, CompressibleEulerEquationsPartII, EigenvalueApproximationAndAdaptiveFiniteElements, HamiltonJacobiAndConservationLaws, CompressibleEulerEquations, SymmetricHyperbolicSystems in the earlier reviews; the change adds no object and no citation; nothing shared. FiniteDifferenceStabilityAndMethodOfLines, close in vocabulary, was not read in this round, the change bearing on no object.

Source independence: changed passages only; 1 passage (the right-hand side of the Lean statement of 6.1, a formula) compared with 0 sources, none of the cited texts being legally readable; largest share HR, 32 of 65 locators; contents not compared with HR (not readable), and the diff adds, removes or reorders no layer.

Research link: Layers 3–6 state the monotone-scheme theory of Crandall–Majda (1980) and Kuznetsov's estimates as in Holden–Risebro (2015); Layer 7 is Tadmor (2003); Layer 9 is the standard Riemann semigroup of Bressan (2000). The README's "Downstream consumers" names high-order, entropy-stable and Godunov-type schemes. Rests on the README.

## Not verifiable

- Every locator into [HR], [GR], [LV], [Ta], [HV], [Br], [CM] and [Kr], including [HR, Theorem 2.14, (2.79), p. 86] at the changed statement: no legal copy; the Springer DOI of [HR] resolves only to a paywalled page.
- The README's remark that the last display of [HR, Example 3.16] has `2√(Tδ)` for `4√(Tδ)`: the source was not read.
- The contents of the author's prior formalization (lean-NASC): the repository was not opened.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share, Holden–Risebro (HR, about half of the locators), and every other cited text could not be read; wording, arrangement and all locators are unchecked against them.
- Licence: `README.md` "Prior formalization" names the author's repository lean-NASC (Apache-2.0 by the README), from which three declaration names of `Suggested.lean` come; the repository was not opened.
- Scope: the subject is textbook numerical analysis of conservation laws with refereed sources (Crandall–Majda 1980, Tadmor 2003, Bressan 2000); nothing to flag beyond the unread texts.
