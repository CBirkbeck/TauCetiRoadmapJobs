# Review of RegretMinimizationAndEquilibria (pull request #9529 at 518e5bb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 71 changed lines since `6553f03`. Accepted with no finding. Both statements of the added §1.6 hold as stated: I checked the induction on `K`, the rounding to histograms, every Check, and the use VerticalFluxReductionPartIII 4.16(a) makes of the section. The two Lean statements say what the README says and elaborate, and nothing in Mathlib, Tau Ceti or another roadmap already states them. There are four small corrections and one format note, none blocking: the roadmap's own lists and four older sentences do not yet record §1.6; the description names neither §1.6 nor its declarations; and older items that Tau Ceti now proves carry no `*In Tau Ceti:*` line. Nothing is left for a human to decide.

## C01 — Layer 1's Dependencies, the Tau Ceti contracts and the list of downstream consumers do not record §1.6

A reader who looks for what §1.6 rests on, or for who uses it, finds nothing in the places the README keeps for that. Line 334–336 of Layer 1's Dependencies stops at 1.5. The Tau Ceti list under Exact supplier contracts (lines 848–854) lacks `TauCeti.max_add_sq_sub_bounds`, which the *Needs:* line of §1.6 (line 325) cites. The Downstream consumers paragraph (lines 755–757) does not name VerticalFluxReductionPartIII, whose 4.16(a) applies §1.6 (its *Needs:* line 520) and whose contracts compare it with §1.5.

The rule for supplier additions allows all three as appended lines. One option, a sentence at the end of line 336: "1.6 uses Mathlib's `Nat.floor` and Tau Ceti's `TauCeti.max_add_sq_sub_bounds`." A last bullet of the Tau Ceti list: "`TauCeti.max_add_sq_sub_bounds` (`TauCeti/Algebra/Order/Ring/PosPart/Sq.lean`): in a linearly ordered commutative ring, `0 ≤ ((x + y)⁺)² − (x⁺)² − 2 x⁺ y ≤ y²`; the one-step inequality of 1.6." A line under line 757: "VerticalFluxReductionPartIII 4.16(a) applies 1.6 with histograms of tests as responses, and compares it with 1.5."

## C02 — Four older sentences no longer describe the roadmap once §1.6 is in it

- The Summary says "No roadmap uses the results here" (line 53).
- The Downstream consumers paragraph says "No roadmap on main consumes these targets" (line 755).
- The list after "This roadmap owns:" (lines 773–785) has no entry for approachability with pure responses.
- In Scope and ownership, line 804 says "Every statement here is about the mixed strategies and their expected payoffs".

§1.6 picks pure responses from an arbitrary set and bounds a realised sum, which contradicts line 804. The first two sentences were already false on `main`: ApproximateNashEquilibria (lines 159, 417), FairDivision (line 104), OnlineConvexOptimization (line 376) and PotentialGamesAndPriceOfAnarchy (line 328) cite this roadmap on *Needs:* lines. This pull request adds a consumer of its own on top of those. A supplier addition leaves old lines as they are, and Scope and ownership is not one of the lists it may append to. So these four sentences are for a separate revision of the roadmap after this pull request merges. That revision would list the consumers, add one ownership bullet for §1.6, and limit line 804 to every statement other than §1.6.

## C03 — The description names neither §1.6 nor the two declarations it appends to this roadmap's `Suggested.lean`

The sentence "Supplier additions: `TauCetiRoadmap/RegretMinimizationAndEquilibria` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)." is true. But a reviewer of this folder cannot tell from it what is added (one section, not several). Suggested text: "Supplier addition: `TauCetiRoadmap/RegretMinimizationAndEquilibria` gains §1.6, approaching the nonpositive orthant with pure responses, at the end of its Layer 1, with `pureResponse_approach` and `pureResponse_of_histogram` appended to its `Suggested.lean`; 4.16 of this roadmap cites it, and nothing else in that folder changes." If the lines of C01 are added, the last clause should name them too.

## C04 — Untouched text: README 1.2, 1.3 and 4.1: the pinned Tau Ceti proves these items, but none names the declarations

1.2's two Hedge bounds are `TauCeti.regret_hedge_le` and `TauCeti.regret_hedge_le_sqrt` (`TauCeti/GameTheory/Hedge.lean`). The second needs none of the hypotheses `n ≥ 2`, `Δ > 0`, `T ≥ 1`. 1.3's regret bounds are `TauCeti.regret_regretMatchingStrategy_regretMatchingRegret_le` and `TauCeti.regret_regretMatchingStrategy_regretMatchingRegret_le_of_ranges` (`TauCeti/GameTheory/Regret/Matching.lean`). Kuhn's theorem in sequence form (4.1) is `TauCeti.mem_sequenceFormPolytope_iff` (`TauCeti/GameTheory/SequenceForm.lean`). Yet the items carry no `*In Tau Ceti:*` line, and `Suggested.lean` still states `hedge_regret_le`, `hedge_regret_le_sqrt`, `regretMatching_regret_le`, `regretMatching_regret_le_of_ranges` and `mem_sequenceFormPolytope_iff` with `sorry`. A separate pull request would name these declarations in the items, keeping the statements.

## N01 — Untouched text: README 4.4, lines 713–715: the closing parenthesis says "proved here" twice.

## Previous findings

The previous report is of pull request #8020, another revision of this folder. Its C01 (the Summary and Downstream consumers sentences false on `main`) is not repaired and is carried in C02. Its C02 (another pull request's §2.3), N01 and N02 (both on §2.3) do not apply: this head has no §2.3. Its N03 is not repaired and is carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.6(i), `K = 0` | empty family `Fin 0 → C` | left `0`; right `0·n·R² = 0` | holds | none |
| 1.6(i) | `X = Fin 2`, `u a = (1,−1)`, `u b = (−1,1)`, `R = 1`; route plays a, b, a, … | `S_K` alternates `(1,−1)`, `(0,0)`; left `1, 0, 1` against right `2K = 2, 4, 6` | holds | none |
| 1.6(i) without its hypothesis | `C = {c}`, `u c = (1,1)`, `n = 2`, `K = 2` | hypothesis fails at `w = (1,1)` (value `2`); left `8` against right `4` | conclusion fails: hypothesis needed (Check 3 true) | none |
| one-step inequality (`TauCeti.max_add_sq_sub_bounds`) | `(a, y) = (−3,2), (−1,3), (2,−5), (2,1)` | left `0, 4, 0, 9`; right `(a⁺ + y)² = 4, 9, 9, 9` | holds; equality when `a, a+y ≥ 0` | none |
| 1.6(ii) route | `X = Fin 2`, `M = 4`, `w = (1,2)` | `μ = 4/3`, `μw = (4/3, 8/3)`, floors `(1,2)`, `h = (2,2)`; error `2/3` per coordinate; `μ⟨w,u c⟩ ≤ −2R + (4/3)R < 0` | holds | none |
| 1.6(ii) rounding Check | `X = Fin 2`, `M = 3`, `w = (1,1)` | `μw = (3/2,3/2)`, floors `(1,1)`, `h = (2,1)`, total `3`, error `1/2` | Check true | none |
| 1.6(ii) slack Check | `X = Fin 2`, `M = 1`, `R = 1`, payoffs `(0,1)`, `(1,0)` | each `h` of total 1 has value `0`; at `w = (1,1)` both give `1 > 0`; slack asks `≤ −2` | slack-free form false; Check true | none |
| 1.6(ii) at `M = 0` (without `hM`) | `h = 0` only | `0 ≤ −nR`, the bound on `u` and `C ≠ ∅` give `R = 0`, `u = 0`; conclusion holds | true without `hM`, as last Check says; kept for route | none |
| 1.6(ii) without `[Nonempty X]` | `X = ∅`, `C = ∅`, `M = 1` | no `h` of total 1, hypothesis vacuous; conclusion needs a response: none | false: hypothesis needed, and present in README and Lean | none |
| "halfspace strategy of 1.5 for the orthant" | `g = (3,−2)` | `π = (0,−2)`, `g − π = (3,0) = g⁺`; `⟨g⁺, r − π⟩ = ⟨g⁺, r⟩` | choice `w = S_K⁺` is 1.5's step | none |
| "neither is a special case of the other" | 1.5 with `ι = C` finite, `κ` a point | 1.5 bounds `Σ_t Σ_c p t c · u c` for mixed `p`, not a pure sum; 1.5 has arbitrary closed convex `S`, adversary | sentence true | none |
| use in VerticalFluxReductionPartIII 4.16(a) | `X` = tests, `C` = histograms, `M = EjN_19 ≥ 1`, response `c = h` | listing gives `Σ_j h j · u(h, j) ≤ −nR`; (i) bounds each test by the sum `≤ K n R²` | hypotheses cover the use | none |
| line 804, "every statement … mixed strategies" | §1.6 | pure responses, realised sums | out of date | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 (this roadmap) | no other roadmap; Mathlib `Nat.floor`, `Finset.sum`; Tau Ceti `TauCeti.max_add_sq_sub_bounds` | yes | yes | the Tau Ceti lemma is the route's coordinatewise inequality |
| VerticalFluxReductionPartIII 4.16 | RegretMinimizationAndEquilibria §1.6 | yes | yes | (ii) then (i), with histograms as responses |
| VerticalFluxReductionPartIII, contracts | RegretMinimizationAndEquilibria §1.5 | yes | yes | comparison only |

Downstream use: VerticalFluxReductionPartIII 4.16(a), the approachability property, 5 clauses: finite nonempty `X` → tests (VerticalFluxReductionPartII §1.2(a)); responses → histograms (any type, §1.6); bound `|u| ≤ R` → §1.6 hypothesis; histogram condition at total `M ≥ 1` → §1.6(ii); `K` rounds with the squared-positive-part bound → §1.6(i).

- Source locators: §1.6 carries none ("Proved here"). I read HartMasColell2001, Section 2.1, printed pp. 29–33: Blackwell's theorem as restated, condition (2.1), Theorem 2.1, and Remarks 2 (infinite action sets with bounded payoffs) and 6 (the ℓ₂ potential is Blackwell's strategy). The author copy is headed "Journal of Economic Theory 98, 26–54 (2001)".
- Library declarations opened at the pin: `TauCeti.max_add_sq_sub_bounds` (`TauCeti/Algebra/Order/Ring/PosPart/Sq.lean`), and the Tau Ceti GameTheory files `Regret/Basic.lean`, `Regret/Matching.lean`, `Hedge.lean` and `SequenceForm.lean`. No pinned declaration states 1.6: a search of Mathlib and Tau Ceti for approachability or Blackwell finds only renewal theory. The Loogle and LeanSearch leads for the two new declarations are unrelated.
- Cross-roadmap citations resolved: 3 (table). A search of every open and main roadmap for approachability, the nonpositive orthant, pure responses and histograms finds §1.6 only here.
- Automatic checks: all passed in the worker's run. My runs: depcheck "166 roadmaps, 992 edges, 0 problem(s)"; sections "0 finding(s) against 6553f03fb9e3". No supplier gap.
- Elaboration of `Suggested.lean`: 31 `sorry` warnings and nothing else (29 at the merge base). `#check` of both new declarations matches the README's statements and generality. The one-tactic probe (`simp`) made no progress on either.
- The change: 71 lines added, none removed. No layer, item or id is removed or renumbered. `1.6` is the next free id (the merge-base README has no "1.6"), placed after 1.5 and before Layer 1's Examples. No unit's fingerprint changes. Nothing changes outside this folder and VerticalFluxReductionPartIII.
- Other open pull requests changing this folder: #8020 and #8033 conflict with this head only at the end of `Suggested.lean`, where all three append (`git merge-tree`). The README merges cleanly. The description's merge order puts both before this pull request.
- Filed text: none found.

Overlap check: read ApproximateNashEquilibria, PotentialGamesAndPriceOfAnarchy, OnlineConvexOptimization (main), ZeroSumStochasticGames, KakutaniFixedPointAndContinuousGames, VariationalInequalities (open); nothing shared. OnlineConvexOptimization names this roadmap as the owner of Blackwell approachability.

Source independence: changed passages only; 4 passages (the statement of 1.6, its route, its Checks, the two docstrings) compared with 1 source (HartMasColell2001, Section 2.1), none shared. The largest share of locators is CesaBianchiLugosi2006, as in earlier reviews. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: §1.6(i) is Blackwell's approachability of the nonpositive orthant (Blackwell 1956; Hart and Mas-Colell 2001, Section 2.1) with pure responses and an explicit quadratic-potential bound, beside 1.5. The other layers state results of Hart and Mas-Colell 2000, Blum and Mansour 2007 and Zinkevich et al. 2007. This rests on the README and HartMasColell2001 as read.

Scope: mainstream mathematics — §1.6(i) is the pure-response case of Blackwell's orthant approachability: Hart and Mas-Colell, J. Econom. Theory 98 (2001), §2.1, (2.1), Theorem 2.1, Remarks 2, 6 (venue on the author copy's first page). §1.6(ii), rounding weights to histograms, is elementary and derived in its route.

## Filed text

Filed text: none found.

## Not verifiable

- The OpenAI collection's Lean file that VerticalFluxReductionPartIII names for the histogram case (ER/Flux/Game.lean): I found no local copy, and no remark depends on it.

## Source issues

- none

## For the human reviewers

- none
