# Review of VStackSheavesAndLisseCategories (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** The folder is accepted, with no blocking findings. Since the previous review only a merge of `main` reached it (the generated `PROGRESS.md` and `STATUS.md`); the pull request's own change is still the nine citation lines of the README, and every section they name exists in the suppliers at this head. Two small corrections and no format notes are carried from the previous review, one earlier question stays open, and nothing is left for the human reviewers to decide.

## C01 — The Banach–Colmez sheaf citation can name §5.1 instead of all of Layer 5

In `TauCetiRoadmap/VStackSheavesAndLisseCategories/README.md`, the *Needs:* paragraphs at lines 383, 391 and 1188 and the supplier contract at line 1488 cite “VectorBundlesAndIsocrystals Layer 5, ‘Banach–Colmez section and hypercohomology sheaves’”, so a reader must find the unit within the whole layer. In `TauCetiRoadmap/VectorBundlesAndIsocrystals/README.md` at this head that unit stands at line 1037 under `### 5.1` (line 1033). Citing §5.1 for this title, and keeping Layer 5 for the units of the layer's unnumbered blocks (the two-term geometry, the positive presentations, the slope-dependent vanishing), would let the citation be scheduled on one section. The citation resolves as it is, so this does not block.

## C02 — Untouched text: the FS entry in README.md, References, line 1503 retains the earlier edition's page count

The entry in `TauCetiRoadmap/VStackSheavesAndLisseCategories/README.md` still says “author-hosted 356-page edition”. An earlier review of this folder recorded 383 pages in the linked edition; that measurement is carried forward, not repeated here. Dropping the page count would avoid identifying the linked edition incorrectly. The pull request does not change this entry, so the correction belongs in a separate pull request.

## Questions for the author

- The earlier question about VS3.1 remains: does the citation of AdicCoefficientsAndComparisons §L0.2 at README line 928 serve only finite-prime coefficients, or is `D_ULA(X/S,Λ)` defined directly inside the solid category? Line 926 permits `Λ=Ẑ^p`, whereas §L0.2 reconstructs from the finite levels of a regular-adic coefficient pair. For every integer `n` prime to `p`, `⋂ₖ nᵏẐ^p=∏_{ℓ∤n, ℓ≠p}ℤ_ℓ≠0`, so `Ẑ^p` is not `n`-adically separated for any single `n`. The passage does not say which reconstruction step it uses, so the intended use could not be verified.

## Previous findings

The review of `5ec944d` had no R-numbered findings.

- C01 — not repaired: README lines 383, 391, 1188 and 1488 still cite Layer 5 for the Banach–Colmez sheaf unit, which the supplier has under §5.1; carried as C01.
- C02 — not repaired: the FS entry at README line 1503, which the pull request does not change, still says “356-page”; carried as C02 for a separate pull request.
- Earlier question — open: README lines 926–928 keep the full coefficient range and the citation of AdicCoefficientsAndComparisons §L0.2.

## Verified sound

No statement changed since `5ec944d`. The row below computes an instance of a statement that the merged status text reports on and that `Suggested.lean` states.

| Statement | Instances tried | Values computed on both sides | Result | Change |
| --- | --- | --- | --- | --- |
| VS2.1, the solid inclusion is a right adjoint (`SolidAb.inclusion_isRightAdjoint`) | `S` a point; `S` two points; the zero group | `ℤ[pt]^solid=ℤ`, `Hom(ℤ,A)=A(pt)` on both sides; `ℤ[S]^solid=ℤ²`, `Hom=A(pt)²=A(S)`; `0` reflects to `0`. | Adjunction bijection holds on each instance; the pin has no reflection, so the target is not yet proved there. | None. |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

The supplier citations of the lines the pull request changes, resolved at this head (the titled unit was located under the cited section; the content of each unit was compared in the earlier full review and no supplier unit's use changed since):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| VS1.3 | VectorBundlesAndIsocrystals §2.2, “Slope-sensitive cohomology of standard bundles” | yes, under `### 2.2` | yes | unit heading at supplier line 507 |
| VS1.3 | VectorBundlesAndIsocrystals §3.1, “Global generation and vanishing after positive twists”, “Global Proj map and compatible schematic twists” | yes, under `### 3.1` | yes | lines 723 and 731 |
| VS1.3 | VectorBundlesAndIsocrystals §2.1, “Finite locally free bundles on the curve”, “Two-term Frobenius complex for curve cohomology”, “V-descent of bundles and their derived cohomology” | yes, under `### 2.1` | yes | lines 344, 440, 469 |
| VS1.3 | VectorBundlesAndIsocrystals §2.4, “Rank, determinant degree and rational slope”, “Harder–Narasimhan filtration of geometric bundles” | yes, under `### 2.4` | yes | lines 589, 660 |
| VS1.3 | VectorBundlesAndIsocrystals Layer 5, “Slope-dependent cohomology vanishing” | yes, in Layer 5 | yes | line 1176, in an unnumbered block; the unit moved here from Layer 6 in this pull request |
| VS1.3 | VectorBundlesAndIsocrystals Layer 5, “Banach–Colmez section and hypercohomology sheaves”, “Two-term Banach–Colmez geometry”, “Étale positive-slope presentations”, “Small-slope resolutions of positive bundles” | yes, in Layer 5 | yes | lines 1037 (under §5.1; C01), 1186, 1166, 1156 |
| VS1.5 | VectorBundlesAndIsocrystals §4.3, “Geometric simple connectivity via finite étale algebras” | yes, under `### 4.3` | yes | line 1013 |
| VS3.1, VS3.2 | AdicCoefficientsAndComparisons §L0.2 (`L0/adic-coefficient-limit`) | yes | yes for regular-adic pairs | heading at supplier line 486; see the question for `Ẑ^p` |
| VS3.3 | AdicCoefficientsAndComparisons §§L0.1, L0.2 | yes | yes | headings at lines 448 and 486 |
| VS3.3 | AdicCoefficientsAndComparisons §L0.3 (`L0/completed-tensor-and-colimits`) | yes | yes | heading at line 516 |

- Change checked: 71 lines since `5ec944d`, all in the generated `PROGRESS.md` and `STATUS.md` and all brought by a merge of `main` (against `main` the folder differs only by 9 replaced README lines); 0 headings or Lean declarations changed, all 6 layers kept. The seeded sample contains no changed passage.
- Cross-roadmap citations resolved: 14 unit titles in VectorBundlesAndIsocrystals and 3 sections of AdicCoefficientsAndComparisons, each at this head.
- Library at the pin: `TauCeti/Condensed/Solid.lean` and `TauCeti/Condensed/Solid/` (`Discrete.lean`, `Free.lean`, `LocallyConstantDual.lean`) hold no solidification adjunction, so the three theorems of `Suggested.lean` are not proved there; the 4 elaborated signatures agree with the README statements and none lost a binder.
- All of the worker's automatic checks passed, including the targeted build, the dependency check, the section check and the supplier-gap check; none was set aside.
- Elaboration of `TauCetiRoadmap/VStackSheavesAndLisseCategories/Suggested.lean` rerun: the only warnings are the 3 `sorry` warnings at lines 50, 53 and 59.
- Dependency check rerun: `depcheck: 169 roadmaps, 1174 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check rerun: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Pull request text checked: “In the other changed READMEs only citations change” matches the 9 replaced lines here, and the sentence that about a hundred citations by title still name the layer covers C01; “91 READMEs and 15 `Suggested.lean` files” matches the diff against `main` (91 and 15). The only file changed outside roadmap folders is the pull request's fingerprint record; `core = true` is present. Another open pull request also changes this folder and merges cleanly with this one.
- Filed text: none found.

Overlap check: read the scopes of VStackSheavesAndLisseCategoriesPartII, HeckeStacksAndLocalShtukas and DiamondSixOperations as recorded in the earlier audit, which stands since no layer or target changed; Artin-stack coefficients and bundle strata belong here, decent-stack extensions to Part II, Hecke modifications to HeckeStacksAndLocalShtukas, representable torsion six operations to DiamondSixOperations. No cited id is dropped by an open pull request and this pull request drops none of this roadmap's ids.

Source independence: changed passages only; 0 changed passages of mathematical prose and 0 new source comparisons (the change since `5ec944d` is generated status text, and the pull request's own lines are citations). Largest share remains FS, 76 of 97 locators as recorded previously. No layer is added, removed or reordered, so the arrangement comparison is not repeated.

Research link: VS4–VS5 are the sheaf-theoretic foundations (ULA, lisse categories, the `Bun_G` strata, compact generation) on which Fargues–Scholze (FS) construct L-parameters; IgusaVarietiesAndTorsionConcentration consumes them. Rests on the README's summary and FS Chapters IV, V and VII.

Scope: mainstream mathematics — arithmetic geometry. Headlines are in Fargues–Scholze, Astérisque 466 (SMF, 2026; publisher's sample pages read), with Scholze–Weinstein (Princeton, 2020, per the README) and Paškūnas–Quast (Forum Math. Pi 14, 2026, DOI in README); Scholze's condensed lecture notes are unrefereed and count with FS Chapter VII, which builds on them. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report was available for this head, so the kinds given in the pull request's record under `goals/fingerprint-changes/` (for this roadmap: `editorial`, 5 sections) were not checked.
- The FS page-count measurement behind C02 was not repeated; it is carried from an earlier review.

## Source issues

- none

## For the human reviewers

- none
