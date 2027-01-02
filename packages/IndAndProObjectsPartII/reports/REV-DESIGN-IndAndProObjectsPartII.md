<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50484#issuecomment-8309763308 -->
Review (claude) of 1e5a1d7

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: category theory. Central notions: KS06 (Springer, 2006; not opened), Isa02 (arXiv; journal not verified), Stacks. Headlines 1 and 3 are carried in part by OAI26lib (maintainers' decision 1). The regular criterion and the additive structure for every preadditive category have no refereed source cited and are not in that development.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 19 passages compared with 4 sources (14 locators and 5 routes: §0.1 against Gran21's proof of Theorem 1.11, §5.6 against Isa02 Remark 3.5, §1.4 against Stacks Definition 26.1, §§4.4 and 6.4 against the Lean of OAI26lib), none shared beyond formulas; largest share OAI26lib, 21 of 41 locators; contents compared with OAI26lib and with Isa02: independent (OAI26lib is a set of Lean files with no chapters, and the layers cut across them; Isa02's nine sections are cited from Layers 1, 3 and 5 out of order).

**Research link:** Layers 1–6 are the calculus of ind- and pro-objects of Kashiwara–Schapira (2006) and Isaksen (2002), in the generality the Lean development of the OpenAI Math Release (2026) uses for the Birch–Swinnerton-Dyer formula for abelian varieties; README Summary and sources OAI26lib, Isa02.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Four sentences say OAI26lib proves a statement that it proves only under hypotheses the statement drops

   The Conventions define "proved in OAI26lib" as proved "at the stated generality or a more general one", so an implementer who reads these sentences will expect to port the formal proof and will find that it does not reach the statement. I opened the files at the commit the manifest records.

   - §6.2, "The preservation of finite limits and finite colimits is proved in OAI26lib (IndExact.lean, the preservation instances for Ind.map and Pro.map)". The statement says "`D` need not have finite limits". The four instances assume finite limits, respectively finite colimits, in `D` as well as in `C` (OAI26lib IndExact.lean lines 186, 191, 313 and 318 of the extraction: `[HasFiniteLimits C] [HasFiniteLimits D]`, `[HasFiniteColimits C] [HasFiniteColimits D]`).
   - §6.2, "and so is the consequence for all small colimits and limits (All.lean, …)". The two instances again assume `[HasFiniteColimits D]`, respectively `[HasFiniteLimits D]` (All.lean lines 104 and 110); the statement asks nothing of `D`.
   - §6.4, "The global statements are proved in OAI26lib (All.lean, preservesColimits_of_finite_and_filtered and preservesLimits_of_finite_and_cofiltered)". The statement says "`C` need not have filtered colimits" and speaks of the colimits "that exist". The two lemmas assume that `C` has all filtered colimits, respectively cofiltered limits, of the size and that `F` preserves them (All.lean lines 83–84 and 91–92: `[HasFilteredColimitsOfSize.{w, w} C]`, `[HasCofilteredLimitsOfSize.{w, w} C]`).
   - §4.4, "Statements 1–5 and the limit form of statement 6 are proved in OAI26lib (… isIso_lim), and statement 7 there too (IsProIso.isIso_pro)". Statements 1–5 are there as stated. `isIso_lim` (ProIso.lean line 148) assumes `I` cofiltered or empty and that both limits exist, and concludes only that the map of limits is an isomorphism; statement 6 is for every `I` with the square-completion property (a category with pullbacks, for instance), gives the bijection of cones and transfers existence from one limit to the other. `isIso_pro` (line 186) assumes `I` cofiltered or empty and all limits of shape `I` in `Pro C`; statement 7 assumes one of the two limits.

   The statements themselves are true (rows 4.4(6), 6.2 and 6.4 of the table below), and their written routes cover the general forms, so only the attribution changes. The smallest repair uses the design's own second form: "OAI26lib proves the case in which `D` also has finite limits, respectively finite colimits" (both sentences of §6.2); "OAI26lib proves the case in which `C` has all filtered colimits, respectively cofiltered limits, of shapes in `Type w`" (§6.4); "OAI26lib proves the case of statement 6 in which `I` is cofiltered or empty and both limits exist, and the case of statement 7 in which `Pro C` has all limits of shape `I`" (§4.4); each followed by "the rest of the statement rests on the route". These are filed statuses (the filed text, §6 and §4, board issue 50378, gives these locators as "general") that the named development does not bear out; the repair's row for those sections reads `corrected: R01`.

**Summary.** Possibly out of scope: two headline theorems (the regular criterion, the additive structure for every preadditive category) rest on no refereed source and on no formal development. The mathematics of the design is sound: every statement, Check and worked example I computed holds, all 117 cited library declarations exist at the pins, and the sampled locators are right. One finding blocks: in §§4.4, 6.2 and 6.4 the text says that the formal development OAI26lib proves statements which it proves only under extra hypotheses that the statements expressly drop. There are three small corrections and one format note, none blocking.

## C01 — §1.2 says the formal development treats "limits of arbitrary diagrams in `Pro C`"

The last sentence of §1.2 reads as a claim about diagrams of any shape. The two lemmas it names (OAI26lib Presentation.lean lines 165 and 170) are for limit cones over a cofiltered essentially small index; what is arbitrary is the pro-objects in the diagram, which need not be constant. §1.4 says it correctly ("for diagrams over essentially small filtered, respectively cofiltered, index categories"). Would read: "for limits of cofiltered essentially small diagrams of arbitrary pro-objects".

## C02 — The Check of §2.4 justifies itself by a property of `Y_k` that the section's hypotheses do not mention

The Check says that the diagram `ℤ → 0` has epimorphic transition maps. The hypotheses of §2.4 are on the transition maps of the `X_i` and of `Q`, not of `Y_k`, so a reader cannot tell from the Check that it lies inside the section's hypotheses. It does: `X_i` is indexed by one object with its identity, and `K` may be taken with one object. Say that instead (the example and its conclusion are right).

## C03 — The manifest's `cited_for` lists sections that cite nothing from the source

In `packages/IndAndProObjectsPartII/sources.toml`, KS06 is recorded as cited for 6.3, and OAI26lib for 1.5 and 4.2; §§1.5, 4.2 and 6.3 of the README name neither (§1.6 mentions the development's `FiniteObs.ext` only to say it is not the criterion of §1.5). Drop the three entries, or add the citation where one is meant.

## N01 — Anonymous instances are identified by a line number of a library file

Seven places (§§1.4, 6.1, 6.2 and the supplier contracts) identify an anonymous instance as "the instance of `<file>` at line 132" and the like. The lines are right at the pin (I opened lines 132, 236 and 243 of `Mathlib/CategoryTheory/Limits/Indization/Category.lean`, line 115 of `IndObject.lean`, line 61 of `TauCeti/CategoryTheory/Presentable/Ind.lean`), but they move with the next commit to the file. The supplier contracts already say what each instance gives; citing the file and that description alone would survive.

## Questions for the author

- Is there a refereed statement of the regular criterion of §3.3, at least for abelian categories (the appendix of Artin–Mazur or Chapter 8 of KS06 are the places I would look)? I opened neither, and the README cites only Isa02 §5 "compare". The design's report says the criterion is taken to be new in this form.
- The README gives Isa02 as published in Fund. Math. 175 (2002); the arXiv text does not show it and the manifest says the published numbering was not checked. Is the numbering of Theorems 3.1 and 3.3, Remark 3.5 and Definition 8.1 the same in print?
- The Scope section says §0.1 "belongs with the regular categories of BicategoriesOfRelations Layer 4". That roadmap is a board package whose README is not in this checkout; I could not confirm what its Layer 4 holds.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1(2),(3) | `x ↦ 2x` on `ℤ/4` in groups | kernel `{0,2}`, image factorization `ℤ/4 → ℤ/2 → ℤ/4` with `1 ↦ 2`; inclusion `{0,2} → ℤ/4` not surjective | regular epi = surjective, as stated | none |
| 1.3 Hom formula | finite sets, `F_n = {0,…,n}`, `P` a point | `Hom(y(P), “colim” F) = colim_j F_j = ℕ`; `Hom(“colim” F, y(P)) = lim_i 1 = 1`; swapped formula gives `lim_j F_j = F_0`, 1 element | limit outside, colimit inside | none |
| 1.3 on `F = G` | same `F` | `lim_i colim_j Maps(F_i, F_j) = lim_i Maps(F_i, ℕ) = Maps(ℕ, ℕ)` | example right | none |
| 1.4(4) pro form | finite sets, `Z_k = c({0,1}ᵏ)`, target `P = lim Z` | `id_P = u ∘ π_k` would force `pr_{k+1} = h ∘ pr_k` on some `{0,1}ⁿ`: image of the left has `2ᵏ⁺¹` points, of the right at most `2ᵏ` | constant target needed | none |
| 1.4(5) | one object, `End = {1, e}`, `e² = e` | retract `R` of `y(*)`: `End(R) = e·End(*)·e = {e}`, 1 element, `End(y(*))` 2 elements | idempotent completeness needed | none |
| 1.5(2) | tower `ℤ ←p ℤ ←p ⋯`; tower `ℤ/pⁿ`; one-object index | `g : ℤ → ℤ/p`, `g′ = 0`: `g ∘ p = 0 = g′ ∘ p`, `g ≠ g′`, so (a), (b), (c) all fail at stage 0; surjective tower: all hold; one object: `π` an isomorphism | three conditions agree | none |
| 1.5(2) (a)⇒(c) | symbolic | `g Y(a) = g′ Y(b)`, `e` with `ae = be`: `g Y(ae) = g′ Y(ae)`, cancel | route right | none |
| 1.6 uniqueness | one object, `End = (ℤ, ·)`, `σ` swapping the primes 2 and 3 | `a +′ b = σ⁻¹(σa + σb)`: `a(b +′ c) = ab +′ ac` since `σ` is multiplicative; `1 +′ 1 = σ⁻¹(2) = 3 ≠ 2` | uniqueness is relative to the structure of `C`; no biproducts in `Pro C` | none |
| 1.6 sum formula | tower `ℤ/pⁿ`, `f` = id at stage 1, `f′` = projection at stage 2 | `f = f′ = π_1`; formula at stage 2 gives `c(2·proj) ∘ π_2 = 2f` | consistent | none |
| 2.1 | `P = c(ℤ)`, `Q(k) = c(ℤ/pᵏ)` along `×p` | `colim_k ℤ/pᵏ = ℤ[1/p]/ℤ`; limit over the same poset is the value at `k = 1`, `ℤ/p` | outer colimit | none |
| 2.4 | `X_i = ℤ` (one object), `Y_k = (ℤ → 0)` on `b₁ → b₀` | `“lim” Y_k ≅ c(ℤ)`; `0` and `id` both have coordinate the unique element of `Hom(ℤ, 0)` at `b₀`, differ at `b₁` | one representative does not determine `φ` | C02 |
| 3.3 regular criterion | symbolic; zero-transition tower `→ 0`; `c(2)` on `ℤ` in groups | `Hom(“lim” E, c(T)) = colim_k Eq(Hom(F_k,T) ⇉ Hom(R_k,T)) = Eq(colim ⇉ colim)`, so `“lim” ε` is a coequalizer; mono + regular epi ⇒ iso. Tower: no mono component, formal limit iso. `c(q)c(2) = c(0) = c(0)c(2)`, `c(q) ≠ c(0)` | holds; speaks of some representation; mono not epi | none |
| 3.4 | `n = 0`; finite sets, `“colim”{0,…,n} → y({0})` | out of `y(∅)`: 1 and 1; out of `y({0})`: `ℕ` and 1 | all `A` needed | none |
| 4.1 necessity | symbolic | `π_i β = c(r′)π_j`; `r′G(e)α_k = F(d)`, `α_i r′ G(e′) = G(d′)`; `r = r′G(es)`: `rα_m = F(ds)`, `α_i r = G(d′s′) = G(ds)` | witness obtained | none |
| 4.1 sufficiency | symbolic | `F(u) r_i G(pb) = F(u a_i p) s = F(a_{i′} q) s = r_{i′} G(qb)` using only `α_k s = G(b)` | cone, inverse | none |
| 4.1 Checks | zero tower; `×p` tower; `0 → const ℤ`; sets `F_n = {k ≥ n}` | `r = 0`: `0 = F(a)`, `0 = G(a)`; `×p`: needs `0 = pᵐ` on `ℤ`; `α_i r = 0 ≠ 1`; `r ∘ α_j` constant, inclusion `F_j → F_i` not | as stated | none |
| 4.2 | types | `r : G_i → F_j`, `rα_i : F_i → F_j = F(a)`, `α_j r : G_i → G_j = G(a)` | direction right | none |
| 4.3 | definition at the pin; `×2` on `ℤ/2ⁿ` and `ℤ/3ⁿ` | `HasScaledProInverse f r`: `f_i ≫ g = r • X(u)`, `g ≫ f_j = r • Y(u)` with `u : i ⟶ j`, `g : Y_i ⟶ X_j`; kernel `{0, 2ⁿ⁻¹}` with `2ⁿ ↦ 0`, pro-zero; cokernel constant `ℤ/2` | comparison right | none |
| 4.3, cone criterion | `α : const V → F` in 4.1 | `r α_j = 1_V`, `α_i r = F(a)`; Tau Ceti: one `i`, `g` with `g ∘ leg_i = 1`, `∀ j ∃ k, a, b`: `leg_j g F(a) = F(b)` | one-stage form of the same | none |
| 4.4(3),(4),(5) | symbolic | `t = F(a) s β_k`: `tα_k = F(ab)`, `α_i t = G(ab)`; `t = α_i r G′(b)`: `tβ_k = G(ab)`, `β_i t = G′(ab)`; `rG(b)α_k = F(ab)`; `rG(d)α_{Pk′} = F(ud) = F(Pb)` | hold | none |
| 4.4(6) | cospan `1 → 0 ← 2` in sets; symbolic | witnesses at all three objects; `lim F = ∅`, `lim G` a point. With squares: `r s_j = F(ab) ρ s_l`, `r′ s_{j′} = F(a′b′) ρ s_l`, `uab = a′b′` | square condition needed; bijection of cones | R01 (attribution only) |
| 5.2 bijection | `θ : Pro Φ → Pro Ψ` | `θ_{c(X)} = c(α_X)`; naturality along `π_i` gives `π_i θ = c(α_{Y_i}) π_i`, projections jointly monic | bijection holds | none |
| 5.3 | `Φ = id`, `F = (ℤ →p ℤ →p ⋯)` | `Hom(y(ℤ[1/p]), “colim” F) = colim Hom(ℤ[1/p], ℤ) = 0`; `y(ℤ[1/p])` has its identity | `Ind Φ ≠ y ∘ colim` | none |
| 5.5 | `Φ = − ⊗ ℤ/p`, `×p` tower `→ 0` | `Φ(F(a)) = pᵐ ⊗ 1 = 0` for `m ≥ 1`, `r = 0` a witness; `Φ(α_i) : ℤ/p → 0` not iso | weaker than levelwise | none |
| 5.6 | `K` discrete `ℕ`; walking isomorphism | two maps differ in every component `n ≥ m` at every stage `m`; images are both the family of maps `c({0}) → c({0,1})` picking 0 | finiteness needed in (1); (3) covers the non-orderable case | none |
| 6.1 | forgetful `Ab → Set` | `Ind Φ(y(0)) = y({0})`, `Hom(y({0}), y(∅)) = ∅` | only filtered colimits | none |
| 6.2 | `Φ = − ⊗ ℤ/2`; `D` without finite limits | `Ind Φ(y(×2)) = y(0 : ℤ/2 → ℤ/2)`, not mono; in presheaves on `D` a filtered colimit of limit cones of representables is a limit cone, and `Ind D` reflects | hypothesis on `Φ` needed; true without limits in `D` | R01 (attribution only) |
| 6.3 | free ⊣ forgetful | unit at `c(S)` is `c(S → ℤ[S])` | consistent with 5.2 | none |
| 6.4 | finite sets ⊂ sets; empty family; empty `K` | infinite `L`: `2^{|R|}` finite against `2^{|L|}`; colimit over `{∅}` of an initial object; the poset of finite `S` contains `∅` | true without filtered colimits in `C` | R01 (attribution only) |

## Duplication and ownership

By object, in the pinned libraries: Mathlib's `CategoryTheory.Regular` has no instance at the pin (the folder `Mathlib/CategoryTheory/RegularCategory` holds `Basic.lean` alone); the only `Preadditive (Ind C)` is that of `Mathlib/CategoryTheory/Preadditive/Indization.lean`; Tau Ceti has `CategoryTheory.Equivalence.mapInd` and `CategoryTheory.Functor.mapPro` and no prolongation `Ind Φ` of a general functor, no prolongation of natural transformations, no isomorphism criterion for a general level map (its criteria are the three that §4.3 compares with), and `TauCeti/CategoryTheory/Limits/Indization/Adjunction.lean` holds only the left adjoint of `y`. In the roadmaps: no match on main or at an open head for regularity of abelian categories or of groups, nor for a preadditive structure on `Pro C`. EnhancedDerivedSheaves (main) owns pro-zero towers and pro-isomorphisms of towers of modules; §4.3 compares with the Tau Ceti declarations and states no tower notion. AdicSpacesPartII §R0.19.9 and §R0.19.11 exist on main as the Scope section says.

Overlap check: read PresheavesAndCompletions (∞-categorical `Ind_κ`, excluded by this roadmap's scope), EnhancedDerivedSheaves (towers of modules; owner of pro-zero towers), EtaleHomotopyTypes (uses the pro-category and its Hom formula, owns neither); nothing shared.

## Supplier order

Dependency check:

```
candidate: IndAndProObjectsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 158 roadmaps, 1110 edges, 0 problem(s)
```

Section check: 48 lines, all of one form, for example

```
UNRESOLVED: TauCetiRoadmap/IndAndProObjectsPartII/README.md:348: IndAndProObjects §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/IndAndProObjectsPartII/README.md:1271: IndAndProObjects §6.1: no roadmap has that name
sections: 48 finding(s) against c36cd47df887
```

No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Every unresolved line cites the base roadmap IndAndProObjects, which is a design on the board and not yet on main, in the merge order or in a roadmap pull request. I read that design and resolved each cited id against it: §1.2 (ind-embedding, formal colimits), §1.3 (pro-objects), §1.4 (limits and colimits, essentially small shapes and finite coproducts and products included), §2.3 (equivalences induce equivalences), §3.1, §3.2 (duality equivalence with its action on `y`, formal colimits and coprojections), §3.3 (translation by duality), §§4.1–4.3, §6.1 (`y` fully faithful, preserving limits and finite colimits), §6.3 (`c`), §6.7 (finite words). Each exists under that id and states what is used; its own Downstream consumers name this Part. The only other supplier is the libraries.

## Verified sound

- Library declarations: all 117 backticked Mathlib and Tau Ceti names of the README opened at the pins, in the namespace the README gives (for example `CategoryTheory.Limits.HasZeroMorphisms.ext` in `Mathlib/CategoryTheory/Limits/Shapes/ZeroMorphisms.lean`, `CategoryTheory.Functor.Full.of_comp_faithful` in `Mathlib/CategoryTheory/Functor/FullyFaithful.lean`, `CategoryTheory.Limits.preservesColimitsOfShape_of_equiv` generated by `to_dual` in `Mathlib/CategoryTheory/Limits/Preserves/Basic.lean`, `CategoryTheory.Functor.Full.mapPro` with hypotheses full and faithful in `TauCeti/CategoryTheory/Pro/Map.lean`, `CategoryTheory.Functor.hasScaledProInverse_of_isProTorsionBy` over a commutative semiring in `TauCeti/CategoryTheory/Functor/ProZero.lean`), and the five anonymous instances.
- Sources, the sampled targets: Stacks Remarks 22.4 and 22.5 (Stacks lines 1552, 1560; §§1.1, 1.3), Definition 26.1 (line 1904; §1.4), Definition 22.1 (line 1508; §4.3), Lemma 26.2 (line 1913; §5.3, a small full subcategory of compact objects, as the README says); Isa02 §1 on dualizing (line 77; §3.4), §2 (line 166), Theorem 3.1 (line 187), Theorem 3.3 (line 216; §3.1), Remark 3.5 (line 266), §5 (line 363), Definition 8.1 (line 550; §1.4); Gran21 Definition 1.9, Examples 1.10, Theorem 1.11 (lines 247, 250–305, 313). OAI26lib: ProIso.lean (§§4.1, 4.4, 5.5), Map.lean and FullyFaithful.lean (§§5.1, 5.3), Presentation.lean (§§1.2, 1.4, 6.1), IndBasic.lean and BSD/P5/Delta/Completion.lean (§1.6), BSD/P4/Wide/Band/Maps.lean (§2.3), IndExact.lean (§3.1), BSD/SharedCat/PIP.lean (§5.4): every declaration the README names exists; the hypotheses differ from the README's statements only as R01 and C01 say. §§1.5, 4.2 and 6.3 cite no source, which the README does not hide.
- Organisation: seven layers ordered by their dependency lines (Layer 3 needs Layers 0 and 1; Layer 5 needs 1, 3, 4; Layer 6 needs 1, 3, 5); no layer is named after a source; every section has a `*Needs:*` line with prerequisites only; no `set_option`, no sorry'd data, no algorithm, no machine path, no pull-request number in the README or the manifest. The plan declares no gap and the README has no "must provide" line.
- Downstream use: the isomorphism criterion for level maps (filed for ArithmeticSectionsAndRefinableOperators), 5 clauses: small cofiltered `I` → Conventions; `“lim” α` → Tau Ceti `TauCeti.Pro.lim`; stage projections and maps to constants → §1.2; witnesses → §4.1; duality for the colimit form → IndAndProObjects §§3.2–3.3.
- Downstream use: the ind-pro Hom formula with composition (filed for BandsAndRealizationOfWideSystemsPartIII), 5 clauses: `Ind(Pro A)` → Mathlib `CategoryTheory.Ind`, Tau Ceti `TauCeti.Pro`; presentations of the stages → `TauCeti.Pro.exists_nonempty_iso_mk`; outer formula → §1.3; inner formula → §1.1; composition → §§1.5, 2.2.
- Downstream use: exactness of prolongations (filed for LocalComparisonAndStableLengthsPartIII), 5 clauses: `Ind Φ`, `Pro Φ` → §§5.1, 5.3; filtered colimits → §6.1; finite limits and colimits → §6.2; abelian structure → IndAndProObjects §§4.2, 4.3; all small colimits → §6.4.

Source independence: 19 passages compared with 4 sources (14 locators and 5 routes: §0.1 against Gran21's proof of Theorem 1.11, §5.6 against Isa02 Remark 3.5, §1.4 against Stacks Definition 26.1, §§4.4 and 6.4 against the Lean of OAI26lib), none shared beyond formulas; largest share OAI26lib, 21 of 41 locators; contents compared with OAI26lib and with Isa02: independent (OAI26lib is a set of Lean files with no chapters, and the layers cut across them; Isa02's nine sections are cited from Layers 1, 3 and 5 out of order).

Research link: Layers 1–6 are the calculus of ind- and pro-objects of Kashiwara–Schapira (2006) and Isaksen (2002), in the generality the Lean development of the OpenAI Math Release (2026) uses for the Birch–Swinnerton-Dyer formula for abelian varieties; README Summary and sources OAI26lib, Isa02.

Scope: POSSIBLY OUT OF SCOPE — field: category theory. Central notions: KS06 (Springer, 2006; not opened), Isa02 (arXiv; journal not verified), Stacks. Headlines 1 and 3 are carried in part by OAI26lib (maintainers' decision 1). The regular criterion and the additive structure for every preadditive category have no refereed source cited and are not in that development.

Filed text: 6 sections compared; departures: none. (§3(e) is carried as §5.6, moved, with a loopless case added; the two instances of regularity are carried as the new §0.1; the citation of IndAndProObjectsPartIII §1(c) in the filed conventions is carried in words, in the Conventions and under Downstream consumers, without its section id.)

## Not verifiable

- KS06 is recorded as uncertified; §6.1 and Proposition 6.1.13 were not read.
- The published numbering of Isa02 and of Gran21.
- BicategoriesOfRelations Layer 4, and the nine consumers and the end-goal roadmap named in the Summary and under Downstream consumers: none is on main, in an open roadmap pull request I could read, or in this checkout of the board; they are named as the filed text names them.
- The base design IndAndProObjects is itself not yet accepted: the ids resolved above are those of its design as it stands.
- Elaboration: this lane does not elaborate, and a design has no Lean file.
- Automatic checks set aside as false positives: the 48 unresolved citations of IndAndProObjects (resolved by reading the base design); one citation lead for IndAndProObjects §6.7 (same reason).

## Beyond the filed text

§0.1 as a target; statement 3 of §5.6 (finite loopless `K`) and the hypothesis that `K` is small; the Checks and Examples; the classical locators (Stacks, Isa02, Gran21, KS06); `CategoryTheory.Limits.HasZeroMorphisms.ext` and `CategoryTheory.Limits.colimitLimitToLimitColimit_isIso` in the routes of §§1.6 and 3.3; the citation of IndAndProObjects §2.3 in §5.6. Each was checked above.

## Source issues

- **Error** in Isa02 at Theorem 8.2, arXiv version: the source says a pro-object is cocompact exactly when it is isomorphic to a constant one; it should be: exactly when it is a retract of a constant one, which is constant if idempotents split in the category; affects nothing.

## For the human reviewers

- Scope: the regular criterion (§3.3) and the additive structure for every preadditive category (§1.6) are headline theorems with no refereed source cited; the formal development has only special cases (Tau Ceti: pro-groups; IndBasic.lean: finite colimits).
- Order: the base IndAndProObjects is a board design, absent from the merge order; this roadmap must be placed after it, and its citations follow the base's ids if they move.
- Licence: OAI26lib is Apache-2.0 with an unfilled copyright placeholder, unrefereed and machine-written (manifest, `version_note`); the README cites it by file and declaration name only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1e5a1d70f39f2154609471e170a636fbed350cfa", "job": "REV-DESIGN-IndAndProObjectsPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x68"} -->
