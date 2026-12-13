# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #5395 at 27b8a76)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `ecd8c0a`: one sentence of the 0.3e source paragraph, which now attributes the retained external inputs to FHL, Dong–Mason/Li and FLM separately. The folder is accepted with no finding: the new attribution agrees with §7 of q-alg/9505020v1 and with the sentence two lines above it, and no mathematical statement changed. There are no small corrections and no format notes; five points are left for the human reviewers, as before.

## Previous findings

- none: the previous report (of `ecd8c0a`) had no finding. Its one non-blocking remark at this head:
- N01 — repaired: "The external FHL, Dong–Mason/Li and FLM inputs remain independent proof obligations" (0.3e, lines 326–327); it matches "FHL 4.7.4 decomposition and Dong–Mason/Li spanning inputs" at line 323.

## Verified sound

Adversarial table (the diff changes no statement; one row for the statement the changed text cites, values read in this review).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.3e: §7 of q-alg/9505020v1 takes the decomposition from FHL Theorem 4.7.4 and the spanning from a Dong–Mason/Li lemma; README lists FHL, Dong–Mason/Li, FLM as separate external inputs | source §7 against README lines 322–327 | Hua95 lines 1342 and 1361: Theorem 4.7.4 of [FHL], decomposition; line 1350: lemma of Dong–Mason and Li, spanning. README line 323 and line 326 now agree with both | true | none |

The rows for untouched statements stand as in the previous review, of `ecd8c0a`.

Supplier citations of the changed sections.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3e | Rank24LatticeConstructions Layer 6 | yes | yes | needs line unchanged; the changed sentence cites no roadmap |

- Source locators checked against the text: 2 (the FHL Theorem 4.7.4 and Dong–Mason/Li attributions in §7 of q-alg/9505020v1, Hua95 lines 1342–1361).
- Seeded sample: none of the eight targets contains a changed line; they stand as verified earlier. The README flags no locator as unverified.
- Dependency check: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the folder.
- Automatic checks: all pass (one note about `import Mathlib`, not a remark).
- Elaboration of `Suggested.lean`: no message, exit 0; the file is unchanged since `ecd8c0a` and declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Pull request text: title and description agree with this head (only the README changes; the second paragraph states this change; no target removed); nothing the change does is left unstated.
- Record: no heading, layer or item added, removed or renumbered by the change.

Overlap check: read ModularCovariantDifferentialEquations, VectorValuedModularFunctions (main), TensorGroupActionsAndEquivariantization, CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms (open); nothing shared, as in the previous review (the one-sentence change touches no owned object); the other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 1 passage compared with 1 source (q-alg/9505020v1), none shared (a sentence of the roadmap's own naming three inputs); no layer added, removed or reordered, so the arrangement was not compared; the text of Frenkel–Lepowsky–Meurman could not be read.

Research link: The headline is Huang's modular tensor category theorem (Huang 2005/2008) with the logarithmic theory of Huang–Lepowsky–Zhang (2010–2011); the moonshine module of Frenkel–Lepowsky–Meurman (1988) is an example, now built by Huang's intertwining-algebra route (1995); also Li (2004), Arakawa–Kawasetsu (2016); README sources, eight read at their locators.

## Not verifiable

- The journal data of the reference entries for Huang's two 1995 papers: the published versions were not opened; titles, version and date were checked on the arXiv texts in the previous review.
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
