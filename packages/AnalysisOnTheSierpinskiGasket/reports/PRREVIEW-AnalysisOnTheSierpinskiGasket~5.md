# Review of AnalysisOnTheSierpinskiGasket (pull request #6617 at 24de62e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 28 lines changed since `7b54b93`. The changes to steps 2 and 3 of the route of 6.3, and to the contracts for the geometric law and the cylinder formula, are correct. There is no finding; one small correction, not blocking, asks for a missing range of `k` in one sentence of 6.3. Nothing is left for a human to decide.

## C01 — The new remark that independence fails without conditioning on `s_k` holds for `k ≥ 1` only

Step 3 of the route of 6.3 (README, lines 1008–1010) says, for every `k`, that without conditioning on `s_k` the path from `σ_k` on "is not" independent of the past up to `σ_k`. For `k = 0` it is independent: `σ₀ = 0` and `s₀ = x` is constant, so the past is trivial. For `k ≥ 1` the remark is right: on `G₀` from `p₀`, the event `s₁ = p₁` belongs both to the past and to the future path, and has probability `1/2`, not `1/4`.

The proof is unaffected, since it treats `k = 0` separately two lines further on. Writing "without the condition it is not when `k ≥ 1`" would settle it.

## Previous findings

- None to carry: the review of `7b54b93` had no finding, small correction or format note, and the present changes undo none of the repairs it confirmed.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 route, step 2: `g_w` is "a symmetry" taking `pᵢ` with `F_w(pᵢ) = y` to `p₀` | the two such symmetries, differing by the reflection fixing `p₀` | both send `y` to `p₀` and exits to `{p₁, p₂}`; `y ∉ V₀` has 4 neighbours, each `1/4`, two over each of `q₁, q₂`: `1/2` each | holds for either choice | none |
| 6.3 `map_skeleton_durations_succ`, one excursion | `n = 0, 1, 2`, every `y ∈ V_n`, every other point of `V_n`, `d ≤ 12`, exact rationals | 2952 comparisons of the exit law with `ν{d}/deg_n(y)`, or `0` at a non-neighbour: all equal | holds | none |
| 6.3 route, step 3: cylinder values, `k = 2` | `n = 0, 1`, every start `x`, `d₀, d₁ ≤ 6` | 1800 cylinders against `ν{d₀}ν{d₁}/(deg_n(x) deg_n(y₁))`: all equal | holds | none |
| 6.3 route, step 3: no independence without conditioning | `G₀` from `p₀`; `k = 0, 1` | `k = 1`: joint `1/2`, product `1/4`; `k = 0`: joint `1`, product `1` | true for `k ≥ 1` only | C01 |
| 6.3 route, step 3: the events fix `s_k` | `k = 0`; `k ≥ 1` | `k = 0`: whole space, `s₀ = x`; `k ≥ 1`: `s_k = y_k` is one of the conditions | agrees with the pinned theorem, whose future law starts from the position at `τ` | none |
| Contract `geometricMeasure` | `p = 1/4`; `p = 0` | `p = 1/4`: mass `(3/4)^k (1/4)`; `p = 0`: definition gives `dirac 0`, the formula would give total mass `0` | the new case distinction is right | none |
| Contract `markovChainLaw_setOf_forall_apply_eq` | one time (`k = 0` gaps); `t 0 > 0` | one time: `((κ ^ t 0) ∘ₘ ν) {w 0}` times an empty product `1`; `t 0 > 0`: first factor is the law at time `t 0` | agrees with the pin | none |
| 6.6 and 6.9 (depend on 6.3) | `n = 0, 1, 2, 3`, linear systems solved exactly | mean `1, 5, 25, 125`; variance `0, 12, 360, 9300`; corner to corner `2, 10, 50, 250` | equal to `5^n`, `(3/5)(25^n − 5^n)`, `2 · 5^n` | none |

The rows for the untouched statements stand as in the previous review, of `7b54b93`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.7 | PopulationDynamics 1.5 | yes, on main | yes | section unchanged; reread: `L²` and almost sure limit, mean `1`, variance `σ²/(m(m − 1))`, `P(W = 0)` the extinction probability |

- Source locators checked against the text: 6 in Barlow's notes (author's copy), printed pages 14–16: Definition 2.14, Lemma 2.15, (2.9), Lemma 2.16, (2.11), Proposition 2.17. Of the seeded sample only 6.3 falls in the changed lines.
- Library declarations opened at the pin: 3 (`Mathlib/Probability/Distributions/Geometric.lean`, `geometricMeasure`, line 52, and `integral_geometricMeasure`; `TauCeti/Probability/MarkovChain/Cylinder.lean`, line 174; `TauCeti/Probability/MarkovChain/StrongMarkov/Basic.lean`, line 70).
- Automatic checks: all passed; `depcheck: 71 roadmaps, 258 edges, 0 problem(s)`, no UPWARD or CYCLE line; `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: 25 `sorry` warnings and nothing else.
- Fingerprint changes: 29 units, all recorded and read as editorial, through the opening material only; no change outside the folder but the record file. `metadata.toml` has `core = true`, as on main.
- Pull request text: its claims about sections, theorems, the supplier added and the pages of Barlow hold at this head; the present changes make none of them wrong.
- Filed text: none found.
- Overlap check: read the opening paragraphs of CoverTimeBoundsByEffectiveResistance, ElectricalNetworksAndRandomWalks, MetastabilityAndCapacitiesOfMarkovChains, and searched their READMEs for the gasket and for disjoint hits; nothing shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages compared with 1 source (Barlow's notes), none shared; largest share Kig93, 37 of 47 lines carrying a source key (count of the previous review); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 6 is the crossing-time branching structure with which Barlow (1998, §2, Lemma 2.15 to Theorem 2.18) constructs Brownian motion on the gasket; Layers 1 to 5 are the gasket case of Kigami's harmonic calculus (1993). Rests on the README's sources and on Barlow's text as read.

Scope: mainstream mathematics — Kigami, Trans. AMS 335 (1993), read from its first page, carries the calculus; Barlow, Springer LNM 1690 (1998), venue from a library catalogue, carries the walks. The variance and corner hitting times are derived from these. No source is the pull request author's.

## Not verifiable

- The pages of the published Springer volume (Lecture Notes in Mathematics 1690): only the author's copy was read; the README says its numbering and pages are those of that copy.

## Source issues

- none

## For the human reviewers

- none
