# Review of HadamardProductsAndDFiniteSeries (pull request #4334 at cc4ad1f)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 9 lines changed since `8d5c75a`, all in the derivative step of the proof route of 3.1. The new step is correct: `g′` is a root of the nonzero linear polynomial `P_Y(X, g) · Y + P_X(X, g)` with algebraic coefficients, which also covers the case where `P_Y(X, g)` is not a unit; this repairs the one small correction of the previous review. There are no findings, no small corrections and no format notes. Left for a human, as before: the locators into Stanley's two volumes, Lando, Melczer and Kauers–Paule are not checked against the text.

## Previous findings

- The previous report (of `8d5c75a`) had no finding (no R01).
- C01 — repaired: "`P_Y(X, g)` need not be a unit of `K⟦X⟧`, so the inverse item does not apply; instead `g′` is a root of the nonzero linear polynomial `P_Y(X, g) · Y + P_X(X, g)`, whose coefficients are algebraic".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1 derivative, route as changed | `g = X√(1+X)` over `ℚ`, `P = Y² − X² − X³` (non-unit `P_Y`); Catalan `C`, `P = XY² − Y + 1` (unit `P_Y`) | `P_Y(X,g) = 2g`, constant term `0`; `2g·g′ = 2X + 3X² = −P_X`. Catalan: `(2XC − 1)C′ = −1 − 2X − 5X² − … = −C²` | linear polynomial nonzero, `g′` a root; sign correct | none |
| 3.1 derivative, non-vanishing of `P_Y(X, g)` | `P` of least `Y`-degree `d`; `d = 1`; characteristic `p` control `P = Yᵖ − h` | `d ≥ 1` since a nonzero element of `K[X]` does not vanish; `P_Y` has degree `d − 1` and leading coefficient `d·p_d ≠ 0` in characteristic `0`; `d = 1`: `P_Y = p₁ ≠ 0`; in characteristic `p` `P_Y = 0`, excluded by `CharZero` | hypothesis used and present in the Lean statement (`[CharZero K]`) | none |
| 3.1 derivative, passage to `K[X]` | Mathlib `IsAlgebraic.restrictScalars` with `R = K[X]`, `S` the algebraic series, `A = K⟦X⟧` | needs `Algebra.IsAlgebraic K[X] S`, which holds for `Subalgebra.algebraicClosure K[X] K⟦X⟧`; coefficients `P_Y(X,g)`, `P_X(X,g)` are polynomials in `X` and `g`, so in `S` | applies as cited | none |
| 6.2 (cites the changed step) | "as in the derivative item of 3.1, `P_Y(X, f) ≠ 0`" | uses only the non-vanishing, which the changed text keeps unchanged | consistent | none |

The rows for the untouched statements stand as in the previous review, of `8d5c75a`.

- Changed passages: one (README, proof route of 3.1, the derivative step); no statement, Check, locator, name, section number or supplier changed; `Suggested.lean` unchanged.
- Source locators checked against the text: 0 new (the changed passage adds none; the locators of the derivative item, into Stanley Vol. 2 and Kauers–Paule, remain unverifiable).
- Library declarations opened at the pin: Mathlib `IsAlgebraic.restrictScalars` and `IsAlgebraic.restrictScalars_of_isIntegral` (`Mathlib/RingTheory/Algebraic/Integral.lean`).
- Cross-roadmap citations: none in the changed passage.
- Automatic checks at this head: all pass. Dependency check: `depcheck: 48 roadmaps, 208 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HadamardProductsAndDFiniteSeries/Suggested.lean`: 27 `sorry` warnings, no error; single `import Mathlib` and three Tau Ceti modules; no `set_option`.
- Pull request text against this head: the title and description do not describe the changed step; the counts (51 theorems, 27 admitted, 24 proved, six layers) still hold. Nothing to correct.

Overlap check: read HypergeometricTermsAndCreativeTelescoping, FormalLagrangeInversion, SymbolicMethodAndCombinatorialClasses, DiophantineApproximationAndTranscendencePartII, ExponentialFormulaAndLabelledStructures, AnalyticCombinatoricsSingularityAnalysis (scopes as read in the previous review; the change touches no owned object); one shared object as before: the equivalence of D-finiteness with a polynomial recurrence, an API item of DiophantineApproximationAndTranscendence §5.1 for a subfield of `ℂ`, owned here (5.1) in general, the difference stated in the scope section. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 1 passage (the derivative step of 3.1) compared with 1 source (FS, Appendix B.4, pp. 748–749, which has no such argument), none shared; the texts of EC2 and KP cited at the derivative item could not be read; largest share EC2, 32 of 56 locators; arrangement not compared again (no layer added, removed or reordered).

Research link: the closure theorems are those of holonomic function theory as Flajolet–Sedgewick 2009 (Theorem B.2, p. 749, crediting Stanley and Lipshitz) and Stanley 2024 (Ch. 6) state them; DiophantineApproximationAndTranscendence §5.1 uses the same D-finite series for Siegel's E- and G-functions. Rests on the README's overview and on FS.

## Not verifiable

- EC2 (Stanley, Volume 2, 2nd ed., 2024), 32 locators, among them (6.12), p. 183, at the derivative item: no legal copy found (publisher page only).
- EC1 (Stanley, Volume 1, 2nd ed., 2012), Proposition 4.2.5, p. 471: not read.
- Me (Melczer 2021), 9 locators; La (Lando 2003), 4 locators: not read.
- KP (Kauers–Paule 2011), Theorem 6.3, p. 124: paywalled, cited by locator alone.
- The author's lean-COMB repository named under "Prior formalization" was not opened.
- The description's account of Tau Ceti after the pin was not checked: the review reads the pinned commit only.

## Source issues

- none

## For the human reviewers

- **Not tested.** EC2 carries 32 of the README's 56 source locators; neither its text nor its contents page could be read, so wording and arrangement were compared with Flajolet–Sedgewick only.
- **Licence.** The README's "Prior formalization" section says the Layer 1, 2, 4 and 6 theorems are proved in the author's own `github.com/bjbraams/lean-COMB` (Apache-2.0); names such as `hadamard`, `hadamardBilin`, `IsRational.hadamard` agree. The repository was not opened.
- **Pin.** The description reports that Tau Ceti after the pin has the equivalence of 5.1 (`PowerSeries.isDFinite_iff_pRecursive`), the integration item of 5.2 and a file `DFinite/Algebraic.lean`; at the pin none exists. Whether those targets stay when the pin moves is yours.
