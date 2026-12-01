# Review of ArithmeticStatisticsPartV (pull request #3391 at f11fdd6)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is byte-identical to the head the previous review accepted (`7e07ecc`), so this round read the pull request's title and description against the head. Accepted with no finding. What the description says of this folder (one link re-pointed to the completed HeightsAndUnits roadmap) is right, but several of its general sentences were written for an earlier head and are now false: the pull request does change two `Suggested.lean` files and removes a declaration from one. That is one small correction; three small corrections in untouched text and one format note are carried from the previous review, none blocking, and nothing is left for a human to decide.

## C01 — The description says the pull request changes no `Suggested.lean`; at this head it changes two and removes a declaration from one

A reader who approves on the description believes no Lean file moved and reads a diff of the wrong size. Against the merge base `e4921d5` the head changes 20 files, 88 insertions and 59 deletions: the 18 READMEs, `TauCetiRoadmap/ExpanderGraphs/Suggested.lean` (the section comment above the closing `#check` lines becomes a plain comment) and `TauCetiRoadmap/LinearFormsInLogarithms/Suggested.lean` (the sorried theorem `NumberField.one_le_norm_embedding_mul_house_pow` is removed, `import TauCeti.NumberTheory.Height.House` and a `#check @NumberField.one_le_norm_mul_house_pow` are added, and the module docstring says so). The sentences the head contradicts, with the text that would be right:

- "It changes no `Suggested.lean`" and, under "Not done", "This PR changes no Lean file": it changes the two files above; say what each change is, and that `LinearFormsInLogarithms/Suggested.lean` drops its statement of §3.1 because the pinned Tau Ceti proves it.
- "a human should read the diff (64 insertions, 40 deletions)": 88 insertions, 59 deletions, in 20 files.
- In the E1 row, "The 'Suggested homes' list, which places 3.1 under `TauCeti/NumberTheory/NumberField/House/`, is unchanged, and so is `Suggested.lean`, which still states §3.1 with `sorry` … (line 289)": the list now reads "(3.2, 3.3, 3.5)", the declaration is gone, and §3.1 carries an `*In Tau Ceti:*` line in place of the sentence the row describes.
- "Each edit is traceable to one finding number, except six heading anchors noted under S7": the `ArtinRepresentations` README also changes "Layer 3" to "Layer 2" and `HasseArf.lean` to `hasseArf` in its citations of the local-fields roadmap, and assigns transitive-group labels for `6 ≤ n ≤ 11` to PolynomialGaloisGroupsPartIII; the `ExpanderGraphs` README also changes §7.1 and its *Needs:* line (the E2 row names only "From Mathlib"). Name these edits.

The sentences about this folder stand: the S7 row's "`ArithmeticStatisticsPartV` (1)" is the one changed line, and the folder's `Suggested.lean` is untouched.

## C02 — Untouched text: in the norm the section fixes, `1` need not be a shortest vector of `O_K`, so "successive-minimum witnesses with first vector one" can fail

Carried from the previous review; the text is unchanged. In the route of "Largest minimum of the integer lattice" (README line 1216), with the norm that counts each complex pair once (line 1214), take `K = ℚ(θ)`, `θ³ = θ + 1`, discriminant −23, `θ ≈ 1.3247`. The unit `θ⁻¹` has real embedding `0.7549` and complex embeddings of squared absolute value `1/0.7549 = 1.3247`, so its squared length is `0.5698 + 1.3247 = 1.8945 < 2 = |1|²`. In the trace form over all `n` embeddings, AM–GM gives `|x|² ≥ n·|N(x)|^(2/n) ≥ n = |1|²` (here `0.5698 + 2·1.3247 = 3.2192 > 3`). The stated bound is unaffected (the lengths differ by at most √2). The smallest change: say the witnesses are taken for the trace-form length, in which 1 is a shortest nonzero vector.

## C03 — Untouched text: neither the supplier contracts nor the layer's Dependencies name HeightsAndUnits, although the *Needs:* line at README line 1218 consumes its 2.1

Carried; unchanged. Line 1218 is the README's only mention of HeightsAndUnits. One sentence in `## Exact supplier contracts` ("From HeightsAndUnits 2.1 use the basis from the minima, in Tau Ceti as `ZLattice.exists_basis_gauge_le`") and the roadmap's name in the layer's Dependencies would close the gap.

## C04 — Untouched text: references [5] and [91] are the same work

Carried; unchanged. Both are Bhargava–Shankar–Tsimerman, *On the Davenport–Heilbronn theorems and second order terms*, arXiv:1005.0672v3 (README lines 2747 and 2779). One entry with both paginations would do.

## N01 — Labels run into their numbers

Carried: `Layer2.1` at README line 1218, `Theorem1.6 p.3` and `Theorem3.1 p.5` at line 1220, and many further places; a space restores them.

## Previous findings

- none — the previous report (of `7e07ecc`) had no finding (no R-numbered remark); its three small corrections and its format note are in untouched text, are not repaired, and are written again above as C02–C04 and N01.

## Verified sound

| Statement / target | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| `integerLattice_largestMinimum` (`Suggested.lean` line 374), the statement the pull request's one changed line serves | `ℚ(i)`, `ℚ(√2)`, `ℚ(√−3)` | scale `\|disc\|^(1/2)`: 2, `√8 = 2.828`, `√3 = 1.732`; largest embedding of `(1,i)`, `(1,√2)`, `(1,ω)`: 1, 1.414, 1 | holds with `C = 1` |
| same: sharpness, degenerate cases | `ℚ(√p)`, `p ≡ 3 (4)`; `n = 1`; `rpow` base | every basis has `a+b√p`, `b ≠ 0`, with an embedding `≥ √p`; scale `2√p`; ratio ½; `n = 1` excluded by `2 ≤ n`; base `\|disc\| ≥ 3 > 0` | exponent `1/n` sharp; no junk value |
| README line 1216, "first vector one" | `ℚ(θ)`, `θ³ = θ+1` | pair counted once: `1.8945 < 2`; trace form: `3.2192 > 3` | fails in the stated norm, bound unaffected → C02 |
| The re-pointed link (README line 1218) | path and anchor at the head | `Completed/HeightsAndUnits/README.md` exists; heading "Layer 2: a basis from the minima, and Bombieri–Vaaler in the sup norm" at its line 268, item 2.1 at line 270 | resolves |
| Description against the head (C01) | diffstat from `e4921d5` | 20 files, 88 insertions, 59 deletions; 2 `Suggested.lean` changed; described: 0 Lean files, 64 and 40 | description out of date |
| Description, S7 row | re-pointed links per folder in the diff | 3, 1, 1, 3, 1, 1, 1, 9 (total 20), as the row says | agrees |

The rows of the previous review for untouched statements stand as in the previous review, of `7e07ecc`.

- Folder against `7e07ecc`: 0 changed lines (the two trees are identical); against the merge base: 1 line of the README, no heading, layer or Lean declaration removed, added or retitled.
- Source locators checked against the text: 0 this round (no changed passage carries one; the seeded sample falls in untouched text the previous review settled).
- Library declarations opened at the pin: 1 (`NumberField.one_le_norm_mul_house_pow`, `TauCeti/NumberTheory/Height/House.lean` line 402, for C01).
- Cross-roadmap citations resolved: 1 (the HeightsAndUnits link and anchor).
- Automatic checks: all passed for the folder; the only flag is the list of files in the pull request's other roadmap folders, which are its own. Dependency check: `depcheck: 42 roadmaps, 359 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartV/Suggested.lean` exits with 41 `declaration uses sorry` warnings and nothing else.
- Outside the folder: every other changed file lies in one of the 17 other roadmap folders the pull request names; no open pull request changes this roadmap and it cites no id an open pull request drops.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartIII and AnalyticNumberTheoryPartI as in the previous review; nothing shared with the changed passage. The basis from the minima is owned by HeightsAndUnits 2.1 (completed), and the largest-minimum bound by this roadmap alone.

Source independence: changed passages only: no passage changed since `7e07ecc`; the one line changed against the base is a list of citations, compared by the previous review with 2 texts, none shared; largest share reference [5] (27 of 162 linked locators, as previously counted); arrangement not compared, since no layer is added, removed or reordered.

Research link: the changed citation serves the lattice bound of Bhargava, Shankar, Taniguchi, Thorne, Tsimerman and Zhao (2017; ref99 Theorem 1.6), an input to the roadmap's two-torsion bounds for class groups in every degree; the roadmap's headlines are field-counting and class-group statistics after Davenport–Heilbronn and Bhargava. Rests on the README overview and ref99 §1.

## Not verifiable

- The description's "What was verified" paragraphs about the author's own checkers (link counts 28 → 8, citation counts 710 and 681) describe a process and were not re-run.
- The description's rows for the other 17 folders were read only where the diffstat or the two Lean files contradict them; each folder has its own review.
- The source error in ref99 that the previous review reported was not re-read this round.

## Source issues

- none

## For the human reviewers

- none
