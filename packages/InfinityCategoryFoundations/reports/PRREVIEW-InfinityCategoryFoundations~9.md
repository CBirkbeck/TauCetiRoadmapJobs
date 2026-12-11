# Review of InfinityCategoryFoundations (pull request #5273 at e854e6b)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/InfinityCategoryFoundations/`
**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review. §12.4.5 now derives that `T → Δ[T]` is inner anodyne from the pushout-join theorem §5.6.2 and the left anodyne vertex inclusion §5.4.5, and §10.5.3 gives the chains of `Φ(Δ[n])` with a common greatest element, as Kerodon, Ex. 4.6.7.27 does. The four earlier small corrections are applied and the new route of §14.3.4 answers the earlier question. There is one small correction, on the pull request's dependency block, no format note, and four facts for the human reviewers.

## C01 — The "Depends on" block of the description names pull requests that are no longer open

The block `<!-- depends-on -->` reads "#4660, #4661, #4662, #4663, #4665, #4666, #4667". None of these seven is among the open roadmap pull requests. The suppliers this Part cites are now elsewhere: ModelCategoryTheory with its Parts ModelCategories, WeakFactorizationSystems and AccessibleLimits is on main, and EnrichedCategories with the Parts KanQuillen, CylinderModelStructures, MonoidalModelCategories, BousfieldLocalization, EnrichedHomotopyTheory and ReedyCategories are added by #5440, whose title says it combines #4661 through #4667. A reader who follows the block finds no open supplier. The block would read "**Depends on:** #5440". The README is unaffected: it cites every supplier by roadmap name and section.

## Previous findings

- R01 — repaired: "under it the inclusion `Δ[m] ∨ Δ[n] ⊆ Δ[m + n]` is the pushout-join of `∅ ⊆ Δ[m − 1]` with the inclusion of the vertex `0` into `Δ[n]` … inner anodyne by §5.6.2"; §5.4.5 and §5.6.2 are in the `*Needs:*` line.
- R02 — repaired: "with `S_m` a singleton `{s}` and `s = max S_i` for all `i` (Kerodon, Ex. 4.6.7.27, tag 01M0)".
- C01 — repaired: §8.2.4 reads "paste by Part ModelCategories §3.2.7. By the invariance of Part ModelCategories §3.2.7 under the levelwise weak equivalence".
- C02 — repaired: §8.3.2 reads "(HTT, Def. A.3.3.1, p. 870, for the Joyal model structure)".
- C03 — repaired: the two statements are no longer in `Suggested.lean`; its module docstring names them as "two statements that follow in a few lines from the libraries", with the pinned declarations.
- C04 — repaired: §14.0.3 reads "HTT writes κ ≪ λ for "`κ ≤ ecf(λ)`" between regular cardinals".
- Question on §14.3.4 — answered: the route asks only "`λ' ≤ λ` with `κ ≤ λ'`" and builds `λ'` for singular λ as "the successor of the larger of μ and κ".

## Verified sound

| Statement | Instances tried | Value on one side | Value on the other | Result / change |
|---|---|---|---|---|
| §12.4.5, `Δ[m] ∨ Δ[n] ⊆ Δ[m + n]` | m = n = 1; general m, n ≥ 1; n = 0 | pushout-join of `∅ ⊆ Δ[m−1]`, `{0} ⊆ Δ[n]`: `Δ[m−1] ⋆ {0}` on 0..m, `∅ ⋆ Δ[n]` on m..m+n, glued at m | `Δ[m] ∨ Δ[n]`; for m = n = 1: `Λ[2,1] ⊆ Δ[2]` | Agrees; §5.6.2 applies (g left anodyne by §5.4.5); beads have `n_i ≥ 1` by §12.4.3 |
| §12.4.5, induction on beads | T = `Δ[1] ∨ Δ[1] ∨ Δ[1]` | `T → Δ[2] ∨ Δ[1]` pushout of `Λ[2,1] ⊆ Δ[2]` | then `Δ[2] ∨ Δ[1] ⊆ Δ[3]`, the case m = 2, n = 1 | Composite inner anodyne; Dugger–Spivak M Lemma 9.2 (line 1493) proves the case n = 1 this way |
| §10.5.3, simplices of `Φ(Δ[n])` | n = 1, edge `{0,1} ⊇ S₁` | §1.0.6: `I_m = {0, k}`, vertex k ↦ max S: `S₁ = {1}` | README: `s = max S_i`: `S₁ = {1}`; Kerodon Ex. 4.6.7.27 (b): largest element | Agrees |
| §14.3.4, choice of `λ'` | λ regular; λ = ℵ_ω, κ = ℵ₀; κ = cf(λ) a limit cardinal | singular: least cardinals successors `< λ`, fewer than κ ≤ cf(λ) of them, sup μ < λ; `λ' = max(μ, κ)⁺` | `λ'` regular, uncountable (κ infinite), `< λ` (κ ≤ cf(λ) < λ, λ limit), `κ ≤ λ'` | §14.3.2 applies at `λ'`; §14.2.8 at λ with `κ ≤ ecf(λ)`; statement equals Kerodon Cor. 4.9.7.8 |
| §8.2.4, route | pasting; levelwise weak equivalence | Part ModelCategories §3.2.7 on main: pasting law and invariance under levelwise weak equivalence | README cites §3.2.7 for both | Agrees |
| §8.3.2, §14.0.3 | HTT running heads | Def. A.3.3.1 under "870 APPENDIX" (HTT line 40464) | Def. A.2.6.3 writes `κ ≪ τ` (HTT line 38056) | Agree |
| §3.1.8 (sampled §3.1; code span rejoined) | X = two points, Y = point, n = 0, 1 | n = 0: fiber nonempty, 0-connective; n = 1: fiber disconnected | δ is (−1)-connective; δ not 0-connective (empty fiber over (a, b)) | Agrees with Kerodon Cor. 3.5.1.29, 3.5.1.31 |
| Module docstring of `Suggested.lean`, §7.1.8 (b) ⇔ (c) and §7.2.20 | the three declarations it names | `SSet.kanComplex_iff_quasicategory_and_forall_isEquivalence`, `SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk`, `SSet.CategoricalFibration.fibration_core_map` exist at the pin | instance needs `[Quasicategory Y]`, which the docstring notes | True as written |

The rows of the previous review, of `f0bcaf7`, stand for the statements this change does not touch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.2.4 | ModelCategoryTheory, Part ModelCategories §3.2.2, §3.2.7, §3.3.4 | yes (main) | yes | homotopy cartesian squares; pullback of fibrations between fibrant objects, pasting, invariance under levelwise weak equivalence; base change of a weak equivalence along a fibration |
| §8.3.2 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes (main) | yes | injective structure on `D ⥤ M` for accessible `M`; Joyal is combinatorial (§7.6) |
| §3.1.8 | ModelCategoryTheory, Part KanQuillen §4.1.1, §4.1.2, §4.2.1 | yes (open head, #5440) | yes | connective simplicial sets; connective maps and composites; connective Kan fibrations by fibers |
| 2.1 | ModelCategoryTheory, Part ModelCategories §3.1.2, §3.2.2, §3.2.7, §3.3.4 | yes (main) | yes | invariance and uniqueness of homotopy limit vertices; homotopy cartesian squares, their pasting and levelwise invariance; base change of a weak equivalence along a fibration |
| 6.2 | AlgebraicTopology §4.7, §8.2 | yes (main) | yes | CW structure on the realization of a simplicial set; Kan and cubical comparison of simplicial with topological homotopy groups |
| 6.2 | CharacteristicClasses §1.2b | yes (main) | yes | the counit of `sSetTopAdj` at a space `T` is a weak homotopy equivalence |
| 6.2 | GeneralizedCohomology §2.1 | yes (main, unchanged at this head) | yes | `sSetTopAdj_unit_weakEquivalence`: the unit of `sSetTopAdj` is a weak equivalence at every simplicial set; `kanQuillen_modelCategory` |
| 7.1 | ModelCategoryTheory, Part AccessibleLimits §3.2.1 | yes (main) | yes | `Functor.IsIsofibration`: lifting of isomorphisms with equality of targets; closure under composition and base change |
| 10.5 | ModelCategoryTheory, Part ModelCategories §2.1.1, §2.1.3, §3.2.6 | yes (main) | yes | Quillen adjunctions; adjoint total derived functors; levelwise weak equivalences of cofibrant well-ordered diagrams induce weak equivalences of colimits |
| 12.4 | ModelCategoryTheory, Part ModelCategories §2.1.1, §2.1.4, §2.2.1 | yes (main) | yes | Quillen adjunctions; the criterion by cofibrations and fibrations between fibrant objects; Quillen equivalences and their derived unit and counit conditions |

- Sources read at their locators for the changed passages: Kerodon Ex. 4.6.7.27, Rem. 4.6.7.13, Cor. 4.2.4.11, Cor. 4.9.7.8, Cor. 4.9.5.5, Cor. 3.5.1.29, Cor. 3.5.1.31; Dugger–Spivak M Lemma 9.2 (arXiv:0911.0469v1); HTT Def. A.3.3.1, Def. A.2.6.3. The README flags no locator as unverified. Of the seeded sample, §10.5 and §12.4 contain changed statements and §3.1 a rejoined code span; the other twelve targets are untouched.
- Pinned declarations opened: `SSet.join.stdSimplexIso` (`TauCeti/AlgebraicTopology/SimplicialSet/Join/StdSimplex.lean`, `Δ[n] ⋆ Δ[m] ≅ Δ[n + m + 1]`), `fibration_core_map` (`…/Quasicategory/CategoricalFibration/Core.lean`), `kanComplex_iff_quasicategory_and_forall_isEquivalence` (`…/Quasicategory/OuterHorn/Basic.lean`), `isEquivalence_iff_isIso_homotopyCategoryHomMk` (`…/Quasicategory/HomotopyCategory.lean`).
- Cross-roadmap citations resolved: 10 rows above; README sections cited by the changed routes (§1.0.6, §5.4.5, §5.6.2, §12.4.3, §14.2.1, §14.2.5, §14.2.8, §14.3.2) read and state what is used.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (23 theorems; no `variable`, no `set_option`). The change removes two theorems and alters no remaining signature; the names of the removed theorems occur nowhere in the family.
- Changes outside the family: `TauCetiRoadmap/GeneralizedCohomology/README.md` only, unchanged since `f0bcaf7`; the description's sentence "this PR touches one file" holds. Title and prose of the description agree with the head; the dependency block is C01.
- No layer added, removed or reordered: the arrangement was not compared again.

Overlap check: read GeneralizedCohomology (§2.1, §2.11), EnhancedDerivedSheaves with BordismFormalGroups, and WeakFactorizationSystems on main; KanQuillen (#5440); LimitsAndKanExtensions and CartesianFibrations of #2270. The Joyal, covariant and contravariant structures and `Path ⊣ N^hc`: planned by GeneralizedCohomology §2.11 on main, which this pull request makes cite this Part, with the boundary stated in Scope. The Kan–Quillen structure, `Ex^∞`, homotopy groups, connectivity, Postnikov sections: KanQuillen, cited. Isofibrations of ordinary categories: Part AccessibleLimits §3.2.1, cited. Blunt joins, minimal ∞-categories, fundamental `n`-groupoids, categorical pushout squares: no other roadmap on main or at an open head other than #2270, whose three folders of the same names this pull request says it replaces. No second copy on main.

Source independence: changed passages only; 6 passages compared with 3 sources (Kerodon 4, Dugger–Spivak 1, HTT 1), none reproduced: the route of §12.4.5 is the README's own (through joins, where Dugger–Spivak filter `Δ[n+1]`), and the passage to `λ'` in §14.3.4 is not in Kerodon. Largest share Kerodon, 1,867 of about 2,630 locators, as in the previous review; contents not compared again, the diff changing no layer.

Research link: the headlines are the foundations of quasicategory theory of Joyal and Lurie (Lurie, *Higher Topos Theory*, 2009, Chapters 1–2, §5.4.1; Cisinski, *Higher Categories and Homotopical Algebra*, 2019, Chapters 3–5; Dugger–Spivak, 2011), prerequisites of Parts CartesianFibrations and Straightening and of GeneralizedCohomology §2.11; from the README's References and the texts read.

## Not verifiable

- Dugger–Spivak: read in the arXiv first versions only; the numbering of the published articles was not compared.
- Whether #4660–#4667 were merged or closed: only their absence from the open roadmap pull requests and the title of #5440 were read.
- The sections this change does not touch were not read again; they stand as the previous review left them.

## Source issues

- **Misprint** in Kerodon at Corollary 3.5.9.17 (tag 056G), printed p. 570: the source says the converse holds when k is at least n + 2; it should be when k is at most n + 2, as in Proposition 3.5.9.16 which the proof applies; affects a stated result.
- **Misprint** in Kerodon at Definition 3.5.8.1 (tag 055L), printed p. 561: the source says each map from X exhibits the n-th term as an n-truncation of the tower Y; it should be an n-truncation of X; affects nothing.
- **Gap** in Kerodon at Corollary 4.9.7.8 (tag 03UR), printed pp. 979–980: the source applies the recognition theorem for essential smallness at an uncountable cardinal λ; it should first pass to a regular cardinal, since that theorem assumes regularity; affects the proof.
- **Misprint** in Kerodon at Corollary 3.6.2.2 (tag 013E), printed p. 583: the source says the evaluation map is continuous by a theorem whose reference is left unresolved, after a sentence missing its verb; it should cite the compact-open evaluation theorem for a compact Hausdorff source; affects nothing.

## For the human reviewers

- **Licence.** About 71% of the locators (1,867 of about 2,630) are to Kerodon (kerodon.net, PDF of 2026-06-25), an online text under revision and not a refereed publication; its reuse licence was not read.
- **Scope.** §1.1–§1.3 are the complements of Kerodon §3.1–§3.3 one to one, and §14.0–§14.4 follow Kerodon §4.9.1–§4.9.8 in order; the needs lines force both orders; no run of layers matches Kerodon's sections.
- **Scope.** This Part cites GeneralizedCohomology §2.1 as a supplier, and this pull request makes GeneralizedCohomology §2.11 (on main) cite this Part for the Joyal structure and `Path ⊣ N^hc`; the dependency check reports no cycle.
- **Scope.** Pull request #2270 adds the same three folders with other texts and its head conflicts with this one in both files of this folder; the description of #5273 says #2270 is to be rebased on it or closed.
