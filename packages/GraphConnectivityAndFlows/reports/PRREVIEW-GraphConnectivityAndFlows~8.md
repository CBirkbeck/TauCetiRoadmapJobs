# Review of GraphConnectivityAndFlows (pull request #9486 at 25ea784)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `2995feb`. The change is one supplier addition, §4.5 (monotone minimizers) at the end of Layer 4; its statement, uniqueness clause, one-point remark, ring example and three Checks were recomputed by hand and are true, and the statement was proved at the pins by the section's own route through `TauCeti.IsSubmodular.isMinOn_sup_inf`. Accepted, with two small corrections and no format note, none blocking: another open pull request adds a different §4.5 here and the two heads conflict, and the Downstream consumers list does not name the new consumer. Nothing is left for a human to decide.

## C01 — Another open pull request (#9487, VerticalFluxReductionPartII) also adds a §4.5 to this roadmap, and the two heads conflict

The second to merge renumbers its addition and its citations. At its head, #9487 appends "4.5 Tilted maximisers of a supermodular function; invariant minimisers" at the same place, right after the last Check of §4.4, so the two changes to this README cannot both apply as they stand. The merge order lists RestrictionToSynchronizedIntervals before VerticalFluxReductionPartII, so it is #9487's section that would become §4.6; the description of this pull request does not say so.

One sentence in the description would settle it: "VerticalFluxReductionPartII (#9487) also adds a §4.5 to GraphConnectivityAndFlows; it merges after this pull request and renumbers its section to §4.6." The two sections overlap only in the ring example of this §4.5 (`f (a, θ) = θ · μ(a) − w(a)`, scalars ordered downwards), which is the exact-maximiser case of the other.

## C02 — The Downstream consumers list does not name RestrictionToSynchronizedIntervals, the roadmap that uses §4.5

A reader of this roadmap cannot see that §4.5 has a user. RestrictionToSynchronizedIntervals applies both claims of §4.5 and its uniqueness clause in its 0.23(c) (line 167 of its README) and lists §4.5 under this roadmap in its supplier contracts (line 723); the list at line 2156 of this README still names only the three earlier consumers. A bullet at the end of that list would do: "RestrictionToSynchronizedIntervals uses §4.5: both claims, with the uniqueness clause."

<details>
<summary>What was checked</summary>

The automatic checks all passed at this head: the targeted build, the dependency check (0 problems), the section check (0 findings), the supplier-gap check, and that the pull request changes nothing outside its three roadmap folders. `Suggested.lean`, which the pull request does not change, elaborates with `sorry` as its only warning.

**Previous review.** The previous review read this same head and accepted it with no finding, so there is no finding to check for repair. Its two small corrections (the second §4.5 of #9487, and the consumer list) still describe this head and are raised again as C01 and C02. The two older format notes on untouched text that it mentions (the module named for `Quiver.StronglyConnectedComponent.instPartialOrder` in §4.4; references cited without a theorem or page) are unchanged and are not repeated.

Not verifiable: Topkis's article was not opened in this round; §4.5 cites no source and no remark rests on it.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §4.5 first claim | general: `x = f (a, θ)`, `x′ = f (a ⊓ b, θ)`, `y = f (b, θ′)`, `y′ = f (a ⊔ b, θ′)`; Lean probe | `x ≤ x′`, `y ≤ y′`, `x′ + y′ ≤ x + y ≤ x + y′`, so `x′ ≤ x` by cancellation; same for `y′` | holds; probe elaborates with no error, no `sorry` |
| §4.5 uniqueness clause | Check 1's minimisers; `f = 0` on `{0 < 1}` | unique: `a ⊓ b = a`, `0 ≤ 1`; `f = 0`: `a = 1`, `b = 0`, `1 ≰ 0`, meet `0` and join `1` still minimise | holds; uniqueness needed |
| Check 1, `f = (x − θ)²` on `{0 < 1}` | all `(a, b)`, `θ ≤ θ′` | values `f(0,0) = f(1,1) = 0`, `f(1,0) = f(0,1) = 1`; `(1,0)`, `(0,1)`: `0 ≤ 2`; other cases equality; minimisers `0`, `1` | true |
| Check 2, `f = −(x − θ)²` | `(a, b) = (1, 0)`, `θ = 0`, `θ′ = 1` | left `0`, right `−2`; minimisers `1` at `θ = 0`, `0` at `θ = 1`; meet `0` has `0 > −1` | negative control correct |
| Check 3, `f = 0` | `a = 1`, `b = 0` | all values `0`; `1 ≰ 0` | true |
| One-point `Θ` remark | `Θ = {∗}` | hypothesis `f (a ⊓ b) + f (a ⊔ b) ≤ f a + f b`: `TauCeti.IsSubmodular` after commuting `+`; claim is `isSublattice_minimizers` at `s = univ` | matches the pin |
| Ring example `θ · μ − w`, `Θ` reversed | identity with `μ(a ⊓ b) = μ(a) + μ(b) − μ(a ⊔ b)`; chain `0<1<2`, `μ = (0,1,2)`, `w = (0,3/2,2)`, `θ = 1`, `θ′ = 0`, `(a,b) = (2,1)` | left − right `= (θ′ − θ)(μ(a ⊔ b) − μ(b)) −` defect, proved by `ring`; instance: `−5/2 − (−3/2) = −1 = (−1)(1) − 0` | holds; sign `≤ 0` since `θ′ ≤ θ`, `μ` monotone, defect `≥ 0` |
| Route: `F` submodular on `L × {0 < 1}` | four cases `(i, j)` | `(0,0)`: hypothesis at `(θ, θ)`; `(1,1)`: at `(θ′, θ′)`; `(0,1)`: at `(θ, θ′)`; `(1,0)`: at `(θ, θ′)` with `a`, `b` exchanged | all four close in the probe |
| Route: `isMinOn_sup_inf` at `s = L × {0}`, `t = L × {1}` | points `(a, 0)`, `(b, 1)` | join `(a ⊔ b, 1) ∈ t`, meet `(a ⊓ b, 0) ∈ s`; needs `AddLeftMono`, `AddRightMono` and both `ReflectLE`, all given by an ordered cancellative monoid | matches the pin |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.5 | GraphConnectivityAndFlows §4.1 (this roadmap) | yes, line 1004 | yes: submodularity and the closure of minimizers; `TauCeti.IsSubmodular.isMinOn_sup_inf` exists at the pin | §4.5 cites no other roadmap |

Downstream use: RestrictionToSynchronizedIntervals 0.23(c), 5 clauses: lattice → its cone `P`; preordered parameters → families `ι → P` ordered pointwise; values → an ordered field under `+`; meet and join minimise → §4.5 first claim; unique minimiser gives `Y ≤ Z` → §4.5 uniqueness clause.

- Library declarations opened at the pin, 3: `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean). A search of the pinned Mathlib and Tau Ceti for Topkis, increasing differences, the strong set order and comparative statics finds one hit, a reference title in TauCeti/ConsumerTheoryDuality/Shephard.lean, and no statement of §4.5.
- Lean probe: §4.5's first claim under `[Lattice L] [Preorder Θ] [AddCommMonoid K] [PartialOrder K] [IsOrderedCancelAddMonoid K]`, proved by the route (`F` on `L × Bool`, then `isMinOn_sup_inf`), and the ring example's identity over a commutative ring: no error, no `sorry`.
- Cross-roadmap: the consumer's README read at lines 13, 167, 174, 192, 311, 660, 677 and 723 against §4.5; its restatement at 723 agrees with §4.5. Open roadmaps searched for the same object: only #9487's §4.5 here (C01); "monotone minimizers" in MinimalConesAndBernsteinProblem is a different notion (area minimisers).
- Addition form: §4.5 stands after the last Check of §4.4 and before Layer 4's Examples, at the level of §4.4; the base README has no `4.5`; no record line; no list line added; no HTML comment, link, gap wording or hidden character in the added lines.
- Sources: §4.5 cites no locator and derives its statement from §4.1 by its route. No sampled target lies in the changed text; the README flags no locator as unverified.
- Automatic checks, rerun: `depcheck: 174 roadmaps, 1012 edges, 0 problem(s)`; `sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD block)`; nothing changed outside the three folders; `metadata.toml` keeps `math.CO`, `core = true`; no fingerprint of this folder changes.
- Elaboration of `Suggested.lean` (unchanged by the pull request): eleven `sorry` warnings, nothing else. Headlines and docstring untouched; no layer or item of the merge-base README removed or retitled.
- Filed text: none found.

Overlap check: read MinimumCostFlowsAndWeightedBipartiteMatching, SpanningTreesAndShortestPaths, GraphSearchStructure, NowhereZeroFlowsAndCycleDoubleCovers, TournamentScoresKingsAndKernels; nothing shared. The only other statement of a parametric minimiser comparison is #9487's addition to this same roadmap (C01), so the object has one owner.

Source independence: changed passages only; §4.5 cites no source, so 0 passages compared with sources; its wording compared with #9487's §4.5 and the consumer's restatement, only the forced formula shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 9 is the Gomory–Hu theorem in Gusfield's form (1990) and §7.4 the `st`-numberings of Lempel–Even–Cederbaum, per the README's references. The added §4.5 is Topkis's monotonicity theorem (1978) for parametrised submodular minimisation, applied by RestrictionToSynchronizedIntervals 0.23(c), per the consumer's README.

Scope: mainstream mathematics — finite graph connectivity and flows (math.CO); the added §4.5 is Topkis's monotonicity theorem (Operations Research 26, 1978; venue as the previous round verified it on Crossref, not fetched again), on the submodular minimisation Layer 4 develops. A maintainer has decided this pull request is in scope.

## Filed text

Filed text: none found.

## Not verifiable

- Topkis's article was not opened in this round: §4.5 cites no source, and its statement was checked by proof instead.

## Source issues

- none

## For the human reviewers

- none
