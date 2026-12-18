# Review of PolynomialsOverFiniteFields (pull request #7045 at ce4dbea)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `bf967db`, and this round read the pull request's title and description against the head. Accepted, with no finding. Every sentence of the description that could be recomputed holds at this head, including the one about this folder (its single citation of the old roadmap now points at PolynomialGaloisGroupsPartIII 7.2). There are two small corrections and no format note: the description never says that the folder of SolvingPolynomialEquationsByRadicals is deleted by this pull request, and the earlier correction on untouched text (the Dickson identity's name and file) stands. Nothing is left for a human to decide beyond the recorded decision on the dissolved roadmap, which the head applies.

## C01 — The description does not say that this pull request deletes the folder of SolvingPolynomialEquationsByRadicals

A reader of the description learns where each section of the old roadmap goes, and that "No roadmap file names the old roadmap any more", but not that the roadmap's own three files (`README.md`, `Suggested.lean`, `metadata.toml`; 2,401 lines) are removed here: against `main` this head deletes them, in the commit that carries the sections into PolynomialGaloisGroupsPartIII. The title, which names only the receiving roadmap, does not say it either, and the table sends the old Layer 6 to another pull request, so which of the two removes the folder cannot be read off.

One sentence after the table would do, for example: "This pull request deletes the folder `TauCetiRoadmap/SolvingPolynomialEquationsByRadicals/` (its README, `Suggested.lean` and `metadata.toml`); the removal, and that 5.4 is not carried, were decided on the old roadmap's pull request."

## C02 — Untouched text: 3.3, the Layer 3 *Dependencies*, *From Tau Ceti* and the docstring of `isPermutationPolynomial_dickson_iff` name a Tau Ceti declaration and file that the pin does not have

This is the correction of the previous review, in text this pull request does not touch; another open pull request of small corrections already makes it, so it belongs there and not here. The *Needs:* of 3.3 (README line 405), the contract under *From Tau Ceti* (line 802) and `Suggested.lean` line 336 name `Polynomial.dickson_one_eval₂_add` in `TauCeti/Algebra/Polynomial/Dickson.lean`; the pinned Tau Ceti has `Polynomial.dickson_one_eval_add` in `TauCeti/RingTheory/Polynomial/Dickson.lean`, stated inside one commutative ring (`x * y = a` gives `(dickson 1 a n).eval (x + y) = x ^ n + y ^ n`). The repair is to name that declaration and file in the four places, add Mathlib's `Polynomial.map_dickson` to the needs of 3.3, and state the contract in the single-ring form.

## Previous findings

- The previous review of this folder, of `bf967db`, raised no finding. Its one small correction is in untouched text and stands unchanged (C02 above); this pull request is not asked to repair it.

## Verified sound

The folder's diff since `bf967db` is empty, so no statement changed. The rows cover the statement the folder's one changed sentence (against `main`) cites, the statement of this roadmap named beside it, and the sentences of the description that carry numbers.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Scope sentence → PolynomialGaloisGroupsPartIII 7.2 | heading and target at this head | "7.2 The Frobenius density theorem" at README line 1276, with `tendsto_card_primes_factorDegrees` in its Lean file | pointer correct | none |
| PolynomialGaloisGroupsPartIII 7.2, `X² + 1` | `p = 5`, `p = 3`, `p = 2` | group of order 2: types `(1,1)`, `(2)`, `1/2` each; mod 5 `(X−2)(X−3)`; mod 3 no root; mod 2 `(X+1)²`, excluded | holds | none |
| PolynomialGaloisGroupsPartIII 7.2, `X³ − 2` | `p = 7` | cubes mod 7 are `0, 1, 6`, so no root: type `(3)`; `S₃` has 2 three-cycles of 6, proportion `1/3` | holds | none |
| 6.1, named beside the changed sentence | `(X²+X+1)(X³+X+1)` over `𝔽₂`; `X²+1` over `𝔽₃`, `𝔽₅` | splitting field `𝔽₆₄`, order `lcm(2,3) = 6`; order `2`; order `1` | holds | none |
| Description: "grows from 11 to 23 sections" | `###` unit headings at the merge base and the head | base: 1.1–1.4, 2.1, 3.1–3.3, 4.1–4.3 = 11; head adds 3.4, 5.1–5.5, 6.1–6.4, 7.1–7.2 = 12; total 23 | true | none |
| Description: "Of the receiving README's 863 earlier lines, 833 are unchanged" | line count at the merge base; deletions in the diff | 863 lines; 30 deleted or changed (6 + 16 + 8 = 30); 863 − 30 = 833 | true | none |
| Description: "13 … the class count it had and the 12 carried targets"; "12 targets, 17 proved statements, 2 derived statements and 4 definitions" | declarations of the receiving `Suggested.lean` | 32 `theorem`, 4 `def`; 13 `sorry`; 32 = 1 + 12 + 17 + 2 | true | none |
| Description: "No earlier id is renumbered" | headings of the merge base against the head | all 11 unit headings and 4 layer headings present with the same ids and titles | true | none |

The rows of the previous review for untouched statements stand as in the previous review, of `bf967db`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| *Scope and ownership*, last bullet of *Not owned here* (line 763; changed against `main`, unchanged since `bf967db`) | PolynomialGaloisGroupsPartIII 7.2 | yes, at this head | yes: the density of factorization patterns modulo `p` of a monic `f ∈ ℤ[X]` separable over `ℚ` | a scope pointer, not a supplier |

- Description sentences recomputed at the head (the section table against the headings of both READMEs; the four counts above; the two new needs, 7.2 on NumberFieldArithmetic §3.10 and 3.4 on PolynomialGaloisGroups Layers 3 and 6, read in the two *Needs:* lines; the Escofier pages in 5.2, 6.3, 6.4 and the References; "in characteristic `0`" on Stewart 18.16 alone; the Multiquadratic bullet of the Scope; the three Tau Ceti imports of the merge base gone and the classes module imported; the old roadmap named only by the generated top-level list and two issue templates).
- Library declarations opened at the pin: `TauCeti.isSolvable_iff_forall_mem_solvableByRad`, `Subgroup.dedekindZetaCoeff_fixedField_eq_of_almostConjugate`, `Polynomial.natCard_gal_dvd_factorial_natDegree`, `Polynomial.isSolvable_gal_of_natDegree_le_four`, `TauCeti.numTransitiveGroups_eq_zero_of_six_lt`, `TauCeti.exists_map_conj_mem_of_isPretransitive`, `MvPolynomial.algebraicIndependent_esymm` exist; `Polynomial.dickson_one_eval_add` exists and `Polynomial.dickson_one_eval₂_add` does not.
- Folder against the head of the previous review: no difference. Against `main`: one sentence; 6 layers, none removed, retitled or added; no heading or Lean declaration removed.
- Dependency check: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration of `Suggested.lean`: 37 `declaration uses 'sorry'` warnings, no error, no other warning. No declaration changed, so no signature probe and no one-tactic probe was repeated.

Overlap check: read FactorizationStatisticsOfRandomPolynomials (open), PolynomialGaloisGroupsPartIII (this head; names 6.1, does not use it), FactorizationOfPolynomials, PolynomialDecompositionAndRittTheory and CharacterSumsOverFiniteFields (main); nothing shared with what the change touches. The two other open pull requests that change this folder merge cleanly with this head.

Source independence: changed passages only; no passage of the folder changed since `bf967db`, so 0 passages were compared with 0 sources. The largest share of the README's source names is Lidl–Niederreiter, whose text was not read. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: 6.1 is the finite-field statement beside the Frobenius density theorem, PolynomialGaloisGroupsPartIII 7.2 (Chebotarev; Stevenhagen–Lenstra 1996, as cited there); 1.2 is consumed by FactorizationStatisticsOfRandomPolynomials. Rests on the README and the cited roadmaps.

Scope: mainstream mathematics — the change adds no section, target or source, so the check was not repeated. The headline targets rest on Lidl–Niederreiter, *Finite Fields*, 2nd ed., Cambridge University Press 1997; von zur Gathen–Gerhard, *Modern Computer Algebra*, Cambridge University Press 2013; Lang, *Algebra*, Springer 2002, as verified in the previous review by DOI resolution.

## Not verifiable

- The seeded sample (1.1 to 6.1) lies in text that did not change; its locators are in Lidl–Niederreiter, von zur Gathen–Gerhard, Lang, Prasolov and Pohst–Zassenhaus, of which no legal copy is recorded, so they were not read.
- The description's sentences about the scripts run on the stacked branch (the fidelity comparison of 13 section pairs, the section and topic checks) report runs that were not repeated here.

Automatic checks set aside as false positives:
- The rule asking for `[Finite K]` rather than `[Fintype K]` beside a field flagged the variable line of the last section of Layer 3 in `Suggested.lean`: its statements sum over `K` or use the quadratic character, which need `Fintype`; the text is untouched.
- The rule that nothing changes outside the pull request's roadmap folders flagged the three deleted files of SolvingPolynomialEquationsByRadicals: the human reviewers decided that removal.

## Source issues

- none

## For the human reviewers

- The decision to dissolve SolvingPolynomialEquationsByRadicals was applied: this folder's one change repoints its citation of the old 7.2 to PolynomialGaloisGroupsPartIII 7.2, and nothing beyond it.
- **Not tested.** Lidl–Niederreiter carries most of the README's locators and its text could not be read; no passage of the folder changed.
