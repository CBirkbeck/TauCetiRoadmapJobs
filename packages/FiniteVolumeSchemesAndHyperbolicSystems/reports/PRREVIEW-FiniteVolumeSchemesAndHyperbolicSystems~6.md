# Review of FiniteVolumeSchemesAndHyperbolicSystems (pull request #3254 at 047ee06)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 26 lines changed since d4da6c6 finds both
changes correct and nothing new. The new hypothesis `u(0) = u₀` a.e. of the nonnegativity of the
Kuznetsov form (6.2) is needed and suffices, and its negative control was recomputed: the form is
`−1/2` without the hypothesis and `0` with it; the reworded negative control of 1.1 is true as it
now stands. There are no findings, no small corrections and no format notes. As before, no cited
source could be read legally, so every source locator is unverified; that and the declared prior
formalization are left to the human reviewers.

## Previous findings

- none to account for: the previous report, of `d4da6c6`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.2 `kuznetsovForm_nonneg` without `u 0 =ᵐ u₀` (the README's negative control, line 543) | `f = 0`, `T = 1`, `T' = 2`, `ε = ε₀ = 1/4`, `v = 0`, `u₀ = 1_[0,1]`, `u(0) = u₀ + 1_A`, `A` Bernstein in `[0, 1]` | Kružkov functional at `(s', x')`: `(∫u₀θ_ε(· − x'))·[θ_{ε₀}(1 − s') − θ_{ε₀}(s')] − (∫u₀θ_ε)θ_{ε₀}(1 − s') + 0`; form `−(∫₀^{1/4}θ_{ε₀})·∫u₀ = −1/2` | false without the hypothesis; the README's value is right | none |
| the same control: the other hypotheses | same data | entropy inequality: left side `∫|u₀ − k| φ(2, ·) = 0`; `∫⁻ 1_A = 0` (inner measure), so `L¹`-continuous on `[0, 1]`; outer measure of `A` is `1`, so `u 0` is not a.e. `u₀` | "every other hypothesis holds" is true | none |
| the same control: the term at `0` | `θ_{ε₀}(s') ≠ 0` and the support of `θ_ε(· − x')` meets `(0, 1)`; otherwise | integrand `(1 + 1_A)·ψ`, not a.e. measurable since `A ∩ J` is not, Bochner integral `0`; otherwise the integrand is a.e. `0` | junk or true value `0` in every case | none |
| 6.2 `kuznetsovForm_nonneg` with the hypothesis | same data with `u(0) = u₀`; `T ≤ 0`; `u(T)` replaced by `u₀ + 1_A` | third term `θ_{ε₀}(s')∫u₀θ_ε`, form `0`; `Ioo 0 T` empty, form `0`; term at `T` becomes junk `0`, form `(∫₀^{1/4}θ)·1 = 1/2 ≥ 0` | true; a non-measurable `u(T)` only drops a nonpositive term | none |
| the same, general argument for the term at `T` | integrand `g = |u(T) − k|φ(T)` a.e. measurable, `h_s` the same with a measurable slice `u(s)` | `|g − h_s| ≤ C|u(T) − u(s)|`, measurable with lower integral `→ 0`, so `h_s → g` in `L¹`; the cut-off limit is the form's term | route of the README holds | none |
| elaborated type of `kuznetsovForm_nonneg` against README 6.2 (lines 470–476) | `#check @` type | `… IsEntropySolution f u₀ T' u → IsL1ContinuousOn u (Icc 0 T) → u 0 =ᵐ[volume] u₀ → …`; README: entropy solution on `(0, T')`, `L¹`-continuous on `[0, T]`, `u(0) = u₀` a.e. | agree | none |
| 1.1 negative control, as reworded (line 139) | reconstruction of `v = 0`, and the same changed at `x = 0` to `1` | `eVariationOn`: `0 = gridTV v` and `2 ≠ 0`; `essVar`: `0` for both | true: the pointwise step fails for the changed representative, the `essVar` identity holds | none |

The rows for the untouched statements stand as in the previous review, of `d4da6c6`.

- Source locators checked against the text: 0 (none readable; the change adds or alters no locator). Of the seeded sample, 1.1 and 6.2 fall in the changed passages; neither changed sentence carries a locator.
- Library declarations opened at the pin: none new; the change names none. The junk value of a Bochner integral of a non-a.e.-measurable integrand and the lower-integral reading of `∫⁻` were used as Mathlib defines them.
- Consumers of the changed statement: none in the README; the routes of 6.3 use Kuznetsov's lemma (`kuznetsov`), whose statement is unchanged.
- Cross-roadmap citations resolved: the changed passages cite GeometricMeasureTheory §3.3 and HamiltonJacobiAndConservationLaws §§6.1–6.2, 6.4, on main, unchanged from the previous review.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `TauCetiRoadmap/FiniteVolumeSchemesAndHyperbolicSystems/Suggested.lean`: 43 `sorry` warnings, no error, no other warning; no file changed outside the folder.
- Pull request text read against this head: title and description still agree with it (suppliers on main, 43 `sorry`, six proved Checks, the five Tau Ceti imports); they state no hypothesis of 6.2, so the change alters nothing they describe.

Overlap check: read LaxEquivalenceAndFiniteDifferenceSchemes, CompressibleEulerEquationsPartII, EigenvalueApproximationAndAdaptiveFiniteElements, HamiltonJacobiAndConservationLaws, CompressibleEulerEquations, SymmetricHyperbolicSystems in the earlier reviews; the change adds no object and no citation; nothing shared. FiniteDifferenceStabilityAndMethodOfLines, close in vocabulary, was not read in this round, the change bearing on no object.

Source independence: changed passages only; 3 passages (the negative control of 1.1, the statement and remark of the nonnegativity bullet of 6.2, its negative control) compared with 0 sources, none of the cited texts being legally readable; largest share HR, 32 of 65 locators; contents not compared with HR (not readable), and the diff adds, removes or reorders no layer.

Research link: Layers 3–6 state the monotone-scheme theory of Crandall–Majda (1980) and Kuznetsov's estimates as in Holden–Risebro (2015); Layer 7 is Tadmor (2003); Layer 9 is the standard Riemann semigroup of Bressan (2000). The README's "Downstream consumers" names high-order, entropy-stable and Godunov-type schemes. Rests on the README.

## Not verifiable

- Every locator into [HR], [GR], [LV], [Ta], [HV], [Br], [CM] and [Kr], including [HR, (3.54)–(3.56), pp. 127–128, and Theorem 3.14, p. 128] beside the changed bullet of 6.2: no legal copy; the Springer DOI of [HR] resolves only to a paywalled page.
- The README's remark that the last display of [HR, Example 3.16] has `2√(Tδ)` for `4√(Tδ)`: the source was not read.
- The contents of the author's prior formalization (lean-NASC): the repository was not opened.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share, Holden–Risebro (HR, about half of the locators), and every other cited text could not be read; wording, arrangement and all locators are unchecked against them.
- Licence: `README.md` "Prior formalization" names the author's repository lean-NASC (Apache-2.0 by the README), from which three declaration names of `Suggested.lean` come; the repository was not opened.
- Scope: the subject is textbook numerical analysis of conservation laws with refereed sources (Crandall–Majda 1980, Tadmor 2003, Bressan 2000); nothing to flag beyond the unread texts.
