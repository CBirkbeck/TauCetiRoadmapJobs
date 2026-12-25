# Review of FractionalCoversAndJoinSizeBounds (pull request #3373 at aaa4da6)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 55 lines changed since 14704a7, which add credits for outside Lean proofs of 1.1, 2.2 and 4.1 and the key `core = true`; no statement and no Lean declaration changed. Three of the four newly credited developments were read at the commits the description names and say what the README reports; the fourth (agentic-information-theory) could not be found at its address. Four small corrections and two format notes remain, none blocking; three of them are the previous review's remarks, which this head leaves as they were. The humans have four points to decide.

## C01 — The lower bound of 3.2 is attributed to Atserias, Grohe and Marx, but no listed reference that could be read states it

A reader who wants the source of the tightness statement (some family with `∏ e, N e ^ x e ≤ 2 ^ |V| * |join|`) has nowhere to look. The locator paragraph of 3.2 (README line 316) reads "The bound is Atserias, Grohe and Marx's, with the linear program of Ngo, Ré and Rudra, §3.3, and of Koutris, Lecture 6, §6.3, whose dual gives the instance." Ngo, Ré and Rudra §3.3 sets up the minimising linear program and nothing else, and the papers of Atserias, Grohe and Marx and of Friedgut are not in `## References`. The paragraph is unchanged since the previous review.

The route of 3.2 is complete, so the statement does not rest on the citation. The smallest change: say that the upper bound is theirs and that the lower bound with the constant `2 ^ |V|` is proved here through 3.1; or add the two papers to the references (Friedgut, Amer. Math. Monthly 111 (2004); Atserias, Grohe and Marx, SIAM J. Comput. 42 (2013)) with the locators of the results used.

## C02 — "are new here" reads as a claim that 1.2, 2.1, 2.3 and 3.1–3.2 are new mathematics

The sentence added to `## Scope and ownership` (README lines 416–418) says "the packing bound 1.2, Friedgut's weighted inequality 2.1, the characterization 2.3 and the tightness theorems 3.1–3.2 are new here." The README itself gives 1.2 to Madiman and Tetali (Proposition II), 2.1 to Friedgut and the bound of 3.2 to Atserias, Grohe and Marx, so what is meant is that no outside Lean proof is known; and that is a search result, not a fact about every repository. The pull request's description has the right wording ("No proof of 1.2, 2.1, 2.3, 3.1 or 3.2 was found"). Would read true as: "no Lean proof of the packing bound 1.2, …, 3.1–3.2 was found in them."

## C03 — One credited repository is not at its address, and the three new entries give no commit

The README credits gokhanmergen/agentic-information-theory at 1.1 (line 91) and in the prior-formalization list (lines 459–464). On 2026-12-25 that address answers "not found", the account's public repositories do not include it, and a search by the repository name and by `polymatroid_shearer_weighted` found no other copy, so the two files, the two declaration names and the licence stated for it could not be checked, and a reader cannot follow the credit. Please check the owner and name; if the repository is no longer public, say when and at which commit it was read.

The older entries of the list say "read at commit …"; the entries for TheoremOS, MeTTapedia and the "later version" of atlas-lean do not, and two of their paths resolve only at the commits the description gives (the TheoremOS file at `20808cfc`, atlas-lean's `CSLibExt/ComputerScience/AcyclicDatabaseSchemas.lean` at `59666f06`), not on the default branches today. Adding the four commits from the description to the README entries makes the pointers stable.

## C04 — The related roadmap EntropyCountingInGraphs is neither on main nor an open pull request

`## Scope and ownership` (README lines 437–438) says "EntropyCountingInGraphs has the bounds of Brégman, Kahn and Lovász, Galvin and Tetali and Kahn and Zhao". The pull request that proposed that roadmap is closed, and no roadmap of that name is on main or open, so the sentence points at nothing. Nothing in this roadmap depends on it (it is not a supplier). Drop the item, or say that those bounds are outside this roadmap without naming an owner.

## N01 — The docstring of `IsJoinTree` says "connected" where the definition says preconnected

`Suggested.lean` line 132 says the edges containing `a` "induce a connected subgraph"; the body and the README use `Preconnected`, which differs for a vertex in no edge. Say "preconnected" in the docstring. (Unchanged since the previous review.)

## N02 — The scope's "the case of 1.1 with every weight `1/k`" needs `k ≥ 1`

In `## Scope and ownership` (README lines 429–430) the library's entropy form of Shearer's lemma also allows `k = 0`, where it says `0 ≤ ∑ j, H(X_(F j))` and is no case of 1.1. Add "for `k ≥ 1`". (Unchanged since the previous review.)

## Previous findings

- The previous report (at 14704a7) had no finding (no R-numbered remark); nothing to repair.
- Its C01 — not repaired: README line 316 still reads "The bound is Atserias, Grohe and Marx's, with the linear program of Ngo, Ré and Rudra, §3.3, and of Koutris, Lecture 6, §6.3, whose dual gives the instance." Written again as C01.
- Its N01 — not repaired: `Suggested.lean` line 132 still reads "induce a connected subgraph of `T`". Written again as N01.
- Its N02 — not repaired: README line 429 still reads "The entropy form is the case of 1.1 with every weight `1/k`". Written again as N02.

## Verified sound

The diff changes no statement, no route, no Check and no Lean declaration (`Suggested.lean` is byte for byte that of 14704a7). The rows below are for the statements the changed text cites, set against the outside statements it credits.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 against TheoremOS `jointEntropy_fractional_shearer` (`H(X_U) ≤ ∑ j, w j · H(X_(U ∩ F j))`, finite `Ω`, `p` a distribution) | `U = univ`, even-weight law on 3 bits, `w = 1/2` on pairs; `U = ∅`; `U` a proper subset | `2 log 2 ≤ 3 log 2`; `0 ≤ 0`; a statement 1.1 gets by restricting the index type | README's description accurate; 1.1 is its `U = univ` case on a finite space | none |
| 2.2 against MeTTapedia `agm_bound` (one finite `Dom`, scope-local predicates, sizes counted on the edge) | One vertex, edge twice, weights `1/2, 1/2`, sizes 2 and 3; an empty relation; infinite domain | `2 ≤ √6 ≈ 2.449`; `0 ≤ 0`; 2.2 applies, `agm_bound` needs `Fintype Dom` | "with one finite domain" accurate; a different setting | none |
| Step 3 of 2.1 against MeTTapedia `sum_prod_rpow_le` (`1 ≤ ∑ w`, reals) | Two functions `≡ 1` on two points, `w = (1, 1)`; `w = (1/2, 1/2)`; `w = (1/2, 1/4)` | `2 ≤ 4`; `2 ≤ 2`; `2 > 2^(3/4) ≈ 1.68`, so sum `≥ 1` is needed, as `σ ≥ 1` in step 3 | same inequality; 2.1 itself not stated there | none |
| 4.1 against atlas-lean `acyclicSchema_characterizations` (TFAE; 3 → 1 is `consistent_of_hasJoinTree`) | Triangle "equal, equal, different"; path of three edges | pairwise consistent, empty join, no join tree (path form fails too); chain is a join tree in both forms | README's description accurate: values in `ℕ`, `Fintype A`, injective nonempty `sch`, path form | none |
| Scope sentence "new here" | locators of 1.2, 2.1, 3.2 in this README | Madiman–Tetali Prop. II; Ngo Thm 4.1 (Friedgut); Atserias–Grohe–Marx | results are published; only the Lean proofs were not found | C02 |

The rows for all other statements stand as in the previous review, of 14704a7.

Citations of other roadmaps in the changed sections (none stands in a `*Needs:*` line; all are in `## Scope and ownership`, whose opening paragraph changed):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | ApproximationGuarantees §1.1 | yes, on main, "1.1 Covers and fractional covers" | yes | used through `TauCeti.IsFractionalCover` |
| Scope and ownership | EntropyAndSourceCoding §1.1 | yes, on main, "1.1 Joint labels and submodularity" | yes | used through `TauCeti.labelEntropy` |
| Scope and ownership | EntropyAndSourceCoding §1.2 | yes, on main, "1.2 Shearer's lemma" | yes | integer multiplicities |
| Scope and ownership | ConvexAnalysisAndDuality §5.3 | yes, on main, "5.3 Linear programming" | yes | `Matrix.linearProgramming_duality` |
| Scope and ownership | EntropyCountingInGraphs | no: not on main, its pull request closed | not a supplier | C04 |

- Outside files read (3 of 4): TheoremOS `…/InformationTheory/Shearer.lean` at `20808cfc` (605 lines, no `sorry`, `admit` or `axiom`); MeTTapedia `…/SpecSpecimens/WCOJOptimality.lean` on its default branch (778 lines, none; licence MIT); atlas-lean `CSLibExt/ComputerScience/AcyclicDatabaseSchemas.lean` at `59666f06` (771 lines, none). Only these files were read, not what they import.
- Source locators rechecked beside the changed passages: 3. MadimanTetali Proposition II (line 643), Ngo2018 Corollary 4.2 on p. 10 (line 709), NgoReRudra inequality (6) in §3.1 (lines 313–324).
- Dependency check: `depcheck: 138 roadmaps, 677 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The supplier-gap check and the other automatic checks passed; none set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FractionalCoversAndJoinSizeBounds/Suggested.lean` gives eight `sorry` warnings and nothing else. No declaration changed, so the comparison of elaborated types and the one-tactic probe stand as in the previous review.
- No change outside the folder against main. `metadata.toml` now reads `topic = "math.CO"`, `core = true`.
- Pull-request text read against this head: it states the credit round, the four commits, the licences and the `core` key; no sentence contradicted and no change left unstated.
- Overlap check: read EntropyAndSourceCoding and ApproximationGuarantees on main at the cited sections this round; EntropyCountingInGraphs, LovaszLocalLemma and the other closest roadmaps stand as read in the previous review (the closest-roadmap lists name no new one, and no roadmap shares results or headings); shared objects: label entropy and integer Shearer, owner EntropyAndSourceCoding §§1.1–1.2 (cited, used from Tau Ceti); fractional covers, owner ApproximationGuarantees §1.1 (cited); nothing else shared.
- Filed text: none found.

Source independence: changed passages only: 5 passages compared with 3 outside files (TheoremOS, MeTTapedia, atlas-lean docstrings and statements), none shared; no declaration name or binder of `Suggested.lean` agrees with theirs. The diff adds, removes or reorders no layer, so the arrangement was not compared again; largest share as before, MadimanTetali and NgoReRudra, 4 each of 16 locators.

Research link: Layers 2 and 3 are Friedgut's inequality and the join size bound of Atserias, Grohe and Marx with its tightness, the basis of worst-case optimal join algorithms (Ngo 2018; Ngo, Ré and Rudra 2013); Layer 1 is the weak fractional form of Madiman and Tetali (arXiv 2009). Rests on the README's sources, read.

Scope: mainstream mathematics — Madiman–Tetali, IEEE Trans. Inform. Theory 56 (2010); Friedgut, Amer. Math. Monthly 111 (2004); Atserias–Grohe–Marx, SIAM J. Comput. 42 (2013); Ngo, PODS 2018; Ngo–Ré–Rudra, SIGMOD Record 42 (2013); Abiteboul–Hull–Vianu, Addison-Wesley 1995. Venues read in the sources' reference lists and publication records.

Scope tests: the field is combinatorics (entropy and projection inequalities for hypergraphs) with its use in database theory, all headline targets theorems; none of the cited manuscripts or repositories belongs to the pull request's author; the lowest rung stands directly on the pinned `TauCeti.IsFractionalCover`, `TauCeti.labelEntropy` and `Matrix.linearProgramming_duality`.

## Not verifiable

- gokhanmergen/agentic-information-theory: the address answers "not found"; its files, declarations, licence and the claim that it proves 1.1 without `sorry` were not checked (C03).
- 3.1 and 3.2, Koutris, Lecture 6, §6.3, and 4.1, Abiteboul, Hull and Vianu, Theorem 6.4.5, p. 132, Example 6.4.3, Exercise 6.30: as in the previous review, no copy at a legal place could be read; untouched by this change.
- The README's negative claims about outside Lean developments ("None of them proves …") were not checked beyond the files named.

## Source issues

- none

## For the human reviewers

- **Scope.** The converse half of 2.3 and the rounding constant `2 ^ |V|` of 3.1–3.2 carry no source ("proved here", README lines 241–242, 288); Friedgut's and Atserias, Grohe and Marx's papers are named but not listed in the references.
- **Licence.** HuggingMath/TheoremOS has no open licence (its notice reserves all rights for project material and supplies none for archived proofs); README lines 454–458 describe its statement of 1.1 and say it is cited only. `Suggested.lean` shares no name or binder with it.
- **Licence.** Koutris's lecture notes and the chapter of Abiteboul, Hull and Vianu are cited by web address (README lines 561–565); neither host could be classified. atlas-lean carries a notice restricting machine-learning use; its files are described, not reused.
- **Core.** `metadata.toml` now has `core = true` under `math.CO`. Layers 1–3 are combinatorial inequalities; their language (joins) and Layer 4 (join trees, consistency) are database theory, an area that leaves the key out.
