# Review of PadicallyClosedFields (pull request #7245 at bc39a71)
**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `0e9618f`. Accepted: the three small corrections of the previous review that concerned this change are repaired (the overview now limits the converse of Layer 7 to `ℚ_p`, the consumer bullet no longer reads as a restriction, and the description states the order with #7234), and the changed sentences are true and agree with 1.1, 3.3, Layer 7 and the consumer's README at this head. Two small corrections and one format note remain, all on untouched text, none blocking. No cited source could be read legally, so the locators remain for the human reviewers.

## C01 — Untouched text: `README.md`, 1.3, second step of Lem. 3.5 (line 187): "an Eisenstein polynomial for `L` with coefficients in `K`" has a false reading

Not affected by this change; for a separate pull request. The polynomial is Eisenstein for the valuation of `K`. Read with the valuation of `L`, its constant term would be an element of `K` with the value of a prime element of `L`, and for `K = ℚ_p ⊆ L = ℚ_p(√p)` there is none; with the valuation of `K` the step holds there (`X² − p`, root `√p`). "An Eisenstein polynomial over `K`, for the valuation of `K`" removes the doubt.

## C02 — Untouched text: `README.md`, 1.5, second Check (line 223): the pair `ℚ_p(√p)`, `ℚ_p(√(up))` does not show that the p-rank hypothesis of Cor. 3.11 is needed

Not affected by this change; for a separate pull request. For that pair the equivalence of Cor. 3.11 holds anyway (`p` is a square in the first only, and the fields are not isomorphic), so the Check shows the corollary silent, not its hypothesis necessary. An instance where the equivalence fails: `K = L = ℚ_3`, `L' = ℚ_27` (p-rank `3`). For `a = 3^k·ζ·w` in `ℚ_3` (`ζ = ±1`, `w ∈ 1 + 3ℤ_3`), `a` is an `n`-th power in `ℚ_27` exactly when `n ∣ k`, `ζ` is an `n`-th power in `μ_26` (for `ζ = −1`: `n` odd, as in `μ_2`) and `log w ∈ 3^{v_3(n)+1}ℤ_3`, which are the conditions in `ℚ_3`; so `K ∩ Lⁿ = K ∩ L'ⁿ` for all `n` and `L ≇ L'`.

## N01 — Untouched text: `README.md`, Layer 2, paragraph on Rem. 4.12 (line 251): "the p-adic closure of `L'`" means that `L'` is p-adically closed

Not affected by this change. `L'` is the p-adically closed target of Thm. 4.3 and a p-adic closure is another object (1.2); "the proof uses that `L'` is p-adically closed only through its value group" says what is meant.

## Previous findings

The previous review (of `0e9618f`) had no finding. Its remarks, against this head:

- C01 — repaired: the overview (lines 32–33) now reads "which proves the converse of Layer 7 for `ℚ_p` (`G_K ≅ G_{ℚ_p}` implies `K ≡ ℚ_p`)", in agreement with the boundary line of Scope and ownership.
- C02 — repaired: the description now says "The two PRs are independent, and whichever merges second will be rebased onto the first", and "planned" is kept only for CiFieldsAndArtinsConjecture (lines 33, 502), which this pull request does not add.
- C03 — repaired: lines 506–507 read "the p-adically closed fields of p-rank `1`; for each, the relative algebraic closure of `ℚ` is the henselization of `ℚ` at `p`".
- C04 — not repaired (untouched text): line 187 still reads "Eisenstein polynomial for `L` with coefficients in `K`". C01 above.
- C05 — not repaired (untouched text): line 223 still reads "The hypothesis on the p-rank is needed: `ℚ_p(√p)` and `ℚ_p(√(up))` have p-rank `2`". C02 above.
- N01 — not repaired (untouched text): line 251 still reads "The proof uses the p-adic closure of `L'` only through its value". N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Overview: the consumer "proves the converse of Layer 7 for `ℚ_p` (`G_K ≅ G_{ℚ_p}` implies `K ≡ ℚ_p`)" | consumer's Summary and scope at this head; `F` finite with `G_F ≅ G_{ℚ_p}` | consumer: `G_K ≅ G_{ℚ_p}` iff `K ≡ ℚ_p`; `F ≠ ℚ_p` "not built here". Rank of `G_F^ab` is `[F:ℚ_p] + 1`, so `F = ℚ_p` | agrees with the consumer and with Scope lines 542–545 | none |
| Consumer bullet: fields `≡ ℚ_p` are the p-adically closed fields of p-rank `1`; for each, `L₀ = ℚʰ` (cites 1.1, 3.3) | `L` of p-rank `1`; `L = ℚʰ`; `ℚ_p(√p)` | `L₀` p-adically closed of p-rank `1`, finite over `ℚʰ` (3.3), `ℚʰ` p-adically closed of p-rank `1` ⇒ `L₀ = ℚʰ`; completion `ℚ_p`, degree `1`. `ℚ_p(√p)`: p-rank `2`, excluded | true; now stated as a consequence, not a condition | none |
| Consumer bullet: Layer 7 gives `K ≡ ℚ_p ⇒ G_K ≅ G_{ℚ_p}` | `K = ℚʰ`; general `K ≡ ℚ_p` | `d = 1`, `K₀ = ℚʰ`, `F = ℚ_p`, `G_K ≅ G_{K₀} ≅ G_{ℚ_p}`; consumer's easy direction cites §1.1, §3.3, Layer 7 with `[F : ℚ_p] = 1` | agrees with Layer 7 and its first Check | none |
| "CiFieldsAndArtinsConjecture is a planned roadmap of the same series" (lines 33, 502) | repository on main; this pull request's folders | not on main, not added here; added by another open pull request of the same author | true at this head; the description says who drops "planned" | none |

The rows of the previous review for untouched statements stand as in the previous review, of `0e9618f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Overview and Downstream consumers (GaloisCharacterizationOfPadicallyClosedFields) | GaloisCharacterizationOfPadicallyClosedFields, as consumer of §§1.1, 3.3 and Layer 7 | yes, in this pull request: its Summary, the easy direction of its Main Theorem, Dependencies of Layer 6 | yes: "p-adically closed of p-rank `1` (PadicallyClosedFields §1.1 and §3.3), and PadicallyClosedFields Layer 7 gives `G_K ≅ G_F` with `[F : ℚ_p] = 1`" | a consumer entry; no `*Needs:*` line changed |

- Source locators checked against the text: 0 (see Not verifiable); the changed passages carry no source locator.
- Library declarations opened at the pin: none needed; the change touches no Lean name and no Lean file of this folder.
- Cross-roadmap citations resolved: GaloisCharacterizationOfPadicallyClosedFields at this head (Summary, easy direction, Check citing §3.3, Dependencies citing §1.1, §3.3 and Layer 7, scope line on `F ≠ ℚ_p`); this folder's README at `041b2c1` of #7234.
- Record: 8 layers at the merge base, 8 at the head; no heading, id, item or Lean declaration removed, retitled or added.
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 328cbd6e9868 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed in the worker's run. Elaboration of `Suggested.lean`: exit 0, thirteen `sorry` warnings, no error.
- Files changed outside the folder: only `TauCetiRoadmap/GaloisCharacterizationOfPadicallyClosedFields/` (README, Suggested.lean, metadata), the pull request's own new roadmap.
- Pull request text against the head: the paragraph "Edit to PadicallyClosedFields" and the supplier row "§1.1, §3.3, Layer 7" hold; the order with #7234 is now stated. Merging this head with `041b2c1` of #7234 still conflicts in this README, as the description anticipates.

Overlap check: read AxKochenErshov, SaturationAndQuantifierElimination, DefectOfValuedFields (as in the previous review; the change touches nothing of theirs), this folder at the head of #7234 (CiFieldsAndArtinsConjecture), GaloisCharacterizationOfPadicallyClosedFields (this pull request); nothing shared: the change adds no object, and the consumer keeps only the converse for `ℚ_p`.

Source independence: changed passages only; 3 passages compared with 0 sources (the changed passages carry no source locator and no source text was readable); largest share Prestel–Roquette, about 66 of about 72 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared, and the contents page could not be read.

Research link: Layers 1–5 are Prestel–Roquette 1984 and Macintyre 1976; Layer 6 is Jarden–Roquette 1980 and Kochen 1969; Layer 7 is the direction that Efrat 1995 and Koenigsmann 1995 reverse and that the Efrat–Koenigsmann Main Theorem (Gitin–Koenigsmann–Stock 2026) uses as its easy half. Rests on the README's references and the consumer's README, not on a source read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Prestel–Roquette, *Formally p-adic fields*, Lecture Notes in Mathematics 1050, Springer 1984 (venue as the earlier review verified by its DOI record); Macintyre, J. Symbolic Logic 41 (1976), as the README gives it, not verified.

## Not verifiable

- Prestel–Roquette, *Formally p-adic fields* (LNM 1050): every locator of the sampled sections 0.1–0.3, 1.1–1.5 and 3.1–3.4, none of which the change touches; no text is held for this roadmap, an earlier review found the DOI resolving only to the publisher's paywalled page, and no other copy was looked for.
- Efrat 1995 (Rem. 4.4, Layer 7) and Jarden–Ritter 1979 (second Check of Layer 7), which the changed lines rest on through Layer 7: not read. The degree argument in the table is computed from local class field theory, not taken from them.
- Macintyre 1976, Jarden–Roquette 1980, Kochen 1969: not read; none is cited by the changed passages.

Automatic checks set aside as false positives: a hand run of the checks reports the three files of the new roadmap folder GaloisCharacterizationOfPadicallyClosedFields as changes outside this folder that are not a supplier addition; that folder is this pull request's own new roadmap and has its own review.

## Source issues

- none

## For the human reviewers

- Not tested: Prestel–Roquette carries about 66 of about 72 locators and could not be read; wording, locators and arrangement were not compared with it, in this review or the earlier ones.
- Merge order: #7234 and #7245 (same author) both edit the overview and Downstream consumers of `TauCetiRoadmap/PadicallyClosedFields/README.md` and their heads conflict; the description says the second to merge is rebased and then drops "planned" for the roadmap the first adds.
