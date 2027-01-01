# Review of ArithmeticGaloisRepresentations (pull request #10922 at a73cc19)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 15 changed lines since `bedeb34`. The finite-group criterion in §4.4 holds, and the new example over the algebraic closure of 𝔽₁₁ disproves the old solvable case. The fingerprint record needs changing because the added hypothesis restricts the theorem. There are two small corrections, no format notes and no separate question for human reviewers.

## R01 (P2) — The new finiteness hypothesis changes what §4.4 asks to prove.

The `editorial` entry in `goals/fingerprint-changes/ArithmeticGaloisRepresentations-dickson-finiteness.toml`, lines 6–7, would carry completion forward across a change of hypothesis. At `bedeb34`, README line 3157 introduces a fresh group with “an absolutely irreducible `G ⊂ GL₂(k̄)`”. The standing hypotheses on lines 3002–3006 impose no finiteness on it. The group on lines 3164–3169 of the new text meets that old hypothesis and has elements of projective order ten, yet its infinite torsion image cannot be dihedral. Line 3157 now excludes it.

The `[Finite k]` binder in `Suggested.lean`, line 156, governs the separate classification over a finite field on README lines 3145–3148. Keep the corrected mathematics, set `kind = "strengthened"` for `ArithmeticGaloisRepresentations.4.4` and amend the note to say the criterion now requires finite `G`.

## C01 — The description leaves the merge order with #6712 unspecified.

The two heads conflict in `TauCetiRoadmap/ArithmeticGaloisRepresentations/README.md`. For example, §5.13a at line 3850 of #6712 lists §§2.8 and 5.13 where line 3857 here also lists §§1.2 and 1.7, already on main. The conflict predates this edit to §4.4. A sentence in the description would settle the order, for example “Merge #10922 first and rebase #6712 on the resulting main.”

## C02 — Page 48 belongs to the Clozel–Thorne manuscript.

The reference on README lines 6469–6470 gives journal pages 325–402. In the authors’ manuscript dated 10 December 2015, Lemma 7.5 states a density-one result for automorphic representations. Its proof on page 48 uses the order bound to obtain the large-image conclusion. At line 3159, cite “Clozel–Thorne, proof of Lemma 7.5, manuscript p. 48” and identify the solvable case as a consequence of the classification above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.4 exclusion of exceptional images | A₄, S₄, A₅ | Maximum element orders 3, 4, 5 respectively. The first permitted order is 6. | All excluded | none |
| §4.4 solvable branch | Monomial matrices over 𝔽₁₁ | 200 matrices modulo 10 scalars give 20 classes. Swap inverts the cyclic group of 10 ratios, giving order 2·10. | Dihedral | none |
| §4.4 outside torus normalisers | SL₂(𝔽₇), upper unit transvection | Projective order 7. A torus normaliser has no 7-torsion. The group contains all 7(49−1) = 336 required matrices. | Holds | none |
| §4.4 small characteristic | SL₂(𝔽₈), diagonal generator and inverse | Ratio has order 7/gcd(7,2) = 7. Group order 504, containing the 6 matrices of SL₂(𝔽₂). | Holds | none |
| §4.4 index bound, reflowed text | q = 4, 8, 25 | 60/12 = 5, 504/56 = 9, 7800/300 = 26. Each equals q+1. | Sharp | none |
| §4.4 exceptional indices | q = 2, 3, 5, 7, 9, 11 | 6/3, 12/4, 60/12, 168/24, 360/60, 660/60 give 2, 3, 5, 7, 6, 11. | Match | none |
| §4.4 diagonal subgroup | D(t) = diag(t,1), swap s | D(a)sD(b)s = diag(a,b). Diagonals commute. The permutation image has size 2 and the diagonal kernel has index 2. | Solvable | none |
| §4.4 absolute irreducibility | D(2), s over algebraic closure | Eigenvalues 2 and 1 give two common diagonal eigenlines. Swap fixes zero of the two, leaving zero common G-stable lines. | Irreducible | none |
| §4.4 projective torsion and size | t ∈ 𝔽_{11^m}^×, m = 1, 2, … | Distinct ratios give 10, 120, … classes of orders dividing 11^m−1. Each (D(t)s)² = tI gives projective square 1. | Infinite torsion | none |
| §4.4 order-ten witness | t = 2 | 2² = 4, 2⁵ = −1, 2¹⁰ = 1 modulo 11. First scalar power of D(2) is 10. | 10 > 5 | none |
| §4.4 necessity of finiteness | Full monomial group versus dihedral groups | Image infinite, with zero infinite-order elements. Finite dihedral groups have 2n elements, infinite dihedral has a rotation of infinite order. | Old implication fails, new premise false | R01 |
| §4.4 Lean classification | Monomial group over 𝔽₁₁ | I and D(2) span both diagonal units. Multiplying by s gives both off-diagonal units. Span dimension 4, dihedral parameter 10, 11 ∤ 10. | Finite-field case retained | none |

- Previous findings: none. The earlier review of #7167 closed C01. “`d^×x` and `z_v` do not depend on the additive character” remains at §2.7, lines 2070–2071.
- Five locators checked in four texts: Darmon–Diamond–Taylor Thm 2.47(b), p. 81, Khare–Wintenberger I Lemma 6.1 and proof of 6.3(i), pp. 9–11, Clozel–Thorne proof of Lemma 7.5, manuscript p. 48, Dickson §262, pp. 286–287. None of the 15 seeded sections changed.
- Four Tau Ceti declarations in `LinearAlgebra/Matrix/GeneralLinearGroup/`: `Conjugacy/Classes.lean:379`, `NormalForm.lean:294`, `Card.lean:214`, `ProjGenLinGroup/Solvable.lean:492`. The last gives monomiality for order not dividing 24. Mathlib `GroupTheory/SpecificGroups/Dihedral.lean:31–47` gives rotations indexed by `ZMod n`.
- Zero cross-roadmap prerequisites in §4.4. Its two internal references resolve to §§4.2–4.3. The uses in §§4.5, 4.7 and 7.8 have finite images. All seven layers and 79 numbered headings remain.
- The title and change description match the diff. Only §4.4 and its single fingerprint record changed. Metadata has `math.NT` and `core = true`.
- All automatic checks passed, including the targeted build and supplier-gap check. `depcheck: 160 roadmaps, 1133 edges, 0 problem(s)`. `sections: 0 finding(s) against bedeb343ae3f (CYCLE, UNRESOLVED and HELD block)`.
- `lake env lean` succeeded with 20 `sorry` warnings only. All 33 `#check @` signatures elaborated. The Dickson binder survived. The §7.10 index is `Fin n` for natural n. None of 20 goals closed by `rfl`, `infer_instance` or `simp`.
- Filed text: none found.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII and NeronModelsAndSemistableAbelianVarieties. ArithmeticGaloisRepresentations owns Dickson classification used by ArtinRepresentations §9.4, the image conditions used by PotentialAutomorphyInfrastructurePartII and the conductor theory used by NeronModelsAndSemistableAbelianVarieties. No competing owner of the criterion. #6810 leaves this README as on main.

Source independence: changed passages only. Three passages compared with four sources, no copied wording or reused material. The three locators touching the diff are split equally between Khare–Wintenberger I, Clozel–Thorne and Dickson, one each. No layer added, removed or reordered, so no contents comparison.

Research link: The README connects residual images to Serre’s modularity conjecture and automorphy lifting. Khare–Wintenberger (2009), proof of Lemma 6.3(i), use the solvable case for good-dihedral representations. Clozel–Thorne (2017), proof of Lemma 7.5, use the order bound to obtain large residual images.

Scope: mainstream mathematics — Khare–Wintenberger, Invent. Math. 178 (2009); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008); Deligne, Antwerp 1972 volume, Springer LNM 349 (1973), from its page heads. The change adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
