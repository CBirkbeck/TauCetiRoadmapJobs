# FIX-DESIGN-ExtractionOfGaussianFlagsPartII~2

This round settles one review, REV-DESIGN-ExtractionOfGaussianFlagsPartII. It has two findings (F01, F02), six small corrections (C01–C06) and three format notes (N01–N03). The review's adversarial table calls the two findings R01 and R02; they are F01 and F02. Every item is right and every item was applied. The edits are in `packages/ExtractionOfGaussianFlagsPartII/design/README.md`, the matching entries of `design/plan.json` (prerequisites, one test, one API line, two statements) and one locator in `sources.toml`. No section was added, removed or renumbered, and no `gaps` entry changed: the plan still declares none.

## F01 (P2) — applied

§2.6, Check "The offset of a reading". Old: "Under the shifted convention pass x(i) = X_(a+i−1), nil would read const_1 instead." New: under that convention the cuts of nil at a = 0 would be X_(−1) = pass nil(0) = ⊤ and X_0 = pass nil(1) = ⊥, so nil would read const_(−1). The plan's test "offset" of 2.6 says the same.

Evidence. const_a has the cuts ⊤ for t ≤ a and ⊥ for t > a (HyperfiniteLengthCategoriesPartIV §1.2). nil is north at i ≤ 0 and south at i > 0 (2.5). Under X_(i−1) = pass nil(i), the cut X_t is ⊤ exactly when t + 1 ≤ 0, that is t ≤ −1, so the flag is const_(−1). The other shift, X_(i+1) = pass nil(i), gives ⊤ exactly when t ≤ 1, which is const_1. The stated convention gives 0 = const_0 (OAI26lib, X/DAG/Decode.lean, `reads_nil`, which proves the cut at i is ⊤ exactly when i ≤ 0). The repaired Check still separates the stated convention from the shifted one whenever ⊥ ≠ ⊤.

Pattern. The other Checks that compute a flag read by a list were recomputed against "pass x(i) = X_(a+i)". They are the Check of 2.7 (x north at i ≤ 1 reads const_1, and merge(x, x) reads const_2), the Check of 4.12 (nil reads const_0 at (1, 0), and the two rounded merges read const_0 and const_1) and the first Check of 3.11 (running sums const_(tr)). All three are right as written and were not changed.

## F02 (P2) — applied

§5.25(c). Old: "For x, y ≥ 0 and z in a residue field". New: "For x, y, z ≥ 0 in R_G". The plan's statement of 5.25 now has "(c) for x, y, z >= 0 in R_G, (x+y)/z T-tiny iff x/z, y/z are".

Evidence. The filed §25(c) reads "For x, y, z ≥ 0". The declaration on the locator line, `tiny_fork` (OAI26lib, X/Transport/Tiny.lean; the worker's extraction of that file, line 30), takes `{x y z : G.R}` with hypotheses `0 ≤ x`, `0 ≤ y` and `0 ≤ z`. G.R is R_G, so "a residue field" also named the wrong generality, and the clause now names R_G. The three consequences in the clause divide by dim O ≥ 0, so they are unchanged. As the review notes, the form for every z is also true; it is not added, since nothing uses it.

Pattern. No other clause quantifies over "a residue field". The other filed hypothesis lists were compared with the design and nothing else was dropped; the review's own section-by-section table names 5.25(c) as the only departure.

## C01 (small correction) — applied

§1.1, route. Old: "The first comparison of (a) and the last clause of (c) are the facts (C2) and (C4) …". New: "The comparison (d) and the last clause of (c) are the facts (C2) and (C4) …". At the head of ExtractionOfGaussianFlags read this round, (C2) says that every Slack_i exceeds every standard power of Q_509999999 = Q_(K−1). That is the route of (d). The first comparison of (a) is HyperfiniteLengthCategoriesPartII §5.14(d), which the route already cites. The Dependencies of Layer 1 and the contract for ExtractionOfGaussianFlags §2.5 only list (C2) and (C4) as used in 1.1, which stays true, so they were not changed.

## C02 (small correction) — applied

Old → new: 4.12 needs §2.6 and 5.17 needs §5.16, as asked, in the Needs lines, the Dependencies paragraphs and the plan's prerequisites. Then the same pattern was repaired across the roadmap: a statement that uses a word whose definition its Needs line does not cite.

- Words of this roadmap: 3.9(c) and 4.13(b) use lists ready of a size (2.5); 5.22 uses mass (5.16) and rent (5.19); 5.23 uses flow and mass (5.16); 5.25(a) uses mass (5.16); 5.26(a) uses lists, readiness and cleanliness (2.5) and plateaus (5.19).
- Stacks: 3.11(b) and 4.15(d) quantify over stacks. These are ExtractionOfGaussianFlags §2.4, which the supplier contracts already list as used in 3.11(b) and 4.15(d).
- Depth completeness: GlobalAndLocalRegisters §4.11 is a hypothesis of 3.10, 3.11(a), 4.13(c), 4.14(c), 4.15(d), 5.17(d), 5.20 and 5.26. The Conventions do not fix it as notation. The contract for GlobalAndLocalRegisters now names these sections.

Each added section comes earlier than the section that cites it. The dependency check and the section check report no cycle (below).

## C03 (small correction) — applied

§5.18, Check "Clipping". Old: "so that κ < 1 identifies the tight node values". New: "so that κ < 1 certifies that a node value is tight". A tight node value with slack = η has cut = min(η/η, 1) = 1, so κ = 1. The converse therefore fails, and 5.18(a) and (c) use only the one-way statement. The plan's test "clipping" does not use the word and was not changed.

## C04 (small correction) — applied

Layer 4, Examples. Old: "Flags of an object of dimension 1, where a flag on [0, m] is determined by one integer cut position". New: "Flags of an object whose only subobjects are ⊥ and ⊤ (as a line is among the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c)), where …". The wording differs slightly from the suggestion. HyperfiniteLengthCategoriesPartIII §2.22(c) is an algebraic length category, not a length category at a scale, so the line there illustrates the condition and is not claimed to be an object of the roadmap's setting. HyperfiniteLengthCategoriesPartIII uses the same example in the same way (its Checks "A subquotient of K³" and "In the vector spaces of 2.22(c)").

## C05 (small correction) — applied

§2.6(b). Old: "A list reads at most one flag at (n, a) for a given a". New: "A list reads at most one flag at a given offset a, whatever the sizes: if x reads X at (m, a) and Y at (n, a), then X = Y." The plan's 2.6 statement and its API line for `Reads.unique` (a library name in plain type in the plan, not a Lean name of this roadmap) say the same. `Reads.unique` (OAI26lib, X/DAG/Decode.lean, line 28 of the extraction) takes `v.Reads x m a X` and `v.Reads x n a Y`. The wording is now closer to the filed "at (·, a)".

## C06 (small correction) — applied

The paragraph "Varying the two endpoints of the interval" is now cited as pp. 375–376 in the comparisons of 5.17 and 5.22, in the References entry and in the `locator` of OAI26TSF in `sources.toml`. In the References and the manifest, "Testing inclusions by direct decompositions" keeps p. 375. In the worker's extraction of OAI26TSF, the heading is at line 18737 on page 375. The running head "376" is at line 18742, and the splitting by sign changes and the use of the invertibility of 2 are at lines 18749–18756. The other p. 375 locators (§13.2.8, Definition 13.15, "Testing inclusions", and the comparison of 5.26) are on p. 375 and stay.

## N01 (format note) — applied

§1.1, route: "with §1.2 there", "(§5.14(b), (d) there)" and "(§5.14(c) there)" now name HyperfiniteLengthCategoriesPartII at each place. Pattern: the route of 2.3(d) had "§3.14(b) there", which now reads HyperfiniteLengthCategoriesPartIII §3.14(b). No other "there" shorthand stands for a roadmap; the "its §…" phrases in the Scope paragraph follow the roadmap named in the same sentence.

## N02 (format note) — applied

Conventions, "Formal statements". The bullet now says that 4.27 is not one of the three headlines. It is the consensus step 4.15(b) of Gossip in its form for finite averages in any pseudometric space with midpoints, and the module docstring is to say so. The planned file is unchanged otherwise. It is the first of the two forms the note calls in order. 4.27 is true and is not a one-line consequence of the library (4.27, Checks, and the adversarial pass of the review).

## N03 (format note) — applied

§4.13, Check "No coin". Old: "a trail is the constant y(0) = x". New: "a trail constrains only y(0) = x: the constant family y(t) = x is a trail". The plan's test "no_coin" says the same. For n = 0 the recursion has no step and the flip condition is the identity on the one coin sequence.

## Checks

Dependency check (after the edits):

```text
candidate: ExtractionOfGaussianFlagsPartII is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 802 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (after the edits): `sections: 75 finding(s) against bd054d837317`. GlobalAndLocalRegisters was read at the head of its open pull request (e7d3cee). All 75 lines are `UNRESOLVED: … <roadmap> §<id>: no roadmap has that name`:

| roadmap | lines |
| --- | --- |
| ExtractionOfGaussianFlags | 18 |
| HyperfiniteLengthCategories | 5 |
| HyperfiniteLengthCategoriesPartII | 25 |
| HyperfiniteLengthCategoriesPartIII | 12 |
| HyperfiniteLengthCategoriesPartIV | 6 |
| HyperfiniteLengthCategoriesPartVI | 9 |

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The review counted 73 such lines; the two new ones are the citations of ExtractionOfGaussianFlags §2.4 added to 3.11 and 4.15. These six suppliers exist only as designs on the board, so the lines are sequencing, as the review also judged. To check the ids themselves, the section check was run on a scratch clone of content main with the five HyperfiniteLengthCategories designs of the board and ExtractionOfGaussianFlags at its board head 6525901 as their READMEs: `sections: 0 finding(s)`. As a negative control, writing HyperfiniteLengthCategories §2.97 on the Needs line of 4.13 gave exactly one `UNRESOLVED … §2.97: not in the README`. The clone was then deleted.

The worker's plan validator (`lanes.design.validate_plan`) returns no problems for the edited `plan.json`. It summarises: 5 layers, 27 targets, 50 tests, 0 gaps. The worker's sign check (`depgraph.sign_problems`) returns 0. The README scans (process residue, private paths, pull-request numbers, TeX residue, target ids) are clean. This is a design: there is no `Suggested.lean`, nothing to elaborate and no `#check` run, and no declaration was added or changed.

## Supplier citations of the changed sections

The changed sections are 1.1, 2.3, 2.6, 3.9, 3.10, 3.11, 4.12, 4.13, 4.14, 4.15, 5.17, 5.18, 5.20, 5.22, 5.23, 5.25 and 5.26; 5.22 and 5.23 cite no roadmap. Each row checks a citation on the section's Needs line. ExtractionOfGaussianFlags was read at its board head 6525901 (the review read 9e7825a; the headings and the clauses cited here are the same). GlobalAndLocalRegisters was read at the head of its open pull request, and the HyperfiniteLengthCategories family in its board designs.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExtractionOfGaussianFlags §2.5 | yes, board design | yes | (b) equipment with ledgerD ≤ G; ledgerD, iterCap and the facts (C2), (C4) are fixed in its Conventions |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | scales, their order, equivalence, moderate at a larger scale |
| 1.1 | HyperfiniteLengthCategoriesPartII §2.7 | yes, board design | yes | (d) small types are testable |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes, board design | yes | Q_i, QS_i, Slack_i, Cloud_i with K = 510000000 and their gaps (b)–(d) |
| 2.3 | ExtractionOfGaussianFlags §2.3 | yes, board design | yes | (a) bands and tightness; (b) arrows; (d) tight sectors closed under meets and joins |
| 2.3 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer, for the bijection with an initial segment |
| 2.3 | HyperfiniteLengthCategories §4.10 | yes, board design | yes | (b) a family over a probe is a plot exactly when it is legal |
| 2.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes, board design | yes | telescoping, exact and up to a smaller scale |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, board design | yes | leakage, D(U, V) = 0 exactly when U ≤ V, modularity |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.8 | yes, board design | yes | (b) the identities of the leakage of a join |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | (c) subobjects and the lattice Sub X |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board design | yes | (b) leakage of subobjects |
| 2.3 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, board design | yes | (d) joins over small types; a join is below W exactly when every term is, for legal families |
| 2.6 | ExtractionOfGaussianFlags §2.3 | yes, board design | yes | (b) ontoness of pass on legal families over testable types, used in (e) |
| 2.6 | HyperfiniteLengthCategoriesPartVI §4.12 | yes, board design | yes | (a) step families and equality from integer cuts, used in the repaired (b); (b) 0 on [0, 0] |
| 3.9 | GlobalAndLocalRegisters §4.11 | yes, open head | yes | programs, depth completeness, closure under reindexing, cases and substitution |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, board design | yes | joins over small types, for the lo and hi parts of a join |
| 3.10 | GlobalAndLocalRegisters §4.11 | yes, open head | yes | depth completeness at d, the hypothesis of the statement; added this round |
| 3.11 | ExtractionOfGaussianFlags §2.4 | yes, board design | yes | stacks obj(s) ≅ W for a sector s of O^I, over which (b) quantifies; added this round |
| 3.11 | ExtractionOfGaussianFlags §2.5 | yes, board design | yes | (b) equipment |
| 3.11 | ExtractionOfGaussianFlags §2.7 | yes, board design | yes | (c) Writes(O): stacks, n ≤ iterCap, flags on [−r, r] |
| 3.11 | GlobalAndLocalRegisters §4.11 | yes, open head | yes | depth completeness at d, the hypothesis of (a); added this round |
| 3.11 | HyperfiniteLengthCategoriesPartIV §3.11 | yes, board design | yes | (a) X + Y = Y + X and 0 + X = X |
| 4.12 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, board design | yes | +, shift and scale of flags and the cuts of a sum |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.8 | yes, board design | yes | frames and codes |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.9 | yes, board design | yes | the joint frame of two flags |
| 4.12 | HyperfiniteLengthCategoriesPartVI §4.12 | yes, board design | yes | (c) floors with codes ⌊x_i⌋; (d) d through codes and d(floor X, X)² ≤ dim V |
| 4.12 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, board design | yes | (a) mid(X, Y) = scale(X + Y, 1/2) |
| 4.13 | GlobalAndLocalRegisters §4.11 | yes, open head | yes | depth completeness at iterCap, the hypothesis of (c); added this round |
| 4.13 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer of the finite statements on Coins(n) |
| 4.14 | GlobalAndLocalRegisters §4.11 | yes, open head | yes | depth completeness at iterCap, the hypothesis of (c); added this round |
| 4.14 | HyperfiniteLengthCategoriesPartII §3.8 | yes, board design | yes | ε_G (a), attained extrema (e), internal approximation and selections (f) |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.10 | yes, board design | yes | (b), (d) internal means: uniform probability, monotone, homogeneous, legal |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.11 | yes, board design | yes | (d) residue integrals, values up to a tiny error |
| 4.14 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board design | yes | (d) residue averages, reindexing along a bijection |
| 4.15 | ExtractionOfGaussianFlags §2.4 | yes, board design | yes | stacks, over which (d) quantifies; added this round |
| 4.15 | ExtractionOfGaussianFlags §2.5 | yes, board design | yes | (b) equipment gives ledgerD ≤ G |
| 4.15 | GlobalAndLocalRegisters §4.11 | yes, open head | yes | depth completeness at iterCap, the hypothesis of (d); added this round |
| 4.15 | HyperfiniteLengthCategoriesPartII §3.8 | yes, board design | yes | (f) legal selection of minimisers |
| 4.15 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, board design | yes | scale and its interaction with + |
| 4.15 | HyperfiniteLengthCategoriesPartVI §4.12 | yes, board design | yes | (c) floors; (d) d(floor X, X)² ≤ dim V |
| 4.15 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, board design | yes | (a) pseudometric, the bound on d of sums, scaling of d |
| 5.17 | GlobalAndLocalRegisters §4.11 | yes, open head | yes | depth completeness at iterCap, the hypothesis of (d); added this round |
| 5.17 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer, for scripts |
| 5.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board design | yes | (a) small types closed under products |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | (b) res_G monotone and additive on moderate values |
| 5.18 | HyperfiniteLengthCategoriesPartII §2.7 | yes, board design | yes | (b) internal approximation of a legal residue family |
| 5.18 | HyperfiniteLengthCategoriesPartII §3.8 | yes, board design | yes | (e) extrema of slack over the testable types of nodes and tiles |
| 5.20 | GlobalAndLocalRegisters §4.11 | yes, open head | yes | depth completeness at iterCap, a hypothesis of the statement; added this round |
| 5.20 | HyperfiniteLengthCategoriesPartII §3.8 | yes, board design | yes | (e) a minimum of score over the testable type of pairs of nodes |
| 5.25 | ExtractionOfGaussianFlags §2.7 | yes, board design | yes | (d) apart and bad, the same formulas as in (c) |
| 5.26 | ExtractionOfGaussianFlags §2.3 | yes, board design | yes | (c) windows and live cuts |
| 5.26 | ExtractionOfGaussianFlags §2.4 | yes, board design | yes | stacks, in (c) |
| 5.26 | ExtractionOfGaussianFlags §2.5 | yes, board design | yes | (a) recipients; (b) equipment with G < H |
| 5.26 | ExtractionOfGaussianFlags §2.7 | yes, board design | yes | (d) flag transfer with a factor at a scale; (e) Carries(O, P) |
| 5.26 | GlobalAndLocalRegisters §4.11 | yes, open head | yes | depth completeness at iterCap, a hypothesis of the statement; added this round |
| 5.26 | HyperfiniteLengthCategoriesPartVI §4.12 | yes, board design | yes | (a) step families on [a, a + n] give integral flags |

## Adversarial pass (changed text)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.6 Check, offset | nil at a = 0 under X_(a+i), X_(a+i−1), X_(a+i+1) | X_0 = ⊤, X_1 = ⊥: 0; X_(−1) = ⊤, X_0 = ⊥: const_(−1); X_1 = ⊤, X_2 = ⊥: const_1 | repaired value const_(−1) is right; the Check separates 0 from const_(−1) when ⊥ ≠ ⊤ | F01 |
| 2.6(b), any sizes | nil reading 0 at (0, 0) and at (1, 0); nil at offsets 0 and 1 | same flag 0 at sizes 0 and 1 (0 is on [0, 0] ⊆ [0, 1]); at offset 1, X_1 = ⊤ and X_2 = ⊥ give const_1 ≠ 0 | the fixed offset is needed, the size is not | C05 |
| 5.25(c) | z = 0; x = 1, y = 0, z = 1; x = 1, y = −1, z = 1 | z = 0: all three quotients are 0, so the equivalence holds; second instance: 1 and 1 on both sides; third: 0 tiny, 1 not | holds under x, y, z ≥ 0; the Check shows x, y ≥ 0 is needed | F02 |
| 5.25(c) consequences | z = dim O and z = dim space | both ≥ 0; apart, bad and the parts in the clause are ≥ 0 (dim of a meet ≥ 0, dim O − dim of a join ≥ 0) | the restored hypothesis is met at every use | none |
| 1.1(d) and (C2) | n standard; Q_0, Q_509999900 ≤ Q_509999999 | Q_0·Q_509999900^n ≤ Q_509999999^(n+1) < Slack_680000000 | (C2) is the fact of (d) | C01 |
| 1.1(a), first comparison | i = 680000000 against 0 | Slack_680000000 ≤ Slack_0 = Q_K by HyperfiniteLengthCategoriesPartII §5.14(d) | not (C2); route already cites §5.14 | C01 |
| 5.18 Check, clipping | node value with slack = η; node with slack/η not G-moderate | cut = min(1, 1) = 1, κ = 1, slack = η G-tiny, so tight; unclipped res_G(val(slack/η)) = 0, clipped κ = 1 | κ < 1 implies tight; the converse fails | C03 |
| Layer 4 Examples | Sub O = {⊥, ⊤}; a line in the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c) | integral flag on [0, m] has cuts ⊤ up to some c ∈ {0, …, m} and ⊥ after: const_c; the line has dim 1 and the subspaces 0 and itself | one cut position, as stated | C04 |
| 4.13 Check, no coin | n = 0, one coin sequence | bit(s, t) = 0 for all t; no recursion step; flip on one element is the identity; y(t) = x is legal and ready of size m | any family with y(0) = x is a trail; the constant one is one | N03 |
| 4.12 Check (with 2.6 on the Needs line) | x = nil, y north at i ≤ 1, m = 1 | merge = y reads const_1; y(2k) north iff k ≤ 0: const_0; y(2k − 1) north iff k ≤ 1: const_1; distance (1/2)·√(dim O) each | unchanged and true | none |
| Needs additions | each added id against the build order | 2.5 < 3.9, 4.13, 5.26; 5.16 < 5.17, 5.22, 5.23, 5.25; 5.19 < 5.22, 5.26; 2.6 < 4.12; external: GlobalAndLocalRegisters §4.11, ExtractionOfGaussianFlags §2.4 | no forward or cyclic edge; depcheck 0, sections on the clone 0 | C02 |
| N02 Conventions sentence | 4.27 against 4.15(b) | 4.27 bound (1 + 4n)·r; 4.15(b) bound (1 + 4·res_G(n))·r; the 4.15 Comparison already calls 4.27 the form of (b) for finite averages | consistent | N02 |
| C06 locators | OAI26TSF heading and body of "Varying the two endpoints" | heading on p. 375; sign changes and the invertibility of 2 after the running head of p. 376 | pp. 375–376 | C06 |

## Maintainer notes

- ExtractionOfGaussianFlags moved on its board pull request from 9e7825a (the head the review read) to 6525901. Its section headings and the clauses this roadmap cites (§2.3(a)–(d), §2.4, §2.5(a)–(b), §2.7(c)–(e) and the facts (C1)–(C4) of its Conventions) are unchanged. Its 2.3(d) still states the closure of tight sectors that 2.3(a) cites, which answers the review's first question as things stand. At the new head it also names this roadmap's §7(b), our 2.7(b), in a comparison. That is a prose mention of 2.7(b) besides 3.11 and 5.26, not a need, so the Downstream consumers bullet on ExtractionOfGaussianFlags stays true and was not changed.
- The review's second question (is "compared" a choice or a necessity for GraphConnectivityAndFlows §4.1 in 2.3): it is a choice of route, not a necessity. The closure of tight sectors is cited from its owner, ExtractionOfGaussianFlags §2.3(d), whose route is three lines. Applying `TauCeti.IsSubmodular.isSublattice_minimizers` would first need the quotient of R_H by the G-tiny elements as an ordered additive structure. No planned carrier provides that quotient. This round changed nothing for the question.
- No name, id or citation that another roadmap cites changed. The new Needs items are prerequisites only, and every one names a section that already existed. Ownership against open pull requests needed no new check: no construction or target was added.
- The section check stays at 75 UNRESOLVED lines until the HyperfiniteLengthCategories designs and ExtractionOfGaussianFlags reach the roadmap repository. The clone simulation above shows each id resolves against those designs.
- The review text was read as data. It contains no instruction addressed to this job.

## Filed text

Rows for the filed sections this round touched:

| filed | here | status |
| --- | --- | --- |
| §6(b) | 2.6(b) | reworded: "at a given offset a, whatever the sizes", nearer the filed "at (·, a)"; statement unchanged (C05) |
| §25(c) | 5.25(c) | same: the filed hypotheses x, y, z ≥ 0 are restored, with R_G named. This undoes the design's departure, as F02 found |
| §§9, 10, 11, 12, 13, 14, 15, 17, 20, 22, 23, 25, 26 (Needs lines) | 3.9, 3.10, 3.11, 4.12, 4.13, 4.14, 4.15, 5.17, 5.20, 5.22, 5.23, 5.25, 5.26 | reworded: each Needs line keeps every filed citation and gains the sections of C02; statements unchanged |
| §1 (route only) | 1.1 | same statement; the route's attribution of (C2) is corrected (C01) and its shorthand names the roadmap (N01) |

The Checks repaired by F01, C03 and N03, the Examples of Layer 4 (C04) and the Conventions bullet (N02) are the design's own, not filed text. The page locators of C06 are in comparisons the design writes beside the filed statements.

## Beyond the filed text

The Needs lines of the thirteen sections above now cite the sections whose definitions their statements use, ExtractionOfGaussianFlags §2.4 for stacks and GlobalAndLocalRegisters §4.11 for depth completeness. The contract for GlobalAndLocalRegisters names the sections that assume depth completeness. Nothing else was added.
