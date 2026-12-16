# Review of HeightsForLogSingularMetrics (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HeightsForLogSingularMetrics/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `2eed295`. The one changed line, in References, makes Maillot's *Un calcul de Schubert arithmétique* (Duke Math. J. 80 (1995)), in place of his memoir on toric varieties, the background for 14.2; I checked its data and subject (the arithmetic Schubert calculus and Plücker heights of Grassmannians that 14.2 (d) bounds) against Tamvakis's paper, recomputed the Checks of 14.2, and confirmed that no layer, item or `Suggested.lean` declaration changes. Accepted, with no finding, small correction or format note; the one error found is in Tamvakis's table for the full flag variety of `ℤ³` (Source issues), where the README's values `x₀²x₁² = −3/4` and height `41/2` are the correct ones. Two facts are left to the human reviewers.

## Previous findings

- None to repair. The previous review (of this folder in #3027, at f0da4ff) had no finding. Its format note, about two declarations named without their files in 4.3a (d), concerns text that #3027 adds; this head carries `main`'s 4.3a, which does not contain those names.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| References: the new Maillot entry (changed line) | Tamvakis's bibliography entry [Ma], his §1 and §10; zbMATH record | Duke Math. J. 80 no. 1 (1995), 195–221 on both sides; subject: Arakelov Chow ring, arithmetic Schubert calculus, rational Plücker height of Grassmannians | holds; apt for 14.2 (d) |
| References: the replaced memoir as background for 14.2 | is `Fl₃` toric? | `dim Fl₃ = 3`, but `Aut(Fl₃) = PGL₃ ⋊ ℤ/2` has maximal torus of rank 2 < 3: not toric | the correction is justified |
| 14.2 Check, `N = 3`: `x₀²x₁² = −3/4` | `Fl₃` as the divisor `Σx_iy_i` of bidegree (1,1) in `ℙ²×ℙ²`, `h₁ = −x₀`, `h₂ = x₂` | `ĥ(h₁²h₂²) = 5/4 + 5/4 + E[log‖s‖] = 5/2 − 3/4 = 7/4`; `x₀²x₁² = h₁²(h₁−h₂)² = 0 − 5/2 + 7/4 = −3/4` | README holds; Tamvakis prints `−1/4` |
| 14.2 Check: `41/2` at `λ = (2,1,0)` | pluri-Plücker `O(1,1)` on `Fl₃` | `ĥ_{ℙ²×ℙ²}((a+b)⁵) = 2·10·5/4 = 25`; `∫log‖s‖(ω₁+ω₂)⁴ = 6·(−3/4)`; `25 − 9/2 = 41/2`; README polynomial `½·1·1·41 = 41/2` | README holds; Tamvakis prints `65/2` |
| 14.2 (b), walls at `N = 3` | `b = 0`; `a = b` | `½b(a−b)(10a²+ab−b²) = 0` on both; at `a = b`, `ℓ = a·h₂` is pulled back from `ℙ²_ℤ` (absolute dimension 3), so `h₂⁴ = 0` | holds |
| 14.2 Check against 14.1 (a), `N = 3` | `s = a+b`, `u = a−b`, `D+1 = 4`, `deg ℓ³ = 3ab(a−b)`: `g₁ = ¾s²`, `g₃ = −¾` | 14.1: `4·½·g₁u² + 4·⅓·g₃u⁴ = (3/2)s²u² − u⁴`; 14.2: `½u²(a²+10ab+b²) = (3/2)s²u² − u⁴` | holds |
| 14.2 (d), `q = 1` | `N = 2`; `N = 3`; general `N` | `log 2 ≥ ½`; `(3/2)·log 3 ≈ 1.648 ≥ 5/4`; `½(N·H_{N−1} − N + 1) ≤ ½N·log N`, as `N·log(N/(N−1)) ≥ 1` | holds |
| 14.2 (a), `N = 2` | `p₁ = x₀ + x₁` | `x₀ = −ĉ₁(Ō(1))`, `x₁ = ĉ₁(Ō(1))`; sum `0`, `det ℤ²` trivial with a generator of norm 1 | holds |

The changed line cites no roadmap. The rows below are the supplier citations of 14.2, the section the line supports, resolved on `main` at c37ec46.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.2 | HeightsRationalPointsAndObstructions §5.17a | yes | yes | `arithmeticIntersection` through the divisor action, with the `−½∫g∏c₁` term; 14.2 uses its multilinear extension |
| 14.2 | HeightsRationalPointsAndObstructions §5.17f | yes | yes | `successiveMinima_inequality` and `pointwiseNonnegative_cycleNonnegative`, for ample semipositive bundles; used for regular dominant `λ` and for (d) |
| 14.2 | SchubertGeometry S1.1 | yes | yes | flags of a finite locally free module as a closed incidence subscheme of a product of Grassmannians |
| 14.2 | AlgebraicModuliForArithmeticGeometry §1.3 | yes | yes | `plucker`: `Gr_d(E) → P(∧^dE)` pulling `O(1)` back to `det Q`, compatible with base change |

- Sources: the Maillot entry was checked against Tamvakis's bibliography and introduction (arXiv v1). Tamvakis's §9.2 table and height were checked for internal consistency: the entries for `x̂₁²x̂₂x̂₃`, `x̂₁x̂₂²x̂₃` and `x̂₁x̂₂x̂₃²` sum to `−6/4` against `0`, and `(x̂₁+x̂₂)⁴` from its first column gives `3`, not `0`. Both were then checked against an independent computation through the incidence divisor.
- Record: the README at the merge base and at this head differ only in line 275. No heading, layer id, item or Lean declaration changes. #3027's head carries the same entry, at its line 321.
- Library: no declaration opened; the change touches no Lean, and `Suggested.lean` declares nothing, so there is no signature to compare and nothing to probe for padding.
- Downstream-use check: not run, as this is a review of a change that alters no statement.
- Automatic checks: the worker's checks all passed. My own run reported only the files of the pull request's other folders (set aside below). All 14 files changed outside this folder lie in folders the pull request owns.
- Dependency check: `depcheck: 38 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message.

Overlap check: I read ChowFormsAndHeightsOfSubvarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties on `main`, and this roadmap at #3027's head. The change adds no object. Heights of flag varieties belong to this roadmap (14.2), which ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties leaves here. The height of `ℙ(J^∨)` belongs to ChowFormsAndHeightsOfSubvarieties 6.2, which this roadmap cites. #3027 also changes this README and conflicts with this head in other lines while carrying the same Maillot entry. By the split the description states, this part merges first and #3027 is rebased on it.

Source independence: changed passages only; 1 passage compared (the new bibliographic entry) with 1 source (Tamvakis 1999, its entry [Ma]), sharing only the title, journal, volume and year that the facts force; largest share [FormalProof], 49 file locators of about 74; contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 0 and 4 extend the arithmetic intersection and volume theory of Gillet–Soulé (1990), Zhang (1995) and Moriwaki (2009) to log-log singular metrics. 14.2 continues the heights of Grassmannians and flag varieties of Maillot (1995) and Tamvakis (1999), and 16.1 sharpens Bost (1996). Rests on the README's overview and References and on Tamvakis's §1.

## Not verifiable

- Maillot (1995) itself: Duke Math. J. is not open and I found no arXiv version. Its data and subject were checked against Tamvakis's bibliography and introduction and the zbMATH record (Zbl 0867.14024).
- Tamvakis, Math. Ann. 314 (1999): the published version was not read (paywalled), only arXiv alg-geom/9611006v1, so whether the §9.2 table was corrected in print is unknown.
- The [FormalProof] declarations cited in 14.2 (d) were not reopened: the change does not touch them.

Automatic checks set aside as false positives: my own run of the checks reported the 14 files that the pull request changes in its other roadmap folders as changes outside this folder; each of those folders is the pull request's own.

## Source issues

- **Error** in Tamvakis 1999 (arXiv alg-geom/9611006v1) at §9.2, the table of arithmetic Chern numbers of `F_{1,2,3}`, preprint p. 23: the source says `4·deg(x̂₁²x̂₂²) = −1`, with the entries `211`, `121`, `202` and their mirrors following from it, and the pluri-Plücker height `65/2`; it should be `−3` (so `211 = 112 = −2`, `121 = 4`, `202 = 7`), as `x̂₁+x̂₂+x̂₃ = 0` and the table's own `x̂₃⁴ = 0` force, and the height `41/2`; affects a stated result.

## For the human reviewers

- Not tested: [FormalProof], the public Lean repository of the announced proof, has the largest share of the locators (49 file locators against about 25 into published sources). This round compared only the changed line with its sources; the arrangement was not compared.
- Scope fact: the roadmap's purpose is stated through [Announcement] (Alpöge, 20 November 2026) and [FormalProof], neither of them refereed. Its layers rest on refereed sources cited in References (Gillet–Soulé 1990, Zhang 1995, Moriwaki 2009, Bost 1996).
