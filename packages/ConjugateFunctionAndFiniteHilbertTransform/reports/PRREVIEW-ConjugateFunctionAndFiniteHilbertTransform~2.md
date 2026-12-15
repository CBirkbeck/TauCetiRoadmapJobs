# Review of ConjugateFunctionAndFiniteHilbertTransform (pull request #6095 at 3a92878)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 99 lines changed since `5bb1496` finds the three earlier small corrections and the format note repaired, and the three statements promoted to `Suggested.lean` (sharpness of Pichorides' constant on the circle, the inversion `(f̃)~ = −f + c₀(f)`, `Lᵖ` convergence of symmetric Fourier partial sums) true on the instances computed and in agreement with the README. There is one small correction (a paragraph of the description is out of date) and one format note, neither blocking. As before, King, Grafakos and Pichorides could not be read legally, so no locator was checked against its text; that is left to the human reviewers.

## C01 — The description still calls TemperedDistributionsHomogeneousAndPrincipalValue an open sibling

The description's paragraph "**Open PRs.** None is consumed. The sibling TemperedDistributionsHomogeneousAndPrincipalValue (#5880) is named for scope only (§3.1)" describes an earlier state: that roadmap is on main (its folder `TauCetiRoadmap/TemperedDistributionsHomogeneousAndPrincipalValue/` is there, added by the commit "Add roadmap: Integral Transforms: Homogeneous Distributions and Principal Values"), as HilbertTransformOnTheLine now is, which the description already lists under "Suppliers on main". A reader would look for a dependency on open work that does not exist. The right text moves the roadmap to the list "named for scope only; nothing is consumed from them" as "TemperedDistributionsHomogeneousAndPrincipalValue §3.1 (principal-value distributions)", and the paragraph becomes "**Open PRs.** None is consumed or named."

## N01 — The contract entry for HilbertTransformOnTheLine §1.3 omits the `Lᵖ` convergence the new route clause uses

The M. Riesz route of 1.3 now ends "the line truncations converge in `Lᵖ` (HilbertTransformOnTheLine §1.3)" (line 182), and that section does state it, but the entry under "From HilbertTransformOnTheLine" (lines 564–565) says only that the principal value "lies in `Lᵖ`". Adding "and the truncations converge to it in `Lᵖ`" would make the contract match the use.

## Previous findings

The previous report had no finding; its small corrections and format note are accounted for here.

- C01 — repaired: "*Needs:* 1.1–1.2; Tau Ceti `Fourier/Hardy/Basic`; [HTLP] §§1.1, 2.1–2.2; HilbertTransformOnTheLine §§1.3, 3.1"; §1.1 added to the contracts and the scope list (see N01 for the wording of the §1.3 entry).
- C02 — repaired: the three natural headlines are stated in `Suggested.lean`; the docstring now says "The twelve prose targets of the README, corollaries and comparisons", and the README has twelve "Target in prose" bullets.
- C03 — repaired: the description reads "41 targets: 29 Lean-named theorems, each with a `sorry` proof, and 12 prose targets", which the head matches (29 theorems, 12 prose bullets), and lists [HTLP] §1.1.
- N01 — repaired: the header is now the plain comment "-- Library names cited in the README."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.3 sharpness, `exists_lt_eLpNorm_circleConjugate` | `p = 2`, `f = cos 2πt`; `C ≤ 0`; `f = 0`; `C = A_p` | `A_2 = 1`, `‖f̃‖₂ = ‖sin‖₂ = ‖f‖₂ = 0.70711`, so `C‖f‖ < ‖f̃‖` for `C < 1`; `ofReal C = 0 < ‖f̃‖`; `0 < 0` fails, so `f ≠ 0` forced; excluded by strict `hC` | agrees with README and with the bound | none |
| 1.3 inversion, `circleConjugate_circleConjugate_ae_eq` | `e_1`, `e_{−1}`, `f = 1`, `f = cos 2πt + 3 sin 4πt` | `(−i)² e_1 = −e_1`; `(+i)² e_{−1} = −e_{−1}`; `0 = −1 + 1`; `f̃ = sin 2πt − 3 cos 4πt`, again `−cos 2πt − 3 sin 4πt = −f + 0` | agrees | none |
| 1.3 partial sums, `tendsto_eLpNorm_fourierPartialSum_sub` | `f = cos 2πt`, `N = 0`, `N ≥ 1`; one-sided sum; parse of `∑ … − f x` | `N = 0`: sum `0`, norm `‖cos‖_p ≠ 0`; `N ≥ 1`: sum `f`, norm `0`; one-sided: `e_1/2 − f = −e_{−1}/2`, norm `1/2`; `(∑ …) − f x` by `rfl` | agrees; control separates | none |
| 1.3 M. Riesz route, added clause | HilbertTransformOnTheLine §1.3 on main | its third bullet: for `f ∈ Lᵖ`, `1 < p < ∞`, "the truncations converge in `Lᵖ` and almost everywhere" | supplied | N01 |
| `pichoridesConstant p.toReal` in the new theorem | `p = 2, 4, 4/3` | `tan(π/4) = 1`; `cot(π/8) = 2.41421`; `tan(3π/8) = 2.41421` | agrees with README Checks | none |

The rows for the untouched statements stand as in the previous review, of `5bb1496`.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | HilbertTransformAndLittlewoodPaleyTheory §1.1 | yes (main) | yes | conjugate-symmetric scalar symbol: same norm on real and complex inputs |
| 1.3 | HilbertTransformAndLittlewoodPaleyTheory §2.1 | yes (main) | yes | torus norm ≤ Euclidean norm, and the converse for the Hilbert symbol on mean-zero polynomials |
| 1.3 | HilbertTransformAndLittlewoodPaleyTheory §2.2 | yes (main) | yes | square `−I + P₀` on the torus; boundedness ⇔ convergence of partial sums |
| 1.3 | HilbertTransformOnTheLine §1.3 | yes (main) | yes | `Lᵖ` convergence of the truncations, `1 < p < ∞` |
| 1.3 | HilbertTransformOnTheLine §3.1 | yes (main) | yes | bound `A_p`; sharpness for some real `f` |

Dependency check output: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`.

Overlap check: read HilbertTransformOnTheLine, StieltjesTransform, TemperedDistributionsHomogeneousAndPrincipalValue, RadonTransform, FourierTransformPositivityInversionAndClassicalPairs, SpecialFunctionsBessel, SpecialFunctionsEiLiErfIncompleteGamma, OrthogonalPolynomialsOnTheUnitCircle; nothing shared (as in the previous review; HilbertTransformOnTheLine, now on main with the text read then, hands the circle, the interval, the airfoil equation and the tables of pairs to this roadmap; no roadmap, open or on main, states the conjugate function's inversion, its sharp constant or `Lᵖ` convergence of Fourier series on the circle).

Source independence: changed passages only; 0 passages compared with 0 sources (King, Grafakos and Pichorides could not be read); largest share King, 49 of 68 source mentions in the README; contents not compared with King's table of contents (not read); the change adds, removes and reorders no layer.

Research link: Layer 1 is M. Riesz's theorem with the sharp constant of Pichorides (1972) for the conjugate function; Layer 4 is Tricomi's inversion of the airfoil equation as presented in King (2009), Ch. 11, used in thin-airfoil theory and Cauchy-kernel integral equations. Rests on the README's references and its downstream-consumers section.

- Source locators checked against the text: 0 (no source readable); the change alters no locator.
- Library declarations opened at the pins: 3 searched by object (no conjugate function, `Lᵖ` partial-sum convergence or circle inversion in Mathlib `9a422c5` or Tau Ceti `f98bd9c`; Mathlib's `Analysis/Fourier/AddCircle` has the `L²` series only).
- Cross-roadmap citations resolved: 5 section citations of the changed section, in 2 suppliers on main.
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings and no other message; no `set_option`, no sorry'd data.
- One-tactic probe: none of the three new theorems closes with `simp`, `rfl` or `norm_num`.
- Elaborated types of the three new theorems compared with the README's bullets: same hypotheses (`1 < p`, `p ≠ ∞`, `MemLp`), same conclusions; no section binder involved.
- Automatic checks: all passed; nothing outside the folder is changed against main.
- Description read against the head: counts (41 = 29 + 12, seven definitions, 29 warnings) and supplier lists agree; one stale paragraph (C01).

## Not verifiable

- King, *Hilbert Transforms*, vols. 1–2 (all locators, including (6.81)–(6.82), pp. 302–303, of the inversion bullet): no open copy.
- Grafakos, *Classical Fourier Analysis*, 3rd ed. (Definition 4.1.5, Theorem 4.1.7 and its closing statement, the exercises, the notes to Chapter 5): paywalled publisher.
- Pichorides 1972, *Studia Math.* 44: no copy that could be classified as open.
- The description's statements about lean-SFIT, lean-DLMF and Tau Ceti after the pin: those repositories were not available.

## Source issues

- none

## For the human reviewers

- Not tested: King's *Hilbert Transforms* carries 49 of the 68 source mentions in the README and could not be read; neither the wording nor the arrangement was compared with it, and no locator was checked.
- Licence: the README's "Prior formalization" section credits lean-SFIT (commit `33d8c89`), and the copied line definitions follow its form according to HilbertTransformOnTheLine's `Suggested.lean`; the repository and its licence were not read.
