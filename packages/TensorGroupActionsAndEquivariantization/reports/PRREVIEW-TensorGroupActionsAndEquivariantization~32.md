# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at 8f9eab8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `0ea7be7`: one sentence added to the owned-carrier paragraph of Layer 4 and a fuller [McRae] reference entry. Both format notes of the previous review are repaired, every locator the entry now lists is in arXiv:1910.13226v2 where the body uses it, and the new sentence leaves Layer 4 the single owner of the superalgebra and twisted-module definitions. No finding, no small correction and no format note. The licence question for a human stands as before.

## Previous findings

- N01 — repaired: the [McRae] entry now reads "§§2.1 and 2.3, Definitions 2.1, 2.3, 2.6, 4.1, 4.3 and 4.6; Assumption 3.1, Theorems 3.3, 4.14–4.15 and 4.17, Propositions 4.11 and 4.13, and Remark 4.16", every locator the Layer 4 paragraphs use.
- N02 — repaired: "The vertex operator superalgebra and g-twisted-module definitions belong with the Layer 0 and Layer 1 definitions of VertexOperatorAlgebrasAndTensorCategories; this Layer 4 specifies and owns their construction and comparisons" (line 644).

The previous report had no finding (R) and no small correction (C).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 4, owned carriers (line 644) | VertexOperatorAlgebrasAndTensorCategories Layer 0 | main and its open revision: "Layer 0: conformal VOA foundations" | yes | named as the place the definitions sit beside, not consumed; neither text defines a vertex operator superalgebra |
| Layer 4, owned carriers (line 644) | VertexOperatorAlgebrasAndTensorCategories Layer 1 | main and its open revision: "Layer 1: modules, categories and contragredients" | yes | as above; no general g-twisted module there (only the θ-twisted Leech module of its 0.3e at the open head) |
| Layer 4, owned carriers (line 644) | VertexOperatorAlgebrasAndTensorCategories Layers 7–9 | main and its open revision: P(z)-tensor products, analytic suppliers, HLZ coherence | yes | unchanged text of the changed paragraph |

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Layer 4: Def. 4.6 equivariance ⇔ Def. 2.3 sector condition (Prop. 4.11, 4.13, Thm 4.14, now indexed) | g=id; g=P_A on odd a | g=id: integer modes, and `μ_W M=μ_W` (local module); g=P_A: α=½, modes in ½+ℤ, monodromy −1 on the odd part; McRae lines 1671–1700 | both sides agree | none |
| [McRae] reference entry (changed) | each of the 16 locators listed | §2.1 line 187, §2.3 line 702, Def. 2.1/2.3/2.6 lines 286/438/580, Def. 4.1/4.3/4.6 lines 1498/1537/1561, Prop. 4.11/4.13 lines 1671/1692, rest as before | all present in v2, the version now named | none |
| Layer 4: placement sentence (new) | supplier on main and at its open head searched for "super", "twisted" | Layer 0 and Layer 1 exist under those ids; no superalgebra or general twisted-module definition in either | one owner (this Layer 4) | none |

The rows for the untouched statements stand as in the previous review, of `0ea7be7`.

- Source locators checked against the text: 16 in [McRae] (arXiv:1910.13226v2), all found; the numbered locators of the Layer 4 McRae paragraphs (lines 644–712) are now all in the entry. The seeded sample targets (0.1–3.2) lie outside the change.
- Library declarations opened: `TauCeti/Algebra/Vertex` searched for superalgebra and twisted-module carriers at the pin; none (only bibliography lines naming Li's paper).
- Cross-roadmap citations resolved: 3 (table above), on main and at the supplier's open head.
- Record: no layer or heading removed, retitled or added; nothing changed outside the folder; `Suggested.lean` unchanged and declares nothing (no probe, no signature comparison).
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the description's second paragraph states both changes of this head (the indexed reference, the placement sentence without change of ownership), that only `README.md` changes, and the dependency on the open revision of VertexOperatorAlgebrasAndTensorCategories; no sentence contradicted by the head.
- Overlap check: read ConcreteFusionCategories, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard, VertexOperatorAlgebrasAndTensorCategories; nothing shared. The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 2 passages compared with 1 source ([McRae]), none shared (a list of locators and one sentence of ownership); largest share [EGNO] as in the previous review; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 1–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky, with McRae's twisted-module equivariantization theorem (arXiv:1910.13226). Rests on the README's references and the sources as read.

## Not verifiable

- The reference entry's statements about declarations of the external Lean repository: not reopened (unchanged).
- The description's statements that a hosted build of this head passed and that an independent review of the text passed: not checkable from the head.
- Agreement of the arXiv numbering of [McRae] with its journal version: only arXiv:1910.13226v2 was read, the version the README now names.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the reference entry of the README lists the unpublished Lean repository `jcguu95/Lean_VOA` (Apache 2.0, file headers crediting Fedor K. Popov) as a proof source, naming six files and five declarations; README says no code is adapted.
