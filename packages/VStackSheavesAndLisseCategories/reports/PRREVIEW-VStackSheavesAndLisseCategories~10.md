# Review of VStackSheavesAndLisseCategories (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** This unchanged folder remains accepted, with no blocking findings. The pull request's title and description agree with its citation-only revision. Two earlier small corrections and no format notes remain; the earlier coefficient question is still open, and there is nothing new for the human reviewers to decide.

## C01 — The Banach–Colmez sheaf citation can name §5.1 instead of all of Layer 5

The citation in `TauCetiRoadmap/VStackSheavesAndLisseCategories/README.md`, lines 383, 391 and 1488, still makes the reader locate “Banach–Colmez section and hypercohomology sheaves” within all of Layer 5. In `TauCetiRoadmap/VectorBundlesAndIsocrystals/README.md`, that unit is at line 1036 under §5.1, whose heading is at line 1032. Cite §5.1 for this title and retain Layer 5 for the unsectioned two-term geometry. The existing citation resolves, so this remains nonblocking.

## C02 — Untouched text: the FS entry in README.md, References, line 1503 retains the earlier edition's page count

The entry in `TauCetiRoadmap/VStackSheavesAndLisseCategories/README.md` still says “author-hosted 356-page edition”. The preceding review recorded 383 pages in the linked edition; that measurement is carried forward, not repeated here. Dropping the page count would avoid identifying the linked edition incorrectly. The pull request does not change this entry, so its correction belongs in a separate pull request.

## Questions for the author

- The earlier question about VS3.1 remains: does the citation of AdicCoefficientsAndComparisons §L0.2 at README line 928 serve only finite-prime coefficients, or is `D_ULA(X/S,Λ)` defined directly inside the solid category? Line 926 permits `Λ=Ẑ^p`, whereas §L0.2 uses the regular-adic coefficient pairs of its §2.1. For every integer `n` prime to `p`, `⋂ₖ nᵏẐ^p=∏_{ℓ∤n, ℓ≠p}ℤ_ℓ≠0`. The passage does not identify the reconstruction step, so the intended use remains unverified.

## Previous findings

The review of `ff00df2` had no R-numbered findings.

- C01 — not repaired: README lines 383, 391 and 1488 still cite Layer 5 for the Banach–Colmez sheaf unit under supplier §5.1; carried as C01.
- C02 — not repaired: the unchanged FS entry at README line 1503 still says “356-page”; carried as C02 for a separate pull request.
- Earlier question — open: README lines 924–928 retain the full coefficient range and the citation of AdicCoefficientsAndComparisons §L0.2.

## Verified sound

No statement changed. The computed instance below concerns the Banach–Colmez construction cited by the retained citation correction.

| Statement | Instances tried | Values computed on both sides | Result | Change |
| --- | --- | --- | --- | --- |
| VectorBundlesAndIsocrystals §5.1, degree-zero section/hypercohomology construction, cited in VS1.3 | `[0→O]` over two geometric components; `[0→0]` | `H⁰RΓ([0→O])=E×E=BC(O)(T)`; the zero complex gives `0=0`. | Degree-zero placement agrees; sections on a disjoint union form a product. | None; C01 concerns the locator. |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

- Change checked: 0 lines since `ff00df2`; against the merge base, 9 README lines replaced, 0 headings or Lean declarations changed, all 6 layers retained. The seeded sample contains no newly changed passage.
- Prior remarks checked at their current locations; 0 new source locators required verification. The 4 elaborated signatures supplied for this head agree with the unchanged Lean declarations; no lost binder was identified.
- All worker automatic checks passed, including the targeted build, dependency, section and supplier-gap checks; none was set aside.
- Independent elaboration of `TauCetiRoadmap/VStackSheavesAndLisseCategories/Suggested.lean` passed with only the 3 `sorry` warnings at lines 50, 53 and 59.
- Dependency check rerun: `depcheck: 169 roadmaps, 1177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check rerun: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- PR text checked: “In the other changed READMEs only citations change” matches all 9 replacements here; its explicit acknowledgment of remaining layer citations covers C01. No supplier, theorem or declaration is added or dropped in this folder. Other changed files lie in the named PR-owned folders or its fingerprint record; `core = true` is present.
- Filed text: none found.

Overlap check: read the main-branch scopes of VStackSheavesAndLisseCategoriesPartII, HeckeStacksAndLocalShtukas and DiamondSixOperations; the earlier ownership audit stands. Artin-stack coefficients and bundle strata belong here; decent-stack extensions belong to Part II, Hecke modifications to HeckeStacksAndLocalShtukas, and representable torsion six operations to DiamondSixOperations. The current overlap data identifies no dropped cited id or conflicting change to this folder.

Source independence: changed passages only; 0 changed passages and 0 new source comparisons. Largest share remains FS, 76 of 97 locators as recorded previously. No layer is added, removed or reordered, so the arrangement comparison is not repeated.

Research link: VS4–VS5 are the sheaf-theoretic foundations (ULA, lisse categories, the `Bun_G` strata, compact generation) on which Fargues–Scholze (FS) construct L-parameters; IgusaVarietiesAndTorsionConcentration consumes them. Rests on the README's summary and FS Chapters IV, V and VII.

Scope: mainstream mathematics — arithmetic geometry. Headlines are in Fargues–Scholze, Astérisque 466 (SMF, 2026; publisher's sample pages read), with Scholze–Weinstein (Princeton, 2020, per the README) and Paškūnas–Quast (Forum Math. Pi 14, 2026, DOI in README); Scholze's condensed lecture notes are unrefereed and count with FS Chapter VII, which builds on them. No cited author is the pull request's author.

## Not verifiable

- Fingerprint classifications: this head conflicts with the branch it merges into, so no merge-based fingerprint report was available; the record's classifications were not inferred.
- The FS page-count measurement behind C02 was not repeated; it is carried from the preceding review.

## Source issues

- none

## For the human reviewers

- none
