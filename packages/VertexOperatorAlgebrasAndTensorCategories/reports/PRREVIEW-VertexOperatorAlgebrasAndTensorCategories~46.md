# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #5395 at ecd8c0a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `e2a945e`: the page locators of Huang's two 1995 papers in 0.3e, the removal of the sentences about how the sources were read, and two new entries under References. The folder is accepted with no finding: the corrected locators (pp. 44–52 and pp. 18–20) agree with the page numbers printed in q-alg/9505019v1 and q-alg/9505020v1, and no mathematical statement changed. There are no small corrections and one format note, not blocking; five points are left for the human reviewers, as before.

## N01 — The closing sentence of the 0.3e source paragraph attributes the spanning input to FHL/FLM

"The external FHL/FLM decomposition, spanning and construction inputs remain independent proof obligations" (0.3e, lines 326–327): the spanning lemma that §7 of q-alg/9505020 uses is Dong–Mason's and Li's, as the sentence two lines above it says correctly. "The external FHL, Dong–Mason/Li and FLM inputs" would match.

## Previous findings

- none: the previous report (of `e2a945e`) had no finding. Its three non-blocking remarks at this head:
- C01 — repaired: "q-alg/9505019v1, Theorems 16.2–16.3 (manuscript pp. 44–52)" and "q-alg/9505020v1, Theorem 3.5, Proposition 3.7 and Theorem 3.8 (manuscript pp. 18–20)"; both agree with the printed page numbers.
- N01 — repaired: the three sentences on OCR text, PDF downloads and proofs not read are gone; "Retain the specific convergence and finite-factor proof obligations below" and the obligations themselves remain.
- N02 — repaired: both papers have full entries under References; a blank line now precedes "The full twisted module has ground weight 3/2"; "pp. 44–52", "pp. 18–20", "p. 10", "pp. 27–37" carry the space.

## Verified sound

Adversarial table (the diff changes no statement; rows for the statements the changed text cites, values read in this review).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.3e: q-alg/9505019v1 Theorems 16.2–16.3 at manuscript pp. 44–52, with four hypotheses | page feet; hypotheses | Thm 16.2 stated above foot "44" (Hua95TensorIV lines 2575–2600); Thm 16.3 on page with foot "52" (lines 3003–3030). Rational, ℝ-graded irreducibles, conditions 1–2: same four as README | true | none |
| 0.3e: q-alg/9505020v1 Theorem 3.5, Proposition 3.7, Theorem 3.8 at manuscript pp. 18–20 | page feet | Thm 3.5 line 754, foot "18" line 756; Prop 3.7 line 784, foot "19" line 789; Thm 3.8 line 791, foot "20" line 831 | true | none |
| 0.3e: §7's inputs are FHL Theorem 4.7.4 and a Dong–Mason/Li spanning lemma | source §7 | Hua95 lines 1342, 1361 (Theorem 4.7.4 of [FHL]); line 1350 (lemma of Dong–Mason and Li) | true; closing sentence mislabels spanning (N01) | N01 |
| References: both arXiv texts are v1 of 17 May 1995 with the stated titles | first page of each | stamp "q-alg/9505019v1 17 May 1995", title "… vertex operator algebra, IV"; stamp "q-alg/9505020v1 17 May 1995", title "Virasoro vertex operator algebras, …" | true | none |
| 1.6 source line: HLZ II (3.76)–(3.88), pp. 27–37 | — | locator unchanged apart from spacing; printed pp. 27–37 as verified in the review of `e2a945e` | true | none |

The rows for untouched statements stand as in the previous review, of `e2a945e`.

Supplier citations of the changed sections.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3e | Rank24LatticeConstructions Layer 6 | yes | yes | needs line unchanged; the changed sentences cite no roadmap |
| 1.6 (source line) | none (internal: 1.3, 1.3a–b, 1.6a–b, 0.3e) | yes | yes | only the locator sentence changed |

- Source locators checked against the text: 5 (Theorems 16.2, 16.3 of q-alg/9505019v1; Theorem 3.5, Proposition 3.7, Theorem 3.8 of q-alg/9505020v1), each with the number printed at the page foot.
- Seeded sample: "Exact branch and restricted-dual transformations" contains two changed lines (the spacing of "p. 10" and the shortened source line), checked; the other seven targets are untouched and stand as verified earlier. The README flags no locator as unverified.
- Dependency check: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the folder.
- Automatic checks: all pass (one note about `import Mathlib`, not a remark).
- Elaboration of `Suggested.lean`: no message, exit 0; the file is unchanged, declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Pull request text: title and description agree with this head (only the README changes; the two page ranges; the two reference entries; the obligations kept; no target removed); nothing the change does is left unstated.
- Record: no heading, layer or item added, removed or renumbered by the change.

Overlap check: read ModularCovariantDifferentialEquations, VectorValuedModularFunctions (main), TensorGroupActionsAndEquivariantization, CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms (open); nothing shared, as in the previous review; the other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 3 passages compared with 2 sources (q-alg/9505019v1, q-alg/9505020v1), none shared (locators, titles and one sentence of the roadmap's own); no layer added, removed or reordered, so the arrangement was not compared; the text of Frenkel–Lepowsky–Meurman could not be read.

Research link: The headline is Huang's modular tensor category theorem (Huang 2005/2008) with the logarithmic theory of Huang–Lepowsky–Zhang (2010–2011); the moonshine module of Frenkel–Lepowsky–Meurman (1988) is an example, now built by Huang's intertwining-algebra route (1995); also Li (2004), Arakawa–Kawasetsu (2016); README sources, eight read at their locators.

## Not verifiable

- The journal data of the two new reference entries (Journal of Pure and Applied Algebra 100 (1995), 173–216; Journal of Algebra 182 (1996), 201–234): the published versions were not opened; titles, version and date were checked on the arXiv texts.
- Frenkel–Lepowsky–Meurman, Chapters 9–13: the book is not openly available; what the README takes from it was checked only through Huang's account.
- Frenkel–Huang–Lepowsky, Theorem 4.7.4, and the Dong–Mason and Li spanning lemma: not opened; the README names them as inputs still to be supplied and asserts nothing about their content.

## Source issues

- **Gap** in Hua95 (q-alg/9505020v1) at §6, between (6.12) and (6.13), printed p. 27: the source says the expansion at z₂=0 has no logarithm, hence no power of either logarithm occurs near z₁=z₂; it should give a separate argument excluding powers of log((z₁−z₂)/z₂), which the first expansion does not see; affects the proof.
- **Gap** in Hua95 (q-alg/9505020v1) at Lemma 6.1, printed pp. 29–30: the source says tensor products of factor intertwining operators form a subspace of full dimension, so every operator is one such product; it should say every operator is a finite sum of them, a single product when the factor fusion multiplicities are at most one; affects the proof.

## For the human reviewers

- Licence: the README names many files and declarations of `jcguu95/Lean_VOA` at `72b113f` (Apache-2.0, fork of `Fedor-Popov/Lean_VOA`) as proof material to adapt (README, "Secondary provenance" to the references).
- Scope: about 600 lines of the README are file-by-file notes on that external formalization; whether a roadmap should carry them is not a finding of this review.
- Authorship: the README opens with "Jin-Cheng Guu (@jcguu95) selected the scope … Codex assisted drafting" (lines 37–38).
- Not tested: the moonshine module of 0.3e against Frenkel–Lepowsky–Meurman, whose text could not be read.
- Source status: 0.3e's four-block route cites Huang hep-th/9406190v7, an arXiv text whose p. 4 says the details of its proofs are published elsewhere; Theorem 3.8 has a sketch of proof only, and the README lists two steps of q-alg/9505020 §6 as needing separate proofs.
