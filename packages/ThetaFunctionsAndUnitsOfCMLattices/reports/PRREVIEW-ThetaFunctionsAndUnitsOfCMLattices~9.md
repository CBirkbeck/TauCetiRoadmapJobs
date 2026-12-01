# Review of ThetaFunctionsAndUnitsOfCMLattices (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/ThetaFunctionsAndUnitsOfCMLattices/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 74 lines changed since `ec29acc`: the function `σ_Λ` of 1.2 is renamed from "the sigma function" to "the reduced theta function" in the Summary, the notation table, the headings of Layer 1, 1.2 and 6.1, the statement of 1.2 (b), the comparison paragraphs of 1.2 and the docstring of `Suggested.lean`. The renaming changes no statement, and the new name is the one ThetaChainsOnDefiniteUnitaryGroups §3.1c already uses for the same function. The small correction of the previous review (the section number in the description) is repaired, and the description states the renaming. No finding: accepted, with no small correction and no format note. The texts that could not be read are again left to the human reviewers.

## Previous findings

- C01 — repaired: the description now reads "which the family proves from Kronecker's limit formula (its §5.1, through the class mean of its §5.4)"; 5.1 is Kronecker's first limit formula and 5.4 the class mean.

## Verified sound

| Statement | Instances tried | Roadmap side | Independent side | Result | Change |
|---|---|---|---|---|---|
| 1.2 (b), renamed: `σ_Λ` is the odd element of `Th_1(Λ, ε)` with `σ′(0) = 1`, "the reduced theta function" | `l = aω₁ + bω₂`, `(a, b) = (0,0), (1,0), (1,1), (2,0)` | `ε(l) = +1` exactly on `2Λ`: values `+1, −1, −1, +1` | `(−1)^{a+b+ab}` of ModularCurvesPartII §1.4a: `+1, −1, −1, +1` | agrees | none |
| 1.2 "In standard terms" and "Relation…" (changed): `σ_Λ = σ_W·exp(−s₂z²/2)`, `η(l) = s₂l + (π/A)l̄` | translate by `l`; a positive basis | multiplier of `σ_Λ`: `ε(l)·exp((π/A)l̄(z + l/2))` | `exp(−s₂(z+l)²/2) = exp(−s₂z²/2)·exp(−s₂l(z + l/2))`, so the exponent is `(η(l) − s₂l)(z + l/2)`; Legendre: `(π/A)(ω̄₁ω₂ − ω̄₂ω₁) = (π/A)·2iA = 2πi` | holds | none |
| "the two reduced theta functions agree" with ThetaChainsOnDefiniteUnitaryGroups §3.1c | that section's definition | `σ_Λ`, with `s₂` as above | §3.1c: `θ(z) := σ(z)e^{−s₂z²/2}`, `s₂` making `|θ|²e^{−π|z|²/A}` periodic; computed `|σ_Λ(z+l)|²e^{−π|z+l|²/A} = |σ_Λ(z)|²e^{−π|z|²/A}` | same function, same `s₂`, same name | none |
| "The libraries at the pins have neither the reduced theta function nor Weierstrass's sigma function" (README 1.2, docstring of `Suggested.lean`) | search of the pinned Mathlib and Tau Ceti for `weierstrassSigma`, `latticeSigma` | neither exists | no hit in either library at the pins | true | none |
| "which [ShortProof] calls the sigma function of `Λ`" | the source's module for 1.2 | attribution of the old name | `[ShortProof]` `Lib/CM/Sigma/Basic.lean` lines 7–9, 54–56, 467: it uses that name, and says it is not the Weierstrass product | supported | none |
| `norm_discriminant_eq_one_of_cm` (the one Lean statement; docstring of the file changed, statement not) | elaborated type against 2.2 (d) | unchanged since `ec29acc` | `d` prime, `d % 8 = 7`, lattice stable under `(1+√−d)/2`, `t` of order two killed by neither prime above 2, `g₂ = 12℘(t)² − 4`, `a₁² = 12℘(t)`; conclusion `‖ι(a₁⁴ − 64)‖ = 1 ∧ ‖ι a₁‖ ≤ 1` | as before | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `ec29acc`.

- Source locators checked against the text, 1: `[ShortProof]` at the commit the README names, `Lib/CM/Sigma/Basic.lean` (lines 7–9, 54–56, 467).
- Seeded sample: of its fifteen targets the change touches only the heading and the Origin line of 6.1 (rows two and three above); 1.4, 1.6, 2.2, 3.2, 3.5, 3.6, 4.2, 5.1–5.3, 5.5, 6.2, 6.4, 6.5 are untouched since `ec29acc`.
- Library declarations searched at the pins, 2 names (no hit, as the text says). Cross-roadmap citations resolved, 4: ModularCurvesPartII §1.4a (`latticeSigma`, `latticeSigma_quasiPeriod`, the Legendre relation, on main), ThetaChainsOnDefiniteUnitaryGroups §§3.1a, 3.1c (on main; "reduced theta function" and "Fock translation" are its terms). The diff adds or removes no citation.
- The record: no layer or item of the README at the merge base is removed; Layer 1 and §1.2 keep their ids and subject under a changed title. No roadmap in this checkout links to the two old heading anchors, and the one line of another roadmap that names the function (DivisibilityOfThetaDerivatives, supplier contracts) uses the new name. The family's index describes the roadmap with the new name.
- The description, read whole: it states the renaming ("The 'sigma function' of a lattice … is now the reduced theta function"), that it changes no statement, section number or dependency citation, and that this folder's `Suggested.lean` changes in its docstring only; each agrees with the diff. The Layer 6 bullet and the supplier paragraph are as in the previous review.
- Changes outside the family's folders: none.
- Automatic checks: all passed on this head; my own run for this folder alone reports only the files of the family's other roadmaps as outside the folder. Dependency check output: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the warning that the declaration at line 47 uses `sorry`; one `import Mathlib`, no `set_option`. The statement is unchanged, so the one-tactic probe of the earlier review stands.

Overlap check: read ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (open revision), DivisibilityOfThetaDerivatives, ImaginaryQuadraticClassNumber, SpecialFunctionsJacobiElliptic; the change touches no owned object. As before: the class-mean Chowla–Selberg formula, owner ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5, cited in 5.4; Siegel functions and Weber's cubic, owner ImaginaryQuadraticClassNumber §3.2, cited; the Hurwitz zeta function, owner AnalyticNumberTheoryPartII, cited; SpecialFunctionsJacobiElliptic, nothing shared. Weierstrass's sigma function stays with ModularCurvesPartII §1.4a, cited.

Source independence: changed passages only. 2 passages compared with 1 source (the paragraph "In standard terms" of 1.2 and the docstring of `Suggested.lean` against `[ShortProof]` `Lib/CM/Sigma/Basic.lean` lines 7–9 and 54–56); none shared. Largest share [ShortProof], 23 of about 55 locators; no layer added, removed or reordered, so the arrangement was not compared again. Not readable: Shimura 1971, Selberg–Chowla 1967, Siegel 1961.

Research link: Layer 6 states the route's results in the classical theory of CM elliptic curves: Siegel units (Kubert–Lang), the main theorem of complex multiplication (Shimura 1971; Milne 2020, Thm 9.17), Lerch's formula and the Chowla–Selberg formula (Selberg–Chowla 1967), which the family's zero-free-region argument uses. Rests on the README's summary, MilneCM and NISTDLMF.

## Not verifiable

- Shimura, *Introduction to the Arithmetic Theory of Automorphic Functions* (1971), Thm 5.4 (6.5): a book with no open copy; untouched by this change.
- Selberg and Chowla, *On Epstein's zeta-function* (1967), and Siegel, *Lectures on Advanced Analytic Number Theory*, Ch. I, Thm 1 (6.6): not in the sources cache; untouched by this change.
- Silverman, *The Arithmetic of Elliptic Curves*, IV.1–IV.2 (6.4), and Kubert–Lang, *Modular Units* (6.3): books with no open copy; untouched by this change.

Automatic checks set aside as false positives: run by hand for this folder alone, the check for changes outside the folder lists the 28 files of the pull request's other roadmaps of the family and of the family's index, which are the pull request's own.

## Source issues

- none

## For the human reviewers

- Three texts cited by Layer 6 could not be read: Shimura 1971 (6.5), Selberg–Chowla 1967 and Siegel 1961 (6.6). The wording was compared only with MilneCM, NISTDLMF and [ShortProof]; the mathematics was checked by computation in the review of `f49cfb2`.
