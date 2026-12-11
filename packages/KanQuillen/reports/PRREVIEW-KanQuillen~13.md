# Review of KanQuillen (pull request #5440 at c25c312)
Folder: `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`
**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding, both small corrections and the format note of the previous review, and the full review found no new defect in the mathematics. The two §4.4 headlines and the `Ex^∞` clause of Whitehead's theorem are now stated in `Suggested.lean` on definitions with real bodies, the file elaborates with `sorry` as its only warning, and all 15 sampled sections agree with Kerodon, Cisinski and HTT at their locators. There is one small correction, to the pull request's description, and no format note. The overlap between the two constructions of the Kan–Quillen structure is left to the human reviewers.

## C01 — The description does not say that Part KanQuillen differs from the folder approved in #4663

The description says that the pull request "collects the state of these pull requests when they were approved", and then lists how Parts MonoidalModelCategories, ReedyCategories, EnrichedHomotopyTheory and BousfieldLocalization differ from their approved states. It lists nothing for Part KanQuillen, so a reader takes this folder to be the one approved in #4663. It is not: against that state the folder changes by 122 added and 47 removed lines.

A paragraph such as the following would make the text right. "Part KanQuillen differs from the folder approved in #4663 as follows. Its `Suggested.lean` defines the comparison `toEx`, the iterates `exIter`, Kan's `exInfty`, and the `n`-connective simplicial sets and maps `IsConnective`, `IsConnectiveMap`, and states three more theorems: Whitehead's theorem through `exInfty` (§3.2.3), the connectivity of diagonals (§4.4.3) and the hypercover statement (§4.4.4); only combinatoriality remains unstated. §4.1.2 defines `n`-connective maps by every factorization and proves that one suffices. The *Needs* line of §4.4.2 adds §1.2.2 and Part ModelCategories §4.1.1. The supplier contracts give the file `SimplicialSet/KanComplex/SimplicialGroup/Basic.lean`, and the References give each Kerodon locator with its tag. No statement changes."

## Previous findings

The previous review read `73d024a`.

- R01 (the two §4.4 headlines statable but absent): repaired. `isConnectiveMap_diag` and `isWeakHomotopyEquivalence_diag_of_matchingMap` are stated; `toEx`, `exIter`, `exInfty`, `IsConnective` and `IsConnectiveMap` have real bodies; the second clause of §3.2.3 is stated as `isWeakHomotopyEquivalence_iff_bijective_mapπ_exInfty`. The module docstring now names only combinatoriality as unstated, and the README's "Lean names" bullet lists the new declarations.
- C01 (file of `SSet.kanComplex_of_group`): repaired. The contract reads `SimplicialSet/KanComplex/SimplicialGroup/Basic.lean`, where the pinned Tau Ceti declares the theorem.
- C02 (*Needs:* of §4.4.2): repaired. The line reads "§1.2.1, §1.2.2; Part ModelCategories §4.1.1; Part ReedyCategories §4.1.3, §4.1.5, §4.2.3".
- N01 (Kerodon cited by number only): repaired. Each of the 44 Kerodon statement locators carries its tag, and §3.5.7 carries 054N; all 45 pairs agree with the Kerodon text.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.1.1–§1.1.3 (Cisinski Ex. 2.4.10, Prop. 3.1.2, Lemma 3.1.3) | n = 0 | `∂Δ[0]⊗Δ[1] ∪ Δ[0]⊗{1} = {1} ⊆ Δ[1] = Λ[1,1]`, k = 1 | source: `{1}` ↔ `0 < k ≤ n`; matches |
| Conventions Checks | `∂Δ[1] ⟶ Δ[0]`, `Z = Δ[0] ⊔ Δ[0]`; horn `0,1,0` in `Δ[1]` | 2 against 4 homotopy classes; filler needs an edge 1 → 0, none | Checks true; Kerodon Def. 3.1.7.12 matches |
| §1.2.1 `exists_modelCategoryKanQuillen` | elaborated type | weak equivalences, cofibrations, fibrations each equated; Cisinski Thm 3.1.8 gives fibrant objects, Thm 3.1.29 fibrations | matches §1.2.1 with §2.3.2 |
| §1.2.2 combinatoriality, unstated | pinned `IsLocallyPresentable` instance for presheaves, `llp_rlp_I`, `anodyneExtensions_eq_llp_rlp` | with `anodyneExtensions_eq` the generators are `I`, `J`; nothing further to prove | omission sound: content covered by stated theorems |
| §1.3.1, §1.3.2 (Cisinski Cors 3.1.4, 3.1.10, Prop. 3.1.31) | source statements | finite products; `π₀` bijective on weak equivalences, commutes with finite products | match |
| §1.4.1–§1.4.3 (Cisinski Props 3.1.13, 3.1.14, Thm 3.1.16) | Check `X_k = Δ[1]` | diagonal `Δ[1]`; `[n] ↦ X_{n,0}` gives 2 points | hypotheses match source; Check true |
| §2.1 (Cisinski Props 3.1.18, 3.1.19, Lemma 3.1.20, Prop. 3.1.21) | `sd Δ[1]` | last vertices 0, 1, 1 give `0 → 1 ← 1`; loop `0 → 1 ← 0` not in image | match; Checks true |
| `toEx`, `exIter`, `exInfty` (Cisinski 3.1.22) | `exIter 2`; transition map at `k` | `(exIter 2).obj X = ex.obj (ex.obj X)` by `rfl`; map is `toEx` at `Ex^k X` | equals (3.1.22.1)–(3.1.22.4) |
| §2.3.1, §2.3.2 (Cisinski Cor. 3.1.28, Thm 3.1.29) | `{0} ⊆ Δ[1]` pulled back along `{1} ⊆ Δ[1]` | pullback `∅ ⟶ Δ[0]`; `{1} ⊆ Δ[1]` fails `Λ[1,1]` lifting | Lean pulls `v` back along fibration `p`, as source; Check true |
| §3.1 (Kerodon Lemmas 3.2.3.8–9, Rem. 3.2.2.17, Ex. 3.2.2.18, Variant 3.2.5.5, Thm 3.2.6.1) | action for two products | Kerodon: left action for its product; README product opposite | right action, as §3.1.5 says |
| §3.2.3 both clauses (Kerodon Thm 3.2.7.1; Cisinski Cor. 3.8.14) | `∅ ⟶ ∅`, `∅ ⟶ Δ[0]`, point into two points | `Ex^∞ ∅ = ∅`: bijective, equivalence; `π₀` not surjective, not equivalence; `π_n` iso, `π₀` 1 against 2 | both sides agree; `simp`, `rfl`, `infer_instance` fail |
| §3.4.1 (Kerodon Prop. 3.4.2.16, Cor. 3.4.2.17) | `∂Δ[1] ⊆ Δ[1]` | fibers over vertices points; pullback along the edge `∂Δ[1]`, 2 components | Check true; source matches |
| §3.5.1–§3.5.3 | `K = Δ[0]`; `{a} → {a,b}`; `J(j,−)·K` | simplex category has terminal object; commas point and ∅; replacement `K × N(j↓J)` | routes valid; Checks true; sources not read |
| `IsConnective` (Kerodon Def. 3.5.1.1, Rem. 3.5.1.2, Variant 3.5.1.6) | n = −1, 0, 1 | n = −1: true by `omega`; n = 0: non-empty; n = 1: also `π 0` subsingleton, connected | matches source Exs 3.5.1.7, 3.5.1.8 |
| `IsConnectiveMap`, §4.1.2 (Kerodon Def. 3.5.1.13, Variant 3.5.1.15, Prop. 3.5.1.22, Cor. 3.5.1.28) | `X = Z = pt`; `Δ[0] ⟶ Δ[0] ⊔ Δ[0]`; n < 0 | `pt → Y` (n−1)-connective ⇔ Y n-connective ⇔ `Y → pt` n-connective; empty fiber: not 0-connective; n < 0 always | clauses = Cor. 3.5.1.28 (1)–(3); Check true |
| §4.3.1 (Kerodon Cor. 3.5.2.7) | `Δ[0] ⟵ X ⟶ Δ[0]`, X acyclic, `π 1 ≠ 0` | pushout contractible: `Δ[0] →` pushout ∞-connective; `X → Δ[0]` 1- not 2-connective | direction as source; Check true |
| §4.4.3 `isConnectiveMap_diag` (HTT Lemma 6.5.3.10) | n = 0; `Y_k` = k-simplices of `Δ[n+1]`, X outer n-skeleton | `π₀` of diagonal a quotient of `π₀ X_0`: surjective; diagonal `∂Δ[n+1] ⊆ Δ[n+1]`, fiber `Sⁿ` | true; bound sharp; one-tactic probe fails |
| §4.4.4 `isWeakHomotopyEquivalence_diag_of_matchingMap` (HTT Lemma 6.5.3.11, Rem. 6.5.4.7) | `X = ∅`; Čech nerve of a trivial fibration; degree 1 in `Over X` | all `U_n = ∅`, `∅ ⟶ ∅`; higher matching maps isomorphisms; product in `Over X` is `U₀ ×_X U₀` | Lean = README (`M_0 = X`); route valid |
| §4.4.2 *Needs* | Part ReedyCategories §4.2.3 hypothesis | accessible structure with monomorphisms as cofibrations; §1.2.2 and Part ModelCategories §4.1.1 give it | *Needs* now complete |
| §5.1 (Kerodon Def. 3.5.7.1, Exs 3.5.7.3, 3.5.7.4, Prop. 3.5.7.9, Prop. 3.5.7.30) | n = −2, −1; `N(S₃)`; `Δ[0] ⊔ N(ℤ)`; `P_0 Δ[1]` | contractible; empty or contractible; `π 1 = S₃`; `π 1 = ℤ` on one component; `P_0 Δ[1] = Δ[1]` | match; Checks and the route of §5.1.3 true |
| §5.2 (May §8, Goerss–Jardine §VI.2, not read) | `X(n)_q = X_q` for q ≤ n | tower constant in each degree, limit X | statements true |
| §6.1.1 (Kerodon Cor. 3.6.4.3) | `∂Δ[1] ⟶ Δ[0]`, `Δ[1] ⟶ Δ[0]` | 2 components; homotopy equivalence | source (1) ⇔ (2); Checks true |
| Pull request text (C01) | folder against the state of #4663 | 122 insertions, 47 deletions; description lists no difference for this Part | description incomplete |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1.1 | CylinderModelStructures §1.1.4 | yes, this pull request | yes: `J × −` exact cylinder for presheaves | |
| §1.1.3 | CylinderModelStructures §1.2.3 | yes | yes: smallest anodyne class | |
| §1.2.1 | CylinderModelStructures §2.2.1, §2.2.2 | yes | yes: the model structure and its fibrant objects | |
| §1.2.2 | CylinderModelStructures §2.2.2; ModelCategories §3.3.1, §3.3.2, §4.1.1 | yes; main | yes: all cofibrant, left proper, combinatorial | |
| §1.2.3 | CylinderModelStructures §2.2.3 | yes | yes: homotopy category of fibrant objects | |
| §1.3.1 | CylinderModelStructures §2.2.4 | yes | yes: left Quillen criterion | |
| §1.4.2 | ModelCategories §3.2.6, §3.3.5 | yes, main | yes: sequential colimits, gluing lemma | |
| §1.4.3 | CylinderModelStructures §1.1.4, §1.2.3, §1.4.1, §1.4.3, §2.2.1, §2.2.4 | yes | yes | |
| §2.1.1 | CylinderModelStructures §2.2.4, §3.2.3; ModelCategories §2.1.1 | yes | yes | |
| §2.2.3 | ModelCategories §3.2.6 | yes, main | yes | |
| §2.3.1 | ModelCategories §3.3.1, §3.3.4 | yes, main | yes: right properness between fibrant objects | |
| §2.3.2 | CylinderModelStructures §2.1.3, §3.1.1, §3.2.2–§3.2.4, §3.3.2 | yes | yes: final maps, slices, deformation retracts | |
| §3.4.1 | ModelCategories §3.2.6, §3.3.5 | yes, main | yes | |
| §3.5.1 | CylinderModelStructures §1.4.4; ModelCategories §3.2.6, §3.3.5 | yes | yes | |
| §3.5.2 (statement) | StableHomotopyKTheory §2.31 | yes, main | yes: realized form, compared only | not a need |
| §3.5.3 | ModelCategories §3.1.4, §3.2.6, §3.3.5, §6.1.3, §6.2.2 | yes, main | yes | |
| §4.3.1 | ModelCategories §3.2.2–§3.2.4 | yes, main | yes | |
| §4.4.1 | ReedyCategories §3.2.1, §4.1.5 | yes, this pull request | yes: latching maps, skeleta | read at this head |
| §4.4.2 | ModelCategories §4.1.1; ReedyCategories §4.1.3, §4.1.5, §4.2.3 | yes | yes: combinatorial ⇒ accessible; Reedy = injective under accessibility | read at this head |
| §6.1.1 | ModelCategories §2.3.2; GeneralizedCohomology §G2.1 | yes, main | yes: uniqueness; `kanQuillen_modelCategory` | |
| Scope | StableHomotopyKTheory §2.26 | yes, main | yes: homotopy colimit by realization | |

- Downstream use: existence of the Kan–Quillen structure (§1.2.1 with §2.3.2; used by Parts MonoidalModelCategories, EnrichedHomotopyTheory, BousfieldLocalization), 5 clauses: model category → Mathlib `ModelCategory`; weak equivalences → Tau Ceti `SSet.IsWeakHomotopyEquivalence`; cofibrations → Mathlib `monomorphisms`; fibrations → Mathlib scoped `J.rlp`; construction → CylinderModelStructures §2.2.1 with §1.1.3.
- Downstream use: properness (§1.2.2, §2.3.1), 5 clauses: squares → Mathlib `IsPushout`, `IsPullback`; monomorphism → Mathlib `Mono`; Kan fibration → Mathlib scoped `Fibration`; weak equivalence → Tau Ceti class; route → ModelCategories §3.3.2, §3.3.4 and §2.2.1–§2.2.3.
- Downstream use: connectivity (§4.1.1, §4.1.2; used by InfinityCategoryFoundations Layer 3), 4 clauses: `Ex^∞` → `exInfty` (Mathlib `SSet.ex`, `SSet.sdExAdjunction`, Tau Ceti `TauCeti.SSet.lastVertex`); homotopy groups → Tau Ceti `SSet.KanComplex.π`; factorization → Mathlib `anodyneExtensions`, scoped `Fibration`; fibers → Tau Ceti `SSet.fiber`.
- Source locators checked against the text: 45 Kerodon number–tag pairs and 24 Kerodon statements, 19 Cisinski statements, 4 HTT statements, 1 Higher Algebra citation. All agree in number, hypotheses and statement.
- Library declarations opened at the pins: `SimplicialObject/Matching.lean` (`matchingMap`, `matchingObjectZeroIso`), `SimplicialObject/Hypercover.lean` (`IsHypercover`), `SimplicialSet/KanComplex/HomotopyGroup.lean` (`π`, defined for every simplicial set), `SimplicialSet/Factorization.lean`, `SimplicialSet/KanComplex/SimplicialGroup/Basic.lean`, Mathlib `Presentable/Presheaf.lean`, and the files of 13 further Tau Ceti names of the contracts. Neither library declares `exInfty` or a connectivity predicate.
- Cross-roadmap citations resolved at this head and on main: ModelCategories (14 ids), CylinderModelStructures (15), ReedyCategories (4), GeneralizedCohomology §G2.1, StableHomotopyKTheory §2.26 and §2.31. All exist.
- Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the pull request's own folders changes.
- Automatic checks: all passed; the one note, on the bare `import Mathlib`, is form and not raised.
- Elaboration: 12 `sorry` warnings (lines 64, 73, 79, 85, 92, 114, 121, 131, 140, 166, 177, 191) and nothing else; no `set_option`, no sorried data. The elaborated types of the 18 declarations were compared with the README; none lost a binder and nothing changed.
- One-tactic probe on the three new theorems (`simp`, `rfl`, `infer_instance`): none closes. `IsConnective (-1) X` closes by `omega`, as a definition should.

Overlap check: read InfinityCategoryFoundations, CartesianFibrations (open, #5273), LimitsAndKanExtensions (open, #2270), and ModelCategories, StableHomotopyKTheory, GeneralizedCohomology (main). The open roadmaps cite this roadmap (InfinityCategoryFoundations Layer 3 takes §4.1.1–§4.3.1 and §5.1.1–§5.3.6 as supplied) and own none of its objects. Shared objects:
- The Kan–Quillen model structure. GeneralizedCohomology §G2.1 on main owns it for the realization weak equivalences, §1.2.1 here for `SSet.IsWeakHomotopyEquivalence`; §6.1.1 identifies the two.
- Quillen's Theorem A. StableHomotopyKTheory §2.31 owns the realized form; §3.5.2 here is the simplicial form; LimitsAndKanExtensions owns the ∞-categorical form.

Source independence: 14 passages compared with 3 sources (Kerodon, Cisinski, HTT), none shared beyond formulas and statements of about a dozen words. The passages are §1.1.2, §1.2.1, §1.4.1–§1.4.3, §2.3.2, §3.4.1, §4.1.1, §4.1.2, §4.4.3, §5.1.1, §6.1.1 and the docstrings of `exInfty` and `IsConnectiveMap`. Largest share Kerodon, about 33 of about 75 locators in the body. Contents compared with Kerodon Ch. 3 and Cisinski §3.1: independent. The order of §1.1–§2.3 is forced by the *Needs:* lines of §2.1.1, §2.1.3 and §2.3.1; Layers 3–6 combine Kerodon §§3.2–3.6 with Quillen, HTT and May and do not follow Kerodon's order.

Research link: Layers 1–2 are Quillen's model structure on simplicial sets (1967) by Cisinski's route (2019, §3.1) through Kan's `Ex^∞`. §3.5.2 is Quillen's Theorem A (1973). §4.4.3–§4.4.4 are the space-level cases of Lurie, HTT (2009), Lemmas 6.5.3.10–6.5.3.11, used in Higher Algebra, Lemma 1.3.3.10. Rests on the README's References and the texts read.

## Not verifiable

- May, §8 and §23 (§5.1.2, §5.2.1, §5.3.3, §5.3.4, §5.3.6, §5.3.7): the README cites it by locator only; no legal copy.
- Goerss–Jardine, §VI.2 (§5.1.2, §5.2.1, §5.2.2): paywalled publisher.
- Hirschhorn, §18.9 (§3.5.1, §3.5.3): no legal copy.
- Bousfield–Kan, XII.5.2 (§3.5.3) and Quillen, Theorem A (§3.5.2): Lecture Notes volumes behind a paywall.

## Source issues

- **Misprint** in Kerodon at Warning 3.2.2.14 (tag 00VX): the parenthetical on higher homotopy groups reads "his issue"; it should be "this issue"; affects nothing.
- **Misprint** in Kerodon at Example 3.2.2.18 (tag 04GF): the last sentence begins with a stray "Applying" before "For each n > 0"; it should start at "For each n > 0"; affects nothing.

## For the human reviewers

- **Scope.** GeneralizedCohomology §G2.1 (main) and §1.2.1 here each construct the Kan–Quillen model structure, by realization and combinatorially; §6.1.1 identifies them. Whether the project keeps both constructions is a human decision.
- **Licence.** Cisinski was read from the author's page, whose cover sheet allows personal use only; Kerodon and HTT from the author's sites. Nothing from them is reproduced.
