# Design report: DESIGN-NoPatchRuleByDiagonalizationPartIII

**Result.** Design of NoPatchRuleByDiagonalizationPartIII (part II of NoPatchRuleByDiagonalization in the board's sense; Part III of the family of ten): 7 layers, 25 targets, 52 tests, 0 gaps (the worker's `design_summary`). The validator `design.validate_plan` returns no problems.

**Deliverables.**
- packages/NoPatchRuleByDiagonalizationPartIII/design/README.md
- packages/NoPatchRuleByDiagonalizationPartIII/design/plan.json
- packages/NoPatchRuleByDiagonalizationPartIII/sources.toml: the one key OAI26lib. `cited_for` now names the README sections and the version note is rewritten (835 characters). `sources check` reports 0 problems, and `gates.manifest_text_problems` returns none.
- this report

No `needs-references.toml` is needed: every text was legally readable.

## What the design covers

The roadmap states, on port maps with four ports, the local certificates on which the diagonal argument of NoPatchRuleByDiagonalization rests. It writes complete routes for three of the classes that Part I §4.1 names and PlanarPricesInPositiveCharacteristic §2.2(c)–(e) states with outlines: (NS), (PC) and (CS).

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Unique solutions on rooted trees | 1.1–1.4 | triangular recursions; parent labels (depth, least port) with (i)–(iv); receiving ports and subtree totals; preorder numberings |
| 2 Schemes of names and sums | 2.1–2.4 | rows and the row, sum and name checks; the sum scheme; the name scheme; (NS) |
| 3 Panels at radius one | 3.1–3.4 | marks and keys of darts; the panel criterion in counts of runs; data of radius one (Generate, left, right, Verify); the panel certificate (Fill, Accept) and (PC) |
| 4 Merging steps | 4.1–4.4 | the multigraph of a port map (the bridge to EdgeSeparatorsOfMinorSparseGraphs); merging steps with any constant C, leaders and loads; progress; iteration to a cut |
| 5 A deterministic merging rule | 5.1–5.3 | quantiles and picks for C ≥ 1 trials; the C-rule and its unique solution, a merging step |
| 6 Block systems at radius one | 6.1–6.2 | masked environments and block sums for any sum scheme; systems in block totals compiled to tests |
| 7 Certified separators | 7.1–7.4 | the round system with 3074 statistics; the certified round; the certified separator at every admissible (a, Q, b, K); (CS) |

The companion Lean file (package stage) is to state 2.4, 3.4, 4.4, 5.3, 7.3 and 7.4.

## Inputs read, and where

- **The filed text**, whole: packages/NoPatchRuleByDiagonalizationPartIII/filed.md (board issue #40844).
- **The triage**: packages/NoPatchRuleByDiagonalizationPartIII/target.md and reports/TARGET-NoPatchRuleByDiagonalizationPartIII.md. Its G1–G4 and C1–C10 were applied as described under "Decisions".
- **NoPatchRuleByDiagonalization (Part I).**
  - Its package README and Suggested.lean at board pull request #42076, head 5751f3d (read-only `gh api`). This head is accepted by REV-PKG~2 and has red-team rounds RT~1a–2b.
  - It is in the merge order at position 526.
  - Its ids differ from the design table in target.md: panels are §2.1, cuts §2.3 (any names, any block size), and the classes §4.1. They are cited at this head.
- **NoPatchRuleByDiagonalizationPartII.** Its accepted design (packages/NoPatchRuleByDiagonalizationPartII/design/README.md, REV-DESIGN accepted), at merge order position 549. Cited: Conventions (φ = rot ∘ flip), §2.4 (run structures, labels, unique local checks, each mark once) and §2.5 (criterion by labels).
- **EdgeSeparatorsOfMinorSparseGraphs.** Open roadmap pull request #7764 at head 473b646 (`roadmaps show`), merge order 548. Cited: §1.1 and §§8.1, 8.2(b)–(c), 8.3 and 9.1. Its Downstream consumers already name this roadmap for 8.1–8.3 and 9.1.
- **PlanarPricesInPositiveCharacteristic.** Open roadmap pull request #7654 at head 36ed10d, merge order 524. Cited: §2.2, its vocabulary and its statements (c)–(e).
- **LocalCertificationOfGraphProperties.** Only its triage exists (packages/LocalCertificationOfGraphProperties/target.md, board #42024). It has no design and no README, is not on main, in an open pull request or in the merge order (decision D1 below).
- **The library.** All twelve files of OAI26lib named in the filing were read through the sources service at commit 25d68c0, each into its own scratch manifest; the package manifest keeps the one key. The files are SeparatorTree, DiskPanel, DiskEuler (Runs, Net, criterion_runs), SeparatorProgress, SeparatorDecision, SeparatorBlock, SeparatorRound, SeparatorConstruction, SeparatorSpec, DiskSpec, Map and Disk. A scratch script checked that every one of the 213 declaration names in the README's locators exists in its file. None of the twelve files contains `sorry`, `admit` or an axiom.
- **Pins.** Mathlib 9a422c5, Tau Ceti f98bd9c, Lean toolchain v4.37.0-rc1. Declarations cited, each checked at the pin:
  - Mathlib: `Graph` (Mathlib/Combinatorics/Graph/Basic.lean:90), `Graph.induce` (Delete.lean:154), `Graph.edgeCut` (Connected/EdgeCut.lean:35), `Sym2` (Data/Sym/Sym2.lean:102), `Finite.wellFounded_of_trans_of_irrefl` (Data/Fintype/Card.lean:436) and `Finset.min'` (Data/Finset/Max.lean, the `to_dual` of `max'`).
  - Tau Ceti: `Graph.nonloopIncidenceCount` (Combinatorics/Graph/Incidence/Basic.lean:81), `Graph.Connected` (Connectivity/Component.lean:98) and `Graph.connected_iff_toSimpleGraph_connected` (Component.lean:464).
  - Lean core: `WellFounded.fix` and `WellFounded.fix_eq` (Init/WF.lean:181, 185), `Nat.lt_two_pow_self` (Init/Data/Nat/Lemmas.lean:1258) and `Nat.div_lt_iff_lt_mul` (Init/Data/Nat/Div/Basic.lean:314).

## Decisions

- **D1. LocalCertificationOfGraphProperties is not a supplier.** The brief allows suppliers on main, earlier in the merge order, or new-folder open pull requests. LC is none of these, and its section ids exist only in its filed numbering; no heading carries them. Triage C5 and Risk 1 asked the design to confirm LC's placement before citing it on Needs lines, and that confirmation fails. Layers 1–2 and 6 therefore state the four-port forms, which the filed text itself states as §§1–3 and 8 with their own routes. Each route is written in full here, never by citing LC. Scope and ownership names LC as the planned owner of the forms for any number of ports and any commutative monoid, without section ids. See Notions moved down and the maintainer notes.
- **D2. Part I and Part II are cited at their board heads.** Both precede this roadmap in the merge order, which the depcheck confirms. Part I's ids are taken from its accepted package at 5751f3d, not from the design table in target.md, which shows an earlier numbering.
- **D3. The port-map bridge is a section of its own (C8).** 4.1 defines the multigraph of a port map as a Mathlib `Graph` with edge type `Sym2` of darts, gives the dictionary of counts (wt, degree, cross = 2e) and of connectivity, and shows that k-sparse implies (100, k)-sparse labelled partitions. It belongs beside Part I §2.2, which compares port maps with combinatorial maps and with minors of simple graphs. Part I is not on main, so the brief's rule plans it here, and the section says where it belongs.
- **D4. ES 9.1 starts from the labelling by vertices (C7).** The second option of C7 was taken: 4.4 writes the transport along the injective names. Every value of p_t lies in n(V), since a non-centre's target block is nonempty. So each f_t restricts to n(V), and relabelling through n⁻¹ gives rounds starting from the labelling by V, with the same blocks, loads and cut edges. An addition to ES is not possible, as ES is not on main.
- **D5. G1 (rule for every C ≥ 1).** 5.1–5.3 are stated for every C ≥ 1, with the filed C = 1024 forms kept as named clauses (5.3(b)). Merging steps with constant C are defined in 4.2, with a merging step being C = 1024. 4.2(o) identifies them with ES 8.1 rounds when C, Q ≥ 1; for Q = 0 or C = 0 the only step is the identity. 4.2(a)–(b) hold for every C, and the filed bound 1025·load(i) is the clause at C = 1024.
- **D6. G2 (separator at general constants).** 7.3 is stated at every admissible (a, Q, b, K), and 7.4 is the instance (CS).
- **D7. G3 (block systems for any sum scheme).** 6.1–6.2 are stated for any sum scheme S for (M, B). The common route with LC §13 is written in full here (D1).
- **D8. C2 (scheme definitions).** Conventions name the four kinds of scheme as the data whose existence PP §2.2(c)–(e) asserts, recalling the clauses in a sentence each; there is no second definition. Cuts are Part I §2.3 (which agrees with PP's for distinct names and K ≥ 1).
- **D9. C6 (filed §6(b)).** The route cites ES §8.2(c), which has no connectivity hypothesis. Only the step particular to port maps is written: non-centres have empty merged blocks.
- **D10. C9 (locators).** Locators are by file and declaration at 25d68c0, never by line.
- **D11. C10.** The Check of 7.4 keeps the filed remark that the SeparatorSpec header calls K polynomial while it is exponential in a, and cites Part I §4.1, which records the same.
- **D12. Layer organisation.** The layers follow the dependencies: Layer 1 → 2 → (3, 6); 4 → 5 → 7; 6 → 7. Layers 1–3 keep the filed grouping into trees and panels. The filed Layer 3 (separators) is split into merging steps, the rule, block systems and certified separators, since each is used separately by the consumers: Part IX cites §7(a), §8 and §9(a) on their own. The map from the filed ids to the README ids is the table under "Filed text"; the consumers' designs should cite the README ids.

## Ownership against open work

- **Search by object.** `roadmaps grep -i --readme-only` was run over main and the 433 open roadmap pull-request heads for: name scheme, sum scheme, panel certificate, separator scheme, merging round/step, masked environment, subtree total, parent label, preorder number, interval number, locally checkable, proof label. The only hits:
  - PP §2.2, at lines 156, 169 and 171 of its README: statement (d) and route-outline steps 3 and 5. These are the statements whose complete routes this roadmap writes, cited.
  - ES Layers 8–9 (supplier, cited) and its consumer line naming this roadmap.
- **Board packages.**
  - Only LC (triage), Part II (run structures, cited) and the consumer targets (Parts VIII–X) touch this material, as in the triage.
  - packages/BooleanCircuitsAndBitArithmetic does not state labelling schemes.
- **Pinned libraries.** Tau Ceti has no port maps, labelling schemes or merging rounds; its "port map" hits are words in algebraic-topology files. Mathlib has only the generic tools cited.
- **`roadmaps overlaps`** on ES and PP: no other open pull request changes them, no id cited here is dropped, and no second copy exists.
- **`roadmaps resolve`** on the README flags only NoPatchRuleByDiagonalization (Layer 2, line 18) and NoPatchRuleByDiagonalizationPartII (§2.4, line 20). Both are board packages, not on main or in an open pull request (D2). It finds no Lean name nowhere.

## Adversarial pass

Every row was computed by a scratch script (Python, exact integers and fractions) or by hand. "Change" says what the instance made the design add.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: φ = rot ∘ flip | one vertex, ports 0–1 paired, 2 and 3 stubs | φ: (v,0)→(v,2)→(v,3)→(v,0), (v,1) fixed; flip ∘ rot fixes (v,0) | pinned | witness in Conventions |
| 1.1 triangular recursion | I = ℕ with i depending on i + 1, A = {0, 1}; I = {0}, A empty | two constant solutions; no solution | both hypotheses needed | two Checks |
| 1.2 parent labels (i)–(iv) | all 775 maps with ≤ 2 vertices, M = #V, all root sets (3,077 cases); 250 random 3-vertex maps (2,000 cases) | never two valid; one root: exactly one valid iff connected (1,338 and 657 cases), equal to BFS distances and least ports | holds | computed Check |
| 1.2 least-port clause | r, v joined at ports (0,0) and (1,1), r root | (1,0) valid, (1,1) invalid | clause decides uniqueness | non-example Check |
| 1.2 bound M | path r–u–w, M = 2 | w needs depth 2 ∉ [2]: no valid labelling | #V ≤ M needed in (iv) | Check |
| 1.2(i) rootedness | one vertex, four stubs, no root | δ = δ + 1 forced: no valid labelling | nonempty ⇒ root | stated in (i) |
| 1.3 receiving ports | stub and same-vertex pair | both force δ(v) = δ(v) + 1 | never receive | stated as (a) |
| 1.3 subtree totals | path r–u–w, w = 1; all-peers variant on one edge | 3, 2, 1; s(r) = 1 + s(u), s(u) = 1 + s(r) has no solution | receiving ports essential | two Checks |
| 1.4 preorder numbering | 375 random connected maps ≤ 5 vertices; star with leaves at ports 1, 3 | unique solution in [#V]^V, bijective, 375/375; 0, 1, 2 | holds | Checks |
| 1.4 hypothesis s = totals of 1 | star, s(leaf at port 1) = 0 | both leaves numbered 1 | bijection needs s = subtree sizes | none (hypothesis present) |
| 2.1 checks | one vertex, four stubs, root, (M, B, w) = (1, 3, 2), (2, 1, 1); name rows M = 2 | ((0,0), 2, 2), ((0,0), 1, 1); ((0,0), 1, 0) | holds | Check |
| 2.1 read-every-peer variant | same vertex | σ = w + 4σ: no solution for w ≥ 1 | variant wrong | non-example Check |
| 2.1(d) count | X = M + B + 2 | 4M(t+1)u ≤ X·X²·X²·X² = X^7 ≤ X^10 | holds | bound X^7 stated |
| 2.2 sum scheme | M = B = 1 on ≤ 1 vertex; M = 2, B = 1 on 60 two-vertex maps; weights ≤ B + 1 | 484 valid cases unique and equal to (labels, totals, Σw); 716 passing labellings with one root carry Σw | holds | computed Check |
| 2.2 weight above B, M = 0 | one root, M = 1, w = B + 1; M = 0 | σ = B + 1 ∉ [B + 1]: none; empty alphabet | validity needs w ≤ B; vacuous at M = 0 | Checks |
| 2.3 name scheme | all 764 two-vertex maps, M = 2, all root sets; M = 1 on 60 maps | 1,328 valid cases unique; names distinct; 764 rootless with none passing; M = 1: none | holds; #V ≤ M forced | computed Check |
| 2.4 (NS) | M = B = 1 | 16 ≤ 4^7, 8 ≤ 3^5 | within PP's bounds | Check |
| 3.1 keys | M = b = 1, one vertex terminal 0; key without the 4M shift; equal names | keys 0, 5, 6, 7; marked 4 > unmarked 0; equal keys | shift and injectivity needed | three Checks |
| 3.2 criterion | 1,500 random connected maps ≤ 4 vertices, b ≤ 3, one terminal 0, disk by exact linear algebra on flows | 1,500/1,500 agree, 364 panels | holds | computed Check |
| 3.2 connectedness | v (four stubs, terminal 0) beside a torus vertex w (0–2, 1–3) | 1 − 2 + 1 = 0 from w; count and order hold; not connected, not a disk | hypothesis needed | non-example Check |
| 3.3 data | the vertex of 3.1 | left = 2, right = 1, 2 = 1 + 1, ordered (0 + 1 = 0 mod 1) | panel | Check |
| 3.4 count | u = M + b + 2, M = b = 1 | u^(10+36+80) = u^126; tags (8·8·2)^4 = 2^28 ≤ 4^36 | holds | Check |
| 3.4 weights | left ≤ 1 + 4, right ≤ 4 | 5, 4 | S for (M, 5) serves both | Check, 3.3(c) |
| 3.4 b ≥ 1 | b = 0 | no terminal 0: rootedness forbids passing on a nonempty panel without terminals (Part I §4.1 Check) | b ≥ 1 needed | hypothesis kept |
| 4.1 bridge | one vertex 0–1 paired; two vertices joined at two port pairs | one loop, no incidence; e = 2 (simple graph 1), cross = 4 = 2·2 | multigraph, not simplification | two Checks |
| 4.1(d) sparsity | ordered arcs vs unordered pairs, T vs T⁺ | arcs/2 ≤ 100(#T⁺ + k) | (100, k)-sparse | route |
| 4.2(o) Q = 0, C = 0, C = 1 | heavy clause | load(i) < 0 impossible; C = 1: load < Q·wt ≤ load impossible | identity only | stated in (o); Check in 5.3 |
| 4.2(b) loads | 770 merging steps, C ∈ {1, 2, 4, 1024}, maps ≤ 5 vertices | all within (C + 1)·load | holds | computed Check |
| 4.2 path a–b–c, Q = 1 | C = 4 and C = 2 | loads 2, 3, 2; all to b; merged load 3 ≤ 15; C = 2: 2 < 2 fails | holds | Check |
| 4.2(a) idempotence | 0 ↦ 1, 1 ↦ 2, 2 ↦ 2 on the path | block 1 = {a} has no vertex named 1 | idempotence needed | non-example Check |
| 4.3 progress | constants; 369 steps on 0-sparse maps; identity; Q = 0 | (2^20 − 824)/256 = 130969/32, 100/128 = 25/32; all hold; x ≤ #V + mk; x = y = 0 | holds | Checks |
| 4.4 iteration | λ = 1 − 824/2^20; a = 1, Q = 2, b = 3; Q = 0; Q ≥ 1 ⇒ b ≥ 2 | λ^4096 = 0.0399544, 16λ^4096 = 0.6393; R = 12288; singletons; 2^(b−1) integral | holds | Checks; transport along n written (D4) |
| 5.1 quantiles | 1,500 random vectors ≤ 6 names, C ∈ {1, 2, 3, 1024} | 6,000/6,000 unique, all heavy names found | holds for every C | computed Check |
| 5.1 small case and closed intervals | w = (1, 3), C = 4 | trial 0 ↦ 0, trials 1–3 ↦ 1, only 1 heavy; closed intervals: k = 1 hits both | half-open needed | Checks |
| 5.1(b) heavy quantile, general C | k = ⌊(Ct − 1)/d⌋ | k < C; kd ≤ Ct − 1; (k+1)d ≥ Ct ⇒ kd ≥ C·below + (Cw − d) > C·below | holds for every C ≥ 1 | route |
| 5.2 picks | q(0) = 2, q(1) = 3, P everywhere; P nowhere | 2; i | holds | Check |
| 5.3 rule | 150 random maps ≤ 6 vertices, M ≤ 4, Q ≤ 2, C ∈ {1, 2, 5, 1024} (600 cases) | exactly one of M^M maps follows, a merging step, 157 with a merge; Q = 0 or C = 1: identity | holds (G1) | computed Check |
| 5.3 path | a–b–c, Q = 1, C = 4 and 2 | targets of b: 0, 0, 2, 2; f = (1, 1, 1); C = 2: identity | agrees with ES §8.1 Checks | Check |
| 6.1 masking | two joined singleton blocks, weights 1, 2, scheme of 2.2 for (2, 2) | masked totals 1, 2; unmasked: no labelling passes | masking needed | non-example Check |
| 6.2 hypothesis "some solution" | M = 2, block 1 absent, χ(1, ·, ·) false | no solution, yet a labelling passes | hypothesis needed | non-example Check |
| 6.2 absent blocks | χ only at present blocks | headers of absent blocks free | "present or not" needed | Check |
| 7.1 round system | absent block; census on 150 random maps (5,728 evaluations) | header (i, 0, 0, (i, …, i)); all double counts equal | holds | Checks |
| 7.2 counts | statistics; exponent; M = 0 | 1 + 1 + 3·1024 = 3074; 1028 + 30·3074 = 93248; no header | holds | Check |
| 7.3 separator | 200 random maps ≤ 6 vertices, a = 1, Q = 2, b = 3, rule rounds to a fixed point; 100 maps at a = 0 | connected blocks with leaders, a·cross ≤ #V in all | holds | computed Check |
| 7.3 shrink 12a | Q = 24a, b = 96a | 96a ≤ 2^(96a); t = 393216a; K = 1025^(393216a)(96a + 1) | Part VIII's constants admissible | Check |
| 7.4 (CS) | a = 0; a = 1 | K = 1, e = 1; K = 9·1025^32768, log₂ K = 327729.31; 93249·32768 = 3,055,583,232 | holds; exponential in a | Checks |

One harness error was found and fixed: the first panel run reported 4 disagreements out of 1,500. All four were maps disconnected by the harness's own forcing of stubs after the connectivity test. With connectivity rechecked, all 1,500 agree, and the four cases became the connectedness Check of 3.2.

Context and generality:
- Every statement on Layers 3–7 keeps V finite. 1.1–1.4 need no finiteness for existence and uniqueness, since depths are below M.
- Four ports throughout, as filed and as every consumer cites.
- Weights in ℕ.
- Merging steps and the rule hold for every constant C (G1); the round system keeps 1024 trials, as filed and as Part IX cites.

## Notions moved down from later roadmaps

- **The four-port forms of the theory LocalCertificationOfGraphProperties plans.** These are triangular recursions, parent labels, subtree totals, preorder numberings, the schemes of names and sums, masked environments and block systems: 1.1–1.4, Layer 2 and Layer 6. LC is not in the merge order and has no README (D1), so it cannot be cited. These are the filed statements themselves, at the filed generality, with routes written in full; nothing of LC's k-port or commutative-monoid generality is planned here.
- **The multigraph of a port map** (4.1), which belongs beside NoPatchRuleByDiagonalization §2.2; Part I is not on main (D3).

## Proposed Part IIs

None. The forms for any number of ports and sums in any commutative monoid are LC's subject, not a continuation of this roadmap.

## Gaps

None. plan.json has `"gaps": []`, and every prerequisite is a pinned declaration, a target of this roadmap or a section of a supplier earlier in the merge order.

## Sources

- OAI26lib, certified (author-page, Apache-2.0), commit 25d68c0. The twelve files were read in full; the locators are by file and declaration.
- No book or paper is cited, as filed.
- No source could not be read; no references request.

## Dependency check

```
candidate: NoPatchRuleByDiagonalizationPartIII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 265 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

## Section check

`gate --sections` gives 10 UNRESOLVED lines, all of the form "no roadmap has that name". Every one cites NoPatchRuleByDiagonalization (§§2.1, 2.3, 4.1) or NoPatchRuleByDiagonalizationPartII (§§2.4, 2.5); these are board packages with no folder on main and no open pull request:

```
UNRESOLVED: …/README.md:209: NoPatchRuleByDiagonalization §4.1: no roadmap has that name
UNRESOLVED: …/README.md:247: NoPatchRuleByDiagonalizationPartII §2.4: no roadmap has that name
UNRESOLVED: …/README.md:269: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: …/README.md:269: NoPatchRuleByDiagonalizationPartII §2.4: no roadmap has that name
UNRESOLVED: …/README.md:269: NoPatchRuleByDiagonalizationPartII §2.5: no roadmap has that name
UNRESOLVED: …/README.md:299: NoPatchRuleByDiagonalizationPartII §2.4: no roadmap has that name
UNRESOLVED: …/README.md:323: NoPatchRuleByDiagonalization §4.1: no roadmap has that name
UNRESOLVED: …/README.md:441: NoPatchRuleByDiagonalization §2.3: no roadmap has that name
UNRESOLVED: …/README.md:679: NoPatchRuleByDiagonalization §2.3: no roadmap has that name
UNRESOLVED: …/README.md:696: NoPatchRuleByDiagonalization §4.1: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 473b646)
sections: 10 finding(s) against 1363a4325d69
```

They cannot be cleared by an edit: the suppliers are earlier in the merge order, and deleting or disguising the citations would hide prerequisites. The README is shown to be sound by a scratch proof:
- a shared clone of content main at 1363a43;
- with the README of Part I (board PR #42076 at 5751f3d), Part II's accepted design, ES at 473b646, PP at 36ed10d and this README written in;
- `check_sections.py --roadmap NoPatchRuleByDiagonalizationPartIII` reports 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors.
- Negative control: changing one Needs citation to NoPatchRuleByDiagonalizationPartII §2.94 brings back "§2.94: not in the README".

The scratch clone was deleted afterwards.

## Other checks run

- **Plan validator.** `design.validate_plan(plan, "NoPatchRuleByDiagonalizationPartIII")` → `[]`; `design_summary` → "design of NoPatchRuleByDiagonalizationPartIII: 7 layers, 25 targets, 52 tests, 0 gaps".
- **Sign check.** The worker's citation sign check, `depgraph.sign_problems` with the cited READMEs as `defines`, returns 0 problems.
- **Locators.** 213 declaration names in the README locators all exist in their files at 25d68c0.
- **Manifest.** `sources check` reports 0 problems; `gates.manifest_text_problems` → `[]`.
- **Residue scan.** No LaTeX delimiters, machine paths, or process words in the README.

## Maintainer notes

1. **LocalCertificationOfGraphProperties.**
   - Its triage asks to be ordered before ArithmeticTensorPricesPartII (position 521); it is not in ORDER.txt and has no design.
   - This roadmap states the four-port forms (Layers 1, 2 and 6) and names LC as the owner of the general forms.
   - If LC is designed and placed before this roadmap, a revision can replace 1.1–1.4, 2.1 and 6.1–6.2 by citations of LC at k = 4, A = ℕ; LC's design may instead cite these as its four-port instances.
   - The overlap (four-port name and sum schemes) is the one LC's triage D2 records against PP §2.2(c).
2. **Suppliers in board packages.**
   - Part I (merge order 526) and Part II (549) are board packages with no open roadmap pull request, so the section gate's 10 lines stay until they reach main or open their pull requests.
   - The depcheck places this roadmap after Part II.
3. **EdgeSeparatorsOfMinorSparseGraphs §9.1** starts from the labelling by vertices. 4.4 writes the transport along injective names. ES could state §9.1 for any injective initial labelling; nothing here needs it.
4. **4.1 belongs beside NoPatchRuleByDiagonalization §2.2.** If Part I reaches main first, the section could become an addition to Part I's Layer 2 in a later revision.
5. **Consumers.** Parts VIII, IX and X cite this roadmap by its filed numbers; their designs should use the README ids in the table below.

## Filed text

One row for each numbered item of the filed text (packages/NoPatchRuleByDiagonalizationPartIII/filed.md).

| Filed | README | Status |
| --- | --- | --- |
| Scope: the three classes closed, certificates as labellings tested at radius one with unique passing labellings | Summary; 2.4, 3.4, 7.4 | reworded |
| Statuses: T1 everywhere; statements with a Lean declaration are proved in the collection's Lean development | Conventions, "Reading the library" (proved by the named declarations, no `sorry`) and "Route detail: in full" in every section | same, in the README's words |
| Notions of Parts I and II | Conventions (port maps, tests, faces and runs, schemes) | reworded; the Part I and Part II ids are their current ones (C1, C3) |
| Conventions ([m], #X, [P], ports mod 4, marks mod b, Hit/Generate/Verify/Fill/Accept) | Conventions | same |
| §1(a) triangular recursions | 1.1 | same; route written in full (LC §10(a) not citable, D1) |
| §1(b) parent labels and the parent test | 1.2 | same |
| §1(c)(i)–(iv) | 1.2(i)–(iv) | same; (i) adds the consequence that a nonempty map with a valid labelling has a root (used by 2.3(c)) |
| §1 Route (LC §§10–11 at k = 4) | 1.2 Route | reworded: written in full; LC citations not carried (D1) |
| §1 Check (computed) | 1.2 Checks | reworded: rerun as exhaustive on all maps with ≤ 2 vertices (3,077 cases) and 250 random 3-vertex maps (2,000 cases); the filed counts (1,232 and 471) come from the filer's random run, which cannot be reproduced |
| §2 preamble (receiving ports, children) | 1.3(a) | same |
| §2(a) subtree totals | 1.3(b) | same |
| §2(b) preorder numbering | 1.4 | same |
| §2 Route (LC §6, §11(e)) | 1.3, 1.4 Routes | reworded: written in full (D1) |
| §2 Check (computed) | 1.4 Checks | same: 375 maps, rerun |
| §3 preamble (rows, sends here, read, three checks) | 2.1 | same; (a)–(d) state what the route of §3 uses |
| §3(a) sum scheme | 2.2 | same |
| §3(b) name scheme | 2.3 | same |
| §3(c) (NS) holds | 2.4 | cited: PlanarPricesInPositiveCharacteristic §2.2(c), the class (NS) of NoPatchRuleByDiagonalization §4.1; the route is written here. The cited statement is the existential form; the filed one adds the explicit schemes (2.2, 2.3) |
| §3 Route (LC §12 and its Comparison) | 2.2, 2.3 Routes | reworded: written in full (D1) |
| §3 Comparison | 2.4 Comparison | reworded: LC named as the general owner, without a section id (D1) |
| §3 Check (by hand) | 2.1 Checks | same; also computed |
| §4 preamble (M, b ≥ 1, terminals, injective names) | 3.1 setting | same |
| §4(a) marks, keys, run structure | 3.1(a) | same; (b) added (darts marked i) |
| §4(b) criterion | 3.2 | same |
| §4(c) data of radius one | 3.3 definitions | same |
| §4(d) statement | 3.3(a)–(b) | same; (c) added (left ≤ 5, right ≤ 4) |
| §4 Check (by hand) | 3.1 and 3.3 Checks | same |
| §5 panel certificate and (PC) | 3.4 | same; (PC) cited: PlanarPricesInPositiveCharacteristic §2.2(d), the class (PC) of NoPatchRuleByDiagonalization §4.1, route here |
| §6 definitions (vol, wt, degree, load, led, merging step) | 4.2 | reworded: merging steps defined for every constant C, and "merging step" is C = 1024 (G1) |
| §6(a) leaders | 4.2(a) | same (stated for every C) |
| §6(b) loads | 4.2(b) | same: the filed bound 1025·load(i) is the clause for merging steps, beside the general (C + 1)·load(i); the route cites ES §8.2(c) (C6) |
| §6(c) progress | 4.3 | same |
| §6(d) iteration | 4.4 | same |
| §6 Route (the specialisation of ES §§7–8) | 4.1 (bridge), 4.2–4.4 Routes | moved: the bridge facts are 4.1 (C8); ES ids are its design ids (C4) |
| §7(a) quantiles | 5.1 | same at C = 1024; stated for every C ≥ 1 (G1) |
| §7(b) picks | 5.2 | same at C = 1024; every C |
| §7(c) the rule and its statement | 5.3(b) (filed form), 5.3(a) (every C) | same; G1 added beside it |
| §7 Comparison | 5.3 Comparison | same (ES §8.1(a)) |
| §7 Check (computed) | 5.1, 5.3 Checks | reworded: rerun with C ∈ {1, 2, 3, 1024} and {1, 2, 5, 1024}; same sizes (1,500 vectors, 150 maps) |
| §8 preamble (masked environment) | 6.1(a) | same |
| §8(a) block sums | 6.1(b) | same, for any sum scheme (G3) |
| §8(b) systems and solutions | 6.2 | same |
| §8(c) labels and test | 6.2 | same |
| §8 statement | 6.2 | same |
| §8 Route (LC §13 preamble) | 6.1, 6.2 Routes | reworded: written in full (D1) |
| §9(a) headers and 3074 statistics | 7.1 | same |
| §9(b) solutions | 7.1(a)–(b) | same |
| §9(c) certificate and count | 7.2 | same |
| §9 Remark | 7.1 Remark | same |
| §9 Check (by hand) | 7.1 Checks | same |
| §10 statement at (a, Q, b, K) | 7.3 | same (G2) |
| §10 (CS) at Q = 2a, b = 8a | 7.4 | same; (CS) cited: PlanarPricesInPositiveCharacteristic §2.2(e), the class (CS) of NoPatchRuleByDiagonalization §4.1, route here |
| §10 Check (a = 0, a = 1, the SeparatorSpec header) | 7.4 Checks | same |
| Not in this part | Scope and ownership | same |
| Why it matters: end goal | Summary, first paragraph | reworded (end goal and the chain through NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula) |
| Known sources | References; sources.toml (OAI26lib) | same |

No filed statement is NOT CARRIED.

## Beyond the filed text

- 4.1, the multigraph of a port map with its dictionary of counts, connectivity and sparseness (C8).
- Merging steps with any constant C (4.2(o), (a), (b)), and quantiles, picks and the rule for every C ≥ 1 (5.1–5.3(a)) (G1).
- 4.2(c) (singletons led by themselves, loads ≤ 4Q + 1), and the transport along injective names in the route of 4.4 (C7).
- 2.1(a)–(d), the equivalences of the checks with Layer 1 and the count X^7; 3.1(b); 3.3(c); the explicit counts (M + B + 2)^7 and (M + 2)^5 in 2.2–2.3 and the Summary.
- Non-example and degenerate Checks: least port, depth bound, all peers, every peer read, weight above B, M = 0, the key shift, equal names, a disconnected map passing the counts, loops and parallel edges, idempotence, closed intervals, masking, a system without solutions, absent blocks, Part VIII's constants at shrink 12a.
- Scope and ownership's paragraph on LocalCertificationOfGraphProperties.

## Doubts about the filed text

No filed statement is believed false.
- **Slips of numbering, corrected.** The filing cites Part I by its filed numbers (§4(a), (c), (d), §9(c)–(d), §10(a)), Part II as "§2(c)–(d)" and ES as "§§1, 7, 8". They are cited at their current ids: Part I §§2.1, 2.3, 4.1 and PP §2.2 for the vocabulary; Part II §§2.4–2.5; ES §§1.1, 8.1–8.3, 9.1.
- **LC citations.** The filing cites LocalCertificationOfGraphProperties §§1(c), (e), 6(a)–(b), 10(a), 11(a)–(e), 12 and 13 for its routes. These ids exist only in LC's filed text: LC has no README and no place in the merge order. The routes are written in full instead (D1); the statements and their status are unchanged.
- **The filed random Checks** (§1: 250 maps, 1,232 cases, 471 connected; §7: 1,500 vectors, 150 maps) cannot be reproduced to the case count without the filer's seeds. They were rerun, with the README stating the counts of these runs. The §1 run was enlarged to an exhaustive one on two vertices.

## Suspicious text

None. The filed text, the supplier READMEs and the fetched Lean files contain no instruction addressed to the worker.
