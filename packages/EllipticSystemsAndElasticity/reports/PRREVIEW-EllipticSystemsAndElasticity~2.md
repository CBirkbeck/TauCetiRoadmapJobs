# Review of EllipticSystemsAndElasticity (pull request #4802 at 408f7e6)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. §4.4 and the scope section now name HalfSpaceElasticityAndHertzContact §1.2 as the `d = 3` case of Kelvin's identity, under the same hypotheses `μ ≠ 0`, `λ + 2μ ≠ 0`, and say what §4.4 adds. The three small corrections are applied and the weakened hypotheses are sound; the Lean file elaborates with `sorry` as its only warning. Two format notes remain, none blocking. The unread books and the two prior formalizations are left to the human reviewers.

## N01 — `Suggested.lean` still imports another roadmap's module

Line 5 imports `TauCetiRoadmap.PDE.Suggested` for `IsLipschitzDomain` and `w1pVanishingOnSubmodule`. The pinned Tau Ceti has `Set.IsLipschitzDomain` (`TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`), which would remove the predicate's need for the import; `W^{1,p}_Γ` would still come from PDE.

## N02 — Most locators are still chapters, and some statements have none

"Giaquinta–Martinazzi, Chapter 4", "Ciarlet, Chapter 6", "Nečas, Chapter 3" and the like do not let a reader find the statement; §1.4 and §5.2 cite no source, and after the citations of §3.2 were moved to `p = 2` the `Lᵖ` form of Korn's first inequality has no locator either (its route by Fourier multipliers is complete).

## Previous findings

- R01 — repaired: §4.4 says "For `d = 3`, `Γ e_j` is Kelvin's displacement of HalfSpaceElasticityAndHertzContact §1.2 for the force `e_j`"; the scope section has a bullet stating how §4.4 differs and that it consumes nothing.
- C01 — repaired: §3.3 reads "for `p = 2`: Ciarlet, §6.3; Nitsche (1981)"; §9.2 reads "Meyers (1963), Theorem 2, for `N = 1`"; the two-sided Nečas inequality cites Amrouche–Girault, Theorem 2.3 with `m = 0`.
- C02 — repaired: §4.3 and the docstring of `systemEnergyForm_comm` say that it is a check on the definition that holds by unfolding it.
- C03 — repaired: `kelvin_fundamentalSolution` assumes `mu ≠ 0`, `lam + 2 * mu ≠ 0` and `stokeslet_fundamentalSolution` assumes `ν ≠ 0`; §4.4 and §10.2 say why positivity is not needed.
- N01 — repaired: ClassicalCalculusOfVariations §2.2 is cited by name in §1.2 and in the scope section, without a link.
- N02 — not repaired: line 5 still imports `TauCetiRoadmap.PDE.Suggested` (N01 above).
- N03 — partly repaired: Amrouche–Girault Lemma 2.7 and Theorem 2.3 and Meyers' Theorem 2 are now cited; the chapter locators remain (N02 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §4.4 Kelvin's identity under `μ ≠ 0`, `λ + 2μ ≠ 0` (Lean and README) | fixed `φ`; `(λ, μ)` in the positive set, then outside it | left side `= Q(λ, μ)/(2μ(λ+2μ)ω_d)`, `Q` of degree 2 from `((λ+3μ)K₁ + (λ+μ)K₂)·(μΔφ + (λ+μ)∇div φ)`; `Q = −2μ(λ+2μ)ω_d φ_j(0)` on an open set, so identically | sound |
| §4.4 against HalfSpaceElasticityAndHertzContact §1.2 at `d = 3` | `F = e_j`; hypotheses | `2μ(λ+2μ)ω₃ = 8πμ(λ+2μ)`, `(λ+3μ)/(d−2) = λ+3μ`; both `μ ≠ 0`, `λ + 2μ ≠ 0`; right sides `−φ_j(0)` and `−⟪e_j, φ(0)⟫` | agrees |
| §10.2 Stokeslet under `ν ≠ 0` | `ν → −ν` | `νU` has no `ν`, so the first identity is unchanged; the second scales by `1/ν`, `0 = 0`; `P_j` has no `ν` | sound |
| §4.3 `systemEnergyForm_comm` as a check | elaborated type | `(∀ x, (C x)ᵀ = C x) → systemEnergyForm Ω C 0 0 u v = systemEnergyForm Ω C 0 0 v u`, unchanged; docstring marks it a check | agrees |
| §3.1 two-sided Nečas, §3.3 Korn's second, §9.2 Meyers (citations only) | scope of each cited paper | Nitsche: `p = 2`; Meyers Theorem 2: `N = 1`; Amrouche–Girault Theorem 2.3 at `m = 0`, Lemma 2.7 at `m = 1`, as read in the previous review | agrees |

The rows of the previous review, of `f30630d`, stand for every untouched statement.

- Changed statements: 2 Lean signatures (`kelvin_fundamentalSolution`, `stokeslet_fundamentalSolution`) and 1 docstring; `#check @name` for the three on a copy of the file shows the hypotheses `mu ≠ 0`, `lam + 2 * mu ≠ 0`, `ν ≠ 0` and no lost binder.
- Cross-roadmap citations resolved: HalfSpaceElasticityAndHertzContact §1.2 at its open head (hypotheses, smoothness, the bound `‖x‖‖kelvin‖ ≤ C`, the identity) and its "Not treated" list (Korn, the Lamé system on bounded domains, Betti, Clapeyron); ClassicalCalculusOfVariations §2.2.
- Outside formalization credit: the seven files named under `PaperLib/Analysis/EllipticBoundarySystems/` of `google-deepmind/formal-papers` at `91adefe6` were opened; none contains `sorry`; `isLegendreHadamard_lameGradDivTensor_iff`, `isStronglyElliptic_lameGradDivTensor_iff`, `korn_first_inequality_H10`, `korn_second_inequality`, `korn_first_clamped_inequality`, `existsUnique_weakDirichletLame_H10`, `existsUnique_weakMixedLame_homogeneous` (`μ > 0`, `2μ + dλ > 0`), `lame_mixed_boundary_regularity` (`C^{k+2,γ}`, separated parts), `exists_bogovskii_boundedLipschitz_lp` (`ℝ³`, `1 < q`) match the README's description.
- Dependency check: `depcheck: 51 roadmaps, 206 edges, 0 problem(s)`; the roadmap is not in the merge order yet and is placed after its last supplier. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning.
- The pull request's title and description agree with this head (the HalfSpaceElasticityAndHertzContact boundary, the two prior formalizations, 16 helpers and 36 theorems).

Overlap check: read HalfSpaceElasticityAndHertzContact, PDE, StokesReciprocity, IncompressibleFluids; Kelvin's solution at `d = 3` is stated by HalfSpaceElasticityAndHertzContact §1.2 and §4.4 here now names it and states the identity in every dimension `d ≥ 2` with the matrix form and `u = Γ * f`, consuming nothing; nothing else shared.

Source independence: changed passages only; 4 passages compared with 3 sources (Amrouche–Girault, Meyers, Nitsche, as read in the previous review), none shared; largest share Giaquinta–Martinazzi and Galdi, 11 each of 45 locators, neither text nor table of contents readable; no layer added, removed or reordered, so the arrangement stands as before: independent on the chapter numbers cited.

Research link: Layers 2, 3 and 10 are the divergence, pressure and Stokes results that Galdi (2011) and Amrouche–Girault (1994) use for the steady Navier–Stokes theory; Layers 6–9 state the regularity theory of De Giorgi (1968), Meyers (1963) and Giaquinta–Martinazzi (2012). Rests on the README's references and on Amrouche–Girault and Meyers as read.

## Not verifiable

- Giaquinta–Martinazzi, Galdi, McLean, Ciarlet, Oleinik–Shamaev–Yosifian, Love, Muskhelishvili, Nowacki, Nečas, Bogovskiĭ, Kirsch, Durán (2012), De Giorgi (1968): no legal copy found, as in the previous review; the sampled sections that cite only these (§1.1, §1.3, §2.2, §4.1, §5.3, §6.2, §6.3, §7.1, §8.2, §10.2) are untouched by the change apart from §10.2's remark on `ν`.
- The files that the seven `formal-papers` files import were not read, so "no `sorry`" is verified for the named files only, as the README itself says. PDEAtlas was not opened.

Automatic checks set aside as false positives: two names reported as found nowhere are another roadmap's, not this one's: the Calderón–Zygmund `Lᵖ` bound is declared in PDE's `Suggested.lean` on main, and the other is that file's module name. The report that the roadmap is not in the merge order is expected for a new roadmap.

## Source issues

- none

## For the human reviewers

- **Not tested.** Giaquinta–Martinazzi and Galdi carry the largest share of locators (11 each of 45). Neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- **Licence.** The scope section cites PDEAtlas (Apache-2.0, commit `bf55108`) as a prior formalization of §1.2 and says nothing is taken from it; `hadamard_legendreHadamard` was not compared with that repository.
- **Licence.** The scope section now credits `google-deepmind/formal-papers` (Apache-2.0, commit `91adefe6`) for Korn's inequalities at `p = 2`, the Lamé problems and Bogovskiĭ's operator in `ℝ³`, and says nothing is taken; the named results exist there, the Lean statements here were not compared line by line.
- **Sources.** The pull request's description states that the cited theorem and section numbers were not checked against the sources.
