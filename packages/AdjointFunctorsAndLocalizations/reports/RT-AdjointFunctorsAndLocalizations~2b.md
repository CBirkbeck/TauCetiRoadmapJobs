<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31424#issuecomment-7637038596 -->
Red team round 2 pass b (claude) of 020b5a1

Verdict: accepted

**Source independence:** 33 passages compared with 2 sources (31 of Kerodon, 2 of HTT), none shared beyond definitions and chains of implications that can be written in one way only; largest share Kerodon, 227 of 237 distinct numbered locators; contents compared with Kerodon chapter 6: parallel to its subsections in most layers, not one to one in order or scope (6.2.1 split over Layers 2 and 3, 6.3.1 and 6.3.2 merged, 6.2.3 and 6.2.4 moved behind 6.3.3 by the dependencies §9.2.2 → §9.1.3 and §10.1.1 → §9.2.4, 6.1.5 left to Mathlib, §6.2 the roadmap's own): independent.

**Research link:** the roadmap plans the theory of adjunctions and localizations of ∞-categories of Lurie, Higher Topos Theory (2009), §5.2, in the form of Lurie's Kerodon, chapter 6; Kerodon's chapters 7 and 8 use its theorems for cofinality (Cor. 7.2.1.11) and the Yoneda embedding (§8.5, §8.6). Rests on the README's "Downstream consumers" and on both sources as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1, P2). Two small corrections and one format note, none blocking. Every finding, small correction and
format note of the first round is repaired at this head, and no repair introduced an error. The whole README (2043
lines) and the whole `Suggested.lean` (424 lines, 40 declarations) were read again; the Checks and worked examples were
recomputed, the new Layer 7 declarations were compared with the source, and the citations of the changed sections were
resolved at the suppliers' heads.

Source independence: 33 passages compared with 2 sources (31 of Kerodon, 2 of HTT), none shared beyond definitions and chains of implications that can be written in one way only; largest share Kerodon, 227 of 237 distinct numbered locators; contents compared with Kerodon chapter 6: parallel to its subsections in most layers, not one to one in order or scope (6.2.1 split over Layers 2 and 3, 6.3.1 and 6.3.2 merged, 6.2.3 and 6.2.4 moved behind 6.3.3 by the dependencies §9.2.2 → §9.1.3 and §10.1.1 → §9.2.4, 6.1.5 left to Mathlib, §6.2 the roadmap's own): independent.

Research link: the roadmap plans the theory of adjunctions and localizations of ∞-categories of Lurie, Higher Topos Theory (2009), §5.2, in the form of Lurie's Kerodon, chapter 6; Kerodon's chapters 7 and 8 use its theorems for cofinality (Cor. 7.2.1.11) and the Yoneda embedding (§8.5, §8.6). Rests on the README's "Downstream consumers" and on both sources as read.

## The repairs of the first round

| earlier remark | state | witness at this head |
|---|---|---|
| passes a and b, F01 (P2): ownership and a consumer's role given to ten Parts that exist nowhere | repaired | "Downstream consumers" has no bullet on the ten names; its first three bullets read "The planned Part … of the family index would use …". "Scope and ownership" reads "Boundaries with the planned later Parts of the family index, none of which is consumed here" and "Further subjects lie outside this roadmap, and no section here states them". None of the ten names occurs in the README. The same present tense in the Summary and in the openings of Layers 7, 10 and 12 now reads "planned … would use". The family index at the head of the pull request that adds the family lists Parts 4 to 7 as "planned", as the README says. |
| pass a, C01: docstring of `isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint` cited Rem. 6.3.3.8 | repaired | the docstring reads "9.1.3 (Kerodon, Prop. 6.3.3.7, (1) ⇒ (2), with Prop. 6.3.3.3; HTT, Prop. 5.2.7.12)". Prop. 6.3.3.3 (Kerodon line 53730) and HTT Prop. 5.2.7.12 read: they state it. |
| pass a, C02 and pass b, C01: the family's name for this Part | repaired | "The index of the InfinityCategoryTheory family and its Parts InfinityCategoryFoundations, CartesianFibrations and Straightening refer to this roadmap as the planned fourth Part AdjunctionsAndLocalizations (Kerodon, chapter 6); the roadmap of that name in the HTT-based family, below, is a different text." The index, and the three Parts' own lists of consumers, say so at their head. |
| pass a, C03: repleteness in §2.1.2 rested on §2.2.1 | repaired | §2.1.2: "this is proved in §2.2.2 (1), after the comparison with `h₂QCat`"; §2.2.2 (1) states the invariance of units under `α : F → F′`, `β : G → G′`, its route names §1.1.1 "in `h₂QCat` and in its 1-cell opposite", and its *Needs:* line lists §1.1.1. §5.1.2 and §6.2.3 cite §2.2.2 (1) and list §2.2.2. No cycle: §2.2.2 needs §2.2.1, which needs §2.1.2, whose bullet is now only a pointer. |
| pass a, C04: §7.1.5 neither stated nor named | repaired | `sliceEdge`, `IsShortMorphismClass`, `shortSubcomplex` and `innerAnodyneExtensions_shortSubcomplex_ι` are in `Suggested.lean`; the module docstring lists "§7.1.5, the theorem on short morphisms". Compared with Kerodon Def. 6.2.7.1, Def. 6.2.7.4, Notation 6.2.7.6, Rem. 6.2.7.9 and Thm 6.2.7.10 (Kerodon lines 52693–52813): same four conditions, same subset, same conclusion (table below). |
| pass a, N01: two definitions of 2.1.2 under the Layer 6 heading | repaired | `leftAdjointFunctors` and `rightAdjointFunctors` stand under "Layer 2", after `HasLeftAdjoint`. |
| pass b, C02: three bullets described neighbours as consumers | repaired | the bullets say "neighbours of Layers 8 and 2, not consumers", "that roadmap names no section here", "a neighbour of Layer 2, not a consumer". EnhancedDerivedSheaves §E0.3 on main names BordismFormalGroups F6.5 for relative localization; LocalizationOfDGCategories names "AdjunctionsAndLocalizations (§2.4)"; PresentableNCategories (read on its own branch of the board) names `SSet.QCat.bicategory` in its §7.4 and no section of this roadmap. |
| pass b, C03: the locators of §6.2.2 do not state the theorem | repaired | §6.2.2 and the docstring of `rightAdjointsWithUnit_contractible` say that the sources have no numbered statement and that Warning 6.2.1.20 and HTT Rem. 5.2.2.2 assert it informally. Both read (Kerodon line 51666; HTT Rem. 5.2.2.2, p. 340): the description is accurate. |
| pass b, C04: §4.4.1 cited the bijection on maps | repaired | "Part InfinityCategoryFoundations §7.2.13, tag 01DA, whose form on vertices is Tau Ceti `SSet.coreHomEquiv`"; that section, at the supplier's head, is "the core commutes with exponentiation by a Kan complex". Prop. 4.4.3.17 is gone from the README, the References and `sources.toml`. |
| pass b, N01: `G`, `H` of §12.1.2 not introduced | repaired | "with maps `G : C₀₁ → C₀`, `H : C₀₁ → C₁`, `H′ : C₀ → C` and `G′ : C₁ → C`" and "the union of the images `H′(W₀)` and `G′(W₁)`", as in Kerodon Prop. 6.3.5.3 (read). |
| pass b, N02: the poset of the Check of §5.1.3 | repaired | "the poset `{a, 0, 1}` with `0 ≤ 1` and `a ≤ 1`, `a` and `0` incomparable". Recomputed: `a ≤ y` exactly when `F(a) = 1 ≤ y`. |

## C01 — The route of §1.2.1 proves the two statements on units and leaves the two on counits without a route

An implementer of §1.2.1 (2) and (4) finds no input for them. The route says that `(g, η)` is initial among the pairs
`(g′, η′)` (`Bicategory.Adjunction.isAbsoluteLeftKan`), which is (1), and that "(3), (4) follow by passing to the 1-cell
opposite". The 1-cell opposite keeps the direction of 2-morphisms and exchanges `f` and `g`, so it sends (1) to (3) and
(2) to (4); it never turns a statement on units into one on counits. Statement (2) is (3) read in the 2-cell dual, where
the adjunction becomes `g ⊣ f` with unit `ε`; so the route needs one more clause, "(2) is (3) in the 2-cell dual (Tau
Ceti `TauCeti.Bicategory.Co`), and (4) is (2) in the 1-cell opposite", and the *Needs:* line `TauCeti.Bicategory.Co`,
which §1.1.3 and §1.3.1 already list for the same purpose. (In the same way the *Needs:* line of §1.3.1, whose route
uses "its version in the 1-cell opposite", would list `Bicategory.Opposite.bicategory`.)

## C02 — The route of §9.1.4 (3) gives one direction of its "if and only if"

§9.1.4 (3) says that, for a reflective localization `F : C → D`, a functor `G : D → E` is a reflective localization if
and only if `G ∘ F` is (Kerodon, Rem. 6.3.3.13, read: it states both directions). The route, "§2.2.2 (2) and the full
faithfulness of composites", composes the adjunctions and proves "only if". For "if" the right adjoint of `G` has to
be produced, and neither input does that. A route from sections the roadmap already has: let `H` be the fully faithful
right adjoint of `G ∘ F` and `F^R` that of `F`. For each object `e`, both `H e` and `F^R F H e` are local for `W_F`
(by §3.1.1, since `G ∘ F` and `F` invert `W_F`), and the unit `H e → F^R F H e` lies in `W_F` (§9.1.2), so it is an
isomorphism (§9.2.1, last API bullet); hence `Hom_D(d, F H e) ≃ Hom_C(F^R d, H e) ≃ Hom_E(G F F^R d, e) ≃ Hom_E(G d, e)`
and `F ∘ H` is right adjoint to `G` (§6.1.1), with `G ∘ F ∘ H` an equivalence (§4.3.1 (4)). I checked this on
`N([1]) → Δ[0]` followed by the identity. Adding the sentence, with §3.1.1, §6.1.1 and §9.2.1 in the *Needs:* line,
would close it (§9.2.1 needs only §4.1.1, so no cycle arises).

## N01 — The first Check of §9.1.4 names no instance

"Composites of localization functors need not be localization functors" would be a Check that can fail with the
instance of Kerodon's Warning 6.3.3.14 (read, and recomputed): for the poset `a < b > c < d`, the map to `Δ[2]` with
`a ↦ 0`, `b, c ↦ 1`, `d ↦ 2` is a localization at `c < b` (collapse it, §8.2.2, and the spine of `Δ[2]` is inner anodyne
in `Δ[2]`), a localization of `Δ[2]` at `0 → 2` is a localization functor, and the composite inverts only `c < b` among
the nondegenerate edges, so by §9.1.1 it would be a localization at that edge, which `Δ[2]` already is.

## The adversarial pass

Statements added or changed in the repair, and the statements recomputed in this round with the values on each side.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsShortMorphismClass` against Def. 6.2.7.4 | `C = Δ[2]`, `S` = identities, `01`, `12`; `S` = identities, `01`, `02`; `C = N(ℤ)`, `S` = identities and `i → i+1`; `C = ∅` | first: (2) only constrains degenerate 2-simplices, (3) reflection of `0 → 2` in `C_{/2}` is `0 → 1`, (4) `02` is the long edge of `(0,1,2)`: a class. Second: (4) fails at `12`, and `C^short = Λ[2,0]`, not inner anodyne: excluded by (4). Third: (2) `Z − X ≤ 1` forces `Y − X ≤ 1`; (3) `i → j` factors as `i → j−1 → j`, initial among factorizations through `S`; a class. Fourth: vacuous, `∅ → ∅` an isomorphism | agrees with the source; (4) is needed and present | none |
| `(4)` at `n = 0` | `f` an identity | `mkOfLe 0 (Fin.last 0)` is `⦋1⦌ → ⦋0⦌`, so `f = s₀ x`; spine empty | identities have length 0, as Notation 6.2.7.12 | none |
| `shortSubcomplex` against Notation 6.2.7.6 | any `S`; `C = Δ[2]`, `S` all edges | σ lies in a subcomplex with edges in `S` iff every `σ(i) → σ(j)`, `i ≤ j`, is in `S` (the subcomplex generated by σ has exactly these edges, the degenerate ones for `i = j`); `Δ[2]` against `∂Δ[2]` for the subset generated by edges | same simplices, for every `S` | none |
| `sliceEdge` | `C = Δ[1]`, `z = 1` | vertices of the slice are maps `Δ[0] ⋆ Δ[0] ≅ Δ[1] → C` ending at `z`: `0 → 1` and `1 → 1` | edges into `z`, not out of it | none |
| `innerAnodyneExtensions_shortSubcomplex_ι` | the instances above; `S` all edges | `Λ[2,1] ⊆ Δ[2]`; spine of the line in `N(ℤ)`; identity | inner anodyne in each | none |
| Mathlib's `innerAnodyneExtensions` | definition at the pin | `innerFibrations.llp`; a transfinite composite of pushouts of inner horn inclusions (the route of §7.1.5) lies in it | the route proves the Lean statement | none |
| §7.1.3 (a), (b) | `Δ[2]`: `f = 02`, `g = 01`, `s = 12`; `f` an identity | `ℓ(f) = 2`, `ℓ(g) = 1 = ℓ(f) − 1`; for `ℓ(f) = 0`, `g ∈ S` may have `ℓ(g) = 1 > 0`, so `ℓ(f) ≥ 1` is needed in (a) | as Lemma 6.2.7.13 | none |
| §2.2.2 (1), invariance clause | `N(Bℤ/2)`, `F = G = id`, `η = id`, `α = z`, `β = id`; `ℤ ⊆ ℝ` | `η′ = z`, counit `z⁻¹`, `z⁻¹ z = 1` in (Z1) and (Z2); in posets the only isomorphisms are identities | holds | none |
| §1.2.1 (1)–(4) | `ℤ ⊆ ℝ`, `g′(n) = n + 1` | `x ≤ g′(⌈x⌉)` holds, `β : ι ≤ g′` not invertible, and `1/2 ≤ g′(0)` while `⌈1/2⌉ = 1 ≰ 0` | statement true; route incomplete for (2), (4) | C01 |
| Conventions, duals | `A = Bool` in endofunctors of `Type`, `F ⊗ G = F ⋙ G` | `ExactPairing (− × A) (A → −)`: coevaluation `T → (A → T × A)`, evaluation `(A → T) × A → T`; the other order would make `A → −` preserve `Unit ⊔ Unit`: 4 elements against 2 | witness correct | none |
| §1.4.1 through `MonoidalSingleObj` | `g = X`, `f = Y` | §1.1.3 (2) reads `(A ⟶ Y ⊗ B) → (X ⊗ A ⟶ B)`, §1.1.3 (1) reads `(A ⟶ B ⊗ X) → (A ⊗ Y ⟶ B)` | matches (1) and (2) of §1.4.1 | none |
| §1.3.3 (3′) ⇒ (1) | `T = D`, `d = 𝟙 D` | counit of `postcomp f ⊣ postcomp g` at `𝟙 D` is `ε` up to unitors | holds | none |
| Conventions, localization against reflective localization | `{z < x, z < y} → Δ[1]` | collapsing `z ≤ y` gives `Δ[1]`; a right adjoint would send `1` to a greatest element, and `x`, `y` are incomparable | witness correct | none |
| §4.1.1 Check | `1/2 ≤ 1` in `ℝ`, `C′ = ℤ` | `1 ≤ n ⇔ 1/2 ≤ n`; `n ≤ 1/2` fails for `n = 1 ≤ 1` | local, not colocal | none |
| §5.2.1 Check | `{x, y, z}` over `[2]` | over `{1 < 2}` fibers are points; `Hom(x, y) = ∅`, `Hom(x, z) ×_{Hom(0,2)} Hom(0,1) = pt` | locally cartesian, not cartesian | none |
| §5.2.2 (2) | both directions | cocartesian with right adjoints ⇒ locally cartesian (1) ⇒ cartesian (§5.2.1); conversely by the dual of §5.2.1 | holds as an "if and only if" | none |
| §6.1.4 Check | `D = {⊥, d, e, x, y}`, `C = [1]` | `F(0) = ⊥`, `F(1) = e`; slice at `d`: `{⊥, d} → {0}` has left adjoint; coslice `{d, x, y} → [1]` would need a least element of `{x, y}` | Check true | none |
| §6.2.1 Check, §6.2.2 Check | `{1} : Δ[0] → Δ[1]`; `N(Bℤ/2)` | `A_F` a point, counit would need an edge `1 → 0`; component of `id` has `π₁ = Z(ℤ/2) = ℤ/2` | Checks true | none |
| `rightAdjointsWithUnit_contractible` | `F` with no right adjoint; `F = id` | empty subcomplex: Kan, `IsEmpty` holds; Tau Ceti's `IsWeaklyContractible` fails for `∅` (take `Z = Δ[0] ⊔ Δ[0]`), so the disjunction is needed and stated | true as typed | none |
| `exists_homotopyEquiv_core_leftAdjointFunctors` | `C = ∅`, `D ≠ ∅`; `C = D = Δ[0]` | both cores empty; both a point | true | none |
| `isLeftAdjointTo_iff_exists_bicartesianFibration`, (2) ⇒ (1) | general | `h` makes `i₁ ∘ F` a covariant transport of `i₀`, `h′` makes `i₀ ∘ G` a contravariant transport of `i₁`; transports of a bicartesian fibration are adjoint (§5.1.2) and adjunctions pass along equivalences | true as typed | none |
| §8.2.4 | `Q = Δ[3]` with `02`, `13` collapsed | 2 vertices, 4 edges, 4 triangles, 1 tetrahedron: 11 nondegenerate simplices | count correct | none |
| §9.1.3, route (2) ⇒ (1) | 1-cell opposite of `h₂QCat` | there `Gᵒᵖ ⊣ Fᵒᵖ` with the same `η`, `ε`; postcomposition with `Fᵒᵖ` is precomposition with `F` | §1.3.3 (3) applies | none |
| §9.1.4 (3) | converse direction | right adjoint `F ∘ H` (C02) | statement true; route one-sided | C02 |
| §9.2.3 Check | `W`, `W′` on `ℝ` | `W`-local objects `ℤ`; `c` not `W′`-local for `c ≤ c + δ`; `W′`-colocal objects `ℤ` | Check true | none |
| §9.2.4, `W` closed under homotopy | 2-simplex `(w, id, w′)` | (2⁻) with `v = id ∈ W` | the lemma's proof goes through with (1), (2⁻) | none |
| `isLocalizing_tfae` | `X = ∅`; `N([1])`, `W` all edges | all four hold; local objects `{1}`, colocal `{0}` | true | none |
| §10.1.1, §10.1.4, §10.1.5 | `C = Δ[0]`; `Isom(C) ⊆ Fun(Δ[1], C)` | cocartesian over a point = isomorphism = local equivalence; reflection `f → id_Y`, local equivalences those with invertible image at `1` | consistent | none |
| `isLocalization_of_fiberwise` | `C = ∅`; all `F_c` and `F̄` equivalences, `W = ∅` | `C′ = ∅`; `W⁻ ∪ W⁺ = ∅`, so `F` a categorical equivalence | agrees with Thm 6.3.4.1 (read) | none |
| §12.1.5, §12.1.6 at `n = 0` | `∂Δ[0] = ∅` | `∅ → Δ[0]` is not a weak homotopy equivalence | covered | none |
| §13.1.1 Check | `Sd(Δ[1])` | `{0} ↦ 0`, `{1}, {0,1} ↦ 1`; collapsing `{1} ⊂ {0,1}` gives `Δ[1]` | Check true | none |
| `exists_isUniversallyLocalizing_nerve` | universes | `A : Type u`, `nerve A : SSet.{u}`; `S.Finite` is Mathlib's finiteness of nondegenerate simplices | as the README | none |

Declarations of `Suggested.lean` (40: 24 definitions, 16 theorems), with context. The file has no `variable`; every
declaration carries its own binders. Theorems on ∞-categories carry `[C.Quasicategory]` (and `[D.Quasicategory]`)
explicitly, or take objects of `QCat` (§2.2.1); `isLocalization_of_fiberwise` carries `[CoCartesianFibration U]`,
`[CoCartesianFibration U′]`; the two poset theorems take an arbitrary `S : SSet.{u}`, the second `[S.Finite]`. The
definitions `CompatibleUpToHomotopy`, `IsAdjunctionUnit`, `IsLeftAdjointTo`, `HasRightAdjoint`, `HasLeftAdjoint`,
`leftAdjointFunctors`, `rightAdjointFunctors`, `commaEdge`, `rightAdjointsWithUnit`, `leftAdjointsWithUnit`, `sliceEdge`,
`shortSubcomplex`, `invertedEdges`, `fiberMap`, `IsUniversallyLocalizing` are stated for simplicial sets and need no
instance; `precompMappingSpace`, `IsLocalEquivalence`, `IsColocalEquivalence`, `IsReflective`, `IsCoreflective`,
`IsLocalObject`, `IsLocalizing`, `IsShortMorphismClass` carry `[X.Quasicategory]`, which their bodies use;
`twoMorphismOfEdge` is on `QCat`. The elaborated types recorded for this head were compared with the README for all
40; none lost a binder, and none differs in generality from its README statement.

Headline theorems (README, "How to read the build"): §2.2.1, §6.2.2, §6.2.3, §9.1.3, §9.2.5, §4.2.4, §5.1.3, §7.1.5,
§11.1.4, §13.2.4. Each is stated; the parts not stated (relative join and uniqueness in §5.1.3, counit forms of §6.2.2,
the trivial Kan fibrations of §6.2.3) are named in the module docstring with the reason. No declaration is padding:
none follows from the library or from another declaration of the file in one step, none mirrors a Check.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4.1 | InfinityCategoryFoundations §7.2.13 (tag 01DA) | yes | yes: `Fun(X, C^≃) ≅ Fun(X, C)^≃` for a Kan complex `X` | replaces Kerodon Prop. 4.4.3.17 |
| §4.4.1 | Straightening §3.1 (tags 0209, 020D, 020F) | yes | yes (`QC` and its morphism spaces) | unchanged by the repair |
| §4.4.1 | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes (new folder of an open pull request) | yes: `Ex^∞ X` is a Kan complex; `X → Ex^∞ X` a monomorphism and weak homotopy equivalence | unchanged |
| §5.1.2 | CartesianFibrations §1.2.3 (01TQ), §3.1.6 (01VS), §3.1.9 (019X) | yes | yes (criterion over a poset; existence and uniqueness of the two transports) | only the internal citation changed |
| §6.2.2 | InfinityCategoryFoundations §11.3.8 (02HM) | yes | yes, in dual form (final objects form a contractible Kan complex) | |
| §6.2.3 | InfinityCategoryFoundations §1.3.15 (00ZP), §5.6 (018K), §7.1 (01H0), §7.2.20 (01F4) | yes | yes (trivial Kan fibrations among Kan fibrations; left fibrations of coslices; isofibrations; Kan fibrations on cores) | |
| §7.1.1 | InfinityCategoryFoundations §10.1 (01J5), §10.4 (01PQ) | yes | yes (morphism spaces; composition law) | |
| §7.1.5 | InfinityCategoryFoundations §1.1 (03X4), §5.2 (01BP), §14.0 (03QV) | yes | yes; §14.0 names `exists_well_order_ge`, which is `WellFounded.exists_well_order_ge` at the pin | |
| §12.1.2 | InfinityCategoryFoundations §2.1.19 (0111), §2.1.21 (01GN), §8.2 (01F7) | yes | yes (homotopy invariance, summands, categorical pushout squares at §8.2.23) | |
| Scope and ownership | EnhancedDerivedSheaves §E3.4 | yes (main) | boundary only: *coherentMate* and its Beck–Chevalley condition | not consumed |
| Scope and ownership | GeneralizedCohomology §2.11 | yes (main) | boundary only: the three quoted phrases and "relative adjunctions over a simplicial base" are in §2.11 | not consumed |
| Downstream consumers | BordismFormalGroups F6.5, through EnhancedDerivedSheaves §E0.3 | yes (main) | describes that roadmap's own supplier | not consumed |
| Scope and ownership | CartesianFibrations, "Scope and ownership" | yes | yes: it assigns Lemma 6.2.5.6 to "Part AdjunctionsAndLocalizations" | |

The citations of the unchanged sections were resolved in the first round; I reopened those that the statements I
recomputed rest on (InfinityCategoryFoundations §10.4.9, §10.4.10, §11.3.8; CartesianFibrations §1.2.3, §3.1.6, §3.1.9)
and they stand.

## Dependency check

    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. InfinityCategoryFoundations, CartesianFibrations, Straightening and Part KanQuillen
are new folders of open pull requests of another author; ModelCategoryTheory is on main. `additions.json` is empty,
the README has no gap, and the pull request changes only the package folder.

## Verified sound

- `Suggested.lean`: 40 declarations read, every line; 40 elaborated types compared with the README; the four new
  ones compared with the source.
- README: 98 labelled targets read, every line; 25 Check blocks and 13 Examples blocks recomputed, all true.
- Locators verified in the text this round: 31 of Kerodon (Prop. 6.1.4.6, 6.1.4.7; Warning 6.2.1.20; Ex. 6.2.2.12,
  Variant 6.2.2.13, Prop. 6.2.2.15; Def. 6.2.3.11, Prop. 6.2.3.14, Cor. 6.2.3.15, 6.2.3.16; Prop. 6.2.4.2, 6.2.4.3,
  Rem. 6.2.4.4, Prop. 6.2.4.5, Warning 6.2.4.6, Rem. 6.2.4.7, Cor. 6.2.4.8, 6.2.4.9; Def. 6.2.7.1, 6.2.7.4, Notation
  6.2.7.6, Rem. 6.2.7.7–6.2.7.9, Thm 6.2.7.10, Notation 6.2.7.12, Lemma 6.2.7.13, Notation 6.2.7.14, Lemma 6.2.7.15;
  Cor. 6.3.1.23; Prop. 6.3.3.3, Rem. 6.3.3.13, Warning 6.3.3.14; Thm 6.3.4.1; Prop. 6.3.5.3) and 2 of HTT (Rem. 5.2.2.2,
  Prop. 5.2.7.12): each states what the README takes from it, with the same hypotheses.
- Checks tested: 28 bullets, none false, none vacuous.
- Sibling citations checked: 13 rows above (24 sections), all found and all stating what is used.
- Library: the new names `SSet.slice.homEquiv`, `SSet.slice.quasicategory`, `SSet.join.stdSimplexIso`,
  `SimplexCategory.mkOfLe`, `SimplexCategory.mkOfSucc`, `SSet.innerAnodyneExtensions`,
  `SSet.not_isWeaklyContractible_boundary_two`, `TauCeti.Bicategory.Co`, `WellFounded.exists_well_order_ge` exist at
  the pins; `SSet.IsLocalization` and `SSet.IsWeaklyContractible` opened and read as the README describes them. The
  pinned libraries have no class of short morphisms and no statement of Kerodon's Thm 6.2.7.10.
- Ownership: no roadmap on main or open roadmap declares a name of this file; short morphisms are stated nowhere else.
- Policy: no pull-request number, process word, machine path, source line number, `set_option`, `lemma` or sorry'd
  data in the README or the Lean file.

## Not verifiable

- Kerodon's proofs of Lemma 6.2.7.15 and Thm 6.2.7.10 were not followed step by step; the statements and the
  conditions (1)–(4) of the lemma were compared with §7.1.4 and §7.1.5.
- No Lean was elaborated in this pass (none may be run here); the types compared are those recorded for this head.
- The supplier sections of the unchanged layers were not all reopened; the first round's table covers them.
- Ownership against the board's other packages was checked only by name: their READMEs are not in this checkout.

## Source issues

- **Misprint** in Kerodon at Remark 6.2.4.7 (tag 05Z8), printed page 1370: the source says it is in the situation of Proposition 6.2.4.3 and that a morphism called u admits the factorization; it should be Proposition 6.2.4.5 and the morphism w; affects nothing.
- **Misprint** in Kerodon at Remark 6.2.4.4 (tag 05Z5), printed page 1369: the source says the factorization passes through an object Y and then writes its first morphism as going to X′; it should use one name for the middle object; affects nothing.
- **Misprint** in Kerodon at Example 6.2.2.12 (tag 05Q6), printed page 1354: the source says the truncated spaces are a reflective subcategory of an ∞-category called C; it should be of the ∞-category of spaces; affects nothing.
- **Gap** in Kerodon at Definition 6.2.7.1 (tag 03XC), printed page 1379: the source says "an S-optimal factorization of f" without introducing f; it should begin with a morphism f from X to Z; affects nothing.

## For the human reviewers

- Scope: another open pull request adds an HTT-based family with a roadmap AdjunctionsAndLocalizations on the same subject; this README ("Scope and ownership") calls the two alternative plans, neither supplying the other. Which stands is not settled in either text.
- Scope: the family index names this Part AdjunctionsAndLocalizations; the folder is AdjointFunctorsAndLocalizations, and the index name is the other family's folder. The README now records the fact.
- Scope: GeneralizedCohomology §2.11 on main plans adjunctions with a contractible space of choices and HTT Prop. 5.2.7.12; §6.2.2 and §9.1.3 here are kept as variants and §2.11 is not consumed (README, "Boundary with GeneralizedCohomology §2.11").
- Scope: Kerodon carries 227 of 237 distinct locators, and the family index describes this Part as "Kerodon, chapter 6"; the layers are not one to one with its subsections.
- Licence: Kerodon is an online text without journal publication, read from its author's site (PDF of 25 June 2026); HTT from the author's revised PDF. Both are recorded as author pages in `sources.toml`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "020b5a1d74ce84dfb9bd27726f93f3942bc4ba4e", "job": "RT-AdjointFunctorsAndLocalizations~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
