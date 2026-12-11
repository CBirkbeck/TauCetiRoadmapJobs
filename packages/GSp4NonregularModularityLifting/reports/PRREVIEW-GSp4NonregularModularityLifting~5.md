# Review of GSp4NonregularModularityLifting (pull request #4856 at 4278eb6)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 21 changed lines since `d2ef351`. I checked the new §2.9 (ordinary local–global compatibility at p), its four supplier citations, the three list lines it grows, the BCGP25 locators it cites, the elaboration and the dependency direction. There is one finding. The proof route of §2.9 interpolates the ordinary diagonal from regular-weight classical points over a totally real F⁺, and no cited section or roadmap states that input. There are five small corrections, three of them in untouched text, and one format note. One question about BCGP25's publication status is left to the human reviewers.

## R01 (P2) — §2.9's proof route needs a regular-weight ordinary diagonal over F⁺ that no cited section or roadmap states

The first two claims of §2.9 are reached by interpolation. That needs one input at the regular classical points of the ordinary family of §2.5: the regular-weight GSp₄ representation over a totally real F⁺, ordinary at v|p, whose diagonal comes from the p-stabilization. In the source this is BCGP25 Theorem 1.8.13 (last bullet) with Remark 1.8.15, and no roadmap states it, so an implementer has nothing to cite for it.

The route (line 419) says "at its regular classical points the ordinary diagonal is read from the stabilization, and the identity of characters specializes". The *Needs:* line (line 426) lists §§2.5–2.6, PadicHodgeTheory §5.3, ModularityAndLanglandsExtensions §3.5 and the SR.4.5 contract, and none of them states this. The nearest statement, "Ordinary `GSp₄` triangular shape" in AutomorphicGaloisRepresentationsPartII Layer AG2.6, covers only a form over ℚ of good p-level and weight a≥b≥3 (CG20 Proposition 6.8(4)). It does not reach F⁺ = ℚ(√5) with p = 11 split, nor the Iwahori-level points of the family. The GSp₄ construction of that roadmap's AG2.P is also over ℚ only. OrdinaryAutomorphicFormsAndModularityLiftingPartII lists the totally real case ("ordinary at v | p with the stabilization of π_v") as an open contract on AutomorphicGaloisRepresentationsPartII (its §5.4 and line 768).

The smallest repair is a unit at the end of AutomorphicGaloisRepresentationsPartII Layer AG2.6, after "Pilloni `GSp₄` normalization comparison". It would state, for F⁺ totally real with p split and π regular algebraic of weight ((k_v,l_v;2)) and ordinary at v|p with p-stabilization χ_v, that ρ_(π,p)|G_(F⁺_v) is upper triangular with the diagonal of the recipe in BCGP25 §1.8.12 (pp. 12–13). §2.9 would then cite it in its route and *Needs:* line. The same unit would also serve that open contract of OrdinaryAutomorphicFormsAndModularityLiftingPartII. Alternatively, if the route is meant to pass through the GL₄ transfer (ModularityAndLanglandsExtensions §§3.9, 3.26) and a coefficient-prime comparison, name those sections and the step that produces the ordinary filtration with that diagonal.

## C01 — The first claim of §2.9 does not say how χv determines α and β, and the untwisted reading is impossible

As written (line 415), α and β "are those that χv determines through the dual torus and local class field theory". BCGP25 Remark 1.8.15 (p. 13), which Theorem 1.8.17 invokes for the diagonal, first twists χv by λvρν^(−3/2)|ρν^(−3/2)|⁻¹ and only then passes through the dual torus. Without the twist, the condition v(χv) = −λv with λv = (1,1;2) gives valuations 0, −1, −1, −2 at p on the four entries, under the identification of BCGP25 §1.8.8. A continuous Galois character takes unit values, so the literal reading cannot be meant. Name the twist and cite Remark 1.8.15, p. 13. A Check with these four valuations would pin the normalization.

## C02 — §2.9's *Needs:* line omits the adjunction its route uses

The route's step "By Frobenius reciprocity πv is a constituent of the principal series induced from χv" is the first adjointness of SmoothRepresentationsOfLocalGroups SR.2.2 (Hom_G(V, i_P^G σ) ≅ Hom_M(r_P V, σ)). The *Needs:* line at line 426 does not list it. Add "SmoothRepresentationsOfLocalGroups SR.2.2 (first adjointness)". The Layer 2 Dependencies already name SR.2.1–SR.2.3.

## C03 — Untouched text: Exact supplier contracts, the 19 "What … must provide" paragraphs (lines 1513–1639)

These contracts are inherited from `main`, and the new §2.9 adds a use of one of them. Its monodromy clause cites "SmoothRepresentationsOfLocalGroups SR.4.5 (the pure-monodromy uniqueness contract)" (line 1627). SR.4.5 states the GSp₄ spin polynomial and its comparison, the finite cup comparison, derived Satake and the unitary Iwahori centre, but no monodromy uniqueness. So §2.9's full comparison is as conditional as §2.6's. In a separate change, each contract would be stated in its supplier as a new section at the end of the layer whose subject it is, and cited. For the pure-monodromy uniqueness used by BCGP25 Remark 1.8.20, the end of ArithmeticGaloisRepresentations Layer 2 would be a natural place, because its §2.6 defines purity of Weil–Deligne representations.

## C04 — Untouched text: §2.5 relies on the same unstated regular-weight input (lines 341–355)

§2.5 states the ordinary diagonal at v|p over a totally real F⁺, and its route retains "the four ordered ordinary characters" from the family. Its *Needs:* line cites AutomorphicGaloisRepresentationsPartII AG2.P and AG2.5, whose GSp₄ construction is over ℚ. The unit proposed in R01 would also serve §2.5's route, in a separate change.

## C05 — Untouched text: 81 locators of the form "<source> line N" throughout the README

Examples are Conventions, line 27 ("P12 line 639, line 665 and line 987"), §2.5 ("BCGP25 line 641", line 343) and §2.6 ("BCGP25 line 679", line 361). The References paragraph (line 1656) says they point into a numbered extraction, which a reader holding the published or arXiv text does not have. Each of these already sits next to a theorem number and printed page, so dropping the line numbers loses nothing. The new §2.9 has none.

## N01 — "The attaching prime" in the downstream-consumers line (line 1479) is AbelianSurfacesModularity's term, not this README's; "the comparison at p of §2.9" would match the section's title.

## Verified sound

The previous review of this folder (of another head) accepted it with no finding, so there was nothing to repair.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.9 claim 1: diagonal α,β from χv | λ=(1,1;2); BCGP25 §1.8.8 dual identification | untwisted χv at p: valuations (0,−1,−1,−2); twisted ~χv: (0,0,0,0); continuous characters unit-valued | holds only with the Remark 1.8.15 twist | C01 |
| §2.9 claim 2: WD^ss at v\|p equals recGT(πv\|ν\|^(−3/2))^ss | F⁺=ℚ, good ordinary surface; MLE §3.5 χ₁×χ₂⋊σ | Galois: a,b,p/b,p/a, paired products p; automorphic similitude ω_π·\|·\|⁻³=\|·\|⁻¹, value p at Art(p); σ²χ₁χ₂ both pairs | agrees | none |
| §2.9 claim 3: N included under general type and purity | toric rank one at v | eigenvalues 1,p (toric), a,p/a; N≠0: 1∈gr₋₁ (wt 0), p∈gr₁ (wt 2), pure wt 1; N=0: 1 on gr₀ wt 0, not pure | purity forces rank N=1 | none |
| §2.9 Check 1 | q_v=5, a=2, b=3 | geometric: 2, 3, 5/3, 5/2, products 5, 5; ε⁻¹(geom)=5; arithmetic: 1/2, 1/3, 3/5, 2/5, products 1/5 | true | none |
| §2.9 Check 2 | toric rank one vs N=0 | rank N 1 vs 0; same r, same semisimplification | true, separates the two clauses | none |
| §2.9 at p=2 (allowed by §2.5) | q_v=2 | \|ν\|^(−3/2) needs √2, fixed by ı (BCGP25 §1.8.12); values a, b, 2/b, 2/a | no break | none |
| §2.9 remark on §2.4 | §2.4 hypotheses | §2.4: spherical at v\|p, four distinct inverse roots, classification | "only" accurate | none |
| §2.9 route: regular-point diagonal | F⁺=ℚ(√5), p=11; F⁺=ℚ Iwahori-level point | AG2.6 shape: ℚ, good p-level, a≥b≥3 only; AG2.P over ℚ; OrdinaryPartII line 768 open | no provider | R01 |
| §2.9 route: Frobenius reciprocity | SR.2.2 first-adjointness | Hom_G(V,i_P σ)≅Hom_M(r_P V,σ) stated; absent from line 426 | uncited | C02 |
| §2.9 monodromy: SR.4.5 contract | SR.4.5 contents | spin polynomial, spin comparison, cup comparison, derived Satake, unitary Iwahori: no N-uniqueness | inherited contract | C03 |
| List lines 434, 1543 | MLE §3.5 | states rec_GT(π)^ss=σ⊗(χ₁χ₂⊕χ₁⊕χ₂⊕1) for constituents | true, names only what §2.9 uses | none |
| List line 1479 | AbelianSurfacesModularity at head | cites §2.9 at its lines 93, 103, 780, 788, 860, 1052, 1060, 1171 | true | N01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.9 | PadicHodgeTheory §5.3 | yes (on main, unchanged in substance) | yes: D_pst Weil–Deligne parameter of de Rham V with imported exactness; ℚ_p(1) ↦ ω, ω(Φ_K)=q_K | geometric Frobenius inverts, as Check 1 uses |
| §2.9 | ModularityAndLanglandsExtensions §3.5 | yes | yes: semisimplified parameters of principal-series constituents (BCGP 2.4.6 check) | normalized induction χ₁×χ₂⋊σ |
| §2.9 (route) | ModularityAndLanglandsExtensions §3.5(vii) | yes | yes: a generic member exists iff L(s,adφ) is holomorphic at 1 | |
| §2.9 | SmoothRepresentationsOfLocalGroups SR.4.5 (pure-monodromy contract) | section yes; contract only in this README (line 1627) | no | cited as the inherited contract; C03 |
| §2.9 (route) | regular-weight ordinary diagonal over F⁺ | no provider | — | R01 |
| §2.9 (route) | SmoothRepresentationsOfLocalGroups SR.2.2 | yes, not cited | yes | C02 |
| line 434 | ModularityAndLanglandsExtensions §3.5 | yes | yes | |
| line 1543 | ModularityAndLanglandsExtensions §3.5 | yes | yes | |
| line 1479 | AbelianSurfacesModularity (consumer) | yes | uses §2.9 for the comparison at p | replaces its main contract "all-place-surface-comparison" (main line 1154) in this roadmap's generality |

- Source locators checked against BCGP25 (v1): §1.8.12 p.12 (line 560), Remark 1.8.15 p.13 (line 625), Definition 1.8.16 p.13 (line 636), Theorem 1.8.17 pp.13–14 (lines 641–678; (1.8.18) only for v∤p), Remark 1.8.20 p.14 (lines 679–691), Definition 1.8.10 p.11 (line 499), §1.8.8 p.10 (lines 460–491), purity convention (line 383). All cited pages are printed pages.
- Placement: §2.9 is the last unit of Layer 2 and takes the next free id, which the README at `d2ef351` never mentions. There is no tag, no record line and no gap token in the added text, and the old lines are kept, each grown only at its end.
- Cross-roadmap citations resolved: 13 (PadicHodgeTheory §§5.3–5.4; ModularityAndLanglandsExtensions §3.5 and (vii); SmoothRepresentationsOfLocalGroups SR.2.2, SR.4.5; AutomorphicGaloisRepresentationsPartII AG2.P, AG2.6 three GSp₄ units; OrdinaryAutomorphicFormsAndModularityLiftingPartII §5.4, line 768; ArithmeticGaloisRepresentations §2.6; AbelianSurfacesModularity at head and at `d2ef351`).
- Duplication: ordinary local–global compatibility at p for weight-two GSp₄ is stated nowhere else. "rec_GT" occurs only here, in ModularityAndLanglandsExtensions (the correspondence itself) and in the consumer AbelianSurfacesModularity.
- Automatic checks: all passed. `Suggested.lean` is unchanged (0 declarations; §2.9 is not a headline). `lake env lean` on it gives no output, exit 0. Dependency check: `depcheck: 28 roadmaps, 147 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Merge order: this roadmap at 309, AbelianSurfacesModularity at 437, AutomorphicGaloisRepresentationsPartII earlier.
- Description: the table of new units lists "GSp4NonregularModularityLifting | §2.9", and the text says it replaces AbelianSurfacesModularity's all-place surface comparison "at the attaching prime". Both match the head, and the list-line additions fall under its sentence on entries added to suppliers' lists.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, PadicFamiliesPartII, AutomorphicBundlesPartII, GL2ModularityLiftingPartII and AlgebraicModularFormsAndSerreWeightsPartII. For ordinary local–global compatibility at p for weight-two GSp₄ the owner is this roadmap, §2.9. OrdinaryAutomorphicFormsAndModularityLiftingPartII owns nothing of it: it asks AutomorphicGaloisRepresentationsPartII for the representation in an open contract. Nothing else is shared.
- Source independence: changed passages only. 6 passages (§2.9 statement, citation line, route, two Checks, three list lines) were compared with 1 source (BCGP25 §1.8, lines 496–692); the longest shared run is 7 words, "an ordinary p-stabilization of πv", which the mathematics forces. The largest share of the README's locators is CG20, 109 of 253 source mentions. Contents were not compared again: §2.9 is appended inside Layer 2, and no layer was added, removed or reordered.
- Research link: §2.9 is the at-p local–global compatibility for ordinary weight-two GSp₄ representations that Boxer–Calegari–Gee–Pilloni (2025, Theorem 1.8.17, Remark 1.8.20) use for modularity of abelian surfaces. The roadmap's headlines are those of Calegari–Geraghty (2020), Pilloni (2012) and BCGP (2025). This rests on the README Summary and BCGP25 §1.8.12.

## Not verifiable

- none

## Source issues

- **Gap** in BCGP25 at Remark 1.8.20, p. 14: the remark upgrades (1.8.18) to full compatibility at every place v, but Theorem 1.8.17 states (1.8.18) only for v∤p; it should first obtain the semisimplified comparison at v|p, from the diagonal of Remark 1.8.15 and de Rhamness; affects the proof.
- **Misprint** in BCGP25 at Remark 1.8.20, p. 14: a stray word stands between ρπ,p and "is pure" in the purity hypothesis; it should simply say that ρπ,p is pure; affects nothing.
- **Misprint** in BCGP25 at Theorem 1.8.13, p. 13: the third and fifth bullets speak of places of F and of p splitting in F, although the theorem is over F⁺; it should read F⁺; affects nothing.

## For the human reviewers

- **Scope/licence.** The new §2.9 rests on BCGP25, as do the Layer 10–11 headlines. The README's References (line 1663) cite it as arXiv:2502.20645v1 with no journal reference, so whether it is refereed was not settled here.
