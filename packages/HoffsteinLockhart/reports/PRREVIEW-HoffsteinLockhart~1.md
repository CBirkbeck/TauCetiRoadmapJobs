# Review of HoffsteinLockhart (pull request #6279 at df0c86b)

**Verdict:** needs changes

**Summary.** Changes are needed, though the mathematics of the route survived every check made: the residue identity, the local log-coefficient `(2 + α^{2m} + α^{−2m})²`, the zero-free disc and the transport to `s = 1` were all recomputed and agree with the text. The three findings are about ownership and the acceptance test: the folder has no `Suggested.lean` although the headline elaborates at the pins; the pinned Tau Ceti already proves the Eisenstein residue, the Rankin–Selberg unfolding with its residue, the level-one Hecke coefficient formula and the local logarithmic-derivative lemma that Layers 1–3 plan again; and ModularityAndLanglandsExtensions §4.41 on main already owns a stronger lower bound for `L(1, Sym²π)` in this family. There are two small corrections and two format notes; two points are left to the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, although the headline theorem is statable at the pins

The acceptance test of the roadmap is missing: the folder holds `README.md` and `metadata.toml` only, and the one formal statement sits in a `lean` code block inside §4.1 (line 251), as `def HoffsteinLockhartLevelOne : Prop`, where nothing builds it and nothing downstream can import it.

The statement is statable. Copied into a file with its two imports (`Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula`, `TauCeti.NumberTheory.ModularForms.Petersson.Basic`) it elaborates at the pins with no error. It can also be written on the existing Hecke operator: with `TauCeti.NumberTheory.ModularForms.LevelOne.Hecke` imported, the hypothesis `∀ p, p.Prime → ∃ a : ℂ, TauCeti.heckeTCuspLevelOne k p f = a • f` elaborates once `NeZero p` is supplied (the operator takes `[NeZero n]`).

The smallest change: add `TauCetiRoadmap/HoffsteinLockhart/Suggested.lean` with the module docstring, `namespace TauCetiRoadmap.HoffsteinLockhart`, and the headline as a `theorem … := by sorry` (not a `Prop`-valued `def`), and let §4.1 refer to it. The residue identity of §2.2 and the lower bound of §3.4 need the carrier `A₁`, which does not exist at the pins; the docstring should say so.

## R02 (P2) — Layers 1–3 plan again several statements the pinned Tau Ceti and Mathlib already prove

A new roadmap cites what the library has; here an implementer would rebuild four existing developments, and the README has no "From Tau Ceti" or "From Mathlib" contract that would tell them otherwise. Each of the following was opened at the pin and its type printed.

- §2.1 in full. `TauCeti.EisensteinSeries.realAnalyticEisenstein` (`TauCeti/NumberTheory/ModularForms/EisensteinSeries/RealAnalytic.lean`) is the series for `Γ₀(N)`, with invariance (`realAnalyticEisenstein_smul`), summability for `s > 1`, the comparison with the Epstein zeta function, and `tendsto_sub_one_mul_realAnalyticEisenstein`: `(s − 1)E_N(z, s) → 3/(π·[SL₂(ℤ) : Γ₀(N)])` as `s ↓ 1`. At `N = 1` this is the limit `3/π` of §2.1.
- The first half of §2.2. `CuspForm.tendsto_sub_one_mul_setIntegral_norm_sq_mul_im` (`TauCeti/NumberTheory/ModularForms/Petersson/RankinSelberg.lean`) is the unfolding to the strip of width one, the dominated convergence and the residue: `(s − 1)∫_strip |f|² y^{k+s} dμ → 3/(π·index)·⟨f, f⟩`. What remains of §2.2 is the Mellin evaluation, the Euler identity and the final formula with `A₁(1)`.
- The coefficient formula of §1.1. `TauCeti.heckeTCuspLevelOne` and `TauCeti.qExpansion_coeff_heckeTCuspLevelOne` (`TauCeti/NumberTheory/ModularForms/LevelOne/Hecke.lean`) give `a_m(T_n f) = Σ_{d ∣ (m,n)} d^{k−1} a_{mn/d²}(f)` on `S_k(SL₂(ℤ))`; at `n = p` this is the prime equation.
- The zero count and the logarithmic-derivative formula of §3.2. `AnalyticOnNhd.sum_divisor_le_log_div_log` (`TauCeti/Analysis/Complex/JensenFormula.lean`) bounds the number of zeros in the inner disc by `log M / log(R/r)`, and `TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le` (`TauCeti/Analysis/Complex/LocalLogDeriv.lean`) is the formula for nested radii `r < r′ < R`, which at `(1, 5/4, 3/2)` is the display of §3.2. `TauCeti/Analysis/Complex/BorelCaratheodory.lean` has the derivative bound the route uses.
- The strip lemma of §3.1 ("Supply the strip lemma by applying the maximum principle on rectangles…", line 176) is `PhragmenLindelof.vertical_strip` in `Mathlib/Analysis/Complex/PhragmenLindelof.lean`.

The smallest change: in each of these places replace the plan by a citation of the declaration and keep only what is new (the specialisation to `N = 1` and to the roadmap's normalisation, the Harnack ratio of §3.2 if it is not found in the library, the rest of §2.2), and list the declarations under `### From Tau Ceti` and `### From Mathlib` in the supplier contracts.

## R03 (P2) — The lower bound for the adjoint value at one already has an owner on main, with a better exponent

§3.4 proves `A₁(1) ≫ L^{−6}` with `L = log(3k)` and §4.1 deduces `log³(3k)`. ModularityAndLanglandsExtensions §4.41, in "The two analytic mass estimates", states as a target of its own `L(1, Sym²π) ≫ (log T)^{−1}` for full-level cohomological cuspidal `π` of trivial central character over a number field of narrow class number one, under Ramanujan at every finite place and `k_i ≥ T^ν` ("Also prove, in this same family, L₁≫(log T)⁻¹", with the locator Marshall §9, (83) and Lemmas 18–20). At `F = ℚ` this family is exactly the forms of this roadmap (`T = k`, `ν = 1`, Ramanujan from §1.2), and `A₁ = L(s, Sym²π)` since the central character is trivial. So one object has two owners, and the later one states less.

The smallest change: cite ModularityAndLanglandsExtensions §4.41 for the lower bound (the supplier is already used, and it does not cite this roadmap), which turns the bound of §4.1 into `N(f)·log^{1/2}(3k)`; keep §§3.3–3.4 only for what §4.41 does not state, the zero-free disc `|s − 1| ≤ a/(10L)` of `A₁`, and say in "Scope and ownership" in one clause that this is how the kept part differs.

## C01 — No target carries a locator, and the argument that excludes the exceptional zero is cited only as "see also"

The only locators in the layers are the two mentions of Humphries, Theorem 4.23; the References give Corollary 0.3 and the remark on p. 164 of Hoffstein–Lockhart (both are there, checked), chapters for Iwaniec–Kowalski and nothing for Kim. But Corollary 0.3 is the ineffective Maass statement, and the remark on p. 164 only says the methods carry over to weight `k`; the route of §3.3 is the positivity argument of the appendix by Goldfeld, Hoffstein and Lieman (pp. 177–181), which the References mention as "See also". Put the locators at the claims: the appendix at §3.3, the theorem or page of Kim for the symmetric fourth power at §1.3, and the sections of Iwaniec–Kowalski at §3.1 and §3.2.

## C02 — The `*Needs:*` line of §3.4 lists §2.2, which neither its statement nor its route uses

§3.4 (line 236) uses the bound of §3.1, the disc of §3.3 and the Euler product of §1.3; `A₁(1)` is real and positive already by conjugation symmetry and nonvanishing on `[1, 2]`. Listing §2.2 puts the analytic lower bound behind the whole unfolding layer for no reason. Drop §2.2 from that line.

## N01 — The mathematics is written with LaTeX delimiters throughout

Every formula uses `$…$` or `\[ … \]`; the house style is Unicode with ASCII in code spans, and displays as indented code blocks.

## N02 — "Triangular sums" in §1.1 is not a standard term and is not defined

Line 53 presumably means the sums `Σ_{d ∣ (m,n)} d^{k−1} a(mn/d²)`; say so, or name the formula.

## Questions for the author

- Is Theorem 4.23 the number in the published version of Humphries' paper? The README links the journal DOI; only the arXiv text (v2) could be read, where Theorem 4.23 is the statement used in §1.3 (newform matrix coefficient with `β(1) = 1`, polynomial times Gaussian `Φ`, `Z(s, β, Φ) = L(s, π)`).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 prime equations | `m = 0, 1, p`; recurrence from `m = p^{j+1}` | `m=0`: `A_p·0 = 0 + p^{k−1}·0`; `m=1`: `A_p = a(p)/a(1)`; `m=p`: `λ(p²) = λ(p)² − 1`; recurrence exact after dividing by `a(1)p^{(j+2)(k−1)/2}` | holds | R02 (cite the coefficient formula) |
| 1.2 local parameters | `α = 1`, `α = i`, repeated root | `λ(p) = 2, 0`; `|λ(p^j)| ≤ j+1` with equality at `α = ±1`; quadratic character of ℚ always ramified, so twist ramified | holds | none |
| 1.3 degree 3 and 5 factors | `j = 1, 2`; weight `k` even | trace `α²+1+α⁻² = λ(p)² − 1`; `Sym²` of `Ind θ_{k−1}` = `Ind θ_{2(k−1)} ⊕ sgn`: `Γ_ℝ(s+1)Γ_ℂ(s+k−1)`; `j=2` middle `Γ_ℝ(s)` | holds | C01 |
| 2.1 Eisenstein limit | `c = 0` row, `c > 0` rows, `s ↓ 1` | `ζ(2s)y^s`; integrals sum to `y^{1−s}ζ(2s−1)∫(1+t²)^{−s}dt`; limit `(1/2)·π / ζ(2) = 3/π`; error `≤ 2y^{−s}ζ(2s)` | holds | R02 (already in Tau Ceti) |
| 2.2 Petersson identity | residue at `s = 1`; scaling `f ↦ cf` | Mellin: `Γ(k+s−1)/(4πn)^{k+s−1}`; `(3/π)N² = Γ(k)|a(1)|²(4π)^{−k}A₁(1)/ζ(2)`, so right side `(π/2)N²`; both sides scale by `|c|²` | holds | R02 (unfolding half) |
| 3.1 polynomial bound | disc `|s−2| ≤ 3/2` = `Re s ∈ [1/2, 7/2]`; lines `Re s = 2, −1` | `|A_j| ≤ ζ(2)^{2j+1}` on `Re s = 2`; gamma ratio polynomial in `k+|s|+3`; `|exp(ηs²)| = exp(η(σ²−t²))` beats `e^{c|t|}` | holds | R02 (strip lemma in Mathlib) |
| 3.2 local log-derivative | `M = 0`; triple zero | Blaschke central modulus `≤ (5/4)/(3/2) = 5/6`, so `n ≤ M/log(6/5)`; `M = 0` forces a unimodular constant | holds | R02 (already in Tau Ceti) |
| 3.3 zero-free disc | `x = α^{2m}+α^{−2m} ∈ [−2, 2]`; `x = −2`; square instead of cube | coefficient `2 + 3(1+x) + (1+x+x²−2) = (2+x)²`; `x=−2` gives 0; zero within `a/(10L)`: each `Re ≥ L/(1.21a)`, three give `≥ 2.23L/a > 2L/a + CL`; square gives `1.49 < 2` | holds | R03 |
| 3.4 transport | centre `1 + a/(40L²)`, radius `a/(20L)` | disc inside `|s−1| ≤ a/(10L)` iff `L ≥ 1/2`; relative distance `1/(2L)`; `u(1) ≤ (1+O(1/L))(BL + 6 log L + O(1))`, so `A₁(1) ≫ L^{−6}` | holds | R03, C02 |
| 4.1 uniform estimates | `N(f) = 1`; ratio of scales | `|a(1)|²Γ(k)(4π)^{−k} = (π/2)N²/A₁(1) ≪ N²L⁶`; `Γ(k−1)(4π)^{1−k} / (Γ(k)(4π)^{−k}) = 4π/(k−1)` | holds | R01 |
| headline (Lean block of 4.1) | elaborated at the pins; `m = 0`; `k = 14` | type `Prop`; `p ∣ 0` branch gives `a·0 = 0 + p^{k−1}·0`; `(k.toNat − 1)! = Γ(k)`; vacuous at `k = 14`; `f ≠ 0` follows from norm one | elaborates | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GL2AutomorphicRepresentationsAndTransfer §R16.6.1 | yes, on main | yes | `N = 1`, trivial `χ`: `π∞ = D_k`, `α_p + β_p = a_p p^{−(k−1)/2}`, `α_pβ_p = 1` |
| 1.2 | AutomorphicGaloisRepresentations §4.2 | yes, on main | yes | unitary twist tempered at every finite place for regular cohomological `π` |
| 1.3 | ModularityAndLanglandsExtensions §1.15 | yes, on main | yes | `n = 3, 5`; all-place parameters through its §§1.12 and 4.15 |
| 1.3 | AutomorphicLFunctionsAndLocalFactors §AL.2.4 | yes, on main | yes | AL.2.4.1: integrals entire for `n ≥ 2`, functional equation; strip bound is done in §1.3 itself |
| Scope | AutomorphicLFunctionsAndLocalFactors §AL.3.16 | yes, on main | yes | Maass adjoint value and Petersson norm |

- Source locators checked against the text: 3 (Hoffstein–Lockhart Corollary 0.3 and the remark, both printed p. 164; Humphries Theorem 4.23 in arXiv v2).
- Library declarations opened at the pin: 8 (`CuspForm.peterssonInnerFd`, `TauCeti.heckeTCuspLevelOne`, `TauCeti.qExpansion_coeff_heckeTCuspLevelOne`, `TauCeti.EisensteinSeries.tendsto_sub_one_mul_realAnalyticEisenstein`, `CuspForm.tendsto_sub_one_mul_setIntegral_norm_sq_mul_im`, `AnalyticOnNhd.sum_divisor_le_log_div_log`, `TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le`, `PhragmenLindelof.vertical_strip`).
- Cross-roadmap citations resolved: 5 of 5, all on main.
- Dependency check: `depcheck: 26 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed (the folder lacks `Suggested.lean`), real, raised as R01. There is no `Suggested.lean` to build; the Lean block of §4.1 elaborates in a probe copy, and a variant on `TauCeti.heckeTCuspLevelOne` elaborates up to the `NeZero p` instance.
- Downstream use: the headline bound (README summary; the description names it as the input of a sup-norm project), 6 clauses: level-one cusp form → Mathlib `CuspForm 𝒮ℒ k`; Hecke eigenform → §1.1 / `TauCeti.heckeTCuspLevelOne`; Petersson norm one → `CuspForm.peterssonInnerFd`; `a_f(1)` → Mathlib `qExpansion`; scale `Γ(k)/(4π)^k` → Mathlib factorial and real powers; uniform `C_ε k^ε` → §4.1.

Overlap check: read ModularityAndLanglandsExtensions and AutomorphicLFunctionsAndLocalFactors (on main; their open revisions and ModularityAndLanglandsExtensionsPartII searched by term only), PositiveSelfSimilarMarkovProcesses, BranchingRandomWalks, GrowthFragmentationSpinesAndIntrinsicArea and GolombRulersAndPlanarGapCertificates (no shared object); the lower bound for `L(1, Sym²π)` at full level: owner ModularityAndLanglandsExtensions §4.41 (R03); the Maass adjoint value: owner AutomorphicLFunctionsAndLocalFactors §AL.3.16, as the README says.

Source independence: 7 passages compared with 2 sources (Hoffstein–Lockhart pp. 162–164, Humphries §4.7), none shared; largest share Hoffstein–Lockhart and Humphries, 2 of 6 locators each; contents compared with Hoffstein–Lockhart (§1 Theorem 0.1, §2 auxiliary bounds, §3 Theorem 0.2): independent. Iwaniec–Kowalski and Kim could not be read.

Research link: Layer 4 is the weight-aspect holomorphic case of Hoffstein–Lockhart (1994), Corollary 0.3 and the remark on p. 164, made effective by the method of the Goldfeld–Hoffstein–Lieman appendix with Kim's (2003) symmetric fourth power; rests on the README's references and the Hoffstein–Lockhart text.

## Not verifiable

- Iwaniec–Kowalski, *Analytic Number Theory*, Chapters 5 and 14: no legal copy (the publisher's page refuses the request).
- Kim, J. Amer. Math. Soc. 16 (2003): the publisher's page refuses the request; the README gives no locator in it.
- The appendix by Goldfeld, Hoffstein and Lieman (pp. 177–181): the linked file ends at p. 176.
- Humphries, published version: only arXiv v2 was read.
- ModularityAndLanglandsExtensions §4.41's own source (Marshall §9) was not opened; R03 rests on what §4.41 states.

## Source issues

- none

## For the human reviewers

- Licence: the linked copy of Hoffstein–Lockhart is a JSTOR download on the page of D. Goldfeld, who is an author of the appendix, not of the article; the file holds pp. 161–176 only (README line 314).
- Not tested: Iwaniec–Kowalski and Kim could not be read, so wording and arrangement were compared with Hoffstein–Lockhart and Humphries only.
