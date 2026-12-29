# Review of SuccessiveMinima (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `ff00df2`, with no finding. The folder is as the previous review read it, and the pull request's own change to it is still the eleven Layer 1 section headings and one scope citation; this round read the pull request's title and description against that change and found nothing the head contradicts or leaves unstated for this folder. The previous review's three small corrections, all on text the pull request did not write, and its one format note still stand, none blocking. One licence fact is left for a human.

## C01 — Untouched text: README, Layer 1 (1.1–1.11) and 0.2.1, 2.1.4–2.1.6, 2.2.2, 3.4: the items the pinned Tau Ceti proves do not name the declarations that prove them

A reader who takes one of the sections cannot tell that the library already proves it, and the README is the record the roadmap's coverage is read from. At the pinned Tau Ceti, `TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean` and `TauCeti/MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.lean` hold:

- 1.1: `MeasureTheory.successiveMin`, `MeasureTheory.coe_successiveMin`; 1.1a: `ZLattice.successiveMinNat`, `ZLattice.successiveMinNat_of_lt`, `ZLattice.successiveMinNat_eq`; 1.1b: the proposal's lemmas under the same names in `MeasureTheory` (for example `MeasureTheory.exists_directional_basis`).
- 1.2: `ZLattice.finite_setOf_gauge_le`. 1.3: `ZLattice.successiveMin_isLeast_gauge`. 1.4: `ZLattice.successiveMin_le_iff_finrank`. 1.5: `ZLattice.exists_basis_gauge_eq_successiveMin`.
- 1.6: `ZLattice.successiveMin_antitone_body`. 1.7: `ZLattice.successiveMin_antitone_lattice`. 1.8: `ZLattice.successiveMin_smul` (it also allows `c = 0`). 1.9: `ZLattice.successiveMin_map`, `ZLattice.successiveMin_comap`. 1.10: `ZLattice.successiveMin_zero_le_iff`. 1.11: `ZLattice.exists_basis_mem_flag_of_gauge_lt_successiveMin`.
- 0.2.1: `ZLattice.exists_basis_span_image_eq_flag`. 2.1.4: `ZLattice.two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measureReal` (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`). 2.1.5 and 2.1.6: `ZLattice.successiveMin_box`, `ZLattice.successiveMin_crosspolytope`. 2.2.2: `Matrix.exists_ne_zero_int_abs_sum_mul_le`. 3.4: `ZLattice.successiveMin_pow_mul_measureReal_le_two_pow_mul_covolume`.

These items are the roadmap's own, so nothing is deleted: each statement stays, followed by a line ``*In Tau Ceti:* `…`.`` naming its declaration. This is for a separate pull request.

## C02 — Untouched text: `Suggested.lean`, lines 31–144 and 162–320: the headline and the Layer 1 statements are restated with `sorry` although the pinned Tau Ceti proves them, several under the same fully qualified names

The file's acceptance test asks for nothing still open, and it declares `MeasureTheory.successiveMin`, `MeasureTheory.coe_successiveMin`, the proposal's lemmas up to `MeasureTheory.exists_directional_basis`, and `Convex.smul_mono_of_zero_mem`, names Tau Ceti declares at the pin (the first block in `TauCeti/MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.lean`, the comparison in `TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`, the last in `TauCeti/Analysis/Convex/Star.lean`), so the file could not be imported beside the library. The smallest repair would be to import those Tau Ceti modules and replace each restatement by a `#check` of the declaration that proves it, the module docstring saying that the headline lower half is proved; or to keep the Mathlib-only header and say so in the docstring. The README keeps every statement either way. This is for a separate pull request.

## C03 — Untouched text: README 3.1, line 841: the `*Needs:*` line names the multiplicative translation lemma for an additive group

`MeasureTheory.measure_preimage_mul_right` (`Mathlib/MeasureTheory/Group/Measure.lean`) is stated for a right-invariant measure on a multiplicative group; translates in the additive group `E` use its additive form `MeasureTheory.measure_preimage_add_right`. An implementer following the line looks for the wrong lemma. Replace the name, in a separate pull request.

## N01 — Sections 1.2, 1.3, 1.4, 1.5 and 1.8 carry no source locator of their own

Their sources stand once, in the layer's opening paragraph (Evertse2023, §2.3, Lemma 2.8; Cassels, Ch. VIII, Lemma 1 for 1.5). A reader who takes one of the sections alone sees none; a `(Source: …)` line in each, as 1.6, 1.7 and 1.9–1.11 have, would carry it.

## Previous findings

- none: the previous report, of `ff00df2`, had no finding. Its small corrections C01–C03 and its format note N01 are not repaired (the folder has not changed) and are written again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.11 `exists_integral_minimum_flag` (the section the changed scope bullet cites, and the last heading the description's "1 → 11" counts) | ℤ², `K₂₃` with gauge `max(2|x₀|,3|x₁|)`; bases (e₀,e₁) and ((1,1),(0,1)) | λ = (2,3); gauge < 3 forces `|x₀| ≤ 1`, `x₁ = 0`: 0, ±e₀. Flag 1 of (e₀,e₁) = ℝe₀ ∋ e₀; of ((1,1),(0,1)) = ℝ(1,1) ∌ e₀ | holds; the Check's failing basis fails | none |
| 1.8 `successiveMin_smul_body` | ℤ, [−1,1], c = 3, 1/2 | λ([−3,3]) = 1/3 = 1/3; λ([−1/2,1/2]) = 2 = 1/(1/2) | holds | none |

The rows of the untouched statements stand as in the previous review, of `ff00df2`.

No section changed since `ff00df2`, so no supplier citation of a changed section is owed a row; the pull request's sections cite no other roadmap on a `*Needs:*` line (1.11 names HeightsAndUnits 2.1 in prose, as a different form of the result).

- Change since `ff00df2`: none in the folder (`git diff --stat` empty). Against the merge base the folder's change is `README.md` alone, 23 insertions and 1 deletion: eleven headings 1.1–1.11 and the scope bullet's "(Layer 1)" → "(1.11)". `main` has not changed the folder since the merge base.
- Pull request text against this head: title and the entry "SuccessiveMinima: 1 → 11" match (11 headings added, each section with its own `*Needs:*` line; no text rewritten, no heading or Lean declaration removed). "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file": counted 91, 15 and the one record file. "48 strengthened": 48 entries of that kind in the record. No roadmap-summary block is owed (the pull request adds no roadmap).
- Merge base against head: 4 layers in both; no layer, item or id removed or retitled.
- Library declarations opened at the pin this round: `ZLattice.exists_basis_mem_smul_successiveMin` (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`), named by 1.11; the others stand as in the previous review. `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Source locators: none opened this round, since no cited passage changed; the seeded sample (0.1–2.2) falls in no changed passage.
- Overlap check: read AdelicHeightsAndSuccessiveMinima, HeightsAndUnits, GeometryOfNumbersAndQuadraticArithmetic; nothing shared (the first and third consume this roadmap's minima; HeightsAndUnits owns its 2.1, which 1.11 names). The other open pull request that touches this folder merges cleanly with this head; no id dropped on either side.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`; no CYCLE, UNRESOLVED or HELD line. Elaboration: `lake env lean` of `Suggested.lean` exits 0; 44 warnings, all `declaration uses sorry`.
- Filed text: none found.

Source independence: changed passages only; 0 passages compared, since nothing in the folder changed since `ff00df2` (an earlier review compared 12 passages with 2 sources, none shared); largest share Evertse2023; contents not compared, since the change adds, removes and reorders no layer.

Research link: Layers 1–2 are the calculus of successive minima and Minkowski's second theorem (1910) with its sharpness, as in Evertse2023 §2.3 and Henk2002, where the flag of 1.11 enters Henk's lattice-point bounds; the README's Layer 0 Gram–Hadamard bound serves Couveignes2020. Rests on the README and the two texts read.

Scope: mainstream mathematics — geometry of numbers: Minkowski's second theorem in Cassels (Springer, 1959) and Henk (Rend. Circ. Mat. Palermo Suppl. 70, 2002), venues as the README gives them, publisher pages unreachable; Couveignes, Annals of Mathematics 192 (2020), 487–497, verified on the journal's page.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: no fingerprint report could be made for this head (it conflicts with the branch it merges into, though not in this folder), so they were not checked; nor was the description's count of 2421 editorial changes, which depends on them.
- The venues of Cassels 1959 and of the journal version of Henk2002: stated as the README gives them, as in the previous review.
- Cassels 1959, Ch. VIII, Lemmas 1–2, p.204 (cited for 1.5 and 1.11): no legal open copy; an earlier review read the same statements in Evertse2023, Lemma 2.8, and Henk2002 (2.1)–(2.3).
- The line range of the successive-minima proposal's revision `8423d1c` cited in 1.1b, Couveignes2020 (0.1) and Evertse2023 §2.2 (2.2): untouched text, not reopened.

Automatic checks set aside as false positives: ten Mathlib declarations named in backticks in the scope list and in `*Needs:*` lines of Layers 2 and 3 (Blichfeldt's theorem, both forms of Minkowski's first theorem, five measure-null and union lemmas, the frontier-measure lemma for convex sets, a translation lemma and an ℓ^p volume bound) were read as this roadmap's own declarations because `Suggested.lean` declares other names in the same `MeasureTheory` and `Convex` namespaces; they are library names.

## Source issues

- none

## For the human reviewers

- Licence: `TauCetiRoadmap/SuccessiveMinima/Suggested.lean` lines 31–144 take, by design (README Conventions), the names, binders and statements of the successive-minima proposal at `khwilson/mathlib4` revision `8423d1c`, a fork of Mathlib. This change does not touch them.
