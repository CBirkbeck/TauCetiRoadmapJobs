# Review of SiegelWeilAndRallisFormulasOnUnitaryGroups (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 605 changed lines since `c5393aa`. Accepted. The folder's text is the one the previous review read; what moved since is in sibling roadmaps of the family, so every citation of a changed sibling was resolved again and the four derivations (2.7 (a) from strong approximation, 3.3 (a) from Siegel's main theorem, 3.5 (c), (d) from the ratio of masses, 6.9 from Hecke's functional equation) were recomputed against the supplier sections as they stand; all hold, and no layer, section or lettered statement is lost. Two small corrections (a pointer that reads as the wrong roadmap's §4.4, and a letter `Q` used at split places with its inert meaning) and three format notes remain from the previous round, none blocking. One fact about scope is recorded for the human reviewers.

## C01 — "the masses as those of `HermitianFormsAndLattices` through its §4.4" points to the wrong roadmap's §4.4

The sentence is in "Results taken from other roadmaps", line 2126. A reader who follows "its §4.4" opens `HermitianFormsAndLattices §4.4`, which is "Maximal lattices" (on main, and under the same number in the open revision of that family). The identification of `mass(l)` with the mass of the standard lattice is made in `AdelicUnitaryGroupsAndAlgebraicModularForms §4.4`, whose *Needs* line now names `HermitianFormsAndLattices §5.1, §5.5` for it, and to which the proof route of 3.5 correctly sends the reader ("§4.4 there"). Would "the masses as those of `HermitianFormsAndLattices §5.5`, through `AdelicUnitaryGroupsAndAlgebraicModularForms §4.4`" say what is meant?

## C02 — In the remark on 1.4 (a), the bound `Q^{(n−1)/2}` is applied at split places, where `Q` has not been defined

The remark is at lines 332–334. `Q` is introduced only at an inert place (`Q = q_w = q_v²`). With that value at a split place, the bound `q_v^{n−1}` for the Satake parameters gives, in `ThetaKernelsForUnitaryDualPairs §6.11 (c)` at `X_1 = X_2 = q_v^{−m/2}`, a leading term `q_v^{(n−1)/2}·q_v^{n−1}·q_v^{−m/2} = q_v^{3(n−1)/2 − m/2}` (the first factor is that of §6.11 (c), whose `Q` is `q_v`), which at `m = 2n + 1` is `q_v^{n/2 − 2}`, not the stated `q_v^{−3/2}`. The stated bound needs `Q = q_v`, the residue cardinality of `GL_n(E⁺_v)`, as in case (i) of `LocalFactorsOfTwistsAndTypes §3.4` and in §6.11 (c) itself: then the term is `q_v^{(n−1)/2}·q_v^{(n−1)/2}·q_v^{−m/2} = q_v^{−3/2}`. Adding "(`Q = q_v` at a split place)" would make the estimate reproducible.

## N01 — The rewritten *Origin* lines of 3.3 and 7.5 name Weil (1965), Braun (1941), Siegel (1935) and Gan, Hanke and Yu (2001) with no theorem, section or page

Lines 729–731 and 2057–2059. One locator each would let a reader find the theorem.

## N02 — The revised module docstring of `Suggested.lean` says nothing about Layer 7 (7.1–7.5)

One bullet saying what 7.1–7.5 lack at the pins (Siegel Eisenstein series and Siegel–Weil sections on Schwartz–Bruhat functions, Hecke L-functions of base changes of characters of `U(1)`, masses of hermitian lattices) would keep the file in step with the README.

## N03 — Untouched text: README, *Origin* lines of 7.1 and 7.2

Lines 1803 and 1872 cite Weil (1965), Rallis (1987) and Li (1992) without a theorem, section or page: the point of N01, in text this change does not touch.

## Previous findings

The previous review (at `8ccf5b3`) had no findings. The folder is unchanged since that head, so its remarks stand as they were:

- C01 ("the masses as those of `HermitianFormsAndLattices` through its §4.4"): not repaired; carried as C01.
- C02 ("With the bound `Q^{(n−1)/2}` for the Satake parameters … at a split place"): not repaired; carried as C02.
- N01, N02, N03: not repaired; carried under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 (g), place signs | split `v`; inert `v` | split: `(1 − q^{−k})(1 + q^{−k}) = 1 − q_v^{−2k}`; inert: one factor `1 − q_w^{−k} = 1 − q_v^{−2k}` | holds |
| 1.2 (a), (d) (sample) | split `w`; inert `q_v = 3`; rank 1, `γ = (ϖ^z, ϖ̄^{−z})` | split: `R_w = {0}`; inert: trace-zero residues of `𝔽₉`, `3² = 9 ≤ 9`; index `q^{|z|}`, one step lowers it by `q` | holds, sharp |
| 1.4 (d) (sample) | total step weight `≤ 1/3` | nontrivial cosets `≤ ½·sup|y|`, so `𝒯y = 0` gives `sup|y| ≤ ½ sup|y|` | holds |
| 1.4, remark on (a) | `m = 2n + 1`; inert and split | inert: `Q^{n−1−m/2} = q_v^{2n−2−m} = q_v^{−3}`; split with `Q = q_v`: `q_v^{n−1−m/2} = q_v^{−3/2}`; with `Q = q_v²`: `q_v^{n/2−2}` | holds once `Q = q_v` (C02) |
| 1.5 (b) | split, `x = q^{−k}`, `|a| = 1`; inert | `1/(1 − ax) + a⁻¹x/(1 − a⁻¹x) = (1 − x²)/((1 − ax)(1 − a⁻¹x))`; inert: one coset, `(1 − q_v^{−2k})/(1 − q_w^{−k}) = 1` | holds |
| 2.3 (a), 2.6 (sample) | Siegel parabolic of rank `2p` | `|det a|^{m/2} = |det a|^{s₀ + p/2}` with `s₀ = (m − p)/2`; `m = 5`, `p = 2`: `3/2 + 1 = 5/2` | holds |
| 2.4 (sample) | exponents `t ∈ ℕ^p` | terms `2^{−fmΣt}` against `2^{2fpΣt}` Lagrangians: geometric ratio `2^{f(2p−m)} < 1` iff `m > 2p` | holds |
| 2.7 (a), proof route (sample) | `W ⊇ H`, `S = {w}`; `W = H` | supplier §2.5 (d) asks `n ≥ 2`, `V_v` isotropic at one `v ∈ S`: both given by `H`; `det levi(t, 1) = t·t̄⁻¹`; `g⁻¹ρg` supported on `{w, w̄}` | holds |
| 3.1 (a) (sample) | `R = ℤ_p` | `ζ_R(μ) = 1/(1 − p^{−μ})`, `∞` at `μ = 0` | well defined in `[0, ∞]` |
| 3.3 (a), constants | supplier §6.1b, `k = 1`, `𝔳 = O_{E⁺}` | `α_∞ = |d_{E⁺}|^{1/2}|D_E|^{−n/2}∏(2π)^nτ(α)^{n−1}/(n−1)!`; times `vol(Ô)^{−n} = 2^{−fn}|D_E|^{n/2}`: `|D_E|^{1/4}∏π^nτ(α)^{n−1}/(n−1)!` | holds |
| 3.3 (a) against 3.5 (a), (b) | `Φ₀ = 1_{Ô^{j+1}}`, `α = 1`, `K = K₀` | `mass(j) = mass(j+1)·|D_E|^{1/4}(π^{j+1}/j!)^f δ`, and `|D_E|^{1/4} = rd_E^{f/2}` | consistent |
| 3.5 (c), proof route (sample) | supplier §6.4 (b), `n = l + 1` | `δ = rd_E^{−f(2j+1)/2}((2π)^{j+1}/j!)^f L⁻¹·rd_E^{−f/2}(j!/π^{j+1})^f = (2^f rd_E^{−f})^n L(n, η^n)⁻¹`; `2f·2^{1−n} ≤ 2^{−3u−13} ≤ 2^{−u−1}` | holds |
| 3.5 (d), proof route | `k ≥ 3`; control `k = 2` | `ζ(k) − 1 ≤ 2^{−k} + 2^{1−k}/(k−1) ≤ 2^{1−k}` iff `k ≥ 3`; `f·2^{−j} ≤ 2^{−3u−15} ≤ 2/2^u`; `ζ(2) − 1 = 0.645 > ½` | holds |
| 3.7 (b), (c) (sample) | `R = ℤ_p`, `g = p`, `#κ = 2`; inert, `#κ = 1`, `b` of order `−e` | volume `p^{−2} = |p|²`; `w = ϖ^e`, bound `Q^{−e}`, true `|G|² = (q_v^{−e})² = Q^{−e}` | holds, sharp |
| 4.6 (sample) | `n′ > 2n` | range of 4.5 (b) met; 4.3's sentence on non-cuspidal products agrees with `NormsOfThetaLiftsAndExchangeIdentities §4.6` at the head | consistent |
| 5.1 (a) (sample) | `p = 1`, `N = M − M*` | `(1 + kNk*ε)*ε(1 + kNk*ε) = ε + εk(N + N*)k*ε = ε`, as `k*εk = 0` | unitary |
| 6.2 (b), (c) (sample) | `e → e + 1`; units at `S ∪ S̄` | `(e+1)² = e² + 2(e+1) − 1`; `λ_fin·ν̃ = 1` on the units at `S ∪ S̄`; unramified factor `Σ_k ν̃(ϖ)^k q^{−kx}` | holds |
| 6.4 (d) (sample) | `f = 1` | `∫_{ℂ^×}(1 + log²|a|)⁻¹ d^×a = 2π·π` | finite |
| 6.7 (b) (sample) | integrand at one `τ` | `e^{−|a|²}|a|^{2z + 2m}` on `ℂ^×`: integrable iff `z + m > 0`, matching `x > −k`, `k ≤ μ` in 6.9 | consistent |
| 6.9, proof route | supplier §2.3a; control `x = 1 + min μ` | `|L(1−x)| = A^{x−1/2}∏Γ_ℂ(x+μ)/Γ_ℂ(1−x+μ)·|L(x)|`, `A^{x−1/2} = |D_E|^{x−1/2}∏q_w^{2x−1}`; then `∏q_w^{2z−1+1/2−z} = ∏q_w^{z−1/2}`; control: `Γ_ℂ(1−x+μ)` at a pole | holds |
| 7.3 (a)–(c) (sample), 7.4, 7.5 (a), (b) | against the proof routes of 2.7, 6.9, 3.3 | same hypotheses and conclusions as on main; proofs are pointers to the routes | record kept |
| C01 pointer | supplier §4.4 on main and in the open revision | "Maximal lattices"; mass is §5.5 | wrong pointer |

- Record: 7 layers, the same headings and lettered statements on main and at the head; nothing removed, renumbered or reduced to a name.
- Source locators checked against the text (2): Rallis1984Howe, Theorem I.1.1 (printed p. 345; line 435), the constant term of a lift is a lift in fewer variables; Wu2013, Proposition 3.1 (line 406), the constant term of the lift of a cusp form along `Q_a`. Both are as 6.2–6.8 describe them.
- Cross-roadmap citations resolved again (26). On main: `HermitianFormsAndLattices §§1.1, 2.5 (d), 4.4, 5.1, 5.4, 5.5, 6.0a, 6.1, 6.1b, 6.4 (b), 6.5 (a)`; `AnalyticNumberTheoryPartI §2.3a`; `ThetaKernelsForUnitaryDualPairs §§5.7c, 6.4a, 6.11 (a)–(c), 6.13a`; `LocalFactorsOfTwistsAndTypes §3.4`; all kept under the same numbers in the open revision of that family. At this head: `AdelicUnitaryGroupsAndAlgebraicModularForms §§2.1, 3.1, 3.2, 4.3, 4.4` (changed since the last round only in the proof route of 1.1 (f), the Lean names of 3.1 and 3.3, a sentence of 4.3 and the *Needs* of 4.4); `IdelicReciprocityCountsAndCyclotomicClassGroups §§7.1, 7.6, 8.1, 8.2, 8.4, 8.5` (changed only in citations of another sibling).
- Citations of this roadmap by siblings at the head (15 places: §§1.5 (c), 2.7, 3.3 (a), 3.6, 4.1, 4.4, 4.5, 4.6, 5.1, 6.1 (a), 6.8, 7.2 (d), (e)) all name sections that exist.
- Library at the pins: Mathlib `NumberField.IsCMField` (`Mathlib/NumberTheory/NumberField/CMField.lean`), `NumberField.AdeleRing` (`Mathlib/NumberTheory/NumberField/AdeleRing.lean`), `Matrix.unitaryGroup` (`Mathlib/LinearAlgebra/UnitaryGroup.lean`); Tau Ceti `TauCeti.GlobalNumberFields.HeckeCharacter` (`TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/Basic.lean`). `completedPartialZeta_one_sub` and `Grossencharacter.lFunctionC` are absent at the pin, as the README says.
- Dependency check: `depcheck: 51 roadmaps, 249 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` of `Suggested.lean` exits 0 with no messages; the file holds a module docstring and an empty namespace, so there is no declaration to probe or to compare with `#check`.
- Pull request's text: the table row for this roadmap ("2.7, 3.3, 3.5: HermitianFormsAndLattices; 6.9: AnalyticNumberTheoryPartI") matches the *Needs* lines; "no section … removed, renumbered or reordered" and "docstrings and comments only" hold for this folder; the sections of this roadmap that the description says RemainingAndMainTermsOfSecondMoments 7.4 newly uses (3.3 (a), 3.4 (c), (d), 3.7 (a)) exist. The family index's entry for this roadmap is unchanged.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups, HermitianFormsAndLattices (main and the open revision), WeilRepresentationsOnBanachSpacesOfData and DeterminantsOfThetaLiftChains. Strong approximation, Siegel's main theorem and the mass ratios are owned by HermitianFormsAndLattices, the unramified doubling integral by ThetaKernelsForUnitaryDualPairs §6.11, Hecke's functional equation by AnalyticNumberTheoryPartI §2.3a, and are cited here; nothing is owned twice, and no open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only. 2 passages (the Origins of 6.2–6.8 and the paragraph *In standard terms* of 6.8) compared with 2 sources (Rallis1984Howe, Wu2013), none shared; the sources of the other changed Origins are not legally readable here. Largest share of locators: [ShortProof], 52 of about 110. No layer was added, removed or reordered, so the arrangement was not compared again.
- Research link: 2.7 (a), 3.3 (a), 3.5 (c), (d) and 6.9 are stated as consequences of strong approximation (Kneser, Platonov), Siegel's main theorem (Siegel 1935; Weil 1965), the exact mass formula (Gan–Hanke–Yu 2001) and Hecke's functional equation (Tate 1950); Layers 2 and 4 are the Siegel–Weil and Rallis inner product formulas (Weil 1965; Rallis 1984, 1987; Li 1992). Rests on the README's Origins and References.

## Not verifiable

- Platonov and Rapinchuk (1994), Chapter 7 (Origins of 2.7 and 7.3): a book, not in the cache, not read.
- Tate (1950), §2.5 and Main Theorem 4.4.1 (Origins of 6.9 and 7.4): not in the cache, not read.
- Weil (1965), Braun (1941), Siegel (1935), Gan–Hanke–Yu (2001), Kirschmer (2016) 4.2.7 and 4.2.9 (Origins of 2.6, 3.2, 3.3, 3.5, 7.5): not in the cache, not read.
- Greenberg–Voight §5, Rallis 1984 (*Injectivity*), Li (1992), Böcherer (1983), Freitag (1991) (Origins of the sampled 1.2, 1.4, 4.6, 5.1–5.3): untouched lines, texts not in the cache, not read.

Automatic checks set aside as false positives: the listing of elaborated signatures took the docstring line of `Suggested.lean` that begins with the word "theorem" followed by "2.7" for a declaration named `2.7`; the file declares nothing.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof], a Lean repository (lsernau/grh-lean at a fixed commit), not a refereed publication (52 of about 110 locators); the change derives four of its statements from refereed theorems held by general roadmaps.
