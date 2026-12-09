# Review of GlobalGaloisDeformations (pull request #4867 at bc16063)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 240 changed lines since `a0d9a08`. I checked the three new targets (5.13, 5.14 and 8.8), their Checks, dependency lines and the new consumer and supplier sentences against the sections they cite on `main`, against Calegari–Geraghty, CHT and Gee at the cited and sampled locators, against the Tau Ceti pin, and against both consumers at this head. The mathematics of 5.13, 5.14 and 8.8 holds as stated. One finding blocks: this roadmap says that the local defect values `δ_v` of the Calegari–Geraghty problems are GL2ModularityLiftingPartII's own input, while that roadmap's contract at this head asks this roadmap for exactly those values, so no roadmap owns them. There are also two small corrections and two format notes, none blocking, and nothing for a human to decide.

## R01 (P2) — This roadmap and GL2ModularityLiftingPartII each leave the local defect values of the Calegari–Geraghty problems to the other, so neither owns them

5.14 gives Calegari–Geraghty's tangent equality over `ℚ`, their inequality over imaginary quadratic fields, and the presentations in `q − 1` variables. It does so only once the minimal local problems are known to satisfy `Σ_{v∈S} δ_v = 0` over `ℚ` and `Σ_{v∈S} δ_v ≤ 2` over imaginary quadratic fields. Each roadmap now hands that input to the other. So the consumer's §§6.1 and 6.5, whose *Needs:* lines (GL2ModularityLiftingPartII README, lines 914 and 985) still list the contract, rest on a statement that no roadmap plans.

In this roadmap, 5.14 says that these values "are properties of the chosen local problems and are not proved here" (line 1252). The new bullet under *Downstream consumers* (lines 2144–2147) calls the `δ_v` "that roadmap's own input". At this head, however, `TauCetiRoadmap/GL2ModularityLiftingPartII/README.md` line 1330 keeps `gap:defect-one-presentations` addressed to GlobalGaloisDeformations. It says that the contract "is for the rest: that the local problems used here have Σ_(v∈S) δ_v = 0 over ℚ and Σ_(v∈S) δ_v ≤ 2 over imaginary quadratic fields".

One owner has to be chosen. Either of two changes would do it:

- **This roadmap takes the values.** Add a target after 5.14 that computes `δ_v` for the Calegari–Geraghty minimal conditions from LocalGaloisDeformationRings (its minimal away-`p` conditions and the unramified, flat or ordinary condition at `p`). The bullet would then say that the contract is met there.
- **GL2ModularityLiftingPartII takes them.** That roadmap re-addresses the rest of its contract, to itself or to LocalGaloisDeformationRings, which owns those local conditions. The bullet's sentence is then true as written.

## C01 — The Check unframed_count_vs_gee compares two different numbers under the one letter `q`

In 5.14, `q` is the dual Selmer dimension of 5.13, with the conditions `L_v^⊥`. Gee's count in 5.8 is `r − 1`, where `r = max(h¹(G_{ℚ,T}, ad⁰ρ̄(1)), 1)` has no condition at `p`. Read with the `q` of 5.14, the sentence "Gee's framed count of 5.8 with `T = {p}` is also `q − 1`" (line 1282) is false in general.

Take `S = T = {p}`, with `ρ̄` odd and unramified at `p`, with distinct Frobenius eigenvalues there, and the unramified condition at `p`. Greenberg–Wiles gives `h¹(G_{ℚ,{p}}, ad⁰ρ̄(1)) = h¹_{strict}(ad⁰ρ̄) + 4 − 2`, while `q = h¹_L(ad⁰ρ̄) + 1`. When `H¹_L(ad⁰ρ̄) = 0`, which contains the strict group, `r = 2` and `q = 1`, so the two counts are `1` and `0`. Would write "is also `|Q_N| − 1`, for Gee's sets of size `r ≥ q`".

## C02 — The Λ₁-structure of 8.8 evaluates `θ̄` on the pro-`p` group `I_ṽ`, where it is not defined

`θ̄` takes values in `kˣ`, of order prime to `p`, so on inertia it does not factor through the maximal pro-`p` quotient `I_ṽ` unless it is trivial there. Both "`[σ] ↦ θ^univ(σ)·[θ̄(σ)]⁻¹` for `σ ∈ I_ṽ`" (lines 2035–2036) and "if `θ̄|_{I_ṽ}` is nontrivial" in rankOne_teichmuller (line 2104) are therefore ill-formed as written. The Check shows what is meant. A clause would fix it: "for `σ` in the inertia subgroup of `G_{F_ṽ}`, `θ^univ(σ)[θ̄(σ)]⁻¹` lies in `1 + 𝔪_R` and depends only on the image of `σ` in `I_ṽ`", with "`θ̄` restricted to inertia" in the Check.

## N01 — Line 2078 begins with `+ `, which Markdown reads as a list item

The list item interrupts the paragraph of the proof of 8.8(3). The code span opened at the end of line 2077 is never closed, and the rest of the sentence renders with displaced code spans and raw `𝔪_{F_ṽ}^i`. Rewrap the paragraph so that no line starts with `+`.

## N02 — The new supplier paragraph names GlobalNumberFields and two Tau Ceti declarations under the ClassFieldTheory subsection only

The paragraph is at lines 2415–2420, under the subsection headed ClassFieldTheory, Chebotarev, LocalGaloisGroups and ModularCurves. *From Tau Ceti* does not list `TauCeti.deepUnitExpLogEquiv` or `TauCeti.deepUnitEquivPiPadicInt`, and no subsection names GlobalNumberFields. Would add both where a reader looks for them.

## Verified sound

The previous review of this folder raised no finding and left no small correction open, so there is nothing to re-check.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 5.13: `q` Taylor–Wiles places killing the augmented dual Selmer group, `p` odd, `F = ℚ` or imaginary quadratic, `p` unramified | `F = ℚ(√−3)`, `p = 3`; `p = 5` with `√5 ∈ F`; kernel of the joint localization | 3 ramifies in `ℚ(√−3)`, so it is excluded; `F ∩ ℚ(ζ₅) = ℚ`, so `[F(ζ₅):F] = 4` and the `PGL₂(𝔽₅)` exception cannot occur; relaxing at `Q` makes the dual condition zero | true | none |
| 5.13 detection and its invariance | conjugate `τστ⁻¹`; scalar against regular `ρ̄(σ)` | `ψ(τστ⁻¹) ∈ τψ(σ) + τ(σ−1)M`; `ad⁰ρ̄(σ)` has an eigenvalue other than 1 exactly when `α ≠ β` | true | none |
| twSets_detect_F5 | `ρ̄(σ) = diag(2,3)` over `𝔽₅` | `2·3⁻¹ = 4`, `3·2⁻¹ = 4`; `σ − 1` is 3 on the off-diagonal entries and 0 on the diagonal | true | none |
| 5.14 formula | Greenberg–Wiles, `F = ℚ` (odd `ρ̄`) and imaginary quadratic `F` | `h⁰(ad⁰) = h⁰(ad⁰(1)) = 0`; at `v ∈ Q`, `h¹ − h⁰ = 1`; real place 1, complex place 3 | `h¹_L = h¹_{L^⊥} + |Q| − a_F + Σδ_v` | none |
| 5.14(1)–(2) against Calegari–Geraghty | `Σδ = a_F − 1`; dual Selmer zero with `|Q| = q` | `0 ≤ g ≤ q − 1`, so `q ≥ 1`; matches Prop. 3.2 (−1 at ∞) and Prop. 5.1 (≤ 2 at `p`, −3 at ∞) | true | none |
| unframed_count_complex_place, unframed_count_Q_term | imaginary quadratic, `Σδ = 2`; `Frob_v` with eigenvalues `α ≠ β` | `−3 + 2 = −1`, against `+1` with the real-place value; eigenvalues `α/β, 1, β/α`, so `h⁰ = 1` | true | none |
| unframed_count_vs_gee | `S = T = {p}`, unramified `L_p`, `h⁰(G_p, ad⁰) = 1`, zero Selmer group | Gee's `r = 2` against `q = 1`; counts `1` and `0` | true only for `q = |Q_N|` | C01 |
| 8.8(1): `R ≅ 𝒪⟦X⟧` | `n = 1` lifts; strict conjugation; `θ(γ₀²)` | `(b,1)(a,m)j(b,1)⁻¹ = (b²a,m)j`; `θ(γ₀²)² = µ(γ₀)²`, with the sign fixed modulo `𝔪` since `p` is odd | true | none |
| 8.8(2): finiteness over `Λ₁` | `X/im(Y)`; action of `c` on inertia | `cI_ṽ = −I_ṽ` in `X`; a quotient of `Gal(M/F)`, tame at `S ∖ S_p`, bounded by a finite ray class group | true | none |
| 8.8(3): dimension bound | `1 + 𝔪^i` for `(p−1)i > e` | `1 + 𝔪^i ≅ ℤ_p^{[F_ṽ:ℚ_p]}`; `Σ_{v∈S_p}[F⁺_v:ℚ_p] = [F⁺:ℚ]` | `≤ [F⁺:ℚ]` | none |
| rankOne_needs_polarization | `F = ℚ(i)`, `p = 5`, `S = {5}` | `Δ^{ab}(5) ≅ ℤ₅²`; `(1+c)` has diagonal image; `X ≅ ℤ₅` via `a − b`; `Y` maps onto `X`; special fibre dimension 2 against 1 | true | none |
| rankOne_odd, rankOne_dimension | `γ₀ = c_v`; `F⁺ = ℚ`, `p` split | `θ(1) = 1 = −µ(c_v)`; `χ_cyc(Art(u)) = u⁻¹` on `1 + pℤ_p`, which is injective | true | none |
| 8.8 structure map and rankOne_teichmuller | `θ̄` on inertia, of order prime to `p` | `θ̄` factors through the pro-`p` group `I_ṽ` only if trivial; `θ^univ[θ̄]⁻¹` does factor | ill-formed as written | C02 |
| Downstream-consumers sentence on `δ_v` | GL2ModularityLiftingPartII contract at this head | the consumer asks this roadmap for `Σδ_v`; this roadmap calls it the consumer's input and 5.14 does not prove it | no owner | R01 |
| 3.5, sampled (5.14 cites rloc_empty) | Gee §3.23 | the local ring is a completed tensor product over `T`, with the tautological map, on p. 15 | locator correct | none |
| 8.1, sampled (used by 8.8) | CHT Lemma 2.1.1, Definitions 2.2.1 and 2.2.7, §2.3 | `r(γ₀) = (A, −µ(γ₀))j` and the sign identity, on pp. 7, 17, 21 and 26 | locators correct | none |

- **Source locators checked against the text: 9.**
  - Calegari–Geraghty Propositions 3.2, 3.3, 5.1 and 5.2: the arXiv v2 numbering and statements, with the settings of their §§3.1 and 5.1.
  - Gee §3.23, p. 15.
  - CHT Lemma 2.1.1 (p. 7), Definition 2.2.1 (p. 17), Definition 2.2.7 (p. 21) and §2.3 (p. 26).
  - The other seeded targets lie in untouched text that the change does not affect, and were not checked.
- **Library declarations opened at the pin: 2.** `TauCeti.deepUnitExpLogEquiv` (`TauCeti/NumberTheory/LocalField/DeepUnits/Basic.lean`, with the hypothesis `e < (p − 1)i`) and `TauCeti.deepUnitEquivPiPadicInt` (`.../DeepUnits/Coordinates.lean`). Both are also present at the Tau Ceti commit that the README names.
- **Cross-roadmap citations resolved: 20, all on `main`, plus the two consumers at this head.**
  - ArithmeticGaloisDuality: R02.2 (*five-term sequence*, *restriction and corestriction*); R02.5 (*Changing one local condition*); R02.6.1 (*Local cohomology at a Taylor–Wiles prime*, *The group-theoretic input*, *Archimedean adjoint dimensions*); R02.6.2 (*conditional dual-Selmer killing*, *Odd-prime auxiliary sets*).
  - ArithmeticGaloisRepresentations §4.4 and §7.7 (*`SL₂` with adjoint coefficients*).
  - LocalGaloisDeformationRings §1.3 with its `ℚ_p` Check, §F.2.2 and §F.3.2.
  - ClassFieldTheory Layers 7, 11 and 12, including the unit normalisation `N(u)⁻¹`.
  - GlobalNumberFields Layers 2 and 7.
  - Chebotarev Layer 10 and 11.3(2).
  - Consumers at this head: GL2ModularityLiftingPartII §§6.1, 6.5 and its contract, and PotentialAutomorphyInfrastructurePartII §8.12 and its contract.
- **Record.** 240 insertions and 0 deletions. No heading, layer, item or Lean declaration is removed or retitled. The new ids 5.13, 5.14 and 8.8 were unused on `main` and cited nowhere before.
- **Automatic checks.** Only the TeX-syntax scanner reported, on lines 2075 and 2078; line 2078 is N01. The dependency check printed `depcheck: 48 roadmaps, 183 edges, 0 problem(s)`. The other files the pull request changes are READMEs of the roadmap folders that it revises itself.
- **Elaboration.** `Suggested.lean`, unchanged by this pull request, elaborates with two `sorry` warnings (lines 50 and 65) and nothing else.
- **Other open pull requests that change this roadmap.** They change other lines only (a ModularCurves layer label, and a new §3.6a), and none touches 5.13, 5.14 or 8.8.
- **Downstream use: GL2ModularityLiftingPartII §6.1, 5 clauses.**
  - Taylor–Wiles sets of size `q` that kill the dual Selmer group → 5.13.
  - `q ≥ 1` → 5.14(2) and unframed_count_rational.
  - Tangent formula with the archimedean term → 5.14.
  - `Σδ_v = 0` for the minimal problems → no provider (R01).
  - Diamond augmentation quotient → 5.5 through 5.14(2).
- **Downstream use: PotentialAutomorphyInfrastructurePartII §8.12, rank-one block, 4 clauses.**
  - Rank-one ring over `𝒪⟦∏ I^{ab}_{F_ṽ}(p)⟧`, with the normalisation of LocalGaloisDeformationRings §1.3 → the statement of 8.8.
  - Finiteness, quotients included → 8.8(2).
  - `dim R/(ϖ) ≤ [F⁺:ℚ]` → 8.8(3).
  - Steinberg place read as unramified → the last assertion of 8.8(2).

Overlap check: read PotentialAutomorphyInfrastructurePartII (on `main` and at this head), LocalGaloisDeformationRings, ModularityAndLanglandsExtensionsPartII, AutomorphyLiftingBeyondTaylorWiles, OrdinaryAutomorphicFormsAndModularityLiftingPartII and GlobalGaloisDeformationsPartII, and searched the open roadmap checkouts. Three objects are shared:

- rank-one polarized finiteness: owned by this roadmap's 8.8 and consumed by PotentialAutomorphyInfrastructurePartII §8.12;
- Taylor–Wiles sets for the Calegari–Geraghty problems: owned by 5.13 and consumed by GL2ModularityLiftingPartII;
- the local defect values of those problems: no owner (R01).

Source independence: changed passages only. I compared 7 passages with 3 sources (Calegari–Geraghty Propositions 3.2–3.3 and 5.1–5.2 with their proofs, Darmon–Diamond–Taylor's proof of Theorem 2.49, and CHT Lemma 2.1.1) against 5.13, 5.14, 8.8 and their proof sketches; no wording is shared beyond the forced formulas. The largest share of the change's locators is Calegari–Geraghty's, 4 of 4. Contents were not compared, because the change adds, removes and reorders no layer.

Research link: 5.13 and 5.14 are the Taylor–Wiles sets and defect-one presentations of Calegari–Geraghty (2018, Propositions 3.2–3.3 and 5.1–5.2) for weight-one forms over `ℚ` and for Bianchi forms. 8.8 is the rank-one input to the reducible-locus bound that PotentialAutomorphyInfrastructurePartII §8.12 takes from Newton–Thorne (NT21, Proposition 5.6). This rests on the README's References and the arXiv v2 text.

## Not verifiable

- The printed pages 311–312 and 370–371 for Calegari–Geraghty: the journal version is paywalled, and the copy linked in the References could not be confirmed as an author's page. The proposition numbers and statements were checked in arXiv v2, on PDF pp. 11–12 and 54–55.
- KW ESI §4.1, p. 29 (cited in 3.5 beside Gee) was not opened; 3.5 was checked against Gee alone.

Automatic checks set aside as false positives: the TeX-syntax hit on line 2075 lies inside a code span that opens at the end of line 2074, which a line-by-line scan does not see.

## Source issues

- none

## For the human reviewers

- none
