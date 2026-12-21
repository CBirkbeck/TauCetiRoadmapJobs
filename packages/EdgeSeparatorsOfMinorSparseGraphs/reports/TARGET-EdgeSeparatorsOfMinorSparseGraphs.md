# Triage report: TARGET-EdgeSeparatorsOfMinorSparseGraphs (job issue #40679)

**Verdict: design**, name EdgeSeparatorsOfMinorSparseGraphs (kept), no base.

The brief's copy of the filed statement breaks off in filed §4's Route. The full text was read from
the job issue on the board as data: filed §§4–9, "Why it matters" and the source list. No passage
in it, or in any other issue or roadmap read for this job, asked for any action, so nothing is
reported as suspicious.

## 1. Consolidation with open targets and designs

Every open target and design listed in the brief was compared by mathematical object: minors with
linear edge bounds, balanced separators, merging rounds, and the separator files of the collection.
The full issue texts of six candidates were read: #40685, #40722, #40844, #40917, #40836 and #40750.

- **NoPatchRuleByDiagonalizationPartII (#40722).**
  - Its §5 closes the class (SR), "a limited map has sparse minors", in the collection's four-port
    form.
  - Its Comparison reads the collection's `Sparse` as (100, k)-minor-sparsity through
    "EdgeSeparatorsOfMinorSparseGraphs §1(a)". It uses rotation genus "in the sense of
    EdgeSeparatorsOfMinorSparseGraphs §3".
  - Its Needs list "EdgeSeparatorsOfMinorSparseGraphs §§1, 3" as comparisons.
  - It is a consumer.
- **NoPatchRuleByDiagonalizationPartIII (#40844).**
  - Its §6 states "merging steps in the Lean's form, with the progress inequality and its iteration
    derived from EdgeSeparatorsOfMinorSparseGraphs §§7–8 with the Lean's constants". Its Route says
    "the specialisation of ES §§7–8".
  - Its Needs list "ES §§1, 7, 8".
  - It is a consumer. Its four-port forms (C = 1024, c = 100, Δ = 4, darts) are its own.
- **NoPatchRuleByDiagonalizationPartIX (#40917) and Part I (#40685).** They name the cut and the
  separator schemes (CS), (MS) with routes in Parts III and IX. They depend on this roadmap only
  through Part III.
- **LocalCertificationOfGraphProperties (#40836).** It covers labelling schemes, parent labels,
  subtree totals and block totals. It cites only `Led` of SeparatorProgress.lean and states no
  separator or minor bound, so there is no overlap.
- **The remaining open targets and designs** (PressureLaws…, ArithmeticTensorProductFormula…,
  ResolutionInPositiveCharacteristic…, TwistedBundles…, RankGaps…, BooleanCircuits…,
  MetricUltraproducts…, and the blocked arithmetic families) contain no graph minors or separators.

This target (#40679) was filed before all of the NoPatchRule targets, and they build on it. A merge
would put a general library inside a restatement of the collection's port-map forms, so there is
**no merge**.

## 2. Is it planned already?

Searches used `roadmaps grep` over every README at the open heads and on main.

- **Patterns searched.** `balanced separator`, `separator theorem`, `planar separator`, `Lipton`,
  `edge separator`, `vertex separator`; `treewidth`, `tree-width`, `tree decomposition`,
  `hadwiger`, `kostochka`, `mader`, `excluded minor`, `minor-closed`, `K_t minor`, `complete minor`,
  `hyperfinite`, `bounded expansion`, `graph minor`, `IsMinor`, `MinorModel`, `rotation system`;
  and the planar edge bound `3n − 6` / `edge_bound`.
- **Roadmaps on main read directly.** Every graph roadmap was grepped (separator, minor, genus,
  isoperimetric, hyperfinite): GraphConnectivityAndFlows, LaplacianSpectraAndSpanningTrees,
  PlanarMaps, ExpanderGraphs, PerfectAndChordalGraphs, GraphColouring, GraphSearchStructure,
  LocalWeakConvergenceOfGraphs, UniformInfinitePlanarTriangulation, GraphSpectra and
  SpectralGraphBounds.
- **Board packages.** Every `packages/*/target.md` and `README.md` was grepped for the same
  patterns. The only match is GlobalShtukasAndFunctionFieldLanglandsPartII, which uses "separator
  theorem" for automorphic representations. `board-packages-index.txt` lists no package under
  review.
- **Mathlib and Tau Ceti at the pin.** Neither has graph minors (`IsMinor`, `MinorModel`),
  combinatorial maps of graphs (`CombinatorialMap`, `RotationSystem`), balanced separators or
  treewidth. Mathlib's only "Minor" modules are matroid minors.

Findings:

- **GraphConnectivityAndFlows** owns separators between terminals (§1.2, Conventions 2). Its Scope
  and ownership leaves out "General graph contractions, contractible-edge and wheel theorems,
  treewidth, drawings, planar embeddings and surface topology". The balanced separators here,
  relative to a weight, are new. They are built on its `Graph.edgeCut`, deletion and components.
- **PerfectAndChordalGraphs** owns Dirac's separator theorem and minimal a–b separators, and leaves
  out treewidth and tree decompositions.
- **LaplacianSpectraAndSpanningTrees §11.3** defines minors by branch sets, with transitivity,
  minors in steps and the K₃ and K_(1,3) minor facts. It is a supplier.
- **PlanarMaps** owns `CombinatorialMap`, `facePerm`, the underlying `multigraph`, `eulerChar` and
  `genus` (§§1.1–1.2), and root-edge deletion on planar disks (§3.5). Its Scope and ownership leaves
  out "maps of positive genus beyond the definitions of Layer 1" and the planarity of graphs.
- **ExpanderGraphs §1.1** owns the isoperimetric constant, implemented in Tau Ceti. It is a
  supplier.
- **SurfaceTopology** (#271, open, not on main and not in `merge-order/ORDER.txt`):
  - Layer 5 defines `RotationSystem Γ` for multigraphs and proves Heffter–Edmonds–Ringel.
  - Layer 10 defines `Graph.IsPlanar` by plane maps and states `edge_bound_of_isPlanar`,
    `not_isPlanar_K5`, Wagner's theorem and `isPlanar_of_isMinor`, with its own `SimpleGraph.IsMinor`
    as a contraction of a subgraph.
  - It covers only genus 0 and states no minor-sparsity or separator, so there is no duplication.
    It is a comparison, and decision D3 of `target.md` avoids a second carrier.
- **IncidenceGeometryAndTheCrossingLemma** (#3375, open) states e ≤ 3n − 6 for straight-line
  drawings. This is a different hypothesis, and it is compared only.
- **BorelEquivalenceRelations and VonNeumannAlgebras** use "hyperfinite" for equivalence relations
  and operator algebras, which are unrelated.

No roadmap owns the target, so it is **not a duplicate**. No roadmap continues in this direction,
so it is **not a Part II**.

## 3. Suppliers checked

- **LaplacianSpectraAndSpanningTrees §11.3:** read in full. The filing's use of it in §§1–3 and 5
  (`MinorModel`, `IsMinor.trans`, minors in steps, K₃ iff a cycle) matches.
- **GraphConnectivityAndFlows:**
  - Conventions 2 (lines 79–86 of its README): `Graph`, `toSimpleGraph`, parallel edges counted
    separately.
  - §1.1: components and `Graph.componentCount`.
  - §1.2: `Graph.edgeCut`, `Graph.edgeCut_deleteEdges`, terminal separators.
  - Scope and ownership: leaves out contractions and treewidth.
- **PlanarMaps:** §1.1 (face permutation φ = σα, as filed), §1.2 (genus, χ ≤ 2c), §3.5 (root-edge
  deletion by first-return rotation, the planar disk case of the filed deletion (i)), and its Scope
  and ownership.
- **ExpanderGraphs §1.1:** `isoperimetricConstant`, the infimum over nonempty S with 2|S| ≤ n, which
  matches filed §4(e).
- **Mathlib names, all found at the pin:**
  - `Graph.toSimpleGraph` (Combinatorics/Graph/Simple.lean);
  - `SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`, `SimpleGraph.exists_isCycle_of_card_le`
    and `SimpleGraph.Connected.exists_isTree_le` (Combinatorics/SimpleGraph/Acyclic.lean);
  - `SimpleGraph.lineGraph`;
  - `Real.one_sub_le_exp_neg` (Analysis/Complex/Exponential.lean);
  - `Real.exp_neg_one_lt_half` (Analysis/Complex/ExponentialBounds.lean).
- **Tau Ceti:**
  - `SimpleGraph.isoperimetricConstant` (Combinatorics/SimpleGraph/Isoperimetric.lean);
  - `TauCeti.PermutationTriple.eulerChar_le_two_mul_card_monodromyOrbits` and
    `IsConnected.two_sub_two_mul_genus` (Combinatorics/PermutationTriple/EulerCharacteristic.lean);
  - `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle` and
    `TauCeti.orbitCount_mul_swap_of_sameCycle` (GroupTheory/Perm/SwapFactors.lean). These are the
    transposition step of the map calculus.
- **Merge order.** All suppliers are on main. The consumers (NoPatchRule II and III) are targets
  not yet in `ORDER.txt`, and this roadmap must precede them.

## 4. Sources

All five were fetched through the sources service and recorded in the manifest, and `sources check`
reports 0 problems. `needs-references.toml` was not written, since every text needed was read.

- **[JLS]**: the HAL deposit of the published EJC article (CC BY-ND 4.0).
  - Printed page numbers come from the running feet (JLS lines 63, 119, 172, 207, 247, 306, 349,
    398, 420).
  - Theorem 1 is at JLS line 83 (p. 2); Theorems 2–3 at lines 100–111 (p. 2); Corollary 4 and its
    proof at lines 136–152 (p. 3); Fact 5 at line 185 (p. 4); Lemmas 6–8 at lines 209–234 (p. 5);
    the proof of Theorem 1 at line 366 (p. 8); the star example at line 54 (p. 1).
  - The extraction shows "t> 3" in Theorem 1. It is read as t ⩾ 3: Lemma 8 shows "h > 1", yet the
    proof of Theorem 2 applies it with a single set E_1 (h = 1, JLS lines 351–352), so the glyph
    ">" stands for ⩾. For t = 3 the bound 2Δ is also checked by hand: a weighted centroid vertex
    and its at most Δ edges suffice.
- **[AST]**: the copy on N. Alon's page (author-page).
  - Theorem 1.1 is at AST line 55; Theorem 1.2 at line 71; the flap-to-separation remark at
    lines 93–99 (filed §4(c)); Proposition 1.3 at line 101; Theorem 1.5 at line 151; Lemma 2.1 at
    line 193; the proof of Theorem 1.5 at lines 248–300, with the potential |𝒞| + 2(|β(X)| +
    |X ∪ β(X)|) at line 254, as in filed §5(b)'s route; Proposition 4.1 at line 420 (weighted, with
    O-bound).
  - The copy prints no venue. The journal version (JAMS 3 (1990), DOI
    10.1090/S0894-0347-1990-1065053-0) was refused by the publisher's host, so it is not cited and
    its numbering was not compared.
- **[AKS]**: arXiv:2202.08530v2. Theorem 1 is at AKS line 18 (d sufficiently large, minor on
  d/(10√(ln d)) vertices), the minimality step at lines 90–96, and Lemma 2 at line 29. The arXiv
  version is cited, since the journal version was not read.
- **[Diestel6Ch7]**: Diestel, *Graph Theory*, 6th ed., Chapter 7 preview on the author's page,
  image-only and read by OCR. Proposition 7.2.1, Mader's theorem in its average-degree form
  2^(r−2), is at Diestel6Ch7 line 244 of the OCR text (§7.2 "Minors"). It is added as the classical
  locator for filed §2(a), which the filing marked "written here".
- **[OAI26lib]**: the openai/math repository at commit 25d68c0 (author-page, as in other packages'
  manifests).
  - The six cited files were last changed in commit 2c4c41b, according to the GitHub commit list.
  - Every filed line locator was confirmed as a line of the file itself: `Map.Sparse` at
    SeparatorSpec.lean 42–44, `Cut` at 70–74; `Step` at SeparatorProgress.lean 93–96,
    `Step.led` 105, `sum_load` 181, `Step.load_le` 231, `Step.centers` 264, `Step.cross_le` 308,
    `Step.progress` 320–325, `decay` 359; `Rule.step` at SeparatorDecision.lean 210;
    `SparseGenus` at DiskSpec.lean 24–26; `length_bound` and `SparseGenus.assemblyStep` at
    DiskRouting.lean 812 and 834; `Limited` at Disk.lean 70–72.
  - The service's extractions carry four header lines, so file line N is extraction line N + 4.

## 5. Mathematics checked

- **Every filed route** was re-derived by hand:
  - §1(a)–(e), including the apex inequality c(|V| − 1 + k) + |V| − 1 ≤ (c + 1)(|V| + k);
  - §2(a), the induction with d = 2^(t−2) and τ ≥ d;
  - §3(a) and §3(c), with (h − 3)(h − 4) ≤ 12g ⇔ h(h − 1)/2 ≤ 3h − 6 + 6g;
  - §3(b), the Γ-bookkeeping in the three deletion cases;
  - §4(a)–(e);
  - §5(c) from (b);
  - §6(b)–(d);
  - §7(a)–(f), including the layer-cake identity Σ_(s<M)|S_s| = Σ_A ℓ(A) when every load is at
    most M, and the final algebra;
  - §8(a)–(b), with λ = 1 − 1/(8c) and λ^(8c) < e^(−1) < 1/2;
  - §9(a), the dyadic laminar count giving Σ_j 2^(−j/2) = 2 + √2.

  All hold as filed.
- **Recomputed** with a short script in the job's scratch directory:
  - the least rotation genus and its multiplicity for K₄ (genus 0 for 2 of 16), K₅ (genus 1 for 462
    of 7,776) and K₃,₃ (genus 1 for 40 of 64), agreeing with filed §3's Check;
  - (1 − 824/2^20)^4096 ≈ 0.03995;
  - 20t·√(ln t) + 1 ≤ t⁴ for 3 ≤ t < 10⁵ (63.89 at t = 3);
  - 4·5^(3/2)·(2 + 2√2) ≈ 215.9.
- **Generality findings** (decision D5 of `target.md`):
  - Filed §7(c)–(e) do not use connectivity. NoPatchRule Part III §6(b) had to repeat §7(c)'s route
    for this reason.
  - Filed §9 has a weighted general form, the form of [AST] Proposition 4.1. A Cauchy–Schwarz step
    improves its constant 2 + 2√2 to 2 + √2.
  - Filed §5 extends to multigraphs through G^s.
  - Integer c in §8(b) is no loss, by §1(b).
  - The partition form is the better Lean definition of minor-sparsity: it avoids quantifying over
    all types and does not need §11.3's `MinorModel`, which is not in Tau Ceti at the pin.
- **The filed "addition to PlanarMaps §1.2".** It is turned into a section owned here (D2), as other
  triages on this board have done ("owned general statements, not supplier additions"). PlanarMaps
  leaves out positive genus beyond its Layer 1 definitions, and the existing-work principle forbids
  re-planning it.

## 6. Why the verdict

The target is a coherent general library that no roadmap owns: minor-sparse multigraphs, combinatorial
genus as a source of sparsity, balanced separators, the separator theorem for excluded minors and
its edge form, and merging and division theorems. Its suppliers are all on main. Two open targets
already depend on it by name and section. It continues no existing roadmap, so the verdict is
**design**. The design should follow decisions D1–D8 of `target.md`, especially:

- D2: own the map deletion and contraction calculus;
- D3: reuse PlanarMaps' carrier;
- D5: generalise §§7 and 9;
- D6: keep [JLS] Theorem 1 at T2, unless a treewidth target is filed first.
