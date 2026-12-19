# Review of EnrichedBousfieldLocalization (pull request #7260 at 4162726)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding about supplier citations: the facts about homotopy cartesian squares that §3.1.3, §4.2.2 and §5.1.2 use are cited to a section of Part ModelCategories that is about homotopy cocartesian squares, or only to the definition, and the section that states them is cited nowhere. Every sampled statement checked against Barwick's arXiv v2 holds as the README states it, and the departures from the source that the README announces were each recomputed and confirmed. There are four small corrections and three format notes, none blocking; two questions are left for the human reviewers.

## R01 (P2) — The calculus of homotopy cartesian squares is cited to Part ModelCategories §3.2.3, which is about cocartesian squares; the section that states it, §3.2.7, is cited nowhere

The needs lines are what the work is scheduled from, so §4.2.2 would be taken up once Part ModelCategories §3.2.3 is done and before the statements it uses exist, and a reader who follows the citation finds pushout squares where pullback squares are used.

In the needs line of §4.2.2 (line 543) and in the supplier contracts (lines 949–950, "§3.2.2, §3.2.3 (homotopy cartesian squares)") the README cites Part ModelCategories §3.2.3. On main that section reads "a pushout square in which all maps are cofibrations between cofibrant objects is homotopy cocartesian", with the characterisation of cocartesian squares; no cocartesian square occurs in §4.2.2. What §4.2.2 uses (a pullback of fibrations between fibrant objects is homotopy cartesian, invariance under levelwise weak equivalence, pasting) is Part ModelCategories §3.2.7, "the dual statements for homotopy cartesian squares". The same section is what §3.1.3 uses for "homotopy cartesian exactly when" and what the first sentence of the route of §5.1.2 uses ("a square with two parallel weak homotopy equivalences"); both cite only the definition, §3.2.2.

Of the same kind, and with the same repair: §3.1.1 and §5.1.2 cite Part ReedyCategories §4.2.2, and the contracts call it "the Reedy model structure" (line 957). The Reedy model structure is §4.1.3 there. §4.2.2 is about weighted colimits and limits for one fixed Reedy cofibrant weight. That `hMap(X, Y)` is a Kan complex, and that the comparison map in the route of §5.1.2 is a fibration, need a map of weights against a Reedy cofibration, which is §4.2.1 (i) of that Part.

Smallest change: in the needs line of §4.2.2 replace `§3.2.3` by `§3.2.7`; add `§3.2.7` to the needs lines of §3.1.3 and §5.1.2; add Part ReedyCategories `§4.2.1` to the needs lines of §3.1.1 and §5.1.2; in the contracts write "§3.2.2, §3.2.7 (homotopy cartesian squares)" and "§4.1.3 (the Reedy model structure), §4.2.1, §4.2.2 (weighted colimits and limits)".

## C01 — `metadata.toml` has no `core = true`

The roadmap is homotopy theory, and the family it extends, ModelCategoryTheory, carries `core = true` after its topic on main. Without the key the roadmap is passed over by the workers that choose core roadmaps. The branch predates the key (main's README describes it under "Filing a roadmap"); add the line `core = true` after `topic = "math.CT"`.

## C02 — The locator of §3.1.4 does not mention simplicial model categories

§3.1.4 (line 337) cites Barwick, Scholium 2.3, for the comparison of `hMap` with the mapping space of a simplicial model category. The scholium compares the function complexes built from a cosimplicial resolution, from a simplicial resolution and from the hammock localization; it says nothing of a simplicial enrichment. The statement follows from it only through the resolution `n ↦ Δ[n] ⊙ X` of Part BousfieldLocalization §3.1.2, which the needs line already cites. Either say so ("Barwick, Scholium 2.3, applied to the resolution of Part BousfieldLocalization §3.1.2") or cite the place in Hirschhorn's Ch. 16–17 that states it.

## C03 — §3.2.4 assumes left properness, which neither its statement nor its route uses

§3.2.4 (line 400) is stated "for a left proper combinatorial `M`". Its route takes Dugger's presentation by a left proper simplicial `A`, which Part BousfieldLocalization §3.3.4 gives for every combinatorial model category, and §3.2.3, which has no properness hypothesis; the properness of `M` is never used, and Barwick's Lemma 2.10 is stated for combinatorial `M`. The statement would read "for a combinatorial `M`"; left properness first enters in §3.2.1 (pushouts) and §3.3.1.

## C04 — The description's account of the Postnikov exclusion and of the revision is that of an earlier head

The description says "The Postnikov model structure on towers (Prop. 2.48) and what depends on it (hypercompletion, the spectral analogues) are out of scope". At the head the README gives the spectral analogues reasons of their own (Def. 3.22 forces the identity of a truncated object to vanish; fibrant objects of an enriched localization over spectra are closed under suspension), and gives two readings of (2.48.2.4). The section "Revision" describes the second of four commits; the two later ones add the Check that left properness cannot be dropped from §3.3.1, the chain-complex Check of §5.1, the references to Barton and to Prop. 5.41 of the published version. Text that would be right: "The Postnikov structure on towers (Prop. 2.48), hypercompletion and the spectral analogues are out of scope; the README gives a separate reason for each", with one sentence for the later commits.

## N01 — §2.1.1 has no needs line

Every other numbered item has one. §2.1.1 uses Mathlib's pseudofunctors and Part ModelCategories §2.1.1 (Quillen adjunctions); say so, or say that it needs nothing beyond the libraries.

## N02 — Five names of `Suggested.lean` do not occur in the README

`IsLeftProperModel`, `IsLeftQuillenBifunctor`, `IsMonoidalModelCategory`, `IsModelCategoryOver` and `IsCombinatorialModel` are declared in the Lean file and named nowhere in the README. One sentence in the Conventions (that the Lean file restates these five classes of the family in the family's form) would let a reader match the two files.

## N03 — The summary opens by naming the article instead of the mathematics

"This roadmap formalizes Barwick's *On (enriched) left Bousfield localizations of model categories*" describes the roadmap by its source. It would read better, and closer to the house rule that a roadmap does not present itself as following a source, to open with what is built and cite the article as the source of the statements.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1.1 cofibrant-domain criterion (Barwick Cor. 1.12), `isTractableModel_of_generatingCofibrations` | trivial structure on sets, `I = {∅→1, 1⊔1→1}`; the README's route step by step | `∅.rlp.llp` = isomorphisms = trivial cofibrations; no square from `∅→1` factors through `J = ∅`; route's `X'→Y'` a trivial cofibration | holds; route sound | none |
| §1.1.3, `isTractableModel_of_cofibrations_eq` | `N` with the cofibrations of a tractable structure | cofibrant objects agree, so `I` has `N`-cofibrant domains; §1.1.1 applies | holds; Lean more general than README, says so | none |
| Checks of §1.1 | `Under X`, `X` not cofibrant | `X → X ⊔ A` is a pushout of `∅ → A`, a cofibration: domain cofibrant in `Under X` | true | none |
| §2.1.1 sections (Def. 1.24) | constant pseudofunctor; `K` discrete; `K` a group; Mathlib `CoGrothendieck.Hom` | right sections give `K ⥤ M`, left `Kᵒᵖ ⥤ M`; `mapComp : (g≫f)* ≅ f* ⋙ g*`, `inv` right, `hom` left; group: `φ g` invertible | determined; source's indices are exchanged as the README says | none |
| §2.1.2 adjoints of evaluation | right sections; left sections | `E k (D ℓ A) = ∐_{f:ℓ→k} f_! A`; left adjoint at `k`: `∐_{f:k→ℓ} f* A`; right adjoint at `k`: `∏_{f:ℓ→k} f_* A` | types and directions agree | none |
| §2.2.1, §2.2.2 (Thms 1.30, 1.32, Prop. 1.33) | arrow category `ℓ → k`; tractability | cofibrant iff `X ℓ` cofibrant and `f_!(X ℓ) → X k` cofibration; `E k (D ℓ j) = ∐ f_! j`; injective tractability not claimed (Simpson: not known) | holds | none |
| §2.2.3 (Lemma 1.25, Prop. 1.34) | mate `Λ ℓ f* → f* Λ k` | direction is the one a right section needs: `Λ X ℓ → Λ f* X k → f* Λ X k` | left adjoint well defined | none |
| §3.1.1–§3.1.5 homotopy function complexes | trivial structure on sets; path fibration over `K(ℤ,1)` | constant cosimplicial object Reedy cofibrant, `hMap` discrete; constant `ΩB → PB` commutes, induced map `ΩB → ΩB` constant, not an equivalence | statements about the functor into simplicial sets, as claimed | R01, C02 |
| §3.2.1, Conventions local objects (Def. 2.6) | `∂Δ[n+1] → Δ[n+1]`; `∂Δ[1] → Δ[0]`; `S = ∅` | `π_j = 0` for `j ≥ n`; empty or contractible, equivalences iff both empty or both non-empty; all objects, weak equivalences | Checks true | none |
| §3.2.2–§3.2.4 accessibility (Lemmas 2.9, 2.10) | route through a Quillen equivalence `F ⊣ G` | `hMap_A(G R s, G Z) ≃ hMap_M(s, Z)`; preimage under accessible `G R` | sound; left properness unused | C03 |
| §3.3.1 `L_S M` (Thm 2.11) | Barton's poset `a≤b≤d`, `a≤c≤d`; `S` of weak equivalences | model axioms hold; `Ho`: `a≅b ≤ c ≤ d`; local objects `c, d`; local equivalences: identities, `a→b`, `a→c`; pushout `b→d` not local | left properness necessary; source's statement omits it | none |
| §3.3.2, `exists_leftBousfieldLocalization` | `N'` with same cofibrations, `W ≤ W'`, `S ≤ W'`; `S = ∅` | cofibrant replacement of `s` lies in `W'`, identity left Quillen from `L_S M`, so `W_{L_S} ≤ W'`; `S = ∅` gives `M` | minimality holds and determines `L_S M` | none |
| §4.1.1–§4.1.3 (Def. 2.17, Lemmas 2.18–2.22, Cor. 2.23) | `E` = fibrant objects; `E` = all objects, `F = Ex^∞` | pullback of fibrant objects along a fibration is fibrant; `Y ×_{rY} Z ∈ E`, its map to `Z` a weak equivalence by right properness | holds; Cor. 2.23 proved by two base changes | none |
| §4.2.1, §4.2.2 (Lemmas 2.25–Prop. 2.32) | `K(ℤ,1)×K(ℤ,2) → K(ℤ,1)`, `S = {∂Δ[3]→Δ[3]}` | square to `id` not homotopy cartesian; directly: no lift against `K(ℤ,2) → cone` | both halves of §4.2.2 rederived; Check true | R01 |
| §5.1.1 enriched local objects (Def. 3.17) | chain complexes over `k`, `S = {0 → k}`; cotensor | `(S/V)`-local iff acyclic; `S`-local iff `H_n = 0`, `n ≥ 0`; `M(B, K⋔Z) ≅ [K, M(B,Z)]`, right Quillen for cofibrant `K` | notions differ as stated; cotensor closure holds without symmetry | none |
| §5.1.2 (Hirschhorn 17.8.18) | fibration `p` between fibrant objects | trivial fibration onto the pullback is surjective on vertices; vertices are squares from `i` to `p` | `p ∈ I.rlp` | R01 |
| §5.1.3, §5.2.1 (Thm 3.18), `exists_enrichedLeftBousfieldLocalization` | both directions of the comparison; pushout-product on generators | `hMap_V(K, M(f,Z)) ≃ hMap_M(f, K⋔Z)`; unit: `hMap_V(Q𝟙, M(B,Z)) ≃ hMap_M(B,Z)`; `K⊙f`, `L⊙f` local, so `i□f` local | route closes the gap in the source's proof | none |
| §5.2.2 minimality and universal property | `N'` a `V`-model structure with `S ≤ W'` | `s'` trivial cofibration of `N'`, `i □ s'` trivial cofibration, so `W_{L_{I□S'}} ≤ W'` | Lean statement true and determines the structure | none |
| §5.3.1 (Prop. 3.19) | `M = V` Kan–Quillen, `G` = point | internal hom from the point is the identity; class of good `A` closed under homotopy colimits | holds | none |
| §6.1.1 generation (Def. 1.3, Cor. 2.35) | cell complexes; retracts | pushouts and transfinite composites of cofibrations of cofibrant objects are homotopy colimits; retract = sequential homotopy colimit | holds for the closure notion | none |
| §6.2.1 homotopy images (Thm 2.37) | sets; Kan complexes | local iff homotopy fibres of `hMap(A,X') → hMap(A,Y)` empty or contractible; sets: image factorization | holds, in `Ho(Over Y)` | none |
| §6.3.1 (Prop. 2.39) | `K` discrete with two objects; `K` with initial object | `Lcolim(const Z) = Z ⊔ Z ≠ Z`; `K → 1` a right adjoint when `K` has an initial object | added hypothesis necessary and sufficient | none |
| §6.4.1 (Thm 2.42) | map `D k (f_! A) → D ℓ A` | on `Hom(−, X)` it is `a ↦ φ f ∘ a` under `f_! ⊣ f*` | local iff `hMap(A, φ f)` equivalence | none |
| §6.5.1 truncation (Prop. 2.47) | `n = −1`, `j = 0`; `n ≥ 0` | `S⁰ → ∗` local iff empty or contractible; `π_k = 0` for `k ≥ n+1`; agrees with `SSet.IsTruncated` at `n = −1` | holds with `j > n` | none |
| §6.6.1–§6.6.3 (Props 3.30–3.33, Thm 3.36), headline on `τ`-descent | two-point discrete space; trivial topology; `(yK·i) □ (yL·(∅→𝟙))` | empty sieve gives `F ∅ ≃ ∗`, then `F X ≃ F{1} × F{2}`; maximal sieve has terminal arrow; equals `(yK × yL)·i`, unit cofibrant | "exactly when" holds; descent Checks true | none |
| §6.6.5 (Thm 3.38) | `U ↦ W × U` on arrows of a sieve | right adjoint to the forgetful functor; comma category has initial object `(T, graph)` | descent transported | none |
| Scope: Postnikov exclusion (Prop. 2.48, Def. 3.22) | Postnikov tower of `K(ℤ,2)`; `ΣHℤ` | `[S², K(ℤ,2)] = ℤ → ∗` not bijective; loop tower: `π₁`: `ℤ → 0` at level 2; `π_j RMor(Σ^{-j}X, X) ∋ id` | exclusions justified | none |

- Source locators checked against the text: every locator into Barwick's arXiv v2 that the sampled targets, the Conventions and the scope section give (the whole text was read), the 3 into Simpson's arXiv v1, Barton's answer (author, date 13 March 2019, the example); all agree except the one of C02.
- Library declarations opened at the pin: `Pseudofunctor.CoGrothendieck` and `CoGrothendieck.Hom`, `CoGrothendieck.forget`, `Pseudofunctor.StrongTrans`, `Presieve.category`, `MonoidalLeftAction.actionLeft`, `actionRight`, `Functor.LeftLinear`, `Functor.PushoutObjObj`, `ModelCategory.over`, `IsLocallyPresentable`, `MorphismProperty.IsSmall`, Tau Ceti `SSet.IsWeakHomotopyEquivalence`; no model-categorical left properness, combinatoriality, tractability or Bousfield localization at the pins.
- Cross-roadmap citations resolved: 109, each opened; 77 on main (Parts AccessibleLimits, WeakFactorizationSystems, ModelCategories) and 32 at the head of the open pull request #5440 that adds Parts ReedyCategories, KanQuillen, MonoidalModelCategories and BousfieldLocalization. The table follows.
- The dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. It does not see the four Parts of #5440; by hand, no roadmap on main or in an open pull request cites this one, so there is no cycle.
- The section check at this head: 32 unresolved citations, no other line. With the four READMEs of #5440 added to a copy of the tree: `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`; a deliberately wrong id was then reported.
- Elaboration of `TauCetiRoadmap/EnrichedBousfieldLocalization/Suggested.lean`: four `sorry` warnings, nothing else. Elaborated types compared with §1.1.1, §1.1.3, §3.3.1–§3.3.2, §5.2.1–§5.2.2: same hypotheses; no binder lost. No theorem closes in one tactic (each asks for a constructed generating set or model structure); the five restated classes agree with the declarations of Parts MonoidalModelCategories and BousfieldLocalization at #5440.
- Downstream use: `L_S M` exists (§3.3.1), 6 clauses: model category → Mathlib `ModelCategory`; left proper → Part ModelCategories §3.3.1; combinatorial → §4.1.1 there; small `S` → `MorphismProperty.IsSmall`; local equivalences → §3.1.1, §3.2.1; conclusion → §3.3.1, in Lean through §3.3.2.
- Downstream use: `L_{S/V} M` exists (§5.2.1), 6 clauses: tractable → §1.1.1; monoidal model category → Part MonoidalModelCategories §2.1.1; `V`-model category → §3.1.1 there; `(S/V)`-local → §5.1.1 with §3.2.1 there; `V`-model conclusion → §5.2.1; minimality → §5.2.2, in Lean. Downstream use: `τ`-local projective structure (§6.6.3), 5 clauses: site → Mathlib `GrothendieckTopology`; projective structure → Part ModelCategories §6.1.2; descent → Conventions with §6.2.2 there and `Presieve.category`; `V`-action → §6.6.1; existence → §5.2.1; not in Lean, the docstring says why.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1.1 | Part ModelCategories §4.1.1 | yes, main | yes |  |
| §1.1.1 | Part ModelCategories §4.1.3 | yes, main | yes |  |
| §1.1.1 | Part ModelCategories §4.2.1 | yes, main | yes |  |
| §1.1.1 | Part WeakFactorizationSystems §2.1.2 | yes, main | yes |  |
| §1.1.2 | Part ModelCategories §2.1.1 | yes, main | yes |  |
| §1.1.2 | Part ModelCategories §5.1.3 | yes, main | yes |  |
| §1.1.2 | Part ModelCategories §6.1.1 | yes, main | yes |  |
| §1.2.1 | Part ModelCategories §6.1.2 | yes, main | yes |  |
| §1.2.1 | Part ModelCategories §6.1.3 | yes, main | yes |  |
| §2.1.3 | Part AccessibleLimits §1.2.5 | yes, main | yes |  |
| §2.1.3 | Part AccessibleLimits §2.1.5 | yes, main | yes |  |
| §2.1.3 | Part AccessibleLimits §6.1.1 | yes, main | yes |  |
| §2.1.3 | Part AccessibleLimits §7.1.2 | yes, main | yes |  |
| §2.1.4 | Part AccessibleLimits §7.1.2 | yes, main | yes |  |
| §2.2.1 | Part ModelCategories §3.3.1 | yes, main | yes |  |
| §2.2.1 | Part ModelCategories §5.1.3 | yes, main | yes |  |
| §2.2.1 | Part ModelCategories §6.1.1 | yes, main | yes |  |
| §2.2.2 | Part ModelCategories §3.3.1 | yes, main | yes |  |
| §2.2.2 | Part ModelCategories §4.2.2 | yes, main | yes |  |
| §2.2.2 | Part ModelCategories §5.1.2 | yes, main | yes |  |
| §2.2.2 | Part ModelCategories §6.1.1 | yes, main | yes |  |
| §2.2.3 | Part ModelCategories §2.1.1 | yes, main | yes |  |
| §2.2.3 | Part ModelCategories §2.2.1 | yes, main | yes |  |
| §3.1.1 | Part BousfieldLocalization §3.1.1 | yes, head of the open pull request adding the Part | yes | stated there for a small source category; §3.1.1 here states the functorial case as its own target |
| §3.1.1 | Part ReedyCategories §4.1.3 | yes, head of the open pull request adding the Part | yes |  |
| §3.1.1 | Part ReedyCategories §4.2.2 | yes, head of the open pull request adding the Part | in part | fixed cofibrant weights only; maps of weights are §4.2.1 (R01) |
| §3.1.1 | Part ModelCategories §1.1.1 | yes, main | yes |  |
| §3.1.1 | Part ModelCategories §1.1.4 | yes, main | yes |  |
| §3.1.3 | Part ModelCategories §2.1.1 | yes, main | yes |  |
| §3.1.3 | Part ModelCategories §2.4.1 | yes, main | yes |  |
| §3.1.3 | Part ModelCategories §3.2.2 | yes, main | yes | the definition; the calculus of such squares is §3.2.7 (R01) |
| §3.1.4 | Part BousfieldLocalization §3.1.2 | yes, head of the open pull request adding the Part | yes |  |
| §3.1.5 | Part ModelCategories §3.1.1 | yes, main | yes |  |
| §3.1.5 | Part ModelCategories §3.2.2 | yes, main | yes | the definition; the calculus of such squares is §3.2.7 (R01) |
| §3.1.5 | Part ModelCategories §6.1.2 | yes, main | yes |  |
| §3.1.5 | Part ModelCategories §6.2.2 | yes, main | yes |  |
| §3.2.1 | Part ModelCategories §3.3.1 | yes, main | yes |  |
| §3.2.1 | Part ModelCategories §3.3.3 | yes, main | yes |  |
| §3.2.2 | Part ModelCategories §4.1.2 | yes, main | yes |  |
| §3.2.2 | Part ModelCategories §4.1.3 | yes, main | yes |  |
| §3.2.2 | Part AccessibleLimits §6.2.1 | yes, main | yes |  |
| §3.2.2 | Part AccessibleLimits §6.2.2 | yes, main | yes |  |
| §3.2.2 | Part KanQuillen §1.2.2 | yes, head of the open pull request adding the Part | yes |  |
| §3.2.3 | Part ModelCategories §2.2.1 | yes, main | yes |  |
| §3.2.4 | Part ModelCategories §4.1.2 | yes, main | yes |  |
| §3.2.4 | Part ModelCategories §4.1.3 | yes, main | yes |  |
| §3.2.4 | Part AccessibleLimits §6.2.1 | yes, main | yes |  |
| §3.2.4 | Part AccessibleLimits §7.1.2 | yes, main | yes |  |
| §3.2.4 | Part BousfieldLocalization §1.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §3.2.4 | Part BousfieldLocalization §2.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §3.2.4 | Part BousfieldLocalization §3.3.4 | yes, head of the open pull request adding the Part | yes |  |
| §3.3.1 | Part ModelCategories §4.2.1 | yes, main | yes |  |
| §3.3.1 | Part ModelCategories §4.2.2 | yes, main | yes |  |
| §3.3.1 | Part ModelCategories §4.2.4 | yes, main | yes |  |
| §3.3.2 | Part ModelCategories §2.1.1 | yes, main | yes |  |
| §3.3.2 | Part ModelCategories §2.1.4 | yes, main | yes |  |
| §3.3.2 | Part ModelCategories §2.3.2 | yes, main | yes |  |
| §3.3.3 | Part ModelCategories §2.3.1 | yes, main | yes |  |
| §3.3.4 | Part BousfieldLocalization §1.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §3.3.4 | Part BousfieldLocalization §2.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §4.1.1 | Part ModelCategories §3.3.1 | yes, main | yes |  |
| §4.1.1 | Part ModelCategories §3.3.4 | yes, main | yes |  |
| §4.1.3 | Part ModelCategories §3.2.2 | yes, main | yes | the definition; the calculus of such squares is §3.2.7 (R01) |
| §4.1.3 | Part ModelCategories §3.3.4 | yes, main | yes |  |
| §4.2.2 | Part ModelCategories §3.2.2 | yes, main | yes | the definition; the calculus of such squares is §3.2.7 (R01) |
| §4.2.2 | Part ModelCategories §3.2.3 | yes, main | no | homotopy cocartesian only; the cartesian statements are §3.2.7 (R01) |
| §4.2.2 | Part ModelCategories §3.3.1 | yes, main | yes |  |
| §5.1.1 | Part MonoidalModelCategories §3.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §5.1.1 | Part MonoidalModelCategories §3.2.1 | yes, head of the open pull request adding the Part | yes |  |
| §5.1.1 | Part MonoidalModelCategories §3.2.2 | yes, head of the open pull request adding the Part | yes |  |
| §5.1.2 | Part ReedyCategories §4.1.3 | yes, head of the open pull request adding the Part | yes |  |
| §5.1.2 | Part ReedyCategories §4.2.2 | yes, head of the open pull request adding the Part | in part | the fibration of the route needs §4.2.1 (i) (R01) |
| §5.1.2 | Part ModelCategories §3.2.2 | yes, main | yes | the definition; the calculus of such squares is §3.2.7 (R01) |
| §5.1.2 | Part KanQuillen §2.3.1 | yes, head of the open pull request adding the Part | yes |  |
| §5.1.3 | Part MonoidalModelCategories §3.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §5.2.1 | Part MonoidalModelCategories §1.1.2 | yes, head of the open pull request adding the Part | yes |  |
| §5.2.1 | Part MonoidalModelCategories §3.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §5.2.3 | Part BousfieldLocalization §2.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §5.3.1 | Part MonoidalModelCategories §1.1.2 | yes, head of the open pull request adding the Part | yes |  |
| §5.3.1 | Part MonoidalModelCategories §2.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §5.3.1 | Part MonoidalModelCategories §3.1.2 | yes, head of the open pull request adding the Part | yes |  |
| §6.1.1 | Part ModelCategories §3.1.1 | yes, main | yes |  |
| §6.1.1 | Part ModelCategories §3.2.6 | yes, main | yes |  |
| §6.1.1 | Part ModelCategories §3.3.5 | yes, main | yes |  |
| §6.1.1 | Part BousfieldLocalization §3.3.1 | yes, head of the open pull request adding the Part | yes |  |
| §6.2.1 | Part ModelCategories §3.2.2 | yes, main | yes | the definition; the calculus of such squares is §3.2.7 (R01) |
| §6.2.1 | Part ModelCategories §3.3.1 | yes, main | yes |  |
| §6.3.1 | Part ModelCategories §2.2.1 | yes, main | yes |  |
| §6.3.1 | Part ModelCategories §6.1.2 | yes, main | yes |  |
| §6.3.1 | Part ModelCategories §6.1.4 | yes, main | yes |  |
| §6.3.1 | Part ModelCategories §6.2.2 | yes, main | yes |  |
| §6.3.1 | Part ModelCategories §6.2.5 | yes, main | yes |  |
| §6.5.1 | Part BousfieldLocalization §2.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §6.5.1 | Part BousfieldLocalization §2.1.3 | yes, head of the open pull request adding the Part | yes |  |
| §6.5.1 | Part KanQuillen §5.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §6.6.1 | Part ModelCategories §6.1.2 | yes, main | yes |  |
| §6.6.1 | Part ModelCategories §6.1.3 | yes, main | yes |  |
| §6.6.1 | Part ModelCategories §6.1.4 | yes, main | yes |  |
| §6.6.1 | Part MonoidalModelCategories §1.1.2 | yes, head of the open pull request adding the Part | yes |  |
| §6.6.1 | Part MonoidalModelCategories §2.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §6.6.1 | Part MonoidalModelCategories §3.1.1 | yes, head of the open pull request adding the Part | yes |  |
| §6.6.2 | Part ModelCategories §3.1.1 | yes, main | yes |  |
| §6.6.2 | Part ModelCategories §6.2.2 | yes, main | yes |  |
| §6.6.2 | Part ModelCategories §6.2.4 | yes, main | yes |  |
| §6.6.2 | Part ModelCategories §6.2.5 | yes, main | yes |  |
| §6.6.2 | Part MonoidalModelCategories §3.2.1 | yes, head of the open pull request adding the Part | yes |  |
| §6.6.2 | Part MonoidalModelCategories §3.2.2 | yes, head of the open pull request adding the Part | yes |  |
| §6.6.4 | Part ModelCategories §6.2.1 | yes, main | yes |  |
| §6.6.5 | Part ModelCategories §6.2.5 | yes, main | yes |  |

Overlap check: read BousfieldLocalization, MonoidalModelCategories and EnrichedHomotopyTheory (open, #5440), ModelCategories and AccessibleLimits (main), UnstableMotivicHomotopyTheory (open); nothing shared. Part BousfieldLocalization lists the non-simplicial and the enriched localization as not its own; UnstableMotivicHomotopyTheory's Nisnevich-local structure is its own instance of Part BousfieldLocalization §2.1.1.

Source independence: 18 passages compared with 3 sources (Barwick arXiv v2, Simpson arXiv v1, Barton's answer), none shared; largest share Barwick, 60 of 73 locators; contents compared with Barwick: Layers 1, 3, 5 come in the order the needs force (§3.3.4 needs §1.1.3, §5.1.3 needs §3.1.3, §5.2.1 needs §3.3.1), the applications of its §2 and §3 are regrouped in Layer 6, three of its subsections have no layer: independent.

Research link: Layers 3 and 5 are Smith's existence theorem and the enriched localization of Barwick (2010); Simpson, *Homotopy Theory of Higher Categories* (arXiv v1, §9.3 and Lemma 15.4.2, read), builds on tractable model categories and cites Barwick for them. Rests on the sources read.

Scope: mainstream mathematics — Barwick, Homology, Homotopy and Applications 12 (2), 2010, 245–320, carries the headline targets (venue verified from the Crossref record of DOI 10.4310/hha.2010.v12.n2.a9); Hirschhorn, AMS Surveys and Monographs 99, 2003 (Crossref), the function complexes. No cited author is the pull request's.

## Not verifiable

- The published version of Barwick (HHA): the locators Lemmas 2.3, 2.4, Cor. 2.7, Lemmas 4.5, 4.6, Thms 4.7, 4.46, 4.56 and Prop. 5.41, and what the README says of them (that Thm 4.7 assumes left properness, what (4.46.1) concludes, what Prop. 5.41 asserts). The journal's site refuses automated reading and arXiv has no later version than v2.
- Hirschhorn's book: Thm 3.3.19, Prop. 3.4.4, Prop. 13.1.2, §17.4, Prop. 17.4.16, Thm 17.7.7, Def. 17.8.1, Thm 17.8.18, §19.4. No legal copy could be read; the statements cited to it were checked as mathematics, and Barwick's own citations of the same numbers agree.

Automatic checks set aside as false positives: the 32 unresolved citations of the section check, all of the four Parts that only the open pull request #5440 adds, which the description names as merging first (with those Parts in the tree the check reports none); the name `SSet.IsTruncated` reported as found nowhere, which is the name Part KanQuillen §5.1.1 proposes; the four leads on binders lost from the theorems of the Lean file, where the binders are present as instance arguments.

## Source issues

- **Error** in Barwick at Thm 2.11, p. 17: the source says the localization exists for every combinatorial model category; it should be assumed left proper, as its proof uses; Barton's four-object poset is a counterexample; affects a stated result.
- **Gap** in Barwick at Thm 3.18, proof, pp. 33–34: the pushout-product step takes the hom objects out of a local trivial cofibration to be weak equivalences, which is conclusion (3.18.5), derived only afterwards; it should be proved first, through cotensors of local objects; affects the proof.
- **Misprint** in Barwick at (3.18.1), p. 33: the source says the localization is "right tractable", a term it does not define; it should be tractable; affects nothing.
- **Error** in Barwick at Prop. 2.39, p. 24: the source says the colimit–constant adjunction becomes a Quillen equivalence for every small index category; it should ask that constant diagrams have their value as homotopy colimit (false for two discrete objects); affects a stated result.
- **Error** in Barwick at Prop. 2.48, (2.48.2.4), pp. 26–27: the source says the towers with isomorphisms on homotopy groups of mapping spaces below degree `n` are the fibrant objects of a left Bousfield localization; that class is not closed under homotopy pullback; affects a stated result.
- **Error** in Barwick at Def. 3.22 and Prop. 3.23, p. 35: the source says truncated objects have derived spectral hom from every object vanishing above degree `n`; applied to desuspensions this forces the object to be zero; affects a stated result.
- **Gap** in Barwick at Thm 2.42, p. 25: the source says the homotopy limit structure exists for a combinatorial right Quillen presheaf; the localization it uses needs the presheaf left proper; affects the proof.
- **Misprint** in Barwick at (1.24.4), p. 11: the source says a right section has maps from `X_k` to `f⋆X_ℓ` for `f : ℓ → k`; it should be from `X_ℓ` to `f⋆X_k`, and dually; affects nothing.

## For the human reviewers

- Not tested: the README says (line 903) that Prop. 5.41 of the published version asserts a model structure which, by its own argument, cannot be an enriched localization; the published text could not be read here, so that sentence about the paper is unchecked.
- Licence: the Check of §3.3 (lines 469–475) restates, in the README's own words and with attribution, a counterexample from a MathOverflow answer by Reid Barton, which the site publishes under CC BY-SA 4.0.
