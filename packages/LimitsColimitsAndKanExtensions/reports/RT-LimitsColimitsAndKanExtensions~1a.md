<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31824#issuecomment-7649420909 -->
Red team round 1 pass a (claude) of 932598d

Verdict: accepted

**Source independence:** 34 passages compared with 3 sources (Kerodon 26, Higher Topos Theory 4, Cisinski–Nguyen 4), none copied, the longest shared run about 24 words in one condition of a theorem (N03); largest share Kerodon, 579 of about 603 locators; contents compared with Kerodon chapter 7: layers not one to one (13 against 7 sections) and their order forced by the Needs lines named above; sections parallel to its subsections, 29 of 44 one to one and in order, referred to the human reviewers.

**Research link:** The headline targets are the limit, cofinality and Kan extension theory of Lurie (*Higher Topos Theory*, 2009, chapters 3–6; Kerodon, chapter 7), prerequisites of the family's planned Yoneda and presentability Parts, and Layer 13 is the straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16). Rests on the README's "Downstream consumers" and its sources.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and four format notes, none blocking. No statement of the README or of
`Suggested.lean` was refuted by the instances below, every cited supplier section exists at the supplier's current
head, and every Kerodon number carries the tag and the kind the source gives it. Two matters are for the human
reviewers and are not findings: the README's sections run parallel to the subsections of Kerodon chapter 7, and a
second family of roadmaps plans the same subject.

## C01 — The family index and the four sibling Parts call this roadmap "Part LimitsAndKanExtensions", a name this README gives only to another roadmap

A reader who follows a sibling's pointer does not arrive here. InfinityCategoryFoundations §9.3.1 says that the
agreement of Kerodon's cofinal maps with final maps is "planned for Part LimitsAndKanExtensions of the family";
CartesianFibrations (Scope and ownership) hands Kerodon §7.3.7 and the localization of `holim→` "to Part
LimitsAndKanExtensions"; Straightening and AdjointFunctorsAndLocalizations (its boundary paragraph on later Parts)
say the same, and the index of the InfinityCategoryTheory family lists "5. LimitsAndKanExtensions (planned; Kerodon,
chapter 7)". None of them contains the string `LimitsColimitsAndKanExtensions`. In this README the name
LimitsAndKanExtensions occurs only for the roadmap of the HTT-based family ("Scope and ownership", the paragraph
beginning "This roadmap owns limits", and its last paragraph), which is described as "a different text". So the one
roadmap that bears the name the siblings use is the one the README says it is not.

The smallest repair is one sentence in "Scope and ownership", after "It is the InfinityCategoryTheory family's Part
on limits and Kan extensions": that the family index and Parts InfinityCategoryFoundations, CartesianFibrations,
Straightening and AdjointFunctorsAndLocalizations refer to this roadmap as Part LimitsAndKanExtensions.

## C02 — `Cart(𝒞)` of §13.3.2 is defined without the closure under isomorphism that §13.1.1 builds into `coCart(𝒜)`, so the route's functor does not land in it

§13.3.2 defines `Cart(𝒞)` as "the subcategory of `H_𝒞` on the cartesian fibrations and the functors preserving
cartesian edges", and its route says that passing to opposites "is an equivalence `coCart(𝒞ᵒᵖ) ≃ Cart(𝒞)` (the
restriction of `σ` on slices)". But `coCart(𝒞ᵒᵖ)` is, by §13.1.1, the subcategory on the pairs *isomorphic in `H`*
to a cocartesian fibration, and the third Check of §13.1.1 exhibits such a pair that is not a fibration: for `A = J`,
`(Δ[0], {0} → J)`. Its opposite `(Δ[0], {0} → J)` over `Jᵒᵖ ≅ J` is not a cartesian fibration either (the edge
`1 → 0` has no lift ending at `0`), so it is not an object of `Cart(𝒥)` as written, and the restriction of `σ` does
not map `coCart(𝒥ᵒᵖ)` into it. The same closure is what the base-change functor of §13.2.1 uses ("it takes values in
`coCart(𝒜)`, which is replete"), and §13.3.2 claims naturality "as in §13.2.1". The stated equivalences
`Fun(Cᵒᵖ, 𝒬) ≃ Cart(𝒞)` remain true for either reading, since the functor `f ↦ (Φ_{Cᵒᵖ}(σ ∘ f))ᵒᵖ` takes values in
honest cartesian fibrations; only the definition and the route sentence disagree.

Repair: define `Cart(𝒞)` as §13.1.1 defines `coCart(𝒜)`: objects the pairs isomorphic in `H_𝒞` to a pair whose
functor is a cartesian fibration, morphisms the edges whose underlying functor preserves cartesian edges after such
replacements. Tested on the instance above: `(Δ[0], {0} → J)` is then an object, being isomorphic to `(J, id)`.

## C03 — "Exponential cofinality" is used in four sections and the place that defines it is cited nowhere

§8.1.3, §8.3.5, §9.1.2 and §12.3.4 state hypotheses in terms of the exponential cofinality of a cardinal. The notion
is not Mathlib's; it is defined in InfinityCategoryFoundations §14.0.3 (with its characterization by products in
§14.0.4), and the README's Needs lines and its supplier contracts cite only §14.1–§14.4 of that Part, so an
implementer of §8.1.3 has no pointer to the definition the hypothesis rests on. Add InfinityCategoryFoundations
§14.0.3 to the Needs lines of §8.1.3, §8.3.5, §9.1.2 and §12.3.4 and a row for it in the contracts.

## N01 — Bare section signs that are another Part's sections

The Conventions say that `§L.S.K` is a label of this roadmap and that other Parts are cited with their name. In the
route of §5.1.1 ("by §9.3.2"), of §5.1.2 ("(e) by §9.3.6 (b)"), of §5.3.5 ("§9.5.5"), of §13.3.2 ("along §6.9.3") and
of §13.4.2 ("of §3.0.1") a bare sign names a section of InfinityCategoryFoundations or Straightening; this roadmap
has no §9.3.6, §9.5.5, §6.9.3 or §3.0.1. Write the Part's name before each (the list inside the statement of §5.1.1
announces its convention and can stay).

## N02 — "now" in the boundary with GeneralizedCohomology

In "Scope and ownership", the first item of the boundary with GeneralizedCohomology §2.11 reads "now Tau Ceti library
facts": the word narrates a change. "Tau Ceti library facts, cited by both" says the same timelessly.

## N03 — Condition (2) of §1.3.4 shares about two dozen consecutive words with the source

Conditions (2) and (3) of §1.3.4 stand clause for clause beside Kerodon, Prop. 7.1.2.15 (Kerodon line 54963 and the
six lines after it); the longest common run is about 24 words. It is a condition of a theorem and hard to write
otherwise, so this is a matter of wording only; it would read as the roadmap's own as, for instance, "(2) every object
is a power of itself by every nonempty simplicial set, through the constant map at its identity".

## N04 — §8.2.2 uses §8.1.3 in its route without listing it

The route of §8.2.2 identifies `π₀` of the morphism spaces "by precomposition with `α` and §8.1.3"; its Needs line
lists §8.2.1 and two sections of Straightening. §8.1.3 is reached through §8.2.1, so nothing is unowned; list it.

## Questions for the author

- §13.2.1 and §13.2.2 are marked "no locator". Naturality of straightening in the base, and the identification of
  the adjoints of base change with Kan extensions, are stated in the published literature in other models (I have in
  mind the appendix on straightening of Gepner–Haugseng–Nikolaus, *Lax colimits and free fibrations*, and HTT
  §3.2.1 for the strict form). I did not open either text for this pass, so this is a question, not a change: is
  there a locator that could stand beside "proved here"?
- §8.3.2 says that the proof of Kerodon, Cor. 7.4.3.8 does not use the regularity of `λ`. I read the statement and
  the opening of the proof (Kerodon line 61294 on), not the whole proof. The statement supports the README's
  reading on its face (for regular `λ` the phrase "`κ = cf(λ)`" would be idle); the route the README gives, through
  CartesianFibrations §7.5.8, needs no regularity.

## Record of the adversarial pass

Values were computed by hand from the definitions read at the pins (`SSet.slice.IsLimit`, `SSet.coslice.IsColimit`,
`SSet.HasLimitsOfSize` and its three companions, `SSet.IsPullbackSquare`, `SSet.comma`, `SSet.comma.coneMap`,
`SSet.slice.restrictionMap`, `SSet.fullEnhancedSubcategory`, `SSet.CategoricalFibration`, `SSet.mappingSpace.comp`,
`SSet.mappingSpace.map`, `SSet.IsFinal`, `CategoryTheory.Bicategory.IsLeftAdjoint`). No Lean was run; the elaborated
types of all 23 declarations were read and set beside the README statements, and none has lost a binder.

### Declarations of `Suggested.lean`

| declaration (section; context) | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| `constDiagram` (1.1.1; `K C : SSet.{u}`) | `K = ∅` | `Fun(∅, C) = Δ[0]`, the map is `C → Δ[0]` | the diagonal | none |
| `ExhibitsLimit` (1.1.1; `[Quasicategory C]`, `α` an edge const `Y` → `u`) | `K = ∅`; `C = Δ[1]`, `K = Δ[0]`, `u = 1`, `α = (0 → 1)` | `K = ∅`: target `Hom_{Δ[0]}` is a point, so the condition is "`Hom_C(X, Y)` contractible for all `X`", i.e. `Y` final. Second: at `X = 1`, `Hom(1, 0) = ∅ → Hom(1, 1) = pt` is not a weak equivalence | agrees with Kerodon Def. 7.1.1.1; independent of the chosen section in `mappingSpace.comp` (homotopic maps) | none |
| `exists_exhibitsLimit_iff_exists_isLimit` (1.1.2 (c)) | `K = ∅`, `C = Δ[1]`, `Y = 1` and `Y = 0`; `C = N(Fin 2)` | `Y = 1`: left true (`1` final), right true (slice of `∅` is `C`, `1` terminal). `Y = 0`: both false. `N(Fin 2)`: both false for both objects | true as typed; generality equals the README's | none |
| `preservesColimitsOfSize_of_adjunction`, `preservesLimitsOfSize_of_adjunction` (2.2.1; `C D : QCat.{max w u}`) | ceiling `ℝ → ℤ` left adjoint to the inclusion | `sup ⌈−1/n⌉ = 0 = ⌈0⌉` (preserved); `inf ⌈1/n⌉ = 1 ≠ 0 = ⌈0⌉` (a left adjoint does not preserve limits, so the two statements are not interchangeable); unit `𝟙 ⟶ F ≫ G` puts `F` on the left | true; direction of the adjunction is the README's | none |
| `IsRelLimitDiagram` (3.2.1; no instance hypotheses) | `E = Δ[0]`; `K = ∅`, `U = id_{Δ[1]}`, cone at `0` | `E = Δ[0]`: the map is `D_{/σ} → D_{/σ\|K}`, a trivial fibration iff `σ` is a limit cone (§1.1.4 (2)). Second: `Δ[1]_{/0} → Δ[1] ×_{Δ[1]} Δ[1]_{/0}` is an isomorphism, so every object is `id`-final, as §3.1.1 says for fully faithful `U` | Kerodon's notion when `U` is an inner fibration, which is how the docstring states it and how §6.6.5 uses it | none |
| `evalAt` (4.1.1) | `B = Δ[0]` | `Fun(Δ[0], C) ≅ C`, evaluation is that isomorphism | evaluation | none |
| `hasColimitsOfSize_ihom`, `hasLimitsOfSize_ihom` (4.1.1 (c); `[Quasicategory C]`, `B` arbitrary) | `B = ∅`; `B = Δ[1]`, `C = Δ[1]`, `∅`-indexed | `Fun(∅, C) = Δ[0]` has every limit and colimit. `Fun(Δ[1], Δ[1])` is the poset `{00 < 01 < 11}`, initial `00`, the levelwise initial object | true | none |
| `isColimit_iff_forall_isColimit_evalAt` (4.1.1 (b)) | `B = ∅` (hypothesis vacuous); `K = ∅`, `B = Δ[1]`, `C = Δ[1]` | `B = ∅`: `Fun = Δ[0]`, the coslice is `Δ[0]`, its vertex is initial, the right side is vacuously true. Second: `00` is the only initial object and the only vertex with both evaluations initial (`01`, `11` evaluate to `1` at `b = 1`) | true | none |
| `isLeftAdjoint_restriction` (6.6.3; `[Quasicategory C] [Quasicategory D]`, `K` arbitrary) | `δ : {0} → Δ[1]`, `D` with a final object; `D = Δ[0] ⊔ Δ[0]`; `D = N{y < z₁, y < z₂}` | `comma δ 0 = pt`, `comma δ 1 = ∅`, so the hypothesis is "`D` has a final object" and the adjoint is `X ↦ (X → ∗)`. Second: hypothesis false, conclusion true (`ev₀` is an isomorphism): sufficient, not necessary, as the Check of §6.6.3 says. Third: hypothesis false and no adjoint (`z₁, z₂ ≤ B` impossible) | true; the comma is `K ×_C C_{b/}`, the right Kan extension form | none |
| `relRightKanExtendedFunctors`, `restrictionToPullback`, `relRightKanExtendable` (6.6.5) | `P = False`; `P = True` | `P = False`: `C₀ = ∅`, the cone is `Δ[0] → D` at `F(b)`; the subcomplex is the functors with `U`-final values, `B` the `G : C → E` whose values lift to `U`-final objects. `P = True`: `comma(id, b) = C_{b/}` has the initial object `id_b`, every `F` qualifies, the pullback is `Fun(C, D)` | real bodies on pinned carriers; the full subcomplex on a predicate | none |
| `exists_trivialFibration_relRightKanExtendedFunctors` (6.6.5; `[Quasicategory C D E]`, `[CategoricalFibration U]`) | `P = True`; `P = False`, `E = Δ[0]`, `D = Δ[1]` | `P = True`: `h` is the identity of `Fun(C, D)`. Second: source = functors `C → Δ[1]` constant at `1` (a point), target = `Δ[0]` since `1` is final; a point over a point | true; `h` is unique because the inclusion of `B` is a monomorphism, so the existential carries no choice | none |
| `hasLimitsOfSize_spaces`, `hasColimitsOfSize_spaces` (8.1.3, 8.3.1) | universes; `∂Δ[1]`-, `Λ[2,2]`-, `∂Δ[2]`-indexed | `HasLimitsOfSize.{u, u+1}` asks for diagrams indexed by `uliftFunctor.{u+1}.obj K`, `K : SSet.{u}`, in `spaces.{u} : SSet.{u+1}`: small diagrams. Product `X × Y`; loop space `Ω(X, x)`, not the strict pullback; circle for the constant diagram on `∂Δ[2]` | true; transfers along the isomorphism of Straightening §3.0.1, which is covariant | none |
| `hasLimitsOfSize_catInfty`, `hasColimitsOfSize_catInfty` (9.1.2, 9.2.1) | cospan `Δ[0] → D ← Δ[0]`; constant diagram at `Δ[0]` on `Δ[1]` | limit: the Kan complex of isomorphisms `x ≅ y`, not `Hom_D(x, y)`; colimit: `Δ[0]`, the localization of `Δ[1]` at its edge | true | none |
| `IsColimitDiagram` (12.1.2) | `K = ∅` | `K▷ = Δ[0]`, the condition is "initial vertex of the coslice of `∅`", i.e. initial object | colimit diagram | none |
| `IsCartesianTransformation` (12.1.1) | one edge `e : x → y`; `e` degenerate | square `σ(i, j) = γ(i, e(j))`: cone point `σ(0,0) = G(x)` over `σ(1,0) = F(x) → σ(1,1) = F(y) ← σ(0,1) = G(y)`, as the docstring says. Degenerate `e`: a square with two identity sides, always a pullback | Kerodon Def. 7.7.1.1 | none |
| `atVertex` (12.1.1) | `i = 0, 1` | `x ↦ (i, x)` | source and target | none |
| `isColimitDiagram_iff_isCartesianTransformation_spaces` (12.4.3) | `K = ∅`; `K = B(ℤ/2)` with the free action on two points over the trivial action on a point; the same in sets | `K = ∅`: `F` initial (the empty space), `γ` an edge `G → ∅`; right side true (only degenerate edges), left side "`G` initial", true because every space over `∅` is empty. `B(ℤ/2)` in spaces: colimits `Δ[0]` and `B(ℤ/2)`, fiber of `Δ[0] → B(ℤ/2)` is `ℤ/2`, square a pullback, both sides true. In sets the same data give colimits `pt`, `pt` and a non-pullback square (2 points against 1): the statement is special to spaces, as the Check of §12.4.3 says | true as typed; equivalent to the README's criterion under the two hypotheses | none |

### README targets, conventions and Checks

Sampled rows; every bold target and Check was computed, and the rows left out showed no discrepancy.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, final/initial | `{1} → Δ[1]`, `{0} → Δ[1]` | `{1} ×_{Δ[1]} Δ[1]_{x/}` is a point for `x = 0, 1`; `{0} ×_{Δ[1]} Δ[1]_{1/} = ∅` | final/not final; agrees with `SSet.stdSimplex.isFinal_const_last`, `not_isFinal_const_zero` | none |
| §1.1.2, orientation Check | `C = Δ[1]`, `u = 0` | `C ×⃗_C {0} = {(0, id)}`; `{0} ×⃗_C C = Δ[1]` with final object over `1` | pins the orientation | none |
| §1.1.6 | `n = −2, −1` in (a); `n = 0, 1` in (b) | (a) `∂Δ[0] = ∅`, cone `Δ[0]`: final; `∂Δ[1]`: `X ≅ X × X`, subterminal. (b) `n = 0`: `□¹ = Δ[1]`, limit diagram iff `f` invertible (`(−2)`-truncated); `n = 1`: the square `X = X`, `f`, `f` is a pullback iff `f` is a monomorphism | indices agree with Kerodon Prop. 7.1.3.15 (read) | none |
| §1.3.2, §1.3.4 Checks | copower of `Δ[0]` by `Δ[1]` in `QC`; `B(ℤ/2)` | `Fun(Δ[1], Z^≃) ≃ Z^≃`, so the copower is `Δ[0]`, not `Δ[1]`; `Hom(X, X)` has 2 components, `Hom(X, X)^S` has `2^κ` | correct | none |
| §2.1.4 Check | `X = {a, b}` in `𝒮`, `K = ∅` and `K = ∂Δ[1]` | final object of `𝒮_{/X}` is `id_X`, image not final; `X ×_X X = X` (2 points) against `X × X` (4 points) | connectivity needed | none |
| §3.1.5 Checks | `Δ[0] ⊔ Δ[0] → Δ[1]`; poset `{x<y, z<w, x<w, y<w} → [1]` | `Hom(a, b) = ∅` against a point; cocartesian lifts `x → w`, `y → w`, transport `x, y ↦ w`, no morphism `x → z` | correct; reused consistently in §3.3.4 and §4.3.2 (sections `{(x, w) < (y, w)}`) | none |
| §5.2.4 with its correction of Kerodon Cor. 7.2.2.14 | `C = Λ[2, 2]` (final vertex, no initial one), `D = N{a < c, b < c}`, `E = Δ[0]` | the cospan `a → c ← b` has no limit: no common lower bound | the statement with "final" is false, with "initial" it is the left cofinal case; the README's reading is right | none |
| §5.3.1 handedness | `F` initial functor | left cofinal ↔ `C ×_D D_{/X}` contractible; right cofinal ↔ `C ×_D D_{X/}` contractible = `SSet.comma F X` | agrees with Kerodon Thm 7.2.3.1 (read) and `SSet.IsFinal` | none |
| §5.3.6 | `{0} → Δ[1]` over `Δ[1]` (cartesian); `{1} → Δ[1]` (cocartesian only) | fibers `pt → pt`, `∅ → pt`: not fiberwise cofinal, and `{0} → Δ[1]` is not right cofinal. `{1} → Δ[1]` is right cofinal with a non-cofinal fiber map, and is not a cartesian fibration | the hypothesis "cartesian" is the right one | none |
| §6.1.1, §6.5.2, §6.3.2 Checks | `δ : {0} → Δ[1]` | `K_{/0}, K_{/1}, K_{0/}` points, `K_{1/} = ∅`; left Kan extension has `F(1) ≅ X`, right one has `F(1)` final | consistent across the three sections | none |
| §9.1.4 Check | poset `{x < y < z} → [1]` | unique cartesian section `y → z`; limit `Δ[0]` = fiber over `1` = value at the initial vertex of `Δ[1]ᵒᵖ` | opposition needed | none |
| §10.3.1 route | `𝒞 = [1]`, `F` constant at `Δ[0]` | `F⁺(1) = holim→` over `[1]` = `Δ[1]`, not categorically equivalent to `Δ[0]` | the Joyal case needs another replacement, as written | none |
| §12.1.2, §12.2.1, §12.2.2, §12.2.3 Checks | `K = ∅` in `N(Set)`, `N(Set)ᵒᵖ`, `𝒮`, `∂Δ[1]` | `∅` universal initial; `∗` in `N(Set)ᵒᵖ` not (a map `∗ → C′`); `𝒮_{/∅} ≃ Δ[0]`, `𝒮_{/Δ[0]} ≃ 𝒮`; `id_∅` initial in `Set_{/∅}`, `id_∗` final in `Set_{/∗}`; in `∂Δ[1]` no initial vertex | correct and mutually consistent | none |
| §13.1.1, §13.1.3, §13.2.2, §13.3.2 Checks | `A = Δ[1]` diagonal; `A = J`; `E = A = Δ[1]`; `f(1) = Δ[0]`, `f(0) = Δ[1]` | `(0,0) → (1,1)` not cocartesian for the second projection; `{0} → J` has no lift of `0 → 1`; localization `Δ[0]`; posets `{a < b, a < c}` against `{b < a < c}` | correct; the second is the instance of C02 | C02 |
| Dependency lines | 148 labels, 401 internal and 454 supplier citations in Needs lines | 12 forward references, each listed in its Needs line; no cycle | sound | N04 |

## Supplier citations

Every cited section exists at the supplier's current head: InfinityCategoryFoundations, CartesianFibrations and
Straightening at the head of the open pull request of the InfinityCategoryTheory family, AdjointFunctorsAndLocalizations
at the head of its open pull request, ModelCategoryTheory, Part ModelCategories on main, Part KanQuillen at the head of
the open pull request that adds it. All 237 distinct sections were matched by id, and the title each carries there
was compared with the line the README's "Exact supplier contracts" gives it. In the table "yes" in the fourth column
means that I opened the section and read the statement against the use; "title" means the id and the title
match the contract line and the statement was not opened in this pass.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
|§1.1.1|InfinityCategoryFoundations §7.2|yes|title||
|§1.1.1|InfinityCategoryFoundations §7.3|yes|title||
|§1.1.1|InfinityCategoryFoundations §10.1|yes|title||
|§1.1.1|InfinityCategoryFoundations §10.4.6|yes|title||
|§1.1.1|InfinityCategoryFoundations §10.4.8|yes|title||
|§1.1.1|InfinityCategoryFoundations §12.1|yes|title||
|§1.1.2|InfinityCategoryFoundations §10.2.1|yes|title||
|§1.1.2|InfinityCategoryFoundations §10.3.1|yes|title||
|§1.1.2|InfinityCategoryFoundations §10.3.6|yes|title||
|§1.1.2|InfinityCategoryFoundations §10.3.9|yes|title||
|§1.1.2|InfinityCategoryFoundations §11.3.1|yes|title||
|§1.1.2|InfinityCategoryFoundations §11.3.6|yes|title||
|§1.1.3|InfinityCategoryFoundations §11.3.9|yes|title||
|§1.1.4|CartesianFibrations §2.2.6|yes|yes|statement read|
|§1.1.4|InfinityCategoryFoundations §5.6.4|yes|title||
|§1.1.4|InfinityCategoryFoundations §7.3|yes|title||
|§1.1.5|InfinityCategoryFoundations §7.2|yes|title||
|§1.1.5|InfinityCategoryFoundations §10.1|yes|title||
|§1.1.6|InfinityCategoryFoundations §11.2.1|yes|title||
|§1.1.6|InfinityCategoryFoundations §11.2.3|yes|title||
|§1.1.6|InfinityCategoryFoundations §11.2.7|yes|title||
|§1.1.6|InfinityCategoryFoundations §11.2.8|yes|title||
|§1.2.1|InfinityCategoryFoundations §6.1|yes|title||
|§1.2.1|InfinityCategoryFoundations §7.7|yes|title||
|§1.2.1|InfinityCategoryFoundations §10.3.3|yes|title||
|§1.2.1|InfinityCategoryFoundations §10.3.9|yes|title||
|§1.2.2|AdjointFunctorsAndLocalizations §2.1.2|yes|yes|statement read|
|§1.2.2|AdjointFunctorsAndLocalizations §2.2.2|yes|title||
|§1.2.2|AdjointFunctorsAndLocalizations §6.1.1|yes|yes|statement read|
|§1.2.2|AdjointFunctorsAndLocalizations §6.1.2|yes|title||
|§1.3.1|InfinityCategoryFoundations §10.4.1|yes|title||
|§1.3.1|InfinityCategoryFoundations §10.4.6|yes|title||
|§1.3.2|InfinityCategoryFoundations §1.1|yes|title||
|§1.3.2|InfinityCategoryFoundations §7.7|yes|title||
|§1.3.2|InfinityCategoryFoundations §10.5.2|yes|title||
|§1.3.2|InfinityCategoryFoundations §10.5.6|yes|title||
|§1.3.2|InfinityCategoryFoundations §10.5.7|yes|title||
|§1.3.2|Straightening §3.1.1|yes|title||
|§1.3.2|Straightening §3.1.2|yes|title||
|§1.3.2|Straightening §3.1.4|yes|title||
|§1.3.3|InfinityCategoryFoundations §14.1|yes|title||
|§1.3.3|InfinityCategoryFoundations §14.2|yes|title||
|§1.3.3|Straightening §3.1.6|yes|title||
|§1.3.4|InfinityCategoryFoundations §11.3.20|yes|title||
|§1.3.4|InfinityCategoryFoundations §14.3|yes|title||
|§1.3.5|InfinityCategoryFoundations §10.5.8|yes|yes|statement read|
|§2.1.2|InfinityCategoryFoundations §7.3|yes|title||
|§2.1.2|InfinityCategoryFoundations §7.7|yes|title||
|§2.1.2|InfinityCategoryFoundations §10.1.5|yes|title||
|§2.1.3|InfinityCategoryFoundations §12.1|yes|title||
|§2.1.4|InfinityCategoryFoundations §3.1|yes|title||
|§2.1.4|InfinityCategoryFoundations §5.6.6|yes|title||
|§2.1.4|InfinityCategoryFoundations §11.2.8|yes|title||
|§2.1.4|InfinityCategoryFoundations §11.2.10|yes|title||
|§2.1.4|InfinityCategoryFoundations §11.2.16|yes|yes|statement read|
|§2.1.4|InfinityCategoryFoundations §11.3.6|yes|title||
|§2.1.4|InfinityCategoryFoundations §11.3.16|yes|title||
|§2.1.4|InfinityCategoryFoundations §11.3.21|yes|title||
|§2.1.5|InfinityCategoryFoundations §12.1|yes|title||
|§2.2.1|AdjointFunctorsAndLocalizations §2.1.2|yes|yes|statement read|
|§2.2.1|AdjointFunctorsAndLocalizations §2.2.1|yes|yes|statement read|
|§2.2.1|AdjointFunctorsAndLocalizations §3.1.1|yes|yes|statement read|
|§2.2.1|AdjointFunctorsAndLocalizations §6.1.4|yes|yes|statement read|
|§2.2.1|InfinityCategoryFoundations §11.3.1|yes|title||
|§2.2.3|InfinityCategoryFoundations §5.6.4|yes|title||
|§2.2.3|InfinityCategoryFoundations §5.6.8|yes|yes|statement read|
|§2.2.4|AdjointFunctorsAndLocalizations §4.1.2|yes|title||
|§2.2.4|AdjointFunctorsAndLocalizations §4.1.4|yes|yes|statement read|
|§2.2.4|AdjointFunctorsAndLocalizations §4.2.4|yes|title||
|§2.2.4|InfinityCategoryFoundations §11.3.9|yes|title||
|§3.1.1|InfinityCategoryFoundations §10.1|yes|title||
|§3.1.1|InfinityCategoryFoundations §10.1.5|yes|title||
|§3.1.1|InfinityCategoryFoundations §12.1|yes|title||
|§3.1.2|InfinityCategoryFoundations §10.4.8|yes|title||
|§3.1.3|AdjointFunctorsAndLocalizations §4.1.2|yes|title||
|§3.1.3|AdjointFunctorsAndLocalizations §4.2.4|yes|title||
|§3.1.3|AdjointFunctorsAndLocalizations §9.1.2|yes|yes|statement read|
|§3.1.3|InfinityCategoryFoundations §7.1|yes|title||
|§3.1.3|InfinityCategoryFoundations §12.3.1|yes|title||
|§3.1.4|CartesianFibrations §2.2.6|yes|yes|statement read|
|§3.1.4|InfinityCategoryFoundations §5.6.4|yes|title||
|§3.1.4|InfinityCategoryFoundations §7.3|yes|title||
|§3.1.4|InfinityCategoryFoundations §10.4.2|yes|title||
|§3.1.5|CartesianFibrations §1.2.1|yes|title||
|§3.1.5|CartesianFibrations §1.3.1|yes|title||
|§3.1.5|CartesianFibrations §3.1|yes|title||
|§3.2.1|InfinityCategoryFoundations §5.5|yes|title||
|§3.2.1|InfinityCategoryFoundations §5.6.4|yes|title||
|§3.2.1|InfinityCategoryFoundations §7.3|yes|title||
|§3.2.3|CartesianFibrations §1.4|yes|title||
|§3.2.3|InfinityCategoryFoundations §10.1.1|yes|title||
|§3.2.4|InfinityCategoryFoundations §5.2|yes|title||
|§3.2.5|CartesianFibrations §2.2.6|yes|yes|statement read|
|§3.2.5|InfinityCategoryFoundations §2.1|yes|title||
|§3.2.5|InfinityCategoryFoundations §5.6.4|yes|title||
|§3.2.5|InfinityCategoryFoundations §10.1.11|yes|yes|statement read|
|§3.2.5|InfinityCategoryFoundations §10.4.3|yes|yes|statement read|
|§3.3.1|CartesianFibrations §1.1.1|yes|title||
|§3.3.1|CartesianFibrations §1.1.2|yes|title||
|§3.3.1|InfinityCategoryFoundations §5.6.8|yes|yes|statement read|
|§3.3.3|InfinityCategoryFoundations §8.2|yes|title||
|§3.3.4|CartesianFibrations §1.2.12|yes|title||
|§3.3.4|CartesianFibrations §2.1.1|yes|title||
|§3.3.4|CartesianFibrations §3.1|yes|title||
|§3.3.5|CartesianFibrations §1.3.1|yes|title||
|§3.3.5|CartesianFibrations §1.3.3|yes|title||
|§4.1.2|InfinityCategoryFoundations §5.5.1|yes|title||
|§4.1.2|InfinityCategoryFoundations §5.6.2|yes|title||
|§4.1.2|InfinityCategoryFoundations §6.1|yes|title||
|§4.1.4|InfinityCategoryFoundations §5.5.11|yes|title||
|§4.2.1|InfinityCategoryFoundations §10.3.1|yes|title||
|§4.2.1|InfinityCategoryFoundations §10.3.2|yes|title||
|§4.2.2|InfinityCategoryFoundations §8.2.1|yes|title||
|§4.2.2|InfinityCategoryFoundations §8.2.2|yes|title||
|§4.2.2|InfinityCategoryFoundations §8.2.4|yes|title||
|§4.2.2|InfinityCategoryFoundations §8.3.7|yes|yes|statement read|
|§4.3.2|CartesianFibrations §2.1.1|yes|title||
|§4.3.2|CartesianFibrations §3.1|yes|title||
|§5.1.1|InfinityCategoryFoundations §9.3.1|yes|yes|statement read|
|§5.1.1|InfinityCategoryFoundations §9.3.2|yes|yes|statement read|
|§5.1.1|InfinityCategoryFoundations §9.3.3|yes|yes|statement read|
|§5.1.1|InfinityCategoryFoundations §9.3.5|yes|yes|statement read|
|§5.1.1|InfinityCategoryFoundations §9.3.6|yes|yes|statement read|
|§5.1.1|InfinityCategoryFoundations §9.5.5|yes|yes|statement read|
|§5.1.1|InfinityCategoryFoundations §11.3.14|yes|yes|statement read|
|§5.1.2|InfinityCategoryFoundations §1.1|yes|title||
|§5.1.2|InfinityCategoryFoundations §5.3|yes|title||
|§5.1.2|InfinityCategoryFoundations §7.4|yes|title||
|§5.1.2|InfinityCategoryFoundations §8.2.23|yes|title||
|§5.1.2|InfinityCategoryFoundations §8.2.31|yes|yes|statement read|
|§5.1.2|InfinityCategoryFoundations §9.3.2|yes|yes|statement read|
|§5.1.2|InfinityCategoryFoundations §9.3.6|yes|yes|statement read|
|§5.1.2|InfinityCategoryFoundations §9.5.5|yes|yes|statement read|
|§5.1.3|AdjointFunctorsAndLocalizations §8.1.2|yes|title||
|§5.1.3|AdjointFunctorsAndLocalizations §8.1.3|yes|title||
|§5.1.3|AdjointFunctorsAndLocalizations §12.1.1|yes|title||
|§5.1.3|AdjointFunctorsAndLocalizations §13.2.4|yes|yes|statement read|
|§5.2.1|InfinityCategoryFoundations §8.2.23|yes|title||
|§5.2.1|InfinityCategoryFoundations §8.2.24|yes|title||
|§5.2.1|InfinityCategoryFoundations §9.3.4|yes|title||
|§5.2.1|InfinityCategoryFoundations §9.6|yes|title||
|§5.2.1|InfinityCategoryFoundations §10.2.2|yes|title||
|§5.2.1|InfinityCategoryFoundations §10.2.4|yes|title||
|§5.2.2|InfinityCategoryFoundations §8.2.25|yes|yes|statement read|
|§5.2.2|InfinityCategoryFoundations §10.3.3|yes|title||
|§5.2.3|InfinityCategoryFoundations §8.2.31|yes|yes|statement read|
|§5.2.4|CartesianFibrations §1.1.1|yes|title||
|§5.3.1|InfinityCategoryFoundations §9.3.4|yes|title||
|§5.3.1|InfinityCategoryFoundations §9.6|yes|title||
|§5.3.1|InfinityCategoryFoundations §10.3.9|yes|title||
|§5.3.3|AdjointFunctorsAndLocalizations §4.2.4|yes|title||
|§5.3.3|AdjointFunctorsAndLocalizations §6.1.3|yes|yes|statement read|
|§5.3.3|InfinityCategoryFoundations §11.3.15|yes|title||
|§5.3.4|CartesianFibrations §1.3.1|yes|title||
|§5.3.4|CartesianFibrations §4.3.2|yes|title||
|§5.3.4|CartesianFibrations §4.3.9|yes|title||
|§5.3.4|CartesianFibrations §6.1.1|yes|yes|statement read|
|§5.3.4|CartesianFibrations §6.1.2|yes|title||
|§5.3.4|InfinityCategoryFoundations §11.3.14|yes|yes|statement read|
|§5.3.5|InfinityCategoryFoundations §9.3.6|yes|yes|statement read|
|§5.3.5|InfinityCategoryFoundations §9.5.5|yes|yes|statement read|
|§5.3.6|CartesianFibrations §1.3.1|yes|title||
|§6.1.1|InfinityCategoryFoundations §10.3.6|yes|title||
|§6.1.1|InfinityCategoryFoundations §10.3.9|yes|title||
|§6.1.1|InfinityCategoryFoundations §12.1|yes|title||
|§6.1.2|InfinityCategoryFoundations §10.3.3|yes|title||
|§6.1.2|InfinityCategoryFoundations §12.1|yes|title||
|§6.2.1|InfinityCategoryFoundations §5.5.12|yes|title||
|§6.2.1|InfinityCategoryFoundations §5.5.17|yes|title||
|§6.2.2|InfinityCategoryFoundations §7.2|yes|title||
|§6.2.2|InfinityCategoryFoundations §10.3.9|yes|title||
|§6.2.3|CartesianFibrations §3.1|yes|title||
|§6.2.3|CartesianFibrations §3.2|yes|title||
|§6.3.2|AdjointFunctorsAndLocalizations §4.1.2|yes|title||
|§6.3.2|AdjointFunctorsAndLocalizations §4.2.4|yes|title||
|§6.3.2|AdjointFunctorsAndLocalizations §6.1.3|yes|yes|statement read|
|§6.3.2|CartesianFibrations §1.1.1|yes|title||
|§6.3.3|InfinityCategoryFoundations §10.3.10|yes|title||
|§6.4.1|CartesianFibrations §3.2|yes|title||
|§6.4.2|CartesianFibrations §3.2|yes|title||
|§6.4.2|InfinityCategoryFoundations §7.1|yes|title||
|§6.5.1|CartesianFibrations §3.2|yes|title||
|§6.5.1|CartesianFibrations §7.4|yes|title||
|§6.5.1|InfinityCategoryFoundations §10.3.1|yes|title||
|§6.5.1|InfinityCategoryFoundations §10.3.9|yes|title||
|§6.5.2|InfinityCategoryFoundations §7.6|yes|title||
|§6.5.3|CartesianFibrations §4.2.1|yes|title||
|§6.5.3|CartesianFibrations §6.1.1|yes|yes|statement read|
|§6.5.4|CartesianFibrations §1.3.1|yes|title||
|§6.6.1|InfinityCategoryFoundations §2.1|yes|title||
|§6.6.1|InfinityCategoryFoundations §10.1.8|yes|title||
|§6.6.1|InfinityCategoryFoundations §10.1.9|yes|title||
|§6.6.2|InfinityCategoryFoundations §10.1|yes|title||
|§6.6.2|InfinityCategoryFoundations §10.4.8|yes|title||
|§6.6.3|AdjointFunctorsAndLocalizations §2.1.2|yes|yes|statement read|
|§6.6.3|AdjointFunctorsAndLocalizations §2.2.1|yes|yes|statement read|
|§6.6.3|AdjointFunctorsAndLocalizations §6.1.1|yes|yes|statement read|
|§6.6.3|AdjointFunctorsAndLocalizations §6.1.2|yes|title||
|§6.6.5|InfinityCategoryFoundations §7.2|yes|title||
|§6.6.5|InfinityCategoryFoundations §7.3|yes|title||
|§6.6.5|InfinityCategoryFoundations §8.3.4|yes|title||
|§7.1.1|InfinityCategoryFoundations §2.1|yes|title||
|§7.1.3|InfinityCategoryFoundations §7.6|yes|title||
|§7.1.5|CartesianFibrations §2.2.6|yes|yes|statement read|
|§7.1.5|InfinityCategoryFoundations §2.1|yes|title||
|§7.1.5|InfinityCategoryFoundations §5.6.4|yes|title||
|§7.1.5|InfinityCategoryFoundations §7.6|yes|title||
|§7.1.5|InfinityCategoryFoundations §10.4.3|yes|yes|statement read|
|§7.1.7|CartesianFibrations §3.2|yes|title||
|§7.2.1|InfinityCategoryFoundations §8.3.10|yes|title||
|§7.2.1|InfinityCategoryFoundations §8.3.11|yes|title||
|§7.2.1|InfinityCategoryFoundations §8.3.12|yes|title||
|§7.2.1|InfinityCategoryFoundations §8.3.13|yes|title||
|§7.3.1|CartesianFibrations §1.3.1|yes|title||
|§7.3.1|CartesianFibrations §3.1|yes|title||
|§7.3.2|CartesianFibrations §1.2.1|yes|title||
|§8.1.1|InfinityCategoryFoundations §1.1|yes|title||
|§8.1.1|InfinityCategoryFoundations §10.1.1|yes|title||
|§8.1.1|InfinityCategoryFoundations §11.2.5|yes|title||
|§8.1.1|InfinityCategoryFoundations §14.2|yes|title||
|§8.1.1|Straightening §3.1.4|yes|title||
|§8.1.1|Straightening §3.1.6|yes|title||
|§8.1.2|CartesianFibrations §2.2.6|yes|yes|statement read|
|§8.1.2|CartesianFibrations §4.2.11|yes|title||
|§8.1.2|CartesianFibrations §4.2.19|yes|title||
|§8.1.2|InfinityCategoryFoundations §10.3.1|yes|title||
|§8.1.2|InfinityCategoryFoundations §10.3.9|yes|title||
|§8.1.2|Straightening §4.1.5|yes|title||
|§8.1.2|Straightening §4.2.1|yes|title||
|§8.1.2|Straightening §4.3.12|yes|title||
|§8.1.3|CartesianFibrations §2.1.10|yes|yes|statement read|
|§8.1.3|InfinityCategoryFoundations §5.4|yes|title||
|§8.1.3|InfinityCategoryFoundations §14.2|yes|title||
|§8.1.3|InfinityCategoryFoundations §14.4|yes|title||
|§8.1.3|Straightening §3.0.1|yes|yes|statement read|
|§8.1.3|Straightening §4.1.5|yes|title||
|§8.1.4|Straightening §4.3.12|yes|title||
|§8.1.5|AdjointFunctorsAndLocalizations §9.2.1|yes|title||
|§8.1.5|InfinityCategoryFoundations §14.3|yes|title||
|§8.1.5|Straightening §5.7.1|yes|title||
|§8.1.5|Straightening §5.7.9|yes|title||
|§8.2.1|InfinityCategoryFoundations §5.4|yes|title||
|§8.2.2|Straightening §4.1.1|yes|title||
|§8.2.2|Straightening §4.3.12|yes|title||
|§8.3.1|CartesianFibrations §4.2.11|yes|title||
|§8.3.1|CartesianFibrations §6.3.2|yes|yes|statement read|
|§8.3.1|CartesianFibrations §6.3.4|yes|yes|statement read|
|§8.3.1|InfinityCategoryFoundations §7.7.3|yes|yes|statement read|
|§8.3.1|Straightening §3.0.1|yes|yes|statement read|
|§8.3.2|CartesianFibrations §7.5.8|yes|yes|statement read|
|§8.3.2|InfinityCategoryFoundations §14.1|yes|title||
|§8.3.2|InfinityCategoryFoundations §14.2|yes|title||
|§8.3.3|CartesianFibrations §6.3.1|yes|title||
|§8.3.3|CartesianFibrations §6.3.2|yes|yes|statement read|
|§8.3.3|CartesianFibrations §6.3.4|yes|yes|statement read|
|§8.3.3|CartesianFibrations §7.5.8|yes|yes|statement read|
|§8.3.3|InfinityCategoryFoundations §7.3.3|yes|title||
|§8.3.3|InfinityCategoryFoundations §8.2.6|yes|title||
|§8.3.3|InfinityCategoryFoundations §8.2.14|yes|title||
|§8.3.3|InfinityCategoryFoundations §10.3.2|yes|title||
|§8.3.3|InfinityCategoryFoundations §14.1|yes|title||
|§8.3.3|InfinityCategoryFoundations §14.2|yes|title||
|§8.3.4|AdjointFunctorsAndLocalizations §4.4.1|yes|yes|statement read|
|§8.3.4|Straightening §3.1.4|yes|title||
|§8.3.5|InfinityCategoryFoundations §11.3.15|yes|title||
|§8.3.5|Straightening §5.7.9|yes|title||
|§9.1.1|CartesianFibrations §4.1|yes|title||
|§9.1.1|Straightening §3.1.6|yes|title||
|§9.1.1|Straightening §4.2.6|yes|title||
|§9.1.1|Straightening §4.2.7|yes|title||
|§9.1.1|Straightening §4.3.8|yes|title||
|§9.1.1|Straightening §4.3.13|yes|title||
|§9.1.1|Straightening §5.7.5|yes|title||
|§9.1.1|Straightening §5.8.1|yes|title||
|§9.1.2|CartesianFibrations §2.1.10|yes|yes|statement read|
|§9.1.2|CartesianFibrations §6.1.4|yes|title||
|§9.1.2|CartesianFibrations §6.1.8|yes|title||
|§9.1.2|Straightening §3.0.1|yes|yes|statement read|
|§9.1.2|Straightening §3.1.1|yes|title||
|§9.1.2|Straightening §3.1.2|yes|title||
|§9.1.2|Straightening §3.1.6|yes|title||
|§9.1.2|Straightening §4.1.1|yes|title||
|§9.1.2|Straightening §4.2.1|yes|title||
|§9.1.2|Straightening §4.3.11|yes|title||
|§9.1.4|Straightening §7.2.6|yes|title||
|§9.1.4|Straightening §7.2.7|yes|title||
|§9.1.4|Straightening §7.2.8|yes|title||
|§9.1.4|Straightening §7.3.1|yes|title||
|§9.1.4|Straightening §7.3.3|yes|title||
|§9.2.1|CartesianFibrations §4.2.11|yes|title||
|§9.2.1|Straightening §3.0.1|yes|yes|statement read|
|§9.2.1|Straightening §4.1.1|yes|title||
|§9.2.1|Straightening §4.2.4|yes|title||
|§9.2.2|CartesianFibrations §1.3.1|yes|title||
|§9.2.2|CartesianFibrations §1.3.18|yes|yes|statement read|
|§9.2.2|CartesianFibrations §3.2|yes|title||
|§9.2.3|AdjointFunctorsAndLocalizations §8.1.2|yes|title||
|§9.2.3|AdjointFunctorsAndLocalizations §8.1.3|yes|title||
|§9.2.3|AdjointFunctorsAndLocalizations §8.1.5|yes|title||
|§9.2.3|AdjointFunctorsAndLocalizations §11.1.4|yes|yes|statement read|
|§9.2.3|CartesianFibrations §1.2.1|yes|title||
|§9.2.3|CartesianFibrations §6.2.6|yes|title||
|§9.2.3|CartesianFibrations §6.3.1|yes|title||
|§9.2.3|CartesianFibrations §6.3.5|yes|title||
|§9.2.3|InfinityCategoryFoundations §5.2|yes|title||
|§9.2.3|InfinityCategoryFoundations §10.4.10|yes|title||
|§9.2.3|InfinityCategoryFoundations §11.3.1|yes|title||
|§9.2.3|Straightening §3.1.2|yes|title||
|§9.2.3|Straightening §4.3.8|yes|title||
|§9.2.3|Straightening §4.3.13|yes|title||
|§9.2.5|AdjointFunctorsAndLocalizations §8.2.7|yes|title||
|§9.2.5|Straightening §3.1.6|yes|title||
|§10.1.1|CartesianFibrations §4.2.11|yes|title||
|§10.1.1|CartesianFibrations §4.2.14|yes|title||
|§10.1.1|CartesianFibrations §4.2.16|yes|title||
|§10.1.1|CartesianFibrations §4.2.17|yes|title||
|§10.1.1|InfinityCategoryFoundations §5.4|yes|title||
|§10.1.2|CartesianFibrations §4.2.19|yes|title||
|§10.1.2|Straightening §4.2.4|yes|title||
|§10.1.3|CartesianFibrations §4.1|yes|title||
|§10.1.3|CartesianFibrations §4.3.2|yes|title||
|§10.1.3|CartesianFibrations §4.3.10|yes|yes|statement read|
|§10.1.3|InfinityCategoryFoundations §8.3.1|yes|title||
|§10.1.3|InfinityCategoryFoundations §8.3.4|yes|title||
|§10.1.3|InfinityCategoryFoundations §8.3.6|yes|title||
|§10.1.4|InfinityCategoryFoundations §8.2.2|yes|title||
|§10.1.4|InfinityCategoryFoundations §8.2.4|yes|title||
|§10.1.4|Straightening §3.1.2|yes|title||
|§10.2.1|CartesianFibrations §4.2.1|yes|title||
|§10.2.1|CartesianFibrations §4.2.3|yes|title||
|§10.2.1|CartesianFibrations §4.3.10|yes|yes|statement read|
|§10.2.2|AdjointFunctorsAndLocalizations §8.1.3|yes|title||
|§10.2.2|CartesianFibrations §4.3.1|yes|title||
|§10.2.2|CartesianFibrations §4.3.10|yes|yes|statement read|
|§10.2.3|CartesianFibrations §4.2.1|yes|title||
|§10.2.3|CartesianFibrations §4.2.3|yes|title||
|§10.2.3|CartesianFibrations §4.2.4|yes|title||
|§10.2.3|CartesianFibrations §4.2.8|yes|title||
|§10.2.3|CartesianFibrations §4.2.9|yes|title||
|§10.2.3|InfinityCategoryFoundations §7.6.1|yes|title||
|§10.2.3|ModelCategoryTheory, Part KanQuillen §1.2.1|yes|yes|statement read|
|§10.2.3|ModelCategoryTheory, Part KanQuillen §1.2.2|yes|yes|statement read|
|§10.2.3|ModelCategoryTheory, Part ModelCategories §6.1.2|yes|yes|statement read|
|§10.2.3|ModelCategoryTheory, Part ModelCategories §6.1.4|yes|yes|statement read|
|§10.3.1|InfinityCategoryFoundations §7.6.1|yes|title||
|§10.3.1|InfinityCategoryFoundations §7.7|yes|title||
|§10.3.1|InfinityCategoryFoundations §8.3.2|yes|title||
|§10.3.1|ModelCategoryTheory, Part KanQuillen §1.2.1|yes|yes|statement read|
|§10.3.1|ModelCategoryTheory, Part ModelCategories §3.1.1|yes|yes|statement read|
|§10.3.1|ModelCategoryTheory, Part ModelCategories §3.1.4|yes|yes|statement read|
|§10.3.1|ModelCategoryTheory, Part ModelCategories §6.1.2|yes|yes|statement read|
|§10.3.1|ModelCategoryTheory, Part ModelCategories §6.1.4|yes|yes|statement read|
|§11.1.1|InfinityCategoryFoundations §10.1.1|yes|title||
|§11.1.1|InfinityCategoryFoundations §10.4.7|yes|title||
|§11.1.1|InfinityCategoryFoundations §10.5.6|yes|title||
|§11.1.1|Straightening §3.1.2|yes|title||
|§11.2.1|InfinityCategoryFoundations §2.1|yes|title||
|§11.2.1|InfinityCategoryFoundations §2.2|yes|title||
|§11.2.2|InfinityCategoryFoundations §6.1|yes|title||
|§11.2.2|InfinityCategoryFoundations §8.2.24|yes|title||
|§11.2.2|InfinityCategoryFoundations §8.2.31|yes|yes|statement read|
|§11.2.2|InfinityCategoryFoundations §10.3.11|yes|yes|statement read|
|§11.2.3|AdjointFunctorsAndLocalizations §2.2.2|yes|title||
|§11.2.3|AdjointFunctorsAndLocalizations §2.2.3|yes|title||
|§11.2.3|AdjointFunctorsAndLocalizations §5.1.2|yes|yes|statement read|
|§11.2.3|AdjointFunctorsAndLocalizations §5.2.1|yes|yes|statement read|
|§11.2.3|CartesianFibrations §1.3.3|yes|title||
|§11.2.3|CartesianFibrations §2.1.1|yes|title||
|§11.2.3|CartesianFibrations §7.4.3|yes|yes|statement read|
|§11.2.3|CartesianFibrations §7.4.4|yes|yes|statement read|
|§11.2.3|CartesianFibrations §7.4.5|yes|yes|statement read|
|§11.2.3|InfinityCategoryFoundations §5.6.6|yes|title||
|§11.2.3|InfinityCategoryFoundations §10.3.1|yes|title||
|§11.2.3|InfinityCategoryFoundations §10.3.9|yes|title||
|§11.3.1|InfinityCategoryFoundations §2.1|yes|title||
|§11.4.1|InfinityCategoryFoundations §1.1|yes|title||
|§11.4.1|InfinityCategoryFoundations §7.6.3|yes|yes|statement read|
|§11.4.1|InfinityCategoryFoundations §7.7.3|yes|yes|statement read|
|§11.4.1|InfinityCategoryFoundations §8.2.1|yes|title||
|§11.4.1|InfinityCategoryFoundations §8.3.3|yes|title||
|§11.4.1|InfinityCategoryFoundations §8.3.7|yes|yes|statement read|
|§11.4.1|InfinityCategoryFoundations §13.3.7|yes|yes|statement read|
|§11.5.1|InfinityCategoryFoundations §8.2.31|yes|yes|statement read|
|§11.5.1|InfinityCategoryFoundations §14.1|yes|title||
|§12.2.1|CartesianFibrations §1.3.1|yes|title||
|§12.2.1|CartesianFibrations §1.3.13|yes|title||
|§12.2.1|InfinityCategoryFoundations §10.3.1|yes|title||
|§12.2.1|InfinityCategoryFoundations §10.3.9|yes|title||
|§12.2.2|InfinityCategoryFoundations §10.3.9|yes|title||
|§12.2.3|InfinityCategoryFoundations §10.3.9|yes|title||
|§12.3.1|AdjointFunctorsAndLocalizations §2.1.2|yes|yes|statement read|
|§12.3.1|AdjointFunctorsAndLocalizations §2.2.2|yes|title||
|§12.3.1|AdjointFunctorsAndLocalizations §2.2.3|yes|title||
|§12.3.1|AdjointFunctorsAndLocalizations §6.1.1|yes|yes|statement read|
|§12.3.1|AdjointFunctorsAndLocalizations §6.1.4|yes|yes|statement read|
|§12.3.3|InfinityCategoryFoundations §11.3.25|yes|title||
|§12.3.3|Straightening §5.8.3|yes|title||
|§12.3.4|Straightening §3.1.6|yes|title||
|§12.4.1|InfinityCategoryFoundations §1.1|yes|title||
|§12.4.1|InfinityCategoryFoundations §5.3|yes|title||
|§12.4.1|InfinityCategoryFoundations §7.1|yes|title||
|§12.4.1|ModelCategoryTheory, Part KanQuillen §2.3.1|yes|yes|statement read|
|§12.4.1|ModelCategoryTheory, Part KanQuillen §2.3.3|yes|yes|statement read|
|§12.4.2|InfinityCategoryFoundations §2.1|yes|title||
|§12.4.2|InfinityCategoryFoundations §5.4|yes|title||
|§12.4.4|InfinityCategoryFoundations §2.2.18|yes|title||
|§12.4.4|InfinityCategoryFoundations §2.2.19|yes|title||
|§12.4.4|Straightening §4.2.4|yes|title||
|§12.4.4|Straightening §5.8.3|yes|title||
|§13.1.1|CartesianFibrations §6.3.5|yes|title||
|§13.1.1|InfinityCategoryFoundations §5.1|yes|title||
|§13.1.1|InfinityCategoryFoundations §10.3.9|yes|title||
|§13.1.1|Straightening §6.4.4|yes|title||
|§13.1.1|Straightening §6.4.6|yes|yes|statement read|
|§13.1.1|Straightening §6.5.1|yes|title||
|§13.1.1|Straightening §6.5.2|yes|title||
|§13.1.1|Straightening §6.5.5|yes|title||
|§13.1.1|Straightening §6.7.4|yes|yes|statement read|
|§13.1.2|CartesianFibrations §1.2.4|yes|title||
|§13.1.2|CartesianFibrations §1.3.1|yes|title||
|§13.1.2|Straightening §6.4.6|yes|yes|statement read|
|§13.1.2|Straightening §6.5.2|yes|title||
|§13.1.2|Straightening §6.5.3|yes|yes|statement read|
|§13.1.2|Straightening §6.5.6|yes|title||
|§13.1.3|InfinityCategoryFoundations §12.1|yes|title||
|§13.1.3|InfinityCategoryFoundations §12.3.1|yes|title||
|§13.1.3|Straightening §6.2.2|yes|title||
|§13.1.3|Straightening §6.7.2|yes|yes|statement read|
|§13.1.3|Straightening §6.7.3|yes|yes|statement read|
|§13.2.1|AdjointFunctorsAndLocalizations §2.2.2|yes|title||
|§13.2.1|AdjointFunctorsAndLocalizations §2.2.4|yes|yes|statement read|
|§13.2.1|CartesianFibrations §1.3.3|yes|title||
|§13.2.1|InfinityCategoryFoundations §7.2|yes|title||
|§13.2.1|InfinityCategoryFoundations §8.2.14|yes|title||
|§13.2.1|Straightening §6.7.3|yes|yes|statement read|
|§13.2.2|AdjointFunctorsAndLocalizations §2.2.2|yes|title||
|§13.2.2|AdjointFunctorsAndLocalizations §2.2.3|yes|title||
|§13.3.1|Straightening §4.1.1|yes|title||
|§13.3.1|Straightening §4.3.11|yes|title||
|§13.3.1|Straightening §6.8.1|yes|title||
|§13.3.1|Straightening §6.8.4|yes|title||
|§13.3.1|Straightening §6.9.3|yes|yes|statement read|
|§13.3.1|Straightening §6.9.4|yes|title||
|§13.3.2|CartesianFibrations §1.3.1|yes|title||
|§13.3.2|Straightening §6.9.6|yes|title||
|§13.3.2|Straightening §7.2.6|yes|title||
|§13.3.2|Straightening §7.2.7|yes|title||
|§13.3.2|Straightening §7.2.8|yes|title||
|§13.3.2|Straightening §7.3.1|yes|title||
|§13.3.2|Straightening §7.3.3|yes|title||
|§13.4.1|Straightening §6.9.3|yes|yes|statement read|
|§13.4.1|Straightening §6.9.4|yes|title||
|§13.4.2|Straightening §3.0.1|yes|yes|statement read|
|§13.4.2|Straightening §7.2.8|yes|title||
|Conventions|AdjointFunctorsAndLocalizations §2.1.2, §2.2.1|yes|yes|adjunctions and their comparison with `SSet.QCat.bicategory`|
|Conventions, Layers 8, 9, 13|Straightening §3.0.1|yes|yes|states the isomorphisms `SSet.spaces ≅ 𝒮`, `SSet.catInfty ≅ QC`, acting by `X ↦ Xᵒᵖ` on vertices|
|Conventions|Straightening §3.1.1, §3.1.6, §6.9.3, Layer 6, §4.1–§4.3|yes|yes for §6.9.3; title agrees for the others||
|Conventions|InfinityCategoryFoundations §1.1, §9.3.1, §10.1, §10.4|yes|yes for §9.3.1 and for `𝒮` (§1.1.13, inside §1.1); title agrees for the others||
|Scope and ownership|EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 (on main)|yes|yes for §E0.4 (read); headings found for §E0.7, §E3.1|named as owners of coinciding statements, not consumed|
|Scope and ownership|GeneralizedCohomology §2.11, paragraphs "Coherent model diagrams and stable enhancements", "Marked fibrations and Kan extensions" (on main)|yes|headings found|not consumed|
|Scope and ownership|StableHomotopyKTheory §2.29, §2.31, §2.33, §2.34 (on main)|yes|titles agree|not consumed|
|Scope and ownership|ModelCategoryTheory, Part KanQuillen §3.5.2, §3.5.3|yes|yes|Quillen's Theorem A and the homotopy colimit comparison; not consumed|
|Scope and ownership|PresentableNCategories, citing EnhancedDerivedSheaves §E3.1, §E3.2|yes|found in that README|not consumed|

No supplier gap is declared and none was found: the package adds nothing to a supplier (`additions.json` is empty),
the README has no "must provide" line, and every dependency named in prose resolves to a cited section, a pinned
declaration or a label of this roadmap.

## Dependency check

    depcheck: 35 roadmaps, 148 edges, 0 problem(s)

No UPWARD and no CYCLE line. The suppliers are AdjointFunctorsAndLocalizations (the line before this roadmap in the
merge order), the three Parts of the InfinityCategoryTheory family and Part KanQuillen (new folders of open pull
requests of another author), and ModelCategoryTheory, Part ModelCategories (on main). EnhancedDerivedSheaves,
GeneralizedCohomology, StableHomotopyKTheory and PresentableNCategories are named as neighbours and not consumed. No
roadmap of the list that may not be cited is cited.

## Ownership and duplication

Searched by object (limit cones and size classes in a `Suggested.lean`, limits of spaces and of `Cat∞`, adjoints and
colimits, Theorem A, pointwise Kan extensions) in the roadmaps on main and in the open roadmaps. The pinned Tau Ceti
and Mathlib prove none of the thirteen theorems of `Suggested.lean` (the size classes occur in Tau Ceti only in their
defining file, with no instance for `SSet.spaces`, `SSet.catInfty`, internal homs or adjoints; Mathlib's
`Quasicategory` folder has no limits). No other `Suggested.lean` declares a name of this namespace. Two overlaps
exist and the README declares both; they are put to the human reviewers below.

## Headline theorems and padding

The README names nineteen headline theorems (§1.1.2, §2.2.1, §4.1.1, §5.2.2, §5.3.1, §6.6.3, §6.6.5, §8.1.3, §8.3.1,
§9.1.2, §9.2.1, §10.1.2, §10.1.4, §10.2.1, §10.2.2, §11.2.1, §12.4.3, §13.1.3, §13.4.1). Ten are stated, in whole
or in the part the pins can express (§1.1.2 (c), §2.2.1, §4.1.1, §6.6.3, §6.6.5, §8.1.3, §8.3.1, §9.1.2, §9.2.1,
§12.4.3); the module docstring names each of the others and each unstated part with the carrier it lacks. I checked
those claims at the pins: neither library has an oriented fiber product, a contravariant or covariant model
structure, a transport representation or ∞-category of elements, a weighted nerve or homotopy colimit of a diagram
of simplicial sets, homotopy pullback squares of Kan complexes, bounded ∞-categories of spaces, or a universal
cocartesian fibration. Nothing is padding: no theorem follows by one tactic or one library lemma, and the ten
definitions (`constDiagram`, `ExhibitsLimit`, `IsRelLimitDiagram`, `evalAt`, the three of §6.6.5, `IsColimitDiagram`,
`IsCartesianTransformation`, `atVertex`) have real bodies on pinned carriers and each is used by a stated headline.
No `set_option`, no `lemma`, no sorry'd data, no `#` command, no line over 100 columns, every declaration with a
docstring.

## Copyright, licences and scope

Wording. Twenty statements were set beside Kerodon at their locators (Def. 7.1.4.23, Prop. 7.1.4.25, Prop. 7.1.2.15,
Prop. 7.1.3.15, Var. 7.1.4.14, Cor. 7.2.2.14, Thm 7.2.3.1, Cor. 7.2.3.14, Prop. 7.3.3.11, Prop. 7.3.3.21, Cor. 7.3.6.4,
Thm 7.3.6.14, Cor. 7.3.7.9, Prop. 7.4.3.13, Cor. 7.4.3.8, Cor. 7.6.1.25, Cor. 7.6.5.14, Cor. 7.7.2.31, Prop. 7.7.4.9,
Thm 7.7.6.1), four beside Higher Topos Theory (Prop. 5.2.3.5, Thm 4.1.3.1, Cor. 5.1.2.3, Lemma 6.1.3.14) and four
beside Cisinski–Nguyen (Prop. 7.2, Cor. 7.3, Cor. 7.4, Thm 8.16). Six further passages of prose: the definition of
creation of limits in §2.2.2, the routes of §2.1.4 (a), §5.2.4 and §6.3.2 against the proofs of Var. 7.1.4.14,
Cor. 7.2.2.14 and Prop. 7.3.3.11, and the docstrings of `isLeftAdjoint_restriction` and
`exists_trivialFibration_relRightKanExtendedFunctors` against Cor. 7.3.6.4 and Thm 7.3.6.14. All are restatements in
the README's notation; the routes use the sources' ideas in other words. The closest wording is condition (2) of
§1.3.4 (N03).

Arrangement. Kerodon carries 579 tagged locators of about 603 (Higher Topos Theory 17, Cisinski–Nguyen 7). Its
chapter 7 has seven sections and 49 subsections. Layers: 1–4 ↔ 7.1; 5 ↔ 7.2; 6–7 ↔ 7.3; 8–9 ↔ 7.4; 10 ↔ 7.5 with
10.3 the README's own; 11 ↔ 7.6; 12 ↔ 7.7; 13 ↔ nothing. Thirteen layers against seven sections is not one to one.
One level down it nearly is: 3.1–3.3 ↔ 7.1.5–7.1.7; 4.1–4.3 ↔ 7.1.8–7.1.10; 5.1–5.3 ↔ 7.2.1–7.2.3; 6.1–6.6 ↔
7.3.1–7.3.6; 7.1 ↔ 7.3.8; 7.2 ↔ 7.3.7; 7.3 ↔ 7.3.9; 8.1–8.3 ↔ 7.4.1–7.4.3; 9.1 ↔ 7.4.4; 11.1 ↔ 7.6.1; 11.3–11.5 ↔
7.6.4–7.6.6; 12.1 ↔ 7.7.1; 12.2 ↔ 7.7.2; 12.4 ↔ 7.7.6 (29 of the README's 44 sections, the run 3.1–9.1 unbroken
but for one transposition); the others merge or split (1.1 ↔ 7.1.1 with 7.1.3; 1.2 ↔ the end of 7.1.1; 1.3 ↔ 7.1.2;
2.1, 2.2 ↔ 7.1.4; 9.2 ↔ 7.4.5 with 7.4.6; 10.1 ↔ 7.5.1–7.5.5; 10.2 ↔ 7.5.6–7.5.8; 11.2 ↔ 7.6.2 with 7.6.3; 12.3 ↔
7.7.3, 7.7.4, 7.7.5, 7.7.7). The order of the layers is forced by the Needs lines: §5.2.2 needs §3.2.1; §6.4.1 needs
§5.2.2 and §5.3.4; §7.1.1 needs §6.6.1; §8.2.3 and §8.3.1 need §6.6.2 and §7.1.7; §9.1.1 needs §8.1.4 and §8.1.5;
§10.1.2 needs §8.1.3 and §9.1.2; §11.2.1 needs §10.1.4 and §10.2.1; §12.4.2 needs §11.2.1; §13.4.1 needs §9.1.2 and
§9.2.1. Inside the layers the order is forced in Layers 3, 5, 6 and 8 and free between 4.2 and 4.3 and between 9.1 and
9.2. The family index of the supplier Parts assigns chapter 7 of Kerodon to this Part by design, and each layer groups
the subsections by what its targets need; I do not raise the section-level parallel as a finding and put
it to the human reviewers.

Reuse. No table, figure, list of exercises or numerical data is taken over. The Checks are the README's own
instances; where one is Kerodon's example it is cited as such (the Warnings and Examples named in the Checks). I know
of no public formalisation the Lean statements could be adapted from; their carriers are the pinned Tau Ceti's.

Source independence: 34 passages compared with 3 sources (Kerodon 26, Higher Topos Theory 4, Cisinski–Nguyen 4), none copied, the longest shared run about 24 words in one condition of a theorem (N03); largest share Kerodon, 579 of about 603 locators; contents compared with Kerodon chapter 7: layers not one to one (13 against 7 sections) and their order forced by the Needs lines named above; sections parallel to its subsections, 29 of 44 one to one and in order, referred to the human reviewers.

Research link: The headline targets are the limit, cofinality and Kan extension theory of Lurie (*Higher Topos Theory*, 2009, chapters 3–6; Kerodon, chapter 7), prerequisites of the family's planned Yoneda and presentability Parts, and Layer 13 is the straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16). Rests on the README's "Downstream consumers" and its sources.

## Verified sound

- `Suggested.lean`: all 299 lines read; 23 declarations (13 theorems, 10 definitions) read with their elaborated
  types; each compared with its README statement and instantiated (table above); 13 of 13 theorems true on every
  instance tried; imports are individual Mathlib and Tau Ceti modules.
- README: all 3500 lines read; 148 labelled targets; 72 Check bullets in 57 Check blocks, of which I recomputed
  about 60 (every one that names a concrete poset, simplex or space) and found none false, none vacuous and none
  contradicting a theorem of its section or another Check on the same object.
- Locators: 579 of 579 Kerodon number, kind and tag triples agree with the source text (mechanically, each number
  found beside its tag under the kind the README gives); 20 Kerodon statements read in full; 17 Higher Topos Theory
  numbers located, 15 with the printed page read from the running head (all agree), the two definitions (1.2.13.4,
  4.3.2.2) located without reading the page; 7 of 7 Cisinski–Nguyen numbers located.
- The five places where the README corrects or qualifies Kerodon (§5.2.4, §6.3.3 (b), §8.3.2, §11.1.1, §11.4.1 (c)):
  the source's wording read at each; four are as the README says, and for the fifth (Cor. 7.4.3.8) the statement is
  as the README says and the proof was read only at its opening.
- Supplier citations: 454 citations in Needs lines to 237 distinct sections of six supplier texts; 237 of 237
  exist with the title the contracts give; 62 sections opened and read against the use (101 of the 454 citations),
  none failing to state what is used.
- Library claims: 17 Tau Ceti and 8 Mathlib declarations named in the README opened at the pins (among them
  `SSet.slice.isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp`, `CategoryTheory.Functor.isFinal_nerveMap_iff`,
  `SSet.comma.pointwiseCone`, `SSet.slice.restrictionMap`, `SSet.sd`, `CategoryTheory.Bicategory.LeftExtension`);
  each exists and says what the README says of it.
- Dependencies: no cycle among the 148 labels; 12 forward references, all listed; depcheck clean.
- Policy: no pull-request number, date, machine path or process narrative in the README or the docstrings other than
  the one word of N02; `sources.toml` has four entries with locators and no local path; the pull request changes
  only the package folder.

## Not verifiable

- The statements of the 175 supplier sections I did not open: checked by id and title only.
- The proofs of the supplier Parts and the routes marked "Kerodon's": I checked that each input of a route is a
  label, a cited section or a pinned declaration, not that the routes go through.
- The claims of Layer 13 that are "proved here" (§13.1.1 third bullet, §13.1.2, §13.2.1, §13.2.2, §13.3.2, §13.4.2):
  no source states them in this form; I tested their Checks and the instances above and found no contradiction, but
  the identification of `Φ_A` on morphism spaces with the comparison map of Straightening §6.5.3 "by construction"
  is an assertion I could not check beyond its types.
- Elaboration: no Lean was run in this pass; the elaborated types were read, and nothing in the file was changed.
- That the 2-cells of `SSet.QCat.bicategory` are oriented so that `Bicategory.Adjunction F G` makes `F` the left
  adjoint in the README's sense: read from the definition of the enrichment through the homotopy category functor
  and from AdjointFunctorsAndLocalizations §2.2.1, which makes the comparison a target; not computed on an example.
- Printed pages of Higher Topos Theory, Def. 1.2.13.4 and Def. 4.3.2.2.

## Source issues

- **Misprint** in Kerodon at Corollary 7.2.2.14 (tag 039B): the source says a cartesian fibration admits `U`-limit solutions when the indexing ∞-category has a final object; it should be an initial object, whose inclusion is left cofinal; affects a stated result.
- **Misprint** in Kerodon at Proposition 7.3.3.21 (2) (tag 02ZG): the source says the projection `G` carries `U`-cartesian morphisms of `D` to `V`-cartesian morphisms of `E`; it should be the functor `H : D → E`, as the types require; affects a stated result.
- **Misprint** in Kerodon at Corollary 7.4.3.8 (tag 05RT): the source says `λ` is an uncountable regular cardinal and sets `κ = cf(λ)`; it should be an uncountable cardinal, since for regular `λ` the cofinality is `λ` itself; affects a stated result.
- **Misprint** in Kerodon at Corollary 7.6.1.25 (tag 03EU): the source says the functor preserves colimits indexed by the summands `K_i`; it should be limits indexed by them, as in the first half of the statement; affects a stated result.
- **Misprint** in Kerodon at Corollary 7.6.5.14 (tag 03HY): the source says the sequentially complete ∞-category admits `K`-indexed colimits; it should be `K`-indexed limits, as its second sentence and its hypotheses say; affects a stated result.

## For the human reviewers

- **Scope, arrangement.** Kerodon carries 579 of about 603 locators, and 29 of the README's 44 sections correspond one to one and in order to subsections 7.1.5–7.7.6 of its chapter 7 (pairs under "Copyright, licences and scope"); layers do not.
- **Scope, source.** The principal source, Kerodon, is an online text of its author, not a refereed publication; Higher Topos Theory (Princeton, 2009) is cited beside it for 17 statements, Cisinski–Nguyen (arXiv 2210.08945v1) for Layer 13.
- **Scope, second plan.** The open HTT-based InfinityCategoryTheory family has a roadmap LimitsAndKanExtensions on the same subject; this README ("Scope and ownership", last paragraph) claims the common results. Neither is on main.
- **Ownership.** EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 and GeneralizedCohomology §2.11, on main, state Theorem A, limits as cocartesian sections and relative Kan extensions; §5.3.1, §9.1.2, §6.6.5 here are kept as variants, not replaced by citations.
- **Licence.** `sources.toml` records Kerodon, Higher Topos Theory and Cisinski's book as author-page copies; I read no licence statement for Kerodon and none is recorded.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "932598d9c9e681bcad95a605c67d1a2010a2033b", "job": "RT-LimitsColimitsAndKanExtensions~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
