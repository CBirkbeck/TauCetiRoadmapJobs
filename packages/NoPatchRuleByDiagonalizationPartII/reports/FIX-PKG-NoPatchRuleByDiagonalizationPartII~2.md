# FIX-PKG-NoPatchRuleByDiagonalizationPartII~2: report

The review `REV-PKG-NoPatchRuleByDiagonalizationPartII` (head 1c1a1ca) lists five findings, F01–F05, all P2. Its body also calls them R01–R05. It lists one small correction, C01. Four findings are applied. F04 cannot be settled in this package. C01 asks for no edit (see "For the maintainer").

## F01 (P2) — applied

Old: `PortMap.sparse_of_limited : G.Limited k → G.Sparse k`, which gives only 200(#S + k).
New: `PortMap.card_arcs_le_of_limited` (`packages/NoPatchRuleByDiagonalizationPartII/Suggested.lean:247`). For G limited by k, every partition p into connected blocks over a finite `I`, and every `S`, it concludes `(G.arcs p S).card ≤ 109 * S.card + 54 * k`. README 4.3 now states this bound as its target, with the 200-bound as a consequence (F02).

Pattern: 5.1(c) also stated a sharper bound than its Lean, one test per cable. `limited_of_isCableAssembly` now concludes `G.Limited (2 ^ L * L / 2)`, and the README sentence and Summary follow.

## F02 (P2) — applied

PlanarPricesInPositiveCharacteristic §2.2(a)–(b) (#7654 at 36ed10d) states the two classes, and its Scope owns §2.2. NoPatchRuleByDiagonalization §4.1 (#7807 at bc4377d) plans only their routes for this part. Both are earlier in the merge order.

- 3.2(b) and 4.3 now cite those statements as following from 3.2(a) with 3.1, and from the 4.3 bound. They are no longer targets here.
- `PortMap.exists_nodup_openLift` and `sparse_of_limited` are deleted, and so are the definitions `PortMap.OpenLift` and `PortMap.Sparse`, which nothing else used.
- The Summary, Conventions, Scope and the module docstring follow.

## F03 (P2) — applied

Old docstring of `IsCableAssembly`: "It determines `G`, and when every … is a panel the join … satisfies it."
New: "When every `(Gp p, terminal p)` is a panel, it determines `G`, and the join … satisfies it; without that hypothesis it need not determine `G`."

The README 5.1 Lean sentence now says "which determines it when every (G_p, terminal_p) is a panel". The review's counterexample is added as the 5.1 Check "Uniqueness needs panels".

## F04 (P2) — not actionable in this package: the worker's gate refuses any mention of SurfaceTopology, a name on the project's dropped-names list

The finding asks to restore the filed comparison citations "SurfaceTopology Layer 5 item (vii), Layer 7" (filed §2 Comparison) and "Layer 10" (filed §5 Comparison (iii)).

The project's dropped-names file lists SurfaceTopology. The tool's configuration describes it as names "our roadmaps never cite …: the gate refuses a mention". The gate's `dropped` check counts every mention, a comparison included. It refused exactly these two lines at the package stage (`dropped=2`, PKG report). This brief also lists SurfaceTopology among roadmaps never to cite.

The README therefore keeps the mathematics of those comparisons without the name: the 4.4 Comparison, and "Not proved and not used" in Scope. Re-pointing them to another roadmap is forbidden by the filed-text rules. The review itself says that this conflict needs a maintainer decision. The decision lies outside this package: an exception to the dropped-names list, or a waiver of the filed citation.

## F05 (P2) — applied

Old route of 5.1(b): "Every G_p is connected and, for n ≥ 1, nonempty, as it has terminals; … by 1.3(b) and (a)."

New: for L = 0 there is one processor and no cable, so the assembly is connected by 1.3(a), the empty panel at a = 0 included. For L ≥ 1 and n ≥ 1, a + L·n ≥ 1 gives each piece a vertex, and 1.3(b) applies. The L = 0 Check now records the empty panel.

## Checks run

- **Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartII/Suggested.lean`, run from the content checkout: exit 0. There are exactly 7 warnings, `declaration uses 'sorry'`, one per headline theorem (8 before, less the two class theorems, plus the new bound). There is no other message.
- **`#check @name` of all 37 declarations**, in one scratch copy. Every elaborated type carries the binders its README statement has:
  - `card_arcs_le_of_limited`: `[Fintype V]`, `G.Limited k`, `[Fintype I]`, `G.IsConnectedPartition p`, every `S`;
  - `limited_of_isCableAssembly`: the panel hypothesis `hp` and `IsCableAssembly`, with conclusion `G.Limited (2 ^ L * L / 2)`.

  Nothing changed after the check.
- **Dependency check:**
  ```text
  depcheck: 75 roadmaps, 267 edges, 0 problem(s)
  ```
  No UPWARD, CYCLE or moved line. The PKG round had 74 roadmaps and 265 edges; the restored Part I signs (below) add the edges.
- **Section check:**
  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at bc4377d); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
  sections: 0 finding(s) against 8ad636a60614 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Full gate on a scratch tree** holding README, `Suggested.lean` and `metadata.toml`: every count is 0 (`dropped=0`, `readme-ids-missing=0`, `statement-hygiene=0`) except `git=1`. That one is an artefact of the scratch tree, which is not a git repository.
- **Worker checks.** The sign check (`depgraph.sign_problems`) gives 0 problems. The additions check (`additions.package_problems`) gives `[]`.
- **Names.** No README name of this roadmap is undeclared, and every Lean name appears in the README. The deleted names occur nowhere in the package. `roadmaps grep` and a board search find no other roadmap or package citing them.

## Adversarial pass on what changed

Exact rational computations, in `cable_check.py` in the job scratch (Python `fractions`, run with `-I`).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.3 / `card_arcs_le_of_limited` | G(1,1) and G(2,3) with singleton blocks, k = 0; S empty; V empty | arcs 8 ≤ 436 and 34 ≤ 1308 (the 200-bound gives 800 and 2400); S = ∅: 0 ≤ 54k; V = ∅: 0 arcs | holds | new Lean headline |
| 4.2 averaging behind 109·#S + 54k | #I = 3, l(i) = (a, b); #I = 4, l(i) = (a, b, c) | 27·2 = 54 ≤ 54·1 + 27 = 81; 81·3 = 243 ≤ 54·3 + 81 = 243 (equality at odd length) | constant 109 = 2·54 + 1 confirmed | none |
| 4.3 "The two constants" Check | #S = 4, k = 0; the general difference | 436 vs 800; 200(#S + k) − (109#S + 54k) = 91#S + 146k ≥ 0, zero only at #S = k = 0 | holds | Check rewritten |
| 5.1(c), one test per cable | (L,n,a) ∈ {(0,1,0),(0,2,1),(1,1,0),(1,2,1),(2,1,0),(2,2,0),(2,2,1),(2,1,1),(3,1,0)}, one- or two-row grid panels, reversed wiring | the 2^L·L/2 tests (0, 1, 4, 12) kill the form on closed flows in 9/9 | holds | Lean bound `2 ^ L * L / 2` |
| 5.1(c), do the tests matter | same; also (3,1,1), (2,3,0), (3,2,0) | with no test the form vanishes for every L ≤ 2 instance; at L = 3, (3,1,0), (3,1,1), (3,2,0) it has rank 2 (closed-flow dimensions 5, 5, 17), and the 12 half tests make it vanish | the old "Half the tests" Check listed only instances where no test is needed | Check rewritten with L = 3 |
| 5.1 reversal control | (2,2,0), unreversed vs reversed | form rank 2 vs 0; 8 tests: fail vs hold | as the Check says | none |
| 5.1(b), L = 0 | a = 0, n = 1, empty panel | 0 + 0·1 = 0 terminals, 0 vertices; the assembly is the empty map, connected | statement holds, old route false | route split (F05) |
| 5.1(b), L ≥ 1 | n ≥ 1, any a | a + L·n ≥ 1, so each piece has a vertex | holds | none |
| `IsCableAssembly` uniqueness | L = n = 1, a = 0; two all-stub vertices with terminal 0 at processor 0, none at processor 1 | 6 darts fixed by the second clause; the two port-0 darts are either both fixed or exchanged: 2 involutions | not unique without panels | docstring; Check added |
| `IsCableAssembly` under panels | panels at every processor | each cable terminal sits at exactly one vertex, so the first clause fixes every cable stub and the second every other dart; a non-cable dart cannot map to a cable stub, which is a stub of its panel | unique, and the join satisfies it | none |
| 3.2(b) as a consequence | one vertex with four stubs, S = {(v,0),(v,2)} | the list ((v,0),(v,2)) with R = id; flows (a, 0, −a, 0), total area 0 = area(a, −a) | open lift along it, as PlanarPricesInPositiveCharacteristic §2.2(a) states | cited, no Lean |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | PlanarPricesInPositiveCharacteristic §2.2 | #7654 at 36ed10d | yes: (a) open lifts for every finite connected map and every set of stubs | owner of the statement (F02) |
| 3.2 | NoPatchRuleByDiagonalization §4.1 | #7807 at bc4377d | yes: (OL) names PlanarPricesInPositiveCharacteristic §2.2(a); "Its route is planned for Part II" | |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | #7654 at 36ed10d | yes: (b) limited by k implies sparse up to k, at most 200(#s + k); the outline gives no 109 | owner of the statement (F02) |
| 4.3 | NoPatchRuleByDiagonalization §§2.2, 4.1 | #7807 at bc4377d | yes: §2.2(b) minor with at most 100(#s + k) edges; §4.1 (SR) | |
| 5.1 | NoPatchRuleByDiagonalization §§1.3, 2.1 | #7807 at bc4377d | yes: scales, processors, neighbours; flows exposed on any list, panels with any b, 0 included | |

## For the maintainer

- **Signs on Part I citations restored.** The package round wrote Part I's ids bare on *Needs:* lines and in Dependencies (`NoPatchRuleByDiagonalization 2.1`), because the section check could not read Part I then. Part I is now open pull request #7807, which the check reads. So the 14 lines are back in the brief's form, `NoPatchRuleByDiagonalization §2.1`; only `§` was added.
  - With the signs, the section check reads Part I at bc4377d, with 0 findings.
  - The sign check gives 0 problems, and depcheck finds 75 roadmaps and 267 edges.
- **Lean names that changed.**
  - Deleted: `PortMap.exists_nodup_openLift`, `PortMap.sparse_of_limited`, `PortMap.OpenLift`, `PortMap.Sparse`.
  - Added: `PortMap.card_arcs_le_of_limited`.
  - Changed conclusion: `limited_of_isCableAssembly`, now `2 ^ L * L / 2`, which implies the former `2 ^ L * L`.

  No roadmap on main, at an open head or in the board's packages cites any of them. The README section ids are unchanged, so citations of Part II by section (Part III's 2.4 and 2.5, EdgeSeparatorsOfMinorSparseGraphs' consumer line) are unaffected.
- **Ownership against open pull requests.** Checked by object at the heads given (`roadmaps grep` over main and the open heads). The two class statements belong to PlanarPricesInPositiveCharacteristic §2.2(a)–(b) and are cited. The routing theorem (a linear routing map, not only an open lift) and the bound 109·#S + 54k appear in no other roadmap: PlanarPricesInPositiveCharacteristic's route outline gives 200(#s + k). They stay owned here.
- **C01.** This package and EdgeSeparatorsOfMinorSparseGraphs (#7764) both add a unit numbered PlanarMaps §1.8. The second to merge renumbers its addition and its citations. Nothing changes here: main still ends PlanarMaps Layer 1 at §1.7, and the additions check accepts §1.8.
- **F04** needs a maintainer decision (above). The review raises it again under "For the human reviewers".

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §3(d), the class (OL) of Part I | 3.2(b) | cited: PlanarPricesInPositiveCharacteristic §2.2(a), the class (OL) of NoPatchRuleByDiagonalization §4.1, as following from 3.2(a) with 3.1 (the route "Enumerate the list of (c) and apply (b)" kept). The cited statement is the filed one: open lifts along an ordering without repetition of any set of stubs of a finite connected map; its area is half of this roadmap's, and the identity is homogeneous |
| §5(c), the class (SR) and "a panel satisfies Sparse(G, 0)" | 4.3 | cited: PlanarPricesInPositiveCharacteristic §2.2(b), which states both, as following from the target of 4.3. That target is the filed route's own bound, "the route gives 109#S + 54k" (filed §5(b) and its Check), for every partition and every S, with the panel case at 109·#S |
| §5(b), the slot bound | 4.2 | same (both bounds); not touched |
| §6(b), connectedness of the cable assembly, and its route | 5.1(b) | same. The filed scales have L, n ≥ 1, where the filed route (pieces nonempty as they have terminals) is right; the README's extension to L = 0 now has its own route step |
| §6(c) and §6 Comparison (the N·L tests are one for each end of each of the N·L/2 cables) | 5.1(c) | same; the Lean acceptance states the halved count the filed Comparison gives, one test per cable |
| §2 Comparison, §5 Comparison (iii): SurfaceTopology citations | 2.6 and Scope; 4.4 Comparison | not touched: the name stays out (dropped-names list; F04 not actionable) |

## Beyond the filed text

- 5.1 Checks: "Uniqueness needs panels" (the review's instance) and the empty panel at L = 0. "Half the tests" now uses L = 3 instances, where the tests are needed.
- 4.3 Check "The two constants".
- The Lean acceptance of 5.1(c) with one test per cable.

## Doubts about the filed text

None new. The filed comparison citations of SurfaceTopology remain uncarried by name (F04).

## Untrusted text

The review asks for no action outside this job. Nothing in the sibling READMEs or the library files read here asks for one either.
