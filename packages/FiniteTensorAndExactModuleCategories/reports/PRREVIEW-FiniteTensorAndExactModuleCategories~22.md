# Review of FiniteTensorAndExactModuleCategories (pull request #6418 at c41f2cf)
**Verdict:** accepted

**Summary.** Accepted on this incremental re-review: the folder is unchanged since the head the previous review read (0 changed lines), and the pull request's title and description, read here against the folder's change from the base, describe it correctly. There are no findings, no small corrections and no format notes. All checks pass and nothing is left for a human to decide beyond final approval; the one source misprint recorded earlier is listed again and affects no roadmap statement.

## Previous findings

The previous report (of `158e1d9`) had no findings, small corrections or format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6 `Ext¹(𝟙,𝟙)=0` in characteristic zero, as the description states it | Rep of Sweedler's 4-dimensional Hopf algebra over ℂ (g²=1, x²=0, gx=−xg); Rep_k(C_p), char p | Sweedler: an (ε,ε)-derivation d has 2d(g)=0 and d(x)=−d(x), so d=0, Ext¹=0; C_p: Ext¹=Hom(C_p,k), dimension 1 | Vanishes in char 0, fails in char p as the Check says | none |
| §0.5 projective action formula `P_i⊗S_j ≅ ⊕_l N_(l,d(j))^i P_l`, named by the description | Same Sweedler category, simples 𝟙 and χ, i=𝟙, j=χ, d(χ)=χ | Right side: only l=χ contributes, [χ⊗χ:𝟙]=1, giving P_χ (dimension 2); left side: P_𝟙⊗χ is projective of dimension 2 with top χ | Both sides P_χ | none |
| Description's fingerprint counts for the current head | Record read against the merge with main | Description: 45 sections of 4 roadmaps, 43 editorial, 2 strengthened; computed: 45 transitions of 4 roadmaps, 43 editorial, 2 strengthened; this folder: 16 editorial, §0.5 strengthened | Agree | none |

The rows for untouched statements stand as in the previous review, of `158e1d9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| none changed | n/a | n/a | n/a | No README section or supplier citation of this folder changed since `158e1d9`. |

- Change since `158e1d9`: 0 lines in the folder (README.md and Suggested.lean identical); against `c6b93de` the pull request changed three files only, none in this folder, as the description says.
- Pull request text against the change from merge base `6fe03b7` (72 insertions, 2 deletions, README only): each sentence on this folder holds — a revision of a roadmap on main; §0.6 added (unit semisimplicity, blocks `C_ij`, `Ext¹(𝟙,𝟙)=0` in characteristic zero); §0.5 gains the action matrices and Cartan comparison; new reference Etingof–Ostrik Proposition 2.2; Conventions comparison with EGNO 1.2.1, 1.3.1, 2.3.2; no heading removed or renumbered (0 removed, 1 added); Suggested.lean unchanged (0 declarations removed, added or restated); no supplier roadmap added or dropped.
- Pins named in the description agree with the manifest: Lean v4.37.0-rc1, Tau Ceti `9843f4f`, Mathlib `9a422c5`.
- Fingerprints: 17 entries of this folder, each read by the check as the record says; 16 `editorial` (Conventions comparison only, statements unchanged) and §0.5 `strengthened`; §0.6 is new and needs no entry.
- Cross-roadmap citations of this folder from the pull request's other folders resolved at this head: §§0.1, 0.2, 0.4, 0.5, 0.6, 1.1, 1.2, 2.1, 2.2 all exist under those ids.
- Elaboration: Suggested.lean elaborates with four `sorry` warnings and nothing else.
- Automatic checks: every worker check passed, including the targeted build and the supplier-gap check. Dependency check, run again: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against 6fe03b714302 (CYCLE, UNRESOLVED and HELD block)`. No change outside the pull request's own folders and its fingerprint record.
- Filed text: none found.

Overlap check: read TensorMoritaAndCentres (main, #6631, #6810), TensorFibreFunctorsAndReconstruction (main, #6810), ConcreteFusionCategories (main, #6810), BraidedFusionAndModularData (#6845); finite exact modules and internal reconstruction belong here; relative products and Morita theory belong to TensorMoritaAndCentres, fibre reconstruction to TensorFibreFunctorsAndReconstruction, concrete classification to ConcreteFusionCategories, and centralizers/modular data to BraidedFusionAndModularData. Nothing shared; #6810 merges cleanly with this pull request.

Source independence: changed passages only; 0 changed README or Lean passages and 0 changed locators, so no new wording or reuse comparison is required. EGNO retains the largest locator share; contents comparison stands from the earlier review because no layer was added, removed or reordered.

Research link: §0.6 is the Deligne–Milne semisimplicity of the unit and the Etingof–Ostrik absence of unit self-extensions as given in Etingof–Gelaki–Nikshych–Ostrik (2015, §§4.3–4.4); Layers 2–3 are their exact module categories, with Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Math. Surveys Monogr. 205, 2015; AMS notice in the text read), Douglas–Schommer-Pries–Snyder (Kyoto J. Math. 59, 2019; arXiv journal reference) and Etingof–Ostrik (Moscow Math. J. 4, 2004; per EGNO's bibliography). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's accounts of checks the author ran (script counts at earlier heads, build job counts, the numerical controls) cannot be recovered from the folder; the checks and elaboration at this head were run again and are above.
- The description is longer than the part quoted to this review; what follows the cut was not read.

## Source issues

- **Misprint** in EGNO at Corollary 4.3.9, printed p. 70: the source says evaluation maps are monomorphisms and coevaluation maps are epimorphisms; it should be evaluation maps are epimorphisms and coevaluation maps are monomorphisms for nonzero objects; affects nothing.

## For the human reviewers

- none
