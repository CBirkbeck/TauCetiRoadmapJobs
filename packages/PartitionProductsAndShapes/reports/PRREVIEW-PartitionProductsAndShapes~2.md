# Review of PartitionProductsAndShapes (pull request #6060 at b831d87)
**Verdict:** needs changes

**Summary.** Changes are needed: the alternative boundary-word formula in a Check gives the wrong inversion count, and the previous ownership conflict with DifferentialPosets remains unresolved. The headline identities passed the small-case computations, and the Lean file elaborates. There is one small correction and no format notes. Source-access and formalization-provenance questions remain for human reviewers.

## R01 (P2) — The alternative boundary-word placement does not count complementary area

The negative control in §3.1 asserts a false general formula. In `TauCetiRoadmap/PartitionProductsAndShapes/README.md`, line 343, “Placing the 1 of row i at `i + μ.rowLen i` instead counts `jk − |μ|` inversions” fails for μ = (1) in a 2×2 rectangle: both rows place their 1 at position 1, giving `0100`, whose two inversions differ from `4 − 1 = 3`. The rule also loses one of the required two 1s.

Keep the valid empty 1×1 example and replace the general assertion with: “Placing the 1s at `i + μ.rowLen i` can merge their positions: `(1)` in a 2×2 rectangle gives `0100`, with only one 1 and two inversions. Even the empty 1×1 diagram gets `10`, with one inversion instead of zero.” The actual definition `i + j − μ.rowLen i` and its Lean statements need no change.

## R02 (P2) — The cover and grading facts still have two independent owners

The previous review's R01 is only partly repaired: the ownership prose is explicit now, but the competing plan remains. Section 4.1, line 368, says “The grading, the cover description and the two counts are targets of this section”. At the supplied head of pull request #3550, `TauCetiRoadmap/DifferentialPosets/README.md`, §4.2, lines 373–404, still independently proves the cover description, grading by cell count, and one-more-addable-than-corners relation, with no citation of this roadmap. Its “Covers”, (D1), and (D2) paragraphs supply directly verifiable witnesses. The description of #6060 acknowledges that #3550 “could cite §4.1”; that proposed future citation does not settle ownership or order.

Choose one direction of supply and make both texts agree. The repair available within this pull request is to import these facts from DifferentialPosets §4.2, retaining the distinct-row-length refinements and cover-pair bijection here, and declare that supplier and merge order. Alternatively, coordinate the reverse citation in #3550 before treating the conflict as repaired. Merely declaring ownership here does not eliminate the other roadmap's independent targets.

## C01 — The proof of Proposition 1.8.6(c) is on page 73

The Source line of §2.2 (`TauCetiRoadmap/PartitionProductsAndShapes/README.md`, line 233) cites “Proposition 1.8.6(c) and its proof, p. 72”. In the specified author version of EC1, the statement is on page 72 and the staircase-subtraction proof is on page 73. Write “Proposition 1.8.6(c), p. 72, proof p. 73”.

## Verified sound

Previous-review disposition: R01 partly repaired, as R02 above explains. C01 repaired by “offers one predicate” and the explicit translation in Downstream consumers; C02 repaired by the “sanity check”/“Complete: a check” descriptions and the two completed short proofs; C03 repaired by “Introduction, p. 500”, Proposition 1.8.3 p. 69 and Corollary 1.8.2 p. 69; C04 repaired by “in Stanley's notation”. N01 repaired by “written … in this roadmap's Suggested.lean”; N02 by visible problem numbers and the References caveat; N03 by the section signs. The remaining page slip is C01 of this report.

The four headline groups in the Summary are multiplicity products and the row-index identity; fixed-side and summed weighted Durfee identities; the cover-pair bijection and count; and the V-partition/unimodal generating functions. All have native statements in Suggested.lean. There is no filed specification and no base version of this folder to preserve. Its metadata correctly says `topic = "math.CO"` and `core = true`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 conjugate multiplicities | every partition through weight 12; 75332 | 5542211; multiplicities 2,2,0,1,2 equal successive row differences | equal | none |
| §1.1 bounded conjugation | n=5,k=2; n=k=0 | three partitions on either side; empty case 1=1 | equal | none |
| §1.1 exact conjugation | n=5,k=2; n=0,k=1 | 2=2; 0=0 | equal | none |
| §1.1 multiplicity-vector size and length | s=2e₀+e₂; s=0 | size 5=2+3, length 3=2+1; empty 0=0 | equal | none |
| §1.1 row-index sum by rows | 75332; empty | 28=5+6+9+8; 0=0 | equal | none |
| §1.1 row-index sum by columns | partitions through weight 12; 75332 | 28=10+10+6+1+1 | equal | none |
| §1.1 column squares | 75332; empty | 76=20+2·28; 0=0 | equal | none |
| §1.2 multivariate product | c=0; S₁={1}, others {0} | constant coefficient 0=0, X₀ coefficient 1=1 | equal | none |
| §1.2 infinitely many sets excluding zero | Sᵢ={1} for all i | each fixed coefficient eventually 0; no finite partition qualifies: 0 | equal | none |
| §1.2 one-variable product | distinct parts at n=4; forced single 1 | 2=2; coefficients 0,1,0 on both sides | equal | none |
| §2.1 length recurrence | n,k≤12; n=5,k=2; n<k | 3=2+1; 0=0+0 below boundary | equal | none |
| §2.1 length series | k=0,1 | 1·1=1; (q+q²+…)(1−q)=q | equal | none |
| §2.1 Euler recurrence | n=1…20 | p(5)=5+3−1=7; p(7)=11+7−2−1=15 | equal | none |
| §2.2 staircase | m<8,k<5; m=2,k=2 | 41,32 map to 2,11: 2=2; k=0 gives [m=0] | bijective | none |
| §2.3 fixed side with marker | n≤20,s<5,a=0,1,2,−1 | s=1,n=3: a+a²+a³ on both sides; a=2 gives 14 | equal | none |
| §2.3 unweighted fixed side | s=0,2,3 | s=0:1; s=2:1,2,5,8,14,20; s=3:1,2,5,10,18 on both sides | equal | none |
| §2.3 summed Durfee identity | n=20,a=1 | sum of fixed-side counts 627=p(20) | equal | none |
| §2.3 dissection conventions | 75332 | square/right/below 9+6+5=20; rows 3+2=5 | equal | none |
| §3.1 rectangle carriers and size | 2×2; 0×2 | six objects, sizes 0,1,2,2,3,4; one empty object | agree | none |
| §3.1 transposition | (3,1) in 2×3 | (2,1,1) in 3×2; 4=4 cells | agree | none |
| §3.1 boundary-word content | every box k,j≤3 | 2×2 empty:0011, two 1s; full:1100, two 1s | equal | none |
| §3.1 boundary inversions | every box k,j≤3 | (2,1):1010, 3=3; empty:0=0; full:4=4 | equal | none |
| §3.1 boundary bijection | k,j≤3 | 2×2:6=choose(4,2); 0×3:1=choose(3,0) | bijective | none |
| §3.1 alternative-placement Check | (1) in 2×2 | 0100:2 inversions; complementary area 3 | unequal | R01 |
| §4.1 grading and cover description | empty,(1),(2),(1,1) | ranks 0→1 and 1→2; each cover adds exactly 1 cell | agree | R02 ownership |
| §4.1 addable and corner counts | 75332; empty | 5=4+1 addables; 4=4 corners; empty 1=0+1 | equal | R02 ownership |
| §4.1 cover-pair bijection | every n≤12 | n=2 images ∅,(1),(2),(1,1), each once | bijective | none |
| §4.1 cover-pair count | ranks 0…5; rank 12 | 1,2,4,7,12,19 on both sides; 272=Σp(0…12) | equal | none |
| §5.1 split and valley criterion | all compositions through 12; empty | [2,1,2]:false=false; [1,2,3,1]:true=true; []:true=true | agree | none |
| §5.1 reverse and monotone maps | [1,3,2]; constant map | reverse [2,3,1] unimodal; constant [0,0,0] unimodal | agree | none |
| §5.1 zero padding | [1,3,2]; empty | 1,3,2,0,… peaks at 1; empty gives constant 0 | agree | none |
| §5.1 positive log-concavity | [1,2,1]; excluded [1,0,0,1] | 1≤4, unimodal; 0≤0 twice but nonunimodal, positivity fails | agree | none |
| §5.1 symmetric lower-half condition | R=3:1,2,2,1; R=0 | 1≤2=2≥1; singleton unimodal | agree | none |
| §5.1 Pascal rows | n=0,1,4 | [1];[1,1];[1,4,6,4,1], all unimodal | agree | none |
| §5.2 double partitions and P² | n=0…8 | both:1,2,5,10,20,36,65,110,185 | equal | none |
| §5.2 first-maximum decomposition | n≤12; n=5 | 15 compositions=15 product contributions; n=0:0=0 | equal | none |
| §5.2 V-partitions and bounded products | n=0…8 | both:1,1,3,6,12,21,38,63,106 | equal | none |
| §5.2 Γᵢ fibres and emptiness | n≤12,i≤5; Γ₁ at n=1 | (∅,(1)),((1),∅) both map to (1,∅,∅):2; other fibres 1 | agree | none |
| §5.2 triangular sign series and sieve | n=6; n=0 | θ=1−q+q³−q⁶+…; v(6)=65−36+10−1=38; v(0)=1 | equal | none |
| §5.3 double-partition split | n≤12; n=0,5,12 | 0+1=1;15+21=36;512+653=1165 | equal | none |
| §5.3 unimodal series | n=0…8 | both:0,1,2,4,8,15,27,47,79 | equal | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | PartitionFunctionAsymptotics §2.1 | main | yes | Durfee size, diagonal formula, transpose |
| 3.1 | PeckOrdersAndGaussianUnimodality §4.1 | main | yes | antitone rectangle carrier and grade |
| 2.1, 2.2 prose | QSeriesPartitionsAndMockModularForms §2.4 | main | yes | Euler identities and formal specialization |
| 2.1 prose | QSeriesPartitionsAndMockModularForms §3.5 | main | yes | partition-series adapter |
| 2.3 prose | QSeriesPartitionsAndMockModularForms §4.3 | main | yes | rank refinement, distinguished from length |
| 3.1 prose | PeckOrdersAndGaussianUnimodality §4.2 | main | yes | Gaussian rank numbers and recurrence |
| 3.1 prose | QSeriesPartitionsAndMockModularForms §3.1 | main | yes | rectangle polynomial and subset bridge |
| 3.1 prose | WordAndPermutationStatistics §1.3 | #6060 | yes | binary-word inversion distribution |
| 5.1 prose | PeckOrdersAndGaussianUnimodality §4.5 | main | yes | symmetry and lower-half monotonicity |
| 5.1 Check | PeckOrdersAndGaussianUnimodality §1.2 | main | yes | ancillary example 2,1,2 |
| 4.1, downstream | TableauAlgorithms §2.2 | #6060 | yes | consumes covers for saturated chains |
| 4.1, Scope | DifferentialPosets §4.2 | #3550 | conflicting ownership | R02 |

- Source sample: all 10 seeded sections compared with EC1; 7 Pak locators and Stanley 1989 Introduction p. 500 also opened; unavailable secondary locators listed below.
- Pinned library witnesses: Mathlib `Partition/GenFun.lean:56,170`; Tau Ceti `Partition/Multiplicity.lean:43,56,63`, `Partition/ColumnSquares.lean:77`, `Partition/BoundedGenFun.lean:40,99,117`, `Young/OfRowLens.lean:58,79,88`, `Young/Durfee.lean:264,314,359`, `Order/Peck/Basic.lean:73,76`; their statements support the comparisons used above.
- Cross-roadmap audit: 12 citation rows; the two external Needs citations resolve. Closest-roadmap scopes and object searches examined; conflict recorded as R02.
- Automatic checks: targeted build passed at this head; independently rerun `depcheck: 66 roadmaps, 232 edges, 0 problem(s)` and `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; no reported supplier gap.
- Elaboration: direct Lean run succeeds with 35 sorry warnings only; a fresh copy with `#check @name` for all 53 declarations also succeeds; explicit coefficient-ring, topology and ordered-semiring binders match the README. No binder repair is needed.
- Padding probes: all 35 remaining admissions resisted the tested `rfl`, `simp`, and `infer_instance` alternatives; the two formerly trivial statements are proved sanity checks. No new padding correction is supported by these probes.
- Scope of change: all changed paths belong to the folders authorized for #6060 or its fingerprint record; this folder has no changed base fingerprint. No source manifest or pull-request file was edited.
- Filed text: none found.

Downstream use: cover-pair count, four clauses: diagrams → Mathlib YoungDiagram; rank → card and §4.1 grading; cover → CovBy and §4.1 covBy_iff; counts → Nat.Partition and §4.1 natCard_coverPairs. The statement elaborates on those carriers; ownership is the separate R02 defect.

Downstream use: weighted Durfee identity, four clauses: weight → partCountGenFun; side → durfeeSize and §2.3; bounded factors → boundedPartGenFun/qPochhammer; inverse → invOfUnit 1 with constant term 1. Its existing full signature elaborates for every commutative ring, including the zero ring.

Downstream use: unimodal generating function, four clauses: nonempty compositions → Composition and §§5.1–5.2; θ → triangularSignSeries; P → Nat.Partition.genFun; equality over every commutative ring → §5.3 unimodalCompositions_series. Its existing full signature elaborates without extra hypotheses.

Overlap check: read DifferentialPosets (#3550), PartitionFunctionAsymptotics, PeckOrdersAndGaussianUnimodality and QSeriesPartitionsAndMockModularForms. Durfee size belongs to PartitionFunctionAsymptotics; boxed rank numbers to PeckOrdersAndGaussianUnimodality; Euler identities, rectangle polynomial and rank series to QSeriesPartitionsAndMockModularForms. Cover/grading ownership overlaps DifferentialPosets (R02).

Source independence: 15 passages compared with 3 sources (EC1, Pak, Stanley 1989), with no copied prose identified. EC1 has the largest share, appearing in all 10 numbered sections' Source paragraphs. Its contents were compared: Layers 1–3 split and rearrange §§1.7–1.8, Layer 4 draws on §3.21, and Layer 5 draws on §2.5; the §5.1→§5.2→§5.3 order is forced by the stated needs. EC2's text was unavailable, so its wording comparison remains unverified.

Research link: partition-product and Durfee identities enter the partition-bijection theory surveyed by Pak (2006); Young-lattice covers support differential-poset and tableau theory (EC1 §3.21 and TableauAlgorithms §2.2). Stanley's 1989 survey, Introduction and direct-combinatorial-methods section, connects unimodality to algebra and geometry.

Scope: mainstream mathematics — enumerative combinatorics: Stanley’s Enumerative Combinatorics, Cambridge University Press, volumes 1 (2012) and 2 (2023), carry the headlines; publisher pages verified, EC1 read. No cited authors or owners match chrisromanmiller. Native partitions and diagrams supply the lowest rung; partition bijections and tableau theory supply the research connection.

Publisher evidence: [EC1 second edition](https://www.cambridge.org/core/books/enumerative-combinatorics/3155CDE1D973D49F873BDE2EAF8D7651), [EC2 second edition](https://www.cambridge.org/core/books/enumerative-combinatorics/360F1EEA6B91AE359EE489AC4145EF49). The sources name Stanley, Pak, Andrews, Aigner, Macdonald, Fomin, Auluck, Wright and Axiom Math; none is the pull-request author. The targets serve the published theories named in Research link, and begin directly on pinned library carriers.

## Not verifiable

- EC2 second-edition supplementary problems 1–2, pp. 575 and 626: the sources service reached only the publisher landing page; the cover-pair count's exact locator remains uncertified.
- Andrews, Theorem 1.1, Corollary 1.7, (2.2.9), Theorem 3.1; Aigner, pp. 38 and 126: the sources service found no legal text.
- Macdonald, Chapter I §1 (1.5)–(1.6), and Stanley, Differential posets §1: publisher access returned HTTP 403.
- Auluck (1951): Crossref returned HTTP 429 and the Cambridge landing page yielded no accessible text; Wright (1968): no legal text found.
- Fomin (1994): service marked the Springer citation uncertified, paywalled; no text fetched.
- AxiomMath/EnumerativeCombinatorics at 21382f1: the source service could not classify the GitHub landing page; exact formalization reuse and licence compatibility were not checked afresh.

Automatic checks set aside as false positives: the TeX-subscript warning at README lines 251–252 flags notation inside an inline code span continued across a line break.

## Source issues

- **Misprint** in Stanley EC1 at Proposition 1.8.1, proof, p. 69: the source says membership uses S_j for multiplicity m_i; it should be S_i; affects nothing.
- **Misprint** in Pak, Partition bijections, preprint of 18 September 2002, at §2.2.3, p. 11: the source says the final sum uses sⁿP_k(t); it should be sⁿtⁿP_n(t); affects nothing.

## For the human reviewers

- The exact cover-pair locator in EC2 could not be read. EC1, the source used most, was read with its contents; its proof does verify the fixed-Durfee formula independently.
- The README credits Axiom Math's Lean formalization and supplies a file map. Exact code reuse and licence compatibility at commit 21382f1 remain unverified; inspect that provenance before final approval.
