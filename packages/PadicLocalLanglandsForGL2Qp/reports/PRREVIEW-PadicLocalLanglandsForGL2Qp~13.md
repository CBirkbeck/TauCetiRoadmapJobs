# Review of PadicLocalLanglandsForGL2Qp (pull request #5289 at a20f6c9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 67 changed lines since `e63e000`. Checked: the new §4.12 in full (its classification of tame types, the three finite models, the normalization, its three Checks, its two sources at their locators and what its *Needs:* line cites); that §§6.12–6.13 are word for word the text the previous review verified; the six added list lines against the roadmaps they name; and the description against this head. Accepted with no finding: §4.12 is true for every finite `F/ℚ_p`, its geometric normalization agrees with §§1.7, 4.4 and 5.10, and its Checks compute as stated. There are five small corrections, none blocking: two carried from the previous review and not made (the consumer sentence about §6.13, the attribution of §4.10 in §6.12), one on §4.12's source line, one on the description, and one in untouched text. No format note, and nothing is left for a human to decide.

## C01 — §4.12's source line cites two papers that treat only `K/ℚ_p` unramified and only the type with `N = 0`, while the section is stated for every finite `F/ℚ_p` and for both `σ(τ)` and `σ^cr(τ)`

A reader who opens the locators of the line "The source is … LLHL19, Propositions 2.3.2 and 2.3.4 and Corollary 2.3.5, p. 15; … BHHMS23, §2.2, p. 13" (README line 1534) to find the statement for a ramified `F`, or the Steinberg type `st⊗(θ∘det)`, finds neither. LLHL19 §2.3 fixes `K` unramified over `ℚ_p` (p. 14), its `σ(τ)` is the type of Theorem 2.3.1, which requires `N = 0`, and Proposition 2.3.4 assumes the cuspidal pieces pairwise distinct, so it has no scalar case. BHHMS23 also fixes `K` unramified, and its scalar type is `χ∘det`. What the two sources give is the principal series and cuspidal models over unramified `K` and the scalar `σ^cr`. The statement itself is sound at the stated generality: the route (depth-zero classification, then the `K_F(1)`-invariants `Ind(θ₁⊗θ₂)`, `st⊗(θ∘det)`, `Θ(θ)`) uses nothing about ramification, and I checked it case by case (table below).

Suggested wording: "The source, for `F/ℚ_p` unramified and the type with `N = 0`, is LLHL19 … and BHHMS23 …; for ramified `F` and for `σ(τ)=st⊗(θ∘det)` the statement is obtained by the route above from §4.4, §1.7 and SmoothRepresentationsOfLocalGroups SR.3.2 and SR.5.2."

## C02 — The added consumer sentence says that ModpRepresentationsOfGL2OverLocalFields §1.4 uses §6.13, but §1.4 cites no §6.13

Carried from the previous review and not made. The sentence "ModpRepresentationsOfGL2OverLocalFields §1.4 uses §6.13 for the finiteness of `Ext¹` with a fixed central character at every prime" (README line 2360) points a reader at a use that is not there: at this head §1.4 of that roadmap still obtains the finiteness from its own declared request to this roadmap and names §§2.7, 5.1 and 5.2 only, and the description says the same ("§6.13, token kept"). The other added sentences are accurate: AutomorphicCongruences §§3.1, 3.5, 3.7 and 3.8 each cite §6.12, and LocalGaloisDeformationRingsPartII §§0.5 and 4.3 and ModpRepresentationsOfGL2OverLocalFields §5.7 each cite §4.12.

Either drop the sentence until §1.4 cites §6.13, or state it as a fact about §6.13: "§6.13 states the finiteness of `Ext¹` with a fixed central character, at every prime, that ModpRepresentationsOfGL2OverLocalFields §1.4 relies on."

## C03 — §6.12 credits §4.10 to Dospinescu, but §4.10 is the Colmez–Dospinescu–Nizioł theorem and Dospinescu's theorem is §4.9

Carried from the previous review and not made. In the route of §6.12 (line 2274), "otherwise from Dospinescu's de Rham extension argument ([§4.10])" links to a section whose source is CDNKISIN Theorem 4.1, valid at every prime; Dospinescu's own theorem is §4.9, stated for `p ≥ 5`. The route is sound at `p = 3` through §4.10; only the attribution misleads.

Suggested wording: "otherwise from Dospinescu's de Rham extension argument, which at every prime needs only `det V̌(Π(κ(n))) = ψε` and `dim Ext¹_{G,ψ}(Π(κ(n)), Π(κ(n))) = 3` (Corollaries 2.24 and 2.26); here its all-prime form is the de Rham self-extension bound of [§4.10]."

## C04 — The description counts 24 README files, a unit in CohomologyComparisonsPartII and a changed Lean line, none of which this head has

The description says "README files only (24); no Lean file changes", lists "CohomologyComparisonsPartII | §4.6" among the new units, and in its first bullet says that one line of ModpRepresentationsOfGL2OverLocalFields' `Suggested.lean` changes. At this head the pull request changes 23 files, all `README.md`; `TauCetiRoadmap/CohomologyComparisonsPartII/` is not among them and its README has no §4.6; and no `.lean` file differs from the merge base. The sentences about this roadmap (the row "§4.12, §6.12, §6.13", "token kept" for §6.13, and the note that ModpRepresentationsOfGL2OverLocalFields §5.7 states the Deligne–Lusztig identification while §4.12 gives the finite models) agree with the head.

Text that would be right: "README files only (23); no Lean file changes", with the `Suggested.lean` clause and the CohomologyComparisonsPartII row (and the count "35 new units in 12 supplier roadmaps") brought into line with what the head contains.

## C05 — Untouched text: README §0.2, lines 92 and 95, still uses "general p-adic field" without defining it

Carried, in text this change does not touch: "potentially semistable periods over general p-adic fields" (line 92) and "Over a general p-adic field construct `D_dif^+(V)`…" (line 95). Many readers take "p-adic field" to mean a finite extension of `ℚ_p`; the class intended is the one the first paragraph of §0.2 spells out (complete, discretely valued, characteristic zero, perfect residue field of characteristic `p`). A separate pull request would name that class at the first paragraph or replace the two occurrences by "the field `K` of the first paragraph".

## Previous findings

- The previous review had no finding. Its C01 (consumer sentence about §6.13): not made, C02 above. Its C02 (attribution of §4.10): not made, C03 above. Its C03 (§0.2, untouched text): not made, C05 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.12: a tame type is exactly one of principal series, cuspidal, scalar | Two tame characters `η₁, η₂` permuted by the `q`-power Frobenius | Both fixed: `η_i^{q−1}=1`, from `k_F^×`, equal or not; swapped: `η₂=η₁^q`, `η₁^{q²−1}=1`, `η₁^q≠η₁` | Three disjoint exhaustive cases; unordered pair determined | none |
| §4.12 normalization against §1.7 and §4.4 | `π=i_B(χ₁,χ₂)` tame, `θ_i=χ_i` on `O_F^×` | `rec_geo(π)=χ₁,geo⊕χ₂,geo`, `χ_geo∘Art_geo=χ`; `π^{K_F(1)}=Ind(θ₁⊗θ₂)` | Type `θ₁_F⊕θ₂_F` with geometric `Art_F`, as stated | none |
| §4.12 Check 1: `τ=ω̃⊕1`, `F=ℚ_p` | `u∈ℤ_p^×`; `p=3`, `p=5` | `ε(Art_arith(u))=u⁻¹`, so `ε(Art_geo(u))=u`, `ω̃=[ū]`; `θ=θ⁻¹` iff `(p−1)∣2`: true at 3, false at 5 | True for `p≥5`, and `p≥5` is needed | none |
| §4.12 against §5.10's `ψ|_I=ε^{a+b−1}det τ` | Central character of `σ(w,τ)` on `u∈ℤ_p^×` | `θ₁θ₂(u)·u^{(b−a−1)+2a}=det τ(Art_geo u)·u^{a+b−1}` | Agree only in the geometric normalization | none |
| §4.12 principal series model | `q=2`, `3`; `θ₁≠θ₂` | `q=2`: `k_F^×` trivial, case empty; `q=3`: `Ind(sgn⊗1)` irreducible of dimension 4 = `q+1` | Irreducible, order-independent (same character) | none |
| §4.12 cuspidal model `Θ(θ)` | `q=2`, `θ` of order 3 on `𝔽₄^×`; general `q` | `q=2`: dimension 1, value `−ζ−ζ²=1` at order 3: the sign character of `S₃`, not `χ∘det` (trivial on `K_F(1)`, `det K_F(1)=ℤ₂^×`) | Occurs only in depth-zero supercuspidals; `Θ(θ)≅Θ(θ^q)` | none |
| §4.12 scalar case | `τ=θ_F⊕θ_F`; `π` unramified-twist principal series, Steinberg twist | `π^{K_F(1)}`: `θ∘det⊕st⊗θ∘det` (dims 1, `q`); `st⊗θ∘det` only | `σ=st⊗θ∘det` sees both, `σ^cr=θ∘det` only `N=0` | none |
| §4.12 Check 2 | `F=ℚ_p`, `τ=1` | dims `p` and 1; §4.4's Checks give `σ(1)=s̃t`, `σ^cr(1)` trivial | Agree | none |
| §4.12 Check 3: twist of a cuspidal type | `χ` of `k_F^×`, `x∈k₂∖k_F` | `χ_F` through `Art_{F₂}` is `χ∘N`; `χ(N x)=χ(x^{1+q})=χ(det)`; `(θ·χ∘N)^q≠θ·χ∘N` iff `θ^q≠θ` | True | none |
| §4.12 against LLHL19 Prop. 2.3.2 | `r=2` | `κ(θ)=−R^θ_T`: dimension `q−1`, value `−θ(x)−θ(x^q)` at elliptic `x`; `τ=⊕(θ∘Art⁻¹_{K′})^{(i)}`, `Art` geometric | Same model and normalization | C01 |
| §6.12 hypothesis at `p=3` (text unchanged) | `(ε *;0 1)⊗ω` | `(ω² *;0 ω)=(1 *;0 ω)` since `ω²=1` | One exclusion covers both orientations of §5.8 | none |
| §6.12(iv) local freeness (text unchanged) | `A=k[[x]]`: `A`, `A/(x)`, `A⊕A` | fibre dims 1, 1, 2; faithful yes, no, yes | Only `A` passes both | none |
| §6.13 Check 1 (text unchanged) | `p` odd; `p=2` | `ℚ_p^×/(ℚ_p^×)²` of order 4, `Hom` to `k` zero; order 8, `Hom=k³` | True | none |
| Added list lines (C02) | Each named consumer section at this head | AutomorphicCongruences §§3.1, 3.5, 3.7, 3.8 cite §6.12; LocalGaloisDeformationRingsPartII §§0.5, 4.3 and ModpRepresentationsOfGL2OverLocalFields §5.7 cite §4.12; §1.4 cites no §6.13 | One clause untrue | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.12 | PadicLocalLanglandsForGL2Qp §4.4 | yes | yes | occurrence property, `σ` against `σ^cr`, supercuspidal types over any `F`, Brauer–Nesbitt for lattices |
| §4.12 | PadicLocalLanglandsForGL2Qp §1.7 | yes | yes | `rec_geo` and `η_geo=η∘(Art^geo)⁻¹` over any `F` |
| §4.12 | PadicLocalLanglandsForGL2Qp §0.3 | yes | yes | tame characters at every niveau, Teichmüller lift, norm compatibility |
| §4.12 | SmoothRepresentationsOfLocalGroups SR.3.2 | yes (main) | yes | inertial classes `[M,σ]_G` |
| §4.12 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes (main) | yes | "Classical parameters and the generic convention"; depth-zero types with `K/K¹=GL₂(𝔽_q)` |
| §§6.12, 6.13 | own sections only | yes | yes | text unchanged since the head of the previous review, whose 17 rows stand |

- Source locators checked against the text: 5 for §4.12 (LLHL19 Theorem 2.3.1, pp. 14–15; Propositions 2.3.2 and 2.3.4 and Corollary 2.3.5, printed p. 15, LLHL19 lines 519–554; the geometric `Art_K` of its notation, line 247; BHHMS23 §2.2, printed p. 13, lines 588–600). The locators of §6.12 were checked by the previous review on identical text.
- Cross-roadmap citations resolved: 2 supplier sections on main (SR.3.2, SR.5.2) and 8 consumer sections at this head (above).
- Record: 7 layers at the merge base and at the head; no heading, item or Lean declaration removed or retitled; §4.12 follows §4.11 at the end of Layer 4, §§6.12–6.13 end Layer 6; 67 insertions, 0 deletions.
- Duplication: no roadmap on main states explicit finite models of the tame `GL₂(O_F)`-types (searched by object: `σ(τ)` with inflation, cuspidal or induced models); HilbertModularVarietiesAndShimuraCurvesPartII and LocalGaloisDeformationRingsPartII both describe it as the extension of §4.4 that belongs here; ModpRepresentationsOfGL2OverLocalFields §5.7 owns `R_s(ν)` and the reduction formula and cites §4.12 for the models. The pinned Tau Ceti has no `K`-type of an inertial type.
- Seeded sample: none of its targets lies in changed text or in text the change affects; §§2.1, 2.2, 2.7 and 5.8 are inputs of the unchanged §§6.12–6.13. Downstream use: not rerun (review of a change; no headline statement and no declaration changed).
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line. SmoothRepresentationsOfLocalGroups is at 28 in the merge order, this roadmap at 35, its three consumers at 287, 387 and 408.
- Elaboration of `Suggested.lean` (unchanged): two `sorry` warnings (lines 108 and 147), nothing else. The worker's automatic checks all passed.
- Changes outside the folder: the 22 other roadmap folders of this pull request, one README each; nothing else.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2QpPartII, LocalGaloisDeformationRings and ModpRepresentationsOfGL2OverLocalFields; nothing shared. The first two do not mention inertial types of `K`; LocalGaloisDeformationRings uses tame types on the Galois side and `GL₃(𝒪_K)`-lattices as inputs; ModpRepresentationsOfGL2OverLocalFields §5.7 cites §4.12 and owns only the reduction. No other open pull request changes this folder.

Source independence: changed passages only; 5 passages of §4.12 compared with 2 sources (LLHL19 Theorem 2.3.1, Propositions 2.3.2 and 2.3.4, Corollary 2.3.5; BHHMS23 §2.2), none shared beyond the 5-word formula "can be taken to be"; §§6.12–6.13 were compared by the previous review on identical text. Largest share COLMEZ10, 32 of 160 reference links. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: §4.12 gives the explicit tame case of Henniart's inertial local Langlands correspondence as used by Le–Le Hung–Levin (2019) and Breuil–Herzig–Hu–Morra–Schraen (2023); §6.12 the type modules by which Paškūnas (2015, 2016) proves Breuil–Mézard for generic `ρ̄`; the roadmap builds Colmez's (2010) correspondence. Rests on the README's summary and LLHL19 §2.3.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
