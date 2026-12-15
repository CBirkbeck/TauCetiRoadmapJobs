# Review of AdicSpacesPartIV (pull request #6292 at 559db08)

**Verdict:** accepted

**Summary.** Accepted: the folder `TauCetiRoadmap/AdicSpacesPartIV/` has not changed since the previous review (of `711d69a`), which had no finding, so this round read the pull request's title and description, as they stand now, against this head. Every sentence they say of this folder agrees with the head, and the one small correction of the previous review (three removed declarations left unnamed) is repaired in the description. There is no finding and no small correction; one format note is carried over, not blocking. One point stays with the human reviewers: three parts of the new sections cite no source, as the description says.

## N01 — The pages given for Scholze–Weinstein in R4.10 are those of the arXiv version

Unchanged since the two previous reviews: "p. 15" and "p. 16" in R4.10 (lines 1486 and 1490) are pages of arXiv:1211.6357v2, while the References entry gives the journal first (Camb. J. Math. 1, pp. 145–237), where there is no page 15. Write "arXiv v2, p. 15" and "arXiv v2, p. 16", as the GK05 citations write "arXiv:1408.3346v1".

## Previous findings

- none: the previous report (of `711d69a`) had no finding (no R01). Its other remarks:
- C01 of that report — repaired: the description now reads "take a presentation (`Dagger.Presentation`) as an argument instead of choosing one, so `Dagger.presentationDim`, `Dagger.presentation` and `Dagger.presentation_surjective` are removed".
- N01 of that report — not repaired: written again above as N01.

## Verified sound

The folder's diff since `711d69a` is empty, so no statement changed; the rows below are for statements the description cites, and for its counts.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `IsSmallZpAlgebra.isProfiniteFlat` (description: "takes its topology as an instance with an equation") | `R = ℤ_p` with `t` the `p`-adic topology; `t` discrete | `p`-adic: compact, free of rank 1, `p`-adically complete: holds. Discrete `ℤ_p` is not compact, and `ht : t = topology p R` fails: excluded | head has `[t : TopologicalSpace R] (ht : t = IsSmallZpAlgebra.topology p R)`; agrees | none |
| `Dagger.completion (P : Presentation K A)` and removed names | `A = W₁`, `P = id`; `A = K`, `P : W₀ = K → K` | completions `T₁` and `K`; `presentationDim`, `presentation`, `presentation_surjective`: 0 occurrences at head, 3 declarations on `main` | description agrees with head | none |
| `IsMWType.of_smooth` ("takes the dagger-algebra instance as a binder") | signature at head | binder `[IsDaggerAlgebra K (weakCompletion.genericFibre π S K)]` replaces the `haveI` of `main` | agrees | none |
| R4.10 and the Scope sentence on DiamondsAndVStacksPartII | `𝔛 = Spf ℤ_p` | `t(𝔛) = Spa(ℤ_p, ℤ_p)` has two points; `𝔛_η = {|p| ≠ 0}` is one point, `Spa(ℚ_p, ℤ_p)`; `λ(η) = {a : |a| < 1} = (p)` | consistent; Scope says full faithfulness is not stated, as the description says | none |
| description: "62 sections in seventeen roadmaps", "38 … in twelve", "24, in eight" | the table's rows | 14+1+5+6+2+1+4+5+5+3+3+3+2+3+3+1+1 = 62 in 17 rows; 24 = 9+1+2+3+2+3+3+1 in 8 roadmaps; 38 = 5+1+5+6+2+1+4+5+5+2+1+1 in 12 | agree | none |
| description: five new sections of this folder | headings at head against `main` | R4.4a, R4.4b, R4.10, F1.17, F1.18 added; 0 removed, 0 retitled; 3 layers kept | agrees | none |

The rows of the previous review for untouched statements stand as in the previous review, of `711d69a`.

- Pull request text read in full as it stands now (title and the whole description, not only its quoted beginning), against the folder's change from `main` (450 insertions, 146 deletions; Lean: 4 declarations removed, `Presentation` added, 11 restated). Sentences about this folder checked: the table row; the `Suggested.lean` paragraph, clause by clause (imports are Mathlib and Tau Ceti modules only, the two roadmap imports of `main` are gone; the R5.5 statement is removed and named in the module docstring; presentations as arguments; the three removed names; `intSubring`; `RingHom.FaithfullyFlat`; the topology equation; the dagger-algebra binder); the paragraph on ClassicalAdicEtaleCohomology (§R4.3, §R4.4, §R4.8 exist under those ids); the citing roadmaps (ClassicalAdicEtaleCohomologyPartII §7.7 cites §R4.4a; ProetaleCohomologyOfPAdicCurvesAndTowers, CrystallineCohomology, PadicDifferentialEquationsAndRigidCohomology, CstConjectureForDaggerVarieties and LocallyAnalyticDistributions each cite F1.17–F1.18; §§F1.8–F1.10 exist); the two limitation bullets (F1.17(a), F1.18(a) unsourced; R4.10 without full faithfulness, as the Scope paragraph on R4 says). No sentence contradicted; no change of this folder left unstated.
- Changes outside the folder since `711d69a` (eight files of six other roadmap folders of this pull request): the only passages naming this roadmap are in ClassicalAdicEtaleCohomologyPartII, which still cites §R4.4a with the same statement and only drops an extraction line number; none changes what is cited from this folder.
- Library declarations opened at the pin: none new; the binders of `IsSmallZpAlgebra.isProfiniteFlat` and `IsMWType.of_smooth` were read in `Suggested.lean` at this head.
- Source locators read at their place: none new (no locator added or changed); the seeded sample falls outside the changed passages, there being none.
- Elaboration: `Suggested.lean` elaborates with exit 0; the only warnings are the 43 `sorry`.
- Dependency check: `depcheck: 34 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head as the worker ran them. The record is intact: no layer or heading removed, renumbered or retitled against the merge base.
- Duplication: nothing added since the previous review; no id this roadmap cites is dropped by an open pull request, and none it defines is dropped here.

Overlap check: read AdicSpacesPartII, AdicSpacesPartIII, AdicEtaleGeometry and ClassicalAdicEtaleCohomology as in the previous review; nothing shared beyond what that review recorded with its owners (Raynaud's generic fibre, specialisation and tubes — AdicSpacesPartIII R2.3–R2.4, cited; weak formal schemes and dagger generic fibres — AdicSpacesPartIV F1.17–F1.18). The other open pull request that changes this folder (a marking of the core roadmaps) merges cleanly with this one.

Source independence: changed passages only; there are none in the folder since `711d69a`, so 0 passages compared with 0 sources; largest share GK00, 93 of the 373 citations of the eight most cited keys, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: R5 builds the products and coefficient sheaves of Birkbeck–Heuer–Williams (2023) and Chojecki–Hansen–Johansson (2017) for overconvergent modular forms; F1 is Grosse-Klönne's dagger de Rham theory (GK00, GK02), with weak formal schemes as in GK05; R4.4b is the rigid Picard functor of Heuer (2021); R4.10 the generic fibre of Scholze–Weinstein (2013). Rests on the README's Summary and on the sources read.

## Not verifiable

- F1.17(a), F1.17's étale morphisms and equidimensionality, and F1.18(a) cite no source (the description says so); an earlier review checked them by derivation, and nothing touches them since.
- The seeded sample targets lie in text unchanged since the previous review and were not checked again in this incremental re-review.
- The description's account of how the sections were read and repaired, and its tree-wide counts of sections and needs, describe work and other folders that this review cannot recompute from this folder.

## Source issues

- none

## For the human reviewers

- Not tested: F1.17(a), F1.17's étale morphisms and equidimensionality, and F1.18(a) (`TauCetiRoadmap/AdicSpacesPartIV/README.md`, sections F1.17 and F1.18) cite no source; their wording could not be set beside one. The description says so.
- Licence: none to settle; Heuer21, Scholze–Weinstein 2013, GK05 and BHW were read from arXiv, the Stacks project from its own site.
