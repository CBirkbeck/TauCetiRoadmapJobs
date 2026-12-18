# Review of TransienceOfInfiniteNetworksAndTrees (pull request #6616 at 73d313f)

**Verdict:** accepted

**Summary.** Accepted: the 83 lines changed since 51ff668 (README only) tighten three routes and their supplier contracts, and each was recomputed and found correct: the walk argument of §1.4 now matches the pinned Nash-Williams inequality, the monotone-voltage step of §1.5 meets the hypotheses of the pinned maximum principle, and the converse of §2.2 is now stated for networks that need not be connected. No finding, no small correction and no format note; two points are left to the human reviewers, as before.

## Previous findings

- none to account for: the previous report, of 51ff668, raised no finding, small correction or format note of its own; the repairs it recorded (the "infimum" of the Summary, the locators of §1.3 and Chapter 17, the file of `harmonicAt_voltage`, the ownership of Thomson's bound) stand unchanged at this head.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.4 route (changed): cutsets of `N` are cutsets of walks `a → z` in `G_S^W` | half-line `c(k,k+1)=2^k`, `Π_0={{0,1}}`, `Π_1={{1,2}}`, `F={0,1}`; `S={0,1,2}` and `S={0,1}` | `K_0={0}`, `K_1={0,1}`; `S={0,1,2}`: `R_S=7/4 ≥ 3/2`; `S={0,1}`: walk `0→1→z` avoids `{1,2}`, pinned hypothesis fails | "both endpoints in `S`" is needed and now stated; pinned hypothesis is over walks, as the route argues | none |
| 1.5 route (changed): `u = v_{S'} − v_S ≥ 0` | half-line, `S={0}`, `S'={0,1}` | `v_S=(1,0,…)`, `v_{S'}=(3/2,1/2,0,…)`, `u=(1/2,1/2,0,…)`; `W={0,1}`, `B={1}`; node sum of `u` at `0` is `1·(1/2−1/2)=0`; `u(0)=1/2 ≥ u(1)=1/2 ≥ 0` | true; reachability of `B` and harmonicity on `S` hold as the route says | none |
| 1.5 pinned voltage bounds | half-line wired at `S={0,1}`; disconnected wired network | `0 ≤ (3/2,1/2,0) ≤ R_S=3/2`; disconnected: voltage `0`, resistance `0` | `0 ≤ v_S ≤ R_S` with no hypothesis, as the contract says | none |
| 2.2 converse (changed), networks not connected | binary tree plus an isolated vertex; `a — b` plus a disjoint copy of ℤ, `a` in the pair | tree: `K` the tree, halving flow `E=1`, `R_K=1<∞`, transient; pair: outflows on `K={a,b}` sum to `θ(a,b)+θ(b,a)=0≠1`, no unit flow | restriction to `K` keeps unit flow and energy; `K` infinite; true | none |
| Conventions (changed): hypotheses of Thomson's bound | elaborated type of `resistanceToInfty_le_flowEnergyToInfty`; ℤ flow `1/2` each way | binders: locally finite, unit flow only (no `Infinite`, no connectivity); ℤ: `E=∞ ≥ R=∞` | README sentence equals the Lean signature | none |
| contract of `exists_mem_le_of_harmonicAt` (reworded) | two isolated vertices `x`, `b`, `B={b}`, `f=0` | `f` harmonic everywhere; `b` not reachable from `x`, so no `b ∈ B` reachable from `x` exists | the stated counterexample is right; statement agrees with the pinned declaration | none |

The diff changes no statement of a target and no line of `Suggested.lean`; the rows for the untouched statements stand as in the previous review, of `51ff668`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (changed bullet; `*Needs:*` unchanged) | this roadmap's §§1.5, 2.1 only | yes | yes: Thomson's bound without connectivity (§1.5), the Green function on a connected infinite network (§2.1) applied on the component | no other roadmap is cited by a changed `*Needs:*` line |
| Scope and ownership (rewrapped "Not treated here") | RandomWalkFluctuationTheory (Pólya's theorem) | yes, on main (`## Layer 3: Pólya's theorem`) | yes; a boundary, not a supplier | unchanged in content |

Overlap check: read BranchingNumberAndTreePercolation, ElectricalNetworksAndRandomWalks, PercolationOnGaltonWatsonTrees; nothing shared (the change moves no ownership; the tree definitions remain those of BranchingNumberAndTreePercolation, cited).

Dependency check output: `depcheck: 40 roadmaps, 131 edges, 0 problem(s)` (no UPWARD, no CYCLE).

- Source locators checked against the text: 4 that stand in the changed sections, read again in the authors' version of 19 August 2026 ((2.14) on printed p. 37, LyonsPeres line 2499; Theorem 2.11 on p. 39, line 2577, with the restriction step at lines 2588–2592; Proposition 2.12 on p. 39, line 2601; Theorem 3.5 on p. 82, line 4871); all right. The diff adds no locator.
- Library declarations opened at the pins: 7 (`SimpleGraph.Walk.takeUntil`, `edges_takeUntil_subset_edges`, `count_support_takeUntil_eq_one` in `Mathlib/Combinatorics/SimpleGraph/Walk/Decomp.lean`; `voltage_nonneg`, `voltage_le_effResistance` in `TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.lean`; `exists_mem_le_of_harmonicAt` in `Harmonic.lean`; `sum_inv_le_effResistance` in `NashWilliams.lean`, whose cut hypothesis is over walks from `a` to `z` on a preconnected network); each is in the file the README names and says what the README says.
- Cross-roadmap citations resolved: 2 rows above.
- Elaboration: `Suggested.lean` elaborates at this head; the only warnings are the nine `sorry` declarations; no `set_option`, no sorry'd data; the file is unchanged since `51ff668`, and the elaborated types of the four theorems of §§1.4, 1.5, 2.2 were compared again with the changed README sentences.
- Automatic checks: all passed on this head; no change outside the folder against the merge base with main.
- Pull request text read against the head: no sentence contradicted (it already says that PaperLib proves the converse of 2.2 on connected networks, counts nine `sorry` targets and one proved theorem, and names both suppliers as on main); the change adds no section, target, supplier or source that it would have to state.

Source independence: changed passages only: 3 passages compared with 1 source (the route of §1.4 against the proof of (2.14), the monotone-voltage route of §1.5 and the converse bullet of §2.2 against the proof of Theorem 2.11), none shared: the three arguments are not in the book; largest share LyonsPeres, all of the locators; the diff adds, removes and reorders no layer, so the arrangement stands as compared before: independent.

Research link: Layers 1–2 are the electrical criteria for transience of Nash-Williams (1959) and T. Lyons (1983), Layer 3 is R. Lyons's (1990) theorem that the branching number is critical for the biased walk, as presented in Lyons–Peres (2016), §§2.2, 2.5, 3.2; rests on the README's references and on the Lyons–Peres text read.

Scope: mainstream mathematics — probability; headline targets are (2.14), Theorem 2.11, Proposition 2.12 and Theorem 3.5 of Lyons–Peres, Cambridge University Press 2016 (copyright page read), from Nash-Williams, Proc. Cambridge Philos. Soc. 55 (1959), T. Lyons, Ann. Probab. 11 (1983), R. Lyons, Ann. Probab. 18 (1990) (venues read in the book's bibliography); no cited author is the pull request's author; one rung above the pinned finite networks.

## Not verifiable

- The "Prior formalization" survey, including the changed sentences that PaperLib proves the converse of §2.2 on connected networks: the outside repositories were not opened in this review.
- R. Lyons (1990), T. Lyons (1983), Nash-Williams (1959): cited only as origins through Lyons–Peres; not read (no locator depends on them).
- Page numbers were checked in the authors' corrected version that the README cites, not in the 2016 printing.

## Source issues

- none

## For the human reviewers

- Licence: the README credits the first formalization of Thomson's bound of §1.5 to google-deepmind/formal-papers (PaperLib) and says its own definitions differ; the Lean was not compared with that repository here (`TauCetiRoadmap/TransienceOfInfiniteNetworksAndTrees/README.md`, "Prior formalization").
- Scope: every locator is to one book (Lyons–Peres, authors' corrected version on an author's page, © Cambridge University Press); the three original papers are cited without being read.
