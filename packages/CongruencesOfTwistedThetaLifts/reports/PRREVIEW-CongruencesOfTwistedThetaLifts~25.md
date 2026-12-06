# Review of CongruencesOfTwistedThetaLifts (pull request #3533 at 67bfd4d)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 274 changed lines since `c5393aa`. Checked: the new definitions of conjugate self-duality (1.2 (1), semisimple with `R^c ≅ R^∨ ⊗ χ^{t*}`) and of lift trace (1.3 (3), an isomorphism), with their criteria on traces and proof routes; the tame exponent of 1.2 (3), now read through GaloisRepresentationsOfUnitaryEigenforms §8.4; the new paragraphs of 3.1, 4.3 and 6.5; the shortened 8.1 (a) and the routes of 8.1 and 8.3; and every new citation, at this head or on main. These hold, the uses of lift trace are all on semisimple representations, and no layer or lettered item of the merge base is lost. There are no findings: two small corrections (a sentence of 3.1 leaves out the exponent `e = 0`, which the route uses; the description no longer matches the head) and one format note. For the humans, only the scope question noted in earlier reviews remains, and this change leaves it as it was.

## C01 — The new paragraph of 3.1 says the character cocycles are used only with `e ≠ 0`, but 4.4 (b) and 6.5 use them with `e = 0` as well

A reader who checks the paragraph against 3.7 will find that the trivial character is among the characters whose cocycle modules need a triangle cost. The paragraph of 3.1 (line 864) says that "in their use (4.4 (b), 6.5) the coefficients are the Tate twists `(O/ℓ^ν)(−e)`, `e ≠ 0`". However, 3.7 (7) asks for a triangle cost "for each `e`", with `ξ_0 = 1` (3.7 (1)). 6.5 gets that cost from 4.4 (b), which is stated for every `e < t′` (line 1220), and for `e = 0` it uses the module `Sha_0(O, ν)` of 6.1 (a). For `e = 0` every coboundary is `0`, so the rest of the paragraph is unaffected. Suggested text: "the coefficients are the Tate twists `(O/ℓ^ν)(−e)`, `0 ≤ e < t′`; for `e = 0` there are no coboundaries, and for `e ≠ 0` the coboundaries vanish at the tame generators …".

## C02 — The description says only CrystallineRepresentationsAndKisinModules has moved its identifications and that its Layer 7 keeps its numbers. At this head, this roadmap has moved two identifications and that Layer 7 is gone

The description says "That step is done for one roadmap, CrystallineRepresentationsAndKisinModules". This roadmap has taken the same step for two notions, which the description does not mention. 1.2 (1) now defines conjugate self-duality by semisimplicity and `R^c ≅ R^∨ ⊗ χ^{t*}`, and 1.3 (3) defines lift trace as an isomorphism. In both, the trace form of the formal proof becomes a criterion to prove. 8.1 (a) now keeps only the rewriting `χ^{t*} = cyc^{1−t′}` and a pointer to that criterion. The description also says that Layer 7 of CrystallineRepresentationsAndKisinModules "keep[s] their numbers and statements" and that "the numbers of Layer 7 stay valid". At this head, that README ends at Layer 6, and the family index says it has no comparison layer. This roadmap already cites that roadmap's §§3.1, 3.5 and §4.2 (c) instead of its former §7.2, so nothing here needs to change. Suggested addition to the description: "CongruencesOfTwistedThetaLifts: 1.2 (1) and 1.3 (3) define conjugate self-duality and lift trace as the standard isomorphisms, with the trace forms as criteria proved there; 8.1 (a) refers to the criterion of 1.2 (1)". The sentences about Layer 7 should also say what the head does.

## N01 — In 1.2 (3), line 350, "the form, with the sign `s(z)/z`" uses the wrong word: "with the quotient `s(z)/z` (not its inverse)" would say what is meant.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2 (1) definition | rank 1, `R = χ^a`, `t′ = 2k + 1` | `R^c = χ^a`; `R^∨ ⊗ χ^{t*} = χ^{2k−a}`; equal iff `a = k` (χ of infinite order) | definition separates `a` | none |
| 1.2 (1), degenerate cases | `n = 0`; `R = 1`, `t′ = 0` | rank 0: both sides zero; `t* = 0`, `1^c = 1 = 1^∨` | holds; Check's empty sum agrees | none |
| 1.2 (1) criterion, ⇒ | `R = 1 ⊕ χ`, `t′ = 2` | span = diagonals, Gram matrix of `tr(XY)` on `E₁₁, E₂₂` is `I`; `1 + χ(g) = χ(g)(1 + χ(g)⁻¹)` | true | none |
| 1.2 (1) criterion, ⇐, negative control | non-split extension of χ by 1, `t′ = 2` | traces `1 + χ` satisfy the relation; span upper triangular; `tr(E₁₂X) = 0` for all `X` | excluded by the trace-form clause (8.1 Check) | none |
| 1.2 Check, `cyc` variant | `t′ = 1`, `t′ = 2` | `t′ = 1`: exponents `{0}` on both sides; `t′ = 2`: `{0, 1}` against `{−1, −2}` | holds for 1, fails for 2, as claimed | none |
| 1.2 (3) tame exponent via `κ_A` | `π′ = uπ`, `z′ = u^{1/(Q−1)}z`, `s ∈ I_A` | `s(z′)/z′ = s(z)/z`: inertia fixes `u^{1/(Q−1)}`, `Q − 1` prime to `p` | agrees with the presentation of GaloisRepresentationsOfUnitaryEigenforms §8.4 and main's existential form | none |
| 1.3 (3) criterion, negative control | `R` of rank 0, `t′ = 2`, `u` non-split extension of χ by 1 | `tr u = 1 + χ = tr(1 ⊕ χ)`, `u ≇ 1 ⊕ χ` | criterion needs `u` semisimple, as stated | none |
| 1.3 (3) criterion, positive | `u = (R ⊗ ψ) ⊕ 1 ⊕ χ`, `R` irreducible of rank `r′` | `tr u(1) = r′ + 2`; both semisimple, equal characters ⇒ isomorphic (Tau Ceti declaration, `CharZero`) | true | none |
| 1.3 (3), every use | 1.3 (4), 6.5, 6.6 (b), 6.7 (a), 8.3 | `u`: of a type (semisimple by 1.2 (1)) or attached ⊗ `χ_O` (§2.1 (f), (d)); `R` a main summand | criterion applies in each | none |
| 3.1 new paragraph | coboundary `(χ^e(g) − 1)m` at `τ_j`, at `φ_j ∈ G_ν`; `e = 0` | `χ(τ_j) = 1`; `χ^e(φ_j) ≡ 1 mod ℓ^ν`; for `e = 0` every coboundary is `0` | true for `e ≠ 0`; `e = 0` also used | C01 |
| 4.3 new sentence | PotentialAutomorphyInfrastructurePartII §4.1; `r_V = t_V = 1` | §4.1 assumes `r̄|G_F` absolutely irreducible; `(R ⊗ ψ) ⊕ 1` has an invariant line, so its reductions are reducible | true (`r_V`, `t_V` odd, so ≥ 1) | none |
| 4.4, new need CrystallineRepresentationsAndKisinModules §4.2 (c) | `T = O(−e) = cyc^{−e}`; `s` with `cyc(s) = 1`; `e = 0` | there χ is `cyc`, `a = e`; `ρ(s) = 1`; for `e = 0`, `(s, 0)` a Weil pair means `s` in inertia | statement as cited | none |
| 6.5 new: `χ^e ≡ χ^{e′} mod ℓ` | `ℓ = 3`, `t′ = 3`, `(e, e′) = (0, 2)`; `ℓ = 2` | `x² ≡ 1 mod 3` on `ℤ₃^×`; `x ≡ 1 mod 2` on `ℤ₂^×` | true; `ℓ ≤ t′` gives `e′ = ℓ − 1 < t′` | none |
| 6.5 new: the suppliers' hypotheses | IntegralHeckeAndGaloisDeterminants §1.4, Layer 6; BellaicheChenevier2009 §1.5 | "split multiplicity-free residual law"; `ρ : G → GL₂(K)` with two characters; BellaicheChenevier2009 Prop. 1.5.1 residually multiplicity free, Thm 1.5.5 bound by `Ext¹` | supported | none |
| 8.1 (a) | `t′ = 1, 2, 3` | `χ^{t*} = cyc^0, cyc^{−1}, cyc^{−2}`, that is `cyc^{1−t′}` | true by unfolding | none |
| 8.1 (b) route | `φ(v₂) = ⟨·, v₂⟩` | `⟨v₁, R(g^c)v₂⟩ = χ(g)^{t*}⟨R(g)⁻¹v₁, v₂⟩ = ((R^∨ ⊗ χ^{t*})(g)φ(v₂))(v₁)` | `φ` intertwines `R^c` and `R^∨ ⊗ χ^{t*}` | none |
| 8.1 Check | `[[1, a], [0, x]]`, `[[1, b], [0, y]]` | upper-right entries of the products `b + ay` and `a + bx`; they commute iff `a(y − 1) = b(x − 1)` | as stated | none |
| 8.3 route (b) | main summands `R`, `R′` | `ψ·tr R + Σχ^e = ψ·tr R′ + Σχ^e` ⇒ `tr R = tr R′`; both semisimple ⇒ `R ≅ R′` | true | none |
| 8.4 route, new citations | potentially crystalline lattice at `D_v` | CrystallineRepresentationsAndKisinModules §3.1 (b): scalar extension preserves and reflects; §3.5 (e): near-`1` admissibility ⇔ potentially crystalline; §3.5 (f): through `j` | supports the step | none |
| Conventions: attachment is semisimplicity | characteristic 0 against `p` | GaloisRepresentationsOfUnitaryEigenforms §2.1 (f) over any field, (g) in characteristic 0; trivial rank-`p` representation in characteristic `p` has `tr 1 = 0` (§10.1 (c)) | true in characteristic 0, as stated | none |
| Tau Ceti contract | `Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation` | `[CharZero k]`, finite-dimensional `V`, `W`, both semisimple, equal `character` ⇒ `Nonempty (ρ.Equiv σ)`, any monoid | matches the README | none |
| Sample 8.2 (affected by 1.2 (3)) | `Q = q^f`, `0 ≤ k₁ < f` | values `ζ_{Q−1}^{q^{k₁}a₀}`; tame exponents `≡ q^{k₁}a₀ mod Q − 1` | consistent with the new 1.2 (3) | none |
| Sample 8.8 (affected by 4.3) | split `v`, `ṽ | v` of prime norm | `q_ṽ = Nv ≡ 1 mod ℓ^ν`; no residual condition in 4.3 | consistent with 4.3's new sentence | none |
| Sample 2.5 | twist place, quadratic relation | rests on the tame exponents of GaloisRepresentationsOfUnitaryEigenforms §8.4, now those of 1.2 (3) | consistent | none |

- Sample: 1.2, 1.3, 8.1, 8.3 (changed) and 2.5, 8.2, 8.8 (affected) checked; 3.3, 3.4, 3.6, 5.3, 5.4, 5.5, 7.1, 8.7 untouched and unaffected. Locators: BellaicheChenevier2009 Prop. 1.5.1 and Thm 1.5.5 (lines 1336–1345, 1455–1463) and Urban2001 Thm 1.1 (lines 183–190) read for the new 6.5 paragraph; no other changed passage carries a source locator.
- Record: 8 layers and 127 numbered or lettered items at the merge base and at this head, with the same ids section by section; one heading retitled (8.1), whose old anchor nothing on main or in the open pull requests links to.
- Library at the pins: Mathlib `Representation.IsSemisimpleRepresentation` (`Mathlib/RepresentationTheory/Semisimple.lean`, "every subrepresentation has a complement"); Tau Ceti `Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation` (`TauCeti/RepresentationTheory/Semisimple.lean`); Tau Ceti `TauCeti.inertiaKummerCharacter` and its two lemmas (`TauCeti/NumberTheory/LocalField/Tame/Character.lean`) behind GaloisRepresentationsOfUnitaryEigenforms §8.4. Neither library has a crystalline period ring or forms on unitary groups, so the docstring of `Suggested.lean` still holds.
- Cross-roadmap citations resolved (35): GaloisRepresentationsOfUnitaryEigenforms §§1.5, 2.1 (a), (b), (d), (f), (g), 8.4, 10.1, 10.4 (a), (b) and CrystallineRepresentationsAndKisinModules §§3.1 (b), 3.5 (e), (f), 4.2 (c) at this head; IntegralHeckeAndGaloisDeterminants §1.4 and Layer 6, PotentialAutomorphyInfrastructurePartII §§4.1, 7.17, ArithmeticGaloisRepresentations §7.4 on main; the IdelicReciprocityCountsAndCyclotomicClassGroups and SelmerBoundsForAnticyclotomicTwists sections cited by changed text, at this head. No citation of the removed Layer 7 of CrystallineRepresentationsAndKisinModules remains in this README.
- Dependency check: `depcheck: 50 roadmaps, 243 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new needs on GaloisRepresentationsOfUnitaryEigenforms §§2.1, 8.4 and CrystallineRepresentationsAndKisinModules §4.2 (c) create no cycle, because none of those sections cites this roadmap.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged, no declarations) exits 0 with no output; no `#check` comparison was needed. The worker's checks passed; my own run of the gate passes every check but the one that flags files outside the folder (below).
- Ownership: conjugate self-duality with a twist and lift trace are defined only here, as on main. ArithmeticGaloisRepresentations §7.4 owns polarisations and only derives essential conjugate self-duality from them, which 8.1 (b) cites. The criteria of 1.2 (1) and 1.3 (3) are owned here.
- Overlap check: searched LengthBoundsInPadicFamilies, CongruenceModulesOfThetaLifts, SelmerLengthBoundsAndLocalLifting and HeckeIdealsAndTaylorWilesRelations (RiemannHypothesisForDirichletLFunctions), GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists and the ShortGRH index for conjugate self-duality, lift trace and main summands; nothing shared.

Source independence: changed passages only; 3 passages compared with 2 sources (the new 6.5 paragraph against BellaicheChenevier2009 lines 1336–1345 and 1455–1463 and Urban2001 lines 183–190; the criterion of 1.2 (1) against BellaicheChenevier2009 lines 858–861), none shared beyond standard terms; largest share of the locators [ShortProof], a code repository; largest published share BellaicheChenevier2009; no layer added, removed or reordered, so contents not compared.

Research link: 6.5 is Ribet's method bounded by Selmer lengths, after Bellaïche–Chenevier (2009) and Urban (2001); 2.1 and 8.1 compare with the conjugate self-duality of the Galois representations of unitary groups (Chenevier–Harris 2013); 2.8 rests on Mínguez's explicit Howe correspondence (2008). Rests on README 2.1, 2.8, 6.5, 8.1 and BellaicheChenevier2009 §1.5.

## Not verifiable

- [ShortProof], the Lean repository the README follows: that `New.Selmer.IsConjSelfDual` and `New.Selmer.HasLiftTrace` state the trace forms that 1.2 (1) and 1.3 (3) now call criteria was not checked, because the repository is not in the sources cache.
- Chenevier and Harris (2013) and Shin (2011), named without locators in the reworded *Origin* of 2.1: no text in the cache, so the wording was not compared.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder, run on this folder alone, lists 34 files in the other ShortGRH folders; every one lies in a roadmap folder this same pull request adds or revises, so nothing outside the pull request's own folders is changed.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions.
- Not tested: the wording of the changed passages was not compared against [ShortProof], the source with the largest share of the locators, because it is not in the sources cache.
