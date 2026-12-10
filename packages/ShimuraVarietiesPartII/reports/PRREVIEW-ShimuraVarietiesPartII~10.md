# Review of ShimuraVarietiesPartII (pull request #4856 at c55486b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 44 lines changed since `1d53fcf`. The earlier small correction is repaired: the three passages on the conjugation quotient now describe the pinned Tau Ceti as it is. The other changed lines come with `main`: three declared gaps are now citations of ShimuraData §§4.10–4.11 and GlobalShtukasAndFunctionFieldLanglands §6.6, which exist and state what is used, and §5.2 gains a sign normalization of the second symplectic form, which is correct and whose Check computes as stated. Accepted with one small correction (the 18 gaps still declared) and one format note (carried), neither blocking; nothing is left for a human to decide.

## C01 — Eighteen supplier statements are still declared as gaps rather than stated in their suppliers

A reader of the supplier contracts meets 18 paragraphs of the form "What X must provide (gap:…)", from `gap:local-models` to `gap:rg3-r-smooth-central-quotient`, for statements that no roadmap states; each section that cites one rests on a statement with no owner. All 18 are already on `main` (this pull request introduces none and closes one, and three more were closed on `main` by ShimuraData §§4.10–4.11 and GlobalShtukasAndFunctionFieldLanglands §6.6), so this does not block. The repair is the one those four received: state each as a new section at the end of the named layer of its supplier (ShimuraData Layer 4, ReductiveGroupsPartIII Layer 2 and §5.3a, ReductiveGroupsPartII §RG2.3, HeckeStacksAndLocalShtukas §HS2, CrystallineCohomology §CR.7, ShimuraCompactifications Layer 7, GeometricSatakeAndFusionPartII, ArithmeticGaloisRepresentations Layer 6, AlgebraicModuliForArithmeticGeometry Layer 4, ShimuraVarieties §7.0i) and cite it, or state it here where it is special to this roadmap.

## N01 — The supplier contracts give line numbers of library files at a revision that is no longer the pin

Carried from the previous review, unchanged at this head: "From Tau Ceti" (line 1326) says its line numbers refer to the earlier revision `2fd255d`, and "From Mathlib" (line 1322) is dated "At 1b1ccf4b…", which is not the pinned Mathlib. The numbers drift with every pin (`ComoduleAlgebra.coinvariants` is at 178, not 136, at the pin). The declaration name and file alone would not; the sentence this revision added to the paragraph already cites that way.

## Previous findings

- The previous review had no finding.
- C01 of the previous review — repaired: "The pin registers conjugation as a comodule algebra (`TauCeti.HopfAlgebra.conjugationComoduleAlgebra` …) … and defines the affine conjugation quotient"; Scope and the module docstring agree.
- N01 of the previous review — not repaired: "At the Tau Ceti pin (line numbers refer to the earlier revision `2fd255d`)"; written again as N01.

## Verified sound

| Statement | Instances tried | Roadmap side | Source / computed side | Result |
|---|---|---|---|---|
| §5.2, conjugation formula for the definite forms (changed) | GL₂, Ψ(x,y)=x₁y₂−x₂y₁, h(i)(x₁,x₂)=(−x₂,x₁), x=y=e₁; g=diag(2,1), diag(−1,1) | Ψ(x,(ghg⁻¹)(i)y)=c(g)Ψ(g⁻¹x,h(i)g⁻¹y) | g=diag(2,1): left 1/2, right 2·(1/4)=1/2. g=diag(−1,1): left −1, right (−1)·1=−1 | agrees; sign flips with c(g), common to both factors |
| §5.2, new Check on the sign of Ψ₂ (changed) | G₁=G₂=GL₂, Ψ₂=−Ψ₁, point (h,h) | Ψ₁(x,h(i)x)=x₁²+x₂²; unsigned sum x₁²+x₂²−x₃²−x₄², indefinite | Ψ₁(x,(−x₂,x₁))=x₁·x₁−x₂·(−x₂)=x₁²+x₂²; with −Ψ₁ on V₂: −x₃²−x₄²; signature (2,2) | agrees |
| §5.2, "changes neither GSp(V₂), S₂^± nor c₂" | Ψ₂→−Ψ₂, g∈GL₂ | group, both-sign Siegel space and multiplier unchanged | (−Ψ)(gx,gy)=det g·(−Ψ)(x,y): same group, same c=det; S^± is the union of both signs | agrees with ShimuraData §4.10(d) |
| §§2.3–2.5, 5.2, 5.3: ShimuraData §4.10 for the multiplier sequences | GSp₂g; GL₂×GL₂ with common determinant | 1→Z^c→Z_G→G_m→1; centre of common-multiplier group an extension of G_m by ∏Z^c | GSp₂g: 1→μ₂→G_m→G_m→1 by t↦t². GL₂×GL₂: centre {(a,b): a²=b²}, kernel of (a,b)↦a² is μ₂×μ₂ | agrees with §4.10(b)–(d) and its Checks |
| §§5.2, 5.3, 5.6: ShimuraData §4.11 for the matched fibre product | G=G₂=GL₂, α=id; G=G₂=Res_{K/ℚ}G_m | Z^c_(G₃)≅Z^c_(G₂)×Z^c_G when both are tori; G₃^der≅G^der | GL₂: fibre product {(g,λg): λ²=1}, G₃ diagonal, Z^c_(G₃)=μ₂ of order 2≠4, torus hypothesis fails as stated; CM torus: K¹×K¹ | agrees; README §5.3 uses it only with Z^c tori |
| §7.4: GlobalShtukasAndFunctionFieldLanglands §6.6 for semisimple companions | constant rank-one sheaf on A¹/F₅ with Frobenius 3, ℓ′=3; L=1⊕(−1)^deg | companion for every ℓ′≠p under algebraic, p-plain hypothesis | v₃(3)=1, not a unit: no 3-adic character, hypothesis fails as it should; P_x=(T−1)(T−(−1)^d), rational coefficients | agrees with §6.6 and its Checks |
| §2.4 (sample), locators | KPZ at the locator | Proposition 7.2.16, Lemmas 7.2.13–7.2.14, pp.81–83; torsion-free coinvariants not promised in exceptional type A | KPZ line 3592: 7.2.16 on p.81, proof ends p.83 (line 3665), excepts torsion-freeness in case (2); 7.2.13, 7.2.14 on p.81 | agrees |
| §2.5 (sample), locators | KPZ at the locator | Proposition 7.2.19, pp.83–84; p>2; 2-group; (D); splitting; R-smooth centre; Z^c quasi-tame; self-dual very good | KPZ line 3669, p.83, conditions (1)–(4) and the torsion-free addendum; proof continues on p.84 | agrees |
| §5.6 (sample), locator | KZ at the locator | Proposition 4.4.10, p.45; two exact sequences with C_i=ker(G₃→G_i) | KZ line 1973, p.45; proof uses projection tensors and exactness after ⊗ℚ_ℓ | agrees |
| §7.4 (sample), locator | KZ at the locator | Proposition 5.3.5 and proof, p.54; companions on curves, Chebotarev, descent through KR order | KZ line 2392, p.54; proof lines 2395–2425 | agrees |
| "From Tau Ceti", new sentence (C01 repair) | pin `f98bd9c` | comodule algebra, invariants = class functions, quotient and quotient map declared; no finite generation for general reductive groups; no classification of points | `conjugationComoduleAlgebra`, `conjugationInvariants`, `conjugationInvariants_eq_classFunctions` in Hopf/Conjugation/Coaction.lean; `conjugationQuotient`, `conjugationQuotientMap` in Quotient/Conjugation.lean, whose header says the classification is not proved; finiteness only for GL_n | agrees |

The rows for statements the change does not touch stand as in the previous review, of `1d53fcf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | ShimuraData §4.10 | yes, on `main` and at this head | yes | sequences (b), (c) for any Hodge-type datum |
| §2.3 | ShimuraData Layer 4 (hodge-cover-refinement, fundamental-invariant-form) | layer yes | no: declared gaps | inherited from `main`; C01 |
| §2.3 | ReductiveGroupsPartII §RG2.1 | yes, Layer RG2.1 | yes | valued root data, apartments and the building of G |
| §2.3 | ReductiveGroupsPartII §RG2.3 | yes, Layer RG2.3 | yes | parahoric and stabilizer schemes (RG2.3.3–RG2.3.5) |
| §2.3 | ReductiveGroupsPartIII Layer 2 (rg3-r-smooth-tori, rg3-r-smooth-abelian-type) | layer yes | no: declared gaps | inherited; C01 |
| §2.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §3.13 | yes | yes | very-good chain under (NE), p>2, R-smooth centralizer, p∤\|π₁(G^der)\| |
| §2.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §3.16 | yes | yes | perfect-pairing form: L, L∨ and L⊕L∨ very good, selfdual |
| §2.3 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | Zarhin's trick: (A×A^∨)⁴ principally polarized |
| §2.4 | ShimuraData §4.10 | yes | yes | as §2.3 |
| §2.4 | ShimuraData Layer 4 (hodge-cover-refinement, fundamental-invariant-form) | layer yes | no: declared gaps | inherited; C01 |
| §2.4 | ReductiveGroupsPartII §RG2.1 | yes | yes | as §2.3 |
| §2.4 | ReductiveGroupsPartII §RG2.3 | yes | yes | as §2.3 |
| §2.4 | ReductiveGroupsPartIII Layer 2 (rg3-r-smooth-tori, rg3-r-smooth-abelian-type) | layer yes | no: declared gaps | inherited; C01 |
| §2.4 | ReductiveGroupsPartIII §5.3a (rg3-stabilizer-closed-immersion) | yes | no: declared gap | §5.3a has the equality of fixers only; inherited; C01 |
| §2.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§3.14–3.15 and 3.17 | yes | yes | Dᴴ PEL representations, type-A and Dᴴ central enlargements with selfdual very-good chains |
| §2.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §3.16 | yes | yes | as §2.3 |
| §2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | as §2.3 |
| §2.5 | ShimuraData §4.10 | yes | yes | (d): common-multiplier product, centre an extension of G_m by ∏Z^κ |
| §2.5 | ReductiveGroupsPartII §RG2.1 | yes | yes | as §2.3 |
| §2.5 | ReductiveGroupsPartII §RG2.3 | yes | yes | as §2.3 |
| §2.5 | ReductiveGroupsPartIII Layer 2 (rg3-r-smooth-tori, rg3-r-smooth-abelian-type) | layer yes | no: declared gaps | inherited; C01 |
| §2.5 | ReductiveGroupsPartIII §5.3a (rg3-stabilizer-closed-immersion) | yes | no: declared gap | inherited; C01 |
| §5.2 | ShimuraData §4.10 | yes | yes | (d) also gives the sign replacement the construction cites |
| §5.2 | ShimuraData §4.11 | yes | yes | (a): G₃ connected reductive, G₃^der≅G^der |
| §5.2 | ReductiveGroupsPartII §RG2.1 | yes | yes | buildings, for the points of the three groups |
| §5.3 | ShimuraData §4.10 | yes | yes | (c) for (G₃,X₃), no simplicity hypothesis |
| §5.3 | ShimuraData §4.11 | yes | yes | (b), under the torus hypothesis, which §§2.1 and 2.6 supply |
| §5.3 | BunGAndNewtonStrata §1.28 | yes | yes | ordinary classes correspond under a derived isogeny |
| §5.3 | ReductiveGroupsPartII §RG2.3 | yes | yes | very-special criterion (RG2.3.4) for the connected fixer |
| §5.3 | ReductiveGroupsPartIII Layer 2 (rg3-r-smooth-tori, rg3-r-smooth-abelian-type) | layer yes | no: declared gaps | inherited; C01 |
| §5.3 | GeometricSatakeAndFusionPartII §7.7 | yes | yes | good embedding: p>2, acceptable, p∤\|π₁(G^der)\|, R-smooth centralizer, all checked in the sketch |
| §5.3 | GeometricSatakeAndFusionPartII §2.8 | yes | yes | trace form on V^r nondegenerate alternating, common multiplier |
| §5.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §2.1 | yes | yes | acceptable groups; good integral Hodge embeddings |
| §5.6 | ShimuraData §4.11 | yes | yes | (a): surjective projections with central kernels |
| §5.6 | ReductiveGroupsPartII §RG2.1 | yes | yes | as §5.2 |
| §7.4 | GlobalShtukasAndFunctionFieldLanglands §§6.1–6.2 and 6.6 | yes | yes | §6.6 covers open curves and semisimple sheaves under the hypothesis §7.3 verifies |
| §7.4 | ArithmeticGaloisRepresentations §§5.1, 5.13 | yes | yes | Frobenius density; its function-field form on an open of a curve |
| §7.4 | ReductiveGroupsPartIII §§0.6 and 1.3 | yes | yes | Conj(ρ) finite for a closed immersion; algebraicity over a rational invariant |
| Layer 2 Dependencies | ShimuraVarieties §P.1 | yes | yes | pure Shimura data |
| Layer 2 Dependencies | ShimuraData §4.10; Layer 4 (two gaps) | yes | §4.10 yes; gaps no | as §§2.3–2.5 |
| Layer 2 Dependencies | ReductiveGroupsPartII §§RG2.1, RG2.3 | yes | yes | as §2.3 |
| Layer 2 Dependencies | ReductiveGroupsPartIII Layer 2, §5.3a (three gaps) | yes | no: declared gaps | inherited; C01 |
| Layer 2 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§3.13–3.17 | yes | yes | as §§2.3–2.4 |
| Layer 2 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | as §2.3 |
| Layer 5 Dependencies | ShimuraData §§4.10, 4.11; Layer 1 | yes | yes | as §§5.2–5.6; Layer 1 is Mumford–Tate groups |
| Layer 5 Dependencies | ReductiveGroupsPartII §§RG2.1, RG2.3 | yes | yes; RG2.3 (fixer-stable-lattices) no: declared gap | gap inherited; C01 |
| Layer 5 Dependencies | ReductiveGroupsPartIII Layer 2 (two gaps) | layer yes | no: declared gaps | inherited; C01 |
| Layer 5 Dependencies | HeckeStacksAndLocalShtukas §HS2 (integral-local-shimura) | layer yes | no: declared gap | inherited; C01 |
| Layer 5 Dependencies | GeometricSatakeAndFusionPartII §§2.8, 7.7; §§3.1 and 7.6 (local-models) | yes | §§2.8, 7.7 yes; gap no | gap inherited; C01 |
| Layer 5 Dependencies | BunGAndNewtonStrata §§1.28, 1.29 | yes | yes | ordinary classes; integral conjugacy of an ordinary element |
| Layer 5 Dependencies | PELModuli §§M4.5–M4.6, M6.1–M6.4 | yes | yes | normalized models; level and Hecke maps; moduli stacks |
| Layer 5 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | Zarhin's trick |
| Layer 5 Dependencies | AbelianSchemesAndArithmeticModuli §§A4.1, A4.3, A4.8, A4.9 | yes | yes | Tate module, de Rham H¹, polarized lifts, Serre–Tate with structures |
| Layer 5 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§2.1, 2.10–2.11, 6.4–6.5 | yes | yes | very good embeddings; adapted ordinary lift with centralizer action |
| Layer 5 Dependencies | AutomorphicBundles §§3.4–3.8 | yes | yes | Betti, étale, de Rham coefficients and comparisons |
| Layer 5 Dependencies | ShimuraVarieties §5.6 | yes | yes | potential good reduction of CM abelian varieties |
| Layer 5 Dependencies | ShimuraCompactifications Layer 7 (component-specialization) | layer yes | no: declared gap | inherited; C01 |
| Layer 5 Dependencies | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | Néron–Ogg–Shafarevich; isogeny invariance of good reduction |
| Layer 5 Dependencies | DiamondsAndVStacksPartII §D10.11 | yes | yes | flat normal formal schemes determined by their v-sheaves |
| Layer 7 Dependencies | ShimuraData Layer 4 | yes | yes | types of data, as cited by §7.1 |
| Layer 7 Dependencies | AutomorphicBundles §§3.4–3.8 | yes | yes | as Layer 5 |
| Layer 7 Dependencies | ArithmeticGaloisRepresentations §§1.11, 5.1, 5.13 | yes | yes | lattice uniqueness; Frobenius density, function fields |
| Layer 7 Dependencies | AbelianSchemesAndArithmeticModuli §§A6.21, A4.1 | yes | yes | Frobenius semisimplicity; Tate module |
| Layer 7 Dependencies | ReductiveGroupsPartII §RG2.1 | yes | yes | as §2.3 |
| Layer 7 Dependencies | MotivesAndAlgebraicCycles §6.3 | yes | yes | generation, functoriality and finite type |
| Layer 7 Dependencies | GlobalShtukasAndFunctionFieldLanglands §§6.1–6.2 and 6.6 | yes | yes | as §7.4 |
| Layer 7 Dependencies | ReductiveGroupsPartIII §§0.5, 0.6, 1.2, 1.3 | yes | yes | characters separate semisimple classes; rational descent; as §7.4 |

- Source locators checked against the text: 7 (KPZ Proposition 7.2.16, Lemmas 7.2.13–7.2.14, Proposition 7.2.19, Lemma 7.2.5; KZ Propositions 4.4.10 and 5.3.5, §4.3.7–Lemma 4.3.8), with printed pages read from the running heads.
- Library declarations opened at the pin: 5 in Tau Ceti (the conjugation comodule algebra, its invariants and their identification, the quotient and its map).
- Cross-roadmap citations resolved: ShimuraData §§4.10, 4.11 and GlobalShtukasAndFunctionFieldLanglands §§6.1, 6.2, 6.6, at this head, where both folders' READMEs are those of `main`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so there is no signature to check and no one-tactic probe to run.
- Dependency check: `depcheck: 32 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Change against `main`: 21 lines of this folder (the §3.9 citations, the ownership sentence and the three conjugation passages); no heading, layer or Lean declaration removed. Every other change of the pull request lies in its own 37 further folders.
- Description against this head: its paragraph on this folder (docstring, Scope and Tau Ceti contract on the conjugation comodule algebra and quotient; no theorem stated; ArithmeticGaloisRepresentations §1.11 still the supplier), "README files (38) and four Lean files", ReductiveGroupsPartIII §3.9 in the table of new units, and the sentence that this pull request and the gap closures on `main` change different lines of this README all agree with the head.
- Seeded sample: the targets falling in changed passages are §§2.4, 2.5, 5.6 and 7.4 (rows above); the other eleven lie in untouched text.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, ReductiveGroupsPartIII; nothing shared in the changed passages: the multiplier sequences and matched fibre products are owned by ShimuraData §§4.10–4.11, semisimple companions by GlobalShtukasAndFunctionFieldLanglands §6.6, and all are cited here. No other open pull request changes this roadmap; the two ids this pull request shares with other adders are in other folders.

Source independence: changed passages only; 3 passages (the sign normalization of §5.2, the §4.10 clause and the §4.11 clause of the ShimuraData contract) compared with 2 sources (KZ §4.3.7–Lemma 4.3.8, KPZ §7.2.4–Lemma 7.2.5), none shared beyond the formulas of the exact sequences; largest share KZ, 69 of 224 locators; contents not compared, no layer added, removed or reordered.

Research link: §4.13 is the Tate comparison of Kisin–Madapusi Pera–Shin (HT Corollary 2.1.9, 2021), whose stable centralizers ReductiveGroupsPartIII §3.9 supplies; it feeds the ℓ-independence theorem of Kisin–Zhou (KZ Theorem 5.1.4, 2024), §7.6 here. Rests on the README Summary and HT §2.1.

## Not verifiable

- none: every changed or affected passage was read against the sources at their locators, the library at the pin and the suppliers at this head.

## Source issues

- **Gap** in KZ at §4.3.7, p.40: the source says the pair of Hodge embeddings induces a Hodge embedding of the matched datum on the direct sum with the summed form; it should first replace one form by its negative when the two definite forms have opposite signs at the chosen point; affects nothing.

## For the human reviewers

- none
