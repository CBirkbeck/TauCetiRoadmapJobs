# Review of AnalysisOnTheSierpinskiGasket (pull request #6617 at 7facdec)
**Verdict:** accepted

**Summary.** Accepted: the earlier correction is repaired, and the retained conditional strong Markov argument is valid. There are no findings, small corrections or format notes, and no unresolved questions for human reviewers.

## Previous findings

- No blocking findings were carried from the previous review.
- C01 — repaired: README 6.3, lines 1007–1011, retains conditioning on the skeleton vertex and deletes the claim of unconditional dependence that failed at `k = 0`; the cylinder induction is unchanged.

## Verified sound

In the table, the walk is on `G₁` from `p₀`, `S = {s₁ = p₁}`, `A = {s₁ = p₁, D₀ = 2}`, and `B = {s₂ = p₀, D₁ = 2}`.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 6.3, step 3: conditional independence at the initial hit | `k = 0`, certain past, first exit at `p₁` after two steps | joint `1/8`; product `1 × 1/8 = 1/8`; `σ₀ = 0` | agrees | C01 repaired |
| 6.3, step 3: conditional independence at a later hit | `k = 1`, events `A`, `B`, conditional on `S` | `P(S)=1/2`; joint `1/32`; product `(1/4)(1/8)=1/32` | agrees | none |
| 6.3, step 3: cylinder factorisation | `s₁=p₁`, `s₂=p₀`, `D₀=D₁=2` | path probability `1/64`; product `(ν{2}/2)²=(1/8)²=1/64` | agrees | none |
| Removed unconditional-dependence sentence | shared state event `S` at `k = 1`; initial state at `k = 0` | later joint `1/2`, product `1/4`; initial joint `1`, product `1` | deletion removes the false universal claim | C01 repaired |

The rows for untouched statements stand as in the previous review, of `24de62e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.7 | PopulationDynamics 1.5 | yes, on main | yes | downstream of 6.3; second moment, mean greater than one, almost sure and L² convergence, limit moments and extinction mass |

- Sources: 4 locators reread in Barlow's author's copy: Definition 2.14 and Lemma 2.15, p. 14; Lemma 2.16, p. 15; its following independence argument, p. 16. Only 6.3 of the seeded sample intersects the changed roadmap text.
- Pinned library: `TauCeti/Probability/MarkovChain/StrongMarkov/Basic.lean`, lines 70 and 109, supplies the restricted future-path law and its fixed-state specialization; its hypotheses cover the events in step 3.
- Elaboration: `Suggested.lean` succeeds with exactly 25 `sorry` warnings; scratch `#check` of the decimation target and its strong Markov input confirms the required binders. No Lean signature or library pin changed since `24de62e`.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; independent reruns give `depcheck: 166 roadmaps, 992 edges, 0 problem(s)` and `sections: 0 finding(s) against 9c0ef690386a (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: all 29 entries are read as editorial; comparison with the merge base confirms that Layers 1–5 retain their obligations. The changed sentence is in the newly added Layer 6. `core = true` is present.
- Change attribution and PR text: only the three-line README edit changes the reviewed text since `24de62e`; generated progress/status updates and outside-folder changes came from main. Against the merge base, no outside change remains except the declared fingerprint record. The title and description still describe this head.
- Filed text: none found.

Overlap check: read CoverTimeBoundsByEffectiveResistance, ElectricalNetworksAndRandomWalks and MetastabilityAndCapacitiesOfMarkovChains; generic networks and their principles belong to ElectricalNetworksAndRandomWalks, the strong Markov input to pinned Tau Ceti, and gasket decimation to this roadmap. No competing ownership was introduced. The README returned for #6810 is identical to this PR's merge-base README; it introduces no conflict with this repair.

Source independence: changed passages only; 1 retained argument compared with 1 source, Barlow, with no copied expression or reused material found. Largest share remains Kig93, 37 of 47 source-key lines as counted in the previous review. No layer was added, removed or reordered since that review, so arrangement was not compared again.

Research link: Layer 6 is the crossing-time branching structure with which Barlow (1998, §2, Lemma 2.15 to Theorem 2.18) constructs Brownian motion on the gasket; Layers 1 to 5 are the gasket case of Kigami's harmonic calculus (1993). Rests on the README's sources and on Barlow's text as read.

Scope: mainstream mathematics — Kigami, Trans. AMS 335 (1993), read from its first page, carries the calculus; Barlow, Springer LNM 1690 (1998), venue from a library catalogue, carries the walks. The variance and corner hitting times are derived from these. No source is the pull request author's.

## Not verifiable

- Published Springer pagination was not independently checked; the README explicitly cites the numbering and pages of Barlow's author's copy, which was read.

## Source issues

- none

## For the human reviewers

- none
