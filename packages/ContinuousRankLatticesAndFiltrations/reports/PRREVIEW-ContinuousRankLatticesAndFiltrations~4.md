# Review of ContinuousRankLatticesAndFiltrations (pull request #6941 at 6aa627a)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review, the supplier citations of 1.4, is repaired, and so are its corrections on the unused Lean structures, the opening of the Summary and the Check of 2.2; the repairs introduce no new problem. There is one format note, not blocking. The missing `core = true` designation stays on the board's record as a deferred point; nothing new is left for a human to decide.

## N01 — Other open roadmaps still describe `IsSystemHom` as restated from this roadmap's Lean file

`TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/Suggested.lean` no longer declares `IsSystemHom` or `IsCongruencePreorder`; README 9.3 still defines the morphisms and the congruence preorders in prose. The module docstring of `TauCetiRoadmap/EntropyProfilesAndGaussianModelsPartII/Suggested.lean` (line 37) says its `IsSystemHom` is restated from this roadmap's companion file, and three further open roadmaps declare the same structure. Nothing changes here; those docstrings would now point to ContinuousRankLatticesAndFiltrations §9.3 as the definition they state.

## Previous findings

- R01 — repaired: the Needs line of 1.4 now reads “VonNeumannAlgebras Layer 2 (…), VonNeumannAlgebras §V4.Core (…), VonNeumannAlgebras §V4.Normality (…), VonNeumannAlgebras Layer 5 (…)”, and the Layer 1 Dependencies paragraph names the same four.
- C01 — not repaired: deferred (D01).
- C02 — repaired: `IsSystemHom` and `IsCongruencePreorder` are gone from the Lean file, from the Conventions' inventory and from 9.3, whose prose definitions stay; the module docstring's convention on total functions now speaks of `rel` alone.
- C03 — repaired: the Summary opens “The rank formula in RealisationOfMatrixRankFunctionals expresses the rank of a subspace word as the difference of two column-span ranks in a finite-mass submodule system.”
- N01 — repaired: the Check of 2.2 takes t = {(2, 1)}; “The left side is K² ⊓ ℓ₁ = ℓ₁; the right side is ℓ₁ ⊔ (ℓ₁ ⊓ ℓ₂) = ℓ₁.”

## Deferred findings

- D01 — stands
- D02 — stands

## Verified sound

| statement | instances tried | stated side | independently computed side | result / change |
|---|---|---|---|---|
| 2.2, Check “Two lines in K²” (changed) | x = (K², ℓ₁), y = (K², ℓ₂), s = {(2,1),(1,2)}, t = {(2,1)} | E(s) = K², E(t) = ℓ₁; both sides ℓ₁ | e(2,1) = ℓ₁ ⊓ K² = ℓ₁, e(1,2) = ℓ₂; pairs give e(2,1) = ℓ₁ and e(2,2) = ℓ₁ ⊓ ℓ₂ = 0; join ℓ₁ | agree; nonzero case now tested |
| 2.2, same Check, wrong-formula control | min in place of max on the right | — | pairs give e(2,1) = ℓ₁ and e(1,1) = K²; join K² ≠ ℓ₁ | the Check separates max from min |
| Summary, first sentence (changed) | RealisationOfMatrixRankFunctionals §3.1 at its open head; two distinct lines U, U′ in K² | rank of a word = difference of two column-span ranks | §3.1: rank(w(U)) = rank([k; p][U∘g]) − rank(k[U∘g]); for U ∩ U′: 2 − 2 = 0 = rank(0) | agree |
| 1.4 (Needs line changed) | M₂(ℂ) with the normalised trace | projection ranks 0, 1/2, 1 | tr(0) = 0, tr(rank-one projection) = 1/2, tr(1) = 1; the statement is unchanged | agree; four supplier citations resolve (table below) |
| 9.3 (Lean pointer sentence removed) | kernel preorder of the identity and of the map to the zero system | inclusion; the total relation | φA ⊆ φB is A ⊆ B for the identity; 0 ⊆ 0 always for the zero map; both satisfy the listed closure conditions | agree; no backticked name left without a declaration |

The rows of the previous review for the untouched statements stand as in the previous review, of `3a74aa8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | VonNeumannAlgebras Layer 2 | yes, main | yes | heading “Layer 2: Elementary algebra, corners, and tensors”; projection lattice, Vigier limit, parallelogram law |
| 1.4 | VonNeumannAlgebras §V4.Core | yes, main | yes | bold label “V4.Core — duality and the easy normality direction” |
| 1.4 | VonNeumannAlgebras §V4.Normality | yes, main | yes | bold label “V4.Normality — consequences of the positive criterion”; the tracial predicate |
| 1.4 | VonNeumannAlgebras Layer 5 | yes, main | yes | heading “Layer 5: Projection comparison and finite factors”; `exists_faithful_tracialState` named there |

- Changed passages: all seven hunks of the 54-line change were read (five in the README, two in the Lean file); no section, target, layer or source is added or removed.
- Seeded sample: of the sampled targets only 1.4 has a changed passage, its Needs line; its statement and locators are untouched and stand as verified before.
- Cross-roadmap citations resolved: 4 on main (table above) and RealisationOfMatrixRankFunctionals §3.1 at its open head, a consumer named in the Summary and in Downstream consumers, not a prerequisite.
- Lean: `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else; 30 declarations remain, all with the elaborated types of the worker's signature listing, none having lost a binder; a search of the folder finds no remaining mention of the two removed structures. The 15 headline theorems are untouched.
- Automatic checks: every check of the worker passed at this head, and the full gate run again here reports every counter 0. Dependency check: `depcheck: 165 roadmaps, 1137 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d9cba728b244 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The outside-folder diff against the merge base is empty; no unit's fingerprint changes.
- Pull-request text: title and description read against this head; the change removes two supporting Lean structures that the description never named, and the 30 declarations, the headline list, the suppliers and the generated summary block (which opens with the rank formula, as the README's Summary now does) agree with the head. No sentence is contradicted.
- Overlap: the overlap listing shows no conflicting pull request, no dropped id and no second copy; `roadmaps grep` for the two removed Lean names finds them only as local restatements in four other open roadmaps (N01).
- Filed text: none found.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrationsPartIV, LatticeSystemsWithRealScalingAndPlaces and EntropyProfilesAndGaussianModels as in the previous review, whose ownership split the change does not touch; the list for main is empty; nothing shared.

Source independence: changed passages only: 2 added prose passages (the Summary's opening, the Check of 2.2) compared with RealisationOfMatrixRankFunctionals §3.1 and the roadmap's own 2.2; neither is a source's wording, none shared. No layer is added, removed or reordered, so the arrangement is not compared again; largest share AAC26, as before.

Research link: AAC26’s project 11 uses these lattice, filtration and measured-system foundations in its arithmetic programme; the README names the downstream matrix-rank realisation. The comparison with bivariant Sylvester rank functions is supported by Li21, Definition 3.1 and Theorem 3.3 ([journal metadata](https://arxiv.org/abs/1901.07158)).

Scope: in scope by a maintainers’ decision — decision 1, “Roadmaps whose headline targets and central notions”, covers publication, personal-mathematics and fit for AAC26’s foundations. The field is mathematics, immediately above native lattices, measures and modules. LSABC26 compares these objects. Li21’s venue, J. Lond. Math. Soc. 103 (2021), 222–249, is verified by arXiv metadata; Loc10 is a preprint. No named source author or repository owner matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The source texts were not opened again: the change touches no locator and no sourced statement.

## Source issues

- none

## For the human reviewers

- none
