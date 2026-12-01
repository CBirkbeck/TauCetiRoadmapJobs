# Review of FunctorOfPoints (pull request #2465 at f73d1dc)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous small correction is repaired: the comparison of ordinary descent data with coalgebra-style data is now a defined functor whose coaction is the adjoint transpose of the overlap map followed by the inverse Beck–Chevalley map, with its equivalence and its compatibility with the canonical functor from `F(S)` stated; the directions and the compatibility were recomputed and hold. No false mathematics was found, and every sampled locator that could be read supports its statement. There are two small corrections and one format note, none blocking. The relation of the native development to Mathlib's scheme theory is left for the human reviewers.

## C01 — The README's pointer for `mateEquiv` leads to the mate calculus for functors, not the bicategorical one the definition uses

§1.4 (README line 292) links `mateEquiv` to `Mathlib/CategoryTheory/Adjunction/Mates.lean`, which is the calculus for adjunctions between functors. `descentBaseChangeMap` (`Suggested.lean` line 115) is built with `Bicategory.mateEquiv` applied to the adjunctions `(F.map g).adj` of `Adj Cat`, which lives in `Mathlib/CategoryTheory/Bicategory/Adjunction/Mate.lean`; an implementer who follows the link finds a `mateEquiv` that does not accept those adjunctions. Point the link, and the `mateEquiv` of the `*Needs:*` line, at the bicategorical file.

## C02 — `descentToCoalgebra_obj_obj` and `descentToCoalgebra_map_hom` hold by unfolding the definition

Both are proved by `rfl` (`Suggested.lean` lines 181–189), since `descentToCoalgebra` is defined with `obj := D.obj` and `hom := φ.hom`. They record that the comparison is the identity on underlying families, which is what §2.3 uses, but they ask an implementer for nothing. As with `formallyEtale_iff`, a word in each docstring ("Sanity check" or "simp lemma, by definition") would say so; the README's "recorded by" (line 274) is already accurate.

## N01 — `toDescentData_comp_descentToCoalgebra` is stated as an equality of functors

The equality is true (the two sides agree on objects definitionally and on the coaction by the triangle identity, computed below), but Mathlib states the neighbouring comparison `toDescentDataAsCoalgebraCompCoalgebraEquivalenceFunctorIso` as a natural isomorphism. Would a natural isomorphism with identity components serve the same purpose with less transport along equalities of objects?

## Verified sound

Previous review (head c9214e3), remark by remark. C01 (the Lean target asserted only an abstract equivalence): repaired; "`theorem descentToCoalgebra_isEquivalence : (descentToCoalgebra F hBC f).IsEquivalence`" for the defined functor, and "`(F.comp Adj.forget₁).toDescentData f ⋙ descentToCoalgebra F hBC f = F.toDescentDataAsCoalgebra f`". N01 (sentences prescribing a route): repaired; lines 39–42, 65–68, 125–126, 150–151, 602 now read as statements ("Native core modules import only scheme-independent …"). N02 (`LocallyRepresentable` used by no statement): repaired; its docstring says "the signatures below specify that equivalence through full faithfulness and the essential-image criterion".

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1; `affineTopology_le` | zero algebra; `{ℤ→ℤ[1/p], ℤ→ℤ_(p)}`; `ℤ→ℚ` | empty family, product `0` faithfully flat only over `0`; fpqc, second map not f.p.; `ℚ⊗ℤ/2 = 0`, not faithfully flat | holds; 022A is Section 34.9 | none |
| 1.1 fibred categories | Mathlib carriers | `FiberedCategory/` files and `Bicategory/Grothendieck.lean` present at the pin | holds; 02XJ is Section 4.33 | none |
| 1.4 `descentBaseChangeMap`, `descentCoalgebraHom` | types of each arrow; chosen pullback of `f_i`, `f_j` | mate has type `f^*g_* → p_*q^*`; `D.hom` gives `p^*D_i → q^*D_j`; transpose `D_i → p_*q^*D_j`; inverse mate lands in `f_i^*(f_j)_*D_j` | holds; matches the `hom` field of `DescentDataAsCoalgebra` | C01 |
| 1.4 `descentCoalgebraHom_counit`, `_coassoc`, `_naturality` | `f = 𝟙_S` singleton; field shapes | `fst = snd`, `hom_self` gives `𝟙`, composite is unit then inverse mate then counit `= 𝟙`; statements are literally the `counit`, `coassoc`, `Hom.comm` fields | holds | none |
| 1.4 `descentToCoalgebra_isEquivalence` | empty family; converse direction | both categories terminal; a coaction transposes back to `p^*D_i → q^*D_j`, counit ⇒ `hom_self`, coassociativity ⇒ `hom_comp` using the mate for `X_i ×_S X_jk` | holds; pinned Mathlib lists it as TODO (`DescentDataAsCoalgebra.lean:33`) | none |
| 1.4 `toDescentData_comp_descentToCoalgebra` | object `M ∈ F(S)` | transpose of `p^*f_i^*M ≅ q^*f_j^*M`; `f_i^*(η_j)` followed by the mate equals it by naturality and the triangle identity | holds | N01 |
| 1.4 `descentToCoalgebra_obj_obj`, `_map_hom` | unfolding | `rfl` in the file | hold by definition | C02 |
| 1.5, 2.3 `moduleFamily`, stack theorem | `ℤ→ℚ`; `ℤ→ℤ[1/2]×ℤ_(2)`; `2ℤ→ℤ` | `ℤ/2` and `0` both pull back to `0`; overlaps `ℤ[1/2], ℚ, ℚ, ℤ_(2)`; iso over `ℤ[1/2]`, not over `ℤ_(2)` | holds; 023T is Proposition 35.5.2 | none |
| 2.2 affine case | Strickland Proposition 2.47 | equivalence by evaluation at the tautological point (strickland-formal-schemes line 645) | holds | none |
| 2.4 module finiteness | `k[x_i]/(x_i)`; `⊕_ℕ k` | cyclic, kernel not f.g.; not f.g. after any field extension | holds; 00EO Lemma 10.23.2, 08XB Subsection 35.4.23 | none |
| 3.1 `V(I)`, `D(I)` | `k[x,y]/(xy)`; nilradical in `𝔸¹`; `(2,x)⊂ℤ[x]`; lattice laws | in `V(xy)`, in neither `V(x)` nor `V(y)` near the origin; `∩(tⁿ)=0` excludes `V(I)`, `I+(t)=⊤` and `tⁿ(1+tg)ᵐ≠0` exclude `D(I)`; join of closed is `V(I∩J)` | holds; Strickland §2.3 at line 393 | none |
| 3.2 open and closed subfunctors | units in `𝔸¹`; idempotents | `I=(x)` at a point `x`; `h_(R×R)`, two components open and closed | holds | none |
| 3.3 `IsLocallyRepresentable` | `R=0`; index universe | one algebra, one point; `Type u` suffices for the Grassmannian charts `Fin k → M` | holds | none |
| 3.4 closed subfunctors | `V(I)` at `x ∈ F(A)` | algebra `A/I_x`, cyclic module; f.p. iff `I_x` f.g. | holds | none |
| 3.5 `isLocallyRepresentable_of_isRepresentable`, `_pullback` | `Aˣ/μ₂` at `ℚ`; role of `hH`; probe | `2` becomes a square over `ℚ(√2)`; fibre product of schemes over a scheme; probe fails | holds | none |
| 3.6 LFP and colimits | `⊔_ℕ h_R`; `R[t_i]`; 01ZC (1)⇔(2); 049I | LFP, not quasi-compact; identity square cartesian, `h_B` not LFP over `h_R`; no hypothesis on `f`; Definition 70.3.1(2) is the relative form | holds; Proposition 32.6.1 | none |
| 4.1 topology equalities; full, faithful | `Spec R ⊔ Spec R` at `R×R`; probe | 4 idempotents, so 4 points; probe fails on all five | holds | none |
| 4.3 immersion dictionary | `ℙ¹` at `k[x]`; `V(t²)` | neither `x` nor `1−x` a unit, charts after `A_x`, `A_(1−x)`; `≠ V(t)` | holds; 025G is Theorem 41.14.1 | none |
| 4.4 `pointsFunctor_isLocallyRepresentable`, `isLocallyRepresentable_iff` | 01JJ hypotheses; probe | Zariski sheaf with representable open cover; probe fails | holds; Lemma 26.15.4 | none |
| 5.1 tangent spaces | `μ_p/𝔽_p`; cusp; 0B2E | `(1+aε)^p=1`, tangent `k`; `k²`; hypothesis `κ(x)=κ(s)`, README has `R=k`, `x` rational | holds; Lemma 33.16.5 | none |
| 5.3 formal properties; `formallyUnramified_iff_points` | `μ₂/𝔽₂`, `A=𝔽₂[u]/(u⁴)`, `I=(u²)`; `k[t]/(t²)` at `k[ε]` | `(1+u+cu²+du³)² = 1+u² ≠ 1`; `0` and `ε` collide; probe fails | holds; 02H0, 02HG Definitions 37.11.1, 37.8.1 | none |
| 6.1 `valuativeMap`, `valuativeExistence_iff_points` | `𝔸¹_ℤ` at `ℤ_(p)`; hypotheses of 01KF, 01KZ, 01L0, 0BX5 | `1/p` does not extend; quasi-compact; none; quasi-separated; finite type and quasi-separated; probe fails | holds; Proposition 26.20.6, Lemmas 26.22.1–2, 29.43.1 | none |
| 6.2 the two `lrs_` criteria | hypotheses of 05JX, 05JY, 0207, 0208 | quasi-compact; finite type over locally Noetherian; locally of finite type; finite type; Lean has `QuasiCompact`, `LocallyOfFiniteType`, `IsLocallyNoetherian` | holds; Lemmas 32.14.2, 32.15.4, 32.15.2, 32.15.3 | none |
| 7.1 affine space | `AffineSpace.homOverEquiv` | Mathlib `AlgebraicGeometry/AffineSpace.lean:150` | holds; 01LZ is Section 27.5 | none |
| 7.2 `Module.Grassmannian.isLocallyRepresentable` | `k=n=1` over `ℤ_(p)`; `⊕_ℕ R`; Stacks convention | one point, `(p)` gives none; no finite subcover; Stacks `G(k,n)` has quotients of rank `n−k`; probe fails | holds; 089T Lemma 27.22.1 | none |
| 7.3 projective space | `n=0`; `(2,1+√−5)`; `Spec Sym(L)` over `ℙ¹` | one point; non-free rank-one quotient of `A²`; total space of `𝒪(−1)`, the blow-up of `𝔸²` | holds; 01NE, 01NG Lemmas 27.13.1, 27.13.3 | none |

- Source locators checked against the text: 46 (40 Stacks tags by number and title, 13 of them by statement; strickland-formal-schemes Definition 2.42 line 595, Proposition 2.47 line 645, Proposition 3.3 line 1260, §2.3 line 393, §2.4 line 478, §3 line 1203). Every section, lemma and proposition number in the README agrees with the tag.
- Library declarations opened at the pin: 25 (Mathlib 13, among them `DescentDataAsCoalgebra` `Sites/Descent/DescentDataAsCoalgebra.lean:60`, `toDescentDataAsCoalgebra` `:177`, `toDescentDataAsCoalgebraCompCoalgebraEquivalenceFunctorIso` `:202`, `DescentData` and `toDescentData` `Sites/Descent/DescentData.lean:166`, `comonadicExtendScalars` `Algebra/Category/ModuleCat/Descent.lean:62`; Tau Ceti 12, among them `exists_map_eq_of_isLocalized_span` `RingTheory/Grassmannian/Localization.lean:220`, `iSup_chartLocus_tmul_eq_top` `Chart/Locus.lean:173`, `algSpecHomEquivAlgHom` `Scheme/SpecOver.lean:106`). All exist. The pinned Mathlib still has no comparison of `DescentData` with `DescentDataAsCoalgebra`.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§1.1 (`qcoh_fpqc_descent`), 1.18, 2.9 (`bigSheaf_fullyFaithful`), 4.1, 4.14 and AlgebraicModuliForArithmeticGeometry §§1.1 (`rankOneGrassmannComparison`), 1.3, 3.4 opened on main; the others listed as resolved by the citation search; SemiringSchemes at its open head cites §§0.1, 3.2–3.3, 4.1, 4.4–4.5 here, all present.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration at the pins: `sorry` the only warning (23 admitted theorems, 3 proved: `formallyEtale_iff` and the two of C02). No `set_option`, no definition with a `sorry` body (`descentToCoalgebra` has real data and takes its three laws from the admitted theorems), no change outside the folder.
- Elaborated types of all 51 declarations compared with the README: no binder lost; `descentCoalgebraHom` and `descentToCoalgebra` keep `[HasPullbacks C]` and the base-change hypothesis.
- One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance`, `simp_all`, `aesop_cat`): fails on all 23 admitted theorems.
- Headline theorems: topology order and three topology equalities, the defined descent comparison with its equivalence and Beck compatibility, the module stack theorem, affine and fibre-product closure, full faithfulness, the two immersion criteria, the FOP/LRS characterization, the unramified and valuative comparisons, the two LRS criteria of Layer 6 and the Grassmannian are stated; the point-indexed module category, native geometric predicates, LFP criterion, tangent module structure and the quasi-coherent equivalence are named in the docstring with what they lack.

Overlap check: read SemiringSchemes (open), SchemeAndStackFoundations (main), QuasicoherentSheavesOnPrestacks (open), AlgebraicModuliForArithmeticGeometry (main); the generic theory of schemes over a site with basic open immersions is SemiringSchemes §4.1's, which consumes this roadmap's ring case in one direction; scheme-level `qcoh_fpqc_descent`, stacks in groupoids and stackification are SchemeAndStackFoundations §§1.1, 1.18's (this roadmap owns the affine-site module stack and the general descent/coalgebra comparison, which no roadmap on main or open states); derived quasi-coherent complexes are QuasicoherentSheavesOnPrestacks'; projective bundles and general Weil restriction are AlgebraicModuliForArithmeticGeometry §§1.1, 3.4's; nothing else shared. No declaration of `Suggested.lean` has the name of a declaration in another roadmap.

Source independence: 13 passages compared with 2 sources (Stacks project, strickland-formal-schemes), none shared; largest share Stacks project, 40 of about 54 distinct in-text locators; contents compared with the Stacks project: independent (the tags lie in Chapters 4, 8, 10, 26, 27, 29, 32, 33, 34, 35, 37, 41, 70, 97, in no common order with the layers). Demazure–Gabriel, Jantzen, Eisenbud–Harris, EGA II and Bosch–Lütkebohmert–Raynaud could not be read.

Research link: Layers 0–3 are the commutative-ring case of the relative schemes of Toën–Vaquié (2009), consumed by the SemiringSchemes roadmap; Layer 2 is the module theory over functors of Strickland (1999), §2.6 and §3. Rests on the README's Scope and References and on Strickland's text.

## Not verifiable

- Demazure–Gabriel I.1.3.6, I.2.4.1, I.1.3.11 (§§3.2, 3.3, sampled): no text in the sources cache; a commercially published book, not fetched.
- Jantzen I.1.7, I.1.12 (§3.2, sampled): the same.
- Eisenbud–Harris Theorem VI-14 (§3.3, sampled): the same; the statement it supports agrees with Stacks Lemma 26.15.4, which was read.
- EGA II, Théorème 7.3.8 (§6.2): not read; the sentence it supports is also Stacks 0208, which was read.
- Bosch–Lütkebohmert–Raynaud 7.6/4 (§7.4): paywalled; cited by locator for a statement the README leaves to another roadmap.
- SemiringSchemes was read through the search over open heads, its checkout not being among those supplied.

Automatic checks set aside as false positives: the targeted build was reported as failing because compiled Mathlib files in the shared build cache were unreadable when it ran (some had been written by a different Lean version); the cache was intact when the file was elaborated for this review, with `sorry` the only warning. Of the six backticked names reported as claimed declarations of this roadmap, two are library declarations cited as suppliers (Mathlib's closed-immersion lemma for a surjective ring map, Tau Ceti's properness of the Grassmannian); the other four are names that the README's Naming paragraph declares to be proposed interfaces.

## Source issues

- none

## For the human reviewers

- Scope: README lines 35–43 and 63–76 require the native theory (quasi-compact, separated, proper, LFP, smooth, valuative criteria, Chevalley) proved without Mathlib's scheme theory, which already has these for `Scheme`; the repository README asks not to grow "a redundant theory" beside Mathlib.
- Scope: step 3 of §2.3 and SchemeAndStackFoundations §1.1 (`qcoh_fpqc_descent`) each need the affine descent theorem for modules; this roadmap states it, the one on main uses it unnamed.
- Scope: the headline theorems are textbook results (Demazure–Gabriel 1970, EGA II 1961, Stacks project); the research articles in References are Toën–Vaquié 2009 and Strickland 1999.
- Licence: the description says the text is the author's draft from a `jamesborger/semirings` workspace, contributed under Apache 2.0, integrated with AI assistance; that workspace was not read.
- Not tested: Layers 2, 3 and 5 cite Demazure–Gabriel Chapitre I (§§1, 2, 4); its table of contents could not be read, so their arrangement was not compared with it.
- Process: the description asks that review results go to James Borger and that nothing merge without his approval.
