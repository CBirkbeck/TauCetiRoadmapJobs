# Review of CylinderModelStructures (pull request #5440 at 73d024a)
Folder: `TauCetiRoadmap/ModelCategoryTheory/CylinderModelStructures/`
**Verdict:** accepted

**Summary.** Accepted. The folder is unchanged since the previous review. I made a full pass over every statement, Check and locator in the sample, and over `Suggested.lean`, at this head, and found nothing false or unsupported. Both headline theorems elaborate, survive the one-tactic probe, and apply to simplicial sets with every instance found at the pin. There are two small corrections, none blocking: §2.2.5 does not say which side its anodyne class is on, and §1.2.3 does not construct the two-sided class that §2.2.5 and an open consumer rely on; and §1.1.2 restates for the cylinder a lifting correspondence that Mathlib proves in general, without citing it. There is also one format note on needs lines. Three points are left for the human reviewers.

## C01 — §2.2.5 refers to "the smallest class of anodyne extensions", but no target constructs the smallest class that is both right and left anodyne

In §2.2.5 (line 282), "anodyne" without a side means Cisinski's two-sided notion, by §1.2.2. Its *Needs:* line cites §1.2.3, which builds only the smallest *right* class containing `S`. So an implementer cannot tell which class is meant, and the two-sided one is constructed nowhere. For §2.2.5 itself the readings agree. With the monomorphisms as cofibrations, the trivial cofibrations `TC = J.rlp.llp` form both a right and a left class for `Ω × −`. This is because `Ω × X ⟶ X` is a trivial fibration, so each `∂_ε ⊠ i` is a weak equivalence, and `∂I ⊠ i` is one for `i` in `TC` by two out of three. So the smallest right class containing `J`, the smallest left one and the smallest two-sided one are all `TC`.

The gap also reaches a consumer. The open pull request #5273 defines categorical anodyne extensions as the smallest two-sided class (InfinityCategoryFoundations §7.4.3) and says it "exists by" §1.2.3. The smallest repair is in two parts. First, add a sentence to §1.2.3: when `S` is enlarged by the maps `∂₀ ⊠ i` for `i ∈ M`, the same construction gives the smallest class containing `S` that is both right and left anodyne. That is the class Cisinski's Ex. 2.4.13, already cited there, builds: its (2.4.13.1) takes both ends. Second, in §2.2.5 write "the smallest class of right and left anodyne extensions containing a generating set of trivial cofibrations".

## C02 — §1.1.2 restates for the cylinder a lifting correspondence that Mathlib proves for every adjunction of two variables, and does not cite it

The only supplier §1.1.2's *Needs:* line names is Part AccessibleLimits §7.1.2, so an implementer would re-prove the transposition of lifting problems. Mathlib at the pin has `ParametrizedAdjunction.hasLiftingProperty_iff` (`CategoryTheory/LiftingProperties/ParametrizedAdjunction.lean`). It says that for `F ⊣₂ G`, the Leibniz pushout of `f₁` and `f₂` lifts against `f₃` exactly when `f₂` lifts against the Leibniz pullback of `f₁` and `f₃`.

The cylinder's action is such an adjunction. It sends the arrow `∂_ε : 𝟭 ⟶ I` and an object to `I X`, with right adjoints `𝟭` and `(−)^I`; for `∂I ⟶ I` the first right adjoint is `X ↦ X × X`. §7.1.2 supplies `(−)^I`. Its Leibniz pushout with `i` (`Functor.PushoutObjObj`, `Limits/Shapes/Pullback/PullbackObjObj.lean`) is `∂_ε ⊠ i`, and its Leibniz pullback with `p` is the map to `Y^I ×_Y X`. Part WeakFactorizationSystems §1.2.1 already cites the lemma this way.

The smallest change is to add these two Mathlib names to the *Needs:* line of §1.1.2 and to "From Mathlib". §1.1.2 then asks only for the right adjoint and the adjunction of two variables. Defining `endLeibniz` and `boundaryLeibniz` as the `ι` of `Functor.PushoutObjObj.ofHasPushout` for that bifunctor would be a further option, a matter of taste.

## N01 — Three needs lines leave out what their statements use

§1.2.2 has no needs line, although it uses §1.2.1. §3.2.1 has none either, although it refers to the structure of §3.1.1. §3.2.2 applies §2.1.3 and §2.1.4 inside `Over Y` without listing §3.1.1.

## Previous remarks

- Previous C01 (the side of the anodyne class in §2.2.5): not repaired. §2.2.5 still reads "the smallest class of anodyne extensions containing a generating set of trivial cofibrations". It is raised again as C01, together with the consumer that relies on §1.2.3.
- Previous N01 (needs lines in §3.2): not repaired. §3.2.2 still reads "*Needs:* §2.1.3, §2.1.4, §3.2.1." It is raised again as N01.
- Previous N02 (the branch was behind its stacked base): settled. This pull request is against main, and outside the roadmap folders the brief names it changes only the family index.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: data, cylinder, operations, direction | sets with injections, surjections; `I X = X`; `i : ∅ ⟶ ∗`; `Δ[1] ⊗ −` | `∅ ⟶ ∗` not surjective; fold map not injective; `∂I ⊠ i = 𝟙_{0,1}`, `∂₁ ⊠ i = {1} ⊆ {0,1}`; `{0} ⊆ Δ[1]` a right fibration not lifting against itself | four Checks true | none |
| 1.1 Exact cylinders (1.1.1–1.1.5) | Nguyen Defs 2.4, 2.7, Ex. 2.8, Constr. 2; Cisinski Ex. 2.4.10, (2.4.13.4) | two maps `∗ ⟶ J` with empty pullback give a mono `∗ ⊔ ∗ ⟶ J`; slice pushouts and coproducts computed in `C` | matches sources | C02 |
| 1.2 Anodyne classes (1.2.1–1.2.4) | sets, `M = {∅ ⟶ ∗}`; route of 1.2.3 | `Λ = {{1} ⊆ {0,1}}` (closing under `∂I ⊠ −` adds only an iso); `An` = injections with non-empty source, `𝟙_∅`; `An.rlp` = surjections and maps out of `∅` | Check true; route sound | C01 |
| 1.3 Homotopy (1.3.1–1.3.4) | `Δ[0] ⟶ Δ[1]` vertices; retract diagram of 1.3.4 | no order-preserving `0 ↦ 1, 1 ↦ 0`; `i` is a retract of `∂₁ ⊠ i` via `∂₀`, `(σ, r)`, `h` | true with the cofibration hypothesis | none |
| 1.4 Eilenberg–Zilber (1.4.1–1.4.4) | Mathlib `ReedyStructure` against Cisinski EZ0–EZ3 | non-identity maps of either class change degree, so isomorphisms are identities and EZ0 holds | same notion; Thm 1.3.8, Cor. 1.3.10 as stated | none |
| 2.1 Weak equivalences (2.1.1–2.1.4) | sets example | `[X, W]` a point for `W ≠ ∅`; `[X, ∅] = ∅` for `X ≠ ∅`; `[∅, ∅]` a point | weak equivalences: maps between non-empty sets, `𝟙_∅` | none |
| 2.2 Existence (2.2.1–2.2.3), headline 1 | `An = L`; sets; Part ModelCategories §4.2.3 hypotheses | `An = L`: each `[B, W]` a point; sets: trivial cofibrations = `An`; Simpson square from a fibrant replacement and §2.1.3 | true | none |
| 2.2.4 | `C'` any model category | `f` trivial cofibration: replacement `L(f)` anodyne between fibrant objects, so `F(f)` a weak equivalence by two out of three | true | none |
| 2.2.5 | right, left, two-sided readings | `TC` right and left for `Ω × −` (`Ω × X ⟶ X` trivial fibration); all three smallest classes `= TC` | true; wording | C01 |
| 3.1 Slices (3.1.1, 3.1.2) | `(W, w)` fibrant in `Over A` | `An_A`-lifting against `(W,w) ⟶ (A,𝟙)` is `An`-lifting against `w`; `Λ_A` small | Nguyen Thm 3.3, Cisinski 2.5.1 | none |
| 3.2 Final maps, headline 2 | sets; `∅ ⟶ X`; `An = L` | `X ⟶ X ⊔ Y ⟶ Y` for `X ≠ ∅`; anodyne `∅ ⟶ Z` forces `Z = ∅`; `An = L`: every map final | both directions agree | N01 |
| 3.3.2 | the route's lifting square | `pk₁ = irp` gives `s`; `jsj = k₁j = j`, `qsj = rpj = q`, so `sj = 𝟙` | true when the pulled-back map is a cofibration | none |
| 3.3.3 | `(s,t,k) ↦ (max(s,t),k)`; `J = ∂Δ[2]` | `h(0,t,k) = (t,k)`, `h(1,t,k) = h(s,1,k) = (1,k)`; realized loops of degrees 1 and 0 | supported; Check true | none |
| Lean `exists_modelCategory` | elaborated; one-tactic probe; instance on `SSet.{0}` | not closed by `rfl`, `simp`, `infer_instance`, `aesop`, `simp_all`; applies with all instances found, `initial.to X` mono | §2.2.1, §2.2.2 minus the stated omissions | none |
| Lean `isFinal_iff`, `IsWeakEquivalenceOver` | one-tactic probe; homotopy chains | not closed; `h ≫ w = σ ≫ x` puts both ends over `A`, so chains stay over `A`; void over a terminal object | §3.2.1, §3.2.3 | none |
| §1.1.2 against Mathlib | `ParametrizedAdjunction.hasLiftingProperty_iff` | action with `F(1) = I`, `G(1) = (−)^I`; Leibniz pushout with `i` is `∂_ε ⊠ i` | instance of the library lemma | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1.2 | AccessibleLimits §7.1.2 | yes (main) | yes: colimit-preserving functor between locally presentable categories is a left adjoint | |
| 1.1.3 | WeakFactorizationSystems §2.1.2 | yes (main) | yes: `(I.rlp.llp, I.rlp)` a weak factorization system for small `I` | |
| 1.1.5 | WeakFactorizationSystems §1.1.3 | yes (main) | yes: weak factorization system on `Over X` created by the forgetful functor | |
| 1.2.3 | WeakFactorizationSystems §1.1.1 | yes (main) | yes: `I ≤ J.rlp.llp` gives `I.rlp.llp ≤ J.rlp.llp` | |
| 2.1.4 | WeakFactorizationSystems §2.1.2 | yes (main) | yes: factorization by the small object argument | |
| 2.2.1 | ModelCategories §2.3.2 | yes (main) | yes: same cofibrations and fibrant objects give the same model structure | uniqueness clause |
| 2.2.1 | ModelCategories §4.2.3 | yes (main) | yes: pseudo-generating Smith theorem, combinatorial, trivial fibrations `I.rlp` | hypotheses met: sources cofibrant, `Λ ≤ L` |
| 2.2.2 | ModelCategories §3.3.2, §4.1.1, §4.2.3 | yes (main) | yes: all objects cofibrant gives left proper; definition of combinatorial | |
| 2.2.4 | ModelCategories §2.1.1; WeakFactorizationSystems §2.1.2 | yes (main) | yes: left Quillen as preserving cofibrations and trivial cofibrations | no adjoint needed |
| Scope | GeneralizedCohomology §G2.1 | yes (main) | yes: `kanQuillen_modelCategory` through realization | |
| Scope | KanQuillen §6.1.1 | yes (this pull request) | yes: identifies the two weak equivalences and model structures | |

- Source locators checked against the text: Nguyen (arXiv v1), about 40, among them Thm 2.17 on printed p. 6 and the proofs of Lemma 2.34, Lemma 3.15, Prop. 3.16, Prop. 4.12; Cisinski (author's PDF), 30, among them (2.4.13.4), Rem. 2.4.20, Lemma 3.1.3 behind Nguyen Lemma 4.3; Olschok (arXiv v2), Thm 3.16.
- Library declarations opened at the pin: `HomotopicalAlgebra.ReedyStructure` (`AlgebraicTopology/Reedy/Basic.lean`), `ParametrizedAdjunction.hasLiftingProperty_iff`, `Functor.PushoutObjObj`, `Functor.leibnizPushout`, `HomotopicalAlgebra.Cylinder` (one object in a model category, not a functorial cylinder), the simplicial anodyne-extension files of Mathlib and Tau Ceti. There is no general cylinder construction, exact cylinder, Eilenberg–Zilber category or deformation retract in the categorical sense in either library.
- Cross-roadmap citations resolved: 13 (table above); Part KanQuillen's contract for this roadmap matches the downstream-consumers list exactly.
- Automatic checks: all passed. Targeted elaboration: `sorry` the only warning (two declarations). `#check @name` on all ten declarations: every binder the statements use is present.
- Dependency check output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's text: the title and prose describe a consolidation of the approved stack. For this folder that agrees with the head (a new roadmap; besides the folder, only the family index).
- Downstream use: the Kan–Quillen structure as an instance (Part KanQuillen §1.2.1), 7 clauses: presheaf category locally presentable → Mathlib `Presentable/Presheaf.lean`; (monomorphisms, trivial fibrations) small-generated with `∅ ⟶ X` mono → §1.1.3, §1.4.3; exact cylinder `− ⊗ Δ[1]` → §1.1.4; right and left anodyne class → §1.2.1, §1.2.3; model structure, fibrant objects, fibrations between them → §2.2.1, Lean `exists_modelCategory` (probe on `SSet.{0}` elaborates); combinatorial, left proper, anodyne extensions trivial cofibrations → §2.2.2.
- Downstream use: final maps are right anodyne followed by trivial fibration (Part KanQuillen §2.1.1, §2.3.2; InfinityCategoryFoundations at #5273), 6 clauses: slice cylinder → §1.1.5; slice anodyne class → §1.2.4; slice model structure → §3.1.1; final → §3.2.1, Lean `IsFinal`; factorization → WeakFactorizationSystems §2.1.2; the equivalence → §3.2.3, Lean `isFinal_iff`.

Overlap check: read ModelCategories, WeakFactorizationSystems, the family index (main), KanQuillen (this pull request), InfinityCategoryFoundations and CartesianFibrations (#5273), InfinityCategoryFoundations Layer 6 (#2270); nothing shared. KanQuillen and #5273 consume this roadmap and own their instances; ModelCategories owns Smith's theorem and uniqueness, cited here; #2270 plans the simplicial covariant and contravariant structures by another route, and this roadmap owns no instance. No other `Suggested.lean` declares these names.

Source independence: 10 passages compared with 2 sources (Nguyen, Cisinski), none shared beyond what the mathematics forces; largest share Nguyen, about 44 of about 75 locators; contents compared with Nguyen §§2–4: independent. Layers 1 and 2 divide Nguyen §2 by dependency and take in Cisinski §1.3; Nguyen Lemma 3.15 sits in Layer 1; §3.3.3 generalises a proof from §4.

Research link: §2.2.1 is Nguyen's existence theorem (Nguyen 2019, Thm 2.17), the directed form of Cisinski (2019, Thm 2.4.19) and Olschok (2011, Thm 3.16). Nguyen applies it to the covariant, contravariant and (co)Cartesian model structures (Thms 4.5, 4.29). This rests on the README's sources, read this round; Part KanQuillen and the open ∞-category foundations consume it.

## Not verifiable

- Simpson, Thm 9.9.7 (arXiv) = Thm 8.7.3 (print): cited only through Part ModelCategories §4.2.3; not opened.
- Joyal, Prop. E.1.10 (uniqueness): cited only through Part ModelCategories §2.3.2; not opened.
- Whether Nguyen's article has appeared in a journal: the README cites arXiv version 1 only; not looked up.

Automatic checks set aside as false positives: the eleven "dropped binder" leads on the Lean declarations (each names a category or colimit instance that the elaborated type does carry or does not need); a phantom declaration `on`, read out of the docstring phrase "structure on"; and the namespace `TauCetiRoadmap.ModelCategoryTheory.CylinderModelStructures`, named in the Conventions and reported as a Lean name found nowhere.

## Source issues

- **Misprint** in Nguyen at Def. 2.7, p. 4: the third condition names an operation indexed by the map itself; it should be `∂₀ ⊠ j` and `∂₁ ⊠ j`; affects nothing.
- **Misprint** in Nguyen at Def. 2.11, p. 5: the three axioms for a left class name the right class `Anr(I)`; it should be the left class throughout; affects nothing.
- **Misprint** in Nguyen at Thm 2.20, p. 7: the first hypothesis asks the domains of `I` and `Λ` to be cofibrant; it should be `S` and `Λ`, no `I` being in the statement; affects nothing.
- **Misprint** in Nguyen at Lemma 2.22, p. 8: the second homotopy is written with the letter of the first and the wrong ends; it should be `k` from `v` to `w`; affects nothing.
- **Misprint** in Nguyen at 2.27, p. 10: it asks for right fibrations with right fibrant domain; it should be codomain, as in Prop. 2.29; affects nothing.
- **Misprint** in Nguyen at Lemma 3.8, p. 16: the proof calls a final cofibration a trivial cofibration with fibrant domain over its target; it should be fibrant codomain, as Lemma 2.31 needs; affects nothing.
- **Gap** in Nguyen at Prop. 3.11, p. 16: the proof derives closure of final maps under composition from right cancellation alone; it should cite the two-out-of-three argument in the proof of Prop. 3.9; affects the proof.
- **Gap** in Nguyen at Lemma 3.15, p. 17: it calls every right deformation retract right anodyne; the proof exhibits it as a retract of `∂₁ ⊠ i`, so it should assume the retract is in the left class; affects a stated result.
- **Gap** in Nguyen at Prop. 3.16, p. 17: the lift is taken against `∂₀ ⊠ j`, called left anodyne without hypothesis; it should be assumed that the pulled-back map is in the left class; affects a stated result.
- **Misprint** in Cisinski at Lemma 2.4.32, p. 62: the lifting square puts `a r` on the end `{0}` and takes the lift at `∂₁`; with the homotopy from `1_L` to `ir` the ends must be exchanged; affects nothing.

## For the human reviewers

- **Scope.** The source with the largest share of the locators (Nguyen, about 44 of 75) is cited in its arXiv version 1 only, with no journal reference. Cisinski (Cambridge, 2019) and Olschok (Appl. Categ. Structures, 2011) are refereed.
- **Licence.** The copy of Cisinski's book linked in the References (the author's page) states that it is free to view and download for personal use only and not for derivative works. No passage of it was found reproduced.
- **Order.** The open pull request #5273 (InfinityCategoryFoundations, CartesianFibrations) cites this roadmap in many sections. #2270 (InfinityCategoryFoundations, Layer 6) plans the simplicial covariant and contravariant model structures by Lurie's route; no object is shared with this roadmap at present.
