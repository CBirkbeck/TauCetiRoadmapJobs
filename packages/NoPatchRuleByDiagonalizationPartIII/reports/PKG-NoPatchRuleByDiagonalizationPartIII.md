# Package report: PKG-NoPatchRuleByDiagonalizationPartIII

**Result.** The accepted design (review REV-DESIGN~3, accepted, 0 findings, 0 blocking) is written out as a roadmap folder: `packages/NoPatchRuleByDiagonalizationPartIII/README.md` (7 layers, 25 sections, every target, Check and worked example of the design kept), `Suggested.lean` (7 headline theorems, 26 definitions), `metadata.toml` (`topic = "math.CO"`, `core = true`), `additions.json` (one record, 4.1, a section of this roadmap), and `sources.toml` (unchanged: the one key OAI26lib; `sources check`: 0 problems). The plan declares no gaps, so no supplier addition is written. `design/plan.json` is untouched.

Both non-blocking notes of the accepting review are applied (below). The dependency check and the section check are clean. `Suggested.lean` elaborates with 7 `sorry` warnings and no other message.

## Headline theorems

| Headline (README) | Status | Lean name |
| --- | --- | --- |
| 2.2 the sum scheme: for all M, B a sum scheme for (M, B) with at most (M + B + 2)^7 letters | stated | `exists_sumScheme` |
| 2.3 the name scheme: for every M a name scheme for M with at most (M + 2)^5 letters | stated | `exists_nameScheme` |
| 2.4 the class (NS) | stated through 2.2 and 2.3: (NS) is the existence of the structures `NameScheme` and `SumScheme`, which carry the bounds (M + 2)^10 and (M + B + 2)^10; the two theorems give it | — |
| 3.4 the panel certificate and the class (PC): for every M and b ≥ 1 a panel certificate with at most (M + b + 2)^126 letters | stated (unconditional form; the route builds it from any name scheme and any sum scheme for (M, 5)) | `exists_panelCertificate` |
| 4.4 iteration: 4096b merging steps from injective names give a cut of shrink a and block size K | stated | `PortMap.isCut_of_mergingSteps` |
| 5.3(a) the C-rule: for every C ≥ 1 exactly one map follows the rule, and it is a merging step with constant C | stated; 5.3(b) is its instance C = 1024 | `PortMap.existsUnique_followsRule` |
| 7.3 the certified separator: a separator scheme for (M, a, K) with at most (M + 2)^(t + 1 + 93248t) letters | stated | `exists_separatorScheme` |
| 7.4 the class (CS) with K = 1025^(32768a)·(8a + 1) and e = 3,055,583,232·a + 1 | stated | `exists_separatorScheme_shrink` |

Every headline theorem is statable at the pins; the module docstring says so. Not stated in Lean, as not headlines: the recursions of Layer 1, the rows and checks of 2.1, the panel criterion 3.2 and the data of radius one 3.3, the multigraph dictionary 4.1, loads and progress 4.2–4.3, quantiles and picks 5.1–5.2, Layer 6, and 7.1–7.2. The design's plan listed 2.4 among the Lean statements; the file states 2.2 and 2.3 instead, which are stronger (explicit bounds (M + 2)^5 and (M + B + 2)^7) and give 2.4 at once. A separate `Prop` for (NS) would be a one-step corollary.

Definitions in the file: `PortMap`, `wedge`, `area`, `totalArea`, `PortMap.Connected`, `PortMap.env`, `PortMap.IsFlow`, `PortMap.IsDisk`, `PortMap.IsPanel`, `PortMap.IsConnectedPartition`, `PortMap.SparseUpTo`, `PortMap.IsCut` (restatements of NoPatchRuleByDiagonalization §§2.1, 2.3 and PlanarPricesInPositiveCharacteristic §2.2, field for field the forms of NoPatchRuleByDiagonalizationPartVIII's file); the structures `NameScheme`, `SumScheme`, `PanelCertificate`, `SeparatorScheme` (the clauses of PlanarPricesInPositiveCharacteristic §2.2(c)–(e)); `vol`, `PortMap.wt`, `PortMap.degree`, `PortMap.load`, `PortMap.IsMergingStep` (4.2); `below`, `Hit`, `Picked`, `PortMap.Precedes`, `PortMap.FollowsRule` (5.1–5.3). Every one has a real body; no `sorry`'d data, no `set_option`, no `lemma`. Every name appears in the README, and every backticked name of this roadmap's own in the README is declared in the file (checked by extracting both lists).

## Elaboration

`lake env lean packages/NoPatchRuleByDiagonalizationPartIII/Suggested.lean` from the content checkout:

```
Suggested.lean:247:8: warning: declaration uses `sorry`
Suggested.lean:253:8: warning: declaration uses `sorry`
Suggested.lean:262:8: warning: declaration uses `sorry`
Suggested.lean:300:8: warning: declaration uses `sorry`
Suggested.lean:346:8: warning: declaration uses `sorry`
Suggested.lean:359:8: warning: declaration uses `sorry`
Suggested.lean:368:8: warning: declaration uses `sorry`
```

Exactly 7 `sorry` warnings, no error, no other message. The header was taken from `#min_imports` (on a copy with `import Mathlib`): `Mathlib.Algebra.BigOperators.Group.Finset.Defs`, `Mathlib.Algebra.Ring.Rat`, `Mathlib.Data.Fintype.Prod`, all `public import` after `module`. The suggestion also printed `import Mathlib.Tactic.Continuity`, which the file does not need and does not import; the file elaborates with the three-module header. A first run had one error: `∀ k, Hit C i k …` inferred `k : ℕ` in `PortMap.FollowsRule`; it is now `∀ k : Fin C`.

**Binders checked mechanically.** A scratch file with `#check @name` for all 33 declarations was elaborated once. Each elaborated type was compared with its README statement:
- `PortMap.isCut_of_mergingSteps` carries `[Fintype V]`, `[Fintype I]`, the injectivity of `n`, the three hypotheses on (a, b, Q, K) and the step hypothesis for `t < 4096 * b`.
- `PortMap.existsUnique_followsRule` carries `[Fintype V]` and `1 ≤ C`.
- The two separator theorems carry nothing but the three hypotheses on (a, b, Q, K), and M.
- The three scheme theorems carry M (and B, and `1 ≤ b`).
- Every definition carries exactly the binders its body uses (`[Fintype V]` on `IsDisk`, `IsPanel`, `IsCut`, `wt`; `[Fintype I]` on `degree`, `load`, `IsMergingStep`).

Nothing changed after this comparison.

## Review notes applied

- **C01** (Part VIII described as planned; it cites 7.4). Downstream consumers now gives NoPatchRuleByDiagonalizationPartVIII its own bullet: it uses 2.4, 3.4 and 7.4, the last at shrink 12a, where K = 1025^(393216a)·(96a + 1) is the constant of 7.3 with Q = 24a and b = 96a. "Planned as roadmaps of their own" is kept for Parts IX and X only. The last paragraph of Scope and ownership says the same. `design/plan.json` stays as accepted, as the brief requires.
- **N01** (5.3 uses EdgeSeparatorsOfMinorSparseGraphs §8.1 without naming it). Added to the *Needs:* line of 5.3 and to the Dependencies paragraph of Layer 5.

## Other changes from the design text

- Conventions, *Formal statements*: rewritten to describe `Suggested.lean` as it is (the theorems 2.2, 2.3, 3.4, 4.4, 5.3(a), 7.3, 7.4 and the restated objects with their Lean names). "Lean: …" sentences are added after the locators of 2.2, 2.3, 2.4, 3.4, 4.2, 4.4, 5.1, 5.2, 5.3, 7.3 and 7.4.
- Exact supplier contracts: the separate "From Lean core" heading is folded into "From Mathlib" (as one item, "From Lean core, which Mathlib imports"), so that the headings are the shape's. A line for `Function.Involutive`, `Relation.ReflTransGen` and `Finset.filter` is added, since `Suggested.lean` uses them.
- No other sentence of the design is changed. No mathematical statement of the design was found wrong (adversarial pass below), so nothing is corrected.

## What the README could not support

Nothing. Every target of the design has its section, hypotheses, locator, *Needs:* line and route.

## Notions moved down from later roadmaps

None at this stage. The design's two moves stand:
- **The four-port forms of local certification** (1.1–1.4, Layer 2, Layer 6). They are the filed statements, which the filed text routes through LocalCertificationOfGraphProperties. That roadmap still has no README, no pull request and no place in the merge order: the board folder holds only a filed target.
- **4.1, the multigraph of a port map.** It belongs beside NoPatchRuleByDiagonalization §2.2, which is still a pull request. It is recorded in `additions.json` with this roadmap as supplier, and its text says where it belongs.

## Duplication sweep and removals

**Removals: none.**

- **Search by object.** `roadmaps grep -i --readme-only` was run over main and the open heads for: name scheme, sum scheme, panel certificate, separator scheme, merging round/step, masked environment, subtree total, parent label, preorder number, proof label, locally checkable, local certif(ication). The hits are only:
  - the suppliers: PlanarPricesInPositiveCharacteristic §2.2 states the classes with an outline route, cited; NoPatchRuleByDiagonalization §4.1 names them; EdgeSeparatorsOfMinorSparseGraphs Layers 8–9 holds the merging rounds, cited;
  - the consumers NoPatchRuleByDiagonalizationPartVIII and NoPatchRuleByDiagonalizationPartIV, which cite this roadmap;
  - two unrelated uses of "local certificates" on main (ArithmeticDynamics, CFSGBasicProperties).
- **Pins.**
  - The pinned Tau Ceti has no port maps, labelling schemes or merging rounds; its "port map" hits are words in algebraic-topology files.
  - Mathlib has only the generic tools cited: `Graph`, `Graph.induce`, `Graph.edgeCut`, `Sym2`, `Finite.wellFounded_of_trans_of_irrefl` (Data/Fintype/Card.lean:436, namespace `Finite`) and `Finset.min'`.
  - Lean core: `WellFounded.fix` (Init/WF.lean:181), `WellFounded.fix_eq` (:185), `WellFounded.induction` (:139), `Nat.div_lt_iff_lt_mul` (Init/Data/Nat/Div/Basic.lean:314), `Nat.lt_two_pow_self` (Init/Data/Nat/Lemmas.lean:1258).
  - Tau Ceti: `Graph.nonloopIncidenceCount` (Combinatorics/Graph/Incidence/Basic.lean:81), `Graph.Connected` (Connectivity/Component.lean:98), `Graph.connected_iff_toSimpleGraph_connected` (:464).
  - All were checked at the pins of `lake-manifest.json` (toolchain v4.37.0-rc1).
- **`roadmaps resolve`** on the README: no cross-roadmap citation and no Lean name found nowhere.
- **Ownership against open work.** The overlap report lists no pull request that changes this roadmap, no dropped id and no second copy. Its closest roadmaps (Part II, Part I, EdgeSeparatorsOfMinorSparseGraphs, Part VIII, PlanarPricesInPositiveCharacteristic; GraphConnectivityAndFlows, PlanarMaps, CondensationInRandomTrees on main) were compared through their Scope and ownership.
  - The classes are owned by PlanarPricesInPositiveCharacteristic §2.2(c)–(e); this roadmap writes their routes.
  - Run structures are NoPatchRuleByDiagonalizationPartII §2.4. Merging rounds are EdgeSeparatorsOfMinorSparseGraphs §§8.1–9.1.
  - This roadmap owns the explicit schemes, the port-map dictionary, leaders, the rule, block systems and the certified separator; no other roadmap states them.
- **Fully qualified names.** No declaration of `Suggested.lean` shares a fully qualified name with a roadmap I can read. The restated objects live in `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII`.

## Supplier citations

Each was read at the head the section check uses.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.2, 2.2–2.4, 3.4, 4.1–4.3, 6.1, 7.3, 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes (#7654 at 031ad26) | yes | tests, partitions into connected blocks, sparseness up to k (200(#s + k) arcs), crossing number; (c) both schemes with bounds ^10, (d) bound (M + b + 2)^1000 with b ≥ 1, (e) K ≥ 1, (M + 2)^e |
| 3.2 | NoPatchRuleByDiagonalization §2.1 | yes (#7807 at 665c444) | yes | panels with b terminals |
| 4.4, 7.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts for names not asked to be injective |
| 2.4, 3.4, 7.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (NS), (PC), (CS), each assigned to Part III |
| 3.1–3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes (#7944 at 43e69c7) | yes | run structures with injective keys, marked keys first; (b) unique local checks; (c) each mark once |
| 3.2 | NoPatchRuleByDiagonalizationPartII §2.5 | yes | yes | criterion by labels for a boundary net (defined in its Layer 2 opening) |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | yes (#7764 at 35a6ed3) | yes | labelled form and its converse |
| 4.1, 4.2, 5.3 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes | yes | rounds for C, Q ≥ 1, (L) for distinct centres |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §8.2 | yes | yes | (c) without connectivity |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3 | yes | yes | C²y ≤ (C² − C + 2c)x + c(n + Mk) |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1 | yes | yes | p₀ the labelling by vertices; 4.4 writes the transport along n |

## Adversarial pass

Values were computed by a scratch script (exact integers and fractions; `python3 -I`) or by hand. The rows cover every statement written or changed in this package: the Lean statements and definitions, the new README sentences, and the review notes. The README statements carried unchanged from the accepted design were passed by the design's own table and by REV-DESIGN~3's recomputation; 2.1–2.3 and 7.3–7.4 were additionally checked against the library text (below).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `exists_sumScheme` (≤ (M + B + 2)^7) | all M, B < 80; M = 0; M = B = 1; M = 1, B = 0 | 4M(MB + 1)² ≤ (M + B + 2)^7 in all 6,400 cases; M = 0: empty alphabet, validity vacuous (exactly one root forces V ≠ ∅, and #V ≤ 0); 16 ≤ 16,384; 4 ≤ 2,187 | holds | none |
| `exists_nameScheme` (≤ (M + 2)^5) | M < 2000; M = 0 | 4M²(M + 1) ≤ (M + 2)^5 in all cases; M = 0: no letter, rootedness and soundness hold since every map with a root is nonempty | holds | none |
| `SumScheme` soundness (any weights) vs validity (w ≤ B) | library `SumScheme` (SeparatorSpec, OAI26lib line 121–137 of the extraction) | validity asks Nat.card V ≤ M, ∃! root, connected, w ≤ B; soundness asks ∃! root only | same clauses | none |
| `exists_panelCertificate`, the bound 126 | M < 40, 1 ≤ b < 40 | (M + 2)^10·(64M²(b + 1))^4·(M + 7)^20 ≤ (M + b + 2)^126 in all 1,560 cases; M = b = 1: tags (8·8·2)^4 = 2^28 = 268,435,456 ≤ 4^36 | holds | none |
| `exists_panelCertificate`, b ≥ 1 | b = 0, M ≥ 1 | the vertex with four stubs is a panel with 0 terminals (NoPatchRuleByDiagonalization §2.1 Check), so validity asks a passing labelling; rootedness forbids one, as no vertex carries terminal 0 | b = 0 impossible | hypothesis kept |
| `exists_panelCertificate`, M = 0 | M = 0, b ≥ 1 | a panel has the vertex r₀, so no panel has ≤ 0 vertices; on a map with exactly one terminal 0 the names lie in Fin 0, so the alphabet is empty and nothing passes | vacuous, holds | none |
| `PortMap.isCut_of_mergingSteps`, b = 0 | b = 0 | 4Q ≤ 1 forces Q = 0, then a = 0, K ≥ 1; every merging step is the identity (load < 0 impossible); p₀ = n, singletons, 0 ≤ #V + K·k | holds | none |
| same, constants | λ = 1 − 824/2^20 | λ^4096 = 0.0399544, 16λ^4096 = 0.63927 < 1; max over b of 4a·16^(−b) with 4Q ≤ 2^b, 2a ≤ Q: 1/1024 (at b = 3); 1/1024 + 25/206 = 12903/105472 < 1 | holds | none |
| same, injectivity of n | two non-adjacent vertices with n = 0 at both | p₀ = n has the block {u, v}, not connected: not a cut | hypothesis needed | none |
| same, satisfiability | any p_t | a merging step exists for every p_t (5.3), so the hypothesis is not vacuous; the identity alone need not be one (path, C = 4: 4·1·wt(0, 1) = 4 > load(0) = 2 with 0, 1 both fixed) | non-vacuous | none |
| `PortMap.existsUnique_followsRule` | path a – b – c, singletons 0, 1, 2, Q = 1, C = 1, 2, 4; Q = 0, C = 4 | loads (2, 3, 2); quantiles C = 2: a ↦ (1, 1), b ↦ (0, 2), c ↦ (1, 1); C = 4: b ↦ (0, 0, 2, 2), a, c ↦ (1, 1, 1, 1); exhaustive over the 27 maps: unique solution (0, 1, 2) at C = 1, 2, (1, 1, 1) at C = 4, the identity at Q = 0; each is a merging step | holds | none |
| same, C = 0 | C = 0 | no trial: `Picked` forces f(i) = i, and the identity is a merging step with constant 0 (0 ≤ load) | also holds at C = 0; C ≥ 1 kept as the README states it, C = 0 having no trial | none (recorded) |
| `PortMap.FollowsRule` against the library's Rule | OAI26lib SeparatorDecision, `Hit` (extraction lines 33–35), `Ok`, `Rule` (148–153) | the same clauses with 1024 in place of C; targets are the quantiles of wt(i, ·) with fallback i | same at C = 1024 | none |
| `Hit`, half-open intervals | w = (1, 3), d = 4, C = 4 | k = 0 ↦ x = 0 (0 ≤ 0 < 4); k = 1 ↦ x = 1 (4 ≤ 4 < 16), not x = 0 (4 < 4 fails) | holds | none |
| `PortMap.Precedes` | j = i | load i < load i false, i < i false | irreflexive | none |
| `PortMap.IsMergingStep` | path, constant 4, f = (1, 1, 1); the map 0 ↦ 1, 1 ↦ 2, 2 ↦ 2 | idempotent; 2 < 4·1·1; centre 1: 4·wt(1, 1) = 0 ≤ 3. The second map: f(f(0)) = 2 ≠ 1 | first is a step, second is not | none |
| `exists_separatorScheme` | b = 0; t = 4096b; label count | b = 0 forces Q = a = 0; exponent 1, labels (κ₀) only, M ≤ M + 2; M(M + 1)(4M + 1)M^1024 ≤ (M + 2)^1028 and (M + 6)^10 ≤ (M + 2)^30 for M < 300; 1 + 1 + 3·1024 = 3074, 1028 + 30·3074 = 93,248 | holds | none |
| `exists_separatorScheme_shrink` | a = 0, …, 5; library `HasSeparator.assemblyStep` (SeparatorConstruction, extraction lines 97–104) | Q = 2a, b = 8a satisfy 2a ≤ Q and 8a ≤ 2^(8a); 4096b + 1 + 93248·4096b = 3,055,583,232a + 1 for each a; 93249·32768 = 3,055,583,232; the library takes Q = 2a, b = 4Q, K = 1025^(4096b)·(4Q + 1) | holds, same constants | none |
| `PortMap.env` | one vertex, ports 0–1 paired | env at port 0: (c v, 1); port 2: (c v, 2), a stub its own peer | matches Conventions | none |
| `PortMap.IsConnectedPartition` | path u – v – w with blocks {u, w}, {v} and {u, v}, {w} | first: no chain from u to w inside {u, w}, not connected; second: connected | discriminates | none |
| `PortMap.IsPanel` | one vertex, four stubs, terminal 0, b = 1 | the three unexposed stubs vanish, the vertex sum gives u(v, 0) = 0, total area 0 = area([0]) | a panel, as the Check of 3.3 says | none |
| `PortMap.SparseUpTo`, `PortMap.IsCut` | against NoPatchRuleByDiagonalization §2.3 and PlanarPricesInPositiveCharacteristic §2.2; library `Cut`, `Sparse` (SeparatorSpec, extraction lines 38–51, 74–78) | arcs: ordered pairs of distinct blocks of s joined by a dart, ≤ 200(#s + k); cut: connected blocks, a leader named by the key, ≤ K vertices, a·(cut darts) ≤ #V + K·k for every k | same clauses | none |
| Downstream consumers, Part VIII at shrink 12a (C01) | a′ = 12a in 7.4; 7.3 at Q = 24a, b = 96a | 32768·12a = 393216a = 4096·96a; 8·12a + 1 = 96a + 1 = 4·24a + 1; 2·12a ≤ 24a, 4·24a = 96a ≤ 2^(96a) | same K | sentence rewritten |
| 5.3 needs (N01) | EdgeSeparatorsOfMinorSparseGraphs §8.1 at #7764 | defines merging rounds for C, Q ≥ 1, which 5.3(a) and its Comparison name | the citation states what is used | added |

## Dependency check

```
depcheck: 89 roadmaps, 366 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The roadmap is in the merge order at position 559, after its last supplier NoPatchRuleByDiagonalizationPartII (558).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against 4f2db92ad39c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Sources

- **OAI26lib**, the one key of `sources.toml`, is unchanged; `sources check` reports 0 problems.
  - Its cached file (SeparatorTree.lean) was read against 1.1–2.4: `triangular` line 27, `Test` 52, `exists_valid` 122, `Totals` 212, `totals` 217, `Prefix` 277, `row_card` 373 (X^7 then X^10), `CountCheck` and `NameCheck` 392–401, `count` 414, `sumScheme` 426 (rows (M, MB, MB + 1)), `nameScheme` 454 (rows (M, M, M)) and `HasNames.assemblyStep` 499.
  - To check the constants of the Lean statements, four more files of the same folder at the same commit were fetched through the sources service into a scratch manifest only: SeparatorConstruction, DiskPanel, SeparatorDecision and SeparatorSpec. Read in them: `scheme` and `card` (exponent t + 1 + expn·t), `HasSeparator.assemblyStep` (Q = 2a, b = 4Q), `card` of the panel alphabet (bound ^1000, through 8M ≤ u^4 and M + 7 ≤ u^4), `Hit`, `Ok` and `Rule`, and `Cut`, `SepScheme`, `NameScheme`, `SumScheme`, `HasSeparator`.
  - None of the five files contains `sorry`, `admit` or `axiom`.
- **A classical citation was looked for.** Spanning-tree certificates by distances and parent pointers, and subtree sums, are the classical locally checkable proofs of distributed computing. The library's text gives no citation for them. Following the rule on classical mathematics, Göös and Suomela, *Locally checkable proofs in distributed computing* (Theory of Computing 12 (2016), article 19; PODC 2011), was fetched through the service.
  - It found no legal copy: the ACM page answers 403, and the journal's landing page is on a host in no licence class.
  - So 1.2–1.4 keep the citation they have (OAI26lib, with routes written in full), and no request is filed. The fact is "a labelling by depth and parent port, tested at radius one, certifies a spanning tree rooted at the unique root", and the work is the one above.
- **OAI26lib is the only entry of References.** Statements I take to be new with it, in the forms stated:
  - the least-port tie-breaking that makes the parent labels unique (1.2(ii)), and the exact rows and alphabets of 2.1–2.3;
  - the panel criterion read at radius one with keys from names and terminals (3.1–3.3), and the panel certificate (3.4);
  - the deterministic rule from C quantiles (Layer 5);
  - masked block systems compiled to tests with a unique passing labelling (Layer 6);
  - the round system with 3074 statistics and the certified separator with its constants (Layer 7).

  Classical in substance and stated here in the library's form: well-founded recursion (1.1), breadth-first spanning trees, subtree sums and preorder numbering (1.2–1.4) as local certificates. Merging rounds (Layer 4) rest on EdgeSeparatorsOfMinorSparseGraphs, which cites its own sources.

## Ownership against open pull requests

Checked against the open roadmap pull requests at their heads through the tools (`roadmaps grep` over the 453 indexed heads, which include the 91 listed for this job; `roadmaps show` for the suppliers and Part VIII; `roadmaps overlaps`). No open pull request states the objects this roadmap owns (above).

## Filed text

One row per numbered item of `packages/NoPatchRuleByDiagonalizationPartIII/filed.md` (board issue #40844).

| Filed | README | Status |
| --- | --- | --- |
| Scope: the three classes closed; certificates are labellings tested at radius one with unique passing labellings | Summary; 2.4, 3.4, 7.4 | reworded |
| Statuses: T1 everywhere; statements with a Lean declaration proved in the collection's development | Conventions, "Reading the library" and "Routes"; "Route detail: in full" in every section | same, in the README's words |
| Notions of Parts I and II | Conventions (port maps, tests, faces and runs, schemes) | reworded; the filed ids of Part I (§4(a), (c), (d), §9(c)–(d), §10(a)) and Part II (§2(c)–(d)) follow those texts to their ids now: NoPatchRuleByDiagonalization §§2.1, 2.3, 4.1 with PlanarPricesInPositiveCharacteristic §2.2; NoPatchRuleByDiagonalizationPartII Conventions, §§2.4–2.5 |
| Conventions ([m], #X, [P], ports mod 4, marks mod b, Hit/Generate/Verify/Fill/Accept) | Conventions | same |
| §1(a) triangular recursions | 1.1 | same |
| §1(b) parent labels and the parent test | 1.2 | same |
| §1(c)(i)–(iv) | 1.2(i)–(iv) | same; (i) adds that a nonempty map with a valid labelling has a root |
| §1 Route (LC §§10–11 at k = 4) | 1.2 Route | reworded. The LocalCertificationOfGraphProperties citations are refused by the checks (no text, no place in the merge order), so they are recorded as this brief records a supplier gap: the statements stand in this roadmap, routes written in full |
| §1 Check (computed) | 1.2 Checks | reworded: exhaustive runs on ≤ 3 vertices in place of the filer's random sample |
| §2 preamble (receiving ports, children) | 1.3(a) | same |
| §2(a) subtree totals | 1.3(b) | same |
| §2(b) preorder numbering | 1.4 | same (injective with values below #V, stated as the equivalent bijection onto [#V]) |
| §2 Route (LC §6, §11(e)) | 1.3, 1.4 Routes | reworded; LC citations refused by the checks and recorded as above |
| §2 Check (computed) | 1.4 Checks | same, extended to exhaustive runs |
| §3 preamble (rows, sends here, read, three checks) | 2.1 | same |
| §3(a) sum scheme | 2.2; Lean `exists_sumScheme` | same |
| §3(b) name scheme | 2.3; Lean `exists_nameScheme` | same |
| §3(c) (NS) holds | 2.4 | cited: PlanarPricesInPositiveCharacteristic §2.2(c), the class (NS) of NoPatchRuleByDiagonalization §4.1, with its route written here. The cited statement is the bare existence; the filed one adds the explicit schemes (2.2, 2.3) |
| §3 Route (LC §12 and its Comparison) | 2.2, 2.3 Routes | reworded; LC citations refused by the checks and recorded as above |
| §3 Comparison | 2.4 Comparison | reworded: LC named in Scope and ownership as the planned owner of the general forms |
| §3 Check (by hand) | 2.1 Checks | same |
| §4 preamble | 3.1 setting | same |
| §4(a) marks, keys, run structure | 3.1(a) | same; (b) added |
| §4(b) criterion | 3.2 | same |
| §4(c) data of radius one | 3.3 | same |
| §4(d) statement | 3.3(a)–(b) | same; (c) added |
| §4 Check (by hand) | 3.1, 3.3 Checks | same |
| §5 panel certificate and (PC) | 3.4; Lean `exists_panelCertificate` | same; (PC) cited: PlanarPricesInPositiveCharacteristic §2.2(d), route here |
| §6 definitions | 4.2 | reworded: merging steps for every constant C, a merging step being C = 1024 |
| §6(a) leaders | 4.2(a) | same |
| §6(b) loads | 4.2(b) | same (1025·load(i) for merging steps) |
| §6(c) progress | 4.3 | same |
| §6(d) iteration | 4.4; Lean `PortMap.isCut_of_mergingSteps` | same |
| §6 Route (ES §§7–8) | 4.1–4.4 Routes | moved: the bridge facts are 4.1; the filed ES ids follow that text to its ids now (§§1.1, 8.1–8.3, 9.1) |
| §7(a) quantiles | 5.1 | same at C = 1024, stated for every C ≥ 1 beside it |
| §7(b) picks | 5.2 | same, every C |
| §7(c) the rule | 5.3(b) (filed form) and 5.3(a) (every C); Lean `PortMap.existsUnique_followsRule` | same |
| §7 Comparison | 5.3 Comparison | same |
| §7 Check (computed) | 5.1, 5.3 Checks | reworded: rerun, the sizes kept |
| §8 preamble | 6.1(a) | same |
| §8(a) block sums | 6.1(b) | same, any sum scheme |
| §8(b)–(c) systems, labels, test | 6.2 | same |
| §8 statement | 6.2 | same |
| §8 Route (LC §13 preamble) | 6.1, 6.2 Routes | reworded; LC citation refused by the checks and recorded as above |
| §9(a)–(b) headers, statistics, solutions | 7.1 | same |
| §9(c) certificate and count | 7.2 | same |
| §9 Remark, Check | 7.1 Remark, Checks | same |
| §10 statement | 7.3; Lean `exists_separatorScheme` | same |
| §10 (CS) at Q = 2a, b = 8a | 7.4; Lean `exists_separatorScheme_shrink` | same; (CS) cited: PlanarPricesInPositiveCharacteristic §2.2(e), route here |
| §10 Check | 7.4 Checks | same |
| Not in this part | Scope and ownership, last paragraph | same; Part VIII now described as a roadmap that makes those uses (review note C01) |
| Why it matters: end goal | Summary, first two sentences | reworded |
| Known sources | References; `sources.toml` (OAI26lib) | same |

No filed statement is NOT CARRIED.

## Beyond the filed text

- 4.1, the multigraph of a port map with its dictionary (counts, connectivity, sparseness); 4.2(o) and 4.2(c); the transport along injective names in the route of 4.4.
- Merging steps with any constant C, and quantiles, picks and the rule for every C ≥ 1 (Layer 5).
- 2.1(a)–(d), 3.1(b), 3.3(c), and the explicit counts (M + B + 2)^7 and (M + 2)^5.
- The non-example and degenerate Checks of the design.
- `Suggested.lean`, with its restated carriers and the seven headline theorems, and the "Lean: …" sentences.
- The Part VIII consumer bullet with the shrink-12a constant.

## Doubts about the filed text

No filed statement is believed false.
- **Renumbered citations**, followed to their current ids (a plain slip of numbering in each case): Part I §4(a), (c), (d), §9(c)–(d), §10(a); Part II §2(c)–(d); ES §§1, 7, 8.
- **LocalCertificationOfGraphProperties.** The filed citations of LC §§1(c), (e), 6, 10–13 cannot be resolved: LC has a filed target on the board and nothing else. The statements and their status are carried; their routes are written in full here.
- **Random-sample Checks.** The filed Checks on random samples (§1: 1,232 and 471 cases; §7: 1,500 vectors, 150 maps) cannot be reproduced to the case count without the filer's seeds. They are carried as reruns, the §1 run exhaustive.
- **The named development**, opened at commit 25d68c0 for five of its files: the filed T1 status and "proved" claims are borne out there. Each locator's declaration exists, with closed terms and no `sorry`.

## Suspicious text

None. The filed text, the supplier READMEs and Lean files, and the fetched library files contain no instruction addressed to the worker.
