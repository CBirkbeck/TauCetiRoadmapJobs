# Review of SecondOrderRandomFields (pull request #3383 at 9ba892f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `b8a3244`. The change replaces eight descriptive phrases ("the higher-spheres roadmap", "the motion-group roadmap") in `TauCetiRoadmap/SecondOrderRandomFields/README.md` by the names SpecialFunctionsHigherSpheres and SpecialFunctionsMotionGroupsBessel; every section it cites (§§3.1, 4.1, 4.2, 4.3 of the first, §§5.3, 6.1 of the second) was opened on `main` and states what the README uses it for, with matching conventions and constants. No finding, no small correction and no format note; nothing blocks, and one point of record is left for the human reviewers (the book sources of the two affected sections could not be read).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: the zonal polynomial of `S^d` is `zonalPolynomial (d + 1) n`, ambient index as in SpecialFunctionsHigherSpheres | `d = 2`, `n = 2`; `d = 1`; supplier convention `S^{n-1} ⊂ ℝⁿ` | Sum at `(3, 2)`: `1 − 6x + 6x²`, `x = (1−t)/2`, gives `(3t² − 1)/2 = P_2`; supplier Check has the same; `d = 1` gives `ω_{2,l} = T_l` | agrees | none |
| 3.1 `sphereCharFun`: `Ω_d(‖a‖)` is the sphere mean, cited to SpecialFunctionsMotionGroupsBessel §6.1 | `d = 1, 3` at `λ = 1`; supplier's range `n ≥ 1` | Series: `d = 1` second term `−t²/2` (cos); `d = 3` second term `−t²/6` (`sin t / t`); §6.1 has the sphere-integral bullet for `n ≥ 1`, complex `λ` | agrees | none |
| 3.1 radial density, route through SpecialFunctionsMotionGroupsBessel §5.3 | general `d`; conversion from the supplier's `2π` convention | `(2π)^{−d}·|S^{d−1}| = (2^{d−1} π^{d/2} Γ(d/2))⁻¹`; times `Γ(d/2) 2^{(d−2)/2}` gives `(2π)^{−d/2}`; §5.3 at `ξ = ω/2π` gives `(2π)^{−d/2} u^{1−d/2} ∫ φ J r^{d/2}`: same | agrees | none |
| 7.1 Schoenberg on `S^d` (`mem_sphereClass_iff`), route through SpecialFunctionsHigherSpheres §§4.1, 4.3 | `d = 2`, `ψ = cos θ`; `d = 1`; supplier hypothesis `n ≥ 2` against `n = d + 1 ≥ 2` | `λ_1 = ½∫ t² dt = 1/3`, `dim H_1 = 3`, so `b_{1,2} = 1`, matching the Check; Gneiting2013 lines 261–269 give (11) with `d ≥ 1` | agrees | none |
| 7.1 uniqueness (`eq_of_hasSum_zonalPolynomial`), from SpecialFunctionsHigherSpheres §4.2 | `l ≠ l'`, `l = l'` | §4.2: integral is `δ_{ll'}/dim H_l`, stated for `n ≥ 2`; Gneiting2013 line 269 has "uniquely determined" | agrees | none |
| LaguerreJacobi contract: Gegenbauer relation through SpecialFunctionsHigherSpheres §3.1 | `n = 4`, `l = 2`; `n = 2` | §3.1: `C_l^{(λ)} = ((n−2)_l/l!) ω_{n,l}`; at `n = 4`, `l = 2` factor `3`, `C_2^{(1)} = 4t² − 1`, `ω = (4t² − 1)/3`; `n = 2` handled there | agrees | none |
| Schoenberg on `ℝ^d` (3.1, context of the changed bullets) | Gneiting2013 (4) | Gneiting2013 lines 130–141: same `Ω_d = Γ(d/2)(2/t)^{(d−2)/2} J_{(d−2)/2}` and a unique probability measure on `[0, ∞)` | agrees | none |

- Source locators checked against the text: 5 (Gneiting2013: (4) at line 135, the nesting at lines 143–148, Theorem 1(a) and (b) at lines 261–282, (13)–(15) at lines 283–297); equation and theorem numbers agree, printed pages see below.
- Roadmap sections opened on `main`: SpecialFunctionsHigherSpheres Conventions, §3.1, §4.1, §4.2, §4.3; SpecialFunctionsMotionGroupsBessel §5.3, §6.1. All 8 changed citations resolve; the scope section and the supplier contracts of the README already named both roadmaps with the same sections.
- Library and supplier declarations opened: the local copies `zonalPolynomial` and `besselZonal` in `TauCetiRoadmap/SecondOrderRandomFields/Suggested.lean` (lines 63–77) are character for character the definitions in `TauCetiRoadmap/SpecialFunctionsHigherSpheres/Suggested.lean` line 199 and `TauCetiRoadmap/SpecialFunctionsMotionGroupsBessel/Suggested.lean` line 795 on `main`.
- Record: 7 layers at the merge base, 7 at the head, no heading or Lean declaration added, removed or restated; no file changed outside the folder.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both named roadmaps are on `main`.
- Elaboration of `Suggested.lean` at the pins: succeeds; the only warnings are `sorry`, the only other output the `#check` pins. The file is unchanged, so no `#check @name` comparison was redone.
- Pull request text: its eight listed places are the eight hunks of the diff; "README.md only" and "no statement, target, Lean name, locator or section number changes" hold at this head.
- Duplication audit: the change adds no statement; ownership of the zonal objects is unchanged (owners on `main`, cited). Ownership against open pull requests: no open pull request changes this roadmap or drops an id it cites.

Overlap check: read SpecialFunctionsHigherSpheres (main), ScatteredDataKernelInterpolation, PowerSpectraAndWienerKhinchin, MalliavinSteinAndFourthMoment, PositiveDefiniteSequencesAndToeplitzForms as listed closest; the change touches no owned object; zonal polynomials, addition theorem, orthogonality and Funk–Hecke are owned by SpecialFunctionsHigherSpheres and the zonal Bessel function and radial Fourier transform by SpecialFunctionsMotionGroupsBessel, both cited, nothing shared.

Source independence: changed passages only; 4 passages compared with 1 source (Gneiting2013), none shared; largest share of the README's locators is Stein (about 30 of 111), whose text could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layer 7 states the characterisations of positive definite functions on spheres that Gneiting (2013) collects from Schoenberg (1942), Menegatto (1994) and Chen, Menegatto and Sun (2003), and Layer 3 Schoenberg's (1938) theorem on `ℝ^d`; this rests on Gneiting2013 lines 130–150 and 257–282.

## Not verifiable

- The locators of the changed bullets into the Handbook of Spatial Statistics ((2.10), p. 21), Gaetan–Guyon (p. 6), Stein ((26), p. 43; p. 46) and Chilès–Delfiner ((2.23), p. 71): books with no legal open copy; not searched further. These locators are unchanged by the pull request.
- The printed page numbers of Gneiting (2013) (pp. 1329–1333): only the arXiv version (v5) was read, whose page breaks need not be the journal's; the equation and theorem numbers agree.
- Seeded sample targets outside 3.1 and 7.1 (1.2, 1.4, 1.5, 2.1, 2.3, 3.2, 3.3, 4.1, 4.2, 5.1, 7.2, 7.3, 7.4): the change neither touches nor affects them, so they were not rechecked.

Automatic checks set aside as false positives: the section comment of `Suggested.lean` reported as having no declaration under it ("Supplied by Mathlib and Tau Ceti (consumed, not targets)") is followed by `#check` lines that pin library declarations, which is its purpose; the file is untouched by this pull request.

## Source issues

- **Misprint** in Gneiting2013 at (15), printed p. 1333 (Gneiting2013 line 296): the source says the `d = 2` series has `P_n(cos θ)` divided by `n + 1`; it should be without that divisor, since its own (11) normalizes by `C_n^{1/2}(1) = 1`; affects nothing.

## For the human reviewers

- Not tested: Stein's book has the largest share of the README's locators (about 30 of 111) and could not be read; wording and arrangement were not compared with it. The pull request changes no passage taken from it.
