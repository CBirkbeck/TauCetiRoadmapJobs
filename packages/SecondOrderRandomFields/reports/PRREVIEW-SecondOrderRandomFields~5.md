# Review of SecondOrderRandomFields (pull request #3226 at bdf1d87)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 67 lines changed since `ebeb2a9` (all in the README) finds the three format notes of the previous review repaired and no defect in the changed passages. The reworded Check of 5.1 was recomputed and holds in every draw, for a reason that is also a proof; the new supplier entry for MathematicalStatisticsFoundations §9.6 and the new downstream consumer ScatteredDataKernelInterpolation were read at their texts and agree with what is said of them. There are no findings, no small corrections and one format note, not blocking. Four points remain for the human reviewers, unchanged from the previous review.

## N01 — Six places still say "the higher-spheres roadmap" where the rest of the text now names it

The change replaced the descriptive phrases by the names SpecialFunctionsHigherSpheres and SpecialFunctionsMotionGroupsBessel in the overview, the Conventions, the scope section and the supplier contracts; the Conventions (line 111), 7.1 (lines 820 and 825), the Dependencies of Layer 7 (line 917), the LaguerreJacobi contract (line 1057) and "Beyond this roadmap" (line 1157) keep the older phrase. Would read with the names there as well.

## Previous findings

The previous review had no finding and no small correction; its three format notes are accounted for here.

- N01 — repaired: "has, in every draw, a positive smallest eigenvalue for `α = 0.5` and `α = 1` … and a negative one for `α = 2.5` … For one draw the three nonzero values are, for instance, `0.61`, `0.34` and `−5.08`."
- N02 — repaired: "by continuity of `f ↦ E I(f)` on `L²(F)`."
- N03 — repaired: a `### From MathematicalStatisticsFoundations` entry states what §9.6 owns and that "No statement here is derived from it"; the Dependencies of Layer 1 list §9.6 "cited in 1.3–1.4 for a centred field on `ℤ`".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.1 Check on `‖h‖^α` (reworded) | 300 draws of 12 normal points of `ℝ³`, Helmert basis of `∑a = 0`, Jacobi eigenvalues | smallest eigenvalue min/median/max: `α=0.5`: `0.31/0.65/0.89`; `α=1`: `0.09/0.39/0.71`; `α=2`: `−1·10⁻¹⁴…−1·10⁻¹⁵`, rank `3` always; `α=2.5`: `−19.6/−6.8/−3.0` | true in every draw; `0.61`, `0.34`, `−5.08` lie in the ranges | none |
| 5.1 Check, "in every draw" for `α = 2.5` | subspace `∑a = 0`, `∑aᵢsᵢ = 0` | dimension `12 − 1 − 3 = 8 > 0`; there `∑aᵢaⱼ‖sᵢ−sⱼ‖^{2.5} > 0` (order-2 conditional positivity for `2 < α < 4`), so the form is negative | sign forced for distinct points in general position | none |
| 5.1 Check, `α = 2` | `∑a = 0` | `−∑aᵢaⱼ‖sᵢ−sⱼ‖² = 2‖∑aᵢsᵢ‖²`; rank `≤ 3` on an 11-dimensional space, so smallest eigenvalue `0` | as stated | none |
| 2.2 converse, route sentence | `f ∈ L²(F)`, `I` an isometry into `L²(P)` | `|E I(f)| ≤ ‖I(f)‖_{L²(P)} = ‖f‖_{L²(F)}`: the map is continuous on `L²(F)` | corrected space is the right one | none |
| 1.3–1.4 against MathematicalStatisticsFoundations §9.6 | `G = ℤ`, `H = L²(P)`, centred `Z` | `⟪Z s, Z t⟫ = cov(Z s, Z t)`; §9.6's `⟪X s, X t⟫ = ⟪X 0, X(t−s)⟫` is 1.3's condition; its matrix `(γ(j−i))` is the positive-definiteness conjunct of 1.4 | contract as stated | none |
| Downstream: ScatteredDataKernelInterpolation 1.3, 1.4 | its uses of 3.1, 3.3, 3.4 | 3.1: strictness for `d ≥ 2`, non-constant `φ ∈ Φ_d`; 3.3: completely monotone criterion for `Φ_∞`; 3.4: `(1 − t/a)₊^ν ∈ Φ_n` iff `ν ≥ (n+1)/2`; `ℓ ≥ ⌊d/2⌋+1 ≥ (d+1)/2` | each is what this README states; the strict forms are owned there only | none |

The rows for the statements the change does not touch stand as in the previous review, of `ebeb2a9`.

- Source locators checked against the text: 0; the changed passages add or alter no source locator.
- Roadmap texts opened: MathematicalStatisticsFoundations on main, §9.6 (README line 1520); SpecialFunctionsHigherSpheres on main, headings 3.1, 4.1, 4.2, 4.3 (lines 300, 432, 463, 486); SpecialFunctionsMotionGroupsBessel on main, headings 5.3 and 6.1 (lines 630, 660); ScatteredDataKernelInterpolation at its open head, 1.3, 1.4, its scope and its contract for this roadmap (lines 197–262, 725, 818).
- Cross-roadmap citations resolved: 7 in the changed passages (§9.6; §§3.1, 4.1–4.3 of SpecialFunctionsHigherSpheres; §§5.3, 6.1 of SpecialFunctionsMotionGroupsBessel; 1.3 and 1.4 of ScatteredDataKernelInterpolation); all exist where cited, and the three relative links point to folders on main.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no upward or cyclic line. ScatteredDataKernelInterpolation is a consumer, named only in the overview and under "Downstream consumers".
- Elaboration: `Suggested.lean` (unchanged since `ebeb2a9`) elaborates at the pins with 75 `sorry` warnings and the output of its `#check` lines, no error; no `set_option`, no `lemma`, a single `import Mathlib` with `TauCeti.*` modules.
- Padding and signatures: no Lean statement changed, so the one-tactic probe and the comparison of elaborated types were not repeated.
- The pull request's title and description read against this head: the consumer ScatteredDataKernelInterpolation (§§3.1, 3.3, 3.4), §9.6 as cited in §§1.3–1.4, the count of 75 targets and one proved helper, and the pins agree; nothing to correct. No file changed outside the folder.
- Automatic checks: one form check reported, set aside below; the targeted build and the dependency check pass.

Overlap check: read ScatteredDataKernelInterpolation, MathematicalStatisticsFoundations, SpecialFunctionsHigherSpheres (scope and the cited sections; PowerSpectraAndWienerKhinchin and the other closest roadmaps stand as read in the previous review); the semidefinite theorems on `Φ_d` and `Φ_∞` and the strictness of non-constant members of `Φ_d`, `d ≥ 2`, are owned here (3.1, 3.3, 3.4) and consumed by ScatteredDataKernelInterpolation, which owns only the strict forms of Askey's and Schoenberg's theorems; second-order stationarity on `ℤ` is owned by MathematicalStatisticsFoundations §9.6 and cited; the zonal polynomials are owned by SpecialFunctionsHigherSpheres and consumed.

Source independence: changed passages only; 0 passages compared with 0 sources, since the changed passages are the roadmap's own bookkeeping and a recomputed Check and restate no source; largest share Stein (1999), as in the previous review, text and contents not readable; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 3 and 7 are Schoenberg's characterizations (1938, 1942) as used by Gneiting (2013) for covariances on spheres; Layer 6 is Gneiting's (2002) nonseparable construction; Layer 4 is the Matérn model of Stein (1999). Rests on the README's citations and on the text of Gneiting (2013).

## Not verifiable

- All items stand as in the previous review (the printed page `1331` in the Check of 3.2; Stein, §2.5, p. 23, and Adler–Taylor, Theorem 5.4.2, p. 110, both paywalled; the sentence of "Prior formalization" about lean-MSSS); the change touches none of them.

Automatic checks set aside as false positives: the section heading of `Suggested.lean` that is followed only by `#check` lines was reported as a heading with no declaration under it; the lines pin library declarations, which the form allows.

## Source issues

- none

## For the human reviewers

- **Not tested.** Stein (1999) has the largest share of the locators (27 of about 134) and could not be read; wording and arrangement were compared only with Gneiting (2013), in the earlier rounds.
- **Licence.** 54 declaration names of `Suggested.lean` coincide with names in `MSSS/RandomFields/` of github.com/bjbraams/lean-MSSS at 6826ba2, which the README gives as Apache-2.0 and by the pull request's author.
- **Scope.** Ten of eleven sources are textbooks, a handbook and lecture notes of spatial statistics; the refereed research articles cited are Gneiting (2002) and Gneiting (2013).
- **Ownership.** For `d = 1` (and `m = 1` in 2.3) the spectral measure, isometry and derivative criterion are stated both here and in the open PowerSpectraAndWienerKhinchin; the README's scope section keeps both, each in its own generality, rather than one citing the other.
