# Review of GlobalGaloisDeformations (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 256 changed lines since `a0d9a08`. I checked the three new targets (5.13, 5.14 and 8.8) with their Checks, dependency lines, consumer sentences and supplier contracts: against the sections they cite as those are at this head and on `main`, against Calegari–Geraghty, Gee and CHT at the cited and sampled locators, and against the Tau Ceti pin. The four remarks of the previous review that lie in this folder are repaired, and the fifth is the deferred one. No finding remains, and there are no small corrections and no format notes. Nothing is left for a human to decide; one slip in a source is recorded below and does not touch the roadmap.

## Deferred findings

- D01 — resolved: commit 88d2461, later on this pull request's branch, re-addresses the defect-values contract to LocalGaloisDeformationRings; at 7183661 it still names this roadmap.

## Verified sound

Earlier findings (previous review, at bc16063):

- R01 — not repaired: deferred (D01)
- C01 — repaired. The Check unframed_count_vs_gee now reads "Gee's framed count of 5.8 is `|Q_N| − 1` for the sets of size `r` of 5.7, and `r ≥ q`"; with Gee's `r = max(h¹(G_{ℚ,{p}}, ad⁰ρ̄(1)), 1)` both clauses hold.
- C02 — repaired. 8.8 now takes `σ` "in the inertia subgroup of `G_{F_ṽ}`" and says that `θ^univ(σ)·[θ̄(σ)]⁻¹` "depends only on the image of `σ` in `I_ṽ`"; rankOne_teichmuller restricts `θ̄` to the inertia subgroup.
- N01 — repaired. No line of the README begins with `+`; the paragraph of 8.8(3) is rewrapped with each code span closed on its line.
- N02 — repaired. *From Tau Ceti* lists both deep-unit declarations with their modules and hypothesis, and a subsection *From TauCetiRoadmap.GlobalNumberFields* states what 8.8 takes from Layers 2 and 7.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 5.13: `q` Taylor–Wiles places killing the dual Selmer group | `F = ℚ(√−3)`, `p = 3`; imaginary quadratic `F`, `p` unramified; `q = 0` | 3 ramifies, excluded; `F ∩ ℚ(ζ_{pᵐ})` is ramified at `p` or `ℚ`, so `Gal(F(ζ_{pᵐ})/F) = (ℤ/pᵐ)ˣ`; `Q = ∅`, `Δ_∅ = 1` | true; matches Calegari–Geraghty Props 3.3, 5.2 | none |
| 5.13 detection: invariance under conjugation and coboundaries | `ψ(τστ⁻¹)` from the cocycle rule; `ψ + dm` | `ψ(τστ⁻¹) = τψ(σ) − τ(σ−1)τ⁻¹ψ(τ)`; `(τστ⁻¹−1)M = τ(σ−1)M`; shift by `(σ−1)m` | true | none |
| 5.13 proof: `M_ψ/F` is Galois | `σ ∈ G_K`, `τ ∈ G_F` | `ψ(τστ⁻¹) = τψ(σ)` on `G_K`, so `ker ψ|_{G_K}` is normal in `G_F` | true | none |
| twSets_detect_F5 | `ρ̄(σ) = diag(2,3)` over `𝔽₅` | `3⁻¹ = 2`, `2·2 = 4`; `2⁻¹ = 3`, `3·3 = 4`; `σ − 1` is `3` off the diagonal, `0` on it | true | none |
| 5.14 formula | Greenberg–Wiles with `M = ad⁰ρ̄`; `v ∈ Q`; real and complex places | `h⁰(M) = h⁰(M*) = 0`; `h¹ − h⁰ = h⁰(G_v, ad⁰(1)) = 1`; `c = diag(1,−1)` gives `h⁰ = 1`; complex gives `3` | `h¹_L = h¹_{L^⊥} + |Q| − a_F + Σδ_v` | none |
| 5.14(1)–(2) | `Σδ = a_F − 1`; dual group zero, `|Q| = q` | `0 ≤ g ≤ q − 1`, so `q ≥ 1`; `T = ∅` gives `R^loc = 𝒪`, tangent space `H¹_L(ad⁰)` for `p ∤ 2` | true; matches Props 3.2, 5.1 | none |
| unframed_count_rational, _complex_place, _Q_term | `F = ℚ`, `δ = 0`, `Q = ∅`; `Σδ = 2`; eigenvalues `α ≠ β` | `h¹_L = h¹_{L^⊥} − 1`; `−3 + 2 = −1` against `−1 + 2 = +1`; eigenvalues `α/β, 1, β/α`, `h⁰ = 1` | true | none |
| unframed_count_vs_gee (changed) | `F = ℚ`, `S = T = {p}` | Gee: `|T| − 1 − [F:ℚ] + r = r − 1`; `q ≤ h¹(G_{ℚ,{p}}, ad⁰(1)) ≤ r` | true | none |
| 8.8 structure map (changed) | `θ̄` nontrivial on inertia; `θ^univ[θ̄]⁻¹` | value in `1 + 𝔪_R`, abelian and pro-`p`, so it factors through `I_ṽ`; `θ^univ` alone does not | well defined | none |
| 8.8(1): `R ≅ 𝒪⟦X⟧` | `n = 1`; `r(γ₀) = (a,m)j`; `θ₀ = [θ̄]ν`; image of `γ₀²` in `X` | `r(γ₀)² = (m, m²)`, so `θ(γ₀²) = −µ(γ₀)` for every `a`; `θ₀θ₀^c = µ`; `cx = x` and `cx = −x` give `x = 0` | true | none |
| 8.8(2)–(3) | structure map under (1); `1 + 𝔪^i`, `(p−1)i > e` | `[σ] ↦ ν(σ)[σ̄]`; `X/im(Y)` a quotient of a finite ray class group; `Σ_{v∈S_p}[F⁺_v:ℚ_p] = [F⁺:ℚ]` | true | none |
| rankOne_odd, rankOne_needs_polarization | `γ₀ = c_v`; `F = ℚ(i)`, `p = 5`, `S = {5}` | `θ(1) = 1 = −µ(c_v)`; `Δ^{ab}(5) ≅ ℤ₅²`, `X ≅ ℤ₅`, special fibres of dimension 2 and 1 | true | none |
| *From Tau Ceti*, deep units (changed) | declarations at the pin | hypothesis `absoluteRamificationIndex K p < (p − 1) * i`; `U(K,i) ≃ₜ* Multiplicative (𝓂[K]^i)`; `Additive (U(K,i)) ≃L[ℤ_[p]] (ι → ℤ_[p])` | as stated | none |
| *From GlobalNumberFields* (new) | Layers 2 and 7 on `main` | Layer 2 has the finiteness of the ray class group; Layer 7 the surjection with kernel the ray subgroup | as stated | none |
| 3.6, sampled (5.14 uses its `T = ∅` case) | Gee §3.23 and Prop. 3.24(1) | complexes on p. 16, Prop. 3.24 on p. 18; README's `|T| − 1` agrees with Gee's Prop. 5.10, not with his p. 18 display | locator correct; see Source issues | none |
| 5.1, sampled (5.13 produces its data) | Gee §5.6 | §5.6 begins on p. 33 | locator correct | none |
| 5.8, sampled (5.14 uses its inequality) | Gee Prop. 5.10 | `r = max(h¹(G_{F,T}, ad⁰(1)), 1 + [F:ℚ] − #T)`; last bullet `#T − 1 − [F:ℚ] + r`, p. 38 | locator correct | none |
| 8.2, sampled (8.8 takes its ring) | CHT Prop. 2.2.9 | stated on p. 22, proof to p. 24 | locator correct | none |
| 8.8, sampled | no source locator; derived from 8.1, 8.2 and the suppliers on its *Needs:* line | rows above | sound | none |

- Source locators checked against the text: 9 (Calegari–Geraghty Propositions 3.2, 3.3, 5.1, 5.2 in arXiv v2, CG lines 496–526 and 2481–2530; Gee §3.23, Proposition 3.24(1), §5.6, Proposition 5.10; CHT Proposition 2.2.9). The other seeded targets (4.3–4.5, 5.3, 6.2–6.4, 6.6, 7.3, 8.7) lie in untouched text that the change does not affect.
- Library declarations opened at the pin: 2, `TauCeti.deepUnitExpLogEquiv` (`TauCeti/NumberTheory/LocalField/DeepUnits/Basic.lean`) and `TauCeti.deepUnitEquivPiPadicInt` (`TauCeti/NumberTheory/LocalField/DeepUnits/Coordinates.lean`).
- Cross-roadmap citations resolved: 17. ArithmeticGaloisDuality R02.2, R02.5 (*Changing one local condition*), R02.6.1 (*Local cohomology at a Taylor–Wiles prime*, *The group-theoretic input to Taylor–Wiles primes*, *Archimedean adjoint dimensions*), R02.6.2 (*The conditional dual-Selmer killing calculation*, *Odd-prime Taylor–Wiles auxiliary sets*); ArithmeticGaloisRepresentations Layer 4 and §7.7; LocalGaloisDeformationRings §1.3, §F.2.2, §F.3.2; ClassFieldTheory Layers 7, 11, 12; GlobalNumberFields Layers 2 and 7 (completed, on `main`); the two consumers at this head, GL2ModularityLiftingPartII §§6.1, 6.5 and PotentialAutomorphyInfrastructurePartII §8.12.
- Record: 256 insertions, 0 deletions; no heading, layer, item or Lean declaration removed or retitled; ids 5.13, 5.14 and 8.8 were unused at the merge base.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean`, which the pull request does not change, elaborates with two `sorry` warnings (lines 50 and 65) and nothing else; the elaborated types of its 3 declarations were compared with 4.10 and 5.6 and keep their binders.
- The pull request's text: the table row for this roadmap (§5.13, §5.14, §8.8), the skipped numbers 5.9–5.12 (source items cited in 5.3–5.5), the first citation of GlobalNumberFields and "README files only (31)" agree with this head. The sentence that the defect-values contract moves to LocalGaloisDeformationRings describes commit 88d2461, which is on the branch after this head.
- Other open pull requests that change this roadmap merge cleanly with this one in this folder; the two reported conflicts are in other folders.

Overlap check: read PotentialAutomorphyInfrastructurePartII (on `main` and at this head), LocalGaloisDeformationRings, ModularityAndLanglandsExtensionsPartII, AutomorphyLiftingBeyondTaylorWiles, OrdinaryAutomorphicFormsAndModularityLiftingPartII and GlobalGaloisDeformationsPartII; rank-one polarized finiteness is owned here (8.8) and consumed by PotentialAutomorphyInfrastructurePartII §8.12; the Taylor–Wiles sets and generator counts of the Calegari–Geraghty problems are owned here (5.13, 5.14) and consumed by GL2ModularityLiftingPartII; the local defect values are D01.

Source independence: changed passages only; 6 passages compared with 2 sources (Calegari–Geraghty Propositions 3.2, 3.3, 5.1, 5.2 and the proof of 5.2 against 5.13, 5.14 and their proof sketches; Gee Proposition 5.10 against unframed_count_vs_gee), none shared beyond the forced formulas; largest share of the change's locators Calegari–Geraghty, 4 of 4; contents not compared, since the change adds, removes and reorders no layer.

Research link: 5.13 and 5.14 are the Taylor–Wiles sets and defect-one presentations of Calegari–Geraghty (2018, Propositions 3.2–3.3, 5.1–5.2) for weight-one forms over `ℚ` and Bianchi forms; 8.8 is the rank-one input to the reducible-locus bound of PotentialAutomorphyInfrastructurePartII §8.12. Rests on the README's References and the arXiv v2 text.

## Not verifiable

- The printed pages 311–312 and 370–371 of Calegari–Geraghty: the journal version is paywalled and the linked copy could not be read through a legal channel that confirms it; the proposition numbers and statements were checked in arXiv v2 (PDF pp. 11–12 and 54–55).
- KW final, Proposition 5.5, p. 48 (cited in 5.8 beside Gee) was not opened; 5.8 was checked against Gee alone.

## Source issues

- **Error** in Gee at §3.23, printed pp. 17–18 (arXiv:2202.05818v2): the source says the degree-zero relative cohomology is one-dimensional for absolutely irreducible residual representations and gives the relative tangent dimension with leading term `#T`; it should be zero for nonempty `T`, by the source's own exact sequence, giving `#T − 1`, the count its Proposition 5.10 uses; affects nothing.

## For the human reviewers

- none
