# Review of AutomorphyLiftingBeyondTaylorWiles (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `a0d9a08`. I checked the new §3.9 against the proof of CG18 Lemma 9.6, which uses the Frobenius eigenvalues only modulo m, so the comparison holds from the residual clause alone. I also checked the two closed contracts against LocalGaloisDeformationRings §2.33 and ArithmeticGaloisRepresentations §7.14, the amended descent contract against CompletedCohomologyPartII §6.8, and the consumer GL2ModularityLiftingPartII §5.2. All hold: accepted, with no findings, one small correction and three format notes, none blocking, and nothing left for a human to decide. The previous review had no findings; its small correction and format notes are unchanged at this head and are repeated below.

## C01 — The tame-place descent contract still asks CompletedCohomologyPartII for the whole construction, most of which its §6.8 now states

In the supplier contracts (From CompletedCohomologyPartII, line 1341) the first sentence still requests the fixed-exponent colimit at x∤p, the convergent spectral sequence with all stabilizers kept, its naturality and its equivariance for Hecke operators away from x with localization. The appended sentence then says §6.8 states these and that the contract "is for the rest". A reader of the contract cannot tell what is asked without subtracting one sentence from the other. §6.8 items 1–3 give `H^i_cts(U,M^j_{x,s}) ⇒ H^{i+j}(X_U,V)` at one exponent with stabilizers kept, naturality in `V` and from hyperspecial to parahoric level, and equivariance and localization for the Hecke algebra away from `S ∪ {x}`; item 2 excludes the Hecke operators at x.

The contract would be minimal if its requirement were the remainder alone: compatibility with the parahoric Hecke operator at x and its projector; coefficient maps between different exponents; the quotients by `K∞⁰` when the group at infinity is disconnected. Cite §6.8 for everything else.

## N01 — The locator of the new §3.9 (line 947) ends with "CG18 line 4782"

That is a line of a text extraction, which a reader holding the paper cannot find. "Lemma 9.6 and proof, published pp. 416–418" already locates it; drop the line reference.

## N02 — The scope paragraph (line 1305) lists LocalGaloisDeformationRings §§1.6, 1.13, 2.8, 2.15–2.16 and 2.21 as owning the local conditions

§1.4 now takes the Taylor–Wiles condition at non-semisimple Frobenius from §2.33, so 2.33 could stand beside 2.16 there.

## N03 — Untouched text: extraction-line locators throughout the README

46 further lines carry locators of the form "CG18 line N", "CGH20 line N" or "KT17 lines N–M" (for example §3.5, line 888, and §2.1, line 561). The theorem and page beside each already suffice. This is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §3.9: B^tw(Q, ψ, m) from clause (i) alone | p=7, N=29, roots 2,4; p=5, N=11, roots 2,3 | 𝔽₇: T≡6, (N+1)²−T²≡4−36≡3=−(2−4)², α²−1=3. 𝔽₅: T≡0, 144≡4=−(2−3)², α²−1=3. All units | Holds |
| §3.9 identity (N+1)²−T² ≡ −(α−β)² | αβ≡N≡1 | 4−(α+β)² = 4αβ−(α+β)² = −(α−β)² | True |
| §3.9 "α_x ≢ ±1" | αβ≡1, α≠β | α=±1 ⇒ β=α⁻¹=α, contradiction | True |
| §3.9 degenerate roots; p=2 | roots (1,1), (−1,−1) | Gram 4−4=0 in both; excluded by α≠β. p=2: ±1 coincide, Φ-invariants step of §3.1 fails | Hypotheses α≠β, p>2 needed and present |
| §3.9 characteristic polynomial from clause (i) | n=2 in §2.1 formula | X² − `T_{x,1}`X + N(x)·`T_{x,2}`, `T_{x,2}`=1; Q=∅ so x∉S qualifies | Matches |
| §3.9 route: other ideals m′ above m^abs | m′ differs in T_x only | roots γ,γ⁻¹ of X²−T_xX+1 mod m′, γ+γ⁻¹≢α+α⁻¹ ⇒ γ≠α; no Galois type of m′ used | No Hecke-valued lift used |
| §3.9 against CG18 Lemma 9.6 proof | CG18 lines 4782–4874 | proof uses α_xβ_x≡N(x)≡1, α_x≠β_x, U_{x²} acts by 1 on the amalgam; r_m never appears | Source supports residual form |
| §3.9 "with (ii) this is §3.5" | r̄_m≅r̄ absolutely irreducible | (i)∧(ii)=B^gal(∅,ψ,m), §3.5's hypothesis | True |
| §3.9 Check 1 | §0.6 definition | "of Galois type … with r̄_m ≅ r̄⊗k(m)" is clause (i) verbatim | True by definition |
| §3.9 Check 3 | roots 1,1 | 2²−2²=0 | True |
| §1.4: D_x from LocalGaloisDeformationRings §2.33 | §2.33 hypotheses vs §1.4 | ℓ≠p, p>d=n≥2, q≡1, simple root α, ξ unramified at x; item 3 gives [u]↦θ(Art(u)); item 4 augmentation = unramified | All met |
| §1.4 Check Φ=diag(4,J₂(3)), 𝔽₇ | d=3 | det 4·9=36≡1; centralizer dim 1+2=3, h⁰(ad⁰)=2; unramified classes 2, +1 ⇒ dim L=3; difference 1 | True, agrees with §2.33(5) |
| §1.4 Check θ=1⇒η=1; rank one | n=3,p=5 | η^{n−1}=θ⁻¹=1, η of p-power order, 0<n−1<p ⇒ η=1; §2.33 assumes d≥2 | True |
| §1.6 bigness = ArithmeticGaloisRepresentations §7.14 | trivial H; p∣n; comparison with the ad⁰-only test | trivial H: H⁰(ad⁰)≠0, not big; p∣n: 1∈ad⁰ invariant; under (B2) and p∤n every nontrivial simple W⊂M_n lies in ad⁰, W=k·1 has tr(e)=1 | Same condition as CG18's use |
| §1.6 / §5.6 direction of coefficient change | r̄ over k, r̄_m over k(m)⊇k | only enlargement used; §7.14(2) gives it | Holds |
| §5.6: bigness excludes Speh | n=4, Speh(σ,2) at N(λ)≡1 | roots (a,a,b,b), every multiplicity ≥2 over any extension; §7.14(3) gives a simple eigenvalue in k | Contradiction as stated |
| Contract sentence on CompletedCohomologyPartII §6.8 | §6.8 items 1–3 | one exponent s; hyperspecial→parahoric restriction; Hecke away from S∪{x}; localization; Hecke at x excluded; quotient X_K of ALS | Accurate (form: C01) |
| LocalGaloisDeformationRings contract → §2.33 | items 1–5 | projectors e_ρ natural; θη^{d−1}=1, θ^{q−1}=η^{q−1}=1; quotient; augmentation; dim L−h⁰=1 | All stated |
| ArithmeticGaloisRepresentations contract → §7.14 | (B1)–(B3), (2), (3) | no p-power quotient; H⁰=H¹=0; detector on simple submodules of M_n(k), α∈k simple; enlargement; simple eigenvalue | All stated |
| Remaining gap big-image-rank-n-taylor-wiles | GlobalGaloisDeformations §5.13 at this head | §5.13 is rank two over ℚ and imaginary quadratic fields only | Gap not already provided |
| Downstream: GL2ModularityLiftingPartII §5.2 | its route, Needs and contract | cites §§3.5, 3.9; n=2, p odd; only clause (i) available there | §3.9 fits |
| §1.6 locators (seeded) | Prop 8.5; §8.4; §9.5 | PDF pp. 114, 109, 130 → printed 410, 405, 426 (article pp. 297–433) | Correct |
| §2.4 locators (seeded) | Conj. B(5); after Remark 9.5 | PDF 118–119 → 414–415; PDF 120 → 416; exponent k! as stated | Correct |
| §3.5 locators (seeded) | Lemma 9.6, Remarks 9.7–9.8 | PDF 120–123 → 416–419 | Correct |
| §5.6 locators (seeded) | Thm 5.16; B(4)(b); CGH20 Lemma 3.1 | PDF 87 → 383; PDF 118 → 414; CGH20 arXiv p. 5 | Correct |

- Source locators checked against the text: 10 in CG18 (Conjecture B, B(4)(b), B(5), Remark 9.5, Lemma 9.6 with proof, Remarks 9.7–9.8, Proposition 8.5, §8.4, Theorem 5.16, §9.5/Theorem 9.19) and 1 in CGH20 (proof of Lemma 3.1). The seeded targets in untouched, unaffected text (§§1.1, 1.3, 2.7, 3.2, 3.4, 3.6, 3.7, 4.2, 4.4, 5.4, 5.8) were not re-read.
- Cross-roadmap citations resolved at this head or on main: LocalGaloisDeformationRings §§2.16, 2.33; ArithmeticGaloisRepresentations §7.14; CompletedCohomologyPartII §6.8; GlobalGaloisDeformations §§5.13–5.14; ArithmeticLocallySymmetricSpaces ALS.3.14 (on main); GL2ModularityLiftingPartII §5.2 and its contract. No `gap:nonsemisimple-two-scalar-taylor-wiles` or `gap:cht-big-image` token remains; nine gap slugs remain, each with a named supplier.
- Record against the merge base: 6 layers, none removed or retitled; one heading added (§3.9); no item removed; no Lean change.
- Dependency check: `depcheck: 47 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on this head. `Suggested.lean` (unchanged, declares nothing, its docstring names each headline and the carrier it lacks) elaborates with exit 0 and no messages; there is no declaration to probe.
- Library declarations opened: none needed (no Lean change, no declaration).
- Overlap with open work: #4856 edits the same README for other gaps and conflicts textually; the description states that whichever merges later merges `main`.
- Downstream use (interface of §3.9 only; a review of the change): GL2ModularityLiftingPartII §5.2, 4 clauses: n=2 → §3.9; p odd → §3.9's p>2; residual clause (i) only → §3.9's hypothesis; degeneracy maps → ALS.3.14.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure and GlobalGaloisDeformations (scope against the changed passages). Big-subgroup condition: owner ArithmeticGaloisRepresentations §7.14, cited. Two-scalar Taylor–Wiles condition: owner LocalGaloisDeformationRings §§2.16, 2.33, cited. Rank-two degeneracy splitting: owner ArithmeticLocallySymmetricSpaces ALS.3.14, cited. The residual-clause comparison §3.9: owned here; GlobalGaloisDeformations §5.13 selects Taylor–Wiles sets and states no cohomological comparison.

Source independence: changed passages only; 5 passages (§3.9's statement, hypotheses paragraph, route and two Checks) compared with 1 source (CG18 Conjecture B(5), Lemma 9.6 and proof), none shared beyond forced formulas; the other changed passages are citations and contract sentences with no source counterpart. Largest share CG18; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap builds Calegari–Geraghty's conditional modularity lifting (CG18, 2018, Theorems 5.16 and 9.19) and feeds the Bloch–Kato argument of Calegari–Geraghty–Harris (CGH20, 2020). The new §3.9 is CG18 Lemma 9.6 in residual form, used by GL2ModularityLiftingPartII §5.2. Rests on the README's summary and consumers, and CG18 §9.

## Not verifiable

- Clozel–Harris–Taylor, Definition 2.5.1, which CG18 cites for "big": not among this roadmap's sources and not opened; §7.14 was compared with CG18's use of the term (Proposition 8.5, Theorem 5.16, §9.5) only.

## Source issues

- **Misprint** in CG18 at the proof of Lemma 9.6, p. 416: the source says the degeneracy Gram matrix has determinant T_x² − (1+N(x))²; it should be (1+N(x))² − T_x², its negative; affects nothing.
- **Misprint** in CG18 at the end of the proof of Lemma 9.6, p. 418: the source says the projectors are limits of plain n-th powers of U_x − β_x and U_x − α_x; it should be factorial exponents, as in Conjecture B(5), since plain powers need not converge; affects nothing.

## For the human reviewers

- none
