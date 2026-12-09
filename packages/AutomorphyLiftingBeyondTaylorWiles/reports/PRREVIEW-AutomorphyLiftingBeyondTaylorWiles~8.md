# Review of AutomorphyLiftingBeyondTaylorWiles (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `a0d9a08`. I checked the new §3.9 against CG18 Lemma 9.6 and its proof, which use the residual Frobenius eigenvalues only, so the statement without the Hecke-valued lift is supported. I also checked the two closed contracts against LocalGaloisDeformationRings §2.33 and ArithmeticGaloisRepresentations §7.14, the amended descent contract against CompletedCohomologyPartII §6.8, and the new consumer GL2ModularityLiftingPartII §5.2. All of them hold. There are no findings, one small correction and three format notes, none blocking, and nothing is left for a human to decide.

## C01 — The tame-place descent contract still asks CompletedCohomologyPartII for the whole construction, most of which its new §6.8 states

The contract (Exact supplier contracts, From CompletedCohomologyPartII, line 1341) keeps its original first sentence. That sentence asks for the fixed-exponent colimit at x∤p, the convergent spectral sequence with all stabilizers kept, naturality, and equivariance for Hecke operators away from x with localization. The appended sentence then says §6.8 states these, and that the contract "is for the rest". So the contract first asks for §6.8 and then takes the request back. §6.8 items 1–3 give `H^i_cts(U,M^j_{x,s}) ⇒ H^{i+j}(X_U,V)` at one exponent with stabilizers kept. They also give its naturality in `V` and under restriction from hyperspecial to parahoric level, and its equivariance and localization for the Hecke algebra away from `S ∪ {x}`. Item 2 explicitly leaves out the Hecke operators at x.

To make the contract minimal, state the requirement itself as the remainder:
- compatibility with the parahoric Hecke operator at x and its projector;
- coefficient maps between different exponents;
- the quotients by `K∞⁰` when the group at infinity is disconnected.

Cite §6.8 for everything else.

## N01 — The new locator of §3.9 (line 947) ends with "CG18 line 4782"

That is a line of a text extraction, which a reader holding the paper does not have. Lemma 9.6 and pp. 416–418 already locate it, so the line reference can be dropped.

## N02 — The scope paragraph (line 1305) names LocalGaloisDeformationRings §§1.6, 1.13, 2.8, 2.15–2.16 and 2.21 as owning the local conditions

§1.4 now takes the Taylor–Wiles condition at non-semisimple Frobenius from §2.33, so 2.33 could be added beside 2.16.

## N03 — Untouched text: extraction-line locators throughout the README

84 further locators read "CG18 line N", "CGH20 line N" or "KT17 lines N–M": for example §3.5 (line 888) and the reference entries (lines 1423–1425). These are lines of a text extraction, not numbers a reader can find, and the theorem and page beside each already suffice. This belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §3.9: B^tw(Q, ψ, m) from clause (i) of B^gal only | p=7, N(x)=29, roots 2,4; p=3, N(x)=7, roots ±i in 𝔽₉ | 𝔽₇: T≡6, Gram (N+1)²−T²≡3, α²−1≡3. 𝔽₉: T=0, Gram 64≡1, α²−1≡1. All units | Holds. CG18 Lemma 9.6 proof uses only residual eigenvalues |
| §3.9 degenerate roots | roots (1,1), (−1,−1); p=2 | Gram 2²−2²=0 and 2²−(−2)²=0, both excluded by α≠β; at p=2, ±1 coincide and the C₂-invariants step fails (§3.1 Check) | Hypotheses α≠β, p>2 needed |
| §3.9 "α_x ≢ ±1" | αβ≡N(x)≡1, α≠β | α=±1 gives β=α⁻¹=α, a contradiction | True |
| §3.9 "with (ii) this is §3.5" | r̄_m≅r̄ absolutely irreducible | (i)∧(ii) = B^gal(∅,ψ,m), which is §3.5's hypothesis | True |
| §3.9 route: other ideals m′ above m^abs | m′ differs only in T_x | Roots γ, γ⁻¹ with γ+γ⁻¹ ≢ α+α⁻¹, so γ ≠ α. U_{x²}−1 ≡ α²−1 on the m̃-part | No Hecke-valued lift used |
| §3.9 Check 1 (Serre-modular m) | §0.6 definition | Galois type for the §0.2 polynomial = clause (i); r̄_m ≅ r̄⊗k(m) | True by definition |
| §3.9 Checks 2–3 | recomputed | 2²−6² ≡ 3 ≡ −(2−4)², α²−1 ≡ 3 in 𝔽₇; roots 1,1: 4−4 = 0 | True |
| §1.4: D_x from LocalGaloisDeformationRings §2.33 | §2.33 hypotheses against D_x | d=n≥2, p>n, q=N(x)≡1, simple α, ξ=ε^{n(n−1)/2} unramified at x; §2.33(3) Δ-map = θ∘Art | All met |
| §1.4 Check Φ=diag(4,J₂(3)) over 𝔽₇ | d=3 | det 4·9 = 36 ≡ 1; centraliser dimension 3, h⁰(ad⁰)=2, dim L=3; same as §2.33's d=3 Check | True |
| §1.4 Check rank one; θ=1 ⇒ η=1 | n=1; n=3, p=5 | §2.33 needs d≥2; η^{n−1}=θ⁻¹=1 in a pro-p group with p∤n−1, so η=1 | True |
| §1.6 bigness = ArithmeticGaloisRepresentations §7.14 | trivial H⊂GL₂; nonsplit-Cartan normaliser, p=3,5,7 | Trivial: H⁰(ad⁰)=ad⁰≠0. Normaliser order 16, 48, 96, prime to p; big over 𝔽_{p²} not 𝔽_p; consumer only enlarges O | Holds |
| §1.6 dim L_x − h⁰ = 1 in general | §2.33(5), d=3 example | dim L=3, h⁰=2, difference 1 | True |
| §5.6: bigness excludes residual Speh | n=4, Speh(σ,2) | Residual roots (a,a,b,b) have no simple eigenvalue; §7.14(3) gives one | Holds |
| Contract sentence on CompletedCohomologyPartII §6.8 | §6.8 items 1–3 | Spectral sequence, one exponent, hyperspecial→parahoric, Hecke away from S∪{x}, localization; Hecke at x excluded | Accurate (form: C01) |
| LocalGaloisDeformationRings contract → §2.33 | §2.33 items 1–5 | Projectors, θη^{n−1}=1, θ^{q−1}=η^{q−1}=1, quotient, augmentation, dim L−h⁰=1 | All stated |
| ArithmeticGaloisRepresentations contract → §7.14 | §7.14 (B1)–(B3), (2), (3) | Detector for simple roots in k; enlargement (2); simple eigenvalue (3) | All stated |
| Downstream: GL2ModularityLiftingPartII §5.2 uses §3.9 | its Needs and contract at this head | Cites §§3.5, 3.9; n=2, p≥3; merge order 290 > 289 | Holds |
| §0.6 locator (seeded) | CG18 Thm 5.16(8)(b); §9.5 | PDF pp. 87–88 and 129 → printed 383–384 and 425 (journal pp. 297–433) | Correct |
| §2.4 locator (seeded) | Conj. B(5); after Remark 9.5 | PDF 118–120 → 414–416; Q̃_x(V_x)^{k!} as stated | Correct |
| §3.1 locator (seeded) | proof of Lemma 9.6: Γ¹, Φ, Hochschild–Serre | PDF 121 → 417 | Correct |
| §5.4 locator (seeded) | §9.5 setup, Theorem 9.19 | PDF 128–132 → 424–428; §9.5 assumes r̄(G_{F(ζ_p)}) big and r̄_m ≅ r̄ | Correct |
| §5.7 locator (seeded) | Thm 5.16(8a)–(8b); §9.5 | → 383–384 and 425 | Correct |
| §3.9 locator | Lemma 9.6 and proof | PDF 120–122 → 416–418 | Correct |

- Source locators checked against the text: 9 in CG18 (Conjecture B, B(5), Remark 9.5, Lemma 9.6 and proof, Theorem 5.16(4) and (8), §9.5 setup, Theorem 9.19). The pagination was confirmed as 137 PDF pages = pp. 297–433. The other seeded targets (§§0.5, 1.1–1.3, 1.7, 1.8, 2.6, 2.8, 4.1, 4.4) lie in untouched, unaffected text and were not re-checked.
- Cross-roadmap citations resolved at this head:
  - LocalGaloisDeformationRings §§2.16, 2.33;
  - ArithmeticGaloisRepresentations §7.14 (with §§7.7, 7.9);
  - CompletedCohomologyPartII §§6.2, 6.8;
  - ArithmeticLocallySymmetricSpaces ALS.3.14;
  - GL2ModularityLiftingPartII §5.2 and its contract.

  No remaining `gap:nonsemisimple-two-scalar-taylor-wiles` or `gap:cht-big-image` token.
- Record against the merge base: 6 layers, none removed or retitled; one heading added (§3.9); no Lean change.
- Dependency check: `depcheck: 48 roadmaps, 192 edges, 0 problem(s)`. Suppliers sit at merge-order positions 63, 94 and 191; the consumer GL2ModularityLiftingPartII is at 290, after this roadmap at 289.
- Automatic checks: all pass on this head except the outside-folder check, set aside below. `Suggested.lean` (unchanged; it declares nothing) elaborates with exit 0 and no messages.
- Overlap: open pull request #4856 edits the same README, closing different gaps (ALS.6.5). Its Layer 2 dependency line conflicts textually only, and the description states that whichever merges later merges `main`.
- Library declarations opened: none needed (no Lean change, no declaration).
- Downstream use (interface of §3.9 only; this is a review of the change): GL2ModularityLiftingPartII §5.2, 4 clauses:
  - n=2 → §3.9;
  - p≥3 → §3.9's p>2;
  - residual clause (i) only → §3.9's hypothesis;
  - degeneracy maps → ALS.3.14.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure and GlobalGaloisDeformations. Objects the change touches:
- the big-subgroup condition: owner ArithmeticGaloisRepresentations §7.14, cited; no other definition on main;
- the two-scalar Taylor–Wiles condition: owner LocalGaloisDeformationRings §§2.16 and 2.33, cited;
- the rank-two degeneracy splitting: owner ArithmeticLocallySymmetricSpaces ALS.3.14, cited;
- the residual-clause level comparison §3.9: owned here. PotentialAutomorphyInfrastructure's selected-root levels are for GLₙ over CM fields, a different statement.

Source independence: changed passages only. 5 passages were compared with 1 source: §3.9's statement, its hypotheses paragraph, its route and two Checks, against CG18 Conjecture B(5) and Lemma 9.6 with its proof. Nothing is shared beyond forced formulas. The other changed passages are citations and contract sentences with no source counterpart. Largest share: CG18, 72 of 84 locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: this builds Calegari–Geraghty's conditional modularity lifting (CG18, 2018, Theorems 5.16 and 9.19). §§3.7 and 5.5 feed the adjoint Bloch–Kato argument of Calegari–Geraghty–Harris (CGH20 Theorem 1.2). The new §3.9 is CG18 Lemma 9.6 in residual form, used by GL2ModularityLiftingPartII §5.2. Sources: the README's summary and Downstream consumers, and CG18 §9.

## Not verifiable

- Clozel–Harris–Taylor, Definition 2.5.1, which CG18 Theorem 5.16(4) cites for "big": not in the roadmap's sources and not opened. §7.14 was compared with CG18's use of the term (Theorem 5.16(4), §9.5) only.

Automatic checks set aside as false positives: the check for edits outside the roadmap folder, run without the list of this pull request's own folders, flagged the 30 sibling roadmap READMEs that this pull request revises by design.

## Source issues

- **Misprint** in CG18 at the proof of Lemma 9.6, p. 416: the source gives the determinant of the degeneracy Gram matrix as T_x² − (1+N(x))². It should be (1+N(x))² − T_x², its negative. Affects nothing.
- **Misprint** in CG18 at the end of the proof of Lemma 9.6, p. 418: the source takes limits of plain n-th powers of U_x − β_x and U_x − α_x as projectors. It should use factorial exponents n!, as Conjecture B(5) does, since powers of a unit need not converge. Affects nothing.

## For the human reviewers

- none
