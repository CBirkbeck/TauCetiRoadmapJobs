# Review of AnalyticNumberTheoryPartII (pull request #7167 at 01b395a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `7920d6c`. I checked the new unit-mass normalization of §5.3j, its restatement in §5.3f, the renormalized `Σ_i` of §5.21j with both pairs of residues, and the changed consumer bullet. The checks were computations over ℚ, ℚ(i) and ℚ(√5), Wright 1985 at p.508 and Proposition 5.3 (pp.521–522), LOWW Proposition 3.7, and the declarations at the pins. The mathematics is correct, and it repairs a real inconsistency on `main`: §5.21j's sums had residues `κ_F f̂(0)` while §§5.21k–5.21q use Wright's sums, whose residues are `f̂(0)`. Accepted, with three small corrections (one about untouched text) and one format note, none blocking. A merge-coordination fact about other open pull requests is noted for the human reviewers.

## C01 — §5.3j now fixes exactly the measures and local zeta integrals that the pinned Tau Ceti declares, but does not name them

Without the names, an implementer of §5.3j would build `d^×x_v`, `d^×x` and `z(f_v,ω_v,s)` a second time. The record rules ask a realised item to name its declarations.

The pin has all of them:
- `TauCeti.unitsHaar` gives `O^×` mass one (`TauCeti/NumberTheory/LocalField/Units/Haar/Basic.lean`).
- `TauCeti.unitsHaar_eq_smul_unitsFormMeasure` identifies it with `(1−q⁻¹)⁻¹|dx/x|` for `dx(O)=1`, which is the new formula of §5.3j.
- `TauCeti.realUnitsMultHaar` and `TauCeti.complexUnitsMultHaar` are `dx/|x|` and `2dxdy/|z|_ℂ`.
- `TauCeti.GlobalNumberFields.ideleHaar` is the idele measure, with `TauCeti.GlobalNumberFields.ideleHaar_eq_map_prod_restrictedHaar` for the restricted product of the local measures.
- `TauCeti.TateZeta.localZetaIntegral` is the local zeta integral, with:
  - `TauCeti.TateZeta.localZetaIntegral_convergent` and `TauCeti.TateZeta.differentiableOn_localZetaIntegral` at finite places;
  - `TauCeti.TateZeta.differentiableOn_localZetaIntegral_real` and `TauCeti.TateZeta.differentiableOn_localZetaIntegral_complex` at the archimedean places.

The repair is an `*In Tau Ceti:*` line after §5.3j's statement (line 657) listing these names. The statement stays.

## C02 — The new step of the §5.21j route uses inputs that its *Needs:* line does not list

The route now derives the mass of `C_F¹`: "Unfolding over `F^×` and Poisson summation (§5.3h) give the residue at `z=1` … as `f̂(0)` times the mass of `C_F¹`". This needs two more inputs:
- **Compactness of `C_F¹`.** The Poisson error term is integrated over `C_F¹`, and that mass is finite only because `C_F¹` is compact.
- **§5.3b.** The new definition paragraph cites it for Wright's measure.

The *Needs:* line (line 1229, unchanged) lists neither. The compactness exists at the pin as `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne`, in `TauCeti/NumberTheory/NumberField/Global/Ideles/Norm/Compact.lean`.

The repair is to append to the *Needs:* line: "§5.3b; Tau Ceti `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne`". Adding §5.3k as well would cover the quotient measure on `C_F` that the unfolding uses. Both sections come before §5.21j, so no cycle arises.

## C03 — Untouched text: §5.11 and §5.21q integrate against different `GL₂` measures, and nothing states the ratio

A reader cannot tell for which `Z(Φ,u)` the residues of §5.21q hold.

**Why the formula fixes one `dg`.** The residue at `u=2`, `[Fourier Φ(0)/ρ0+Σ2(Fourier Φ)]/2`, does not change when `dg` is multiplied by `c`, while `Res Z` does.

**Why the two measures differ.**
- §5.11 takes `dg` from §5.3l, which is built on §5.3j's `d^×x`. That measure gives `C_F¹` mass `|d_F|^(1/2)κ_F`, which is `π/2` for ℚ(i).
- Wright's `dg` (§5.3b; [103] p.508) gives `C_F¹` mass 1.
- So the two `GL₂` measures differ by a rational multiple of `(|d_F|^(1/2)κ_F)²`, and that is not 1 for ℚ(i).

The mismatch predates this change: on `main` the factor involved `κ_F²`. The description says it is "Not addressed here". The repair belongs in a separate pull request: say in §5.11 that §5.21 takes `Z` with Wright's `dg` of §5.3b, or state the ratio.

## N01 — The identification "which is Wright's measure on `𝔸_F^×` (§5.3b)" in §5.21j (line 1215) would carry Wright's own locator

Wright normalizes `𝔸¹/k^×` to mass 1 in [103], §1, p.508, and puts `|d^×x|_𝔸 = d^×λ` times that measure there. §5.3b's locator (§3, pp.514–515) is for the `GL₂` specialization, not for this normalization.

## Questions for the author

- §5.3j still cites Tate [129], §§2.3–2.4 (line 668). The consumers in this pull request describe Tate's local measure as the self-dual variant `N(𝔇_v)^(−1/2)d^×x_v`, not the new `d^×x_v`. Is the citation for the local zeta integral only, or for the measure too? I could not open Tate's text, which is a paywalled book chapter.

## Verified sound

### Adversarial table

`D_F` stands for the absolute discriminant, `V_F = D_F^(1/2)κ_F`.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.3f normalization sentence (l.607) | ℚ_p; q=2; ramified ℚ(i) at 2 | unit mass `(1−q⁻¹)⁻¹(1−q⁻¹)=1` at every finite v; §5.3f hypotheses met | Holds | None |
| §5.3j `d^×x_v`, unit mass | q=2, 3, 5 | `2·½=1`, `(3/2)(2/3)=1`, `(5/4)(4/5)=1`; shell `ϖⁿO^×` mass 1 by invariance | Holds | None |
| §5.3j self-dual variant, global factor `D_F^(−1/2)` | ℚ(i), ℚ(√2), ℚ(√5), ℚ | `∏N(𝔇_v)^(−1/2)`: `1/2`, `8^(−1/2)`, `5^(−1/2)`, `1`; equal to `D_F^(−1/2)` | Holds | None |
| §5.3j convergence (l.659) | `f=1_O`, real `σ>0`; `σ=0` | `Σ_{n≥0}q^(−nσ)=(1−q^(−σ))⁻¹` finite; diverges at `σ=0` | Holds | None |
| §5.3j finite-place Check | q=2, s=2 | `Σ4^(−n)=4/3=(1−¼)⁻¹`; without factor: `½·4/3=2/3` | True; separates variants | None |
| §5.3j ℚ(i) Check | `dx_v` vs self-dual | `dx`: `O^×` ½ → `d^×x` 1; self-dual: `O` ½, `O^×` ¼ → ½ = `N(𝔇)^(−1/2)` = `D_F^(−1/2)` | True; old normalization gives ½ | None |
| §5.21j factor `V_F` | ℚ; ℚ(i); ℚ(√5) | `1`; `2·π/4=π/2=2π/4`; `√5·0.4304=0.9624=4·0.4812/2`; equals `2^(r₁)(2π)^(r₂)hR/w` | Holds | None |
| §5.21j, μ is Wright's measure | Wright p.508 | Wright: `𝔸¹/k^×` mass 1, idele measure `d^×λ⊗` it; `vol(C¹,d^×x)=V_F`, so `V_F⁻¹d^×x` gives mass 1 | Holds | N01 |
| §5.21j residues, F=ℚ, `f=e^(−πx²)⊗1_Ẑ` | z=1, z=0 | product `π^(−z/2)Γ(z/2)ζ(z)`: residues `1`, `−1`; `f̂(0)=f(0)=1`, `V_ℚ=1` | Holds | None |
| §5.21j residues, F=ℚ(i), Gaussian `⊗1_{O_v}` | z=1, z=0 | product `(2π)^(1−z)Γ(z)ζ_K(z)`: `Res₁=π/4=V·f̂(0)=(π/2)(½)`; `Res₀=2πζ_K(0)=−π/2=−V·f(0)` | Holds; Σ gives ½, −1 | None |
| §5.21j against Wright Prop. 5.3 | i=1, 2 | `Res₀=−δ(ω)Φ̃(0)` or `−∫Φ̃(0,0,0,u)du`; `Res₁=∫Φ̃(0,0,0,u)du` or `∫∫Φ̃(0,0,t,u)`; these are `−f(0)`, `f̂(0)` | Matches, no κ factor | None |
| §5.21j route, `Res₁Λ_H(1,·)` | ℚ(i); ℚ | `4^(1/2)·Γ_ℂ(1)·π/4=2·π⁻¹·π/4=½=D^(1/2)π^(−1)κ`; ℚ: `Γ_ℝ(1)·1=1` | Holds | None |
| §5.21j route, quotients at z=0 | `f_v=1_O`; complex Gaussian | tail `f_v(0)q^(−Nz)` gives `f_v(0)=1`; `z_∞~2πf(0)/z`, `Γ_ℂ~2/z`, quotient `πf(0)` | Holds | None |
| §5.21j route, mass of `C_F¹` | ℚ; ℚ(i) | `2·1/2=1=V_ℚ`; `2π/4=π/2=V_ℚ(i)`; matches OrbitMeasuresOnAdelicGroups §3.4a | Holds | C02 |
| §5.21 residues `A_F`, `B_F` (sample) | ℚ, α=R³ and R×C | `A_ℚ=π²/24`; residues `π²/18`, `π²/12`; formulas as in LOWW Prop. 3.7(2), p.12 | Unchanged; match source | None |
| §5.21q residue at u=2 (affected) | `dg↦c·dg` | `Res Z` scales by c; bracket fixed; holds for one `dg` only | Pre-existing | C03 |
| Consumer bullet, ArithmeticGaloisRepresentations §2.7 (l.3104) | AGR at head, l.2054–2056, 2073 | unit mass 1; `(1−q⁻¹)⁻¹dx/abs(x)`, `vol_dx(O)=1`; FT of `1_O` is `q^(−ν/2)1_{ϖ^(−ν)O}` | Consistent | None |
| Consumer bullet, AutomorphicLFunctionsAndLocalFactors (l.3102) | AL at head, l.41, l.484 | "gives `O×` volume 1 … as §5.3j's does" | Consistent | None |

In that row `abs(x)` stands for the local absolute value. The formula is the consumer folder's, and it is the same as §5.3j's.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.21j | AnalyticNumberTheoryPartI §2.3a | main, README l.1271 | yes | `Λ_H(1,s)=D^(s/2)Γ_ℝ^(r₁)Γ_ℂ^(r₂)ζ_K`; with Mathlib `Gammaℂ=2(2π)^(−s)Γ(s)`, residue at 1 is `D^(1/2)π^(−r₂)κ` |
| §5.21j | AnalyticNumberTheoryPartI §2.5 | main, l.1312 | yes | complex residue of the continued `ζ_K` at 1 equals `NumberField.dedekindZeta_residue` |
| §5.21j | AnalyticNumberTheoryPartI §2.21 | main, l.1640 | yes | polynomial growth in the strip; use unchanged |
| §5.21j | AnalyticNumberTheoryPartI §0.23a | main, l.547 | yes | Gamma remainder asymptotics; use unchanged |
| §5.21j | Mathlib `NumberField.dedekindZeta_residue` | `Mathlib/NumberTheory/NumberField/DedekindZeta.lean` | yes | `2^r₁(2π)^r₂ R h/(w√D)` |
| §5.3f (changed paragraph) | RestrictedProducts | `Completed/RestrictedProducts` on main | yes | restricted-product topology; *Needs:* unchanged |
| 5.3 | AnalyticNumberTheoryPartI §2.3a | main, README l.1271, "Hecke continuation and functional equation" | yes | §5.3j (changed) hands the continuation of products of local integrals to §5.21j through it. Untouched §5.3n uses `Z_F=Λ_H(1,·)`, whose poles are simple at 0 and 1 |
| 5.3 | GlobalNumberFields Layers 4 and 5 | main, `Completed/GlobalNumberFields` README l.418 (finite adeles), l.429/433 (`K` discrete in `𝔸_K`, `𝔸_K/K` compact) | yes | cited by the untouched *Needs:* of §5.3h; the change does not alter it |
| 5.21 | AnalyticNumberTheoryPartI §§2.3a, 2.5, 2.21, 0.23a | main, README l.1271, l.1312, l.1640, l.547 | yes | all in changed §5.21j; per-section rows under §5.21j above. With `Λ_H(1,s)=D^(s/2)Γ_ℝ^(r₁)Γ_ℂ^(r₂)ζ_K`, the residue at 1 is `D^(1/2)π^(−r₂)κ`, as the new route says |

### Counts

- **Earlier findings.** The previous review of this folder, of another pull request at 3f8e782, raised none, so there was nothing to re-check.
- **Source locators read.**
  - [103] Wright 1985 (Math. Ann. 270): p.508 for the idele normalization (lines 286–292 of the extraction); p.521 for the definitions of `Σ_i` and Proposition 5.3 (lines 815–843); p.522 for `Σ1` at `2/3` and `Σ2` at `−1`. The extraction is an OCR text, and I read these pages on rendered images. Printed page = PDF page + 501.
  - LOWW: Proposition 3.7 and the definitions of `A_k` and `B_k`, p.12 (lines 597–613).
- **Library declarations opened at the pins.**
  - Mathlib: `NumberField.dedekindZeta_residue` (`Mathlib/NumberTheory/NumberField/DedekindZeta.lean`); `Complex.Gammaℝ` and `Complex.Gammaℂ` (`Mathlib/Analysis/SpecialFunctions/Gamma/Deligne.lean`).
  - Tau Ceti: the declarations named in C01 and C02, in `TauCeti/NumberTheory/LocalField/Units/`, `TauCeti/NumberTheory/LocalField/TateZeta/`, `TauCeti/MeasureTheory/Measure/Haar/ArchimedeanMultHaar.lean` and `TauCeti/NumberTheory/NumberField/Global/Ideles/`.
- **Citations of §5.3j across the repository.**
  - On `main`, all of them are in the six folders this pull request revises.
  - At the other open heads (#2772, #3027, #4856, #5417, #6701, #6712, #7026), all of them are in folders this pull request also changes.
  - The change renames no heading and drops no id. The merge-base README and the head have the same ids.
- **Automatic checks.** I reran the automatic checks at this head. Every rule passed except the one that nothing changes outside the roadmap folder, which named nine files: the other roadmap folders' files this pull request revises and the two generated lists (see the false-positive line below).
  - The repository's generators report the lists in sync at this head: "Goals in sync: GRH (4227 items), LMFDB (1187 items)" and "Umbrellas in sync: GRH (133 members, 4069 items)".
  - The dependency check printed `depcheck: 42 roadmaps, 140 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** I ran `lake env lean` on a copy of `Suggested.lean` with `#check @…` for all 31 declarations. It exits 0, with 14 "declaration uses `sorry`" warnings and no other diagnostic. `Suggested.lean` is unchanged since the merge base, and its types match the elaborated signatures.
- **Overlaps.** The other pull request that changes this roadmap (#5417) merges cleanly. No id is dropped.
- **Hidden characters.** A scan of the added lines found none.

Downstream use: `Σ_i(ω,Φ,z)` of §5.21j, as consumed by §§5.21l, 5.21n–5.21q, has 5 clauses:
- `f=T_i(MωΦ)` → §5.21i and §5.3h;
- the measure `μ` → §5.3j and Mathlib `NumberField.dedekindZeta_residue`;
- "`μ` gives `C_F¹` mass 1" → the §5.21j route, with compactness from `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne` (C02);
- continuation and poles → AnalyticNumberTheoryPartI §2.3a;
- the residue value → AnalyticNumberTheoryPartI §2.5.

Overlap check: read AnalyticNumberTheoryPartI (main), AutomorphicSpectralTheory (main) and VonNeumannAlgebras (main). Nothing is shared with the change: none of them states a multiplicative idele measure or the mass of `C_F¹`. The mass `|d_F|^(1/2)κ_F` is also derived in OrbitMeasuresOnAdelicGroups §3.4a, a consumer of §5.3j, so this roadmap cannot cite it there.

Source independence: changed passages only. I compared the 9 added lines with 4 sources (Wright 1985, Datskovsky–Wright 1986, LOWW, Connes–Marcolli 2008) and found no shared 8-word run. The largest share of locators is Connes–Marcolli [112], with 58 of 251 numbered citations. I did not compare the arrangement, because the change adds, removes or reorders no layer.

Research link: §§5.21–5.21v are the continuation and residues of Shintani's cubic zeta functions (Wright 1985; Datskovsky–Wright 1986). Lemke Oliver–Wang–Wood (2021) use them, as their Proposition 3.7, to bound 3-torsion in class groups. Layer 6 is the Bost–Connes phase transition (Connes–Marcolli 2008, Theorem 3.32). This rests on the README summary and on LOWW §3, which I read.

Scope: mainstream mathematics — analytic number theory; the change adds no section, target or source. Sources: Wright, Math. Ann. 270 (1985), and Datskovsky–Wright, J. reine angew. Math. 367 (1986), verified on their GDZ title sheets; Heath-Brown, Acta Arith. 72 (1995), from its ICM archive URL; Connes–Marcolli, AMS Colloquium Publications 55 (2008), from the manifest.

## Not verifiable

- Tate [129], §§2.3–2.4, cited by §5.3j and unchanged: a paywalled book chapter with no legal copy. Hence the question above.
- Ramakrishnan–Valenza [130], Chapter 7: a Springer book with no legal copy. The citation is unchanged.
- The rest of the seeded sample (4.1, 4.12, 4.14, 4.15, 5.1, 5.7a, 5.9, 5.20, 5.27, 6.31, 6.32, 6.35, 6.40, 6.45) lies outside the changed and affected passages. I did not re-read it here. §5.21 was checked (table).

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder flagged two kinds of file, and neither is a defect:
- the six other roadmap folders this pull request revises, which are its own;
- `goals/GRH-items.md` and `umbrellas/GRH-targets.md`, generated lists that the repository's generators report in sync at this head and that `main` regenerates after a merge.

## Source issues

- **Misprint** in LOWW at §3, the paragraph before Proposition 3.7, p.12: the source spells the Dedekind zeta function "Dekekind"; it should read "Dedekind"; affects nothing.

## For the human reviewers

- Seven other open pull requests (#2772, #3027, #4856, #5417, #6701, #6712, #7026) revise the consumer folders with text that still gives §5.3j's old unit mass `N(𝔇_v)^(−1/2)`, for example AdelicAlgebraicGroups README line 470 at #4856. Whichever merges after this one must adopt the new normalization.
