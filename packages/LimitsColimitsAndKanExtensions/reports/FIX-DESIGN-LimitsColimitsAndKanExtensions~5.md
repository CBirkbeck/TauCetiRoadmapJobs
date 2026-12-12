# FIX-DESIGN-LimitsColimitsAndKanExtensions~5

This round repairs the review REV-DESIGN-LimitsColimitsAndKanExtensions~4 of the design. The review has two
findings, F01 and F02 (its adversarial table calls them R01 and R02), and two small corrections, C01 and C02. It has
no format notes. Files changed: `packages/LimitsColimitsAndKanExtensions/design/README.md`, `design/plan.json` and
`sources.toml` (the Kerodon entry: `cited_for` gains §11.2.3, the locator gains Prop. 7.6.2.35, and the version note
gains two source corrections). A design has no `Suggested.lean`, so the elaboration and `#check` passes do not apply.

## F01 (P2) — applied

New §11.2.3 (Kerodon 7.6.2.31–7.6.2.37):
(a) pullback squares ⇔ (locally) `ev₁`-cartesian morphisms;
(b) pullback functors `f^*` on slices and on oriented fibers: unique, existing exactly when pullbacks along `f`
exist, with value `X ×_Y Y′`;
(c) `C` has pullbacks ⇔ `ev₁` is cartesian.
Two Checks. §12.2.1, §12.2.3, §12.3.1 and §13.2.1 now cite it.

## F02 (P2) — applied

Route of §2.1.4 (a): the sentence claiming an equivalence "after mapping in from an `(n + 1)`-connective simplicial
set" is replaced. New route: `E_{/F₀} → C_{/(U ∘ F₀)}` is a trivial Kan fibration (InfinityCategoryFoundations
§11.2.16), final objects are invariant under equivalence (§11.3.6), then §1.1.2. *Needs:* §1.1.4 and §11.2.15 become
§1.1.2 and §11.3.6.

## Small corrections

- **C01, applied.** §11.1.1 gains limits indexed by a coproduct `⊔ K_i` (Kerodon Prop. 7.6.1.23, Cor. 7.6.1.25) and
  a Check. §11.4.1 gains (c), limits indexed by an increasing union (Prop. 7.6.5.13, Cor. 7.6.5.14). The route of
  §11.5.1 now cites both. Both Kerodon misprints ("colimits" where limits are meant) are stated correctly, and the
  version note records them.
- **C02, applied.** §4.3.2 (b) now states the one-diagram form (Kerodon Cor. 7.1.10.3, which was already among its
  locators). The route of §9.1.3 applies that form, and says why the transports preserve the colimits of the
  components of `q̄`.

C01 is applied in a narrower generality than Kerodon's, for an increasing union rather than an arbitrary sequence.
The reason is in the evidence below.

## Evidence and pattern sweep

- **F01, verified.**
  - Kerodon Prop. 7.6.2.31 (Kerodon line 64674), Def. 7.6.2.33 (line 64712), Var. 7.6.2.34 (line 64716), Prop.
    7.6.2.35 (line 64733) and Cor. 7.6.2.37 (line 64770; tag 05SA, printed pp. 1702–1703) say what the review says.
  - No roadmap on main, at an open head or on the board states these results. `roadmaps grep` for the numbers and
    tags finds no match. A search for an ∞-categorical pullback functor on slices finds only the HTT-based
    InfinityTopoi §1.1.1 of the rival family's open pull request, which is not a supplier and comes later in that
    family. The other hits are 1-categorical or about schemes.
  - The pinned Tau Ceti has no target fibration or slice pullback functor. `SSet.IsPullbackSquare`
    (AlgebraicTopology/Quasicategory/Stable.lean:140) reads `σ` as a cone over `σ(1,0) → σ(1,1) ← σ(0,1)` with apex
    `σ(0,0)`. That is the orientation §11.2.3 (a) uses.
  - This roadmap is therefore the owner: §11.2 is where its pullback squares live, and every consumer is in Layers
    12–13.
  - The route follows Kerodon's proofs (lines 64692–64709, 64760, 64783), with suppliers at the family heads:
    - Cor. 7.1.6.16 is §3.2.3 (b);
    - Ex. 7.1.7.2 is §3.3.1 with §3.2.1;
    - Cor. 7.1.5.21 is §3.1.5 (c), dual form;
    - Cor. 5.3.7.5 is CartesianFibrations §7.4.4;
    - Ex. 5.3.7.6 is CartesianFibrations §7.4.3;
    - Prop. 5.3.7.7 is CartesianFibrations §7.4.5;
    - Prop. 6.2.5.4 is AdjointFunctorsAndLocalizations §5.1.2;
    - Lemma 6.2.5.6 is AdjointFunctorsAndLocalizations §5.2.1;
    - Ex. 4.3.6.15 is InfinityCategoryFoundations §5.6.6;
    - Cor. 4.6.4.20 is InfinityCategoryFoundations §10.3.9;
    - Rem. 6.2.1.19 is AdjointFunctorsAndLocalizations §2.2.2.
- **F01, pattern.** Every use of a pullback functor or of the cartesianness of `ev₁` was searched for:
  - §12.2.1 (`ev₁` cartesian, cartesian morphisms = pullback squares) now cites §11.2.3 (a), (c).
  - §12.2.3 (base change on oriented fibers, and `u^*` on slices) cites §11.2.3 (b).
  - §12.3.1 cites §11.2.3 (b) for `f^*`. It also cites §11.2.3 (b) for its `G : C → C_{/X}`, the right adjoint of
    the forgetful functor, which no label stated either (Kerodon gets it from Prop. 7.6.1.17). `G` is the pullback
    functor along `X → 1` read through the trivial Kan fibration `C_{/1} → C` (Tau Ceti
    `SSet.isTerminalVertex_iff_rlp_monomorphisms_π`, TerminalVertex.lean:245), with AdjointFunctorsAndLocalizations
    §2.2.2 and §2.2.3 for composing adjunctions.
  - §13.2.1 cites §11.2.3 (b) for the existence of base change on the slices of `𝒬`.
  - Base change in §13.2.2 and in the Layer 13 Example goes through §13.2.1.
  - §12.1.2, §12.3.4 and §12.4.4 use pullbacks, not the functor, and need no change.
- **F02, verified.** For `∂Δ[1] → Δ[0]` with `n = 0` and `K = Δ[0]`, the old sentence claims that two points map
  by an equivalence to one point. Kerodon's proof of Var. 7.1.4.14 (line 55366) is the single step through Cor.
  4.6.4.24 (line 31508), which is InfinityCategoryFoundations §11.2.16 at its head. §11.3.6 there is Kerodon's Prop.
  4.7.3.9.
- **F02, pattern.** No other route of the README uses connectivity or truncated homotopy fibers. §11.2.15 was cited
  only here, so its line in the InfinityCategoryFoundations contract is removed.
- **C01, verified.**
  - Kerodon Prop. 7.6.6.15's proof (line 65920) cites Cor. 7.6.1.25 (line 64248) and Cor. 7.6.5.14 (line 65739).
    Neither was a label here.
  - Kerodon's route to Prop. 7.6.5.13 is Prop. 7.5.8.12 with Prop. 9.1.6.1 (line 65738). Prop. 9.1.6.1 says that a
    filtered colimit of simplicial sets is a categorical colimit. It belongs to Kerodon's chapter 9 on filtered
    colimits, and neither this roadmap nor its suppliers state it.
  - For an increasing union the categorical-colimit property follows from what is planned: `Fun(K, D)` is the limit
    of a tower of isofibrations (InfinityCategoryFoundations §7.7.3, §8.3.3), which is a categorical limit (§10.1.3,
    §10.1.4), so §10.2.2 applies. The rest is Kerodon's proof of Prop. 7.5.8.12 (lines 63834–63871) in dual form:
    the localization is cofinal (§5.1.3, §5.2.2), the Kan extension along the projection of `holim→` exists (§6.5.3),
    and transitivity gives the conclusion (§7.1.7).
  - So (c) is stated for increasing unions, which is the form §11.5.1 uses (skeleta), and its locator sentence says
    that Kerodon has it for any sequence.
  - The corollaries carry no proofs of their own. The "limits are meant" corrections follow from Prop. 7.6.1.23 with
    Rem. 7.6.1.24 and from Prop. 7.6.5.13, and from the second sentence of Cor. 7.6.5.14.
- **C02, verified.** Kerodon Cor. 7.1.10.3 (line 56829) is the one-diagram form for a locally cocartesian fibration.
  It is §4.3.1 (b) with the locally cocartesian criterion of §3.3.4, which is the route §4.3.2 already names.
- **C01 and C02, pattern.** Other routes through unions or skeleta (§4.3.1 (a), §8.1.3) work with lifting problems or
  with Kan complexes, not with limits indexed by a union, and need no label. No other route applies a
  "whole-category" form of §4.3.2 to one diagram.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1.4 | InfinityCategoryFoundations §11.2.16 | yes (head of the family's open pull request) | yes: for a right fibration with `n`-truncated fibers and `(n + 1)`-connective `K`, `E_{/F} → C_{/(U F)}` is a trivial Kan fibration | replaces the false sentence |
| §2.1.4 | InfinityCategoryFoundations §11.3.6 | yes | yes: an equivalence of ∞-categories preserves and reflects final objects | |
| §11.1.1 | InfinityCategoryFoundations §10.1.1 | yes | yes: morphism spaces of a product (indexed by a small set) are products | coproduct of indexing sets |
| §11.2.3 | CartesianFibrations §7.4.3 | yes | yes: `ev₁` is a cocartesian fibration; an edge is `ev₁`-cocartesian iff its image under `ev₀` is an isomorphism | Check uses the second clause |
| §11.2.3 | CartesianFibrations §7.4.4 | yes | yes: `Fun(K◁, C) → Fun(K, C)` is a cocartesian fibration | `K = Λ[2, 2]` |
| §11.2.3 | CartesianFibrations §7.4.5 | yes | yes: covariant transport of `ev₁` along `f` is postcomposition, under the slice diagonals | |
| §11.2.3 | CartesianFibrations §1.3.3 | yes | yes, in the dual form through the opposites of §1.3.1: base change of a (co)cartesian fibration, with (co)cartesian edges | base change of `V` and of `ev₁` along `f` |
| §11.2.3 | CartesianFibrations §2.1.1 | yes | yes: locally cartesian fibrations | definition used in (c) |
| §11.2.3 | InfinityCategoryFoundations §5.6.6 | yes | yes: the postcomposition functor `f_!` between slices | |
| §11.2.3 | InfinityCategoryFoundations §10.3.1, §10.3.9 | yes | yes: oriented fiber products; slice diagonals are equivalences | |
| §11.2.3 | AdjointFunctorsAndLocalizations §2.2.2, §2.2.3 | yes (head of its open pull request) | yes: right adjoints are unique up to isomorphism and compose; an equivalence is adjoint to its inverse | comparison of the two kinds of pullback functor |
| §11.2.3 | AdjointFunctorsAndLocalizations §5.1.2 | yes | yes: for a cocartesian fibration over `Δ[1]`, transport has a right adjoint iff the fibration is cartesian, the right adjoint being contravariant transport | (b) |
| §11.2.3 | AdjointFunctorsAndLocalizations §5.2.1 | yes | yes: locally cartesian edges of a cocartesian fibration are cartesian | (a), (c) |
| §11.4.1 | InfinityCategoryFoundations §7.7.3 | yes | yes (its API): for an ∞-category `D` and a monomorphism `A ⊆ B`, `Fun(B, D) → Fun(A, D)` is an isofibration | (c) |
| §11.4.1 | InfinityCategoryFoundations §8.3.3 | yes | yes: a tower is isofibrant iff its base is an ∞-category and its transition maps are isofibrations | (c) |
| §12.3.1 | AdjointFunctorsAndLocalizations §2.2.2, §2.2.3 | yes | yes: composites of adjunctions; an equivalence is adjoint to its inverse | `G` through `C_{/1} ≃ C` |

New contract lines: CartesianFibrations §7.4.3, §7.4.4, §7.4.5 under its §7.4 entry; AdjointFunctorsAndLocalizations
§5.1.2, §5.2.1. The InfinityCategoryFoundations line §11.2.15 is removed. The plan's supplier list for
AdjointFunctorsAndLocalizations gains §5.1.2 and §5.2.1. The Layer 11 Dependencies name the new supplier sections.
The citations of §12.2.1, §12.2.3, §13.2.1, §9.1.3, §4.3.2 and §11.5.1 to other roadmaps did not change.

## Checks run

- Dependency check (command of the brief), output:

      candidate: LimitsColimitsAndKanExtensions is not in the merge order yet; checked as if placed after AdjointFunctorsAndLocalizations (the intake inserts it when its design is accepted)
      depcheck: 37 roadmaps, 163 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- `roadmaps resolve` on the README found no cross-roadmap citation and no Lean name that resolves nowhere.
- The worker's plan validator: `validate_plan` returns no problem, with "design of LimitsColimitsAndKanExtensions:
  13 layers, 148 targets, 69 tests, 0 gaps".
- plan.json:
  - It was regenerated from the README with the design's generator, whose name table gained
    `SSet.isPullbackSquare_iff_isCartesian_evOne` for 11.2.3.
  - It was compared target by target with a regeneration of the README before this round. Only the changed targets
    were copied: 2.1.4, 4.3.2, 11.1.1, 11.2.3 (new, inserted after 11.2.2), 11.4.1, 12.2.1, 12.2.3, 12.3.1 and
    13.2.1. The changes to 9.1.3 and 11.5.1 are in their routes, which the plan does not carry.
  - The hand corrections of 5.2.4, 6.3.3, 8.3.2, 11.2.2 and 12.1.2 stay.
  - In 11.2.3 the hypotheses were written by hand, because the parser cut a sentence at a semicolon inside
    parentheses, and its first Check is classed as a characterisation.
  - Every new prerequisite precedes its target.
- Added lines contain no TeX delimiter, machine path or process word.

## Gate failure repaired

- `sources.toml`, source 1 (Kerodon): `version_note` was 1132 characters (limit 1000). The earlier part of the note
  is unchanged. The clause added this round is shortened to one sentence. It says that Cor. 7.6.1.25 (tag 03EU) and
  Cor. 7.6.5.14 (tag 03HY, first sentence) say colimits where limits are meant (see Prop. 7.6.1.23 and 7.6.5.13), and
  are stated with limits in §11.1.1 and §11.4.1 (c). The note is now 966 characters. The manifest text check returns
  no problem, and the dependency check output is unchanged (above). No other file changed.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §11.2.3 (a) | `N(Set)`: `f′ = id_∅`, `f = id_{∗}`, `g : ∅ → {∗}` | cospan `{∗} → {∗} ← ∅`, pullback `∅ = σ(0,0)`: pullback square; `u` over `g` cartesian; `ev₀(u) = ∅ → {∗}` not invertible, so not cocartesian | holds; separates cartesian from cocartesian | F01 Check |
| §11.2.3 (a) | `σ(0,0) = {a, b}`, the other corners `{∗}` | pullback is `{∗}`, not `{a, b}`; `u` lies over `id_{∗}` and is not invertible in the fiber, so not cartesian | both sides false | none |
| §11.2.3 (a) | `C = Δ[0]`; `C` a Kan complex | every square a pullback (all edges invertible, Kerodon Cor. 7.6.2.39); `ev₁` an isomorphism, resp. a trivial Kan fibration (Check of §12.2.3), every morphism cartesian | holds | none |
| §11.2.3 (b) | `N(Set)`, `f : {0} → {0, 1}`, `g : {p, q} → Y`, `p ↦ 0`, `q ↦ 1` | `f^*(g) = {(0, p)} → {0}`; `Hom_{/Y}(f_!W, g) = Hom(W, g⁻¹(0)) = Hom_{/X}(W, {(0, p)})` | adjunction holds | F01 Check |
| §11.2.3 (b) | poset `{a < c, b < c}`, `f = b → c` | `C_{/b} = {b}`; `Hom_{C_{/c}}(b → c, a → c) = Hom(b, a) = ∅`, not a point: no right adjoint; `a → c` has no pullback along `b → c` | (1) and (4) both fail | F01 Check |
| §11.2.3 (b) | `f = id_Y` | `f_! = id`, `f^* = id`, pullback along an identity always exists | holds | none |
| §11.2.3 (c) | `N(Set)`; the poset above; `C = ∂Δ[1]` | pullbacks and `ev₁` cartesian; no pullback of `a → c ← b` and no lift at all of `b → c` at `a → c`; only identities, `ev₁` an isomorphism | holds in each | none |
| §12.3.1, `G` | `N(Set)`, `X = {0, 1}` | `G(Y) = X × Y → X`; `Hom(W, Y) = Hom_{/X}(W, X × Y)`; equals the pullback along `X → {∗}` | holds | F01 pattern |
| §2.1.4 (a), route | `∂Δ[1] → Δ[0]`, `n = 0`, `K = Δ[0]`, `F₀ = 0` | `E_{/F₀} = {id_0}`, `C_{/U F₀}` a point, the map an isomorphism; old sentence: two points vs one | new route holds, old false | F02 |
| §2.1.4 (a) | sieve `{0} ⊆ Δ[1]` (fibers `∅` or a point, `n = −1`); `K = Δ[0]` and `K = ∅` | `K = Δ[0]` (0-connective): degenerate edge at `0` is a limit diagram on both sides; `K = ∅`: `0` final in `{0}`, not in `Δ[1]` | holds; hypothesis needed | none |
| §4.3.2 (b), one diagram | poset fibration of §3.1.5, `K = ∅` | `q_0` has colimit `x`, transport `w` not initial in `{z < w}`: hypothesis fails; sections `{(x, w) < (y, w)}`, initial `(x, w)` restricts to `w ≠ z` | consistent with the Check | C02 |
| §4.3.2 (b) | `C × B → B` | transports are identities; colimits in `Fun(B, C)` pointwise when pointwise colimits exist | agrees with §4.1.1 (b) | none |
| §9.1.3 | `F : ∂Δ[1] → QC`, values `X`, `Y`, `K = ∅` | `lim F = X × Y`; initial object iff both have one, componentwise | holds | C02 |
| §11.1.1, coproducts | `K = Δ[0] ⊔ Δ[1]`, `(X, Y₀ → Y₁)`; `I = ∅`; `I = {∗}` | `X × Y₀` (limit over `Δ[1]` at its initial vertex), not `X × Y₁`; empty product = final object = limit of the empty diagram; one factor | holds | C01 Check |
| §11.1.1, functor form | `F` preserving binary products, `K = Δ[0] ⊔ Δ[1]` | every functor preserves `Δ[1]`-indexed limits (value at `0`), so `F` preserves `K`-indexed limits | holds | C01 |
| §11.4.1 (c) | `K(n) = sk_n Δ[2]`; all `K(n) = ∅` | tower `X(0) = g(0) × g(1) × g(2)`, `X(1)` the limit over `∂Δ[2]`, `X(n) = g(0)` for `n ≥ 2`; limit `g(0) = lim g`; tower of final objects, limit final | holds | C01 |
| §11.5.1 route | `κ = ℵ₁`, `K` countable of infinite dimension; `κ = ℵ₀` | sequential limits from countable products and an equalizer (§11.4.1 (b)); finite `K`, skeleta stabilize | holds | C01 |

## For the maintainer

- New label §11.2.3 (plan target 11.2.3, proposed name `SSet.isPullbackSquare_iff_isCartesian_evOne`). No existing
  section id, target id or proposed name changed. No supplier addition (`additions` none) and no gap.
- Ownership against open pull requests: the target fibration and pullback functors on slices are owned here (see
  F01). The rival HTT-based family's InfinityTopoi §1.1.1 defines pullback functors for its own setting; which family
  merges is a question for the humans, as the review notes.
- §11.4.1 (c) is narrower than Kerodon (increasing unions). A later Part that states Kerodon's Prop. 9.1.6.1 can
  widen it to arbitrary sequences.
- Source issues recorded in the manifest's version note: Kerodon Cor. 7.6.1.25 (tag 03EU, printed p. 1689) and Cor.
  7.6.5.14 (tag 03HY, printed pp. 1727–1728) print "colimits" where limits are meant.
