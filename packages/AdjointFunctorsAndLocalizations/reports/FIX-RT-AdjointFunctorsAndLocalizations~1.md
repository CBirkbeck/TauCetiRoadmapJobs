# FIX-RT-AdjointFunctorsAndLocalizations~1

Repair of red-team round 1 (passes a and b). Both reviews raise the same single finding; it is settled once below.
All small corrections and format notes of both reviews were checked and applied; none is disputed.

## RT-AdjointFunctorsAndLocalizations~1a/F01, RT-AdjointFunctorsAndLocalizations~1b/F01 (P2) — applied

Verified: RelativeCategoriesAndLocalization, CategoricalConstructions, Monads, PresentableCategories,
MonoidalConstructions, DescentAndGiraud, OrdinaryCategories, CategoriesWithWeakEquivalencesAndFibrations,
ModelCategoriesAsPresentations and MonoidalLocalizationAndRectification are on main nowhere, in no open roadmap pull
request (`roadmaps list`), not board packages and not in the merge order. The family index (InfinityCategoryTheory at
the head of the pull request that adds the family) lists seven Parts; LimitsAndKanExtensions, YonedaEmbedding and
AccessibleAndPresentable are marked "planned".

Changed. "Downstream consumers": the bullet giving six of these Parts a consumer's role is deleted; the three
family-index bullets now read "the planned Part … of the family index would use …". "Scope and ownership": the boundary
paragraph keeps every excluded subject; those the index assigns are "planned as Part …"; the rest "lie outside this
roadmap, and no section here states them", naming EnhancedDerivedSheaves §E3.4 (coherent mates, Beck–Chevalley) and
GeneralizedCohomology §2.11 (relative adjunctions over a simplicial base) where they state part.

Pattern: the same present-tense "uses" of planned Parts stood in the Summary and the intros of Layers 7, 10 and 12;
each now says "planned … would use".

## Small corrections and format notes (all applied)

- **~1a/C01.** Docstring of `isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint`: "Kerodon, Rem. 6.3.3.8" →
  "Kerodon, Prop. 6.3.3.7, (1) ⇒ (2), with Prop. 6.3.3.3; HTT, Prop. 5.2.7.12". Checked: Rem. 6.3.3.8 (Kerodon line
  53803) says a right adjoint of a localization is fully faithful; the proof of Prop. 6.3.3.7 (1) ⇒ (2) (lines
  53780–53800) shows localization at `W_F`; HTT 5.2.7.12 (HTT line 17500, printed p. 368). The README locator list of
  §9.1.3 keeps Rem. 6.3.3.8 for its other clause. `sources.toml` cited_for updated.
- **~1a/C02, ~1b/C01.** One sentence in "Scope and ownership": the family index and Parts InfinityCategoryFoundations,
  CartesianFibrations and Straightening call this roadmap the planned fourth Part AdjunctionsAndLocalizations; the
  HTT-based roadmap of that name is a different text; CartesianFibrations' assignment of Lemma 6.2.5.6 is "under that
  name". Verified at the family's head (CartesianFibrations line 3935, Straightening 3866, InfinityCategoryFoundations
  12683 of `roadmaps show`).
- **~1a/C03.** The repleteness bullet of §2.1.2 now points to §2.2.2 (1), which states the invariance of units under
  isomorphisms `α : F → F′`, `β : G → G′` (route: §2.2.1 with §1.1.1 in `h₂QCat` and its 1-cell opposite; *Needs* adds
  §1.1.1). §5.1.2 and §6.2.3, which used it through §2.1.2, cite §2.2.2 (1) (both already list §2.2.2 in *Needs*).
- **~1a/C04.** Applied by stating it: §7.1.5 is the end theorem of a leaf layer and statable at the pins.
  `Suggested.lean` adds `sliceEdge` (the morphism `x → z` carried by a vertex of Tau Ceti's slice), `IsShortMorphismClass`
  (Def. 6.2.7.4 (1)–(4), condition (3) as reflectivity of the full subcategories of the slices, Rem. 6.2.7.9; (4) as
  Notation 6.2.7.12), `shortSubcomplex` (largest simplicial subset with edges in `S`) and the theorem
  `innerAnodyneExtensions_shortSubcomplex_ι`. README §7.1.1, §7.1.2, §7.1.5, the headline list and the module docstring
  name them; one Check added (below).
- **~1a/N01.** `leftAdjointFunctors` and `rightAdjointFunctors` moved under the Layer 2 heading, after `HasLeftAdjoint`.
- **~1b/C02.** The bullets on EnhancedDerivedSheaves, LocalizationOfDGCategories and PresentableNCategories now say they
  are neighbours: EDS §E0.3 takes relative localization from BordismFormalGroups F6.5 (EDS on main, §E0.3);
  LocalizationOfDGCategories points at the HTT-based AdjunctionsAndLocalizations §2.4 (its lines 1152–1154, 1249);
  PresentableNCategories §7.4 compares with `SSet.QCat.bicategory` and names no section here (read on its board
  branch). This also answers ~1b's question for the author: PresentableNCategories does not cite §2.2.1.
- **~1b/C03.** §6.2.2 and the docstring of `rightAdjointsWithUnit_contractible` now say there is no numbered statement;
  Kerodon Warning 6.2.1.20 (line 51666, "essentially equivalent" data) and HTT Rem. 5.2.2.2 (line 16146) assert it
  informally; the proof is the route through §6.2.1.
- **~1b/C04.** §4.4.1: "Tau Ceti `SSet.coreHomEquiv`; Kerodon, Prop. 4.4.3.17, tag 01D8" → "Part
  InfinityCategoryFoundations §7.2.13, tag 01DA, whose form on vertices is `SSet.coreHomEquiv`"; *Needs* likewise.
  Checked: 4.4.3.17 is the bijection on maps (Kerodon line 27217), 4.4.3.23 (tag 01DA, line 27299) the isomorphism of
  simplicial sets; ICF §7.2.13 states it. Prop. 4.4.3.17 is cited nowhere else, so it leaves References and `sources.toml`.
- **~1b/N01.** §12.1.2 introduces `G : C₀₁ → C₀`, `H : C₀₁ → C₁`, `H′ : C₀ → C`, `G′ : C₁ → C` and writes the
  conclusion as localization at `H′(W₀) ∪ G′(W₁)`, as Kerodon Prop. 6.3.5.3 (line 54123).
- **~1b/N02.** §5.1.3 Check: "the poset `{a, 0, 1}` with `0 ≤ 1` and `a ≤ 1`, `a` and `0` incomparable".

## Adversarial pass on the added and changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `IsShortMorphismClass` (Def. 6.2.7.4) | `C = Δ[2]`, `S` = identities ∪ {01, 12} | (1) ✓; (2): degenerate 2-simplices `(0,0,1)`: δ₁ = 01, δ₀ = 01 ⇒ δ₂ = id₀ ∈ S; nondegenerate `(0,1,2)` has δ₁ = 02 ∉ S, no constraint; (3): over `2`, `S`-objects `{1, 2}`, reflection of `0` is `0 → 1`; over `1` all objects in `S`; (4): 02 = long edge of `(0,1,2)` with spine 01, 12 | holds | none |
| same | `C = Δ[2]`, `S` = identities ∪ {01, 02} | (1)–(3) hold (over `2`, `1 → 2` reflects into `id₂`: `Hom_{/2}(2, 0) = Hom_{/2}(1, 0) = ∅`, `Hom_{/2}(2, 2) = Hom_{/2}(1, 2) = pt`); (4) fails at `1 → 2` | not a class; `C^short ⊆ C` is `Λ[2, 0] ⊆ Δ[2]`, not inner anodyne | none |
| same, degenerate | `C = ∅`; `C = Δ[0]`, `S = {id}` | vacuous; all four hold | holds | none |
| `shortSubcomplex` = Notation 6.2.7.6 | any `S` | σ in some `A` with `A₁ ⊆ S` ⇒ every `σ(i) → σ(j)` ∈ `A₁ ⊆ S`; conversely the subcomplex generated by such σ has edges `σ(i) → σ(j)`, `i ≤ j`, all in `S` | same simplices; no use of (1) | Check added |
| `shortSubcomplex`, wrong variant | `C = Δ[2]`, `S` all morphisms | `C^short = Δ[2]`; subset generated by edges `∂Δ[2]`, not weakly contractible (Tau Ceti `not_isWeaklyContractible_boundary_two`) | variant would falsify §7.1.5 | Check added |
| `innerAnodyneExtensions_shortSubcomplex_ι` | the two classes above; `[n]` with `S` = ids ∪ {i → i+1}; `S` all | spine `⊆ Δ[2]` is `Λ[2,1] ⊆ Δ[2]`; spine of `Δ[n]`; identity | inner anodyne in each case | none |
| `sliceEdge` | `C = Δ[1]`, `z = 1` | vertices of `Δ[1]_{/1}` ↦ `0 → 1`, `1 → 1` (join `Δ[0] ⋆ Δ[0] ≅ Δ[1]`, first factor at `0`) | edges into `z` | none |
| §2.2.2 (1) invariance clause | `N(BG)`, `F = G = id`, `η = id`, `α = z` central, `β = id`; `ℤ ⊆ ℝ` | `η′ = z` with counit `z⁻¹`: `z⁻¹ ∘ z = 1` for (Z1), (Z2); in posets only identities are isomorphisms | holds | none |
| §12.1.2 restated | Kerodon Prop. 6.3.5.3 (lines 54073–54123) | `W = H′(W₀) ∪ G′(W₁)`, `W₀ ⊇ G(W₀₁)`, `W₁ ⊇ H(W₀₁)` | same hypotheses | none |
| §4.4.1 citation | Kerodon 4.4.3.17 vs 4.4.3.23 | bijection of `Hom(X, −)` vs isomorphism `Fun(X, C^≃) ≅ Fun(X, C)^≃` | the identity used is 4.4.3.23 = ICF §7.2.13 | cited |
| §5.1.3 Check poset | relative join along `{1} : Δ[0] → Δ[1]` | `a ↦ 0`, `0, 1 ↦ 1`; relations `0 ≤ 1`, `a ≤ 1` | `Hom(a, 0) = ∅`, no cartesian lift at `0` | wording |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4.1 | InfinityCategoryFoundations §7.2.13 (tag 01DA) | yes (family head) | yes: `Fun(X, C^≃) ≅ Fun(X, C)^≃` for Kan `X` | replaces Kerodon 4.4.3.17 |
| Scope and ownership | EnhancedDerivedSheaves §E3.4 | yes (main) | boundary only: *coherentMate*, Beck–Chevalley | not consumed |
| Scope and ownership | GeneralizedCohomology §2.11 | yes (main) | boundary only: relative adjunctions over a simplicial base | not consumed |
| Downstream consumers | BordismFormalGroups F6.5 (via EDS §E0.3) | yes (main) | describes EDS's own supplier | not consumed |

## Checks

- **Elaboration.** `lake env lean packages/AdjointFunctorsAndLocalizations/Suggested.lean` (from the content checkout):
  no errors; 16 warnings "declaration uses `sorry`", one per theorem (15 before, plus
  `innerAnodyneExtensions_shortSubcomplex_ι`). New imports: `Mathlib.AlgebraicTopology.SimplicialSet.AnodyneExtensions.Inner.Basic`,
  `TauCeti.AlgebraicTopology.Quasicategory.Slice` (object file present, no build needed).
- **`#check @` pass.** A scratch copy with `#check @name` for all 40 declarations elaborated once. Elaborated types
  compared with the README: unchanged for the 36 old declarations; the new ones are
  `sliceEdge : (z : C _⦋0⦌) → slice (yonedaEquiv.symm z) _⦋0⦌ → C _⦋1⦌`,
  `IsShortMorphismClass : [C.Quasicategory] → Set (C _⦋1⦌) → Prop`, `shortSubcomplex : Set (C _⦋1⦌) → C.Subcomplex`,
  `innerAnodyneExtensions_shortSubcomplex_ι : ∀ {C} [C.Quasicategory] (S), IsShortMorphismClass S →
  innerAnodyneExtensions (shortSubcomplex S).ι`. No binder lost (the file has no `variable`).
- **Dependency check** (command of the brief):

      depcheck: 28 roadmaps, 123 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- **Gate on a scratch copy** of the four package files: every check 0 except `stray-files=1` (`sources.toml` is not a
  file of the content layout) and `git=1` (scratch copy is no repository), both artefacts of the copy.
- **`roadmaps resolve`** on the edited README: no cross-roadmap citation and no Lean name found nowhere.

## For the maintainer

- New Lean names: `sliceEdge`, `IsShortMorphismClass`, `shortSubcomplex`, `innerAnodyneExtensions_shortSubcomplex_ι`. No
  existing name changed; no other roadmap cites a name of this package.
- Ownership of short morphisms: `roadmaps grep` finds no statement of Kerodon Thm 6.2.7.10 or of classes of short
  morphisms on main or in any open roadmap pull request, and the pinned libraries have none; this roadmap owns them.
- Layer 10 (§10.1.1, used by the planned Part YonedaEmbedding) is also a leaf layer whose results are not stated in
  `Suggested.lean`; no review raised it, and it is a proposition (Kerodon Prop. 6.2.4.2), so nothing was added.
- No supplier addition (`additions.json` stays empty); no new source; `Prop. 4.4.3.17` dropped from `sources.toml`.
