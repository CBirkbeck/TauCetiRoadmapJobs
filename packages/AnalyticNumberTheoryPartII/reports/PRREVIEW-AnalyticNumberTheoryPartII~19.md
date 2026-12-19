# Review of AnalyticNumberTheoryPartII (pull request #7167 at 76264a5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `7920d6c`. I recomputed the unit-mass normalization of §5.3j, its restatement in §5.3f, the renormalized `Σ_i` of §5.21j with both pairs of residues, and the changed consumer bullet, over ℚ and ℚ(i), against Wright 1985 (p.508 and Proposition 5.3) and against the declarations at the pins; the mathematics is correct and no finding remains. Accepted, with four small corrections (two about untouched text) and one format note, none blocking; the folder's text is the same as at the head the previous review read, so its three small corrections and its format note stand unrepaired and are raised again. Nothing is left for a human to decide beyond one merge-coordination fact.

## C01 — §5.3j now fixes the measures and local zeta integrals that the pinned Tau Ceti declares, but does not name them

An implementer of §5.3j who reads only the item would build `d^×x_v`, `d^×x` and `z(f_v,ω_v,s)` a second time. The pin has them: `TauCeti.unitsHaar` (the Haar measure of `K^×` with unit mass one, `TauCeti/NumberTheory/LocalField/Units/Haar/Basic.lean`), `TauCeti.unitsHaar_eq_smul_unitsFormMeasure` (it equals `(1−q⁻¹)⁻¹|dx/x|` when `dx(O)=1`, which is the new formula of §5.3j), `TauCeti.realUnitsMultHaar` and `TauCeti.complexUnitsMultHaar` (`dx/|x|` and `2dxdy/|z|_ℂ`), `TauCeti.GlobalNumberFields.ideleHaar` with `TauCeti.GlobalNumberFields.ideleHaar_eq_map_prod_restrictedHaar`, and `TauCeti.TateZeta.localZetaIntegral` with `TauCeti.TateZeta.localZetaIntegral_convergent`, `TauCeti.TateZeta.differentiableOn_localZetaIntegral`, `TauCeti.TateZeta.differentiableOn_localZetaIntegral_real` and `TauCeti.TateZeta.differentiableOn_localZetaIntegral_complex`.

The repair is an `*In Tau Ceti:*` line after §5.3j's statement (line 657) with these names; the statement stays as it is.

## C02 — The new step of the §5.21j route uses inputs that its *Needs:* line does not list

The route now derives the mass of `C_F¹` ("Unfolding over `F^×` and Poisson summation (§5.3h) give the residue at `z=1` … as `f̂(0)` times the mass of `C_F¹`"), and the new definition paragraph cites §5.3b for Wright's measure. The mass is finite only because `C_F¹` is compact, and the unfolding integrates over the quotient `C_F`. The *Needs:* line (line 1229) lists neither §5.3b nor the compactness, which the pin has as `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne` (`TauCeti/NumberTheory/NumberField/Global/Ideles/Norm/Compact.lean`).

Appending "§5.3b; §5.3k; Tau Ceti `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne`" to that line repairs it. All three precede §5.21j, so no cycle arises.

## C03 — Untouched text: §5.11 and §5.21q integrate against different `GL₂` measures, and neither states the ratio

A reader cannot tell for which `Z(Φ,u)` the residues of §5.21q hold. The residue at `u=2`, `[Fourier Φ(0)/ρ0+Σ2(Fourier Φ)]/2`, is unchanged when `dg` is replaced by `c·dg`, while `Res Z` is multiplied by `c`, so the formula holds for one `dg` only. §5.11 (line 906) takes the quotient Haar measure of §§5.3k–5.3l, whose torus factors are §5.3j's `d^×x`, for which `C_F¹` has mass `|d_F|^(1/2)κ_F` (`π/2` for ℚ(i)); §5.21 uses Wright's measure of §5.3b, for which that mass is 1. The mismatch is on `main` already, and the description says it is not addressed here. For a separate pull request: say in §5.11 that §5.21 takes `Z` with Wright's `dg` of §5.3b, or state the ratio.

## C04 — Untouched text: the list of consumers of the adelic harmonic analysis (lines 3099–3107) omits three uses of §5.3j

A reader who changes §5.3j and consults this list to find who depends on it misses three roadmaps. GlobalFields §4.3 takes its number-field idele measure from §5.3j (its README, lines 1475 and 1515) and OrbitMeasuresOnAdelicGroups takes `d^×x` and the local zeta integrals from it (its README, lines 19 and 319–332); neither is named in the list. The AdelicAlgebraicGroups bullet (line 3101) names §§5.3f, 5.3k, 5.3l and 5.3m, while its §0.4 at this head takes the idele measure from §5.3j (line 462 there). For a separate pull request: one bullet each for the first two, and "§5.3j's idele measure" added to the third.

## N01 — "which is Wright's measure on `𝔸_F^×` (§5.3b)" in §5.21j (line 1215) would carry Wright's own locator

Wright fixes the mass of `𝔸¹/k^×` as 1 and the idele measure as `d^×λ` times that measure in [103], §1, p.508. §5.3b's locator (§3, pp.514–515) is for the `GL₂` specialization.

## Questions for the author

- §5.3j still cites Tate [129], §§2.3–2.4 (line 668), and the consumers in this pull request describe the measure built on the self-dual one as the variant `N(𝔇_v)^(−1/2)d^×x_v`. Is the citation meant for the local zeta integral only? I could not read Tate's text (a book chapter with no legal copy).

## Verified sound

### Adversarial table

`D` is the absolute discriminant and `V_F = D^(1/2)κ_F`.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.3f normalization sentence (l.607) | q=2, 3; ramified place of ℚ(i) | unit mass `(1−q⁻¹)⁻¹(1−q⁻¹)=1` at every finite v; `B_i=O_v^×` compact, mass 1, so `S₀` is the archimedean places | Holds | None |
| §5.3j `d^×x_v`, unit and shell mass | q=2, 3, 5 | `2·½`, `(3/2)(2/3)`, `(5/4)(4/5)`, all 1; shell `ϖⁿO^×` mass 1 by invariance | Holds | None |
| §5.3j self-dual variant, factor `D^(−1/2)` | ℚ, ℚ(i), ℚ(√5) | `∏N(𝔇_v)^(−1/2)` = `1`, `1/2`, `5^(−1/2)`; equals `D^(−1/2)` | Holds | None |
| §5.3j finite-place Check | q=2, s=2 | `Σ4^(−n)=4/3=(1−¼)⁻¹`; without the factor, `½·4/3=2/3` | True; separates the variants | None |
| §5.3j ℚ(i) Check | `dx_v`; self-dual | `𝔇=(2i)=(1+i)²`, norm 4; `dx(O^×)=½`, `d^×x(O^×)=1`; self-dual: `O` ½, `O^×` ¼, variant ½ = `D^(−1/2)` | True | None |
| §5.3j convergence | `f=1_O`, `σ>0`; `σ=0` | `Σq^(−nσ)=(1−q^(−σ))⁻¹`; diverges at `σ=0` | Holds; half-plane sharp | None |
| §5.21j mass of `C_F¹` | ℚ; ℚ(i) | ℚ: `Ẑ^×` mass 1 = `2·1/2`; ℚ(i): circle `dθ` mass `2π`, divided by `w=4`: `π/2` = `2·(π/4)` | Holds | C02 |
| §5.21j, `μ` is Wright's measure | Wright p.508 | Wright: `𝔸¹/k^×` mass 1, idele measure `d^×λ` times it; `V_F⁻¹d^×x` gives `C_F¹` mass 1 | Holds | N01 |
| §5.21j residue at `z=1` of the product | `f_v` general, χ=1 | finite quotient `(1−q⁻¹)∫f_v(1−q⁻¹)⁻¹dx_v=∫f_vdx_v`; real `∫f dx`; complex `∫f·2dxdy`; total `κ_F D^(1/2)f̂(0)` | Holds | None |
| §5.21j residue at `z=0` of the product | real, complex, finite | real `2f(0)/z` over `Γ_ℝ~2/z`: `f(0)`; complex `2πf(0)/z` over `Γ_ℂ~2/z`: `πf(0)`; finite `f_v(0)`; `Res₁Λ_H=D^(1/2)π^(−r₂)κ`; total `−D^(1/2)κ f(0)` | Holds | None |
| §5.21j residues, ℚ, `e^(−πx²)⊗1_Ẑ` | z=1, 0 | `π^(−z/2)Γ(z/2)ζ(z)`: `1`, `−1`; `f̂(0)=f(0)=1`, `V_ℚ=1` | Holds | None |
| §5.21j residues, ℚ(i), `e^(−2π·z·z̄)⊗1_{O_v}` | z=1, 0 | `(2π)^(1−z)Γ(z)ζ_K(z)`: `π/4=(π/2)(½)`; `2πζ_K(0)=−π/2=−(π/2)·1`; `Σ` has `½`, `−1` | Holds | None |
| §5.21j against Wright Proposition 5.3 | i=1, 2 | Wright: `Res₀=−δ(ω)Φ(0)` or `−δ(ω)∫Φ(0,0,0,u)du`; `Res₁=δ(ω)∫Φ(0,0,0,u)du` or `δ(ω)∫∫Φ(0,0,t,u)`; these are `−f(0)`, `f̂(0)` | Matches, no `κ` factor | None |
| §5.21j pole bullet | χ=`abs^(iτ)` | Part I §2.3a: poles simple at `−iτ`, `1−iτ`, entire otherwise | Matches the supplier | None |
| §5.21q residue at `u=2` (untouched) | `dg↦c·dg` | `Res Z` scales by `c`, the bracket does not | Holds for one `dg` only; on `main` already | C03 |
| §§5.3l–5.3n (untouched, built on §5.3j) | new unit mass | Borel measure formula, Siegel mass `1/(2c²)`, class numbers and `c(z)` factors `N(𝔇_v)^(−1/2)ζ_v(z−1)/ζ_v(z)` (from the self-dual `N`-measure) involve no unit mass | Unaffected | None |
| Consumer bullet, ArithmeticGaloisRepresentations §2.7 (l.3104) | its README at head, l.2073 | `(1−q⁻¹)⁻¹dx/abs(x)` with `vol_dx(O_v)=1`: the same measure | Consistent | None |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.21j | AnalyticNumberTheoryPartI §2.3a | main, README l.1271 | yes | `Λ_H=A^(s/2)L_∞∏L_v`, functional equation, poles at `−it`, `1−it`; names `heckeFiniteFactor`, `heckeArchFactor` |
| §5.21j | AnalyticNumberTheoryPartI §2.5 | main, l.1312 | yes | complex residue at 1 equals `NumberField.dedekindZeta_residue` |
| §5.21j | AnalyticNumberTheoryPartI §2.21 | main, l.1640 | yes | convexity bound in the strip; use unchanged |
| §5.21j | AnalyticNumberTheoryPartI §0.23a | main, l.547 | yes | Gamma remainder; use unchanged |
| §5.21j | Mathlib `NumberField.dedekindZeta_residue` | `Mathlib/NumberTheory/NumberField/DedekindZeta.lean` | yes | `2^r₁(2π)^r₂Rh/(w√D)`, so `D^(1/2)κ=2^r₁(2π)^r₂hR/w` |
| §5.3j | AnalyticNumberTheoryPartI §2.3a | main, l.1271 | yes | named as the route of §5.21j's continuation |
| §5.3f (changed paragraph) | none | — | — | the paragraph cites only §§5.3g and 5.3j of this roadmap and Mathlib `MeasureTheory.Measure.addHaarMeasure` |
| 5.3 | AnalyticNumberTheoryPartI §2.3a | main, README l.1271, "Hecke continuation and functional equation" | yes | changed §5.3j hands the continuation of products of local integrals to §5.21j through it |
| 5.3 | GlobalNumberFields Layers 4 and 5 | main, `Completed/GlobalNumberFields` | yes | cited by the untouched *Needs:* of §5.3h; the change does not alter the use |
| 5.21 | AnalyticNumberTheoryPartI §§2.3a, 2.5, 2.21, 0.23a | main, README l.1271, l.1312, l.1640, l.547 | yes | all in changed §5.21j; the rows under §5.21j above |

### Counts

- Earlier remarks: the previous review (at 01b395a) raised no finding; its C01, C02, C03 and N01 are not repaired, since the folder's text is identical at this head (`git diff 01b395a 76264a5` is empty for the folder), and are C01, C02, C03 and N01 here.
- Source locators read: Wright 1985 [103], p.508 (Wright85 lines 286–292; printed page from the running head, line 254), the definitions of `Σ_i` and Proposition 5.3, pp.521–522 (lines 815–847).
- Library declarations opened at the pins: Mathlib `NumberField.dedekindZeta_residue`, `Complex.Gammaℝ`, `Complex.Gammaℂ`; Tau Ceti: the twelve declarations named in C01 and C02.
- Cross-roadmap citations resolved: 4 sections of AnalyticNumberTheoryPartI on `main`; the uses of §5.3j in the six sibling folders at this head (AdelicAlgebraicGroups, ArithmeticGaloisRepresentations, AutomorphicLFunctionsAndLocalFactors, GlobalFields, GrossZagierAndArithmeticHeights, OrbitMeasuresOnAdelicGroups) agree with the new unit mass 1; GlobalFields' ℚ(i) Check (ratio 2) agrees with §5.3j's.
- Record: headings, layer ids and Lean declarations are the same at the merge base and the head; `Suggested.lean` is unchanged.
- Automatic checks, rerun at this head: all pass except the rule on changes outside the folder (set aside below). Dependency check output: `depcheck: 46 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 14 "declaration uses `sorry`" warnings and nothing else; the file is unchanged since the merge base, and the 31 elaborated signatures were compared with the README when it was accepted on `main`. No one-tactic probe was needed: the change touches no declaration.
- Hidden characters in the README: none found.

Downstream use: `Σ_i(ω,Φ,z)` of §5.21j as consumed by §§5.21l and 5.21n–5.21q, 5 clauses: `f=T_i(MωΦ)` → §5.21i and §5.3h; the measure `μ` → §5.3j and Mathlib `NumberField.dedekindZeta_residue`; `C_F¹` has `μ`-mass 1 → the route of §5.21j with `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne` (C02); continuation and poles → AnalyticNumberTheoryPartI §2.3a; the residue values → AnalyticNumberTheoryPartI §2.5.

Overlap check: read AnalyticNumberTheoryPartI (main), AutomorphicSpectralTheory (main) and ArithmeticStatisticsPartV (main); nothing shared with the change. The idele measure and the local zeta integrals have one owner, §5.3j; AdelicAlgebraicGroups §0.4, GlobalFields §4.3 and OrbitMeasuresOnAdelicGroups cite it at this head. No other open pull request changes this folder.

Source independence: changed passages only; 9 added lines compared with 1 source (Wright 1985, pp.508 and 521–522), none shared (the common content is formulas); largest share Connes–Marcolli [112], 58 of 286 numbered citations; contents not compared, since the change adds, removes or reorders no layer.

Research link: §§5.21–5.21v are the continuation and residues of the adelic Shintani zeta function of binary cubic forms (Wright 1985; Datskovsky–Wright 1986), used by Lemke Oliver–Wang–Wood (2021) for 3-torsion in class groups; Layer 6 is the Bost–Connes system (Connes–Marcolli 2008). Rests on the README's summary and references and on Wright's text.

Scope: mainstream mathematics — analytic number theory; the change adds no section, target or source. Sources: Wright, Math. Ann. 270 (1985), and Datskovsky–Wright, J. reine angew. Math. 367 (1986), verified on their GDZ title sheets; Heath-Brown, Acta Arith. 72 (1995), from its ICM archive URL; Connes–Marcolli, AMS Colloquium Publications 55 (2008), from the manifest.

## Not verifiable

- Tate [129], §§2.3–2.4, and Ramakrishnan–Valenza [130], Chapter 7, cited by §5.3j on an unchanged line: no legal copy; not read.
- The seeded sample (4.2, 4.6, 5.16, 5.20, 5.26, 6.6, 6.24, 6.28, 6.29, 6.34, 6.35, 6.37, 6.40, 6.43, 6.45) lies outside the changed and affected passages and was not re-read; the README flags no locator as unverified in the changed passages.
- Wright's text is an OCR of a scan; the displayed formulas of Proposition 5.3 were read through OCR noise, and the residues were checked against the computations of the table as well.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folder flagged the files of the six other roadmap folders this pull request revises; they are the pull request's own, each with a review of its own, and the rule protects against stray edits to other roadmaps, which these are not.

## Source issues

- none

## For the human reviewers

- Other open pull requests revise the consumer folders this pull request brings into line (the description's shared-folders list names #2772, #3027, #4629, #4856, #5417, #6701, #6712, #7026); whichever merges after this one must keep §5.3j's unit mass 1 in its text of those folders.
