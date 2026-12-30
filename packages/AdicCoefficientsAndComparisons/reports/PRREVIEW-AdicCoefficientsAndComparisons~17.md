# Review of AdicCoefficientsAndComparisons (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding in this incremental re-review. The 45 changed lines are generated progress/status text inherited from main; the README and Lean signatures are unchanged since the previous review. The previous correction to the description's totals is repaired; one small correction about the library pin and three carried format notes remain, none blocking. Nothing additional requires a human decision.

## C01 — The supplier contracts name the previous Tau Ceti pin

In `TauCetiRoadmap/AdicCoefficientsAndComparisons/README.md`, §3, line 294, “The pinned libraries are Mathlib `9a422c5` and Tau Ceti `f98bd9c`” directs readers to an older library revision. `lake-manifest.json`, line 10, and the checked-out Tau Ceti both identify `9843f4f`. Replace the Tau Ceti hash, or refer to the pinned libraries without embedding their revisions.

## N01 — L3.5's description of adic proper support still points only to L2.10

In `TauCetiRoadmap/AdicCoefficientsAndComparisons/README.md`, line 1505, the pointer to `L2/scheme-support-extension` would also name `L2/coefficient-and-unbounded-extension` for unbounded and adic coefficients; the *Needs:* line already includes both.

## N02 — L2.7 still lists the removed suggested declaration

In `TauCetiRoadmap/AdicCoefficientsAndComparisons/README.md`, line 1161, the *Target names:* line would keep `cartierBoundary_initial` alone: `cartierBoundary_strictRefinement` is no longer declared, and the preceding *In Tau Ceti:* line already names its replacement.

## N03 — Untouched text: README Layer L6 and L2.11 retain older citation forms

In `TauCetiRoadmap/AdicCoefficientsAndComparisons/README.md`, lines 1807 and 1873 retain slug/slash-list citations, and line 1317 retains `§§E1.4/E3.2/E4`. Explicit section lists would be easier to search. This inherited text is for a separate change.

## Previous findings

The previous review of `5ec944d` had no findings. Its nonblocking remarks are accounted for here:

- C01 — repaired: the description now gives 2470 sections in 86 roadmaps, comprising 2422 editorial and 48 strengthened; these totals match the record.
- N01 — not repaired: L3.5, line 1505, still names only `L2/scheme-support-extension` in its description of adic proper support; retained as N01.
- N02 — not repaired: L2.7, line 1161, still lists `cartierBoundary_strictRefinement`; retained as N02.
- N03 — not repaired: the inherited citations at lines 1317, 1807 and 1873 remain; retained as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| L2.7 Cartier-boundary refinement, cited by the PR description and N02 | Proper identity compactification of `Spec(k[ε]/ε²)` | Boundary = ∅; ideal = (1); blow-up = the same scheme; refinement = identity; inverse-image interior = whole scheme | Empty Cartier divisor and strictness hold, including the nonreduced case | None |
| L3.5 proper-support comparison, mentioned in N01 | Two geometric points mapping to one; Λ = ℤ/3 or ℤ₃, characteristic 2 | Both sides send the unit to Λ ⊕ Λ in degree zero; comparison is identity on both summands | Discrete and adic examples agree; adic construction is L2.11 | Pointer only |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

- Change boundaries: 0 changed README/Lean lines since `5ec944d`; all 45 progress/status lines are already at the merge base. No section, target, source or supplier was added in this re-review.
- PR text: all 32 numbered headings and the removed Cartier declaration match its description; 91 READMEs, 15 Lean files and the sole fingerprint record account for all PR-owned paths. No unlisted outside change.
- Library: opened `TauCeti/AlgebraicGeometry/Compactification/CartierBoundary.lean`, declarations at lines 79, 93, 167 and 182; these retain the stated Cartier property, empty-boundary case, strict refinement and initiality.
- Signatures: four `#check @name` probes compared with the README; explicit qcqs, finite-presentation, noetherian-affine and finite-locally-free hypotheses retained; no binder loss.
- Source sample: 0 changed source locators; seeded §§2.1–2.9 remain outside the incremental changes. No new source verification or one-tactic probe was required for unchanged statements.
- Automatic checks: every worker check passed, including targeted build, dependency, section and supplier-gap checks; none set aside. Direct `lake env lean` elaboration passed with only two expected `sorry` warnings.
- Filed text: none found.

Dependency check, rerun:

```text
depcheck: 169 roadmaps, 1171 edges, 0 problem(s)
```

Section check, rerun:

```text
sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)
```

No changed *Needs:* clause cites another roadmap, so no changed-section supplier table is due.

Overlap check: read the main scopes of EtaleCohomologyFoundations, DiamondSixOperations and ClassicalAdicEtaleCohomology. Scheme torsion proper support belongs to EtaleCohomologyFoundations §0.8; discrete diamond operations to DiamondSixOperations; analytic comparisons to ClassicalAdicEtaleCohomology §8.2; the adic extensions and scheme–diamond comparisons remain here. No ownership change since the previous review; the overlap inventory lists no dropped cited id or conflicting shared-folder head.

Source independence: changed passages only; 0 changed PR-owned roadmap prose passages, hence 0 passages compared with 0 external sources. Largest share remains [ECD], 42 of 81 bracketed locators, as recorded previously. Arrangement not compared again: no layer was added, removed or reordered.

Research link: Layers L0–L4 and L6 plan Scholze's adic coefficients and his comparison of schemes with v-sheaves (Scholze 2017, [ECD] §§26–27, Propositions 27.1–27.7); L2's compactification refinements are those the README attributes to Zavyalov (2025) and Boxer–Pilloni (2026). Rests on the README's summary and references and on [ECD] read at §27.

Scope: mainstream mathematics — arithmetic geometry. Headlines: Scholze, Étale cohomology of diamonds (arXiv:1709.07343v4, whose arXiv page says "to appear in Astérisque", read in an earlier round), with Bhatt–Scholze, Astérisque 369 (2015), Scholze–Weinstein, Annals of Mathematics Studies (2020) and de Jong, Publ. Math. IHÉS 83 (1996), venues as the README gives them. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made; the classification kinds were not assessed. Counting its entries verifies the description's totals only.
- [ECD] v4 page numbers and the publishers' venues were not rechecked; the source and scope limitations of the previous review remain unchanged.

## Source issues

- none

## For the human reviewers

- none
