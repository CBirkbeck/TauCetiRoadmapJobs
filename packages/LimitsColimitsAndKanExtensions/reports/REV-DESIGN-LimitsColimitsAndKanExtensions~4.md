<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31718#issuecomment-7645620238 -->
Review (claude) of 726afd1

Verdict: needs_changes

**Source independence:** about 90 statements and 6 proof routes compared with Kerodon at their locators this round, none copied; largest share Kerodon, 533 distinct tags of about 557 locators; contents compared with Kerodon chapter 7 in the third round and unchanged by the repair: parallel to its subsections in most sections, not one to one, the coinciding order forced by the dependency lines.

**Research link:** The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal form of straightening of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The pullback functor on slices, and the cartesianness of `ev₁` for an ∞-category with pullbacks, are used in four statements and stated nowhere

   §12.2.1 says, inside its statement, "For `C` with pullbacks, `ev₁ : Fun(Δ[1], C) → C` is a cartesian fibration"; §12.2.3 and §12.3.1 are statements about "every pullback functor `u^* : C_{/C₁} → C_{/C₂}`" and "`f^* : C_{/Y} → C_{/X}`"; §13.2.1 defines base change `u^*` as "a right adjoint of postcomposition with the edge `𝒜 → ℬ` … (which exists since `𝒬` has pullbacks, §13.4.1 …)". An implementer of any of the four has no definition of `u^*` to state them with and no target that proves it exists; the descent theory of Layer 12 and the naturality of Layer 13 both rest on it.

   These are Kerodon's Prop. 7.6.2.31 (tag 05S7: a square is a pullback square exactly when the corresponding morphism of `Fun(Δ[1], C)` is `ev₁`-cartesian), Def. 7.6.2.33 (tag 04Q9: `f^*` is a right adjoint of postcomposition `C_{/X} → C_{/Y}`), Prop. 7.6.2.35 (tag 04QB) and the corollary after it (Kerodon lines 64674–64790: `ev₁` is a cartesian fibration, equivalently every `f_!` has a right adjoint, exactly when `C` admits pullbacks). No label of the README cites any of them: §11.2 has only §11.2.1 and §11.2.2, with locators Ex. 7.6.3.2, Ex. 7.6.3.3, Prop. 7.6.2.40–Cor. 7.6.2.42. The *Needs:* line of §12.2.1 gives Part CartesianFibrations §1.3.1 and §1.3.13 (cartesian fibrations; their stability under slices), and that roadmap's §7.4 states only that `ev₁` is a cocartesian fibration and `ev₀` a cartesian one, for every ∞-category. A search of every roadmap on main and at the open heads for the two Kerodon numbers and for a pullback functor on slices of an ∞-category finds nothing, and Tau Ceti's file of pullback squares has no such functor.

   Smallest change: add one label at the end of §11.2 (a §11.2.3) stating, with those four locators: for an ∞-category `C`, a square is a pullback square if and only if the morphism of `Fun(Δ[1], C)` it defines is `ev₁`-cartesian; for a morphism `f : X → Y`, a pullback functor `f^* : C_{/Y} → C_{/X}` is a right adjoint of postcomposition with `f`, unique up to isomorphism, and it exists if and only if every morphism into `Y` has a pullback along `f`, with value `Y′ ↦ X ×_Y Y′`; `C` admits pullbacks if and only if `ev₁` is a cartesian fibration. Then cite it in the *Needs:* lines of §12.2.1, §12.2.3, §12.3.1 and §13.2.1. Instances it must pass: in `N(Set)` it is the usual fiber product; in the nerve of the poset `{a < c, b < c}` the morphism `a → c` has no pullback along `b → c`, there is no pullback functor along `b → c`, and `ev₁` is not cartesian there, although it is cocartesian.

2. **F02** (P2) The route of §2.1.4 (a) says that a map of Kan complexes with `n`-truncated homotopy fibers becomes an equivalence after mapping in from an `(n + 1)`-connective simplicial set, which is false

   The route reads: "a map of Kan complexes with `n`-truncated homotopy fibers is an equivalence after mapping in from an `(n + 1)`-connective simplicial set". For `n = 0`, the map `∂Δ[1] → Δ[0]` has discrete fibers and `K = Δ[0]` is `1`-connective, yet `Fun(Δ[0], ∂Δ[1]) → Fun(Δ[0], Δ[0])` is two points mapping to one; the same holds for every nonempty connected `K`. A reader who follows the sentence proves nothing, and the sentence is not what the cited sections say.

   What is true, and what the *Needs:* line already cites, is Part InfinityCategoryFoundations §11.2.16 (Kerodon, Cor. 4.6.4.24, tag 05YA): for a right fibration `U : E → C` with `n`-truncated fibers and an `(n + 1)`-connective `K`, the map of slices `U_{/F} : E_{/F} → C_{/(U ∘ F)}` is a trivial Kan fibration. Kerodon's proof of Var. 7.1.4.14 is this one step (Kerodon line 55373 and the five lines after it). Smallest change: replace the route of (a) by "by Part InfinityCategoryFoundations §11.2.16 the map `E_{/F} → C_{/(U ∘ F)}` is a trivial Kan fibration, so an object of `E_{/F}` is final if and only if its image is (§1.1.2)". On the instance above, with `E = ∂Δ[1]`, `C = Δ[0]`, `K = Δ[0]` and `F` the vertex `0`: `E_{/F}` is the point `id_0`, `C_{/(U ∘ F)}` is a point, and the map is an isomorphism.

**Summary.** The finding, the two small corrections and the three format notes of the third review are all repaired, and the repaired passages agree with Kerodon and with the supplier sections they cite. The design still needs two changes, both in text no earlier repair touched: the pullback functor on slices, and the fact that the target fibration is cartesian when pullbacks exist, are used in the statements of §12.2.1, §12.2.3, §12.3.1 and §13.2.1 but are stated by no label, supplier section or library declaration; and one sentence of the route of §2.1.4 asserts something false about maps with truncated fibers. There are also two small corrections and no format note, none blocking.

## C01 — The route of §11.5.1 uses two statements about indexing simplicial sets that no label states

The route reduces "to coproducts of simplices, whose limits are `κ`-small products of values at initial vertices (§5.2.4)" and reduces "the union of the skeleta to a sequential limit, which §11.4.1 (b) computes from products and an equalizer". Neither step is a label: §11.1.1 treats diagrams on a discrete simplicial set and §11.4.1 (b) expresses the limit of a tower in `C` through a product, not a limit indexed by a union `K = ⋃ K(n)`. Kerodon's proof of Prop. 7.6.6.15 (Kerodon line 65915 and the page after it) quotes exactly these two: Cor. 7.6.1.25 (tag 03EU: `C` with `I`-indexed products and `K_i`-indexed limits admits `(⊔ K_i)`-indexed limits) and Cor. 7.6.5.14 (tag 03HY: a sequentially complete `C` with `K(n)`-indexed limits admits limits indexed by the colimit of the `K(n)`).

Would the author add the first to §11.1.1 and the second to §11.4.1, each with its locator and its form for functors, and cite them in the route of §11.5.1. Check for the first: for `K = Δ[0] ⊔ Δ[1]` the limit of `(X, Y₀ → Y₁)` is `X × Y₀`.

## C02 — The route of §9.1.3 cites §4.3.2 (b) for its statement about one diagram, which §4.3.2 states only when every fiber admits the colimits

§9.1.3 says "If every component of `q : K → lim F` has a colimit preserved by the functors `F(e)`, then `q` has a colimit", and its route is "apply §4.3.2 (b)". §4.3.2 (b) assumes that every fiber admits `K`-indexed colimits and every transport functor preserves them; the form for a single diagram is Kerodon's Cor. 7.1.10.3, which §4.3.2 lists among its locators but does not state. It follows from §4.3.1 (b) with the locally cocartesian criterion of §3.3.4, so: cite "§4.3.1 (b) with §3.3.4" in the route and add §3.3.4 and §4.3.1 to the *Needs:* line, or state the one-diagram form in §4.3.2.

## Repairs of the third review

| third review | state | repaired passage |
|---|---|---|
| F01, the left adjoint of forgetting a `G`-action | repaired | "its left adjoint is induction, `X ↦ ⊔_{g ∈ G} X` with `G` permuting the summands … base change along `BG → Δ[0]` equips an ∞-category with the trivial action, and its left adjoint is the homotopy orbits, the colimit over `BG`" |
| C01, reduction of §8.3.1 to an ∞-category | repaired | "first reduce to `C` an ∞-category. `U` is the pullback of a left fibration `U′ : E′ → C′` of ∞-categories along an inner anodyne inclusion `C ⊆ C′` … Both inclusions are right cofinal (§5.1.1), so `F` and `F′` have the same colimits"; the precise form of §8.3.3 has "with `β` extended together with `F` and `α`" |
| C02, generality of §8.3.2 | repaired | "For an uncountable cardinal `λ`, `𝒮_{<λ}` admits `cf(λ)`-small colimits, preserved by the inclusions … for `λ` regular these are the `λ`-small colimits"; §12.3.4 now ends "`𝒮_{<μ}` admits these colimits and limits by §8.3.2 and §8.1.3" |
| N01 | repaired | "isomorphic diagrams `δ ≅ δ′ : K → C`", as Kerodon's Cor. 7.3.1.15 (line 58151) has them |
| N02 | repaired | "`CategoryTheory.Bicategory.LeftExtension`" (Mathlib, CategoryTheory/Bicategory/Extension.lean, in `namespace CategoryTheory`, `namespace Bicategory`) |
| N03 | repaired | "call a square `Δ[1] × Δ[1] ≅ Λ[2, 2]◁ → C` a `U`-pullback if it is a `U`-limit diagram (§3.2.1)" |

Each repaired pattern was looked for again. An adjoint named the wrong way round: none (§13.2.2 and its Check, the second Example of Layer 9, the Examples of Layer 8 recomputed). A route that applies a section stated for ∞-categories to a simplicial set: none left in Layer 8; §9.2.3 and §7.1.1, §7.1.2 carry their reductions. A statement in a bounded ∞-category narrower than its uses: §9.1.2 and §8.1.3 are stated for exponential cofinality, as Kerodon's Var. 7.4.4.14 and Var. 7.4.1.15 are, and §12.3.4 now cites them. The reading of the whole text for inputs that no label states, which the repair of C01 prompted, gave R01 and the two small corrections.

## Verified sound

**Principles.** No route-specific shortcut, no algorithm, no gap token and no "must provide" line; the plan lists no gap and the package makes no supplier addition. A design has no `Suggested.lean`. Suppliers: Mathlib and Tau Ceti at the pins, ModelCategoryTheory (main), Parts InfinityCategoryFoundations, CartesianFibrations and Straightening (new folders of one open pull request) and AdjointFunctorsAndLocalizations (in the merge order). The dependency check printed:

    candidate: LimitsColimitsAndKanExtensions is not in the merge order yet; checked as if placed after AdjointFunctorsAndLocalizations (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 163 edges, 0 problem(s)

**Sources: the sample.** The author flagged no locator as unverified. For the fifteen sampled sections I read these statements in Kerodon at their numbers and tags and compared hypotheses and conclusions with the README:

- §2.1: Var. 7.1.4.14, Cor. 7.1.4.15, Ex. 7.1.4.16, Cor. 7.1.4.17, Cor. 7.1.4.18 (Kerodon lines 55373–55410), with Cor. 4.6.4.24 (line 31508) for the route (R02).
- §2.2: Def. 7.1.4.23, Rem. 7.1.4.24, Prop. 7.1.4.25 (lines 55444–55470); Cor. 7.1.4.28, Cor. 7.1.4.29, Warning 7.1.4.30, Var. 7.1.4.31, Lemma 7.1.4.32 with their proofs.
- §3.1: Prop. 7.1.5.13, Lemma 7.1.5.14, Cor. 7.1.5.15, Cor. 7.1.5.18, Prop. 7.1.5.19, Cor. 7.1.5.21 (lines 55651–55860).
- §3.2: Prop. 7.1.6.13 with its proof, Cor. 7.1.6.14, 7.1.6.15, 7.1.6.16, 7.1.6.17 (lines 55977–56030).
- §4.3 (with §3.3.4, which it uses): Def. 7.1.7.9, Ex. 7.1.7.10, Rem. 7.1.7.11, Ex. 7.1.7.12, Rem. 7.1.7.13, Prop. 7.1.7.14, Cor. 7.1.7.15, 7.1.7.16; Prop. 7.1.10.1, Cor. 7.1.10.2–7.1.10.5, Ex. 7.1.10.6, Cor. 7.1.10.7 (lines 56220–56300, 56808–56866).
- §6.1, §6.2: Cor. 7.3.1.15, Rem. 7.3.2.4, Ex. 7.3.2.5 (lines 58151, 58286).
- §6.4: Prop. 7.3.4.1 with its proof, Cor. 7.3.4.2, Prop. 7.3.4.3, Prop. 7.3.4.4, Prop. 7.3.4.7, Cor. 7.3.4.8 (lines 58717–58940).
- §7.2: Thm 7.3.7.1 with its proof, Rem. 7.3.7.2, Cor. 7.3.7.3–7.3.7.6, Ex. 7.3.7.7, 7.3.7.8, Cor. 7.3.7.9, Lemma 7.3.7.10, Rem. 7.3.7.12, Prop. 7.3.7.13 with its proof (lines 59658–59825).
- §9.1: Prop. 7.4.4.1 with its proof, Cor. 7.4.4.2, 7.4.4.3, Thm 7.4.4.6 with its proof, Rem. 7.4.4.7, 7.4.4.8, Constr. 7.4.4.9, Rem. 7.4.4.10, 7.4.4.11, Prop. 7.4.4.12, Rem. 7.4.4.13, Var. 7.4.4.14, Prop. 7.4.4.15, 7.4.4.16, Cor. 7.4.4.17 (lines 61519–61815); Prop. 8.6.8.13 and Prop. 8.6.8.16.
- §11.4, §11.5: Def. 7.6.5.1, Var. 7.6.5.11, Var. 7.6.5.12, Cor. 7.6.5.14, Prop. 7.6.5.16 (lines 65537–65790); Def. 7.6.6.1, Def. 7.6.6.6, Prop. 7.6.6.15 with its proof, Cor. 7.6.1.25.
- §12.1: Prop. 7.7.1.13, Def. 7.7.1.15 (lines 66562, 66604), the others of its locators as read in the third round; for R01, Prop. 7.6.2.31, Def. 7.6.2.33, Var. 7.6.2.34, Prop. 7.6.2.35 and the corollary after it for R01.
- §13.2, §13.3: no Kerodon locator for the statements proved here; their supplier citations are in the table below.

Each supports the README's statement with its hypotheses. All four cited works are in the manifest.

**Adversarial table** (the sampled sections, the repaired passages and the targets a remark touches; the headlines keep the rows of the third review, whose values I did not find reason to change).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.1.3 Check | `{0, 1} ⊆ N([2])` | `1` final in `{0, 1}`; in `N([2])` the final object is `2` | holds | none |
| §2.1.4 (a) statement | `n = −2`; `n = 0`, `E` discrete over `Δ[0]`, `K = Δ[0]` | `U` a trivial Kan fibration, any `K`; an edge of a discrete `E` is degenerate, so a limit diagram, as its image is | holds | none |
| §2.1.4 (a) route | `∂Δ[1] → Δ[0]`, `n = 0`, `K = Δ[0]` | `Fun(K, ∂Δ[1])` two points, `Fun(K, Δ[0])` one | sentence false | R02 |
| §2.1.4 (b) | `X` subterminal, discrete | `n = −1`: `0`-connective is nonempty; `n = 0`: `1`-connective is connected | holds | none |
| §2.2.1 Check | ceiling `ℝ → ℤ` | `⌈−1/n⌉ = −1, 0, 0, …`, supremum `0 = ⌈0⌉`; `⌈1/n⌉ = 1`, infimum `1 ≠ ⌈0⌉` | holds | none |
| §2.2.2 | `D` with `K`-indexed limits | creation gives a limit diagram over every `u`, and preservation does not depend on the chosen one | holds | none |
| §2.2.3 Check | `C = Δ[1]`, `f = 0` | `C_{/0}` a point; its image `0` not final in `Δ[1]` | holds | none |
| §2.2.4 Check | `{a, b < d < t}`, subcategory `{a, b, t}` | least element of the subcategory above `d` is `t`; join `d` against `t` | holds | none |
| Layer 2 Example | `∂Δ[1] → Δ[1]` | conservative; `Δ[1]` has the final object `1`, `∂Δ[1]` none | holds | none |
| §3.1.5 Check (e) | `{x<y, z<w, x<w, y<w} → [1]` | only `w` lies above `x` in the fiber over `1`: cocartesian lift `x → w`; `Hom(x, z) = ∅` against a point | holds | none |
| §3.2.3 (c) | Cor. 7.1.6.14 | cocartesian `U` makes the restriction functor cocartesian, and relative final is final in the fiber there | holds | none |
| §4.3.2 Check | same poset | sections `(x, w) < (y, w)`; initial section has value `w ≠ z` over `1` | holds | none |
| §4.3.2 (d) | `C × B → B` | cartesian fibration, sections `Fun(B, C)` | holds | none |
| §6.1.1 Check | `δ : {0} → Δ[1]` | `K_{1/} = ∅`, `K_{/1}` the point `0 → 1` | holds | none |
| §6.1.2 (b) (repaired) | `K = Δ[0]`, objects `X ≅ X′` of `C` | right Kan extension along `X` composed with the isomorphism is one along `X′` | holds | none |
| §6.1.2 (e) | `Δ[1] → Δ[0]`, `F₀` an isomorphism `Y₀ → Y₁` | `K_{∗/} = Δ[1]`, limit `Y₀ ≅ F(∗)` | holds | none |
| §6.2.1, join clause | `B ⋆ C`, object `c` of `C` | `(B ⋆ C₀) ×_{B ⋆ C} (B ⋆ C)_{/c} = B ⋆ (C₀ ×_C C_{/c})` | holds | none |
| §6.4.1 | `K × C → C`; `δ = id` | fiber `K`, colimit of `F₀(•, c)`; fiber a point, `β` an isomorphism | holds | none |
| §7.2.2 (b), Layer 7 Example | `B = Δ[0]`, `A = Δ[1]`, `A₀ = {0}` | `F(0, c) → F(1, c)` invertible for all `c` gives an isomorphism of `Fun(C, D)` | holds | none |
| §8.3.1 route (repaired) | `C = ∂Δ[2]`, `U = id`; inner horns | `C′` an inner anodyne hull, colimit a circle; `Λ[n, i]` has all `n + 1` vertices for `n ≥ 2`, and pushouts, compositions and retracts keep bijectivity on vertices | holds | none |
| §8.3.2 (repaired) | `λ = ℵ_ω`, `C = ∂Δ[1]`; `C` the discrete `ℕ`, `|F(n)| = ℵ_n`; `λ = ℵ₁` | `X ⊔ Y` is `ℵ_ω`-small; excluded, `ℕ` is not `ℵ₀`-small and the coproduct has size `ℵ_ω`; countable diagrams | holds | none |
| §8.3.3 precise form (repaired) | `C = ∂Δ[2]`, `U = id`, `X = Δ[0]` and `X` a circle | `E → X` not a weak equivalence, `β` not a colimit; both hold | holds | none |
| §9.1.2 Check | cospan `Δ[0] → D ← Δ[0]` at `x`, `y` | cocartesian sections: isomorphisms `x ≅ y` | holds | none |
| §9.1.3 | `C = ∂Δ[1]`, `K = ∅` | initial object of `X × Y` is a pair of initial objects | holds; route cites the wrong form | C02 |
| §9.1.4 Check | `{x<y<z} → [1]` | cartesian lift at `z` is `y → z`, one cartesian section; `Tr` on `Δ[1]ᵒᵖ` is `{z} → {x<y}`, limit `{z}` | holds | none |
| §11.2.2 (a) (repaired) | `Λ[2, 2]◁` | `Δ[0] ⋆ (Δ[1] ⊔_{Δ[0]} Δ[1]) = Δ[2] ⊔_{Δ[1]} Δ[2]`, two triangles on the diagonal: `Δ[1] × Δ[1]` | holds | none |
| §11.4.1 (b) | product `P` of a tower | `π₀ Hom(P, P) = ∏ π₀ Hom(P, X(n))`, so `f` is unique up to homotopy | holds | none |
| §11.5.1 | `κ = ℵ₀`; finite sets, `κ = ℵ₁`; `K = Δ[0] ⊔ Δ[1]` | finite limits; `2^{ℵ₀}` points; limit `X × Y₀`, a step no label states | statement holds | C01 |
| §12.1.2 Check | `N(Set)`, `N(Set)ᵒᵖ` | maps into `∅` are bijections; `∗ → {p, q}` is not | holds | none |
| §12.2.1, §12.2.3, §12.3.1 | nerve of `{a < c, b < c}` | `a → c ← b` has no pullback: no `u^*` along `b → c`, `ev₁` cocartesian and not cartesian | statements use an object no label provides | R01 |
| §13.2.2 Check | `u : Δ[1] → Δ[0]`, `E = A = Δ[1]` | localization of `Δ[1]` at its edge is `Δ[0]` | holds | none |
| §13.3.2 Check | `f(1) = Δ[0]`, `f(0) = Δ[1]`, transport `0` | with `σ`: total space `{a<b, a<c}`; without: the chain `b < a < c`; not isomorphic over `[1]` | holds | none |
| Layer 13 Example (repaired) | `G = ℤ/2`, `X = Δ[0]` | `Δ[0] ×_{BG} BG_{/∗}`: simplices `(e, …, e, g)`, the discrete `G`; two points exchanged; trivial action on a point has orbits `B(ℤ/2)` | holds | none |

**Library names at the pins.** Opened this round: `SSet.comma` (Tau Ceti, AlgebraicTopology/SimplicialSet/Comma.lean: `pullback i (coslice.π (const b))`, that is `A ×_B B_{b/}`, as the Conventions say); `SSet.IsPullbackSquare`, `SSet.IsPushoutSquare`, `SSet.isPullbackSquare_iff_isLimit` (AlgebraicTopology/Quasicategory/Stable.lean: a square read as a cone over `Λ[2, 2]`; the file has no pullback functor on slices); `CategoryTheory.Bicategory.LeftExtension` (Mathlib). The repair added no other library name; the 68 names of the third review stand.

**Suppliers.** Citations of the sections the repair changed, and of the sampled sections I resolved this round, read at the open heads of the suppliers:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.3.1 | CartesianFibrations §6.3.2 | yes | yes: a cocartesian fibration is a pullback of one of ∞-categories along an inner anodyne map, bijective on vertices; left fibrations stay left fibrations | |
| §8.3.1 | CartesianFibrations §6.3.4 | yes | yes: base change of a categorical equivalence over the base along a cocartesian fibration is a categorical equivalence | gives `E ⊆ E′` |
| §8.3.1 | InfinityCategoryFoundations §7.7.3 | yes | yes: for an ∞-category `C`, restriction along a monomorphism that is a categorical equivalence is a trivial Kan fibration | in its API clause |
| §8.3.2 | CartesianFibrations §7.5.8 | yes | yes: `λ` uncountable, `C` `cf(λ)`-small, `U` an essentially `λ`-small inner fibration: `E` essentially `λ`-small | |
| §8.3.2, §8.3.3 | InfinityCategoryFoundations §14.2 | yes | yes: §14.2.2, essential smallness is invariant under categorical equivalence | |
| §8.3.3 | InfinityCategoryFoundations §7.3.3 | yes | yes: every categorical equivalence is a weak homotopy equivalence | in its API clause |
| §2.1.4 | InfinityCategoryFoundations §11.2.15, §11.2.16 | yes | yes: slices of right fibrations with truncated fibers; trivial Kan fibration for `(n + 1)`-connective `K` | the route does not use it as stated (R02) |
| §2.2.1 | AdjointFunctorsAndLocalizations §6.1.4, §3.1.1 | yes | yes: adjoints pass to slices over a diagram; the unit gives equivalences of morphism spaces | |
| §2.2.4 | AdjointFunctorsAndLocalizations §4.1.4 | yes | yes: reflections lift to slices | |
| §8.3.4 | AdjointFunctorsAndLocalizations §4.4.1 | yes | yes: `𝒮 ⊆ QC` has a left and a right adjoint | |
| §12.2.1 | CartesianFibrations §1.3.13 | yes | no, for the clause on `ev₁`: it states stability of cartesian fibrations under slices | R01 |
| §13.2.1 | AdjointFunctorsAndLocalizations §2.2.2, §2.2.4 | yes | yes: uniqueness of adjoints; `F_* ⊣ G_*` on `Fun(K, −)` | the existence of the right adjoint is R01 |
| §13.2.2 | AdjointFunctorsAndLocalizations §2.2.3 | yes | yes: an equivalence with its inverse is an adjunction | |
| §13.3.1 | Straightening §6.8.1, §6.8.4, §6.9.3, §6.9.4 | yes | yes: `𝒬_Kan`; the groupoidal forms; `Ψ`, `Φ` inverse equivalences; `Ψ ∘ F` a transport representation | |
| §13.3.2 | Straightening §6.9.6, §7.2.6, §7.2.7, §7.2.8, §7.3.1, §7.3.3, §7.3.5 | yes | yes: cartesian duals; `σ`, its value `Cᵒᵖ`, its involutivity; contravariant transport and the classification of cartesian and right fibrations | |
| §13.4.2 | Straightening §3.0.1 | yes | yes: `X ↦ Xᵒᵖ` an isomorphism of simplicial categories to the conjugate | |

The other supplier citations (264 distinct, resolved under their labels in the third round) were not reopened; no open pull request drops an id this README cites and none changes this roadmap.

**Duplication and ownership.** Unchanged since the third round, whose audit I rely on for Mathlib (no limits of quasicategories), EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 and GeneralizedCohomology §2.11 on main (kept variants, each clause saying what differs). This round I confirmed that the scopes of InfinityCategoryFoundations, CartesianFibrations, Straightening and AdjointFunctorsAndLocalizations still assign their statements on limits, cofinality, Kan extensions and the forms for `QC` and `𝒬` to "Part LimitsAndKanExtensions of the family", and that no roadmap on main or at an open head states the pullback functor of R01.

Overlap check: read CartesianFibrations, Straightening, InfinityCategoryFoundations, AdjointFunctorsAndLocalizations and the HTT-based LimitsAndKanExtensions at their open heads, EnhancedDerivedSheaves and ModelCategoryTheory on main; Theorem A for `SSet.IsFinal`, limits as cocartesian sections and the relative Kan extension fibration in the forms of §E0.4, §E0.7, §E3.1: EnhancedDerivedSheaves, with §5.3.1, §9.1.2, §6.6.5 here as declared variants; final and initial maps: InfinityCategoryFoundations §9.3–§9.5, cited in §5.1.1; limits, cofinality, Kan extensions, limits and colimits of `𝒮` and `QC`, functorial straightening: this roadmap, by the scopes of the four family roadmaps; the same subject in the HTT-based family: claimed by this README's Scope paragraph, that family still stating it (for the human reviewers).

**Completeness.** 147 labels in 44 sections and 13 layers, with as many targets in the plan and no gap; every label has a locator or the stated "proved here from its *Needs:* items" and a *Needs:* line; the plan's entries for the six changed targets agree with the README. The organisation is the README's own. No machine path, pull-request number or TeX delimiter in the README, the plan or the manifest. This lane does not elaborate, and a design has no `Suggested.lean`: the one-tactic probe and the `#check` pass do not apply.

**Headlines.** Nineteen, as the guide lists them; each is a stated target with hypotheses. R02 touches none. R01 touches §12.4.3 only through the definition of strong universality in §12.2.1, whose clause on `ev₁` is the one without a provider; §13.1.3 does not use base change.

Downstream use: the Kan extension adjunction §6.6.3 (for the planned Yoneda Part), 6 clauses: ∞-categories → Mathlib `SSet.Quasicategory`; `Fun`, `δ^*` → Mathlib `CategoryTheory.MonoidalClosed.ihom`; existence of extensions → §6.1.1, §6.5.2 through Tau Ceti `SSet.comma`; `K_{/C}`-indexed colimits → §1.2.1; left adjoint → AdjointFunctorsAndLocalizations §2.1.2, §6.1.1; the unit exhibits the extension → §6.6.2.

Downstream use: bounded colimits of spaces, "`𝒮_{<λ}` admits `cf(λ)`-small colimits, strongly universal" (for the planned Part on accessible and presentable ∞-categories), 4 clauses: `𝒮_{<λ}` → Straightening §3.1.6; `cf(λ)`-small `C` → InfinityCategoryFoundations §14.1; existence → §8.3.2, now in this generality; strong universality → §12.4.3 through §12.2.1, whose clause "`ev₁` is a cartesian fibration" has no provider (R01).

Downstream use: `Φ_A ∘ (− ∘ u) ≅ u^* ∘ Φ_B`, §13.2.1 (the naturality the scope of Straightening assigns here), 5 clauses: `Φ_A`, `Φ_B` → §13.1.2; `coCart(𝒜)` → §13.1.1; `− ∘ u` → Mathlib `ihom`; `u^*` → no provider (R01); isomorphism of functors → InfinityCategoryFoundations §7.2.

**Copyright, licences and scope.** Wording: the statements listed under the sample (about ninety) were set beside the README's sentences; all are paraphrases in the family's notation, and where hypotheses are listed in the source's order the mathematics leaves no other way to write them (the hypotheses of Thm 7.3.7.1 in §7.2.1 are the closest case). Routes set beside the source's proofs: §2.2.1 against the proof of Cor. 7.1.4.28 (the README argues on the limit side through final objects of slices, the source on the colimit side), §2.2.4 (c) against Lemma 7.1.4.32, §6.4.1 against Prop. 7.3.4.1, §9.1.1 against Thm 7.4.4.6, §11.5.1 against Prop. 7.6.6.15, the repaired route of §8.3.1 against Prop. 7.4.3.6: the same steps where the README says the route is Kerodon's, in its own sentences, none following the source clause by clause. Arrangement: Kerodon carries 533 distinct tags against 17 HTT and 7 Cisinski–Nguyen locators; the repair changed no section, and the comparison of the third review with the contents of Kerodon's chapter 7 stands (seven source sections against thirteen layers, with a split, two moves, several merges and two additions; the shared order forced by the *Needs:* lines it names). Reuse: no table, figure or list of exercises is taken over.

Source independence: about 90 statements and 6 proof routes compared with Kerodon at their locators this round, none copied; largest share Kerodon, 533 distinct tags of about 557 locators; contents compared with Kerodon chapter 7 in the third round and unchanged by the repair: parallel to its subsections in most sections, not one to one, the coinciding order forced by the dependency lines.

Research link: The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal form of straightening of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

## Not verifiable

- Kerodon statements outside the sampled sections and those listed above rest on the earlier rounds (matched by kind, number and tag, and read for the sections those rounds sampled).
- HTT and Cisinski–Nguyen locators were not reopened this round; the repair changed none.
- Of the supplier citations, those of the table were read in full this round; the others rest on the third round's resolution under their labels.
- The supplier sections that a new §11.2.3 would need for its own route (Kerodon's proof goes through its Prop. 5.3.7.7 and Prop. 6.2.5.4) were not looked for; R01 asks for the label and leaves its *Needs:* line to the author.
- Elaboration: not available in this lane, and a design has no Lean file.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Kerodon at Cor. 7.6.5.14 (tag 03HY), printed pages 1727–1728: the source says a sequentially complete ∞-category with limits indexed by each term admits colimits indexed by the union; it should be limits, as its second sentence has; affects a stated result.
- **Misprint** in Kerodon at Cor. 7.6.1.25 (tag 03EU), printed page 1689: the source says a functor preserving products and colimits indexed by each summand preserves limits indexed by the coproduct; it should be limits indexed by each summand; affects a stated result.
- **Misprint** in Kerodon at Ex. 7.1.4.16 (tag 06TH), printed page 1452: the source says the forgetful functor from the slice over a discrete object preserves colimits indexed by a connected simplicial set; it should be limits; affects nothing.
- **Misprint** in Kerodon at Cor. 7.4.3.8 (tag 05RT): the source says the cardinal is uncountable regular with a separately named cofinality; it should be uncountable, as its proof uses; affects a stated result (recorded in the third round, now noted in §8.3.2).

## For the human reviewers

- **Scope.** The accepted target fixes the scope as Kerodon chapter 7 in full; 30 of the README's 44 sections correspond to one subsection of that chapter each, in an order the dependency lines force (pairs in the third review).
- **Scope.** An open pull request plans the same subject as LimitsAndKanExtensions on the HTT-based family's foundations, and this family's index calls this roadmap by that name; the README claims the results stated in common. Which family merges is undecided.
- **Scope.** Headlines §5.3.1 and §6.6.5 coincide mathematically with EnhancedDerivedSheaves §E0.4 and §E3.1 on main; the README keeps them as declared variants and consumes neither.
- **Licence.** Kerodon, the source of 533 of about 557 locators, is an online text of its author, cited from the author's site by the PDF of 25 June 2026; it is not a refereed publication. HTT (2009) is cited beside it at 17 places.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "726afd18aa4197ef92ac06670f68ba9591cae5de", "job": "REV-DESIGN-LimitsColimitsAndKanExtensions~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
