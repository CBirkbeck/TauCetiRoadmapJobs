# Review of TransienceOfInfiniteNetworksAndTrees (pull request #6616 at e1eed94)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the Summary of the README states Dirichlet's principle at infinity as a minimum over finitely supported potentials, and that minimum is never attained (§1.3 and the Lean statement correctly say infimum). Every stated theorem, Check and worked example I recomputed is correct, the Lean file elaborates with `sorry` as its only warning, and the supplier citations resolve. There are four small corrections (two source pointers, one library file pointer, one ownership sentence) and no format notes; two points are left to the human reviewers.

## R01 (P2) — The Summary says `1/R(a ↔ ∞)` is the least energy of a finitely supported potential; the infimum is never attained

A reader of the overview takes away a minimum principle that is false, and the overview is meant to state only what the layers state. In the first headline bullet of the Summary (README lines 11–12) the text reads "`1/R(a ↔ ∞)` is the least energy of a finitely supported potential equal to `1` at `a`". Under the hypotheses of §1.3 (connected, locally finite, infinite type) no finitely supported `f` with `f(a) = 1` has energy `1/R(a ↔ ∞)`: by the route of §1.2, a potential supported in a finite `S ∋ a` has energy at least `1/R_S`, and the README's own half-line Check gives `R_S = 2 − 2^(1−n) < 2 = R(0 ↔ ∞)` for `S = {0, …, n − 1}` and energies `1/2 + 2^(−n) > 1/2` in §1.3. In the recurrent case the value `0` would need a constant potential, which is not finitely supported on an infinite type. §1.3, the docstring of `inv_resistanceToInfty` and the Lean statement (`⨅`) all say infimum.

The smallest change: in that bullet, replace "is the least energy of a finitely supported potential" by "is the infimum of the energies of the finitely supported potentials".

## C01 — The locator of §1.3 points at a page of Lyons–Peres that does not contain Dirichlet's principle at infinity

§1.3 (README line 138) cites "Lyons–Peres §2.5, p. 38, where the infimum defines the effective conductance to infinity". Page 38 of the cited corrected version holds the first part of Pólya's theorem, the spaces `ℓ²(V)` and `ℓ²(E, r)`, (2.15), Exercise 2.14 and the definition of a flow on an infinite graph; the book defines the effective conductance to infinity as the limit along an exhaustion (§2.2, p. 27), not as an infimum. The identity of §1.3 is Exercise 2.93, p. 68, of that version (for a finite set `A` in place of `a`). Since the route proves the statement in full, nothing rests on the citation; the text that would be right is "(Lyons–Peres Exercise 2.93, p. 68; proved in the route)", and the same exercise number in the References entry.

## C02 — "biased walks on Galton–Watson trees (Lyons–Peres §16.1)" points at the wrong chapter

In "Not treated here" (README line 498) the pointer is to §16.1, which in the cited version is "Definitions" of Chapter 16, *Capacity and Stochastic Processes* (p. 539). Random walks on Galton–Watson trees are Chapter 17 (p. 561). Cite Chapter 17.

## C03 — `harmonicAt_voltage` is listed under the wrong Tau Ceti file

The supplier contracts (README, "From Tau Ceti", the bullet on harmonic functions) place `TauCeti.ElectricalNetwork.harmonicAt_voltage` in `TauCeti/Combinatorics/ElectricalNetwork/Harmonic.lean`. At the pin it is in `TauCeti/Combinatorics/ElectricalNetwork/EffectiveResistance.lean`; only `exists_mem_le_of_harmonicAt` of that bullet is in `Harmonic.lean`. Move the name to the bullet of `EffectiveResistance.lean`.

## C04 — Thomson's bound at infinity is said to be "not owned here", which leaves it with no owner in the project

Scope (README line 474) says the bound of §1.5 "is not owned here: it is PaperLib's bound", and the overview and §1.5 say it "is not one of this roadmap's new targets". PaperLib is neither a roadmap nor a pinned library, the statement here is on other carriers (the pinned networks, the wired resistances, no finiteness of the energy), §1.5 gives its route, §§2.2, 3.2 and the worked example use it, and `Suggested.lean` states it with `sorry`. An implementer cannot tell from these sentences whether proving it is part of this roadmap. It is: say that §1.5 owns the statement on the pinned networks, and keep the credit ("first formalized, on its own networks, in PaperLib").

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 wired resistance, `resistanceToInfty` | half-line `c(k,k+1)=2^k`, `S={0..n−1}`; two-vertex network | `∑_{k<n}2^(−k)=2−2^(1−n)`, sup `2`; `{a}`→1, `{a,b}`→0 (pinned `effResistance_eq_zero_of_not_connected`), sup 1 | agrees with Checks | none |
| 1.2 exhaustion | ℤ `[−n,n]`, `[−n,2n]`; half-line `S={0,1,3}`; two-vertex control | `(n+1)/2`; `1/(1/(n+1)+1/(2n+1))`; `1+1/2=3/2`; sequence `1,0,0` | true; `Infinite` needed | none |
| 1.3 Dirichlet at infinity | ℤ tent; half-line `f=2^(−k)` cut at `n` | `2n·(1/n)²=2/n`; `(1/4)(2−2^(2−n))+2^(1−n)=1/2+2^(−n)`; inf `1/2=1/R`, not attained | Lean (`⨅`) true; Summary wording false | R01, C01 |
| 1.4 Nash-Williams criterion | half-line single edges; ℤ pairs; repeated cut; empty index | `∑2^(−k)=2=R`; each `2`, sum `∞`; `3>2` without disjointness; `0≤R` | true; route's reduction to wired network checked (endpoint outside `S` forces `y∈K_k⊆S`) | none |
| 1.5 Thomson at infinity | finite type; ℤ flow `1/2` each way; disconnected wired network | no unit flow (outflows sum to 0); energy `∑2·(1/4)=∞`; `R_S=0≤E(θ)`; pinned bound has no connectivity hypothesis | true | C04 |
| 1.5 current | half-line; binary tree halving flow; `3/4,1/4` flow | `i≡1`, `E=2`, `v(k)=2^(1−k)`; `∑2^n4^(−n)=1`; `(9/16+1/16)·2=5/4>1` | true; uniqueness by (2.16) | none |
| 2.1 Green function | binary tree `x=a`, `x` a child; level count; wired `S` depth `<n`; ℤ; loop at `a` | `G(a,a)=2`, return `1/2`; `3·1·(1/2)=3/2`; level 1 visits `1/(1−2/3)=3`; `(1/2)/(1−2^(−n))` both sides; `∞=∞`; loop counted in `c(a)` on both sides | true | none |
| 2.2 transience gives a flow | finite connected network; isolated `a`; `a` with only a loop | recurrent, hypothesis fails, no unit flow; `walkPMF=pure a`, recurrent; stays at `a`, recurrent | true; `IsTransient` is `¬IsRecurrent` at the pin | none |
| 3.1 energy bound (proved) | binary tree `θ=2^(−|x|)`, `w_n=2^(−n)`, `w_0=0`; finite tree; `c(x)=0` | `1 ≤ 1·1`; both sides `0`; `θ=0`, term `0/0=0` in `ℝ≥0∞` | true, elaborates without `sorry` | none |
| 3.2 transience below `br T` | binary tree `λ=3/2`; ray `λ=1/2`; `λ=0`; `br T=∞` | `∑(3/4)^k→3`; `∑2^(−n)=1`; conductances `0⁻¹=0`, walk stays (hence `0<λ`); `λ'` real exists | true; `c(e)=λ^(−|e|)` matches the source's `|e|≥1` | none |
| 3.3 recurrence above `br T` | binary tree `λ=3`; one-vertex tree; finite tree; comb `λ=6/5` | `∑(3/2)^k→∞`; walk stays; finite irreducible chain; `6/5>br=1` | true; finite-cutset step uses supplier §1.2 | none |
| worked example `λ=br T` | binary tree `λ=2`; tree with 4 children at square depths | level conductance `2^n·2^(−n)=1`, sum `∞`; `|T_1|=4,|T_2|=8,|T_4|=64=2^(n+⌊√n⌋)`; `∑(2k+1)2^(−k)=5` | true | none |
| biased network definition | edge into depth `n`; non-adjacent pair; `lam=0` | `(λ^max(|x|,|y|))⁻¹=λ^(−n)`; `0`; `0` | intended object | none |
| copied tree definitions | five definitions against the supplier's file | bodies identical token for token | verbatim, other namespace | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ElectricalNetworksAndRandomWalks §3.1 | yes, on main (`escapeProb_eq`) | yes: connected finite network, `a ≠ z`, value `1/(c(a) R(a ↔ z))`, loop counted in `c(a)` | used on the wired network, which the route shows connected |
| 3.1 | BranchingNumberAndTreePercolation §§1.1, 1.2, 1.3, 2.1 | yes, at the open head | yes: the five definitions | open new roadmap, named in the description |
| 3.2 | BranchingNumberAndTreePercolation §2.3 | yes (`branchingNumber_eq_sSup_flow`) | yes: supremum over real `t` with a flow of positive strength below `t^(−|x|)` | |
| 3.3 | BranchingNumberAndTreePercolation §§1.2, 2.1 | yes (`IsCutset.exists_level`, proved there) | yes: every cutset cuts off a level | |
| 3.3 Check | BranchingNumberAndTreePercolation §2.6 | yes (`branchingNumber_comb`) | yes: `br = 1`, `gr = √2` | |
| worked example | BranchingNumberAndTreePercolation §2.4 | yes (`branchingNumber_eq_lowerGrowth`) | yes: `br = gr` for spherically symmetric trees | |

Downstream use: Lyons's theorem (§§3.2–3.3; taken from the Summary and the title), 6 clauses: locally finite tree → Tau Ceti `TauCeti.LocallyFiniteTree`; `br T` → §3.1 copy of BranchingNumberAndTreePercolation §2.1; `RW_λ` → §3.2 `biasedNetwork`; its walk → §1.1 `walk`; transient/recurrent at the root → Tau Ceti `Kernel.IsTransient`, `Kernel.IsRecurrent`; `0 < λ`, `λ < br T`, `br T < λ` → hypotheses of the two Lean statements.
Downstream use: the Green function identity (§2.1; Summary), 5 clauses: connected locally finite network on an infinite countable type → Tau Ceti `ElectricalNetwork`, its `graph`, §1.1; `G(a, x)` → powers of the kernel `walk N`; `c(x)` → §1.1 `vertexWeight`; `R(a ↔ ∞)` → §1.1 `resistanceToInfty`; `P_x(τ_a < ∞)` → Tau Ceti `markovChainLaw` with Mathlib `hittingAfter` from time 0. Both statements are in `Suggested.lean` and elaborate.

Overlap check: read BranchingNumberAndTreePercolation, ElectricalNetworksAndRandomWalks, PercolationOnGaltonWatsonTrees (also the scope sentences quoted from CoverTimeBoundsByEffectiveResistance, UniformSpanningTreesAndTransferCurrents, BienaymeGaltonWatsonTrees); nothing shared: the tree definitions are owned by BranchingNumberAndTreePercolation and copied with a citation, the finite escape probability by ElectricalNetworksAndRandomWalks §3.1, and each of them excludes infinite networks and the walk `RW_λ`.

Dependency check output: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)` (no UPWARD, no CYCLE).

- Source locators checked against the text: 14 (Lyons–Peres (2.6), Theorem 2.3, Exercise 2.4, (2.13), (2.14), Theorem 2.11, Proposition 2.12, (2.16), (2.17), Exercise 2.82, Proposition 3.4, Theorem 3.5, Exercise 3.5, §§2.4/2.6 titles); 12 right, 2 wrong (C01, C02).
- Library declarations opened at the pin: 21 Tau Ceti (`ElectricalNetwork/Basic.lean`, `EffectiveResistance.lean`, `Harmonic.lean`, `Energy.lean`, `Flow.lean`, `NashWilliams.lean`, `Probability/Kernel/PMF.lean`, `Probability/MarkovChain/Recurrence.lean`, `Visits.lean`, `Probability/Process/MarkovChain.lean`, `Combinatorics/Tree/LocallyFinite.lean`) and 11 Mathlib; all exist with the stated hypotheses; one file pointer wrong (C03).
- Cross-roadmap citations resolved: 6 rows above, all found; five quoted scope sentences found in the roadmaps they are quoted from.
- Duplication by object: no resistance to infinity, wired network, infinite-network walk, branching number or biased tree walk in the pinned Tau Ceti or Mathlib; Tau Ceti's `ElectricalNetwork.walk` needs `Fintype`.
- Elaboration: `Suggested.lean` elaborates; the only warnings are the nine `sorry` declarations; no `set_option`, no sorry'd data. Elaborated types of all 29 declarations compared with the README statements; no binder lost, nothing changed.
- One-tactic probe on a scratch copy (`simp`, `rfl`, `simp_all`, `exact le_rfl`): none of the nine closes.
- Automatic checks: all passed on this head; no change outside the folder.
- Pull request text read against the head: no sentence contradicted (nine `sorry`, one proved theorem, the dependency on BranchingNumberAndTreePercolation named).

Source independence: 12 passages compared with 1 source, none shared beyond formulas and standard names; largest share LyonsPeres, 22 of 22 locators; contents compared with LyonsPeres (§2.2, §2.5, §3.2): independent (Layer 1 and Layer 2 each draw on both §2.2 and §2.5, the Green function precedes T. Lyons's criterion, and the layer split electrical / probabilistic / trees is not the book's). The three other references (R. Lyons 1990, T. Lyons 1983, Nash-Williams 1959) carry no locator and were not read.

Research link: Layers 1–2 are the electrical criteria for transience of Nash-Williams (1959) and T. Lyons (1983), Layer 3 is R. Lyons's (1990) theorem that the branching number is critical for the biased walk, as presented in Lyons–Peres (2016), §§2.2, 2.5, 3.2; rests on the README's references and on the Lyons–Peres text read.

## Not verifiable

- The "Prior formalization" survey (PaperLib, formal-papers-2022 and -2026, atlas-lean, Lattice-Probability, lean-formalizations, with commits and declaration names): outside repositories were not opened in this review.
- R. Lyons (1990), T. Lyons (1983), Nash-Williams (1959): cited only as origins through Lyons–Peres; not read (no locator depends on them).
- The page and exercise numbers were checked in the authors' corrected version (dated 19 August 2026) that the README cites, not in the 2016 printing.

## Source issues

- none

## For the human reviewers

- Licence: the README credits Thomson's bound of §1.5 to google-deepmind/formal-papers (PaperLib `Infinite.lean`) and says its own definitions differ; the Lean was not compared with that repository here (`TauCetiRoadmap/TransienceOfInfiniteNetworksAndTrees/README.md`, "Prior formalization").
- Scope: every locator is to one book (Lyons–Peres, authors' corrected version on an author's page, © Cambridge University Press); the three original papers are cited without being read.
