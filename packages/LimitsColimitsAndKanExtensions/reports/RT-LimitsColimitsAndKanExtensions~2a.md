<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31824#issuecomment-7650201373 -->
Red team round 2 pass a (claude) of 949fced

Verdict: needs_changes

**Source independence:** 25 passages compared with 2 sources (Kerodon 22 statements read in full beside the README's sentences, Cisinski–Nguyen 3), and 18 Higher Topos Theory locators checked by number and printed page; none shared beyond formulaic lists of hypotheses (the longest, condition (4) of §8.3.5, about a dozen words); largest share Kerodon, 579 of about 604 locators; contents compared with Kerodon chapter 7: thirteen layers against seven sections, not one to one, in an order the *Needs:* lines force; 29 of the 44 numbered sections run parallel to its subsections, referred to the human reviewers as in round 1.

**Research link:** Layers 1–12 state the limit, cofinality, Kan extension and descent theory of Lurie (*Higher Topos Theory*, 2009; Kerodon, chapter 7), which the family's planned Yoneda and presentability Parts build on; Layer 13 is the straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16). Rests on the README's "Downstream consumers" and the sources read.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The size estimate behind the bounded limits of §8.1.3 and §9.1.2 is taken from CartesianFibrations §2.1.10, which does not state it

   §8.1.3 asserts that for an uncountable cardinal `λ` with `κ = ecf(λ)` and a `κ`-small simplicial set `C`, the Kan
   complex of sections `Fun_{/C}(C, E)` is a limit in `𝒮_{<λ}`, and §9.1.2 asserts the same for cocartesian sections in
   `QC_{<λ}`; both need these section ∞-categories to be essentially `λ`-small. The two routes say "smallness by Part
   CartesianFibrations §2.1.10" (README lines 1792 and 2047, with §2.1.10 in both *Needs:* lines). That section, at the
   head of the family's open pull request, is Kerodon's Cor. 5.1.5.16: for an uncountable *regular* `κ` and a *locally
   cartesian* fibration of *∞-categories* that is an isofibration over an essentially `κ`-small base, the *total*
   ∞-category is essentially `κ`-small exactly when the fibers are. It says nothing about sections, its cardinal must be
   regular, its base an ∞-category, and a left fibration is locally cocartesian, not locally cartesian (`{1} → Δ[1]` is a
   left fibration with no cartesian lift of `0 → 1`). An implementer who follows the route cannot reach the stated
   generality: for `λ = ℵ_ω` and `C = Λ[2, 2]` (finite, so `κ`-small for every infinite `κ`), §8.1.3 claims the homotopy
   pullback of a cospan of `ℵ_ω`-small Kan complexes as a limit in `𝒮_{<ℵ_ω}`, and §2.1.10 does not apply at all, `ℵ_ω`
   being singular. The statement that is used is Kerodon's Variant 4.9.8.11 (it is what Kerodon's own Variant 7.4.1.15
   invokes, Kerodon line 60868–60870), and the family already states it: CartesianFibrations §7.5.9, "the smallness of
   ∞-categories of sections", for an inner fibration of simplicial sets, `λ` uncountable, `κ = ecf(λ)`, `C` `κ`-small.
   On the instance above it gives exactly what is needed (`ecf(ℵ_ω) ≥ ℵ₀`, `C` finite). The README cites the neighbouring
   §7.5.8 in §8.3.2 and §8.3.3 but nowhere §7.5.9.

   The smallest repair: in the route and the *Needs:* line of §8.1.3 replace "Part CartesianFibrations §2.1.10 and Part
   InfinityCategoryFoundations §14.4" by "Part CartesianFibrations §7.5.9"; in §9.1.2 replace §2.1.10 by §7.5.9 and say
   that the cocartesian sections are a full subcategory of the sections (Part InfinityCategoryFoundations §14.2, already
   in the contracts); add "§7.5.9: The smallness of ∞-categories of sections" under CartesianFibrations in the supplier
   contracts. §2.1.10 stays for §13.1.2, where it is used for a total ∞-category over a small ∞-category with the
   universe's (regular) cardinal.

**Source independence:** 25 passages compared with 2 sources (Kerodon 22 statements read in full beside the README's sentences, Cisinski–Nguyen 3), and 18 Higher Topos Theory locators checked by number and printed page; none shared beyond formulaic lists of hypotheses (the longest, condition (4) of §8.3.5, about a dozen words); largest share Kerodon, 579 of about 604 locators; contents compared with Kerodon chapter 7: thirteen layers against seven sections, not one to one, in an order the *Needs:* lines force; 29 of the 44 numbered sections run parallel to its subsections, referred to the human reviewers as in round 1.

**Research link:** Layers 1–12 state the limit, cofinality, Kan extension and descent theory of Lurie (*Higher Topos Theory*, 2009; Kerodon, chapter 7), which the family's planned Yoneda and presentability Parts build on; Layer 13 is the straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16). Rests on the README's "Downstream consumers" and the sources read.

One finding (S01), one small correction (C01) and three format notes (N01–N03). The finding is a proof-plan input: the
size estimate behind the bounded limit statements of §8.1.3 and §9.1.2 is taken from a supplier section that states
something else, while the section that states it exists in the same supplier and is not cited.

## Round 1: the earlier remarks at this head

Every remark of the two passes of round 1 was a small correction or a format note; each is repaired, and I found no
error introduced by a repair.

- **1a/C01 (name of this Part in the family) — repaired.** Scope and ownership now reads "It is the
  InfinityCategoryTheory family's Part on limits and Kan extensions, which the family index and Parts
  InfinityCategoryFoundations, CartesianFibrations, Straightening and AdjointFunctorsAndLocalizations call Part
  LimitsAndKanExtensions" (README lines 3081–3084). Witness: AdjointFunctorsAndLocalizations, at the head of its open
  pull request, says "The planned Part LimitsAndKanExtensions of the family index would use adjunctions".
- **1a/C02 (`Cart(𝒞)` not replete) — repaired.** §13.3.2 now defines it "as §13.1.1 defines `coCart(𝒜)`: its objects
  are the pairs isomorphic in `H_𝒞` to a pair `(X, p)` with `p` a cartesian fibration", and adds
  CartesianFibrations §6.3.5 to its *Needs:*. Recomputed on the round-1 witness: for `C = J` the pair
  `(Δ[0], {0} → J)` is isomorphic to `(J, id)`, hence an object; the Check of §13.3.2 is unchanged and still computes
  (`{a < b, a < c} → [1]` against `{b < a < c} → [1]`, not equivalent over `Δ[1]`).
- **1a/C03 (exponential cofinality uncited) — repaired.** The *Needs:* lines of §8.1.3, §8.3.5, §9.1.2 and §12.3.4
  carry "Part InfinityCategoryFoundations §14.0.3", and the contract list has "§14.0.3: The exponential cofinality
  `ecf(λ)` of an infinite cardinal"; that section exists and defines it (Kerodon, Def. 4.9.3.16).
- **1a/N01 (bare section signs of other Parts) — repaired** at the six places named ("by Part
  InfinityCategoryFoundations §9.3.2 and §11.3.14", "along Part Straightening §6.9.3", "(§3.3, §7.3)", …). One of the
  same kind remains, which the round-1 search could not see because the number is also a label here: N01 below.
- **1a/N02 ("now") — repaired:** "Tau Ceti library facts, cited by both".
- **1a/N03 (wording of §1.3.4 (2)) — repaired:** "every object `X` is a power of itself by every nonempty simplicial
  set `K`, through the constant map `K → Hom_C(X, X)` at `id_X`"; compared again with Kerodon line 54966–54968, no
  shared run beyond the formula. The mathematics is unchanged (`N(Fin 2)` satisfies (1)–(3); `B(ℤ/2)` fails (3), two
  components against `2^κ`; `K = ∅` shows "nonempty" is needed).
- **1a/N04 (§8.2.2 uses §8.1.3) — repaired:** "*Needs:* §8.1.3, §8.2.1; Part Straightening §4.1.1, §4.3.12."
- **1b/C01 (`hasColimitsOfSize_ihom` a one-term corollary) — repaired.** The declaration is gone (22 declarations),
  and §4.1.1 says "the existence of colimits in (c) follows from (b) in one step and is not restated there"; the
  module docstring says the same.
- **1b/C02 (Higher Topos Theory locator of §12.4.3) — repaired:** "HTT, Thm 6.1.3.9 (4), p. 548, with Lemma 6.1.3.14,
  p. 550" in the README and the docstring; both numbers and both printed pages checked (HTT line 25563 under running
  head 548; line 25671 under running head 550).
- **1b/C03 (reason given for not stating §5.2.2 and §5.3.1) — repaired.** The docstring and both sections now say that
  only the form for the final maps of InfinityCategoryFoundations §9.3.1 lacks a carrier, and that the form through
  Kerodon's right cofinal maps and `SSet.IsFinal` coincides with EnhancedDerivedSheaves §E0.4. That section, on main,
  does state Theorem A against Joyal's definition through right fibrations and the colimit characterization
  (*isFinal_iff_colimit*). `SSet.RightFibration` and `SSet.ihomOver` exist at the pin.
- **1b/N01 — repaired:** the docstring of `IsColimitDiagram` opens "12.4.3.".
- **1b/N02 — repaired:** no "design" remains in `sources.toml`.
- **1b/N03 — repaired:** the sentence on GeneralizedCohomology and EnhancedDerivedSheaves stands in Scope and
  ownership (lines 3167–3169); Downstream consumers lists only the two planned Parts.

## C01 — The route of Fubini's theorem (§4.1.4) cites a section on joins for a "transitivity of colimits" that it does not state

The route reads "§4.1.1 and the transitivity of colimits through the cone `(B × K)▷ → B▷` (Part
InfinityCategoryFoundations §5.5.11)" (line 861). §5.5.11 there says that the join with a fixed simplicial set
preserves colimits as a functor to simplicial sets under that factor; it contains no statement about colimits in an
∞-category, and no section of this roadmap before §4.1.4 states a transitivity of colimits (that is §7.1.7, three
layers later). The statement itself is safe: its third clause follows, as in the source (Kerodon line 56395–56415),
from §4.1.1 (b), the isomorphism `Fun(K, Fun(B, C)) ≅ Fun(B × K, C)` and the morphism-space definition of §1.1.1,
since precomposition with `[α]` is a homotopy equivalence `Hom_{Fun(B, C)}(G, D_B) → Hom_{Fun(B × K, C)}(F, D_{B × K})`.
Writing the route that way, with "*Needs:* §1.1.1, §4.1.1", removes the pointer that leads nowhere.

## N01 — In the route of §13.1.2 (line 2915), "the comparison with §6.5.3" means Part Straightening §6.5.3; this roadmap's own §6.5.3 is the existence criterion along the projection of a homotopy colimit. Write "Part Straightening §6.5.3", as two lines above.

## N02 — The route of §7.1.2 says "so (1) says that …" and "gives the equivalence with (2)", but statement (a) numbers no conditions; name them ("`F(•, w)` is a `U`-colimit diagram", "the restriction to `(K × L)▷` is one") or number them in (a).

## N03 — §8.3.2 corrects Kerodon's Cor. 7.4.3.8 (the superfluous "regular"), but the Kerodon `version_note` of `sources.toml`, which lists the statements the roadmap corrects, names only the other four; add it there.

## Questions for the author

- §13.2.1 and §13.2.2 remain "no locator; proved here". The question of round 1 stands: naturality of straightening in
  the base and the identification of the adjoints of base change with Kan extensions are in the published literature
  in other models; is there a locator that could stand beside "proved here"? I did not open such a text, so this is a
  question only.

## Record of the adversarial pass

Every Check and Example of the README (72 Check bullets, 24 Example bullets) was recomputed while reading; the rows
below are a sample: the values for statements where a convention, a boundary case or a hypothesis is at stake.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1.1/§1.1.2 limit of the empty diagram | `C = Δ[1]`, `K = ∅` | `Fun(∅, C) = Δ[0]`; `Hom(X, 1) = pt` for `X = 0, 1`; `Hom(1, 0) = ∅` | `1` is the limit, `0` is not; agrees with terminal vertex of `C_{/∅} ≅ C` | none |
| §1.1.2 (a) orientation | `C = Δ[1]`, `u = 0` | `C ×⃗_C {0} = {(0, id)}`; `{0} ×⃗_C C = {(0, id), (1, 0→1)}`, final object over `1` | first orientation is the right one | none |
| §2.1.4 (b) | `X = {a, b}` in `𝒮`, `K = ∅`, `K = ∂Δ[1]` | final object `id_X` of `𝒮_{/X}` has image `X`, not final; `X ×_X X` has 2 points, `X × X` has 4 | connectivity needed; connected, not merely nonempty, for discrete `X` | none |
| §2.2.1 | `⌈·⌉ ⊣ (ℤ ⊆ ℝ)` | `sup ⌈−1/n⌉ = 0 = ⌈0⌉`; `inf ⌈1/n⌉ = 1 ≠ 0` | left adjoint preserves suprema, not infima | none |
| §3.1.5 (c), (e) | `Δ[0] ⊔ Δ[0] → Δ[1]`; `{x<y, z<w, x<w, y<w} → [1]` | `Hom(a, b) = ∅` against `Hom(0, 1) = pt`; cocartesian lifts `x → w`, `y → w`; no morphism `x → z` | converse of (c) needs a cartesian fibration; (e) as stated | none |
| §5.1.1 handedness | `{1} → Δ[1]`, `{0} → Δ[1]` | `{1}`: right cofinal, not left; `Δ[1] → Δ[0]` and `{1} → Δ[0]` left cofinal | no two-out-of-three; agrees with `SSet.stdSimplex.isFinal_const_last` | none |
| §5.2.1 | `{0} → Δ[1]`, `{1} → Δ[1]` | `A◁ ⊔_A B`: `Λ[2, 1] ⊆ Δ[2]` (inner anodyne); `Λ[2, 2] ⊆ Δ[2]` (not an equivalence) | left cofinal exactly for `{0}` | none |
| §5.2.4 | `C = Λ[2, 2]`, `D = {a<c, b<c}` | `2` final, no initial object; `a, b` have no lower bound | existence needs an initial object (source's "final" is a slip) | none |
| §5.3.1 handedness | `{0} → Δ[1]`, `{1} → Δ[1]` | `{0} ×_D D_{/1} = pt`; `{1} ×_D D_{/0} = ∅`; `SSet.comma F X = C ×_D D_{X/}` | left cofinal ↔ `D_{/X}`; `SSet.IsFinal` is right cofinal | none |
| §5.3.6 | `{0} → Δ[1]` over `Δ[1]`; `{1} → Δ[1]` | `{0}`: cartesian (sieve), fiber over `1` is `∅ → pt`, not right cofinal, and the map is not; `{1}`: cocartesian, right cofinal, fiber over `0` fails | cartesian, not cocartesian, is the right hypothesis | none |
| §6.1.1, §6.5.2 | `δ : {0} → Δ[1]` | `K_{/0} = K_{/1} = pt`, `K_{0/} = pt`, `K_{1/} = ∅` | left extension `F(1) ≅ X`; right extension needs a final object | none |
| §7.1.2 (c) | span `Δ[0] ← ∂Δ[1] → Δ[0]` in `𝒮` | pushout is a circle, not `0`-truncated | truncated objects not closed under colimits | none |
| §8.1.3 | `C = ∂Δ[1]`, `Δ[1]`, `Λ[2, 2]` | sections `X × Y`; fiber over `0`; paths `x ⇝ x` in `X` | product, initial value, loop space | route: S01 |
| §8.3.2 singular `λ` | `λ = ℵ_ω`, `C` finite | a finite union of sets of size `< ℵ_ω` has size `< ℵ_ω` | `cf(λ)`-small colimits exist; "regular" in the source is idle | none |
| §8.3.3 (a) | `C = ∅`; `C = Δ[0]` | `∅ ⊆ Ē_v` is an equivalence iff `Ē_v = ∅` iff `Ē_v` initial; fiber over `0` included in `Ē → Δ[1]` is an equivalence iff transport is | (1) ⇔ (2) ⇔ (3) on both | none |
| §9.1.2, §9.1.4 Checks | cospan `Δ[0] → D ← Δ[0]`; `{x<y<z} → [1]` | invertible paths `x ≅ y`; only cartesian section `y → z` | limit is the space of isomorphisms; `Δ[0]` | none |
| §11.2.3 | `N(Set)`, `g : ∅ → ∗`; poset `{a<c, b<c}` | pullback of `id_∗` along `g` is `∅`; `ev₀(u)` not invertible; `Hom_{/c}(b→c, a→c) = ∅` | cartesian, not cocartesian; no pullback functor | none |
| §12.2.2, §12.2.3 Checks | `N(Set)`, `K = ∅`; a Kan complex; `∂Δ[1]` | `id_∅` initial in `Set_{/∅}`, `id_∗` not in `Set_{/∗}`; `ev₁` trivial Kan fibration | weak colimit of the source; converse needs colimits or a final object | none |
| §12.4.3 (and its Lean form) | `K = ∅`; `B(ℤ/2)` in sets and in `𝒮` | `F(1) = ∅` forces `G(1) = ∅`, every `γ` cartesian; sets: 2 points against 1; `𝒮`: `Δ[0] ×_{B(ℤ/2)} Δ[0] = ℤ/2` | true in `𝒮`, false in sets | none |
| §13.1.1 Checks | `A = Δ[0]`, `Δ[1]`, `J` | all functors cocartesian over a point; diagonal sends `0 → 1` to `(0,0) → (1,1)`, not cocartesian for `pr₂`; `{0} → J` has no lift of `0 → 1` | not full, replete | none |
| §13.2.2, Examples | `A → Δ[0]`; `Δ[0] → BG`, `G = ℤ/2` | left adjoint of `X ↦ X × A` is the localization; `Δ[0] ×_{BG} BG_{/∗} = G` | `Δ[1] ↦ Δ[0]`; induction gives two points | none |
| §13.3.2 Check | `f(1) = Δ[0]`, `f(0) = Δ[1]`, transport to `0` | with `σ`: `{a<b, a<c}`, lift at `c` from the initial vertex; without: `{b<a<c}`, from the final vertex | opposition needed | none |

## `Suggested.lean` against the README

All 22 declarations read with their elaborated types (the file has no `variable` block, so no binder can be lost).

| declaration | README | context and binders | instances computed | result |
| --- | --- | --- | --- | --- |
| `constDiagram` | §1.1.1 | `K C : SSet.{u}`, body `curry (snd K C)` | `K = ∅`: the map to `Δ[0]` | definition with body |
| `ExhibitsLimit` | §1.1.1 | `[Quasicategory C]`, `α` an edge of `Fun(K, C)` from the constant diagram to `u` | `K = ∅`: `Hom_C(X, Y) → pt` a weak equivalence for all `X` iff `Y` final | README's condition; `comp : Hom(x, y) ⊗ Hom(y, z) ⟶ Hom(x, z)` at the pin |
| `exists_exhibitsLimit_iff_exists_isLimit` | §1.1.2 (c) | `[Quasicategory C]`, `u`, `Y` explicit | `K = ∅`, `C = Δ[1]`: both sides true for `Y = 1`, false for `Y = 0` | agrees |
| `preservesColimitsOfSize_of_adjunction`, `preservesLimitsOfSize_of_adjunction` | §2.2.1 | `C D : QCat.{max w u}`, `adj : Bicategory.Adjunction F G`; conclusion for `F.hom`, resp. `G.hom` | ceiling adjunction: suprema preserved by the left adjoint | agrees; all universes of indexing sets |
| `IsRelLimitDiagram` | §3.2.1 | `U : D ⟶ E`, `σ : Δ[0] ⋆ K ⟶ D`; no fibration hypothesis, as the docstring says | `E = Δ[0]`: criterion (2) of §1.1.4 | README's predicate for inner `U` |
| `evalAt` | §4.1.1 | `b : B _⦋0⦌` | — | definition with body |
| `hasLimitsOfSize_ihom` | §4.1.1 (c), limits | `B C : SSet.{max w u}`, `[Quasicategory C]`, `[C.HasLimitsOfSize.{w, u}]` | `B = ∅`: `Δ[0]` has all limits | agrees; not a corollary of the colimit form in the file |
| `isColimit_iff_forall_isColimit_evalAt` | §4.1.1 (b) | `[Quasicategory C]`, `hf` pointwise existence | `B = ∅`: `Fun(∅, C) = Δ[0]`, both conjuncts true | agrees |
| `isLeftAdjoint_restriction` | §6.6.3, right form | `[Quasicategory C] [Quasicategory D]`, `hD` over `comma δ b = K_{b/}` | `K = ∅`, `C ≠ ∅`: `hD` says `D` has a final object `t`, constant functor at `t` is final in `Fun(C, D)`; `C = ∅`: identity of `Δ[0]` | agrees |
| `relRightKanExtendedFunctors`, `restrictionToPullback`, `relRightKanExtendable` | §6.6.5 | `P` a predicate on vertices, `U : D ⟶ E` | `P = ⊤`: all functors, all lifting problems; `P = ⊥`: functors with `U`-final values, `G` with pointwise `U`-final lifts | definitions with bodies |
| `exists_trivialFibration_relRightKanExtendedFunctors` | §6.6.5, right form | `[Quasicategory C D E]`, `[CategoricalFibration U]` | `P = ⊤`: `h` an isomorphism; `P = ⊥`, `E = Δ[0]`, `D` without final object, `C ≠ ∅`: both sides empty | agrees |
| `hasLimitsOfSize_spaces`, `hasColimitsOfSize_spaces`, `hasLimitsOfSize_catInfty`, `hasColimitsOfSize_catInfty` | §8.1.3, §8.3.1, §9.1.2, §9.2.1 | `HasLimitsOfSize.{u, u + 1}` of an object of `SSet.{u + 1}`, index `K : SSet.{u}` | class at the pin: `(C : SSet.{max w u})`, `K : SSet.{w}` | "small" in the README's sense; not proved at the pin |
| `IsColimitDiagram`, `IsCartesianTransformation`, `atVertex` | §12.4.3, §12.1.1 | square `Δ[1] ◁ e ≫ γ`: `σ(0,0) = G(x)` over `F(x) → F(y) ← G(y)` | `SSet.IsPullbackSquare` at the pin: cone point `σ(0,0)` over `σ(1,0) → σ(1,1) ← σ(0,1)` | convention matches the README |
| `isColimitDiagram_iff_isCartesianTransformation_spaces` | §12.4.3 | `K : SSet.{u}` lifted to `u + 1`; `hF` on the target, `hγ` on the restriction to `K` | `K = ∅` (row above) | agrees |

Headline theorems (README, "How to read the build"): §1.1.2, §2.2.1, §4.1.1, §5.2.2, §5.3.1, §6.6.3, §6.6.5, §8.1.3,
§8.3.1, §9.1.2, §9.2.1, §10.1.2, §10.1.4, §10.2.1, §10.2.2, §11.2.1, §12.4.3, §13.1.3, §13.4.1. Ten are stated; the
module docstring names each of the others with the carrier it lacks, and §5.2.2 and §5.3.1 with their owner on main.
No declaration follows from the pinned libraries or from another declaration of the file in one step, none restates a
definition, and none mirrors a Check: no padding. No pinned declaration proves any of the twelve theorems (searched by
object: limits of `SSet.spaces`, `SSet.catInfty` and of internal homs, adjunctions in `SSet.QCat.bicategory`, Kan
extension files of the pinned Tau Ceti).

## Dependency check

    depcheck: 35 roadmaps, 148 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. InfinityCategoryFoundations, CartesianFibrations and Straightening are new folders
of one open pull request, AdjointFunctorsAndLocalizations of another, and Part KanQuillen of ModelCategoryTheory a new
folder of a third; Part ModelCategories, EnhancedDerivedSheaves and GeneralizedCohomology are on main. Inside the
roadmap, the forward references in ten *Needs:* lines (§1.1.6 → §1.3.1, §4.1.1 → §4.1.2 and §4.1.3, §7.1.1 → §7.1.5,
§7.3.1 → §7.3.2, §8.2.1 → §8.2.3, §9.2.1 → §9.2.2 and §9.2.3, §12.2.1 → §12.2.2, §12.3.4 → §12.4.3, §13.2.1 and
§13.2.2 → §13.4.1) were followed: none closes a cycle.

## Ownership and duplication

Searched by object in the roadmaps on main, in the open heads available and at the pins. EnhancedDerivedSheaves §E0.4,
§E0.7 and §E3.1 and GeneralizedCohomology §2.11 (on main) state Theorem A with the colimit characterization, limits
as cocartesian sections, relative Kan extension along a full inclusion and the marked-model forms; the README declares
§5.2.2, §5.3.1, §9.1.2, §6.6.5 and Layer 13 as variants with the difference stated, consumes none of them, and
`Suggested.lean` restates none (the Lean file of EnhancedDerivedSheaves states neither Theorem A nor the Kan extension
fibration). The HTT-based family's LimitsAndKanExtensions is an open pull request on the same subject with other
foundations. No name of `Suggested.lean` is declared by a roadmap I could read. These are as in round 1 and go to the
human reviewers below. `additions.json` is empty: the package adds nothing to a supplier.

## Copyright, licences and scope

Wording: 22 Kerodon statements were read in full beside the README's sentences (Prop. 7.1.2.15, Cor. 7.1.8.4,
Prop. 7.2.2.1, Cor. 7.2.2.14, Cor. 7.2.3.14, Prop. 7.3.3.21, Cor. 7.3.6.10, Prop. 7.3.9.3, Prop. 7.4.1.6 with Var.
7.4.1.15, Cor. 7.4.1.21, Prop. 7.4.3.6, Cor. 7.4.3.8, Prop. 7.4.3.11, Cor. 7.4.3.12, Prop. 7.4.3.13, Cor. 7.4.3.14,
Cor. 7.4.3.15, Thm 7.4.5.13, Cor. 7.6.1.25, Cor. 7.6.5.14, Prop. 7.6.6.15, Thm 7.7.6.1) and three passages of
Cisinski–Nguyen (Cor. 7.4, 8.15, Thm 8.16) beside §13.4.1, §13.1.1 and §13.1.3. The README's statements are
rearranged and reworded; what coincides is lists of hypotheses and enumerated conditions that can be written in one
way (the conditions of §8.3.5 against Kerodon line 61326–61334). No proof plan follows a source's proof sentence by
sentence. Arrangement: as recorded in round 1, Layers 1–4 ↔ 7.1, 5 ↔ 7.2, 6–7 ↔ 7.3, 8–9 ↔ 7.4, 10 ↔ 7.5, 11 ↔ 7.6,
12 ↔ 7.7, 13 ↔ nothing: thirteen layers against seven sections, in an order the *Needs:* lines force (Layer 5 needs
Layers 1–3, Layer 6 needs §5.2 and §5.3, Layer 8 needs §6.6.2 and §7.1.7, Layer 9 needs §8.1.4 and §8.1.5, Layer 10
needs Layers 8–9, Layer 12 needs §8.3.3 and §11.2). One level down, 3.1–3.3 ↔ 7.1.5–7.1.7, 4.1–4.3 ↔ 7.1.8–7.1.10,
5.1–5.3 ↔ 7.2.1–7.2.3, 6.1–6.6 ↔ 7.3.1–7.3.6, 8.1–8.3 ↔ 7.4.1–7.4.3 and others, 29 of 44 sections; both passes of
round 1 referred this to the human reviewers and I do the same. Reuse: no table, figure or list of exercises is taken
over; the Checks and Examples are the README's own computations.

Source independence: 25 passages compared with 2 sources (Kerodon 22 statements read in full beside the README's sentences, Cisinski–Nguyen 3), and 18 Higher Topos Theory locators checked by number and printed page; none shared beyond formulaic lists of hypotheses (the longest, condition (4) of §8.3.5, about a dozen words); largest share Kerodon, 579 of about 604 locators; contents compared with Kerodon chapter 7: thirteen layers against seven sections, not one to one, in an order the *Needs:* lines force; 29 of the 44 numbered sections run parallel to its subsections, referred to the human reviewers as in round 1.

Research link: Layers 1–12 state the limit, cofinality, Kan extension and descent theory of Lurie (*Higher Topos Theory*, 2009; Kerodon, chapter 7), which the family's planned Yoneda and presentability Parts build on; Layer 13 is the straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16). Rests on the README's "Downstream consumers" and the sources read.

## Supplier citations

One row per item of a *Needs:* line that cites another roadmap (478 rows). Each cited section was looked up at the
head of the open pull request that adds its roadmap, or on main for Part ModelCategories. "yes" means that I read the
cited statement in full this round and it covers the use; "yes*" that the section exists under that id and its
heading and opening sentence are the statement the README's own contract line names for it (all 234 distinct
sections were compared in this way); "no" is explained in the remark named in the note.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
|§1.1.1|InfinityCategoryFoundations §7.2|yes|yes*||
|§1.1.1|InfinityCategoryFoundations §7.3|yes|yes*||
|§1.1.1|InfinityCategoryFoundations §10.1|yes|yes*||
|§1.1.1|InfinityCategoryFoundations §10.4.6|yes|yes*||
|§1.1.1|InfinityCategoryFoundations §10.4.8|yes|yes*||
|§1.1.1|InfinityCategoryFoundations §12.1|yes|yes*||
|§1.1.2|InfinityCategoryFoundations §10.2.1|yes|yes*||
|§1.1.2|InfinityCategoryFoundations §10.3.1|yes|yes*||
|§1.1.2|InfinityCategoryFoundations §10.3.6|yes|yes*||
|§1.1.2|InfinityCategoryFoundations §10.3.9|yes|yes||
|§1.1.2|InfinityCategoryFoundations §11.3.1|yes|yes*||
|§1.1.2|InfinityCategoryFoundations §11.3.6|yes|yes*||
|§1.1.3|InfinityCategoryFoundations §11.3.9|yes|yes*||
|§1.1.4|InfinityCategoryFoundations §5.6.4|yes|yes*||
|§1.1.4|InfinityCategoryFoundations §7.3|yes|yes*||
|§1.1.4|CartesianFibrations §2.2.6|yes|yes||
|§1.1.5|InfinityCategoryFoundations §7.2|yes|yes*||
|§1.1.5|InfinityCategoryFoundations §10.1|yes|yes*||
|§1.1.6|InfinityCategoryFoundations §11.2.1|yes|yes*||
|§1.1.6|InfinityCategoryFoundations §11.2.3|yes|yes*||
|§1.1.6|InfinityCategoryFoundations §11.2.7|yes|yes*||
|§1.1.6|InfinityCategoryFoundations §11.2.8|yes|yes*||
|§1.2.1|InfinityCategoryFoundations §6.1|yes|yes*||
|§1.2.1|InfinityCategoryFoundations §7.7|yes|yes*||
|§1.2.1|InfinityCategoryFoundations §10.3.3|yes|yes*||
|§1.2.1|InfinityCategoryFoundations §10.3.9|yes|yes||
|§1.2.2|AdjointFunctorsAndLocalizations §2.1.2|yes|yes*||
|§1.2.2|AdjointFunctorsAndLocalizations §2.2.2|yes|yes*||
|§1.2.2|AdjointFunctorsAndLocalizations §6.1.1|yes|yes*||
|§1.2.2|AdjointFunctorsAndLocalizations §6.1.2|yes|yes*||
|§1.3.1|InfinityCategoryFoundations §10.4.1|yes|yes*||
|§1.3.1|InfinityCategoryFoundations §10.4.6|yes|yes*||
|§1.3.2|InfinityCategoryFoundations §1.1|yes|yes*||
|§1.3.2|InfinityCategoryFoundations §7.7|yes|yes*||
|§1.3.2|InfinityCategoryFoundations §10.5.2|yes|yes*||
|§1.3.2|InfinityCategoryFoundations §10.5.6|yes|yes*||
|§1.3.2|InfinityCategoryFoundations §10.5.7|yes|yes*||
|§1.3.2|Straightening §3.1.1|yes|yes*||
|§1.3.2|Straightening §3.1.2|yes|yes*||
|§1.3.2|Straightening §3.1.4|yes|yes*||
|§1.3.3|InfinityCategoryFoundations §14.1|yes|yes*||
|§1.3.3|InfinityCategoryFoundations §14.2|yes|yes*||
|§1.3.3|Straightening §3.1.6|yes|yes*||
|§1.3.4|InfinityCategoryFoundations §11.3.20|yes|yes||
|§1.3.4|InfinityCategoryFoundations §14.3|yes|yes*||
|§1.3.5|InfinityCategoryFoundations §10.5.8|yes|yes*||
|§2.1.2|InfinityCategoryFoundations §7.3|yes|yes*||
|§2.1.2|InfinityCategoryFoundations §7.7|yes|yes*||
|§2.1.2|InfinityCategoryFoundations §10.1.5|yes|yes*||
|§2.1.3|InfinityCategoryFoundations §12.1|yes|yes*||
|§2.1.4|InfinityCategoryFoundations §3.1|yes|yes*||
|§2.1.4|InfinityCategoryFoundations §5.6.6|yes|yes*||
|§2.1.4|InfinityCategoryFoundations §11.2.8|yes|yes*||
|§2.1.4|InfinityCategoryFoundations §11.2.10|yes|yes*||
|§2.1.4|InfinityCategoryFoundations §11.2.16|yes|yes||
|§2.1.4|InfinityCategoryFoundations §11.3.6|yes|yes*||
|§2.1.4|InfinityCategoryFoundations §11.3.16|yes|yes*||
|§2.1.4|InfinityCategoryFoundations §11.3.21|yes|yes*||
|§2.1.5|InfinityCategoryFoundations §12.1|yes|yes*||
|§2.2.1|AdjointFunctorsAndLocalizations §2.1.2|yes|yes*||
|§2.2.1|AdjointFunctorsAndLocalizations §2.2.1|yes|yes||
|§2.2.1|AdjointFunctorsAndLocalizations §3.1.1|yes|yes*||
|§2.2.1|AdjointFunctorsAndLocalizations §6.1.4|yes|yes||
|§2.2.1|InfinityCategoryFoundations §11.3.1|yes|yes*||
|§2.2.3|InfinityCategoryFoundations §5.6.4|yes|yes*||
|§2.2.3|InfinityCategoryFoundations §5.6.8|yes|yes||
|§2.2.4|AdjointFunctorsAndLocalizations §4.1.2|yes|yes*||
|§2.2.4|AdjointFunctorsAndLocalizations §4.1.4|yes|yes||
|§2.2.4|AdjointFunctorsAndLocalizations §4.2.4|yes|yes*||
|§2.2.4|InfinityCategoryFoundations §11.3.9|yes|yes*||
|§3.1.1|InfinityCategoryFoundations §10.1|yes|yes*||
|§3.1.1|InfinityCategoryFoundations §10.1.5|yes|yes*||
|§3.1.1|InfinityCategoryFoundations §12.1|yes|yes*||
|§3.1.2|InfinityCategoryFoundations §10.4.8|yes|yes*||
|§3.1.3|AdjointFunctorsAndLocalizations §4.1.2|yes|yes*||
|§3.1.3|AdjointFunctorsAndLocalizations §4.2.4|yes|yes*||
|§3.1.3|AdjointFunctorsAndLocalizations §9.1.2|yes|yes||
|§3.1.3|InfinityCategoryFoundations §7.1|yes|yes*||
|§3.1.3|InfinityCategoryFoundations §12.3.1|yes|yes*||
|§3.1.4|InfinityCategoryFoundations §5.6.4|yes|yes*||
|§3.1.4|InfinityCategoryFoundations §7.3|yes|yes*||
|§3.1.4|InfinityCategoryFoundations §10.4.2|yes|yes*||
|§3.1.4|CartesianFibrations §2.2.6|yes|yes||
|§3.1.5|CartesianFibrations §1.2.1|yes|yes*||
|§3.1.5|CartesianFibrations §1.3.1|yes|yes*||
|§3.1.5|CartesianFibrations §3.1|yes|yes*||
|§3.2.1|InfinityCategoryFoundations §5.5|yes|yes*||
|§3.2.1|InfinityCategoryFoundations §5.6.4|yes|yes*||
|§3.2.1|InfinityCategoryFoundations §7.3|yes|yes*||
|§3.2.3|InfinityCategoryFoundations §10.1.1|yes|yes*||
|§3.2.3|CartesianFibrations §1.4|yes|yes*||
|§3.2.4|InfinityCategoryFoundations §5.2|yes|yes*||
|§3.2.5|InfinityCategoryFoundations §2.1|yes|yes*||
|§3.2.5|InfinityCategoryFoundations §5.6.4|yes|yes*||
|§3.2.5|InfinityCategoryFoundations §10.1.11|yes|yes*||
|§3.2.5|InfinityCategoryFoundations §10.4.3|yes|yes||
|§3.2.5|CartesianFibrations §2.2.6|yes|yes||
|§3.3.1|CartesianFibrations §1.1.1|yes|yes*||
|§3.3.1|CartesianFibrations §1.1.2|yes|yes*||
|§3.3.1|InfinityCategoryFoundations §5.6.8|yes|yes||
|§3.3.3|InfinityCategoryFoundations §8.2|yes|yes*||
|§3.3.4|CartesianFibrations §1.2.12|yes|yes*||
|§3.3.4|CartesianFibrations §2.1.1|yes|yes*||
|§3.3.4|CartesianFibrations §3.1|yes|yes*||
|§3.3.5|CartesianFibrations §1.3.1|yes|yes*||
|§3.3.5|CartesianFibrations §1.3.3|yes|yes*||
|§4.1.2|InfinityCategoryFoundations §5.5.1|yes|yes*||
|§4.1.2|InfinityCategoryFoundations §5.6.2|yes|yes*||
|§4.1.2|InfinityCategoryFoundations §6.1|yes|yes*||
|§4.1.4|InfinityCategoryFoundations §5.5.11|yes|no|C01: the join preserves colimits; no transitivity of colimits is stated there|
|§4.2.1|InfinityCategoryFoundations §10.3.1|yes|yes*||
|§4.2.1|InfinityCategoryFoundations §10.3.2|yes|yes*||
|§4.2.2|InfinityCategoryFoundations §8.2.1|yes|yes*||
|§4.2.2|InfinityCategoryFoundations §8.2.2|yes|yes*||
|§4.2.2|InfinityCategoryFoundations §8.2.4|yes|yes*||
|§4.2.2|InfinityCategoryFoundations §8.3.7|yes|yes||
|§4.3.2|CartesianFibrations §2.1.1|yes|yes*||
|§4.3.2|CartesianFibrations §3.1|yes|yes*||
|§5.1.1|InfinityCategoryFoundations §9.3.1|yes|yes*||
|§5.1.1|InfinityCategoryFoundations §9.3.2|yes|yes||
|§5.1.1|InfinityCategoryFoundations §9.3.3|yes|yes||
|§5.1.1|InfinityCategoryFoundations §9.3.5|yes|yes||
|§5.1.1|InfinityCategoryFoundations §9.3.6|yes|yes||
|§5.1.1|InfinityCategoryFoundations §9.5.5|yes|yes||
|§5.1.1|InfinityCategoryFoundations §11.3.14|yes|yes||
|§5.1.2|InfinityCategoryFoundations §1.1|yes|yes*||
|§5.1.2|InfinityCategoryFoundations §5.3|yes|yes*||
|§5.1.2|InfinityCategoryFoundations §8.2.23|yes|yes*||
|§5.1.2|InfinityCategoryFoundations §8.2.31|yes|yes*||
|§5.1.2|InfinityCategoryFoundations §9.3.2|yes|yes||
|§5.1.2|InfinityCategoryFoundations §9.3.6|yes|yes||
|§5.1.2|InfinityCategoryFoundations §9.5.5|yes|yes||
|§5.1.2|InfinityCategoryFoundations §7.4|yes|yes*||
|§5.1.3|AdjointFunctorsAndLocalizations §8.1.2|yes|yes*||
|§5.1.3|AdjointFunctorsAndLocalizations §8.1.3|yes|yes*||
|§5.1.3|AdjointFunctorsAndLocalizations §12.1.1|yes|yes||
|§5.1.3|AdjointFunctorsAndLocalizations §13.2.4|yes|yes||
|§5.2.1|InfinityCategoryFoundations §8.2.23|yes|yes*||
|§5.2.1|InfinityCategoryFoundations §8.2.24|yes|yes*||
|§5.2.1|InfinityCategoryFoundations §9.3.4|yes|yes*||
|§5.2.1|InfinityCategoryFoundations §9.6|yes|yes*||
|§5.2.1|InfinityCategoryFoundations §10.2.2|yes|yes*||
|§5.2.1|InfinityCategoryFoundations §10.2.4|yes|yes*||
|§5.2.2|InfinityCategoryFoundations §8.2.25|yes|yes||
|§5.2.2|InfinityCategoryFoundations §10.3.3|yes|yes*||
|§5.2.3|InfinityCategoryFoundations §8.2.31|yes|yes*||
|§5.2.4|CartesianFibrations §1.1.1|yes|yes*||
|§5.3.1|InfinityCategoryFoundations §9.3.4|yes|yes*||
|§5.3.1|InfinityCategoryFoundations §9.6|yes|yes*||
|§5.3.1|InfinityCategoryFoundations §10.3.9|yes|yes||
|§5.3.3|AdjointFunctorsAndLocalizations §4.2.4|yes|yes*||
|§5.3.3|AdjointFunctorsAndLocalizations §6.1.3|yes|yes||
|§5.3.3|InfinityCategoryFoundations §11.3.15|yes|yes*||
|§5.3.4|InfinityCategoryFoundations §11.3.14|yes|yes||
|§5.3.4|CartesianFibrations §1.3.1|yes|yes*||
|§5.3.4|CartesianFibrations §4.3.2|yes|yes*||
|§5.3.4|CartesianFibrations §4.3.9|yes|yes*||
|§5.3.4|CartesianFibrations §6.1.1|yes|yes||
|§5.3.4|CartesianFibrations §6.1.2|yes|yes*||
|§5.3.5|InfinityCategoryFoundations §9.3.6|yes|yes||
|§5.3.5|InfinityCategoryFoundations §9.5.5|yes|yes||
|§5.3.6|CartesianFibrations §1.3.1|yes|yes*||
|§6.1.1|InfinityCategoryFoundations §10.3.6|yes|yes*||
|§6.1.1|InfinityCategoryFoundations §10.3.9|yes|yes||
|§6.1.1|InfinityCategoryFoundations §12.1|yes|yes*||
|§6.1.2|InfinityCategoryFoundations §10.3.3|yes|yes*||
|§6.1.2|InfinityCategoryFoundations §12.1|yes|yes*||
|§6.2.1|InfinityCategoryFoundations §5.5.12|yes|yes*||
|§6.2.1|InfinityCategoryFoundations §5.5.17|yes|yes*||
|§6.2.2|InfinityCategoryFoundations §7.2|yes|yes*||
|§6.2.2|InfinityCategoryFoundations §10.3.9|yes|yes||
|§6.2.3|CartesianFibrations §3.1|yes|yes*||
|§6.2.3|CartesianFibrations §3.2|yes|yes*||
|§6.3.2|AdjointFunctorsAndLocalizations §4.1.2|yes|yes*||
|§6.3.2|AdjointFunctorsAndLocalizations §4.2.4|yes|yes*||
|§6.3.2|AdjointFunctorsAndLocalizations §6.1.3|yes|yes||
|§6.3.2|CartesianFibrations §1.1.1|yes|yes*||
|§6.3.3|InfinityCategoryFoundations §10.3.10|yes|yes*||
|§6.4.1|CartesianFibrations §3.2|yes|yes*||
|§6.4.2|CartesianFibrations §3.2|yes|yes*||
|§6.4.2|InfinityCategoryFoundations §7.1|yes|yes*||
|§6.5.1|CartesianFibrations §3.2|yes|yes*||
|§6.5.1|CartesianFibrations §7.4|yes|yes*||
|§6.5.1|InfinityCategoryFoundations §10.3.1|yes|yes*||
|§6.5.1|InfinityCategoryFoundations §10.3.9|yes|yes||
|§6.5.2|InfinityCategoryFoundations §7.6|yes|yes*||
|§6.5.3|CartesianFibrations §4.2.1|yes|yes*||
|§6.5.3|CartesianFibrations §6.1.1|yes|yes||
|§6.5.4|CartesianFibrations §1.3.1|yes|yes*||
|§6.6.1|InfinityCategoryFoundations §2.1|yes|yes*||
|§6.6.1|InfinityCategoryFoundations §10.1.8|yes|yes*||
|§6.6.1|InfinityCategoryFoundations §10.1.9|yes|yes*||
|§6.6.2|InfinityCategoryFoundations §10.1|yes|yes*||
|§6.6.2|InfinityCategoryFoundations §10.4.8|yes|yes*||
|§6.6.3|AdjointFunctorsAndLocalizations §2.1.2|yes|yes*||
|§6.6.3|AdjointFunctorsAndLocalizations §2.2.1|yes|yes||
|§6.6.3|AdjointFunctorsAndLocalizations §6.1.1|yes|yes*||
|§6.6.3|AdjointFunctorsAndLocalizations §6.1.2|yes|yes*||
|§6.6.5|InfinityCategoryFoundations §7.2|yes|yes*||
|§6.6.5|InfinityCategoryFoundations §7.3|yes|yes*||
|§6.6.5|InfinityCategoryFoundations §8.3.4|yes|yes*||
|§7.1.1|InfinityCategoryFoundations §2.1|yes|yes*||
|§7.1.3|InfinityCategoryFoundations §7.6|yes|yes*||
|§7.1.5|InfinityCategoryFoundations §2.1|yes|yes*||
|§7.1.5|InfinityCategoryFoundations §5.6.4|yes|yes*||
|§7.1.5|InfinityCategoryFoundations §7.6|yes|yes*||
|§7.1.5|InfinityCategoryFoundations §10.4.3|yes|yes||
|§7.1.5|CartesianFibrations §2.2.6|yes|yes||
|§7.1.7|CartesianFibrations §3.2|yes|yes*||
|§7.2.1|InfinityCategoryFoundations §8.3.10|yes|yes*||
|§7.2.1|InfinityCategoryFoundations §8.3.11|yes|yes*||
|§7.2.1|InfinityCategoryFoundations §8.3.12|yes|yes*||
|§7.2.1|InfinityCategoryFoundations §8.3.13|yes|yes*||
|§7.3.1|CartesianFibrations §1.3.1|yes|yes*||
|§7.3.1|CartesianFibrations §3.1|yes|yes*||
|§7.3.2|CartesianFibrations §1.2.1|yes|yes*||
|§8.1.1|InfinityCategoryFoundations §1.1|yes|yes*||
|§8.1.1|InfinityCategoryFoundations §10.1.1|yes|yes*||
|§8.1.1|InfinityCategoryFoundations §11.2.5|yes|yes*||
|§8.1.1|InfinityCategoryFoundations §14.2|yes|yes*||
|§8.1.1|Straightening §3.1.4|yes|yes*||
|§8.1.1|Straightening §3.1.6|yes|yes*||
|§8.1.2|Straightening §4.1.5|yes|yes*||
|§8.1.2|Straightening §4.2.1|yes|yes*||
|§8.1.2|Straightening §4.3.12|yes|yes*||
|§8.1.2|CartesianFibrations §2.2.6|yes|yes||
|§8.1.2|CartesianFibrations §4.2.11|yes|yes*||
|§8.1.2|CartesianFibrations §4.2.19|yes|yes*||
|§8.1.2|InfinityCategoryFoundations §10.3.1|yes|yes*||
|§8.1.2|InfinityCategoryFoundations §10.3.9|yes|yes||
|§8.1.3|InfinityCategoryFoundations §5.4|yes|yes*||
|§8.1.3|InfinityCategoryFoundations §14.0.3|yes|yes||
|§8.1.3|InfinityCategoryFoundations §14.2|yes|yes*||
|§8.1.3|InfinityCategoryFoundations §14.4|yes|yes*||
|§8.1.3|CartesianFibrations §2.1.10|yes|no|S01: total ∞-category of a locally cartesian isofibration, regular κ; the step needs §7.5.9|
|§8.1.3|Straightening §3.0.1|yes|yes||
|§8.1.3|Straightening §4.1.5|yes|yes*||
|§8.1.4|Straightening §4.3.12|yes|yes*||
|§8.1.5|Straightening §5.7.1|yes|yes*||
|§8.1.5|Straightening §5.7.9|yes|yes*||
|§8.1.5|InfinityCategoryFoundations §14.3|yes|yes*||
|§8.1.5|AdjointFunctorsAndLocalizations §9.2.1|yes|yes*||
|§8.2.1|InfinityCategoryFoundations §5.4|yes|yes*||
|§8.2.2|Straightening §4.1.1|yes|yes*||
|§8.2.2|Straightening §4.3.12|yes|yes*||
|§8.3.1|CartesianFibrations §4.2.11|yes|yes*||
|§8.3.1|CartesianFibrations §6.3.2|yes|yes||
|§8.3.1|CartesianFibrations §6.3.4|yes|yes||
|§8.3.1|InfinityCategoryFoundations §7.7.3|yes|yes*||
|§8.3.1|Straightening §3.0.1|yes|yes||
|§8.3.2|CartesianFibrations §7.5.8|yes|yes||
|§8.3.2|InfinityCategoryFoundations §14.1|yes|yes*||
|§8.3.2|InfinityCategoryFoundations §14.2|yes|yes*||
|§8.3.3|CartesianFibrations §6.3.1|yes|yes*||
|§8.3.3|CartesianFibrations §6.3.2|yes|yes||
|§8.3.3|CartesianFibrations §6.3.4|yes|yes||
|§8.3.3|CartesianFibrations §7.5.8|yes|yes||
|§8.3.3|InfinityCategoryFoundations §7.3.3|yes|yes*||
|§8.3.3|InfinityCategoryFoundations §8.2.6|yes|yes*||
|§8.3.3|InfinityCategoryFoundations §8.2.14|yes|yes*||
|§8.3.3|InfinityCategoryFoundations §10.3.2|yes|yes*||
|§8.3.3|InfinityCategoryFoundations §14.1|yes|yes*||
|§8.3.3|InfinityCategoryFoundations §14.2|yes|yes*||
|§8.3.4|AdjointFunctorsAndLocalizations §4.4.1|yes|yes||
|§8.3.4|Straightening §3.1.4|yes|yes*||
|§8.3.5|Straightening §5.7.9|yes|yes*||
|§8.3.5|InfinityCategoryFoundations §11.3.15|yes|yes*||
|§8.3.5|InfinityCategoryFoundations §14.0.3|yes|yes||
|§9.1.1|CartesianFibrations §4.1|yes|yes*||
|§9.1.1|Straightening §3.1.6|yes|yes*||
|§9.1.1|Straightening §4.2.6|yes|yes*||
|§9.1.1|Straightening §4.2.7|yes|yes*||
|§9.1.1|Straightening §4.3.8|yes|yes*||
|§9.1.1|Straightening §4.3.13|yes|yes*||
|§9.1.1|Straightening §5.7.5|yes|yes*||
|§9.1.1|Straightening §5.8.1|yes|yes*||
|§9.1.2|Straightening §3.0.1|yes|yes||
|§9.1.2|Straightening §3.1.1|yes|yes*||
|§9.1.2|Straightening §3.1.2|yes|yes*||
|§9.1.2|Straightening §3.1.6|yes|yes*||
|§9.1.2|Straightening §4.1.1|yes|yes*||
|§9.1.2|Straightening §4.2.1|yes|yes*||
|§9.1.2|Straightening §4.3.11|yes|yes*||
|§9.1.2|CartesianFibrations §2.1.10|yes|no|S01: total ∞-category of a locally cartesian isofibration, regular κ; the step needs §7.5.9|
|§9.1.2|CartesianFibrations §6.1.4|yes|yes*||
|§9.1.2|CartesianFibrations §6.1.8|yes|yes*||
|§9.1.2|InfinityCategoryFoundations §14.0.3|yes|yes||
|§9.1.4|Straightening §7.2.6|yes|yes*||
|§9.1.4|Straightening §7.2.7|yes|yes*||
|§9.1.4|Straightening §7.2.8|yes|yes*||
|§9.1.4|Straightening §7.3.1|yes|yes*||
|§9.1.4|Straightening §7.3.3|yes|yes*||
|§9.2.1|Straightening §3.0.1|yes|yes||
|§9.2.1|Straightening §4.1.1|yes|yes*||
|§9.2.1|Straightening §4.2.4|yes|yes*||
|§9.2.1|CartesianFibrations §4.2.11|yes|yes*||
|§9.2.2|CartesianFibrations §1.3.1|yes|yes*||
|§9.2.2|CartesianFibrations §1.3.18|yes|yes*||
|§9.2.2|CartesianFibrations §3.2|yes|yes*||
|§9.2.3|InfinityCategoryFoundations §5.2|yes|yes*||
|§9.2.3|InfinityCategoryFoundations §10.4.10|yes|yes*||
|§9.2.3|InfinityCategoryFoundations §11.3.1|yes|yes*||
|§9.2.3|CartesianFibrations §1.2.1|yes|yes*||
|§9.2.3|CartesianFibrations §6.2.6|yes|yes*||
|§9.2.3|CartesianFibrations §6.3.1|yes|yes*||
|§9.2.3|CartesianFibrations §6.3.5|yes|yes||
|§9.2.3|Straightening §3.1.2|yes|yes*||
|§9.2.3|Straightening §4.3.8|yes|yes*||
|§9.2.3|Straightening §4.3.13|yes|yes*||
|§9.2.3|AdjointFunctorsAndLocalizations §8.1.2|yes|yes*||
|§9.2.3|AdjointFunctorsAndLocalizations §8.1.3|yes|yes*||
|§9.2.3|AdjointFunctorsAndLocalizations §8.1.5|yes|yes*||
|§9.2.3|AdjointFunctorsAndLocalizations §11.1.4|yes|yes||
|§9.2.5|AdjointFunctorsAndLocalizations §8.2.7|yes|yes||
|§9.2.5|Straightening §3.1.6|yes|yes*||
|§10.1.1|CartesianFibrations §4.2.11|yes|yes*||
|§10.1.1|CartesianFibrations §4.2.14|yes|yes*||
|§10.1.1|CartesianFibrations §4.2.16|yes|yes*||
|§10.1.1|CartesianFibrations §4.2.17|yes|yes*||
|§10.1.1|InfinityCategoryFoundations §5.4|yes|yes*||
|§10.1.2|CartesianFibrations §4.2.19|yes|yes*||
|§10.1.2|Straightening §4.2.4|yes|yes*||
|§10.1.3|InfinityCategoryFoundations §8.3.1|yes|yes*||
|§10.1.3|InfinityCategoryFoundations §8.3.4|yes|yes*||
|§10.1.3|InfinityCategoryFoundations §8.3.6|yes|yes*||
|§10.1.3|CartesianFibrations §4.1|yes|yes*||
|§10.1.3|CartesianFibrations §4.3.2|yes|yes*||
|§10.1.3|CartesianFibrations §4.3.10|yes|yes*||
|§10.1.4|InfinityCategoryFoundations §8.2.2|yes|yes*||
|§10.1.4|InfinityCategoryFoundations §8.2.4|yes|yes*||
|§10.1.4|Straightening §3.1.2|yes|yes*||
|§10.2.1|CartesianFibrations §4.2.1|yes|yes*||
|§10.2.1|CartesianFibrations §4.2.3|yes|yes*||
|§10.2.1|CartesianFibrations §4.3.10|yes|yes*||
|§10.2.2|CartesianFibrations §4.3.1|yes|yes*||
|§10.2.2|CartesianFibrations §4.3.10|yes|yes*||
|§10.2.2|AdjointFunctorsAndLocalizations §8.1.3|yes|yes*||
|§10.2.3|CartesianFibrations §4.2.1|yes|yes*||
|§10.2.3|CartesianFibrations §4.2.3|yes|yes*||
|§10.2.3|CartesianFibrations §4.2.4|yes|yes*||
|§10.2.3|CartesianFibrations §4.2.8|yes|yes*||
|§10.2.3|CartesianFibrations §4.2.9|yes|yes*||
|§10.2.3|ModelCategoryTheory, Part ModelCategories §6.1.2|yes|yes||
|§10.2.3|ModelCategoryTheory, Part ModelCategories §6.1.4|yes|yes||
|§10.2.3|ModelCategoryTheory, Part KanQuillen §1.2.1|yes|yes||
|§10.2.3|ModelCategoryTheory, Part KanQuillen §1.2.2|yes|yes||
|§10.2.3|InfinityCategoryFoundations §7.6.1|yes|yes*||
|§10.3.1|ModelCategoryTheory, Part ModelCategories §3.1.1|yes|yes||
|§10.3.1|ModelCategoryTheory, Part ModelCategories §3.1.4|yes|yes||
|§10.3.1|ModelCategoryTheory, Part ModelCategories §6.1.2|yes|yes||
|§10.3.1|ModelCategoryTheory, Part ModelCategories §6.1.4|yes|yes||
|§10.3.1|ModelCategoryTheory, Part KanQuillen §1.2.1|yes|yes||
|§10.3.1|InfinityCategoryFoundations §7.6.1|yes|yes*||
|§10.3.1|InfinityCategoryFoundations §7.7|yes|yes*||
|§10.3.1|InfinityCategoryFoundations §8.3.2|yes|yes*||
|§11.1.1|InfinityCategoryFoundations §10.1.1|yes|yes*||
|§11.1.1|InfinityCategoryFoundations §10.4.7|yes|yes*||
|§11.1.1|InfinityCategoryFoundations §10.5.6|yes|yes*||
|§11.1.1|Straightening §3.1.2|yes|yes*||
|§11.2.1|InfinityCategoryFoundations §2.1|yes|yes*||
|§11.2.1|InfinityCategoryFoundations §2.2|yes|yes*||
|§11.2.2|InfinityCategoryFoundations §6.1|yes|yes*||
|§11.2.2|InfinityCategoryFoundations §8.2.24|yes|yes*||
|§11.2.2|InfinityCategoryFoundations §8.2.31|yes|yes*||
|§11.2.2|InfinityCategoryFoundations §10.3.11|yes|yes||
|§11.2.3|CartesianFibrations §1.3.3|yes|yes*||
|§11.2.3|CartesianFibrations §2.1.1|yes|yes*||
|§11.2.3|CartesianFibrations §7.4.3|yes|yes||
|§11.2.3|CartesianFibrations §7.4.4|yes|yes||
|§11.2.3|CartesianFibrations §7.4.5|yes|yes||
|§11.2.3|InfinityCategoryFoundations §5.6.6|yes|yes*||
|§11.2.3|InfinityCategoryFoundations §10.3.1|yes|yes*||
|§11.2.3|InfinityCategoryFoundations §10.3.9|yes|yes||
|§11.2.3|AdjointFunctorsAndLocalizations §2.2.2|yes|yes*||
|§11.2.3|AdjointFunctorsAndLocalizations §2.2.3|yes|yes*||
|§11.2.3|AdjointFunctorsAndLocalizations §5.1.2|yes|yes||
|§11.2.3|AdjointFunctorsAndLocalizations §5.2.1|yes|yes||
|§11.3.1|InfinityCategoryFoundations §2.1|yes|yes*||
|§11.4.1|InfinityCategoryFoundations §1.1|yes|yes*||
|§11.4.1|InfinityCategoryFoundations §7.6.3|yes|yes||
|§11.4.1|InfinityCategoryFoundations §7.7.3|yes|yes*||
|§11.4.1|InfinityCategoryFoundations §8.2.1|yes|yes*||
|§11.4.1|InfinityCategoryFoundations §8.3.3|yes|yes*||
|§11.4.1|InfinityCategoryFoundations §8.3.7|yes|yes||
|§11.4.1|InfinityCategoryFoundations §13.3.7|yes|yes*||
|§11.5.1|InfinityCategoryFoundations §8.2.31|yes|yes*||
|§11.5.1|InfinityCategoryFoundations §14.1|yes|yes*||
|§12.2.1|CartesianFibrations §1.3.1|yes|yes*||
|§12.2.1|CartesianFibrations §1.3.13|yes|yes*||
|§12.2.1|InfinityCategoryFoundations §10.3.1|yes|yes*||
|§12.2.1|InfinityCategoryFoundations §10.3.9|yes|yes||
|§12.2.2|InfinityCategoryFoundations §10.3.9|yes|yes||
|§12.2.3|InfinityCategoryFoundations §10.3.9|yes|yes||
|§12.3.1|AdjointFunctorsAndLocalizations §2.1.2|yes|yes*||
|§12.3.1|AdjointFunctorsAndLocalizations §2.2.2|yes|yes*||
|§12.3.1|AdjointFunctorsAndLocalizations §2.2.3|yes|yes*||
|§12.3.1|AdjointFunctorsAndLocalizations §6.1.1|yes|yes*||
|§12.3.1|AdjointFunctorsAndLocalizations §6.1.4|yes|yes||
|§12.3.3|InfinityCategoryFoundations §11.3.25|yes|yes*||
|§12.3.3|Straightening §5.8.3|yes|yes*||
|§12.3.4|Straightening §3.1.6|yes|yes*||
|§12.3.4|InfinityCategoryFoundations §14.0.3|yes|yes||
|§12.4.1|InfinityCategoryFoundations §1.1|yes|yes*||
|§12.4.1|InfinityCategoryFoundations §5.3|yes|yes*||
|§12.4.1|InfinityCategoryFoundations §7.1|yes|yes*||
|§12.4.1|ModelCategoryTheory, Part KanQuillen §2.3.1|yes|yes||
|§12.4.1|ModelCategoryTheory, Part KanQuillen §2.3.3|yes|yes||
|§12.4.2|InfinityCategoryFoundations §2.1|yes|yes*||
|§12.4.2|InfinityCategoryFoundations §5.4|yes|yes*||
|§12.4.4|InfinityCategoryFoundations §2.2.18|yes|yes*||
|§12.4.4|InfinityCategoryFoundations §2.2.19|yes|yes*||
|§12.4.4|Straightening §4.2.4|yes|yes*||
|§12.4.4|Straightening §5.8.3|yes|yes*||
|§13.1.1|Straightening §6.4.4|yes|yes||
|§13.1.1|Straightening §6.4.6|yes|yes||
|§13.1.1|Straightening §6.5.1|yes|yes||
|§13.1.1|Straightening §6.5.2|yes|yes||
|§13.1.1|Straightening §6.5.5|yes|yes*||
|§13.1.1|Straightening §6.7.2|yes|yes||
|§13.1.1|Straightening §6.7.4|yes|yes||
|§13.1.1|Straightening §6.8.1|yes|yes*||
|§13.1.1|InfinityCategoryFoundations §5.1|yes|yes*||
|§13.1.1|InfinityCategoryFoundations §7.2|yes|yes*||
|§13.1.1|InfinityCategoryFoundations §10.1|yes|yes*||
|§13.1.1|InfinityCategoryFoundations §10.3.9|yes|yes||
|§13.1.1|CartesianFibrations §1.2.5|yes|yes*||
|§13.1.1|CartesianFibrations §5.4|yes|yes*||
|§13.1.1|CartesianFibrations §6.3.5|yes|yes||
|§13.1.2|Straightening §6.2.2|yes|yes*||
|§13.1.2|Straightening §6.4.6|yes|yes||
|§13.1.2|Straightening §6.5.2|yes|yes||
|§13.1.2|Straightening §6.5.3|yes|yes||
|§13.1.2|Straightening §6.5.6|yes|yes*||
|§13.1.2|CartesianFibrations §1.2.4|yes|yes*||
|§13.1.2|CartesianFibrations §1.3.1|yes|yes*||
|§13.1.2|CartesianFibrations §1.3.11|yes|yes*||
|§13.1.2|CartesianFibrations §2.1.10|yes|yes||
|§13.1.3|Straightening §6.2.2|yes|yes*||
|§13.1.3|Straightening §6.7.2|yes|yes||
|§13.1.3|Straightening §6.7.3|yes|yes*||
|§13.1.3|InfinityCategoryFoundations §12.1|yes|yes*||
|§13.1.3|InfinityCategoryFoundations §12.3.1|yes|yes*||
|§13.2.1|AdjointFunctorsAndLocalizations §2.1.2|yes|yes*||
|§13.2.1|AdjointFunctorsAndLocalizations §2.2.2|yes|yes*||
|§13.2.1|AdjointFunctorsAndLocalizations §2.2.4|yes|yes||
|§13.2.1|AdjointFunctorsAndLocalizations §6.1.4|yes|yes||
|§13.2.1|Straightening §6.4.6|yes|yes||
|§13.2.1|Straightening §6.7.1|yes|yes*||
|§13.2.1|Straightening §6.7.3|yes|yes*||
|§13.2.1|InfinityCategoryFoundations §7.2|yes|yes*||
|§13.2.1|InfinityCategoryFoundations §8.2.14|yes|yes*||
|§13.2.1|InfinityCategoryFoundations §10.3.9|yes|yes||
|§13.2.1|CartesianFibrations §1.3.3|yes|yes*||
|§13.2.2|AdjointFunctorsAndLocalizations §2.2.2|yes|yes*||
|§13.2.2|AdjointFunctorsAndLocalizations §2.2.3|yes|yes*||
|§13.3.1|Straightening §4.1.1|yes|yes*||
|§13.3.1|Straightening §4.3.11|yes|yes*||
|§13.3.1|Straightening §6.8.1|yes|yes*||
|§13.3.1|Straightening §6.8.4|yes|yes*||
|§13.3.1|Straightening §6.9.3|yes|yes*||
|§13.3.1|Straightening §6.9.4|yes|yes*||
|§13.3.2|Straightening §6.8.1|yes|yes*||
|§13.3.2|Straightening §6.9.3|yes|yes*||
|§13.3.2|Straightening §6.9.6|yes|yes*||
|§13.3.2|Straightening §7.2.6|yes|yes*||
|§13.3.2|Straightening §7.2.7|yes|yes*||
|§13.3.2|Straightening §7.2.8|yes|yes*||
|§13.3.2|Straightening §7.3.1|yes|yes*||
|§13.3.2|Straightening §7.3.3|yes|yes*||
|§13.3.2|Straightening §7.3.5|yes|yes*||
|§13.3.2|CartesianFibrations §1.3.1|yes|yes*||
|§13.3.2|CartesianFibrations §6.3.5|yes|yes||
|§13.4.1|Straightening §6.9.3|yes|yes*||
|§13.4.1|Straightening §6.9.4|yes|yes*||
|§13.4.2|Straightening §3.0.1|yes|yes||
|§13.4.2|Straightening §7.2.6|yes|yes*||
|§13.4.2|Straightening §7.2.7|yes|yes*||
|§13.4.2|Straightening §7.2.8|yes|yes*||

## Verified sound

- Declarations read: 22 of 22 (12 theorems, 10 definitions with bodies), each against its elaborated type and its
  README statement; no `set_option`, no `lemma`, no sorry'd data, 13 occurrences of `sorry` (12 theorems and the
  docstring's mention); every Lean name occurs in the README.
- Targets read: 148 of 148 numbered labels in 44 sections and 13 layers, with every *Needs:* line, every route, the
  conventions, scope, supplier contracts and references (3520 lines).
- Checks tested: 72 Check bullets and 24 Example bullets recomputed; none false, none vacuous.
- Locators verified: 579 Kerodon locators by kind, number and stable tag against the cited PDF, 0 mismatches, 22 of
  them read in full; 18 Higher Topos Theory locators by number and printed page (running heads); 7 Cisinski–Nguyen
  locators by number, 3 read in full. The four slips of Kerodon that the README corrects in the text (Cor. 7.2.2.14,
  Prop. 7.3.3.21 (2), Cor. 7.6.1.25, Cor. 7.6.5.14) and the idle "regular" of Cor. 7.4.3.8 are as the README says.
- Sibling citations checked: 478 *Needs:* items over 234 distinct sections of six suppliers, all present under their
  ids; 58 read in full; 2 do not state what is used (S01, C01).
- Library names: the 88 Mathlib and Tau Ceti names in the README resolve at the pins (namespaces opened for the
  ambiguous ones: `SSet.HasLimitsOfSize.of_iso`, `SSet.comma.cone`, `SSet.comma.coneMap`, `SSet.comma.π`,
  `SSet.slice.IsLimit.isEquivalence`, `SSet.slice.homEquiv`, `SSet.coslice.map`, `SSet.coslice.objEquiv`,
  `SSet.mappingSpace.comp`, `CategoryTheory.Abelian.DoldKan.equivalence`); `SSet.IsPullbackSquare` reads a square
  with cone point `σ(0, 0)` over `σ(1, 0) → σ(1, 1) ← σ(0, 1)`, as §11 and §12.1.1 say.
- Policy: no pull-request number, process word, machine path, gap or "must provide" in the README or the Lean file;
  the change touches only the package folder.

## Not verifiable

- No Lean was run in this pass; elaboration and the elaborated types are those recorded for this head.
- 176 of the 234 supplier sections were compared by id, heading and opening sentence only, and the suppliers'
  proofs not at all. Four of the suppliers are open pull requests whose numbering can still move.
- The routes marked "Kerodon's" were checked for their inputs, not for sufficiency, except where a remark above says
  otherwise. The statements of Layer 13 that are "proved here" (§13.1.1 third bullet, §13.1.2, §13.2.1, §13.2.2,
  §13.3.2, §13.4.2) have no source to compare with; their Checks compute and their inputs exist (Straightening
  §6.4.4, §6.4.6, §6.5.1–§6.5.3, §6.7.2, §6.7.4 read in full), no more.
- Kerodon's Exercise 7.1.2.12, on which the Checks of §1.3.3 and §8.3.3 rest, is not proved in the source; checked in
  outline only (a homomorphism from a simple group of cardinality at least `κ` to a smaller group is trivial, and an
  acyclic space maps to a point by an acyclic map).
- About 555 Kerodon locators were verified for kind, number and tag only.

## Source issues

- **Error** in Kerodon at Corollary 7.2.2.14 (tag 039B): the source says a lifting problem on the left cone of an ∞-category with a final object has a relative limit solution against a cartesian fibration; it should be an initial object, whose inclusion is left cofinal; affects a stated result.
- **Misprint** in Kerodon at Proposition 7.3.3.21 (2) (tag 02ZG): the source says the projection `G` carries `U`-cartesian morphisms of `D` to `V`-cartesian morphisms of `E`; it should be the functor `H : D → E`; affects a stated result.
- **Misprint** in Kerodon at Corollary 7.4.3.8 (tag 05RT): the source says `λ` is an uncountable regular cardinal and sets `κ = cf(λ)`; it should be an arbitrary uncountable cardinal, as its proof and Warning 7.4.3.9 use it; affects a stated result.
- **Misprint** in Kerodon at Corollary 7.6.1.25 (tag 03EU): the source says the functor preserves colimits indexed by the summands `K_i`; it should be limits indexed by them; affects a stated result.
- **Misprint** in Kerodon at Corollary 7.6.5.14 (tag 03HY): the source says the sequentially complete ∞-category admits `K`-indexed colimits; it should be `K`-indexed limits; affects a stated result.
- **Misprint** in Kerodon at Corollary 7.1.8.4 (1) (tag 06A2): the source says the diagram `K → Fun(B, C)` admits a colimit in `Fun(K, C)`; it should be in `Fun(B, C)`; affects nothing.

## For the human reviewers

- **Scope, arrangement.** Kerodon carries 579 of about 604 locators; 29 of the README's 44 sections run parallel, in order, to subsections of its chapter 7, while the 13 layers do not (pairs under "Copyright, licences and scope").
- **Scope, source.** The principal source, Kerodon, is its author's online text, revised continuously (the PDF of 25 June 2026 is cited); Higher Topos Theory (2009) stands beside it for 18 statements, Cisinski–Nguyen (arXiv) for Layer 13.
- **Scope, second plan.** An open pull request of an HTT-based family has a roadmap LimitsAndKanExtensions on the same subject; this README (Scope and ownership, last paragraph) claims the common results. Neither is on main.
- **Ownership.** EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 and GeneralizedCohomology §2.11, on main, own Theorem A, limits as cocartesian sections and relative Kan extensions in their forms; §5.3.1, §9.1.2, §6.6.5 here are declared variants, and no Lean file states Theorem A.
- **Dependencies.** Four suppliers (InfinityCategoryFoundations, CartesianFibrations, Straightening, AdjointFunctorsAndLocalizations) and Part KanQuillen of ModelCategoryTheory exist only in open pull requests; 478 citations depend on their numbering.
- **Licence.** `sources.toml` records Kerodon, Higher Topos Theory and Cisinski's book as author-page copies; no licence statement for Kerodon is recorded.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "949fced728634d455e77701dc7b7feaa6fd1861c", "job": "RT-LimitsColimitsAndKanExtensions~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
