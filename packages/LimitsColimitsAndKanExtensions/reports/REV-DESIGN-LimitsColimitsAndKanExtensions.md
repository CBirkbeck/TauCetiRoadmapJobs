<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31718#issuecomment-7642977383 -->
Review (claude) of e86c097

Verdict: needs_changes

**Source independence:** 96 statements of the sampled sections compared with Kerodon at their locators, 17 with HTT and 5 with Cisinski–Nguyen, and the whole README mechanically with all three; none copied (7 shared runs of 70 letters or more, the longest about 14 words, each a list of hypotheses); largest share Kerodon, 569 of about 593 distinct locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one (pairs under "Copyright, licences and scope"), coinciding order forced by the Needs lines named there.

**Research link:** The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal form of straightening of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The existence statement of §5.2.4 holds for an indexing ∞-category with an initial object, not a final one

   The third sentence of §5.2.4 (line 1036) reads: if `U` is a cartesian fibration and `C` has a final object, every lifting problem `C → D` over `C◁ → E` has a solution that is a `U`-limit diagram. An implementer who states this will state something false.

   Take `E = Δ[0]`, `D` the nerve of the poset `{a < c, b < c}` and `C = Λ[2, 2]`, the nerve of `{0 < 2, 1 < 2}`, whose vertex `2` is final. `D → Δ[0]` is a cartesian fibration, and the statement would give a limit of the cospan `a → c ← b` in `D`; the lower bounds of `{a, b}` form the empty set, so there is none. The route the README gives is correct and proves the other statement: `{Y} → C` is left cofinal for `Y` initial (§5.1.1), so §5.2.3 (a) reduces to a cartesian lift ending at the value at `Y`. The sentence reproduces Kerodon, Cor. 7.2.2.14 (Kerodon line 57596), which prints "final" while its proof replaces `C` by `{C}` through the left cofinal inclusion of an initial object.

   Smallest change: "and `C` has an initial object"; on the instance above (`C = Λ[2, 2]` has no initial object) the corrected statement says nothing, as it should. The closing "Dually for final objects, colimits and cocartesian morphisms" then reads correctly.

2. **F02** (P2) The Check of §6.6.3 says a right adjoint fails to exist where it exists

   The Check (line 1434) concludes that the right adjoint of `ev₀ : Fun(Δ[1], D) → D` "fails to exist for `D = Δ[0] ⊔ Δ[0]`". Every map `Δ[1] → Δ[0] ⊔ Δ[0]` is constant, so `Fun(Δ[1], D) = D` and `ev₀` is an isomorphism; its inverse is a right adjoint. What fails is the hypothesis of §6.6.3: no object has a right Kan extension along `{0} → Δ[1]`, since the value at `1` would be final in `D` (the Check of §6.1.1). The example is in fact a witness for Kerodon's Warning 7.3.6.2, which §6.6.2 cites: a universal property without a pointwise Kan extension.

   Smallest change: replace the last clause by "for `D = Δ[0] ⊔ Δ[0]` no object has a right Kan extension along `δ`, although `ev₀` is then an isomorphism and has a right adjoint: the hypothesis of §6.6.3 is sufficient, not necessary".

3. **F03** (P2) The routes of §7.1.1 and §7.1.4 each use the other

   §7.1.1 derives its statement by "the transitivity of §7.1.4 for `C₀▷ ⊆ C▷`" and lists §7.1.4 in its Needs (lines 1494–1497); §7.1.4 concludes with "§7.1.1 concludes" and lists §7.1.1 (lines 1535–1537). Neither route can be carried out first, and §7.1.2, §7.1.5, §7.1.6, §7.1.7 and §8.3.1 all rest on the pair.

   Kerodon proves Prop. 7.3.8.1 first and independently (Kerodon line 59831 onward): by the homotopy pullback criterion (Prop. 7.1.6.19) the `U`-colimit condition for `F̄` is a homotopy pullback condition on morphism spaces into constant functors; Prop. 7.3.6.7 for `F` supplies one square, and Cor. 7.3.6.9 for the constant functors, which are right Kan extended from the cone point, identifies the outer rectangle with the one for `C₀▷`. Prop. 7.3.8.12 then uses 7.3.8.1 and 7.3.8.10, as §7.1.4 does.

   Smallest change: give §7.1.1 that route, "by §3.2.5 for `F̄` and for `F̄|C₀▷`, with §6.6.1 for `F` and for the constant functors", and change its Needs to §3.2.5, §6.3.1, §6.6.1. All three precede Layer 7, and the cycle is gone.

4. **F04** (P2) In §6.3.3 (b) the hypothesis on cartesian morphisms is placed on a functor the statement never introduces

   §6.3.3 (b) (lines 1301–1304) says the converse holds "when `U`, `V` are cartesian fibrations and `G` preserves cartesian morphisms". No `G` (nor `F : C → D′`) is introduced in the statement; in the diagram it would be the base-change map `D′ → D`, which preserves cartesian morphisms automatically, so the condition as written is empty and the converse is stated without its real hypothesis. The route given, §3.3.5, needs the horizontal functor `H : D → E` to carry `U`-cartesian morphisms to `V`-cartesian morphisms, as §3.3.5 itself says of its `F`. The wording follows Kerodon, Prop. 7.3.3.21 (2) (Kerodon line 58661 onward), which prints `G` where the types (`U`-cartesian morphisms of `D` to `V`-cartesian morphisms of `E`) and its proof through Prop. 7.1.7.18 require `H`.

   Smallest change: introduce `F : C → D′` and `G : D′ → D` in (b) and (c), and write "and `H` carries `U`-cartesian morphisms to `V`-cartesian morphisms".

5. **F05** (P2) The route of §7.1.3 calls a trivial Kan fibration an isomorphism

   The route (line 1523) says that a right fibration `V : B → C` "induces an isomorphism, hence a trivial Kan fibration, `B_{/B} → C_{/V(B)}`". It is a trivial Kan fibration and in general not an isomorphism: for `C = Δ[0]` and `B` a contractible Kan complex with two vertices, `B_{/b}` has two vertices and `C_{/V(b)} = Δ[0]`. Kerodon's proof of Prop. 7.3.8.9 says trivial Kan fibration and concludes by right cofinality (Cor. 7.2.2.2), which is what the argument needs.

   Smallest change: "`V` induces a trivial Kan fibration `B_{/B} → C_{/V(B)}` … whose base change is right cofinal, so the two `U`-colimit conditions agree by §5.2.2", and add §5.2.2 to the Needs.

**Summary.** The design is careful and almost entirely sound: all 569 tagged Kerodon locators resolve (kind, number and tag), the 17 HTT locators carry the right printed pages, every supplier section and library declaration it names exists, and the dependency check is clean. It needs changes for five local defects: one stated result that is false as written (§5.2.4, "final" for "initial", reproducing a slip in Kerodon), one Check that asserts a false non-existence (§6.6.3), a circular pair of proof routes (§7.1.1 and §7.1.4), a hypothesis attached to the wrong functor (§6.3.3 (b), again a slip of the source), and one false sentence in a route (§7.1.3). There are also five small corrections and three format notes, none blocking.

**Source independence:** 96 statements of the sampled sections compared with Kerodon at their locators, 17 with HTT and 5 with Cisinski–Nguyen, and the whole README mechanically with all three; none copied (7 shared runs of 70 letters or more, the longest about 14 words, each a list of hypotheses); largest share Kerodon, 569 of about 593 distinct locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one (pairs under "Copyright, licences and scope"), coinciding order forced by the Needs lines named there.

**Research link:** The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal form of straightening of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

## C01 — The cofinality statement of §8.2.3 needs §8.3.1, which needs §8.2.3

§8.2.3 carries, besides its main statement, the criterion "`δ` is left cofinal if and only if the constant functor is a left Kan extension of `Δ[0]_K` along `δ`", and its Needs line lists "§8.3.1 (for the cofinality statement)"; §8.3.1 lists §8.2.3. The main statement does not need §8.3.1, so there is no logical circle, but one label then has two different sets of needs and the dependency graph shows a cycle. Moving the cofinality criterion to §8.3.5, where the other tests of cofinality by diagrams of spaces are, removes it.

## C02 — The reason given in the Check of §12.1.2 points the wrong way

"In `N(Set)ᵒᵖ` the initial object (the one-point set) is not [universal], since every set maps to the one-point set." A morphism `C′ → ∗` of `N(Set)ᵒᵖ` is a function `∗ → C′`; the reason is that a two-element set receives a function from the point that is not a bijection. The conclusion is right.

## C03 — Two "kept variant" clauses do not say how the variant differs

The boundary with EnhancedDerivedSheaves says that §5.3.1 "identifies `SSet.IsFinal` with the final maps of Part InfinityCategoryFoundations §9.3.1" and that §6.6.5 "is Kerodon's form for an isofibration". EnhancedDerivedSheaves §E0.4 on main states the same Theorem A (weak contractibility of `K ×_L L_{y/}` against Joyal's definition through right fibrations, which Part InfinityCategoryFoundations §9.3.5 identifies with §9.3.1), and §E3.1 states HTT, Prop. 4.3.2.15 for a categorical fibration, which is an isofibration. The real differences are: §5.3.1 with §5.1.1 compares three definitions, the model-structure one included, and §E0.4 two; §6.6.5 is the statement over the whole of `Fun(C₀, D) ×_{Fun(C₀, E)} Fun(C, E)`, §E3.1 its fiber over a fixed `C → B`. Say that in each clause, so that a reader can see what is added.

## C04 — HTT, Thm 4.2.4.1 is cited for more than it states

Layer 10 and the scope section describe HTT, Thm 4.2.4.1 as the comparison "for every simplicial model category", and §10.1.2 cites it "for the Kan–Quillen and Joyal structures". The theorem (HTT p. 257) is about a simplicial functor between fibrant simplicial categories and homotopy colimits there; a simplicial model category enters through its fibrant–cofibrant objects, and the Joyal structure is not a simplicial model category for the usual enrichment (the fibrant simplicial category is `QCat` with the cores of the functor ∞-categories). Wording such as "for fibrant simplicial categories, in particular the fibrant–cofibrant objects of a simplicial model category" would be accurate; the citation at §10.1.2 concerns limits and should say "dual form".

## C05 — §5.3.1 uses the comparison of two notions of weak contractibility without listing it

Tau Ceti's `SSet.IsWeaklyContractible` is defined by constant maps into Kan complexes (`Z → Fun(K, Z)` a homotopy equivalence), while Theorem A in Kerodon's form asks that `K → Δ[0]` be a weak homotopy equivalence. The comparison is `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence` (Tau Ceti, WeakHomotopyEquivalence.lean), which Part InfinityCategoryFoundations §1.2.6 records. Add one of the two to the Needs of §5.3.1.

## N01 — "(on main)" in the supplier contract for ModelCategoryTheory is process wording; the list is timeless without it.

## N02 — §6.3.2's Check refers to "the second Check of §6.1.1", which has one Check with two clauses; "the Check of §6.1.1" suffices.

## N03 — `F̄(0)` and `F̄(1)` for the values at the cone points (§10.1.4, §10.2.1, §12.1.2) are Kerodon's notation; Layer 12 says so in its opening, Layer 10 does not.

## Questions for the author

- §8.3.3 (b) states the criterion for `Tr_{E/C}` without the smallness hypothesis of Kerodon, Cor. 7.4.3.15 (an uncountable regular `κ` for which `U` and `C` are essentially `κ`-small). Is it meant to be read with the standing "essentially small" of Part Straightening §4.3.13? I did not check that section's hypotheses.
- §1.3.4 keeps Kerodon's "locally `κ⁺`-small" (Prop. 7.1.2.15); I confirmed the wording at the locator and the Check, not the cardinal arithmetic of (3) ⇒ (1).

## Verified sound

**Principles.** No route-specific shortcut, no sorry'd data or `set_option` (a design has no Lean file), no algorithm, no gap token or "must provide" line (the plan's `gaps` list is empty, and no supplier addition is made). Suppliers are Mathlib, Tau Ceti, ModelCategoryTheory Part ModelCategories (main), three new-folder Parts of pull request #5273, Part KanQuillen (a new folder of pull request #5440) and AdjointFunctorsAndLocalizations (merge order, #5464). The dependency check printed:

    candidate: LimitsColimitsAndKanExtensions is not in the merge order yet; checked as if placed after AdjointFunctorsAndLocalizations (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 163 edges, 0 problem(s)

**Sources: the sample.** For the fifteen sampled sections I read the statement at every Proposition, Corollary, Theorem, Lemma and Definition locator (96 statements) in the Kerodon PDF of 25 June 2026: 7.1.1.14–18 (§1.2); 7.1.5.13–22 (§3.1); 7.1.6.1–20 (§3.2); 7.1.7.1–18 (§3.3); 7.1.9.1–10 (§4.2); 7.2.2.1–14 (§5.2); 7.3.1.14–18 (§6.1); 7.3.2.1–14 (§6.2); 7.3.6.1–15 (§6.6); 7.3.8.1–26 (§7.1); 7.4.5.1–23 and 7.4.6.1–3 (§9.2); Rem. 7.5.3.15 and 7.5.6.16 (§10.3); 7.6.4.22–25 (§11.3); 7.6.5.11, 12, 16 (§11.4); 7.7.2.5–34 (§12.2). Each supports the README's statement with its hypotheses, apart from R01, R03 and R05 above (R04 is outside the sample and was read at its locator). In addition every one of the 569 distinct tagged locators of the README was matched mechanically against the text: kind, number and four-character tag agree, with no exception. HTT: all 17 locators carry the stated number and printed page (Def. 1.2.13.4 p. 47; Cor. 3.3.3.2 p. 216; Cor. 3.3.4.3 p. 219; Cor. 3.3.4.6 p. 221; Prop. 4.1.1.8 p. 226; Thm 4.1.3.1 p. 236; Thm 4.2.4.1 and Lemma 4.2.4.3 p. 257; Def. 4.3.2.2 p. 271; Prop. 4.3.2.8 p. 277; Lemma 4.3.2.13 p. 282; Prop. 4.3.2.15 and 4.3.2.17 p. 284; Prop. 4.3.3.7 p. 288; Cor. 5.1.2.3 p. 319; Prop. 5.2.3.5 p. 349; Lemma 6.1.3.14 p. 550). Cisinski–Nguyen: Prop. 7.2, Cor. 7.3, Cor. 7.4, Rem. 7.5, 8.15, Rem. 8.14 and Thm 8.16 exist under those numbers; I read Prop. 7.2, Cor. 7.4, Rem. 8.14, 8.15 and Thm 8.16, which say what §13.1.1, §13.1.3 and §13.4.1 attribute to them (8.15 defines `coCart` inside the slice; Thm 8.16 is the equivalence with `Fun(A, Cat)`). The author flagged no locator as unverified. All four cited works are in the manifest.

**Adversarial table** (sampled targets, headlines, and every target a finding touches).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1.2 (a), orientation | `C = Δ[1]`, `K = Δ[0]`, `u = 0` | `C ×⃗_C {0}` has the one object `(0, id)`; `{0} ×⃗_C C` has final object over `1` | holds | none |
| §1.1.5 (c) | `C₁ = ∅` | product empty, `Fun(K, ∅) = ∅` for `K ≠ ∅`; for `K = ∅` no final object | holds, Check true | none |
| §1.1.6 | `n = −2`, `n = −1`; (b) `n = 0` | `(∂Δ[0])◁ = Δ[0] = Λ[1, 0]`; `M → M × M` an equivalence iff `M` empty or contractible; `□¹ = Δ[1]`, `f` a limit cone over `{Y}` iff invertible | holds | none |
| §1.2.2 | `K = ∅`; `C = Δ[1]` | `Fun(∅, C) = Δ[0]`; adjoints of `Δ[1] → Δ[0]` are `1` (right), `0` (left) | holds | none |
| §1.3.2 Checks | `K = Δ[1]`, `C = D = Δ[0]` in `QC`; `K = ∂Δ[2]` in `𝒮` | `Z^≃ → Fun(Δ[1], Z^≃)` an equivalence, so copower `Δ[0] ≠ Δ[1]`; constant map to a point not a weak equivalence from a circle | holds | none |
| §2.2.1 Check | ceiling `ℝ → ℤ` | `sup ⌈−1/n⌉ = 0 = ⌈0⌉`; `inf ⌈1/n⌉ = 1 ≠ 0` | holds | none |
| §2.2.4 Check | poset `{a, b < d < t}` | join of `a, b` is `d`, in `{a, b, t}` it is `t` | holds | none |
| §3.1.5 (c), (e) | `Δ[0] ⊔ Δ[0] → Δ[1]`; `{x<y, z<w, x<w, y<w} → [1]` | `Hom(a, b) = ∅` vs a point; transport of `x` is `w`, not initial in `{z < w}`, and no `x → z` | holds | none |
| §3.2.3 (c) | hypothesis read at 06MC | "cocartesian fibration", as stated | holds | none |
| §3.3.1 | `U = id_{Δ[1]}`; `U : Δ[1] → Δ[0]`; `K` weakly contractible | `0 → 1` cocartesian in the first, not invertible in the second; `K → K▷` left cofinal iff `K ×_{K▷} (K▷)_{/x}` contractible for all `x`, i.e. `K` and `K_{/x}` | holds | none |
| §3.3.4 | cartesian `E → Δ[1]` with `g : E₁ → E₀` | `Hom_E(x̄, z) = Hom_{E₀}(x̄, g z) = lim Hom_{E₀}(q_k, g z)` | holds | none |
| §4.3.2 Check | same poset over `[1]` | sections `{(x, w) < (y, w)}`; initial section restricts to `w ≠ z` | holds | none |
| §5.2.2 Check | `{1} → Δ[1]`, `{0} → Δ[1]` | degeneracy `Δ[2] → Δ[1]` (`0, 1, 1`) is a colimit cone; its restriction `0 → 1` is not | holds | none |
| §5.2.4, third sentence | `C = Λ[2, 2]`, `D = N{a<c, b<c}`, `E = Δ[0]` | `C` has final vertex `2`; cospan `a → c ← b` has no limit | fails | R01 |
| §5.3.1 | `{1} → Δ[1]`, `{0} → Δ[1]`; `SSet.IsFinal` unfolded | `{0} ×_{Δ[1]} Δ[1]_{1/} = ∅`; library definition is weak contractibility of `comma f y = K ×_L L_{y/}` | holds | C05 |
| §5.3.2 | `n ↦ 2n`; `{0} → ℕ`; `{0} → [1]` | `{s : t ≤ 2s}` nonempty; empty at `t = 1` | holds | none |
| §5.3.3 | right adjoint `G`, object `X` | `D ×_C C_{X/}` has initial object the unit; `{1} → Δ[1]` is right adjoint to the projection | holds | none |
| §5.3.4 | cocartesian `X → Δ[1]`, `s = 1` | `X₁ ×_X X_{x/}` has initial object `x → f(x)` | holds | none |
| §6.1.1 Check | `δ : {0} → Δ[1]` | `K_{1/} = ∅`, `K_{/1}` a point | holds | none |
| §6.3.3 (b) | types of `G`, `H` in Kerodon's diagram (7.18) | `G : D′ → D`; cartesian morphisms of `D` go to `E` along `H` | hypothesis misplaced | R04 |
| §6.5.2 Check | `δ : {0} → Δ[1]` | `K_{/0}`, `K_{/1}`, `K_{0/}` points; `K_{1/} = ∅` | holds | none |
| §6.6.3 Check | `D = Δ[0] ⊔ Δ[0]` | `Fun(Δ[1], D) = D`, `ev₀` an isomorphism, right adjoint exists | Check false | R02 |
| §6.6.5 | `C = K◁`, `C₀ = K` (dual form) | recovers the trivial Kan fibration of §3.2.4 | holds | C03 |
| §7.1.1 and §7.1.4 | Needs lines | 7.1.1 → 7.1.4 → 7.1.1 | cycle | R03 |
| §7.1.2 Check | pushout `Δ[0] ⊔_{∂Δ[1]} Δ[0]` in `𝒮` | a circle, not `0`-truncated | holds | none |
| §7.1.3 route | `C = Δ[0]`, `B` contractible with two vertices | `B_{/b}` has two vertices, `C_{/V(b)}` one | sentence false | R05 |
| §7.1.4 Check | `C = N([2])`, `C₀ = {0}`, `C₁ = {0, 1}` | `C₁ ×_C C_{/2} = Δ[1]` with final object `1 → 2`; both sides say `F(0→1)`, `F(1→2)` invertible | holds | none |
| §8.1.3, §8.3.1 Checks | `C = ∂Δ[1]`; cospan and span at a point | sections `X × Y`; limit `Ω(X, x)`; colimit of `Δ[0] ← ∂Δ[1] → Δ[0]` a circle | holds | none |
| §9.1.2 Check | cospan `Δ[0] → D ← Δ[0]` | `{x} ×^h_D {y}`, the isomorphisms `x ≅ y` | holds | none |
| §9.1.4 Check | `{x<y<z} → [1]` | unique cartesian section `(y, z)`; value at the initial vertex `1` of `Δ[1]ᵒᵖ` is `{z}` | holds | none |
| §9.2.1 Checks | constant diagram on `Δ[1]`; `Δ[0] ← ∂Δ[1] → Δ[1]` | localization of `Δ[1]` at its edge is `Δ[0]`; pushout has homotopy category the monoid `ℕ` | holds | none |
| §10.3.1 Check | discrete `𝒞`; span `Δ[0] ← ∂Δ[1] → Δ[0]` | coproduct; `J/∂J ≃ Bℤ` for Joyal, a circle for Kan–Quillen | holds | none |
| §11.3.1, Example | `f₀ = f₁ = id_X` in `𝒮` | `X ×_{X × X} X = Fun(∂Δ[2], X)` up to equivalence | holds | none |
| §11.5.1 Check | finite sets | product of countably many 2-element sets has `2^{ℵ₀}` points | holds | none |
| §12.2.3 Check | `C` a Kan complex; `C = ∂Δ[1]`, `K = ∅` | `ev₁` a trivial Kan fibration, section categories contractible; `0` not initial | holds | none |
| §12.4.3 Check | `G = ℤ/2`, trivial and free actions | in sets `{a, b} ≠ ∗ ×_∗ ∗`; in `𝒮` the fiber of `Δ[0] → B(ℤ/2)` is `ℤ/2` | holds | none |
| §12.4.4 Check | `Δ[1] ⊔_{Δ[0]} Δ[1] = Δ[2]` pulled back along `0 → 2` | pieces `{0}`, `{2}`, `∅`; their pushout is discrete, the pullback is `Δ[1]` | holds | none |
| §13.1.1 Check | diagonal `Δ[1] → Δ[1] × Δ[1]` | image `(0,0) → (1,1)` not of the form `(j, 0) → (j, 1)` | holds | none |
| §13.2.2 Check | `u : Δ[1] → Δ[0]`, `E = A = Δ[1]` | left adjoint gives the localization, `Δ[0]` | holds | none |
| §13.3.2 Check | `f(1) = Δ[0]`, `f(0) = Δ[1]`, transport picks `0` | `{a<b, a<c} → [1]`, lift at `c` starts at `a`; without `σ` it starts at the final vertex | holds | none |

**Library names at the pins.** All 62 backticked Mathlib and Tau Ceti names were opened or located: for instance `SSet.IsFinal` and `SSet.isFinal_iff` (Tau Ceti, Quasicategory/Final.lean), `SSet.comma` and `SSet.comma.cone` (SimplicialSet/Comma.lean), `SSet.comma.pointwiseCone` and `SSet.comma.isLimit_pointwiseCone_iff_of_not_nonempty` (Quasicategory/RightKanExtension/Comma.lean), `SSet.slice.IsLimit.isEquivalence` (Quasicategory/Limit/Basic.lean), `SSet.HasLimitsOfSize.of_iso` (Quasicategory/HasLimits.lean), `SSet.IsPullbackSquare` (Quasicategory/Stable.lean, a limit of `square.cospan σ` with cone `square.cone σ`), `SSet.coCartesianSections` (Quasicategory/CoCartesian/Sections.lean), `SSet.exists_isLocalization` (Quasicategory/Localization/Existence.lean), `SSet.spaces` (Quasicategory/Spaces/Basic.lean, in `SSet.{u+1}`), `CategoryTheory.Functor.isFinal_nerveMap_iff` (Quasicategory/Final/Nerve.lean); Mathlib `SSet.QCat.bicategory`, `SSet.uliftFunctor`, `SSet.sd`, `CategoryTheory.Abelian.DoldKan.equivalence`, `CategoryTheory.Functor.lan`. None is missing. Tau Ceti has the carriers and the unfolding lemmas only: it proves none of the headline statements (no limit theorem for cocartesian sections, no `HasLimitsOfSize` for `SSet.spaces` or `SSet.catInfty`, no Theorem A beyond terminal vertices and nerves), so nothing here restates a library theorem.

**Suppliers.** All 209 entries of the supplier contracts for InfinityCategoryFoundations, CartesianFibrations, Straightening (at the head of pull request #5273) and AdjointFunctorsAndLocalizations (#5464) exist under their labels, and I read the opening of each against the title the contract gives. ModelCategoryTheory Part ModelCategories §3.1.1, §3.1.4, §6.1.2, §6.1.4 exist on main; Part KanQuillen §1.2.1, §1.2.2, §2.3.1, §2.3.3, §3.5.2, §3.5.3 exist at the head of #5440. Citations I read in full for what is used:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.2.3, §10.3.1 | ModelCategoryTheory, Part ModelCategories §3.1.1 | yes (main) | yes: homotopy colimit cocones in a category with weak equivalences | |
| §10.3.1 | Part ModelCategories §3.1.4 | yes (main) | yes: criterion through a cofibrant replacement when `colim ⊣ const` is Quillen | |
| §10.2.3, §10.3.1 | Part ModelCategories §6.1.2, §6.1.4 | yes (main) | yes, for an accessible model category | Joyal covered: InfinityCategoryFoundations §7.6.1 states it combinatorial |
| §10.2.3, §10.3.1 | InfinityCategoryFoundations §7.6.1 | yes (#5273) | yes: the Joyal structure, combinatorial and left proper | |
| §12.4.1 | ModelCategoryTheory, Part KanQuillen §2.3.1, §2.3.3 | yes (#5440) | yes: right properness; fiberwise criterion for Kan fibrations | new folder of an open pull request |
| §5.3.1 | InfinityCategoryFoundations §9.3.1, §9.3.4, §9.6, §10.3.9 | yes (#5273) | yes by title; weak contractibility comparison is §1.2.6, not listed | C05 |
| §1.2.2, §6.6.3 | AdjointFunctorsAndLocalizations §2.1.2, §6.1.1, §6.1.2 | yes (#5464) | yes by title: adjoints, local existence, morphism-space form of units | |
| §13.1.1–§13.1.3 | Straightening §6.4.6, §6.5.3, §6.7.2, §6.7.4, §6.9.3 | yes (#5273) | yes by title: morphism classifier, comparison map, morphism spaces, directed univalence, `Ψ` and `Φ` | not read in full |
| all other Needs items | the four Parts above | yes (209 of 209) | title read, statement not | |

**Duplication and ownership.** Mathlib has no limits of quasicategories; the README says so and uses Mathlib only in Checks. The roadmap on main closest in vocabulary, ModelCategoryTheory, is a supplier. EnhancedDerivedSheaves (main) states in §E0.4 Theorem A for `SSet.IsFinal` with the colimit characterization, in §E0.7 limits as cocartesian sections, and in §E3.1 the trivial Kan fibration of relative left Kan extensions (HTT, Prop. 4.3.2.15); GeneralizedCohomology §2.11 (main) has the paragraphs "Marked fibrations and Kan extensions" and "Coherent model diagrams and stable enhancements". The README names each of these, leaves ownership of those forms with the roadmaps on main, consumes none of them, and keeps its sections as declared variants; C03 asks for two of the clauses to say what differs. The second family of pull request #2270 has a roadmap LimitsAndKanExtensions on the same subject, built on that family's own Parts (fat joins, simplicial model categories, HTT's order); the README says it owns the results the two state in common, and which family merges is for the humans (below). No id this README cites is dropped by an open pull request, and no other open pull request changes this roadmap.

Overlap check: read LimitsAndKanExtensions (#2270: scope and layer headings), InfinityCategoryFoundations, CartesianFibrations, Straightening and the family index (#5273), AdjointFunctorsAndLocalizations (#5464), EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1, GeneralizedCohomology §2.11 and ModelCategoryTheory (main); Theorem A for `SSet.IsFinal`, limits as cocartesian sections and the relative Kan extension fibration in the forms of §E0.4, §E0.7, §E3.1: EnhancedDerivedSheaves, with §5.3.1, §9.1.2, §6.6.5 here as declared variants; Kerodon's cofinal maps against final maps, Kan extensions in relative exponentials, colimits of strict diagrams in `QC`, squares of `𝒮`: this roadmap, assigned by the scopes of InfinityCategoryFoundations, CartesianFibrations and Straightening; the subject as a whole against #2270's LimitsAndKanExtensions: this roadmap by its own Scope paragraph, the other family still stating it (for the human reviewers); final and initial maps and their closure properties: InfinityCategoryFoundations §9.3–§9.5, cited in §5.1.1 and not restated.

**Completeness.** 147 labels in 44 sections and 13 layers; every label has a locator or the stated "proved here from its Needs" and a Needs line; every layer ends with Examples and Dependencies. A mechanical pass over the Needs lines found two cycles (R03, C01) and otherwise only forward references that are listed and create none (§1.1.6 → §1.3.1 for the power form, §4.1.1 → §4.1.2, §4.1.3, §7.3.1 → §7.3.2, §8.2.1 → §8.2.3, §9.2.1 → §9.2.2, §9.2.3, §12.3.4 → §12.4.3, §13.2.1, §13.2.2 → §13.4.1). Every Check was evaluated; all are true and discriminating except the one of R02 and the reason of C02. No machine path, pull-request number or TeX delimiter in the README, the plan or the manifest. This lane does not elaborate, and a design has no `Suggested.lean`; the one-tactic probe does not apply.

**Headlines.** The README lists nineteen (§1.1.2, §2.2.1, §4.1.1, §5.2.2, §5.3.1, §6.6.3, §6.6.5, §8.1.3, §8.3.1, §9.1.2, §9.2.1, §10.1.2, §10.1.4, §10.2.1, §10.2.2, §11.2.1, §12.4.3, §13.1.3, §13.4.1); each is a stated target with hypotheses, and none is touched by a finding except through the routes of Layer 7 (R03).

Downstream use: the Kan extension adjunction §6.6.3 (for the planned Yoneda Part), 6 clauses: ∞-categories `C`, `D` → Mathlib `SSet.Quasicategory`; `Fun` and restriction `δ^*` → Mathlib `ihom`; "every `F₀` has a left Kan extension" → §6.1.1 through Tau Ceti `SSet.comma` and opposites; "`D` admits `K_{/C}`-indexed colimits" → §1.2.1, §6.5.2; left adjoint → AdjointFunctorsAndLocalizations §2.1.2; unit exhibits the extension → §6.6.2.

Downstream use: `SSet.IsFinal F` ⇔ `F` final for `D` an ∞-category, §5.3.1 (assigned by InfinityCategoryFoundations' scope), 4 clauses: `SSet.IsFinal` → Tau Ceti; final maps → InfinityCategoryFoundations §9.3.1; weak contractibility in Kerodon's sense → Tau Ceti `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence` (C05: not in the Needs line); the slices `D_{X/}` → Tau Ceti `SSet.comma`.

Downstream use: homotopy pullback squares of Kan complexes are the pullback squares of `𝒮`, §11.2.1, 4 clauses: homotopy pullback square → InfinityCategoryFoundations §2.1; the induced square in `𝒮` → `N^hc` and Tau Ceti `SSet.spaces` through Straightening §3.0.1; `SSet.IsPullbackSquare` → Tau Ceti; the comparison → §10.1.4.

**Copyright, licences and scope.** Wording: the statements are paraphrases in the family's notation; lists of equivalent conditions follow the source condition by condition, which the mathematics forces. Over the whole README against Kerodon there are 7 shared runs of 70 letters or more; the longest (90 letters, about 14 words) is the first two conditions of §1.3.4 against Prop. 7.1.2.15, the others are hypothesis lists of §1.2.1, §1.3.3, §6.6.1, §6.6.2, §7.2.1 and §11.3.1. Against HTT and Cisinski–Nguyen there is none of 60 letters.

Arrangement. Kerodon carries 569 of about 593 distinct locators (HTT 17, Cisinski–Nguyen 7). Chapter 7 against the sections, by number: 1.1 ↔ 7.1.1 and 7.1.3; 1.2 ↔ the end of 7.1.1; 1.3 ↔ 7.1.2; Layer 2 ↔ 7.1.4; 3.1–3.3 ↔ 7.1.5–7.1.7; 4.1–4.3 ↔ 7.1.8–7.1.10; 5.1–5.3 ↔ 7.2.1–7.2.3; 6.1–6.6 ↔ 7.3.1–7.3.6; 7.1 ↔ 7.3.8; 7.2 ↔ 7.3.7; 7.3 ↔ 7.3.9; 8.1–8.3 ↔ 7.4.1–7.4.3 with Ex. 6.2.2.24; 9.1 ↔ 7.4.4 with 8.6.8.13 and 8.6.8.16; 9.2 ↔ 7.4.5 and 7.4.6; 10.1 ↔ 7.5.1–7.5.5; 10.2 ↔ 7.5.7, 7.5.8, 7.5.6; 10.3 the README's own; 11.1–11.5 ↔ 7.6.1, 7.6.2 with 7.6.3, 7.6.4, 7.6.5, 7.6.6; 12.1 ↔ 7.7.1; 12.2 ↔ 7.7.2; 12.3 ↔ 7.7.3, 7.7.4, 7.7.5, 7.7.7; 12.4 ↔ 7.7.6 and 7.7.0; Layer 13 ↔ nothing in Kerodon. The map is not one to one: seven sections of the source against thirteen layers, 7.1.1 split, 7.1.3 moved before 7.1.2, 7.3.7 moved behind 7.3.8, six merges, most of §7.2.1 left to InfinityCategoryFoundations, §10.3 and Layer 13 added. Where the order agrees it is forced: §2.1.1 needs §1.1.2; §3.3.2 needs §2.2.2; §4.1.2 needs §3.3.1; §5.2.2 needs §3.2.1; §6.1.2 needs §5.1.1 and §6.4.2 needs §4.1.2; §7.1.1 needs §6.3.1; §8.3.1 needs §7.1.7; §9.1.1 needs §8.1.4; §10.1.2 needs §8.1.3 and §9.1.2; §11.2.1 needs §10.1.4; §12.1.1 needs §11.2.2; §13.4.1 needs §9.1.2. Only Layers 4 and 5 could be exchanged (no Needs line of Layer 5 cites Layer 4). I raise no finding; the facts are below for the humans. Reuse: no table, figure or list of exercises is taken over; the Checks are the README's own instances.

Source independence: 96 statements of the sampled sections compared with Kerodon at their locators, 17 with HTT and 5 with Cisinski–Nguyen, and the whole README mechanically with all three; none copied (7 shared runs of 70 letters or more, the longest about 14 words, each a list of hypotheses); largest share Kerodon, 569 of about 593 distinct locators; contents compared with Kerodon chapter 7: parallel to its subsections in most sections, not one to one (pairs above), coinciding order forced by the Needs lines named above.

Research link: The roadmap states the limit, cofinality and Kan-extension theory of Lurie (Higher Topos Theory, 2009, chapter 4; Kerodon, chapter 7) and the internal form of straightening of Cisinski and Nguyen (2022, Thm 8.16); the README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

## Not verifiable

- The statements of Kerodon outside the fifteen sampled sections were matched by kind, number and tag only (and R04 read in full); their hypotheses were compared with the README where the adversarial pass needed them, not systematically.
- The supplier sections of InfinityCategoryFoundations, CartesianFibrations, Straightening and AdjointFunctorsAndLocalizations were checked for existence and title (209 of 209) and read in full only where the table above says so: their hypotheses at each of the roughly 300 uses were not compared one by one.
- Cisinski, *Higher Categories and Homotopical Algebra*, is cited only as consulted; no locator of it is used and none was checked.
- Elaboration: not available in this lane, and a design has no Lean file.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Kerodon at Cor. 7.2.2.14 (tag 039B), printed page 1513: the source says the indexing ∞-category has a final object and concludes that a `U`-limit extension exists; it should be an initial object, as its proof (a left cofinal inclusion of the object) uses; affects a stated result.
- **Misprint** in Kerodon at Prop. 7.3.3.21 (2) (tag 02ZG), printed pages 1542–1543: the source says the base-change functor `G` carries `U`-cartesian morphisms of `D` to `V`-cartesian morphisms of `E`; it should be the horizontal functor `H : D → E`, as in Prop. 7.1.7.18; affects a stated result.

## For the human reviewers

- **Scope.** The accepted target fixes the scope as Kerodon chapter 7 "in full"; 30 of the README's 44 sections correspond to one subsection of that chapter each, in an order the Needs lines force (pairs under "Copyright, licences and scope").
- **Scope.** Pull request #2270 plans the same subject as LimitsAndKanExtensions on another family's foundations; this README claims the results stated in common (Scope and ownership, last paragraph). Which family merges is undecided.
- **Scope.** Headlines §5.3.1 and §6.6.5 coincide mathematically with EnhancedDerivedSheaves §E0.4 and §E3.1 on main; the README keeps them as declared variants and consumes neither.
- **Licence.** The source with 569 of 593 locators, Kerodon, is an online text of its author, cited from the author's site by the PDF of 25 June 2026; it is not a refereed publication. HTT (2009) is cited beside it at 17 places.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e86c0973500f5200505044fe4f358969f54604b4", "job": "REV-DESIGN-LimitsColimitsAndKanExtensions", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
