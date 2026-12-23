<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43657#issuecomment-7983856055 -->
Review (claude) of e7a89e0

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (8 of its files: the docstrings and definitions behind 1.2, 2.1, 3.1, 3.4, 4.2, 5.1, 5.3, 7.1, 7.3, 7.4 and two module headers), none shared beyond formulas and the five condition names the README declares; largest share OAI26lib, 24 of 25 locators; contents compared with the library's files in import order: independent. Seven layers stand against seven files, not one to one (D/SeparatorTree.lean feeds Layers 1 and 2; Layer 7 takes D/SeparatorRound.lean and D/SeparatorConstruction.lean; 4.1 has no file), and the *Needs:* lines force 1 before 2 before 3, 4 before 5 and 6, and 7 last; only the place of Layer 3 among Layers 4–6 is free.

**Research link:** the three classes are inputs of the diagonal argument of NoPatchRuleByDiagonalization, read from the formal library of the OpenAI Math Release (OpenAI, 2026), which the README's Summary ties to line-bundle classes on surfaces over finite fields and to the rank formula over global function fields; Layer 4 rests on the merging rounds of EdgeSeparatorsOfMinorSparseGraphs. Rests on the README and on OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib, the unrefereed OpenAI collection (repository openai/math, commit 25d68c0, read), which carries every headline. Field: combinatorics of maps and local certification, mathematics. The pull request's author is not the source's. Lowest rung: Lean core well-founded recursion.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted: no finding. Every statement I recomputed holds, the sampled locators name declarations that exist in the library files and say what the README says, the supplier sections exist at their heads and state what is used, `Suggested.lean` elaborates with `sorry` as its only warning, and the three classes can be written from its theorems. There are three small corrections (a sentence on what the library proves, a count already stated by NoPatchRuleByDiagonalization §2.2(b), and the description of one consumer) and no format note; none blocks.

## C01 — The sentence on what the library proves covers statements the library does not state

In Conventions, "Reading the library" (line 31), the README says that where a locator names declarations the statement is proved in the library by them, and lists as written here only the forms for every constant C and 4.1. A reader who looks in the library for the sharper letter counts, or for 4.2(o), finds neither as a statement. The library's `row_card` concludes with the exponent 10 (OAI26lib, D/SeparatorTree.lean, extraction line 375; the exponent 7 is an intermediate step of its calculation, line 381), its panel alphabet is bounded by the exponent 1000 (D/DiskPanel.lean, extraction line 189), and no declaration of D/SeparatorProgress.lean compares a `Step` with the merging rounds of EdgeSeparatorsOfMinorSparseGraphs §8.1. The routes of 2.1(d), 2.3, 3.4 and 4.2(o) prove all of these in full, so nothing is unsupported.

The smallest change: add to the list in that sentence the counts (M + B + 2)^7, (M + 2)^5 and (M + b + 2)^126, and 4.2(o).

## C02 — The halving of arcs in 4.1(d) is already stated by NoPatchRuleByDiagonalization §2.2(b) and is not cited

The route of 4.1(d) (line 367) derives, from k-sparseness, that the unordered pairs of distinct labels joined by an edge are at most 100·(#T⁺ + k); the route of 4.1(c) derives that connectedness of an induced map is connectedness of the induced graph. NoPatchRuleByDiagonalization §2.2(b), read at its open head, states both: that (w′, w) is an arc when (w, w′) is, that reachability in the induced map on a block is reachability in the induced simple graph, and that the quotient graph on the nonempty blocks of s has at most 100·(#s + k) edges when G is k-sparse. Section 4.1 says itself that it belongs beside that section, yet its *Needs:* line does not name it, so an implementer proves the count twice.

The smallest change: in the route of 4.1(c) and (d), take these two steps from NoPatchRuleByDiagonalization §2.2(b), add it to the *Needs:* line of 4.1 and to the Dependencies paragraph of Layer 4, and keep what 4.1 adds: the Mathlib `Graph` with its multiplicities, the counts of (a) and (b), the sharper count with T⁺, and the translation into the labelled partitions of EdgeSeparatorsOfMinorSparseGraphs §1.1.

## C03 — NoPatchRuleByDiagonalizationPartVIII does not use (NS), and cites this roadmap for comparison

In Downstream consumers (line 721) the README says that NoPatchRuleByDiagonalizationPartVIII "uses (NS), (PC) and the separator in a compression round". At its open head that roadmap takes (PC) and a separator scheme as hypotheses of its round (its Lean file has a class for panel certificates and one for separators, none for names and sums), and its Scope and ownership lists this roadmap's §§2.4, 3.4 and 7.4 as "a comparison only", for the routes of the classes and the separator constant. The constant itself is right: at shrink 12a, 32768·12a = 393216a and 8·12a + 1 = 96a + 1.

The smallest change: say that NoPatchRuleByDiagonalizationPartVIII takes (PC) and the separator schemes of (CS) at shrink 12a as hypotheses of its compression round and cites 2.4, 3.4 and 7.4 for their routes and for the constant.

## Verified sound

**Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartIII/Suggested.lean` from the content checkout: seven `declaration uses sorry` warnings (lines 247, 253, 262, 300, 346, 359, 368), no error and no other message. No `set_option`, no `lemma`, no sorry'd data, 26 definitions with real bodies. The 33 elaborated signatures were compared with the README statements: `PortMap.isCut_of_mergingSteps` carries `[Fintype V]`, `[Fintype I]`, the injectivity of n, the three hypotheses on (a, b, Q, K) and the step hypothesis for t < 4096b; `PortMap.existsUnique_followsRule` carries `1 ≤ C`; no binder is lost.

**Padding probe, all seven theorems.** Each `sorry` replaced in turn by `simp`, `rfl`, `infer_instance`, `exact ⟨_, le_rfl⟩` and `trivial` on a copy: seven errors each time, so none closes in one tactic. None restates a definition or mirrors a Check.

**Headline theorems.** From the Summary: names and sums (2.2, 2.3; `exists_sumScheme`, `exists_nameScheme`), panels (3.4; `exists_panelCertificate`), separators (7.3, 7.4; `exists_separatorScheme`, `exists_separatorScheme_shrink`), the merging rule (5.3(a); `PortMap.existsUnique_followsRule`), and the iteration 4.4 (`PortMap.isCut_of_mergingSteps`). All are stated; the module docstring says every headline is statable. The radius-one criterion of the panels bullet (3.2) is a step of 3.4 and stays in the README.

**Backticked names.** All 33 names the README attributes to this roadmap are declared in `Suggested.lean`, and every declaration is named in the README.

**Library declarations at the pins.** Mathlib: `Graph` (`Mathlib/Combinatorics/Graph/Basic.lean`), `Graph.induce` (`Mathlib/Combinatorics/Graph/Delete.lean`), `Graph.edgeCut` (`Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean`), `Finite.wellFounded_of_trans_of_irrefl` (`Mathlib/Data/Fintype/Card.lean`), `Finset.min'`; Lean core: `WellFounded.fix_eq`, `WellFounded.induction`, `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self` (each elaborated with `#check`). Tau Ceti: `Graph.nonloopIncidenceCount` (`TauCeti/Combinatorics/Graph/Incidence/Basic.lean`), `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` (`TauCeti/Combinatorics/Graph/Connectivity/Component.lean`). All exist.

**Sampled locators (15 targets), read in the library text at commit 25d68c0.** No file read contains `sorry`, `admit` or `axiom`.

- 1.2: `Parent.Label`, `depth`, `Test` (the three clauses as the README has them, D/SeparatorTree.lean extraction lines 52–56), `Valid`, `Path`, `Valid.root_iff`, `Valid.path`, `Path.reached`, `Valid.preconn`, `Valid.depth_le`, `Valid.le`, `Valid.unique`, `exists_valid` (finite V, card ≤ M, connected, exactly one root).
- 1.3: `sends`, `child`, `child_flip`, `Valid.send_lt`, `Valid.child_lt`, `Valid.topDown`, `subpay`, `Totals`, `totals` (no finiteness, by the order M − depth), `Totals.root_val`, `Totals.child_le`, `Totals.bound`.
- 1.4: `start`, `Prefix`, `prefix_exists`, `Prefix.unique`, `four`, `Prefix.window`, `Prefix.numbering` (injective with values below the number of vertices, the README's bijection onto [#V]).
- 2.1–2.4: `Row`, `row_card`, `read`, `Check`, `CountCheck`, `NameCheck`, `checked`, `checkedPrefix`, `count`; `sumScheme` on the rows for (M, MB, MB + 1); `nameScheme` on the rows for (M, M, M); `HasNames.assemblyStep`; `NameScheme`, `SumScheme`, `HasNames` in D/SeparatorSpec.lean, with the clauses of the README (soundness of sums for any weights, validity for weights at most B).
- 3.1: `PanelChecker.mark`, `key` (4n + p, plus 4M when unmarked, in `Fin (8M)`), `runs`, `mark_eq`, `each_iff`.
- 3.4: `alphabet`, `card`, `root`, `project`, `Fill`, `Accept`, `loc`, `root_unique`, `fill_unique`, `fill_sound`, `cert`, `HasPanelCert.assemblyStep` (taking the class of names), on a sum scheme for (M, 5); `PanelCert`, `HasPanelCert` in D/DiskSpec.lean.
- 4.4: `load_singleton`, `decay`, `iterates` (hypotheses 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)·(4Q + 1) ≤ K; conclusion a `Cut`); `Cut`, `Map.Sparse` (200·(#s + k) arcs), `Map.cross` in D/SeparatorSpec.lean.
- 5.1–5.3: `Trial`, `Hit`, `below`, `below_plus`, `below_lt`, `window`, `hit`, `quantile`, `hit_iff`, `heavy_quantile`; `Pick`, `pick`; `Before`, `before_wf`, `targets`, `Ok`, `Rule`, `rule`, `targeted`, `Rule.ok`, `Rule.no`, `Rule.light`, `Rule.step`: the README's clauses at C = 1024.
- 7.1: `Header`, `volOf`, `degOf`, `targetsOf`, `loadOf`, `DartStat`, `Stat`, `counts`, `weight`, `Check`, `system`, `total`, `totalVol`, `census`, `totalDeg`, `totalLess`, `totalMass`, `totalElig`, `solution_iff`, `solved`; `hist` in D/SeparatorProgress.lean.
- 7.4: `HasSeparator.assemblyStep` takes Q = 2a and b = 4Q = 8a, K = 1025^(4096b)·(4Q + 1); `HasSeparator` asks 0 < K and the bound (M + 2)^e.

**Adversarial pass.** Values computed by my own scripts (exact integers and fractions) or by hand.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 | I = ℕ with r(j, i) iff j = i + 1, Φ(f)(i) = f(i + 1), A = {0, 1}; A empty | two constant solutions; no function at all | both hypotheses needed | none |
| 1.2 (i)–(iv) | every port map on 0, 1, 2 vertices (1, 10, 764 maps), M = #V, every set of roots | 3,077 cases, never two valid labellings; 1,338 connected one-root cases with exactly one, equal to distances and least ports; none when disconnected or rootless | holds; counts as in the Check | none |
| 1.2 counts for three vertices | involutions of 12 darts | 140,152 maps; 140,152 − 3·10·664 − 1000 = 119,232 connected; 140,152·8 = 1,121,216; 119,232·3 = 357,696 | as stated | none |
| 1.3 | path r – u – w, weights 1; one edge with all four peers summed | totals 3, 2, 1; 2·s(r) + s(u) + 1 = 0 has no solution | holds | none |
| 1.4 | star with leaves at ports 1 and 3 | starts 1 and 1 + 1 = 2; numbers 0, 1, 2 | holds | none |
| 2.1(d) | X ≥ 2 | 4 ≤ X², so 4M(t + 1)u ≤ X·X²·X²·X² = X^7 | holds | none |
| 2.2 (`exists_sumScheme`) | M = B = 1 on ≤ 1 vertex, M = 2, B = 1 on two vertices, every root set, weights in {0, 1, 2}; M = 0; weight B + 1 | 27,565 cases; exactly one passing labelling in each of the 5,332 cases of (a); 7,988 passing labellings with one root, all with τ = Σ w; empty alphabet at M = 0; σ = B + 1 ∉ [B + 1] | holds; counts as in the Check | none |
| 2.3 (`exists_nameScheme`) | two-vertex maps, M = 2 and M = 1 | 1,328 connected one-root cases with exactly one labelling, names {0, 1}; none on 764 rootless cases; none at M = 1 on 1,528 cases | holds | none |
| 2.3 count | all M | 4 ≤ (M + 2)², M² ≤ (M + 2)², M + 1 < M + 2: 4M²(M + 1) ≤ (M + 2)^5; M = 1: 8 ≤ 243 | holds | none |
| 3.1 | M = b = 1, one vertex named 0 with terminal 0; no shift; equal names | keys 0, 5, 6, 7; maximum key 4(M − 1) + 3 + 4M = 8M − 1; without the shift key 4 marked above key 0 unmarked | holds | none |
| 3.2, stub clause | the two-vertex map of the Check | φ-cycle (0,0), (0,2), (1,1), (1,0), (0,3), (1,3), (1,2), fixed (0,1); keys 0, 9, 10, 11, 4, 13, 14, 15; roots 3, left side 5; counted darts (0,0), (1,0), (0,3), (1,1), right side 5; marks 1 after (0,0) and 0 after (1,0); (0,0) not a stub | the Check is true | none |
| 3.2, connectedness | v with four stubs, w with 0–2 and 1–3 paired | roots 1 + 1, #V = 2, counted darts 1 + 2: 4 = 3 + 1; area of (x, y, −x, −y) = 2·wedge(x, y) | the Check is true | none |
| 3.4 (`exists_panelCertificate`) | u = M + b + 2 ≥ 3; b = 0 | 8M ≤ u^4, b + 1 ≤ u, M + 7 ≤ u^4: exponents 10 + 4·9 + 2·40 = 126; M = b = 1: 2^28 ≤ 4^36; at b = 0 the one-vertex panel contradicts rootedness, so b ≥ 1 is needed | holds | none |
| 4.1 | loop at ports 0–1; double edge | no non-loop incidence; e = 2, cross = 4; arcs on T⁺ halve to at most 100·(#T⁺ + k) | holds | none |
| 4.2(o), (a)–(c) | path a – b – c, Q = 1; random maps | loads 2, 3, 2; f ≡ 1 is a step at C = 4 (2 < 4), not at C = 2; the identity is a step at C = 2 (2 ≤ 2) and not at C = 4; merged load 3 ≤ 15; 0 ↦ 1 ↦ 2 leaves block 1 = {a} without leader; 728 steps on random maps with C ∈ {1, 2, 5, 1024}, all with merged load ≤ (C + 1)·load | holds | none |
| 4.3 | constants | (2^20 − 824)/256 = 130969/32 = 4092.78…; 100/128 = 25/32; 4096y ≤ 4095x + #V + mk | holds | none |
| 4.4 (`isCut_of_mergingSteps`) | λ = 1 − 824/2^20; b = 0; a = 1, Q = 2, b = 3 | λ^4096 = 0.0399544, 16λ^4096 = 0.63927; b = 0 forces Q = a = 0 and K ≥ 1; 4a·16^(−b) ≤ 2^(−3b−1), 25/206 = 0.1214: sum below 1 | holds | none |
| 5.1 | every weight vector on 1–4 names with entries ≤ 3, C ∈ {1, 2, 3, 4, 1024}, every fallback and trial | 1,294,568 cases, exactly one quantile each, every heavy name among them; w = (1, 3), C = 4: quantiles 0, 1, 1, 1 | holds; count as in the Check | none |
| 5.3 (`existsUnique_followsRule`) | the path at C = 1, 2, 4; 150 random maps (≤ 6 vertices, M ≤ 4, Q ≤ 2) at C ∈ {1, 2, 5, 1024} | targets of b at C = 4: 0, 0, 2, 2; unique solutions (0, 1, 2), (0, 1, 2), (1, 1, 1), each a step; 600 cases, exhaustive over the M^M maps for C ≤ 5: exactly one follows the rule, it is a merging step, and it is the identity when Q = 0 or C = 1 | holds | none |
| 6.1 | two joined singleton roots, weights 1 and 2, unmasked | τ = σ = 1 and 2 at the two roots, equal across the edge: no labelling | masking needed | none |
| 6.2 | M = 2, block 1 absent, χ(1, ·, ·) false | no solution, yet a labelling passes | hypothesis "some solution" needed | none |
| 7.1 | absent block; ranges | header (i, 0, 0, (i, …, i)): load 0 < 0 false; vol ≤ M, degree ≤ 4M | holds | none |
| 7.2(b) | counts | 2 + 3·1024 = 3074; headers ≤ (M + 2)^(1 + 1 + 2 + 1024); M + 6 ≤ (M + 2)³; 1028 + 30·3074 = 93,248 | holds | none |
| 7.3 (`exists_separatorScheme`) | 200 random maps (≤ 6 vertices, injective names in [8]), a = 1, Q = 2 | the rule reaches a fixed point within 2 rounds; blocks connected, each with its leader, a·cross ≤ #V | holds | none |
| 7.4 (`exists_separatorScheme_shrink`) | a = 0, 1; shrink 12a | 93249·32768 = 3,055,583,232; K(0) = 1; log₂ K(1) = 327729.31; 4096·96 = 393216 | holds | none |

**Supplier citations, each read at the supplier's open head.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.2, 2.2–2.4, 3.4, 4.1–4.3, 6.1, 7.3, 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, connected partitions, sparse up to k with 200(#s + k) arcs, crossing number; (c) with the exponents 10, (d) with b ≥ 1 and the exponent 1000, (e) with K ≥ 1 and K = 1025^(32768a)·(8a + 1) |
| 3.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals |
| 4.4, 7.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | the four clauses of a cut, names not asked to be injective |
| 2.4, 3.4, 7.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (NS), (PC), (CS) named and assigned to Part III |
| 3.1–3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | run structures, (a) roots, (b) unique checks, (c) each mark once |
| 3.2 | NoPatchRuleByDiagonalizationPartII §2.5 | yes | yes | the criterion for a boundary net, b ≥ 1 |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | yes | yes | labelled partitions with T⁺ and the converse of the labelled form |
| 4.1, 4.2, 5.3 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes | yes | rounds for C, Q ≥ 1, (L) for distinct centres |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §8.2 | yes | yes | (b) for connected p; (c) with no connectivity hypothesis |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3 | yes | yes | C²y ≤ (C² − C + 2c)x + c(n + Mk) for a (c, k)-sparse p |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1 | yes | yes | from the labelling by vertices; K = (C + 1)^R·(QΔ + 1) and the bound on e(P_R) |

**Dependency check.**

```
depcheck: 90 roadmaps, 372 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic; NoPatchRuleByDiagonalization; NoPatchRuleByDiagonalizationPartII; EdgeSeparatorsOfMinorSparseGraphs
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Duplication.** Searched by object over main and the open heads (name scheme, sum scheme, panel certificate, separator scheme, masked environment, merging step): only the suppliers and NoPatchRuleByDiagonalizationPartVIII. The pinned Mathlib and Tau Ceti have no port maps, labelling schemes or merging rounds. PlanarPricesInPositiveCharacteristic's and EdgeSeparatorsOfMinorSparseGraphs's Lean files state none of the seven theorems; NoPatchRuleByDiagonalizationPartVIII's file restates the two certificate structures in its own namespace and takes the classes as hypotheses. The one overlap is C02.

Overlap check: read NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalization, EdgeSeparatorsOfMinorSparseGraphs, NoPatchRuleByDiagonalizationPartVI, GraphConnectivityAndFlows, PlanarMaps; the classes (NS), (PC), (CS) as statements: PlanarPricesInPositiveCharacteristic §2.2 (cited); run structures: NoPatchRuleByDiagonalizationPartII §2.4 (cited); merging rounds: EdgeSeparatorsOfMinorSparseGraphs §§8.1–9.1 (cited); arcs and edges of quotients: NoPatchRuleByDiagonalization §2.2(b) (C02); nothing else shared.

**Additions.** One record, 4.1, a section of this roadmap that says it belongs beside NoPatchRuleByDiagonalization §2.2, which is still a pull request; no unit file, no change outside the folder.

Downstream use: (NS), name schemes for every M and sum schemes for all M, B, 5 clauses: port maps and environments → PlanarPricesInPositiveCharacteristic §2.2 (`PortMap`, `PortMap.env`); the three clauses of a name scheme → `NameScheme`; the two of a sum scheme → `SumScheme`; existence → 2.3, 2.2 (`exists_nameScheme`, `exists_sumScheme`); the alphabet bounds → 2.1(d). Written and elaborated in a copy of the file from the two theorems.

Downstream use: (PC), a panel certificate for all M and b ≥ 1, 4 clauses: panels → NoPatchRuleByDiagonalization §2.1 (`PortMap.IsPanel`); the clauses → `PanelCertificate`; b ≥ 1 → hypothesis of 3.4; existence → 3.4 with 2.4 (`exists_panelCertificate`). Elaborated in that copy.

Downstream use: (CS), for every a some K > 0 and e with a separator scheme for (M, a, K) of at most (M + 2)^e letters for every M, 5 clauses: cuts → NoPatchRuleByDiagonalization §2.3 (`PortMap.IsCut`); sparseness → PlanarPricesInPositiveCharacteristic §2.2 (`PortMap.SparseUpTo`); the scheme → `SeparatorScheme`; K > 0 and e → 7.4; existence → `exists_separatorScheme_shrink`. Elaborated in that copy with K = 1025^(32768a)·(8a + 1); the same copy derives 7.4 from 7.3 at Q = 2a, b = 8a, and the form at shrink 12a that NoPatchRuleByDiagonalizationPartVIII names. No hypothesis beyond the README's was needed.

**Completeness.** 25 sections in 7 layers, each with a *Needs:* line, a locator and a route; every Check recomputed above is true and each separates a wrong variant (least port, receiving ports, the shift of keys, the stub clause, half-open intervals, idempotence, masking). `metadata.toml` has `topic = "math.CO"` and `core = true`, as the sibling parts have. No machine path, pull-request number, date or LaTeX delimiter in the five files.

Filed text: 15 sections compared (scope, statuses, notions, conventions, §§1–10, "not in this part"), with the end goal of "Why it matters"; departures: none. The statements of §§1–10 are carried with their hypotheses and constants (§3 with the exponents 10 beside the sharper 7 and 5; §5 with 1000 beside 126; §§6–7 at 1024 beside the forms for every C; §10 with Q = 2a, b = 8a). The status "proved in the collection's development" is carried in Conventions and borne out by the files read. The filed citations of LocalCertificationOfGraphProperties, which has no text on main, at an open head or in the merge order, are recorded as a gap is: the statements stand here with routes in full, and Scope and ownership names that roadmap as planned. The filed ids of Part I, Part II and EdgeSeparatorsOfMinorSparseGraphs follow those texts to their present ids.

Source independence: 12 passages compared with 1 source (8 of its files: the docstrings and definitions behind 1.2, 2.1, 3.1, 3.4, 4.2, 5.1, 5.3, 7.1, 7.3, 7.4 and two module headers), none shared beyond formulas and the five condition names the README declares; largest share OAI26lib, 24 of 25 locators; contents compared with the library's files in import order: independent. Seven layers stand against seven files, not one to one (D/SeparatorTree.lean feeds Layers 1 and 2; Layer 7 takes D/SeparatorRound.lean and D/SeparatorConstruction.lean; 4.1 has no file), and the *Needs:* lines force 1 before 2 before 3, 4 before 5 and 6, and 7 last; only the place of Layer 3 among Layers 4–6 is free.

Research link: the three classes are inputs of the diagonal argument of NoPatchRuleByDiagonalization, read from the formal library of the OpenAI Math Release (OpenAI, 2026), which the README's Summary ties to line-bundle classes on surfaces over finite fields and to the rank formula over global function fields; Layer 4 rests on the merging rounds of EdgeSeparatorsOfMinorSparseGraphs. Rests on the README and on OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib, the unrefereed OpenAI collection (repository openai/math, commit 25d68c0, read), which carries every headline. Field: combinatorics of maps and local certification, mathematics. The pull request's author is not the source's. Lowest rung: Lean core well-founded recursion.

## Not verifiable

- The locators of 3.2 and 3.3 into D/DiskEuler.lean, D/Disk.lean and D/Map.lean, and of the unsampled 6.1, 6.2 and 7.2 beyond the existence of their declarations: those three files were not opened; the declarations of D/SeparatorBlock.lean and D/SeparatorRound.lean named there exist.
- The counts of the Checks that depend on a random seed (4.2: 770 steps; 4.3: 369 steps; 7.1: 5,728 evaluations) and of the exhaustive runs I did not repeat (1.4 on three vertices; 3.2: 4 and 406 panels, 138 non-panels, 47,808 cases, which need exact linear algebra on flows): the statements they test were recomputed on my own samples, the case counts were not.
- Automatic checks set aside as false positives: the seven Lean names reported as found nowhere in the pinned libraries are this roadmap's own declarations in `Suggested.lean`.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring: the source says the block size K is polynomial in the shrink parameter; it should be exponential, K = 1025^(32768a)·(8a + 1) in the construction of D/SeparatorConstruction.lean; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` restates the library's `Hit`, `below`, `vol`, `wt`, `degree`, `load` and the four scheme structures under the same or near names, with bodies that agree up to the constant C (openai/math, lean/OAI/…/Diagonal/SeparatorDecision.lean, SeparatorProgress.lean, SeparatorSpec.lean; Apache-2.0).
- Licence: the eight library files beyond the manifest's were read from the publisher's repository under the class the manifest records for its own entry; the manifest was not changed.
- Arrangement: Layers 3 to 7 follow the library's files in their import order; the dependency lines force that order except for the place of Layer 3.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e7a89e0f83d30adfe92be6c07f604d1181bb734f", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
