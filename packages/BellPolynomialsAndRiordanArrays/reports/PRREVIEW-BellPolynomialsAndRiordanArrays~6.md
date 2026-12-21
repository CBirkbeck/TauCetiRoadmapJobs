# Review of BellPolynomialsAndRiordanArrays (pull request #6060 at b831d87)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `4610b53`. Accepted: no finding. The change drops the page locator into Charalambides that the README itself had marked unverified, together with its hidden marker, and writes the two remaining citations of StirlingLahAndBellNumbers §3.6 with a section sign; the count of maps with given fibre sizes in 4.2 now rests on its derivation alone, which was recomputed by brute force (74 cases, `n ≤ 6`, `m ≤ 4`, no mismatch). One format note in untouched text, not blocking. One point is left for the human reviewers.

## N01 — Untouched text: README, "Beyond this roadmap", line 993: "nonzero constants"

The entries of a generalized Riordan array divide by `cₖ`, so over the commutative rings of this roadmap the constants would be invertible rather than nonzero. The pull request does not touch the line; it is for a separate change.

## Previous findings

- The previous review (of `4610b53`) had no finding.
- C01 (reference entry for Charalambides lacked pp. 340–343) — repaired: the citation is gone from 4.2 (line 436 ends "`j` in `μ`."), so the reference entry (lines 1045–1047) again lists everything the README cites.
- N01 (hidden "UNVERIFIED" marker) — repaired: no such marker remains in the README; the count keeps its derivation from StirlingLahAndBellNumbers §3.6 and the first target of 4.2.
- N02 (two citations without a section sign) — repaired: lines 442–443 and 552 now read "[StirlingLahAndBellNumbers] §3.6".
- N03 ("nonzero constants") — not repaired, untouched text: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.2 maps with given fibre sizes (README bullet, lines 432–436, and `card_fibreSizes_eq_descFactorial_mul_bell`) | every fibre-size multiset occurring for `n ≤ 6`, `m ≤ 4` (74 cases, all maps enumerated) | count of maps = `descFactorial m k · bell μ` in all 74; 0 mismatches | holds | none |
| same, Check `n = 4`, `m = 3` | `{4}`, `{3,1}`, `{2,2}`, `{2,1,1}` | counts 3, 24, 18, 36; `3·1 + 6·4 + 6·3 + 6·6 = 81 = 3⁴` | holds | none |
| same, closed form after `Multiset.bell_eq` (the sentence the change shortens) | `{2,2}`, `m = 3`; `{2,1,1}`, `m = 3` | `6 · 4!/(2!²·2!) = 18`; `6 · 4!/(2!·1!²·2!) = 36`; enumeration 18 and 36 | holds | none |
| same, degenerate | `n = m = 0`; `n = 0`, `m = 3`; `k > m` (`{1,1}`, `m = 1`) | 1 map, `1·1`; 1 map, `μ = 0`, `1·1`; 0 maps, `descFactorial 1 2 = 0` | holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | StirlingLahAndBellNumbers §3.6 | yes, at this pull request's head (the section is added by it; the roadmap is on main) | yes | "Profile refinement": for every multiset `μ`, maps with fibre sizes `μ` ↔ pairs `(P, ι)` with `P` of block sizes `μ`; the supplier's change since `4610b53` only removes locators from that bullet |
| Layer 4 Dependencies | StirlingLahAndBellNumbers §3.6 | yes, as above | yes | same use, for 4.2 |

- Changed passages: 3 lines (the end of the fibre-size bullet of 4.2, its proof route, the Dependencies paragraph of Layer 4); each read at this head. No statement, hypothesis or Lean declaration changes; `Suggested.lean` is unchanged since `4610b53`.
- Seeded sample: of the sampled sections only 4.2 is touched; the change removes its one unverified locator and adds none. No locator flagged unverified remains in the README. Source locators read: 0.
- Cross-roadmap citations resolved: 2 (both StirlingLahAndBellNumbers §3.6, at this head; its `*Needs:*` line is §3.2, §3.5 and Mathlib, with no edge back to this roadmap).
- Fingerprint record: 4.2 and Layer 4 are recorded and read as strengthened (the added count), the other units as editorial; the 6 changed lines alter no requirement, and no unit is unclassified.
- Dependency check: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` at the pins: no error, 30 warnings, all `declaration uses sorry`; no `set_option`. Changes outside the pull request's own folders and record file: none.
- The pull request's text against the head: "BellPolynomialsAndRiordanArrays §4.2 evaluates that refinement" and "No section is removed or renumbered" hold (0 headings removed, 1 declaration added); `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read FiniteOperatorCalculus (open), StirlingLahAndBellNumbers (main and this head), ExponentialFormulaAndLabelledStructures, EulerAndNorlundPolynomials (main); shared object: the maps with given fibre sizes, whose bijection is owned by StirlingLahAndBellNumbers §3.6 and whose count is owned here (4.2); nothing else shared by the change.

Source independence: changed passages only; 0 passages compared with 0 sources (the change removes a locator and adds no prose beyond two section signs); largest share Shapiro et al., 36 of 68 locators; contents not compared, the change adding, removing or reordering no layer.

Research link: the change adds the classical count of maps by fibre type, the occupancy form of the count of set partitions by block sizes (Comtet 1974, Theorem 3.3A; Charalambides 2002), evaluating the fibre decomposition of the twelvefold way in StirlingLahAndBellNumbers §3.6. Rests on the README.

Scope: mainstream mathematics — the added target is the textbook count of maps by fibre sizes, tied to Comtet, Advanced Combinatorics (Reidel, 1974) and Charalambides, Enumerative Combinatorics (Chapman & Hall/CRC, 2002; publisher confirmed from Crossref, DOI 10.1201/9781315273112); texts not read; no source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The locators of 4.2 that remain (Comtet, Theorem 3.3A; Charalambides, Definition 11.2) are untouched and remain unread, as in the earlier reviews: commercial textbooks with no open copy.

Automatic checks set aside as false positives: two Mathlib names ending in a prime, `PowerSeries.coeff_subst'` and `PowerSeries.coeff_subst_finite'`, were read as declarations this roadmap claims to make, although the README cites them as Mathlib's and the Lean file pins both with `#check`.

## Source issues

- none

## For the human reviewers

- Not tested: Shapiro et al. (Springer, 2022) has the largest share of the README's locators and was not read; the change adds no locator into it.
- The count of maps with given fibre sizes in 4.2 (README lines 432–436) now carries no source locator of its own; it is derived from StirlingLahAndBellNumbers §3.6 and was verified by computation, not against a book.
