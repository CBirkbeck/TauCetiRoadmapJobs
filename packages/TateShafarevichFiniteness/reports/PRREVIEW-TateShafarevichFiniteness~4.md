# Review of TateShafarevichFiniteness (pull request #7619 at 2eda4ea)
**Verdict:** accepted

**Summary.** Accepted: the roadmap's files are unchanged since the last review, and no finding remains. The title and description now agree with the change, including that it adds a new roadmap, except for one sentence of the dependency paragraph. One small correction and one format note remain, neither blocking; a licence question and an untested source comparison are left for a human.

## C01 — The dependency paragraph calls every other roadmap the README names a consumer

A reader of the description would conclude that the README names only prerequisites and consumers. It says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README names several roadmaps that are neither. It says of AbelianVarietiesOverFiniteFields §5.3 that "this roadmap does not use" it, it leaves the extended Riemann hypothesis to RiemannHypothesisStatementsAndConsequences, and it says that no roadmap of the repository carries the step that would consume 2.1 and 2.2. All of these roadmaps are on main, and the paragraph never says which ones are the suppliers.

The sentence could read: "The suppliers, all on main, are SelmerIwasawaCohomology, AbelianSchemesAndArithmeticModuli, SatoTateGroups, HeightsRationalPointsAndObstructions and ProfiniteCohomology; the other roadmaps the README names are cited for comparison or to mark ownership, and are not prerequisites."

## N01 — Three Checks and 3.2(a) use inputs their Needs lines do not list

In the README, the Checks at lines 72, 137 and 246 use 1.1, 2.4 and 3.1, and 3.2(a) uses `TauCeti.AddCommGroup.maxDivisible`. These could be added to the Needs lines at 67, 130 and 242, the first three marked as used by a Check only. This is the earlier note, unchanged.

## Previous findings

The previous report had no R-findings.

- C01 — repaired: the description now says "This pull request adds a new roadmap reducing the Tate–Shafarevich finiteness conjecture for abelian varieties over number fields to a bound on periods".
- N01 — not repaired: the three Needs lines are unchanged; written again above as a format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1, principality through the Mumford family (description, third paragraph) | E elliptic; L = O((0)) and L = O(2·(0)) | kernels of φ_L: trivial, and E[2] of rank 4; φ_L an isomorphism: yes, no; injective on all T-points: yes, no | agrees | none |
| 2.2, the equivalence (description, first paragraph) | A = 0 over k; no factors, r = 0 | [K:k] = n = empty lcm = 1, bound 1; Ш(0) = 0, exponent 1 | agrees | none |
| 3.2(b), corank equals rank (description, first paragraph) | y² = x³ − x over ℚ, p = 2 | (ℤ/2)² ⊗ ℚ₂/ℤ₂ = 0 and Ш[2^∞] = 0, so corank 0; rank 0 | agrees | none |
| 3.4(c), unconditional descent (description, third paragraph) | A(K) = ℤ; Ш[p^∞] taken as ℚ_p/ℤ_p, then 0 | r = 1; coranks 1 + 1 = 2, then 1 + 0 = 1; the image of D is maximal divisible only in the second | agrees with 3.4(e) | none |

No statement changed: the rows for untouched statements stand as in the previous review, of `2eda4ea`.

- Title and description: every sentence read against the head and the change (three new files, 698 lines, nothing outside the folder); one small correction.
- Description citations opened on main: SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli §A2.2 and Layer A3, SelmerIwasawaCohomology Layer 2, and KatoEulerSystems §7.9, which defines the abelian Sel_(p^∞)(A/K) as the direct limit; all as described.
- Library declarations opened at the pin: `TauCeti.GroupScheme.mumfordPicardMap` (`TauCeti/AlgebraicGeometry/PicardFunctor/Mumford.lean:64`) and `TauCeti.AddCommGroup.maxDivisible` (`TauCeti/GroupTheory/Divisible/MaxDivisible.lean:108`). A search of Tau Ceti for a dual abelian variety found none, as the description says.
- Source locators: 0 checked afresh; no passage of the folder changed, so the seeded sample has none in this round.
- Automatic checks: all passed at this head. Rerun: `depcheck: 72 roadmaps, 261 edges, 0 problem(s)`; `sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration of `Suggested.lean`: succeeds; the only warnings are four `declaration uses sorry`, at lines 161, 234, 244 and 289.
- Fingerprints and overlaps: no unit changes fingerprint; no open pull request changes this roadmap or drops an id it cites.
- Filed text: none found.

Overlap check: no scope read afresh, the folder being unchanged; the previous audit stands (read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AbelianVarietiesOverFiniteFields, CyclicCoverDescent; nothing shared).

Source independence: changed passages only; the folder has none, so 0 passages were compared this round; the previous comparisons of wording and of contents stand (largest share OAI26TSF, 17 of 25 source citations).

Research link: Layer 2 is the reduction (Lemma 1.3) on which OpenAI's 2026 manuscript OAI26TSF rests its claimed proof of the Tate–Shafarevich conjecture (Cassels; Tate, as its introduction cites them); Layer 3 is its Corollaries 1.8 and 30.1 on p^∞ descent. Rests on OAI26TSF §§1, 1.2, 1.5 and 30, as read in an earlier review.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance: the headlines are OAI26TSF Theorem 1.1, Lemma 1.3, Corollaries 1.8 and 30.1, an unrefereed preprint read in github.com/openai/math, built on its arithmetic tensor geometry (§1.3). Field: number theory. No author matches CBirkbeck.

## Not verifiable

- OAI26TSF was not consulted this round: no passage resting on it changed, and the previous review could not retrieve it. Earlier locator checks are retained, not repeated.
- Limits carried from earlier reviews: OAI26lib ShaAV/NoSimpleBad.lean, ShaAV/NoBad.lean and lean/docs/386.md were not read; OAI26ERH Theorem 1.1 and OAI26RHE Theorem 3.5 were checked only through OAI26TSF's citations.

## Source issues

- none

## For the human reviewers

- Licence: `specClosure`, `specGalois`, `GeometricPoints` and its Galois action in `TauCetiRoadmap/TateShafarevichFiniteness/Suggested.lean` are adapted, renamed, from openai/math `lean/ComparatorChallenges/ShaAV.lean`, whose header is Apache-2.0 ("The Formal Conjectures Authors"); a docstring credits it.
- Not tested: the wording of the README's Summary, as last revised, was not compared with OAI26TSF, the most-cited source, which the previous review could not retrieve. Earlier comparisons cover the other passages.
