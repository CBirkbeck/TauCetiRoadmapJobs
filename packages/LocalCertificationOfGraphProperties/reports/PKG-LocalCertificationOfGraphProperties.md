# PKG-LocalCertificationOfGraphProperties

Package of the accepted design of `LocalCertificationOfGraphProperties`. Deliverables: `packages/LocalCertificationOfGraphProperties/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.CO"`, `core = true`), `sources.toml` (updated), `additions.json` (`{"additions": []}`). `design/plan.json` is unchanged: its `gaps` list is empty, so there is nothing to realise or remove.

## Headline theorems

Listed before `Suggested.lean` was written: these are the results a reader would name the roadmap by.

| headline | README | status | Lean |
| --- | --- | --- | --- |
| Spanning trees certified by the root's identifier and the distance: on a connected graph with injective identifiers and T ≤ G, a labelling is accepted exactly when T is a tree and the labelling is v ↦ (id r, dist_T(v, r)) | 2.1(a)–(b) | stated | `spanningTreeTest_iff` |
| Lower bounds for "n odd", "not bipartite", "exactly one mark", "selected edges form a spanning tree" at every radius: (q·2^(β+1))^(4r+2) > (2/3)√n, in the working form with a bit bound β | 3.5 | stated (four theorems) | `cycle_lowerBound_odd`, `cycle_lowerBound_not_bipartite`, `cycle_lowerBound_uniqueMark`, `cycle_lowerBound_spanningTree` |
| Symmetry needs Ω(n²) bits at every radius ([GS] Theorem 6.1), in the working form for verifiers sound for the property | 3.6 | stated | `symmetry_lowerBound` |
| Parent labels: in a valid labelling the depth is the hop distance to the roots; at most one valid labelling; one exists iff every vertex reaches a root (any vertex set, k ≥ 1) | 4.3(b)–(c) | stated | `parentTest_depth`, `parentTest_unique`, `exists_parentTest_iff` |
| Sum and name schemes with exactly one accepted labelling, values in any commutative monoid | 4.5(a)–(b) | stated | `sumCheck_sound`, `existsUnique_sumCheck`, `nameCheck_sound`, `existsUnique_nameCheck` |
| Block sums and systems in block totals compiled to radius one, for every sum scheme | 4.8 | stated | `existsUnique_blockSum`, `blockSum_total`, `BlockSystem.headers_of_test`, `BlockSystem.existsUnique_test` |

Every headline is statable at the pins; none is left unstated. Not taken as headlines, and therefore stated in the README only: the passages between the models and the covering obstruction (1.6–1.7), locally checkable labellings (1.8), parent pointers (2.2), rooted forests, interval numbers and depth-first times (2.3–2.5), the schemes on graphs with identifiers (2.6), the universal schemes (3.1–3.2), the crossing bound for paths (3.3), the four-cycle count (3.4, a lemma of 3.5), composition (4.2), receiving ports (4.4) and the theorem of 4.6. This replaces the design's plan for the Lean file (its Conventions bullet listed 2.3(a), 2.4(a), 3.4 and 4.1), following the brief's rule that the file holds only headlines. The README's "Formal statements" bullet now describes the file as it is.

Definitions made only so that these headlines can be stated, all with real bodies:

- `SpanningTreeTest`;
- `IdInstance`, `IdInstance.IsoViews`, `IdInstance.IsCycleWithIds`, `IdVerifier`, `IdProperty`, `IdVerifier.HasRadius`, `IdVerifier.SoundOnCycles`, `IdVerifier.CompleteOnCycles`;
- `PortMap`, `Env`, `Env.map`, `PortMap.graph`, `PortMap.env`, `PortMap.IsConnectedPartition`;
- `ParentTest`, `Row`, `Sends`, `read`, `RowCheck`, `SumCheck`, `NameCheck`;
- `SumScheme`, `maskEnv`, `BlockSystem`, `BlockSystem.IsSolution`, `BlockSystem.Test`.

No sorry'd data, no `set_option`, no `lemma`, no `#eval`/`#print`.

## Elaboration

Command: `lake env lean <Suggested.lean>` from the content checkout. Result: exit 0, **17** warnings `declaration uses 'sorry'`, no other message. The file is 451 lines; its first line is `module`.

Imports: `#min_imports` reported `Mathlib.Analysis.Real.Sqrt` and `Mathlib.Combinatorics.SimpleGraph.Acyclic`. The header also names `Mathlib.Combinatorics.SimpleGraph.Bipartite`, `.CycleGraph`, `.DeleteEdges` and `.Metric`, which the statements use. The file elaborates with this header, and nothing from Tau Ceti is imported.

`#check @name` was run for all 36 declarations in a scratch copy, and each elaborated type was compared with its README statement. Every binder is present:

- `[NeZero k]` (k ≥ 1) on every Layer 4 theorem;
- `[Fintype V]` on 4.5 and 4.8;
- `[Nonempty X]` and `[Nonempty Y]` on 3.5, where the README requires them;
- `V : Type` in 4.8, the universe where the maps of `SumScheme` range.

Nothing had to change after the comparison. Two differences from the README are written into the README's "Lean:" sentences:

- edge inputs are a map on unordered pairs that is read on the edges only;
- the bijection of 4.5(b) is written as an injective τ with values below #V.

## Duplication sweep and removals

Each definition and theorem was compared, by mathematical object, with the pinned Mathlib and Tau Ceti, the roadmaps on main and the open roadmap pull requests at their heads (the `roadmaps grep`/`show` tools over all 463 open roadmap pull requests of the index, which include the 98 listed).

- **Removed: 4.1, triangular systems** (filed §10(a)). NoPatchRuleByDiagonalizationPartIII §1.1, an open roadmap earlier in the merge order, states it in exactly the same generality: a well-founded relation r on a set I, a nonempty set A, and Φ : A^I → A^I with Φ(f)(i) = Φ(g)(i) whenever f and g agree at every j with r(j, i); then exactly one f satisfies f = Φ(f). The hypotheses and conclusion are identical to the design's 4.1, with no difference. Mathlib and Lean core have `WellFounded.fix` and `WellFounded.fix_eq` but no uniqueness statement (no match for `fix_unique` or similar in Mathlib at the pin). With two open owners, the rule of one owner earlier in the merge order makes NoPatchRuleByDiagonalizationPartIII the owner. 4.1 is deleted and cited in Scope and ownership and under `### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII`. No section of the roadmap needed 4.1, so no *Needs:* line changes. Its three Checks (v = ¬v, powers of two, A empty) went with it: the cited section carries Checks of its own (the chain i ↦ i + 1, A empty). The design's comparison with BooleanCircuitsAndBitArithmetic §3.1 moved to the same Scope bullet. The other Layer 4 ids keep the design's numbers (4.2–4.8), so the plan and the README still match id for id; the plan's target 4.1 corresponds to the citation.
- Lean-core supplier bullet (`WellFounded.fix`, `WellFounded.fix_eq`, `WellFounded.induction`): only 4.1 used it, so it was removed from `### From Mathlib`.
- Checked and kept, with the reason:
  - Port maps with k ports on any type: Tau Ceti has rotation maps only as bare functions (`TauCeti.adjCount`, `rotationPower`, `zigZag`), with no structure, peers, environments or induced maps. The open roadmaps' port maps (ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §2.2, the NoPatchRuleByDiagonalization family, EdgeSeparatorsOfMinorSparseGraphs) all have four ports on finite sets: special cases, recorded in Scope and ownership.
  - The four-cycle bound of 3.4: Mathlib defines `SimpleGraph.zarankiewicz` but proves no upper bound for it. No roadmap on main or open states one (`zarankiewicz`, `Kővári`, `four-cycle-free` searched).
  - The parent labels, subtree totals, preorder numbers, rows, masked environments and block systems at four ports and ℕ (NoPatchRuleByDiagonalizationPartIII §§1.2–1.4, 2.1–2.3, 6.1–6.2): special cases of 2.3, 2.4, 4.3–4.5, 4.7 and 4.8, recorded in Scope and ownership. This roadmap owns the k-port, any-monoid, any-sum-scheme forms.
  - Tau Ceti `RootedForest.lean`, `Descendant.lean` and `ComponentRoot.lean` concern spanning forests as edge sets, switching descendants and component roots, not parent maps with subtree totals: not duplicates.
  - The search for "proof-labelling", "locally checkable", "local certification" and "port numbering" across all roadmaps found only NoPatchRuleByDiagonalizationPartIII's pointer to this roadmap.

## Ownership against open work

Checked with the tools against all open roadmap pull requests at their heads (the 98 listed were among them). The closest roadmaps were read in full or in the relevant sections:

- open: NoPatchRuleByDiagonalizationPartIII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, BooleanCircuitsAndBitArithmetic;
- on main: GraphSearchStructure, ExpanderGraphs, GraphSymmetryAndCayleyGraphs, SpanningTreesAndShortestPaths, ExpanderConstructions.

Outcome:

- **NoPatchRuleByDiagonalizationPartIII.** Owner of the triangular lemma (cited). Its four-port forms are special cases here. Its own Scope and ownership hands the general theory to this roadmap. It cites no section of this roadmap, so it drops no id this roadmap cites.
- **BooleanCircuitsAndBitArithmetic.** It lists this roadmap as a consumer of its §3.1. This roadmap names that section only as a comparison (Scope and ownership), so that consumer line in BooleanCircuitsAndBitArithmetic could read as a comparison. Nothing is required of this package for that.
- **Fully qualified names.** No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap's Lean file. NoPatchRuleByDiagonalizationPartIII's `PortMap`, `SumScheme` and `NameScheme` live in its own namespace, and this file's in `TauCetiRoadmap.LocalCertificationOfGraphProperties`.

## Notions moved down from later roadmaps

None. This roadmap is last in the merge order, and every supplier it names is on main except NoPatchRuleByDiagonalizationPartIII, which is earlier in the merge order.

## What the README could not support

Nothing of the design was dropped for want of support. Corrections and precisions made in this package, beyond the review notes:

1. **3.5, nonempty input sets.** If the set X of vertex inputs is empty, no instance has a vertex. Every verifier is then vacuously a scheme for (i), with s(n) = 0, and at r = 0 and odd n = 37 the inequality reads 4 > (2/3)√37 ≈ 4.055, which is false. The README now says the input sets are nonempty, with X = {0, 1} in (iii) and Y = {0, 1} in (iv), the filed bit inputs. The instance is a new negative-control Check. Lean: `[Nonempty X] [Nonempty Y]` in (i) and (ii), `X = Bool` in (iii), `Y = Bool` in (iv). See also `## Doubts about the filed text`.
2. **3.5 working form.** Stated for a verifier of radius r that is sound for the property on the cycles with identifiers in {1, …, m²}, which is what the route uses. A scheme on any F containing those cycles satisfies this (1.5).
3. **3.6 working form.** Added for verifiers sound for P on F: for infinitely many n some instance of P has a label of more than ε·n² bits in every accepted labelling. The filed s(n) form follows from it by completeness. Completeness is not needed in the working form, so the Lean statement does not assume it and the README states exactly that form.
4. **4.6.** The definition of a sum scheme now reads "for k ∈ ℕ", as nothing in the definition uses k ≥ 1. The theorem (rows form a sum scheme) keeps k ≥ 1.
5. **4.8.** The block-total clause of (a) is also stated for every passing labelling and any weights w : V → A, beside the filed wording ("for it, …"), which stays. The README notes that this clause and the header statement use neither #V ≤ M nor weights in W. The Lean signatures of `blockSum_total` and `BlockSystem.headers_of_test` carry exactly those hypotheses.
6. **3.4 locator.** Changed from "written here (the counting of pairs …)" to "the route, a count of pairs of neighbours, is written here". The bound (n/2)(1 + √(4n − 3)) is the classical bound for the Zarankiewicz number z(n; 2) (Kővári–Sós–Turán 1954; Reiman 1958). [GS] cites Bondy–Simonovits instead (GoosSuomela2016 lines 285, 441, 562), not this bound. The sources service found no legal copy of Kővári–Sós–Turán (DOI 10.4064/cm-3-1-50-57: the publisher's landing page is on a host in no licence class). Under the rule on classical citations, the fact keeps the citation it had, and the work is named here; no request was filed and nothing was added to the manifest.
7. **Names the Lean file does not declare.** `PortMap.induce`, `IsRootedForest`, `IsSubtreeTotal` and `IsIntervalNumbering` were backticked in the design but are not declarations of `Suggested.lean`; the README now writes them in prose.

## Review notes applied

- **C01** (NoPatchRuleByDiagonalizationPartIII and two other roadmaps called "planned"; PartIII described as a reader of this roadmap). Applied:
  - "planned" is dropped everywhere (Summary, Downstream consumers).
  - The Summary now says that the programme uses the four-port, ℕ-valued forms that NoPatchRuleByDiagonalizationPartIII states, and that this roadmap states them for any number of ports and any commutative monoid.
  - Scope and ownership gains the two bullets the note asks for (the triangular lemma of §1.1; the four-port forms of §§1.2–1.4, 2.1–2.3, 6.1–6.2 as the case k = 4, A = ℕ).
  - The `## Downstream consumers` section is removed rather than rewritten (applied differently). NoPatchRuleByDiagonalizationPartIII is earlier in the merge order and reads nothing from this roadmap. The section's other bullet was a guess about unnamed roadmaps.
  - `plan.json` still says "planned" in its summary and consumer entry. The brief allows no change to the plan other than to `gaps`, so it is left as it is.
- **N01** (n has two meanings in 4.8). Applied: 4.8 says that n denotes the names there and that the number of vertices is written #V.

## Adversarial pass

One row per statement written or changed in this package, and per Lean statement. Brute-force scripts in the scratch directory run the exact Lean encodings.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, end goal and chain | filed "Why it matters"; NoPatchRuleByDiagonalizationPartIII Summary and Scope | end goals named as filed; PartIII states four-port forms, cites no section here; TateShafarevichFiniteness on main; RankAndOrderOfVanishing, ZerosOfEllipticLFunctions, NoPatchRuleByDiagonalization, DivisorClassesOnSurfacesOverFiniteFields open (#7620, #7622, #7807, #8015) | holds | "planned" dropped; chain worded as special case |
| Summary, lower-bound bullet | as 3.5 and 3.6 below | same hypotheses as 3.5 (nonempty inputs, n odd for (i), (ii), q) and 3.6 | holds | inputs from nonempty sets; symmetry sentence added |
| `spanningTreeTest_iff` (2.1(a)–(b)) | all connected graphs with ≤ 4 vertices, every T ≤ G, labels with first entries in the identifiers ∪ {0}, d ≤ n | 647 pairs (1 + 2 + 20 + 624), accepted set = {v ↦ (id r, dist_T(v, r))} when T is a tree, ∅ otherwise: 0 mismatches; one vertex: only (id v, 0); K₂ with T = ⊥: nothing accepted | holds | none |
| `IdInstance.IsoViews` (1.3) | two isolated vertices, r = 0; path a–b–c at a, r = 1 | edist(u, w) = ⊤ so B(u, 0) = {u}; ball at a = {a, b}, edge bc not compared | holds | none |
| `IdVerifier.HasRadius` (1.5) | radius r verifier on cycles with n ≥ 2r + 2 | ball = path of 2r + 1 vertices; decisions compared across vertex types `Type` | holds | none |
| `PortMap.graph` (1.2) | one vertex with a loop (k = 2); u, w with two parallel darts | `fromRel` excludes v = w: no edge; one edge uw | holds | none |
| `PortMap.IsConnectedPartition` (1.2) | p constant on a connected map; p injective | one block, the map's underlying graph; singletons, preconnected | holds | none |
| 3.5 statement (inputs nonempty) | X = ∅; r = 0, odd n = 37; n = 3 | no instance, s(n) = 0; (2/3)√37 = 4.055 > 4: inequality fails, so nonemptiness needed; at n = 3: 4 > 1.155 | corrected | nonempty inputs; Check added |
| `cycle_lowerBound_odd`, `_not_bipartite` | n = 5, r = 0: blocks of 2 and 3, 5 + 5 blocks | ids 5·2 + 5·3 = 25 = n²; glued cycle 10 vertices, ids ≤ 25 ≤ 100; colours ≤ (2^(β+1) − 1)² < 4^(β+1); class > (3/2)·5^(3/2) = 16.8 of 25 edges if colours < (2/3)√5 = 1.49 | holds | none |
| `cycle_lowerBound_uniqueMark` | r = 0, β = 0 | q = 2: (2·2)² = 16; glued cycle has 2 marks | holds | none |
| `cycle_lowerBound_spanningTree` | n = 4r + 3 = 3 at r = 0 | `deleteEdges {e : input false}` of the triangle minus one edge = path, a tree; glued hexagon: 2n − 2 = 4 selected edges on 6 vertices, fewer than the 5 of a spanning tree (two paths) | holds | none |
| 3.4 bound | n = 1, 2, 3, 4 | (n/2)(1 + √(4n − 3)) = 1, 3.24, 6, 9.21 vs extremal 1, 3, 6, 9; (3/2)n^(3/2) = 1.5, 4.24, 7.79, 12 | holds | locator reworded |
| `symmetry_lowerBound` (3.6) | verifier rejecting everything on symmetric instances; F with ids bounded by poly(n) vs unbounded | conclusion holds vacuously (cycles give symmetric instances at every n ≥ 3); larger F gives s_ours(n) ≥ s_[GS](n) | holds | working form added |
| `parentTest_depth`, `parentTest_unique`, `exists_parentTest_iff` (4.3) | all 95 port maps with n ≤ 3, k ≤ 2 (involutions on 1, 2, 2, 4, 3, 6 darts: 1 + 2 + 2 + 10 + 4 + 76), every root set (694 cases), depths ≤ n | at most one valid labelling, one exactly when every vertex reaches a root, depths = distances to R: 0 failures; k = 0 excluded by `NeZero` | holds | none |
| `sumCheck_sound`, `existsUnique_sumCheck` (4.5(a)) | one-root cases of the 95 maps, weights in {0, 1, 2}, monoids ℕ (σ, τ ≤ Σw + 1), ℤ/3, ([3], max) | 656 cases: every passing labelling has τ ≡ Σ w; exactly one passes when connected, none when disconnected; 0 failures; path u–r–v: σ = (1, 3, 1) | holds | none |
| `nameCheck_sound`, `existsUnique_nameCheck` (4.5(b)) | one-root cases, σ, τ ≤ n (n = 3, k = 2 sampled at 30%) | 111 cases: τ a bijection onto [n] whenever passing; exactly one when connected; none when disconnected; 0 failures; path: τ = (1, 0, 2) | holds | none |
| `Sends`, `read` | stub at port i; loop (i, j) at a non-root | sends needs π(v) = i, then peer at π is v: δ = δ + 1, impossible; same for the loop | holds | none |
| `SumScheme` (4.6), k ∈ ℕ | M = 1, weight B + 1; M = 0 | σ = B + 1 > MB = B, (S) vacuous; [0] empty and no map has ≤ 0 vertices and one root | holds | "k ≥ 1" moved to the theorem |
| `maskEnv` (4.7) | p constant; p injective with a loop at (i, j) | masked = environment; entry at i is (a v, j) (peer v in own block), other ports (a v, i) | holds | none |
| `existsUnique_blockSum`, `blockSum_total` (4.8(a)) | V empty; singleton blocks; the 221 cases of the next row | empty labelling, unique; rows ((0, 0), w, w); totals = block sums in every case | holds | clause for any weights added beside the filed one |
| `BlockSystem.headers_of_test`, `BlockSystem.existsUnique_test` (4.8) | 221 random cases: n ≤ 3, k ≤ 2, names in {0, 1, 2}, blocks led and connected, H = {0, 1}, one statistic, ω reading own and port-0 headers, random χ, rows over ℤ/3 | 25 with one solution: exactly one passing labelling; 106 with several and 90 with none: passing headers are Hd ∘ p whenever a solution exists; 0 failures | holds | none |
| Scope: PartIII bullets | PartIII §§1.1, 1.2, 1.3, 1.4, 2.1–2.3, 6.1, 6.2 at its head | §1.1 = deleted 4.1 word for word in hypotheses; §1.2 labels in [M] × [4] on any V; §1.3 totals in ℕ over receiving ports; §6.1 for any sum scheme for (M, B) | holds | added (C01) |
| Supplier contracts | `SimpleGraph.fromRel` (`Basic.lean`), `SimpleGraph.deleteEdges` (`DeleteEdges.lean`), `Sym2` (`Data/Sym/Sym2.lean`), `Real.sqrt` (`Analysis/Real/Sqrt.lean`) at the Mathlib pin | each found in the file named | holds | added |

## Dependency check

    depcheck: 96 roadmaps, 414 edges, 0 problem(s)

(An earlier run in the same session, before the last edit of Scope and ownership, printed `depcheck: 91 roadmaps, 399 edges, 0 problem(s)`; both runs report 0 problems.) No UPWARD, CYCLE or moved: line.

## Section check

    sections: 0 finding(s) against 1d78a1cfbf79 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Citations resolved

`roadmaps resolve` on the package README: no cross-roadmap citation and no Lean name found nowhere. The lead the worker listed for the design (`IsDFSForest.isAncestor_iff`) is a declaration of GraphSearchStructure's `Suggested.lean`, stated in its §2.1. A script checked the identifier rule:

- every backticked name of this roadmap's own in the README is declared in `Suggested.lean` (none missing);
- every declaration of `Suggested.lean` appears in the README (structure fields aside).

## Sources

`sources.toml`: `cited_for` of OAI26lib no longer lists 4.1; nothing else changed. Locators were not changed except the 3.4 sentence above. The failed lookup of Kővári–Sós–Turán added nothing to the manifest and no `needs-references.toml` was written. The copied sources stay in the worker's cache; no passage is reproduced.

## Supplier additions

None. The plan's `gaps` list is empty, no statement was found missing from a supplier, and `additions.json` is `{"additions": []}`.

## Metadata

`topic = "math.CO"`, `core = true`. The roadmap states combinatorial theorems about graphs and labellings: existence and uniqueness of labellings, coverings, rooted forests, an extremal bound, and lower bounds proved by gluing. It defines no model of computation, no complexity measure and no algorithm. The same choice was made for GraphSearchStructure (on main) and for NoPatchRuleByDiagonalizationPartIII. A reader who classes local certification as theoretical computer science would drop the key; this is a small correction either way.

## Suspicious text

None found in the inputs read (filed text, design, reports, other roadmaps' READMEs and Lean files, source extractions).

## Filed text

Board issue #40836: thirteen numbered sections in four layers, plus Notation, Relation to the tree, Statuses, Owned elsewhere, Not in this roadmap and Why it matters.

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §1(a)–(b) identifiers, port numberings | 1.1 | reworded |
| §1(c)–(d) port maps, from and to port numberings | 1.2 | reworded |
| §1(e) views, stars, environments | 1.3 | reworded (ball by `SimpleGraph.edist`) |
| §1(f) coverings, with the Check | 1.4 (Checks of 1.2 and 1.4) | reworded |
| §2 preamble | 1.5 | reworded (label size in ℕ∞) |
| §2(a), (c) | 1.6 | reworded |
| §2(b) | 1.6(b) | reworded (the star of no instance is rejected), as in the design |
| §2(d) | 1.7 | moved |
| §3(a)–(c) with the Check | 1.8 | reworded |
| §4(a)–(c) with the Checks | 2.1 | same |
| §5(a)–(b) with the Check | 2.2 | reworded |
| §5(c) (pointer on port maps) | 2.2(d) | corrected: F01 (FIX-DESIGN~4). Filed "on a port map with k ports it is a port in [k]"; new "on port maps with k ≥ 1 ports the pointer is a port in [k]" |
| §6 preamble and (a) | 2.3 | reworded |
| §6(b) | 2.4 | moved |
| §6(c) | 2.5 | moved |
| §7(a)–(b) with the Check | 2.6 | reworded |
| §7(c) | 2.6(c) | corrected: F01 (FIX-DESIGN~4). Filed "On finite port maps or finite anonymous graphs with port numbers … the same tests with the entry a removed"; new "On finite port maps with k ≥ 1 ports, or on finite anonymous graphs with port numbers, … take the tests of (b) without the entry a" |
| §8(a) with the Checks | 3.1 | same |
| §8(b) | 3.2 | reworded (closure under lifts read through graph coverings) |
| §8, its Check | 3.2, first Check | corrected: F01 (FIX-DESIGN~5). Filed "so by §2(d) no local test certifies it on a class containing both"; new "… on a class of port maps with k ≥ 2 ports that contains the port map of the triangle, under a port numbering and inputs, and that of the 6-cycle with the numbering and the inputs pulled back along the covering v ↦ v mod 3 (1.4)" |
| §9(a) with the Check | 3.3 | same |
| §9(b): the four-cycle count inside its route | 3.4 | moved |
| §9(b) | 3.5 | reworded: "with any inputs" is written with nonempty input sets, the bit inputs of (iii) and (iv) named, and a working form for sound verifiers added; the filed inequality is unchanged (see Doubts) |
| §9(c), status T2 | 3.6 | same statement and status; a working form added |
| §10 preamble and (b) | 4.2 | reworded |
| §10(a) | Scope and ownership; Exact supplier contracts | cited: NoPatchRuleByDiagonalizationPartIII §1.1. The cited statement has the same hypotheses and conclusion as the filed one; the filed comparison with BooleanCircuitsAndBitArithmetic §3(a) follows that text to its id §3.1 |
| §11(a)–(d) with the Comparison and the Checks | 4.3 | reworded ("within distance M − 1" read as "distance below M", a plain slip, as in the design) |
| §11(e) | 4.4 | moved |
| §12(a)–(b) with the Comparison and the Checks | 4.5 | same |
| §13 preamble (masked environments) | 4.7 | moved |
| §13(a)–(c), statement and count, with the Checks | 4.8 | reworded: stated for every sum scheme of 4.6, the filed form for the rows of 4.5 kept as its case; (a)'s filed clause kept, with its extension to every passing labelling beside it; n for the names noted |
| Statuses (T1 except §9(c) T2) | Conventions, Routes; 3.6 | same |
| Relation to the tree, Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; the sentence "No roadmap of the tree … treats labelling schemes with a local verifier" is not carried (a claim about the whole project, and PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalizationPartIII state four-port cases) |
| Not in this roadmap | Scope and ownership, last paragraph | same |
| Why it matters (end goal) | Summary, first paragraph | reworded (C01 applied) |

## Beyond the filed text

Inherited from the design:

- 4.6, sum schemes as a class, with 4.8 stated for every sum scheme;
- 3.4 as a section of its own;
- the API lists of 1.1–1.5 and 2.3;
- the explicit forms of 2.4(c), 2.5, 2.6(c), 3.5 and 3.6;
- the added Checks and Examples listed in the design report;
- the comparisons with ExpanderConstructions, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2;
- the supplier GraphSearchStructure §1.1.

Added in this package:

- the Lean statements and definitions listed above, and the README's "Lean:" sentences;
- the working forms of 3.5 (for sound verifiers on cycles) and 3.6;
- the negative-control Check of 3.5 for an empty input set;
- the 4.8(a) clause for every passing labelling and any weights;
- the Scope bullets on NoPatchRuleByDiagonalizationPartIII;
- the supplier entry NoPatchRuleByDiagonalizationPartIII §1.1;
- the Mathlib names `SimpleGraph.fromRel`, `SimpleGraph.deleteEdges`, `Sym2`, `NeZero`.

## Doubts about the filed text

- **§9(b), "with any inputs".** Read literally with an empty set of vertex (or edge) inputs, F contains no cycle. Every verifier is then a scheme with s(n) = 0, and the filed inequality fails (r = 0, odd n = 37: 4 > (2/3)√37 ≈ 4.055 is false). The README reads "any inputs" as presupposing nonempty input sets, which the filed (iii) and (iv) already have (bits). The inequality, the properties and the constants are as filed. A review that reads the filed text literally would call the filed statement false at X = ∅; the README carries the reading under which it is true, with the instance as a Check.
- **§10(a).** Not doubted: it is carried as a citation of NoPatchRuleByDiagonalizationPartIII §1.1, which states it unchanged.
- Carried over from the design, still valid:
  - §11(c) "within distance M − 1" fails at M = 0 if M − 1 is read in ℕ, a plain slip corrected to "distance below M".
  - The "Relation to the tree" sentence that no roadmap treats labelling schemes does not hold (four-port cases elsewhere) and is not carried.
  - §1(e) "dist" is read as `SimpleGraph.edist`.
- I did not open the openai/math repository's licence file. The filed text states Apache-2.0; the manifest records the folder at commit 25d68c0 with the class author-page, as accepted at the design stage.
