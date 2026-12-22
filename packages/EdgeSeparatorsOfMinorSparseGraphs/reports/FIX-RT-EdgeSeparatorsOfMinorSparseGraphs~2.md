# FIX-RT-EdgeSeparatorsOfMinorSparseGraphs~2

Both passes of red-team round 2 accept the roadmap. Neither lists a finding (no R or F item). Between them they raise three small corrections and three format notes. All six are applied below: each was checked first, and none is disputed. Their "For the human reviewers" sections were read and changed nothing.

## RT-EdgeSeparatorsOfMinorSparseGraphs~2a/C01 (small correction) — applied

Checked: 8.1 fixes a labelled partition and 8.2(b) uses connected labelled partitions. Both notions are defined in 1.1, and the filed §7 lists "Needs: §1". The needs line of 8.1 was "Mathlib `Graph.edgeCut`; Tau Ceti …" and is now "1.1 (labelled partitions); Mathlib …". I fixed the same pattern in two more places: 8.2 now needs "1.1 (connected labelled partitions), 8.1", and 9.2 needs "1.1 (minor-sparsity), 8.1, 9.1", since its statement quantifies over (c, k)-minor-sparsity. The Dependencies of Layers 8 and 9 were updated to match. No cycle results, because 1.1 needs no section of this roadmap.

## RT-EdgeSeparatorsOfMinorSparseGraphs~2a/C02 (small correction) — applied

Checked: seven parallel edges with opposite cyclic orders give 7 faces of degree 2 and 2Γ = 2 − 2 + 7 − 7 = 0, yet 7 > 3·2. On the doubled triangle the least 2Γ over all rotation systems is 0, and 6 > 3·3 − 6 (computed). Change: 3.2 used to open with "Prove:" and now opens with "Let H be a finite simple graph with n vertices, σ a rotation system of H and M_σ its map (3.1). Prove:". This matches the filed §3(a) ("If G is simple"). I added the seven-edge example as a negative-control Check. Every use of 3.2 (in 3.4, 7.5(c) and the comparison in 3.1) applies it to a simple graph.

## RT-EdgeSeparatorsOfMinorSparseGraphs~2a/N01 (format note) — applied

Checked: the Princeton publication portal lists the paper in J. Graph Theory 103 (2023), no. 3, 599–602. The arXiv v2 PDF prints page numbers 1–3 (AKS line 42). Change: the [AKS] entry under References gains "Published in J. Graph Theory 103 (2023), no. 3, 599–602. Cited by the theorem numbers and page numbers of the arXiv version". The `sources.toml` version note says the same. No DOI is given because I could not confirm one.

## RT-EdgeSeparatorsOfMinorSparseGraphs~2a/N02 (format note) — applied

Checked at the pin: `TauCeti/Combinatorics/RibbonGraph/Contraction.lean` takes faces as the cycles of `α * ρ` and contracts with the rotation `swap x (α x) * ρ`. It keeps the two darts as fixed points of `swap x (α x) * α`. `TauCeti.isPretransitive_closure_swap_mul_swap_mul` (line 176) shows that the contraction stays connected.

Change: the addition (PlanarMaps §1.8) gains a paragraph comparing the two conventions. It shows that the first-return maps of `σ τ` and `τ σ` to `D′` agree (they are conjugate by `τ`, which fixes `D′` pointwise), so the Tau Ceti lemma gives the components clause of the contraction. I added that lemma to the needs line of the addition and to this README's "From Tau Ceti" list. I tested both claims on 10,426 non-loop edges of random maps with 0 failures.

## RT-EdgeSeparatorsOfMinorSparseGraphs~2b/C01 (small correction) — applied

Checked: "the last two" in Scope pointed at both the drawings item and the treewidth item, and the next sentence placed the drawings comparison elsewhere. The old text was "The last two are natural Part IIs. The comparison of rotation genus with the genus of drawings belongs to a roadmap of surface topology." It is now "Further treewidth theory is a natural Part II. Drawings in surfaces, the comparison of rotation genus with the genus of drawings and the Kuratowski–Wagner theorem belong to a roadmap of surface topology." No other roadmap is named.

## RT-EdgeSeparatorsOfMinorSparseGraphs~2b/N01 (format note) — applied

Checked: the Checks of 1.2 and 1.3 quote 1.4, those of 7.4 quote 2.1 and 4.3, and that of 9.3 quotes 10.3. The scan below confirms that none of them is a need. Change: "How to read the build" gains: "A Check may quote another section of this roadmap, a later one included, as a test of the statement it accompanies. Such a quotation is no dependency, and the needs lines do not list it." The section check still reports 0 findings.

## Checks

- **Elaboration:** `lake env lean packages/EdgeSeparatorsOfMinorSparseGraphs/Suggested.lean` gives 11 warnings "declaration uses `sorry`" (lines 92, 100, 109, 142, 170, 186, 200, 220, 238, 255 and 273) and no errors. `Suggested.lean` is unchanged this round.
- **Signatures:** I put `#check @name` for all 22 declarations at the end of a scratch copy and elaborated it once. All 22 types were printed with no error, and they are unchanged from the elaborated signatures supplied with the job, which the round-2 passes compared with the README. Nothing changed.
- **Dependency check:** `depcheck: 73 roadmaps, 261 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check:** `sections: 0 finding(s) against 26c2db596c1e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Supplier additions:** `tauceti_roadmap_worker.additions.package_problems` on the package returns `[]`. `additions.json` and the addition's id (PlanarMaps §1.8) are unchanged.
- **Needs-line scan:** I compared every section's own ids with its needs line mechanically, after the edits. The only ids in a body but not in its needs line are the forward pointers in the comparison paragraph of 3.1, the number "3.1√(ln N)" in 2.2, and "7.2" in the locator sentence of 7.4 (7.4 reaches 7.2 through 7.3). None of these is a need.

## Adversarial pass on the changed statements

| statement | instances | values on each side | result | change |
|---|---|---|---|---|
| 3.2 with H simple, connected bound | K₄; K₂; K₅ | 6 = 3·4 − 6; 1 > 0 (n ≥ 3 excluded); 10 > 9 | holds; n ≥ 3 is needed | hypothesis made explicit |
| 3.2, general bound | edgeless graph on n vertices; empty graph; K₃,₃ | 0 ≤ 3n; 0 ≤ 0; 9 ≤ 12 | holds | none |
| 3.2 on multigraphs (now excluded) | seven parallel edges, opposite and same orders; doubled triangle | F = 7, 2Γ = 0, 7 > 6; F = 1, 2Γ = 6, 7 ≤ 6 + 18; least 2Γ = 0, 6 > 3 (connected bound) | false for multigraphs | Check added |
| 3.1 Check "Parallel edges", recomputed | three edges, both orders | opposite: F = 3, 2Γ = 0; same: F = 1, 2Γ = 2 | agrees with the new Check | none |
| 8.1, 8.2, 9.2 needs | 1.1 needs nothing of this roadmap | no path from 1.1 back to Layers 8–9 | no cycle (section check: 0) | 1.1 added |
| PlanarMaps §1.8, FR(στ) = FR(τσ) on D′ | 10,426 non-loop edges of random maps with 1–6 edges | 0 mismatches | holds | paragraph added |
| PlanarMaps §1.8, orbits of ⟨FR, α\|D′⟩ = orbits of ⟨τσ, τα⟩ restricted to D′ | same edges, every pair of darts in D′ | 0 mismatches | holds; when D′ ∩ (component of e) is empty, the component disappears, as the clause says | none |
| Scope sentence | drawings and treewidth items | each item now has one destination | consistent | reworded |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | PlanarMaps §1.1 | main | yes | face degrees sum to the number of darts; citation unchanged |
| PlanarMaps §1.8 (addition) | PlanarMaps §§1.1 and 1.2 | main | yes | unchanged; the new Tau Ceti lemma was checked at the pin (`TauCeti/Combinatorics/RibbonGraph/Contraction.lean`, line 176) |

8.1, 8.2 and 9.2 gained only a citation of this roadmap's own 1.1.

## For the maintainer

- No name in `Suggested.lean` changed. No section id changed. The addition keeps its id PlanarMaps §1.8.
- The addition gains one paragraph and one Tau Ceti declaration on its needs line. It cites no new roadmap and no new source.
- Ownership: this round states no new construction, so the ownership checks of earlier rounds stand.
- I found no suspicious instruction in the reviews.

## Beyond the filed text

The 3.2 Check on seven parallel edges; the sentence in "How to read the build" on Checks quoting other sections; the comparison with Tau Ceti's ribbon-graph contraction in PlanarMaps §1.8; and the journal details of [AKS] under References.

## Doubts about the filed text

None new.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §3 (a) and the addition to PlanarMaps | 3.2; PlanarMaps §1.8 | same. 3.2 now states the filed hypothesis "G is simple" explicitly. The addition gains a comparison with Tau Ceti's contraction, and its filed clauses are unchanged. |
| §7 | 8.1, 8.2 | same. The needs lines now include 1.1, as the filed "Needs: §1" has it. |
| §8 (b) | 9.2 | same. The needs line now includes 1.1, as the filed "Needs: §§1–3, 7" has it. |
