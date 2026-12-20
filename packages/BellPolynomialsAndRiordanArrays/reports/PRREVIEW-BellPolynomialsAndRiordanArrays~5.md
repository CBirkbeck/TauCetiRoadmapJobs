# Review of BellPolynomialsAndRiordanArrays (pull request #6060 at 4610b53)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `04537b0`. Accepted: no finding. The one new target, the number of maps with given fibre sizes in 4.2, was recomputed by brute force for every `n ≤ 6`, `m ≤ 4` and agrees with its Lean statement, its Checks and the supplier section it rests on (StirlingLahAndBellNumbers §3.6, added by this pull request); the file elaborates with `sorry` as the only warning. There are one small correction and three format notes, none blocking. For the human reviewers: the new target's only locator (Charalambides, pp. 340–343) is flagged unverified by the README itself and could not be read here.

## C01 — The reference entry for Charalambides does not list the pages the new target cites

The new bullet of 4.2 (README line 436) cites "Charalambides, pp. 340–343", but the entry for that book under References (lines 1045–1047) lists what is used as Definition 11.2 through Example 11.4, pp. 412–426, all of Chapter 11. A reader who goes from the reference list to the text finds no trace of the new citation, and the page range is the only locator in the README without a theorem, definition or equation number. Adding the pages to the "Used:" list, with the number of the theorem or equation that states the count once the text has been consulted, would make the two agree. I could not read the book, so whether those pages state the count is not something this review confirms (see the note N01 and the last section).

## N01 — A hidden marker "UNVERIFIED" stands in the README

Line 436 carries an HTML comment marking the Charalambides locator as unverified. It is invisible on the rendered page and records the state of the writing, not mathematics. Since the proof route derives the count from StirlingLahAndBellNumbers §3.6 and the first target of 4.2, the statement does not rest on that locator: either confirm the pages and remove the marker, or drop the locator and keep the derivation.

## N02 — Two citations of the supplier's new section are written without a section sign

The `*Needs:*` line of 4.2 writes `StirlingLahAndBellNumbers §3.6`, but the Dependencies paragraph of Layer 4 (line 552) and the proof route (lines 442–443) write "[StirlingLahAndBellNumbers] 3.6". This roadmap has no section 3.6 today (Layer 3 ends at 3.3), so nothing is misread now; `StirlingLahAndBellNumbers §3.6` in the Dependencies paragraph would keep it so if Layer 3 grows.

## N03 — Untouched text: README, "Beyond this roadmap", line 993: "nonzero constants"

The entries of a generalized Riordan array divide by `cₖ`, so over the commutative rings of this roadmap the constants would be invertible rather than nonzero. This was a format note of the earlier review of this roadmap; the pull request does not touch the line, and it is for a separate change.

## Previous findings

- The earlier review of this roadmap (of its text before it reached `main`) had no finding. Its small correction concerned the description of the pull request that added the roadmap and does not apply to this one. Its format note ("nonzero constants") is not repaired and lies in untouched text: N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.2 maps with given fibre sizes (README and `card_fibreSizes_eq_descFactorial_mul_bell`) | every `μ ⊢ n`, `n ≤ 6`, `m ≤ 4` (150 cases, brute force over all maps) | count of maps = `descFactorial m k · bell μ` in all 150; 0 mismatches | holds | none |
| same, Check `n = 4`, `m = 3` | `{4}`, `{3,1}`, `{2,2}`, `{2,1,1}` | `bell` = 1, 4, 3, 6; `3·1 + 6·4 + 6·3 + 6·6 = 3 + 24 + 18 + 36 = 81 = 3⁴` | holds; equals the supplier's Check of 3.6 | none |
| same, degenerate cases | `n = m = 0`, `μ = 0`; `N = ∅`, `m > 0`; `k > m` | one map, `1·1`; one map, filtered sizes `0`, `1·1`; no map, `descFactorial m k = 0` | holds | none |
| same, hypothesis `μ.sum = #N` | `μ = {1}`, `n = 2`, `m = 1` | left `0` (the one map has sizes `{2}`), right `1·bell{1} = 1` | needed, present in Lean and README | none |
| same, hypothesis `0 ∉ μ` | `μ = {0}`, `n = 0`, `m = 1` | left `0` (zeros are filtered), right `1·bell{0} = 1` | needed, present | none |
| Negative control without `aⱼ!` | `{2,2}`, `m = 3` | `4!/(2!2!) = 6`, `6·6 = 36`; true count `18` | separates | none |
| Closed form via `Multiset.bell_eq` | `{2,1,1}` | `4!/(2!·1!·1!·2!) = 6 = bell` | agrees with the summary's `n!/∏ (j!)^{aⱼ} aⱼ!` | none |
| Proof route: pairs `(P, ι)` | `{2,2}`, `m = 3` | 3 partitions, `3·2 = 6` injections each: `18` | agrees with `Fintype.card_embedding_eq` and §3.6 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | StirlingLahAndBellNumbers §3.6 | yes, at this pull request's head (the section is added by it; the roadmap is on main) | yes | the profile refinement: for every multiset `μ`, maps with fibre sizes `μ` ↔ pairs of a partition with block sizes `μ` and an injection of its blocks; no hypothesis on `μ` |

- Changed passages: 7 (the summary bullet, the `*Needs:*` line, the new target, its route, four Checks, the scope and supplier lines, the Lean theorem with its docstring entry); each read and recomputed. The count "30 statements" of the module docstring equals the 30 `sorry` warnings.
- Seeded sample: none of the sampled sections is changed or affected; their locators were not read again. Flagged-unverified locators: 1 (Charalambides, pp. 340–343), not readable.
- Library declarations opened at the pin: `Multiset.bell`, `Multiset.bell_eq` (`Mathlib/Combinatorics/Enumerative/Bell.lean`), `Fintype.card_embedding_eq` (`Mathlib/Data/Fintype/CardEmbedding.lean`). The Lean fibre sizes are the body of `fibreSizes` in `TauCetiRoadmap/StirlingLahAndBellNumbers/Suggested.lean`, written out.
- Duplication: the count is stated nowhere else, on main, in this pull request's other folders, in the open roadmaps read, in Mathlib or in Tau Ceti; StirlingLahAndBellNumbers §3.6 states the bijection and hands the evaluation to 4.2 in prose, with no `*Needs:*` edge back.
- Merge base against head: 6 layers, none removed, retitled or added; no heading removed; no declaration removed.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 04537b094da9 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` at the pins: no error, 30 warnings, all `declaration uses sorry`; no `set_option`. One-tactic probe of the new theorem (`simp`, `rfl`, `decide`, `exact?`): none closes it. Its elaborated type keeps both hypotheses and all instance binders.
- The pull request's text against the head: the sentence on this roadmap ("§4.2 evaluates that refinement") and "No section is removed or renumbered" hold; `metadata.toml` has `core = true`.
- Downstream use (changed target only): the number of maps with given fibre sizes, 4 clauses: fibre sizes → StirlingLahAndBellNumbers §3.5 (`fibreSizes`); bijection with pairs → StirlingLahAndBellNumbers §3.6; number of partitions → 4.2 first target; number of injections → Mathlib `Fintype.card_embedding_eq`.

Overlap check: read FiniteOperatorCalculus (open), StirlingLahAndBellNumbers (main and this head), ExponentialFormulaAndLabelledStructures, EulerAndNorlundPolynomials (main); shared object: the maps with given fibre sizes, whose bijection is owned by StirlingLahAndBellNumbers §3.6 and whose count is owned here (4.2); nothing else shared by the change.

Source independence: changed passages only; 0 passages compared with 0 sources (Charalambides could not be read); largest share Shapiro et al., 36 of 69 locators; contents not compared, the change adding, removing or reordering no layer. The added lines are a formula, its derivation and numerical Checks in the roadmap's notation.

Research link: the change adds the classical count of maps by fibre type, the occupancy form of the count of set partitions by block sizes (Comtet 1974, Theorem 3.3A; Charalambides 2002), evaluating the fibre decomposition of the twelvefold way in StirlingLahAndBellNumbers §3.6. Rests on the README.

Scope: mainstream mathematics — the added target is the textbook count of maps by fibre sizes, tied to Comtet, Advanced Combinatorics (Reidel, 1974) and Charalambides, Enumerative Combinatorics (Chapman & Hall/CRC, 2002; publisher confirmed from Crossref, DOI 10.1201/9781315273112); texts not read; no source is the pull request author's.

## Not verifiable

- Charalambides, *Enumerative Combinatorics*, pp. 340–343, the locator of the new target of 4.2: a commercial textbook with no open copy; not read, so neither the pages nor the form of the statement there are confirmed.
- The other locators of 4.2 (Comtet, Theorem 3.3A; Charalambides, Definition 11.2) are untouched and remain unread, as in the earlier review.

Automatic checks set aside as false positives: two Mathlib names ending in a prime, `PowerSeries.coeff_subst'` and `PowerSeries.coeff_subst_finite'`, were read as declarations this roadmap claims to make, although the README cites them as Mathlib's and the Lean file pins both; and the record file under `goals/fingerprint-changes/` was counted as a change outside the roadmap folders, although the repository's rule for changing a section on main requires it (it classifies 4.2 and Layer 4 as strengthened, which is what the change does).

## Source issues

- none

## For the human reviewers

- Not tested: the new target's only locator, Charalambides pp. 340–343 (README line 436), carries the author's own "UNVERIFIED" marker and could not be read here; the count itself was verified by computation, not against the book.
- Not tested: Shapiro et al. (Springer, 2022) has the largest share of the locators (36 of 69) and was not read; the change adds no locator into it.
