# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3298 at b61272b)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 710 changed lines since `30bd232`. The change is accepted with no finding: I recomputed every statement of the new Layer 10 and of the new *In standard terms* paragraphs (the Schrödinger, Fock and mixed-model comparisons, the splitting characters `υ⁻¹`, `a_{|n|}`, `b_{|n′|}` against ThetaKernelsForUnitaryDualPairs §§3.3b, 3.21a, 4.4a, the lift against MetaplecticAutomorphicForms §§0.15, 5.6, and the corrected 6.15 (c) against 6.1), and all hold. The folder has not changed since the previous review, so its two small corrections and one format note stand unrepaired; none blocks. One fact about the family's main source is left to the human reviewers.

## C01 — In 10.9 (a) and in the *In standard terms* paragraph of 7.2, "descent" names the transposed lift, not the descent defined in 6.4 (c)

Previous review, C01: not repaired (the text is unchanged). 6.4 (c) defines the descent as `y′ ↦ conj L^t_φ(conj y′)`, and 7.3 (a) says two different things: the transposed lift `L^t_{Φ⊗f}` carries forms of type `conj e′` to forms of type `conj e`, and the descent carries forms of type `e′` to forms of type `e`. In 10.9 (a) (line 3070) the sentence "the descents carry the forms of type `conj e′` to forms of type `conj e`" is therefore a statement 7.3 (a) does not make unless "descents" is read as "transposed lifts"; the same slip is in 7.2 (line 1946, "the descent carries the conjugate types back"). In the same sentence of 10.9 (a), "these global theta lifts carry the forms of type `e`" is looser than the paragraph of 7.2: `L_{Φ⊗f}y` is the lift of `conj y`, which has type `conj e`.

A repair of 10.9 (a): "So 7.3 (a) states that the global theta lifts by `φ` of the conjugates of the forms of type `e` are forms of type `e′`, that the transposed lifts carry forms of type `conj e′` to forms of type `conj e`, and that the descents (6.4 (c)) carry forms of type `e′` to forms of type `e`." In 7.2: "the transposed lift carries the conjugate types back".

## C02 — The description does not say that this roadmap gains suppliers

Previous review, C02: not repaired (the description still lists the suppliers gained by nine other roadmaps and not by this one). Layer 10 and the *In standard terms* paragraph of 9.3 add MetaplecticAutomorphicForms (§§0.15, 0.17, 0.18, 3.2a, 3.3, 4.5, 5.1, 5.6, 6.15), AnalyticNumberTheoryPartII (§§5.3g, 5.3h) and SmoothRepresentationsOfLocalGroups (§SR.4.3) as suppliers; the README at `30bd232` cites none of them. All three are on `main`. Layer 10 also cites sections this pull request adds elsewhere: AdelicUnitaryGroupsAndAlgebraicModularForms §8.5 and HolomorphicDiscreteSeriesOfUnitaryGroups §§9.4, 9.9.

A sentence under *What changes* would do: "WeilRepresentationsOnBanachSpacesOfData gains three suppliers, all on main, for Layer 10 and the comparison in 9.3: MetaplecticAutomorphicForms, AnalyticNumberTheoryPartII (§§5.3g, 5.3h) and SmoothRepresentationsOfLocalGroups (§SR.4.3); its 10.9 also cites the sections this pull request adds to AdelicUnitaryGroupsAndAlgebraicModularForms (§8.5) and HolomorphicDiscreteSeriesOfUnitaryGroups (§§9.4, 9.9)."

## N01 — In 10.8 (b), line 3044, `m(a)` and `n(0, z)` are 5.1's `m(a, g₀)` and `n(c, b)` with empty core and `c = 0`; saying so once would help a reader coming from 5.1. (Previous review, N01: not repaired.)

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / standard or check side) | Result |
|---|---|---|---|
| 10.1, Schrödinger formula is a representation of `β` | generic `s+t`, `s′+t′` | ratio of `ϱ(x)ϱ(y)` to `ϱ(x+y)`: `β(s,t′)/β(s′,t)`; `β(x,y) = β(s,t′)β(t,s′)`; equal. Formula = MetaplecticAutomorphicForms §0.15 with `β = ψ(½ω)` | holds |
| 10.1 (b), `Pϱ(y)P = e(y)P`, `P* = P` | substitution `x = z+y+z′` | `β(z+y, x−y−z) = β(z+y, x)`; inner integral is the vacuum identity, value `e(y)e(x)`; `e` even and real gives `P* = P` | holds |
| 10.1 (b), `μ = μ_𝒳 × μ_𝒴` | Fock datum, `ι` a point, `𝒳 = ℝ`, `𝒴 = iℝ` | `β(u, it)² = e^{−2itu}`; self-dual product measure `du dt/π`; `μ = π⁻¹·Lebesgue`; `∫e^{−\|x\|²}/π = 1` | holds |
| 10.1 (c), `ℐ_𝒳 ∘ ϱ_𝒳(y) = ϱ(y) ∘ ℐ_𝒳` | generic `y`, `x` | `ϱ_𝒳(−y)ϱ_𝒳(x) = conj β(y,x)ϱ_𝒳(x−y)`, giving `β(y,x)(ℐφ)(x−y)` = 1.1's `ϱ(y)` | holds |
| 10.1 (d) (ii), forms | `x*Jx = ε_s` | `y′*ε_s y = γ′*Jγ`; `ȷγ*Jγ` has trace `0`; `β_s = ψ⁺(½⟪·,·⟫_s)`; finite part of `ε_s` is `1` (Conventions) | holds |
| 10.2 (c) (seeded), place `v ∤ 2` | `z ∈ Ô_v^n` | `ȷ⁻¹ = 1 − 2c₀` integral, so `ψ₀(−¼ȷ⁻¹z*z) = 1` and `semi = 1`: vacuum is `1_{Ô_v^n}` | holds |
| 10.2 (e) (seeded) | `n` empty; `n` nonempty | `n = ∅`: `𝒮 = S = ℂ`, hypothesis needed and stated; else `Σ2^{−k}φ_vac(·+z_k)` has non-compact finite support, norm sum `≤ ‖vac‖` | holds |
| 10.3 (a) | `ε = +1` and `ε = −1`, one variable | exponent `zy − \|y\|²/2` resp. `zȳ − \|y\|²/2` = `⟨ζ(y), z⟩ − \|y\|²/2`; shift `z − ζ(y)`; `𝔟(v_P) = P` | holds |
| 10.3 (b) | `F = 1`, `F = z^k` | `‖1‖_ℬ = 1 ≤ ‖1‖₁ = 2`; `‖z^k‖²_ℬ = k!` | holds |
| 10.4 (a) | `v` of finite moments | `ℐ(∫v(y)ϱ_𝒳(y)φ_e) = ∫v(y)ϱ(y)e = e(0)·v = v` (1.2 (b)); seminorms of `ϱ_𝒳(y)φ_e` polynomial in `y` | holds |
| 5.4 / 10.5 (a), (c) (seeded) | `y = s + t`, `s = e_Sy`, `t = e_{S̄}y` | `ρ_S(y)Ψ(u) = ψ₀(t*u + ½t*s)Ψ(u+s)` = `β(s,t)β(u,t)²Ψ(u+s)`; `conj χ_𝔸(d) = υ(d)⁻¹\|d\|^{−1/2}`, unitary since `∫\|Ψ∘g⁻¹\|² = \|det g\|∫\|Ψ\|²` | holds |
| 10.6 (a), (b) | rational `γ = a + b`; measures `cμ_𝒳`, `c⁻¹μ_𝒴` | Poisson in `b` then sum in `a`: `ϑ(φ)·conj ϑ(φ′)`; mean in 3.6 (b) is `1`, so `\|𝔠\| = 1`; rescaled: `ℐ ↦ c^{1/2}ℐ`, `\|𝔠\| ↦ c^{1/2}` | holds |
| 10.7 (a) (seeded) | real, inert, split; `x ∈ 𝔸_{E⁺}^×` | disc `(ζ−ζ⁻¹)² = ζ⁻²(ζ²−1)²`, unit (2520 not a prime power); `υ`: sign, `−1`, `υ((ϖ,1))υ((ϖ,1))⁻¹ = 1`; `a_k(x) = υ(x)^{−k} = η^k` | holds |
| 6.1 / 10.7 (b) (seeded), condition (4) | `A = {w}` split | 6.3 (a): `a_n(det_A h)b_{n′}(det_A g)⁻¹` × positive; §4.4a Check for `(X₁^*, δ′X₂)`: `χ̃_W(det g)⁻¹χ̃_V(det h)`; dimensions `η^{\|n\|}`, `η^{\|n′\|}` match | agree |
| 10.7 (c) | `S = I_1`, `a = b = 1` | `a_1 = υ⁻¹`, `b_{\|n\|} = υ^{−\|n\|}`; `ω_{1,1}(t, 1) = ω_V(t⁻¹·1_n)` from `x ↦ hxg⁻¹` | holds |
| 10.7 (d) | block-diagonal `u`; weights `γ_w`, `γ′_w` | `det_J(u) = det(u₊₊)⁻¹det(u₋₋)`; `det_J^{−1/2}det^{−1/2} = det(u₋₋)⁻¹ = ω_s(u)e/e`; `a_{\|n\|,w} = (z/\|z\|)^{2γ_w−\|n\|}`; `β_s = e^{i·Im(Y*εX)}` in real coordinates | holds |
| 10.7 (e) and headline (2) | MetaplecticAutomorphicForms §5.6 | there `θ_φ(f) = ∫θ·conj f`; so `L_{ℐφ}y = 𝔠·θ_φ(conj y)` | holds |
| 10.8 (a) (seeded) | 5.1 mixed law | operator `ψ(½ȷb*(2x+a))ϱ₀(w)F(x+a)` is the mixed law verbatim | holds |
| 10.8 (b) (seeded), 5.6 *In standard terms* | `V₀ = 0` | `β_s(lξ, kb)² = ψ(ȷb*ξ)`; mean over `b` leaves `𝔠φ(lx)`; §3.3b intrinsic: `χ_V(det h\|_Y)\|det h\|_Y\|^{−1/2}` with `h\|_Y = (a*)⁻¹`, `χ_V = υ⁻¹`: `υ(det a)⁻¹\|det a\|^{1/2}` | agree |
| 9.3 *In standard terms* (seeded), headline (6) | general `n`, `k`; `α = a_n(ϖ)q^{n/2}`, `β = b_m(ϖ)q^{m/2}` | `T_i ↦ q^{i(n−i)/2}e_i(ς)` (= §SR.4.3); `ς′ = q^{k/2}αβ⁻¹ς = (a_n/b_m)ς`; segment `a_n q^{l−(k−1)/2}`; §3.21a (iii) with `d − n = k`: same list | agree |
| 7.2 *In standard terms* (seeded), 10.9, headline (4), C01 | 7.3 (a); 7.2 (a) parameters | `conj y` of type `conj e`, its lift of type `e′`; gap `500(n+n′)³ ≥ 500n′³` so §8.5 applies; §9.9 (b) pairs `l′_w/2` with `−l_w/2`; "descent" used for `L^t` | holds; C01 |
| 6.15 (c) | 6.1's `x ↦ hxg⁻¹` on `Hom(V′, V⁻ ⊕ V″)` | source `V′` (`g′`), target `V⁻ ⊕ V″` (`(g⁻, g″)`): `x ↦ (g⁻, g″)xg′⁻¹`, the corrected text | holds |
| 4.2 (seeded), changed sentence | ThetaLiftsForDefiniteUnitaryGroups §1.8 on `main` | section exists; 10.2 (c) and 10.3 (c) are the maps between the two models | holds |
| Headlines (1), (3), (5) *In standard terms* | overview against 10.2, 10.4, 10.6, 10.7, 7.4 | (1) `υ⁻¹`, `\|𝔠\| = 1` as in 10.6, 10.7 (c); (3) one moment used in 6.6, all moments in 10.4; (5) proportionality with undetermined `β` vs equality in §6.15 | described correctly |

- Layers: the README at `30bd232` has 9 layers; the head keeps all, with ids and titles, and adds Layer 10 (0 headings removed, 10 added). The 23 deleted lines are rewritten commentary (overview, Layer 2 opening, the notes of 3.4, 4.2, 5.5 and 6.6, 6.15 (c), "nine layers"); no item, Check or statement is deleted.
- Seeded targets in changed text checked: 4.2, 5.4, 6.1, 7.2, 9.3, 10.2, 10.5, 10.7, 10.8. Seeded targets in untouched text the change does not affect: 4.4, 6.10, 6.14, 7.6, 8.1, 9.1.
- Cross-roadmap citations of the change resolved: on `main`, MetaplecticAutomorphicForms §§0.15, 0.17, 0.18, 3.2a, 3.3, 4.5, 5.1, 5.6, 6.15; ThetaKernelsForUnitaryDualPairs §§3.3b, 3.21a, 3.45, 3.46, 4.4a (and its Checks); AnalyticNumberTheoryPartII §§5.3g, 5.3h; SmoothRepresentationsOfLocalGroups §SR.4.3; ThetaLiftsForDefiniteUnitaryGroups §1.8. At this head: AdelicUnitaryGroupsAndAlgebraicModularForms §§2.1, 2.2, 8.5; HolomorphicDiscreteSeriesOfUnitaryGroups §§8.1, 9.4, 9.9. The ids of MetaplecticAutomorphicForms and ThetaKernelsForUnitaryDualPairs also exist at the head of the open revision of those two roadmaps.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, MetaplecticAutomorphicForms and DeterminantsOfThetaLiftChains on `main`, and ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups and HolomorphicDiscreteSeriesOfUnitaryGroups at this head. Shared objects: the global Weil representation of a unitary pair, its Siegel-parabolic formulas, the unramified correspondence and the Fock model (owner ThetaKernelsForUnitaryDualPairs §§4.4a, 3.3b, 3.21a, 3.45); the Schrödinger model, theta kernel and global theta lift (owner MetaplecticAutomorphicForms §§0.15–0.18, 5.1, 5.6). Layer 10 cites both owners and states only comparisons of this roadmap's own objects with them; ThetaLiftChainsAndTheSeesawIdentity and SiegelWeilAndRallisFormulasOnUnitaryGroups cite §§10.2, 10.4, 10.7, 10.9 and restate nothing. HolomorphicDiscreteSeriesOfUnitaryGroups §9.9 cites §§10.3, 10.7 (d) and 10.9 cites its §9.9 (b): no cycle between sections (10.3, 10.7 do not need 10.9).
- Library declarations opened: none; the change touches no Lean, and `Suggested.lean` declares nothing (its docstring names the six headlines as not statable). No one-tactic probe applies.
- Automatic checks: all passed. Dependency check: `depcheck: 43 roadmaps, 365 edges, 0 problem(s)`. Nothing changed outside the pull request's own folders.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output.
- Previous review: no findings; C01, C02, N01 not repaired (no change to the folder or, for C02, to the description's account of this roadmap).

Source independence: changed passages only. 12 passages of the change (the overview, the *In standard terms* paragraphs of 1.1, 2.1, 5.4, 5.6, 9.3, and 10.1, 10.2, 10.5, 10.6, 10.7, 10.8) compared with the texts they cite, MetaplecticAutomorphicForms §§0.15, 5.6, ThetaKernelsForUnitaryDualPairs §§3.3b, 3.21a, 3.45, 4.4a, AnalyticNumberTheoryPartII §5.3h and SmoothRepresentationsOfLocalGroups §SR.4.3: none shared beyond formulas. The change adds no locator into an external source; the largest share of the README's locators is [ShortProof] (62 file lines, all in Layers 1–9), not opened this round. The arrangement of Layer 10 follows no source's contents: it draws on MetaplecticAutomorphicForms §§0.15–0.18, 3.x, 5.x and ThetaKernelsForUnitaryDualPairs §§3.x, 4.4a out of their order.

Research link: Layer 10 identifies the route's space of data, Weil representation, theta kernels and lifts with the Schrödinger model, the global Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996) and global theta lifts (Weil 1964), and 9.3 with the split unramified correspondence (Rallis 1982; Mínguez 2008); rests on the README's overview and Origin lines.

## Not verifiable

- The external works on Layer 10's Origin lines (Bargmann 1961, Weil 1964, Kudla 1984 and 1994, Harris–Kudla–Sweet 1996, Gan–Ichino 2016, Li 1990): not opened; the change cites them only "as cited in" earlier sections, with no new locator.
- [ShortProof]: not opened this round; the change adds no locator into it, and 6.15 (c) was checked against 6.1 only.
- Seeded targets in untouched text (4.4, 6.10, 6.14, 7.6, 8.1, 9.1): outside a review of the change.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References), a Lean repository rather than a refereed publication; the family's scope was decided when it merged. Layer 10, added here, ties the route's objects to the published theory.
