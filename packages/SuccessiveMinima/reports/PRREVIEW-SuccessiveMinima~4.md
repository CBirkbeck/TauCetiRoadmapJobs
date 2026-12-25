# Review of SuccessiveMinima (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 35 lines changed since `84083f4`, with no finding. Those lines are in `PROGRESS.md`, `STATUS.md` and `metadata.toml`, all brought in by merging `main`; the README and `Suggested.lean` are as the previous review read them, and the pull request's own change to the folder is still the eleven Layer 1 section headings and one scope citation. The previous review had no finding; its three small corrections, all on text the pull request did not write, and its one format note still stand, none blocking. One licence fact is left for a human.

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

- none: the previous report, of `84083f4`, had no finding. Its small corrections C01–C03 and its format note N01 are not repaired (the README and `Suggested.lean` have not changed) and are written again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `MeasureTheory.successiveMin_smul` (scaling of the foundational minima, cited by the new progress entry and status text; pinned Tau Ceti, `TauCeti/MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.lean`) | ℤ⊂ℝ, s=[−1,1], i=0, c=3; c=1/2; c=0 | sInf{r : r·[−3,3]∩ℤ ≠ {0}} = 1/3 = 1/3; 2 = 1/(1/2); 0•s ⊆ {0}, threshold set empty, sInf ∅ = 0 = λ/0 | holds, c = 0 included | none |
| 1.8 `successiveMin_smul_body` (the section the status text's "scaling" names) | ℤ, [−1,1], c = 3, 1/2 | λ([−3,3]) = 1/3 = 1/3; λ([−1/2,1/2]) = 2 = 1/(1/2) | holds; README's `c > 0` is within the library's `0 ≤ c` | none |

The rows of the untouched statements (1.1–1.11, the scope bullet, the headline 2.1.4) stand as in the previous review, of `84083f4`.

No section changed since `84083f4`, so no supplier citation of a changed section is owed a row; the one cross-roadmap citation of the pull request's sections (1.11 to HeightsAndUnits 2.1) stands as in the previous review.

- Change since `84083f4`: three files (`PROGRESS.md` +5, `STATUS.md` 29 lines, `metadata.toml` +1), each identical to `main`'s; `README.md` and `Suggested.lean` unchanged; the pull request's own change to the folder against its merge base is still `README.md` alone, 23 insertions and 1 deletion. `metadata.toml` reads `topic = "math.NT"`, `core = true`, as on `main`, and number theory is a core area.
- Merge base against head: 4 layers in both; no layer, item or id removed or retitled; 11 headings added at the existing ids 1.1–1.11.
- Library declarations opened at the pin this round: 9 in Tau Ceti (`MeasureTheory.successiveMin_smul`, `MeasureTheory.successiveMin`, `MeasureTheory.coe_successiveMin`, `ZLattice.successiveMin_smul`, `ZLattice.successiveMin_antitone_body`, `ZLattice.finite_setOf_gauge_le`, `ZLattice.exists_basis_mem_flag_of_gauge_lt_successiveMin`, the two Minkowski bounds of `MinkowskiSecond.lean`); in Mathlib `MeasureTheory.measure_preimage_mul_right`. The pin is the one the previous review read.
- Source locators: none opened this round, since no cited passage changed; the 8 of the previous review stand. The cited authors and repository owners (Cassels, Couveignes, Evertse, Henk; `khwilson`, `rwst`, CBirkbeck) do not include the pull request's author; the arXiv record of Henk2002 confirms its title, author and subject.
- Overlap check: read AdelicHeightsAndSuccessiveMinima, HeightsAndUnits, GeometryOfNumbersAndQuadraticArithmetic; nothing shared (the first and third consume this roadmap's minima; HeightsAndUnits owns its 2.1, which 1.11 cites). The other open pull request that touches this folder merges cleanly with this head; no id dropped on either side, and no id cited here is dropped elsewhere.
- Dependency check: `depcheck: 125 roadmaps, 563 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`; no CYCLE, UNRESOLVED or HELD line. Outside the roadmap folders the pull request owns, it changes only its own fingerprint-change record.
- Elaboration: `lake env lean` of `Suggested.lean` exits 0; 44 warnings, all `declaration uses sorry`. Pull request text: the title and the entry "SuccessiveMinima: 1 → 11" match the head; nothing it says of this folder is contradicted.
- Filed text: none found.

Source independence: changed passages only; 0 passages compared, since the change since `84083f4` touches no README or Lean text and cites no new source (the previous review compared 12 passages with 2 sources, none shared); largest share Evertse2023; contents not compared, since the change adds, removes and reorders no layer.

Research link: Layers 1–2 are the calculus of successive minima and Minkowski's second theorem (1910) with its sharpness, as in Evertse2023 §2.3 and Henk2002, where the flag of 1.11 enters Henk's lattice-point bounds; the README's Layer 0 Gram–Hadamard bound serves Couveignes2020. Rests on the README and the two texts read.

Scope: mainstream mathematics — geometry of numbers: Minkowski's second theorem in Cassels (Springer, 1959) and Henk (Rend. Circ. Mat. Palermo Suppl. 70, 2002), venues as the README gives them, publisher pages unreachable; Couveignes, Annals of Mathematics 192 (2020), 487–497, verified on the journal's page.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: no fingerprint report was available for this head, so they were not checked.
- The venues of Cassels 1959 and of the journal version of Henk2002: the publisher's page for the book did not load, and the arXiv record of Henk2002 carries no journal reference; both are stated as the README gives them.
- Cassels 1959, Ch. VIII, Lemmas 1–2, p.204 (cited for 1.5 and 1.11): no legal open copy; the previous review read the same statements in Evertse2023, Lemma 2.8, and Henk2002 (2.1)–(2.3).
- The line range of the successive-minima proposal's revision `8423d1c` cited in 1.1b, Couveignes2020 (0.1) and Evertse2023 §2.2 (2.2): untouched text, not reopened.

Automatic checks set aside as false positives: ten Mathlib declarations named in backticks in the scope list and in `*Needs:*` lines of Layers 2 and 3 (Blichfeldt's theorem, both forms of Minkowski's first theorem, five measure-null and union lemmas, the frontier-measure lemma for convex sets, a translation lemma and an ℓ^p volume bound) were read as this roadmap's own declarations because `Suggested.lean` declares other names in the same `MeasureTheory` and `Convex` namespaces; they are library names.

## Source issues

- none

## For the human reviewers

- Licence: `TauCetiRoadmap/SuccessiveMinima/Suggested.lean` lines 31–144 take, by design (README Conventions), the names, binders and statements of the successive-minima proposal at `khwilson/mathlib4` revision `8423d1c`, a fork of Mathlib. This change does not touch them.
