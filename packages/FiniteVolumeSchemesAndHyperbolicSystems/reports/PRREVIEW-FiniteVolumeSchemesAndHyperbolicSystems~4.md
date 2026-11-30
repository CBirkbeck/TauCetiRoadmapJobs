# Review of FiniteVolumeSchemesAndHyperbolicSystems (pull request #3254 at d15933c)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 5 lines changed since df5b3b7 finds the one
earlier format note repaired and nothing new. The change rewrites one sentence of commentary in 6.3
on why the `√Δx` rate needs a locally Lipschitz numerical flux; the sentence is true as it now
stands and no statement changed. There are no findings, no small corrections and no format notes.
As before, no cited source could be read legally, so every source locator is unverified; that and
the declared prior formalization are left to the human reviewers.

## Previous findings

- N01 — repaired: 6.3 (`README.md` lines 512–514) now reads "the entropy inequalities then need not
  be meaningful for a function with values outside `[m, M]` and no longer determine `u` (in Lean an
  integral of a non-measurable integrand is `0`)".

The previous report had no finding and no small correction.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 monotone rate, the statement the changed sentence comments on (`exists_lintegral_schemeApprox_sub_le_sqrt`) | upwind scheme, `f(u) = u`, `μ = 1/2`, `u₀` the indicator of `[0, 1]`, `T = 1`, `Δx = 10⁻²`, `2.5·10⁻³` | `L¹` errors `0.11270`, `0.05640`; error/`√Δx` = `1.1270`, `1.1280`; predicted `2√(2/π)·√(Δx(1−μ)T)` = `1.1284√Δx` | true, with `C ≈ 1.13`; the exponent `1/2` is attained | none |
| 6.3 changed sentence (why `F` locally Lipschitz) | `F` an indicator of a non-measurable set off `[0, 1]`, as in the earlier counterexample; Bochner integral of a non-measurable integrand | such an `F` is not locally Lipschitz, so excluded by the hypothesis; the integral is `0` by definition, so the inequality holds emptily for such `k` | the sentence is true | none |

The rows for the untouched statements stand as in the previous review, of `df5b3b7`.

- Source locators checked against the text: 0 (none readable; the change adds or alters no locator).
- Library declarations opened at the pin: none new; the change names none.
- Cross-roadmap citations resolved: the changed passage cites HamiltonJacobiAndConservationLaws §6.2 (uniqueness and maximum principle), on main, unchanged from the previous review.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `TauCetiRoadmap/FiniteVolumeSchemesAndHyperbolicSystems/Suggested.lean`: 43 `sorry` warnings and nothing else; the file is unchanged since `df5b3b7`; no file changed outside the folder.
- Pull request text read against this head: title and description still agree with it (suppliers on main, 43 `sorry`, six proved Checks, the five Tau Ceti imports); the change touches nothing they describe.

Overlap check: read LaxEquivalenceAndFiniteDifferenceSchemes, CompressibleEulerEquationsPartII, EigenvalueApproximationAndAdaptiveFiniteElements, HamiltonJacobiAndConservationLaws, CompressibleEulerEquations, SymmetricHyperbolicSystems in the earlier reviews; the change adds no object and no citation; nothing shared. The overlap list now also names FiniteDifferenceStabilityAndMethodOfLines as close in vocabulary; its scope was not read in this round, the change bearing on no object.

Source independence: changed passages only; 1 passage (the rewritten sentence of 6.3) compared with 0 sources, none of the cited texts being legally readable; largest share HR, 32 of 65 locators; contents not compared with HR (not readable), and the diff adds, removes or reorders no layer.

Research link: Layers 3–6 state the monotone-scheme theory of Crandall–Majda (1980) and Kuznetsov's estimates as in Holden–Risebro (2015); Layer 7 is Tadmor (2003); Layer 9 is the standard Riemann semigroup of Bressan (2000). The README's "Downstream consumers" names high-order, entropy-stable and Godunov-type schemes. Rests on the README.

## Not verifiable

- Every locator into [HR], [GR], [LV], [Ta], [HV], [Br], [CM] and [Kr], including [HR, Example 3.17, pp. 134–139, and (3.72), p. 139] beside the changed sentence: no legal copy; the Springer DOI of [HR] resolves only to a paywalled page, and no cached text restates its numbering.
- The README's remark that the last display of [HR, Example 3.16] has `2√(Tδ)` for `4√(Tδ)`: the source was not read.
- The contents of the author's prior formalization (lean-NASC): the repository was not opened.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share, Holden–Risebro (HR, about half of the locators), and every other cited text could not be read; wording, arrangement and all locators are unchecked against them.
- Licence: `README.md` "Prior formalization" names the author's repository lean-NASC (Apache-2.0 by the README), from which three declaration names of `Suggested.lean` come; the repository was not opened.
- Scope: the subject is textbook numerical analysis of conservation laws with refereed sources (Crandall–Majda 1980, Tadmor 2003, Bressan 2000); nothing to flag beyond the unread texts.
