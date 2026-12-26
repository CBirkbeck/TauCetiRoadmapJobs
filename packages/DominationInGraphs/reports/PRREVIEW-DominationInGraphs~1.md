# Review of DominationInGraphs (pull request #4771 at 69fe91d)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it is about a citation, not the mathematics: the `*Needs:*` line of 3.3 cites two sections of ApproximationGuarantees in a form that is read as this roadmap's own 1.1 and 1.2. Every statement, Check and worked value was recomputed (all graphs on at most six vertices, and each named example) and the routes of 2.3 and 4.2 were read as proofs; none failed, and `Suggested.lean` elaborates with `sorry` as the only warning. There are four small corrections and one format note, none blocking. Two sources (Bickle; Haynes and Henning) could not be read, so the locators of 3.1 and 4.2 and the reported gap in Bickle's proof are unverified; one fact about prior Lean formalizations is left to the human reviewers.

## R01 (P2) — The `*Needs:*` line of 3.3 cites ApproximationGuarantees 1.1 and 1.2 without a section sign, so the second id reads as this roadmap's own 1.2

The project schedules work from the `*Needs:*` lines mechanically. The line of 3.3 (README line 280) reads "ApproximationGuarantees 1.1 (`IsFractionalCover`) and 1.2 (`gain`, `IsGreedy`, `IsGreedy.sum_cost_le_harmonic_mul`)": a bare roadmap name followed by a list of ids with no sign. This roadmap has sections 1.1 and 1.2 of its own, so the listed id is taken as an internal need (3.3 on "Complements of minimal dominating sets") and the supplier edge to the harmonic bound, the one input the route of 3.3 rests on, is lost at section level.

Both cited sections exist on main and state what is used (table under "Verified sound"); only the form is wrong. Write the line as `ApproximationGuarantees §§1.1 and 1.2 (`IsFractionalCover`, `gain`, `IsGreedy`, `IsGreedy.sum_cost_le_harmonic_mul`)`. The Dependencies line of Layer 3 would likewise be safer as `ApproximationGuarantees §§1.1–1.2`.

## C01 — Six sections state a theorem with no source locator

Sections 1.1, 1.2, 1.3, 2.1, 3.3 and 4.1 give a statement and a full route but no reference, so a reader cannot tell these classical results (Ore's characterization and `2γ ≤ n`, the description of independent dominating sets, the inclusion of minimal dominating sets among maximal irredundant ones, the greedy bound, `γ ≤ γₜ ≤ 2γ`) from statements of the roadmap's own making. A source already in the reference list covers part of this: Sun and Hou, §1.1, state both inclusions "maximal stable ⊆ minimal dominating ⊆ maximal irredundant" (1.3 one direction, 2.1) just before Proposition 1.3. For 3.3 the locator of the supplier (Williamson and Shmoys, Theorem 1.12, as ApproximationGuarantees §1.2 gives it) would do. Add a locator to each, from a text you have open.

## C02 — Layers 3 and 4 use `domNum` and `IsDominating` but do not list where they are defined

The `*Needs:*` lines of 3.1, 3.2, 3.3 and 4.1 name Mathlib (and the supplier) only, and the Dependencies paragraph of Layer 3 reads "Mathlib; ApproximationGuarantees §1.1–1.2", while every one of these statements is about `domNum`, which `Suggested.lean` introduces under 1.2 (and `IsDominating` under 1.1); 4.1 also uses the route fact that a smallest dominating finset exists. Layer 4's Dependencies does say "Layer 1". The README defines these objects only in Conventions, so no section owns them. Either say in 1.1 and 1.2 that they define `closedNbhd`, `IsDominating`, `IsPrivateNeighbor`, `IsIrredundant` and `domNum`, and add 1.1 and 1.2 to the needs of 3.1–3.3 and 4.1 and "Layer 1" to the Dependencies of Layer 3; or say in each line that only the definitions of Conventions are used.

## C03 — In the Check of 1.2, `P₃` does not show that the bound is not sharp

Line 90 says that `P₃` and `C₆` (`γ = 1` and `2`) show `γ ≤ n / 2` is not sharp in general. For `P₃`, `n = 3` and `γ = 1 = ⌊3/2⌋`: the integer bound `2γ ≤ n` cannot be improved on three vertices, so `P₃` is an extremal example for odd `n`, not a witness of slack. `C₆` (`2 · 2 < 6`) is a correct witness. Drop `P₃` from the sentence, or say "equality `2γ = n` fails for `P₃` (odd `n`) and for `C₆`".

## C04 — `metadata.toml` lacks `core = true`

The file holds `topic = "math.CO"` only. A roadmap in combinatorics is core, and workers that choose a roadmap for themselves pass over one without the key. Add the line `core = true` after the topic.

## N01 — "the condition of 1.2" in the route of 3.3 means the supplier's section

In line 273 "with unit costs the condition of 1.2 then holds" refers to ApproximationGuarantees §1.2, but reads as this roadmap's 1.2. Write "the greedy condition of ApproximationGuarantees §1.2".

## Verified sound

Brute force: every statement of `Suggested.lean` evaluated on all 33,868 labelled graphs with 0 to 6 vertices (parameters computed from the definitions as written, junk value `0` for `γₜ` with an isolated vertex); 3.3 with the fractional dominating function `x = 1/(δ+1)`. No failure.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `Minimal ↔ dominating ∧ irredundant` | all sets of all graphs n ≤ 6; `K₁,₃` leaves; `C₅` `{0,2}`; `V` empty | both sides equal on every set; leaves: each own private nbr; `C₅`: PN(0)={0,4}, PN(2)={2,3} | holds | none |
| 1.2 complement dominates; `2γ ≤ n` | all isolate-free graphs n ≤ 6; `K₁`; `K₂`; `P₃`; `C₆`; n = 0 | `K₁`: γ=1, 2>1 (hyp. needed); `K₂`: 2=2; `P₃`: 2≤3; `C₆`: 4≤6; empty: 0≤0 | holds | C03 |
| 1.3 indep ∧ dominating ↔ maximal indep | all sets, n ≤ 6 | equal on every set | holds | none |
| 2.1 minimal dominating ⇒ maximal irredundant | all sets, n ≤ 6 | no counterexample | holds | none |
| 2.2 chain | n ≤ 6; `P₃`; double star; `C₆`; empty | `P₃` 1,1,1,2,2,2; double star 2,2,3,4,4,4; `C₆` 2,2,2,3,3,3; empty all 0 | holds; Checks true | none |
| 2.2 Check, open private neighbours | `K₁,₃` | largest set under the open variant: 1; Γ = 3 | Check true | none |
| 2.3 claw-free ⇒ `i = γ` | all graphs n ≤ 6 without induced `K₁,₃`; double star | double star has a claw, i=3 > γ=2; `C₆` claw-free, 2=2; `starGraph 0` on `Fin 4`: `Adj 0 1`, not `Adj 1 2` | holds | none |
| 3.1 `γ(G)+γ(Gᶜ) ≤ n+1` | n ≤ 6 incl. n = 0, 1; `Kₙ`; `C₅`; `K₁,₃` | `K₄`: 1+4=5; `C₅`: 2+2≤6; `K₁,₃`: 1+2≤5; empty: 0≤1 | holds | none |
| 3.2 alteration bound | n ≤ 6 incl. δ = 0 and n = 0; `C₅`; `K₁,₃` | edgeless: n = n; `C₅`: 2 ≤ 3.4977; `K₁,₃`: 1 ≤ 3.3863; n=0: 0 ≤ 0 | holds | none |
| 3.3 harmonic bound | n ≤ 6 with `x = 1/(δ+1)`; edgeless `x=1`; `C₅` `x=1/3`; `K₁,₃` | edgeless: n = H₁·n; `C₅`: 2 ≤ 55/18; `K₁,₃`: 1 ≤ 25/12 | holds | R01, N01 |
| 3.3 instantiation of the supplier | `S v = insert v (neighborFinset v)`, `c = 1` | `e ∈ S i ⇔ i = e ∨ Adj i e`: the hypothesis on `x` is the supplier's fractional-cover condition; card ≤ Δ+1; cost of list = its length | fits | none |
| 4.1 `γ ≤ γₜ ≤ 2γ` | isolate-free n ≤ 6; `K₁`; `K₂`; empty | `K₁`: γₜ=0 < γ=1 (hyp. needed); `K₂`: 1 ≤ 2 ≤ 2; empty: 0,0 | holds | C02 |
| 4.2 `3γₜ ≤ 2n` | connected n = 3..6; `P₃`; `C₆`; `2K₂`; `K₂`; `P₄` | `P₃`: 6=6; `C₆`: 12=12; `2K₂`: 12>8; `K₂`: 6>4; `P₄`: 6≤8 | holds; route read step by step, five cases complete, star case needed for all-leaf neighbours | none |
| Conventions: empty families | `totalDomNum` with isolated vertex; `V` empty | `K₁`, `E₄`: 0; empty type: ∅ is total dominating, 0 | as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | ApproximationGuarantees 1.1 | yes, on main (README §1.1; `IsFractionalCover` in its `Suggested.lean`) | yes: `x ≥ 0` and covering sums ≥ 1 for every element of the system | form of the citation: R01 |
| 3.3 | ApproximationGuarantees 1.2 | yes, on main (README §1.2; `gain`, `IsGreedy`, `IsGreedy.sum_cost_le_harmonic_mul`) | yes: `c ≥ 0`, `(S j).card ≤ d`, greedy list, fractional cover ⇒ cost ≤ `harmonic d * ∑ c j * x j`; completeness of the list not needed | form of the citation: R01 |

- Source locators checked against the text: 3 of 5 (Sun–Hou §1.1 and Proposition 1.3, SunHou lines 111–137: `IR` over maximal irredundant sets, as the README says; Davila–Krop Theorem 1, DavilaKrop line 100; Zhao Theorem 3.1.1 with `δ > 1` and its proof, Zhao lines 955–976).
- Library declarations opened at the pin: 33 Mathlib names by `#check` (all exist; `starGraph r = fromRel (· = r)`, `IsIndContained G H = Nonempty (G ↪g H)`); pinned Tau Ceti and Mathlib searched for dominating sets, domination numbers, irredundance, `IsGreedy`, `IsFractionalCover`: none.
- Cross-roadmap citations resolved: 2 (table above); GraphColouring §§1.2–1.3 own `n ≤ χ α` and the Nordhaus–Gaddum inequalities, as the Scope says.
- Elaboration: `Suggested.lean` elaborates, 12 `sorry` warnings and nothing else; one-tactic probe (`rfl`, `simp`, `simp` with the definitions) closes none of the 12; `#check` of the three statements with instance binders agrees with the README.
- Dependency check: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`. Headline theorems (chain, claw-free equality, sum bound, alteration bound, harmonic bound, `3γₜ ≤ 2n`, private-neighbour characterization): all stated; none declared not statable.
- Downstream use: domination chain, 6 clauses: `irNum`, `domNum`, `indepDomNum`, `upperDomNum`, `upperIrNum` → definitions of `Suggested.lean` with real bodies; `α` → Mathlib `SimpleGraph.indepNum`. Downstream use: 2.3, 3 clauses: claw-freeness → Mathlib `IsIndContained`, `starGraph`; `i`, `γ` → own definitions. Downstream use: 4.2, 3 clauses: connected → Mathlib `SimpleGraph.Connected`; `n ≥ 3` → `Fintype.card`; `γₜ` → `totalDomNum`. The README names no consumer.
- Overlap check: read GraphColouring, SpectralGraphBounds, PerfectAndChordalGraphs (main) and FractionalCoversAndJoinSizeBounds (open); nothing shared. No other roadmap, on main or open, states a dominating set or a domination number.
- Filed text: none found.

Source independence: 6 passages compared with 3 sources (Sun–Hou, Davila–Krop, Zhao), none shared; each of the five sources carries one locator, so none has a larger share; contents compared with Zhao (chapter 3) and Sun–Hou (§1): independent. Bickle and Haynes–Henning could not be read.

Research link: the chain and its parameters are the setting of Sun and Hou (2023, Ramsey-type characterizations along the domination chain); Allan–Laskar is the input of Davila and Krop (2017) for a Vizing-type inequality on claw-free graphs; both from the texts read. The README states no motivation.

Scope: mainstream mathematics — graph theory. 4.2: Bickle, Discuss. Math. Graph Theory 33 (2013) 457–459 (publisher's page read). 2.2, 2.3: Haynes–Hedetniemi–Slater (Marcel Dekker, 1998) and Allan–Laskar (Discrete Math. 23, 1978), as cited in the preprints read. 3.2: Zhao's notes, after Alon–Spencer (Wiley). 3.1: Opuscula Math. 42 (2022), DOI resolved only. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Bickle, Theorem 1 and its proof (4.2), and the README's statement that the printed proof misses the case of `P₃`: the sources service refused the journal's host; only the abstract on the publisher's page was read (it states the `2n/3` bound for connected graphs on at least three vertices).
- Haynes and Henning, Theorem 2.2 a) and its hypothesis `n ≥ 2` (3.1): the sources service refused the journal's host; the text was not read.
- The section check: not available in this checkout; not run.
- The description's statement that the harmonic bound is proved in Tau Ceti after the pin: outside the pinned library.

## Source issues

- none

## For the human reviewers

- Reuse: the README (Scope, "Prior formalization") says most targets are proved in google-deepmind/formal-papers (PaperLib, Apache-2.0). Read there: `Domination/Irredundance.lean` has a theorem also named `domination_chain`, with other parameter names and an extra Grundy term; the other names differ.
- Not tested: Bickle (4.2) and Haynes–Henning (3.1) could not be read; wording and locators of those two sections were not compared with their sources.
