# FIX-RT-PresentableNCategories~2: repair of red-team round 2 (passes a and b)

Both passes accepted the roadmap with no finding. Their small corrections and format notes are a: C01–C03, N01–N02;
b: C01–C03, N01–N02. All are applied, with two overlaps settled once (a/C01 = b/C02, a/C03 = b/C01), and none is
disputed. Files changed: `packages/PresentableNCategories/README.md` and `Suggested.lean` (module docstring only).
`metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-PresentableNCategories~2a/C01, RT-PresentableNCategories~2b/C02 (small correction) — applied

Old: §3.3's route built κ-small colimits of algebras from coproducts as "filtered colimits of finite tensor
products", true for commutative algebras only. New: one argument for `CAlg(C)` and `Alg(C)`, through the free
resolution `F(UF)^k U A` and free algebras on colimits of the `(UF)^k U A_i`. *Needs:* adds §1.1. The coproduct
Check adds `ℚ⟨t₁, t₂⟩` in `Alg(D(ℚ))`.

## RT-PresentableNCategories~2a/C02 (small correction) — applied

New second Check in §7.2: for `M = 2Pr`, `W = X = Y = 1Pr`, whiskering by a 1-cell C of `1Pr` is `D ↦ C ⊗ D`;
`C = Fun(S, Ani)`, `|S| = 2`, sends `Ani` to `Ani × Ani`, and `C = 0` sends every 1-cell to the identity of 0. The
first Check stays.

## RT-PresentableNCategories~2a/C03, RT-PresentableNCategories~2b/C01 (small correction) — applied

§5.1 old: "their right adjoints are the forgetful functors …, so … for k ≤ n". New: for n ≥ 1 the right adjoint
of `nPr → (n+1)Pr` is restriction of scalars (§3.2), giving 1 ≤ k ≤ n; that of `Ani → 1Pr` is `C ↦ (C^κ)^≃`
(§0.2), which Gest Remark 4.3 does not except. *Needs:* adds §0.2.

## RT-PresentableNCategories~2b/C03 (small correction) — applied

§9.2's second Check now says "by the argument of §2.5" and writes it out. For presentable ∞-categories of
universe v, coproduct and product of a v-small family are both the naive product (EnhancedDerivedSheaves
§E5:presentability.2), so a K-compact C factors the diagonal `C → ⊕_I C` through fewer than K summands: `C = 0`.
Needs and Dependencies cite it.

## RT-PresentableNCategories~2a/N01 (format note) — applied

Docstring of `Suggested.lean`: "The ∞-category of all quasicategories of a universe with its colimits indexed by the
regular cardinals" → "Colimits in `SSet.catInfty` of a larger universe, in particular over the poset of small
regular cardinals". At the pin, `SSet.catInfty` is an `abbrev` (`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`),
and no colimit result about it exists.

## RT-PresentableNCategories~2a/N02 (format note) — applied

§2.1: "HA Lemma 5.3.2.9(2), p. 900" → "HA Lemma 5.3.2.9(2), p. 900, for presentability". Part (2) states only
that `Pr^L_κ` is presentable (HA line 34018). Pattern check: the other uses of Lemma 5.3.2.9 are §1.2 (part (1),
and its proof) and §1.4 (part (3)), and each supports its own sentence, so they are unchanged.

## RT-PresentableNCategories~2b/N01 (format note) — applied

The docstring bullet now names `CAlg(C)`, `Mod_A(C)` and `Mod_C(Pr^L_κ)`. It says that the pins have
`SSet.InfinityOperad.Hom` and the ∞-operads `TauCeti.Assoc.infinityOperad` and `TauCeti.LM.infinityOperad`, so a
single algebra or module object can be written, but not the ∞-categories they form. All three names were checked at
the pinned sources.

## RT-PresentableNCategories~2b/N02 (format note) — applied

The heading `## Downstream consumers` → `## Roadmaps that state cases of these results`: both roadmaps listed are
on main, earlier in the order, and cite nothing here. The section keeps its place and its bullets, and Scope's
"(Downstream consumers)" follows the rename. The layout rules allow the new heading there, and the depcheck still
counts 123 edges.

## Checks run

- **Elaboration**: `lake env lean packages/PresentableNCategories/Suggested.lean` from the content checkout: no
  output, no error (0.9 s). The file declares nothing, so there are no `#check @name` signatures to compare. Its
  imports are unchanged: one module, `Mathlib.SetTheory.Cardinal.Regular`.
- **Dependency check** (the brief's command):

      depcheck: 28 roadmaps, 123 edges, 0 problem(s)

  This is identical to the unedited README's run, with no UPWARD, CYCLE or `moved:` line.
- **Scratch gate**: base and edited README, `Suggested.lean` and `metadata.toml` were committed in a scratch git
  repository and checked with `gate . PresentableNCategories --base HEAD~1`. Every count is 0
  (`set_option=0 … depcheck=0 gaps=0 … source-material=0`), and the result is `OK`.
- **Citations resolver**: it gives the same single lead as before, "EnhancedDerivedSheaves §E0.9". That is this
  package's own supplier addition (`additions.json`, id E0.9, the next free id of Layer E0 on main). No Lean name is
  unresolved. The resolver does not check names outside TauCetiRoadmap, so I checked the three new docstring
  names by hand:
  - `SSet.InfinityOperad.Hom` is `structure Hom` in `TauCeti/AlgebraicTopology/Quasicategory/InfinityOperad/Basic.lean`
    (namespaces `SSet`, `InfinityOperad`).
  - `TauCeti.Assoc.infinityOperad` and `TauCeti.LM.infinityOperad` are instances in `…/InfinityOperad/Assoc.lean`
    and `…/InfinityOperad/LM.lean`.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.3 | EnhancedDerivedSheaves §E5:abstract.2 (*operadicAlgebras*, *commutativeAlgebras*, *algebraForget*) | yes (main) | yes | `Alg_O(C)` with `CAlg` the case `Comm`, associative algebras the case `Ass`; the forgetful functor is evaluation at the colour; the new route adds only §1.1 of this roadmap |
| §9.2 (second Check) | EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit*, *presentable_limit_right*) | yes (main) | yes | limits in *PrL* and in *PrR* are computed in `Cat∞`, and taking adjoints identifies *PrL* with `PrRᵒᵖ`, so a coproduct in *PrL* is the naive product; applied in universe v, as §9.2 already does with the Conventions |
| Layer 9, Dependencies | EnhancedDerivedSheaves §§E0.4, E3.1, E5:presentability.2; GeneralizedCohomology §2.11 | yes (main) | yes | §E5:presentability.2 added for §9.2's Check |
| §2.1 (locator only) | EnhancedDerivedSheaves §§E0.9, E5:presentability.3 | E0.9 added by this package; E5:presentability.3 yes | yes | *Needs:* unchanged |

§5.1 and §7.2 changed. They cite only sections of this roadmap and Mathlib, so they have no row.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §3.3 route, associative case | `ℚ[x] ⊔ ℚ[y]` in `Alg(D(ℚ))`; κ = ℵ₀ against ℵ₁ | coproduct = free algebra on `ℚ²` = `ℚ⟨x, y⟩`, 2ⁿ words of length n, countable dimension; at ℵ₀ the free algebra on ℚ is `⊕_ℕ ℚ`, not compact | route gives ℵ₁-compactness; fails at ℵ₀, as the hypothesis "uncountable κ" says | written |
| §3.3 route, degenerate | empty colimit; unit algebra 1 | empty colimit = initial algebra `1 = F(0)`, underlying object the unit, κ-compact by Layer 3's hypotheses | consistent | none |
| §3.3 route, free resolution | A = `F(X)` | `U F(UF)^• U A → U A` has extra degeneracies (split); U preserves the realization (HA Proposition 3.2.3.1), and is conservative, so realization = A | consistent with §1.1's last bullet | Needs adds §1.1 |
| §3.3 new Check | `ℚ⟨t₁, t₂⟩` | `t₁t₂ ≠ t₂t₁`; tensor product `ℚ[t₁, t₂]` has `t₁t₂ = t₂t₁` | coproducts differ in `Alg` and `CAlg` | added |
| §5.1, n = 0 | `R(C) = Map_{1Pr}(Ani, C)` at C = `Ani`, `0` | `(Ani^κ)^≃` ≠ `Ani`; at 0: `0^κ = 0`, core `∗`, and `Map(Fun(S, Ani), 0) = ∗ = Map(S, ∗)` | adjunction holds; not forgetful | written |
| §5.1, n = 1 | `1Pr → 2Pr`, `C ↦ C ⊗ 1Pr` | `Map_{2Pr}(C ⊗ 1Pr, M) = Map_{1Pr}(C, M)` (free module): right adjoint keeps the underlying object | forgetful for n ≥ 1 | written |
| §7.2 new Check | C = `Fun(S, Ani)`, `\|S\| = 2`; C = `Ani`; C = 0 | `C ⊗ Ani = Ani × Ani`; `Ani ⊗ D = D` (agrees with the first Check); `0 ⊗ D = 0` | depends on F; a construction ignoring F gives D in all three | added |
| §9.2 second Check | `\|I\| = K`, `I₀` K-small, `i ∉ I₀`; C = 0; C = `Ani` of universe v | the inclusion of `⊕_{I₀} C` followed by projection at i is constant at ∅, so `id_C` would be too; `Map(0, −) = ∗`; the diagonal `x ↦ (x)_i` does not factor through `⊕_{I₀} Ani` | only 0 is K-compact | written |
| §2.1 locator | HA Lemma 5.3.2.9 (HA lines 34014–34019) | (1) the equivalence with `Cat∞(K)`; (2) presentability; (3) colimit preservation | (2) supports presentability only | narrowed |

## Ownership

No new object or construction is introduced. The edits are a proof route, three Checks, one sentence, a locator,
a heading and the module docstring. So no ownership question arises. The overlaps report lists no open pull request
that changes this roadmap or drops an id it cites.

## For the maintainer

- The README's optional consumers section is now headed "Roadmaps that state cases of these results". No roadmap
  cites this one (`roadmaps grep PresentableNCategories`: no match on main or in any open pull request). The
  design's `plan.json` still calls the two roadmaps "consumers", in a field this round may not edit.
- Pass b's question for the author on §1.3. Aok25 Remark 3.3 (Aok25 line 290) does state that the bounds of its
  Propositions 3.1 and 3.2 are optimal, and refers to its reference [5] for the counterexamples. So the README's
  citation is accurate. No Check was added: the counterexample is in a text outside the manifest, and adding it would
  widen this round's scope.
- No name that other roadmaps cite changed, and no id was added, removed or renumbered.
