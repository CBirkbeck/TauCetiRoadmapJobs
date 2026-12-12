# Review of DiffeomorphismGroupsOfThreeManifolds (pull request #4019 at 848ae0b)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 5 lines changed since `c50fdd2`: the one small correction of the previous review (separability for Hanner's theorem) is repaired, and the new clause was checked against each later use of Hanner's theorem. The title and description were read against this head; one small correction, on a sentence of the description that calls spaces of metrics contractible where the roadmap proves "empty or contractible". No format note, and nothing is left for a human to decide beyond the final approval.

## C01 — The description says the spaces of PSC, round and hyperbolic metrics are contractible; the roadmap proves that each is empty or contractible

The second paragraph of the description lists among Bamler–Kleiner's theorems "contractibility of the spaces of PSC, round and hyperbolic metrics". Read literally this fails on the three-torus, which carries no metric of positive scalar curvature and no round or hyperbolic one, so all three spaces are empty. The roadmap states the correct form throughout: the README overview says the space of PSC metrics on a closed orientable three-manifold "is empty or contractible", §7.2 and §7.3 state the same for round and hyperbolic metrics, and the Lean statements are `isEmpty_or_contractibleSpace_positiveScalarCurvatureMetrics` and `isEmpty_or_contractibleSpace_hyperbolicMetrics`. The summary block at the top of the description also has it right.

The smallest change is in that one sentence: "that the spaces of PSC, round and hyperbolic metrics are each empty or contractible". Everything else in the title and description agrees with this head: the pull request adds a new roadmap, removes nothing, and the suppliers the prose names (GeometricTopology, GeometricTopologyPartII, SingularRicciFlows) are the ones the README's contracts cite.

## Previous findings

The previous report (at `c50fdd2`) had no finding (no R-numbered remark). Its one small correction:

- C01 there — repaired: the "Mapping spaces" bullet of §1.1 now reads "It is separable: these seminorms embed it in a countable product of the separable Banach spaces `C(K, ℝᵐ)`", and extends this to the two-tensors of §2.1 and to subspaces. The repair introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1 "Mapping spaces": `C^∞(M, ℝᴺ)` separable for compact `M` (changed) | `M = S¹`; `M` compact with boundary; `K` over a finite cover by compacts in charts | Finite atlas × finite compact cover × orders `k ∈ ℕ`: countably many factors `C(K, ℝᵐ)`, each separable (`K` compact metrizable); countable product separable metrizable; subspaces of it separable | true | none |
| Same clause, symmetric two-tensors of §2.1 | PositiveScalarCurvature §1.1 on main: Fréchet section space for second-countable `M` | Components in charts are maps `K → ℝ^{n(n+1)/2}`; same embedding | true | none |
| "every subspace of either used below" against each use of Hanner's theorem | `Diff(M)`, `Diff(M, ∂M)` (§1.1); `Isom(M, g)` (§2.1); `Met_κ(M)` (§2.3); `Met_CC(M)` (§7.2) | First two: subspaces of `C^∞(M, ℝᴺ)`; `Isom`: compact Lie group, covered by the Hanner bullet; last two: subspaces of the two-tensors. `Diff(M) × R` of §7.2: product with a finite-dimensional manifold, separable | every use covered | none |
| Negative control for the hypothesis | uncountable discrete space | Locally an ANR, not separable: outside Hanner's statement as given, and none of the spaces above is of this kind | hypothesis used, not vacuous | none |
| Description: "contractibility of the spaces of PSC, round and hyperbolic metrics" | `T³`; `S³` | `T³`: all three spaces empty, not contractible; `S³`: PSC and round spaces nonempty and contractible, hyperbolic empty. README and Lean: "empty or contractible" | description imprecise | C01 |

The rows of the previous review, of `c50fdd2`, stand for every statement the change does not touch; the diff changes no Lean statement and no layer.

- Source locators checked against the text in this round: 0; the changed sentence carries none, and it is the only part of the seeded sample's "1.1 Metric ANRs in Fréchet spaces and CW type" that changed.
- Library declarations opened at the pin: `ContMDiffMap.manifoldWeakWhitneyTopology` (Tau Ceti, `TauCeti/Geometry/Diffeology/ContMDiffMap.lean`), named by the changed bullet, exists.
- Cross-roadmap citations resolved: PositiveScalarCurvature §1.1 on main (the Fréchet space of symmetric two-tensors the new clause refers to through §2.1).
- Elaboration: `Suggested.lean` gives fifteen `sorry` warnings and nothing else; no `set_option`. The diff does not touch the file, so the elaborated types and the one-tactic probe of the earlier reviews stand.
- Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. No change outside the roadmap folder against the base.
- Title and description read against the head and the folder's change (a new roadmap, 51 headings and 18 declarations added, none removed): one imprecise sentence, C01.

Overlap check: read SingularRicciFlows, GeometricTopologyPartII, GeometricTopology, CerfTheory; singular Ricci flows and their long-time theorems are SingularRicciFlows' and are cited by section; the changed clause states no object another roadmap owns (separability of the mapping space is a step of §1.1's own CW-type argument); nothing else shared. No other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; 1 passage compared with 1 source (the new separability clause against Milnor 1959's account of Hanner's setting, the only readable text on it), none shared; largest share Bamler–Kleiner 2019, as in the earlier reviews; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 3–5, 7 and 8 are the published proofs that determine `Diff(M)` for prime three-manifolds: Hatcher 1983; Hatcher 1976 and 1999 with Ivanov 1979; McCullough–Soma 2013; Bamler–Kleiner 2017, 2019, 2023, on Kleiner–Lott's and Bamler–Kleiner's singular Ricci flows. Rests on the README's overview and the introductions of those papers.

## Not verifiable

- Hanner 1951 itself: recorded as uncertified; untouched by this change.
- Hatcher 1983 and Hatcher 2003 (§§1.3, 3.1–3.4, 8.1): no legal copy read, as in the previous reviews; untouched by the change.
- Dugundji 1951, Hirsch, Palais 1966, Freedman–Hass–Scott 1983, Soma 2006, Weil 1964, Raghunathan, Grove–Karcher 1973, Ivanov 1979 and 1984: not readable from a legal place or not read, as in the previous reviews; untouched by the change.

## Source issues

- none

## For the human reviewers

- none
