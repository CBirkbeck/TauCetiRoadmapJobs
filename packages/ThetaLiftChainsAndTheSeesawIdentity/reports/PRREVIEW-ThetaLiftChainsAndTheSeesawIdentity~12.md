# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3298 at f49cfb2)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 525 changed lines since `30bd232`. Checked: the new Layer 4 (4.1–4.3), the new *In standard terms* paragraphs, the rewritten overview, the Conventions paragraph *Standard objects* and the scope text, each recomputed and read against the supplier sections it cites (at this head for the family, on main for MetaplecticAutomorphicForms), and the three remarks of the previous review, all of which this head repairs. No finding remains: the determinant characters and the seesaw pair of 4.1, the Poincaré series and its projection in 4.2, and the coefficient identities of 4.3 all recompute. There is one small correction (the pull request's description does not say that this roadmap gains MetaplecticAutomorphicForms as a supplier) and two format notes, none blocking. One scope question is left for the human reviewers.

## C01 — The description does not say that this roadmap gains a supplier

The description lists, roadmap by roadmap, the suppliers each one gains, and a reader who uses that list to check the direction of supply finds nothing for this roadmap, whose only mentions are the example bullet on Layer 4 and its place in the list of names. The change adds one supplier that the README at the merge base does not name: MetaplecticAutomorphicForms §3.3, §3.8 and §6.15 (on main), cited in 4.1 and added to *Exact supplier contracts* (line 2129). It also cites sections this pull request adds to roadmaps that were suppliers already.

Text that would be right, as one more bullet of *What changes*: "ThetaLiftChainsAndTheSeesawIdentity gains one supplier, on main: MetaplecticAutomorphicForms (§§3.3, 3.8, 6.15), in its 4.1. Its Layer 4 and its paragraphs *In standard terms* also cite the sections this pull request adds to WeilRepresentationsOnBanachSpacesOfData (§§10.2, 10.4, 10.6, 10.7, 10.9), AdelicUnitaryGroupsAndAlgebraicModularForms (§§8.5, 8.6) and HolomorphicDiscreteSeriesOfUnitaryGroups (§9.9)."

## N01 — The Layer 4 introduction says the layer rests on comparisons that no section of the layer needs

The introduction (lines 1799–1806) says the layer "rests on" AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2 and 10.9 and HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9. The *Needs:* lines of 4.1–4.3 name none of these (of Layer 10 they name only §10.4 and §10.7); the sections are used by the *In standard terms* paragraphs of 2.4, 2.7 and 2.15 and by the Conventions. Would read: "The paragraphs *In standard terms* of Layers 1–3 rest on comparisons that other roadmaps state …".

## N02 — Two entries of the References do not list the new places that cite them

Wang's Theorem 4.5 is listed for 3.13 only and is now cited in 4.1 (c) as well; Li (1990) is listed for 2.3 and 2.17 and is now cited in the Conventions, 2.4 and 2.15.

## Verified sound

Earlier findings, each against this head:

- R01 of the previous review (4.2 (d) restated SecondMomentsOfPoincareSeries §5.3 (b) and made the two roadmaps supply each other): repaired. 4.2 has (a)–(c) only; its *Needs:* line (line 1990) ends at "finite measure of `[R]`"; the Layer 4 introduction ends "…§8.2 (a) and §9.9. The route does not use this layer." The pointer to SecondMoments §5.3 (b) and §6.4 now stands only under *Not owned here* (lines 2097–2103), which is a deferral and not a supply.
- C01 of the previous review (what an edge records): repaired. Line 1067 reads "nor, beyond their being cuspidal with archimedean component the discrete series of `l_Y(j + 1)`, which automorphic representations occur in it", which is what WeilRepresentationsOnBanachSpacesOfData §10.9 (c) says.
- N01 of the previous review (the overview repeated the Conventions): repaired. The third paragraph ends "which the Conventions recall" and carries no locators.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Overview: seesaw identity of the literature | degenerate pair `G₁ = H₂`, `G₂ = H₁` | both sides `∫∫ θ·f·z`; agrees with MetaplecticAutomorphicForms §3.8 (pair), §6.15 (absolute integrability) | holds | none |
| Conventions: Schwartz–Bruhat image dense and proper in the data | rank 0: `Hom = 0`, image is everything | text assumes positive rank; WeilRep §10.2 (a), (e) need `n` nonempty | holds | none |
| Conventions: lift with a Schwartz–Bruhat image is a nonzero multiple of the global lift of `conj y` | WeilRep §10.6 (b), §10.7 (e) | constant `𝔠_𝒳`, `|𝔠_𝒳| = 1` | holds | none |
| 1.1: gauge as a Minkowski functional | `g = 1`, `ξ = p·e₁` | largest coordinate `1/p`; `min{|c| : ξ ∈ c·W°} = 1/p` (AdelicUnitary §6.6, §8.6 (b)) | holds | none |
| 2.4 / Conventions: multiplicity space is the contragredient | `U(1)`: `z^λ` against `z^{−λ}` | HDS §8.2 (a): `l′` matches `−l`; §9.9 (b): `π_{λ′} ⊗̂ π_{−λ}` | holds | none |
| 2.7: `Δ = 2r⁸ ≥ 500r³` for `r ≥ 4` | `r = 3`: `3⁵ = 243 < 250`; `r = 4`: `1024 ≥ 250` | data give `r ≥ k ≥ 100m ≥ 10⁶` (OneSided §3.3 (b)); rank of `Y_0` is `k + m − 1 = r` | holds | none |
| 2.7 / 2.15: forms of the type are cusp forms from the lowest `K_∞`-type | AdelicUnitary §8.5 (a), (b), (d) | hypothesis there: gap `500n³`; block rule gives `500(n + n′)³ ≥ 500n³`, `j = m` through the pair `(m − 1, m)` | holds | none |
| 2.8 / 4.3 (a): coefficient of `L_j^ϑ(Φ)ψ` | `Σ_i ξ_i^*(ρ(x)⁻¹ψ(g))·ρ(x)ξ_i = ψ(g)`; measure change | `[K° : K_j]/[K° : U_0] = [K_j : U_0]⁻¹`; left side `(π_M t₀)^{|c|_j}·Σ_i L(ξ_i^*ψ)`, right `t′(L_j^ϑ(Φ)ψ)` | holds | none |
| 4.3 (b) | WeilRep §7.6 (c); rank `n_j ≥ k > 0`; scale `𝔱_E ≠ 0` (Divisibility §4.2 (a)) | `t′` chosen before characters, `Φ`, `ψ`: independent of `ϑ` | holds | none |
| 2.12: `comp_ϑ` in standard terms | definition of `res` (line 961) | `res(ψ)(h) = const·br(ψ(diag(h, 1)))`, as the paragraph says | holds | none |
| 2.15: `ι_{j+1}^ϑ(f)` is a multiple of a global theta lift | WeilRep §10.9 (a), (c) | constant `[K° : J_ϑ(Y_j)]·𝔠_𝒳 ≠ 0`; edge records the archimedean component only | holds | none |
| 2.16 / 2.17: descent as a multiple of an adjoint | `conj L^t(conj F)(g) = ∫ conj θ(ω(g, h)Φ)·F(h) dh` | equals the adjoint of WeilRep §6.4 (c); 3.18 uses `L^t` itself | holds | none |
| 2.19 / 4.2 (c): `𝒫_{g,t}φ = pr_𝒜(Poin(𝔣_φ))` | pair both sides with `y ∈ 𝒜(Y_0)` | `⟨y, Poin⟩ = ∫_{[R_0]} 𝒲_φ(r)·conj y(rg) dr = ⟨y, 𝒫φ⟩` | holds | none |
| 4.2: existence of `𝔞` under either convolution convention | from `e ∗ α = e`, `𝔞(z) = conj α(z⁻¹)` | `∫ 𝔞(z)e(z⁻¹w) dz = conj (e ∗ α)(w⁻¹) = conj e(w⁻¹) = e(w)` | holds | none |
| 4.2 (a): `ψ_U` on the whole radical; support | string length `m − 1`, `m` even | grades `m − 2 − 2i` all even; `r_∞ ∈ h_∞·supp(𝔞)⁻¹g⁻¹`, `r_f ∈ h_f J_M` | holds | none |
| 4.2 (a): integrability over `R_0(F)\G` | bound | `∫|𝔣_φ| ≤ sup|𝒲_φ|·‖𝔞‖_{L¹}·vol([R_0])`, finite (WeilRep §8.5 (a)) | holds | none |
| 4.2 (b): unfolding and `R(𝔞)y = y` | AdelicUnitary §1.3 (3) with `Y = Γ/R_0(F)`; `R(α)R(β) = R(α ∗ β)` | `k_{γ′y}(γ′x) = k_y(x)`; `∫ 𝔟(x)·conj y(sx) dx = conj y(sg)` | holds | none |
| 4.1 (a): characters of `ω₃` | flip WeilRep §6.8 (a) on `ω_{a_X,a_{X′}}(g, r)`, times `ω_{b_{X′},b_{X″}}(r, k)` | `a_{X′}⁻¹υ^{rk X′}(det g)·a_X b_{X″}⁻¹υ^{−rk X}(det r)·b_{X′}(det k)` | identical | none |
| 4.1 (a): `ω₃ = ϰ(det g)·ω_{ϰ₁,ϰ₂}` | expand `ϰ₁(det g·det k)·ϰ₂(det r)⁻¹·ϰ(det g)` | `ϰ₁ = b_{X′}`, `ϰ₂ = a_X⁻¹b_{X″}υ^{rk X}`, `ϰ = (a_{X′}b_{X′})⁻¹υ^{rk X′}` | holds | none |
| 4.1 (a): the two representations agree on `G₁ × G₂` | `ω_{a_X, ϰa_{X′}}(g, r) = ϰ(det g)⁻¹ω_{a_X,a_{X′}}(g, r)` | join equals `ϰ(det g)⁻¹ω₃(f ⋆ f′) = ω_{ϰ₁,ϰ₂}(r, (g, k))(f ⋆ f′)` | holds | none |
| 4.1 (a): second identity is the seesaw identity | left `∫ ϰ(det g)𝔵𝔶𝒦₁ = ∫ 𝔵𝔶𝒦`; right `z_⋆∫ L_f𝔵·L^t_{f′}𝔶` | the `ϰ(det g)^{±1}` cancel in the lift to `U(X′) × U(X′)` | holds | none |
| 4.1 (a): twisted Weil representation only if `ϰ = 1` | `g = 1` forces first character `ϰ₁` (rank `X″ ≥ 1`); then `ϰ∘det = 1` (rank `X ≥ 1`) | rank 0 would make it vacuous; positive rank is stated | holds | none |
| 4.1 (a): `ϰ` in the proof of 3.20 | `n_{2i+1} = k + (2i + 1)(t + 1)` even | `ϰ = (ν_{2i+1}^ϑν_{2i+2}^ϑ)⁻¹`, weight `κ_{2i+1} + κ_{2i+2} > 0` | nontrivial | none |
| 4.1 (b): degenerate seesaw | `G₁ = H₂ = U(Y_j)`, `G₂ = H₁ = U(Y_{j+1})` | both sides `[K° : J_ϑ(Y_j)]·∫∫ θ·f·z`; WeilRep §6.4 (c) | holds | none |
| 4.1 (c), route: joins of polynomial data | all signs `+1` in WeilRep §6.8 (a) | `P^♭` is `P` transposed; `v_{P^♭} ⊗ v_Q = v_{P^♭Q}` (WeilRep §2.1 (d)) | holds | none |
| 3.13 (cited by 4.1 (c)): Wang, Theorem 4.5 | arXiv:2311.14234, p. 22 | the theorem equates a period of a theta lift with an unfolded integral of the form | supports "adapted from" | none |
| 3.20, standard reading | 2.12, 2.15, 4.2 (c), 4.3 | each clause is the one stated in the section it cites | holds | none |

- Source locators checked against the text: Godement, exposé 10, §4, Théorème 5 (pp. 20–21) and Théorème 5 bis (p. 25), read on Numdam; Wang, Theorem 4.5 and the introduction, arXiv:2311.14234. Of the seeded sample, 1.1, 2.3, 2.15, 2.18, 3.7, 3.13 and 3.20 fall in changed or affected text and were read there; 1.2, 1.7, 2.5, 2.6, 2.9, 3.10, 3.11 and 3.17 are untouched and only named by 4.1 (c).
- Cross-roadmap citations resolved, about 55: WeilRepresentationsOnBanachSpacesOfData §§2.1 (d), 2.2 (d), 3.8 (a), 6.1, 6.2 (a), (b), 6.4 (c), 6.8 (a), 6.15, 7.4, 7.5 (c), 7.6 (c), 8.5 (a), 8.6, 8.8, 10.2, 10.4, 10.6, 10.7, 10.9; AdelicUnitaryGroupsAndAlgebraicModularForms §§1.1 (d), (e), 1.3 (3), 3.2 (a), 4.3 (c), 4.4 (b), (d), 5.1, 5.4, 6.6, 8.5, 8.6; HolomorphicDiscreteSeriesOfUnitaryGroups §§8.2, 8.6, 9.9; DivisibilityOfThetaDerivatives §4.2 (a); OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (b); SecondMomentsOfPoincareSeries §§5.3, 6.4; on main, MetaplecticAutomorphicForms §§3.3, 3.8, 6.15, ThetaKernelsForUnitaryDualPairs §§3.45, 4.4a, SeesawForThetaChains §§6.2, 6.14.
- Library declarations opened: none; `Suggested.lean` is unchanged and declares nothing.
- Record: Layers 1–3 of the README at the merge base keep their ids, titles and items; no heading is removed; Layer 4 is new. No file outside the family's folders is changed.
- Dependency check: `depcheck: 43 roadmaps, 363 edges, 0 problem(s)`. No *Needs:* line of Layers 1–3 names a section of Layer 4.
- Overlap check: read SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains, CompositeThetaLiftsAndShortForms, ThetaKernelsForUnitaryDualPairs; shared objects and owners: the global seesaw identity, MetaplecticAutomorphicForms §6.15 (cited by 4.1); the Weil representation and lifts in standard form, WeilRepresentationsOnBanachSpacesOfData Layer 10 (cited); the seesaw for periods of that roadmap's §7.4 and SeesawForThetaChains §6.14 are other statements; the Poincaré map as a series with no projection, SecondMomentsOfPoincareSeries §5.3 (b) (deferred under *Not owned here*).
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, no message; no theorem to probe with one tactic; the docstring names 3.20 as not statable, and 4.1–4.3 lack the same carriers.
- Source independence: changed passages only; 6 passages compared with 3 sources (the overview's seesaw paragraph, 4.1 (a), 4.1 (c), 4.2 and its *Origin*, the Layer 4 introduction, against Godement exp. 10 §4, Wang §4.5 and introduction, and the [ShortProof] README), none shared; largest share [ShortProof], 46 of about 66 locators; the diff adds one layer, which has no counterpart in that source: independent.
- Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 sets it beside the seesaw identity of the literature (MetaplecticAutomorphicForms §6.15), Li (1990), Godement (1958) and Wang (2025), Theorem 4.5. Rests on the README's summary and References and on [ShortProof] lines 9–14.

## Not verifiable

- The Lean files of [ShortProof] named on the pointer lines (for example `New/UpperBound/Seesaw/SeesawIdentity.lean`): the sources service holds only the repository's README and does not read `.lean` files from the repository host; the pointer lines are untouched text.
- Gross (1999), *Algebraic modular forms*, cited in the *Origin* of 4.3 for the class set: no legal copy read.
- Li (1990), cited in the Conventions, 2.3, 2.4 and 2.15 as the source the block rule is adapted from: not read; the README claims no statement of it and says the block rule is not compared with it.
- Petersson (1930), cited with Godement in the *Origin* of 4.2: not read.

## Source issues

- none

## For the human reviewers

- Scope: the main source [ShortProof] is an unpublished Lean repository marked "Research artifact", crediting the proof to Levent Alpöge "with Claude" and saying its Lean text was written by an AI ([ShortProof] lines 7–14). No refereed source states 3.20.
- Not tested: the Lean files of [ShortProof], the source with the largest share of locators, were not read in this review; the wording of the changed passages was compared with its README only.
