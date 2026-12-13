# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #5395 at e2a945e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 103 lines added since `1201348` (two passages: the source obligations for the minimal-model convergence route in 0.3e, and the skew and contragredient transformations Ω_r, A_r under 1.6 with their use for the moonshine A/B blocks). The folder is accepted with no finding: every formula of the new text was recomputed and agrees with Huang–Lepowsky–Zhang II and with Huang's three papers at the cited places, and the two weaknesses the text points out in Huang's Virasoro paper are real. There are one small correction (page numbers off by one) and two format notes, none blocking; five points are left for the human reviewers, as before.

## C01 — The page ranges given for Huang's two 1995 papers are one page early

A reader who opens the arXiv texts at the stated pages lands one page before the theorems. In the source paragraph added to 0.3e (lines 295–300), q-alg/9505019 is cited as "Theorems 16.2–16.3 (manuscript pp.43–51)" and q-alg/9505020 as "Theorem 3.5, Proposition 3.7 and Theorem 3.8 (manuscript pp.17–19)". In q-alg/9505019v1 Theorem 16.2 is stated on the page numbered 44, its proof ends on 51, and Theorem 16.3 is on 52; in q-alg/9505020v1 Theorem 3.5 runs over pages 18–19, Proposition 3.7 is on 19 and Theorem 3.8 on 20 (page numbers read from the foot of each page).

Writing "pp. 44–52" and "pp. 18–20" makes the locators right; the theorem numbers and the hypotheses listed with them are already correct.

## N01 — The added passages narrate how the sources were read

"Its §6 and §7 reproduced OCR proof text has been read; this is not a verified PDF/journal-page dictionary …" (0.3e), "The complete selected proofs were read in the existing pinned text; no new PDF download or whole-paper proof audit is claimed" (the source line under 1.6) and "remain unqualified where their full proofs have not been read" describe the drafting, not the mathematics; a reader a year from now cannot use them. The mathematical content beside them (which steps of the source's proof need a separate argument) is what should stay.

## N02 — Form of the added source lines

The two papers q-alg/9505019 and q-alg/9505020 are cited by arXiv number only and have no entry under References (authors, title, journal); the new paragraph of 0.3e runs straight into the old one beginning "The full twisted module has ground weight 3/2" (line 329, no blank line between); "pp.43–51", "pp.17–19", "p.10" and "pp.27–37" lack the space the rest of the README now uses.

## Previous findings

- none: the previous report (of `1201348`) was an acceptance with no finding, no small correction and no format note.

## Verified sound

Adversarial table (the statements the change adds; values computed in this review).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.6: coefficient of Ω_r(Y) at m is `Σ_j L(−1)^j/j!·exp(−(m+j+1)ζ_r)·Y_(m+j)(w₁,w₂)` | general; Y = vertex operator of V; v = vacuum | expand `e^{xL(−1)}Σ_n Y_n e^{−(n+1)ζ}x^{−n−1}`: n=m+j. On V: sign `(−1)^(m+j+1)`, the skew-symmetry law; vacuum: only j=−m−1, gives `L(−1)^(−m−1)u/(−m−1)!` | true | none |
| 1.6: sum finite, L(−1) not locally nilpotent | fixed w₁,w₂ | `Y_(m+j)(w₁,w₂)=0` for j large by truncation; no condition on L(−1) used | true | none |
| 1.6: inverse of Ω_r is Ω_(−r−1); `Ω_sΩ_r(Y)=Y(·,exp(2πi(r+s+1))x)` | s=−r−1; r=s=0 on exponent 1/2 | `ζ_r+ζ_s=2πi(r+s+1)`, `e^{xL(−1)}e^{−xL(−1)}=1`; s=−r−1: 0; r=s=0, exponent 1/2: factor `e^{πi}=−1≠1`. HLZ10 lines 1468, 1654 | true | none |
| 1.6: A_r formula; type `I(W₁,W₃′;W₂′)`; log x ↦ −log x at x⁻¹ | W₁=V, W₂=W₃=W | HLZ10 (3.87), line 1669, same formula; lines 1671–1673 the −log x convention; on V the operator is the contragredient vertex operator for every r | true | none |
| 1.6: `A_(−r−1)A_r=Id`; `A_sA_r(Y)(w₁,x)=Y(exp(2πi(r+s+1)L(0))w₁,x)` | s=−r−1; r=s=0, weight 1/2 | `x^{2L(0)}e^{xL(1)}x^{−2L(0)}=e^{x⁻¹L(1)}`, conjugated by `e^{ζ_rL(0)}`: `e^{−x⁻¹L(1)}`; leaves `e^{(ζ_r+ζ_s)L(0)}`; weight 1/2: −1. HLZ10 lines 1698, 2031 | true | none |
| 0.3e: skew block is Ω₀(Y_T) | type and value | Ω₀ sends `I(U,T⁺;T⁺)` to `I(T⁺,U;T⁺)`; value `e^{xL(−1)}Y_T(u,e^{πi}x)t`; Huang9406190 line 484 has `e^{xL(−1)}Y(v,−x)u` | true | none |
| 0.3e: `B=ι_U⁻¹A_(−1)(Ω₀(Y_T))(·,x)ι_T`; pairing of `Y_T(u,−x⁻¹)e^{xL(1)}(−x²)^(−L(0))t` against `e^{x⁻¹L(1)}s` | types; r=−1 against r=0 | type `I(T⁺,(T⁺)′;U′)`, conjugated to T⁺⊗T⁺→U; `ζ_(−1)=−πi` gives `e^{−πiL(0)}x^{−2L(0)}=(e^{πi}x²)^{−L(0)}`; moving `e^{x⁻¹L(−1)}` across gives `e^{x⁻¹L(1)}` on s. Huang9406190 line 485 identical. r=0 differs by `e^{2πiL(0)}`, =1 on T⁺ only | true | none |
| 0.3e: "log(1−w) is analytic near w=0 but has a logarithmic singularity at w=1" | w=z₂/z₁ | `1−w=(z₁−z₂)/z₁`; power series at w=0 with radius 1, log at z₁=z₂. Hua95 (9505020) lines 1104–1108 infer vanishing of both log powers from the z₂=0 expansion only | true; the source step is a gap | none |
| 0.3e: Hom-space comparison gives finite sums; a pure tensor needs multiplicity ≤ 1 | dimensions 2⊗1 | pure tensors in a 2-dimensional space ⊗ a line fill it; in 2⊗2 they are the rank-one tensors, not a subspace. Hua95 (9505020) lines 1245–1247 count dimensions of "a subspace" of pure tensors | true | none |
| 0.3e: exponents add and a common bound is kept for products of factors | m=2 | `(wt+wt+s¹)+(wt+wt+s²) > N₁+N₂`, Hua95 (9505020) lines 1329–1331 | true | none |
| 0.3e: hypotheses of q-alg/9505019 Theorems 16.2–16.3 | — | rational; irreducibles ℝ-graded; finitely generated lower-truncated generalized modules are modules; convergence and extension for products or iterates (lines 2575–2581, 3003–3009); same four in the README | as cited; pages off by one (C01) | C01 |

The rows for untouched statements stand as in the previous review, of `1201348`.

Supplier citations of the changed sections, resolved on `main` (dc0845e).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3e | Rank24LatticeConstructions Layer 6 | yes | yes | "Layer 6: the Leech lattice by Construction B and an odd shift"; the needs line is unchanged, the added paragraphs cite no roadmap |
| 1.6 (added block) | none (internal: 1.3, 1.3a–b, 1.6a–b, 0.3e) | yes | yes | all five units exist at this head; 1.6 follows 1.3 and 0.3e in the build, 1.6a–b are named as reused dictionaries |

- Source locators checked against the text: 12. HLZ II 1012.4196v2: (3.76), (3.77), Proposition 3.44 with (3.78), Remark 3.45, (3.87), Proposition 3.46 with (3.88), Remark 3.47, printed pp. 27–37 (correct). q-alg/9505019v1: Theorems 16.2, 16.3. q-alg/9505020v1: Theorem 3.5, Proposition 3.7, Theorem 3.8, §6 with Lemma 6.1 and (6.12)–(6.13), §7. Huang hep-th/9406190v7: p. 10 pairing formula; [H2], [H3] are the two papers named.
- Seeded sample: "Exact branch and restricted-dual transformations" lies in the change and was verified in full (rows 1–5, 7); the other seven targets (three Checks, the refinement of 5.1e and its provenance, two provenance paragraphs) are untouched and stand as verified earlier. The README flags no locator as unverified beyond the proofs it says were not read.
- Dependency check: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the folder.
- Automatic checks: all pass (one note about `import Mathlib`, not a remark).
- Elaboration of `Suggested.lean`: no message, exit 0; the file is unchanged since `1201348` and declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Pull request text: title and description agree with this head (README only against main, no layer removed or renumbered, the 1.6 block on Ω_r and A_r, the 0.3e comparison of the A/B blocks, the obligations for q-alg/9505019 and q-alg/9505020, eight added suppliers); nothing the change does is left unstated.
- Record: the head keeps all 11 layers of the README at the merge base with their titles; the change only adds lines.

Overlap check: read ModularCovariantDifferentialEquations (main), CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms, TensorGroupActionsAndEquivariantization (open); nothing shared, as in the previous review; the other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 6 passages compared with 4 sources (HLZ II, q-alg/9505019, q-alg/9505020, Huang hep-th/9406190v7), none shared (the formulas for Ω_r and A_r and the pairing are forced by the mathematics; the prose around them is the roadmap's own); no layer added, removed or reordered, so the arrangement was not compared; the text of Frenkel–Lepowsky–Meurman could not be read.

Research link: The headline is Huang's modular tensor category theorem (Huang 2005/2008) with the logarithmic theory of Huang–Lepowsky–Zhang (2010–2011); the moonshine module of Frenkel–Lepowsky–Meurman (1988) is an example, now built by Huang's intertwining-algebra route (1995); also Li (2004), Arakawa–Kawasetsu (2016); README sources, eight read at their locators.

## Not verifiable

- Frenkel–Lepowsky–Meurman, Chapters 9–13: the book is not openly available; what the README takes from it was checked only through Huang's account in §§1.3–1.5.
- Frenkel–Huang–Lepowsky, Theorem 4.7.4, and the Dong–Mason and Li spanning lemma that §7 of q-alg/9505020 uses: not opened; the README names them as inputs still to be supplied and asserts nothing about their content.
- The claims about the external repository beyond the five files opened in an earlier review: not at a pin of this repository.

## Source issues

- **Gap** in Hua95 (q-alg/9505020v1) at §6, between (6.12) and (6.13), printed p. 27: the source says the expansion at z₂=0 has no logarithm, hence no power of either logarithm occurs near z₁=z₂; it should give a separate argument excluding powers of log((z₁−z₂)/z₂), which the first expansion does not see; affects the proof.
- **Gap** in Hua95 (q-alg/9505020v1) at Lemma 6.1, printed pp. 29–30: the source says tensor products of factor intertwining operators form a subspace of full dimension, so every operator is one such product; it should say every operator is a finite sum of them, a single product when the factor fusion multiplicities are at most one; affects the proof.

## For the human reviewers

- Licence: the README names many files and declarations of `jcguu95/Lean_VOA` at `72b113f` (Apache-2.0, fork of `Fedor-Popov/Lean_VOA`) as proof material to adapt (README, "Secondary provenance" to the references).
- Scope: about 600 lines of the README are file-by-file notes on that external formalization; whether a roadmap should carry them is not a finding of this review.
- Authorship: the README opens with "Jin-Cheng Guu (@jcguu95) selected the scope … Codex assisted drafting" (lines 37–38).
- Not tested: the moonshine module of 0.3e against Frenkel–Lepowsky–Meurman, whose text could not be read.
- Source status: 0.3e's four-block route cites Huang hep-th/9406190v7, an arXiv text whose p. 4 says the details of its proofs are published elsewhere; Theorem 3.8 has a sketch of proof only, and the README now lists two steps of q-alg/9505020 §6 as needing separate proofs.
