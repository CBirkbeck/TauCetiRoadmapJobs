# Review of TameSzpiro (pull request #5539 at fc4ccf4)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 45 lines changed since `c879b4b`: the two small corrections and the format note of the previous review are all repaired, the new statement that the algorithmic Ogg exponent is exactly two at additive reduction when 2 and 3 are units was recomputed on all eight additive rows, and every library declaration the new text names was opened at the pin and says what the text uses. There is one format note, not blocking. The main source [H] still could not be read from a place the project accepts, so its standing, and that of [O], remain with the human reviewers.

## N01 — The step "so `c₄` is a unit" in §1.2 rests on a Mathlib declaration the supplier list does not name

In the route of §1.2, `IsTateTerminal.hasMultiplicativeReduction_iff` gives multiplicative reduction at `Iₙ`, `n > 0`; that `c₄` is then a unit is Mathlib's `WeierstrassCurve.hasMultiplicativeReduction_iff` (in `Mathlib.AlgebraicGeometry.EllipticCurve.Reduction`, for a minimal equation). The paragraph "From Mathlib" could name it beside `WeierstrassCurve.IsMinimal`.

## Previous findings

- C01 — repaired: "At Steps 1 and 2, `IsTateTerminal.addVal_Δ_eq` gives `d = n` for `Iₙ`, including `I₀` … On every additive row, `IsTateTerminal.dvd_c₄` gives `x ≥ 1`"; both are listed under "From Tau Ceti".
- C02 — repaired: "When 2 and 3 are units in `R`, prove that the exponent at additive reduction is exactly two … this follows from `d = d_s` and `d_s + 1 − m_s = 2` in §1.1."
- N01 — repaired: the module docstring now reads "This file states all three headline theorems using the pinned versions of Mathlib and Tau Ceti", naming §1.2, §2.2 and §3.1.

The previous review had no finding (R) to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.2: Ogg exponent exactly two at additive reduction, 2 and 3 units | eight additive rows, pin `componentCount`, symbol exponent `vΔ − m + 1` | II 2−1+1; III 3−2+1; IV 4−3+1; I₀* 6−5+1; Iₙ* (n+6)−(n+5)+1; IV* 8−7+1; III* 9−8+1; II* 10−9+1: all 2 | holds | none |
| §1.2: the pin gives 0, 1, at least 2 | `algorithmicOggExponent_eq_zero_iff`, `_eq_one_iff`, `two_le_…_iff` opened | good ⇔ 0; multiplicative ⇔ 1; additive ⇔ `2 ≤`; no hypothesis on 2, 3; `I 0` branch gives `vΔ = 0`, `I n` gives `n − n + 1 = 1` | as the README says | none |
| §1.2 route, Steps 1–2 | `addVal_Δ_eq` at `n = 0` and `n + 1`; `hasMultiplicativeReduction_iff` at `I (n+1)`, `I 0`, `II` | `addVal R W.Δ = n` for every `n`, `I₀` gives 0; multiplicative ⇔ `∃ n, s = I (n+1)`: true, false, false; then `v(c₄) = 0` by Mathlib's criterion | holds, without units 2, 3 | N01 |
| §1.2 route, additive rows `x ≥ 1` | `dvd_c₄` hypothesis `∀ n, s ≠ .I n` | applies to II, III, IV, `IStar n`, IV*, III*, II*; `c₄ = b₂² − 24b₄`, `ϖ ∣ b₂, b₄` | holds | none |
| §1.2 route, "At Steps 8–10 prove `x ≥ 3`" against §1.1 | rows IV*, III*, II*; short form with `v(a₆) = 4`, `v(a₄) = 3`, `v(a₆) = 5` | table: `x ≥ 3`, `x = 3`, `x ≥ 4`; `d = 8`: `2y = 8 ≤ 3x`; `d = 9`: `3x = 9`; `d = 10`: `2y = 10 < 3x` forces `x ≥ 4` | consistent | none |
| Module docstring of `Suggested.lean`: all three headlines stated | the six sorried theorems | §1.2 `reductionSymbol_eq_iff_tameValuationTest`, `min_addVal_eq_tameGcdOrder`; §2.2 `primitive_radical_pow_six_dvd`; §3.1 `tame_height_bound`; none named as unstatable | true | none |

The rows of the previous review for the untouched statements stand as in that review, of `c879b4b`.

No changed section cites another roadmap, so there is no new row for the table of supplier citations; the four citations of EllipticCurves (Summary; Scope: Layers 4, 4.5a, 8) are untouched.

- Library declarations opened at the pin for the changed text: 9, all present with the statements used: `WeierstrassCurve.IsTateTerminal.addVal_Δ_eq` and `IsTateTerminal.dvd_c₄` (`TateAlgorithm/Terminal.lean`); `IsTateTerminal.hasMultiplicativeReduction_iff` (`TateAlgorithm/Reduction/Type.lean`); `natCast_algorithmicOggExponent`, `algorithmicOggExponent_eq_zero_iff`, `algorithmicOggExponent_eq_one_iff`, `two_le_algorithmicOggExponent_iff` (`TateAlgorithm/Reduction/Curve.lean`); `ReductionSymbol.componentCount` (`Reduction/Symbol.lean`); Mathlib `WeierstrassCurve.hasMultiplicativeReduction_iff` (`AlgebraicGeometry/EllipticCurve/Reduction.lean`).
- Source locators: the change adds or alters none; the locators of §1.2 ([T], [S, IV §9, Steps 1–10], [DD, Theorem 1 and Proposition 2]) stand as before, and the sample falls on no changed locator.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else; no `set_option`, no sorry'd data; the diff changes only the module docstring, so the 18 signatures are those compared before.
- Automatic checks: all passed when rerun. Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Pull request text: title and description read against this head; no sentence is contradicted (the description's list of what `Suggested.lean` states still matches the six sorried theorems and the proved table checks).
- Overlap check: read RadicalPairs, ConsecutiveCubeLayers, ProductsOfSubspaces, EllipticCurves; `TauCeti.AbcConjecture` is used here and by RadicalPairs and owned by neither (Tau Ceti, recorded by EllipticCurves Layer 8); the implication from abc to modified Szpiro is owned by EllipticCurves Layer 8 and cited here, not restated; nothing else shared. The change adds no object.
- Source independence: changed passages only; 3 passages compared (the Ogg paragraph and the two route paragraphs of §1.2) with the pinned library's docstrings, the only texts they draw on, none shared; largest share [H], 11 of 22 locators; no layer added, removed or reordered, so the arrangement was not compared again, and [H]'s text and contents remain unread.
- Research link: the headline refines, by reduction type at primes at least 5, Oesterlé's implication from abc to the modified Szpiro conjecture (Oesterlé 1988, as cited in the pinned `Szpiro` module), using the tame classification as in Griffin–Ono–Tsai (2021, §2.1, read) and following Henriksson's 2026 preprint (README only).

## Not verifiable

- [H] Theorem 1, the tables of §§1–2 and (2)–(4): no copy at a place the project accepts (the Zenodo record's host is not classified, and its address names no author).
- [O] Theorem A: a PDF in a GitHub repository, host not classified.
- [T] pp. 33–52 and [S] Chapter IV §9: paywalled; cited by locator only.
- [AA], [CH], [SA]: not opened.

## Source issues

- none

## For the human reviewers

- Scope: the main source [H] (11 of 22 locators) is a single-author Zenodo preprint dated 12 December 2026, by the pull request's author, crediting an AI system for the main contributions to its proof; no refereed source states the headlines of §§2.2–3.1.
- Scope: [O] is an unrefereed preprint in a GitHub repository titled *The abc conjecture*; the README uses it only for an explicit constant, calls its bound "proposed", and takes abc as a hypothesis.
- Licence: the README says the author's own formalisation `ad-he-nx/szpiro-lean` (stated there as CC BY 4.0) uses the same arithmetic tests; `Suggested.lean` was not compared with it, and the licence's fit with the project's is not settled here.
- Not tested: neither the text nor the table of contents of [H] could be read, so wording and arrangement were not compared with the source cited most.
