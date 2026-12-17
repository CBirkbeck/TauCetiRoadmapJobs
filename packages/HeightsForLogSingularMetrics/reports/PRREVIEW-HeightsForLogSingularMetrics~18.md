# Review of HeightsForLogSingularMetrics (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HeightsForLogSingularMetrics/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `2eed295`. The one changed line, in References, names Maillot's *Un calcul de Schubert arithmétique* (Duke Math. J. 80 (1995)) in place of his memoir on toric varieties as background for 14.2; I checked its bibliographic data against the Crossref record and Tamvakis's bibliography, its subject against Tamvakis's text, recomputed every value in the Checks of 14.2 from the incidence divisor in `ℙ²×ℙ²`, and confirmed that no layer, item or Lean declaration changes. Accepted, with no finding, small correction or format note. One error in a source is recorded (Tamvakis's table for the full flag variety of `ℤ³`, where the README's values are the correct ones), and two facts are left to the human reviewers.

## Previous findings

- None to repair. The previous review read this same head and had no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| References: the new Maillot entry (changed line) | Crossref record; Tamvakis's entry [Ma] and his §1, §10 | Duke Math. J. 80 no. 1 (1995), 195–221 on all three; subject: arithmetic Chow ring and Schubert calculus of Grassmannians, Plücker heights | holds; apt for 14.2 (d) |
| References: the replaced memoir as background for 14.2 | is `Fl₃` toric? | `dim Fl₃ = 3`; a maximal torus of `PGL₃` has rank 2 < 3 | not toric; the replacement is justified |
| 14.2 Check, `N = 3`: the five monomials | `Fl₃ = div(Σx_iy_i) ⊂ ℙ²×ℙ²`, `x₀ = −h₁`, `x₁ = h₁−h₂`; `E[log‖s‖] = ∫₀¹(1−t)log t dt = −3/4` | `h₁³h₂ = h₁h₂³ = 5/4`, `h₁²h₂² = 5/2 − 3/4 = 7/4`; so `x₀⁴ = 0`, `x₀³x₁ = 5/4`, `x₀²x₁² = −3/4`, `x₀x₁³ = −1/4`, `x₁⁴ = −5 + 21/2 − 5 = ½` | README holds |
| 14.2 Check: `ĥ(ℓ_λ⁴)` and `41/2` | `ℓ_λ = u·h₁ + b·h₂`, `u = a − b` | `5u³b + (21/2)u²b² + 5ub³ = ½ub(10u²+21ub+10b²)`; README `10a²+ab−b² = 10u²+21ub+10b²`; at `(2,1,0)`: `½·41 = 41/2` | holds; Tamvakis prints `65/2` |
| 14.2 (b), walls at `N = 3` | `b = 0`; `a = b` | both sides `0`: `ℓ = a·h₁` resp. `a·h₂`, and `h₁⁴ = h₂⁴ = 0` | holds |
| 14.2 Check: symmetrisation | `ĥ(a,b) + ĥ(b,a)` | `½(a−b)(a³+9a²b−9ab²−b³) = ½(a−b)²(a²+10ab+b²)` | holds |
| Examples: `Ξ̂⁴ = −8` on `Fl₃ → ℙ²` | `ĉ₁(Ξ̄) = x₂ − x₁ = 2h₂ − h₁` | `−32·(5/4) + 24·(7/4) − 8·(5/4) = −40 + 42 − 10 = −8` | holds; agrees with 14.1 |
| 14.2 (d), `q = 1`, `N = 2` | `ℙ¹` | bound `2·1·½·log 2 ≈ 0.693`; true value `½` | holds |
| 14.2 (a), `N = 2` | `p₁ = x₀ + x₁` | `−ĉ₁(Ō(1)) + ĉ₁(Ō(1)) = 0` | holds |

The changed line cites no roadmap. The rows below are the supplier citations of 14.2, the section the line supports, resolved on `main` at b7f7393.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.2 | HeightsRationalPointsAndObstructions §5.17a | yes | yes | the arithmetic divisor action; 14.2 uses its multilinear extension |
| 14.2 | HeightsRationalPointsAndObstructions §5.17f | yes | yes | `successiveMinima_inequality` and `pointwiseNonnegative_cycleNonnegative`, for ample semipositive bundles, as 14.2 (c) says |
| 14.2 | SchubertGeometry S1.1 | yes | yes | flags of a finite locally free module and their incidence |
| 14.2 | AlgebraicModuliForArithmeticGeometry §1.3 | yes | yes | `plucker`: `Gr_d(E) → P(∧^dE)`, pulling `O(1)` back to `det Q` |

- Sources: 3 locators checked against text: Tamvakis's entry [Ma] (tamvakis-1999 lines 1046–1047), his §9.2 table and height (lines 925–941, preprint pp. 23–24), and the Crossref record of Maillot's paper (DOI 10.1215/S0012-7094-95-08008-9).
- Seeded sample: of the six targets only 14.2 lies in text the change affects; it is the row group above. 0.4, 4.3a, 4.3b, 14.1 and 16.1 are untouched and unaffected.
- Record: the README at the merge base, on `main` now, and at this head differ only in line 275. No heading, layer id, item or Lean declaration changes. #3027's head carries the same entry.
- Library: no declaration opened; the change touches no Lean, and `Suggested.lean` declares nothing, so there is no signature to compare and nothing to probe for padding.
- Downstream-use check: not run, as this is a review of a change that alters no statement.
- Automatic checks: the worker's checks all passed. My own run reported only the files of the pull request's other folders (set aside below). All 14 files changed outside this folder lie in folders the pull request owns.
- Dependency check: `depcheck: 39 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message.

Overlap check: read ChowFormsAndHeightsOfSubvarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties on `main`; nothing shared by the change. Heights of flag varieties stay with this roadmap (14.2), which ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties cites. #3027 also changes this README and carries the same Maillot entry; the description states that whichever of the two merges second is rebased on the first.

Source independence: changed passages only; 1 passage compared (the new bibliographic entry) with 1 source (Tamvakis 1999, its entry [Ma]), sharing only the title, journal, volume and year that the facts force; largest share [FormalProof], 49 file locators of about 74; contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 0 and 4 extend the arithmetic intersection and volume theory of Gillet–Soulé (1990), Zhang (1995) and Moriwaki (2009) to log-log singular metrics; 14.2 continues the heights of Grassmannians and flag varieties of Maillot (1995) and Tamvakis (1999); 16.1 sharpens Bost (1996). Rests on the README's overview and References and on Tamvakis's §1.

## Not verifiable

- Maillot (1995) itself: Duke Math. J. is not open and I know of no arXiv version. Its data and subject were checked against the Crossref record and Tamvakis's bibliography, introduction and §10.
- Tamvakis, Math. Ann. 314 (1999): the published version was not read (paywalled), only arXiv alg-geom/9611006v1, so whether the §9.2 table was corrected in print is unknown.
- The [FormalProof] declarations cited in 14.2 (d) were not reopened: the change does not touch them.

Automatic checks set aside as false positives: my own run of the checks reported the 14 files that the pull request changes in its other roadmap folders as changes outside this folder; each of those folders is the pull request's own.

## Source issues

- **Error** in Tamvakis 1999 (arXiv alg-geom/9611006v1) at §9.2, the table of arithmetic Chern numbers of `F_{1,2,3}`, preprint p. 23, and the height on p. 24: the source says four times the number for exponents `220` is `−1`, with `211 = 112 = −4`, `121 = 2`, `202 = 9`, and the pluri-Plücker height `65/2`; it should be `−3`, with `211 = 112 = −2`, `121 = 4`, `202 = 7` (the printed `211 + 121 + 112 = −6` contradicts `x̂₁+x̂₂+x̂₃ = 0`), and the height `41/2`; affects a stated result.

## For the human reviewers

- Not tested: [FormalProof], the public Lean repository of the announced proof, has the largest share of the locators (49 file locators against about 25 into published sources). This round compared only the changed line with its sources; the arrangement was not compared.
- Scope fact: the roadmap's purpose is stated through [Announcement] (Alpöge, 20 November 2026) and [FormalProof], neither of them refereed. Its layers rest on refereed sources cited in References (Gillet–Soulé 1990, Zhang 1995, Moriwaki 2009, Bost 1996).
