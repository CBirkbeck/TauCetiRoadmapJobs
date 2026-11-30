# Review of ThetaFunctionsAndUnitsOfCMLattices (pull request #3298 at f49cfb2)
Folder: `TauCetiRoadmap/ShortGRH/ThetaFunctionsAndUnitsOfCMLattices/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 584 changed lines since `30bd232`. I checked that this head repairs the one finding, the three small corrections and the format note of the previous review, read the new statement 6.6 (d) (Lerch's formula) and its route step by step against Mathlib and AnalyticNumberTheoryPartII §§4.12 and 4.15, and recomputed the formulas of 6.6 at `d = 7, 23, 31`; all of them hold. No finding remains: accepted, with one small correction (a page number in Milne) and no format note. The only point for the human reviewers is that three texts cited by the new layer could not be read.

## C01 — Milne defines `art` on p. 76, not on p. 78

The Origin of 6.5 (README line 1450) says "Milne's `art` is the reciprocal of `art_K` (p. 78)", and the reference list (line 1647) repeats "p. 78 (6.5)". A reader who opens p. 78 finds Theorem 9.10, which uses `art_E` without defining it. The definition (that `art` is the reciprocal of the reciprocity map) is in the paragraph "More preliminaries from algebraic number theory" on p. 76 (MilneCM line 3197; the page begins at line 3183), and it is said again, with the Frobenius convention, on p. 88 (MilneCM lines 3679–3680). The mathematics of the clause is right: Milne's `art` sends a prime element to the inverse of the arithmetic Frobenius, so `art_K(κ) = σ` is his `art(κ⁻¹) = σ` and his `s` is `κ⁻¹`. Write "p. 76" in both places.

## Verified sound

| Statement | Instances tried | Roadmap side | Independent side | Result | Change |
|---|---|---|---|---|---|
| 6.6 (d) Lerch's formula | `x = 0.3, 1, 2.5, 7` | `log Γ(x) − ½log(2π)`: `0.17685946, −0.91893853, −0.63425566, 5.66031268` | `∂_sζ(s, x)` at `0` by Euler–Maclaurin: the same to `1e−10` | holds | none |
| 6.6 (d) route: shift | `x = 0.37` | `f(x+1) − f(x) = log x = −0.9942522733` | computed `−0.9942522733` | holds | none |
| 6.6 (d) route: `∂_x²ζ(s, x) = s(s+1)ζ(s+2, x)`, `f″ = ζ(2, x)` | `s = 0.2`, `x = 0.37`; `s = 0`: `ζ(0, x) = ½ − x` linear | `2.35053`; `ζ(2, 0.37) = 8.3605` | second differences `2.35054`, `8.363`; at `s = 0` both sides `0` | holds | none |
| 6.6 (d) route: Bohr–Mollerup hypotheses | `F = exp(f − f(1))` | log-convex, `F(1) = 1`, `F(x+1) = xF(x)`, positive | the four hypotheses of `Real.eq_Gamma_of_log_convex` on `Ioi 0`; `f(1) = ζ′(0) = −log(2π)/2` | matches | none |
| 6.6 (d): the Mathlib function at the class of `x` | `x = 1` (class `0`), `0 < x < 1` | `ζ(s, 1)` is Riemann's zeta | `HurwitzZeta.hurwitzZeta_zero`; `hasSum_hurwitzZeta_of_one_lt_re` on `Icc 0 1` | matches | none |
| 6.6 (b) route: `L′(0, χ_K)` from (d) | `d = 7, 23, 31` | `−L(0)log d + Σχ(a)log Γ(a/d)`: `0.45354689, −0.89484161, −1.70321196` | derivative of `d^{−s}Σχ(a)ζ(s, a/d)`: the same to `1e−9`; `ζ(0, x)` not needed, as `Σχ = 0` | holds | none |
| 6.6 (b) route: `L(0) = h`, functional equation | `d = 7, 23, 31` | `h = 1, 3, 3`; `(L′/L)(1) = −(L′/L)(0) − log(d/π) + γ + log 2` | `L(0) = 1.0, 3.0, 3.0`; both sides `0.0156357, −0.4221209, −0.4511572` | holds | none |
| 6.6 (b) `(L′/L)(1, χ_K)`; 5.4 IST | `d = 7, 23, 31` | `γ + log 2π − (1/h)Σχ log Γ`: `0.01563569, −0.42212095, −0.45115715` | direct derivative: the same to `1e−9` | holds | none |
| 6.6 (b) Chowla–Selberg product | `d = 7` (`h = 1`), `23`, `31` (`h = 3`, forms `[1,1,·]`, `[2,±1,·]`) | `d^{−h/2}∏Γ(a/d)^{χ(a)}`: `4.1641075, 45.0782430, 31.4301884` | `∏4π·Im τ·\|Δ(τ)\|^{1/6}`: `4.1641075, 45.0782430, 31.4301884` | holds | none |
| 6.6 (c); 5.5 IST | `d = 7, 23, 31` | `π·d^{−1/2}∏Γ^{χ/h}`: `13.0819295, 11.1807825, 9.9143794` | `π·exp(γ − L′/L)·2π/√d`: the same to `1e−8` | holds | none |
| 6.6 (a) constant; 5.1 IST | `τ = 0.13 + 1.37i`, `c = 1` | Epstein form `2.79126417` | 5.1 form `π(2γ − log(A\|Δ\|^{1/6}/π²)) = 2.79126417` | holds | none |
| 6.5 Origin: Milne's `art` against `art_K` | uniformiser at `𝔭` | `art_K` sends it to the arithmetic Frobenius; `s = κ⁻¹` | Milne: prime element to the inverse of the arithmetic Frobenius (MilneCM 3197, 3679); 9.17 lattice `N_Φ(s)𝔞 = κ⁻¹𝔞` | holds | C01 (page) |
| 6.5 (a) (sampled) | `σ = Frob_𝔭`, `κ` a uniformiser | `Λ_{C^σ} ∼ 𝔭⁻¹` | ComplexMultiplicationAndExplicitReciprocity §2.2: `f = N_Φ(t)⁻¹`, `α(fx) = σ(x)`; classical `σ(j(𝔞)) = j(𝔭⁻¹𝔞)` | holds | none |
| 6.4 (d) last clause, shortened route | `d = 7`: `p = 2` split, `3` inert, `7` ramified | `o(p) = 2, 9, 49`; supersingular at `3`, `7` only | §5.1 of the same supplier: ordinary iff `p` splits, for full CM over a number field with good reduction; `a₁` has finitely many conjugates | holds | none |
| Summary IST, sentence on `g_p` | `T = 𝔱_p(y)` | "the series `g_p` with `T(π_pz) = g_p(T)`" | 6.4 (e): `g_p = 𝔱_p∘[π_p]_C∘𝔱_p⁻¹` | agrees | none |
| Headline 2.2 (d) in `Suggested.lean` (untouched) | elaborated type; `simp`, `rfl`, `simp_all` | hypotheses of 1.3 written out | none of the three tactics closes it | matches, no padding | none |

- Previous review, finding by finding. R01 (Lerch's formula unowned): repaired; 6.6 (d) states it ("Then `(∂/∂s)ζ(s, x)|_{s=0} = log Γ(x) − (1/2)·log(2π)`") with a route whose every input is on the *Needs:* line. C01 (first argument of 6.4 (d)): repaired; the route now reads "For the last clause, `a₁` is an algebraic number …" and goes through §5.1 only. C02 (Milne's reciprocal `art`): repaired in substance ("Milne's `art` is the reciprocal of `art_K` … his `s` is `κ^{−1}`"), with the page off by two (C01 above). C03 (suppliers in the description): repaired; the description's last paragraph lists them. N01: repaired ("the series `g_p` with `T(π_pz) = g_p(T)`").
- Seeded sample: 1.3, 1.4, 2.2, 2.3, 3.1, 3.3, 3.4, 3.6, 4.3, 5.2, 5.4, 5.5 are changed only by their "In standard terms" paragraphs, which rest on 6.1–6.6; 6.5 is new (rows above). 1.5 and 4.1 are untouched and unaffected.
- Source locators checked against the text, 5: MilneCM line 3197 (p. 76), Theorem 9.10 (line 3264, p. 78), Theorem 9.17 (line 3364, p. 80), lines 3679–3680 (p. 88); NISTDLMF lines 859–863 ((25.11.17), `s ≠ 0, 1`, `Re a > 0`) and 907–911 ((25.11.18), `a > 0`).
- Library declarations opened at the pinned Mathlib, 6: `Real.eq_Gamma_of_log_convex` (`Analysis/SpecialFunctions/Gamma/BohrMollerup.lean` 307), `deriv_riemannZeta_zero` (`NumberTheory/Harmonic/ZetaAsymp.lean` 523, root namespace), `HurwitzZeta.hurwitzZeta` and `hasSum_hurwitzZeta_of_one_lt_re` (`NumberTheory/LSeries/HurwitzZeta.lean` 53, 73), `HurwitzZeta.hurwitzZeta_zero` (`NumberTheory/LSeries/RiemannZeta.lean` 129), `DirichletCharacter.IsPrimitive.completedLFunction_one_sub` (`NumberTheory/LSeries/DirichletContinuation.lean` 291). Neither pin has the derivative of the Hurwitz zeta function at `0`.
- Cross-roadmap citations resolved on main, 4 new: AnalyticNumberTheoryPartII §4.12 (joint holomorphy on `Re c > 0` off `s = 1`, the shift off the pole, agreement with the circle function for `0 < c ≤ 1`) and §4.15 (`L(s, χ) = q^{−s}Σχ(a)ζ_H(s, a/q)`, continued); ComplexMultiplicationAndExplicitReciprocity §2.2 and §5.1. No citation of this README is unresolved. No roadmap on main or at an open head states Lerch's formula.
- Record: the head keeps Layers 1–5 of the README at `30bd232` with their ids, subjects and items and adds Layer 6. No *Needs:* line of Layers 1–5 cites Layer 6. Nothing outside the family's folders is changed.
- Automatic checks: all passed. Dependency check output: `depcheck: 43 roadmaps, 367 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the warning that the declaration at line 47 uses `sorry`. The elaborated type of `norm_discriminant_eq_one_of_cm` carries every hypothesis of README 2.2 (d); nothing changed. The headlines (1)–(4) are unchanged, and the module docstring names those that are not statable.

Overlap check: read ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (open revision), DivisibilityOfThetaDerivatives, ImaginaryQuadraticClassNumber, SpecialFunctionsJacobiElliptic, and AnalyticNumberTheoryPartII §§4.12–4.16 for the new statement. The Hurwitz zeta function and its continuation: owner AnalyticNumberTheoryPartII, cited; its derivative in `s` at `0` (6.6 (d)) is stated nowhere else, so this roadmap owns it. The class-mean Chowla–Selberg formula: owner ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5, cited in 5.4. Siegel functions and Weber's cubic: owner ImaginaryQuadraticClassNumber §3.2, cited. SpecialFunctionsJacobiElliptic: nothing shared.

Source independence: changed passages only. 6 passages compared with 2 sources (6.5 Origin and 6.5 (a) against MilneCM lines 3197, 3264 and 3364; 6.6 (d), its route and the two reference lines against NISTDLMF lines 859–911), and the routes of 6.4 (d), 6.5 (a) and 6.6 (b), (d) against the supplier sections they cite; none shared beyond forced formulas. Largest share [ShortProof], 23 of about 55 locators; the added Layer 6 has no counterpart in it and is ordered by this roadmap's Layers 1–5: independent. Not readable: Shimura 1971, Selberg–Chowla 1967, Siegel 1961.

Research link: Layer 6 states the route's results in the classical theory of CM elliptic curves: Siegel units (Kubert–Lang), the main theorem of complex multiplication (Shimura 1971; Milne 2020, Thm 9.17), Lerch's formula and the Chowla–Selberg formula (Selberg–Chowla 1967), which the family's zero-free-region argument uses. Rests on the README's summary, MilneCM and NISTDLMF.

## Not verifiable

- Shimura, *Introduction to the Arithmetic Theory of Automorphic Functions* (1971), Thm 5.4 (6.5): a book with no open copy.
- Selberg and Chowla, *On Epstein's zeta-function* (1967), and Siegel, *Lectures on Advanced Analytic Number Theory*, Ch. I, Thm 1 (6.6): not in the sources cache; the statements they are cited for were checked by computation.
- Silverman, *The Arithmetic of Elliptic Curves*, IV.1–IV.2 (6.4), and Kubert–Lang, *Modular Units* (6.3): books with no open copy; untouched since the previous review, which checked their statements by computation.

## Source issues

- **Misprint** in MilneCM at Remark 9.11 (a), printed page 78: the source says that the isogeny is determined by an idele whose image under `rec` is the given automorphism; it should be its image under `art_E`, as in Theorem 9.10; affects nothing.

## For the human reviewers

- Three texts cited by Layer 6 could not be read: Shimura 1971 (6.5), Selberg–Chowla 1967 and Siegel 1961 (6.6). The wording was compared only with MilneCM and NISTDLMF; the mathematics was checked by computation.
