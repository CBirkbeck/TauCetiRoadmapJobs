# Review of FiniteTensorAndExactModuleCategories (pull request #6418 at 831061e)
**Verdict:** accepted

**Summary.** Accepted on an incremental re-review: the folder is unchanged since `c55460b` (0 lines), and this round read the pull request's title and description against the head. No finding. One small correction: the description's one sentence on the finite-tensor extensions does not say what this folder gains (§0.6, the projective action matrices of §0.5, the Conventions comparison, the [EO] reference) and lists a result that another folder of the pull request owns. No format note; nothing is left for a human to decide.

## C01 — The description's sentence on the finite-tensor extensions does not describe this folder's change

A reader of the description cannot tell which sections of this roadmap are new, and is told of a target that is not in it. The description says: "The finite-tensor extensions include diagonal multitensor blocks, projective-unit semisimplicity, exactness and projective multiplicity." At this head the folder's change against main is 72 added README lines and no change to `Suggested.lean`: a new §0.6 (semisimplicity of the unit object, the blocks `C_ij`, and `Ext¹(𝟙,𝟙)=0` in characteristic zero), the projective tensor-action formulas and the Cartan comparison inside §0.5, the Conventions comparison with EGNO Definitions 1.2.1 and 1.3.1 and Example 2.3.2, and the new reference [EO]. The statement "projective unit implies semisimplicity" is not in this roadmap: DistinguishedObjectsAndQuasiHopfIntegrals states it in its own §0.1 (its supplier paragraph says "§0.1 here proves projective unit implies semisimplicity"), and this folder adds no exactness target. The vanishing of unit self-extensions and the new section number are not mentioned at all.

A sentence that would be right: "FiniteTensorAndExactModuleCategories (a revision of the roadmap on main; README only, `Suggested.lean` unchanged) gains §0.6: semisimplicity of the unit, the multitensor blocks `C_ij` with their diagonal finite tensor categories, and `Ext¹(𝟙,𝟙)=0` in characteristic zero; §0.5 gains the integer matrices of the two actions on `K₀(proj C)` and the Cartan comparison, with the new reference Etingof–Ostrik Proposition 2.2; no section is removed or renumbered." The later paragraph on the Conventions comparison (three clauses of EGNO 1.2.1, Definition 1.3.1, the direct-sum example, 13 numbered statements kept) agrees with the head and needs no change.

## Previous findings

The previous report (of `c55460b`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6 (cited by the description as "multifusion units", "diagonal multitensor blocks"): unit splits into orthogonal simples; Check on `Vec_k⊕Vec_k` | `Vec_k⊕Vec_k`, unit `(k,k)` | `(k,k)=(k,0)⊕(0,k)`; `(k,0)⊗(0,k)=0`; `(k,0)⊗(k,0)=(k,0)`; `C_12=0`, so two classes, decomposable ✓ | agrees | none |
| §0.6: `Ext¹(𝟙,𝟙)=0` needs characteristic zero; Check on `Rep_k(C_p)` | `Rep_k(C_p)`, char p; `Rep_k(C_2)`, char 0 | char p: `Ext¹(k,k)=H¹(C_p,k)=Hom(C_p,k)`, dimension 1 ≠ 0; char 0: semisimple, 0 ✓ | agrees | none |
| Description: "preserving all 13 existing numbered statements" | headings counted at head and at the merge base | head: 0.1–0.6, 1.1–1.2, 2.1–2.2, 3.1–3.3 = 13; merge base: 12 (no 0.6); none removed or retitled | agrees with the head | none |

The rows for the untouched statements stand as in the previous review, of `c55460b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed) | n/a | n/a | n/a | the folder has no changed section; its *Needs:* lines stand as reviewed |

- Change since `c55460b`: 0 lines in the folder; outside it, the READMEs of BasedRingsAndFusionGradings, FusionArithmeticAndLifting and PivotalSpherical, all folders of this pull request. None of their changed lines alters a citation of this roadmap.
- Cross-roadmap citations resolved: the sections of this roadmap cited from those three folders and from DistinguishedObjectsAndQuasiHopfIntegrals (§§0.1–0.6, 1.1–1.2, 2.1–2.2, 3.1–3.2) all exist at this head with the cited subjects; 13 section headings read.
- Pull request text: title and every sentence on this folder read against the head and the diff against main; one sentence is corrected in C01, the rest agree (projective tensor-action and Cartan matrices in §0.5; the Conventions comparison; revision of an existing roadmap; no dependency pin changed).
- Change against main: 74 lines of the README (72 insertions, 2 deletions), one heading added (§0.6), none removed; no layer removed or retitled; `Suggested.lean` unchanged. Nothing changes outside the pull request's ten roadmap folders (the diffstat outside them is empty).
- Elaboration of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/Suggested.lean`: four `sorry` warnings (lines 66, 72, 82, 90), nothing else. Automatic checks: all passed.
- Dependency check output: `depcheck: 46 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap: no other open pull request changes this folder; no id cited here is dropped by an open pull request, and this pull request drops none.

Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, BraidedFusionAndModularData; nothing shared.

Source independence: changed passages only; 0 passages changed, so none compared; largest share EGNO; contents not compared (no layer added, removed or reordered).

Research link: §0.6 is the Deligne–Milne semisimplicity of the unit and the Etingof–Ostrik absence of unit self-extensions as given in Etingof–Gelaki–Nikshych–Ostrik (2015, §§4.3–4.4); Layers 2–3 are their exact module categories, with Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Math. Surveys Monogr. 205, 2015; AMS notice in the text read), Douglas–Schommer-Pries–Snyder (Kyoto J. Math. 59, 2019; arXiv journal reference) and Etingof–Ostrik (Moscow Math. J. 4, 2004; per EGNO's bibliography). No cited author matches the pull request's author.

## Not verifiable

- The description's counts of its own validation ("Seven exact pinned native files and small F3 basis controls were checked"): a statement about the author's process, with nothing in the folder to compare it with.

## Source issues

- none

## For the human reviewers

- none
