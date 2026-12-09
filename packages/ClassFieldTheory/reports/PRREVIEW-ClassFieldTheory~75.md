# Review of ClassFieldTheory (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 161 changed lines since `7d85c93`. The statements, routes and Checks of the three added sections (§11.2, §13.2, §13.3) were recomputed and are correct; their citations of NumberFieldArithmetic, GlobalNumberFields and the pinned libraries resolve, no other roadmap owns what they state, and the pull request's text agrees with the head for this folder. The folder is unchanged since the previous review, which had no findings, so its five small corrections and two format notes stand unrepaired and are repeated here; one further small correction is added (the real-place factor in the §13.3 route cites the finite-place compatibility theorem). Accepted, with six small corrections and two format notes, none blocking; one licence fact is left to the human reviewers.

## C01 — The overview and Scope still list the open targets as they were before the change, and the six code-font names of the new sections are declared nowhere

A reader who uses the overview or the Scope to see what remains open misses §§11.2, 13.2 and 13.3. The overview (line 33) says "Most of this is proved in Tau Ceti; the open theorems are stated in `Suggested.lean`" and (line 43) "The other open theorems are local"; Scope item 7 gives Layer 11 as "Tau Ceti's" and item 9 lists Layer 13's open targets without the two new sections. The new sections name `artinHomAway_compositum_restrict`, `rayClassTower_galEquiv`, `rayClassTower_unitKernel`, `rayClassTower_exact`, `rayClassTower_unitKernel_eq_inv_artin` and `cmNorm_narrowClassGroup_range` in code font; `Suggested.lean` (ten theorems, one definition, unchanged) declares none of them and the pinned Tau Ceti has none.

Either state the three results in `Suggested.lean`, or treat them as the Scope paragraph already treats the comparison of extension of ideals: supporting open targets stated in the README only, with the names written as proposed names and the two overview sentences speaking of the open *headline* theorems. In both cases add §11.2 to item 7 and §§13.2–13.3 to item 9.

## C02 — §13.2 and §13.3 cite `gal_rayClassField_equiv_rayClassGroup` as the Artin isomorphism, but that theorem only asserts that an isomorphism exists

The transition law, the limit isomorphism and the idelic description of §13.2 and the norm comparison of §13.3 are statements about the Artin map, and the cited declaration gives an implementer an unnamed isomorphism. In `TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RayClassField.lean` it reads `Nonempty (Gal(rayClassField 𝔪/K) ≃* RayClassGroup 𝔪)`. The named map is `rayClassArtinEquiv 𝔪 : RayClassGroup 𝔪 ≃* Gal(rayClassField 𝔪/K)` in the same file (equal to `rayClassArtinMap` by `rayClassArtinEquiv_apply`), and its value at primes is `isArithFrobAt_rayClassArtinMap_idealClass`. Cite `rayClassArtinEquiv` in the first paragraph and *Needs:* line of §13.2 and in the *Needs:* line of §13.3, and the Frobenius theorem for the clause on primes `𝔮 ∤ f p`.

## C03 — The AGHMP locator of §13.3 names Proposition 9.5.2 and Lemmas 9.5.3–9.5.4; what §13.3 states is inside the proof of Proposition 9.5.2 and in Lemma 9.5.4

A reader who opens Proposition 9.5.2 finds a statement about a second choice of auxiliary quadratic data with coprime bad primes (agmp line 5289), and Lemma 9.5.3 is about maximal lattices (line 5303). The surjectivity criterion for `Cl(E) → Cl⁺(F)` and its image as `ker χ_(E/F)` are asserted in the proof of the proposition, around the displayed norm map (9.5.4) (lines 5317–5326); the parity is Lemma 9.5.4 (line 5328). Read in arXiv:1508.00178v3, whose numbering agrees with the README's. "The proof of Proposition 9.5.2 (the norm map (9.5.4)) and Lemma 9.5.4" would be exact; the arXiv identifier in the References entry would give an open copy.

## C04 — §11.2 and §13.2 carry no source locator

Every other theorem of these layers can be checked against a text. Milne's *Class Field Theory*, already a source of the roadmap, has them: for `K ⊆ H`, §11.2 is V Proposition 3.3, p. 157 (milne-cft line 7015; the route extends its residue-degree argument to the compositum); the kernel at each level of §13.2 is read off V Theorem 1.7, p. 150 (line 6660) for the moduli `f p^n` and `f`; the passage to the limit is I, Appendix A, Proposition A.8, p. 55 (line 2791).

## C05 — The §13.3 route derives "the norm subgroup of `E/F` contains the ray subgroup of `narrowModulus`" from the finite places alone

`narrowModulus` contains every real place, and the real components of its ray subgroup are the positive reals; the reason given, "each local norm group of `E/F` at a finite place contains the local units", does not cover them, and they are exactly where narrow and wide differ. The containment is true: add "and at each real place the positive reals are the norms from `ℂ`".

## C06 — The parity step of the §13.3 route cites `globalArtinMap_local` for a product that includes the real places

"by `globalArtinMap_local` that symbol is the product of the local symbols of `−1`" (line 1952), and the decisive factors are those at the `g` real places. At the pin `globalArtinMap_local` (`TauCeti/NumberTheory/ClassFieldTheory/Global/LocalArtin/Compatibility.lean`) takes `v : HeightOneSpectrum (𝓞 K)` only; the real-place factor is `globalArtinMap_infiniteLocal` in the same file, which the README never names. Add it beside `globalArtinMap_local` in the route and in the Layer 11 item of the *Needs:* line.

## N01 — Layer 13's Dependencies block

It omits GlobalNumberFields Layer 2 (used by §13.2) and §11.2 (used by §13.3); the sections' own *Needs:* lines carry both, so its last sentence could add §§13.2–13.3 to the sections that list their own inputs.

## N02 — Tau Ceti's relative norms

The norm of §13.3 lifts `ClassGroup.relNorm` and the fractional-ideal norm of §11.2 extends `Ideal.relNorm0` (both in `TauCeti/RingTheory/ClassGroup/RelNorm.lean`); naming them would tell an implementer that the descent to classes exists.

## Verified sound

Previous review (accepted, no findings): its corrections C01–C05 and notes N01–N02 are not repaired (the folder is identical at this head); each was re-verified and is repeated above under the same number.

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §11.2 identity, f = 2 | F=ℚ, H=ℚ(ζ₅), K=ℚ(√5), 𝔓=(2) | 5≡5 mod 8, f=2, N𝔓=(4); right σ₄; left Frob of 𝔓 in H/K nontrivial (ord₅ 2 = 4) = σ₄ | holds |
| §11.2 wrong variant | contraction (2) for the norm | σ₂ of order 4, not in Gal(H/K)={1,σ₄} | Check separates |
| §11.2, K/F not Galois, 𝔓 ramified over ℚ | H=ℚ(i), S={2}, K=ℚ(∛2) | (x+1)³=x³+3x²+3x+1≡x³−2 mod 3; f=1; right Art((3))=conj (3≡3 mod 4); left x²+1 irreducible over 𝔽₃ | holds |
| §11.2 degenerate | K=F | HK=H, S_K=S, norm identity, both sides equal | holds |
| §11.2 unramified clause | 𝔔 over 𝔓∉S_K | inertia over K restricts injectively into inertia of 𝔔∩H over F, trivial | holds |
| §13.2 level sequence | L=ℚ, f=(3), p=5, n | #Cl_(3·5ⁿ)=2·4·5ⁿ⁻¹/2=4·5ⁿ⁻¹=#(ℤ/5ⁿ)^×; Cl_3=1 | exact |
| §13.2, n=0 | any L, f | (𝓞/𝓞)^× trivial; Cl_f→Cl_f identity; λ≡1 mod f trivial class | holds |
| §13.2 kernel is U_f, not all units | L=ℚ, f=(3), p=5 | −1≢1 mod 3, U_f=1, G_f≅ℤ₅^×; all units would give ℤ₅^×/{±1} | Check separates |
| §13.2 split p | L=ℚ(i), f=(1+i)³, p=5 | N f=8, #(𝓞/f)^×=4; v(i−1)=1, v(−2)=2, v(−i−1)=1, all <3, so μ₄ injects; Cl_f=1·4/4=1 | holds |
| §13.2 idelic sign | L=ℚ, f=1, p=7, n=1, u=2 | ι(u): ζ↦ζ²; Art(u_p)=Art(u_pλ⁻¹)=(ζ↦ζ^λ)⁻¹: ζ↦ζ⁴; inverse ζ↦ζ² | holds; inverse needed |
| §13.2 idelic description, general | idele u_pλ⁻¹ | ≡1 mod f pⁿ at v∣fp; ideal (λ)⁻¹; prime idele ↦ arithmetic Frobenius (`globalArtinMap_ideal`) | holds |
| §13.3 Nm well defined | real τ of F, σ over τ | τ(αᾱ)=σ(α)·conj(σ(α))=∣σ(α)∣²>0 | holds |
| §13.3 image | Gal(H⁺E/E)→Gal(H⁺/F) | image Gal(H⁺/H⁺∩E); H⁺∩E∈{F,E}; =E iff E/F unramified at finite primes | holds |
| §13.3 unramified case | F=ℚ(√3), E=ℚ(ζ₁₂) | 144=12²·1; N(2+√3)=1, h=1, h⁺=2, E=H⁺; h(E)=1, image trivial=ker χ, index 2 | holds |
| §13.3 parity | idele −1; F=ℚ | finite factors trivial (unit, unramified); g real factors each −1; (−1)^g=1; g=1 impossible, ∣d∣>1 always | holds |
| Artin isomorphism citation (C02) | RayClassField.lean | cited theorem `Nonempty (… ≃* …)`; `rayClassArtinEquiv` is the map | wrong pointer |
| AGHMP locator (C03) | agmp arXiv v3 | Prop. 9.5.2 auxiliary data; Lemma 9.5.3 lattices; norm map in proof; Lemma 9.5.4 parity | loose locator |
| Real-place compatibility (C06) | Compatibility.lean | `globalArtinMap_local`: finite `v` only; `globalArtinMap_infiniteLocal`: infinite `w` | wrong pointer |

- Source locators checked against the text: agmp Proposition 9.5.2, Lemmas 9.5.3 and 9.5.4 (arXiv v3, its pp. 126–128); milne-cft V Proposition 3.3 (p. 157), V Theorem 1.7 (p. 150), I Proposition A.8 (p. 55), read to supply C04.
- Library declarations opened at the pins (27): Tau Ceti `artinHomAway`, `artinHomAway_apply_prime`, `artinHomAway_restrict` (`NumberTheory/NumberField/Ideal/ArtinMap.lean`); `idealsAway` (`RingTheory/DedekindDomain/Ideal/Away.lean`); `rayClassField`, `rayClassArtinEquiv`, `rayClassArtinEquiv_apply`, `gal_rayClassField_equiv_rayClassGroup`, `hilbertClassField`, `narrowHilbertClassField`, `fieldRange_le_hilbertClassField_iff` (`ClassFields/RayClassField.lean`); `classMap` (`RayClass/Basic.lean`), `classMap_surjective` (`RayClass/Exact.lean`), `narrowModulus` (`RayClass/Modulus.lean`), `rayClassQuotient` (`Ideles/Ray/ClassQuotient.lean`); `rayClassArtinMap`, `isArithFrobAt_rayClassArtinMap_idealClass` (`AdmissibleModulus/Reciprocity.lean`); `IsAdmissibleModulus.mem_support_of_ramified` (`AdmissibleModulus/Ramification.lean`); `globalArtinMap`, `globalArtinMap_principal` (`Global/Reciprocity.lean`); `globalArtinMap_ideal` (`LocalArtin/Frobenius.lean`); `globalArtinMap_local`, `globalArtinMap_infiniteLocal` (`LocalArtin/Compatibility.lean`); `infiniteArtinAt` (`Brauer/Archimedean/ArtinMap.lean`); `Ideal.relNorm0` (`RingTheory/ClassGroup/RelNorm.lean`). Mathlib `Ideal.relNorm`, `AlgHom.IsArithFrobAt`, `Ideal.inertiaDeg`. `artinHomAway_restrict` changes the top field over a fixed base, so it does not already give §11.2.
- Cross-roadmap citations resolved on main: NumberFieldArithmetic §§2.4, 2.5 and GlobalNumberFields Layers 2, 7 (both completed roadmaps). The three consumers named in Downstream consumers cite §11.2 (ExplicitNumberFields), §13.2 (AutomorphicPadicLFunctionsPartII) and §13.3 (ComplexMultiplicationAndExplicitReciprocityPartII) at this head; all three are on main and are consumers, not suppliers.
- Automatic checks: all passed; the only note is the bare `import Mathlib` of the untouched `Suggested.lean`. Dependency check output: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by this pull request): ten `declaration uses sorry` warnings, nothing else. No declaration was added or changed, so the one-tactic probe and the `#check` comparison have nothing new to test.
- Record check: no layer, item or heading of the README at `7d85c93` is removed, retitled or renumbered (161 insertions, 0 deletions); ids 11.2, 13.2, 13.3 were unused on `main`. No file outside the roadmap folders is changed.
- Pull request text: its statements about this folder (three new units at the end of their layers, one consumer line, one reference entry; §13.3 states the image and the parity and not the sign identity for the different) agree with the head.

Downstream use: ExplicitNumberFields, Artin norm compatibility, 5 clauses: H/F abelian → §11.2; K/F finite, not Galois → §11.2; 𝔞 prime to ramified primes → `idealsAway S_K`; Artin maps → Tau Ceti `artinHomAway`; fractional-ideal norm → §11.2 over Mathlib `Ideal.relNorm`.

Downstream use: AutomorphicPadicLFunctionsPartII, the `f p^∞` tower, 5 clauses: f prime to p, no infinite part → §13.2 hypotheses; limit Galois comparison → §13.2 item 1; kernel modulo closure of U_f → §13.2 item 3; Artin on ideals → Tau Ceti `rayClassArtinEquiv`; local-unit inclusion inverse to idelic Artin → §13.2 item 4.

Downstream use: ComplexMultiplicationAndExplicitReciprocityPartII, the narrow CM norm, 4 clauses: surjective when ramified → §13.3; image ker χ otherwise → §13.3; g even → §13.3; χ(d_F)=(−1)^(g/2) → not stated here, kept by that roadmap as its declared gap, as the description says.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, FunctionFieldArithmetic; nothing shared (each consumes this roadmap's local layers; FunctionFieldArithmetic's ray classes are of function fields). By object, no roadmap on main or at an open head states the base-change law, the `f p^∞` tower or the narrow CM norm image; AutomorphicPadicLFunctionsPartII uses the tower sequence as a consumer and cites §13.2. The other open pull requests that touch this pull request's files conflict in other roadmaps' READMEs, not in this folder.

Source independence: changed passages only; 6 passages compared with 2 sources (agmp: the norm-map paragraph in the proof of Proposition 9.5.2 and Lemma 9.5.4 against the §13.3 statement and parity route; milne-cft: V Proposition 3.3, V Theorem 1.7, I Proposition A.8 against the §11.2 route and the §13.2 sequence and limit), none shared beyond forced formulas; largest share milne-cft, 23 of 45 locators matched by author name; contents not compared, no layer being added, removed or reordered.

Research link: §13.3 is the class-field input that Andreatta, Goren, Howard and Madapusi Pera (2018) use in the proof of their Proposition 9.5.2 toward the averaged Colmez conjecture; §13.2 is the Galois group over which p-adic L-functions of Hecke characters are measures. Rests on the README's References and agmp read at arXiv v3.

## Not verifiable

- The printed Annals pages 523–525 of the AGHMP locator: the publisher's copy was not read; the open arXiv v3 has the results on its own pp. 126–128 under the same numbers.

## Source issues

- **Misprint** in agmp at the proof of Proposition 9.5.2, arXiv v3 p. 128: the source obtains the value of the quadratic character at the ideal `b` "by (9.5.4)", the norm map; it should be by Lemma 9.5.4, the formula for the character at the different; affects nothing.

## For the human reviewers

- Licence: the References entry for AGHMP links the publisher's copy at `annals.math.princeton.edu`, a host the sources service does not classify; the review read the open arXiv version 1508.00178v3.
