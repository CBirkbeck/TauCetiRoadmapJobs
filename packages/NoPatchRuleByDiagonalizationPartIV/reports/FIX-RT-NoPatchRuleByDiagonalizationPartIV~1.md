# FIX-RT-NoPatchRuleByDiagonalizationPartIV~1

Repair of red-team round 1 (passes ~1a and ~1b, both of head 0c389ab) of the package `packages/NoPatchRuleByDiagonalizationPartIV`. Three findings (all P2): the two passes' F01 overlap and are settled once. Pass ~1a's two small corrections and two format notes, and pass ~1b's format note, are applied. The sections `## For the human reviewers` of both passes were read and change nothing.

## RT-NoPatchRuleByDiagonalizationPartIV~1a/F01, RT-NoPatchRuleByDiagonalizationPartIV~1b/F01 (P2) — applied

Old: 6.5 "Grids are panels" (area identities and G(n, m) a panel), owned here, "that part is to cite it"; 6.3 needs 6.5. New: 6.5 deleted; 6.3 takes G(n, m) from NoPatchRuleByDiagonalizationPartII §5.2 (`*Needs:* 6.1; NoPatchRuleByDiagonalizationPartII §5.2; NoPatchRuleByDiagonalization §§2.1, 3.2 and 3.4; …`); Scope and a new `### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII` contract cite it; plan gap `grids-are-panels` retired; `additions.json` empty.

**Evidence.** NoPatchRuleByDiagonalizationPartII is an open pull request that adds its folder (head 43e69c7). Its §5.2 "Grids are panels" defines the same G(n, m), with the same ports and partners, stubs pointing out of the rectangle, and terminal j at (0, j) for j < b ≤ m + 1. It proves the same three clauses: connected, a disk along ((0, 0), 0), …, ((0, b − 1), 0), and a panel with b terminals. Its `*Needs:*` are 1.1, 1.2 and NoPatchRuleByDiagonalization §2.1, plus 2.3 for its first Check only. Its §1.1(a), (c) are the area identities of the old 6.5(a). Its Downstream consumers name this roadmap for "the grids (5.2)", and it cites nothing of this roadmap. The filed text already has this as a citation: §6(c) reads "a panel by Part II §7", and "Owned elsewhere" lists "Part II §7 (grids are panels)". Part II's filed §7 "Grids are panels" is its §5.2 at that head, so the filed citation follows the text there.

**Why the section is deleted rather than kept as a citation stub (pass ~1b's variant).** The README rule for a target another roadmap states is that it "is deleted, not left as a '(removed)' stub", and is listed under Scope and ownership. Two searches confirm nothing cites the id 6.5 of this roadmap: `roadmaps grep 'PartIV.{0,30}6\.5'` ("no match on main or in any open roadmap pull request"), and a search of the board packages, including Parts V, IX and X, which have no README yet. The roadmap is not on main, so no published id is dropped. This is pass ~1a's "or drop the section".

**Every occurrence repaired.**
- Summary: a clause naming NoPatchRuleByDiagonalizationPartII; the layer guide.
- Conventions: Numbering (the sentence on 6.5) and Formal statements (the list of constructions not stated).
- Layer 6: its heading becomes "Grid realisations and the slab theorem"; its opening sentence; 6.3's statement and *Needs:*; the layer's Examples and Dependencies.
- Downstream consumers: the Part II bullet is deleted, since Part II is now a supplier.
- Scope and ownership: the Layer 6 bullet, plus a new "stated by other roadmaps" bullet for Part II §5.2 (with its §1.1).
- Supplier contracts: the NoPatchRuleByDiagonalization §2.1 bullet loses "6.5", and the new Part II subsection is added.
- References and `sources.toml`: DiskBasic.lean, cited only by 6.5, leaves the file lists.
- `Suggested.lean`: the module docstring and the Layer 6 section comment.
- Checks: 6.5's first Check, the order of the top terminals with b = 3 failing and b = 2 passing, is kept as a Check of 6.3 ("The order of the terminals"), recomputed below. Its second Check (b ≤ m + 1) is a hypothesis of the cited section and of 6.1.

**Plan.** In `design/plan.json` the `gaps` entry `grids-are-panels` is removed, together with the prerequisite `gap:grids-are-panels` of target 6.3. The board's plan check (`board.plan_change_problems`) allows this and requires it when a gap is retired; it returns `[]` here. Nothing else in the plan changed.

## RT-NoPatchRuleByDiagonalizationPartIV~1a/F02 (P2) — applied

Old: the second sentence of Layer 3 ("A joint derivation of the n low digits … needed only to return to all digits") and the Remark of 8.2 ("… by a procedure that bounds the left side above … hints … ordinary proof terms"). New: both are rewritten from the mathematics, with the same content, as follows.

- Layer 3: sums, differences and products are exact modulo 2^n, so 3.2 works on z|n with no size condition; a bound enters only where all the digits of a result are recovered from its lowest n + 2 (3.1), as in 3.3.
- 8.2: x < y follows from 8.1 when grades g preceding g′ below 10^5000 bound x ≤ v(g) and v(g′) ≤ y, or x ≤ 2^(v(g)) and 2^(v(g′)) ≤ y.

**Evidence.** Both header comments were read in the worker's cache. The module docstring of D/Bound.lean (OAI26lib, lines 14–22 of the worker's extraction of Bound.lean) runs, in order:
1. upper bounds on the left side and lower bounds on the right;
2. single monomials;
3. otherwise two to the power of a monomial;
4. hints;
5. an ordinary proof term.

The old Remark followed these clauses in the same order. The module docstring of D/DSLArithmetic.lean (lines 14–17 of its extraction) runs: a shared derivation of the low segment; iterated sums without intermediate size assumptions; a bound only on the final result. The old Layer 3 sentence followed it the same way.

The new Remark states two sufficient conditions as implications from 8.1. It names the recursion and its inputs (the identities of 8.2, elementary bounds for each operation, inequalities already proved) and says that the tactic is a means of proof with no target here. It drops the implementation detail about proof terms. The new Layer 3 sentence gives the reason, exactness modulo 2^n, and points to 3.1 and 3.3. No statement is added or removed.

**Pattern.** Every other prose passage that describes a library file was compared with that file's header (DSL, DSLLogic, DSLArithmetic, DSLGrid, DSLLift, BoundCore, Scale). Review ~1b found the others independent, apart from the four-word phrase "a fast weighted enumeration" (D/DSLGrid.lean). That phrase stays in the opening of Layer 6: it names the object, and its sentence is otherwise the README's own.

## RT-NoPatchRuleByDiagonalizationPartIV~1a/C01 (small correction) — applied

Old (6.4, Check "Weights beyond 1"): "|γ| ≤ 1 is forced, since the rules of a slab within a width have weights in {−1, 0, 1}". New: γ(a) is read as the weight s(κ_a(0)) of one state, in {−1, 0, 1}; without a bound the statement fails (below); larger weights come from enumerating more elements.

The α × {0, 1} example stays.

The counterexample: a one-point α presented by no bit, b = k = 0, and γ the constant M = 2^((w+10)·1296) + 1, which has cost 0. A slab within size 1296 and width w + 10 has at most (2^(w+10))^1296 choices of states, each contributing −1, 0 or 1, so its value is not M.

## RT-NoPatchRuleByDiagonalizationPartIV~1a/C02 (small correction) — applied

Old (6.2, Check "A computed realisation"): "three gates (the test, the digit γ_1 = [a = 1] and λ = [a = 2], …)". New: gates on the digits d₀, d₁: the test ¬(d₀ ∧ d₁), γ_1 = d₀ ∧ ¬d₁, λ = d₁ ∧ ¬d₀, equal to [a = 1], [a = 2] on the codes.

The Check on ∗ (next section) also says what the gates d₀, d₁ would give instead: −1 added at x = 1.

## RT-NoPatchRuleByDiagonalizationPartIV~1a/N01 (format note) — applied

Old: the Check "The output ∗" stood under 5.3 and used the example of the later 6.2. New: it stands under 6.2 as "The condition on ∗"; 5.3 has no Check, and the Examples paragraphs of Layers 5 and 6 follow the move.

The condition it drops, that the bit ∗ of v is 1, is part of 6.2's consistent pairs, so the Check tests 6.2. Listing 6.2 on 5.3's *Needs:* line, even for a Check only, would make a cycle (6.2 needs 5.3).

## RT-NoPatchRuleByDiagonalizationPartIV~1a/N02 (format note) — applied

Old (Conventions, Numbering): "Section N.m holds the statements that the later parts of this roadmap cite as §N(x) …". New: a section is cited by the id of its heading (1.3, 6.4, 8.2), no heading carries a letter, and the plan's lettered numbering is keyed to these ids (§1(c) is 1.3).

The note's own example writes this roadmap's name with a section sign; the bullet gives the bare ids instead, so that no tool reads a self-citation.

## RT-NoPatchRuleByDiagonalizationPartIV~1b/N01 (format note) — applied

Old (`Suggested.lean`, `PortMap.IsPanel`): one map r with `terminal v = some i ↔ v = r i`, a stub at each (r i, 0), a disk along them. New: Part II's form: `∀ i, ∃! v, terminal v = some i`, a stub at port 0 of every vertex with a terminal, a disk along every such r.

Part II §5.2 (`grid_isPanel`) is now cited, so the two can be matched at sight. In a scratch file, Lean proves the two forms equivalent for every port map and terminal map. The elaborated type of `IsPanel`, and with it those of `Slab` and `exists_slab`, are unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.3, citation of NoPatchRuleByDiagonalizationPartII §5.2 | hypotheses of §5.2 against 6.3's use; G(0, 2) with b = 3 by hand | §5.2 asks b ≤ m + 1, which 6.1 gives; ports 0 up, 1 right, 2 down, 3 left, the same as the messages of 6.3 (vertical 0, 2; horizontal 1, 3). Cell areas 0, wedge(u₀, u₁), 0, total wedge(u₀, u₁) = area(u₀, u₁, u₂) with u₂ = −u₀ − u₁ | covers the use | none |
| 6.3 Check, order of the terminals | m = 2, b = 3, flows vanishing below row 0 (any n); b = 2 | u₀ = (1, 0), u₁ = (0, 1): total 1, reversed list −1, so no panel; b = 2: u₁ = −u₀, area(u₀, −u₀) = 0 = area(−u₀, u₀) | true | added (from the old 6.5 Check) |
| 6.4 Check, weights beyond 1 | one-point α, no bit, b = k = 0, w = 0 and general w | size 6⁴ = 1296; choices ≤ 2^(10·1296) = 2^12960 at w = 0 < M = 2^12960 + 1; every hypothesis but abs(γ) ≤ 1 holds (fast at 0, constant digits cost 0) | refutes the statement without the bound | C01 |
| 6.2 Check, named gates | codes 00, 10, 01 and the word 11 | d₀ ∧ ¬d₁ = 0, 1, 0 = [a = 1]; d₁ ∧ ¬d₀ = 0, 0, 1 = [a = 2]; test 1, 1, 1 and 0 at 11; three consistent assignments (one per input word, unknown rows forced to the run by 5.1; 11 fails ∗) | true | C02 |
| 6.2 Check, the condition on ∗ | word 11 without the ∗ condition; indicator gates against d₀, d₁ | indicator gates: γ_1 = λ = 0, s = γ_0 = 1, value at 0 = 1 − 1 + 1 = 1; gates d₀, d₁: s = −1 at x = 1, value at 1 = 1 − 1 = 0, at 0 still 0 | true as now stated | N01, C02 |
| `PortMap.IsPanel` (new form) | Lean equivalence with the old form for all G, terminal; G(0, 0) with b = 0, 1; one terminal on two vertices | equivalence proved (scratch file, no error); b = 0: connected and disk along [] in both forms; doubled terminal: ∃! fails and the old form's ↔ fails | same predicate | 1b/N01 |
| Layer 3 opening (exact modulo 2^n) | x = 5, y = 7, n = 3; x = y = −1, n = 2; 1 and −1 at n = 0 | digits 101 + 111 give 001 = digits of 12 mod 8; 11 · 11 gives 10 = digits of 1 (9 ≡ 1 mod 4); 1 and −1 share z₀ = 1, so n + 2 digits are needed to recover (3.1) | true | F02 |
| 8.2 Remark, two sufficient conditions | x = T < B(1) = y; B(2) < N | g = (0, 0, 1, 1) precedes (0, 1, 0, 1); B(2) = 2^(v(0, 0, 1, 2)), N = 2^(v(0, 10⁶, 0, 1)), and (0, 0, 1, 2) precedes (0, 10⁶, 0, 1) below 10^5000 (b: 0 < 10⁶, t = 1, e = 2 ≤ h), so B(2) < N as in 8.1(b) | true | F02 |
| Contract From NoPatchRuleByDiagonalizationPartII §5.2 | its text at 43e69c7 | ports, partners, terminals and the three conclusions as quoted in the contract | same | added |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | NoPatchRuleByDiagonalizationPartII §5.2 | yes (head 43e69c7) | yes | G(n, m) with terminals (0, j), j < b ≤ m + 1, connected, a disk along the first b top stubs, a panel with b terminals |
| 6.3 | NoPatchRuleByDiagonalization §2.1 | yes (head 665c444) | yes | panels with b terminals for every b ∈ ℕ |
| 6.3 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules with integer weights, smallness |
| 6.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | slabs, size, width and value |

## Checks run

- **Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartIV/Suggested.lean`, run from the content checkout, took 3.9 s. It gave 6 warnings "declaration uses `sorry`", at lines 145, 275, 303, 328, 370 and 398 (the six headline theorems), and no error. The file imports Mathlib modules only, so no `TauCeti.*` build was needed.
- **`#check @`.** A scratch copy with `#check @` for all 38 declarations elaborates with no error. Every elaborated type equals the worker's earlier record, compared whitespace-normalised: 38 of 38 identical. The scratch equivalence proof for `IsPanel` elaborates with no error.
- **Dependency check** (the brief's command):

      moved: NoPatchRuleByDiagonalizationPartIV moved in the merge order from #548 to #550, right after its last supplier NoPatchRuleByDiagonalizationPartII; checked as moved (the worker moves it there when it submits)
      depcheck: 80 roadmaps, 295 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line. The `moved:` line is the new supplier edge to NoPatchRuleByDiagonalizationPartII, which sits at #550; it takes nothing from this roadmap.
- **Sections check** (the brief's command):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
      sections: 0 finding(s) against 57ecdb309a17 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Full gate on a scratch copy** (README, Suggested.lean, metadata): every check is 0 except two artefacts of the copy.
  - `git=1`: the copy is not a repository.
  - `depcheck=1`: "UPWARD: NoPatchRuleByDiagonalizationPartIV (#549) -> NoPatchRuleByDiagonalizationPartII (#551)". This gate runs depcheck without `--movable`; the brief's `--movable` run above reports the same edge as `moved:` with 0 problems.

  Its section check is unavailable on the copy, and was run above.
- **Worker checks.**
  - `depgraph.sign_problems` on the README: `[]`.
  - `board.plan_change_problems` (head plan against the new plan): `[]`.
  - `lanes.package.gap_reference_problems`: `[]`.
  - `additions.package_problems`: `[]`.
- **`roadmaps resolve`** on the README: no cross-roadmap citation and no Lean name found nowhere (main 98ca6af, 451 open heads).

## For the maintainer

- **Merge order.** This roadmap now consumes NoPatchRuleByDiagonalizationPartII §5.2, so its pull request waits for Part II (#7944, a new folder) to merge. The worker moves it from #548 to right after Part II. Part II's own Downstream consumers already name this roadmap for "the grids (5.2)". Neither text now asks the other to cite it, and nothing changes in Part II.
- **Plan.** `design/plan.json` keeps target 6.5 and the consumer row "NoPatchRuleByDiagonalizationPartII: 6.5: grids as panels, moved down from its plan". Both lie outside `gaps`, which is all a fix may edit, so they describe the accepted design, not the README. Target 6.3 still lists `target:6.5`; only its `gap:grids-are-panels` prerequisite was retired with the gap.
- **Names other roadmaps cite.** None changed. Section 6.5 had no Lean name and is cited nowhere (checked on main, at the open heads and in the board packages). `PortMap.IsPanel` keeps its name and type.
- **Ownership against open work.** Grids as panels are owned once, by NoPatchRuleByDiagonalizationPartII §5.2. Its §1.1 owns the identities of the area form. Nothing else of this roadmap was re-examined: the reviews found no other second owner.
- **No source fetched.** The two header comments compared for F02 were already in the worker's cache from the review.

## Beyond the filed text

- 6.3 cites NoPatchRuleByDiagonalizationPartII §5.2 and NoPatchRuleByDiagonalization §2.1 on its *Needs:* line.
- 6.3 gains the Check "The order of the terminals" (the b = 3 and b = 2 instances, from the deleted 6.5).
- The 6.2 Checks name the three gates and add "The condition on ∗", moved from 5.3.
- The 6.4 Check states a counterexample without the bound abs(γ) ≤ 1.
- The supplier contract `From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII` (§5.2) is new.
- `PortMap.IsPanel` is written in Part II's form.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §6(c), "a panel by Part II §7" | 6.3 | cited: NoPatchRuleByDiagonalizationPartII §5.2. The filed Part II §7 "Grids are panels" has its text at §5.2 at Part II's head (#7944, 43e69c7), and the citation follows it there. The cited statement is the filed one: G(n, m) with terminals (0, j), j < b, is a panel. |
| Owned elsewhere, "Part II §7 (grids are panels)"; §6 Needs, "Part II §7"; Roadmaps cited | Scope and ownership; Exact supplier contracts; 6.3 *Needs:* | cited: NoPatchRuleByDiagonalizationPartII §5.2 (as above) |
| §6 Check (computed), the realisation of {0, 1, 2} | 6.2, Checks | same: three consistent row assignments and the values 0 and 1. The three gates are now named (C02). |
| §8(b), Remark | 8.2, Remark | reworded: a passage that followed the library's header comment, now in the README's own words with the same content (F02) |

## Doubts about the filed text

None.
