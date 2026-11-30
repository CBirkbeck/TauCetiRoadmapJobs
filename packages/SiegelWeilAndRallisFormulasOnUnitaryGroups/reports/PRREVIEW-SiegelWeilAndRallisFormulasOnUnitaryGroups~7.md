# Review of SiegelWeilAndRallisFormulasOnUnitaryGroups (pull request #3298 at b61272b)
Folder: `TauCetiRoadmap/ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 587 changed lines since `30bd232`. Checked: the new Layer 7 (7.1–7.5) and the new or rewritten passages of Layers 1–6, each recomputed (the Levi equivariance and the point `s₀`, the zero terms along graphs, the unramified doubling factor at split and inert places against 1.5 (b), Hecke's equation in absolute values, the local densities and the mass ratio) and read against the supplier sections it cites; also the record of the README at the merge base, the dependency check, the elaboration of `Suggested.lean` and the seeded sample where it falls in changed text. The folder is unchanged since the previous review, which had no findings; this one has none either. There are five small corrections and two format notes, none blocking: four corrections are those of the previous review, verified again and still open, and one concerns the pull request's description. One fact about scope is recorded for the human reviewers.

## C01 — The paragraph *In standard terms* of 6.8 credits a two-term constant-term formula to Rallis (1984), Theorem I.1.1, and Wu (2013), Proposition 3.1, which state the cusp-form case, with one term

A reader who follows the locators (line 1553) finds another statement. Both results are about the lift of a cusp form: the constant term along the parabolic is the single lift to the smaller group at the datum evaluated at `0`, the other orbits vanishing by cuspidality (Wu2013 line 406, Proposition 3.1, formula (3.2); Rallis1984Howe line 435, Theorem I.1.1, printed p. 345, with the cuspidality step at line 469). In 6.8 the theta integral is of no cusp form, and the term that survives is the other one, the Tate integral along the line of `X`. The two-term formula is `ThetaKernelsForUnitaryDualPairs §5.7c`, which the paragraph cites next. A wording that would be right: "(b)–(d) have the form of the constant-term formula for theta integrals along an isotropic line (`ThetaKernelsForUnitaryDualPairs §5.7c`); for the lift of a cusp form only the first term remains, which is the tower property of Rallis (1984), Theorem I.1.1, and Wu (2013), Proposition 3.1".

## C02 — In the same paragraph, "for every Schwartz vector at the real places, where §5.7c does not apply" holds only in the first range of §5.7c

`ThetaKernelsForUnitaryDualPairs §5.7c (i)`, for `z₀ ≥ 1 + r_∞`, asks for data finite under `K_X` at the real places; `§5.7c (ii)`, for `1 − z₀ ≥ 2`, asks only for a datum regular at a finite split place and puts no condition at the real places. So for `rk V ≤ n/2 − 2`, 6.8 (d) adds the size of the constant, not a wider class of real components (line 1566). Repair: "and, for `z₀ ≥ 1 + r_∞`, for every Schwartz vector at the real places (§5.7c (i) asks for data finite under a maximal compact subgroup there)".

## C03 — 7.1 (a) calls `υ^m(det a)·|det a|^{s + p/2}` the character induced from "(normalised induction …)"; that is the character by which the sections transform, and under normalised induction the inducing character is `υ^m(det a)·|det a|^s`

Read literally (lines 1701–1703), normalised induction from `υ^m(det a)·|det a|^{s + p/2}` gives sections that transform by `|det a|^{s + p}`, which at `s₀ = (m − p)/2` is `|det a|^{(m+p)/2}`, not the `|det a|^{m/2}` of the identity stated in the same sentence. The identity and `s₀` are right: 2.3 (a) at `x = 0` gives `υ^m(det a)·|det a|^{m/2}`, and `s₀ + p/2 = m/2`, as in `MetaplecticAutomorphicForms §6.2` (normalised induction `δ_P^{1/2}|det|^s`). Repair: "obtained by normalised induction from `υ^m(det a)·|det a|^s`, whose sections transform by `υ^m(det a)·|det a|^{s + p/2}`, the modulus of `𝒫` being `|det a|^p`". 7.2 (a), which has no such parenthesis, reads correctly as it stands.

## C04 — The overview's list of the roadmaps that Layer 7 cites omits ThetaKernelsForUnitaryDualPairs and names HermitianFormsAndLattices only for Witt's theorem

`ThetaKernelsForUnitaryDualPairs §§6.4a, 6.13a` are on the *Needs:* lines of 7.1 and 7.2, and `HermitianFormsAndLattices §2.5 (d)`, `§6.4 (b)` on those of 7.3 and 7.5, while `AdelicAlgebraicGroups`, which the sentence lists (line 68), is on no *Needs:* line of Layer 7 (7.3 cites its §4.2 to say that it does not suffice). Repair: add `ThetaKernelsForUnitaryDualPairs` to the list and "and, for strong approximation and the ratio of masses (7.3, 7.5), `HermitianFormsAndLattices`".

## C05 — The pull request's description does not say which suppliers this roadmap gains

The description lists the suppliers gained roadmap by roadmap, and has no entry for this one. Its Layer 7 puts on *Needs:* lines three roadmaps that the README at the merge base does not name at all, `MetaplecticAutomorphicForms` (§§3.3, 4.5, 5.1, 6.2, 6.4, 6.11, 6.12), `AutomorphicLFunctionsAndLocalFactorsPartII` (§§1.3, 2.2, 2.3, 3.1) and `GeometryOfNumbersAndQuadraticArithmetic` (§3.2), and four that it named only in closing sentences: `AnalyticNumberTheoryPartI` (§2.3a), `ThetaKernelsForUnitaryDualPairs` (§§6.4a, 6.13a), `HermitianFormsAndLattices` (§§2.5 (d), 6.4 (b)) and, cited without being used, `AdelicAlgebraicGroups` (§4.2). A sentence that would be right: "SiegelWeilAndRallisFormulasOnUnitaryGroups gains three suppliers, all on main and named only by its Layer 7 and the paragraphs that refer to it: MetaplecticAutomorphicForms, AutomorphicLFunctionsAndLocalFactorsPartII and GeometryOfNumbersAndQuadraticArithmetic; its Layer 7 also needs AnalyticNumberTheoryPartI §2.3a, ThetaKernelsForUnitaryDualPairs §§6.4a, 6.13a and HermitianFormsAndLattices §§2.5 (d), 6.4 (b), which it named before only as theorems that also imply its results".

## N01 — The *Origin* lines of 7.1, 7.2 and 7.5 name works with no theorem, section or page

Weil (1965); Rallis (1987) and Li (1992); Siegel (1935), Braun (1941) and Gan, Hanke and Yu (2001) (lines 1670, 1738, 1957). One locator in each would let a reader find the comparison in the literature.

## N02 — The module docstring of `Suggested.lean` lists what cannot be stated at the pins for 1.2–6.9 and does not mention the standard forms the overview now gives (7.1–7.5)

One bullet saying what these lack (Siegel Eisenstein series and Siegel–Weil sections on the Schwartz–Bruhat model, Hecke L-functions of base changes of characters of `U(1)`, masses of hermitian lattices) would keep the file in step with the README.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 7.1 (a) Levi equivariance | 2.3 (a) at `x = 0`, `h = 1`, `χ = υ^{−m}` | factor `χ(det a)⁻¹|det a|^{m/2} = υ^m(det a)|det a|^{m/2}`; `s₀ + p/2 = m/2` | identity holds; wording C03 |
| 7.1 (b) cosets and Lagrangians | `z ↦ zγ`; `p·γ` | maps vanishing on `Λ₀` go to those vanishing on `γ⁻¹Λ₀`; `(pγ)⁻¹Λ₀ = γ⁻¹Λ₀`; rational `a`: `υ(det a) = |det a| = 1` | holds |
| 7.1 (d) splitting characters | `a = υ₁^p`, `b = 1`, `n = 2p` | `a_n(x) = υ(x/x̄)^p υ(x)^{−2p} = 1`; `b_m = υ^{−m}`; Corollary range `m − r ≥ m/2 > p` | holds |
| 7.1 (e) | 2.6 (a), (b) | both sides bounded by a constant times `‖f‖`; equal on a dense image | holds |
| 7.2 set-up, `Λ^□` | `(x, −x)`; diagonal | `x*Jx − x*Jx = 0`; annihilator `{(z, z)}`; diagonal `= diag(−1, 1)Λ^□` | holds |
| 7.2 (a) | `ω_{1,b} = b(det g)⁻¹ω_{1,1}` | `c_1 = b(det g)·c_b` | holds |
| 7.2 (b) graphs | `diag(δ⁻¹, 1)(x, −x)` | `= (y, −δy)`; zero term `⟨ω(g′)f′, ω(δg)f⟩ = c_b(f, f′; g′⁻¹δg)`; `δ = −1` gives the diagonal value | holds; agrees with the rewritten method of 4.2 |
| 7.2 (c) | `y_b = (b∘det)⁻¹y` | `⟨y′_b, R(g)y_b⟩ = b(det g)⁻¹⟨y′, R(g)y⟩`; product is `k(g)` of 4.3 | holds |
| 7.2 (d) multiplier at a split place | Weil §3.2 (c), `n = 1`, `a = ϖ^z` | `Δ = I_w·|det a|^{−1/2}·υ_w(det a)⁻¹`; `I_w/I_w̄ = q^{−z} = |a|`, so `Δ^{−m} = υ_w^m·I^{−m/2}` | holds |
| 7.2 (d) split, `n = 1` | `X = q^{−m/2}`, `α = (Π_vυ_w^m)(ϖ_w)` | `Σ_z α^z X^{|z|} = (1 − X²)/((1 − αX)(1 − α⁻¹X))`; `X² = q^{−2s₀−1}` | equals `L·L/ζ_v(2s₀+1)` |
| 7.2 (d) against 1.5 (b) | `m = 2k`, `b = ν·υ₁^k`, `y = 1` | `(Πυ_w^{2k})(ϖ_w) = ν̃(ϖ_w)⁻¹`; factor `(1 − q^{−2k})/((1 − ν̃(ϖ_w)⁻¹q^{−k})(1 − ν̃(ϖ_w̄)⁻¹q^{−k}))` | equals 1.5 (b) |
| 7.2 (d) inert | `n = 1`, `m = 3` and `m = 4`, `b = 1` | one coset, `Z = 1`; `L_w(3/2, υ³)/L_v(3, η³) = (1+q^{−3})⁻¹/(1+q^{−3})⁻¹`; `L_w(2, υ⁴)/L_v(4, η⁴) = 1` | holds |
| 7.2 (d) denominator and twist | ALF-II §§2.2, 2.3 with `χ = υ^m` | `d_n(s₀, χ) = ∏_r L_v(m − r, η^{m+r})`; `L(BC(Π^∨) ⊗ υ^{−m}) = L(BC(Π) ⊗ υ^m)` since `(υ^m)^c = υ^{−m}` | holds |
| 7.2 (e) against TKUDP §6.13a (ii), linear lift | pair `(S^*, δ′T)`, `χ = b_m` | `U(S)` acts on `S^*` through conjugation, so `L(BC(π^∨) ⊗ b_m) = L(BC(π) ⊗ b_m⁻¹) = L(BC(Π) ⊗ υ^m)` | same form |
| 7.3 (a)–(c) | `W = H`; `levi(t, 1)` | `SU(H)` a form of `SL₂`, isotropic at `v`; `g⁻¹ρg` supported above `v`; `det levi(t, 1) = t/t̄`, onto `U(1)(𝔸)` | holds |
| 7.4 (a) | `w ∈ S`, unit `x` | value `ψ_w(x)` at `w`, `ψ_w(x̄)⁻¹` at `w̄`; conductor norm `∏ q_w·q_w` | holds |
| 7.4 (c) | ANT-I §2.3a, `A = |D_E|∏q_w²`, `k_τ = 2μ_τ` | `|L(1−x)| = A^{x−½}∏Γ_ℂ(x+μ)/Γ_ℂ(1−x+μ)·|L(x)|`; gamma factors finite for `−min μ < x < 1 + min μ` | holds |
| 7.4 (d) against 6.9 (a) | `1 ≤ z < k + 1` | `q_w^{2z−1}·q_w^{½−z} = q_w^{z−½}`: right side `C(z)L♯(z)`; `1 − z + μ_τ > 0`; `C` depends on `E`, `μ` only | holds |
| 7.5 (a) | shells `ord z = −e` | `Σ_e q^e·q^{−en}` converges iff `n ≥ 2` | holds |
| 7.5 (b) | measures of 3.1 (c) | `{z : ψ_f(zÔ) = 1} = 𝔡_{E⁺}⁻¹`: factor `N(𝔡_v)⁻¹·N(𝔡_v) = 1`; tail `≤ 2q_v^{1−n}`, summable iff `n ≥ 3` | holds |
| 7.5 (c) | `α = 1`, inert and split | Gauss sum `(1 − (q+1))/q² = −1/q`; shell integral of `ψ′(−z)`: `−1` (`e = 1`), `0` (`e ≥ 2`); `δ_v = 1 − (−q)^{−n}`, split `1 − q^{−n}` | `= L_v(n, η_v^n)⁻¹` |
| 7.5 (d), 3.5 standard terms | 3.5 (b), `vol(Ô) = 2^f rd^{−f}` | `rd^{−f/2}(j!/π^{j+1})^f 2^{−f(j+1)} rd^{f(j+1)} L = rd^{f(2j+1)/2}(j!/(2π)^{j+1})^f L(j+1, η^{j+1})` | equals HFL §6.4 (b) with `|d_{E⁺}| = rd^f` |
| 6.8 standard terms | `X = V′`, `W = W′` in §5.7c | `z₀ = (rk V + 2) − (n + 2)/2 = rk V − n/2 + 1`; gap of §5.7c is `0 ≤ z₀ ≤ r_∞` | ranges right; C01, C02 |
| 6.9, 1.4, 1.5, 2.6, 2.7, 4.2–4.5 standard terms | each against its 7.x | restate 7.4 (c), (d); 7.2 (d), (e); 7.1 (a)–(e); 7.3; 7.2 (a)–(e) with the same constants | agree |
| 2.1 (d), 6.1 (d), 5.1 remarks | Weil §§10.8 (b), 10.4 (a) | `(ℐ_𝕏φ)[x] = c·φ(lx)`, `|c| = 1`; finite moments iff Schwartz | agree |

- Source locators read at the text (2): Wu2013 Proposition 3.1 (line 406, p. 9 of the arXiv version); Rallis1984Howe Theorem I.1.1 (line 435, printed p. 345).
- Cross-roadmap citations resolved (34) on `main` or in the sibling folders of this pull request: MetaplecticAutomorphicForms §§3.3, 4.5, 5.1, 6.2, 6.4, 6.11, 6.12; AutomorphicLFunctionsAndLocalFactorsPartII §§1.3, 2.2, 2.3, 3.1; ThetaKernelsForUnitaryDualPairs §§5.7c (i), (ii), 6.4a (Corollary), 6.13a (ii); HermitianFormsAndLattices §§2.5 (d), 6.4 (b); GeometryOfNumbersAndQuadraticArithmetic §3.2 (three named statements); AnalyticNumberTheoryPartI §2.3a; AdelicAlgebraicGroups §4.2; WeilRepresentationsOnBanachSpacesOfData §§3.1, 3.2 (c), 6.1, 10.4, 10.6, 10.7, 10.8; AdelicUnitaryGroupsAndAlgebraicModularForms §§2.1, 8.1, 8.2, 8.5; IdelicReciprocityCountsAndCyclotomicClassGroups §§7.1 (a), 7.6, 8.5 (c).
- Record: the six layers of the README at the merge base keep their ids and titles and no item is removed; the 21 deleted lines are rewritten in place. Layer 7 is new, and no route *Needs:* line cites it.
- Previous review: no findings; its four small corrections and two format notes concern text that is unchanged, and are repeated above after a new verification.
- Dependency check: `depcheck: 43 roadmaps, 366 edges, 0 problem(s)`.
- Automatic checks: all passed. Elaboration: `lake env lean` of `Suggested.lean` exits 0 with no messages; the file declares nothing, so there is no declaration to probe with one tactic and no signature to compare.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups, HermitianFormsAndLattices, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains; shared objects and owners: the Siegel–Weil formula and the Rallis formula in L-value form (ThetaKernelsForUnitaryDualPairs §§6.4a, 6.13a), strong approximation for `SU` and ratios of masses (HermitianFormsAndLattices §§2.5 (d), 6.4 (b)), the unramified doubling value (MetaplecticAutomorphicForms §6.11, AutomorphicLFunctionsAndLocalFactorsPartII §2.3), hermitian local densities (GeometryOfNumbersAndQuadraticArithmetic §3.2), Hecke's equation (AnalyticNumberTheoryPartI §2.3a); each is cited here, not owned again. No open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only; 2 passages compared with 2 sources (the paragraph of 6.8 with Wu2013 and Rallis1984Howe), none shared; largest share [ShortProof], 46 of about 106 locators; Layer 7 is arranged by this roadmap's own Layers 2, 4, 2, 6, 3 and has no counterpart in [ShortProof] or in a source's contents: independent. Tate (1950) and Platonov–Rapinchuk (1994) were not read.
- Research link: Layer 7 states the route's results as cases of Weil's Siegel–Weil formula (Weil 1965), the doubling method and Rallis inner product formula (Rallis 1984, 1987; Li 1992), Hecke's functional equation (Tate 1950) and the mass formula (Siegel 1935; Gan–Hanke–Yu 2001); rests on the README's Origins and References.

## Not verifiable

- Tate (1950), Main Theorem 4.4.1 (Origin of 7.4), and Platonov and Rapinchuk (1994), Chapter 7 (Origin of 7.3): no legal copy was found in the previous round, and none was looked for again; the statements used are those of AnalyticNumberTheoryPartI §2.3a and HermitianFormsAndLattices §2.5 (d), which were read.
- Freitag (1991) (remark of 5.1): not read; the definition of a singular form given there is the standard one.
- Weil (1965), Rallis (1987), Li (1992), Siegel (1935), Braun (1941), Gan–Hanke–Yu (2001): cited in the new Origins without a locator; not read.
- The [ShortProof] locators of the sampled sections 1.1, 2.1, 2.7, 3.5, 4.4, 4.5, 6.3, 6.4, 6.6, 6.7, 6.8 stand in untouched lines and were not opened again in this round.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof], a Lean repository (lsernau/grh-lean at a fixed commit), not a refereed publication; the change relates its statements to refereed literature (Weil 1965, Rallis 1984 and 1987, Tate 1950, Gan–Hanke–Yu 2001).
