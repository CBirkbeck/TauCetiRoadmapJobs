# Review of LocalizationOfDGCategories (pull request #3788 at 85fb2df)
**Verdict:** needs changes

**Summary.** Changes are needed, on two points of supply and ownership; the mathematics, recomputed over the whole folder, holds. Every section of ModelCategoryTheory Part ModelCategories that Layers 1 and 4 cite is cited by a number that roadmap does not have, or has for another subject, now that it is on main (R01); and the model structures of Layer 1 with Toën's description of `Hqe` are also owned by the open roadmap DGAndStableInfinityCategories (R02). There are three small corrections, two format notes and one question, none blocking. The sources now cited for §§5.1–5.4 and 6.7–6.8 say what the README attributes to them; the unpublished status of one of them is left to the human reviewers.

## R01 (P2) — Layers 1 and 4 cite seven sections of ModelCategoryTheory Part ModelCategories by numbers that roadmap does not have, or has for another subject

Layer 1 rests on that roadmap for the small object argument, combinatorial model categories, transfer, under-categories, left properness and homotopy pushouts, and an implementer who follows the `*Needs:*` lines of §§1.1, 1.2, 1.3 and 4.1 finds none of them where the README points. Part ModelCategories is on main with six layers: 1 deriving functors (1.1–1.3), 2 Quillen functors (2.1–2.4), 3 homotopy colimits (3.1–3.3), 4 classes of model categories (4.1–4.3), 5 induced structures (5.1–5.3), 6 diagram categories (6.1–6.2). It has no §1.4, §3.4, §3.5 or §6.4; its §6.1 is "Projective and injective model structures" on diagram categories, its §3.3 is "Properness", its §4.1 is "The three classes". The names `exists_transferred` and `modelCategoryUnder` of the supplier contracts (lines 1287–1291) occur neither in that roadmap nor in the pinned libraries. Fourteen citations on lines 295–344, 560 and 630 are affected, and the supplier-contract subsection.

Where the content is, as I read main: the small object argument is ModelCategoryTheory Part WeakFactorizationSystems §2.1; cofibrantly generated and combinatorial model categories and the recognition theorem are Part ModelCategories §4.1; right-induced (transferred) structures and the path-object criterion are §§5.1–5.2; the Quillen adjunction between `Under X` and `Under X'` by pushout along a map is §2.1, on Mathlib's `ModelCategory.under`; left properness is §3.3; homotopy cocartesian squares and their invariance are §3.2; Quillen adjunctions and derived functors are §2.1. So the `*Needs:*` line of §1.1 would read "ModelCategoryTheory Part WeakFactorizationSystems §2.1; ModelCategoryTheory Part ModelCategories §4.1", that of §1.2 "Part ModelCategories §§2.1, 3.2, 3.3, 5.1, 5.2", that of §1.3 "Part WeakFactorizationSystems §2.1; Part ModelCategories §§4.1, 5.1, 5.2", and §4.1 and the Layer 4 Dependencies "§3.2"; the in-text citations (lines 295, 310–311, 318, 321) and the subsection "From ModelCategoryTheory, Part ModelCategories" change with them, and the two declaration names go.

## R02 (P2) — The projective model structure, Tabuada's model structure with `Hqe` and `Hmo`, and Toën's description of `Hqe` have two owners

"This roadmap owns … the projective model structure on complexes of `k`-modules, the model categories of DG algebras and of DG categories, … `Hqe` and `Hmo` with small Homs, and Toën's description of `Hqe`" (Scope and ownership, lines 1168–1171; §§1.1, 1.3, 1.4). The open roadmap DGAndStableInfinityCategories (pull request #7173, `TauCetiRoadmap/DGAndStableInfinityCategories/README.md`) states the same three objects in its §§1.1, 1.3 and 5.1, adds the Morita model structure behind `Hmo` in its §1.5, and says in the first bullet of "Overlaps and consumers" of its Scope that LocalizationOfDGCategories states the same projective model structure, the same Tabuada model structure and Toën's description, and that "These statements are owned here (§§1.1, 1.3 and 5.1). This roadmap does not use it." Neither README cites the other for them, so whichever merges second plans again what the first owns. A third open roadmap, ModelCategoryTheory Part EnrichedHomotopyTheory (pull request #5440), already points to §1.3 here for the model structure on DG categories.

One of the two texts has to cite the other. This roadmap is the one the merge order lists, and it is the one already cited, so the smaller change is for DGAndStableInfinityCategories to cite §§1.1, 1.3 and 1.4 here and keep what it adds (monoidal properties, the Morita model structure, `Hqe_∞` and `Hmo_∞`); this README then needs one sentence under "Owned elsewhere" saying so, and §1.3's clause on `Hmo` "and of its Morita localization" either constructs that localization or cites its owner. If the other roadmap is to own them instead, §§1.1, 1.3 and the first statement of §1.4 here become citations of it, and it merges first.

## C01 — Two sentences of the description describe suppliers as open that are on main

"ModelCategoryTheory Part ModelCategories (open PR 2269)": that pull request is closed, and the roadmap reached main through #4660. "a section added by the open revision #3923 of EnhancedDerivedSheaves, which therefore merges first": #3923 is merged, and E5:abstract.6 is on main. Text that would be right: "It builds on … ModelCategoryTheory Part ModelCategories and, for the identification in §6.1, EnhancedDerivedSheaves E5:abstract.6, both on main." The description also does not mention the overlap of Layer 1 with DGAndStableInfinityCategories (R02); a sentence saying which of the two owns the model structures belongs there once that is settled.

## C02 — §6.3 proves that four maps are homological epimorphisms from §§2.4, 4.2 and 5.3, which its `*Needs:*` line does not list

The last sentence of §6.3 (lines 856–857) takes its inputs from "§§2.4, 4.2, 5.3; Drinfeld, Proposition 4.6(ii)", while the `*Needs:*` line reads "§6.1; DGAInfinity §5.1" (line 858); the Drinfeld quotient functors also need DGAInfinity §7.1. Scheduled from that line, §6.3 comes before the three sections it collects. Adding "§§2.4, 4.2, 5.3; DGAInfinity §7.1" creates no cycle: §§2.4 and 4.2 prove the bimodule quasi-isomorphism and the full faithfulness themselves and only name §6.3 for the term, and §5.3 needs §6.1 alone.

## C03 — The projectivity hypothesis of §6.8 is needed by the route given, not by the statements

§6.8 assumes that the modules `H^{δ=0}(X, Z)` are projective over `k` (line 1056) and uses it only to make `End^Π` over `H^{δ=0} C` compute the derived end. The rigidity lemma holds without it. For `Γ = 0`, `ω = 0`: replace `Λ = H⁰(C)` by a cofibrant `Λ̃` in nonpositive degrees; `Λ̃ ⊗ Λ̃ᵒᵖ` is then in nonpositive degrees, its derived category has the standard t-structure, `Λ` lies in the heart and `M` in the part with cohomology in degrees `≥ 0`, so `RHom(Λ, M)` has no negative cohomology and `H⁰` is `Hom_{Λ ⊗ Λᵒᵖ}(Λ, H⁰M)`, the natural families. This is the argument of the source cited, whose Proposition 2.5.1 and Lemma 2.5.5 ask only for a homotopically flat replacement. The README would either drop the hypothesis, with that route, or say that it is a hypothesis of the filtration argument only.

## N01 — §6.1 (lines 816–822) cites the fourth Check of EnhancedDerivedSheaves E5:abstract.6 for left `C`-modules and `B(C, C, N)`; that Check is stated for right `C`-modules and `B(N, C, C)`, so say that it is applied to `Cᵒᵖ`.

## N02 — In Worked example 5 the line "equivalent to `Dᵇ(k)`, agree (§§4.3–4.4)." (line 1156) is not indented and falls out of the list item.

## Questions for the author

- §0.3 says that the restriction `Z*(H⁰(pretr C)) → Z*(H*(C))` "is not surjective in general" (line 250). For a formal `C` it is surjective, so a witness must be non-formal; which example or source is meant? I found no locator and did not construct one. Layer 5 no longer depends on the answer, since its denominators are taken in `Z*(H⁰(pretr C))`.

## Verified sound

The previous round stopped at the scope check; the round before it accepted the head `8384736`. Its three small corrections are repaired at this head (the Check of §4.1 names the strict pushout and computes `k[x, x⁻¹]/(x − 1) ≅ k`; Convention 7 defines `Γ`-graded bimodules and `Γ`-equivariant quasi-functors; the route of §6.8 moves `M` by the equivalence of derived categories of bimodules); its two format notes stand as N01 and N02.

| Statement | Instances tried | Values computed (README / check) | Result | Change |
|---|---|---|---|---|
| §0.4 localized graded Hom modules | Balmer, Construction 3.5; `k[t]`, bidegree `(−2, 2)` | degree-zero part of `S⁻¹Hom•` is Balmer's `S⁻¹K`; `k·tʲ` in bidegree `(−2j, 2j)` | holds | none |
| §1.2 model category of DG algebras | BCL Def 2.1, 2.5, 2.12, Prop 2.6, Thm 2.14; `ℤ/2 ∗_ℤ ℤ/2` | cofibrant ⇒ flat, flat ⇒ left proper, as stated; strict product `ℤ/2`, derived has `Tor₁` in degree `−1` | holds; supplier ids wrong | R01 |
| §1.3 model category of DG categories | Toën Def 2.1(4), Prop 2.3(1)–(3); Drinfeld 13.5, 3.5; contractible groupoid | fibrations: surjective on Homs and lifting `H⁰`-isomorphisms; replacement identity on objects; `k → {X ≅ Y}` quasi-equivalence | holds; two owners, supplier ids wrong | R01, R02 |
| §1.4 quasi-functors | Toën Def 4.1, Cor 4.8, 4.9; Drinfeld 14.16.1 | `[C, D]` ↔ classes of right quasi-representable `C ⊗^L Dᵒᵖ`-modules; `[1, C]` ↔ classes of `[C]` | holds; two owners | R02 |
| §2.3 non-derived localization | BCL Def 3.12, 3.13, Prop 3.15, Thm 4.18; `k[x]` | `A[S⁻¹] ≅ A ∗_{k⟨S⟩} k⟨S, S⁻¹⟩`; three equivalent conditions for zero differential; `k[x, x⁻¹]` flat | holds | none |
| §2.4 homotopy and homological epimorphisms | BCL Prop 3.17, Prop 4.3 | homotopy epimorphism; `S`-inverting ⇔ `S`-local (left modules there, right here) | holds | none |
| §2.5 cohomology of `L_S A` | BCL Thm 5.1, Cor 5.2, Thm 5.3, 5.8, Prop 5.14, Cor 5.16, Rem 5.17, Prop 6.1, Cor 3.24; `k⟨x, y⟩` | each as in the source; `xᵐ y = v x` unsolvable; `y x⁻¹ y` not a left fraction | holds | none |
| §3.1 local modules | BCL Def 4.2, 4.4, Prop 4.14, Cor 4.15, 4.27, 4.29, Thm 4.26; `k[x]/(x)`, `k[x]` | localization `0`; `k[x]` has `x` injective, not bijective | holds | none |
| §3.3 compact objects | Neeman Thm 2.1; BCL Thm 7.3, Prop 7.6 | fully faithful with thick closure of the image; `Ho(A-Mod_S) ≃ D(REnd(A/S))`, `S` finite | holds | none |
| §4.2 modules over `L_S C` | Toën Thm 7.2(1), Cor 7.6, Cor 8.8 | `RHom_c(Ĉ, D̂) ≃` bimodules; quasi-fully faithful, image the functors inverting `S` | holds | none |
| §5.1 central localization, both forms; Lean block | Benson–Iyengar–Krause 2015 Lemma 3.5; `Perf(ℤ)`, `𝒢 = {ℤ}`; `S = {1}`; `0 ∈ S` | `T_{Z(Φ)} = Thick(X//r)`, `Hom*[Φ⁻¹] ≅ Hom*_{T/T_Z}`; `ℤ_(p)`, `ℚ`; `J = 0`; `J = T` | holds | none |
| Headline 2, §5.2 fraction theorem | `End = k[t]`, `\|t\| = −2`; two-object `k[s]` example; universal property by Drinfeld's quotient | `k[t, t⁻¹]` in even degrees; `S⁻¹(k[s]/(s)) = 0`, `k[s, s⁻¹]`; factorization through `pretr C / B_S` unique | holds | none |
| §5.3 modules and Kan extensions | `k[x]`, `M = k[x]/(x²)`, `M = k[x]`; flatness of `S⁻¹H*C(X, −)` | `0 = S⁻¹H(M)`; `k[x, x⁻¹]`; filtered colimit of shifted representables, Künneth collapses | holds | none |
| §5.5 one-object categories | BCL Thm 5.3; `k[t]`, `\|t\| = −2` | `H(A) ⊗_{k[S]} k[S, S⁻¹]` / `k[t, t⁻¹]` from §5.2 | holds | none |
| §6.1 bar resolution | `ℤ[ε]/(ε²)`, `M = N = ℤ`; EnhancedDerivedSheaves E5:abstract.6 fourth Check on main | `Tor_n = ℤ` for all `n`; that Check is for right modules | holds | N01 |
| §6.3 homological epimorphisms | Pauksztello Thm 3.9 (1), (6); Nicolás–Saorín §4 | `S ⊗^L_R S → S` iso ⇔ `D(S) → D(R)` full embedding; DG-category form | holds; Needs incomplete | C02 |
| §6.4 base change, Check 2 | `End(ℤ →p ℤ)`, `D = ℤ/p` | `H* = 𝔽_p[ε]/(ε²)`; in `A/p`, `εψ + ψε = 1`, so `ε ⊗ 1` not graded central | holds | none |
| §6.5 derived ends | Toën Thm 6.1; `k[x]` | `RHom(C, D) ≃ Int` of right quasi-representables; `HH⁰ = k[x]`, `HH¹ = k[x]∂_x` | holds | none |
| §6.6 Morita invariance | `k = ℤ`, `A ≃ ℤ/2`, `M = ℤ/2` | strict: `ℤ/2` against `𝔽₂[u]`, `\|u\| = 2`; derived: `𝔽₂[u]` on both sides | holds over `C ⊗^L Cᵒᵖ` | none |
| Headline 4a, §6.7 formality; Lean headline | Schnürer §2.2 Prop 4, 5; Riche–Soergel–Williamson Lemma 5.5.1; Canonaco–Stellari Lemma 4.5; `ℤ[ε]/(ε²)`, `dε = 2`; §5.4 category | subalgebra `i + n_α − n_β ≤ j`, cocycles on the diagonal; `H = ℤ/2`; `δ(tʲ) = −2j + 2j = 0`; `d(x)z = d(xz)` | holds | none |
| Headline 4b, §6.8 rigidity | Genovese–Lowen–Van den Bergh Prop 2.5.1, Lemma 2.5.5, Prop 3.4.4; column count; shear signs; `M = k⟦1⟧` | column `s` meets `M` in δ-degree `d − s`; `d′ = (−1)^{ω(Z)} d` restores Leibniz; `H^{−1} = k` | holds; projectivity not needed | C03 |
| Headline 1 (derived localization) | `k[x]`; `Λ(t)` over `ℚ`; `k × k`, `e = (1, 0)` | `k[x, x⁻¹]`; `0`; `k` | holds; not statable, named in docstring | none |
| Headline 3 (Toën against Drinfeld) | `I_k`; quiver `1 → 2`; strict pushout for `k[x, x⁻¹]` | `L_S I_k ≃ k`; cone of `h_a` is the simple at `2`, quotient `Dᵇ(k)`; strict pushout gives `k` | holds; not statable, named in docstring | none |
| §§0.1–0.2 graded Ore; Lean declarations | `k[t]`, `\|t\| = 2`; `Λ(t)` over `ℚ`; `ℚ[t]`, `\|t\| = 1`; `k⟨s, t⟩/(st − 1)` | `k·tʲ` in degree `2j`; `t² = 0`, `S⁻¹A = 0`; `ℚ[t, t⁻¹] ≠ 0`; `sⁿB = B`, cancellation fails | holds | none |

- Source locators read against the text: 61 in 12 sources (Braun–Chuang–Lazarev 30, Toën 10, Drinfeld 5, Benson–Iyengar–Krause 2015 4, Genovese–Lowen–Van den Bergh 3, Schnürer 2, Riche–Soergel–Williamson 2, Canonaco–Stellari, Balmer, Pauksztello, Nicolás–Saorín, Neeman 1 each).
- Library declarations opened at the pins: Tau Ceti `CategoryTheory/Triangulated/VerdierLocalization.lean` (`exists_map_comp_eq_map`, `exists_comp_eq_zero_of_map_eq_zero`, `isZero_obj_iff`, `trW_isInvertedBy_iff`, `trWLocalizerMorphismOfLE`), `CategoryTheory/Triangulated/LocalizingClosure.lean`; Mathlib `Algebra/Homology/ModelCategory/Injective.lean` (scoped instance on `CochainComplex.Plus`), `CategoryTheory/Center/Localization.lean`, `CategoryTheory/Localization/Bousfield.lean`; 20 further cited names located by file. The pins have no projective model structure on complexes, no graded centre and no derived category of DG modules.
- Cross-roadmap citations resolved: DGAInfinity on main (Conventions 3–8, §§1.2, 1.3, 2.4, 3.1, 3.4, 3.5, 5.1, 5.2, 5.4, 5.5, 6.3, 6.4, 7.1, 7.2, 8.1, 8.4, Layer 8 Examples), all present with the subjects cited; EnhancedDerivedSheaves E5:abstract.6 on main; Parts AdjunctionsAndLocalizations and StableInfinityCategories at their open head (Scope only); ModelCategoryTheory Part ModelCategories on main: none of the seven ids holds (R01). The content repository's reader keeps all 100 section citations of the `*Needs:*` and Dependencies lines (84 DGAInfinity, 14 ModelCategories, 2 EnhancedDerivedSheaves); none is dropped as ambiguous.
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout and was not run by me. The other automatic checks pass; nothing in the pull request lies outside the roadmap folder; `metadata.toml` has `core = true`.
- Elaboration of `Suggested.lean` at the pins: nine `sorry` warnings and nothing else. `#check @name` for all 13 declarations compared with the README: every theorem carries its instance binders and `hS`; `torsion` and `cones` keep exactly the binders their bodies use. Nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`) on a copy of the file closes none of the nine theorems.
- Overlap check: read DGAndStableInfinityCategories (open), DGAInfinity (main and its open revision), TensorTriangularGeometryDictionary (main), RationalHomotopyModels (main), RealizationAndSimpleMindedCollections (open), DerivedInfinityCategories (open), and ModelCategoryTheory Parts MonoidalModelCategories and EnrichedHomotopyTheory (open); shared objects and owners: the projective model structure, Tabuada's model structure with `Hqe`, `Hmo`, and Toën's description of `Hqe`, owned here and by DGAndStableInfinityCategories (R02); DG quotients, derived categories, Morita theory, Hochschild cochains and `A∞` formality, DGAInfinity, cited; the graded centre and central localization of a triangulated category, owned here and cited by TensorTriangularGeometryDictionary §§0.3, 5.1; the counit bar resolution, EnhancedDerivedSheaves, cited; monoids in a monoidal model category, MonoidalModelCategories, of which §1.2 is an instance.
- Description read against the head: the summary block and the prose agree with the folder except the two sentences of C01.

Downstream use: derived localization `L_S A`, 7 clauses: DG algebra → `TauCeti.IsDGAlgebra`; classes `S ⊆ H(A)` → `TauCeti.IsDGAlgebra.Cohomology`; derived under-category → §1.2 with Part ModelCategories (ids to repair, R01); `S`-inverting → §2.1; units of `H(B)` → Mathlib `IsUnit`; derived free product → §1.2; `H(L_S A) ≅ S⁻¹H(A)` in the Ore case → §§2.5, 0.1.

Downstream use: fraction theorem `H* Hom_{C_S}(X, Y) ≅ S⁻¹ H* Hom_C(X, Y)`, 8 clauses: small DG category → `TauCeti.DGCategory`; `H*(C)` → §0.3; `Z*(H⁰(pretr C))` and its restriction → §0.3; denominator set → Convention 6, §0.2; `pretr C` and cones → DGAInfinity §5.4; Drinfeld quotient → DGAInfinity §7.1; full subcategory → `TauCeti.DGFullSubcategory`; the isomorphism → §5.1 (cones on generators) with DGAInfinity §7.2.

Downstream use: formality and rigidity in a weight grading, 7 clauses: `Γ`-graded DG category → Convention 7; weight `(w, ω)` and δ-degree → Convention 7; truncation zigzag → §6.7, in Lean as `exists_quasiEquivalence_zigzag_of_isZero_homology` (elaborates; needs `ω : C → ℤ` only); derived end → §6.5; invariance under the zigzag → §6.6; `Γ`-graded bimodule and equivariant quasi-functor → Convention 7; natural families on `H^{δ=0}` → §6.8.

Source independence: 61 passages compared with 12 sources, none shared beyond forced statements of a dozen words; largest share Braun–Chuang–Lazarev, about 50 of about 115 locators; contents compared with Braun–Chuang–Lazarev: independent (Layer 2 draws on its Sections 3, 4.2, 5, 6 and 9 out of order, Layer 3 on Sections 4, 5.2 and 7, and Layers 0, 1, 4, 5 and 6 rest on other sources).

Research link: Layers 2–3 state Braun–Chuang–Lazarev's derived localisation (2018); Layer 4 Toën's localization of dg-categories (2007) against Drinfeld's DG quotients (2004); Layer 5 carries Benson–Iyengar–Krause's cohomological localisation (2015, Lemma 3.5) to DG categories; §§6.7–6.8 are Schnürer's formality (2011) and Genovese–Lowen–Van den Bergh's quasi-functor rigidity (2022). Rests on those texts, which I read.

Scope: mainstream mathematics — Braun–Chuang–Lazarev, Adv. Math. 328 (2018); Toën, Invent. Math. 167 (2007); Drinfeld, J. Algebra 272 (2004); Benson–Iyengar–Krause, Math. Proc. Cambridge Philos. Soc. 158 (2015); Schnürer, Math. Z. 267 (2011). Rigidity (§6.8) rests on an unpublished preprint with these refereed notions. Last two venues verified in Crossref.

## Not verifiable

- Hovey, *Model categories*, Theorem 2.3.11 and Section 2.3 (§1.1): no text read; the number is confirmed only through its citation in Braun–Chuang–Lazarev and in DGAndStableInfinityCategories.
- Schwede–Shipley, Theorem 4.1(3) (§1.2): the arXiv version I could read is numbered otherwise; the published number is confirmed only through citations of it.
- Schnürer, Riche–Soergel–Williamson, Canonaco–Stellari, Benson–Iyengar–Krause 2015 and Genovese–Lowen–Van den Bergh were read in their arXiv versions (v1, v1, v3, v2, v1); the numbering cited agrees with those, and I did not compare it with the printed articles.
- Benson–Iyengar–Krause 2008, Section 4 (Convention 5), Stenström, Năstăsescu–Van Oystaeyen, Tabuada, Krause, Dwyer, Hovey–Palmieri–Strickland: not opened this round. Keller's preprint is cited in §6.6 without a locator.
- The section check could not be run in this checkout.

Automatic checks set aside as false positives: the section check's report that EnhancedDerivedSheaves has no section E5:abstract.6 (the branch's copy of that roadmap predates the section, which is on main); and its reason "no roadmap has that name" for the ModelCategories citations, an artefact of the same old tree, although those citations do fail on main for the reason given in R01.

## Source issues

- **Misprint** in Braun–Chuang–Lazarev (arXiv:1505.01146v3) at Example 5.18, p. 32: the source says `t` becomes invertible in the localisation of `A`, before `A` is introduced; it should be the localisation of `B`; affects nothing.

## For the human reviewers

- Genovese–Lowen–Van den Bergh, arXiv:2212.12564, carrying §6.8 for `Γ = 0`, is an unpublished preprint (no journal record in Crossref); the README derives the δ-graded §6.8 and the bigraded §5.4 from the cited ungraded statements.
- Keller's *Derived invariance of higher structures on the Hochschild complex* is cited as a 2003 preprint, and Balmer's article was read on its author's page.
- The description states that the roadmap was drafted with Claude Opus 5.5 and has not yet been reviewed by a human.
