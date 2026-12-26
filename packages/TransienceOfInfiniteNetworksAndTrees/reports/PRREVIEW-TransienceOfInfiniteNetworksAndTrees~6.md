# Review of TransienceOfInfiniteNetworksAndTrees (pull request #9245 at 4dfbc6a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 485 changed lines since `6aa40bf`. Accepted: the seven statements of Layers 1 and 2 restated for networks with finite weights, the Nash-Williams criterion for infinite cutsets with its new route, the series definitions and the new Checks were recomputed and hold, every locator was read in Lyons–Peres, and `Suggested.lean` elaborates with the nine `sorry` warnings only. No finding; one small correction and no format note, none blocking. Three points are left to the human reviewers.

## Previous findings

- none to account for: the earlier report on this roadmap raised no finding, small correction or format note.

## C01 — The new theorem `IsLocallyFiniteNetwork.summable` closes with one library lemma, so as a statement of `Suggested.lean` it asks an implementer for nothing

In `Suggested.lean` (line 46) the body is `summable_of_hasFiniteSupport (hlf x)`, the Mathlib lemma applied to the definition; the README (§1.1, line 100) already says it is proved. It is the bridge from the former hypothesis to the new one, so it is worth keeping: its docstring would say that it is a sanity check on the new hypothesis (locally finite networks are covered), not one of the roadmap's targets.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, weight as a series; `vertexWeight`, `wired` | star of rays of §1.1, `S = {a}`; a locally finite network | `c(a) = ∑ 2^(−k) = 1`; `c(a, z) = 1`, `R_S = 1`; `finsum` would give `c(a, z) = 0`; finite support: `tsum = finsum` | as stated | none |
| §1.1 Check, star of rays | ray `k`; `S = {a} ∪ {x_{k,j} : k ≤ n, j < n}` | ray: `2^k + 2^k = 2^(k+1)`; `1/R = ∑ 2^(−k−1) = 1/2`; `1/R_S`: `n = 1`: `5/6`, `n = 2`: `19/28`, limit `1/2` | agrees with the formula of the Check | none |
| §1.2 exhaustions, finite weights | wired energy of a potential extended by `0`; `S = {a}` with a loop at `a` | pairs `x ∈ S`, `y ∉ S` give `f(x)² ∑_{y∉S} c(x, y) = c(x, z) f(x)²`; `R_{{a}} = 1/(c(a) − c(a, a)) ≥ 1/c(a)` | route holds with series; summability is what makes `c(x, z) > 0` | none |
| §1.3 Dirichlet at infinity | half-line of §1.1, `f(k) = 2^(−k)` for `k < n` | `∑_{k<n−1} 2^k 4^(−k−1) + 2^(n−1) 4^(1−n) = 1/2 + 2^(−n)` | tends to `1/2 = 1/R` | none |
| §1.4 Nash-Williams, infinite cutsets | star of rays with `Π_0`, `Π_j`; the star with `Π = ∅`; a cutset of conductance `0`; one of conductance `∞`; repeated cutset | `c(Π_j) = 2^j`, sum `2 = R`; star: `R_{{a,1..n}} = 2^n`, both sides `∞`; `c = 0`: indicator of `A` has energy `≤ ε`, `R = ∞`; `c = ∞`: term `0`; repeated: `3 > 2` | true in each; disjointness needed | none |
| §1.4 route | the set `A`; the weights `w_k = c(Π_k)⁻¹/r` | pairs leaving `A` outside `Π`: `∑_m 2^(−m−1) ε ≤ ε`; `∑ w_k² c(Π_k) = 1/r`; `(u+v)² ≤ (1+t)u² + (1+1/t)v²`, `v² ≤ ∑ w_k b_k` | `1/R ≤ (1+t)/r + (1+1/t)ε`, so `r ≤ R` | none |
| §1.5 unit flows, absolute convergence | `θ` of finite energy at a vertex of finite weight | `(∑_y |θ(x,y)|)² ≤ c(x) ∑_y θ²/c` (Cauchy–Schwarz) | automatic, as the Conventions say; `Summable (θ x)` in ℝ is absolute convergence | none |
| §1.5 Thomson's bound | star of rays, `θ = 2^(−k)` on ray `k`; the star (no unit flow: a leaf has net outflow `−θ(a,k)`); ℤ | `E = ∑ 4^(−k) 2^(k+1) = 2 = R`; star: vacuous, `R = ∞`; ℤ: `∑ 2·(1/2)² = ∞ = R` | holds, with equality on the star of rays | none |
| §1.5 the current | `S ⊆ S'`, `u = v_{S'} − v_S` on `G_{S'}^W`; node sums in the limit | weight of `x ∈ S` is `c(x)` in both wired networks; `u ≥ 0` on `(S'∖S) ∪ {z}`; dominating series `R·c(x, y)`; `E(i) ≤ lim R_{S_n}`; parallelogram gives `E((θ−i)/2) ≤ 0` | route holds without local finiteness | none |
| §2.1 Green function | star of rays, `x = a`; binary tree child | `c(a) R = 1·2 = 2`; from `x_{k,0}`: back-edge `2^(−k)`, rest of ray conductance `2^(−k)`, escape `1/2`, so return probability `1/2` and `G(a,a) = 2`; binary tree `3·1·(1/2) = 3/2` | both sides agree | none |
| §2.2 transience gives a flow | star of rays (transient); the star (recurrent, `G = ∞`); `K` finite | flow `2^(−k)` of energy `2`; star: hypothesis fails; finite `K`: outflows sum to `0 ≠ 1` | consistent | none |
| §3.2 (one clause added) | binary tree `λ = 3/2`; ray `λ = 1/2` | `∑ (3/4)^k = 3`; `∑ 2^(−n) = 1`; a locally finite tree network has finite support at each vertex, so finite weights; the Lean statement names only `walk`, `biasedNetwork`, `branchingNumber`, unchanged | target unchanged | none |
| `IsLocallyFiniteNetwork.summable` | elaborated | proved by `summable_of_hasFiniteSupport` | see C01 | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ElectricalNetworksAndRandomWalks §3.1 | yes, on main, "3.1 Escape probability" | yes: connected network on a finite type, `a ≠ z`, probability `1/(c(a) R(a ↔ z))`; used on `G_S^W`, a finite connected network with real conductances | the conductance to `z` is a convergent series, so `G_S^W` is a pinned finite network |
| 3.2 | BranchingNumberAndTreePercolation §2.3 | yes, on main, "2.3 Flows and the branching number" | yes: `br T` as the supremum of the `t` admitting a flow of positive strength with `θ(x) ≤ t^(−|x|)` | citation untouched by the change |

Downstream use: Nash-Williams at infinity for arbitrary cutsets (§1.4), 5 clauses: network with finite weights → §1.1 Conventions and `hN`; connected, infinite type → `hconn`, `[Infinite V]`; separating sets of pairs → `hcut` on `Set (Sym2 V)`; conductance of a set in `[0, ∞]` → `tsum` of `ENNReal.ofReal (N.edgeCond e)`, pinned `edgeCond`; `R(a ↔ ∞)` → `resistanceToInfty`, §1.1.

Overlap check: read BranchingNumberAndTreePercolation, ElectricalNetworksAndRandomWalks, PercolationOnGaltonWatsonTrees, CoverTimeBoundsByEffectiveResistance; nothing shared (each leaves infinite networks out; no roadmap on main cites this one; the other open pull request that touches this folder merges cleanly with this head).

Dependency check output: `depcheck: 164 roadmaps, 884 edges, 0 problem(s)` (no UPWARD, no CYCLE). Section check output: `sections: 0 finding(s) against 6aa40bfc4cd5 (CYCLE, UNRESOLVED and HELD block)`.

Filed text: none found.

- Source locators checked against the text: 14 in Lyons–Peres, all found where cited: (2.6) p. 26; Theorem 2.3 and Exercise 2.4, p. 27; (2.14) p. 37 (finite cutsets, locally finite network); (2.15) and the definition of flows, p. 38; Theorem 2.11 and Proposition 2.12, p. 39; (2.16) p. 40; Exercise 2.82, p. 67 (not locally finite, cutsets possibly infinite); Exercise 2.93, p. 68; Proposition 3.4, p. 81; Theorem 3.5 and Exercise 3.5, p. 82; Chapter 17, p. 559.
- Library declarations opened at the pin: 12 of Mathlib (among them `summable_of_hasFiniteSupport`, `tendsto_tsum_of_dominated_convergence` in `Mathlib/Analysis/Normed/Group/Tannery.lean`, `Finset.sq_sum_div_le_sum_sq_div`, `ENNReal.inv_iSup` in `Mathlib/Basic/ENNReal/Inv.lean`, `nonempty_sections_of_finite_inverse_system`) and 7 of Tau Ceti (`exists_mem_le_of_harmonicAt` with its reachability hypothesis, `effResistance_le_flowEnergy` with no connectivity hypothesis, `IsUnitFlow`, `voltage_nonneg`, `voltage_le_effResistance`, `sum_cond_mul_voltage_sub_eq_one`, `isLeast_dirichletEnergy`); each in the file the README names.
- Cross-roadmap citations resolved: 2 (table above), on main.
- The record: 3 layers at the merge base, 3 at the head, no heading removed or retitled, no Check removed; the supplier entries dropped (`sum_inv_le_effResistance`, three `SimpleGraph.Walk` lemmas) belonged to the former route of §1.4 only.
- Fingerprint changes: 17 units, 13 recorded as strengthened and 4 (Layer 3, §§3.1–3.3) as editorial; the editorial ones read at base and head: statements, hypotheses and Lean signatures identical, §3.2 gains one clause of commentary.
- Elaboration: `Suggested.lean` elaborates; the only warnings are the nine `sorry` declarations. One-tactic probe (`simp`) on the nine: none closes.
- Automatic checks: all passed on this head; nothing changes outside the folder except the pull request's own fingerprint record.
- Pull request text read against the head: no sentence contradicted (seven theorems restated, one clause in §3.2, no section added, removed or renumbered, one lemma added).

Source independence: changed passages only: 7 passages compared with 1 source (the Conventions on networks and on flows, the statement and the route of §1.4, the two routes of §1.5, step 1 of §2.1), none shared; largest share LyonsPeres, all of the locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–2 are the electrical criteria for transience of Nash-Williams (1959) and T. Lyons (1983), now in the generality of Lyons–Peres (2016), (2.6) and Exercise 2.82; Layer 3 is R. Lyons's (1990) theorem on the branching number; rests on the README's references and on the Lyons–Peres text read.

Scope: mainstream mathematics — probability; headline targets are (2.14) with Exercise 2.82, Theorem 2.11, Proposition 2.12 and Theorem 3.5 of Lyons–Peres, Cambridge University Press 2016 (series page and text read in the authors' corrected version); the change adds no section, target or source; no cited author is the pull request's author.

## Not verifiable

- The description's account of the Tau Ceti main branch (definitions with `finsum`, §§1.2–1.4 proved for locally finite networks): the pinned Tau Ceti has no declaration of the resistance to infinity, so it could not be checked at the pin.
- The "Prior formalization" survey: the outside repositories were not opened.
- R. Lyons (1990), T. Lyons (1983), Nash-Williams (1959): cited only as origins through Lyons–Peres; not read.

## Source issues

- none

## For the human reviewers

- Record: the folder's generated `STATUS.md` lists §§1.2 and 1.3 as done in the library for locally finite networks; this pull request records both as strengthened, so they reopen for the finite-weight statements.
- Licence: the README credits the first formalization of Thomson's bound of §1.5 to google-deepmind/formal-papers (PaperLib) and says its own definitions differ; the Lean was not compared with that repository (`TauCetiRoadmap/TransienceOfInfiniteNetworksAndTrees/README.md`, "Prior formalization").
- Scope: every locator is to one book (Lyons–Peres, authors' corrected version on an author's page, © Cambridge University Press); the three original papers are cited without being read.
