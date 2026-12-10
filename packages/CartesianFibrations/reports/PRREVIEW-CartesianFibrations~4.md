# Review of CartesianFibrations (pull request #5273 at 42a5d0f)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/CartesianFibrations/`
**Verdict:** needs changes

**Summary.** Changes are needed, for four reasons, none of them a false statement: every statement sampled agrees with its source at its locator and the file elaborates. `Suggested.lean` gives five definitions the body `sorry` (the homotopy colimit, the weighted nerve, their projections, the taut scaffold) and states five theorems about them, the classification headline among them; Layers 1 to 3 are Kerodon §5.1 to §5.3 section for section, and the README says so; the marked model structures and the fibration criteria that GeneralizedCohomology §2.11 plans on main are planned again with no citation; and §3.2.5 and §3.2.10 prove again what Part KanQuillen §3.5.3 states. There are four small corrections and three format notes, none blocking; who should own the material shared with GeneralizedCohomology is left to the human reviewers.

Previous review (of the text then in this folder, pull request #2270 at a6d7928; the text at this head is a different one, so most of its findings have no passage left to quote), finding by finding: R01 (the file did not build at the pin) repaired: the file elaborates at the pin, `sorry` the only warning. R02 (objects owned on main planned again without a citation) not repaired: "This roadmap owns Kerodon §5.1, §5.2 and §5.3, the theory of marked simplicial sets and of the cocartesian and cartesian model structures" still names no roadmap outside the two families; the owner on main is now GeneralizedCohomology §2.11 (R03 below). R03 (the layers follow a source's table of contents) not repaired: the source is now Kerodon (R02 below). R04 (references to renumbered sections) repaired: no reference to a former numbering remains. R05 (ModelCategories §3.5.1 cited for homotopy pullbacks) repaired: that label is no longer cited. R06 (two `*Needs:*` lines) repaired: the sections are gone and all 250 labels carry their own `*Needs:*` line. R07 (three consumed declarations missing from the supplier contracts) partly: `SSet.slice.homEquiv` is listed; five other consumed declarations are not (N02). R08 (a repeated Check) repaired: the Check is gone.

## R01 (P1) — Five definitions of `Suggested.lean` have `sorry` as their body, and five theorems, the classification of cocartesian fibrations over `N(C)` among them, are stated about these

A theorem about a definition whose body is `sorry` tests nothing: `weightedNerve F` could be any simplicial set, so `exists_areEquivalentOverBase_weightedNerve` (§3.5.5), `levelwiseEquivalent_iff_areEquivalentOverBase` (§3.5.4), `coCartesianFibration_weightedNerve_π` (§3.3.6), `leftFibration_weightedNerve_π` (§3.3.4) and `tautScaffold_π` (§3.4.4) say nothing about the weighted nerve of §3.3.1. The definitions are `holim`, `holim.π`, `weightedNerve`, `weightedNerve.π` and `tautScaffold` (lines 216 to 233); the module docstring itself speaks of "the `sorry` definition below". Two further definitions carry a `sorry` inside their body, as a proof term: `fiberMapOfSquare` (line 151) and `orientedFiberProduct.δ` (line 293).

The smallest change: delete the five definitions and the five theorems, and name §3.3.4, §3.3.6, §3.4.4, §3.5.4 and §3.5.5 in the docstring as not statable, the missing carrier being the weighted nerve (and the homotopy colimit), which is in neither library; the README keeps them as targets. The alternative is to give `holim` and `weightedNerve` the bodies §3.2.1 and §3.3.1 describe. For the other two, supply the proofs; these elaborate at the pin (tried on a copy of the file): in `fiberMapOfSquare`, `fiber.lift ((fiber U d).ι ≫ F) U' (Fbar.app _ d) (by rw [Category.assoc, w, ← Category.assoc, fiber.ι_comp, const_comp])`; in `orientedFiberProduct.δ`, `(by rw [Category.id_comp, Category.assoc, SSet.constMaps_evalAt, Category.comp_id])` in place of `(by sorry)`.

## R02 (P2) — Layers 1 to 3 are Kerodon §5.1, §5.2 and §5.3 section for section, and the README says so

A Tau Ceti roadmap is organised by what its final targets need, and does not follow a source's arrangement; here a reader gets Kerodon's table of contents, including material the later layers never use, in Kerodon's order. The README states it three times: "following Kerodon §5.1–§5.3" (Summary), "Layer `L` mirrors Kerodon §5.`L` for `L = 1, 2, 3`, and section `L.S` mirrors Kerodon §5.`L`.`S`" (Conventions), "It proceeds in Kerodon's order" (Layer 1); so do the title of the pull request and the family index. The pairs, by number: §1.1 ↔ 5.1.1, §1.2 ↔ 5.1.2, …, §1.7 ↔ 5.1.7; §2.1 ↔ 5.2.1, …, §2.8 ↔ 5.2.8; §3.1 ↔ 5.3.1, …, §3.8 ↔ 5.3.8: 23 sections, each with the title of Kerodon's subsection (Kerodon lines 226–252, its table of contents; the README drops only the prefixes "Application:" and "Digression:"). Inside a section the statements follow too: §1.3.1 to §1.3.6 take Kerodon's items 5.1.3.1 to 5.1.3.11 in order. Of 491 source locators, 343 are Kerodon's. Layer 4 is the roadmap's own and is not concerned.

The `*Needs:*` lines force only part of this order: §1.1 → §1.2 → §1.3 → §1.4; §1.6 after §1.4 and §1.7 after §1.6; §2.2 after §2.1; §3.4 after §3.1 to §3.3 and §3.5 after §3.4; §4.7 after §3.6 and §4.6. They do not force the rest: §1.5 is needed only by §1.7.10 and §4.7.6; §2.6 and §2.7 by one item of §2.8 and by nothing in Layers 3 and 4; §2.8, §3.7 and §3.8 by nothing in the README; §4.1 to §4.5 need Layers 2 and 3 only through §2.1 and one item of §3.1. A reorganisation by the end results (the classification over `N(C)`, the model structures, the extension theorems) would be, for instance: (a) cartesian edges and fibrations with exponentiation (§1.1 to §1.4, §2.1); (b) fiberwise equivalence and equivalences over a base (§1.5 to §1.7); (c) transport and fibrations over `Δ[1]` (§2.2 to §2.5); (d) the marked model structures (§4.1 to §4.5); (e) diagrams over a category and the classification (§3.1 to §3.5); (f) exponentiability, base change and extension (§3.6, §4.6 to §4.8); (g) the discrete case with parametrized transport, and the applications no later layer uses (§2.6 to §2.8, §3.7, §3.8). Remove the three sentences quoted and the "(Layer 1; Kerodon §5.1)" labels of the Summary; the Kerodon locator at each statement stays, and so do the second sources already cited for the main results (HTT, Cor. 2.4.4.4, p. 132; Prop. 3.2.2.10, p. 183; Prop. 2.3.3.8, p. 103; Cor. 3.2.2.12, p. 185, all four read at these pages). Part Straightening cites 24 labels of this README, which follow a renumbering.

## R03 (P2) — The marked model structures and the fibration criteria that GeneralizedCohomology §2.11 plans on main are planned again, with no citation

Two roadmaps would own the same objects, and a roadmap on main is the earlier one. "This roadmap owns Kerodon §5.1, §5.2 and §5.3, the theory of marked simplicial sets and of the cocartesian and cartesian model structures" (Scope and ownership, line 60), and the section names no roadmap outside its family and ModelCategoryTheory. On main, `TauCetiRoadmap/GeneralizedCohomology/README.md`, §2.11, plans under "Unmarked straightening and the categorical model" (lines 1396 to 1412) the mapping-space criterion for Cartesian edges and the fiberwise equivalence criterion, and under "Marked fibrations and Kan extensions" (lines 1439 to 1470) composition and base change, the Cartesian and coCartesian marked model structures over every `S` with the monomorphisms as cofibrations and the fibrant objects marked at the (co)Cartesian edges, the marked anodyne generators, the case `S = Δ[0]` with its Quillen comparison to the Joyal structure, and the simplicial enrichment. Here these are §1.2.1, §1.6.3, §1.4.3 and §1.4.11, §4.3.1 and §4.3.2, §4.2.2 to §4.2.7, §4.5.2, and §4.4.5. The sibling Part InfinityCategoryFoundations already cites GeneralizedCohomology §2.1, so the roadmap is a known neighbour.

The smallest change: in Scope and ownership, name GeneralizedCohomology §2.11 with these two headings, and for each target listed either cite it there or keep it with one clause saying how it differs (for §4.3.1: over a marked base `B⁺`, obtained from the cylinder theorem, with the classes stated). Whether ownership should instead pass to this family is for the human reviewers.

## R04 (P2) — §3.2.5 and §3.2.10 prove again, under another name, what Part KanQuillen §3.5.3 states

An implementer would prove one theorem twice. `holim→(F)` of §3.2.1 has as `n`-simplices the pairs of a chain `σ` of length `n` and an `n`-simplex of `F(σ(0))`: it is the diagonal of the simplicial replacement of `F`. ModelCategoryTheory, Part KanQuillen §3.5.3 (at the head of the pull request that adds that Part, on which this one already depends) states that this diagonal "sends levelwise weak homotopy equivalences to weak homotopy equivalences, and for a projectively cofibrant `F` the map from it to `colim F` is a weak homotopy equivalence", and that it is therefore the homotopy colimit of `F`. These are §3.2.5, §3.2.10 (a) and §3.2.10 (b), each with its own proof route; the README cites Part KanQuillen §1.2.1 and §3.4.1 only.

The smallest change: in §3.2.1 add the sentence identifying `holim→(F)` with the diagonal of the simplicial replacement; state §3.2.5 and §3.2.10 as Part KanQuillen §3.5.3 read through that identification, with that label in their `*Needs:*` lines and in the supplier contracts, and drop the two routes. §3.2.6 (categorical equivalences) is not in that Part and stays.

## C01 — `isLocallyCartesian_of_isCartesian` follows in one line from the library

The statement asks an implementer for nothing: on a copy of the file, `intro X' t q' sq x' y' e' he; exact Edge.IsCartesian.of_isPullback sq (h.of_edge_eq he.symm)` closes it. The README already has it as an API bullet of §1.3.1 ("by base change"). Mark it as a sanity check of the definition `IsLocallyCartesian`, as `markedAnodyneExtensions_lastEdgeHornι_zero` is marked, or leave it to the README.

## C02 — The module docstring does not say why §4.7.1 is not stated

The Summary lists the extension of cocartesian fibrations along categorical equivalences (§4.7.1) as a headline; the docstring's list of what is not stated covers it only through "§4.2 to §4.8", whose reason (the generating set, `μ`, the model structures) is not its reason, and then names "§4.7.3 to §4.7.5" while §4.7.2, inside that range, is stated. What §4.7.1 lacks is categorical equivalences of arbitrary simplicial sets (the pinned `SSet.QCat.IsCategoricalEquivalence` is for quasicategories only). Add §4.7.1 to the last bullet with that reason, and except §4.7.2 from the bullet before it.

## C03 — Pull request #2270 adds the same folder with another text, and the description gives no order

The description says "This work builds on the InfinityCategoryTheory roadmap family of #2270", and #2270 at its head adds `TauCetiRoadmap/InfinityCategoryTheory/CartesianFibrations/README.md` and `Suggested.lean` as well (a text in seven layers; the two heads conflict in both files, in the family index and in the two sibling Parts). Only one of the two can merge as it stands. Say in the description which replaces which, for instance "This pull request replaces the Parts InfinityCategoryFoundations, CartesianFibrations and Straightening of #2270".

## C04 — Scope and ownership gives material to four Parts that are not in the pull request

"Part AdjunctionsAndLocalizations owns Kerodon chapter 6", "Part LimitsAndKanExtensions owns relative exponentials along arbitrary exponentiable fibrations (Kerodon §7.3.7)", and Downstream consumers adds Part YonedaEmbedding and Part AccessibleAndPresentable. None of the four is a folder of this pull request or of main; the only folders named AdjunctionsAndLocalizations and LimitsAndKanExtensions at an open head are those of #2270, whose scope sections refer to that pull request's own CartesianFibrations ("correspondences and the Cartesian model structure are Part CartesianFibrations'"). Say that these statements are outside this roadmap and that the Parts are planned, not that they own them.

## N01 — `SSet.categoricalAnodyneExtensions` is in code font and is declared nowhere

It occurs in the supplier contracts (line 311) and in §1.4.18 beside library names, but neither pinned library nor any `Suggested.lean` declares it: it is the name Part InfinityCategoryFoundations §9.2.3 proposes. Say "the class of categorical anodyne extensions of Part InfinityCategoryFoundations §9.2.3".

## N02 — Five library declarations used in the layers are missing from the supplier contracts

`CategoryTheory.CategoryOfElements.costructuredArrowYonedaEquivalence`, `CategoryTheory.Under.mapFunctor`, `SSet.HomotopyCategory.homMk`, `SSet.Truncated.HomotopyCategory.lift` (Mathlib) and the field `SSet.CoCartesianTransport.homotopy` (Tau Ceti) exist at the pins and are used in `*Needs:*` lines or statements; the contracts would list them.

## N03 — Two definitions are worded differently in the README and in Lean

§1.3.1 defines a locally cartesian edge by the one lift `ẽ` over the nondegenerate edge in the chosen pullback; `IsLocallyCartesian` asks every lift of `e` in every pullback square to be cartesian. They agree (when `q(e)` is degenerate the pullback is `Δ[1] × X_s` and each of the three lifts is cartesian exactly when `e` is cartesian for `X_s ⟶ Δ[0]`), and a sentence saying so would spare the reader the computation. §4.1.7 defines the natural marking for an inner fibration; `naturalMarking` takes any morphism.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1 (Kerodon, Def. 5.1.1.1, Prop. 5.1.1.9, 5.1.1.14, Cor. 5.1.1.15–16) | Poset `{x, y, z}`, `x, y < z` over `[1]`; `Λ[1, 1]` | `y ⟶ z`: cocartesian (only `w = z`), not cartesian (`x ≰ y`). `Λ[1, 1] = {1}` | Agrees | none |
| §1.3 (Kerodon, Def. 5.1.3.1 to Prop. 5.1.3.11, Kerodon lines 38455–38594) | `q(e)` degenerate; `S = Δ[1]`, `Δ[0]` | Pullback `Δ[1] × X_s`: three lifts, each cartesian iff `e` cartesian over a point; Lean and README definitions agree | Agrees | N03 |
| §1.4 (Kerodon, Prop. 5.1.4.8, 5.1.4.14, 5.1.4.15, Kerodon lines 38642 ff.) | `{1} ⊆ Δ[1]`; `Δ[1] ⟶ Δ[0]`; `p = 𝟙`, `e = ι` | `{1}`: not cartesian, pullback along `𝟙` not cartesian. `Δ[1] ⟶ Δ[0]`: cartesian, fiber not Kan, not right. `ι`: both sides false | Agrees | none |
| §1.2.6, `isCartesian_comp_iff` (Kerodon, Cor. 5.1.2.6, Kerodon line 38332) | Hypotheses read | Source: `p`, `q` inner fibrations of simplicial sets, `p(e)` `q`-cartesian; Lean: same binders | Agrees | none |
| §1.6, headline (Kerodon, Thm 5.1.6.1, Cor. 5.1.6.2–4, Lemma 5.1.6.5, Prop. 5.1.6.6–7, Rem. 5.1.6.8, Kerodon lines 39249–39465) | Hypotheses of each; Lean binders | `U` cartesian, `U′` isofibration, `F̄` equivalence; conditions (1), (2); Lean `CartesianFibration U`, `CategoricalFibration U′` | Agrees | none |
| §1.7.10, headline (Kerodon, Prop. 5.1.7.15, Kerodon line 39874; HTT, Cor. 2.4.4.4, p. 132) | Source has cartesian fibrations; README locally cartesian | Over `Δ[1]` locally cartesian fibration is cartesian (cone), cartesian edges = locally cartesian ones and fiber isomorphisms; Thm 5.1.6.1 with `F̄ = 𝟙` | Generalisation sound, declared | none |
| §2.3 (Kerodon, Constr. 5.2.3.1, Rem. 5.2.3.10, Prop. 5.2.3.11, 5.2.3.15, Lemma 5.2.3.13, 5.2.3.16–17) | `C′ = D′ = Δ[0]`; `Δ[0] ⋆_{Δ[0]} Δ[0]` | Conditions (1), (2) reduce to isomorphisms; edge in `C`: (1) implies (2). Join is `Δ[1]`, first factor at `0` | Agrees | none |
| §2.4, headline (Kerodon, Thm 5.2.4.1, Cor. 5.2.4.2, 5.2.4.4, 5.2.4.7, Prop. 5.2.4.5, Kerodon lines 40876–41010) | Three conditions; `Y = Δ[0]` | (1), (2) categorical equivalences, (3) cocartesian edges; `Y = Δ[0]`: blunt join against join | Agrees | none |
| §3.0, §3.2 (Kerodon, Constr. 5.3.2.1, Prop. 5.3.2.17, 5.3.2.20, Cor. 5.3.2.23) | `∅ ⟶ Δ[0]` on `[1]`; discrete `C` | Fiber over `0` empty; `holim_n = ∐_σ F(σ(0))_n`, coproduct for discrete `C`; `θ` onto `colim` | Agrees | none |
| §3.2.5, §3.2.10 against Part KanQuillen §3.5.3 | `n`-simplices on each side | `∐_{σ ∈ N(C)_n} F(σ(0))_n` on both: the diagonal of the simplicial replacement | Same object | R04 |
| §3.1 (Kerodon, Prop. 5.3.1.7, 5.3.1.21, Cor. 5.3.1.22–23) | `{0} ⊆ Δ[1]`; route of §3.1.9 | Sections over `Δ[1]`: ∅, fiber over `0`: a point. README uses 5.3.1.21 for 5.3.1.23, where the source cites 5.3.1.22 | Agrees; README route sounder | none |
| §3.3 (Kerodon, Def. 5.3.3.1, Ex. 5.3.3.12, Prop. 5.3.3.15, Cor. 5.3.3.16, 5.3.3.20, Prop. 5.3.3.24) | `{1} ⊆ Δ[1]` on `[1]`; `A = ∂Δ[n]`, `Λ[n, i]` | One edge `(0, ∗) → (1, 1)`, none to `(1, 0)`. `Λ[n, i]` contains the face opposite `n` iff `i < n`: left, not right | Agrees | R01 for the Lean |
| §3.5, headline (Kerodon, Def. 5.3.5.1, Prop. 5.3.5.2, Thm 5.3.5.6, 5.3.5.7; HTT, Prop. 3.2.2.10, p. 183) | `C` empty; Lean statements | Both sides true for empty `C`. Lean: `weightedNerve` is `sorry`, so the two statements constrain nothing | README agrees; Lean vacuous | R01 |
| §3.6 (Kerodon, Prop. 5.3.6.1, 5.3.6.7, Lemma 5.3.6.3, 5.3.6.5, 5.3.6.6; HTT, Cor. 3.2.2.12, p. 185) | `N({0 < 2}) ⊆ Δ[2]` | Pullback along `Λ[2, 1]`: two points against `Δ[1]`; isofibration, not cocartesian, not exponentiable | Agrees | none |
| §3.7.9, headline (Kerodon, Thm 5.3.7.8, Kerodon line 43991) | Lean `orientedFiberProduct`, `π`, `δ` | Pullback along evaluation at `0`, `π` evaluation at `1`, `δ = (𝟙, F ≫ const)`; `δ ≫ π = F` | Agrees | R01 (proof term) |
| §3.8.6, headline (Kerodon, Def. 5.3.8.1, Prop. 5.3.8.11; HTT, Prop. 2.3.3.8, p. 103) | `E = ∅`; `𝟙` against `const 0` on `Δ[1]` | ∅: holds. `const 0` is no equivalence over `Δ[0]` (no isomorphism to `𝟙` in `Fun(Δ[1], Δ[1])`) | Agrees | none |
| §4.1 (Nguyen, 4.19, 4.23, 4.24; HTT, Def. 3.1.1.8) | `μ(X^♭)` for a nerve; `(X × Y)^♭` | Simplices with identity edges are vertices: discrete. `(a, b)` degenerate iff both are | Agrees | N03 |
| §4.2, §4.3 (Nguyen, Lemma 4.26, Thm 4.29, Lemma 4.34, Prop. 4.37; Cisinski–Nguyen, Thm 1.11, Rem. 1.9–1.10) | `{0}^♯ ⟶ (Δ[1])^♯`; retraction of §4.2.7 (d) | `{0} ⊆ Δ[1]` right fibration, no retraction: left, not right anodyne. `r(1, 0) = 0` monotone; `r(1, 1) = 0` would not be | Agrees | R03 |
| §4.5 (HTT, Rem. 3.1.4.5–6, Thm 3.1.5.1, Prop. 3.1.5.3) | `(Δ[1])^♭ ⟶ (Δ[1])^♯`; `Δ[1] ⟶ Δ[0]` | Fibrant models `Δ[1]` against `J`: not equivalent. `Δ[1]^♭ ⟶ Δ[0]` not a cocartesian equivalence | Agrees | R03 |
| §4.7, headline (Kerodon, Cor. 5.6.7.3, Kerodon line 49535; Cisinski–Nguyen, Cor. 2.5, Prop. 2.7, Rem. 3.6) | `∅ ⟶ ∅`; Lean of §4.7.2 | Inner anodyne is bijective on vertices, so `C = ∅`. Lean: `Quasicategory C`, cocartesian `U`, inner anodyne `F`, pullback | Agrees | C02 |
| §2.1.4, §2.2.6, headlines (Kerodon, Thm 5.2.1.1, Prop. 5.2.2.8) | `B = ∅` | `Fun(∅, X) ⟶ Fun(∅, S)` is an isomorphism: cocartesian | Agrees | none |
| Conventions | Pointed sets; `{y < z} ⊔ {w}`; representable presheaf | Transport along `f` is `f`. Cartesian (lift `y ⟶ z`), not cocartesian (`w`). `(h_X.Elements)ᵒᵖ = Over X` | Agrees | none |
| `Suggested.lean` at the pin | One-tactic probe; two library lemmas; the two proof terms | 19 theorems: none closes by `rfl`, `simp`, `infer_instance`. Two close by a library lemma. Both `sorry` proof terms replaced, file elaborates | 26 `sorry` warnings, no error | R01, C01 |

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1.3, §4.8.3 | ModelCategoryTheory, Part AccessibleLimits §7.1.4 | yes | label present; statement not read | main |
| §4.2.1, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §1.1.1 | yes | label present; statement not read | head of its open pull request |
| §4.1.6, §4.2.1, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §1.1.4 | yes | label present; statement not read | head of its open pull request |
| §4.2.2, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §1.2.1 | yes | label present; statement not read | head of its open pull request |
| §4.2.2, §4.2.4, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §1.2.3 | yes | label present; statement not read | head of its open pull request |
| §4.3.4, §4.6.2, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §1.3.4 | yes | label present; statement not read | head of its open pull request |
| §4.3.4, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §2.1.2 | yes | label present; statement not read | head of its open pull request |
| §4.3.4, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §2.1.4 | yes | label present; statement not read | head of its open pull request |
| §3.8.9, §4.3.1, §4.8.2, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §2.2.1 | yes | yes, statement read | head of its open pull request |
| §4.3.1, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §2.2.2 | yes | label present; statement not read | head of its open pull request |
| §3.5.8, §3.8.9, §4.4.2, §4.6.1, §4.6.9, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §2.2.4 | yes | yes, statement read | head of its open pull request |
| §3.8.9, §4.3.1, §4.8.2, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §3.1.1 | yes | yes, statement read | head of its open pull request |
| §4.6.2, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §3.2.2 | yes | label present; statement not read | head of its open pull request |
| §4.6.2, §4.8.3 | ModelCategoryTheory, Part CylinderModelStructures §3.3.2 | yes | label present; statement not read | head of its open pull request |
| §3.2.9, §3.8.9, §4.2.8, §4.4.5, §4.8.3 | ModelCategoryTheory, Part KanQuillen §1.2.1 | yes | label present; statement not read | head of its open pull request |
| §3.2.5, §3.8.9 | ModelCategoryTheory, Part KanQuillen §3.4.1 | yes | yes, statement read | head of its open pull request |
| §4.4.2, §4.8.3 | ModelCategoryTheory, Part ModelCategories §1.1.1 | yes | label present; statement not read | head of its open pull request |
| §3.2.9, §3.5.8, §3.8.9, §4.5.2, §4.6.1, §4.8.1, §4.8.3 | ModelCategoryTheory, Part ModelCategories §2.1.1 | yes | label present; statement not read | head of its open pull request |
| §4.6.1, §4.8.3 | ModelCategoryTheory, Part ModelCategories §2.1.3 | yes | label present; statement not read | head of its open pull request |
| §3.5.8, §3.8.9 | ModelCategoryTheory, Part ModelCategories §2.1.4 | yes | label present; statement not read | head of its open pull request |
| §3.5.8, §3.8.9, §4.5.2, §4.6.7, §4.6.8, §4.8.1, §4.8.3 | ModelCategoryTheory, Part ModelCategories §2.2.1 | yes | label present; statement not read | head of its open pull request |
| §3.2.10 | ModelCategoryTheory, Part ModelCategories §3.1.1 | yes | label present; statement not read | head of its open pull request |
| §3.2.10 | ModelCategoryTheory, Part ModelCategories §3.1.4 | yes | yes, statement read | head of its open pull request |
| §3.2.9, §3.5.8 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes | label present; statement not read | head of its open pull request |
| §3.2.9, §3.2.10 | ModelCategoryTheory, Part ModelCategories §6.1.3 | yes | label present; statement not read | head of its open pull request |
| §3.2.8 | ModelCategoryTheory, Part ModelCategories §6.2.6 | yes | yes, statement read | head of its open pull request |
| §4.4.5, §4.5.3, §4.8.3 | ModelCategoryTheory, Part MonoidalModelCategories §3.1.1 | yes | label present; statement not read | head of its open pull request |
| §4.4.5, §4.8.3 | ModelCategoryTheory, Part MonoidalModelCategories §5.1.1 | yes | label present; statement not read | head of its open pull request |
| §4.1.6, §4.8.3 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1 | yes | label present; statement not read | main |
| §4.1.6, §4.8.3 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.2 | yes | label present; statement not read | main |
| §2.1.1, §2.2.12, §2.2.13, §2.2.14, §2.4.1, §2.7.5 and 1 more | InfinityCategoryFoundations Layer 1 | yes | tagged statements present; not read one by one | tags 00TH, 00TL, 00UD, 00X1, 021A in the section |
| §2.8.7 | InfinityCategoryFoundations §1.1 | yes | tagged statements present; not read one by one | tags 00TY in the section |
| §1.6.2, §1.7.4, §1.7.5 | InfinityCategoryFoundations §1.2 | yes | tagged statements present; not read one by one | tags 00XC in the section |
| §2.0.1 | InfinityCategoryFoundations §2.0.2 | yes | tagged statements present; not read one by one | tags 00HF in the section |
| §1.2.1, §1.2.3, §1.2.4, §1.2.6, §1.6.1 | InfinityCategoryFoundations §2.1 | yes | tagged statements present; not read one by one | tags 010L, 010Q, 0110, 0111 in the section |
| §3.2.4, §3.2.5, §3.2.10 | InfinityCategoryFoundations §2.2 | yes | tagged statements present; not read one by one | tags 032K, 032R in the section |
| §1.5.11 | InfinityCategoryFoundations §3.9 | yes | tagged statements present; not read one by one | tags 0562 in the section |
| §1.2.6, §1.4.4, §1.7.1, §2.3.6 | InfinityCategoryFoundations §5.1 | yes | tagged statements present; not read one by one | tags 01BJ, 01BL in the section |
| §1.1.1, §1.4.12, §2.1.2 | InfinityCategoryFoundations §5.2 | yes | tagged statements present; not read one by one | tags 01CU in the section |
| §2.4.3, §3.3.8, §3.4.5, §3.5.3, §3.6.4, §4.7.2 | InfinityCategoryFoundations §5.3 | yes | tagged statements present; not read one by one | tags 01BP, 01BQ in the section |
| §1.4.18, §1.6.6, §1.7.1, §2.0.1, §2.1.3, §3.1.1 and 6 more | InfinityCategoryFoundations §5.4 | yes | tagged statements present; not read one by one | tags 00J8, 01BT, 01BV, 01GS in the section |
| §1.7.9, §2.2.13 | InfinityCategoryFoundations §6.1 | yes | tagged statements present; not read one by one | tags 014L in the section |
| §1.4.2 | InfinityCategoryFoundations §6.2 | yes | tagged statements present; not read one by one | tags 0157 in the section |
| §2.2.11, §2.2.14, §2.5.5, §2.6.2, §2.7.1, §2.7.3 and 3 more | InfinityCategoryFoundations §6.3 | yes | tagged statements present; not read one by one | tags 01QH, 01QL, 01QN, 022N, 022U, 022V, 022W, 022X, 022Z, 0230 in the section |
| §3.4.6, §4.6.7 | InfinityCategoryFoundations §6.4 | yes | tagged statements present; not read one by one | tags 0231 in the section |
| §2.2.13, §2.4.1, §3.1.1, §3.1.7, §3.2.9, §3.6.1 | InfinityCategoryFoundations §6.5 | yes | tagged statements present; not read one by one | tags 00TP, 0153, 0154, 032V in the section |
| §2.2.13, §4.2.8 | InfinityCategoryFoundations §6.6 | yes | tagged statements present; not read one by one | tags 00TE in the section |
| §2.2.14, §2.3.1, §2.3.5 | InfinityCategoryFoundations §7.3 | yes | tagged statements present; not read one by one | tags 016Y, 0234, 02QU in the section |
| §1.1.2, §1.4.13, §1.4.14, §1.4.15, §1.4.17, §1.5.7 and 3 more | InfinityCategoryFoundations §7.6 | yes | tagged statements present; not read one by one | tags 018L, 01BZ, 01NS, 0235, 04Q4 in the section |
| §1.1.5, §3.1.9, §3.4.6, §3.5.2 | InfinityCategoryFoundations §7.7 | yes | tagged statements present; not read one by one | tags 0196, 01NT, 02LJ in the section |
| §1.4.5, §1.7.3, §1.7.9, §2.3.6, §2.4.3, §3.1.2 and 2 more | InfinityCategoryFoundations §8.1 | yes | tagged statements present; not read one by one | tags 01ES, 01EV, 01EX, 01GV, 01GW in the section |
| §1.1.3, §1.4.9, §1.5.6, §2.2.13 | InfinityCategoryFoundations §8.2 | yes | tagged statements present; not read one by one | tags 019D, 019E, 019F, 01H0, 01NU in the section |
| §1.7.4, §1.7.7, §2.2.13, §2.7.5, §3.1.3, §3.4.7 and 1 more | InfinityCategoryFoundations §8.3 | yes | tagged statements present; not read one by one | tags 01EZ, 01H4, 01NV, 0237 in the section |
| §1.2.5, §1.7.8, §2.4.5, §3.1.3, §4.4.1 | InfinityCategoryFoundations §8.4 | yes | tagged statements present; not read one by one | tags 01DK, 023A in the section |
| §1.6.1, §1.6.3, §1.6.4, §1.7.4, §1.7.8, §2.4.5 and 2 more | InfinityCategoryFoundations §8.5 | yes | tagged statements present; not read one by one | tags 01F1, 01F3, 01H7, 01NX, 01NY in the section |
| §1.7.2, §3.2.9, §3.6.3, §4.5.2, §4.5.3, §4.6.8 and 1 more | InfinityCategoryFoundations Layer 9 | yes | tagged statements present; not read one by one | tags 01HE in the section |
| §1.4.18 | InfinityCategoryFoundations §9.2.3 | yes | yes, statement read | label read |
| §1.4.18 | InfinityCategoryFoundations §9.2.4 | yes | yes, statement read | label read |
| §1.4.18 | InfinityCategoryFoundations §9.2.5 | yes | yes, statement read | label read |
| §1.4.18 | InfinityCategoryFoundations §9.3.1 | yes | yes, statement read | label read |
| §1.6.1, §1.6.5, §1.7.1, §1.7.4, §1.7.9, §2.4.5 and 6 more | InfinityCategoryFoundations §10.1 | yes | tagged statements present; not read one by one | tags 01DR, 01DY, 01E6, 01HC, 032X in the section |
| §3.8.1, §3.8.2, §3.8.3, §3.8.4, §3.8.5, §3.8.6 | InfinityCategoryFoundations §10.2 | yes | tagged statements present; not read one by one | tags 03T2, 03T6, 03T7, 03T9, 03TC, 03TF, 0575 in the section |
| §1.6.3, §1.6.5, §1.7.4, §1.7.7, §2.4.5, §3.5.2 and 6 more | InfinityCategoryFoundations §10.3 | yes | tagged statements present; not read one by one | tags 01HJ, 01HK, 033V in the section |
| §1.7.2, §3.2.6, §3.4.1, §3.5.2, §3.5.5, §3.6.3 and 1 more | InfinityCategoryFoundations §10.4 | yes | tagged statements present; not read one by one | tags 01E8, 01EE, 01EJ, 033Z in the section |
| §1.7.8, §2.3.11, §2.4.1, §2.4.2, §2.4.3, §2.4.4 and 2 more | InfinityCategoryFoundations §10.5 | yes | tagged statements present; not read one by one | tags 01F7, 01FA, 01FB, 01FC, 01FF, 01FJ, 0340, 0345 in the section |
| §1.4.16, §1.4.17, §1.7.2, §1.7.3, §1.7.4, §1.7.8 and 10 more | InfinityCategoryFoundations §10.6 | yes | tagged statements present; not read one by one | tags 01FS, 01FV, 01FW, 01FX, 01G0, 01G1, 01G3, 01G5, 01G6, 01G7, 02VQ in the section |
| §1.7.4, §3.5.1 | InfinityCategoryFoundations §10.7 | yes | tagged statements present; not read one by one | tags 0238, 0347, 034R in the section |
| §3.6.4, §3.6.5, §3.7.6, §4.7.4 | InfinityCategoryFoundations §10.8 | yes | tagged statements present; not read one by one | tags 02TP, 02TX, 046N, 046Q in the section |
| §1.4.17, §1.7.11, §3.2.9, §3.5.8, §4.6.7, §4.8.2 and 1 more | InfinityCategoryFoundations Layer 11 | yes | tagged statements present; not read one by one | no tag quoted |
| §1.3.5, §1.5.11, §1.6.2, §1.7.5, §2.3.7, §2.7.7 and 1 more | InfinityCategoryFoundations §12.1 | yes | tagged statements present; not read one by one | tags 01J5, 01P2, 01P8 in the section |
| §2.4.1, §3.7.4 | InfinityCategoryFoundations §12.2 | yes | tagged statements present; not read one by one | tags 01HR, 01HW, 01HZ in the section |
| §1.7.6, §2.8.5, §3.6.8, §3.7.1, §3.7.2, §3.7.4 and 2 more | InfinityCategoryFoundations §12.4 | yes | tagged statements present; not read one by one | tags 01KF, 01KQ, 01KU, 02VT, 05YH in the section |
| §1.2.1, §2.3.7 | InfinityCategoryFoundations §12.5 | yes | tagged statements present; not read one by one | tags 01KX, 01L2, 01L5 in the section |
| §1.2.1, §1.2.2, §1.2.3, §1.2.4, §1.3.5, §1.5.3 and 3 more | InfinityCategoryFoundations §12.8 | yes | tagged statements present; not read one by one | tags 01PG, 01PK, 01PL, 01PQ, 01PT, 01PV, 01TP in the section |
| §3.1.1, §3.1.8, §3.2.9, §3.6.1, §3.7.9 | InfinityCategoryFoundations §13.3 | yes | tagged statements present; not read one by one | tags 02J2, 02J5 in the section |
| §1.5.11, §1.5.12 | InfinityCategoryFoundations §13.6 | yes | tagged statements present; not read one by one | tags 0584, 0587 in the section |
| §3.3.7 | InfinityCategoryFoundations §13.7 | yes | tagged statements present; not read one by one | tags 057M in the section |
| §1.6.1, §1.6.2, §1.6.3 | InfinityCategoryFoundations §14.1 | yes | tagged statements present; not read one by one | tags 01PE in the section |
| §1.5.11 | InfinityCategoryFoundations §14.2 | yes | tagged statements present; not read one by one | tags 05AN in the section |
| §1.5.11, §1.6.2 | InfinityCategoryFoundations §14.3 | yes | tagged statements present; not read one by one | tags 05AX, 05BD, 06SP in the section |
| §1.6.3, §1.7.4, §1.7.5, §1.7.10 | InfinityCategoryFoundations §14.4 | yes | tagged statements present; not read one by one | tags 01HG, 01JX in the section |
| §3.3.7 | InfinityCategoryFoundations §14.6 | yes | tagged statements present; not read one by one | tags 05BL in the section |
| §2.4.1, §3.2.6, §3.3.8, §3.5.2, §3.6.2, §3.6.3 | InfinityCategoryFoundations §14.8 | yes | tagged statements present; not read one by one | tags 01HH, 023D in the section |
| §3.8.8, §3.8.9 | InfinityCategoryFoundations §15.4 | yes | tagged statements present; not read one by one | tags 03SG, 05P6 in the section |
| §1.5.9, §3.8.8, §4.7.6 | InfinityCategoryFoundations §15.5 | yes | tagged statements present; not read one by one | tags 03SJ, 03SK, 03TH, 06T4 in the section |
| §1.5.8, §1.5.9, §1.5.10, §3.8.8 | InfinityCategoryFoundations §15.8 | yes | tagged statements present; not read one by one | tags 047B, 047E, 047G, 05PC, 05PD in the section |

- Source locators checked against the text: 372 distinct numbered statements cited; every Kerodon number exists in the PDF of 25 June 2026 with the cited kind of statement, and all 307 pairs of a Kerodon number and its tag agree with the PDF; 59 Kerodon statements read for hypotheses, 8 HTT printed pages checked (all right), HTT Cor. 2.4.4.4 read, 8 Nguyen and 8 Cisinski–Nguyen statements opened.
- Library declarations opened at the pin: `SSet.Edge.IsCartesian.of_isPullback`, `.of_edge_eq` (`TauCeti/AlgebraicTopology/Quasicategory/Cartesian/Basic.lean`), `SSet.fiber`, `fiber.lift`, `fiber.ι_comp` (`SimplicialSet/Fiber.lean`), `SSet.constMaps_evalAt` (`SimplicialSet/WeaklyContractible.lean`), `MarkedSSet.markedAnodyneGenerators`, `markedAnodyneGenerators_le` (`Marked/Anodyne.lean`), `SSet.Edge.IsEquivalence` (`Quasicategory/Core.lean`), `SSet.QCat.IsCategoricalEquivalence`; no weighted nerve, homotopy colimit of simplicial sets, locally cartesian edge, minimal ∞-category or oriented fiber product in either library.
- Cross-roadmap citations resolved: 30 labels of ModelCategoryTheory (3 on main, 27 at the heads of the open pull requests that add those Parts), 59 sections and labels of Part InfinityCategoryFoundations with every quoted tag found in the cited section; 67 tag citations between this README's own layers, all found; the 24 labels Part Straightening cites exist.
- Automatic checks: the targeted build passes; the dependency check prints `depcheck: 31 roadmaps, 142 edges, 0 problem(s)`, no UPWARD or CYCLE line; no change outside `TauCetiRoadmap/InfinityCategoryTheory/`.
- Elaboration: `lake env lean` on the file, exit 0, 26 `sorry` warnings (19 theorems, 7 definitions), no other message. `#check`-level comparison of the 39 elaborated signatures with the README: binders equal; the eleven declarations reported as having lost `[SmallCategory C]` carry it.
- Downstream use: classification over `N(C)` (§3.5.5, named by the Summary and by Part Straightening), 5 clauses: diagrams of ∞-categories → Mathlib `Functor`, `SSet.Quasicategory`; levelwise equivalence → §3.5.1; weighted nerve → §3.3.1 (in Lean: no provider, R01); cocartesian fibration → Tau Ceti `SSet.CoCartesianFibration`; equivalence over the base → §1.7.1.
- Downstream use: the cocartesian model structure with cocartesian fibrations fibrant (§4.3.1, §4.3.2), 5 clauses: marked simplicial sets → Tau Ceti `TauCeti.MarkedSSet`; slice and model structure → Mathlib `Over`, `HomotopicalAlgebra.ModelCategory`; marked left anodyne class → §4.2.2; existence → ModelCategoryTheory, Part CylinderModelStructures §3.1.1; natural marking → §4.1.7. Not statable at the pins, as the docstring says.
- Downstream use: extension along categorical equivalences (§4.7.1, cited by Part Straightening), 4 clauses: monic categorical equivalence of simplicial sets → Part InfinityCategoryFoundations §10.4; cocartesian fibration → Tau Ceti; pullback square → Mathlib `IsPullback`; proof inputs → §4.6.6, §4.6.8.
- Overlap check: read LimitsAndKanExtensions, Straightening, AdjunctionsAndLocalizations and CartesianFibrations of #2270 (scope sections), KanQuillen (#4663), GeneralizedCohomology, AccessibleLimits, EnhancedDerivedSheaves; not read: InfinityCategoryFoundations, PresheavesAndCompletions and AccessibleInfinityCategories of #2270. The folder itself is shared with #2270, whose other Parts name its CartesianFibrations as owner (C03); the fibration criteria and the marked model structures: owner GeneralizedCohomology §2.11 on main (R03); the homotopy colimit of a diagram of simplicial sets with its invariance and comparison: owner Part KanQuillen §3.5.3 (R04); EnhancedDerivedSheaves E0.7 consumes Tau Ceti's declarations and owns none of these; nothing shared with AccessibleLimits.

Source independence: 76 passages compared with 4 sources (Kerodon, HTT, Nguyen, Cisinski–Nguyen), no sentence shared beyond statements the mathematics forces, longest common run 8 words; largest share Kerodon, 343 of 491 locators; contents compared with Kerodon: Layers 1 to 3 follow §5.1 to §5.3 one to one (R02).

Research link: Layers 1 to 3 are the fibration theory of Lurie, *Kerodon* §5.1–§5.3 and *Higher Topos Theory* (2009) §2.4, §3.2; Layer 4 gives the cocartesian model structure of Nguyen (2019) and the extension results that Cisinski–Nguyen (2022) use for the universal cocartesian fibration; rests on the README's references and the texts read.

## Not verifiable

- Cisinski, *Higher Categories and Homotopical Algebra* (25 locators) and Nguyen, *A note on coCartesian fibrations* (7 locators): not opened.
- HTT printed pages other than the 8 checked, and Adámek–Rosický, which is cited without a locator in §4.1.3.
- The ModelCategoryTheory labels of the table marked "statement not read": only their existence at the open heads was checked.

Automatic checks set aside as false positives: the 160 reports of TeX-only syntax are subscripts such as `X_{e/}` inside code spans that continue over a line break; the report that eleven declarations lost the binder `[SmallCategory C]` is wrong, since each elaborated type carries it.

## Source issues

- **Misprint** in Kerodon at Remark 5.1.6.8, printed p. 1036: the source says to assume (2) and concludes that an edge is q-cartesian; it should be assume (2′) and conclude q′-cartesian; affects nothing.
- **Misprint** in Kerodon at Notation 5.1.3.10, printed p. 1012: the source says X_y denotes the fiber over y; it should be X_s, the fiber of q over the vertex s; affects nothing.
- **Gap** in Kerodon at Corollary 5.3.1.23, printed p. 1109: the source says the statement over an arbitrary simplicial set follows from Corollary 5.3.1.22, which assumes ∞-categories; it should be deduced from Proposition 5.3.1.21 and the left anodyne inclusion of the cone point; affects the proof.
- **Misprint** in Kerodon at Corollary 5.2.4.4, proof, printed p. 1074: the source says the transformation ends at the restriction to {1} × M₁; it should be {1} × M₀; affects nothing.

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.11 on main (README lines 1396–1470) plans the marked model structures and fibration criteria this roadmap details (R03); whether ownership moves to this family is a decision about a roadmap on main.
- **Scope.** Pull request #2270 adds the same three folders with other texts; the description says this one "builds on" it and does not say which is to merge (C03).
- **Licence.** Kerodon was read as the PDF at kerodon.net (dated 25 June 2026); the README follows its §5.1–§5.3 statement by statement in its own words (R02); HTT from the author's page.
