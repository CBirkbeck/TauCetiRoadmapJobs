<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31718#issuecomment-7646376451 -->
Review (claude) of 6c8a5aa

Verdict: accepted

**Source independence:** about 57 passages compared with 2 sources (Kerodon, Cisinski–Nguyen) this round, none shared; largest share Kerodon, 541 distinct tags among about 575 locators; contents compared with Kerodon chapter 7: thirteen layers against seven sections, not one to one, the common order forced by the dependency lines named above.

**Research link:** The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. Both findings and both small corrections of the fourth review are repaired, and the repaired passages (the new §11.2.3, the route of §2.1.4, the coproduct and union clauses of §11.1.1 and §11.4.1, the one-diagram form of §4.3.2) agree with Kerodon at their numbers and with the supplier sections they cite at the open heads. The fifteen sampled sections were read against the sources and no statement, Check or route sentence was found false. There are three small corrections and two format notes, none blocking.

## C01 — §11.4.1 (c) is stated for increasing unions, while the cited Prop. 7.6.5.13 and Cor. 7.6.5.14 hold for every sequence, and the general form follows from sections already cited

A reader who cites §11.4.1 (c) for a sequence `K(0) → K(1) → ⋯` whose maps are not monomorphisms finds only the union case, although the locators name the general statements (Kerodon lines 65726–65746) and the README says so itself. The restriction was made because Kerodon's proof passes through its Prop. 9.1.6.1, which no supplier states. The general case does not need it: factor the maps inductively as monomorphisms `K′(n) ⊆ K′(n + 1)` followed by trivial Kan fibrations `K′(n) → K(n)`; the map of colimits `⋃ K′(n) → K` is a categorical equivalence because categorical equivalences are closed under filtered colimits (Part InfinityCategoryFoundations §13.3.7, read at its open head: Kerodon, Cor. 4.8.8.11); categorical equivalences are left cofinal (§5.1.1), so by §5.2.3 (b) the limits indexed by `K′(n)` and `K(n)`, and by `⋃ K′(n)` and `K`, are the same, and the union case applies to `K′`.

Would the author state (c) for an arbitrary sequence with colimit `K`, add this reduction to the route and Part InfinityCategoryFoundations §13.3.7 with §5.2.3 to the *Needs:* line. Instance the general form must pass: the constant sequence `Δ[1] → Δ[0] → Δ[0] → ⋯` with colimit `Δ[0]` and `g` an object `Y`: `X(0)` is the limit of the constant diagram on `Δ[1]`, namely `Y`, every later `X(n)` is `Y`, and the limit of the tower is `Y`.

## C02 — The route of §11.4.1 (c) cites §5.2.2 for a step that is §5.2.3 (b)

The route passes from colimits of `gᵒᵖ` to colimits of its composite with the comparison map `θ` from the homotopy colimit, and the statement is an "if and only if" between objects with neither colimit assumed to exist. §5.2.2 compares cones and transformations that are already defined on the target of the cofinal map; that a colimit of `gᵒᵖ ∘ θ` is a colimit of `gᵒᵖ` is the transfer of existence, §5.2.3 (b) ("has a limit if and only if `f ∘ e` has one, with the same limits"). Cite §5.2.3 (b) in the route and add §5.2.3 to the *Needs:* line of §11.4.1 (the plan's prerequisites with it).

## C03 — `coCart(𝒜)` as defined in §13.1.1 is not closed under isomorphism in `H_𝒜`, so "the restriction of a right adjoint" in §13.2.1 does not land in it for every choice of adjoint

§13.1.1 takes as objects the pairs `(X, p)` with `p` a cocartesian fibration. For `A = J` the nerve of the groupoid with two isomorphic objects, the object `(Δ[0], {0} → J)` of `H_𝒥` is isomorphic to `(J, id)`, since the inclusion is an equivalence over `J`, yet `{0} → J` is not a cocartesian fibration (the edge `0 → 1` has no lift). A right adjoint on slices is defined up to isomorphism only, so its restriction to `coCart(ℬ)` takes values in objects isomorphic to cocartesian fibrations, not in `coCart(𝒜)` as defined; an implementer of §13.2.1 has to guess which choice is meant. Cisinski and Nguyen avoid this in 8.15 by making "is a cocartesian fibration" a property of the object of the slice up to equivalence (Cisinski–Nguyen lines 1093–1099).

Smallest change, either of two: in §13.1.1 take as objects the pairs isomorphic in `H_𝒜` to one with `p` a cocartesian fibration (and say the same of morphisms), as the source does; or in §13.2.1 say that `u^*` is a functor `coCart(ℬ) → coCart(𝒜)` whose composite to `H_𝒜` is isomorphic to the restriction of the right adjoint, for instance the one given by strict pullbacks `A ×_B E → A`. Either passes the instance above; the statements of §13.1.3 and §13.2.1 are unchanged.

## N01 — `u_!` names two different functors in §13.2

In the route of §13.2.1 `u_!` is postcomposition with the edge `𝒜 → ℬ` on slices (and is not introduced under that name in the statement); in §13.2.2 it is left Kan extension `Fun(A, 𝒬) → Fun(B, 𝒬)`. The Check of §13.2.2 shows that the left adjoint of base change on `coCart` is not postcomposition. A second letter for one of them would spare the reader the comparison.

## N02 — A sharper Check for §2.1.4

The Check uses the empty diagram, which fails every connectivity hypothesis at once. One that tells `(n + 1)`-connective from `n`-connective: for `C = 𝒮`, the discrete `X = {a, b}` and `K = ∂Δ[1]` (nonempty, not connected), the product of `id_X` with itself in `𝒮_{/X}` is `X ×_X X = X`, two points, while the product of its images in `𝒮` has four.

## Repairs of the fourth review

| fourth review | state | repaired passage |
|---|---|---|
| F01, pullback functors and the cartesianness of `ev₁` | repaired | new §11.2.3: "(a) … `σ` is a pullback square (`SSet.IsPullbackSquare`) if and only if `u` is `ev₁`-cartesian, if and only if `u` is locally `ev₁`-cartesian. (b) … a pullback functor along `f` is a functor `f^* : C_{/Y} → C_{/X}` right adjoint to `f_!` … (c) … `C` admits pullbacks; every postcomposition functor `f_!` has a right adjoint; `ev₁` is a locally cartesian fibration …; `ev₁` is a cartesian fibration"; §12.2.1, §12.2.3, §12.3.1 and §13.2.1 cite it in statement and *Needs:* |
| F02, route of §2.1.4 (a) | repaired | "the map `U_{/F₀} : E_{/F₀} → C_{/(U ∘ F₀)}` is a trivial Kan fibration (Part InfinityCategoryFoundations §11.2.16), hence an equivalence of ∞-categories, so the vertex `F` of `E_{/F₀}` is final if and only if its image `U ∘ F` is final" — Kerodon's own proof of Var. 7.1.4.14 (Kerodon line 55366) |
| C01, coproducts and unions of indexing simplicial sets | repaired, the second in a narrower generality than the source (C01 above) | §11.1.1: "an object is a limit of the diagram `f : K → C` they define on the coproduct `K = ⊔_i K_i` if and only if it is a product of the `X_i`"; §11.4.1 (c); the route of §11.5.1 cites both |
| C02, one-diagram form of §4.3.2 (b) | repaired | "`q : K → Fun_{/C}(C, E)` is a diagram each of whose evaluations `q_{C₀}` has a colimit in `E_{C₀}` preserved by every covariant transport functor … then `q` has a colimit", as Kerodon's Cor. 7.1.10.3 (line 56829); the route of §9.1.3 applies it |

The repaired patterns were looked for in the rest of the text. An object used in a statement and stated by no label: every "right adjoint of" and "left adjoint of" in the README now has a provider (§1.2.2, §6.6.3, §11.2.3, AdjointFunctorsAndLocalizations); `G` of §12.3.1 is given through §11.2.3 (b) and the trivial Kan fibration `C_{/1} → C`. A route sentence about connectivity or truncation: none other than §2.1.4. A route that uses a form for one diagram or for an indexing union that no label states: C02 above is the one remaining slip of this kind.

## Verified sound

**Principles.** No algorithm, no gap token, no "must provide" line, no supplier addition (the plan lists no gap); a design has no `Suggested.lean`, so there is no sorried data and no `set_option`. Suppliers are Mathlib and Tau Ceti at the pins, ModelCategoryTheory on main, Parts InfinityCategoryFoundations, CartesianFibrations and Straightening (new folders of one open pull request) and AdjointFunctorsAndLocalizations (in the merge order). The dependency check printed:

    candidate: LimitsColimitsAndKanExtensions is not in the merge order yet; checked as if placed after AdjointFunctorsAndLocalizations (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 163 edges, 0 problem(s)

**Sources: the sample.** The author flagged no locator as unverified. Read in Kerodon at number and tag, hypotheses and conclusions compared with the README:

- §1.1: Prop. 7.1.3.1 (line 55049), Rem. 7.1.3.13, 7.1.3.14 (55150–55163), Prop. 7.1.3.15 with its proof (55164), Rem. 7.1.3.16, Prop. 7.1.3.17 with its proof (55184–55200).
- §1.2: Def. 7.1.1.14, Var. 7.1.1.15, Rem. 7.1.1.16, Def. 7.1.1.17, Prop. 7.1.1.18 (54792–54835).
- §2.1: Var. 7.1.4.14 with its proof, Cor. 7.1.4.15, Ex. 7.1.4.16, Cor. 7.1.4.17, 7.1.4.18, 7.1.4.19, Rem. 7.1.4.20 (55362–55410).
- §4.3: Cor. 7.1.10.3 (56829); the other locators rest on the fourth round, which read them.
- §5.1: Cor. 7.2.1.9, Prop. 7.2.1.10, Cor. 7.2.1.11–7.2.1.14, 7.2.1.16, 7.2.1.20, Prop. 7.2.1.21, Cor. 7.2.1.23 (57130–57330).
- §5.2: Prop. 7.2.2.1, Cor. 7.2.2.2, 7.2.2.8, Prop. 7.2.2.9 (57355–57540).
- §6.5: Prop. 7.3.5.1, Cor. 7.3.5.2, 7.3.5.3 with its proof, Rem. 7.3.5.4, Prop. 7.3.5.5, Ex. 7.3.5.6, Cor. 7.3.5.7–7.3.5.11 (58951–59230).
- §7.3: Prop. 7.3.9.1, Cor. 7.3.9.2, Prop. 7.3.9.3, Cor. 7.3.9.4, Prop. 7.3.9.5 (60284–60470).
- §8.3, §10.1: no passage changed; the fourth and third rounds' readings and computed rows stand, and §10.1.3, §10.1.4, §10.2.2 were reread here as inputs of the new route of §11.4.1 (c).
- §11.2: Prop. 7.6.2.31 with its proof, Rem. 7.6.2.32, Def. 7.6.2.33, Var. 7.6.2.34, Prop. 7.6.2.35 with its proof, Cor. 7.6.2.37 (64668–64784).
- §11.4 (with §11.1.1): Prop. 7.6.1.23, Rem. 7.6.1.24, Cor. 7.6.1.25 (64237–64252); Prop. 7.6.5.13, Cor. 7.6.5.14 (65726–65746); Prop. 7.5.8.12 (63818); Prop. 9.1.6.1 and its proof (83391–83435).
- §13.1, §13.4: Cisinski–Nguyen Prop. 7.2, Cor. 7.3, Cor. 7.4, Rem. 7.5, Rem. 8.14, 8.15, Thm 8.16 (CisinskiNguyen lines 848–910, 1068–1118). §13.2 has no source locator; its supplier citations are in the table below.

Each supports the README's statement. All four cited works are in the manifest, certified, with no local path.

**Adversarial table** (the repaired passages, the sampled sections, the headlines the repairs touch; rows of earlier rounds with computed values are not repeated).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §11.2.3 (a) Check | `N(Set)`, `σ(0,0) = σ(0,1) = ∅`, `σ(1,0) = σ(1,1) = {∗}` | cospan `{∗} → {∗} ← ∅` has pullback `∅ = σ(0,0)`; `ev₀(u) = ∅ → {∗}` not invertible, so `u` cartesian and not cocartesian | holds | none |
| §11.2.3 (a), orientation | Tau Ceti `SSet.IsPullbackSquare` | cone over `σ(1,0) → σ(1,1) ← σ(0,1)` with apex `σ(0,0)`; `u` from `σ(0,0) → σ(0,1)` to `σ(1,0) → σ(1,1)` lies over `σ(0,1) → σ(1,1)` | agrees with Kerodon's `u : f′ → f` | none |
| §11.2.3 (b) Check | `X = {0}`, `Y = {0, 1}`, `g : {p, q} → Y` | `X ×_Y Y′ = {(0, p)}` | holds | none |
| §11.2.3 (b), (c) Check | poset `{a < c, b < c}`, `f = b → c` | `C_{/b}` a point; `Hom_{C_{/c}}(b → c, a → c) = Hom(b, a) = ∅`, not a point; no object below `a` and `b`; no morphism of arrows `(x → b) → (a → c)` | no pullback functor, `ev₁` not cartesian | none |
| §11.2.3 (b) | `f = id_Y` | `f_! = id`, right adjoint `id`, pullback along an identity is the object itself | holds | none |
| §11.2.3 route (a) | dual of §3.1.5 (c) for the cocartesian `Fun(Λ[2,2]◁, C) → Fun(Λ[2,2], C)` | final relative to a cocartesian fibration is final in the fiber; the fiber over the cospan is the same for `V` and its base change | route sound | none |
| §2.1.4 (a) route | `∂Δ[1] → Δ[0]`, `n = 0`, `K = Δ[0]`, `F₀ = 0` | `E_{/F₀} = {id_0}`, `C_{/U F₀}` a point | holds | none |
| §2.1.4 Check | `𝒮`, `X = {a, b}`, `K = ∅`; and `K = ∂Δ[1]` | final object `id_X` has image `X`, not final; `X ×_X X` has 2 points, `X × X` has 4 | holds; sharper instance available | N02 |
| §4.3.2 (b) | poset fibration of §3.1.5, `K = ∅` | transport sends `x` to `w`, not initial in `{z < w}`; sections `(x, w) < (y, w)` | hypothesis fails, as the Check says | none |
| §9.1.3 route | `F : ∂Δ[1] → QC`, `K = ∅` | cone point of the fiberwise colimit is a pair of initial objects, a cocartesian section | holds | none |
| §11.1.1, coproducts | `K = Δ[0] ⊔ Δ[1]`; `I = ∅` | `X × Y₀`; empty product is the final object, the limit of the empty diagram | holds, in both directions | none |
| §11.4.1 (c) | `K(n) = sk_n Δ[2]`; all `K(n) = ∅`; constant sequence `Δ[1] → Δ[0] → ⋯` | `X(0) = g(0) × g(1) × g(2)`, `X(n) = g(0)` for `n ≥ 2`, limit `g(0)`; tower of final objects; third instance is outside the stated hypotheses and inside the source's | holds as stated; narrower than its locator | C01 |
| §11.4.1 (c) route | step from `gᵒᵖ ∘ θ` to `gᵒᵖ` | §5.2.2 needs the cone on the target; existence transfer is §5.2.3 (b) | route cites the wrong label | C02 |
| §11.5.1 | `κ = ℵ₀`; `κ = ℵ₁`; finite sets | skeleta stabilize; countable product and one equalizer; `2^{ℵ₀}` points | holds | none |
| §1.1.2 Check | `C = Δ[1]`, `K = Δ[0]`, `u = 0` | `C ×⃗_C {0}` has the one object `id_0`; `{0} ×⃗_C C` has final object `(1, 0 → 1)` | holds | none |
| §1.1.6 | `n = −2`, `−1` in (a); `n = 0`, `1` in (b) | `∂Δ[0] = ∅`, `X` final; `X ≅ X × X`; `f` an isomorphism; `X ≅ X ×_Y X` | holds | none |
| §5.1.1 Check | `{1} → Δ[1] → Δ[0]` | projection and composite left cofinal, `{1} → Δ[1]` not | holds | none |
| §5.2.2 Check | `Δ[2] → Δ[1]`, `2 ↦ 1` | colimit diagram; restricted to `{0}▷` the edge `0 → 1`, not invertible | holds | none |
| §6.5.2 Check | `δ : {0} → Δ[1]` | `K_{/0}`, `K_{/1}` points; `K_{1/} = ∅` | holds | none |
| §13.1.1 Check | `A = Δ[1]`, diagonal into `Δ[1] × Δ[1]` | image `(0,0) → (1,1)`; cocartesian edges of the second projection are `(j,0) → (j,1)` | holds | none |
| §13.1.1, §13.2.1 | `A = J`, `(Δ[0], {0} → J)` and `(J, id)` | isomorphic in `H_𝒥`; the first is not a cocartesian fibration | subcategory not replete | C03 |
| §13.1.3 Check | edges `id_{Δ[0]}` and `∅ → Δ[0]` of `𝒬` | `id_{Δ[1]}`; `{1} → Δ[1]` | holds | none |
| §13.2.2 Check | `u : Δ[1] → Δ[0]`, `E = A = Δ[1]` | localization of `Δ[1]` at its edge is `Δ[0]` | holds | none |
| §13.3.2 Check | `f(1) = Δ[0]`, `f(0) = Δ[1]` | with `σ`: `{a < b, a < c}`; without: the chain `b < a < c` | holds | none |

**Library names at the pins.** Opened this round in Tau Ceti: `SSet.IsPullbackSquare`, `SSet.IsPushoutSquare` (AlgebraicTopology/Quasicategory/Stable.lean), `SSet.isTerminalVertex_iff_rlp_monomorphisms_π` (Quasicategory/TerminalVertex.lean), `SSet.IsFinal`, `SSet.stdSimplex.isFinal_const_last`, `SSet.stdSimplex.not_isFinal_const_zero` (Quasicategory/Final.lean), `SSet.comma` (SimplicialSet/Comma.lean), `SSet.coCartesianSections` (Quasicategory/CoCartesian/Sections.lean), `SSet.IsLocalization` (Quasicategory/Localization.lean), `SSet.hasLimitsOfSize_iff_forall_exists_isLimit`, `SSet.HasColimitsOfSize.of_iso` (Quasicategory/HasLimits.lean), `SSet.slice.iteratedIso`, `SSet.coslice.iteratedIso` (SimplicialSet/Join/IteratedSlice.lean). All exist with the meaning the README gives them. The repair added one library name; the others stand as resolved in the third round.

**Suppliers.** Citations of the sections the repair changed, read at the open heads of the suppliers:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1.4 | InfinityCategoryFoundations §11.2.16 | yes | yes: right fibration, `n`-truncated fibers, `(n + 1)`-connective `K`: `E_{/F} → C_{/(U F)}` a trivial Kan fibration | |
| §2.1.4 | InfinityCategoryFoundations §11.3.6 | yes | yes: equivalences preserve and reflect final objects | |
| §2.1.4 | InfinityCategoryFoundations §3.1, §5.6.6, §11.2.8, §11.2.10, §11.3.16, §11.3.21 | yes | yes: connective maps; `f_!`; truncated morphisms as objects of slices; detection by right fibrations; subterminal and discrete objects | |
| §4.3.2 | CartesianFibrations §2.1.1, §3.1 | yes | yes: locally (co)cartesian fibrations; covariant transport | |
| §11.1.1 | InfinityCategoryFoundations §10.1.1 | yes | yes: morphism spaces of a product indexed by a small set | |
| §11.1.1 | InfinityCategoryFoundations §10.4.7, §10.5.6; Straightening §3.1.2 | yes | yes: enriched homotopy category; morphism spaces of homotopy coherent nerves; `Fun(C, D)^≃ → Hom_QC(C, D)` | |
| §11.2.3 | CartesianFibrations §7.4.3 | yes | yes: `ev₁` cocartesian, cocartesian edges those with invertible image under `ev₀` | |
| §11.2.3 | CartesianFibrations §7.4.4 | yes | yes: `Fun(K◁, C) → Fun(K, C)` a cocartesian fibration | `K = Λ[2, 2]` |
| §11.2.3 | CartesianFibrations §7.4.5 | yes | yes: transport of `ev₁` along `f` is `f_!` under the slice diagonals | |
| §11.2.3 | CartesianFibrations §1.3.3, §2.1.1 | yes | yes: base change with (co)cartesian edges; locally cartesian fibrations | |
| §11.2.3 | InfinityCategoryFoundations §5.6.6, §10.3.1, §10.3.9 | yes | yes: `f_!`; oriented fiber products; slice diagonals are equivalences | |
| §11.2.3 | AdjointFunctorsAndLocalizations §2.2.2, §2.2.3 | yes | yes: uniqueness and composition of adjoints; equivalences are adjoint to their inverses | |
| §11.2.3 | AdjointFunctorsAndLocalizations §5.1.2 | yes | yes: cocartesian over `Δ[1]`: transport has a right adjoint iff cartesian, then contravariant transport | |
| §11.2.3 | AdjointFunctorsAndLocalizations §5.2.1 | yes | yes: locally cartesian edges of a cocartesian fibration are cartesian | |
| §11.4.1 | InfinityCategoryFoundations §7.7.3, §8.3.3 | yes | yes: `Fun(B, C) → Fun(A, C)` an isofibration for a monomorphism; a tower is isofibrant iff its base is an ∞-category and its maps isofibrations | |
| §11.4.1 | InfinityCategoryFoundations §1.1, §8.2.1, §8.3.7 | yes | yes: Kan fibrations; homotopy fiber products; sequential limits along isofibrations | |
| §11.5.1 | InfinityCategoryFoundations §8.2.31, §14.1 | yes | yes: pushouts along monomorphisms are categorical pushouts; `κ`-small simplicial sets | |
| §12.2.1 | CartesianFibrations §1.3.1, §1.3.13; InfinityCategoryFoundations §10.3.1, §10.3.9 | yes | yes; the clause on `ev₁` now rests on §11.2.3 | |
| §12.2.3 | InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §12.3.1 | AdjointFunctorsAndLocalizations §2.1.2, §2.2.2, §2.2.3, §6.1.1, §6.1.4 | yes | yes: adjoints; uniqueness, composites; local existence; adjoints on slices | |
| §13.2.1 | AdjointFunctorsAndLocalizations §2.1.2, §2.2.2, §2.2.4, §6.1.4 | yes | yes: `F_* ⊣ G_*` on `Fun(K, −)` is §2.2.4 (1) | |
| §13.2.1 | Straightening §6.4.6, §6.7.1, §6.7.3 | yes | yes: the morphism classifier; `Gr_A` an equivalence naturally in `A`; the enriched form | |
| §13.2.1 | InfinityCategoryFoundations §7.2, §8.2.14, §10.3.9 | yes | yes: natural isomorphisms are pointwise; squares with an isofibration | |

§9.1.3 cites no other roadmap. The supplier citations of sections the repair did not change rest on the third and fourth rounds. The overlap report lists no id this README cites that an open pull request drops, no other pull request changing this roadmap, and no id defined only by an open revision.

**Duplication and ownership.** For the one new label, §11.2.3: no roadmap on main or at an open head cites Kerodon's Prop. 7.6.2.31, 7.6.2.35 or Cor. 7.6.2.37 or their tags, and a search for a pullback functor on slices of an ∞-category in the open READMEs finds none in this family; the pinned Tau Ceti file of pullback squares has no such functor. The audit of the earlier rounds for Mathlib (no limits of quasicategories), EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 and GeneralizedCohomology §2.11 (kept variants, each with its clause) is unchanged by the repair. The scopes of InfinityCategoryFoundations, CartesianFibrations, Straightening and AdjointFunctorsAndLocalizations at their open heads still assign limits, cofinality, Kan extensions and the forms for `QC` and `𝒬` to "Part LimitsAndKanExtensions of the family".

Overlap check: read CartesianFibrations, Straightening, InfinityCategoryFoundations and AdjointFunctorsAndLocalizations at their open heads and the scope of this README against EnhancedDerivedSheaves, GeneralizedCohomology and ModelCategoryTheory on main and the HTT-based LimitsAndKanExtensions; final and initial maps: InfinityCategoryFoundations §9.3–§9.5, cited in §5.1.1; Theorem A for `SSet.IsFinal`, limits as cocartesian sections and the relative Kan extension fibration in the forms of §E0.4, §E0.7, §E3.1: EnhancedDerivedSheaves, with §5.3.1, §9.1.2, §6.6.5 here as declared variants; limits, cofinality, Kan extensions, limits and colimits of `𝒮` and `QC`, pullback functors on slices and functorial straightening: this roadmap, by the scopes of the four family roadmaps; the same subject in the HTT-based family: claimed by this README's Scope paragraph while that family still states it (for the human reviewers).

**Completeness.** 148 labels in 44 sections and 13 layers, 148 targets in the plan with the same ids and no gap; every label has a locator or the stated "proved here from its *Needs:* items", and a *Needs:* line; the new target 11.2.3 of the plan carries the README's statement and prerequisites. The organisation is the README's own (below). No machine path, pull-request number or TeX delimiter in the README, the plan or the manifest. This lane does not elaborate, and a design has no `Suggested.lean`: the one-tactic probe and the `#check` pass do not apply.

**Headlines.** Nineteen, as the guide lists them (§1.1.2, §2.2.1, §4.1.1, §5.2.2, §5.3.1, §6.6.3, §6.6.5, §8.1.3, §8.3.1, §9.1.2, §9.2.1, §10.1.2, §10.1.4, §10.2.1, §10.2.2, §11.2.1, §12.4.3, §13.1.3, §13.4.1); each is a stated target with hypotheses. The corrections touch none of them.

Downstream use: the Kan extension adjunction §6.6.3 (for the planned Yoneda Part), 6 clauses: ∞-categories → Mathlib `SSet.Quasicategory`; `Fun`, `δ^*` → Mathlib `CategoryTheory.MonoidalClosed.ihom`; existence of extensions → §6.1.1, §6.5.2 through Tau Ceti `SSet.comma`; `K_{/C}`-indexed colimits → §1.2.1; left adjoint → AdjointFunctorsAndLocalizations §2.1.2, §6.1.1; the unit exhibits the extension → §6.6.2.

Downstream use: bounded colimits of spaces, "`𝒮_{<λ}` admits `cf(λ)`-small colimits, strongly universal" (for the planned Part on accessible and presentable ∞-categories), 4 clauses: `𝒮_{<λ}` → Straightening §3.1.6; `cf(λ)`-small `C` → InfinityCategoryFoundations §14.1; existence → §8.3.2; strong universality → §12.4.3 through §12.2.1, whose clause "`ev₁` is a cartesian fibration" is now §11.2.3 (c).

Downstream use: `Φ_A ∘ (− ∘ u) ≅ u^* ∘ Φ_B`, §13.2.1 (the naturality the scope of Straightening assigns here), 5 clauses: `Φ_A`, `Φ_B` → §13.1.2; `coCart(𝒜)` → §13.1.1; `− ∘ u` → Mathlib `ihom`; `u^*` → §11.2.3 (b) with §13.4.1, the choice of adjoint to be said (C03); isomorphism of functors → InfinityCategoryFoundations §7.2.

**Copyright, licences and scope.** Wording: the statements listed under the sample (about fifty in Kerodon, seven in Cisinski–Nguyen) were set beside the README's sentences, among them the new §11.2.3 against Prop. 7.6.2.31–Cor. 7.6.2.37, the coproduct clause of §11.1.1 against Prop. 7.6.1.23, §11.4.1 (c) against Prop. 7.6.5.13, §2.1.4 against Var. 7.1.4.14, §6.5.4 against Cor. 7.3.5.7 and 7.3.5.9, §13.1.1 against 8.15. All are paraphrases in the family's notation; lists of equivalent conditions follow the source's order where the mathematics leaves no other (§1.1.4, §11.2.3 (b), (c)). The route of §11.2.3 (a) uses the steps of Kerodon's proof in its own sentences and replaces one of them (the dual of §3.1.5 (c) applied twice instead of Cor. 7.1.5.21 once); the route of §11.4.1 (c) is not the source's. Arrangement: Kerodon's chapter 7 has seven sections, the README thirteen layers: Layers 1–4 divide §7.1, Layers 6–7 divide §7.3 with its last three subsections reordered, Layers 8–9 divide §7.4, Layer 13 has no counterpart; the order they share is forced by the dependency lines (§5.2.2 needs §3.2.1; §6.5.1 needs §5.2.3; §8.3.1 needs §7.1.7 and §8.2.3; §10.1.2 needs §8.1.3 and §9.1.2; §11.2.1 needs §10.1.4 and §10.2.1; §12.2.1 needs §11.2.3; §13.4.1 needs §9.1.2 and §9.2.1). Reuse: no table, figure or list of exercises is taken over.

Source independence: about 57 passages compared with 2 sources (Kerodon, Cisinski–Nguyen) this round, none shared; largest share Kerodon, 541 distinct tags among about 575 locators; contents compared with Kerodon chapter 7: thirteen layers against seven sections, not one to one, the common order forced by the dependency lines named above.

Research link: The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

## Not verifiable

- Kerodon statements outside the sampled sections and the repaired passages rest on the earlier rounds.
- HTT locators (22) were not reopened this round; the repair changed none.
- Supplier citations of sections the repair did not change rest on the third and fourth rounds' resolution.
- Elaboration: not available in this lane, and a design has no Lean file.
- Ownership against open pull requests was checked by search over their READMEs and by reading the four family roadmaps; the other open roadmaps were not read in full.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Kerodon at Cor. 7.6.5.14 (tag 03HY), printed pages 1727–1728: the source says a sequentially complete ∞-category with limits indexed by each term admits colimits indexed by the colimit; it should be limits, as its second sentence has; affects a stated result.
- **Misprint** in Kerodon at Cor. 7.6.1.25 (tag 03EU), printed page 1689: the source says a functor preserving products and colimits indexed by each summand preserves limits indexed by the coproduct; it should be limits indexed by each summand; affects a stated result.
- **Misprint** in Kerodon at Ex. 7.1.4.16 (tag 06TH), printed page 1452: the source says the forgetful functor from the slice over a discrete object preserves colimits indexed by a connected simplicial set; it should be limits; affects nothing.

## For the human reviewers

- **Scope.** The accepted target fixes the scope as Kerodon chapter 7 in full; most of the README's 44 sections correspond to one subsection of that chapter each, in an order the dependency lines force (design/README.md, Layers 1–12).
- **Scope.** An open pull request plans the same subject as LimitsAndKanExtensions on the HTT-based family's foundations; this README's Scope paragraph claims the results stated in common. Which family merges is undecided.
- **Scope.** Headlines §5.3.1 and §6.6.5 coincide mathematically with EnhancedDerivedSheaves §E0.4 and §E3.1 on main; the README keeps them as declared variants and consumes neither.
- **Licence.** Kerodon, the source of 541 of about 575 locators, is an online text of its author, cited from the author's site by the PDF of 25 June 2026; it is not a refereed publication. HTT (2009) is cited beside it at 22 places.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6c8a5aa270027eb8a916b6ad951a6ac813ff1a3a", "job": "REV-DESIGN-LimitsColimitsAndKanExtensions~5", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
