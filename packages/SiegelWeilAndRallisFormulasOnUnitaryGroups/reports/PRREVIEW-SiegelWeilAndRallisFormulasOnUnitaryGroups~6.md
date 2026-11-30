# Review of SiegelWeilAndRallisFormulasOnUnitaryGroups (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 587 changed lines since `30bd232`. Checked: the new Layer 7 (7.1–7.5) and the fifteen new or rewritten passages in Layers 1–6, each by computation (doubling integrals in rank one at split and inert places, the mass ratio, the local densities, Hecke's functional equation) and against the supplier sections it cites, on `main` or in the sibling folders of this pull request; also the record of the README at the merge base, the dependency check, the elaboration of `Suggested.lean` and the seeded sample. There are no findings: the comparisons are correct. There are four small corrections and two format notes, none blocking: two concern the comparison paragraph of 6.8 (a misattributed two-term formula and an over-broad claim), one the wording of the induced representation in 7.1 (a), and one the overview's list of suppliers. One fact about scope is recorded for the human reviewers.

## C01 — The paragraph *In standard terms* of 6.8 credits the two-term constant-term formula to Rallis (1984), Theorem I.1.1, and Wu (2013), Proposition 3.1, which state only the cusp-form case, with one term

A reader who follows the locators (line 1553) finds a different statement. Both results concern the lift of a cusp form. There the constant term along the parabolic is the single theta lift to the smaller group at the datum evaluated at `0`, and the orbits of nonzero isotropic vectors drop out by cuspidality (Rallis1984Howe, Theorem I.1.1 and its proof, line 435 ff., printed pp. 345–348; Wu2013, Proposition 3.1, line 406, formula (3.2)). In 6.8 the surviving term is the other one, the Tate integral along the line of `X`; the first term vanishes for the plane datum. The two-term formula for theta integrals is ThetaKernelsForUnitaryDualPairs §5.7c, which the paragraph cites next. A wording that would be right: "(b)–(d) have the form of the constant-term formula for theta integrals along an isotropic line (`ThetaKernelsForUnitaryDualPairs §5.7c`); for the lift of a cusp form only the first term remains, which is the tower property of Rallis (1984), Theorem I.1.1, and Wu (2013), Proposition 3.1".

## C02 — In the same paragraph, "for every Schwartz vector at the real places, where §5.7c does not apply" holds only in §5.7c's first range

ThetaKernelsForUnitaryDualPairs §5.7c (i), for `z₀ ≥ 1 + r_∞`, asks for data finite under a maximal compact subgroup at the real places. But §5.7c (ii), for `1 − z₀ ≥ 2`, asks only that the datum be regular at a finite split place, and puts no condition at the real places. So for `rk V ≤ n/2 − 2`, 6.8 (d) adds the size of the constant but no wider class of real components (line 1566). Repair: "and, for `z₀ ≥ 1 + r_∞`, for every Schwartz vector at the real places (§5.7c (i) asks for data finite under a maximal compact subgroup)".

## C03 — 7.1 (a) gives, as the character induced from under normalised induction, the character by which the sections transform; under normalised induction the inducing character is `υ^m(det a)·|det a|^s`

Lines 1701–1703 read "induced from the character `g ↦ υ^m(det a)·|det a|^{s + p/2}` of `𝒫` (normalised induction, the modulus of `𝒫` being `|det a|^p`)". Normalised induction from that character gives sections that transform by `|det a|^{s+p}`. At `s₀ = (m − p)/2` that exponent is `(m + p)/2`, not the `m/2` of the identity stated just before the colon. The identity itself and the value of `s₀` are right: they match MetaplecticAutomorphicForms §6.2 (normalised induction `δ_P^{1/2}|det|^s`, with `s₀ = (m − n)/2` for `U(n, n)`). Repair: "of the degenerate principal series of `G(S)` obtained by normalised induction from `υ^m(det a)·|det a|^s`, whose sections transform by `υ^m(det a)·|det a|^{s + p/2}`, the modulus of `𝒫` being `|det a|^p`". 7.2 (a) (line 1808) refers to this equivariance and needs no separate change.

## C04 — The overview's list of the roadmaps that Layer 7 cites omits ThetaKernelsForUnitaryDualPairs, a supplier of 7.1 and 7.2, and names HermitianFormsAndLattices only for Witt's theorem

`ThetaKernelsForUnitaryDualPairs §§6.4a, 6.13a` are on the *Needs:* lines of 7.1 and 7.2, and `HermitianFormsAndLattices §2.5 (d)` and `§6.4 (b)` are on those of 7.3 and 7.5. By contrast `AdelicAlgebraicGroups`, which the sentence lists (line 68), is on no Layer 7 *Needs:* line: 7.3 cites its §4.2 only to say that it does not suffice. Repair: add `ThetaKernelsForUnitaryDualPairs` to the list, and add "and, for strong approximation and the ratio of masses (7.3, 7.5), `HermitianFormsAndLattices`".

## N01 — The *Origin* lines of 7.1, 7.2 and 7.5 name works with no theorem, section or page

These are Weil (1965); Rallis (1987) and Li (1992); Siegel (1935), Braun (1941) and Gan, Hanke and Yu (2001) (lines 1670, 1738, 1957). One locator in each, for instance the theorem of Gan–Hanke–Yu that gives the exact mass, would let a reader find the comparison in the literature.

## N02 — The module docstring of `Suggested.lean` lists the headlines that cannot be stated at the pins section by section (1.2–6.9) and does not mention the standard forms the overview now gives (7.1–7.5)

One bullet saying what these forms lack would keep the file in step with the README: Siegel Eisenstein series and Siegel–Weil sections on the Schwartz–Bruhat model, Hecke L-functions of base changes of characters of `U(1)`, and masses of hermitian lattices.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 7.1 (a) Levi equivariance | 2.3 (a) at `x = 0`, `χ = υ^{−m}` | factor `υ^m(det a)·|det a|^{m/2}`; `s₀ + p/2 = m/2` | identity holds; wording C03 |
| 7.1 (b) cosets ↔ Lagrangians | `p = 1`, `S = H` | Lagrangians = line of `e` and `Λ_β`, `β ∈ E⁺` (3.2 (a)), a projective line over `E⁺` | holds |
| 7.1 (d) splitting characters | `a = υ₁^p`, `b = 1` | `ã = υ^{2p}`, so `a_n = 1`; `b_m = υ^{−m}`; Corollary range `m − r ≥ ⌈m/2⌉ > p` | holds |
| 7.1 (e) density argument | 2.6 (a), (b); Weil §10.2 (a) | both sides continuous; equal on a dense image | holds |
| 7.2 (a) doubled section | `ω_{1,b} = b(det g)⁻¹ω_{1,1}` | `c_1 = b(det g)·c_b`; `Λ^□` isotropic: `x*Jy − x*Jy = 0` | holds |
| 7.2 (b) graph terms | `{(x, −δx)} = diag(δ⁻¹, 1)Λ^□` | zero term `⟨ω(g′)f′, ω(δg)f⟩ = c_b(f, f′; g′⁻¹δg)`, `b(det δ) = 1` | holds |
| 7.2 (c) unfolded doubling integral | `y_b = (b∘det)⁻¹y` | `⟨y′_b, R(g)y_b⟩ = b(det g)⁻¹⟨y′, R(g)y⟩`; product equals `k(g)` of 4.3 | holds |
| 7.2 (d) against 1.5 (b) | `n = 1`, `m = 2k`, `b = ν·υ₁^k`, split `v` | `BC(b⁻¹)υ^{2k} = ν̃⁻¹`; `L_w(k, ν̃⁻¹)L_w̄(k, ν̃⁻¹)/ζ_v(2k)` = 1.5 (b) factor | holds |
| 7.2 (d), inert | `n = 1`, `m = 3`, `b = 1` | one coset, `Z_v = 1`; `L_v(3/2, υ³)/L_v(3, η) = (1+q^{−3})⁻¹/(1+q^{−3})⁻¹ = 1` | holds |
| 7.2 (d), split | `n = 1`, `m = 3`, `X = q^{−3/2}` | `Σ_z α^{3z}X^{|z|} = (1−X²)/((1−α³X)(1−α⁻³X))` = `L·L/ζ_v(3)` | holds |
| 7.2 (d) twist | Weil §3.2 (c) | `Δ(h)^{−m} = υ_w(det h_w)^m·[L : L∩h⁻¹L]^{−m/2}`; `h ↦ h⁻¹` swaps `σ`, `σ^∨`; inert `υ_w² = 1` | no ambiguity |
| 7.2 (d) denominator | ALF-II §2.2 `d_n(s, χ)`, `χ|_{F^×} = η^m` | `d_v(s₀) = ∏_r L_v(m − r, η^{m+r})`; `d_n(s, χ) = d_n(s, χ⁻¹)` as `η^{−m} = η^m` | holds |
| 7.2 (e) | 4.4 (e) for `A = S₀ᶜ` | `K₀ ∩ G_f^{S₀ᶜ} ⊆ J`; unramified; `⟨y′, Z·y⟩ = Z·⟨y′, y⟩` | holds |
| 7.3 (a) | `W = H` | `SU(H) ≅ SL₂/E⁺`, noncompact at `v`; HFL §2.5 (d) allows `S = {v}`; AA §4.2 needs `S ⊇ ∞` | holds |
| 7.3 (c) | `levi(t, 1)` | `det = t/t̄`, onto `U(1)(𝔸)` (Idelic §7.1 (a)); `D(levi(t,1)) = D(1)` | holds |
| 7.4 (c) | ANT-I §2.3a, `A = |D_E|∏q_w²` | `|L(1−x)| = A^{x−½}∏Γ_ℂ(x+μ)/Γ_ℂ(1−x+μ)·|L(x)|`; `x = ½` gives `C = 1` | holds |
| 7.4 (d) against 6.9 (a) | `1 ≤ z < k+1` | `C(z)|L(z)|∏q^{2z−1}·∏q^{½−z} = C(z)L♯(z)`; `C` depends on `E`, `μ` only | holds |
| 7.5 (c) inert value | `e = 1` Gauss sum | `Σ_{F_{q²}} ψ(cNx) = 1 − (q+1) = −q`, `/q² = −1/q`; `δ_v = 1 − (−q)^{−n}` | holds |
| 7.5 (c) against GNQA §3.2 | source rank 1 | count over `q^{N(2n−1)}` = Fourier integral over `ϖ^{−N}O`; `Den = 1 − (−q)^{−n}` | holds |
| 7.5 (b) rank bound | `n = 2` against `n = 3` | mass off `O_v` at most `2q_v^{1−n}`; `Σq_v^{−1}` diverges, `Σq_v^{−2}` converges | `n ≥ 3` needed, stated |
| 7.5 (d) | 3.5 (b), 7.5 (c), `vol(Ô) = 2^f rd^{−f}` | ratio `rd^{f(2j+1)/2}(j!/(2π)^{j+1})^f L(j+1, η^{j+1})` = HFL §6.4 (b), `|d_{E⁺}| = rd^f` | holds |
| 3.5 standard terms | log of ratio | difference from main term is `log L(j+1, η^{j+1})`; `x = L(n, η^n)⁻¹` | holds |
| 3.3 standard terms | measures at `v` | `∏N(𝔡_v)⁻¹dz`, rescaling gives `N(𝔡_v)`; `ψ_E(t/2) = ψ_{E⁺}(t)` | holds |
| 1.4 standard terms | `y ≠ 0` eigen | `Z = 0` gives `𝒯y = 0`, so `y = 0` by (d); hence `Z ≠ 0` | holds |
| 1.5 standard terms | denominator of (c) | inert `q_w = q_v²`, split `ε = ±1`: `∏(1 − q_v^{−2k})⁻¹ = ζ^D_{E⁺}(2k)` | holds |
| 2.7 standard terms | AA §4.2 sufficiency | stated for `S ⊇ ∞`; archimedean `ρ_i` break right invariance | holds |
| 6.8 standard terms | `X = V′`, `W = W′` | `z₀ = (r+2) − (n+2)/2 = rk V − n/2 + 1`; Rallis, Wu: cuspidal, one term | C01, C02 |
| 6.9 standard terms | conductor | exponent 1 at `w` and `w̄`: norm `∏q_w²`; `μ > 0` so `Λ_H` entire | holds |
| 6.1 (d) Schwartz vector | Weil §10.4 (a) | finite moments ⟺ image of a Schwartz function | holds |
| 4.2 method correction | diagonal `= diag(−1,1)Λ^□` | zero term along diagonal `⟨f′, ω(−1)f⟩`, along `Λ^□` `⟨f′, f⟩` | holds |
| 1.2 (a) (sample) | inert `w` | `R_w` = kernel of trace `k_w → k_v`, `#R_w = q_v`, `(#R_w)² = q_w` | holds (equality) |
| 2.5 (sample) | maximum principle | `sup v = M > 0` gives `lM ≤ Σ|a_i|M < lM` | holds |
| 3.2 (d) (sample) | covolume of `E⁺` | `|d_{E⁺}|^{½}·|d_{E⁺}|^{−1} = |D_E|^{−¼}` | holds |
| 3.3 (a) (sample) | archimedean constant | vol `{|x|² ≤ t} ⊂ ℂ^n` is `π^n t^n/n!`, density `π^n t^{n−1}/(n−1)!` | holds |
| 4.1 (b) (sample) | `Ψ ⊗ vac` | `⟨F, F⟩ = Σ|Ψ|²/#M_{m×n}(O/𝔪)`; mass `/[K₀ : J]` matches 4.4 (b) | holds |
| 4.6 (sample) | rank, datum | `n′ > 2n` is 4.5's `2n < m`; indicator of `e` sharp by 4.4 (c), `eᵀe = 1` | holds |
| 5.3 (sample) | `p = 1`, `T = t` | `T[γ] = δ⁻¹γγ̄t`; primitive at `S` iff a unit at `S ∪ S̄` | holds |
| 6.3 (a) (sample) | `β = +` | both sides the same sum: trivial; `β = −` is Poisson | holds |
| 6.5 (b) (sample) | tame Gauss sum | `|Σχψ| = √q`, normalised by `q`: `|γ|² = 1/q` | holds |

- Source locators read at the text: Rallis1984Howe Theorem I.1.1 (line 435 ff., printed pp. 345–348); Wu2013 Proposition 3.1 (page 9, line 406). [ShortProof] at commit 72fead1: all 80 declaration names of the 14 sampled sections with a [ShortProof] line are present in the cited files.
- Cross-roadmap citations resolved (36): MetaplecticAutomorphicForms §§3.3, 4.5, 5.1, 6.2, 6.4, 6.11, 6.12; AutomorphicLFunctionsAndLocalFactorsPartII §§1.3, 2.2, 2.3, 3.1; ThetaKernelsForUnitaryDualPairs §§5.7c (i), (ii), 6.4a (Corollary), 6.13a (ii) (also at the head of the open revision of that family); HermitianFormsAndLattices §§2.5 (d), 6.4 (b); GeometryOfNumbersAndQuadraticArithmetic §3.2 (with `hermitianLocalDensity`, `hermitian_finite_fourier_count`, `unramified_hermitian_norm_gaussian`); AnalyticNumberTheoryPartI §2.3a; AdelicAlgebraicGroups §4.2; WeilRepresentationsOnBanachSpacesOfData §§3.1, 3.2 (c), 10.2, 10.4, 10.6, 10.7, 10.8; AdelicUnitaryGroupsAndAlgebraicModularForms §§8.1, 8.2, 8.5; IdelicReciprocityCountsAndCyclotomicClassGroups §§7.1 (a), 7.6 (a), 8.1, 8.5 (c).
- Record: all 6 layers of the README at the merge base are present under the same ids and titles, and no item is removed; the 21 deleted lines are all rewritten in place. Layer 7 is new. No route *Needs:* line cites Layer 7.
- Dependency check: `depcheck: 45 roadmaps, 390 edges, 0 problem(s)`; every supplier is on `main` or is a sibling folder of this pull request.
- Automatic checks: all passed on the worker's run; a run by hand flagged only the sibling folders (see below).
- Elaboration: `lake env lean` of `Suggested.lean` exits 0 with no messages. The file declares nothing and is unchanged by the pull request; no library declaration was opened for it.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups, HermitianFormsAndLattices, SeesawForThetaChains, RowTowerAndRallisIdentities (open and on main), DeterminantsOfThetaLiftChains, WeilRepresentationsOnBanachSpacesOfData, PairsOfFramesAtOnePlace. Shared objects and owners: the Siegel–Weil formula and the Rallis formula in L-value form (ThetaKernelsForUnitaryDualPairs §§6.4a, 6.13a); strong approximation for `SU` and mass ratios (HermitianFormsAndLattices §§2.5 (d), 6.4 (b)); the unramified doubling value (MetaplecticAutomorphicForms §6.11, AutomorphicLFunctionsAndLocalFactorsPartII §2.3); hermitian local densities (GeometryOfNumbersAndQuadraticArithmetic §3.2); Hecke's equation (AnalyticNumberTheoryPartI §2.3a). Each is cited, not re-owned. Ownership against open pull requests was checked through the overlap tool and the head of the open revision of that family.
- Source independence: changed passages only; 3 passages compared with 2 sources (the paragraph of 6.8 and the re-cited Origins of 6.2–6.8 with Rallis1984Howe and Wu2013), none shared; largest share [ShortProof], 46 of 106 locators. Contents compared with [ShortProof]: a repository of files with no order of chapters, and the added Layer 7 has no counterpart in it: independent. The other sources of the changed passages could not be read (below).
- Research link: Layer 7 states the route's results as cases of Weil's Siegel–Weil formula (Weil 1965), the doubling method and Rallis inner product formula (Rallis 1984, 1987; Li 1992), Hecke's functional equation (Tate 1950) and Siegel's mass formula (Siegel 1935; Braun 1941; Gan–Hanke–Yu 2001). Rests on the README's Origins and References.

## Not verifiable

- Tate (1950), Main Theorem 4.4.1 (Origin of 7.4): the sources service found no legal copy.
- Platonov and Rapinchuk (1994), Chapter 7 (Origin of 7.3): the sources service found no legal copy.
- Freitag (1991) (paragraph of 5.1): it resolves only to a paywalled page; the definition of a singular form given there is the standard one.
- Gan, Hanke and Yu (2001) (Origin of 7.5): only the Project Euclid landing page, with no PDF; no locator is given in any case.
- Weil (1965), Rallis (1987), Li (1992), Siegel (1935), Braun (1941): cited in the changed Origins without a locator; not fetched.

Automatic checks set aside as false positives: run by hand on this head, the check for changes outside the folder flags the READMEs of the 21 sibling roadmaps that this pull request revises together with this one. The extraction of elaborated signatures reads the section number "2.7" in the module docstring of `Suggested.lean` as a declaration, though the file declares none.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof], a Lean repository (lsernau/grh-lean at commit 72fead1, Apache-2.0 by its LICENSE file), not a refereed publication. The change relates its statements to refereed literature (Weil 1965, Rallis 1984 and 1987, Tate 1950, Gan–Hanke–Yu 2001).
