# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 710 changed lines since `30bd232`. The change is accepted with no finding. I checked every statement of the new Layer 10 and every new *In standard terms* paragraph by computation. That covers the Schrödinger, Fock and mixed-model comparisons, the splitting characters `υ⁻¹`, `a_{|n|}`, `b_{|n′|}` against ThetaKernelsForUnitaryDualPairs §4.4a, the Levi law against §3.3b, and the Satake reading of 9.3 against §3.21a. I also checked the corrected action in 6.15 (c) against 6.1 and against the formal proof. There are two small corrections and one format note, none blocking: 10.9 (a) and 7.2 use "descent" for the transposed lift, and the description does not name the three suppliers the change adds. One fact about the family's main source is left to the human reviewers.

## C01 — In 10.9 (a) and in the *In standard terms* paragraph of 7.2, "descent" names the transposed lift, not the descent defined in 6.4 (c)

A reader who takes "descent" in the sense of 6.4 (c), the map `y′ ↦ conj L^t_φ(conj y′)`, reads 10.9 (a) (lines 3069–3071) as saying that 7.3 (a) sends forms of type `conj e′` to forms of type `conj e`. 7.3 (a) does not say that. It says that the descent sends type `e′` to type `e`, and that the transposed lift `L^t_{Φ⊗f}`, the lift for the exchanged kernel, sends type `conj e′` to type `conj e`. The sentence is true only if "descents" means the transposed lifts. In the same sentence, "these global theta lifts carry the forms of type `e`" is looser than 7.2's own paragraph. `L_{Φ⊗f}y` is the lift of `conj y`, and `conj y` has type `conj e`.

A smaller repair would be: "So 7.3 (a) states that the global theta lifts by `φ` of the conjugates of the forms of type `e` are forms of type `e′`, that the transposed lifts carry forms of type `conj e′` to forms of type `conj e`, and that the descents (6.4 (c)) carry forms of type `e′` to forms of type `e`." In 7.2 (line 1946), "the descent carries the conjugate types back" would become "the transposed lift carries the conjugate types back".

## C02 — The description does not say that this roadmap gains three suppliers

Layer 10, together with the *In standard terms* paragraph of 9.3, adds MetaplecticAutomorphicForms (§§0.15, 0.17, 0.18, 3.2a, 3.3, 4.5, 5.1, 5.6, 6.15), AnalyticNumberTheoryPartII (§§5.3g, 5.3h) and SmoothRepresentationsOfLocalGroups (§SR.4.3) as suppliers. The README at `30bd232` cites none of the three. All three are on `main`, so the supply is in order. The description only says that each comparison rests on "the general roadmaps that own the standard object". A sentence under *What changes* would fix this, for example: "WeilRepresentationsOnBanachSpacesOfData gains MetaplecticAutomorphicForms, AnalyticNumberTheoryPartII and SmoothRepresentationsOfLocalGroups as suppliers of Layer 10 and of 9.3's comparison."

## N01 — In 10.8 (b), line 3044, `m(a)` and `n(0, z)` are 5.1's `m(a, g₀)` and `n(c, b)` with empty core and `c = 0`; saying so once would help a reader coming from 5.1.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / standard or check side) | Result |
|---|---|---|---|
| Headline (1), *In standard terms*: `ω_V` is the global Weil representation for `υ⁻¹` (10.7 (a), (c)) | real place, inert and split uniformiser | `υ(−1) = −1 = η(−1)`; inert: `υ(ϖ) = −1 = η(ϖ)`; split: `υ((ϖ, ϖ)) = υ((ϖ, 1))·υ((ϖ, 1))⁻¹ = 1 = η` | holds |
| 10.7 (a), unramifiedness | `ζ` of order 5040; control `ℚ(ζ₈)/ℚ(√2)` | `(ζ − ζ⁻¹)² = ζ⁻²(ζ² − 1)²`, a unit as 2520 is no prime power; order 8: `1 − i` has norm 2, ramified | holds; hypothesis needed |
| 10.7 (a), `a_k` restricted to `𝔸_{E⁺}^×` | `x ∈ 𝔸_{E⁺}^×` | `a(x/x̄) = a(1) = 1`, `υ^{−k} = η^{−k} = η^k` | holds |
| 10.7 (c), `Hom(I_1, V) = V` | 6.1 with `S = I_1`, `a = b = 1` | Gram `J_V ⊗ 1ᵀ = J_V`, signs `s_i`; `a_1 = υ⁻¹`, `b_{|n|} = υ^{−|n|}` | holds |
| 10.7 (b), condition (4) of §4.4a | `A = {w}` split, 6.3 (a) | 6.3 (a) gives `b_{|n′|}(det_A g)⁻¹a_{|n|}(det_A h)`; Check of §4.4a for `(X₁^*, δ′X₂)` gives `χ̃_W(det g)⁻¹χ̃_V(det h)`, with `χ̃((t, t⁻¹)) = χ_w(t)` | agree |
| 10.7 (d), real place | `n = 1`, `s = (−1)`, `u = z`, `\|z\| = 1` | `Δ_∞ = z̄`; `det_J = det(u₊₊)⁻¹det(u₋₋)`, `det_J^{−1/2}det^{−1/2} = det(u₋₋)⁻¹`, and `z̄` equals the splitting character `z̄/\|z\|` | holds |
| 10.7 (d), `ψ⁺` at infinity | AdelicUnitary 2.1, `ψ = e(−Σ 2 Re x_w)` | `ψ⁺_w = e(−y)`; in real coordinates `β_s = exp(i Im(Y*εX)) = β_ε` (2.1); `J = −iε` gives `ω(x, Jx) = \|x\|²/π > 0` | holds |
| 10.1 (a), `ϱ_𝒳` represents `β` | generic `s, s′ ∈ 𝒳`, `t, t′ ∈ 𝒴` | ratio of the two sides `β(s, t′)/β(s′, t)`, which equals `β(s + t, s′ + t′)` | holds |
| 10.1 (b), (c) | `W = 0`; generic `y` | `Pϱ(y)P = e(y)P` from the vacuum identity; `ℐϱ_𝒳(y)φ(x) = β(y, x)ℐφ(x − y)`; `W = 0` gives `ℐ = id` on `ℂ` | holds |
| 10.1 (d) (ii), symplectic form | `x*Jx = ε_s` | `(x⁻¹)*ε_s x⁻¹ = J` carries `⟪·,·⟫_J` to `⟪·,·⟫_s`; `β_s = ψ⁺(½⟪·,·⟫_s)` | holds |
| 10.2 (b), (e) | `n` empty; `f = vac` | `n` empty gives `𝒮(V) = S = ℂ`, so (e) needs `n ≠ ∅` and states it; `⟨f, f⟩ ≤ sup\|f\|·∫\|f\| ≤ ‖f‖²` | holds |
| 10.2 (c), place `v ∤ 2` | normalised `1_{L_𝒳}` | coefficient `1_{L_𝒳}(s)·1_{L_𝒴}(t) = 1_{Ô_v^n}(s + t)`, the vacuum there | holds |
| 10.3 (a), (b) | `\|ι\| = 1` | `‖z^k‖²_ℬ = k! = ⟨v_{X^k}, v_{X^k}⟩`; `‖1‖_ℬ = 1 ≤ ‖1‖₁ = 2 = ‖e‖`; translation law checked on both sign blocks | holds |
| 10.4 (a), (b) | `v_P`; `v ⊗ f` | `ℐ⁻¹v = ∫ v(y)ϱ_𝒳(y)φ_e` converges in `S`; `v ⊗ f = ℐ(ℐ_∞⁻¹v ⊗ φ_f)`; a one-moment datum is excluded, as the overview says | holds |
| 10.5 (a) (seeded) | `y = s + t`, `s = e_Sy`, `t = e_{S̄}y` | `ρ_S(y)Ψ(u) = ψ₀(t*u + ½t*s)Ψ(u + s)`, the Schrödinger formula; the coefficient of `1_{B_S}` is `semi·1_Ô`, as `ψ₀(½(1 + ȷ⁻¹)a) = 1` for integral `a` | holds |
| 10.5 (c), 5.4: split law | `g` supported at `S ∪ S̄` | `conj χ_𝔸(d) = υ(d)⁻¹\|d\|^{−1/2}`; §4.4a with `χ_V = υ⁻¹` gives `υ⁻¹(det_S h)` | agree |
| 10.6 (a), (b) | rational `γ = a + b`; measures `cμ_𝒳`, `c⁻¹μ_𝒴` | `β(a, b) = 1` and Poisson give `ϑ(φ)·conj ϑ(φ′)`; under rescaling `ℐ` gains `c^{1/2}` and `\|𝔠\|` becomes `c^{1/2}` | holds |
| 10.8 (b), slices and Levi law | `V₀ = 0` | mean over `b` of `Σ_ξ ψ(ȷb*ξ)φ(l(ξ+x))` is `φ(lx)`; §3.3b with `h\|_Y = (a*)⁻¹`, `χ_V = υ⁻¹`: `υ(det a)⁻¹\|det a\|^{1/2}` = 5.6 (b) | agree |
| Headline (2), 10.7 (e): lift as global theta lift | MetaplecticAutomorphicForms §5.6 | `θ_φ(f) = ∫θ·conj f`, so `L_{ℐφ}y = 𝔠·θ_φ(conj y)` and the lift of `π` is `Θ(conj π)` | holds |
| Headline (4), 10.9 (c), and C01 | 7.2 (a) parameters | gap `500(n + n′)³ ≥ 500n′³`, so AdelicUnitary §8.5 applies; HolDS §9.9 pairs `l′/2` with `−l/2`, the contragredient of `π_{l/2}`; "descent" misnamed | holds; C01 |
| Headline (5), 7.4 *In standard terms* | MetaplecticAutomorphicForms §6.15 | there an equality of iterated pairings for one kernel; 7.4 (c) a proportionality with an undetermined `β` for two families of kernels | described correctly |
| Headline (6), 9.3 *In standard terms* | general `n, k`; `n = 0`; `n = m = 1` | `T_i` acts by `q^{i(n−i)/2}e_i(ς)` (= SR.4.3); `ς′ = q^{k/2}αβ⁻¹ς = cς`; segment `a_n(ϖ)q^{l−(k−1)/2}`; `n = 0` gives the segment alone (Check of §3.21a) | agree |
| Headline (3), 6.6 note | real data of finite moments | old sentence "not Schwartz functions" is false by 10.4 (a) and is now corrected; 6.6 uses one moment, as the overview says | holds |
| 6.15 (c) (seeded) | 6.1's `x ↦ hxg⁻¹` on `Hom(V′, V⁻ ⊕ V″)` | source `V′` (`g′`), target `V⁻ ⊕ V″` (`g⁻, g″`): `x ↦ (g⁻, g″)xg′⁻¹`; [ShortProof] `tripleWeil` is `ω(onHom(g′, g⁻ ⊕ g″))` | corrected text right |
| 2.3 *In standard terms* (seeded) | MetaplecticAutomorphicForms §0.18 | the real `C^∞` Heisenberg vectors are the Schwartz functions, which matches 10.4 (a) | holds |
| 7.2 *In standard terms* (seeded) | `y` of type `e_l` | `conj y` has type `conj e_l`; its lift by `φ` has type `e_{l′}`; "descent" used for `L^t` | holds; C01 |

- The README at `30bd232` has 9 layers; the head keeps all of them with their ids and titles (0 headings removed) and adds Layer 10 (10 headings). No item, Check or statement is deleted. The 23 deleted lines are rewritten commentary, the 6.6 note, and 6.15 (c).
- Seeded targets in changed text checked: 2.3, 6.15, 7.2 and 10.5. The other eleven (1.3, 3.8, 4.4, 5.2, 6.4, 6.8, 6.10, 6.12, 7.6, 8.7, 8.10) lie in untouched text that the change does not affect.
- Cross-roadmap citations of the change resolved: 28. On `main`: MetaplecticAutomorphicForms §§0.15, 0.17, 0.18, 3.2a, 3.3, 4.5, 5.1, 5.6, 6.15; ThetaKernelsForUnitaryDualPairs §§3.3b, 3.21a, 3.45 (i), (ii), 3.46 (iii), 4.4a and its Checks; AnalyticNumberTheoryPartII §§5.3g, 5.3h; SmoothRepresentationsOfLocalGroups §SR.4.3; AdelicUnitaryGroupsAndAlgebraicModularForms §§2.1, 2.2 (b). At this pull request's head: AdelicUnitaryGroupsAndAlgebraicModularForms §8.5 (b)–(d) and HolomorphicDiscreteSeriesOfUnitaryGroups §§8.1 (c), 9.4, 9.9. All cited ids also exist, with unchanged content, at the head of the open revision that changes ThetaKernelsForUnitaryDualPairs and MetaplecticAutomorphicForms.
- Overlap check: I read ThetaKernelsForUnitaryDualPairs, MetaplecticAutomorphicForms, ThetaLiftsForDefiniteUnitaryGroups, SeesawForThetaChains and DeterminantsOfThetaLiftChains on `main`, and ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups and HolomorphicDiscreteSeriesOfUnitaryGroups at this head. Shared objects: the global Weil representation of a unitary pair and the Bargmann transform (owner ThetaKernelsForUnitaryDualPairs §§4.4a, 3.45), and the Schrödinger model, theta kernel, global theta lift and seesaw (owner MetaplecticAutomorphicForms §§0.15–0.18, 5.1, 5.6, 6.15). Layer 10 cites both owners and restates neither; it states only comparisons of this roadmap's own objects with them. 10.1 (a), Stone–von Neumann for any second-countable LCA group (the setting of 1.1), is more general than MetaplecticAutomorphicForms §§1.1–1.2, which are local. The HolDS §9.9 ↔ Weil Layer 10 citations form no section-level cycle: 10.9 → HolDS 9.9 → 10.3, 10.7 → 2.4 → HolDS 8.1.
- Library declarations opened: none. The change touches no Lean, and `Suggested.lean` declares nothing; its docstring still names the six headlines as not statable.
- [ShortProof] `src/Lib/Weil/DualPair/TwoEdges.lean` read at the pinned commit (`New.Seesaw.tripleWeil`, `New.Seesaw.arrowProduct_twistedPairWeil`).
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 389 edges, 0 problem(s)`. No change outside the pull request's own folders (22 README files).
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no warnings and no output.

Source independence: changed passages only. I compared 14 passages of the change (the overview, the *In standard terms* paragraphs of 1.1, 2.1, 5.6, 7.4 and 9.3, and 10.1–10.9) with the texts they cite: MetaplecticAutomorphicForms §§0.15, 5.1, 5.6, 6.15, ThetaKernelsForUnitaryDualPairs §§3.3b, 3.21a, 3.45, 4.4a, and [ShortProof]. None share wording beyond formulas. The change adds no locator into an external source. The largest share of the README's locators is [ShortProof] (62 file lines, all in Layers 1–9, none in Layer 10). The arrangement of Layer 10 matches no source's contents: it draws on MetaplecticAutomorphicForms §§0.15–0.18, 3.x and 5.x out of their order.

Research link: Layer 10 identifies the route's space of data, Weil representation, theta kernels and lifts with the Schrödinger model, the global Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996) and global theta lifts (Weil 1964), and identifies 9.3 with the split unramified correspondence (Rallis 1982; Mínguez 2008). This rests on the README's overview and its Origin lines.

## Not verifiable

- The external works named on Layer 10's Origin lines (Bargmann 1961, Weil 1964, Kudla 1984 and 1994, Harris–Kudla–Sweet 1996, Gan–Ichino 2016, Li 1990): not opened. The change cites them only "as cited in" earlier sections, with no new locator.
- Seeded targets in untouched text (1.3, 3.8, 4.4, 5.2, 6.4, 6.8, 6.10, 6.12, 7.6, 8.7, 8.10): outside a review of the change.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References), a Lean repository rather than a refereed publication. The family's scope was decided when it merged. Layer 10, added here, ties the route's objects to the published theory.
