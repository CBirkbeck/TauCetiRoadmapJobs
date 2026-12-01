# Review of OmegaAutomataAndParityGames (pull request #3371 at c772262)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine statements were recomputed on degenerate and small instances and their routes read step by step against the cited texts; every source locator was found where the README puts it, `Suggested.lean` elaborates with `sorry` as the only warning, and no theorem closes under a one-tactic probe. There are two small corrections (the finiteness hypothesis of 3.3 is not needed; the Handbook chapter has two authors) and two format notes, none blocking. Three points are left for the human reviewers (naming shared with a public formalisation, the status of one preprint, the subject's placement).

## C01 — The finiteness of the state set in 3.3 is not needed: the statement holds for every type of states

In 3.3 (README line 386; `parityLanguage_ne_parityWins`, `Suggested.lean` line 185) the automaton is assumed finite, and the route uses it twice (the cycle of `0`s, and `q_a = q_b`). An implementer is asked for less than is true, and the README's own example after 3.3 notes that for `k = 1` the fact is known "for automata with any set of states".

The statement holds without `[Finite σ]`, by a shorter route. Claim for `j ≤ k`: from every reachable state some finite word with letters at most `j` leads through a state of priority at least `j + 2`. For `j = 0`: from `q` reached by `u`, the word `u 0 0 0 …` is in the set, so its run takes an even priority, hence one `≥ 2`. From `j` to `j + 1`: concatenate `w₁, j+1, w₂, j+1, …`, each `w_i` given by the claim for `j` at the state reached. The largest letter seen infinitely often is `j + 1`, and priorities `≥ j + 2` are seen infinitely often; as `Ω ≤ k + 1`, the largest priority seen infinitely often exists, has the parity of `j + 1`, and so is `≥ j + 3`. At `j = k` this gives a priority `≥ k + 2`. Nothing here uses finiteness. The smallest change: drop "`σ` finite" from 3.3 and `[Finite σ]` from the Lean statement (the present route may stay as a second route for the finite case), or keep the hypothesis and say in one clause that it is not needed.

## C02 — The Handbook chapter cited as "T. Wilke" has two authors, and the locators are those of the arXiv text

In the References (README line 540) the entry reads "T. Wilke, *ω-Automata*, in J.-É. Pin (ed.), Handbook of Automata Theory; arXiv:1609.03062". The arXiv text (v1, 2016) is by Thomas Wilke alone and says it "may eventually become a chapter"; the published chapter (Handbook of Automata Theory, vol. I, EMS Press 2021, pp. 189–234, DOI 10.4171/AUTOMATA-1/6) lists Sven Schewe and Thomas Wilke. Section 4.5, Remark 3 and Theorem 5 are where the README says in arXiv v1; I could not compare the published numbering. Would read correctly as: "T. Wilke, *ω-Automata*, arXiv:1609.03062v1 (Section 4.5, Remark 3, Theorem 5 in this numbering); published in revised form as S. Schewe and T. Wilke, in Handbook of Automata Theory, vol. I, 2021".

## N01 — `[Finite β]` in `parityWins_latestAppearance_iff` follows from `hr₀`

A list `r 0` containing every element of `β` already makes `β` finite, so the instance hypothesis (`Suggested.lean` line 129) is implied by `hr₀`. Harmless; it could be dropped or kept for readability.

## N02 — The base case of the route of 1.2 does not say what a strategy does at an absorbing vertex of its own

Since winning includes legality at every own vertex, the strategy must stay put there (README line 145 specifies only the vanishing vertices). One clause would do.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.0 `ParityWins` | `c n = n`; `c = 1,2,1,2,…`; `c` constant `0`; unbounded with bounded tail impossible | `n`: neither player (no eventual bound); `1,2,…`: `p = 2`, player 0 only; `0`: player 0 only | determines "largest value seen infinitely often has parity `i`"; wrong model "some value i.o." excluded by the `≤ p` clause |
| 1.0 `WinsFrom` | `V` empty; `σ` illegal at an unreachable own vertex; Check of 1.3 (`σ a = b`) | empty: vacuous; illegal: false by first clause; `σ a = b`: no conforming play, still false | legality is global, as README says |
| 1.1 uniform strategy | no winning vertex; Check `p,q,x,y,z`; route (a), (b) | `R = ∅`: any `σ` works; Check: `W` not shift-invariant, `y`-strategy wins from `p` only, `z` from `q` only; in (b) `u_{j+1} ≺ u_j` strictly since `σ_{f(π t)}(π t) ≠ σ_{u_j}(π t)` | true; matches LeRoux Lemma 1 |
| 1.2 positional determinacy | `V` empty; one absorbing vertex; Check `ℕ`, `Ω n = n`; route base, first and second step | empty: trivial; absorbing `w`: parity of `Ω w` wins; `ℕ`: play `n ↦ n` satisfies neither; `G⁺` loses priority `k`; `G⁻` has ≤ `r` relevant priorities, first step applies by strong induction | true; bound needed |
| 1.3 cycle criterion | `ℕ`, `Ω = 1`, player 0; `a,b` self-loops with `σ a = b`; three-vertex example | `ℕ`: right side vacuous, left false; `a,b`: right side vacuous, left false; example: cycle `b,c` max `2`, cycle `a,b` max `1` | iff holds with both hypotheses; both needed |
| 2.0 `WinsFromWithMemory`, `dfaRun` | one-element memory; `n = 0` | reduces to `WinsFrom`; `dfaRun A x 0 = A.start`, step law by `evalFrom_append_singleton` | as Conventions state |
| 2.1 latest appearance record | `β = {a,b}`, `s = abab…`; all `r 0`, `|u| ≤ 2`, `|v| ≤ 3`, `|β| ≤ 3` (3238 cases, own script) | `h = 0,1,1,…`, `S = {a,b}`, priorities `4`/`3`; in every case max `h` i.o. `= |I| − 1` with `S = I` there | true: max priority `2|I|` or `2|I| − 1` |
| 2.2 automaton as memory | product arena; `μ n` against `dfaRun A π n`; complement for player 1 | priority of `(π n, μ n)` is `Ω (dfaRun A π n)`, exactly the sequence in `parityLanguage`; parity-1 win excludes parity 0 | true; Lean matches README |
| 2.3 Muller games | `V` empty; Check `a,b,c`, `F = {{a,b,c}}` | empty: `M` has `0! = 1` element; Check: positional plays have limit set `{a,b}` or `{b,c}`, alternation gives `{a,b,c}`; priorities `≤ 2n` | true; reduction to 2.1 with `s = π`, `r = μ` exact |
| 3.1 Muller to parity | `n = 1`; index shift `s j = dfaRun A x (j+1)` | `n = 1`: one or two states, priority `2` iff `{q} ∈ F`; `n!·n ≤ (n+1)!`; priorities `2h+1, 2h+2 ∈ [1, 2n]` | true; Wilke Theorem 5 gives the same bounds |
| 3.2 ultimately periodic words | Check with states the finite words; `α` empty | infinite automaton accepts exactly `w`, the other nothing, agree on all u.p. words; `α` empty: both languages empty | true; finiteness needed |
| 3.3 strictness | `k = 0`; `k = 1`; all automata ≤ 4 states (`k = 1`, 1 054 474) and ≤ 3 states (`k = 2`, 532 020), own C program; four-state example; no finiteness | `k = 0`: language empty, set is everything; every automaton has a witness with `|u|,|v| ≤ 4` (resp. `≤ 3`); with `|v| ≤ 3`, 384 four-state automata have none, the README's among them | true; holds without `Finite σ` (C01) |
| Supplier contracts | seven Mathlib names | all elaborate at the pin with the stated types; files as cited (`DFA.lean:92`, `OfFn.lean:51`, `AtTopBot/Basic.lean:83`, `Fintype/Pigeonhole.lean:87`, `Fintype/Perm.lean:159`, `Cardinal/Order.lean:524`) | as stated |

- Source locators checked against the text: 7 of 7 (LeRoux lines 74–101 Lemma 1, 151–230 Theorem 3, 19–21 attribution; Wilke lines 543–557 §4.5 and Remark 3, 567–569 Theorem 5; CCFL lines 126–127 §1, 709–710 §2.2).
- Library declarations opened at the pin: 9 (the seven above, `DFA.eval`, `WellOrderingRel.isWellOrder`); object search of Mathlib and Tau Ceti for Büchi, Muller, parity games, ω-languages, graph games: none (Tau Ceti has `TauCeti/Computability/DFAO.lean`, automata with output on finite words, not used and not restated).
- Cross-roadmap citations: none in the README; dependency check output `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`, no UPWARD or CYCLE line; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates, nine `sorry` warnings and nothing else; the 16 elaborated signatures compared with the README, no binder lost, nothing changed. One-tactic probes (`simp`; `first | rfl | trivial | tauto | aesop | exact?`) close none of the nine theorems.
- Headline theorems (1.1, 1.2, 1.3, 2.1, 2.2, 2.3, 3.1, 3.2, 3.3): all statable at the pins and all stated; none named as not statable; no padding.
- Pull request text: title and description agree with the head (new roadmap, nine theorems, seven definitions, Mathlib only).
- Outside claims spot-checked on the repositories' default branches: cslib `IsRegular.not_da_buchi`, `IsRegular.compl`, `IsRegular.eq_fin_iSup_hmul_omegaPow` proved and `IsRegular.iff_da_muller` a `proof_wanted`; atlas-lean `ParityGame.disjoint_winningRegion` present; AFP entry Parity_Game (Dittmann, 2015) covers finite and infinite games.
- Automatic checks: all passed on this head.

Overlap check: read FormalLanguagesAndAutomata, InfiniteGamesAndDeterminacy, ExtensiveFormGames (open), RegretMinimizationAndEquilibria, CooperativeGames, ComputabilityTheory (main); nothing shared. FormalLanguagesAndAutomata puts Büchi automata and infinite words outside its scope; InfiniteGamesAndDeterminacy owns Gale–Stewart games on `ℕ → X` with history-based strategies, a different carrier, and this README excludes them.

Source independence: 9 passages compared with 3 sources (the routes of 1.1 and 1.2 and the three vertex notions against LeRoux; 2.1, 2.2, the Check of 2.3 and the route of 3.1 against Wilke; two attributions against CCFL), none shared beyond standard names and notation; largest share Wilke, 3 of 7 locators; contents compared with Wilke (11 sections): independent, the three layers meet only §4.5, §8.2 and §9.1, in another order.

Research link: 1.2 is the Emerson–Jutla and Mostowski theorem in Zielonka's and Le Roux's (2018) form; 2.1 and 3.1 are the Gurevich–Harrington latest appearance record, whose optimal refinements Casares, Colcombet, Fijalkow and Lehtinen (2024) study; 3.3 is the Wagner–Kaminski–Mostowski hierarchy. Rests on the README's sources and the texts read.

## Not verifiable

- The published Handbook chapter (EMS Press, paywalled): its numbering was not compared with arXiv:1609.03062v1, against which the locators were checked.
- The README's descriptions of AutomataTheory and lean-pool, and of the other repositories at the exact commits it names: only the default branches of cslib and atlas-lean were opened, for the declarations listed above.
- The two exhaustive examples at the ends of Layers 1 and 3 were not rerun; they are instances of 1.1 with 1.2 and of 3.1.

## Source issues

- none

## For the human reviewers

- **Licence.** `Arena`'s field names `owner`, `Move`, `serial` and the names `IsPlay`, `WinsFrom` (`Suggested.lean` lines 36–56) coincide with `ParityGame` in facebookresearch/atlas-lean, `CSLibExt/Computability/Games/Parity.lean` (its README states Apache-2.0); types and statements differ.
- **Licence.** LeRoux (arXiv:1803.00655v2) was read as a preprint; I did not establish whether it is published in a journal. Wilke was read as arXiv v1 (see C02).
- **Scope.** The subject is ω-automata and games on graphs, filed under math.LO; its literature is refereed (Handbook of Automata Theory 2021; TheoretiCS 2024) and sits largely in theoretical computer science.
