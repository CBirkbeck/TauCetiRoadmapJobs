# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #5395 at 1201348)

**Verdict:** accepted

**Summary.** An incremental re-review of the 93 lines changed since `dca6117`. The folder is accepted with no finding, no small correction and no format note: the previous review's small correction is repaired (the source paragraphs of 0.3e, the provenance paragraph and the reference entry for Huang's paper are now in English, and say what the earlier text said), and the words that were run together are separated. The English paragraphs were read again against Huang's paper at each locator. Five points are left for the human reviewers, as before.

## Previous findings

- none: the previous report (of `dca6117`) was an acceptance with no finding. Its other remarks, at this head:
- C01 (source paragraphs of 0.3e in Chinese) — repaired: "The full twisted module has ground weight 3/2, and the chosen lift of θ multiplies a vector with k oscillators by (−1)^(k+1). Hence T⁺ is integrally graded with lowest weight 2." (lines 294–296); no CJK character remains in the README.
- N01 (words run together) — repaired: "parameter 1" (line 247), "exceeds (n−2)·2^(n−2)" (4.0f), "1.1–1.2, 1.6–1.7" (7.3a), "§§1.4, 1.6, 3.5", "[II: 1012.4196v2]", "Geom. Funct. Anal. 20(4) (2010), 958–987", "p. 10", "pp. 255".

## Verified sound

Adversarial table (the statements the change touches; values computed in this review).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.3e (English): lift of θ acts by `(−1)^(k+1)`; `T⁺` integral, lowest weight 2 | k = 0, 1, 2 | k=0: −1 at weight 3/2 (excluded); k=1: +1, weight 3/2+1/2=2, dim 24·4096=98304; k=2: −1. Huang9406190 line 465 has the same sign | true; `300+98280+98304=196884` | none |
| 0.3e (English): ground weight 3/2 | rank 24 | 24/16 = 3/2; Huang9406190 line 515 lists the weight-3/2 piece | true | none |
| 0.3e (English): branch `exp(πi)` on four sectors, `−x` formulas only on `T⁺` | integer and half-integer exponents | `(e^{πi}x)^n=(−x)^n` for n∈ℤ; `(e^{πi}x)^{1/2}=i·x^{1/2}`. Huang lines 1082–1083 use `e^{πi}x`; lines 484–485 use −x | true | none |
| 0.3e sources: §1.5 p. 10 gives the four-block fields and refers to Frenkel–Huang–Lepowsky | Huang9406190 lines 470–487, 1325 | §1.5 defines the four cases; the construction is credited to [FHL], whose title is the one the README now spells out; triality proof credited to [FLM2] | as cited | none |
| 0.3e sources: §3.4 Theorem 3.8; §4.1 Theorem 4.1 | lines 1096, 1136 | Theorem 3.8: abelian intertwining algebra, group ℤ₂⊕ℤ₂; Theorem 4.1: `V♮` with the restricted field is a vertex operator algebra | as cited | none |
| 0.3e: "The four-block formula alone does not give an unconditional VOA extension" | Huang lines 476–481 | the source separates defining the field ("direct") from proving the axioms (triality, or Theorem 3.8 with its inputs) | true | none |
| 0.3d: "full q-Pochhammer product at parameter 1 has zero constant factor" | `(a;q)_∞` at a=1 | first factor `1−a·q⁰ = 0`; the positive Euler tail `∏_{n≥1}(1−qⁿ)` has constant term 1 | true (spacing only) | none |
| 4.0f: bound `b_n=1+(n−2)·2^(n−2)` | n = 2, 3, 4 | b₂=1, b₃=3, b₄=9; n=2 gives `E₁(M)⊆C₂(M)`, consistent with `E₁(M)=C₂(M)` | true (spacing only) | none |

The rows for untouched statements stand as in the previous review, of `dca6117`.

Supplier citations of the changed sections, resolved on `main` (af38eb1).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3e | Rank24LatticeConstructions Layer 6 | yes | yes | "Layer 6: the Leech lattice by Construction B and an odd shift"; needs line unchanged |
| From QSeriesPartitionsAndMockModularForms | QSeriesPartitionsAndMockModularForms 1.4, 1.6, 3.5, 8.1, 8.4a | yes | yes | formal q-Pochhammer products; finite-prefix limits; partition-series adapters; real-analytic modular spaces; expansion with parabolic monodromy. Spacing only |
| From ThetaSeries | ThetaSeries 2.4, 2.7, 3.1, 3.3 | yes | yes | rational-model bridge; shells; convergence; q-expansions. Spacing only |
| From JetSchemesAndArcSpaces | JetSchemesAndArcSpaces 0.2, 1.1–1.5, 2.4 | yes | yes | Hasse–Schmidt derivations; jet and arc algebras; canonical arc derivation. Spacing only |
| From VectorValuedModularFunctions | VectorValuedModularFunctions 1.1–1.4, 2.1, 4.1–4.2 | yes | yes | carriers, central compatibility, Hermitian forms, cusp expansion, kernel and finite test. Spacing only |

- Source locators checked against the text: 5 in Huang hep-th/9406190v7 (§1.4 sign of θ, §1.5 p. 10 with its credit to Frenkel–Huang–Lepowsky, the weight-3/2 piece, Theorem 3.8, Theorem 4.1), all as the English text cites them.
- Seeded sample: none of the seven targets (three Checks, the refinement of 5.1e and its provenance, two provenance paragraphs) lies in a changed passage; they stand as verified earlier.
- Translation: each of the four rewritten passages was compared clause by clause with the text it replaces; no hypothesis, locator or target was dropped or added.
- The other changed lines insert a space between a word and a number, section or page; each was read in the diff and changes no statement.
- Dependency check: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the folder.
- Automatic checks: all pass (one note about `import Mathlib`, not a remark).
- Elaboration of `Suggested.lean`: no message, exit 0; the file is unchanged and declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Pull request text: the title and description agree with this head (README only against main, no layer removed or renumbered, the 0.3e passages put into English with the same mathematics, names of Frenkel–Huang–Lepowsky and Frenkel–Lepowsky–Meurman spelled out, eight added suppliers).

Overlap check: read ModularCovariantDifferentialEquations (main), CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms, TensorGroupActionsAndEquivariantization (open); nothing shared, as in the previous review; the other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 4 passages compared with 1 source (Huang hep-th/9406190v7), none shared (the English paragraphs summarise in the roadmap's own words; the sign, weight and branch are forced by the mathematics); no layer added, removed or reordered, so the arrangement was not compared; the text of Frenkel–Lepowsky–Meurman could not be read.

Research link: The headline is Huang's modular tensor category theorem (Huang 2005/2008) with the logarithmic theory of Huang–Lepowsky–Zhang (2010–2011); the moonshine module of Frenkel–Lepowsky–Meurman (1988) is an example, now built by Huang's intertwining-algebra route (1995); also Li (2004), Arakawa–Kawasetsu (2016); README sources, five read at their locators.

## Not verifiable

- Frenkel–Lepowsky–Meurman, Chapters 9–13 and their first pages (255, 297, 341, 373, 417): the book is not openly available; what the README takes from it was checked only through Huang's account in §§1.3–1.5.
- The claims about the external repository beyond the five files opened in an earlier review: not at a pin of this repository.

## Source issues

- **Misprint** in Huang9406190 at §3.4, p. 22: the source says the four-sector space is the sum of the lattice algebra and its θ-fixed subalgebra; it should be the sum of the lattice algebra and its twisted module, as the decomposition into four sectors beside it shows; affects nothing.
- **Misprint** in Huang9406190 at §1.4, p. 10: the source says the bilinear form extending the form on T lives on the lattice algebra; it should be on the twisted module, as its own subscript and defining relations show; affects nothing.

## For the human reviewers

- Licence: the README names many files and declarations of `jcguu95/Lean_VOA` at `72b113f` (Apache-2.0, fork of `Fedor-Popov/Lean_VOA`) as proof material to adapt (README, "Secondary provenance" to the references).
- Scope: about 600 lines of the README are file-by-file notes on that external formalization; whether a roadmap should carry them is not a finding of this review.
- Authorship: the README opens with "Jin-Cheng Guu (@jcguu95) selected the scope … Codex assisted drafting" (lines 37–38).
- Not tested: the moonshine module of 0.3e against Frenkel–Lepowsky–Meurman, whose text could not be read.
- Source status: 0.3e's four-block route cites Huang hep-th/9406190v7, an arXiv text whose p. 4 says the details of its proofs are published elsewhere; Theorem 3.8 has a sketch of proof only.
