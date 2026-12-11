# PORT-AdjointFunctorsAndLocalizations

- Branch: `roadmap/adjoint-functors-and-localizations`, from `d39b787`.
- Head commit: `25f76eb` "AdjointFunctorsAndLocalizations: roadmap (README, Suggested.lean, metadata)". It adds
  `TauCetiRoadmap/AdjointFunctorsAndLocalizations/{README.md,Suggested.lean,metadata.toml}` and touches nothing else.
- Build: `lake build TauCetiRoadmap.AdjointFunctorsAndLocalizations.Suggested` printed
  `Build completed successfully (6634 jobs).` There are 16 warnings, all `declaration uses 'sorry'`, and no other
  warning or error.
- Gate: `gate AdjointFunctorsAndLocalizations: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0
  residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0
  readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0
  metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --movable`), the complete output: `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`.
  There is no UPWARD, CYCLE or `moved:` line.
- `roadmaps resolve` on the ported README found no cross-roadmap citation and no Lean name that exists nowhere.

## Draft pull request body

This roadmap develops adjoint functors and localization for ∞-categories, modelled as quasicategories, as the fourth
Part of the Kerodon-based InfinityCategoryTheory family. The family index calls this Part AdjunctionsAndLocalizations.
The roadmap first completes Mathlib's theory of adjunctions in bicategories:
- units and counits recognised by their adjuncts;
- uniqueness of adjoints;
- invertible counits;
- duals in monoidal categories.

It then defines an adjunction of ∞-categories by a unit and a counit whose triangle identities hold up to homotopy, and
proves that every other description of adjoints is a theorem: in the homotopy 2-category `SSet.QCat.bicategory`, through
morphism spaces, as bicartesian fibrations over `Δ[1]` (HTT's definition), and pointwise. It also proves that the right
adjoints of a functor, each paired with its unit, form a contractible space.

On the localization side, it builds on Tau Ceti's `SSet.IsLocalization`. It covers:
- reflective subcategories and reflective localizations;
- the classification of reflective subcategories by localizing collections;
- reflective subcategories of cocartesian fibrations;
- the theorem on ∞-categories with short morphisms;
- fiberwise localization along cocartesian fibrations;
- universally localizing morphisms;
- the theorem that every simplicial set is a universal localization of the nerve of a partially ordered set.

These are the standing tools that the family's later Parts on limits and Kan extensions, on the Yoneda embedding, and on
presentable ∞-categories are planned to use.

## Dependencies that are still pull requests

- InfinityCategoryFoundations, CartesianFibrations and Straightening: new folders of the open InfinityCategoryTheory
  family pull request by another author. That pull request also revises GeneralizedCohomology; this roadmap cites
  GeneralizedCohomology only as it is on main.
- KanQuillen, Part of the ModelCategoryTheory family: a new folder of the open ModelCategoryTheory pull request by
  another author.

None of the four is in the merge order. They are admissible as suppliers because each is a new roadmap folder in another
author's open pull request. The dependency check reports no problem.

Every citation of these Parts was re-resolved at their current heads: InfinityCategoryTheory family at `753287a`,
ModelCategoryTheory at `928ca29`. The review had read them at `bd807f5` and `c25c312`. The check was mechanical: 733
citation instances, each id and tag. Every cited section or label exists, and every cited Kerodon tag lies inside the
cited unit. I also read the subject line of each of the 135 distinct cited units against the use made of it. The units
whose citations I changed or added (below) I read in full.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfies the Lean form:
- it states all ten headline sections (§2.2.1, §4.2.4, §5.1.3, §6.2.2, §6.2.3, §7.1.5, §9.1.3, §9.2.5, §11.1.4, §13.2.4);
- the definitions have real bodies on native carriers;
- there is no sorry'd data, no `set_option`, no `variable`, and no padding.

The only Lean changes are two docstring fixes:
- `commaEdge`: the line was 101 characters (review note N01). It is re-wrapped and now carries its section label 6.2.
- `twoMorphismOfEdge`: the docstring now carries its section label 2.2.1.

The module docstring's account of what is not statable was re-checked at the pins:
- §5.1.3's clauses on the relative join and on uniqueness: neither pinned library has a relative join. I grepped Mathlib
  and Tau Ceti for the object and found nothing.
- §6.2.2's counit forms are the unit forms for opposite ∞-categories.
- §6.2.3's trivial Kan fibrations are the route, not a headline.

`#check @name` was elaborated once for all 40 declarations, in a temporary copy of the file built with the brief's build
command. The file was then restored and diffed. I compared each elaborated type with its README statement:
- Every declaration carries its own binders; the file has no section variables.
- Every quasicategory hypothesis stands exactly where the README says "∞-category".
- `isLocalization_of_fiberwise` and `IsUniversallyLocalizing` are stated for arbitrary simplicial sets, as in Kerodon.

Nothing changed. `#min_imports` reported "Imports are minimal, but can be normalized". The explicit header is kept.

## Supplier replacements and duplication removals

- No restatement of a supplier was found. Two statements are stated here because their natural suppliers are still pull
  requests that do not state them:
  - §5.2.1 (locally cartesian edges of a cocartesian fibration are cartesian). CartesianFibrations assigns it to this
    Part.
  - §12.1.5 (`∂Δ[n]` is not weakly contractible). InfinityCategoryFoundations states only the `(n − 1)`-connectivity
    (its §3.1.14) and the case `n = 2` as an example.
- Duplication by object at the pins: Tau Ceti `AlgebraicTopology/Quasicategory`, `AlgebraicTopology/SimplicialSet` and
  `CategoryTheory/Bicategory/Adjunction`, and Mathlib `CategoryTheory/Bicategory` and `Monoidal/Rigid`. I searched for
  adjunctions of quasicategories, reflective subcategories, local objects, localizing collections, short morphisms,
  universally localizing maps and nonsingular closure properties. None of the roadmap's targets is there.
  - Mathlib's `Bicategory.isLeftAdjoint_tfae` is existence-level only (left adjoint ⇔ absolute left Kan extension of
    the identity). It is not §1.1.2.
- Duplication against main and the open pull requests, by object, with `roadmaps grep`:
  - "reflective localization", "local objects", "fully faithful right adjoint", "compatible up to homotopy",
    "fiberwise localization" and "nonsingular simplicial" match only applications in other roadmaps:
    EnhancedDerivedSheaves, RefinedTraceMethods, StableHomotopyKTheory, GeneralAlgebraicKTheory and AnalyticStacks.
    None of them owns the general theory.
  - "universally localizing" and "short morphisms" match nothing outside this roadmap.
  - The two known boundaries stand as recorded in "Scope and ownership":
    - GeneralizedCohomology §2.11 on main. It owns its own forms. This roadmap keeps declared variants (§2.1.2, §6.2.2,
      §9.1.3, §8.2.5–§8.2.6) and does not consume §2.11. I re-read §2.11's paragraph on main, and the quoted clauses
      are accurate.
    - The other, HTT-based InfinityCategoryTheory family's AdjunctionsAndLocalizations: an alternative plan of the same
      subject. A human decides which family merges.
- No removal was needed. No declaration of `Suggested.lean` has the fully qualified name of a declaration in a roadmap I
  could read.

## Review remarks applied

- **C02** — §1.2.1 (3), (4) now read "another 1-morphism `f′ : C ⟶ D`" instead of "a second left adjoint". The counit
  half (4) is written out: a unique `γ : f′ ⟶ f` with `ε′ = g ◁ γ ≫ ε`, and `ε′` is a counit iff `γ` is invertible.
- **Question on §8.2.7** — the route does not use InfinityCategoryFoundations §14.1.8 (`Ex^∞` preserves smallness). It
  needs §14.2.4: a κ-small simplicial set has an inner anodyne map to a κ-small ∞-category, for uncountable κ. Changes:
  - §14.1.8 is dropped from the *Needs:* line and from the supplier contracts.
  - §8.2.5 is dropped from the *Needs:* line too; the route does not use it.
  - The route now names Tau Ceti `SSet.IsLocalization.comp_innerAnodyneExtensions`, which it uses.
- **Question on §7.1.5** — it is already stated in `Suggested.lean` (`innerAnodyneExtensions_shortSubcomplex_ι`).
- **N01** — fixed, as described above.
- **N02** — concerns `sources.toml`, which is not part of the port. Nothing to do.
- **C01, C03, C04 and N03** — already applied in the package. I checked each against the text.

## Fixes made on the upstream-reviewer reading

- **§3.1.2** cited "Part InfinityCategoryFoundations Layer 3", which asks for a whole layer. It now cites:
  - §3.3.9 (tag 054P), the definition of `n`-truncated Kan complexes;
  - §3.3.10 (tag 06QJ), their invariance under homotopy equivalence, which is the step the route uses.
- **Layer Dependencies blocks did not match the *Needs:* lines.** I checked this mechanically, layer by layer.
  - Layer 3: listed InfinityCategoryFoundations §11.1, which no section uses, and omitted §3.3. Corrected.
  - Layers 4 and 8: listed InfinityCategoryFoundations §1.3 where the sections use ModelCategoryTheory, Part
    KanQuillen §2.2.2, §2.2.3 for `Ex^∞`. Corrected.
  - Layer 8: listed "Part Straightening §1.3" (the pith) where §8.2.3 uses Straightening §1.4.2 (two-out-of-six).
    Corrected.
  - Layer 8: listed "Layer 14" where §14.1.2 and §14.2 are used. Corrected.
  - The InfinityCategoryFoundations contract now lists §3.3.9 and §3.3.10.
- **"Downstream consumers"** listed four roadmaps that it said were not consumers, one of them with an ownership
  statement, which belongs in "Scope and ownership" alone.
  - GeneralizedCohomology §2.11 duplicated the boundary paragraph and is dropped there.
  - EnhancedDerivedSheaves, LocalizationOfDGCategories and PresentableNCategories moved, unchanged in substance, into a
    "Neighbouring roadmaps" paragraph of "Scope and ownership".
  - Each claim was re-checked: EnhancedDerivedSheaves §E0.3 and §E3.4 and BordismFormalGroups F6.5 on main;
    LocalizationOfDGCategories (its boundary against the HTT-based family's AdjunctionsAndLocalizations §2.4) and
    PresentableNCategories (`SSet.QCat.bicategory`) at their heads.
- **The overview** said the family index plans two later Parts on top of this one. "Downstream consumers" names three,
  so the overview now names three, adding AccessibleAndPresentable. The overview is also tightened from 614 to about
  600 words; no claim was added.
- **§5.2.2 (2)** read 'with "locally" removed on both sides'. It now reads 'for cocartesian and cartesian fibrations,
  without "locally" on either side', and the route says "and dually" for the converse direction.
- **Two short-form names** that do not resolve as written are now qualified:
  - `Subcomplex.ι` is now `SSet.Subcomplex.ι`;
  - `pullback.snd` is now `CategoryTheory.Limits.pullback.snd`.
  - All other 143 dotted library names of the README elaborate at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`) under
    `#check`, in a temporary copy of the file built with the brief's build command and then restored.

## Citation table for the sections whose citations changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1.2 | InfinityCategoryFoundations §3.3.9 (054P) | yes | yes | definition of `n`-truncated Kan complexes |
| §3.1.2 | InfinityCategoryFoundations §3.3.10 (06QJ) | yes | yes | homotopy equivalent Kan complexes are truncated together |
| §3.1.2 | InfinityCategoryFoundations §11.2 (05EC) | yes | yes | truncated objects of an ∞-category |
| §8.2.7 | InfinityCategoryFoundations §14.2.2 | yes | yes | essential smallness invariant under categorical equivalence |
| §8.2.7 | InfinityCategoryFoundations §14.2.4 (03SN) | yes | yes | inner anodyne map to a κ-small ∞-category, κ uncountable |
| Layer 4, Layer 8 deps | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes | yes | `Ex^∞ X` Kan; `X → Ex^∞ X` mono and weak homotopy equivalence |
| Layer 8 deps | Straightening §1.4.2 (0051) | yes | yes | two-out-of-six for isomorphisms |

## Adversarial mathematics pass (values computed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, direction of `F ⊣ G` | `ℤ ⊆ ℝ`, `x = 1/2` | `⌈1/2⌉ = 1 ≤ n ⇔ 1/2 ≤ n`; floor: `⌊1/2⌋ = 0 ≤ 0` but `1/2 ≰ 0` | ceiling is the left adjoint | none |
| Conventions, duals vs `ExactPairing` | endofunctors of `Type`, `A = Bool` | `ExactPairing P Q` there is `P ⊣ Q`; `(−×A) ⊣ (A→−)` holds; `(A→−)` left adjoint fails: `#(Bool → 1⊔1) = 4`, `#((Bool→1)⊔(Bool→1)) = 2` | `ExactPairing (−×A) (A→−)` | none |
| Conventions, localization without right adjoint | poset `{z<x, z<y}` → `[1]` | collapsing `z ≤ y` gives `Δ[1]`; a right adjoint needs `G(1)` greatest, none | localization, not reflective | none |
| §1.2.1 (1), (3), (4) | `Cat`, `F ⊣ G`, other `F′` with `ε′ : F′G → id` | `γ_X = ε′_{FX} ∘ F′η_X`; `ε ∘ γG = ε′` by naturality and a triangle identity | (4) holds for every 1-morphism `f′` | C02 applied |
| Layer 1 example | `g′(n) = n+1` | `x ≤ ⌈x⌉ + 1`; `1/2 ≤ g′(0) = 1` but `⌈1/2⌉ = 1 ≰ 0` | not a unit | none |
| §1.3.1 Check | `{1} ⊆ [1]`, `{0} ⊆ [1]` | `const₁ ⊣ ι`: unit at 0 is `0 ≤ 1`, counit id; `ι₀ ⊣ const₀`: unit id, counit at 1 is `0 ≤ 1` | one invertible side does not force equivalence | none |
| §1.4.1 vs Mathlib | `tensorLeftHomEquiv X Y Y' Z [ExactPairing Y Y']` | with `Y' = X`: `(X ⊗ A ⟶ B) ≃ (A ⟶ Y ⊗ B)` = (1); `tensorRightHomEquiv`: `(A ⊗ Y ⟶ B) ≃ (A ⟶ B ⊗ X)` = (2) | agrees | none |
| §2.1.1 / `CompatibleUpToHomotopy` faces | 2-simplex vertices 0, 1, 2 | `δ₂σ = Fη : F → FGF`, `δ₀σ = εF : FGF → F`, `δ₁σ = s₀F`; `δ₂τ = ηG`, `δ₀τ = Gε`, `δ₁τ = s₀G` | Z1, Z2 as Kerodon Def. 6.2.1.1 | none |
| §2.3.2 Check | `K(ℤ,2)` | `π₁ = 0` so `hX ≃ *`; `π₂ = ℤ ≠ 0` | needs the right-adjoint hypothesis | none |
| §4.1.1 Check | `1/2 ≤ 1` in `ℝ`, `C′ = ℤ` | local: `1 ≤ n ⇔ 1/2 ≤ n`; colocal at `n = 1`: `1 ≤ 1` but `1 ≰ 1/2` | variances differ | none |
| §4.2.4 (Lean) | `P = ⊥`, `C = ∅` and `C ≠ ∅` | `C ≠ ∅`: no map `C → ∅`, no reflection (both false); `C = ∅`: both true | no degenerate failure | none |
| §4.3.3 Check | `L(x) = x+1` on `ℝ` | `η_{Lx} : x+1 ≤ x+2` not invertible | (1) fails | none |
| §5.1.3 (Lean) | `C = D = ∅` | LHS: `Fun(∅,∅) = Δ[0]` gives `η, ε, σ, τ`; RHS: `M = ∅`, all lifting conditions vacuous | both true | none |
| §5.1.3 Check | `{1} : Δ[0] → Δ[1]` | relative join `{a, 0, 1}`, `a < 1`, `0 < 1`; no edge `a → 0` | no cartesian lift of `0` | none |
| §5.2.1 Check | `{x, y, z}`, `x<z`, `y<z` over `[2]` | `Hom(x, y) = ∅`; `Hom(x, z) ×_{Hom(0,2)} Hom(0,1) = *` | locally cartesian, not cartesian | none |
| §6.1.4 Check | `D = {⊥,d,e,x,y}`, `G` to `[1]` | `F(0) = ⊥`, `F(1) = min{e,x,y} = e`; slice at `d`: `0 ↦ ⊥`; coslice at `d`: `F′(1)` would be `min{x,y}`, none | theorem for slices only | none |
| §6.2.1 Check | `F = {1} : Δ[0] → Δ[1]` | `A_F` is a point; a counit needs an edge `1 → 0` | initial but not a unit | none |
| §6.2.2 Check | `C = D = N(B(ℤ/2))`, `F = id` | component of `id` has `π₁ = Z(ℤ/2) = ℤ/2` | right adjoints alone not contractible | none |
| §7.1.2/§7.1.5 | `C = Δ[2]`, `S` = identities and `0→1`, `1→2` | (2) on all 2-simplices, e.g. `(0,0,1)`: `δ₁ = δ₀ = 0→1`, `δ₂ = id ∈ S`; reflectivity over `2`: four morphism spaces are points; (4): `0→2` the long edge of `(0,1,2)` | `S` short, `C^short` = spine, spine ⊆ `Δ[2]` = `Λ[2,1] ⊆ Δ[2]` | none |
| §8.2.2 Check | circle `Δ[1]/∂Δ[1]` | quotient `Δ[0]`; localization at all edges has `π₁ = ℤ` | mono hypothesis needed | none |
| §8.2.3/§8.2.4 | `Q = Δ[3]/(02, 13)` | `15 − 4 − 2 + 2 = 11` nondegenerate simplices | "eleven" correct | none |
| §8.2.7 route | κ uncountable, `C` κ-small | §8.2.4 gives κ-small `D`; ICF §14.2.4 gives κ-small ∞-category `D′`; Tau Ceti `comp_innerAnodyneExtensions` makes `C → D′` a localization | route complete without ICF §14.1.8 | Needs corrected |
| §9.1.1 Check | Kan `C ≃ ∂Δ[2]` | `W_F` = all edges; `π₁ = ℤ`; `hC → *` essentially surjective and full | not a localization functor | none |
| §9.1.4 Check | `p<q>r<s` → `Δ[2]`, bicyclic `⟨x,y | yx=1⟩` | `N(C)` is the graph `p→q←r→s`; collapsing `r→q` gives the spine; `0→2 ↦ yx = 1`; `xy ≠ 1` | `L∘φ` not a localization functor | none |
| §9.2.3 Check | `W = {⌈x⌉=⌈y⌉}`, `W′ = {⌊x⌋=⌊y⌋}` | `n ∈ ℤ`: `y ≤ n ⇔ x ≤ n`; `c ∉ ℤ`: `Hom(⌈c⌉,c) = ∅ ≠ *`; `W′`: `Hom(c+δ,c) = ∅`, colocal `ℤ` | `W′` satisfies (1), (2) only | none |
| §9.2.5 (Lean), (d) | faces of a 2-simplex | `u = δ₂σ`, `v = δ₀σ`, `w = δ₁σ`; `v ∈ W → (u ∈ W ↔ w ∈ W)` | is (2⁻) | none |
| §9.2.5, `C = N([1])`, `W` all | local objects | `z = 1`: `* → *`; `z = 0`: `∅ → *` | local `{1}`, (a)–(d) all hold | none |
| §12.1.1 Check | `∂Δ[2] → Δ[0]` | surjective; `∂Δ[2]` not weakly contractible (Tau Ceti) | surjectivity not sufficient | none |
| §12.1.5 | `n = 0, 1, 2` | `∂Δ[0] = ∅` (`Z = ∂Δ[1]` gives `Z → Fun(∅,Z) = *` not an equivalence); `∂Δ[1]`: diagonal `Z → Z×Z` fails for `Z` two points; `n = 2` Tau Ceti | true for all `n ≥ 0` | none |
| §13.1.1 Check | `S = Δ[1]` | `λ`: `{0} ↦ 0`, `{1}, {0,1} ↦ 1`; the only edge with degenerate image is `{1} ⊂ {0,1}`; collapsing it gives `Δ[1]` | agrees | none |
| §13.2.4 (Lean) | `S = ∅` | `A = ∅`, `nerve ∅ = ∅`; base change only along `∅ → ∅`; `id_∅` a localization at `∅` (§8.1.3 (1)) | holds | none |
| §9.1.3 (Lean) | `N([1]) → Δ[0]`; `N(ℕ) → Δ[0]` | `[1]`: right adjoint `1`, fully faithful, localization (weakly contractible); `ℕ`: localization but no final object | both sides agree in both cases | none |

## Unresolved

- Which InfinityCategoryTheory family merges is a human decision: the Kerodon-based one, which supplies this roadmap, or
  the HTT-based one, which has its own AdjunctionsAndLocalizations with the same folder names. The README records the
  two as alternative plans.
- The family index and its three Parts call this Part AdjunctionsAndLocalizations; this roadmap's folder is
  AdjointFunctorsAndLocalizations. The README says so in "Scope and ownership". Renaming in the suppliers is not this
  roadmap's to do.
- The supplier Parts are open pull requests. Their numbering can still move; the citations hold at the heads named
  above.
- No suspicious instruction was found in any text read.


Pull request: #5464 (roadmap/adjoint-functors-and-localizations at 25f76eb)
