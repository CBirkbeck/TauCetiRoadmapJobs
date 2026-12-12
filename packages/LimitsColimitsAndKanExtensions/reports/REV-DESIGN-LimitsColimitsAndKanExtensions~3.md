<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31718#issuecomment-7644883570 -->
Review (claude) of d1eedc9

Verdict: needs_changes

**Source independence:** about 150 statements compared with Kerodon at their locators and 2 with Cisinski–Nguyen, six further passages by hand, and the whole README mechanically with all four texts, none copied (seven shared runs of 70 letters or more against Kerodon, the longest about sixteen words, each a formulaic condition; none against the other three); largest share Kerodon, 568 of 592 distinct locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one, the coinciding order forced by the Needs lines named above.

**Research link:** The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal form of straightening of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Example of Layer 13 says that the left adjoint of forgetting a `G`-action is the homotopy orbits; it is induction

   The Example at the end of Layer 13 reads: for `A = BG`, "base change along `Δ[0] → BG` forgets the action, and its left adjoint is the homotopy orbits (§13.2.2)". A reader who takes this as the illustration of §13.2.2 learns the adjunction the wrong way round, and the sentence contradicts §13.2.2 and its own Check.

   By §13.2.2 the left adjoint of base change along `u : A → B` corresponds to left Kan extension along `u`. For `u : Δ[0] → BG` and an ∞-category `X`, §6.5.2 gives the value at the object `∗` of `BG` as the colimit of the constant diagram at `X` over `K_{/∗} = Δ[0] ×_{BG} BG_{/∗}`. That simplicial set is the fiber over `∗` of the right fibration `BG_{/∗} → BG`, the discrete set `G`. So the left adjoint sends `X` to `⊔_{g ∈ G} X` with `G` permuting the summands: induction, the free `G`-object on `X`. For `G = ℤ/2` and `X = Δ[0]` it gives two points exchanged by the action. The homotopy orbits go the other way, from objects with an action to plain ∞-categories: they are the left adjoint of base change along `BG → Δ[0]` (the trivial-action functor), which is what the Check of §13.2.2 computes for `u : A → Δ[0]` and what the second Example of Layer 9 says (the colimit over `BG`). On the trivial action on `Δ[0]` the homotopy orbits are `B(ℤ/2)`, not two points.

   Smallest change: replace the last clause by "base change along `Δ[0] → BG` forgets the action, and its left adjoint is induction, `X ↦ ⊔_{g ∈ G} X` with `G` permuting the summands; base change along `BG → Δ[0]` equips an ∞-category with the trivial action, and its left adjoint is the homotopy orbits (§13.2.2)". On `G = ℤ/2`, `X = Δ[0]` this gives two points for the first and `B(ℤ/2)` for the second, as computed.

**Summary.** Both findings, the three small corrections and the two format notes of the second review are repaired, and the rewritten §8.3.3 agrees with Kerodon's Cor. 7.4.3.14 and Prop. 7.4.3.13 and with the supplier sections it now cites. The design still needs one change: the Example that closes Layer 13 names the homotopy orbits as the left adjoint of the functor that forgets a group action, which is false (that left adjoint is induction; the homotopy orbits are the left adjoint of base change along `BG → Δ[0]`). There are also two small corrections and three format notes, none blocking.

## C01 — §8.3.1 and §8.3.2 are stated for a simplicial set `C`, but their routes apply sections stated for ∞-categories, and the reduction is neither named nor in the Needs lines

§8.3.1 (a headline) takes "a small simplicial set `C`" and its route says "by §8.2.3, `F` is the left Kan extension of the constant diagram `Δ[0]_E` along `U`, so by §7.1.7 its colimit is the colimit of `Δ[0]_E`". §8.2.3 is stated for a left fibration of ∞-categories and Layers 6 and 7 assume `C` an ∞-category throughout; the first Check of §8.3.1 already uses `C = ∂Δ[2]`, which is not one (the inner horn `Λ[2, 1] → ∂Δ[2]` has no filler). Kerodon's proof of Prop. 7.4.3.6 begins with exactly this reduction (Kerodon line 61283, through Prop. 5.6.7.2). The last repair wrote the reduction into §8.3.3 (1) ⇒ (2) but not here, nor into the "precise form" of §8.3.3, whose route cites §8.2.3 in the same way.

The inputs exist: Part CartesianFibrations §6.3.2 extends `U` to a left fibration `U′ : E′ → C′` over an ∞-category along an inner anodyne `C ⊆ C′`, §6.3.4 makes `E → E′` a categorical equivalence, hence a weak homotopy equivalence, and `C ⊆ C′` is right cofinal (§5.1.1), so the colimits over `C` and `C′` agree (§5.2.2). Add one sentence to the route of §8.3.1 and these four items to its Needs line; §8.3.2 inherits them through §8.3.1.

## C02 — §8.3.2 states the existence of colimits in `𝒮_{<λ}` only for regular `λ`, while §12.3.4 and §12.4.3 use it for arbitrary uncountable `λ` with `cf(λ)`-small diagrams

§8.3.2 says: "For an uncountable regular cardinal `λ`, `𝒮_{<λ}` admits `λ`-small colimits". §12.4.3 calls every colimit diagram `C▷ → 𝒮_{<λ}` with `C` `cf(λ)`-small strongly universal, a notion §12.2.1 defines only where the `C`-indexed colimits exist, and §12.3.4 uses `K`-indexed colimits in `𝒮_{<μ}` for `μ` of cofinality at least `κ`; neither `λ` nor `μ` is regular there. For `λ = ℵ_ω` and `C = ∂Δ[1]` the statement needed is that `X ⊔ Y` is a coproduct in `𝒮_{<ℵ_ω}`, and no label says so; for `QC` the general form is stated (§9.2.5).

The statement is true and follows from the first sentence of §8.3.2 with Part CartesianFibrations §7.5.8 (`E` is essentially `λ`-small when `C` is `cf(λ)`-small and `U` is essentially `λ`-small). It is Kerodon's Cor. 7.4.3.8, whose printed "regular" is a slip (Source issues, below): its proof (Kerodon line 61297) uses only Prop. 4.9.8.10, and Ex. 7.6.6.11 and Prop. 7.7.6.6 quote it for every uncountable `λ`. Would the author state it in that generality: "for an uncountable cardinal `λ`, `𝒮_{<λ}` admits `cf(λ)`-small colimits, preserved by the inclusions; for regular `λ` these are the `λ`-small colimits (Cor. 7.4.3.10)", with §7.5.8 in the Needs line.

## N01 — In §6.1.2 (b) the letters `F₀ ≅ F₁ : K → C` denote two diagrams into `C` (two choices of `δ`), while the layer fixes `F₀ : K → D`; `δ ≅ δ′ : K → C` would avoid the clash.

## N02 — Scope and ownership writes `Bicategory.LeftExtension` without its namespace; the Mathlib name is `CategoryTheory.Bicategory.LeftExtension`.

## N03 — §11.2.2 (a) speaks of a "`U`-pullback" and a "`U`-pushout" square, which no label defines; "a `U`-limit diagram (§3.2.1) on the square" in one clause would do.

## Repairs of the second review

| second review | state | repaired passage |
|---|---|---|
| F01, §8.3.3 (a) without the smallness of its source | repaired | "(a) Let `κ` be an uncountable regular cardinal and `Ū : Ē → C▷` a left fibration such that `Ū` and `C` are essentially `κ`-small …"; the closing sentence now reads "a left fibration `U : E → C` with `E` essentially `κ`-small"; the acyclic `K` is a Check |
| F02, fiber product in the route of §6.2.3 | repaired | "`K ⋆_C C`, the relative join, has `K ×_{K ⋆_C C} (K ⋆_C C)_{/C} ≅ K_{/C}` over `K`" |
| C01, route of §10.3.1 (b) | repaired | "the model-categorical homotopy colimit is `colim F′` for a levelwise categorical equivalence `F′ → F` from a projectively cofibrant `F′` (not `F⁺` …)" |
| C02, Needs of §13.2.1 | repaired | "AdjointFunctorsAndLocalizations §2.1.2, §2.2.2, §2.2.4, §6.1.4", the route naming "§2.2.4 (1)" |
| C03, §3.2.5 and §7.1.5 | repaired | "Part CartesianFibrations §2.2.6" in §3.2.5; "(Part CartesianFibrations §2.2.6, applied to opposites)" in §7.1.5 and in §8.1.2 |
| N01, N02 | repaired | "`K▷` has cone point `1`"; "§14.1: `κ`-small simplicial sets and their closure properties" |

The passages the repair added were read against Kerodon and the suppliers. Cor. 7.4.3.14 (Kerodon line 61392) asks for an uncountable regular `κ` with `Ū` and `C` essentially `κ`-small, as (a) now does; Prop. 7.4.3.13 (line 61369) assumes `E` essentially `κ`-small, as the precise form does; the route of (a) follows the source's proof step by step in the README's own words (right anodyne fiber over the cone point, Prop. 7.4.3.13 with Rem. 7.1.3.6, reduction to an ∞-category, the oriented fiber product `E ×⃗_Ē Ē_v`). The two variants the repair added are true: for `𝒮_{<λ}` the precise form applies directly, `E` being essentially `λ`-small by Part CartesianFibrations §7.5.8; for `𝒮`, with `C` and `Ē` small, it is the case of the universe cardinal. The consumers §10.2.1 (`C = N(𝒞)` and the weighted nerve small) and §12.4.3 (`𝒮`, and `𝒮_{<λ}` with `C` `cf(λ)`-small) fall under them.

Each repaired pattern was looked for in the rest of the text. Smallness hypotheses of statements in `𝒮_{<κ}`: §1.3.3, §8.1.1, §8.1.3, §8.1.4 (a), §8.2.3, §8.3.2 (first sentence), §8.3.5, §9.1.1, §9.1.2, §9.2.3, §9.2.5 carry their source's; the one gap is the generality of §8.3.2 (C02). Fiber products over a relative join: none other. Reduction of a simplicial set to an ∞-category: present in §8.3.3 (a), §9.2.3, §7.1.1, §7.1.2; missing in §8.3.1 (C01). Wrong fiberwise criterion: §2.2.3 of Part CartesianFibrations is cited nowhere now. An adjoint named the wrong way round: R01; the other places where a left or right adjoint is named (§1.2.2, §2.2.1, §2.2.4, §3.1.3, §5.3.3, §6.6.3, §8.3.4, §12.3.1, §13.2.2) read correctly.

## Verified sound

**Principles.** No route-specific shortcut, no algorithm, no `gap:` token or "must provide" line; the plan lists no gap and the package makes no supplier addition. A design has no `Suggested.lean`, so no sorry'd data and no `set_option`. Suppliers: Mathlib and Tau Ceti at the pins, ModelCategoryTheory Part ModelCategories (main), Parts InfinityCategoryFoundations, CartesianFibrations, Straightening and KanQuillen (new folders of open pull requests) and AdjointFunctorsAndLocalizations (in the merge order). The dependency check printed:

    candidate: LimitsColimitsAndKanExtensions is not in the merge order yet; checked as if placed after AdjointFunctorsAndLocalizations (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 163 edges, 0 problem(s)

**Sources: the sample.** The author flagged no locator as unverified. All 568 distinct Kerodon locators written as kind, number and tag match the PDF of 25 June 2026 in all three. For the fifteen sampled sections I read every cited proposition, corollary, theorem and variant at its locator and compared hypotheses and conclusion:

- §1.1: Def. 7.1.1.1, Prop. 7.1.3.1, Cor. 7.1.3.2, 7.1.3.3, Def. 7.1.3.4, Var. 7.1.3.5, Prop. 7.1.3.15, 7.1.3.17, 7.1.3.18, Cor. 7.1.3.19, 7.1.3.20 (Kerodon lines 54696, 55049–55250).
- §2.1: Rem. 7.1.4.10, 7.1.4.11, Prop. 7.1.4.12, Var. 7.1.4.13, 7.1.4.14, Cor. 7.1.4.15, 7.1.4.17–19, Prop. 7.1.4.21, Lemma 7.1.4.22 (lines 55308–55432).
- §3.1: Prop. 7.1.5.10, Cor. 7.1.5.11, 7.1.5.12, Prop. 7.1.5.13, Lemma 7.1.5.14, Cor. 7.1.5.15, Prop. 7.1.5.16, Cor. 7.1.5.17, 7.1.5.18, Prop. 7.1.5.19, Cor. 7.1.5.21, 7.1.5.22 (lines 55611–55861).
- §4.2: Prop. 7.1.9.1, Lemma 7.1.9.2, Cor. 7.1.9.5, Prop. 7.1.9.8, 7.1.9.9, Cor. 7.1.9.10 (lines 56641–56802).
- §5.2: Prop. 7.2.2.1, Cor. 7.2.2.2, 7.2.2.3, 7.2.2.5–7.2.2.14 (lines 57355–57600).
- §5.3: Thm 7.2.3.1, Cor. 7.2.3.4–7.2.3.7, 7.2.3.9, Prop. 7.2.3.10, Cor. 7.2.3.11, 7.2.3.13, 7.2.3.14 (lines 57604–57842).
- §6.6: Prop. 7.3.6.1, Warning 7.3.6.2, Cor. 7.3.6.3–7.3.6.5, Prop. 7.3.6.7, Cor. 7.3.6.9–7.3.6.13, Thm 7.3.6.14, Cor. 7.3.6.15 (lines 59254–59564).
- §8.1: Prop. 7.4.1.1, Cor. 7.4.1.2, 7.4.1.3, Var. 7.4.1.4, Rem. 7.4.1.5, Prop. 7.4.1.6, Cor. 7.4.1.7, Def. 7.4.1.8, Prop. 7.4.1.9, 7.4.1.14, Var. 7.4.1.15, Prop. 7.4.1.16, Rem. 7.4.1.17, Cor. 7.4.1.18–7.4.1.21, Prop. 7.4.1.22, Cor. 7.4.1.23 (lines 60619–61004).
- §9.2: Prop. 7.4.5.1, Cor. 7.4.5.2, 7.4.5.3, 7.4.5.5, Def. 7.4.5.8, Prop. 7.4.5.10, Thm 7.4.5.13, Cor. 7.4.5.17, Prop. 7.4.5.18, 7.4.5.20, Cor. 7.4.5.22, 7.4.5.23, Lemma 7.4.6.1, Prop. 7.4.6.2, Lemma 7.4.6.3 (lines 61830–62263).
- §11.1: Def. 7.6.1.1, 7.6.1.3 (lines 64029, 64049); §11.3: Cor. 7.6.4.25 (line 65530), with Prop. 7.6.4.22 and 7.6.4.23 matched by number and tag and recomputed (below).
- §12.1: Def. 7.7.1.1, Prop. 7.7.1.13, Var. 7.7.1.14, Def. 7.7.1.15, Ex. 7.7.1.17, Prop. 7.7.1.19, Cor. 7.7.1.20, Def. 7.7.1.21 (lines 66419–66673).
- §12.3: Def. 7.7.3.4, Prop. 7.7.3.13, Def. 7.7.3.14, Prop. 7.7.3.19, Cor. 7.7.3.20, 7.7.3.21; Def. 7.7.4.1, 7.7.4.5, Var. 7.7.4.8, Prop. 7.7.4.9, 7.7.4.10, Cor. 7.7.4.11; Def. 7.7.5.1, Prop. 7.7.5.6, Var. 7.7.5.7, Prop. 7.7.5.8, Cor. 7.7.5.9; Prop. 7.7.7.1, Def. 7.7.7.2, Prop. 7.7.7.3, Var. 7.7.7.4 (lines 67105–68025).
- §13.2: no locator (proved from its Needs); its supplier citations are in the table below. §13.4: Cisinski–Nguyen, Cor. 7.4 (CisinskiNguyen line 900) and Rem. 7.5 (line 908) say what §13.4.1 attributes to them; §13.4.2 has no locator.

Each supports the README's statement with its hypotheses. Outside the sample I read, for the repaired passages and the remarks: Var. 7.1.2.11, Exercise 7.1.2.12, Prop. 7.1.2.15, Prop. 7.1.6.13, Cor. 7.1.6.14–7.1.6.17, Prop. 7.1.6.19, Prop. 7.1.7.1, 7.1.7.14, Cor. 7.1.7.15, 7.1.7.16, Cor. 7.3.1.15, Prop. 7.3.1.18, Prop. 7.3.3.11, Cor. 7.3.3.12, 7.3.3.13, Cor. 7.3.8.19, 7.3.8.20, Prop. 7.3.9.1, 7.3.9.3, Cor. 7.3.9.4, Var. 7.4.2.14, Cor. 7.4.2.15, 7.4.2.17, Prop. 7.4.3.6, Cor. 7.4.3.8, Warning 7.4.3.9, Cor. 7.4.3.10, Prop. 7.4.3.11, Cor. 7.4.3.12, Prop. 7.4.3.13, Cor. 7.4.3.14, 7.4.3.15, Ex. 7.6.6.11, Prop. 7.6.6.15, Ex. 7.7.5.3, 7.7.5.5, Thm 7.7.6.1, Prop. 7.7.6.2, Lemma 7.7.6.3, Prop. 7.7.6.5–7.7.6.7. All four cited works are in the manifest.

**Adversarial table** (sampled targets, the nineteen headlines, the repaired passages and the targets a remark touches).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1.2 (headline) | `C = Δ[1]`, `K = ∅`; `K = Δ[0]`, `u = 0` | apex `1` final, `Hom(1, 0) = ∅`; `C ×⃗_C {0}` has the one object `(0, id)`, the other orientation has final object over `1` | holds | none |
| §1.1.5 (c) Check | `C₁ = ∅` | product empty, no diagram from a nonempty `K`; for `K = ∅` the empty ∞-category has no final object | holds as worded | none |
| §1.1.6 | `n = −2, −1`; (b) `n = 0, 1` | `Λ[1, 0] = Δ[0]`; `X ≃ X × X`; `□¹`: `Q = id`, `f` invertible; `□²`: `X ≃ X ×_Y X`; `Sd(∂Δ[n]) ≃ S^{n−1}` gives level `n − 2` | holds | none |
| §2.1.1 Checks | `N(Fin 2) → Δ[0]`; `{0} → Δ[1]` | no final object upstairs: vacuous; `0` final in `{0}`, not in `Δ[1]` | holds | none |
| §2.1.4 Check | `X = {a, b}` in `𝒮`, `K = ∅` | final object `id_X` of `𝒮_{/X}` maps to `X`, two points, not final | holds | none |
| §2.2.1 (headline) | ceiling `ℝ → ℤ`; `Δ[1] → Δ[0] ⊣ {1}` | `sup ⌈−1/n⌉ = 0 = ⌈0⌉`, `inf ⌈1/n⌉ = 1 ≠ 0`; the right adjoint sends the final point to `1`, final | holds | none |
| §2.2.4 (c) route | `X` final, unit `X → LX` | `X → LX → X = id`; `LX → X → LX` and `id` restrict to the unit, so equal | holds | none |
| §3.1.3 | `L ⊣ U`, `L` fully faithful | `Hom(L D₀, Z) = Hom(D₀, U Z) ≃ Hom(U L D₀, U Z)`: `L D₀` is `U`-initial | holds | none |
| §3.1.5 (c), (e) Checks | `Δ[0] ⊔ Δ[0] → Δ[1]`; `{x<y, z<w, x<w, y<w} → [1]` | `Hom(a, b) = ∅` against a point; cocartesian lift of `0 → 1` at `x` is `x → w`, `w` not initial in `{z < w}` | holds | none |
| §3.2.3 (c) | `K = ∅`; `K = Δ[0]`, `U : C → Δ[0]` | `U`-final ⇔ final in the fiber needs `U` cocartesian (dual of the first Check of §3.1.5); `X → Y` final in `C_{/Y}` iff invertible | holds | none |
| §4.1.1 (headline) | `K = ∅`, `B = C = Δ[1]` | `Fun(Δ[1], Δ[1]) = N{(0,0) < (0,1) < (1,1)}`, initial object `(0,0)`, levelwise initial | holds | none |
| §4.2.1 | objects `(c₀, c₁, F₀ c₀ → F₁ c₁)` | cocone needs `F₀(colim c₀) = colim F₀ c₀ → F₁(colim c₁)`: `F₀` must preserve, `F₁` need not; for limits the roles exchange | holds | none |
| §4.2.2 (c) | `K = ∅`, tower of isofibrations | compatible initial objects give an initial object of the limit | holds | none |
| §5.2.1 | `∅ → Δ[0]`; `{0} → Δ[1]`; `{1} → Δ[1]` | `Δ[0] ⊔ Δ[0] ≠ Δ[1]`; `Λ[2, 1] ⊆ Δ[2]` inner anodyne; `Λ[2, 2] ⊆ Δ[2]` not an equivalence | holds | none |
| §5.2.2 (headline) | `{1} → Δ[1]`; `{0} → Δ[1]` with `Δ[2] → Δ[1]`, `(0, 1, 1)` | colimit iff `f̄(1 → 2)` invertible on both sides; a colimit diagram whose restriction, the edge `0 → 1`, is not one | holds | none |
| §5.2.4 | `C = N([1])`; `C = Λ[2, 2]`, `D = N{a<c, b<c}` | limit `f(0)`, colimit `f(1)`; no lower bound of `a`, `b` | holds | none |
| §5.3.1 (headline) | `{1} → Δ[1]` | `{1} ×_{Δ[1]} Δ[1]_{0/}` and `…_{1/}` are points: right cofinal; `{1} ×_{Δ[1]} Δ[1]_{/0} = ∅`: not left cofinal | holds | none |
| §5.3.2 | `n ↦ 2n`; `{0} → [1]` | `{s : t ≤ 2s}` nonempty; `{s : 1 ≤ f(s)} = ∅` | holds | none |
| §5.3.3 | `{1} → Δ[1]` right adjoint of `Δ[1] → Δ[0]` | `D ×_C C_{X/}` has the initial object given by the unit; final, as §5.1.1 says | holds | none |
| §5.3.4 | `{0} → Δ[1]` (cartesian, not cocartesian), `D′ = {1}`; `{1} → Δ[1]` (left fibration) | pullback `∅ → {0}` not cofinal; pullback `{1} → {1}` cofinal | holds, "cocartesian" needed | none |
| §5.3.5 | `F : {0} → Δ[1]`, `D̃ = {1}` | `D̃` weakly contractible, `C ×_D D̃ = ∅` | holds | none |
| §5.3.6 | `E = Δ[1]`, `E′ = {0}` over `Δ[1]` | fiber over `1`: `∅ → ∗` not right cofinal; `{0} → Δ[1]` not right cofinal | holds | none |
| §6.2.3 route (repaired) | `K = ∅`; `K = C = Δ[0]` | `∅ = ∅`; both sides the one point `(0 → 1)` | holds | none |
| §6.3.2 | `C = N([1])`, `C₀ = {0}`; `C_init` | coreflection of `1` is `0 → 1`; `i → X`, `i → Y` cocartesian give `X → Y` cocartesian by cancellation | holds | none |
| §6.6.3 (headline) | `δ : {0} → Δ[1]`; `D = N{y<z₁, y<z₂}` | left adjoint `X ↦ id_X`; a right adjoint at `y` needs `B ≥ z₁, z₂` (test against `y → z₁`, `y → z₂`): none | holds | none |
| §6.6.5 (headline) | `C₀ = C`; `C₀ = ∅`, `C = Δ[0]`, `E = Δ[0]` | identity; `D_init → Δ[0]` (contractible Kan complex) or `∅ → ∅` | holds | none |
| §7.1.1, last statement | `K = ∅`; `K = Δ[0]`; `K = ∂Δ[1]` | `U`-initial; `X` `U`-initial and `X → Y` cocartesian iff `Y` `U`-initial (`Hom(Y, Z) ≃ Hom(X, Z) ×_{Hom(UX, UZ)} Hom(UY, UZ)`); coproduct of initial objects initial | holds | none |
| §7.3.2 | `K = ∅`; `K = Δ[0]` | `X → Y` cocartesian, `X` `U`-initial ⇒ `Y`; for edges, cancellation of cocartesian morphisms; converse needs `α_v` invertible | holds | none |
| §8.1.3 (headline) | `C = ∂Δ[1]`; cospan at `x ∈ X`, `X` a circle | sections `X × Y`; `Ω(X, x)` with `π₀ = ℤ`, strict pullback a point | holds | none |
| §8.1.4 (a) | `C` not small | a limit forces the section space to be essentially small (Var. 7.4.1.4), so no smallness of `C` is needed, unlike §8.3.3 | holds | none |
| §8.3.1 (headline) | `C = ∂Δ[2]`, constant `Δ[0]`; span `Δ[0] ← ∂Δ[1] → Δ[0]` | `E = ∂Δ[2]`, a circle, and `∂Δ[2]` is not an ∞-category; `E` two cones on two points, a circle, strict pushout a point | statement holds; route skips a reduction | C01 |
| §8.3.2 | `λ = ℵ_ω`, `C = ∂Δ[1]` | `X ⊔ Y` is `ℵ_ω`-small; the label covers regular `λ` only | holds, narrower than used | C02 |
| §8.3.3 (a) (repaired) | `C = ∅`; `C = Δ[0]`, `Ū = id_{Δ[1]}`; `Ū : {1} ⊆ Δ[1]`; `K` acyclic with `π₁` simple of size `≥ κ` | all three say `Ē = ∅`; all hold (`{0} ⊆ Δ[1]` left anodyne, `F̄` an isomorphism); all fail (`E = ∅`, `F̄ = (∅ → Δ[0])`); hypotheses fail, `C` not essentially `κ`-small | holds | none |
| §8.3.3 (a), `𝒮_{<λ}` form | `λ = ℵ_ω`, `C = ∂Δ[1]`; `C` the discrete `ℕ`, `F(n)` of size `ℵ_n` | `cf = ℵ₀`, `C` finite, `E = X ⊔ Y` `ℵ_ω`-small; `E` of size `ℵ_ω`, and `C` is not `ℵ₀`-small: excluded | holds, hypothesis needed | none |
| §8.3.3 route, (1) ⇒ (2) | `X ∈ E`; `X ∈ Ē_v` | `E ⊆ Ē` full, `E ×⃗_Ē {X} ≃ E_{/X}` with final object; homotopy fiber of the weak equivalence `E ×⃗_Ē Ē_v → Ē_v` | contractible | none |
| §8.3.5, dual form | `κ` singular | `C`, `C′` are then `κ′`-small for a regular `κ′ < κ`, so omitting "regular" loses nothing | holds | none |
| §9.1.2 (headline) | cospan `Δ[0] → Δ[1] ← Δ[0]` at `0`, `1` | cocartesian sections: isomorphisms `0 ≅ 1`, none; `Hom(0, 1)` a point | holds | none |
| §9.1.4 Check | `{x<y<z} → [1]` | one cartesian section `(y, z)`; `Tr` on `Δ[1]ᵒᵖ` is `{z} → {x<y}`, limit its value at the initial vertex, `{z}` | holds | none |
| §9.2.1 (headline) | constant `Δ[0]` on `Δ[1]`; `Δ[0] ← ∂Δ[1] → Δ[1]` | localization of `Δ[1]` at its edge, `Δ[0]`; `Δ[1]/∂Δ[1]`, homotopy category the monoid `ℕ` | holds | none |
| §9.2.5 | Prop. 7.4.5.20 | any uncountable `λ`, `C` `cf(λ)`-small, as stated | holds | none |
| §10.1.2, §10.1.4 (headlines) | `𝒞 = [0]`; discrete on two objects; cospan `Δ[0] → S¹ ← Δ[0]` | `F(0)`; `F(a) × F(b)`; `holim← = ΩS¹`, `π₀ = ℤ`, strict pullback a point | holds | none |
| §10.2.1, §10.2.2 (headlines) | `𝒞 = [1]`, `F` constant at `Δ[0]` | `holim→ = Δ[1] ≃ Δ[0]`; localization of `Δ[1]` at its horizontal edge, `Δ[0]` | holds | none |
| §10.3.1 (b) route (repaired) and Check | `𝒞 = [1]`, `F` constant; span `Δ[0] ← ∂Δ[1] → Δ[0]` | `F⁺(1) = Δ[1]`, not categorically equivalent to `Δ[0]`; Joyal pushout `J/∂J`, the circle `Bℤ` | holds | none |
| §11.1.1 | empty family in `𝒮`; `N(Fin 2)` | `Δ[0]`, `∅`; no product of the two objects | holds | none |
| §11.2.1 (headline) | square of points over `(X, x)` | pullback iff `Ω(X, x)` contractible | holds | none |
| §11.3.1 | `f₀ = f₁ = id_X` in `𝒮`; pullback as an equalizer | `X ×^h_{X × X} X = Fun(∂Δ[2], X)`, not `X`; `Hom(W, −)` turns both sides into the same homotopy pullback | holds | none |
| §11.5.1 | `κ = ℵ₀`; finite sets, `κ = ℵ₁` | finite products and finite limits; a countable product of two-point sets has `2^{ℵ₀}` points | holds | none |
| §12.1.2 | `K = ∅`; `N(Set)`, `N(Set)ᵒᵖ` | every `C′ → ∅` forces `C′` initial; `∗ → {p, q}` not bijective | holds | none |
| §12.3.1 | `Y^X` from a right adjoint `H` of `G` | `Hom(C₀, H G Y) = Hom_{/X}(C₀ × X, Y × X) = Hom(C₀ × X, Y)` | holds | none |
| §12.3.2 | coproducts through cubes | `X ⊔ Y` is the pushout over `∅`; universal `κ`-small coproducts include the universal initial object (`I = ∅`), so the two forms of Cor. 7.7.5.9 agree | holds | none |
| §12.3.3 | `X = X_i ⊔ R`, `R` the coproduct of the others | `X_i ×_X X_j → X_i ×_X R = ∅` is an inclusion of components (`X_j → R` a monomorphism) hit by `∅`, so an equivalence | holds | none |
| §12.4.3 (headline) | `ℤ/2` acting freely on `{a, b}`, trivially on a point | sets: two points against the pullback, one; `𝒮`: fiber of `Δ[0] → B(ℤ/2)` is `ℤ/2` | holds | none |
| §12.4.4 Check | `Δ[2]` pulled back along `0 → 2` | pieces `{0}`, `{2}`, `∅`; pushout discrete, pullback `Δ[1]` | holds | none |
| §13.1.1 Check | diagonal `Δ[1] → Δ[1] × Δ[1]` | `(0,0) → (1,1)` not cocartesian for the second projection, whose cocartesian edges are `(j, 0) → (j, 1)` | holds | none |
| §13.1.3 (headline) | `A = Δ[0]`; `A = Δ[1]`, edges `id`, `∅ → Δ[0]` | identity of `𝒬`; `id_{Δ[1]}` and `{1} → Δ[1]`, a left fibration | holds | none |
| §13.2.1 | `u = id_A`; target of the transformation | comparison is the identity; `u_! ∘ Φ_A` lands in the slice over `ℬ`, the adjoint transformation between objects of `coCart(𝒜)` is an equivalence over `A`, so it lies in the subcategory | holds | none |
| §13.2.2 Check | `u : Δ[1] → Δ[0]`, `E = A = Δ[1]` | localization of `Δ[1]` is `Δ[0]` | holds | none |
| Layer 13, Example | `u : Δ[0] → B(ℤ/2)`, `X = Δ[0]` | `K_{/∗} = Δ[0] ×_{BG} BG_{/∗}` is the discrete `ℤ/2`; left Kan extension two points; homotopy orbits of the trivial action on `Δ[0]` are `B(ℤ/2)` | sentence false | R01 |
| §13.4.1 (headline) | `C = ∅`; `C = ∂Δ[1]` | sections over `∅` are `Δ[0]`, final; `∅` initial; `X × Y` and `X ⊔ Y` | holds | none |
| §13.4.2 | `F : A → SSet.catInfty` | the isomorphism gives `F(a)ᵒᵖ` in `QC`, `σ` returns `F(a)` | holds | none |

**Library names at the pins.** All 68 dotted backticked Mathlib and Tau Ceti names of the README resolve. Opened this round, in Tau Ceti: `SSet.IsFinal` (AlgebraicTopology/Quasicategory/Final.lean: weak contractibility of every `K ×_L L_{y/}`, its module docstring saying that neither the comparison with Joyal's cofinal maps nor the colimit statement is proved there), `SSet.isFinal_iff`, `CategoryTheory.Functor.isFinal_nerveMap_iff`, `CategoryTheory.Functor.final_of_isFinal_nerveMap` (Quasicategory/Final/Nerve.lean), `SSet.comma.pointwiseCone`, `SSet.comma.isLimit_pointwiseCone_iff_of_not_nonempty` (Quasicategory/RightKanExtension/Comma.lean), `SSet.IsPullbackSquare`, `SSet.IsPushoutSquare` (Quasicategory/Stable.lean: a square read as a cone over its cospan `σ(1,0) → σ(1,1) ← σ(0,1)`, a limit cone), `SSet.slice.isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp`, `SSet.coslice.isColimit_iff_forall_isWeakHomotopyEquivalence_precomp` (Quasicategory/Limit/MappingSpace.lean), `SSet.slice.IsLimit.isEquivalence`, `SSet.slice.isLimit_iff_nonempty_isTerminal` (Quasicategory/Limit/Basic.lean), `SSet.hasColimitsOfSize_iff_forall_exists_isColimit`, `SSet.preservesColimitsOfSize_iff_forall_isColimit_map` (Quasicategory/HasLimits.lean), `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence` (SimplicialSet/WeakHomotopyEquivalence.lean); in Mathlib, `CategoryTheory.Bicategory.LeftExtension` (CategoryTheory/Bicategory, N02). Tau Ceti proves none of the headlines: no `HasLimitsOfSize` or `HasColimitsOfSize` for `SSet.spaces` or `SSet.catInfty`, no left Kan extension or Kan extension adjunction for quasicategories, and of Theorem A only the definition and its instances for terminal vertices and nerves.

**Suppliers.** All 264 distinct section citations resolve under their labels: InfinityCategoryFoundations 116, CartesianFibrations 53 and Straightening 52 in the new folders of the open pull request that carries the family's foundations; AdjointFunctorsAndLocalizations 31 at its open head; Part KanQuillen 7 at its open head; Part ModelCategories §3.1.1, §3.1.4, §6.1.2, §6.1.4 on main. A second pair of folders named CartesianFibrations, InfinityCategoryFoundations and Straightening exists in the HTT-based family's open pull request; every citation was resolved in the family this README names, not there. Straightening §3.0.1 states the isomorphisms `𝒮 ≅ SSet.spaces` and `QC ≅ SSet.catInfty` acting by `X ↦ Xᵒᵖ`, as the Conventions say.

Supplier citations of the sections the repair changed:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.3.3 | CartesianFibrations §6.3.1 | yes | yes: a cocartesian fibration extends along a monomorphism that is a categorical equivalence | used for `C▷ ⊆ C′▷` |
| §8.3.3 | CartesianFibrations §6.3.2 | yes | yes: pullback of a cocartesian fibration of ∞-categories along an inner anodyne map; a left fibration stays one | |
| §8.3.3 | CartesianFibrations §6.3.4 | yes | yes: base change of a categorical equivalence over the base along a cocartesian fibration is a categorical equivalence | gives `E ⊆ E′`, `Ē ⊆ Ē′` |
| §8.3.3 | CartesianFibrations §7.5.8 | yes | yes: `E` essentially `λ`-small for an inner fibration over a `cf(λ)`-small base, `λ` any uncountable cardinal | |
| §8.3.3 | InfinityCategoryFoundations §8.2.6 | yes | yes: a categorical pullback square over a Kan complex is a homotopy pullback square | |
| §8.3.3 | InfinityCategoryFoundations §8.2.14 | yes | yes: a pullback along an isofibration is a categorical pullback | |
| §8.3.3 | InfinityCategoryFoundations §10.3.2 | yes | yes: `C ×⃗_E D → C × D` is an isofibration | |
| §8.3.3 | InfinityCategoryFoundations §14.1 | yes | yes: §14.1.8, `Ex^∞` preserves smallness | |
| §8.3.3 | InfinityCategoryFoundations §14.2 | yes | yes: essential smallness and its invariance | |
| §13.2.1 | AdjointFunctorsAndLocalizations §2.2.4 | yes | yes: part (1), postcomposition carries `F ⊣ G` to `F_* ⊣ G_*` on `Fun(K, −)` | |
| §3.2.5, §7.1.5, §8.1.2 | CartesianFibrations §2.2.6 | yes | yes: for right fibrations over an equivalence, an equivalence iff fiberwise homotopy equivalences | left fibrations through opposites |

**Duplication and ownership.** Mathlib has no limits of quasicategories and is used in Checks only. On main, EnhancedDerivedSheaves §E0.4 states Theorem A for `SSet.IsFinal` with the colimit characterization and §E3.1 the trivial Kan fibration of relative left Kan extensions over one fixed functor to the base; I read both, and the two boundary clauses of the README describe them correctly and keep §5.3.1 and §6.6.5 as variants whose clauses say what differs. GeneralizedCohomology §2.11 has the two paragraphs the README names; StableHomotopyKTheory §2.29, §2.31, §2.33, §2.34 exist. The scopes of InfinityCategoryFoundations, CartesianFibrations, Straightening and AdjointFunctorsAndLocalizations, read at their open heads, each assign to the planned fifth Part what this README states (Straightening: "The equivalences of ∞-categories `Fun(A, QC) ≃ coCart(A)` … are planned for Part LimitsAndKanExtensions of this family"). A search of every roadmap on main and at the open heads for "strongly universal", "refraction criterion", "Mather cube" and `coCart(` finds no further owner: the cube theorems occur for Kan complexes in InfinityCategoryFoundations §2.2.18, §2.2.19, which §12.4.4 cites, and in the HTT-based family. The open roadmap on left Kan extension of small copresheaves concerns set-valued functors on ordinary categories and shares no object. No id this README cites is dropped by an open pull request and no open pull request changes this roadmap.

Overlap check: read LimitsAndKanExtensions and AccessibleInfinityCategories of the HTT-based family (by the README's Scope paragraph and the search above), CartesianFibrations, Straightening, InfinityCategoryFoundations and AdjointFunctorsAndLocalizations at their open heads, ModelCategoryTheory Part ModelCategories, EnhancedDerivedSheaves §E0.4, §E3.1 and GeneralizedCohomology §2.11 on main; Theorem A for `SSet.IsFinal`, limits as cocartesian sections and the relative Kan extension fibration in the forms of §E0.4, §E0.7, §E3.1: EnhancedDerivedSheaves, with §5.3.1, §9.1.2, §6.6.5 here as declared variants; final and initial maps and their closure properties: InfinityCategoryFoundations §9.3–§9.5, cited in §5.1.1; the cube theorems for Kan complexes: InfinityCategoryFoundations §2.2.18, §2.2.19, cited in §12.4.4; the identification of Kerodon's cofinal maps, relative exponentials, the Joyal homotopy colimit, squares of `𝒮`, functorial straightening for `QC` and `𝒬`, adjoints and limits, the Kan extension adjunction: this roadmap, assigned by the scopes of the four family roadmaps; the subject as a whole against the HTT-based LimitsAndKanExtensions: this roadmap by its own Scope paragraph, the other family still stating it (for the human reviewers).

**Completeness.** 147 labels in 44 sections and 13 layers, as many targets in the plan, with 66 Checks and no gap; every label has a locator or the stated "proved here from its Needs" and a Needs line; every layer ends with Examples and Dependencies. Every Check was evaluated again and is true and discriminating; every Example was evaluated and all but the one of Layer 13 are true. The organisation is the README's own: no layer is named after a chapter and the README does not say it follows a source. No machine path, pull-request number, TeX delimiter or process word in the README, the plan or the manifest. This lane does not elaborate, and a design has no `Suggested.lean`: the one-tactic probe and the `#check` pass do not apply.

**Headlines.** Nineteen (§1.1.2, §2.2.1, §4.1.1, §5.2.2, §5.3.1, §6.6.3, §6.6.5, §8.1.3, §8.3.1, §9.1.2, §9.2.1, §10.1.2, §10.1.4, §10.2.1, §10.2.2, §11.2.1, §12.4.3, §13.1.3, §13.4.1); each is a stated target with hypotheses and has a row above. None is false; the route of §8.3.1 is the subject of C01.

Downstream use: the Kan extension adjunction §6.6.3 (for the planned Yoneda Part), 6 clauses: ∞-categories `C`, `D` → Mathlib `SSet.Quasicategory`; `Fun` and `δ^*` → Mathlib `CategoryTheory.MonoidalClosed.ihom`; "every `F₀` has a left Kan extension" → §6.1.1 through Tau Ceti `SSet.comma`; "`D` admits `K_{/C}`-indexed colimits" → §1.2.1, §6.5.2; left adjoint → AdjointFunctorsAndLocalizations §2.1.2, §6.1.1; the unit exhibits the extension → §6.6.2.

Downstream use: `SSet.IsFinal F` ⇔ `F` final for `D` an ∞-category, §5.3.1 (assigned by the scope of InfinityCategoryFoundations), 4 clauses: `SSet.IsFinal` → Tau Ceti; final maps → InfinityCategoryFoundations §9.3.1, §9.3.5; weak contractibility in Kerodon's sense → Tau Ceti `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`; `C ×_D D_{X/}` → Tau Ceti `SSet.comma`.

Downstream use: bounded colimits of spaces, "`𝒮_{<λ}` admits `cf(λ)`-small colimits, strongly universal" (for the planned Part on accessible and presentable ∞-categories, which the README says uses §8.3.2 and §12.3.4), 4 clauses: `𝒮_{<λ}` → Straightening §3.1.6; `cf(λ)`-small `C` → InfinityCategoryFoundations §14.1; existence of the colimit → §8.3.2 only for regular `λ`, otherwise derivable from its first sentence with CartesianFibrations §7.5.8 (C02); strong universality → §12.4.3.

Downstream use: `Φ_A : Fun(A, 𝒬) → coCart(𝒜)` is an equivalence, §13.1.3 (assigned by the scope of Straightening), 6 clauses: small ∞-category `A` in `SSet.{u+1}` → Mathlib `SSet.uliftFunctor`; `𝒬` and the vertex `𝒜` → Straightening §6.2.2; `Fun(A, 𝒬)` → Mathlib `ihom`; `coCart(𝒜)` → §13.1.1 through Straightening §6.4.6; `Φ_A` → §13.1.2; equivalence of ∞-categories → InfinityCategoryFoundations §12.3.1 with Straightening §6.7.2.

**Copyright, licences and scope.** Wording: every statement read at its locator for the sample is a paraphrase in the family's notation; lists of equivalent conditions follow the source condition by condition, which the mathematics forces. A mechanical comparison of the whole README with each of the four texts, letters only, finds seven shared runs of 70 letters or more against Kerodon, the longest 91 letters (about sixteen words, the conditions of Prop. 7.1.2.15 at Kerodon line 54965), each a formulaic condition, and none against HTT, Cisinski–Nguyen or Cisinski. Further passages set beside the source by hand: the rewritten route of §8.3.3 (a) beside the proof of Cor. 7.4.3.14 (Kerodon lines 61408–61470: same steps, the README's own sentences, no shared run beyond names of objects); the new Check of §8.3.3 beside Exercise 7.1.2.12; the route of §2.2.4; the opening of Layer 12; the route of §13.2.1 (no source); the Check of §12.4.3 beside Thm 7.7.6.1's discussion. None follows a source's wording.

Arrangement: Kerodon carries 568 of 592 distinct locators (HTT 17, Cisinski–Nguyen 7). The repair changed no section, so the comparison of the second review stands and I re-read its pairs against Kerodon's contents: 1.1 ↔ 7.1.1 and 7.1.3; 1.3 ↔ 7.1.2; Layer 2 ↔ 7.1.4; 3.1–3.3 ↔ 7.1.5–7.1.7; 4.1–4.3 ↔ 7.1.8–7.1.10; 5.1–5.3 ↔ 7.2.1–7.2.3; 6.1–6.6 ↔ 7.3.1–7.3.6; 7.1 ↔ 7.3.8; 7.2 ↔ 7.3.7; 7.3 ↔ 7.3.9; 8.1–8.3 ↔ 7.4.1–7.4.3; 9.1 ↔ 7.4.4 with 8.6.8; 9.2 ↔ 7.4.5 and 7.4.6; 10.1 ↔ 7.5.1–7.5.5; 10.2 ↔ 7.5.6–7.5.8; 10.3 the README's own; Layer 11 ↔ 7.6.1–7.6.6; 12.1–12.4 ↔ 7.7.1–7.7.7 with 7.7.0; Layer 13 ↔ nothing in Kerodon. Seven sections of the source against thirteen layers, with a split, two moves, several merges and two additions: not one to one. Where the order agrees the Needs lines force it (§2.1.1 needs §1.1.2; §3.3.2 needs §2.2.2; §4.1.2 needs §3.3.1; §5.2.2 needs §3.2.1; §6.1.2 needs §5.1.1; §7.1.1 needs §6.3.1; §8.3.1 needs §7.1.7; §9.1.1 needs §8.1.4; §10.1.2 needs §8.1.3 and §9.1.2; §11.2.1 needs §10.1.4; §12.1.1 needs §11.2.2; §13.4.1 needs §9.1.2). As in both earlier rounds I raise no finding and give the facts to the humans. Reuse: no table, figure or list of exercises is taken over; the Checks are the README's own instances.

Source independence: about 150 statements compared with Kerodon at their locators and 2 with Cisinski–Nguyen, six further passages by hand, and the whole README mechanically with all four texts, none copied (seven shared runs of 70 letters or more against Kerodon, the longest about sixteen words, each a formulaic condition; none against the other three); largest share Kerodon, 568 of 592 distinct locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one, the coinciding order forced by the Needs lines named above.

Research link: The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal form of straightening of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

## Not verifiable

- Kerodon statements outside the sampled sections and those listed above were matched by kind, number and tag only.
- HTT: the seventeen locators were not reopened this round; the second review read six of them with their printed pages, and the repair changed none.
- Of the 264 supplier section citations, the eleven of the table and Straightening §3.0.1 were read in full this round; the others were checked for existence under their labels and rest, for what they state, on the roughly sixty the second review read.
- Cisinski, *Higher Categories and Homotopical Algebra*, is cited as consulted only; no locator of it is used and none was checked.
- The cardinal arithmetic of §1.3.4, (3) ⇒ (1), was not recomputed; the statement agrees with Prop. 7.1.2.15.
- Elaboration: not available in this lane, and a design has no Lean file.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Kerodon at Cor. 7.4.3.8 (tag 05RT), printed page 1611: the source says `λ` is an uncountable regular cardinal with `κ = cf(λ)`; it should be an uncountable cardinal, as its proof, Ex. 7.6.6.11 and Prop. 7.7.6.6 use it; affects a stated result.
- **Misprint** in Kerodon at Cor. 7.2.2.14 (tag 039B), printed page 1513: the source says the indexing ∞-category has a final object and concludes that a relative limit extension exists; it should be an initial object, as its proof uses; affects a stated result.
- **Misprint** in Kerodon at Cor. 7.2.2.5 (tag 02XV), printed page 1510: the second bullet says a final object of `K` and a diagram on the left cone is a relative colimit diagram; it should be a final object of the ∞-category and a diagram on its right cone; affects nothing.

## For the human reviewers

- **Scope.** The accepted target fixes the scope as Kerodon chapter 7 in full; 30 of the README's 44 sections correspond to one subsection of that chapter each, in an order the Needs lines force (pairs under "Copyright, licences and scope").
- **Scope.** An open pull request plans the same subject as LimitsAndKanExtensions on the HTT-based family's foundations, and this family's index calls this roadmap by that same name; the README claims the results stated in common. Which family merges is undecided.
- **Scope.** Headlines §5.3.1 and §6.6.5 coincide mathematically with EnhancedDerivedSheaves §E0.4 and §E3.1 on main; the README keeps them as declared variants and consumes neither.
- **Licence.** Kerodon, the source of 568 of 592 locators, is an online text of its author, cited from the author's site by the PDF of 25 June 2026; it is not a refereed publication. HTT (2009) is cited beside it at 17 places.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d1eedc979a82bc1cbf4ead0f14286c3a4235407d", "job": "REV-DESIGN-LimitsColimitsAndKanExtensions~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
