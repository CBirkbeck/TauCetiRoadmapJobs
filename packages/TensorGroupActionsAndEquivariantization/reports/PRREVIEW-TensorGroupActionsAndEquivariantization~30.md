# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at 6dc9ef3)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 133 lines added to Layer 4 since `55d8f3b`. The added source routes agree with Huang (q-alg/9704008v3) and with both McRae papers at every locator they use, but the new `*Needs:*` line takes the g-twisted-module carriers (and, in the general statement, the vertex operator superalgebra) from VertexOperatorAlgebrasAndTensorCategories, which defines neither on main nor at its open revision: one finding (P2). There are one small correction and two format notes, none blocking; the licence question for a human stands as before.

## R01 (P2) — The McRae route takes its "twisted-field carriers from the VOA supplier", but no roadmap defines a g-twisted module or a vertex operator superalgebra

The new targets of Layer 4 (the paragraphs on arXiv:1910.13226, Theorems 4.14, 4.15 and 4.17) compare the categorical condition `μ_W(g⊠id) M_(A,W)=μ_W` with "the actual g-twisted fields on these same objects", for "a simple vertex operator superalgebra" A, and their `*Needs:*` line (README line 673) reads "the actual C/A-action and twisted-field carriers from the VOA supplier, with the full conditions above". An implementer who opens the supplier to state the comparison of Theorem 4.14 finds nothing to state it against: one side of the "if and only if" has no definition anywhere.

VertexOperatorAlgebrasAndTensorCategories, on main and at the head of its open revision, has no definition of a g-twisted module for an automorphism g of finite order (g-equivariance of the field, lower truncation, the twisted Jacobi identity; [McRae] Definition 4.6). Its only twisted object is the single θ-twisted module of the Leech lattice algebra in 0.3e, and its Layer 0 says that super analogues "retain their own parity and grading hypotheses" without building them. A search of the roadmaps on main and of the open roadmap pull requests for g-twisted modules and vertex operator superalgebras returns nothing. The category C itself is supplied (generalized modules in its Layer 1, the logarithmic tensor products and HLZ coherence in Layers 7–9), but the `*Needs:*` line names no section for it.

The smallest repair: state the definition here, as a target of Layer 4 in its own short paragraph (the strongly-graded generalized g-twisted module of [McRae] Definition 4.6, for g of finite order, with the pure-even case as the ordinary specialization, and the superalgebra with its parity automorphism if the general statement is kept), with a sentence saying it belongs with the module definitions of VertexOperatorAlgebrasAndTensorCategories Layer 1; or add it to that roadmap in this pull request as a new unit at the end of its Layer 1 and cite it. Then let the `*Needs:*` line cite that definition and, for C, VertexOperatorAlgebrasAndTensorCategories Layer 1 and Layers 7–9 by number.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 4, McRae route, `*Needs:*` (line 673) | VertexOperatorAlgebrasAndTensorCategories, no section: g-twisted fields, vertex operator superalgebra | no: main and the open revision have only the θ-twisted Leech module (0.3e) | no | R01 |
| Layer 4, McRae route, `*Needs:*` (line 673) | VertexOperatorAlgebrasAndTensorCategories, no section: category C of strongly-graded generalized modules with HLZ structure | Layer 1 (generalized modules), Layers 7–9, at the open revision the description names | yes | cite the layers by number (R01) |
| Layer 4, McRae route (line 677) | TannakianCategories: "full supercategory constructions" | open new roadmap; §4.4 has super fiber functors, no monoidal or crossed supercategory | no | C01 |
| Layer 4, Huang route (lines 598–600) | VertexOperatorAlgebrasAndTensorCategories: associativity and convergence inputs | Layer 8 "analytic suppliers and transport" | yes | none |

## C01 — "Full supercategory constructions retain their separate TannakianCategories owner" names an owner that does not state them

Line 677 (and "its original separate owner" for the super parity/twist comparison, line 714) sends a reader to TannakianCategories for monoidal supercategories, superalgebras in a braided category and braided Γ-crossed supercategories. That roadmap, an open pull request not yet on main, treats super vector spaces and super fiber functors (its §4.4); the word "supercategory" does not occur in it, and no other roadmap has these objects. Say instead that the supercategory constructions of [McRae] §§2–3 are outside this roadmap and that only the pure-even specialization is a target here, without naming an owner.

## N01 — The new paragraphs narrate how the sources were read

"The v3 reproduced OCR selected statements and proofs were read; this does not qualify a PDF/journal-page dictionary…" (lines 594–596) and "The selected public HTML proofs were read … remain unqualified" (lines 727–730) describe the drafting, not the mathematics; a reader a year on cannot use them. The mathematical content of both (which inputs the route assumes) is already in the neighbouring sentences.

## N02 — Three points of form in the added text

Huang's paper is cited in the body as [Hu3] but has no entry under References, where the two McRae papers were added; "4.20/4.23" (line 724) are Theorem 4.20 and Corollary 4.23. The added block ends without a blank line before `**Regular algebra orientation.**` (line 731), so that label now renders inside the preceding paragraph. "Three-field absolute convergence" (line 568): the series of Remark 4.5 is a product of two intertwining operators applied to `exp(z₃L(−1))w`, in three variables; "three-variable" would match the source.

## Previous findings

- The previous report (of `55d8f3b`) had no finding, no small correction and no format note.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Layer 4: T_g precomposes the action with g⁻¹ and sends the h-sector to ghg⁻¹ | h-twisted W, `μ′=μ(g⁻¹⊠id)`; composition T_gT_h | `μ′(k⊠id)M=μ(g⁻¹kg⊠id)M(g⁻¹⊠id)`, equals μ′ iff k=ghg⁻¹; `Y∘h⁻¹∘g⁻¹=Y∘(gh)⁻¹`, a left action; [McRae] Def. 2.6(2), Mcr19 line 595 | holds | none |
| Layer 4: source tensorator `T_g(X⊠_A Y)→T_g(X)⊠_A T_g(Y)`, inverse to 0.1's | 0.1 line 50; [McRae] §2.2 | 0.1: `T_g(X)⊗T_g(Y)→T_g(X⊗Y)`; source `τ:T∘⊠→⊠∘(T×T)` (Mcr19 line 566): opposite directions | holds | none |
| Layer 4: `dim A=Σχ dim(Mχ)dim(Mχ*)=|Γ|` | Γ trivial, C₂, S₃ | 1; 1+1=2; 1+1+4=6; [McRae compact] Prop. 4.15 (Mcr18 line 1917) | holds | none |
| Layer 4: `ε_Aι_A=id`, `ι_Aε_A=|Γ|⁻¹Σγ`, `μ_Acoev_A=|Γ|ι_A` | Γ trivial; apply ε_A to the third | trivial Γ: all three are identities; `ε_Aμ_Acoev_A=dim A=|Γ|=ε_A(|Γ|ι_A)`; [McRae] Assumption 3.1, Remark 3.2 (Mcr19 lines 1013–1047) | consistent | none |
| Layer 4: KO Lemma 1.20 used in the marked image | hypotheses of the lemma | KO line 563: C rigid, θ_A=id, dim A≠0, then A rigid iff simple as A-module; README transports θ_A=id, dim A=|Γ|≠0 and keeps simplicity as required | holds | none |
| Layer 4: Theorems 4.14, 4.15, 4.17 of [McRae] | hypotheses in README against source | simple superalgebra, finite G containing parity, abelian C of strongly-graded generalized modules containing V with HLZ structure (Mcr19 lines 1699, 1982, 2124); `Ψ_W=μ_W(1⊠ι)` line 2232 | as stated | none |
| Layer 4: Φ, `Aχ≅Φ(Mχ*)`, J epi then mono | [McRae compact] Thm 3.2, Prop. 3.5, 3.6, 4.3, Thm 4.7, Cor. 4.8, Assumption 4.2 | Mcr18 lines 931, 1111, 1143, 1428 (semisimple target, Prop. 3.6), 1634 (K=ker J, duals, right exactness), 1780, 1413 (grading-restricted) | as stated | none |
| Layer 4: Huang route | Def. 2.1, Thm 2.5, Lemma 4.1, Thms 4.2–4.3, Remark 4.5, Prop. 1.7 | region `|z₁|>|z₂|>|z₃|>0` (Hua97 line 1587 ff.); `h_a+ℤ`, `h_a∈ℝ` after Def. 2.1; finitely many nonzero F_α; iterate uses `x₂+x₀`; HKL Thm 3.4 proof cites [Hu3] (HKL line 525) | as stated | none |
| Layer 4 `*Needs:*`: twisted-field carriers "from the VOA supplier" | supplier on main and at its open revision | twisted: only θ-twisted Leech module (0.3e); no vertex operator superalgebra | not supplied | R01 |

The rows for the untouched statements stand as in the previous review, of `55d8f3b`.

- Source locators checked against the text: 29 (Huang: 7; [McRae]: 11; [McRae compact]: 9; KO Lemma 1.20; HKL Theorem 3.4's citation of [Hu3]); all as the README uses them. The seeded sample targets (0.1–3.2) lie outside the change; 0.1's tensorator convention was recomputed against the new text.
- Cross-roadmap citations resolved: 4 (table in R01); 1 not supplied, 1 owner that does not state the object.
- Record: no layer or heading removed, retitled or added by this change; nothing changed outside the folder; `Suggested.lean` unchanged and declares nothing (no one-tactic probe, no signature comparison).
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: exit 0, no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the description states the Huang and McRae additions, that only `README.md` changes and the dependency on the open revision of VertexOperatorAlgebrasAndTensorCategories; no sentence contradicted by the head.
- Overlap check: read ConcreteFusionCategories, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard; nothing shared (as in the previous review; the change adds no object any of them owns). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 12 passages compared with 5 sources (Huang, [McRae], [McRae compact], [KO], [HKL]), none shared; largest share [EGNO], 13 of 33 bracketed citations, unchanged by this change; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 1–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky, with McRae's twisted-module equivariantization theorem (arXiv:1910.13226). Rests on the README's references and the sources as read.

## Not verifiable

- The reference entry's statements about declarations of the external Lean repository: not reopened (unchanged).
- The description's statements that a hosted build of this head passed and that a full review of the text passed: not checkable from the head.
- Agreement of the arXiv numbering of the three new sources with their journal versions: only the arXiv versions were read (1910.13226v2, 1810.00747v5, q-alg/9704008v3), which are the versions the README cites.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the reference entry of the README lists the unpublished Lean repository `jcguu95/Lean_VOA` (Apache 2.0, file headers crediting Fedor K. Popov) as a proof source, naming six files and five declarations; README says no code is adapted.
