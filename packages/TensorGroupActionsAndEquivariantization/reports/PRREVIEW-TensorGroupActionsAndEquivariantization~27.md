# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at 55d8f3b)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `55d8f3b`: the folder is as the previous review accepted it, and this round reads the pull request's rewritten title and description against the head and against the change from main. The description now states the three added suppliers, the rewritten field conventions and the new targets of 3.2, and no sentence of it is contradicted by the head. No finding, no small correction, no format note: accepted. One licence question is left for a human, as before.

## Previous findings

- The previous report (of `55d8f3b`) had no finding.
- C01 (earlier small correction) — repaired: the description names "HopfologicalAlgebra §§2.1、3.1", "QuantumGroups §8.5" and "HopfBraidingAndDoubles §§0.1、1.1、2.1–2.2" as new suppliers on main, consumed by §1.1a, as README lines 18–20, 269–274 and 699–709 have them.
- C02 (earlier small correction) — repaired: the description states §0.1 and §1.1 over an arbitrary field, `End_C(1)=k` for full faithfulness, algebraically closed characteristic zero for Layers 2–3, and the support subgroup and `E=D′` targets of 3.2 with their [DGNO] locators.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Description: "檔案差異只有 README" | diff of the head against main | 1 file changed, `README.md`, 362 insertions, 18 deletions; `Suggested.lean` and metadata untouched; 0 headings removed, 5 added, all five named by the description | agrees | none |
| Description: three new suppliers, all on main | headings on main | HopfologicalAlgebra 2.1 (line 218), 3.1 (285); QuantumGroups 8.5 (1564); HopfBraidingAndDoubles 0.1 (53), 1.1 (77), 2.1 (127), 2.2 (142) | resolved | none |
| Description: field conventions | Conventions, lines 37–47; 0.4 line 155; 1.1a line 219; 1.1b line 310 | §0.1, §1.1 "arbitrary field k"; §§0.2, 1.2, 1.3 algebraically closed; 0.4 over ℂ; 1.1a, 1.1b "any field"; Layers 2–3 algebraically closed characteristic zero | agrees | none |
| 3.2 support subgroup, `D′ ∩ Rep(G) = Rep(G/H)` (description's third paragraph) | G=C₂ trivially graded: H={1}; faithful grading: H=G | H={1}: intersection Rep(G), not Vec, grading not faithful; H=G: Rep(G/G)=Vec; [DGNO] Prop. 4.56(iv) (DGNO line 2605) states the same | holds | none |
| 3.2 `D_G` nondegenerate iff `E=D′` | D=Rep(S₃), G=S₃; Rep(G)⊂Rep(G×K) | Rep(S₃): D′=D=E, quotient Vec, nondegenerate; G×K: D′=Rep(G×K)≠E, quotient Rep(K) degenerate; [DGNO] Cor. 4.31(i) (DGNO line 2057) | holds both ways | none |
| 3.2 use of Prop. 4.56(iii) | D′⊆E | 4.56(iii): `D′∨E=(C₁′)^G`; with D′⊆E this is E=Rep(G)=Vec^G, so C₁′=Vec, as README line 448 | holds | none |
| Description: Layer 4 supplier sections | open revision of VertexOperatorAlgebrasAndTensorCategories | units 1.1, 1.6, 10.0b and Layers 8, 9, 10 present at that head; the description's dependency block names that pull request | resolved | none |

The rows for the untouched statements stand as in the previous review, of `55d8f3b`.

- Folder change since the previous review: 0 lines; nothing changed outside the folder. `Suggested.lean` declares nothing: no one-tactic probe, no signature comparison.
- Source locators checked against the text this round: 2 ([DGNO] Corollary 4.31(i), Proposition 4.56(i)–(iv)), both as the README and the description use them.
- Cross-roadmap citations resolved: 7 sections on main in 3 roadmaps, and 3 units plus 3 layers at the open revision of VertexOperatorAlgebrasAndTensorCategories. No section of the folder changed, so the citation table has no row.
- Record: no layer or heading removed or retitled against the merge base; no Lean declaration removed.
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: exit 0, no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read ConcreteFusionCategories, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard; nothing shared (as in the previous review; nothing changed). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage of the folder changed; largest share [EGNO], 13 of 33 bracketed citations; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 1–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky (2014). Rests on the README's references and on [EGNO], [DGNO], [HKL] as read.

## Not verifiable

- The reference entry's statements about declarations of the external Lean repository: not reopened (unchanged).
- The description's statements that a hosted build of this head passed and that a full review of the text against main passed: not checkable from the head.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the reference entry of the README lists the unpublished Lean repository `jcguu95/Lean_VOA` (Apache 2.0, file headers crediting Fedor K. Popov) as a proof source, naming six files and five declarations; README says no code is adapted.
