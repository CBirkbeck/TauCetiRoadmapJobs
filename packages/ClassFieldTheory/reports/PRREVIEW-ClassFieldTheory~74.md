# Review of ClassFieldTheory (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 161 changed lines since `7d85c93`. It recomputed the statements, routes and Checks of the three added sections (§11.2, §13.2, §13.3) and found them correct. It also resolved their citations of NumberFieldArithmetic, GlobalNumberFields and the pinned libraries, found no other owner of what they state, and read the pull request's text and the untouched passages that list the roadmap's open targets. Accepted, with five small corrections and two format notes, none blocking. The corrections are: the overview and Scope were not updated for the three new open targets, whose names are declared nowhere; a bare existence theorem is cited as the Artin isomorphism; the AGHMP locator is loose; §11.2 and §13.2 have no locator; and the §13.3 route omits the real places. One licence fact is left to the human reviewers.

## C01 — The overview and Scope still list the open targets as they were before the change, so the three new open targets are recorded nowhere and their six code-font names are declared nowhere

A reader who uses the overview or the Scope to see what remains open misses §§11.2, 13.2 and 13.3. The overview still says "Most of this is proved in Tau Ceti; the open theorems are stated in `Suggested.lean`" and then "The other open theorems are local". Scope items 7 and 9 still list Layer 11 as Tau Ceti's and Layer 13's open targets as the principal ideal theorem, the conductor formulas and the conjugation theorem. The new sections name `artinHomAway_compositum_restrict`, `rayClassTower_galEquiv`, `rayClassTower_unitKernel`, `rayClassTower_exact`, `rayClassTower_unitKernel_eq_inv_artin` and `cmNorm_narrowClassGroup_range` in code font as this roadmap's own declarations. `Suggested.lean` declares ten theorems and one definition, none of these, and the pinned Tau Ceti has none of them. (The sentence about local theorems already left out the two conjugation theorems of §13.1 on `main`.)

There are two ways to fix this, and the choice is the author's. The first is to state the three results in `Suggested.lean` and add them to its docstring list. The second is to treat them like the comparison of extension of ideals: the Scope paragraph would call them supporting open targets stated in the README only, the names would be written as proposed names, and the two overview sentences would refer to the open *headline* theorems. Either way, add §11.2 to item 7 and §§13.2–13.3 to item 9.

## C02 — §13.2 and §13.3 cite `gal_rayClassField_equiv_rayClassGroup` as the Artin isomorphism, but at the pin that theorem only says some isomorphism exists

The transition law, the limit isomorphism and the idelic description in §13.2, and the norm comparison in §13.3, are all statements about the Artin map. Someone who follows the citation gets an unnamed isomorphism. In `TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RayClassField.lean`, `gal_rayClassField_equiv_rayClassGroup` is `Nonempty (Gal(rayClassField 𝔪/K) ≃* RayClassGroup 𝔪)`. The named map is `rayClassArtinEquiv 𝔪 : RayClassGroup 𝔪 ≃* Gal(rayClassField 𝔪/K)`, which `rayClassArtinEquiv_apply` identifies with `rayClassArtinMap`; its values at primes are given by `isArithFrobAt_rayClassArtinMap_idealClass`. To fix this, cite `rayClassArtinEquiv` in the first paragraph and the *Needs:* line of §13.2 and in the *Needs:* line of §13.3, and cite `isArithFrobAt_rayClassArtinMap_idealClass` for the Frobenius clause.

## C03 — The AGHMP locator in §13.3 and in its References entry names Proposition 9.5.2 and Lemmas 9.5.3–9.5.4; the facts §13.3 uses are in the proof of Proposition 9.5.2 and in Lemma 9.5.4

A reader who opens Proposition 9.5.2 finds a statement about auxiliary quadratic data with coprime bad primes (agmp line 5289). Lemma 9.5.3 is about maximal lattices (line 5303). The criterion for surjectivity of `Cl(E) → Cl⁺(F)` and the description of its image as `ker χ_(E/F)` appear in the proof of Proposition 9.5.2, in the paragraph on the norm map (9.5.4) (lines 5317–5326). The parity of the degree is Lemma 9.5.4 (line 5328). These line numbers refer to arXiv:1508.00178v3, whose numbering matches the README's. Would "the proof of Proposition 9.5.2 (the norm map (9.5.4)) and Lemma 9.5.4" do? Adding the arXiv identifier to the References entry would give readers an open copy.

## C04 — §11.2 and §13.2 state classical results without a source locator

Every other theorem in the layer carries a locator, so a reader cannot check these two against a text. Locators are available in a source the roadmap already cites:
- §11.2: for `K ⊆ H`, this is Milne, *Class Field Theory*, V Proposition 3.3, p. 157. Its proof is the residue-degree computation that the route extends to the compositum.
- §13.2, kernel at each level: read off from V Theorem 1.7, p. 150, applied to the moduli `f p^n` and `f`.
- §13.2, passage to the limit: I, Appendix A, Proposition A.8, p. 55 (inverse limits of exact sequences of finite abelian groups).

## C05 — The §13.3 route deduces that the norm group of `E/F` contains the ray subgroup of `narrowModulus` from the finite places alone

The narrow modulus contains every real place, and the real places are exactly where the narrow and the wide statements differ. The containment is true, but the reason given ("each local norm group of `E/F` at a finite place contains the local units") does not cover the real components of the ray subgroup, which are the positive reals. Add "and at each real place the positive reals are the norms from `ℂ`".

## N01 — Layer 13's Dependencies block

It omits GlobalNumberFields Layer 2 (used by §13.2) and §11.2 (used by §13.3). The sections' own *Needs:* lines carry both, but the block's last sentence, which names the sections that list their own inputs, could add §§13.2–13.3.

## N02 — Tau Ceti relative norms

The narrow norm `Nm : Cl(E) → Cl⁺(F)` of §13.3 lifts Tau Ceti's `ClassGroup.relNorm` (`TauCeti/RingTheory/ClassGroup/RelNorm.lean`) along `Cl⁺(F) → Cl(F)`. The fractional-ideal norm of §11.2 extends the same file's `Ideal.relNorm0`. Naming them would show an implementer that the descent already exists.

## Verified sound

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §11.2 identity, residue degree 2 | F=ℚ, H=ℚ(ζ₅), K=ℚ(√5), 𝔓=(2) | 5≡5 mod 8 so f=2; left: Frob_𝔓(H/K)=σ₂²=σ₄; right: Art_H((4))=σ₄ | holds |
| §11.2 negative control | contraction (2) instead of norm (4) | Art_H((2))=σ₂ has order 4, outside Gal(H/K)={σ₁,σ₄} | Check separates |
| §11.2, K/F not Galois, 𝔓 ramified over ℚ | H=ℚ(i), K=ℚ(∛2), 3𝓞_K=𝔓³ | (x+1)³≡x³−2 mod 3, f=1; right: Art((3))=conj; left: x²+1 irreducible over 𝔽₃, so Frob=conj | holds |
| §11.2 degenerate | K=F | HK=H, S_K=S, norm identity; both sides artinHomAway S 𝔞 | holds |
| §11.2 unramified clause | 𝔔 over 𝔓∉S_K | inertia over K injects into inertia of 𝔔∩H over F, trivial as 𝔭∉S | holds |
| §13.2 level kernel | L=ℚ, f=(3), p=5, n=1 | (ℤ/5)^× (order 4) → Cl_15=(ℤ/15)^×/{±1} (order 4) → Cl_3=1 | exact |
| §13.2 n=0 | any L, f | kernel (𝓞/𝓞)^× trivial; Cl_f → Cl_f identity | holds |
| §13.2 U_f versus all units | L=ℚ, f=(3), p=5 | −1≢1 mod 3, U_f={1}, G_f≅ℤ₅^×; quotient by {±1} gives ℤ₅^×/{±1} | Check separates |
| §13.2 split p | L=ℚ(i), f=(1+i)³, p=5 | #(ℤ[i]/f)^×=4; i−1, −2, −i−1 have valuations 1, 2, 1 <3; U_f=1; G_f≅ℤ₅^×× ℤ₅^× | holds |
| §13.2 p=2 | L=ℚ, f=1 | Cl_(2^n)=(ℤ/2^n)^×/{±1}; G_f≅ℤ₂^×/{±1}≅1+4ℤ₂ | holds |
| §13.2 idelic sign | L=ℚ, f=1, p=7, n=1, u=2 | ι(u): ζ+ζ⁻¹↦ζ²+ζ⁻²; Art(u_p): ζ↦ζ⁴ (2⁻¹≡4), inverse ζ↦ζ²; without inverse ζ⁴+ζ⁻⁴ | holds; sign pinned |
| §13.2 idelic description, general | idele u_pλ⁻¹ | ≡1 mod f p^n at v∣fp; ideal (λ)⁻¹; symbol Art_n([(λ)])⁻¹ | holds |
| §13.3 Nm well defined | real τ of F, σ above τ | τ(αᾱ)=σ(α)·σ̄(α)=∣σ(α)∣²>0 | holds |
| §13.3 ramified case | F=ℚ(√3), E=F(√−2) | disc E=12·8·24=2304=144·16, ramified above 2; ℚ(ζ₂₄)/E unramified (2¹⁶3⁴=disc E²), so 2∣h(E) | consistent |
| §13.3 unramified case | F=ℚ(√3), E=ℚ(ζ₁₂) | disc 144=12²·1; h⁺=1·2²/[U:U⁺]=4/2=2; h(E)=1, image trivial = ker χ, index 2 | holds |
| §13.3 wide-group variant | same | Cl(ℚ(√3))=1, so a norm into the wide group is onto, not of index 2 | Check separates |
| §13.3 parity | F=ℚ, g=1 | every imaginary quadratic field has ∣d∣>1; (−1)^g=−1 forces ramification | holds |
| Overview sentence (C01) | `Suggested.lean` at head | 10 theorems, 1 def; none of six new names; new targets global | out of date |
| Artin isomorphism citation (C02) | RayClassField.lean at pin | cited theorem is `Nonempty (Gal ≃* RayClassGroup)`; `rayClassArtinEquiv` is the map | wrong pointer |
| AGHMP locator (C03) | agmp, arXiv v3 | Prop 9.5.2 auxiliary data (5289); Lemma 9.5.3 lattices (5303); norm map in proof (5317–5326); Lemma 9.5.4 parity (5328) | loose locator |

- Source locators checked: 3 in agmp (Proposition 9.5.2, Lemmas 9.5.3, 9.5.4; arXiv v3 pp. 126–128). 3 in milne-cft were read to supply C04 (V Proposition 3.3, p. 157; V Theorem 1.7, p. 150; I Proposition A.8, p. 55).
- Library declarations opened at the pins (25), with their files: Tau Ceti `artinHomAway`, `artinHomAway_apply_prime` and `artinHomAway_restrict` (`NumberTheory/NumberField/Ideal/ArtinMap.lean`); `idealsAway` (`RingTheory/DedekindDomain/Ideal/Away.lean`); `rayClassField`, `rayClassArtinEquiv`, `gal_rayClassField_equiv_rayClassGroup`, `hilbertClassField`, `narrowHilbertClassField` and `fieldRange_le_hilbertClassField_iff` (`ClassFields/RayClassField.lean`); `RayClassGroup` and `classMap` (`RayClass/Basic.lean`); `classMap_surjective` (`RayClass/Exact.lean`); `rayClassQuotient` (`Ideles/Ray/ClassQuotient.lean`); `narrowModulus` (`RayClass/Modulus.lean`); `rayClassArtinMap` and `isArithFrobAt_rayClassArtinMap_idealClass` (`AdmissibleModulus/Reciprocity.lean`); `IsAdmissibleModulus.mem_support_of_ramified` (`AdmissibleModulus/Ramification.lean`); `globalArtinMap` and `globalArtinMap_principal` (`Global/Reciprocity.lean`); `globalArtinMap_ideal` (`LocalArtin/Frobenius.lean`); `globalArtinMap_local` (`LocalArtin/Compatibility.lean`); `infiniteArtinAt` (`Brauer/Archimedean/ArtinMap.lean`); `ClassGroup.relNorm` and `Ideal.relNorm0` (`RingTheory/ClassGroup/RelNorm.lean`). Mathlib `Ideal.relNorm` (`RingTheory/Ideal/Norm/RelNorm.lean`), `AlgHom.IsArithFrobAt` (`RingTheory/Frobenius.lean`) and `Ideal.inertiaDeg` (`RingTheory/RamificationInertia/Inertia.lean`).
- Cross-roadmap citations resolved on main: NumberFieldArithmetic §§2.4, 2.5 and GlobalNumberFields Layers 2, 7. The consumers' citations of §11.2 (ExplicitNumberFields 0.4) and §13.2 (AutomorphicPadicLFunctionsPartII 5.7, 8.3) were resolved at this head.
- The three new consumers named in Downstream consumers are on main and later than this roadmap. The supplier set is unchanged (NumberFieldArithmetic, GlobalNumberFields).
- Automatic checks all passed. The only note was about the bare `import Mathlib` in the untouched `Suggested.lean`, which is never a finding.
- Dependency check output: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`; there is no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by this change): ten `declaration uses sorry` warnings and nothing else.
- Record check: no layer, item or heading of the README at `7d85c93` is removed, retitled or renumbered. The three new ids (11.2, 13.2, 13.3) were unused on `main`. `Suggested.lean` is unchanged.

Downstream use: ExplicitNumberFields 0.4, the Artin norm compatibility, 5 clauses: H/F abelian → §11.2 hypothesis; K/F finite with no Galois hypothesis → §11.2; 𝔞 prime to the conductor → `idealsAway S_K` with S the ramified primes (§11.2's last sentence); the Artin maps → Tau Ceti `artinHomAway`; `N_{K/F}` on fractional ideals → §11.2's extension of Mathlib `Ideal.relNorm`.

Downstream use: AutomorphicPadicLFunctionsPartII 5.7 and 8.3, the `fp^∞` tower contract, 5 clauses: f prime to p with no infinite part → §13.2's standing hypotheses; the inverse-limit Galois comparison → §13.2 first item; the kernel as local p-units modulo the closure of the units ≡ 1 mod f → §13.2 third item; Artin on ideals → §13.1 via Tau Ceti `rayClassArtinEquiv`; the local-unit inclusion inverse to idelic Artin → §13.2 fourth item.

Downstream use: ComplexMultiplicationAndExplicitReciprocityPartII 4.4, the narrow CM norm, 4 clauses: image all of Cl⁺(F) when ramified → §13.3; image ker χ otherwise → §13.3; g even → §13.3; χ(d_F)=(−1)^(g/2) → none (it remains that roadmap's declared gap, as the description states).

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups and FunctionFieldArithmetic; nothing shared. By object, no roadmap on main or at an open head owns the base-change law, the `f·p^∞` ray class tower or the narrow CM norm image. HilbertModularVarietiesAndShimuraCurves (C6) uses the ramified case as a hypothesis, and NoncommutativeAndEquivariantIwasawa uses `Gal(K(𝔣p^∞)/K)` as a carrier; both are on main and neither states the results, so ClassFieldTheory is the owner.

Source independence: changed passages only. 6 passages were compared with 2 sources: agmp (the proof of Proposition 9.5.2 and Lemma 9.5.4, against the §13.3 statement and parity route) and milne-cft (V Proposition 3.3, V Theorem 1.7 and I Proposition A.8, against the §11.2 route and the §13.2 sequence and limit). Nothing is shared beyond forced formulas. The largest share is milne-cft, 24 of 73 named citations. Contents were not compared, since no layer is added, removed or reordered.

Research link: §13.3 is the class-field input that Andreatta, Goren, Howard and Madapusi Pera (2018, proof of Proposition 9.5.2 and Lemma 9.5.4) use toward the averaged Colmez conjecture. Kopp–Lagarias (2022) supply the ring class fields of Layer 13. This rests on the README's References and on agmp read at arXiv v3.

## Not verifiable

- The printed Annals pages 523–525 for AGHMP: the publisher's copy is not at a host the sources service classifies. The arXiv v3 text has these results on its pp. 126–128 with the same numbering.

## Source issues

- **Misprint** in agmp at the proof of Proposition 9.5.2, arXiv v3 p. 128: the source derives the value of `χ_(E/F)(b)` "by (9.5.4)", which is the norm map; it should cite Lemma 9.5.4, the formula for `χ_(E/F)(d_F)`; affects nothing.

## For the human reviewers

- Licence: the README links AGHMP (References, entry agmp) at `annals.math.princeton.edu`, a host the sources service does not classify. The review read the open arXiv version 1508.00178v3.
