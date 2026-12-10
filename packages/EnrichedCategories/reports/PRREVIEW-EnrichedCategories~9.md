# Review of EnrichedCategories (pull request #4663 at 129ccff)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new defect. The acceptance test now states the fourth headline theorem on the pinned Tau Ceti's category of `V`-categories, §8.1.5 cites the library's cotensor of symmetric spectra instead of asking for it, and the new proof route of §7.2.2 was checked step by step and is sound. One small correction (the pull request's title) and no format note; none blocking. Kelly's book and the Kelly–Lack article could still not be read, and four points are left to the human reviewers.

## C01 — The pull request's title names only one of the two roadmaps it adds

The description now says that the pull request adds both KanQuillen and EnrichedCategories, but the title still reads "Roadmap: ModelCategoryTheory/KanQuillen (the Kan–Quillen model structure)", so a reader of the list of pull requests does not learn that `TauCetiRoadmap/EnrichedCategories/` (three files, 816 lines) arrives here. A title such as "Roadmaps: ModelCategoryTheory/KanQuillen and EnrichedCategories" would describe the change.

## Questions for the author

- The route of §7.2.2 takes from Kelly–Lack, Prop. 2.4 a regular `κ` with `V` locally κ-presentable, `𝟙_ V` κ-presentable and κ-presentable objects closed under `⊗`, for `V` monoidal with `⊗` cocontinuous in each variable and not assumed symmetric. Does Prop. 2.4 state it without symmetry? I could not read the article. The fact itself holds at that generality (if `V` is locally λ-presentable, choose `κ ≥ λ` uncountable regular with `𝟙_ V` and all tensors of two λ-presentable objects κ-presentable; κ-presentable objects are retracts of κ-small colimits of λ-presentable ones and `⊗` preserves these colimits), so only the wording of the citation is in question.

## Previous findings

- R01 — repaired: `Suggested.lean` imports `TauCeti.CategoryTheory.Enriched.EnrichedCat`, the stand-in instance is gone, and the README lists `CategoryTheory.EnrichedCat.category` among the ordinary Tau Ceti contracts.
- R02 — repaired: §8.1.5 now reads "with Tau Ceti's cotensors `TauCeti.SymmetricSpectrum.cotensor`, right adjoint to the levelwise smash `levelSmashRight` (`levelSmashCotensorAdjunction`)"; the file is in the contracts and the Scope.
- C01 — repaired: §1.1.1 and the contracts cite `UnitGradedNatTrans.comp`, which the pinned file declares.
- C02 — partly repaired: the description now says "and the roadmap **EnrichedCategories** … #4664, which was based on this branch, was squash-merged into it"; the title is unchanged (C01 above).
- C03 — repaired: the Scope says "GeneralizedCohomology §G2.11 plans, for `V` simplicial sets only, the local presentability … §7.2.2 and §7.2.3 prove the local presentability and the filtration for every `V` satisfying their hypotheses".
- N01 — repaired: §4.2.2 cites "Kelly, (3.14) for colimits, with §3.7, for the first clause"; the Kelly entry says "Cited by section, equation and theorem number".
- N02 — repaired: §7.2.2 states the two intermediate facts as targets and has a proof route ending "So `(κ, ℵ₀)` holds, Part AccessibleLimits §5.2.2 makes the algebras for `T` … κ-accessible".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.2.2 `isLocallyPresentable_enrichedCat`, statement and route | `V` sets, `κ = ℵ₁`; `V` terminal; `κ = ℵ₀` as control | sets: countable graphs go to countable categories, agreeing with the Check of AccessibleLimits §5.2.2; terminal: `T` identity, sets; `ℵ₀`: one loop gives an infinite hom set, `T` fails | true; "uncountable" is needed and stated | none |
| §7.2.2, κ-presentable `V`-graphs | graph with `<κ` objects; the functor of objects; a retract | colimit of `<κ` generators over a discrete graph; right adjoint has terminal homs, a connected colimit of terminals is terminal; homs of a retract are retracts | both directions hold; the class is closed under κ-small colimits | none |
| §7.2.2, `T` preserves κ-presentables | object set `S`, `|S| < κ`, path length `n` | `|S|^(n−1) < κ` paths, countably many lengths, `κ` uncountable regular: fewer than κ summands, each a tensor of κ-presentables | true | none |
| §7.2.1 `hasColimits_enrichedCat` | elaborated conclusion; library instance vs inferred | `@HasColimits (EnrichedCat V) (EnrichedCat.category V)`; `inferInstance = EnrichedCat.category V` by `rfl` | the headline is about the library's category | none |
| §4.2.2, first clause | `V` abelian groups, `K = ℤ/2`, `F = Hom(ℤ/2, −)`, `X = ℤ` | `K ⊙ F X = X[2]/2 = 0`; `F(K ⊙ X) = (X/2)[2] = ℤ/2` | the comparison exists and is not invertible; the clause claims only the map | none |
| §8.1.5 | `K = S⁰`; direction of the adjunction | `cotensorLevelIso`: level `n` is `ihom S⁰ E_n ≅ E_n`; `levelSmashRight K ⊣ cotensor K`, the shape `K ⊙ − ⊣ K ⋔ −` of §4.2.1 | true; all thirteen names of the needs line exist at the pin | none |
| §1.1.1, compatibility with `UnitGradedNatTrans.comp` | the pinned file | `comp` and `id` in namespace `TauCeti.UnitGradedNatTrans`; no `unitComp` | citation resolves | none |
| Scope sentence on GeneralizedCohomology §G2.11 | its text on main | "free composition on enriched graphs to prove local presentability"; "left properness by the enriched word filtration of pushouts of free cells" | accurate | none |

The rows for the untouched statements stand as in the previous review, of `a271281`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.2.2 | ModelCategoryTheory, Part AccessibleLimits §5.2.2 | yes, on main | yes: under `(κ, λ)` with `T` preserving κ-presentable objects, algebras for a monad are κ-accessible | `(κ, ℵ₀)` needs `ℵ₀ < κ`, filtered-colimit preservation and κ-presentables preserved; the route supplies each |
| Scope | GeneralizedCohomology §G2.11 | yes, on main | yes: the simplicial case, as described | not a supplier |
| Scope | ModelCategoryTheory, Part EnrichedHomotopyTheory | yes, open pull request | yes: its needs lines cite §7.2.2 and §7.2.3 of this roadmap | consumer |

- Source locators checked against the text: none of the new ones (Kelly (3.14); Kelly–Lack Prop. 2.4, Thm 3.3, Lemmas 4.2, 4.3, Prop. 4.4): see Not verifiable. The route of §7.2.2 was instead checked as mathematics, step by step (rows 1–3).
- Library declarations opened at the pin `f98bd9c`: `CategoryTheory.EnrichedCat.category`, `bicategory.strict` (`TauCeti/CategoryTheory/Enriched/EnrichedCat.lean`); `UnitGradedNatTrans.comp`, `id`, `toOrdinary`; `SymmetricSpectrum.levelSmashRight`, `cotensor`, `levelSmashCotensorAdjunction`, `cotensorLevelIso` (`Spectra/Cotensor.lean`); `levelSmash`, `mappingSpace`, `levelSmashMappingSpaceAdjunction` (`Spectra/MappingSpace.lean`); `levelSmashMappingSpaceAdjunction₂`, `levelSmashCotensorAdjunction₂` (`Spectra/Tensor.lean`); `PointedSSet.simplicialTensor`, `simplicialCotensor`, `simplicialTensorHomEquiv`, `homSimplicialCotensorEquiv`.
- Cross-roadmap citations resolved: 3 (table above).
- Automatic checks: all passed at this head; the only other changes of the pull request are the folder of KanQuillen and the family index, which are its own. Dependency check: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings (all theorems), no error, no `set_option`, no admitted data. `#check @name` on the two theorems of Layer 7: every instance argument present; conclusions `HasColimits (EnrichedCat V)` on `EnrichedCat.category V` and `IsLocallyPresentable.{u, u, max (u+1) v} (EnrichedCat V)`, as the README states.
- Pull request text: the description agrees with the head (two roadmaps, one file outside their folders, the supplier AccessibleLimits §5.2.2, the pin `f98bd9c`); the title does not (C01).

Overlap check: read EnrichedHomotopyTheory, MonoidalModelCategories, BousfieldLocalization (consumers, plan none of this), GeneralizedCohomology, WeakFactorizationSystems and AccessibleLimits on main; GeneralizedCohomology §G2.11 owns the simplicial case of §7.2.2 and §7.2.3 and this roadmap the general base, as the Scope now says; nothing else shared.

Source independence: changed passages only; 4 changed passages (the route of §7.2.2, the locators of §4.2.2, §8.1.5, the Scope sentence), 0 could be set beside a source, since Kelly and Kelly–Lack could not be read; the Scope sentence was compared with GeneralizedCohomology §G2.11 and is a paraphrase; largest share Kelly, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 7 (bifibration over sets, pushouts along free functors, local presentability) is the categorical input of Muro 2015 and of Lurie's HTT §A.3.2 for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack 2001; Layers 1–6 are the standard theory of Kelly's book. Rests on the README's references and on Muro §2, §5 and HTT §A.3.2 as read.

## Not verifiable

- Kelly, (3.14) and §3.7 (§4.2.2), and every other cited section and Thm 4.85: the reprint is on the journal's site, which the project's source service does not classify as a legal place.
- Kelly–Lack, Prop. 2.4, Thm 3.3, Lemmas 4.2, 4.3, Prop. 4.4, Thm 4.5 (§7.2.2): same site; the service found no other legal copy.
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13 (§4.2.1): no legal copy held.
- Dwyer–Kan, §7 (§7.1.2): paywalled, cited by locator only.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kelly, *Basic Concepts of Enriched Category Theory*, carries most locators; its text and contents could not be read, so wording and arrangement (Layers 1–6) were not compared with it. The new route of §7.2.2 could not be set beside Kelly–Lack §4.
- **Licence.** The Kelly reprint and the Kelly–Lack article are on the journal's own site `tac.mta.ca`, which the source service does not classify; whether it counts as a publisher open archive is yours to decide.
- **Scope.** Open pull request #2269 plans tensors and cotensors (its ModelCategories §8.2.1) and colimits and presentability of `Cat_S` (its SimplicialCategories §5.2.1); this series announces it will supersede #2269. Which lands is yours to decide.
- **Scope.** This folder was first reviewed under pull request #4664; the description now says #4664 was squash-merged into this branch. Whether #4663 carries both roadmaps is yours to decide.
