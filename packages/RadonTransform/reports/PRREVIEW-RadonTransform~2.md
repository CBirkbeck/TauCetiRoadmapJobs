# Review of RadonTransform (pull request #6098 at 500b8ab)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 141 lines changed since `1b603e4`: the new `C²` derivative rules of 1.3, the corrected tail bound in the route of 4.3, the even-dimensional radial inversion of 6.2 and the planar coincidence of 7.1 now stated in Lean, and the symmetry of the Funk transform in 7.2 were each recomputed and hold as written; `Suggested.lean` elaborates with 36 `sorry` warnings and nothing else. There is one small correction, to the description, and no format note. As before, none of the four cited books could be read from a legal copy, which is left to the human reviewers.

## C01 — The description still lists two roadmaps as open pull requests that are now on main

Under "**Suppliers by section** — Open PRs:" the description has "#5884 FractionalIntegralsAndAbelIntegralEquations: §6.1, the quadratic Weyl integral …" and "#5880 TemperedDistributionsHomogeneousAndPrincipalValue §2.3 is a neighbour, not a supplier". Both roadmaps are on main (`TauCetiRoadmap/FractionalIntegralsAndAbelIntegralEquations/README.md` there has §6.1 at line 508 and §§7.1–7.2 at lines 637 and 689, and its Scope names this roadmap at line 804), so a reader is told that this pull request waits on a supplier when it does not. Move the two bullets under "On main" and drop the "Open PRs" group; the generated `depends-on` block, which still lists #5884 as "still open", will then need regenerating.

## Questions for the author

- Rubin's book is still cited in *References* as "2nd ed., Encyclopedia of Mathematics and its Applications 191, Cambridge University Press, 2027". I could not read either edition; which edition were the page numbers (pp. 123–154, 279–284) read from?
- The `C²` rule of 1.3 now carries the locators "Helgason (2), p. 3; Rubin (4.1.25), p. 128", which stood before on the Schwartz first-derivative rule. I could not read either book. Do they state the rule at this generality, or only for Schwartz or smooth compactly supported data? If the latter, "for Schwartz `f`; the same proof gives the `C²` case" would say so.

## Previous findings

The previous report (of `1b603e4`) had no finding. Its small corrections and format note:

- C01 — repaired: 1.3 now has "**Derivative rules for `C²` data** … `C²` with derivatives of order at most `2` bounded by `C (1 + |x|)^{−N}` for some `N > n − 1`", stated in Lean; *Downstream consumers* says §10.1 is the compact-support case.
- C02 — repaired: 7.2 has the target "**Symmetry** … `∫_{S^{n−1}} (F f) g = ∫_{S^{n−1}} f (F g)`", stated in Lean, and the route of Funk's theorem uses it with the eigenvalues and parity.
- C03 — repaired: the tail bound is "for `p` in a bounded set, `2C (1 + t)^{−2}/t` on `t ≥ 1`", which is integrable.
- C04 — repaired: the docstring names the Weyl form and the `n = 2` Abel identifications as lacking a carrier and says the rest are prose by choice; the even radial inversion and the planar coincidence are now stated.
- C05 — partly repaired: the bullet was moved under "Open PRs", but that roadmap and FractionalIntegralsAndAbelIntegralEquations have since reached main (C01 above).
- N01 — repaired: *Prior formalization* reads "proves without `sorry`: the definitions in …", with no account of how it was checked.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 `C²` rules (`radonTransform_fderiv_laplacian_of_contDiff`) | `f = (1−|x|²)_+³` on `ℝ³`, `p = 1/2`; `n = 1`; `v ⊥ θ` boundary term | `R f = 2π·a⁸/8 = (π/4)(1−p²)⁴`; `∂_p = −π(3/4)³ = −1.32536`; `∂_p² = −2π(1−p²)²(1−7p²) = 2.65072`; jump of `f‴` is `48`; `n = 1`: `f′(pθ)v` both sides; flux `O(ρ^{n−2−N}) → 0` | holds | none |
| 4.3 route, tail bound | `t ≥ 1` | old `∫_1^∞ dt/t = ∞`; new `∫_1^∞ 2C(1+t)^{−2} t^{−1} dt ≤ 2C·(1/2)` | holds | none |
| 6.2 even dimension (`ae_iterate_radialDeriv_integral_radonTransform_radial`) | general even `n`; `n = 2`, `f₀ = e^{−πr²}` | `(√π/2)π^{(n−1)/2} = ½π^{n/2}`, same as the former `2π^{−n/2}` form; `n = 2`: inner integral `½e^{−πr²}`, `−D` gives `(π/2)e^{−πr²}`; Fubini weight `≤ t^{n−1}|f₀(t)|`, finite at every `r > 0` | holds | none |
| 7.1 the plane (`xrayTransform_eq_radonTransform`) | `(1+x₁)e^{−π|x|²}`, angle `0.4`, `p = 0.3`; non-integrable `f` | `(1 − 0.3 sin 0.4)e^{−0.09π} = 0.66566`; exchanged `(1 + 0.3 cos 0.4)e^{−0.09π} = 0.96198`; both sides are one integral under the isometry `t ↦ tθ` onto `θ′^⊥`, junk values agree | holds | none |
| 7.2 symmetry (`integral_funkTransform_mul`) | `S²`, `f = x₁² + x₁x₂`, `g = x₁⁴`; `n = 2` | `F f = ½ − ½x₁² − ½x₁x₂`; `−½·4π/7 + ½·4π/5 = 4π/35 = 0.35904`; `∫fg = 4π/7`; `n = 2`: rotation by a quarter turn moves `F` across | holds | none |
| 7.2 Funk's theorem, route | even and odd `m` | even `m`: `0 = ∫(F f)Y = f_m∫fY`, `f_2 = −1/2 ≠ 0` at `n = 3`; odd `m`: `∫fY = 0` since `fY` is odd | holds | none |

The rows for the untouched statements stand as in the previous review, of `1b603e4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | HilbertTransformOnTheLine §1.1 | yes, on main | yes | odd-difference integral for Schwartz functions; unchanged since the previous review |
| 4.3 | HilbertTransformOnTheLine §1.4 | yes, on main | yes | `L²` bridge, symbol `−i sign ξ` |
| 4.3 | HilbertTransformAndLittlewoodPaleyTheory §2.2 | yes, on main | yes | principal value on inverse transforms of `L¹` |
| 6.2 | FractionalIntegralsAndAbelIntegralEquations §6.1 | yes, on main (line 508) | yes | `I^α_{−,2} f(t) = 2Γ(α)⁻¹∫_t^∞ (r²−t²)^{α−1} f(r) r dr` and its semigroup law |
| 6.2 | FractionalIntegralsAndAbelIntegralEquations §7.2 | yes, on main (line 689) | yes | Abel inversion, the case `n = 2` |
| Downstream consumers, Scope | SemilinearWaveEquations §10.1 | yes, on main (line 1413) | yes | Laplacian rule and radial formula for `C_c²`; it does not cite this roadmap |
| Scope | FractionalIntegralsAndAbelIntegralEquations, Scope | yes, on main (line 804) | yes | names this roadmap as owner of the radial transform for `n ≥ 2` |

- Source locators checked against the text: 0 (no cited book readable from a legal copy; the change adds no new locator, it moves two).
- Library declarations: the definitions `radonTransform`, `xrayTransform` and `funkTransform` of `Suggested.lean` read at the head; no new library name is introduced by the change.
- Cross-roadmap citations resolved: 7 (table above), all on main.
- Dependency check: `depcheck: 33 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates, 36 `sorry` warnings and nothing else; 36 theorems and 10 definitions, as the description says.
- One-tactic probe (`rfl`, `simp` with the three transforms unfolded) on the four new theorems: none closes.
- No file outside the folder differs from the merge base.

Overlap check: read TemperedDistributionsHomogeneousAndPrincipalValue, FractionalIntegralsAndAbelIntegralEquations, HilbertTransformOnTheLine (on main), ConjugateFunctionAndFiniteHilbertTransform, SpecialFunctionsHigherSpheres; owners unchanged from the previous review: the Abel transform and quadratic Weyl integral, FractionalIntegralsAndAbelIntegralEquations §§6.1, 7.1; the principal-value Hilbert transform, HilbertTransformOnTheLine §1.1; Funk–Hecke for continuous kernels, SpecialFunctionsHigherSpheres §4.3. The new `C²` Laplacian rule contains the `C_c²` rule that SemilinearWaveEquations §10.1 keeps as an ingredient; the README says so on both sides.

Source independence: changed passages only; 0 passages compared with 0 sources, since no cited text could be read; largest share Helgason, about 35 of 96 citations; contents not compared (no layer added, removed or reordered).

Research link: Layers 2–5 are the slice, inversion and Plancherel theorems of Helgason (1999) and Natterer (1986), the base of the Helgason–Ludwig range and support theorems listed as further work; 6.1 is the radial formula used in the blow-up argument of SemilinearWaveEquations §10.1. Rests on the README.

## Not verifiable

- Helgason, *The Radon Transform*, 2nd ed.; Natterer, *The Mathematics of Computerized Tomography*; Rubin, *Introduction to Radon Transforms*; Deans, *The Radon Transform and Some of Its Applications*: no legal copy readable, as in the previous review. The locators the change touches (Helgason (2), p. 3; Rubin (4.1.25), p. 128; Rubin (4.3.14)) are unchecked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Helgason has the largest share of the citations (about 35 of 96) and its text could not be read; neither the wording nor the arrangement of the README was compared with it or with any other source.
- **Licence.** The README's *Prior formalization* section says lean-SFIT (commit `33d8c89`, `SFIT/Radon/`) proves many of these statements; whether `Suggested.lean` is adapted from it, and its licence, were not checked.
