# Review of HorizonThermodynamicsAndUnruh (pull request #4384 at 08d909e)

**Verdict:** needs changes

**Summary.** Changes are still needed. The repair fixed the KMS label, removed the circular erasure bound, added the antiperiodicity target, the units convention and the docstrings, but the main finding of the previous review stands: all fifteen statements are identities among free real or complex scalars that hold by unfolding the roadmap's own definitions, so the roadmap plans no theorem and `Suggested.lean` has no headline. There is one finding, two small corrections and one format note; none of the four cited articles could be read legally, and the scope question is left to the human reviewers.

## R01 (P1) — Every target is an identity among free scalars that holds by unfolding the definitions, so the roadmap plans no theorem

An implementer who proves all fifteen targets has formalised nothing about a horizon, a field, a state or an entropy; the README now says so itself ("the Mathlib-based kinematic and algebraic layer", with every thermal-state theorem "outside this Mathlib-only layer"), which changes the description and not the content. On a copy of the Lean file, ten of the fifteen close after unfolding with `field_simp`, `ring`, `positivity` or `simp only [Real.cosh_sq]`: `rindlerSpace_sq_sub_rindlerTime_sq`, both Unruh statements (`a/(2π) · 2π/a = 1`, `0 < a/(2π)`), both of Layer 2 (`N · 4ℓ² log 2 / (4ℓ²) = N log 2` and its inversion), and all five of Layer 3, each of which reduces to `ħ H log 2 / (2π)` or `H c³ / (8πG)` on both sides. The other five I computed by hand: the two derivative identities are `cosh² − sinh² = 1` after differentiating; the antiperiodicity and periodicity of 1.2 are Mathlib's `Complex.sinh_antiperiodic`, `Complex.cosh_antiperiodic`, `Complex.sinh_periodic`, `Complex.cosh_periodic` (`Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean`) after `a · (π/a) i = π i`; the minimality is `cos(aβ) = 1 ⇒ aβ ≥ 2π`. The area law of 2.1 is true because the bit area was defined as `4ℓ² log 2`; 3.3, which replaced the erasure bound, is 3.1 multiplied by the definition of `gibbonsHawkingTemperature`. The one consumer I found, the open roadmap TightBindingAlphaModel, uses only the definitions `planckLengthSq` and `bitArea`.

The smallest change that gives the roadmap a theorem: state, as a target with its hypotheses and suppliers, at least one result whose proof needs work, and keep the scalar formulas as Conventions and Checks of it. For Layer 1 this is the thermal character of the vacuum on the wedge algebra: the restriction of the vacuum state to the right-wedge algebra is a KMS state at inverse temperature `2π` for the boost flow (so `2π/a` in the proper time of the worldline of acceleration `a`), on the carrier `TauCeti.CStarAction.IsKMSState` (Tau Ceti, `TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean`) and VonNeumannAlgebras V10.KMS, with the field from RelativisticQuantumFieldTheory; neither of those roadmaps states it (see C01), so it has no owner today. If it is not statable at the pins, the module docstring names it and the missing carrier, and the README still carries it as a target. If no such theorem is to be planned for a layer, that layer's formulas are conventions for whichever roadmap states one, not a layer here.

## C01 — The wedge and de Sitter thermal-state theorems are said to belong to two roadmaps that do not state them

The summary (line 5), the scope section (line 63) and the module docstring say that "Bisognano–Wichmann / de Sitter wedge thermal states" belong to `VonNeumannAlgebras` and `RelativisticQuantumFieldTheory`. On main neither README mentions Bisognano–Wichmann, a wedge algebra, the Unruh effect or a de Sitter thermal state: VonNeumannAlgebras has V10.KMS (the strip characterisation of KMS states) and no wedge; the only "wedge" in RelativisticQuantumFieldTheory is the edge-of-the-wedge theorem. A reader looking for the owner of the Unruh effect finds none. Say that these theorems are outside this roadmap and that no roadmap states them yet, and keep the correct pointer for KMS states themselves (V10.KMS and `TauCeti.CStarAction.IsKMSState`, both of which resolve).

## C02 — Three non-vanishing hypotheses are not needed by the statements that carry them

`rindlerSpace_sq_sub_rindlerTime_sq` and `rindlerAcceleration_norm` hold at `a = 0` (the first reads `0 − 0 = 1/0 = 0`, checked on a copy; in the second both functions are identically `0` and the claim is `0 = 0²`), and `clausius_density` holds at `G = 0` (both sides `0`, checked on a copy), so `ha`, `ha` and `hG` there are unused; `rindlerVelocity_norm` does need `a ≠ 0` (at `a = 0` the left side is `0`, checked) and `horizonBitEnergy_eq` does need `c ≠ 0` (checked). They are harmless as physical side conditions; if they are kept for that reason, say so in 1.1 and 3.2, otherwise drop them in both files.

## N01 — Three different claims are located at "Unruh (1976), §II", and the summary's `dS/dA` is not in the statement

A locator that separates the hyperbolic worldline, the period `2π/a` and the temperature (equation numbers) would let a reader check each. The Clausius target multiplies by the constant `kB c³ / (4 G ħ)`; no derivative of `areaEntropy` is stated, so either say "the slope of `areaEntropy` in `A`" or state it with `deriv`.

## Questions for the author

- 1.2 cites Unruh (1976) §II for the "Euclidean/imaginary-time periodicity `2π/a`". As I recall it, that article derives the temperature from the response of an accelerated detector and Bogoliubov coefficients, in a later section, and does not argue by periodicity in imaginary time (that argument is usually credited to Gibbons–Hawking and Gibbons–Perry). Which equation is meant? I could not read the article (paywalled).
- 2.1 attaches `bitAreaOfLength ℓ = 4ℓ² log 2` to Bekenstein (1973) §III–IV. As I recall it, Bekenstein's entropy there is `(log 2 / 8π) · A / ℓ²`, which makes the area of one bit `8π ℓ²`; `4ℓ² log 2` is what Hawking's coefficient `1/4` gives. Is the citation meant for the `log 2` only? Not read (paywalled).
- Hawking (1975) is cited at §4 for the coefficient `1/4`. Which statement there? The open copy at Project Euclid refused the request, so I could not check.

## Verified sound

Previous findings at this head: R01 not repaired (R01 above). R02 repaired: 1.2 is now "Imaginary-time periodicity of the complexified Rindler worldline" and KMS states point to V10.KMS and `TauCeti.CStarAction.IsKMSState`. R03 repaired: the implication is replaced by the equality `gibbonsHawkingTemperature_mul_areaEntropy_bitArea` (itself an unfolding, R01). R04 partly: each item has a source line, at section granularity, three of them "own roadmap" (N01, questions). C01 repaired (`worldlineC_antiperiodic_pi`; "minimal imaginary period"). C02 partly (C02 above). C03, N01, N02 repaired.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `rindlerSpace_sq_sub_rindlerTime_sq` | a = 0; a ≠ 0 | a=0: 0 − 0 = 1/0 = 0 (copy). a≠0: (cosh² − sinh²)/a² = 1/a² | true; closes by unfolding; `ha` unused | R01, C02 |
| 1.1 `rindlerVelocity_norm` | a = 0; a ≠ 0 | a=0: lhs 0 ≠ 1 (proved on copy). a≠0: cosh² − sinh² = 1 | true, `a ≠ 0` needed | R01 |
| 1.1 `rindlerAcceleration_norm` | a = 0; a ≠ 0 | a² cosh² − a² sinh² = a²; a=0: 0 = 0 | true; `ha` unused | R01, C02 |
| 1.2 `worldlineC_antiperiodic_pi` | a < 0; a ≠ 0 | a(τ + (π/a)i) = aτ + πi; sinh, cosh change sign; /a keeps it | true; Mathlib antiperiodicity rescaled | R01 |
| 1.2 `worldlineC_periodic_two_pi` | a < 0 | a(τ + (2π/a)i) = aτ + 2πi; period 2πi of sinh, cosh | true | R01 |
| 1.2 `rindlerSpaceC_period_ge` | τ = 0; β = π/a; a < 0 excluded | cosh(aβi) = cos(aβ) = 1 ⇒ aβ ∈ 2πℤ, aβ > 0 ⇒ β ≥ 2π/a; β = π/a gives −1 ≠ 1 | true | R01 |
| 1.3 `unruhTemperature_mul_period` | a ≠ 0; a = 0 | a/(2π) · 2π/a = 1; a=0 would give 0 ≠ 1 | true by `field_simp` | R01 |
| 1.3 `unruhTemperature_pos` | a > 0 | a/(2π) > 0 | true by `positivity` | R01 |
| 2.1 `bekensteinHawkingEntropy_boundaryArea` | N = 0, 1; ℓ ≠ 0 | N·4ℓ² log 2/(4ℓ²) = N log 2; N=0: 0 = 0 | true by `field_simp`; circular with the definition | R01 |
| 2.2 `bekensteinHawkingEntropy_eq_iff` | N = 1; N = 0 excluded | N r²/(4ℓ²) = N log 2 ⇔ r² = 4ℓ² log 2; at N=0 lhs true for all r | true both ways by `field_simp` | R01 |
| 3.1 `areaEntropy_bitArea` | kB = 0 | kB c³ · 4(Għ/c³) log 2/(4Għ) = kB log 2; kB=0: 0 = 0 | true by `field_simp` | R01 |
| 3.2 `clausius_density` | G = 0; c free | ħH/(2πkB) · kB c³/(4Għ) = Hc³/(8πG); G=0: 0 = 0 (copy) | true; `hG` unused | R01, C02 |
| 3.2 `kB_mul_gibbonsHawkingTemperature_mul_log_two` | G = 0 | both sides ħH log 2/(2π); at G=0 rhs is 0 (copy), so `G ≠ 0` needed | true by `field_simp; ring` | R01 |
| 3.3 `gibbonsHawkingTemperature_mul_areaEntropy_bitArea` | generic | ħH/(2πkB) · kB log 2 = ħH log 2/(2π) = rhs | true by `field_simp; ring` | R01 |
| 3.3 `horizonBitEnergy_eq` | c = 0 | Hc³/(8πG) · 4Għ log 2/c³ = ħH log 2/(2π); c=0: lhs 0 ≠ rhs (copy) | true; `c ≠ 0` needed | R01 |
| Scope, line 63 | VonNeumannAlgebras, RelativisticQuantumFieldTheory on main | no Bisognano–Wichmann, wedge algebra or de Sitter state in either README | ownership not as stated | C01 |

- Downstream use: the Unruh effect (title; vacuum thermal at `a/(2π)` for the accelerated observer), 4 clauses: field and vacuum → no provider; wedge algebra → no provider; boost flow → no provider; KMS at `2π/a` → carrier `TauCeti.CStarAction.IsKMSState` exists, no statement. Raised as R01.
- Downstream use: `bitArea`, `planckLengthSq` for TightBindingAlphaModel (open), 2 clauses: both definitions → Layer 3 conventions here; that roadmap redeclares `bitArea` under its own namespace, which is for its own review.
- Source locators checked against the text: 0 of 6 (Unruh 1976 three times, Hawking 1975, Bekenstein 1973, Gibbons–Hawking 1977): none readable legally.
- Library declarations opened: `Complex.sinh_antiperiodic`, `Complex.cosh_antiperiodic`, `Complex.sinh_periodic`, `Complex.cosh_periodic` (`Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean`); `TauCeti.CStarAction.IsKMSState` (present in the pinned Tau Ceti); no Rindler, Unruh, Bekenstein or Planck-length declaration at either pin.
- Cross-roadmap citations resolved: VonNeumannAlgebras V10.KMS (found); LorentzianGeometry causal curves and singularity theorems (found); RelativisticQuantumFieldTheory and VonNeumannAlgebras for wedge thermal states (not found, C01).
- Dependency check: `depcheck: 48 roadmaps, 208 edges, 0 problem(s)`; the README has no supplier citation and no `*Needs:*` line.
- Elaboration: `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else; no `set_option`, no sorried data; the 29 elaborated signatures agree with the README statements, no lost binder. The worker's automatic checks all passed.
- Short-tactic probe: 10 of 15 closed on a copy after unfolding; 5 computed by hand; 5 degenerate-case controls proved on the copy.
- Overlap check: read TightBindingAlphaModel (open), VonNeumannAlgebras, RelativisticQuantumFieldTheory, LorentzianGeometry; `planckLengthSq` and `bitArea` are owned here and redeclared by TightBindingAlphaModel; KMS states are owned by VonNeumannAlgebras V10.KMS and Tau Ceti; nothing else shared.
- Source independence: 0 passages compared with 0 sources (no cited text could be read; the README's prose is formulas and its source lines are a few words each); largest share Unruh 1976, 3 of 6 locators, all to its §II, so no section mapping arises; contents not compared (table of contents unread).
- Research link: none found. The source lines point to Unruh 1976, Hawking 1975, Bekenstein 1973 and Gibbons–Hawking 1977 for the formulas `a/(2π)`, `A/(4ℓ²)` and `ħH/(2πk_B)`, but the targets are scalar identities among these definitions; this rests on the README alone.

## Not verifiable

- Unruh 1976, Bekenstein 1973, Gibbons–Hawking 1977 (Phys. Rev. D): paywalled at the publisher; no legal copy found through the sources service.
- Hawking 1975 (Commun. Math. Phys.): the publisher's DOI is paywalled and the Project Euclid page refused the request.
- Ownership against open pull requests was checked by searching their READMEs and Lean files for Rindler, Unruh, Bekenstein, Gibbons, Bisognano, `planckLengthSq` and `bitArea`.

## Source issues

- none

## For the human reviewers

- Scope: for the second round every target is an identity among free scalars (R01); the README states that all thermal-state theorems are outside it. No refereed source states these identities as results; the only consumer is the same author's open TightBindingAlphaModel.
- Scope: `metadata.toml` gives `math.MP`; the four references are physics articles and none of their results is stated on mathematical carriers.
- Not tested: Unruh 1976 (largest share, 3 of 6 locators) could not be read, so wording and arrangement were not compared with it or with any other source.
