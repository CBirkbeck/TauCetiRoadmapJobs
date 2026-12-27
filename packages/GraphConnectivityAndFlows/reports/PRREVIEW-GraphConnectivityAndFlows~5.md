# Review of GraphConnectivityAndFlows (pull request #9487 at f08ad70)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `2995feb`. The change is one supplier addition, §4.5 at the end of Layer 4. Each clause was recomputed on instances: the two-tilt inequality, the ε- and convex-subgroup comparisons of approximate maximisers, the order of maximisers across tilts, the invariant minimiser, and the ring generality. All are true as stated and derived in the route from §4.1 and the two Tau Ceti declarations it names, which were opened at the pin, and the four Checks compute correctly. Accepted, with three small corrections and no format note, none blocking: the open RestrictionToSynchronizedIntervals pull request also adds a §4.5 here, and its section overlaps this one in one case; the Downstream consumers list lacks the new consumer; one Check's wording is loose. Nothing is left for a human to decide.

## C01 — Another open pull request (#9486, RestrictionToSynchronizedIntervals) also adds a §4.5 to this roadmap, and the two heads conflict

Whichever merges second renumbers its addition and its citations. Pull request #9486 appends its own "4.5 Monotone minimizers" in the same place, after the last Check of §4.4. A three-way merge of the two READMEs against the merge base gives one conflict there (line 1171). The merge order lists RestrictionToSynchronizedIntervals before VerticalFluxReductionPartII, so this section would become §4.6, and so would the six citations of it in VerticalFluxReductionPartII. The description gives no order. The minimiser statement of #9486's section, applied to `f (a, θ) = θ · μ(a) − w(a)` with the scalars ordered downwards, is the exact case `ε = ε′ = 0` of (ii) here. The second to merge could cite the other section for that case rather than state it twice.

## C02 — The Downstream consumers list does not name VerticalFluxReductionPartII

The other roadmap of this pull request applies clauses (i) and (ii′) of §4.5 in its §4.12, compares its §4.14 with clause (iv), and lists §4.1 under this roadmap in its supplier contracts. The list (line 2198) names only the three earlier consumers, so a reader of this roadmap cannot see that §4.5 has a user. A bullet at the end of the list would fix this: "VerticalFluxReductionPartII uses §4.5 (clauses (i) and (ii′)) and, through it, §4.1."

## C03 — The first Check of §4.5 says the reversed convention would "turn around" the maximisers, but on its chain they stay at `2`

Under `w + θ · μ` the values at `θ = 0, 1, 2` are `(0, 3/2, 2)`, `(0, 5/2, 4)` and `(0, 7/2, 6)`, so the maximiser is `2` at every tilt. The decrease is lost, but nothing increases, which is how a reader takes "turn around" (line 1237). Stating the computed values would fix this: "which the reversed convention `w + θ · μ` would replace by the maximiser `2` at every tilt".

## Previous review

The previous review of this folder was of another pull request (#2582 at 44f517c), which had no finding. Its two format notes concern text this change leaves untouched, and both still describe this head; they are not repeated here. N01: the module of `Quiver.StronglyConnectedComponent.instPartialOrder`, cited in §4.4, line 1136, is not under "From Tau Ceti". N02: Picard–Queyranne, Frank–Gyárfás, Gusfield and Korte–Vygen are cited without a theorem or page at lines 1156, 2069 and 2146–2147.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| (i) two-tilt inequality | subsets of `{1, 2}`, `w = 1` at `{1, 2}` else `0`, `μ = card`, `a = {1}`, `b = {2}`; `(s, t) = (0, 1)` and `(1, 0)` | `(0, 1)`: left `0`, right `1`; `(1, 0)`: left `−2`, right `−1`; the difference is the supermodularity defect of `w_t`, `−1` | holds, also for `s > t` |
| (ii) ε-maximisers | chain `0 < 1 < 2`, `μ = 0, 1, 2`, `w = 0, 3/2, 2`, `s = 0`, `t = 1`, `a = 2`, `b = 1`, `ε = ε′ = 1/2`; also `s = t` | `(t − s)(μ(a ⊔ b) − μ b) = 1 = ε + ε′`; `w_0(2) = 2 = max`; `w_1(1) = 1/2 = max`; at `s = t` the middle term is `0` | holds; the bound is attained |
| (ii) last inequality | same; `K = ℤ` | `1 ≤ 1/1`; in `ℤ` the quotient is undefined, and (v) excludes it | holds |
| (ii′) convex subgroup | `K = ℚ`, `J = ℤ` (not convex), `s = 0`, `t = 1/2`, `a = 2`, `b = 1`; `J = {0}` | `j₁ = 0`, `j₂ = 1`, middle term `1/2 ∉ ℤ` though `0 ≤ 1/2 ≤ 1`; `J = {0}` gives the exact case | convexity needed, as the Check says |
| (iii) order across tilts | chain above at `θ = 0, 1, 2`; `μ` constant, `w = 0` on `1 < 2` | maximisers `2, 1, 0`, decreasing; constant `μ`: `2` maximises `w_t`, `1` maximises `w_s`, `2 ≰ 1` | holds; strictness needed |
| (iii) sublattice at one tilt | `isSublattice_minimizers` with `s = univ`, `f = −w_θ` | `−w_θ` submodular iff `w_θ` supermodular; `univ` is a sublattice; ordered field gives the four monotonicity classes | matches the pin |
| (iv) invariant minimisers | subsets of `{1, 2}` with the swap, `f = 0`; trivial group; `ℤ` translating the chain `ℤ` | orbit `{{1}, {2}}`, join `{1, 2}` fixed; trivial group returns the minimiser; orbit `ℤ` has no join | holds; finite orbit needed, as (v) says |
| (v) ring generality | `K = ℤ` in (i), (ii), (ii′) | (i) is `w_t a + w_t b ≤ w_t (a ⊓ b) + w_t (a ⊔ b)` after cancellation; no division before the quotient | holds |
| Exact case at one tilt | `isMinOn_sup_inf` with `s = t = univ`, `f = −w_t` | join and meet of two minimisers of `−w_t` minimise it | matches the pin |
| Check 1, reversed convention (C03) | `w + θ · μ` on the chain at `θ = 0, 1, 2` | `(0, 3/2, 2)`, `(0, 5/2, 4)`, `(0, 7/2, 6)`: maximiser `2` each time | tells the conventions apart; wording loose |
| Overlap with #9486's §4.5 (C01) | `f (a, θ) = θ · μ(a) − w(a)`, `Θ` reversed, `θ = t`, `θ′ = s`, `s ≤ t` | gives `a ⊓ b` maximises `w_t` and `a ⊔ b` maximises `w_s` | equals (ii) at `ε = ε′ = 0` |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.5 | GraphConnectivityAndFlows §4.1 (this roadmap) | yes, line 1004 | yes: sublattice of minimisers, via `TauCeti.IsSubmodular.isSublattice_minimizers` | §4.5 cites no other roadmap |
| VerticalFluxReductionPartII 4.12 | GraphConnectivityAndFlows §4.5 (i), (ii′) | yes, line 1171 | yes: lattice of sectors, `K = R_G`, `J` a convex subgroup; (v) covers an ordered ring | the consumer's use, recorded for this addition |

Downstream use: VerticalFluxReductionPartII §4.12(c)–(d), 5 clauses: lattice → the sectors of a berth (consumer); supermodular `w` → consumer §4.12(a); modular monotone `μ` → consumer's sector mass; two-tilt inequality → §4.5 (i); `J`-maximiser comparison and membership → §4.5 (ii′) with (v).

- Library declarations opened at the pin: `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean:56), `TauCeti.IsSubmodular.isMinOn_sup_inf` (:117), `TauCeti.IsSubmodular.isSublattice_minimizers` (:133), `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean:88). Searches of Tau Ceti and Mathlib for supermodular functions, monotone comparative statics, convex subgroups and invariant minimisers find nothing that states a clause of §4.5.
- Cross-roadmap: the consumer's citations of §4.5 (6 lines) read against the section; #9486's §4.5, ContinuousRankLatticesAndFiltrationsPartII §10.2(c) and RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §3.1 compared. The last two state the exact two-tilt case for their own degrees only.
- Addition form: §4.5 follows the last line of §4.4 and precedes Layer 4's Examples. The id 4.5 is not mentioned on the base. The section has no record line, no list line is added, and the added lines contain no HTML comment, gap wording or hidden character.
- Source locators: §4.5 cites none, and its route derives every clause from §4.1. No sampled target lies in the changed text. §4.1, which §4.5 relies on, supplies the two Tau Ceti declarations opened above.
- Automatic checks: all passed. Dependency check: `depcheck: 173 roadmaps, 1003 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD block)`. The pull request changes nothing outside the two roadmap folders, and no fingerprint of this folder moves.
- Elaboration of `Suggested.lean` (unchanged by the pull request): eleven `sorry` warnings and nothing else.
- Filed text: none found.

Overlap check: read MinimumCostFlowsAndWeightedBipartiteMatching, SpanningTreesAndShortestPaths and GraphSearchStructure (main), NowhereZeroFlowsAndCycleDoubleCovers and TournamentScoresKingsAndKernels (open); none states a clause of §4.5. For §4.5's objects I also read RestrictionToSynchronizedIntervals' addition here, ContinuousRankLatticesAndFiltrationsPartII §10.2 and SlopesOfHermitianVectorBundles §3.1. The owner of the abstract tilted comparison is GraphConnectivityAndFlows, through §4.5 here and #9486's §4.5 (C01).

Source independence: changed passages only. §4.5 cites no source, so 0 passages were compared with sources. Its wording was compared with the other statements of the same results (#9486's §4.5, ContinuousRankLatticesAndFiltrationsPartII §10.2): none shared. No layer is added, removed or reordered, so the arrangement was not compared. The previous comparison stands: 12 passages with 5 sources, none shared; largest share Diestel-GraphTheory-6, 31 of 67 page locators; contents independent.

Research link: Layer 9 is the Gomory–Hu theorem in Gusfield's contraction-free form (1990), and §7.4 the `st`-numberings of Lempel, Even and Cederbaum as stated by Papamanthou–Tollis (2010). §§1.1, 1.3 and 8.1 serve NeronModelsAndSemistableAbelianVarieties and FreeGroupsAndLimitGroups, and §4.5 serves VerticalFluxReductionPartII §4.12. This rests on the README's references and its Downstream consumers section, and on the consumer's README.

Scope: mainstream mathematics — finite graph connectivity and flows (math.CO). Gomory–Hu cut trees are in Gusfield, SIAM J. Comput. 19 (1990); `st`-numberings are in Papamanthou–Tollis, J. Graph Algorithms Appl. 14 (2010); venues verified from Crossref and the journal's article page. §4.5 adds no headline target, and a maintainer has decided this pull request is in scope.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
