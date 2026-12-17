# Review of PolynomialGaloisGroupsPartIII (pull request #7045 at 9e1c800)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `bf967db`, and a check of the pull request's title and description against this head. It is accepted with no findings: the Dependencies of Layer 5 now name the targets of 5.1–5.2 and of 5.3–5.5 separately, which agrees with the six `sorry` targets of the layer, and every sentence of the description that could be checked holds at this head. Two small corrections and two format notes remain, all on untouched text and none blocking. The human reviewers have the licence of lean-POLY and the place of 3.4 to decide.

## C01 — Untouched text: the pinned Tau Ceti proves 3.1–3.3 and 4.1–4.3, but no item names the declarations, and `Suggested.lean` restates them with `sorry`

A reader of the record sees these items as open, and an implementer finds seven `sorry` theorems for statements the library has. The pinned declarations, each opened at the pin:
- 3.1 and 3.2: `TauCeti.isSolvable_iff_forall_mem_solvableByRad` and `TauCeti.isSolvable_gal_iff_forall_rootSet_mem_solvableByRad` (`TauCeti/FieldTheory/AbelRuffini.lean`);
- 3.3: `separable_specialize_quinticF20Spec` (`TauCeti/FieldTheory/GaloisGroups/Resolvent/Quintic/Separable.lean`) and `forall_rootSet_mem_solvableByRad_iff_exists_isRoot_specialize_quinticF20Spec` (`Radicals.lean`, same directory);
- 4.1: `dedekindZetaCoeff_fixedField_eq_of_almostConjugate` (`TauCeti/NumberTheory/NumberField/ArithmeticEquivalence/Basic.lean`);
- 4.2: `nonempty_fixedField_algEquiv_iff_exists_map_conj_eq` (`TauCeti/FieldTheory/Galois/ConjugateFields.lean`);
- 4.3: `exists_dedekindZetaCoeff_eq_not_isomorphic` (`S16.lean`, same directory as 4.1).

In a separate pull request, an `*In Tau Ceti:*` line under each item would name these, keeping every statement, and the seven restatements would leave `Suggested.lean`.

## C02 — Untouched text: 1.3, the Tau Ceti supplier contract and the module docstring describe a transitive-group family that is empty above degree five, which the pin no longer has

At the pin `TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Basic.lean` has `numTransitiveGroups_six : numTransitiveGroups 6 = 16` and `numTransitiveGroups_eq_zero_of_six_lt`; there is no `numTransitiveGroups_eq_zero_of_five_lt`. Three passages describe the older state: 1.3 (README lines 258–260), the contract (line 1580, which names `TauCeti.numTransitiveGroups_eq_zero_of_five_lt`), and the docstring of `Suggested.lean` (lines 25–31, "`TauCeti.numTransitiveGroups n = 0` for `n > 5`"). A separate pull request would bring them up to date; the `6T6` comparison of 1.3 with the row of index 5 then becomes statable.

## N01 — Besides its twelve targets, the added part of `Suggested.lean` has seventeen proved API statements

Among them `lagrangeResolvent_apply`, which unfolds the definition, and the three `IsSplittingField` extension lemmas. The file is for headline theorems; the README already describes these as API of 3.4, 5.1, 6.1, 6.3 and 7.2, so they could stay there only. They are true and came over unchanged with the carried sections.

## N02 — Untouched text: some locators name lines of a text extraction or of a library file, which a reader cannot resolve

README lines 331, 402, 473, 494, 1846, 1879 and 1882 give places such as "`milne-fields` line 3409" beside the theorem and page, and the Tau Ceti contract (line 1581) gives a line number of `Primitive.lean`. The theorem number and printed page, and the declaration's name and file, suffice.

## Previous findings

- none: the previous report (of `bf967db`) raised no finding. Of its remarks, the one on Layer 5's Dependencies is repaired ("For 5.3–5.5, the targets are the generation by `n`-th roots of 5.3, the inclusions and the image of 5.4 and the Galois group of 5.5"); the one on the description is repaired (the description now says that the generated lists of the top-level README and of two issue templates still name the old roadmap, and names the Scope bullet on Multiquadratic); the two on untouched text stand as C01 and C02, and its format notes as N01 and N02.

## Verified sound

| Statement | Instances | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Layer 5 Dependencies (changed) | the `sorry` targets of 5.1–5.5 in `Suggested.lean` | named for 5.1–5.2: 2 (inversion, generation); for 5.3–5.5: 4 (generation by `n`-th roots, inclusions, image, Galois group); `sorry` targets in the layer: 2 + 4 = 6 | agrees | none |
| 5.4 inclusions `kummerField_le_kummerField_iff` (cited by the change) | `F = ℚ`, `n = 2`, `B' = ⟨2,3⟩ℚ^{×2}`; `B = ⟨3⟩`, then `B = ⟨5⟩` | `⟨3⟩ ≤ B'` and `ℚ(√3) ⊆ ℚ(√2,√3)`: both true; `5, 10, 15, 30` nonsquare so `5 ∉ B'`, and `√5 ∉ ℚ(√2,√3)` (quadratic subfields `√2, √3, √6`): both false | holds both ways | none |
| 5.5 `exists_algEquiv_kummerField_mulEquiv` (cited by the change) | `F = ℚ(i)`, `n = 4`, `B = ⟨2⟩F^{×4}` | `4 = −(1+i)⁴`, `−1 ∉ F^{×4}` (no `ζ₈`), so `2` has order 4 in `B/F^{×4}`; `#Hom(ℤ/4, μ₄) = 4 = [ℚ(i, 2^{1/4}) : ℚ(i)]` | holds | none |
| 5.3 `adjoin_pow_eq_algebraMap_eq_top` (cited by the change) | `ℚ(i, 2^{1/4})/ℚ(i)`, `n = 4`; `n = 2` on the same field | generated by `2^{1/4}`, `(2^{1/4})⁴ = 2`; for `n = 2` the exponent `4 ∤ 2`, and elements with square in `F` give only `ℚ(i, √2)`, degree 2 | holds; exponent hypothesis needed | none |

The rows of the other statements stand as in the previous review, of `bf967db`.

- Elaboration of `TauCetiRoadmap/PolynomialGaloisGroupsPartIII/Suggested.lean` at this head: exit 0, no error, 20 `declaration uses sorry` warnings and no other; no `set_option`. The file is unchanged since `bf967db`.
- Dependency check: `depcheck: 39 roadmaps, 125 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Changed passage: the two paragraphs of Layer 5's Dependencies (README lines 980–985), read against the bold labels of 5.3–5.5 and the four declarations at `Suggested.lean` lines 569–606; the passage cites no other roadmap, so there is no supplier-citation row to add; no source locator is added or changed.
- Library declarations opened at the pin: the seven of C01 and the two of C02 (`numTransitiveGroups_six`, `numTransitiveGroups_eq_zero_of_six_lt`).
- Pull request text against the head: the README at the merge base has 863 lines, of which 6 change (857 unchanged); sections 11 → 23; 35 added declarations = 12 + 17 + 2 + 4; 20 warnings; the citation in PolynomialsOverFiniteFields points at 7.2; the old roadmap is named only in the top-level README and two issue templates, as the description says; the Scope bullet on Multiquadratic is at README lines 1460–1461; the two reworded Dependencies sentences are described. No sentence is contradicted and no change of the folder is left unstated.
- Outside the folder: the only other change is the removal of the three files of SolvingPolynomialEquationsByRadicals, which the human reviewers decided.

Overlap check: read on main PolynomialGaloisGroups, FiniteGroupInvariants, Multiquadratic and SolvingPolynomialEquationsByRadicals (removed at this head by decision; RulerAndCompassConstructions' open pull request makes the same dissolution); the change adds no object, so the owners stand as in the previous review: the general resolvent, ClassicalArithmeticCompletion 7.71; the level-1 group `S_d`, ArithmeticDynamics 5.59; multiquadratic fields, Multiquadratic; each cited here, nothing else shared. Two other open pull requests change this README (a pin bump and a marking of core roadmaps); both merge cleanly with this head, and no cited id is dropped.

Source independence: changed passages only; the 8 changed lines carry no source locator and no sentence taken from a source (0 passages to compare); no layer added, removed or reordered since the previous review, so the arrangement was not compared again.

Research link: Layer 7 is Frobenius' density theorem, the polynomial form of Chebotarev's theorem (Stevenhagen–Lenstra 1996, as the README's References give it); Layer 5's Kummer correspondence is the field-theoretic form of the cohomological Kummer theory of the Local Galois groups roadmap (README Scope). Rests on the README.

Scope: mainstream mathematics — the headline targets are in Lang, *Algebra*, GTM 211, Springer 2002; Escofier, *Galois Theory*, GTM 204, Springer 2001; Stewart, *Galois Theory*, CRC 2015; and Stevenhagen–Lenstra, Math. Intelligencer 18(2) (1996). The venues of Lang, Escofier and Stevenhagen–Lenstra were verified through Crossref; Stewart's is as the README gives it.

## Not verifiable

- Nothing new: the change adds no locator. The paywalled locators listed in the previous review (Lang, Escofier, Stewart, Pohst–Zassenhaus, Prasolov, and the Stevenhagen–Lenstra preprint) were not read again.

Automatic checks set aside as false positives: the check that nothing outside the roadmap folder changes flagged the three deleted files of SolvingPolynomialEquationsByRadicals (its README, `Suggested.lean` and `metadata.toml`); the human reviewers decided that removal.

## Source issues

- none

## For the human reviewers

- **Decision.** The dissolution of SolvingPolynomialEquationsByRadicals was applied as decided: its sections are carried with only ids and citations changed, its 5.1 is cited in 6.4, its 5.4 is dropped, and the folder is removed.
- **Licence.** lean-POLY (github.com/bjbraams/lean-POLY, commit `ee86ee8`, README *Prior formalization*) is called Apache-2.0 there; its licence file was not read. `Suggested.lean` shares declaration names with it, for example `cardano`, `ferrari_prod`, `kummerField_le_kummerField_iff`, `genericPolynomial`.
- **Scope.** The description asks whether 3.4 (Cardano, Ferrari) should stay. The Mathlib Archive has `Theorems100.cubic_eq_zero_iff` and `quartic_eq_zero_iff` under invertibility of 2 and 3; 3.4 states factorizations instead.
- **Not tested.** Escofier, the source with the largest share of the carried locators, could not be read, neither its text nor its contents page.
