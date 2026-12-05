# Review of SiegelWeilAndRallisFormulasOnUnitaryGroups (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 605 changed lines since `c5393aa`. Accepted. Four statements of Layers 1–6 are now derived from general theorems. 2.7 (a) comes from strong approximation for `SU`, 3.3 (a) from Siegel's main theorem with the archimedean densities, 3.5 (c), (d) from the ratio of masses in consecutive ranks, and 6.9 from Hecke's functional equation for the base change. Each derivation was recomputed against the supplier sections as they stand, and each is correct, including the constants `|D_E|^{1/4}·∏ π^n τ(α)^{n−1}/(n−1)!` and `δ(1_{Ô^n}, 1) = vol(Ô)^n·L(n, η^n)⁻¹`. The Euler-factor form of 1.5 (b), (c) agrees with the earlier form. The roadmap stays a complete record: no layer, section or lettered statement is lost, and 7.3–7.5 keep their statements. There are two small corrections (a pointer to the wrong roadmap's §4.4, and a letter `Q` used at split places with its inert meaning) and three format notes, none blocking. One fact about scope is recorded for the human reviewers, as before.

## C01 — "the masses as those of `HermitianFormsAndLattices` through its §4.4" points to the wrong roadmap's §4.4

The sentence is in the section "Results taken from other roadmaps", line 2126. A reader who follows "its §4.4" opens `HermitianFormsAndLattices §4.4`, which is "Maximal lattices" (on main). The identification of `mass(l)` with the mass of the standard lattice is made in `AdelicUnitaryGroupsAndAlgebraicModularForms §4.4`, where 3.5's proof route correctly sends the reader ("§4.4 there"). Would "the masses as those of `HermitianFormsAndLattices` (its §5.5), through `AdelicUnitaryGroupsAndAlgebraicModularForms §4.4`" say what is meant?

## C02 — In the new remark on 1.4 (a), the bound `Q^{(n−1)/2}` is applied at split places, where `Q` has not been defined

The remark is at line 332. `Q` is introduced only for an inert place (`Q = q_w = q_v²`). Read with that meaning at a split place, the bound `q_v^{n−1}` for the Satake parameters gives a leading term `q_v^{3(n−1)/2 − m/2}` in `ThetaKernelsForUnitaryDualPairs §6.11 (c)`, not the stated `q_v^{−3/2}`. The stated bound needs `Q` to be the residue cardinality of `GL_n` at the split place, as in `LocalFactorsOfTwistsAndTypes §3.4 (i)`, which gives `q_v^{(n−1)/2}` and hence `q_v^{n−1−m/2} = q_v^{−3/2}` at `m = 2n + 1`. Adding "(`Q = q_v` at a split place)" would make the estimate reproducible.

## N01 — The rewritten *Origin* lines of 3.3 and 7.5 name Weil (1965), Braun (1941), Siegel (1935) and Gan, Hanke and Yu (2001) with no theorem, section or page

These are lines 729–731 and 2057–2059. One locator for each would let a reader find the theorem.

## N02 — The revised module docstring of `Suggested.lean` still says nothing about Layer 7 (7.1–7.5)

One bullet would keep the file in step with the README, saying what 7.1–7.5 lack at the pins: Siegel Eisenstein series and Siegel–Weil sections on Schwartz–Bruhat functions, Hecke L-functions of base changes of characters of `U(1)`, and masses of hermitian lattices.

## N03 — Untouched text: README, *Origin* lines of 7.1 and 7.2

These lines (1803 and 1872) cite Weil (1965), Rallis (1987) and Li (1992) without a theorem, section or page. That is the same point as N01, in text this change does not touch.

## Previous findings

The previous review had no findings and no small corrections; its two format notes are accounted for here.

- N01 (Origins of 7.1, 7.2, 7.5 without locators): not repaired. 7.5's Origin was rewritten ("comparison of the local densities of the proof route of 3.3 … (Siegel (1935); Braun (1941)) … (Gan, Hanke and Yu (2001))") still without a locator. It is carried as N01 for the changed text and N03 for 7.1 and 7.2.
- N02 (no Layer 7 bullet in the docstring of `Suggested.lean`): not repaired. The docstring was revised for 1.5, 2.7, 3.3, 3.5 and 6.9 only. It is carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 (g), the presentation by place signs | split `v` (`q_w = q_v`, `ε = ±1`); inert `v` (`q_w = q_v²`) | split: `(1 − q^{−k})(1 + q^{−k}) = 1 − q^{−2k}`; inert: one factor `1 − q_v^{−2k}`. Wrong variant `ε ≡ 1`: `(1 − q^{−k})²` | holds |
| 1.5 (b), new form against the form on main | split `w`, `q = 5`, `k = 2`, `ν̃(ϖ) = 1` | both forms `(1 − 5^{−4})/(1 − 5^{−2})² = 26/24`; coset sum `Σ_z 25^{−|z|} = 26/24` | holds; same statement |
| 1.5 (c) | `D = S ∪ S̄`, stable under conjugation | `∏_{w∉D}(1 − ε_w q_w^{−k})` grouped by `v` is `∏_{v not below D}(1 − q_v^{−2k}) = ζ^D_{E⁺}(2k)⁻¹` | holds |
| 1.4, new remark on (a) | `n = 1`; `m = 2n + 1` | inert `n = 1`: `S_v = 1`; split `n = 1`: `S_v − 1 = 2x/(1 − x)`, `x = q^{−m/2}`; leading terms `q_v^{2n−2−m} = q_v^{−3}`, `q_v^{n−1−m/2} = q_v^{−3/2}` | holds (C02) |
| 2.7 (a), proof route | `W ⊇ H`, `S = {w}`; control `W` definite without `H` | HFL §2.5 (d) needs `n ≥ 2` and `SU(W)(E⁺_v)` noncompact: given by `H`; `det levi(t, 1) = t/t̄`; control fails noncompactness | holds |
| 3.1 (b) | `g = 1`, `M = O_E^n` | `r(O_E^n, 1) = n·#μ_E` (trace forces one nonzero coordinate, a root of unity); equal to the count of `y`, `y*y = 1`, `y ∈ Ô^n` | holds |
| 3.3 (a), constants | HFL §6.1b, `k = 1`, `𝔳 = O_{E⁺}`, `|D_E| = d_{E⁺}²`, `vol(Ô) = 2^f|D_E|^{−1/2}` | `α_∞·vol(Ô)^{−n} = |D_E|^{1/4}·∏_τ π^n τ(α)^{n−1}/(n − 1)!`, the factor of (a) | holds |
| 3.3, product formula | `Φ_v = 1_{R_v^n}`, `ord z = −e`; `n = 2, 3` | `|I(z)|² ≤ vol(ϖ^e R_v^n) = q_v^{−2en}`; tail `≤ 2q_v^{1−n}`; `Σ q_v^{−2}` converges, `Σ q_v^{−1}` does not | holds; `n ≥ 3` needed |
| 3.5 (c), proof route | 3.3 (a) at `α = 1`, `n = j + 1`; HFL §6.4 (b), `l = n − 1` | `δ(1_{Ô^n}, 1) = rd^{−fn}·2^{fn}·L(n, η^n)⁻¹ = vol(Ô)^n·L(n, η^n)⁻¹`, so `x = L(n, η^n)⁻¹` | holds |
| 3.5 (d), proof route | `f = 1`, `u = 3`, `j = 24`; control `k = 2` | `f·2^{−24} ≈ 6·10^{−8} ≤ 1/4`; `log ζ(3) = 0.184 ≤ 0.202 ≤ 0.25`; `ζ(2) − 1 = 0.645 > 0.5` | holds; `k ≥ 3` needed |
| 3.5, HFL §6.4 (b) read for `n = l + 1` | unramified, unimodular | `|d_{E⁺}|^{(2l+1)/2}(l!/(2π)^{l+1})^f L(l + 1, η^{l+1})`, `|d_{E⁺}| = rd_E^f`; matches the main term of (d) | holds |
| 6.9, proof route | `x = 1`; control `k = min μ + 1` | `C(1) = |D_E|^{1/2}∏_τ μ_τ/2π > 0`; `A^{x−1/2} = |D_E|^{x−1/2}∏ q_w^{2x−1}`; control: `Γ_ℂ(1 − x + μ)` reaches a pole | holds |
| 6.9, conductor of `ν̃` | `w ∈ S`, unit `x` at `w̄` | value `ψ_w(x̄ mod w)⁻¹`; exponent `1` at `w`, `w̄`; norm `∏_{w∈S} q_w²` (IdelicReciprocity §7.6 (a)) | holds |
| 7.5 (c) | `δ_v(1_{R_v^n}, 1)`, inert, `e = 1, 2` | `1 − (−q_v)^{−n} = L_v(n, η_v^n)⁻¹`; `e ≥ 2` gives `0` | holds |
| 7.3 (a)–(c), 7.4 (a)–(d), 7.5 (a), (b) | text on main against the head | same hypotheses and conclusions; the proofs are pointers to the routes of 2.7, 6.9 and 3.3 | record kept |
| C01 pointer | HFL §4.4 on main | "Maximal lattices"; the mass identification is AdelicUnitary §4.4 | wrong pointer |
| 6.8, new sentence | DeterminantsOfThetaLiftChains §3.6 at the head | uses (b) for `rk U + rk V = rk W` and every Schwartz vector, so `z₀ ∈ {0, 1}` occur | holds |
| 4.3, new sentence | 4.5 (b), 4.6; NormsOfThetaLifts §4.6 | 4.6's method applies 4.5 (b); Norms §4.6 *Needs* cites 4.6 for non-cuspidal products | holds |
| 6.1 (d) | WeilRep §§2.3, 10.4 (a) at the head | finite moments `M_N(v) < ∞` for all `N` ⇔ image of `S(𝒳)` ⇔ smooth vector | holds |
| 2.6 (headline, untouched) | `m = 5`, `p = 2` | `s₀ = 3/2`, `s₀ + p/2 = 5/2 = m/2` | holds |
| 4.5 (c) with 1.5 (c) (headline) | `n = 1`, `m = 4`, `y = 1` | `𝒯1 = L^S(2, ν⁻¹)/ζ^D_{E⁺}(4) ≠ 0` by IdelicReciprocity §8.5 (a) | consistent |
| 5.1, 5.3 (headline, untouched) | defining clause on main and at the head | "continuous and left invariant under `Γ_W`" in both; the added text only lists what is not asked | same object |
| 1.2 (a) (sample, untouched) | inert `w`, `q_v = 2`, `q_w = 4` | `R_w` = trace-zero residues = `𝔽₂`; `(#R_w)² = 4 ≤ 4` | holds, sharp |
| 3.6 (sample, untouched) | inert `v` | basis `{τ, δ}`: determinant `−δ(τ + τ̄) = −δ`, a unit; `ν ⊗ ν` goes to Haar with `vol(R) = 1` | holds |
| 3.8 (c) (sample, untouched) | `#κ = 3`, `μ = 1`, inert, `q_v = 2` | `ζ_R(1) = 1/(1 − 1/4) = 4/3`; standard density `1 − (−2)^{−3} = 9/8 ≤ 4/3` | consistent |
| 4.6 (sample, untouched) | 4.3's new sentence | method of 4.6 uses 4.5 (b); 4.5 *Needs* lists 4.3 | consistent |
| 6.4 (d) (sample, untouched) | `f = 1` | `∫_{ℂ^×}(1 + log²|a|)⁻¹ d^×a = 2π·π`, finite | holds |
| 6.5 (b) (sample, untouched) | tame `χ` of conductor `ϖ` | normalised Gauss sum `q^{−1}g`, `|g|² = q`, so `|γ|² = 1/q` | holds |

- Record: 133 lettered statements per section on main and at the head, none lost or renumbered. There are 7 layers and the same headings. 7.3–7.5 keep every statement.
- Source locators checked against the text (2): Rallis1984Howe, Theorem I.1.1 (printed p. 345; line 435), the constant term of a lift is a lift in fewer variables; Wu2013, Proposition 3.1 (line 406), the tower property for cusp forms. Both are as 6.4 and 6.8 describe them.
- Cross-roadmap citations resolved (28). On main: `HermitianFormsAndLattices` §§2.5 (d), 4.4, 5.1, 5.5, 6.1 (f), 6.1b, 6.4 (b), 6.5 (a), (b); `AnalyticNumberTheoryPartI` §2.3a; `ThetaKernelsForUnitaryDualPairs` §6.11 (a)–(c); `LocalFactorsOfTwistsAndTypes` §3.4; `AdelicAlgebraicGroups` §4.2. The same `HermitianFormsAndLattices` and `ThetaKernelsForUnitaryDualPairs` ids are kept at the head of the open revision of that family. At this head: AdelicUnitary §§2.1, 3.2, 4.3 (c), 4.4; IdelicReciprocity §§7.1 (a), 7.6 (a), (c), 8.1, 8.5 (c); WeilRep §§2.3, 6.11, 10.4 (a); Norms §4.6; Determinants §§3.6 and the 2.7 clause; RemainingAndMainTerms on 3.3 (a).
- Users: SecondMomentsOfPoincareSeries and PairsOfFramesAtOnePlace cite this roadmap neither on main nor at the head, so the shortened list of users is right. WeilRep §6.11 does use 6.1 (a). That two-way citation is on main, and it is acyclic at the level of sections: no WeilRep section that this roadmap cites depends on §6.11.
- Library at the pins: Mathlib `NumberField.AdeleRing` (`Mathlib/NumberTheory/NumberField/AdeleRing.lean`) and `NumberField.IsCMField` (`Mathlib/NumberTheory/NumberField/CMField.lean`) are present, as is Tau Ceti `HeckeCharacter` (`TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/Basic.lean`). `completedPartialZeta_one_sub` and `Grossencharacter.lFunctionC` are absent at the pin, as the README says.
- Dependency check: `depcheck: 50 roadmaps, 242 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every new *Needs* supplier (`HermitianFormsAndLattices`, `AnalyticNumberTheoryPartI`) is on main.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` of `Suggested.lean` exits 0 with no messages. The file holds a module docstring and an empty namespace, so there is no declaration to probe or compare.
- Pull request's text: the table row for this roadmap ("2.7, 3.3, 3.5: HermitianFormsAndLattices; 6.9: AnalyticNumberTheoryPartI") matches the new *Needs* lines. The claims that no section or lettered statement is removed and that `Suggested.lean` changes in its docstring only hold for this folder.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups, HermitianFormsAndLattices, RowTowerAndRallisIdentities and SeesawForThetaChains (main and the open revision), and WeilRepresentationsOnBanachSpacesOfData and DeterminantsOfThetaLiftChains. The objects the change newly uses are owned elsewhere and cited here: strong approximation, Siegel's main theorem and the mass ratios (HermitianFormsAndLattices), the unramified doubling integral (ThetaKernelsForUnitaryDualPairs §6.11), and Hecke's functional equation (AnalyticNumberTheoryPartI §2.3a). Nothing is owned twice; no open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only. 2 passages (6.8's Origin and its paragraph *In standard terms*) were compared with 2 sources (Rallis1984Howe, Wu2013), none shared. The sources of the other changed Origins are not legally readable here (Platonov–Rapinchuk, Tate, Weil, Braun, Siegel, Gan–Hanke–Yu). The largest share of locators is [ShortProof], 52 of about 110. No layer was added, removed or reordered, so the arrangement was not compared again.
- Research link: the change states 2.7 (a), 3.3 (a), 3.5 (c), (d) and 6.9 as consequences of strong approximation (Kneser, Platonov), Siegel's main theorem (Siegel 1935; Weil 1965), the exact mass formula (Gan–Hanke–Yu 2001) and Hecke's functional equation (Tate 1950); Layers 2 and 4 are Weil's Siegel–Weil formula and the Rallis inner product formula (Rallis 1984, 1987; Li 1992). This rests on the README's Origins and References.

## Not verifiable

- Platonov and Rapinchuk (1994), Chapter 7 (Origins of 2.7 and 7.3): a book, not in the cache, not read.
- Tate (1950), §2.5 and Main Theorem 4.4.1 (Origins of 6.9 and 7.4): not in the cache, not read.
- Weil (1965), Braun (1941), Siegel (1935), Gan–Hanke–Yu (2001), Kirschmer (2016) 4.2.7 and 4.2.9 (Origins of 3.3, 3.5 and 7.5): not in the cache, not read.
- The locators of the sampled sections 1.2, 1.4, 1.5 and 4.6 (Greenberg–Voight §5; Rallis 1984, *Injectivity*; Li 1992; Böcherer 1983) are in untouched lines and were not reopened.

Automatic checks set aside as false positives: the listing of elaborated signatures took the docstring line of `Suggested.lean` that begins with the word "theorem" followed by "2.7" for a declaration named `2.7`. The file declares nothing.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof], a Lean repository (lsernau/grh-lean at a fixed commit), not a refereed publication. This change derives four of its statements from refereed theorems held by general roadmaps (strong approximation, Siegel's main theorem, the mass formula, Hecke's functional equation).
