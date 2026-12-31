# Review of FiniteTensorAndExactModuleCategories (pull request #6418 at b49b31c)
**Verdict:** accepted

**Summary.** Accepted on this incremental re-review: since the head the previous review read, the folder's README.md and Suggested.lean are unchanged, and the 43 changed lines are the generated progress and status files that the merge of main brought in. The pull request's description, read against this head, describes the folder's change correctly. There are no findings, no small corrections and no format notes; nothing is left for a human to decide beyond final approval. The one source misprint recorded earlier is listed again and affects no roadmap statement.

## Previous findings

The previous report (of `c41f2cf`) had no findings, small corrections or format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.1 projective iff injective in an exact module category (cited by the merged progress text) | `Rep_k(C_p)`, char p, acting on itself; m = `k[C_p]`, m = trivial `k`. Control: `Vec_k` acting on modules of the 2×2 upper triangular algebra | `k[C_p]`: projective yes, injective yes (Frobenius algebra). Trivial `k`: dimension 1, not divisible by p, so neither. Control: the simple projective is not injective, and `k⊗m=m` is not always projective | Both sides agree when the action is exact; the control is not exact, so the hypothesis is needed | none |
| §0.3 a right exact linear functor between finite linear categories has a right adjoint (cited by the merged progress text) | F: `Vec_k → k[x]/(x²)`-mod, V ↦ V with x acting by 0; candidate adjoint G(N) = ker(x on N) | `Hom(F(k), B)` for B the regular module: maps into ker x, dimension 1; `Hom_k(k, G(B))`: dim ker x = 1. For N = k: 1 and 1 | Agree; G is left exact, not exact (`G(B→k)` is the zero map k→k) | none |
| §0.5 fingerprint kind `strengthened`, §0.6 new, 16 other units `editorial` | Record read against the merge of this head with main | This folder: 17 entries, each read as recorded; whole record: 46 transitions, 44 editorial, 2 strengthened; description: 18 + 28 entries, both strengthened ones kept | Agree | none |

The rows for untouched statements stand as in the previous review, of `c41f2cf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| none changed | n/a | n/a | n/a | No README section or supplier citation of this folder changed since `c41f2cf`. |

- Change since `c41f2cf`: README.md and Suggested.lean identical; PROGRESS.md (9 lines added) and STATUS.md (17 lines replaced) are the generated reports main carries, brought in by the merge, not the pull request's text. Against the merge base `c6754b4` the folder's change is README.md only, 72 insertions and 2 deletions, as before.
- Pull request text against this head: the sentences on this folder hold — a revision of a roadmap on main, README only; §0.6 added; §0.5 gains the action matrices and the Cartan comparison with Etingof–Ostrik Proposition 2.2; no heading removed or renumbered; Suggested.lean unchanged; this folder's files unchanged since `c41f2cf` apart from the reports main changed. The fingerprint counts the description gives (18 sections in one entry, 28 others) sum to the 46 computed.
- Pins: the manifest is unchanged since `c41f2cf`; the pinned Tau Ceti has no `IsExactModule` (searched the pinned tree), so the declarations the merged progress text names are later than the pin and no statement of Suggested.lean is proved at the pin.
- Elaboration: Suggested.lean elaborates with four `sorry` warnings (lines 66, 72, 82, 90) and nothing else.
- Automatic checks: every worker check passed, including the targeted build and the supplier-gap check. Dependency check, run again: `depcheck: 157 roadmaps, 1077 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against c6754b48d910 (CYCLE, UNRESOLVED and HELD block)`. No change outside the pull request's own folders and its fingerprint record.
- Cross-roadmap citations: the README's citations all resolve (none found nowhere); no id it cites is dropped by an open pull request, and it drops none.
- Filed text: none found.

Overlap check: read TensorMoritaAndCentres (main, #6631, #6810), TensorFibreFunctorsAndReconstruction (main, #6810), ConcreteFusionCategories (main, #6810), BraidedFusionAndModularData (#6845); finite exact modules and internal reconstruction belong here; relative products and Morita theory belong to TensorMoritaAndCentres, fibre reconstruction to TensorFibreFunctorsAndReconstruction, concrete classification to ConcreteFusionCategories, and centralizers/modular data to BraidedFusionAndModularData. Nothing shared; #6810 merges cleanly with this pull request.

Source independence: changed passages only; 0 changed README or Lean passages and 0 changed locators, so no new wording or reuse comparison is required. EGNO retains the largest locator share; contents comparison stands from the earlier review because no layer was added, removed or reordered.

Research link: §0.6 is the Deligne–Milne semisimplicity of the unit and the Etingof–Ostrik absence of unit self-extensions as given in Etingof–Gelaki–Nikshych–Ostrik (2015, §§4.3–4.4); Layers 2–3 are their exact module categories, with Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Math. Surveys Monogr. 205, 2015; AMS notice in the text read), Douglas–Schommer-Pries–Snyder (Kyoto J. Math. 59, 2019; arXiv journal reference) and Etingof–Ostrik (Moscow Math. J. 4, 2004; per EGNO's bibliography). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's accounts of checks run elsewhere (continuous-integration jobs at this head, script counts at earlier heads) cannot be recovered from the folder; the dependency check, the section check and the elaboration were run again at this head and are above.
- The description is longer than the part quoted to this review; what follows the cut was not read.

## Source issues

- **Misprint** in EGNO at Corollary 4.3.9, printed p. 70: the source says evaluation maps are monomorphisms and coevaluation maps are epimorphisms; it should be evaluation maps are epimorphisms and coevaluation maps are monomorphisms for nonzero objects; affects nothing.

## For the human reviewers

- none
