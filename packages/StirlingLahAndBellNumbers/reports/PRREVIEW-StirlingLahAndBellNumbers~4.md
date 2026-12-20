# Review of StirlingLahAndBellNumbers (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 527 changed lines since `04537b0`. Accepted: no finding. The four new sections 3.3–3.6 (words of given content and unit-step paths, compositions, the twelvefold way as orbit counts, fibre profiles) were recomputed statement by statement, by hand and by brute force for `n ≤ 5`, `m ≤ 4`, read against Stanley's text at each locator, and compared with their 24 new Lean declarations, which elaborate and of which none closes in one tactic. There are two small corrections and three format notes, none blocking. The second-source locators into Aigner and Charalambides could not be read and are left to the human reviewers.

**Earlier findings.** The previous review read the pull request that put this roadmap on `main` and had no finding and no small correction. Its three format notes concern text this change does not touch, and are not raised again.

## C01 — Untouched text: 6.1 and Layer 6 of `Suggested.lean` restate Lah numbers that the pinned Tau Ceti now has

A reader of 6.1 takes the closed form `L(n + 1, k + 1) (k + 1)! = C(n, k) (n + 1)!` for an open target, and an implementer would prove it a second time. At the pinned Tau Ceti, `TauCeti/Combinatorics/Enumerative/Lah.lean` defines `Nat.lah` by the same recurrence and proves `Nat.lah_zero`, `Nat.lah_zero_succ`, `Nat.lah_succ_zero`, `Nat.lah_succ_succ`, `Nat.lah_succ_left`, `Nat.lah_eq_zero_of_lt`, `Nat.lah_self`, `Nat.lah_one_right`, `Nat.lah_succ_self_left` and `Nat.lah_succ_succ_mul_factorial`; `TauCeti/Combinatorics/Enumerative/Eulerian.lean` defines `TauCeti.eulerianNumber`, of which `Suggested.lean` carries a local copy.

This is text the pull request did not write, so it is for a separate pull request: add a line ``*In Tau Ceti:* `Nat.lah`, `Nat.lah_succ_succ_mul_factorial`, …`` after the items of 6.1 (the items and their statements stay), and drop the `sorry` restatement of the closed form from `Suggested.lean`.

## C02 — The heading of Layer 3 changes its words and leaves no anchor for the old ones

The heading "Layer 3: permutations by cycles and surjections" becomes "Layer 3: permutations by cycles and maps between finite sets" (README line 291). The id and the subject stay, so nothing is lost from the record, but a link to the old heading's anchor now lands at the top of the page. No roadmap in the tree links to it today. A line `<a id="layer-3-permutations-by-cycles-and-surjections"></a>` before the heading keeps old links alive; the description's "No section is removed or renumbered" could add that Layer 3 is retitled.

## N01 — Five second-source locators are marked unverified in comments a reader does not see

In 3.3, 3.4, 3.5 and 3.6 (lines 389, 393, 430, 485, 539) and in the References (lines 1202, 1207), the locators Aigner p. 34, Aigner Exercise 3.64 p. 132 and Charalambides pp. 340–343 carry `<!-- UNVERIFIED -->`. On the rendered page they read as checked locators. Each stands beside a Stanley locator that does carry the statement, so either confirm them against the books or drop them; the comments should not stay in either case.

## N02 — The Dependencies paragraph of Layer 3 cites the supplier without a section sign

"Section 3.5 uses §§3.2 and 3.4 and ExponentialFormulaAndLabelledStructures 2.1" (line 578), where the `*Needs:*` line of 3.5 writes `ExponentialFormulaAndLabelledStructures §2.1`. Writing `§2.1` here too keeps the two lines in one form.

## N03 — Shape of the new orbit statements in `Suggested.lean`

`orbitsMeeting_source`, `orbitsMeeting_target` and `orbitsMeeting_both` each state three entries of the table under one `∧`, so a consumer of one entry has to project; nine theorems, or three with named projections, would be usable directly. The three bijections `exists_equiv_orbits_source`, `exists_equiv_orbits_target`, `exists_equiv_orbits_both` take `N` and `X` implicitly although no explicit argument determines them, while the count theorems beside them take both explicitly.

## Verified sound

Values by hand, by a brute-force script over all maps `N → X` for `n ≤ 5`, `m ≤ 4` (orbits under the three relabellings, fibre vectors, number of values), over compositions for `n ≤ 8`, `k ≤ 9`, over words for `d ≤ 3`, and by `decide`/`rfl` on a copy of the Lean file.

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 3.3 `wordsOfContent`, `card_wordsOfContent` | `M = {0,0,1}`; `M = 0`; `n ≠ card M` | 3 words (`decide` on the Lean definition) = `3!/2!`; `M = 0`: 1 = 1; wrong length: 0 words, `countPerms ≥ 1` | holds; length must be `card M`, as stated | none |
| 3.3 `card_fibres_eq_multinomial` | all `v` of sum `n`, `n ≤ 5`, `m ≤ 4`; `N = X = ∅`; sum `≠ n` | brute force = `n!/∏ v(b)!`; empty: 1 = 1; without `hv`: 0 vs `≥ 1` | holds; `hv` needed | none |
| 3.3 `unitStepPaths`, bijection, count | `v = (2,2)`; `v = 0`, `d = 0`; `d ≤ 3`, entries `≤ 2`; `L ≠ ∑ v` | 6 = `4!/(2!2!)`; one path of length 0; words counted = multinomial; `L ≠ ∑ v`: both sides empty | holds | none |
| 3.4 separators, `card_composition_length` | `1 ≤ n ≤ 8`, `1 ≤ k ≤ 9`; `(n,k) = (4,2)`, `(0,1)`, `(1,0)`; Lean `decide` at `(4,2)` | separators `{1},{2},{3}`; 3 = `C(3,1)`; `(0,1)`: 0 vs `C(0,0) = 1`; `(1,0)`: 0 vs 1; `k > n`: 0 = 0 | holds; both `1 ≤ n`, `1 ≤ k` needed | none |
| 3.5 source relabelled (entries 4–6) | `n ≤ 5`, `m ≤ 4`; `(3,2)`, `(0,0)`, `(0,m)`, `(n,0)`, `(1,2)` | `(3,2)`: 4, 0, 2; `(0,0)`: 1, 1, 1; `m = 0 < n`: 0, 0, 0; `(1,2)` surjective: 0, and `multichoose(2, 1 - 2) = 1` | holds; the `if m ≤ n` is needed and present | none |
| 3.5 target relabelled (entries 7–9) | same range | `(3,2)`: `0+1+3 = 4`, 0, 3; `(2,2)`: 2, 1, 1; `(0,0)`: 1, 1, 1 | holds | none |
| 3.5 both relabelled (entries 10–12) | same range | `(3,2)`: 2, 0, 1; `(2,2)`: 2 orbits against 3 occupancy vectors | holds; fibre sizes unordered | none |
| 3.5 three bijections | values of the invariants on orbits, `n ≤ 5`, `m ≤ 4`; empty `N`; empty `X` | value multiset, fibre partition, fibre sizes separate orbits and hit every target; `X = ∅ ≠ N`: both sides empty | holds | none |
| 3.5 `relabelAction` | the action on a map | `((mk u, v) • f) a = v (f (u a))` by `rfl` | as the docstring says | none |
| 3.5 `S(n + 2, n)` | `n ≤ 11`; `n = 0, 1, 2, 3` | `0 = 0`; `1 = 1`; `7 = 4 + 3`; `25 = 10 + 15` | holds; route `S(n+3,n+1) = (n+1)C(n+2,2) + S(n+2,n)` sound | none |
| 3.6 `fibrePartition`, `fibreSizes`, block sizes | `f : Fin 4 → Fin 3` with fibres of size 1 and 3 | `fibreSizes f = {1,3}`, 2 blocks (`decide`) | holds | none |
| 3.6 fibre decomposition and profile refinement | `(4,3)`; `(5,2)` surjections; `(0,0)`; arbitrary maps of blocks at `(2,2)` | `{4},{3,1},{2,2},{2,1,1}`: 3, 24, 18, 36, sum 81; `{4,1},{3,2}`: 10, 20; empty: 1; control `4 + 2 = 6 ≠ 4` | holds; injectivity needed | none |
| 3.6 maps with `k` values | `n ≤ 5`, `m ≤ 4`, `k ≤ n + 1` | `(4,3)`: 3, 42, 36; `k = 0`: `[n = 0]`; `k > m`: 0 = `descFactorial` 0 | holds | none |
| 3.2 surjections (cited by 3.5, 3.6) | `k = m` of the row above | `m! S(n, m)`; `(5,2)`: 30 | agrees with 3.6 at `k = m` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | ExponentialFormulaAndLabelledStructures §2.1 | yes, at this head and on main | yes: partitions of a finset with `k` blocks number `Nat.stirlingSecond (#s) k`, for every finite set and every `k` | used for entries 7 and 9 |

- Downstream use: BellPolynomialsAndRiordanArrays 4.2 (maps with fibre sizes `μ` number `m(m-1)⋯(m-k+1) · Multiset.bell μ`), 4 clauses: maps with fibre sizes `μ` → `fibreSizes` (3.5); pairs of a partition with block sizes `μ` and an injection → `exists_equiv_fibreSizes` (3.6), stated for every multiset `μ`; number of injections → Mathlib `Fintype.card_embedding_eq`; number of partitions → that roadmap's own 4.2.
- Downstream use: WordAndPermutationStatistics 1.3, 2.1, 2.3 (words of content `M` and their number), 2 clauses: the finite set `{w : Fin n → α | map w univ.val = M}` → `wordsOfContent`, `mem_wordsOfContent` (the same predicate as that roadmap's Conventions); the count → `card_wordsOfContent`.
- Source locators checked against the text: 9 of the 14 the change adds, all into Stanley's version of 15 July 2011 and all confirmed: compositions and separators p. 25 (StA lines 1126–1135), (1.22) and (1.23) p. 27 (lines 1375, 1382), Proposition 1.2.1 p. 28 (line 1432), the table p. 81 (lines 3872–3890), `S(n, n - 2)` pp. 81–82 (lines 3908–3920), (1.96) p. 83 (line 4035), entries 4–12 pp. 87–88 (lines 4264–4313); entry 3, cited by 3.2, at line 4011. Of the seeded sample, 3.3 and 3.4 are in the change; the equation numbers (1.94c), (1.94d) of 1.3, 4.3 were confirmed in the same text, their printed pages not.
- Library declarations opened at the pins (Tau Ceti f98bd9c): Mathlib `Multiset.countPerms`, `Multiset.countPerms_filter_ne`, `Nat.multinomial_spec`, `Nat.multinomial_insert` (`Data/Nat/Choose/Multinomial.lean`), `Composition.card_boundaries_eq_succ_length`, `compositionEquiv`, `compositionAsSetEquiv`, `composition_card` (`Combinatorics/Enumerative/Composition.lean`), `Finset.card_finsuppAntidiag_nat_eq_multichoose`, `Multiset.card_Iic`, `Sym.card_sym_eq_multichoose`, `Fintype.card_embedding_eq`, `DomMulAct.smul_apply` and the `SMulCommClass` instance beside it, `MulAction.prodOfSMulCommClass`, `Finpartition.mem_part_ofSetoid_iff_rel`, `Nat.stirlingSecond_succ_self_left`, `Nat.pow_eq_sum_stirlingSecond_mul_descFactorial`. Neither pin counts compositions by length, orbits of maps, maps by number of values, or has `S(n + 2, n)`.
- Cross-roadmap citations resolved at this head: ExponentialFormulaAndLabelledStructures §2.1; WordAndPermutationStatistics 1.1, 1.3, 2.1, 2.3 (each `*Needs:*` line names §3.3); BellPolynomialsAndRiordanArrays 4.2 (`*Needs:*` names §3.6); PartitionProductsAndShapes (recurrence and generating function of `p_k(n)`); BallsIntoBinsAndTwoChoices 2.1 (multinomial count in a route); PoissonApproximation exists. NonintersectingPathsAndLGV defines the number `latticePathCount h v` and proves no count of paths, so 3.3 has no second owner.
- Elaboration: `Suggested.lean` elaborates, 46 `sorry` warnings, no error and no other warning; no `set_option`, no sorry'd data. `#check` of the 15 new admitted statements and 3 definitions compared with the README: hypotheses `hv`, `1 ≤ n`, `1 ≤ k` present, nothing lost. One-tactic probe (`rfl`, `simp`, `simp` with the definitions, `omega`, `decide`) on a copy: 0 of 17 new admitted statements close.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 04537b094da9`. The worker's automatic checks all passed. Changes outside the roadmap folders of this pull request: none.
- Fingerprints: `Layer3` recorded `strengthened` (gains 3.3–3.6), right; 3.1, 3.2 and the other 28 units recorded `editorial`, right: their statements are unchanged line for line and only the summary, the layer introduction, the Dependencies paragraph and the references moved.
- Record: the six layers of the merge base are all present with their ids; Layer 3 keeps its subject and gains sections; no item is removed.

Overlap check: read FiniteOperatorCalculus, RandomMappingsAndFunctionalGraphs, FactorizationStatisticsOfRandomPolynomials (open), EulerAndNorlundPolynomials, BellPolynomialsAndRiordanArrays, ExponentialFormulaAndLabelledStructures (main); the fibre decomposition of a map: owner here (3.6), and the closed form of the number of maps with a given profile: owner BellPolynomialsAndRiordanArrays 4.2, which cites §3.6; set partitions counted by `S(n, k)`: owner ExponentialFormulaAndLabelledStructures §2.1, cited by 3.5; nothing else shared with the new sections.

Source independence: changed passages only; 8 passages compared with 1 source (Stanley, author's version), none shared beyond formulas and standard names; largest share of the added locators StA, 9 of 14; no layer is added, removed or reordered, so contents were not compared. The 4 × 3 table of 3.5 has the rows and columns of Stanley's table (p. 81) with the roadmap's own labels and notation. Aigner and Charalambides could not be read.

Research link: the twelvefold way, the multinomial counts and the Stirling identities are stated in Stanley (2012), §§1.2 and 1.9, and are used by the Bell-polynomial and Riordan-array theory of BellPolynomialsAndRiordanArrays 4.2, 5.4, 6.4 and by the word statistics of WordAndPermutationStatistics; rests on the README's consumers and on Stanley's text.

Scope: mainstream mathematics — the added sections are stated in R. P. Stanley, Enumerative Combinatorics, vol. 1, 2nd ed., Cambridge University Press, 2012, §§1.2 and 1.9, read in the author's version of 15 July 2011 (title page read; publisher as the README gives it); no cited author or repository owner is the pull request's author.

## Not verifiable

- Aigner, *A Course in Enumeration*: p. 34 (3.3, 3.5) and Exercise 3.64, p. 132 (3.4). No legal copy found (publisher page is paywalled).
- Charalambides, *Enumerative Combinatorics*: pp. 340–343 (3.3, 3.6). No legal copy found.
- The printed pages of [St] in untouched sections (p. 74–76) could not be compared with the printed book; only the author's version was read.
- The untouched sample targets 1.1, 2.2, 2.3, 4.2, 4.5, 5.1, 5.2, 6.1, 6.2, 6.4 rest on Graham–Knuth–Patashnik, Charalambides, Comtet, Mansour–Schork and Aigner, none readable; they are outside the change.

## Source issues

- none

## For the human reviewers

- **Not tested.** The five locators into Aigner and Charalambides in 3.3–3.6, which the README itself marks unverified in hidden comments, were not read by this review either.
- **Licence.** The table of 3.5 has the same four rows and three columns as Stanley's table (author's version, p. 81), with other labels and notation; the twelve values are forced by the mathematics.
- **Licence.** The README names AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1) as a prior formalization of 3.3–3.6. Its `Counting/TwelvefoldWay.lean` was opened: its declarations (`card_quot_ballsEquiv`, `fiberPartition`, …) use relations, and none shares a name with the declarations added here.
