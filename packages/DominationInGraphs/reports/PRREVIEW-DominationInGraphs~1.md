# Review of DominationInGraphs (pull request #4771 at 69fe91d)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed on its degenerate cases (empty vertex type, one vertex, `K₂`, `P₃`, `K₁,₃`, `C₅`, `C₆`, the double star) and every written-out route was read as a proof, including the claw-free exchange argument and the patched `2n/3` argument for total domination; all hold as stated, and the Lean signatures agree with the README. There are two small corrections and four format notes, none blocking. Two of the five cited texts (Bickle; Haynes and Henning) could not be read through the sources service, so their locators and the README's remark about a missing case in Bickle's proof are unverified and are left to the human reviewers, together with the prior Lean formalisations the README credits.

## C01 — `Fintype.sum_pow_mul_eq_add_pow` is not in the file the supplier contracts name

A reader who opens `Mathlib/Algebra/BigOperators/Fin.lean` (supplier contracts, line 460) finds only the `Fin n` form `Fin.sum_pow_mul_eq_add_pow`. At the pin the declaration used by the route of 3.2, with the statement the README quotes, is `Fintype.sum_pow_mul_eq_add_pow` in `Mathlib/Algebra/BigOperators/Ring/Finset.lean`. Replace the file name.

## C02 — The reason given for "IR over maximal irredundant sets is the same number" does not give it

In the route of 2.2 (lines 162–163) the parenthesis says the two definitions of `IR` agree "since a subset of an irredundant set is irredundant". That fact is true but is not what makes the two suprema equal: heredity passes irredundance down, while the comparison needs an irredundant set of largest size to be a maximal one, which holds because a strict superset would be larger. Write "since an irredundant finset of largest size is a maximal irredundant set" (the same remark covers `α`, which Sun and Hou also take over maximal independent sets).

## N01 — `*Needs:*` lines of 3.1, 3.2, 3.3 and 4.1 omit the Layer 1 items their statements use

Each is a statement about `domNum` (1.2) and dominating sets (1.1), and 4.1's route uses a smallest dominating finset; only Mathlib (and ApproximationGuarantees) is listed, and the Dependencies line of Layer 3 names no Layer 1. Adding "1.1, 1.2 (the definitions)" as 4.2 already does for 4.1 would make the build order explicit.

## N02 — 1.1, 1.2, 1.3, 2.1 and 4.1 carry no locator

They are proved in full in the README, so nothing is unsupported, but a reader cannot place them in the literature. Sun and Hou §1.1, already cited, states 2.1 and that maximal independent sets are minimal dominating; a standard textbook locator for the private-neighbour characterisation and for `γ ≤ n/2` would complete the set.

## N03 — The README names no consumer

There is no sentence saying which later roadmap or published result uses these parameters and bounds. One line (for example the Ramsey-type and Vizing-type results of the two arXiv sources, which use the chain and the claw-free equality) would tell a reader what the roadmap is for.

## N04 — "We found no Lean statement of 4.2" is said twice and is dated narrative

The prior-formalization paragraph of Scope (lines 417 and 430) reports the outcome of a search at a moment in time. A timeless form is "3.1 and 4.2 are not among the results credited above", once.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 minimal dominating ⇔ dominating and irredundant | `V = ∅`; `K₁,₃` leaves; `C₅`, `{0,2}` | `∅`: both sides true. Leaves: each leaf its own private neighbour, centre shared; minimal. `C₅`: privates of 0 are {0,4}, of 2 are {2,3}; 1 shared | holds; route valid for infinite `V` | none |
| 1.2 complement dominates; `2γ ≤ n` | one vertex (control); `n = 0`; `K₂`; `P₃`; `C₆` | one vertex: `2·1 > 1`, hypothesis fails. `n=0`: `0 ≤ 0`. `K₂`: `2 ≤ 2`. `P₃`: `2 ≤ 3`. `C₆`: `4 ≤ 6` | holds | none |
| 1.3 independent dominating ⇔ maximal independent | `V = ∅`; `C₅` `{0,2}`; `K₂` `{v}` | `∅`: `∅` is both. `{0,2}`: dominates 1,3,4 and no independent superset. `{v}`: both | holds both directions | none |
| 2.1 minimal dominating ⇒ maximal irredundant | `P₃` centre; `P₃` leaves | `{c}`: adding a leaf leaves it with `N[leaf] ⊆ N[c]`, so maximal. Leaves: adding `c` kills `c`'s privates | holds; converse not claimed | none |
| 2.2 chain `ir ≤ γ ≤ i ≤ α ≤ Γ ≤ IR` | `n = 0`; `P₃`; double star; `C₆` | `0`: all 0. `P₃`: 1,1,1,2,2,2. Double star: 2,2,3,4,4,4 (no irredundant 5-set: each 5-set has a vertex with covered closed neighbourhood). `C₆`: 2,2,2,3,3,3 (all three 4-set types fail) | holds; Checks true | C02 on the route's parenthesis |
| 2.3 claw-free ⇒ `i = γ` | `C₆`; double star (control); `n = 0`; `starGraph (0 : Fin 4)` | `C₆`: 2 = 2. Double star: claw `a; a₁,a₂,b`, `3 ≠ 2`. `n=0`: 0 = 0. `starGraph_adj`: `x ≠ y ∧ (x = 0 ∨ y = 0)`, so it is `K₁,₃` | holds; exchange route checked step by step (P a clique, `D'` dominates, one edge fewer) | none |
| 3.1 `γ(G) + γ(Gᶜ) ≤ n + 1` | `n = 0`; `Kₙ`; `C₅`; `K₁,₃` | `0+0 ≤ 1`. `Kₙ`: `1 + n = n + 1`. `C₅`: `2+2 ≤ 6`. `K₁,₃`: `1+2 ≤ 5`. Route: `γ ≤ n−Δ`, `γ(Gᶜ) ≤ δ+1` | holds for every `n` | none |
| 3.2 `γ ≤ n(1+log(δ+1))/(δ+1)` | `n = 0`; edgeless; `C₅`; `K₁,₃`; `δ = 0` in the route | `0 ≤ 0·1/1`. Edgeless: `n ≤ n`. `C₅`: `2 ≤ 5·2.0986/3 = 3.498`. `K₁,₃`: `1 ≤ 2·1.693 = 3.386`. `p = 0`: weight on `X = ∅` only, bound `n` | holds; Lean parses as `(n·(1+log))/(δ+1)` | none |
| 3.3 `γ ≤ H_{Δ+1} ∑ x` | `n = 0`; edgeless, `x = 1`; `C₅`, `x = 1/3`; `K₁,₃`, `x = 1` at centre | `0 ≤ 1·0`. `n ≤ 1·n`. `2 ≤ (11/6)(5/3) = 55/18`. `1 ≤ 25/12`. `e ∈ S i ⇔ i = e ∨ Adj i e` matches the Lean filter and the supplier's `IsFractionalCover` | holds; unit-cost greedy condition is `gain j ≤ gain j₀` | none |
| 4.1 `γ ≤ γₜ ≤ 2γ` | one vertex (control); `n = 0`; `K₂`; `P₄` | one vertex: `γₜ = 0 < 1 = γ`. `n=0`: 0,0,0. `K₂`: `1 ≤ 2 ≤ 2`. `P₄`: `2 ≤ 2 ≤ 4` | holds; empty family ⇔ isolated vertex confirmed (`∅` is total dominating on `V = ∅`) | none |
| 4.2 `3γₜ ≤ 2n`, connected, `n ≥ 3` | `P₃`; `C₆`; `2K₂` and `K₂` (controls); stars in the route | `P₃`: `6 = 6`. `C₆`: `12 = 12`. `2K₂`: `12 > 8`. `K₂`: `6 > 4`. Star with leaf root: classes 1, 1, `n−2`; class of the centre admissible only for `n = 3` | holds; all five cases of the route checked, last case reduces to a star | none |
| Conventions: junk values | `minDegree`, `maxDegree` on `V = ∅`; `⨅` over empty subtype | both 0; `⨅ = 0` in `ℕ`, only for `totalDomNum` with an isolated vertex | as README says | none |
| Supplier contract: `Fintype.sum_pow_mul_eq_add_pow` | opened at the pin | in `Algebra/BigOperators/Ring/Finset.lean`; `Fin.lean` has the `Fin n` form | file name wrong | C01 |

- Source locators checked against the text: 3 of 5 sources, 4 locators (sunhou line 111 §1.1, lines 123–130 definitions, line 136 Proposition 1.3; davilakrop line 100 Theorem 1; zhao lines 955–959 Theorem 3.1.1 with `δ > 1`, line 13 the date).
- Library declarations opened at the pin: 38 names of the supplier contracts resolved by `#check` in one probe elaboration; opened by file: `Clique.lean` (`IsMaximumIndepSet.isMaximalIndepSet`, `maximumIndepSet_card_eq_indepNum`, `maximumIndepSet_exists`, `indepNum`), `Star.lean` (`starGraph`, `starGraph_adj`), `Copy.lean` (`IsIndContained`), `Acyclic.lean` (three tree lemmas), `Finite.lean` (degree lemmas), `Ring/Finset.lean`.
- Cross-roadmap citations resolved: ApproximationGuarantees 1.1 and 1.2 on main (`IsFractionalCover`, `gain`, `IsGreedy`, `IsGreedy.sum_cost_le_harmonic_mul` in its `Suggested.lean`, statements as the contract quotes them); GraphColouring's `n ≤ χ α` and Nordhaus–Gaddum sum and product on main.
- Duplication: no domination, irredundance or total-domination notion in the pinned Mathlib or Tau Ceti; no other roadmap on main or open states one (search by object over all heads).
- Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning; 23 elaborated types compared with the README, none lost a binder. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded) on a probe copy closes none of the 12 theorems.
- Downstream use: domination chain (README Summary), 8 clauses: finite graph → Mathlib `SimpleGraph`, `Fintype`; `ir` → `irNum` 2.2; `γ` → `domNum` 1.2; `i` → `indepDomNum` 2.2; `α` → Mathlib `indepNum`; `Γ` → `upperDomNum` 2.2; `IR` → `upperIrNum` 2.2; irredundance → 1.1. Stated in Lean.
- Downstream use: Allan–Laskar (Summary), 3 clauses: no induced `K₁,₃` → Mathlib `starGraph`, `IsIndContained`; `i` → 2.2; `γ` → 1.2. Stated in Lean. Downstream use: `3γₜ ≤ 2n` (Summary), 3 clauses: connected → Mathlib `SimpleGraph.Connected`; `n ≥ 3` → `Fintype.card`; `γₜ` → `totalDomNum` 4.1. Stated in Lean.

Overlap check: read GraphColouring, SpectralGraphBounds, PerfectAndChordalGraphs, FractionalCoversAndJoinSizeBounds; nothing shared (GraphColouring owns the chromatic Nordhaus–Gaddum inequalities, ApproximationGuarantees owns fractional covers and the greedy bound, both cited as such).

Source independence: 8 passages compared with 3 sources, none shared; largest share sunhou, 2 of 7 locators; contents compared with sunhou: independent. The texts of Bickle and of Haynes and Henning could not be read.

Research link: Sun and Hou (2023) prove Ramsey-type results for the parameters of the domination chain of 2.2; Davila and Krop (2017) use the Allan–Laskar equality of 2.3 for a Vizing-type bound on claw-free graphs. Rests on the two arXiv sources read; the README states no link.

## Not verifiable

- Bickle, Theorem 1 and its proof (4.2): the journal's host is in no licence class of the sources service; the README's remark that the printed proof has no separate case for stars was not checked against the text. The statement of 4.2 and the README's own route were verified independently.
- Haynes and Henning, Theorem 2.2 a) and its `n ≥ 2` (3.1): the journal's host is in no licence class; the statement and route of 3.1 were verified independently.
- The prior formalisations named in Scope (PaperLib, rh-lab-public, atlas-lean, cslib-frontier) and their declaration names: outside repositories, not opened.

## Source issues

- none

## For the human reviewers

- Scope: every headline is a classical result (1962–1980) with a short proof written out in the README; the cited texts are two arXiv preprints, lecture notes and two journal notes, cited for statements. The README names no consumer.
- Licence: the README (Scope, lines 400–431) says google-deepmind/formal-papers (Apache-2.0) already proves most targets in Lean and has a `domination_chain`; I did not open that repository to compare names and statements.
- Not tested: wording and locators against Bickle (Discuss. Math. Graph Theory 33) and Haynes–Henning (Opuscula Math. 42); both are open-access journals whose hosts the sources service does not classify.
