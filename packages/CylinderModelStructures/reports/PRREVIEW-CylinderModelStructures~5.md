# Review of CylinderModelStructures (pull request #5440 at 73d024a)
Folder: `TauCetiRoadmap/ModelCategoryTheory/CylinderModelStructures/`
**Verdict:** accepted

**Summary.** Accepted. The folder is unchanged since the previous review; every statement, Check and sampled locator was read again against Nguyen, Cisinski and Olschok and recomputed, and nothing false or unsupported was found. Both headline theorems elaborate, are not closed by any one-tactic probe, and apply to simplicial sets with every instance found at the pin. There are two small corrections, neither blocking (the side of the anodyne class in §2.2.5 and the two-sided construction missing from §1.2.3; a Mathlib lemma §1.1.2 restates without citing), and one format note on needs lines. Three points are left for the human reviewers.

## C01 — §2.2.5 refers to "the smallest class of anodyne extensions", but no target constructs the smallest class that is both right and left anodyne

In §2.2.5 (line 282), "anodyne" without a side is Cisinski's two-sided notion, by §1.2.2, and that is what Cisinski's Rem. 2.4.20 uses. The *Needs:* line cites §1.2.3, which builds only the smallest *right* class containing `S`. An implementer cannot tell which class is meant, and the two-sided one is constructed nowhere. For §2.2.5 itself the readings agree: with the monomorphisms as cofibrations, the trivial cofibrations `TC = J.rlp.llp` are a right and a left class for `Ω × −` (the projection `Ω × X ⟶ X` is a trivial fibration, so `K ⟶ Ω × K` is a trivial cofibration, each `∂_ε ⊠ i` is a weak equivalence by two out of three, and so is `∂I ⊠ i` for `i` in `TC`), so the smallest right, left and two-sided classes containing `J` are all `TC`.

The gap reaches a consumer: the open pull request #5273 defines the categorical anodyne extensions as the smallest two-sided class and says that it "exists by" §1.2.3 (InfinityCategoryFoundations §7.4.3, README line 6685 at its head). The smallest repair has two parts. Add a sentence to §1.2.3: with `S` enlarged by the maps `∂₀ ⊠ i` for `i ∈ M`, the same construction gives the smallest class containing `S` that is both right and left anodyne; this is what Cisinski's Ex. 2.4.13, already cited there, builds, since its (2.4.13.1) takes both ends. And in §2.2.5 write "the smallest class of right and left anodyne extensions containing a generating set of trivial cofibrations".

## C02 — §1.1.2 restates for the cylinder a lifting correspondence that Mathlib proves for every adjunction of two variables, and does not cite it

The *Needs:* line of §1.1.2 names only Part AccessibleLimits §7.1.2, so an implementer would prove the transposition of lifting problems again. Mathlib at the pin has `ParametrizedAdjunction.hasLiftingProperty_iff` (`CategoryTheory/LiftingProperties/ParametrizedAdjunction.lean`): for `F ⊣₂ G`, the Leibniz pushout `sq₁₂.ι` of `f₁` and `f₂` lifts against `f₃` exactly when `f₂` lifts against the Leibniz pullback `sq₁₃.π` of `f₁` and `f₃`.

The cylinder gives such an adjunction, parametrized by the arrow `∂_ε : 𝟭 ⟶ I` (right adjoints `𝟭` and `(−)^I`, the latter from §7.1.2), or by `∂I ⟶ I` (the first right adjoint is `X ↦ X × X`). Its Leibniz pushout with `i` (`Functor.PushoutObjObj`) is `∂_ε ⊠ i`, and its Leibniz pullback with `p` is the map to `Y^I ×_Y X`. Part WeakFactorizationSystems §1.2.1 already uses the lemma this way. The smallest change is to add the two Mathlib names to the *Needs:* line of §1.1.2 and to "From Mathlib"; §1.1.2 then asks only for the right adjoint and the adjunction of two variables.

## N01 — Four needs lines leave out what their statements use

§1.2.2 has no needs line although it uses §1.2.1; §3.2.1 has none although it refers to the structure of §3.1.1; §3.2.2 applies §2.1.3 and §2.1.4 inside `Over Y` without listing §3.1.1. In §2.2.3, Cisinski's Prop. 2.4.26 gives the first clause only; the description of the homotopy category rests on Mathlib's localization at bifibrant objects (`AlgebraicTopology/ModelCategory/BifibrantObjectHomotopy.lean`), which the needs line does not name.

## Previous remarks

- Previous C01 (the side of the anodyne class in §2.2.5; the two-sided construction): not repaired, the head being the same. §2.2.5 still reads "the smallest class of anodyne extensions containing a generating set of trivial cofibrations". Raised again as C01.
- Previous C02 (§1.1.2 and Mathlib's lifting correspondence): not repaired. The needs line still reads "*Needs:* Part AccessibleLimits §7.1.2." Raised again as C02.
- Previous N01 (needs lines of §1.2.2, §3.2.1, §3.2.2): not repaired. §3.2.2 still reads "*Needs:* §2.1.3, §2.1.4, §3.2.1." Raised again as N01, with §2.2.3 added.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: data, cylinder, operations, direction | sets, injections and surjections; `I X = X`; `i : ∅ ⟶ ∗`; `Δ[1] ⊗ −` | `∅ ⟶ ∗` not surjective; fold map not injective; `∂I ⊠ i = 𝟙_{0,1}`; `∂₁ ⊠ i = {1} ⊆ {0,1}`; `{0} ⊆ Δ[1]` is a right fibration with no retraction | four Checks true | none |
| 1.1 Exact cylinders | Nguyen Defs 2.4, 2.7, Ex. 2.8, Constr. 2; Cisinski Ex. 2.1.11, 2.4.10, (2.4.13.4); presheaves on the empty category | `∂₁ = ∂₁ ⊠ (∅ ⟶ K)` since `I ∅ = ∅`; colimits of `Over A` computed in `C`; degenerate case `∅ ⊔ ∅ ⟶ ∅` | matches sources | C02 |
| 1.2 Anodyne classes | sets, `M = {∅ ⟶ ∗}`; route of 1.2.3 | `∂I ⊠ ({1} ⊆ {0,1})`: 2 + 4 − 2 = 4 points onto 4, an iso; `An` = injections with non-empty source and `𝟙_∅`; `An.rlp` = surjections and maps out of `∅` | Check true; route sound | C01 |
| 1.3 Homotopy | vertices of `Δ[1]`; retract diagram for 1.3.4; Lemma 2.22 route | no order-preserving `0 ↦ 1, 1 ↦ 0`; `i` retract of `∂₁ ⊠ i` via `∂₀`, `(σ, r)`, `h`; `η(∂₀) = u`, `η(∂₁) = v` | true with the cofibration hypothesis | none |
| 1.4 Eilenberg–Zilber | Mathlib `ReedyStructure` against Cisinski EZ0–EZ3; `n = 0` in 1.4.3 | unique factorization of `𝟙` forces isomorphisms to be identities, so EZ0 holds; `Sk₋₁ = ∅` | same notion; Thm 1.3.8, Cor. 1.3.10 as stated | none |
| 2.1 Weak equivalences | sets example | `[X, W]` a point if `W ≠ ∅` or `X = ∅`, else empty; `f : A ⟶ B` a weak equivalence iff (`A = ∅` ⇔ `B = ∅`) | Check true | none |
| 2.2.1, 2.2.2, headline 1 | `An = L`; sets; hypotheses of Part ModelCategories §4.2.3 | sources of `Λ`, `S` cofibrant by `∅ ⟶ X ∈ L`; `Λ ≤ L`; sets: trivial cofibrations = injections with non-empty source, `𝟙_∅` = `An` | true | none |
| 2.2.3 | cylinder object test | `σ` is a weak equivalence since `∂₁ ≫ σ = 𝟙` and `∂₁` is anodyne; `I X` a good cylinder object | true | N01 |
| 2.2.4 | `C'` any model category | `f` trivial cofibration, `Y ⟶ Y'` anodyne to fibrant: `f ≫ (Y ⟶ Y')` anodyne by 2.1.4, so `F(f)` a weak equivalence by two out of three | true | none |
| 2.2.5 | right, left, two-sided readings | `TC` right and left class for `Ω × −`; `J ⊆ An ⊆ TC` gives `An = TC` in all three | true; wording | C01 |
| 3.1 Slices | fibrant `(W, w)` in `Over A`; 3.1.2 through 2.2.4 | lifting in `Over A` against `(W, w) ⟶ (A, 𝟙)` is lifting in `C` against `w`; composition with `u` keeps underlying maps | Nguyen Thm 3.3, Cisinski 2.5.1 | none |
| 3.2 Final maps, headline 2 | sets; `∅ ⟶ Y`; `An = L` | `X ⟶ X ⊔ Y ⟶ Y` for `X ≠ ∅`; anodyne `∅ ⟶ Z` forces `Z = ∅`, and `∅ ⟶ Y` is not surjective; `An = L`: every map final | both directions agree | N01 |
| 3.3.2 | lifting square of the route | `p k₁ = i r p` gives `s`; `j s j = k₁ j = j` and `q s j = r p j = q`, so `s j = 𝟙` | true when the pulled-back map is a cofibration | none |
| 3.3.3 | the four closure operations; `(s,t,k) ↦ (max(s,t),k)`; `J = ∂Δ[2]` | right cancellation of pullbacks uses (b) and 3.2.3; `h(0,t,k) = (t,k)`, `h(1,t,k) = h(s,1,k) = (1,k)`; loops of degree 1 and 0 freely homotopic in the torus | supported; Check true | none |
| Lean `exists_modelCategory` | elaborated; probe with `rfl`, `simp`, `infer_instance`, `aesop`; applied on `SSet.{0}`; terminal category | no probe closes it; instances for `SSet.{0}` found (locally presentable, pushouts, coproducts, initial, terminal); pushout clause is left properness | §2.2.1, §2.2.2 minus the stated omissions | none |
| Lean `isFinal_iff`, `IsWeakEquivalenceOver` | probes; chains of homotopies; identity map | no probe closes it; `∂₀ ≫ h ≫ w = ∂₀ ≫ σ ≫ x = x` keeps chains over `A`; `𝟙 X` final proved by hand in four lines | §3.2.1, §3.2.3 | none |
| §1.1.2 against Mathlib | `ParametrizedAdjunction.hasLiftingProperty_iff` | parameter the arrow `𝟭 ⟶ I`; `F(1) = I`, `G(1) = (−)^I`; `sq₁₂.ι = ∂_ε ⊠ i` | instance of the library lemma | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1.2 | AccessibleLimits §7.1.2 | yes (main) | yes: a colimit-preserving functor out of a locally presentable category is a left adjoint | |
| 1.1.3 | WeakFactorizationSystems §2.1.2 | yes (main) | yes: `(I.rlp.llp, I.rlp)` a weak factorization system for small `I` | |
| 1.1.5 | WeakFactorizationSystems §1.1.3 | yes (main) | yes: weak factorization system on `Over X` created by the forgetful functor | |
| 1.2.3 | WeakFactorizationSystems §1.1.1 | yes (main) | yes: `I ≤ J.rlp.llp` gives `I.rlp.llp ≤ J.rlp.llp` | |
| 2.1.4 | WeakFactorizationSystems §2.1.2 | yes (main) | yes: factorization for a small set | |
| 2.2.1 | ModelCategories §2.3.2 | yes (main) | yes: same cofibrations and fibrant objects give the same model structure | uniqueness clause |
| 2.2.1 | ModelCategories §4.2.3 | yes (main) | yes: pseudo-generating Smith theorem, combinatorial, trivial fibrations `I.rlp` | hypotheses met |
| 2.2.2 | ModelCategories §3.3.2, §4.1.1, §4.2.3 | yes (main) | yes: all objects cofibrant gives left proper; definition of combinatorial | |
| 2.2.4 | ModelCategories §2.1.1; WeakFactorizationSystems §2.1.2 | yes (main) | yes: left Quillen as preserving cofibrations and trivial cofibrations | |
| Scope | GeneralizedCohomology §G2.1 | yes (main) | yes: the Kan–Quillen model through realization | |
| Scope | KanQuillen §6.1.1 | yes (this pull request) | yes: identifies the two classes of weak equivalences and the model structures | |

- Source locators checked against the text: Nguyen (arXiv v1) 44, among them Thm 2.17 on printed p. 6 and the proofs of Lemmas 2.22, 2.34, 3.15, Props 3.16, 4.12; Cisinski (author's PDF) 30, among them EZ0–EZ3, (2.4.13.1)–(2.4.13.4), Rem. 2.4.20, Props 2.4.40, 2.5.3–2.5.7; Olschok (arXiv v2) Thm 3.16.
- Library declarations opened at the pin: `HomotopicalAlgebra.ReedyStructure` (`AlgebraicTopology/Reedy/Basic.lean`), `SimplexCategory.reedyStructure`, `ParametrizedAdjunction.hasLiftingProperty_iff`, `rlp_llp_rlp`, `llp_isStableUnderRetracts`, `llp_isStableUnderCobaseChange`, `rlp_isStableUnderBaseChange`, `isStableUnderTransfiniteCompositionOfShape_llp`, `IsLocallyPresentable`, `ModelCategory.mk'`, `ModelCategory.over`, `Adhesive/PushoutProduct.lean`, `Presentable/Presheaf.lean`, `Presentable/Comma.lean`. Neither library has a functorial or exact cylinder, an anodyne class for one, or Eilenberg–Zilber categories.
- Cross-roadmap citations resolved: 13 (table above); Part KanQuillen cites only sections in the downstream-consumers list.
- Automatic checks: all passed. Targeted elaboration: `sorry` the only warning (two declarations). Elaborated types of all declarations compared with the README: every binder the statements use is present.
- Dependency check output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's text: for this folder the title and prose agree with the head (a new roadmap; outside the roadmap folders named, only the family index changes).
- Downstream use: the Kan–Quillen structure as an instance (Part KanQuillen), 6 clauses: presheaf category locally presentable → Mathlib `Presentable/Presheaf.lean`; (monomorphisms, trivial fibrations) generated by a small set, `∅ ⟶ X` a monomorphism → §1.1.3, §1.4.3; exact cylinder `− ⊗ Δ[1]` → §1.1.4; anodyne class → §1.2.1, §1.2.3; model structure, fibrant objects, fibrations between them → §2.2.1, Lean `exists_modelCategory` (applied on `SSet.{0}`); combinatorial, left proper → §2.2.2.
- Downstream use: final maps are right anodyne followed by a trivial fibration (Part KanQuillen; InfinityCategoryFoundations and CartesianFibrations at #5273), 6 clauses: slice cylinder → §1.1.5; slice anodyne class → §1.2.4; slice model structure → §3.1.1; final → §3.2.1, Lean `IsFinal`; factorization → WeakFactorizationSystems §2.1.2; the equivalence → §3.2.3, Lean `isFinal_iff`.

Overlap check: read ModelCategories, WeakFactorizationSystems, the family index (main), KanQuillen and ReedyCategories (this pull request), InfinityCategoryFoundations and CartesianFibrations (#5273), CartesianFibrations and Straightening (#2270); nothing shared. KanQuillen and #5273 consume this roadmap and own their instances; ModelCategories owns Smith's theorem and uniqueness, cited here; ReedyCategories excludes Eilenberg–Zilber categories, owned here in §1.4; #2270 plans the simplicial covariant and contravariant structures by another route. No other `Suggested.lean` declares these fully qualified names.

Source independence: 12 passages compared with 2 sources (Nguyen, Cisinski), none shared beyond what the mathematics forces; largest share Nguyen, 44 of 75 locators; contents compared with Nguyen §§2–4: independent. Layers 1 and 2 divide Nguyen §2 by dependency and take in Cisinski §1.3; Nguyen Lemma 3.15 sits in Layer 1; §3.3.3 generalises a proof from Nguyen §4.

Research link: §2.2.1 is Nguyen's existence theorem (Nguyen 2019, Thm 2.17), the directed form of Cisinski (2019, Thm 2.4.19) and Olschok (2011, Thm 3.16); Nguyen applies it to the covariant, contravariant and (co)Cartesian model structures (Thms 4.5, 4.29). Rests on the README's sources, read this round; Part KanQuillen and the open ∞-category foundations consume it.

## Not verifiable

- Simpson, Thm 9.9.7 (arXiv) = Thm 8.7.3 (print): cited only through Part ModelCategories §4.2.3; not opened.
- Joyal, Prop. E.1.10 (uniqueness): cited only through Part ModelCategories §2.3.2; not opened.
- Whether Nguyen's article has appeared in a journal: the README cites arXiv version 1 only; not looked up.

Automatic checks set aside as false positives: the leads that eleven Lean declarations lost a binder (each names a category or colimit instance that the elaborated type carries or does not need); a declaration `on` that does not exist, read out of the docstring phrase "structure on"; and the namespace of the Lean file, named in the Conventions and reported as a Lean name found nowhere.

## Source issues

- **Misprint** in Nguyen at Def. 2.7, p. 4: the third condition indexes the operation by the map itself; it should be `∂₀ ⊠ j` and `∂₁ ⊠ j`; affects nothing.
- **Misprint** in Nguyen at Def. 2.11, p. 5: the three axioms for a left class name the right class; it should be the left class throughout; affects nothing.
- **Misprint** in Nguyen at Thm 2.20, p. 7: the first hypothesis asks the domains of `I` and `Λ` to be cofibrant; it should be `S` and `Λ`, no `I` being in the statement; affects nothing.
- **Misprint** in Nguyen at Lemma 2.22, p. 8: the conditions on the second homotopy are written with the letter of the first; it should be `k`, from `v` to `w`; affects nothing.
- **Misprint** in Nguyen at 2.27, p. 10: it asks for right fibrations with right fibrant domain; it should be codomain, as in Prop. 2.29; affects nothing.
- **Misprint** in Nguyen at Lemma 3.8, p. 16: the proof calls a final cofibration a trivial cofibration with fibrant domain over its target; it should be fibrant codomain, as Lemma 2.31 needs; affects nothing.
- **Gap** in Nguyen at Prop. 3.11, p. 16: the proof derives closure of final maps under composition from right cancellation alone; it should cite the two-out-of-three argument in the proof of Prop. 3.9; affects the proof.
- **Gap** in Nguyen at Lemma 3.15, p. 17: it calls every right deformation retract right anodyne; the proof exhibits it as a retract of `∂₁ ⊠ i`, so it should assume the retract is in the left class; affects a stated result.
- **Gap** in Nguyen at Prop. 3.16, p. 17: the lift is taken against `∂₀ ⊠ j`, called left anodyne without hypothesis; it should be assumed that the pulled-back map is in the left class; affects a stated result.
- **Misprint** in Cisinski at Lemma 2.4.32, p. 62: the lifting square puts `a r` on the end `{0}`; with the homotopy from `1_L` to `i r` it should be the end `{1}`, the lift then taken at `∂₀`; affects nothing.

## For the human reviewers

- **Scope.** The source with the largest share of the locators (Nguyen, 44 of 75) is cited in its arXiv version 1 only, with no journal reference. Cisinski (Cambridge, 2019) and Olschok (Appl. Categ. Structures, 2011) are refereed.
- **Licence.** The copy of Cisinski's book linked in the References (the author's page) states that it is free to view and download for personal use only and not for derivative works. No passage of it was found reproduced.
- **Order.** The open pull request #5273 (InfinityCategoryFoundations, CartesianFibrations) cites this roadmap in many sections. #2270 plans the simplicial covariant and contravariant model structures by Lurie's route; no object is shared with this roadmap at present.
