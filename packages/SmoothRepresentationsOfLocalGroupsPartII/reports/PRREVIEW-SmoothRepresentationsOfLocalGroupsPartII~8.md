# Review of SmoothRepresentationsOfLocalGroupsPartII (pull request #5317 at 5c5a00d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `32c9f79`. It checked the new §4.10 (statement, both proof routes, Checks, the *Needs:* line and its eight citations), the sentences added to the downstream consumers, the supplier contracts and the references, the pull request's text, the dependency check and the elaboration of `Suggested.lean`. The previous finding is repaired: 4.10(i) now cites Chan–Savin for split groups in odd residual characteristic and carries a route through the Bruhat cells that holds in every residue characteristic, and each step of that route was recomputed and is correct. Accepted; one format note on untouched text, not blocking, and nothing is left for a human to decide.

## N01 — Untouched text: README.md §5.17, line 1207

The line "Numbering of Conventions." is a fragment that says nothing. Complete the sentence or delete it, in a separate pull request.

## Verified sound

Earlier findings, at this head:

- R01 of the previous review (4.10(i) stated for every split group, supported for PGSp₆ only): repaired. Line 913 now reads "(CS20, §5, Proposition 5 and Corollary 7, p. 8, for split reductive groups over p-adic fields of odd residual characteristic; GS23, proof of Lemma 10.3, p. 28, for PGSp₆)", and line 919 gives the derivation from SR.3.4 by the Bruhat cells.
- N01 of the previous review (the Tau Ceti declaration missing from the contracts): repaired, line 1670.
- N02 of the previous review (fragment in §5.17): untouched text, carried as N01 above.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.10(i), source | CS20 lines 302–349 (printed p. 8) | source: G split reductive over k₀ of odd residual characteristic; Prop. 5: C_c^∞(B∖BŪ) ≅ St; Cor. 7: St ≅ C_c^∞(U) as B-module. README: same, restricted to U | supports (i) at the stated scope | — |
| 4.10 route: cells | SL₂, SL₃, w = e, s₁, w₀ | Stab_U(Bẇ) = U ∩ w⁻¹Bw; C_w ≅ U ∩ w⁻¹U⁻w, dimension #{β>0 : wβ<0} = ℓ(w): 0, 1, 3 in SL₃; w₀: stabiliser U ∩ U⁻ = 1 | correct | — |
| 4.10 route: O_r open | SL₃, r = 1, 2 | complement = cells of length < r, closed since closures add only shorter cells (Bruhat order); O_3 = big cell | correct | — |
| 4.10 route: translation | f̌(x) = f(x⁻¹) | (ρ(u)f)ˇ(x) = f(x⁻¹u) = f̌(u⁻¹x) = (λ(u)f̌)(x) | correct | — |
| 4.10 route: injectivity | GL₂: W = {1, s}; general W | Σ_w sgn(w) f(ẇu) = ±f(ẇ₀u), as Bẇu ∈ C_w and supp f ⊆ C_(w₀); f_α(ṡ_αẇu) = f_α(ẇu), so its pairing is 0 | f = 0; correct | — |
| 4.10 route: stabilisers agree | ℓ(s_αw) = ℓ(w)+1 | wu ∈ BwB while Bs_αB·w ⊆ Bs_αwB, disjoint; so U ∩ w⁻¹Bs_αBw = ∅ and U ∩ w⁻¹P_αw = U ∩ w⁻¹Bw | correct | — |
| 4.10 route: Z_w closed in the open set | SL₃, w = s₁, α = α₂ | fibre over Z_w = C_w ⊔ C_(s_αw) ⊆ C_w ∪ O_(r+1); a boundary coset P_αw′B has both w′, s_αw′ of length ≤ r and ≠ w, so lies outside; set open since B∖G → P_α∖G is proper | correct | — |
| 4.10 route: induction step | r = 0 (GL₂): f ∈ C^∞(ℙ¹) | h = constant f(∞); f − h vanishes at ∞, locally constant, so compactly supported in the big cell; general r: f − Σ h_w vanishes on r-cells, support compact in O_(r+1) | correct; r = 0 to m gives surjectivity | — |
| 4.10(i), GL₂(ℚ_p) | B∖G = ℙ¹ | St = C^∞(ℙ¹)/ℂ ≅ C_c^∞(ℚ_p), matching the route with m = 1 | true | — |
| 4.10(ii) and Checks | ℚ_p, ψ trivial on ℤ_p, not on p⁻¹ℤ_p; N = 1; torus | Λ(λ(n₀)f) = χ(n₀)Λ(f); Λ(1_ℤ_p) = 1; Λ(1_(p⁻¹ℤ_p)) = 0; N = 1: Λ(1_U) = 1; trivial rep: ℂ/(1−ψ(n))ℂ = 0 | correct, unchanged since the previous review | — |
| Contract entry, line 1670 | `generalizedSteinberg` at J = ∅ | relations = Σ_(s) range of pullback from G⧸P_({s}); quotient of LC(G⧸B, M); README entry says the same | agrees | — |
| Layer 7 contract sentence, line 1689 | ReductiveGroups 7C.5, 3A.3 on main | 7C.5: Stab_(U⁺)(n_wB⁺) = U⁺ ∩ n_wB⁺n_w⁻¹, cell ≅ J_w of dimension ℓ(w); 3A.3: boundary closed, of smaller dimension | true | — |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.10 | SmoothRepresentationsOfLocalGroups §SR.3.4 (*steinberg*) | yes, on main | yes: St_G = C^∞(B∖G)/Σ_(B⊊P) C^∞(P∖G), r_B(St_G), torus Check | — |
| 4.10 | SmoothRepresentationsOfLocalGroups §SR.0.1 (*van-dantzig*) | yes, on main | yes: compact open subgroups form a basis at 1 | used for U₀ |
| 4.10 | SmoothRepresentationsOfLocalGroups §SR.1.1 (*open-closed-sequence*) | yes, on main | yes: C_c^∞(X) → C_c^∞(Z) is onto for Z closed in an l-space X | used to extend f from Z_w |
| 4.10 | ReductiveGroups Layer 7 | yes, on main | yes: Bruhat decomposition, standard parabolics, P_α = B ∪ Bs_αB | — |
| 4.10 | ReductiveGroups Layer 7C | yes, on main (7C.5) | yes: stabilisers of the cells in U, cell coordinates of dimension ℓ(w), parabolic projection | stated for G/B⁺; inversion gives B∖G |
| 4.10 | ReductiveGroups Layer 3A | yes, on main (3A.3) | yes: orbit boundary closed and of strictly smaller dimension | Zariski-closed sets are closed in F-points |
| 4.10 | Tau Ceti `TauCeti.TitsSystem.generalizedSteinberg` | yes, `TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean` | yes | in the supplier contracts |
| 4.10 | Mathlib `MeasureTheory.Measure.haar` | yes, `Mathlib/MeasureTheory/Measure/Haar/Basic.lean` | yes | in the supplier contracts |

- Source locators checked against the text: 2 new (CS20 §5 Proposition 5, CS20 line 317; Corollary 7, CS20 line 349; both under the running head of printed p. 8; standing hypothesis at CS20 lines 70 and 302). GS23 p. 28 was read in the previous review and is unchanged. Of the seeded sample only 4.10 lies in changed or affected text.
- Library declarations opened at the pins: `TauCeti.TitsSystem.steinbergRelations` and `generalizedSteinberg` (TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean).
- Cross-roadmap citations resolved on main: 6 (SR.0.1, SR.1.1, SR.3.4, ReductiveGroups Layers 7, 7C, 3A); neither supplier folder is changed by this pull request.
- Record: no layer or item of the README at the merge base is removed or retitled; the only old lines changed are the downstream-consumers paragraph and the ReductiveGroups contract paragraph, each by a sentence added.
- Automatic checks: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 28 roadmaps, 133 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- `lake env lean` on `Suggested.lean`: eight `sorry` warnings, nothing else. The file is unchanged by the pull request, so no new one-tactic probe or signature comparison was needed; 4.10 is not statable at the pins (no rational-point reductive group with its St_G).
- No file is changed outside the pull request's own folders.
- Pull request text: the note on §4.10 (Chan–Savin for odd residual characteristic, Gan–Savin for PGSp₆, the route through ReductiveGroups Layers 3A, 7 and 7C, (ii) from (i)) and the table row "§4.10, token kept" agree with this head.

Downstream use: ExceptionalThetaCorrespondencesForG2 §9.5, (St_H)_(N,ψ_D) ≠ 0, 4 clauses: H = PGSp₆ split over p-adic F → hypotheses of 4.10; St_H → SmoothRepresentationsOfLocalGroups SR.3.4; N closed in a maximal unipotent U, ψ_D smooth → hypotheses of 4.10(ii); nonvanishing → 4.10(ii), from 4.10(i) with its route.

Overlap check: read SmoothRepresentationsOfLocalGroups (main), GlobalShtukasAndFunctionFieldLanglandsPartII (main) and LocalLanglandsCorrespondenceForG2 (main), with the open heads examined in the previous review at the same head of this pull request; none states the restriction of the Steinberg representation to U or its twisted coinvariants; nothing shared.

Source independence: changed passages only; 5 passages of §4.10 and its list entries (statement (i), injectivity, surjectivity, contract entry, reference entry) compared with 2 sources (CS20 lines 302–349; GS23 p. 28), longest shared run 3 words; the route uses U and increasing cell dimension where CS20 uses Ū and decreasing length; largest share BHV, 63 of about 265 source-key mentions; no layer added, removed or reordered, so contents were not compared.

Research link: §4.10 is the Steinberg restriction of Chan–Savin (2020) behind Gan–Savin's Lemma 10.3 in the local Langlands correspondence for G₂ (GS23, 2023); SRU.5–7 state the generic temperedness tests of Ciubotaru–Harris on the Ramanujan and Arthur conjectures over function fields (CH26, 2023). Rests on the README summary, CS20 §5 and GS23 §10.

## Not verifiable

- The published pagination of CS20 (Proceedings of the AMS 148, 1487–1497): only the arXiv version was read; the README says it uses the arXiv numbering.
- BM89, KL87, HM07, CS18, Rodier73 (uncertified) and BM94, KS71, Mi73, Rodier81, Steinberg68, Borel79, Ber74 (waived): settled; none lies in the changed passages.

## Source issues

- none

## For the human reviewers

- none
