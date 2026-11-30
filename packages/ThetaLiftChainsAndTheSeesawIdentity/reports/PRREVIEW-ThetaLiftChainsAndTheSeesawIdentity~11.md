# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 506 changed lines since `30bd232`. Checked: the new Layer 4 (4.1–4.3), the new *In standard terms* paragraphs, the rewritten overview, the Conventions and the scope text, each against the supplier sections it cites, at this head or on main, and against [ShortProof] at its commit. The mathematics of 4.1–4.3 holds: the determinant characters of the joined pair, the seesaw pair, the Poincaré series and its projection, and the coefficient identities of the definite lifts all recompute. One finding (P2): 4.2 (d) restates SecondMomentsOfPoincareSeries §5.3 (b) and puts that roadmap in 4.2's *Needs:*, although SecondMoments consumes this roadmap (it lists §2.19 and §4.2 among its suppliers), so the two now supply each other. There is one small correction and one format note. One scope question is left for the human reviewers.

## R01 (P2) — 4.2 (d) restates SecondMomentsOfPoincareSeries §5.3 (b), so this roadmap and SecondMoments now supply each other

As a result, neither roadmap can be ordered before the other, and the reading of the Poincaré map at one point as the series of filling data has two owners.

SecondMomentsOfPoincareSeries consumes this roadmap. Its §5.3 needs §2.19 here, and its *Exact supplier contracts* list §§2.1, 2.4–2.8, §2.19 and §4.2 here ("named in the standard reading of 5.3", line 1884 of its README). This README in turn lists SecondMoments among its downstream consumers. The change, however, makes 4.2 consume SecondMoments. Its *Needs:* line (line 2013) cites SecondMoments §5.1, §5.3 and §6.4, and the Layer 4 introduction (line 1819) says the layer rests on SecondMoments §6.4. Statement (d) (line 2003) is, by its own proof route, "SecondMomentsOfPoincareSeries §5.3 (b) with §5.1", followed by §6.4 (c). That is what SecondMoments §5.3 (b) and its *In standard terms* paragraph already state. Statements (a)–(c) use none of it.

The smallest repair is in three places. Delete (d) and its proof-route sentence. Remove the three SecondMoments entries from 4.2's *Needs:*. Remove the clause on "the Poincaré series of filling data" from the Layer 4 introduction. If the link is worth keeping, it would fit as a pointer in the SecondMoments bullet of *Downstream consumers*, together with the second sentence of the *In standard terms* paragraph of 2.19 and the last sentence of 4.2's *Origin*. For example: "SecondMomentsOfPoincareSeries §5.3 (b) and §6.4 (c): at one point and linear form, the Poincaré map is the series of filling data, with no projection; 4.2 (c) is the form at every point."

## C01 — The *In standard terms* paragraph of 2.15 says an edge records nothing about which automorphic representations occur, but the section it cites says an edge records their archimedean component

Line 1076 reads: an edge "records neither that this lift is nonzero nor which automorphic representations occur in it (§10.9 (c))". WeilRepresentationsOnBanachSpacesOfData §10.9 (c) says that, through the type, the edge records that every component of a nonzero lift lies in a cuspidal representation whose archimedean component is the discrete series of `l′`. The last sentence of the same paragraph says as much. Would read: "nor, beyond their archimedean component, which automorphic representations occur in it".

## N01 — The overview's new third paragraph repeats the Conventions' *Standard objects* paragraph, with supplier locators

Lines 28–45 restate, with § locators, what lines 210–242 state. The overview could keep its first three sentences and leave the comparisons to the Conventions.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Overview: literature seesaw identity | degenerate pair `G₁ = H₂`, `G₂ = H₁` | both sides are the integral of `θ·f·z` over `[G₁] × [G₂]`, i.e. WeilRep §6.4 (c) | holds | none |
| Conventions: data space contains the Schwartz–Bruhat image, dense and proper | rank 0: `Hom = 0`, `𝒮 = ℂ`, image is everything | "positive rank" is assumed; WeilRep §10.2 (e) needs `n` nonempty | holds | none |
| 1.1 gauge, standard reading | `g = 1`, `ξ = p·e₁` | gauge `1/p`; Minkowski functional of `𝒪_{ℂ_p} ⊗ W_ℤ` at `ξ` is `1/p` (AdelicUnitary §§6.6, 8.6 (b)) | holds | none |
| 2.4 / Conventions: multiplicity space is the contragredient | `U(1)`: `π_λ = z^λ`, contragredient `z^{−λ}`; HDS §8.2 (a): `l′` matches `−l` | HDS §9.9 (a), (b) give `π_{l′} ⊗̂ π_{−l}` | holds | none |
| 2.4 / Conventions: real Weil action is an oscillator pair | HDS §8.1 (b) column action `−ΣBA + s`, with shift `s = n′ − γ′` from HDS §8.2 (a) | equals `−ΣAB − γ′`, the WeilRep §2.4 (b)/§6.2 (b) exponent `−γ′` | holds | none |
| 2.7: `Δ = 2r⁸ ≥ 500r³` | `r = 3`: 1458 < 13500; `r = 4`: 131072 ≥ 32000 | data give `r ≥ k ≥ 100m ≥ 10⁶` (OneSided §3.3 (b)) | holds | none |
| 2.15: `l_Y(j)` has gap `500n³` for all `j ≤ m` | block-rule gap `500(n+n′)³ ≥ 500n³`; `j = m` definite | vacuous at `j = m` | holds | none |
| 2.15: what an edge records | WeilRep §10.9 (c) | it records the archimedean component | too broad | C01 |
| 2.16 / 2.17: descent is a multiple of the adjoint | `conj L^t(conj Ξ)(g) = ∫ conj θ(ω(g,h)Φ)·Ξ(h) dh` | matches 2.17 (d) and [ShortProof] `normalizedDescent_eq_smul_star_lift_swap` | holds | none |
| 4.1 (a): characters of `ω₃` | WeilRep §6.8 (a), §6.15 (c); [ShortProof] `tripleWeil` | `a_{X′}⁻¹υ^{rk X′}(det g)·a_X b_{X″}⁻¹υ^{−rk X}(det r)·b_{X′}(det k)` | identical | none |
| 4.1 (a): `ω₃ = ϰ(det g)·ω_{ϰ₁,ϰ₂}` | expand `ϰ₁(det g·det k)ϰ₂(det r)⁻¹ϰ(det g)` | equals the row above | holds | none |
| 4.1 (a): twisted Weil representation only if `ϰ = 1` | `g = 1` forces `A = ϰ₁` (rank `X″ ≥ 1`), then `ϰ∘det = 1` (rank `X ≥ 1`) | rank 0 makes it vacuous; hypothesis stated | holds | none |
| 4.1 (a): `ϰ` in the proof of 3.20 | `n_{2i+1}` even ⇒ `ϰ = (ν_{2i+1}ν_{2i+2})⁻¹` | weight `κ_{2i+1} + κ_{2i+2} > 0` | nontrivial, as stated | none |
| 4.1 (a): second identity as a seesaw | seesaw left side `∫ϰ(det g)𝔵𝔶𝒦₁ = ∫𝔵𝔶𝒦`; right side `z_⋆∫L_f𝔵·L^t_{f′}𝔶` | both are the theta lifts of §6.15 (a) | holds | none |
| 4.1 (b): degenerate seesaw | `G₁ = H₂ = U(Y_j)`, `G₂ = H₁ = U(Y_{j+1})` | 3.18 (a) = WeilRep §6.4 (c); [ShortProof] `integral_mul_liftY` | holds | none |
| 4.2: existence of `𝔞` | from `e ∗ α = e`, `𝔞(y) = conj α(y⁻¹)` | `∫𝔞(y)e(y⁻¹x)dy = e(x)` via `e(z⁻¹) = conj e(z)`; AdelicUnitary §5.1 gives `α ∗ e = e` | holds | none |
| 4.2 (a): `ψ_U` on the whole radical | string length `m − 1` odd (`m ≥ 10⁴` even) | grades `s − 1 − 2i` even, so `u − 1` raises grades by at least 2 | holds | none |
| 4.2 (b): finiteness and unfolding | terms ≤ `#(Γ ∩ CC⁻¹)`; §1.3 (3) with `Y = Γ/R_0(F)` | `∫Poin·ȳ = ∫_{R_0(F)\G} 𝔣ȳ` | holds | none |
| 4.2 (b), (c): `R(𝔞)y = y` | `R(α)R(β) = R(α∗β)`; `∫𝔟(x)ȳ(sx)dx = conj y(sg)` | `⟨y, Poin⟩` is the period of 2.19 | holds | none |
| 4.2 (d) | SecondMoments §5.3 (b), §6.4 (c) | same statement; supply runs both ways | duplicate | R01 |
| 4.3 (a) | `Σ_i ξ_i^*(v)ξ_i = v`; `[K°:U_0]⁻¹[K°:K_j] = [K_j:U_0]⁻¹` | matches 2.8; the box count of 4.3 includes height-`n_j` columns, as in WeilRep §7.5 (c) | holds | none |
| 4.3 (b) | WeilRep §7.6 (c) | `t′` is chosen before the characters, `Φ` and `φ`, so it does not depend on `ϑ` | holds | none |
| 3.20, standard reading | 2.15, 2.12 (`res = c·br∘restriction`), 4.2 (c) | consistent | holds | none |

- [ShortProof] at commit `72fead1`: the declarations of 21 sections (2.2, 2.5, 2.8, 2.12, 2.13, 2.15–2.17, 2.19, 3.4–3.9, 3.13, 3.14, 3.16–3.18, 3.20) were found in the 19 files they name. `tripleWeil`, `pairChar`, `rankTwist`, `transposedLiftY_apply`, `integral_mul_liftY` and `normalizedDescent_eq_smul_star_lift_swap` were read in full.
- Published sources opened: Godement, exposé 10, §4, Théorèmes 5 and 5 bis (Numdam); Wang, arXiv:2311.14234v1, introduction, which names Theorem 4.5.
- About 60 cross-roadmap citations resolved: WeilRep §§2.1 (d), 2.2 (d), 2.4 (b), 3.8 (a), 6.2, 6.4 (c), 6.8 (a), 6.15, 7.5, 7.6 (c), 8.5 (a), 8.8, 10.2–10.4, 10.6, 10.7, 10.9; AdelicUnitary §§1.1 (d), (e), 1.3 (3), 3.2 (a), 4.3 (c), 4.4 (b), (d), 5.1, 5.4, 6.6, 8.5, 8.6 (b); HDS §§8.1, 8.2, 8.6, 9.9; SecondMoments §§5.1, 5.3, 6.4; DivisibilityOfThetaDerivatives §4.2 (a); OneSided §3.3 (b); MetaplecticAutomorphicForms §§3.3, 3.8, 6.15 (main); ThetaKernelsForUnitaryDualPairs §§3.45, 4.4a (main).
- Record: the merge base's Layers 1–3 keep their ids, titles and items; nothing is removed; Layer 4 is new.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`. The family is not in the merge order; the two-way supply of R01 was found by reading the *Needs:* lines and the suppliers' contracts.
- Overlap check: read SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups (main), DeterminantsOfThetaLiftChains, WeilRepresentationsOnBanachSpacesOfData, CompositeThetaLiftsAndShortForms. Owners: global seesaw, MetaplecticAutomorphicForms §6.15 (cited); the Weil representation and lifts in standard form, WeilRep Layer 10 (cited); the other family's seesaw, SeesawForThetaChains §6.14 (different chain, discussed under *Not owned here*); Poincaré map versus the series of filling data, SecondMoments §5.3 (R01).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no messages. The file is unchanged, states nothing, and its docstring still names 3.20 as not statable; 4.1–4.3 lack the same carriers.
- Source independence: 8 passages compared with 3 sources (overview seesaw paragraph, Conventions *Standard objects*, 1.1 gauge paragraph, 2.16 descent bullet, 4.1 (a), 4.2, 4.3, Layer 4 introduction, against Godement exp. 10 §4, the [ShortProof] docstrings of `TwoEdges`, `AuxiliaryPair` and `SeesawIdentity`, and Wang's introduction), none shared; largest share [ShortProof], 46 of about 68 locators; contents compared with [ShortProof]: Layer 4 has no counterpart there, independent.
- Research link: 3.20 is a step of the upper bound in Alpöge's formal proof of GRH for Dirichlet L-functions ([ShortProof], 2026, unpublished). Layer 4 sets it against Kudla's seesaw (MetaplecticAutomorphicForms §6.15), Li (1990) and Wang (2025), Theorem 4.5. This rests on the README's summary and References and on [ShortProof] lines 9–14.

## Not verifiable

- Gross (1999), *Algebraic modular forms*, cited in the *Origin* of 4.3: not found at two addresses on the author's Harvard page; search stopped there.
- Petersson (1930), cited in the *Origin* of 4.2 for the idea of Poincaré series: not opened.

Automatic checks set aside as false positives: the TeX-syntax scanner flagged braced subscripts inside inline code spans that wrap onto the next line (2.2 Lemma (a), 2.12, 2.15 (b), 3.18 (a), 3.19); a code span may contain a line break, so these are inside code. The process-word scanner flagged "so far" in the method of 2.4, where it means the steps of the chain taken up to a node.

## Source issues

- none

## For the human reviewers

- Scope: the main source [ShortProof] is an unpublished Lean repository marked "Research artifact" ([ShortProof] lines 7–14). It credits the proof to Levent Alpöge "with Claude" and says the Lean text was written by an AI. No refereed source states 3.20.
