# Review of GraphConnectivityAndFlows (pull request #9486 at 25ea784)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `2995feb`. The change is one supplier addition, §4.5 (monotone minimizers) at the end of Layer 4, and its statement, uniqueness clause, one-point remark, ring example and three Checks are true as stated: each was recomputed on instances, and the statement and the example's identity were proved at the pins by the section's own route through `TauCeti.IsSubmodular.isMinOn_sup_inf`. Accepted, with two small corrections and no format note, none blocking: the open VerticalFluxReductionPartII pull request also adds a §4.5 here and the two heads conflict, and the Downstream consumers list does not name the new consumer. Nothing is left for a human to decide.

## C01 — Another open pull request (#9487, VerticalFluxReductionPartII) also adds a §4.5 to this roadmap, and the two heads conflict

Whichever merges second renumbers its addition and its citations. #9487 appends "4.5 Tilted maximisers of a supermodular function; invariant minimisers" in the same place, after the last Check of §4.4. A three-way merge of the two heads against `main` gives a conflict in this README there. The project's merge order lists RestrictionToSynchronizedIntervals before VerticalFluxReductionPartII, so #9487's section would become §4.6, and its citations in VerticalFluxReductionPartII would change with it. This description does not state that order.

The two sections share one case. The ring example of this §4.5, at `f (a, θ) = θ · μ(a) − w(a)` with the scalars ordered downwards, is clause (ii) of #9487's section at `ε = ε′ = 0`, as the comparison paragraph of RestrictionToSynchronizedIntervals already notes. One sentence in the description would settle the order: "VerticalFluxReductionPartII (#9487) also adds a §4.5 to GraphConnectivityAndFlows; it merges after this pull request and renumbers its section to §4.6."

## C02 — The Downstream consumers list does not name RestrictionToSynchronizedIntervals, the roadmap §4.5 was added for

A reader of this roadmap therefore cannot see that §4.5 has a user. RestrictionToSynchronizedIntervals applies both claims of §4.5, with its uniqueness clause, in its 0.23(c) (line 167 of its README), and lists §4.5 under this roadmap in its supplier contracts (line 723). The list at line 2156 names only the three earlier consumers. A bullet at the end of the list would fix this: "RestrictionToSynchronizedIntervals uses §4.5, both claims with the uniqueness clause, in its 0.23(c)."

<details>
<summary>What was checked</summary>

The automatic checks all passed at this head: the targeted build, the dependency check (0 problems), the section check (0 findings), the supplier-gap check, and the check that the pull request changes nothing outside its three roadmap folders. `Suggested.lean`, which the pull request does not change, elaborates with `sorry` as its only warning.

**Previous review.** The previous review of this folder was of another pull request: #9487, at f08ad70, which adds a different §4.5 here. Its C01 (two pull requests adding §4.5, with conflicting heads) applies to this head too, from the other side, and is raised again as C01. Its C02 (the consumer list lacks VerticalFluxReductionPartII) and C03 (the wording of a Check in #9487's §4.5) concern text that this head does not carry, so they do not apply. The C02 here makes the same point for this pull request's own consumer. That review also recorded two older format notes on untouched text, which still describe this head: the module of `Quiver.StronglyConnectedComponent.instPartialOrder` in §4.4, and citations of Picard–Queyranne, Frank–Gyárfás, Gusfield and Korte–Vygen without a theorem or page. They are not repeated here.

Not verifiable: none.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §4.5 first claim (meet at `θ`, join at `θ′`) | `L = Θ = {0 < 1}`, `f = (x − θ)²` in `ℤ`; ring example on the chain `0 < 1 < 2`; Lean probe in full generality | `(a, b) = (1, 0)`, `θ = 0`, `θ′ = 1`: `0 ≤ 2`; chain: meet `1` least at scalar `1`, join `2` least at scalar `0` | holds; probe proves it, no sorry |
| §4.5 uniqueness clause | `f = 0` on `{0 < 1}`, `a = 1`, `b = 0`; Check 1's unique minimisers | `f = 0`: `1 ≰ 0`, meet `0` and join `1` still minimise; unique case: `a ⊓ b = a`, so `0 ≤ 1` | holds; uniqueness needed, as Check 3 says |
| Hypothesis needed (Check 2) | `f = −(x − θ)²` on `{0 < 1}` | at `(1, 0)`, `θ = 0`, `θ′ = 1`: `0 > −2`; minimisers `1` at `θ = 0`, `0` at `θ = 1`; meet `0` has `0 > −1` | negative control correct |
| One-point `Θ` remark | `Θ = {∗}` | hypothesis is `f (a ⊓ b) + f (a ⊔ b) ≤ f a + f b`, which is `IsSubmodular` after commuting `+`; the claim is `isSublattice_minimizers` with `s = univ` | matches the pin |
| Ring example `θ · μ − w`, `Θ` reversed | chain `0 < 1 < 2`, `μ = (0, 1, 2)`, `w = (0, 3/2, 2)`, `θ = 1`, `θ′ = 0`, `(a, b) = (2, 1)`; Lean over `Kᵒᵈ` | left `−1/2 − 2 = −5/2`, right `0 − 3/2 = −3/2`; difference `−1 = (0 − 1)(2 − 1) − 0` | identity proved by `ring`; holds |
| Route: `F` submodular on `L × {0 < 1}` | the four cases `(i, j)` | `(0,0)`: hypothesis at `(θ, θ)`; `(1,1)`: at `(θ′, θ′)`; `(0,1)`: at `(θ, θ′)`; `(1,0)`: at `(θ, θ′)` with `a, b` exchanged | all four close in the probe |
| Route: application of `isMinOn_sup_inf` | `s = L × {0}`, `t = L × {1}`, points `(a, 0)`, `(b, 1)` | join `(a ⊔ b, 1) ∈ t`, meet `(a ⊓ b, 0) ∈ s`; the lemma's conclusion restricts to the two claims | matches the pin |
| Check 1 | `f = (x − θ)²` | all `θ ≤ θ′` and `(a, b)`: equality unless `a > b`; `(θ, θ′) = (0, 1)`: `0 ≤ 2`; minimisers `0` and `1` | true |
| Check 3 | `f = 0` on `{0 < 1}` | every element minimises; `1 ≰ 0`; meet `0` and join `1` minimise | true |
| Overlap with #9487's §4.5 (C01) | `f (a, θ) = θ · μ(a) − w(a)`, `Θ` reversed | gives that `a ⊓ b` maximises `w − t·μ` and `a ⊔ b` maximises `w − s·μ` for `s ≤ t` | equals #9487 (ii) at `ε = ε′ = 0` |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.5 | GraphConnectivityAndFlows §4.1 (this roadmap) | yes, line 1004 | yes: `TauCeti.IsSubmodular` and the uncrossing `TauCeti.IsSubmodular.isMinOn_sup_inf` | §4.5 cites no other roadmap |
| RestrictionToSynchronizedIntervals 0.23(c) | GraphConnectivityAndFlows §4.5 | yes, line 1171 | yes: lattice `P`, families `ι → P` ordered pointwise (a preorder), `K` an ordered field under `+`; both claims and the uniqueness clause | the consumer's use, recorded for this addition |

Downstream use: RestrictionToSynchronizedIntervals 0.23(c), 6 clauses: lattice → the cone `P` (consumer); preordered parameters → families `ι → P` ordered pointwise; ordered cancellative monoid → `K` under `+`; mixed submodular inequality → consumer's route (submodular loss plus sorting); meet and join minimise → §4.5 first claim; unique minimiser gives order → §4.5 uniqueness clause with consumer 0.21(c) (unique).

- Library declarations opened at the pin: `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf` and `TauCeti.IsSubmodular.isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean). Searches of Mathlib and Tau Ceti for Topkis, the strong set order, increasing or decreasing differences, comparative statics and supermodular functions find nothing that states §4.5. The hits (Harder–Narasimhan rank-degree pairs, the Shapley–Ichiishi convex core, local subspace weights) have no parameter.
- Lean probe: §4.5 stated under `[Lattice L] [Preorder Θ] [AddCommMonoid K] [PartialOrder K] [IsOrderedCancelAddMonoid K]` and proved by the route (`F` on `L × Bool`, then `isMinOn_sup_inf`); the ring example's inequality proved over `Kᵒᵈ` for a linearly ordered commutative ring. It elaborates with no error and no `sorry`.
- Cross-roadmap: seven lines of the consumer's README were read against §4.5 (13, 167, 174, 192, 311, 660 and 723). #9487's §4.5 was compared, and the conflict was confirmed by a trial merge of the heads 25ea784 and f08ad70. #6810, the other open pull request that touches this roadmap, changes nothing in this folder at its head and merges cleanly.
- Addition form: §4.5 comes after the last Check of §4.4 and before Layer 4's Examples, at the same heading level. The id 4.5 is not mentioned on the base. The section has no record line, no list line is added, and the added lines contain no HTML comment, gap wording, link or hidden character.
- Sources: §4.5 cites no locator, and its route derives the statement from §4.1. The statement is Topkis's monotonicity theorem: Operations Research 26(2) (1978) 305–321, venue verified on Crossref. No sampled target lies in the changed text, and the README flags no locator as unverified.
- Automatic checks, rerun: dependency check `depcheck: 174 roadmaps, 1012 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the three folders, no fingerprint of this folder moves, and `metadata.toml` keeps `math.CO` with `core = true`.
- Elaboration of `Suggested.lean`, which the pull request does not change: eleven `sorry` warnings and nothing else. The headline theorems and the docstring are untouched by the change.
- Filed text: none found.

Overlap check: read MinimumCostFlowsAndWeightedBipartiteMatching, SpanningTreesAndShortestPaths and GraphSearchStructure (main), and NowhereZeroFlowsAndCycleDoubleCovers and TournamentScoresKingsAndKernels (open). None states a submodular minimiser result, so nothing is shared. For §4.5's object I also read #9487's addition here. Both pull requests place the parametric comparison in GraphConnectivityAndFlows, so it has one owner, and the two sections share only the case in C01.

Source independence: changed passages only. §4.5 cites no source, so 0 passages were compared with sources. Its wording was compared with #9487's §4.5 and with the consumer's restatement at line 723, and only the forced formula is shared. No layer is added, removed or reordered, so the arrangement was not compared. The previous full comparison stands: 12 passages with 5 sources, none shared; largest share Diestel-GraphTheory-6, 31 of 67 page locators; contents independent.

Research link: Layer 9 is the Gomory–Hu theorem in Gusfield's form (1990), and §7.4 gives the `st`-numberings of Lempel, Even and Cederbaum as stated by Papamanthou–Tollis (2010). The added §4.5 is Topkis's monotonicity theorem (1978) for parametric submodular minimisation, which RestrictionToSynchronizedIntervals 0.23(c) applies. This rests on the README's references, the consumer's README and Crossref.

Scope: mainstream mathematics — finite graph connectivity and flows (math.CO). Gomory–Hu cut trees are in Gusfield, SIAM J. Comput. 19 (1990), venue verified on Crossref. The added §4.5 is Topkis's theorem, Operations Research 26 (1978), venue verified on Crossref: a refereed statement on the submodular minimisation that Layer 4 develops. A maintainer has decided this pull request is in scope.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
