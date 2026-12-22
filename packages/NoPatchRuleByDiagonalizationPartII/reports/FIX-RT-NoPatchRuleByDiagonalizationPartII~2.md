# FIX-RT-NoPatchRuleByDiagonalizationPartII~2: report

Two red-team passes, ~2a and ~2b, were run on head 189c723. Both accept the roadmap and raise no finding.

Each pass raises the same two items:
- C01, a small correction: two additions take the id PlanarMaps §1.8.
- N01, a format note: some Checks use sections that their *Needs:* lines do not list.

The same items are settled once, below. Neither is disputed. `Suggested.lean`, the addition and the manifest are unchanged. The only edits are to the README: three Checks, five *Needs:* lines and three Dependencies paragraphs.

## RT-NoPatchRuleByDiagonalizationPartII~2a/C01, RT-NoPatchRuleByDiagonalizationPartII~2b/C01 (small correction) — applied

**Old → new.** No edit, as both remarks say: "Nothing to change now." The addition keeps PlanarMaps §1.8, which is the next free id of PlanarMaps Layer 1 on main. Whichever of the two additions merges second renumbers its unit and its citations.

**Verified at this round.**
- PlanarMaps on main (8321726) ends Layer 1 at `### 1.7 Plane trees as maps`.
- The open head of EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3) still adds `### 1.8 Deleting and contracting an edge`.
- The worker's additions check (`additions.package_problems`) accepts the unit at 1.8 and returns `[]`. The brief has the worker refuse any id other than main's next free one, so 1.8 cannot be changed pre-emptively.
- EdgeSeparatorsOfMinorSparseGraphs is earlier in the merge order and supplies 4.3 and 4.4, so it is expected to merge first. The worker then applies this unit under the next free id and makes the README's citations follow it: 11 lines and 3 docstrings, as ~2a lists them.
- Scope already tells the two sections apart by title.

## RT-NoPatchRuleByDiagonalizationPartII~2a/N01, RT-NoPatchRuleByDiagonalizationPartII~2b/N01 (format note) — applied

**Old → new.**
- 2.2: "(2.3, Checks)" is replaced by a witness of its own: the indicator of (v, 1), and a flow with areas 1 and −1.
- 4.1 and 4.3: "grid … of 5.2, limited by 0" is replaced by a limitation computed in place: closed flows form a line (4.1); 2.3(c) at b = 1 with 1.2(d) (4.3).
- 2.5, 4.3, 4.4, 5.1 and 5.2: the needs used only by Checks are listed, both on *Needs:* lines and in the Dependencies.

**The two repairs the reviews offer, and which one each Check takes.**
- **2.2, made self-contained.** Listing 2.3 on the *Needs:* line of 2.2 makes a cycle, because 2.3 needs 2.2. A scratch copy confirms it: the section check reports `CYCLE: NoPatchRuleByDiagonalizationPartII.2.2 -> NoPatchRuleByDiagonalizationPartII.2.3 -> NoPatchRuleByDiagonalizationPartII.2.2 (…README.md:155; …README.md:178)`, which blocks. The Check now shows from 2.2(b) itself that the map is not a disk:
  - the indicator of (v, 1) lies in C but does not follow the boundary, since c(φ t_0) = 1 and c(t_1) = 0;
  - directly, the flow (1, 0), (0, 1), (−1, −1), (0, 0) has total area 1, while its values along t have area −1.
- **4.1 and 4.3, made self-contained.** Writing "5.2 (Check only)" here would make two sections of Layer 4 need a section of Layer 5, while 5.1 needs 4.3. Each of the two layers would then stand before the other, and the structure graph would show 4.3 depending on 5.2, which its theorem does not.
  - The square of 4.1 is defined in the Check. It is connected, with four edges on four vertices, so its closed rational flows form a line; the vectors of a closed flow with values in ℚ² are parallel, and it is limited by 0.
  - The grid of 4.3 is described in the Check. Its counts give #V − E + F₀ = 1 at the stub ((0, 0), 0), so by 2.3(c) with b = 1 it is a disk and a panel with one terminal, and by 1.2(d) it is limited by 0.
  - 2.3 already lies upstream of 4.1 and 4.3 through 3.2. "2.3 (for the first Check only)" is added to the *Needs:* line of 4.3.
  - "The grid G(1, 1) of 5.2" stays in 4.1, and "the grid G(n, m) of 5.2" in 4.3, only as names for the same maps. Neither Check now uses a result of 5.2.
- **5.1 and 5.2, Check-only needs listed.**
  - 5.1 uses one-row grid panels from 5.2, a later section of the same layer that does not need 5.1. The line now reads "5.2 (for the Checks only)".
  - 5.2 compares its first Check with 2.3. The line now reads "2.3 (for the first Check only)".
  - This form is the one main uses: LinearHyperbolicCauchyProblems writes "§4.2 (the first Check only)", and WeakFactorizationOfBirationalMaps writes "6.3 (used by the Check only)".

**Repairing the pattern.** I scanned all 49 Checks for ids of this roadmap and of other roadmaps that their section's *Needs:* line lacks. The scan found the five the reviews name, and two more:
- the second Check of 2.5 ("not ordered, not a disk, as in 2.3"): its *Needs:* line now reads "2.3 (for the second Check only)";
- the first Check of 4.4 ("as PlanarPricesInPositiveCharacteristic §2.2 (Checks) finds"): its *Needs:* line now ends "PlanarPricesInPositiveCharacteristic §2.2 (for the first Check only)". This adds no new supplier, since 1.2, 4.1 and 4.3 already cite that section.

The Checks of 1.2 and 3.1 cite NoPatchRuleByDiagonalization §2.1 (Checks), which their *Needs:* lines already list.

**Dependencies paragraphs.**
- Layer 2: "2.5 uses 2.2 and 2.4, and 2.3 for its second Check."
- Layer 4: a new sentence, "For its first Check, 4.3 also uses 2.3." 4.4 gains "and PlanarPricesInPositiveCharacteristic §2.2 for its first Check".
- Layer 5: "For their Checks, 5.1 also uses 5.2, and 5.2 uses 2.3."

The own ids stand in sentences of their own, so the sign check does not read them as ids of another roadmap.

## Checks run

- **Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartII/Suggested.lean`, run from the content checkout, exits 0. It gives exactly 7 warnings `declaration uses 'sorry'`, at lines 150, 208, 236, 247, 260, 303 and 357, and no other message. The file is unchanged this round, so the 39 elaborated signatures supplied for the round still hold. No `#check @name` comparison was needed, because no declaration changed.
- **Dependency check:**
  ```text
  depcheck: 80 roadmaps, 295 edges, 0 problem(s)
  ```
  There is no UPWARD, CYCLE or moved line. The reviews saw 79 and 286 against an earlier main.
- **Section check:**
  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
  sections: 0 finding(s) against 8321726d2cf8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Worker checks.** `depgraph.sign_problems` (with the four open heads) returns 0 problems. `additions.package_problems` returns `[]`.
- **Negative control.** The cycle for 2.2 above was found on a scratch copy. The package README has no such line.

## Adversarial pass on the changed text

All values are exact rational arithmetic, from the scripts `gridcheck.py` and `formcheck.py` in the job scratch, run with `python3 -I`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.2 Check: the dimensions | one vertex, four stubs, t = ((v,0),(v,2),(v,1)) | A: only x(v,3) = 0 is forced, dim 3; C: only c(v,0) = c(v,3), dim 3; 3 + 1 = 3 + 1 | as stated | none |
| 2.2 Check: the boundary condition fails | the indicator of (v,1) | in C (0 = 0 at the one constraint); c(φ t_0) = c(v,1) = 1, c(t_1) = c(v,2) = 0 | not a disk by 2.2(b) | new witness |
| 2.2 Check: direct flow | (1,0), (0,1), (−1,−1), (0,0) at the ports 0–3 | vertex sum (0,0); the stub (v,3) off t carries 0; total area 1 − 1 + 1 = 1; along t: −1 + 1 − 1 = −1 | not a disk; agrees with the filed §2 Check ("opposite numbers") and the 2.3 Check | new witness |
| 4.1 Check: the square is limited by 0 | G(1,1) | closed ℚ-flows: dim 1 = E − #V + 1 = 4 − 4 + 1; area form on them: rank 0; a closed ℚ²-flow is z·(α, β), every wedge 0 | limited by 0 | new derivation |
| 4.1 Check: negative control on "a line" | the one-vertex torus | closed ℚ-flows (s, t, −s, −t), dim 2, form rank 2 (4.4 Check) | the line argument needs dim ≤ 1, as written | none |
| 4.1 Check: arcs | G(1,1), singletons, S all four | the sum of the list lengths = 8 = arcs (computed 8) | agrees | none |
| 4.3 Check: the counts | G(n, m), n, m ≤ 3 (16 grids) | #V = (n+1)(m+1); E = 2nm + n + m; F = nm + 1; cycles avoiding ((0,0),0) = nm; #V − E + F₀ = 1 in all 16; ((0,0),0) on the outer cycle | as stated | new derivation |
| 4.3 Check: disk at b = 1 by 2.3(c) | the same 16 grids | connected; b = 1, so the order condition is empty (2.3 Check "b = 1"); ((0,0),0) a stub with terminal 0 | a panel with one terminal | new derivation |
| 4.3 Check: limited by 0, directly | G(n, m), n ≤ 2, m ≤ 3 (12 grids) | closed-flow dimensions 0, 0, 0, 0, 0, 1, 2, 3, 0, 2, 4, 6; area-form rank 0 in all 12 | agrees with 1.2(d) and 5.2 | none |
| 4.3 Check: arcs | 16 grids; G(2,3) | arcs = 2(2nm + n + m) in all; G(2,3): 17 edges, 34 arcs, 34 ≤ 109·12 = 1308 | agrees | none |
| 4.3 Check: degenerate grid | G(0,0) | 1 − 0 + 0 = 1; one vertex with terminal 0 at a stub: a panel; 0 arcs | agrees with 5.2 Check "The smallest grid" | none |
| 5.2 Check: "as 2.3 predicts" | the order of the top stubs on the outer φ-cycle, n, m ≤ 3 | met in the order 0, 1, …, m from ((0,0),0) in all 16 | the comparison holds | Needs lists 2.3 |
| 2.5 Check: "as in 2.3" | t = (0,2,1) on one vertex | 2.3's Check: a disk exactly for cyclic port order; 2.5's Check: not ordered | consistent | Needs lists 2.3 |
| 4.4 Check: "as PlanarPricesInPositiveCharacteristic §2.2 (Checks) finds" | its Check "Areas at one vertex" at 36ed10d | there: area x₁y₂ − x₂y₁ (half ours), limited by 2, not by 1; here: 2(st′ − ts′), rank 2 | agrees, with the factor 2 the Conventions note | Needs lists it |
| the new Needs edges | the section graph | 2.5 → 2.3 → 2.2 → 2.1 → 1.2 → 1.1; 4.3 → 2.3; 5.1 → 5.2 → 2.3; none returns; the section check gives 0 | no cycle | none |

## Supplier citations of the changed sections

The heads are the ones the reviews read: 571f6d5, 665c444, 36ed10d and 35a6ed3, and main at 8321726. I reopened the cited headings this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | PlanarMaps §1.5 | main, `### 1.5` | yes: over 𝔽₂, dim Z = E − V + 1 and the face boundaries span dimension F − 1 | unchanged; comparison |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | #7654 at 36ed10d, `### 2.2 Local certificates on port maps` | yes: limited maps, connected partitions, arcs | unchanged |
| 4.3 | NoPatchRuleByDiagonalization §4.1 | #7807 at 665c444, `### 4.1 The seven classes` | yes: (SR) named | unchanged |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | 36ed10d | yes: (b) Sparse with 200(#S + k) | unchanged |
| 4.3 | NoPatchRuleByDiagonalization §2.2 | 665c444, `### 2.2 Combinatorial maps and minors` | yes: (b) at most 100(#s + k) edges of the minor | unchanged; comparison |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | #7764 at 35a6ed3, `### 1.1 Connected families and minor-sparsity` | yes: (c, k)-minor-sparsity, labelled form | unchanged; comparison |
| 4.4 | PlanarMaps §§1.2 and 1.5 | main | yes: `eulerChar`, `genus`, `IsPlanar`; the two counts | unchanged |
| 4.4 | PlanarMaps Layer 1 (the addition, §1.8) | `additions/maps-with-stubs-and-discs-with-a-boundary.md` | yes: χ = χ(M°) + 2z, the dichotomy | unchanged |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §§3.1 and 3.4 | 35a6ed3, `### 3.1`, `### 3.4` | yes: rotation genus; (3, 2g)-minor-sparsity | unchanged |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.2 (first Check only) | 36ed10d, Check "Areas at one vertex" | yes: the one-vertex torus limited by 2 and not by 1, with half our area | new, Check only |
| 5.1 | NoPatchRuleByDiagonalization §§1.3 and 2.1 | 665c444, `### 1.3 Scales`, `### 2.1 Flows and the area identity` | yes | unchanged |
| 5.2 | NoPatchRuleByDiagonalization §2.1 | 665c444 | yes: panels for every b | unchanged |

## Ownership

No new object or statement is introduced. The square and the grid in the Checks of 4.1 and 4.3 are the maps of 5.2, which this roadmap owns. 2.3(c) and 1.2(d) are its own sections.

## For the maintainer

- **No Lean name, section id or heading changed.** No other roadmap's citation is affected.
- **New Check-only edges inside the roadmap:** 2.5 → 2.3, 4.3 → 2.3, 5.1 → 5.2 and 5.2 → 2.3. 4.4 gains one Check-only citation of PlanarPricesInPositiveCharacteristic §2.2, already a supplier. There is no edge from Layer 4 into Layer 5.
- **The two additions to PlanarMaps Layer 1** (C01) still share the id 1.8. The second to merge renumbers its addition and its citations.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2 (Check) | 2.2 Check "The count alone does not decide"; 2.5 Check "Out of order" | reworded: the 2.2 Check now carries its own witness (agreeing with the filed "opposite numbers") instead of pointing to 2.3; 2.5's *Needs:* line lists 2.3 for its Check. Statements unchanged |
| §5 (Check) | 4.3 Check "Grids"; 4.1 Check "A square of singletons" | reworded: the filed "the grid G(n, m) of §7 is a panel, hence Limited 0" now derives the panel with one terminal from 2.3(c) (filed §2(e)) at b = 1, and limitation by 0 from 1.2(d), instead of using 5.2 (filed §7); the grid, the arc count and the bound are as before. Statements unchanged |
| §5 Comparison (ii) | 4.4 Check | same; its *Needs:* line lists PlanarPricesInPositiveCharacteristic §2.2 for the Check |
| §6 | 5.1 Checks | same; its *Needs:* line lists 5.2 for the Checks |
| §7 (Check, "as §2(e) predicts") | 5.2 Check "Small grids" | same; its *Needs:* line now lists 2.3 for the Check, which the filed Needs ("§1; Part I §4(a)–(c)") did not |

## Beyond the filed text

- The 2.2 Check names the element of C that fails to follow the boundary, and the flow of areas 1 and −1.
- The 4.1 and 4.3 Checks compute the limitation of the square and of the grids from sections before them.
- Five *Needs:* lines and three Dependencies paragraphs mark what is used by Checks only.
