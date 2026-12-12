<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31718#issuecomment-7644048032 -->
Review (claude) of fa65a09

Verdict: needs_changes

**Source independence:** 128 statements compared with Kerodon at their locators, 6 with HTT and 4 with Cisinski–Nguyen, and the whole README mechanically with all three, none copied (13 shared runs of 16 or more words against Kerodon when each letter of a formula counts as a word, the longest 23, each a formulaic condition such as "exhibits Y as a limit of u if and only if"; none of 13 words against HTT, none of 9 against Cisinski–Nguyen); largest share Kerodon, 571 of about 595 distinct locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one, the coinciding order forced by the Needs lines named under "Copyright, licences and scope".

**Research link:** The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal form of straightening of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) §8.3.3 (a) drops the smallness hypotheses of Kerodon's Cor. 7.4.3.14 and is false without them

   Part (a) of §8.3.3 (line 1852) reads: for an essentially `κ`-small left fibration `Ū : Ē → C▷` with transport representation `F̄ : C▷ → 𝒮_{<κ}`, the conditions "`E ⊆ Ē` is a weak homotopy equivalence", "`E ⊆ Ē` is left cofinal" and "`F̄` is a colimit diagram" are equivalent. The layer's standing `κ` is any uncountable cardinal, and nothing is asked of `C`. An implementer who states this gets a false theorem: the implication from the third condition to the first needs the total space `E` to be essentially `κ`-small.

   The README supplies the counterexample itself, in §1.3.3 and §8.2.3: Kerodon's Exercise 7.1.2.12 (Kerodon line 54646). Let `K` be a connected acyclic Kan complex whose fundamental group is simple of cardinality at least `κ`. Take `C = K`, `Ē = K▷` with the identity fibration (fibers are points, so it is essentially `κ`-small) and `F̄` constant at `Δ[0]`. By the exercise `Δ[0]` is the copower of itself by `K` in `𝒮_{<κ}`, that is, `F̄` is a colimit diagram in `𝒮_{<κ}`. But `E = K` is not weakly contractible while `Ē = K▷` is, so `E ⊆ Ē` is not a weak homotopy equivalence, hence not left cofinal either. Kerodon's Cor. 7.4.3.14 (line 61069) asks for an uncountable regular `κ` for which `Ū` and `C` are essentially `κ`-small; the first round's question about this hypothesis was answered by adding it to part (b) only. The closing sentence of §8.3.3 ("More generally, a natural transformation `β : F → X_C` …") has the same gap: Prop. 7.4.3.13 (line 61047) assumes `E` essentially `κ`-small, and the same instance (`β` the constant transformation) refutes the sentence without it.

   Smallest change: open (a) with "For an uncountable regular cardinal `κ` and a left fibration `Ū : Ē → C▷` such that `Ū` and `C` are essentially `κ`-small", and add "with `E` essentially `κ`-small" to the closing sentence; mirror both in the plan entry for 8.3.3. On the instance above `C = K` is not essentially `κ`-small, so the corrected statement says nothing, as it should; the instance is worth keeping as a Check of §8.3.3.

2. **F02** (P2) The fiber product in the route of §6.2.3 is taken with the wrong factor

   The route of §6.2.3 (line 1263) says that the relative join "has `C ×_{K ⋆_C C} (K ⋆_C C)_{/C} ≅ K_{/C}` over `K`". As printed the left side is the slice `C_{/C}` of the ∞-category `C` over the object: the relative join has no morphisms from objects of `C` to objects of `K`, so the objects of `(K ⋆_C C)_{/C}` that lie in `C` are exactly the arrows `C′ → C` of `C`. That is not `K_{/C} = K ×_C C_{/C}`; for `K = ∅` the left side is `C_{/C}`, which contains `id_C`, and the right side is empty. The identity the argument needs, and the one "over `K`" points to, is `K ×_{K ⋆_C C} (K ⋆_C C)_{/C} ≅ K_{/C}`: the objects of the slice that lie in `K` are the pairs `(k, δ(k) → C)`.

   Smallest change: replace the first `C` by `K`. For `K = ∅` both sides are then empty. It is a slip of one letter, but the sentence is false as it stands and is the step on which the comparison of §6.2.1 with §6.1.1 rests.

**Summary.** All five findings, five small corrections and three format notes of the first review are repaired, and the repaired passages hold up against Kerodon and the supplier sections they now cite. The design still needs changes for two local defects: §8.3.3 (a) states the criterion for colimit diagrams in `𝒮_{<κ}` without the smallness hypotheses of its source and is false without them (the first round's repair added them to part (b) only), and one formula in the route of §6.2.3 is false as printed. There are also three small corrections and two format notes, none blocking.

Source independence: 128 statements compared with Kerodon at their locators, 6 with HTT and 4 with Cisinski–Nguyen, and the whole README mechanically with all three, none copied (13 shared runs of 16 or more words against Kerodon when each letter of a formula counts as a word, the longest 23, each a formulaic condition such as "exhibits Y as a limit of u if and only if"; none of 13 words against HTT, none of 9 against Cisinski–Nguyen); largest share Kerodon, 571 of about 595 distinct locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one, the coinciding order forced by the Needs lines named under "Copyright, licences and scope".

Research link: The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal form of straightening of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

## C01 — The route of §10.3.1 (b) speaks of "the same replacement", which is not a replacement for the Joyal structure

The route says that "the same replacement exhibits the model-categorical homotopy colimit for the Joyal structure as `colim F′` for a projectively cofibrant `F′ → F`" (line 2209). The replacement of (a) is `F⁺ → F` of §10.2.3, which is a levelwise weak homotopy equivalence and in general not a levelwise categorical equivalence: for `𝒞 = [1]` and `F` constant at `Δ[0]`, `F⁺(1) = holim→(F|[1]_{/1}) = N([1]) = Δ[1]`, and `colim F⁺ = holim→(F) = Δ[1]`, while the Joyal homotopy colimit is `Δ[0]`. The statement (b) is right (it is the localization of `holim→(F)` at the horizontal edges, here `Δ[0]`); only the wording of the route misleads. Say that `F′ → F` is a levelwise categorical equivalence from a projectively cofibrant diagram, not `F⁺`.

## C02 — The Needs line of §13.2.1 lists this roadmap's §2.2.4 where a supplier section is used

§13.2.1 lists "§2.2.4" among its own sections (line 2695). That section is about limits in reflective subcategories, which the route never uses. The route does pass a natural transformation across the adjunction `u_! ⊣ u^*` inside a functor ∞-category ("adjoint to the comparison"), which is AdjointFunctorsAndLocalizations §2.2.4 (functor ∞-categories carry adjunctions to adjunctions), and the plan's supplier list names that section although no label of the README cites it. If that is what was meant, write "AdjointFunctorsAndLocalizations §2.2.4" in the Needs line and add the section to the supplier contract; otherwise drop the item from both.

## C03 — §3.2.5 and §7.1.5 cite the general fiberwise equivalence theorem where the form for right fibrations is the one used

Both routes cite Part CartesianFibrations §2.2.3 for "an equivalence exactly when it is one on the fibers". §2.2.3 is stated for a cartesian fibration over an isofibration and has a second condition (cartesian morphisms are preserved), which the routes do not mention; it is automatic for right fibrations, and that case is Part CartesianFibrations §2.2.6, which §1.1.4 already cites for the same step. Citing §2.2.6 in §3.2.5, and its dual for left fibrations in §7.1.5, would name the statement actually applied.

## N01 — In the opening of Layer 12, "`C▷` refers to `K▷` with cone point `1`" reuses the letter of the ∞-category `C` for the index; "`K▷` has cone point `1`" would do.

## N02 — The supplier contract line for Part InfinityCategoryFoundations §14.1 begins "Κ-small" with a capital kappa; "`κ`-small" is meant.

## Repairs of the first review

| first review | state | repaired passage (README) |
|---|---|---|
| F01, §5.2.4 "final" for "initial" | repaired | "If `U` is a cartesian fibration of ∞-categories and `C` has an initial object, every lifting problem …", with the new Check on `C = Λ[2, 2]` |
| F02, Check of §6.6.3 | repaired | "no object has a right Kan extension along `δ`, although every map `Δ[1] → D` is constant, so that `ev₀` is an isomorphism and has a right adjoint"; a true non-existence is added for `{y < z₁, y < z₂}` |
| F03, cycle §7.1.1 ↔ §7.1.4 | repaired | §7.1.1: "by the constant form of §3.2.5 (dually) … the square that restricts from `C` to `C₀` is one by §6.6.1 …"; Needs "§3.2.5, §5.1.1, §5.2.2, §6.3.1, §6.3.2, §6.6.1, §7.1.5"; §7.1.5 no longer uses §7.1.1 |
| F04, §6.3.3 (b) | repaired | "conversely when `U` and `V` are cartesian fibrations and `H` carries `U`-cartesian morphisms to `V`-cartesian morphisms" |
| F05, route of §7.1.3 | repaired | "the map of slices `B_{/B} → C_{/V(B)}` is a trivial Kan fibration … hence right cofinal (§5.1.1), so the two `U`-colimit conditions agree by §5.2.2" |
| C01–C05, N01–N03 | repaired | §8.2.3 "by §5.3.1 with §1.3.2"; §12.1.2 "a morphism `C′ → ∗` of `N(Set)ᵒᵖ` is a function `∗ → C′`"; the two clauses of the EnhancedDerivedSheaves boundary; "for fibrant simplicial categories, such as …"; `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence` in the Needs of §5.3.1; the three notes |

Each repaired pattern was looked for in the rest of the text. "Initial" against "final": the other places where an initial or a final object is assumed (§1.2.1, §2.2.4 (c), §5.1.2 (b), §5.3.4, §5.3.7 (b), §6.3.2, §6.5.4, §6.6.4, §10.1.3) read correctly, initial objects with limits and final objects with colimits. Hypotheses on the wrong functor: none. Cycles: none (below). Smallness hypotheses added by the repair to §8.3.3 (b): missing in (a), which is R01; present in §8.1.4 (a), §8.2.3, §8.3.2, §9.1.1, §9.1.4, §9.2.3 and §9.2.5 as in the source.

## Questions for the author

- §11.2.1 states the pullback squares in `𝒮 = N^hc(Kan)`, while `SSet.IsPullbackSquare` will be applied to Tau Ceti's `SSet.spaces`, isomorphic to `𝒮` by `X ↦ Xᵒᵖ`. Is the headline of `Suggested.lean` meant for `SSet.spaces` with the square of opposites? Nothing in the design is wrong either way; I could not tell which form the package will state.

## Verified sound

**Principles.** No route-specific shortcut, no algorithm, no gap token or "must provide" line; the plan's list of gaps is empty and no supplier addition is made. A design has no `Suggested.lean`, so there is no sorry'd data and no `set_option`. Suppliers are Mathlib, Tau Ceti, ModelCategoryTheory Part ModelCategories (main), Parts InfinityCategoryFoundations, CartesianFibrations and Straightening (new folders of pull request #5273), Part KanQuillen (a new folder of #5440) and AdjointFunctorsAndLocalizations (in the merge order). The dependency check printed:

    candidate: LimitsColimitsAndKanExtensions is not in the merge order yet; checked as if placed after AdjointFunctorsAndLocalizations (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 163 edges, 0 problem(s)

**Sources: the sample.** The author flagged no locator as unverified. Mechanically, all 560 locators written as kind, number and tag match the Kerodon PDF of 25 June 2026 in all three. I read the statement at the locator for: §1.2 (Def. 7.1.1.14, Rem. 7.1.1.16, Def. 7.1.1.17, Prop. 7.1.1.18); §2.2 (7.1.4.23, 25–33); §3.1 (7.1.5.1, 10, 13, 15–19, 21, 22); §4.3 (7.1.10.1–8); §5.2 (7.2.2.1, 2, 5, 9, 14); §6.5 (7.3.5.1–3, 5–11); §7.2 (7.3.7.1, 3–6, 9, 10, 13); §8.3 (7.4.3.1, 3, 4, 6, 8, 10–15); §9.1 (7.4.4.1–3, 6, 9, 12, 14–17; 8.6.8.13, 8.6.8.16); §10.2 (7.5.7.1, 3, 6, 7; 7.5.8.1, 2, 4, 9; 7.5.6.1, 7, 9, 12); §11.4 (7.6.5.1, 11, 12, 16); §11.5 (7.6.6.1, 6, 15); §12.1 (7.7.1.1, 13–15, 17, 19–21; 7.7.0.1); §12.2 (7.7.2.5, 8, 15); for the repaired passages 7.1.6.19, 7.1.6.20, 7.3.8.1–3, 7.3.8.9, 7.3.8.16–20 with the proof of 7.3.8.16; and 7.1.2.11, 7.1.2.12, 7.4.1.8, 7.4.1.14, 7.4.1.16, 7.4.2.13, 7.4.2.14, 7.3.1.9 for R01. Each supports the README's statement with its hypotheses, except Cor. 7.4.3.14 and Prop. 7.4.3.13 (R01). §13.4: Cisinski–Nguyen, Cor. 7.4 (cocompleteness) and Rem. 7.5 (the colimit inverts the cocartesian edges) say what §13.4.1 attributes to them; Prop. 7.2, Cor. 7.3, Thm 8.13, Rem. 8.14, 8.15 and Thm 8.16 exist under those numbers. HTT: Thm 4.1.3.1 (p. 236), Cor. 3.3.4.6 (p. 221), Prop. 4.3.2.15 (p. 284), Prop. 4.3.3.7 (p. 288), Prop. 5.2.3.5 (p. 349) and Lemma 6.1.3.14 (p. 550) carry the stated printed pages. All four works are in the manifest.

**Adversarial table** (sampled targets, headlines, repaired passages and the targets a remark touches).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1.2 (a) | `C = Δ[1]`, `K = Δ[0]`, `u = 0` | `C ×⃗_C {0}` has the one object `(0, id)`; the other orientation has final object over `1` | holds | none |
| §1.1.6 | `n = −2, −1`; (b) `n = 0, 1` | `Λ[1, 0] = Δ[0]`: final; `X → X × X` an equivalence iff empty or contractible; `□¹`: `f` invertible; `□²`: `X → X ×_Y X` invertible, i.e. `f` is `(−1)`-truncated | holds | none |
| §1.2.2 | `K = ∅`; `C = Δ[1]` | `Fun(∅, C) = Δ[0]`; adjoints of `Δ[1] → Δ[0]` are `1` (right), `0` (left) | holds | none |
| §1.3.4 Check | nerve of `ℤ/2`, `S` of size `κ` | `Fun(S, Hom(X, X))` has `2^κ` components, `Hom(X, X)` two | holds | none |
| §2.2.1 | ceiling `ℝ → ℤ` | `sup ⌈−1/n⌉ = 0 = ⌈0⌉`; `inf ⌈1/n⌉ = 1 ≠ 0` | holds | none |
| §2.2.3 Check | `C = Δ[1]`, `f = 0` | `C_{/0}` a point, image `0` not final | holds | none |
| §2.2.4 | `{a, b < d < t}`, subcategory `{a, b, t}`; (b) by hand | `d` reflects to `t`; join `d` against `t`; a limit `X` in `C` has `X ≅ LX`, and a limit in `C′` satisfies `Hom(W, Y) = Hom(LW, Y)` | holds | none |
| §3.1.3 | `L ⊣ U` with `L` fully faithful | `Hom(L D₀, Z) = Hom(D₀, U Z) = Hom(U L D₀, U Z)`, so `L D₀` is `U`-initial | holds | none |
| §3.1.4 (c) | `n = 0`; `n ≥ 1` | surjective on vertices by the choice of `D₀`; lifts exist at a `U`-initial first vertex and stay in the full `C₀` | holds | none |
| §3.1.5 (c), (e) | `Δ[0] ⊔ Δ[0] → Δ[1]`; `{x<y, z<w, x<w, y<w} → [1]` | `Hom(a, b) = ∅` against a point; transport of `x` is `w`, not initial in `{z < w}` | holds | none |
| §3.2.4 | `K = ∅` | final objects form a contractible Kan complex | holds | none |
| §3.2.5 constant form | `K = ∅`, `U : C → Δ[0]`; `U = id` | `Hom(X, Y) ≃ ∗` for all `X` iff `Y` final; identities: always a homotopy pullback | holds | none |
| §3.3.2 Check | `Δ[0] ⊔ Δ[0] → Δ[0]`, `K = ∅` | base has an initial object, total space none | holds | none |
| §4.3.2 Check | the poset of §3.1.5 over `[1]` | sections `{(x, w) < (y, w)}`; initial section restricts to `w ≠ z` | holds | none |
| §5.1.1 Check | `{1} → Δ[1] → Δ[0]` | `{1} → Δ[1]` not left anodyne; the other two left cofinal | holds | none |
| §5.2.1 | `∅ → Δ[0]`; `{0} → Δ[1]`; `{1} → Δ[1]` | pushouts `Δ[0] ⊔ Δ[0] ≠ Δ[1]`; `Λ[2, 1] ⊆ Δ[2]` inner anodyne; `Λ[2, 2] ⊆ Δ[2]` not an equivalence | holds | none |
| §5.2.2 | `∅ → Δ[0]`; Checks | `Δ[1] → C` a limit cone iff invertible, `Δ[0] → C` iff final: differ, and `∅ → Δ[0]` is not cofinal | holds | none |
| §5.2.4 existence | `C = Λ[2, 2]`, `D = N{a<c, b<c}`; `C = N([1])` | no lower bound of `{a, b}`; limit `f(0)` | holds, Check true | none |
| §5.3.1 | `{1} → Δ[1]` | `{1} ×_{Δ[1]} Δ[1]_{0/}` and `…_{1/}` points; `{1} ×_{Δ[1]} Δ[1]_{/0} = ∅` | holds | none |
| §5.3.3 | `{1} → Δ[1]` as right adjoint of `Δ[1] → Δ[0]` | `Hom(L x, 1) = ∗ = Hom(x, 1)`; right cofinal | holds | none |
| §5.3.4 | `{0} → Δ[1]` (cartesian, not cocartesian), `D′ = {1}` | pullback `∅ → {0}` not cofinal: the hypothesis "cocartesian" is needed | holds | none |
| §5.3.6 | `E = Δ[1]`, `E′ = {0}` | fiber over `1` is `∅ → ∗`; `{0} → Δ[1]` not right cofinal | holds | none |
| §5.3.7 (a) | `A = Δ[0]`, `Δ[1]` | edge invertible iff limit cone; `X₀ → X₁` invertible | holds | none |
| §6.1.2 (e) | `Bℕ → Bℤ` | `K_{c/}` is the poset `ℤ`, the diagram inverts all edges, limit is the value | holds | none |
| §6.2.3 route | `K = ∅` | printed left side `C_{/C} ∋ id_C`, right side `∅` | sentence false | R02 |
| §6.3.1 API | `C₀▷ ⊆ C▷` at `c ∈ C` | `C₀▷ ×_{C▷} (C▷)_{/c} = C₀ ×_C C_{/c}` | holds | none |
| §6.3.3 (b), (c) | `B′ = B`; `V = id` | both sides equal; (b) reduces to (c) | holds | none |
| §6.5.2 Check | `δ : {0} → Δ[1]` | `K_{/0}`, `K_{/1}`, `K_{0/}` points, `K_{1/} = ∅` | holds | none |
| §6.6.3 Check | `D = Δ[0] ⊔ Δ[0]`; `N{y<z₁, y<z₂}` | `ev₀` bijective; no `B ≥ z₁, z₂` | holds | none |
| §6.6.5 | `C₀ = C`; `C₀ = ∅`, `E = Δ[0]` | identity; `Fun(C, D_init) → Δ[0]` or `∅ → ∅` | holds | none |
| §7.1.1 route | pasting of the three squares | right square a homotopy pullback by §6.6.1; `C▷ → C₀▷` an equivalence on maps into constants by two out of three | holds | none |
| §7.1.2 route | `(K × L▷)▷ ⊆ K▷ × L▷` | a simplex with vertices in `K × L▷ ∪ {(v, w)}` is `(ρ, (v, w)^j)` uniquely | holds | none |
| §7.1.3 | base change of the slice map | `B_{/B} ×_{C_{/V(B)}} (C₀ ×_C C_{/V(B)}) = B₀ ×_B B_{/B}` | holds | none |
| §7.1.4 Check | `N([2])`, `{0} ⊆ {0, 1}` | both sides: `F(0→1)`, `F(1→2)` invertible | holds | none |
| §7.1.5 | fibers over `D` | squares of §6.6.1 for the constant functor at `D`; left fibration between ∞-categories is an isofibration | holds | C03 |
| §7.3.1 | `K = ∅` | (1) and (2) both say every fiber has an initial object preserved by transport (§3.1.5 (e)) | holds | none |
| §7.3.2 | `K = ∅`, `α : F₀ → F₁` cocartesian | `Hom(F₁, Z) ≃ Hom(F₀, Z) ×_{Hom(U F₀, U Z)} Hom(U F₁, U Z)`; the converse needs `α` invertible | holds | none |
| §8.1.3 Checks | `∂Δ[1]`; `Δ[1]`; cospan at a point | `X × Y`; fiber over `0`; `Ω(X, x)` | holds | none |
| §8.2.3 cofinality | `{0} → Δ[1]`; `{1} → Δ[1]` | `K_{/1} = ∗`; `K_{/0} = ∅`, value `∅ ≠ Δ[0]` | holds | none |
| §8.3.1 | `C = ∅`; `∂Δ[2]`; span of points | `∅`; a circle; a circle against strict pushout `Δ[0]` | holds | none |
| §8.3.3 (a) | `C = K` acyclic with `π₁` simple of size `≥ κ`, `Ē = K▷` | `F̄` constant at `Δ[0]` is a colimit diagram in `𝒮_{<κ}`; `K ⊆ K▷` not a weak equivalence | fails | R01 |
| §8.3.3 (b) | `C = Δ[1]`, `E = C`, `C₀ = {0}`, `{1}` | `{0} ⊆ Δ[1]` left cofinal and `Tr` constant; `{1}`: value `∅` at `0`, not left cofinal | holds | none |
| §9.1.2 Check | cospan `Δ[0] → D ← Δ[0]` | the isomorphisms `x ≅ y` | holds | none |
| §9.1.4 Check | `{x<y<z} → [1]` | one cartesian section `(y, z)`; value at the initial vertex of `Δ[1]ᵒᵖ` is `{z}` | holds | none |
| §9.2.1 Checks | constant diagram on `Δ[1]`; `Δ[0] ← ∂Δ[1] → Δ[1]` | `Δ[0]`; homotopy category the monoid `ℕ` | holds | none |
| §10.1.2, §10.2.1 | `𝒞` empty; `𝒞 = [0]` | `holim← = Δ[0]`; `holim→(F) = F(0)` | holds | none |
| §10.1.3 | `𝒞` with initial object `c₀` | `lim F = F(c₀) = holim←(F)` | holds | none |
| §10.3.1 (b) route | `𝒞 = [1]`, `F` constant at `Δ[0]` | `F⁺(1) = Δ[1]`, `colim F⁺ = Δ[1]`, Joyal homotopy colimit `Δ[0]` | statement holds, wording unclear | C01 |
| §11.2.1 Check | square of points over `(X, x)` | pullback iff `Ω(X, x)` contractible | holds | none |
| §11.4.1 (b), §11.5.1 | `κ = ℵ₀`, `ℵ₁`; finite sets | finite products and finite limits; countable products needed; `2^{ℵ₀}` points | holds | none |
| §12.1.2 | `K = ∅`; `N(Set)`, `N(Set)ᵒᵖ` | every `C′ → X` forces `C′` initial; `∗ → {p, q}` not bijective | holds | none |
| §12.2.3 Check | `C = ∂Δ[1]`, `K = ∅` | cospans are constant, pullbacks exist; `ev₁` trivial; `0` not initial | holds | none |
| §12.4.3 | `K = ∅`; Check with `ℤ/2` | `X′ → ∅` forces `X′ = ∅`; sets: two points against one; spaces: fiber of `Δ[0] → B(ℤ/2)` is `ℤ/2` | holds | none |
| §12.4.4 Check | `Δ[2]` pulled back along `0 → 2` | pieces `{0}`, `{2}`, `∅`; pushout discrete, pullback `Δ[1]` | holds | none |
| §13.1.3 Check | `A = Δ[1]`, edges `id`, `∅ → Δ[0]` | `id_{Δ[1]}` and `{1} → Δ[1]`, a left fibration | holds | none |
| §13.2.2 Check | `u : Δ[1] → Δ[0]`, `E = A` | localization of `Δ[1]` is `Δ[0]` | holds | none |
| §13.3.2 Check | `f(1) = Δ[0] → f(0) = Δ[1]` picking `0` | `{a<b, a<c} → [1]`; without `σ`: `{b<a<c}`, lift starts at the final vertex | holds | none |
| §13.4.1 | `C = ∅` | sections over `∅` are `Δ[0]`, final; `∅[W⁻¹] = ∅`, initial | holds | none |

**Library names at the pins.** All 66 backticked Mathlib and Tau Ceti names resolve. Opened this round: `SSet.slice.rightFibration_restrictionMap`, `SSet.coslice.leftFibration_restrictionMap` and `SSet.slice.rlp_map_of_rightFibration` (Tau Ceti, AlgebraicTopology/SimplicialSet/AnodyneExtensions/LeftRight/Slice.lean; the last states that the map of slices of a right fibration has the right lifting property against monomorphisms), `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence` (SimplicialSet/WeakHomotopyEquivalence.lean), `SSet.IsFinal` (Quasicategory/Final.lean: weak contractibility of every `SSet.comma f y`), `SSet.spaces` (Quasicategory/Spaces/Basic.lean, `SimplicialNerve` of the Kan complexes, in `SSet.{u+1}`), `SSet.catInfty`, `SSet.IsPullbackSquare`, `SSet.IsPushoutSquare`, `SSet.coCartesianSections`, `SSet.ihomOver`, `SSet.comma`, `SSet.comma.pointwiseCone`, `SSet.exists_isLocalization`, `SSet.HasLimitsOfSize.of_iso`; Mathlib `SSet.QCat.bicategory`, `CategoryTheory.Abelian.DoldKan.equivalence`, `CategoryTheory.Limits.functorCategoryHasColimitsOfShape`, `CategoryTheory.Functor.lan`. Tau Ceti proves none of the headlines: it has no `HasLimitsOfSize` or `HasColimitsOfSize` for `SSet.spaces` or `SSet.catInfty`, no Kan extension adjunction, and of Theorem A only terminal vertices, nerves and cancellation of trivial fibrations (`SSet.isFinal_precomp_iff_of_rlp_monomorphisms`, `SSet.isFinal_postcomp_iff_of_rlp_monomorphisms`), which the README does not restate.

**Suppliers.** All 244 section citations of the four family roadmaps resolve under their labels at the open heads (InfinityCategoryFoundations 111, CartesianFibrations 51, Straightening 52, AdjointFunctorsAndLocalizations 30); Part ModelCategories §3.1.1, §3.1.4, §6.1.2, §6.1.4 on main and Part KanQuillen §1.2.1, §1.2.2, §2.3.1, §2.3.3, §3.5.2, §3.5.3 at its open head exist and say what is used. Besides the table below I read in full, for what Layers 1–13 use: AdjointFunctorsAndLocalizations §2.1.2, §2.2.2, §2.2.3, §3.1.1, §4.1.2, §4.1.4, §4.2.4, §4.4.1 (both adjoints of `𝒮 ⊆ QC`), §6.1.3, §6.1.4, §9.1.2, §12.1.1, §13.2.4; Straightening §3.0.1 (the isomorphisms acting by `X ↦ Xᵒᵖ`), §4.3.13, §6.4.6, §6.5.2, §6.5.3, §6.7.2, §6.7.4, §6.9.3, §6.9.4; InfinityCategoryFoundations §2.2.18, §2.2.19, §7.6.1, §8.2.25, §9.3.1, §9.3.5, §9.3.6, §11.3.14.

Supplier citations of the sections the repairs changed:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2.5 | InfinityCategoryFoundations §2.1 | yes | yes: §2.1.11 (squares along a Kan fibration) | |
| §3.2.5 | InfinityCategoryFoundations §5.6.4 | yes | yes: `X_{/f} → X ×_S S_{/qf}` is a right fibration for inner `q` | |
| §3.2.5 | InfinityCategoryFoundations §10.1.11 | yes | yes: morphism spaces of a homotopy fiber product | |
| §3.2.5 | InfinityCategoryFoundations §10.4.3 | yes | yes: fibers of a slice are those of the oriented fiber product | |
| §3.2.5 | CartesianFibrations §2.2.3 | yes | yes, with its second condition automatic | §2.2.6 is the form applied (C03) |
| §5.2.4 | CartesianFibrations §1.1.1 | yes | yes: cartesian and cocartesian edges | |
| §5.3.1 | InfinityCategoryFoundations §9.3.1 | yes | yes: final and initial maps through the contravariant and covariant structures | |
| §5.3.1 | InfinityCategoryFoundations §9.3.4 | yes | yes: final maps over a right fibration | |
| §5.3.1 | InfinityCategoryFoundations §9.6 | yes | yes: §9.6.1, comparison with the sliced Joyal structure | |
| §5.3.1 | InfinityCategoryFoundations §10.3.9 | yes | yes: slice and coslice diagonals are equivalences | |
| §6.3.3 | InfinityCategoryFoundations §10.3.10 | yes | yes: slices are invariant under equivalence | |
| §6.6.3 | AdjointFunctorsAndLocalizations §2.1.2 | yes | yes: units, counits, adjoint functors | |
| §6.6.3 | AdjointFunctorsAndLocalizations §6.1.1 | yes | yes: local existence criterion, with its dual form | |
| §6.6.3 | AdjointFunctorsAndLocalizations §6.1.2 | yes | yes: morphism-space characterization of units | |
| §7.1.1 | InfinityCategoryFoundations §2.1 | yes | yes: §2.1.17 transitivity, §2.1.19 homotopy invariance | |
| §7.1.3 | InfinityCategoryFoundations §7.6 | yes | yes: §7.6.3 (b), trivial Kan fibration iff isofibration and categorical equivalence | |
| §7.1.5 | InfinityCategoryFoundations §2.1 | yes | yes: §2.1.11 | |
| §7.1.5 | InfinityCategoryFoundations §5.6.4 | yes | yes: the coslice map is a left fibration | |
| §7.1.5 | InfinityCategoryFoundations §7.6 | yes | yes: §7.6.3 (b) | |
| §7.1.5 | InfinityCategoryFoundations §10.4.3 | yes | yes: fibers of coslices | |
| §7.1.5 | CartesianFibrations §2.2.3 | yes | yes, through opposites, second condition automatic | dual of §2.2.6 is the form applied (C03) |
| §10.1.2 | CartesianFibrations §4.2.19 | yes | yes: the weighted nerve realizes the strict diagram on homotopy categories | |
| §10.1.2 | Straightening §4.2.4 | yes | yes: `N^hc(F)` is a covariant transport representation of `N^F(𝒞) → N(𝒞)` | |

**Duplication and ownership.** Mathlib has no limits of quasicategories; it is used in Checks only. EnhancedDerivedSheaves on main states in §E0.4 Theorem A for `SSet.IsFinal` with the colimit characterization and in §E3.1 the trivial Kan fibration of relative left Kan extensions over a fixed functor to the base; I read both, and the two repaired boundary clauses describe them correctly (§E0.4: the comma condition against the definition through right fibrations; §E3.1: a categorical fibration `p : D → B` and one fixed `C → B`). GeneralizedCohomology §2.11 on main has the paragraphs "Marked fibrations and Kan extensions" and "Coherent model diagrams and stable enhancements" under those titles; StableHomotopyKTheory §2.29, §2.31, §2.33, §2.34 exist. The README leaves those forms with the roadmaps on main, consumes none, and keeps its own sections as variants whose clauses say what differs. The scopes of InfinityCategoryFoundations, CartesianFibrations, Straightening and AdjointFunctorsAndLocalizations, read at their open heads, each assign to the planned fifth Part what this README states (cofinality and Theorem A, squares of `𝒮`, relative exponentials and the Joyal homotopy colimit, the forms for `QC` and `𝒬` of functorial straightening, adjoints preserving limits and the Kan extension adjunction). The roadmap LimitsAndKanExtensions of pull request #2270 treats the same subject on another family's Parts (fat joins, simplicial model categories, its own Theorem A in §5.4.2); the README claims the results stated in common, as AdjointFunctorsAndLocalizations does toward that family, and which family merges is for the humans. No id this README cites is dropped by an open pull request and no open pull request changes this roadmap.

Overlap check: read LimitsAndKanExtensions (#2270: scope, layer headings, §5.4.2), AccessibleInfinityCategories (#2270, by its place in that family), InfinityCategoryFoundations, CartesianFibrations, Straightening and the family index (#5273), AdjointFunctorsAndLocalizations (#5464), EnhancedDerivedSheaves §E0.4 and §E3.1, GeneralizedCohomology §2.11 and ModelCategoryTheory (main); Theorem A for `SSet.IsFinal`, limits as cocartesian sections and the relative Kan extension fibration in the forms of §E0.4, §E0.7, §E3.1: EnhancedDerivedSheaves, with §5.3.1, §9.1.2, §6.6.5 here as declared variants; the identification of Kerodon's cofinal maps with final maps, relative exponentials, the Joyal homotopy colimit, squares of `𝒮`, functorial straightening for `QC` and `𝒬`, adjoints and limits, the Kan extension adjunction: this roadmap, assigned by the scopes of the four family roadmaps; final and initial maps and their closure properties: InfinityCategoryFoundations §9.3–§9.5, cited in §5.1.1; the subject as a whole against #2270's LimitsAndKanExtensions: this roadmap by its own Scope paragraph, the other family still stating it (for the human reviewers).

**Completeness.** 147 labels in 44 sections and 13 layers, as many targets in the plan, with 65 Checks; every label has a locator or the stated "proved here from its Needs" and a Needs line; every layer ends with Examples and Dependencies. The prerequisite graph of the plan has no cycle; the forward references (§1.1.6 → §1.3.1, §4.1.1 → §4.1.2 and §4.1.3, §7.1.1 → §7.1.5, §7.3.1 → §7.3.2, §8.2.1 → §8.2.3, §9.2.1 → §9.2.2 and §9.2.3, §12.3.4 → §12.4.3, §13.2.1 and §13.2.2 → §13.4.1) are listed and create none. Every Check was evaluated and is true and discriminating. The organisation is the README's own in the sense of the first review: no layer is named after a chapter and the README does not say it follows a source. No machine path, pull-request number or TeX delimiter in the README, the plan or the manifest. This lane does not elaborate, and a design has no `Suggested.lean`: the one-tactic probe and the `#check` pass do not apply.

**Headlines.** Nineteen (§1.1.2, §2.2.1, §4.1.1, §5.2.2, §5.3.1, §6.6.3, §6.6.5, §8.1.3, §8.3.1, §9.1.2, §9.2.1, §10.1.2, §10.1.4, §10.2.1, §10.2.2, §11.2.1, §12.4.3, §13.1.3, §13.4.1); each is a stated target with hypotheses, each has a row above, and none is touched by a finding.

Downstream use: the Kan extension adjunction §6.6.3 (for the planned Yoneda Part), 6 clauses: ∞-categories `C`, `D` → Mathlib `SSet.Quasicategory`; `Fun` and `δ^*` → Mathlib `CategoryTheory.MonoidalClosed.ihom`; "every `F₀` has a left Kan extension" → §6.1.1 through Tau Ceti `SSet.comma`; "`D` admits `K_{/C}`-indexed colimits" → §1.2.1, §6.5.2; left adjoint → AdjointFunctorsAndLocalizations §2.1.2, §6.1.1; the unit exhibits the extension → §6.6.2.

Downstream use: `SSet.IsFinal F` ⇔ `F` final for `D` an ∞-category, §5.3.1 (assigned by the scope of InfinityCategoryFoundations), 4 clauses: `SSet.IsFinal` → Tau Ceti; final maps → InfinityCategoryFoundations §9.3.1, §9.3.5; weak contractibility in Kerodon's sense → Tau Ceti `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`; `C ×_D D_{X/}` → Tau Ceti `SSet.comma`.

Downstream use: `Φ_A : Fun(A, 𝒬) → coCart(𝒜)` is an equivalence, §13.1.3 (assigned by the scope of Straightening), 6 clauses: small ∞-category `A` in `SSet.{u+1}` → Mathlib `SSet.uliftFunctor`; `𝒬` and the vertex `𝒜` → Straightening §6.2.2; `Fun(A, 𝒬)` → Mathlib `ihom`; `coCart(𝒜)` → §13.1.1 through Straightening §6.4.6; `Φ_A` → §13.1.2; equivalence of ∞-categories → InfinityCategoryFoundations §12.3.1 with Straightening §6.7.2.

**Copyright, licences and scope.** Wording: the statements read at their locators are paraphrases in the family's notation; lists of equivalent conditions follow the source condition by condition, which the mathematics forces. The routes marked "(Kerodon's)" in §7.1.1 and §7.1.5, new in this round, give the steps of the source's proofs in the README's own sentences; I set §7.1.5 beside the proof of Prop. 7.3.8.16 (Kerodon line 59694 onward) and found no shared run beyond the names of the objects. Five further passages compared: the opening of Layer 5, the Check of §5.3.1, the route of §9.1.1, the route of §12.4.3 and the opening of Layer 13; none follows a source's wording.

Arrangement. Kerodon carries 571 of about 595 distinct locators (HTT 17, Cisinski–Nguyen 7). By number: 1.1 ↔ 7.1.1 and 7.1.3; 1.2 ↔ the end of 7.1.1; 1.3 ↔ 7.1.2; Layer 2 ↔ 7.1.4; 3.1–3.3 ↔ 7.1.5–7.1.7; 4.1–4.3 ↔ 7.1.8–7.1.10; 5.1–5.3 ↔ 7.2.1–7.2.3; 6.1–6.6 ↔ 7.3.1–7.3.6; 7.1 ↔ 7.3.8; 7.2 ↔ 7.3.7; 7.3 ↔ 7.3.9; 8.1–8.3 ↔ 7.4.1–7.4.3; 9.1 ↔ 7.4.4 with 8.6.8; 9.2 ↔ 7.4.5 and 7.4.6; 10.1 ↔ 7.5.1–7.5.5; 10.2 ↔ 7.5.6–7.5.8; 10.3 the README's own; Layer 11 ↔ 7.6.1–7.6.6; 12.1–12.4 ↔ 7.7.1–7.7.7 with 7.7.0; Layer 13 ↔ nothing in Kerodon. Seven sections of the source stand against thirteen layers, with one split, two moves, several merges and two additions, so the map is not one to one. Where the order agrees the Needs lines force it, and I checked each: §2.1.1 needs §1.1.2; §3.3.2 needs §2.2.2; §4.1.2 needs §3.3.1; §5.2.2 needs §3.2.1; §6.1.2 needs §5.1.1 and §6.4.2 needs §4.1.2; §7.1.1 needs §6.3.1; §8.3.1 needs §7.1.7; §9.1.1 needs §8.1.4; §10.1.2 needs §8.1.3 and §9.1.2; §11.2.1 needs §10.1.4; §12.1.1 needs §11.2.2; §13.4.1 needs §9.1.2. Only Layers 4 and 5 could be exchanged. As in the first round I raise no finding and give the facts to the humans. Reuse: no table, figure or list of exercises is taken over; the Checks are the README's own instances.

Source independence: 128 statements compared with Kerodon at their locators, 6 with HTT and 4 with Cisinski–Nguyen, and the whole README mechanically with all three, none copied (13 shared runs of 16 or more words against Kerodon when each letter of a formula counts as a word, the longest 23, each a formulaic condition such as "exhibits Y as a limit of u if and only if"; none of 13 words against HTT, none of 9 against Cisinski–Nguyen); largest share Kerodon, 571 of about 595 distinct locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one, the coinciding order forced by the Needs lines named under "Copyright, licences and scope".

Research link: The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal form of straightening of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

## Not verifiable

- Kerodon statements outside the sampled sections of the two rounds were matched by kind, number and tag only; their hypotheses were compared with the README where the adversarial pass needed them.
- Of the 244 supplier section citations, about 60 were read in full for what is used (those named above); the others were checked for existence under their labels.
- Cisinski, *Higher Categories and Homotopical Algebra*, is cited as consulted only; no locator of it is used and none was checked.
- The cardinal arithmetic of §1.3.4, (3) ⇒ (1), was not recomputed; the wording agrees with Prop. 7.1.2.15.
- Elaboration: not available in this lane, and a design has no Lean file.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Kerodon at Cor. 7.2.2.14 (tag 039B), printed page 1513: the source says the indexing ∞-category has a final object and concludes that a relative limit extension exists; it should be an initial object, as its proof uses; affects a stated result.
- **Misprint** in Kerodon at Cor. 7.2.2.5 (tag 02XV), printed page 1510: the second bullet says a final object of `K` and a diagram on the left cone is a relative colimit diagram; it should be a final object of the ∞-category and a diagram on its right cone; affects nothing.

## For the human reviewers

- **Scope.** The accepted target fixes the scope as Kerodon chapter 7 "in full"; 30 of the README's 44 sections correspond to one subsection of that chapter each, in an order the Needs lines force (pairs under "Copyright, licences and scope").
- **Scope.** Pull request #2270 plans the same subject as LimitsAndKanExtensions on another family's foundations, and the family index of #5273 calls this roadmap by that same name; this README claims the results stated in common. Which family merges is undecided.
- **Scope.** Headlines §5.3.1 and §6.6.5 coincide mathematically with EnhancedDerivedSheaves §E0.4 and §E3.1 on main; the README keeps them as declared variants and consumes neither.
- **Licence.** Kerodon, the source of 571 of about 595 locators, is an online text of its author, cited from the author's site by the PDF of 25 June 2026; it is not a refereed publication. HTT (2009) is cited beside it at 17 places.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fa65a09c17a7f23afb9b8ba2a96b4fef8bdcccbb", "job": "REV-DESIGN-LimitsColimitsAndKanExtensions~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
