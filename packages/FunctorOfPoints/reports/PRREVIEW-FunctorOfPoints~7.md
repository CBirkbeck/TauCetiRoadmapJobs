# Review of FunctorOfPoints (pull request #2465 at c9214e3)

**Verdict:** accepted

**Summary.** Accepted: no finding. The earlier finding is repaired (the fpqc stack theorem for modules is now stated in `Suggested.lean`), the five earlier small corrections are repaired, and the new general comparison of ordinary descent data with coalgebra-style data under Beck–Chevalley is correctly oriented and absent from the pinned Mathlib. No false mathematics was found; every sampled locator that could be read supports its statement. There are one small correction and two format notes, none blocking. The relation of the native development to Mathlib's scheme theory is left for the human reviewers.

## C01 — `descentData_equiv_coalgebra` asserts only that the two descent categories are abstractly equivalent

§1.4 (README lines 260–267) asks for an equivalence compatible with the forgetful functors to families of fibre objects and with the comparison functor from `F(S)`; step 3 of §2.3 uses exactly that compatibility to identify the cocycle with the coaction. The Lean target (`Suggested.lean` lines 125–130) concludes `Nonempty (… ≌ …)`, which any equivalence of the two categories satisfies, including one that does not fix the underlying objects, so an implementation can pass the test without the property §2.3 needs. A stronger form elaborates at the pins on a scratch copy, `sorry` the only warning:

```lean
theorem exists_descentData_equiv_coalgebra … :
    ∃ e : (F.comp Adj.forget₁).DescentData f ≌ F.DescentDataAsCoalgebra f,
      ∀ (D : (F.comp Adj.forget₁).DescentData f) (i : ι), (e.functor.obj D).obj i = D.obj i
```

Either state it in such a form (an isomorphism of the two forgetful composites would also do), or say in the docstring that the Lean statement is the existence corollary of the README's construction. In both cases a theorem that concludes existence is conventionally named `exists_…` or `nonempty_…`.

## N01 — Some sentences still prescribe a route or an import discipline

"Core files must not import comparison files" (line 39), "Do not define a topology, geometric predicate or construction by transport" (line 64), "this notation must not introduce an import" (line 123), "arbitrary flat epimorphisms must not be silently substituted" (line 149), "Do not define it using relative representability" (line 583). Each would read as a timeless statement in the form "the native definition uses only …". The other sentences of this kind noted before are reworded.

## N02 — `LocallyRepresentable` is used by no statement of `Suggested.lean`

The bundled category (lines 180–185) occurs in no theorem; the equivalence it stands for is specified through full faithfulness and `isLocallyRepresentable_iff`. A sentence in its docstring saying so would explain why it is kept.

## Verified sound

Previous review (head 85fad51), finding by finding. R01 (module stack theorem statable and absent): repaired; "`theorem moduleCatExtendScalarsPseudofunctor_isStack : (moduleFamily R).IsStack (fpqcTopology R)`" (lines 138–147), and the docstring's list now reads "Layer 2's point-indexed module category and its pullback equivalence". C01 (`formallyEtale_iff`): repaired; docstring "Sanity check: …", and `formallyUnramified_iff_points` is stated. C02 (unused valuative definitions): repaired; `valuativeExistence_iff_points` uses `valuativeMap`. C03 (two carriers under one name): repaired; `lrs_universallyClosed_iff_isClosedMap_affineSpace`, `lrs_universallyClosed_iff_dvr`, and §6.2 "the names without `lrs_` above denote the native FOP criteria". C04: repaired; `algSpecHomEquivAlgHom` is under From Tau Ceti (line 1527). C05: repaired; "For `R = k` a field" (line 1059). N01: partly (N01 here). N02: repaired; §§2.5, 2.6, 3.4, 3.5, 3.7, 4.2, 4.5, 4.6, 5.2, 7.1, 7.4 now carry locators, all checked below. N03: repaired; one bullet for Layer 5. Question on the general comparison: answered by the new §1.4 target.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1; `affineTopology_le` | zero algebra, `n = 0`; `{ℤ→ℤ[1/p], ℤ→ℤ_(p)}`; `{ℤ→ℤ_(p)}` over all `p` | empty product faithfully flat only over `0`; fpqc, second map not f.p.; no finite flat subfamily covers `Spec ℤ` | holds; 022A is Section 34.9 | none |
| 1.1, 1.2 fibred categories, pseudofunctors | Mathlib `Functor.IsFibered`, `CoGrothendieck` | `FiberedCategory/Fibered.lean:65`, `Bicategory/Grothendieck.lean:235` | holds; 02XJ is Section 4.33 | none |
| 1.4 `descentBaseChangeMap`, `HasPullbackBaseChange`, `descentData_equiv_coalgebra` | direction of the mate against `mateEquiv`; modules `A→B`, `A→C`; empty family; pin | `(g≫l₂ ⟶ l₁≫h) ≃ (r₁≫g ⟶ h≫r₂)` with `l₁=g^*`, `l₂=p^*` gives `f^*g_* → p_*q^*`; `B⊗_A N ≅ (B⊗_A C)⊗_C N`; both terminal; Mathlib lists it as TODO | holds; conclusion is `Nonempty` | C01 |
| 1.5, 2.3 `moduleFamily`, stack theorem | `ℤ→ℚ`; `ℤ→ℤ[1/2]×ℤ_(2)`; zero algebra | not a cover, `id` and `0` on `ℤ/2` both go to `0`; overlaps `ℤ[1/2], ℚ, ℚ, ℤ_(2)`; terminal categories | holds; 023T is Proposition 35.5.2 (effective, fully faithful) | none |
| 2.2 affine case | Strickland Proposition 2.47 | evaluation at the tautological point (strickland-formal-schemes line 645) | holds | none |
| 2.4 module finiteness | `k[x_i]/(x_i)`; `⊕_ℕ k` | cyclic, kernel not f.g.; not f.g. after field extension | holds; 00EO Lemma 10.23.2, 08XB Subsection 35.4.23 | none |
| 2.5 finite locally free | 00NX items (1), (2) | f.p. and flat iff finite projective | holds; Lemma 10.78.2 | none |
| 2.6 affine morphisms, `relativeSpecEquiv` | `F = ∗ = h_R`; base change of a fibre | `Module F ≌ ModuleCat R`; `h_(B_x) ×_(h_A) h_(A') = h_(B_x ⊗_A A')` | holds; 01LQ is Section 27.4 | none |
| 2.7 algebra finiteness | `A[t]`; `k[x_i]/(x_i)`; `A[t]/(tⁿ)` | f.p. algebra, not module-finite; module-finite, not f.p.; free of rank `n` | holds; 00F2 Section 10.6; 05N4 Section 10.126 (Lemmas 10.126.1, 10.126.2 are the descent) | none |
| 3.1–3.2 `V(I)`, `D(I)`, open and closed subfunctors | nilradical in `𝔸¹`; `(2,x) ⊂ ℤ[x]`; `D(I)=D(J)` | `∩(tⁿ) = 0` and `t` not nilpotent; complement of a codimension-two point; test at residue fields gives equal radicals | holds | none |
| 3.3 `IsLocallyRepresentable` | `R = 0`; empty functor; index type | one algebra, `F(0)` a point; passes with empty chart; `Type u` suffices for `Fin k → M` | holds | none |
| 3.4 closed subfunctors | `V(I)` at a point `x ∈ F(A)` | algebra `A/I_x`, cyclic as a module; f.p. iff `I_x` f.g. | holds; Strickland §2.3 is "Subschemes" (line 393) | none |
| 3.5 closure; `isLocallyRepresentable_of_isRepresentable`, `_pullback` | `F = h_A`; `Aˣ/μ₂` at `ℚ`; probe | cover `⊤`; `2` is a square after `ℚ(√2)`; probe fails | holds; 01JA Section 26.14, Strickland §2.4 (line 478), §3 | none |
| 3.6 LFP and colimits | `⊔_ℕ h_R`; `R[t_i]`; 01ZC (1) ⇔ (2) | LFP, not quasi-compact; identity cartesian; affine `T_i`, no hypothesis on `f` | holds; Proposition 32.6.1 | none |
| 4.1 three topology equalities; full, faithful | Mathlib fpqc precoverage; Tau Ceti `fppfTopology`; `Spec R ⊔ Spec R` at `R×R`; probe | quasi-compact flat families (`Sites/Fpqc.lean:65`); induced along `algSpec` (`Fppf.lean:61`); 4 points; probe fails | holds | none |
| 4.3 immersion dictionary | `ℙ¹` at `k[x]`; `V(t²)`; probe | charts only after `A_x`, `A_(1−x)`; `≠ V(t)`; probe fails | holds; 025G is Theorem 41.14.1 | none |
| 4.4 `pointsFunctor_isLocallyRepresentable`, `isLocallyRepresentable_iff` | `R = 0`; 01JJ hypotheses; probe | empty scheme only; Zariski sheaf, representable open subfunctors that cover; probe fails | holds; Lemma 26.15.4 | none |
| 4.6 presheaves on all LRS-schemes | `SchemePresheaf`; 01JJ | `Scheme.{u}ᵒᵖ ⥤ Type u` (`AlgebraicSpace/Basic.lean:68`); as above | holds | none |
| 5.1 tangent spaces | `μ_p/𝔽_p`; 0B2E hypothesis | `(1+aε)^p = 1`, so `k`; `κ(x) = κ(s)`, now "`R = k`" | holds; Lemma 33.16.5 | none |
| 5.3 `formallyUnramified_iff_points` | Mathlib class; `k[t]/(t²)` at `k[ε]`; probe | ring-map property on affine opens (`Morphisms/FormallyUnramified.lean:54`), i.e. `Ω = 0`; `0`, `ε` collide; probe fails | holds; 02H7 Section 37.6 | none |
| 5.4 smooth, étale, unramified | `𝔸¹`; `A[1/f]`; origin; `ℤ→ℚ` | smooth, lifts not unique; étale; unramified, `ε` does not lift; formally étale, not LFP | holds; 02H6 Lemma 37.11.7, 02HM Lemma 37.8.10, 02H0, 02HG Definitions 37.11.1, 37.8.1 | none |
| 6.1 `valuativeExistence_iff_points` | Mathlib `ValuativeCommSq`; a square with any fraction field `K` | `R, K : Type u`, `IsFractionRing R K` (`ValuativeCriterion.lean:54`); `R` is an algebra over the base through `Y`, `K ≅ FractionRing R`; probe fails | holds; 01KF Proposition 26.20.6, 01KZ, 01L0 Lemmas 26.22.1–2, 0BX5 Lemma 29.43.1 | none |
| 6.2 `lrs_universallyClosed_iff_isClosedMap_affineSpace`, `lrs_universallyClosed_iff_dvr` | 05JX, 05JY, 0207, 0208 hypotheses; `𝔸¹_ℤ` at `ℤ_(p)`; probe | quasi-compact; finite type, locally Noetherian; locally of finite type; finite type; `1/p` does not extend; probe fails | holds; Lemmas 32.14.2, 32.15.4, 32.15.2, 32.15.3; 00PH Lemma 10.119.13 | none |
| 7.1 affine space | `AffineSpace.homOverEquiv` | Mathlib `AlgebraicGeometry/AffineSpace.lean:150` | holds; 01LZ is Section 27.5 | none |
| 7.2 `Module.Grassmannian.isLocallyRepresentable` | `M = 0`, `k ≥ 1`; `k = 0`; `⊕_ℕ R`; Stacks convention; probe | point only over `0`, one empty chart; `h_R`; charts by `Fin k → M`, no finite subcover; Stacks `G(k,n)` has quotients of rank `n − k`; probe fails | holds; 089T Lemma 27.22.1 | none |
| 7.3 projective space | `n = 0`; `(2,1+√−5)`; `Spec Sym(L)` over `ℙ¹` | one point; non-free quotient of `A²`; total space of `𝒪(−1)`, blow-up of `𝔸²` | holds; 01NE, 01NG Lemmas 27.13.1, 27.13.3 | none |
| 7.4 Weil restriction | `ℂ/ℝ`, `𝔾_m`; `A[ε]/A`, `D(t)`; open subfunctors for finite `B/A` | `ℂˣ`; unit iff `t₀` unit; complement of the closed image of `V(J)` under `Spec B_T → Spec T` | holds; 05Y8 is Section 97.11; `homEquiv` at `RingTheory/WeilRestriction/Basic.lean:248` | none |

- Source locators checked against the text: 43 (40 Stacks tags by number and title, 14 of them by statement; strickland-formal-schemes §2.3 line 393, §2.4 line 478, Definition 2.42 line 595).
- Library declarations opened at the pin: 59 (Mathlib 31, among them `DescentDataAsCoalgebra.coalgebraEquivalence` `Sites/Descent/DescentDataAsCoalgebra.lean:144`, `mateEquiv` `Bicategory/Adjunction/Mate.lean:146`, `Adj.forget₁` `Bicategory/Adjunction/Adj.lean:188`, `Pseudofunctor.IsStack` `Sites/Descent/IsStack.lean:49`, `LocalRepresentability.isRepresentable` `Sites/Representability.lean:203`; Tau Ceti 28, among them `CommMon.relativeSpec` `RelativeSpec/Basic.lean:417`, `exists_isAffine_baseChange_hom_isIso` `Descent/Affine.lean:532`, `iSup_chartLocus_tmul_eq_top` `RingTheory/Grassmannian/Chart/Locus.lean:173`). All cited names exist. The pinned Mathlib has no comparison of `DescentData` with `DescentDataAsCoalgebra` (its file lists it as planned), no scheme-level formally smooth class, and neither pin has the 05JX or 05JY criterion.
- Cross-roadmap citations resolved: 15 on main (SchemeAndStackFoundations §§1.1, 1.3, 1.22, 2.9, 4.1, 4.6, 4.14; AlgebraicModuliForArithmeticGeometry §§1.1, 1.3, 3.4; ModularCurves §§0.6–0.7; AlgebraicVectorBundles sections; ReductiveGroups Layers 1–2) and SemiringSchemes §§4.1, 5.3 at its open head, which cites §§0.1, 3.2–3.3, 4.1, 4.4–4.5 here, all present.
- Automatic checks: the targeted build passes; no `set_option`, no sorry'd data, no change outside the folder; two checks reported hits (C01, and six backticked names, below).
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `sorry` the only warning (19 admitted theorems, 1 proved sanity check). The elaborated types of all 43 declarations were compared with the README; no binder is lost (the three flagged cases carry `[Category C]` with renamed universes).
- One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance`, `simp_all`, `exact?`): fails on all 19 admitted theorems.
- Headline theorems: topology order and the three topology equalities, the general descent/coalgebra comparison, the module stack theorem, affine and fibre-product closure, full faithfulness, the two immersion criteria, the FOP/LRS characterization, the unramified and valuative comparisons, the two LRS criteria of Layer 6 and the Grassmannian are stated; the point-indexed module category, native geometric predicates, LFP criterion, tangent module structure and `moduleEquivQuasicoherent` are named in the docstring with what they lack.

Overlap check: read SemiringSchemes (open), SchemeAndStackFoundations (main and its open revision), QuasicoherentSheavesOnPrestacks (open), AlgebraicModuliForArithmeticGeometry (main); the generic theory of schemes over a site with basic open immersions is SemiringSchemes §4.1's, which consumes this roadmap's ring case in one direction; scheme-level `qcoh_fpqc_descent`, stacks in groupoids and stackification are SchemeAndStackFoundations §§1.1, 1.18's (this roadmap owns the affine-site module stack, the general descent/coalgebra comparison, which no other roadmap states, and the comparison of §4.7); derived quasi-coherent complexes are QuasicoherentSheavesOnPrestacks'; projective bundles and general Weil restriction are AlgebraicModuliForArithmeticGeometry §§1.1, 3.4's; nothing else shared. No declaration of `Suggested.lean` has the name of a declaration in another roadmap.

Source independence: 12 passages compared with 2 sources (Stacks project, strickland-formal-schemes), none shared; largest share Stacks project, 42 of 58 in-text locators; contents compared with the Stacks project: independent (the tags lie in Chapters 4, 8, 10, 26, 27, 29, 32, 33, 34, 35, 37, 41, 70, 97, in no common order with the layers). Demazure–Gabriel, Jantzen, Eisenbud–Harris, EGA II and Bosch–Lütkebohmert–Raynaud could not be read.

Research link: Layers 0–3 are the commutative-ring case of the relative schemes of Toën–Vaquié (2009), consumed by the SemiringSchemes roadmap; Layer 2 is the module theory over functors of Strickland (1999), §2.6 and §3. Rests on the README's Scope and References and on Strickland's text.

## Not verifiable

- Demazure–Gabriel I.1.3.6, I.2.4.1, I.1.3.11 (§§3.2, 3.3): no text in the sources cache; a commercially published book, not fetched.
- Jantzen I.1.7, I.1.12 (§3.2): the same.
- Eisenbud–Harris Theorem VI-14 (§3.3, a sampled target): the same; the statement it supports agrees with Stacks Lemma 26.15.4, which was read.
- EGA II, Théorème 7.3.8 (§6.2): not read; the sentence it supports is also Stacks 0208, which was read.
- Bosch–Lütkebohmert–Raynaud 7.6/4 (§7.4, a sampled target): paywalled; cited by locator for a statement the README defers to another roadmap.
- SemiringSchemes was read through the search over open heads, its checkout not being among those supplied.

Automatic checks set aside as false positives: of the six backticked names reported as claimed declarations of this roadmap, two are library declarations cited as suppliers (Mathlib's closed-immersion lemma for a surjective ring map, Tau Ceti's properness of the Grassmannian); the other four are names that the README's Naming paragraph declares to be proposed interfaces.

## Source issues

- none

## For the human reviewers

- Scope: README lines 63–72 and 37–41 require the native theory (quasi-compact, separated, proper, LFP, smooth, valuative criteria, Chevalley) proved without Mathlib's scheme theory, which already has these for `Scheme`; the repository README asks not to grow "a redundant theory" beside Mathlib.
- Scope: step 3 of §2.3 and SchemeAndStackFoundations §1.1 (`qcoh_fpqc_descent`, by comonadicity "in the affine case") each need the affine descent theorem for modules; this roadmap states it, the one on main uses it unnamed.
- Scope: the headline theorems are textbook results (Demazure–Gabriel 1970, EGA II 1961, Stacks project); the research articles in References are Toën–Vaquié 2009 and Strickland 1999.
- Licence: the description says the text is the author's draft from a `jamesborger/semirings` workspace, contributed under Apache 2.0, integrated with AI assistance; that workspace was not read.
- Not tested: Layers 2, 3 and 5 cite Demazure–Gabriel Chapitre I (§§1, 2, 4); its table of contents could not be read, so their arrangement was not compared with it.
- Process: the description asks that review results go to James Borger and that nothing merge without his approval.
