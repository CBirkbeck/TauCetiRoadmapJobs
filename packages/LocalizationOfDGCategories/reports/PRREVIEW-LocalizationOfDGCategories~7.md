# Review of LocalizationOfDGCategories (pull request #3788 at 8384736)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired (weights are now integers on the objects, derived ends are formed over `C ⊗^L Cᵒᵖ`, and the truncation formality is stated in `Suggested.lean`), and the recomputed statements of Layer 6, the sampled source locators and the Lean file all hold. There are three small corrections and two format notes, none blocking. The sourcing of Layer 5 in nonzero degree and of §§6.7–6.8 is left to the human reviewers.

## C01 — The wrong construction that the Check of §4.1 argues against is not specified, and under the most natural reading its last clause fails

The Check says that "a construction that strictly identified the source and target of each `f ∈ S`" would, for `S = {X → 0}`, "not kill the endomorphisms of `X` that `L_S C` kills" (lines 549–551). If the construction meant is the strict pushout of `∐ I_k → C` along `∐ I_k → ∐ k` (the homotopy pushout of the section with "homotopy" dropped), the clause is false: the pushout imposes `f = id` on the merged object, and since `0` is a zero object of `H⁰(C)` its identity is a coboundary `d(e)`, so the identity of the merged object is `d(e)` and its endomorphism complex is acyclic. If only the objects are identified, with no relation on `f`, the first clause fails instead: for the linearized contractible groupoid on `X`, `Y` the merged object has endomorphisms `k[f, f⁻¹]`, not `k`. Both clauses hold only if "identified" means discarding the target of each `f` (passing to a full subcategory). Say which construction is meant; for the strict pushout, the defect to name is that it is not invariant under quasi-equivalence of `C`.

## C02 — §6.8 uses "`Γ`-graded `C`-bimodule" and "`Γ`-equivariant quasi-functor", and §6.5 "the orbit category", without defining them

Convention 7 defines a `Γ`-graded DG category and §6.5 speaks of `Γ`-equivariant DG functors, but the rigidity lemma quantifies over "every `Γ`-graded `C`-bimodule `M`" (line 1003) and item 2 counts isomorphism classes of "`Γ`-equivariant quasi-functors" (line 1030). For the bijection of item 2 the reader must know whether equivariance of a quasi-functor is a strict structure on the bimodule (isomorphisms `M(a⟨γ⟩, b⟨γ⟩) ≅ M(a, b)` compatible with the actions and with addition in `Γ`) or a property up to isomorphism, and whether isomorphisms of such quasi-functors are required to respect it; for `Γ = 0` the statements are unambiguous and I checked them in that case. One sentence in Convention 7 defining the equivariant bimodules and their morphisms would settle it; "orbit category" in §6.5 (line 877) can then be replaced by the family `M⟨γ⟩` that §6.8 already uses.

## C03 — The route of the rigidity lemma moves `M` to `H^{δ=0} C` by more than "restriction preserves derived ends"

The route says that restriction along the functors of the zigzag `C ← τ^{δ≤0} C → H^{δ=0} C` preserves derived ends, and then replaces `C` by `H^{δ=0} C` (lines 1006–1009). Restriction carries `M` from `C` to `τ^{δ≤0} C`, but `M` is not a bimodule over `H^{δ=0} C`: the second step needs a bimodule `M′` over `H^{δ=0} C` whose restriction is `M|_τ`, which exists, with the same objectwise cohomology, because §6.6 proves that restriction is an equivalence of derived categories of bimodules and not only that it preserves ends. Add that clause to the route.

## N01 — §6.1 (lines 770–772) cites the fourth Check of EnhancedDerivedSheaves E5:abstract.6 for left `C`-modules; that Check is stated for right `C`-modules and `B(N, C, C)`, so say that it is applied to `Cᵒᵖ`.

## N02 — In Worked example 5 the continuation line "equivalent to `Dᵇ(k)`, agree (§§4.3–4.4)." (line 1089) is not indented and falls out of the list item.

## Questions for the author

- §0.3 says the restriction `Z*(H⁰(pretr C)) → Z*(H*(C))` "is not surjective in general" (line 235). For a formal `C` it is surjective (multiplication by a central class is a natural transformation of modules), so an example must be non-formal; which one is meant, or which source? I found no locator and did not construct one.
- §5.2: which source states the universal property of `C → C_S` in `Hqe` for denominators of nonzero degree? The route through Toën's localization of the shift closure looks right; no locator is given and I found no published statement.

## Verified sound

Earlier findings, at this head: R01 (δ-degree not a function of the morphism) repaired: Convention 7 now reads "integers `ω(X)` on the objects with `ω(X⟨γ⟩) = ω(X) + w(γ)`" and §§6.7–6.8 use `n + ω(Z) − ω(X)`; the third Check of §6.7 records the old defect. R02 (Morita invariance false without flatness) repaired: §6.5 forms the derived end as "this `RHom` formed over `C ⊗^L Cᵒᵖ`", §6.6 states the equivalence "for `C` and `D` homotopically flat" and lifts to cofibrant replacements, Convention 8 is corrected, and the counterexample is the second Check of §6.6. R03 (formality absent from Lean) repaired: `exists_quasiEquivalence_zigzag_of_isZero_homology`, with the import. C01 repaired (the description names the open revision of EnhancedDerivedSheaves and Layers 1–3 and 5–8 of DGAInfinity). C02 repaired ("The structure must live on a category of this kind"). N01 repaired ("the subcomplex of the column `s = 0` on which the component of the differential into the column `s = 1` vanishes").

| Statement | Instances tried | Values computed (README / check) | Result | Change |
|---|---|---|---|---|
| §0.2 graded-central sets are Ore; Lean `nonempty_oreSet_of_isGradedCentral` | inhomogeneous `r = Σ r_m`; `Λ(t)` over `ℚ`; `ℚ[t]`, `\|t\| = 1`; `s = 0` | `s r = (Σ ± r_m) s`; `r s = 0 ⇒ r_m s = 0 ⇒ s r = 0`; `t² = 0`, `S⁻¹A = 0`; `ℚ[t,t⁻¹] ≠ 0` | holds | none |
| §0.1 Lean `isInternal_oreLocalizationGrading` | `k[t]`, `\|t\| = 2`; `0 ∈ S` | `k·tʲ` in degree `2j`; zero ring, all parts `0`, internal | holds | none |
| §0.3 graded centres | BIK Section 4 sign; formal one-object `C` | `s_{X⟦1⟧} = (−1)ⁿ s_X⟦1⟧` as in the source; restriction surjective when formal | holds; non-surjectivity unsourced | question |
| §1.2 model category of DG algebras | BCL Def 2.1, 2.5, 2.12, Prop 2.6, Thm 2.14; `ℤ/2 ∗_ℤ ℤ/2` | cofibrant ⇒ flat, flat ⇒ left proper / as stated; strict product `ℤ/2` | holds | none |
| §2.4 homotopy and homological epimorphisms | BCL Prop 3.17, Prop 4.3 | homotopy epimorphism; `S`-inverting ⇔ `S`-local (left modules there, right here by Convention 2) | holds | none |
| §2.5 cohomology of `L_S A` | BCL Thm 5.1, Cor 5.2, Thm 5.3, 5.8, Prop 5.14(1), Cor 5.16, Rem 5.17, Prop 6.1, Cor 3.24; `k⟨x,y⟩` | each statement as in the source; `xᵐ y = v x` unsolvable; 5.8 nonnegative homological = nonpositive cohomological | holds | none |
| §3.3 compact objects | Neeman Thm 2.1; BCL Thm 7.3, Prop 7.6 | fully faithful up to summands; `Ho(A-Mod_S) ≃ D(REnd(A/S))` for finite `S` | holds | none |
| §4.1 Toën's localization | Toën Cor 8.7 and proof, Cor 8.8; Drinfeld 3.7.1, 3.7.3; strict pushout for `X → 0` | `dα₁ = gf − 1`, `du = fα₁ − α₂f` / same; merged identity `= d(e)`, End acyclic | holds; Check commentary unclear | C01 |
| §4.2 modules over `L_S C` | Toën Thm 7.2(1), Cor 7.6, Cor 8.8 | `RHom_c(Ĉ, D̂) ≃` bimodules; quasi-fully faithful with image inverting `S` | holds | none |
| §4.3 Drinfeld comparison | Drinfeld (3.3), (3.4), Thm 3.4, Prop 4.6(ii); quiver `1 → 2` | `D(C/B) ⊂ D(C)` = modules killed on `B`; `Cone(h_a)` = simple at `2`, quotient `Dᵇ(k)` | holds | none |
| §5.1 central localization; Lean §5.1 block | Balmer Constr 3.5, Thm 3.6, Prop 3.7, Lemma 3.8; `Perf(ℤ)`; `0 ∈ S`, `S = {1}` | `ℤ_(p)`, `ℤ/p`, `ℚ`; cone of `0_X` is `X ⊕ X⟦1⟧`, needs retracts, which `triangEnvelope` has | holds | none |
| §5.2 `C_S` | `End = k[t]`, `\|t\| = −2` | `k[t, t⁻¹]` in even degrees / same | holds; universal property unsourced | question |
| §6.2 quotient Homs as coends | Drinfeld 1.3.1, 1.3.2, 3.6(i) | cone formula in `D(k)`; bimodule form if flat; bar model under (3.3)/(3.4) | holds | none |
| §6.5 derived ends | `k[x]`; variance of `Hom_k(M(b) ⊗ N(a), E)`; Toën Thm 6.1; adjunction for `Nat^R` | `HH⁰ = k[x]`, `HH¹ = k[x]∂_x`; covariant in `b`, contravariant in `a`; `RHom(U_!C, X_V) = RHom(C, C′(U−,V−))` | holds | none |
| §6.6 Morita invariance | `k = ℤ`, `A ≃ ℤ/2`, `M = ℤ/2`; `k → {k, k²}`; `M₂(k) → k` | strict: `ℤ/2` vs `𝔽₂[u]`; derived: `𝔽₂[u]` both sides; no unital map `M₂(k) → k` | holds over `C ⊗^L Cᵒᵖ` | none |
| §6.7 formality; Lean headline | `ℤ[ε]/(ε²)`, `dε = 2`; §5.4 category with `ω(X⟨a⟩) = a`; ideal check | `H = ℤ/2` in degree `0`; `tʲ` has `δ = −2j + 2j = 0`; `d(x)z = d(xz)`, `τ^{δ≤0}` closed under `d` and composition | holds | none |
| §6.8 rigidity | column `s` degree count; Milnor sequence; `C = k`, `M = k⟦1⟧`; `k[u]`; `Γ = 0` bimodule case | δ-degree in `M` is `n − s`; `H⁰ = ker(E₁^{0} → E₁^{1})`; `H^{−1} = k`; bimodules over `Λ ⊗ B` on a module | holds; terms undefined, route elided | C02, C03 |
| Headline 1 (BCL localization) | `k[x]`, `Λ(t)`, `k × k`, `e = (1,0)` | `k[x,x⁻¹]`; `0`; `k` | holds; not statable, named in docstring | none |
| Headline 3 (Toën vs Drinfeld) | `I_k`; quiver `1 → 2` | `L_S I_k ≃ k`; both sides `Dᵇ(k)` | holds; not statable, named in docstring | none |
| §6.1 bar resolution | `ℤ[ε]/(ε²)`, `M = N = ℤ`; open revision's fourth Check | `Tor_n = ℤ` for all `n`; Check is for right modules | holds | N01 |

- Source locators checked against the text: 40 (BCL 22, Drinfeld 8, Toën 6, Balmer 4), plus the theorem number of Neeman 2.1 and the section of Benson–Iyengar–Krause.
- Library declarations opened at the pin: Mathlib `CategoryTheory/Triangulated/Generators.lean` (`triangEnvelopeIter` takes retract closures); Tau Ceti `CategoryTheory/Triangulated/VerdierLocalization.lean` (`exists_map_comp_eq_map`, `exists_comp_eq_zero_of_map_eq_zero`), `CategoryTheory/DG/QuasiEquivalence.lean`, `CategoryTheory/DG/Basic.lean` (`dgHomComplex`), `CategoryTheory/DG/Functor/Category.lean` (`DGFunctor.instDGCategory`); 22 further cited names located by file.
- Cross-roadmap citations resolved: DGAInfinity on main (Conventions 3–8, §§1.2, 1.3, 2.4, 3.1, 3.4, 3.5, 5.1, 5.2, 5.4, 5.5, 6.3, 6.4, 7.1, 7.2, 8.1, 8.4); ModelCategories at its open head (§§1.4, 3.3, 3.4, 3.5, 4.1, 6.1, 6.4); AdjunctionsAndLocalizations §2.4 and StableInfinityCategories §6.3 at their open head; RealizationAndSimpleMindedCollections Layers 5–6 at its open head; EnhancedDerivedSheaves E5:abstract.6 only at the head of its open revision, which the description names.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing in the pull request lies outside the roadmap folder. The automatic checks all passed.
- Elaboration of `Suggested.lean` at the pins: nine `sorry` warnings and nothing else. The elaborated types of all 13 declarations were compared with the README: every theorem carries its instance binders and `hS`; `torsion` and `cones` keep exactly the binders their bodies use. Nothing changed.
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `aesop`) closes none of the nine theorems.
- Overlap check: read DGAInfinity (main), RationalHomotopyModels, StablePeriodicCurved (main), ModelCategories, DerivedInfinityCategories, EnrichedLocalization, SimplicialCategories, RealizationAndSimpleMindedCollections and the open revision of EnhancedDerivedSheaves; shared objects and owners: DG quotients, derived categories, Morita theory, Hochschild cochains and `A∞` formality belong to DGAInfinity and are cited; the counit bar resolution belongs to EnhancedDerivedSheaves and is cited; the model structure on commutative DG algebras in characteristic zero belongs to RationalHomotopyModels and is a different object; nothing else is shared.
- Description read against the head: title and every sentence agree with the folder (new roadmap, suppliers, the two Layer 6 conventions, the Lean contents).

Downstream use: derived localization `L_S A`, 7 clauses: DG algebra → `TauCeti.IsDGAlgebra`; classes `S ⊆ H(A)` → `TauCeti.IsDGAlgebra.Cohomology`; derived under-category → §1.2 with ModelCategories §3.3; `S`-inverting → §2.1; units of `H(B)` → Mathlib `IsUnit`; derived free product → §1.2 with ModelCategories §3.5; `H(L_S A) ≅ S⁻¹H(A)` in the Ore case → §§2.5, 0.1.

Downstream use: fraction theorem `H* Hom_{C_S}(X, Y) ≅ S⁻¹ H* Hom_C(X, Y)`, 8 clauses: small DG category → `TauCeti.DGCategory`; `H*(C)` → §0.3; `Z*(H*(C))` → §0.3; denominator set → Convention 6, §0.2; `pretr C` and cones → DGAInfinity §5.4; Drinfeld quotient → DGAInfinity §7.1; full subcategory → `TauCeti.DGFullSubcategory`; the isomorphism → §5.1 relative form with DGAInfinity §7.2.

Downstream use: formality and rigidity in a weight grading, 7 clauses: `Γ`-graded DG category → Convention 7; weight `(w, ω)` and δ-degree → Convention 7; truncation zigzag → §6.7, in Lean as `exists_quasiEquivalence_zigzag_of_isZero_homology` (elaborates; needs `ω : C → ℤ` only); derived end → §6.5; invariance under the zigzag → §6.6; `Γ`-graded bimodule and equivariant quasi-functor → used undefined (C02); natural families on `H^{δ=0}` → §6.8.

Source independence: 40 passages compared with 4 sources (Braun–Chuang–Lazarev, Toën, Drinfeld, Balmer), none shared beyond forced phrases of a few words; largest share Braun–Chuang–Lazarev, 50 of 98 locators; contents compared with Braun–Chuang–Lazarev: independent (Layer 2 draws on its Sections 3, 4.2, 5, 6 and 9 out of order, Layer 3 on Sections 4, 5.2 and 7, and Layers 0, 1, 4, 5 and 6 rest on other sources).

Research link: Layers 2–3 formalize Braun–Chuang–Lazarev's derived localisation (2018); Layer 4 Toën's localization of dg-categories (2007) against Drinfeld's DG quotients (2004); Layer 5 carries Balmer's central localization (2010, Theorem 3.6) to DG categories; §6.6 extends Keller's derived invariance of the Hochschild complex (2003). Rests on the README's references and on those texts, which I read.

## Not verifiable

- Hovey, *Model categories*, Theorem 2.3.11 and Section 2.3 (§1.1): no text read; the theorem number is confirmed only through the citation in Braun–Chuang–Lazarev, Section 2.
- Schwede–Shipley, Theorem 4.1(3): the published number is confirmed only through the same citation.
- Stenström, Năstăsescu–Van Oystaeyen, Tabuada, Krause, Dwyer, Hovey–Palmieri–Strickland, Pauksztello and Nicolás–Saorín: outside the sample and not opened this round. Keller's text was opened for its section numbers only; §6.6 cites it without a locator.

## Source issues

- **Misprint** in Braun–Chuang–Lazarev (arXiv:1505.01146v3) at Example 5.18, p. 32: the source says `t` becomes invertible in the localisation of `A`, before `A` is introduced; it should be the localisation of `B`; affects nothing.

## For the human reviewers

- No cited source states the Layer 5 fraction theorem for DG categories with central denominators of nonzero degree or bidegree; the README assembles it from Balmer 2010, Theorem 3.6, and Drinfeld's quotients (README §§5.1–5.2).
- §§6.7–6.8 (truncation formality in a weight grading, the rigidity lemma) cite no source; the README gives its own proof routes, which I checked.
- Keller's *Derived invariance of higher structures on the Hochschild complex* is cited as a 2003 preprint; it and Balmer's article were read on their authors' pages.
- The pull request description states that the roadmap was drafted with Claude Opus 5.5 and has not yet been reviewed by a human.
