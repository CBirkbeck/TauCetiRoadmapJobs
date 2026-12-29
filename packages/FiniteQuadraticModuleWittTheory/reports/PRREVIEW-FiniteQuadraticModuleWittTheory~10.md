# Review of FiniteQuadraticModuleWittTheory (pull request #6418 at c41f2cf)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and the pull request's title and description, read against this head, say nothing about this roadmap that the head contradicts and leave out no change to it. No finding. One small correction is carried from the previous review (the supplier contracts still name a Tau Ceti commit that is not the pinned one) and there is no format note; one point is left for the human reviewers.

## C01 — The supplier contracts name a Tau Ceti commit that is not the pin

A reader who checks the contract list against the commit the README names is checking another commit than the one the roadmap is built against, and than the one the description itself gives. In "From the Tau Ceti finite quadratic-module library" (README lines 210–211) the text reads "At the existing Tau Ceti dependency pin `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, use:". `lake-manifest.json` at this head pins Tau Ceti at `9843f4fa61c9aac863f258e8f4542716b8e7bc39`, and the description's own check paragraph says "Tau Ceti `9843f4f`". Nothing listed is lost: the names of the list are declared at `9843f4f` in the files the list gives, and `Suggested.lean` elaborates against it. "At the pinned Tau Ceti, use:" without a hash would stay true across later merges; replacing the hash by `9843f4f…` would also do.

## Previous findings

- C01 — not repaired: README lines 210–211 still read "At the existing Tau Ceti dependency pin `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, use:"; the pin is `9843f4f`. Written again above as C01. The previous report had no finding (R).

## Verified sound

The diff changes no statement; the row is for a statement §1.1 and the description's account of this roadmap rest on.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `wittEquivalent_iff_isMetabolic` (§1.1) | A = B = ℤ/2, q = x²/4; control A = ℤ/2 with q = x²/4, B = 0 | A⊕(−A): q(1,1) = 1/4 − 1/4 = 0, diagonal of order 2 = √4, Lagrangian; A ∼ A by H = K = 0: both sides true. Control: order 2 not a square, not metabolic; only isotropic subgroup of A is 0 (q(1) = 1/4), quotient orders 2 ≠ 1: both sides false | the equivalence holds on both instances | none |

The rows for the untouched statements stand as in the previous review, of `c6b93de`.

No section changed, so no changed section cites another roadmap and the citation table has no row. The cross-roadmap citations were resolved again at this head: BraidedFusionWittAndCores §3.2 (in this pull request; its *Needs:* line cites this roadmap's §§1.1, 2.1–2.2, which exist) and ConcreteFusionCategories §2.1 (on main).

- Pull request text against the head, every sentence about this roadmap: it is added, not revised (305 lines, 14 headings, 4 declarations; "Adds roadmaps for … finite quadratic-module Witt theory"); the six `metadata.toml` files the pull request adds all have `core = true` and are all it adds; §2.2's *Needs:* line lists §0.1, as "restores the §0.1 dependency of §2.2" says; `Suggested.lean` has the quadratic quotient and isometry signatures and no quotient-group or metric-group declaration, as described; the merge base is `6fe03b7`; exactly three files changed since `c6b93de`, none in this folder; seven `Suggested.lean` files are added or changed; the fingerprint record's 45 transitions include none of this folder; §§0.1 and 2.2, which the description cross-references, exist. The title covers the change. No sentence contradicted; no change to this roadmap left unstated.
- Source locators checked against the text: none new (no passage changed); those of the earlier reviews stand.
- Library declarations opened at the pin (Tau Ceti `9843f4f`, under `TauCeti/LinearAlgebra/FiniteBilinearModule/`): `IsIsotropic` (∀ x ∈ H, q x = 0), `IsLagrangian` (isotropic and bilinear Lagrangian), `orthogonalQuotient`, `neg`, `shrink`, `shrinkIsometry` in `Quadratic/Basic.lean` and `Quadratic/Quotient.lean`; `IsMetabolic` (∃ H, Lagrangian) in `Metabolic.lean`; `gaussSum`, `gaussSign`, `gaussSign_prod`, `gaussSign_neg`, `gaussSign_eq_zero_of_isMetabolic`, `gaussSign_zmodStandard_two` in `GaussSum.lean`; `primaryDecomposition` in `Primary/Decomposition.lean`.
- Elaboration of `Suggested.lean`: three `sorry` warnings (lines 34, 43, 53), nothing else. Automatic checks: all passed.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No change outside the pull request's own roadmap folders and its fingerprint record.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read IntegralLattices, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, BraidedFusionWittAndCores; the arithmetic Witt group is owned here, pre-metric groups and pointed braided categories by ConcreteFusionCategories §2.1, the categorical map by BraidedFusionWittAndCores §3.2; nothing shared.

Source independence: changed passages only: no passage of the folder changed, so no passage was compared; largest share DGNO, as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The Witt group of metric groups of Drinfeld–Gelaki–Nikshych–Ostrik (2010, Appendix A.7), which Davydov–Müger–Nikshych–Ostrik (2013, Proposition 5.17) embed in the Witt group of nondegenerate braided fusion categories; on the lattice side, Nikulin's discriminant forms via IntegralLattices. Rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Mathematica 16 (2010), and Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 677 (2013); both venues verified from the DOI registry records. No cited author matches the pull request's author. The lowest rung is the library's finite quadratic modules.

## Filed text

Filed text: none found.

## Not verifiable

- The description beyond the point where its quoted text is cut was not read; nothing in the part read depends on it.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's last line (line 245) gives a contributor's personal email address and credits two AI tools; whether an email address belongs in a published roadmap is yours to decide.
