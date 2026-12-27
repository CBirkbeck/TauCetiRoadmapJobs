# Review of GraphConnectivityAndFlows (pull request #9487 at f08ad70)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `2995feb`. The change is one supplier addition, §4.5 at the end of Layer 4, with no list line and no Lean declaration. Each of its six clauses was rederived and computed on instances, its four Checks were recomputed, and the three Tau Ceti declarations it rests on were opened at the pin: all hold as stated. Accepted, with three small corrections and no format note, none blocking: the open RestrictionToSynchronizedIntervals pull request also adds a §4.5 here and the two heads conflict; the Downstream consumers list lacks the new consumer; one Check's wording is loose. Nothing is left for a human to decide.

## C01 — Another open pull request (#9486, RestrictionToSynchronizedIntervals) also adds a §4.5 to this roadmap, and the two heads conflict

The second to merge renumbers its addition and its citations. Pull request #9486 appends its own "4.5 Monotone minimizers" at the same place, directly after the last Check of §4.4, so the two READMEs conflict there (line 1171). The merge order lists RestrictionToSynchronizedIntervals before VerticalFluxReductionPartII, so this section would become §4.6, and with it the citations of §4.5 in VerticalFluxReductionPartII (its §4.12, its Layer 4 Dependencies, its scope paragraph and its supplier contracts). The description states no order between the two.

The two sections also share one case. #9486's section itself instantiates its statement at `f (a, θ) = θ · μ(a) − w(a)` with the scalars ordered downwards; for `s ≤ t` that gives "`a ⊓ b` maximises `w_t` and `a ⊔ b` maximises `w_s`", which is clause (ii) here at `ε = ε′ = 0`. The second to merge could cite the other section for that case instead of stating it twice.

## C02 — The Downstream consumers list does not name VerticalFluxReductionPartII

The other roadmap of this pull request applies clauses (i) and (ii′) of §4.5 in its §4.12, compares its §4.14 with clause (iv), and lists §§4.1 and 4.5 under this roadmap in its supplier contracts. The list (line 2198) names only FreeGroupsAndLimitGroups, TemperleyLiebOperatorAlgebras and NeronModelsAndSemistableAbelianVarieties, so a reader of this roadmap cannot see that §4.5 has a user. A bullet at the end of the list would do: "VerticalFluxReductionPartII uses §4.5 (clauses (i) and (ii′)) and, through it, §4.1."

## C03 — The first Check of §4.5 says the reversed convention would "turn around" the maximisers, but on its chain they stay at `2`

Under `w + θ · μ` the values on the chain at `θ = 0, 1, 2` are `(0, 3/2, 2)`, `(0, 5/2, 4)` and `(0, 7/2, 6)`, so the maximiser is `2` at every tilt: the decrease is lost, but nothing increases, which is what "turn around" (line 1237) suggests. Stating the computed outcome would fix it: "which the reversed convention `w + θ · μ` would replace by the maximiser `2` at every tilt".

## Previous review

The previous review read this same head and had no finding. Its three small corrections are C01–C03 above; the head is unchanged, so none is repaired, and each was checked again here rather than carried over.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| (i) two-tilt inequality | general: substitute `w_s = w_t + (t − s)μ`; subsets of `{1, 2}`, `w = 1` at `{1, 2}` else `0`, `μ = card`, `a = {1}`, `b = {2}`, `(s, t) = (0, 1)`, `(1, 0)` | both sides differ by `(t − s)μ(a ⊔ b)` from supermodularity of `w_t`; `(0, 1)`: left `0`, right `1`; `(1, 0)`: left `−2`, right `−1` | holds, any order of `s, t` |
| (ii) ε-maximisers | chain `0 < 1 < 2`, `μ = 0, 1, 2`, `w = 0, 3/2, 2`, `s = 0`, `t = 1`, `a = 2`, `b = 1`, `ε = ε′ = 1/2`; `s = t` | `w_1 = 0, 1/2, 0`; `w_0 = 0, 3/2, 2`; middle term `1 = ε + ε′`; `w_0(2) = 2` and `w_1(1) = 1/2` are maxima; `s = t`: middle term `0` | holds; bound attained |
| (ii) last inequality | same chain; `K = ℤ` | `1 ≤ 1/1`; over `ℤ` no quotient, which (v) excludes | holds |
| (ii′) convex subgroup | `K = ℚ`, `J = ℤ`, `s = 0`, `t = 1/2`, `a = 2`, `b = 1`; `J = {0}`; negative `j₁` | `w_(1/2) = 0, 1, 1`; `j ∈ {0, 1}` for `b`; middle term `1/2 ∉ ℤ`, `0 ≤ 1/2 ≤ 1`; `0 ≤ M ≤ j₁ + j₂` needs no sign of `j₁` | holds; convexity needed |
| (iii) order across tilts | chain at `θ = 0, 1, 2`; `μ` constant, `w = 0` on `1 < 2` | maximisers `2, 1, 0` (`w_2 = 0, −1/2, −2`); constant `μ`: `2` maximises `w_t`, `1` maximises `w_s`, `2 ≰ 1` | holds; strictness needed |
| (iii) sublattice at one tilt | `isSublattice_minimizers` with `s = univ`, `f = −w_θ` | `−w_θ = −w + θμ` submodular; an ordered field has the four order-and-addition classes the declaration asks | matches the pin |
| (iv) invariant minimisers | subsets of `{1, 2}` with the swap, `f = 0`; trivial group; `ℤ` translating the chain `ℤ`, `f = 0` | orbit `{{1}, {2}}`, join `{1, 2}` fixed; trivial group returns the minimiser; infinite orbit has no join | holds; finite orbit needed, as (v) says |
| (v) ring generality | `K = ℤ` in (i), (ii), (ii′) | (i) is supermodularity of `w_t` after cancelling; route divides only for the quotient bound; monotonicity unused in (i), (iv) | holds |
| Exact case at one tilt | `isMinOn_sup_inf` with `s = t = univ`, `f = −w_t` | join and meet of two minimisers of `−w_t` minimise it | matches the pin |
| Check 1, reversed convention (C03) | `w + θμ` on the chain, `θ = 0, 1, 2` | `(0, 3/2, 2)`, `(0, 5/2, 4)`, `(0, 7/2, 6)`: maximiser `2` each time | conventions told apart; wording loose |
| Overlap with #9486's §4.5 (C01) | `f (a, θ) = θμ(a) − w(a)`, scalars reversed, `s ≤ t` | `a ⊓ b` maximises `w_t`, `a ⊔ b` maximises `w_s` | equals (ii) at `ε = ε′ = 0` |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.5 | GraphConnectivityAndFlows §4.1 (this roadmap) | yes, line 1004 | yes: submodularity as `f (a ⊔ b) + f (a ⊓ b) ≤ f a + f b`, closure of minimisers under join and meet | §4.5 cites no other roadmap |
| VerticalFluxReductionPartII 4.12 | GraphConnectivityAndFlows §4.5, clauses (i) and (ii′) | yes, line 1171 | yes: lattice of sectors, ordered ring of scalars (covered by (v)), convex subgroup `J` | the consumer's use, recorded for this addition |

Downstream use: VerticalFluxReductionPartII §4.12(c)–(d), 5 clauses: lattice → the consumer's sectors of a berth; supermodular `w` → consumer §4.12(a); modular monotone `μ` → the consumer's sector mass; two-tilt inequality → §4.5 (i); comparison of `J`-maximisers and membership in `J` → §4.5 (ii′) with (v).

- Library declarations opened at the pin: `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean), `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean, 60 declarations listed: slopes and Harder–Narasimhan series only). Searches of the pinned Mathlib and Tau Ceti for supermodular functions and convex subgroups find no clause of §4.5.
- Cross-roadmap: the consumer's citations of §4.5 (its lines 390, 391, 394, 398, 460, 554, 644 and its supplier contract) read against the section; #9486's §4.5 read in full and compared.
- Addition form: §4.5 follows the last Check of §4.4 and precedes Layer 4's Examples; the old text stands; no record line, no list line, no HTML, link, hidden character or gap wording in the 77 added lines.
- Source locators: §4.5 cites none; every clause is derived in its route from §4.1 and the two declarations. Of the seeded sample only §4.5 lies in the changed text.
- Automatic checks: all passed. Dependency check: `depcheck: 174 roadmaps, 1012 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the two roadmap folders; no fingerprint of this folder moves; `metadata.toml` has `core = true`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): eleven `sorry` warnings and nothing else.
- The pull request's text: it names the supplier addition and its place ("new sections at the end of a layer"); nothing in it contradicts this folder at the head, beyond the missing order of C01.
- Filed text: none found.

Overlap check: read MinimumCostFlowsAndWeightedBipartiteMatching, SpanningTreesAndShortestPaths and GraphSearchStructure (main), NowhereZeroFlowsAndCycleDoubleCovers and TournamentScoresKingsAndKernels (open); nothing shared. For §4.5's objects, RestrictionToSynchronizedIntervals' addition to this roadmap was read as well: the abstract tilted comparison is owned by GraphConnectivityAndFlows in both, with one shared case (C01).

Source independence: changed passages only. §4.5 cites no source, so 0 passages were compared with sources; its wording was compared with #9486's §4.5 and with the consumer's §4.12, none shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 9 is the Gomory–Hu theorem in Gusfield's contraction-free form (1990), and §7.4 the `st`-numberings of Lempel, Even and Cederbaum as stated by Papamanthou–Tollis (2010). §§1.1, 1.3 and 8.1 serve NeronModelsAndSemistableAbelianVarieties and FreeGroupsAndLimitGroups, and §4.5 serves VerticalFluxReductionPartII §4.12. This rests on the README's references and Downstream consumers section, and on the consumer's README.

Scope: mainstream mathematics — finite graph connectivity and flows (math.CO). Gomory–Hu cut trees are in Gusfield, SIAM J. Comput. 19 (1990); `st`-numberings are in Papamanthou–Tollis, J. Graph Algorithms Appl. 14 (2010); venues verified from Crossref and the journal's article page. §4.5 adds no headline target, and a maintainer has decided this pull request is in scope.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
