# Review of PadicallyClosedFields (pull request #7245 at 1b27fb0)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `bc39a71`: the folder is unchanged, and this round read the pull request's title and description against the head. Accepted: every sentence of the description about this folder holds at the head, the supplier row "§1.1, §3.3, Layer 7" matches what the new roadmap cites, and the record classifying the 23 fingerprint changes as editorial is right, since the change against main touches the overview, the consumer list and one scope line and no statement. Three small corrections (one on the description, two carried over on untouched text) and one format note, none blocking. No cited source could be read legally, so the locators remain for the human reviewers.

## C01 — The description's paragraph "Edit to PadicallyClosedFields" names two edited places; the head edits three and adds a record file

The description says "The Downstream consumer entry and the Scope boundary line are corrected." Against main the head also rewrites the sentence of the overview (`README.md` lines 32–34): "two planned roadmaps … which proves the converse of Layer 7" became "feeds GaloisCharacterizationOfPadicallyClosedFields, which proves the converse of Layer 7 for `ℚ_p` (`G_K ≅ G_{ℚ_p}` implies `K ≡ ℚ_p`), and the planned roadmap CiFieldsAndArtinsConjecture". The pull request also adds `goals/fingerprint-changes/PadicallyClosedFields-62bbefda.toml`, which the description does not mention. A reader of the description alone does not learn that the overview changed or why a file under `goals/` is in the change.

Text that would be right: "The overview sentence on consumers, the Downstream consumer entry and the Scope boundary line are corrected; no statement, section or Lean declaration changes, and `goals/fingerprint-changes/PadicallyClosedFields-62bbefda.toml` records the 23 fingerprint changes as editorial."

## C02 — Untouched text: `README.md`, 1.3, second step of Lem. 3.5 (line 187): "an Eisenstein polynomial for `L` with coefficients in `K`" has a false reading

Carried over, not affected by this change; for a separate pull request. The polynomial is Eisenstein for the valuation of `K`. Read with the valuation of `L`, its constant term would be an element of `K` with the value of a prime element of `L`, and for `K = ℚ_p ⊆ L = ℚ_p(√p)` there is none; with the valuation of `K` the step holds there (`X² − p`, root `√p`). "An Eisenstein polynomial over `K`, for the valuation of `K`" removes the doubt.

## C03 — Untouched text: `README.md`, 1.5, second Check (line 223): the pair `ℚ_p(√p)`, `ℚ_p(√(up))` does not show that the p-rank hypothesis of Cor. 3.11 is needed

Carried over, not affected by this change. For that pair the equivalence of Cor. 3.11 holds anyway (`p` is a square in the first only, and the fields are not isomorphic), so the Check shows the corollary silent, not its hypothesis necessary. An instance where the equivalence fails: `K = L = ℚ_3`, `L' = ℚ_27` (p-rank `3`). For `a = 3^k·ζ·w` in `ℚ_3` (`ζ = ±1`, `w ∈ 1 + 3ℤ_3`), `a` is an `n`-th power in `ℚ_27` exactly when `n ∣ k`, `ζ` is an `n`-th power in `μ_26` (for `ζ = −1`: `n` odd, as in `μ_2`) and `log w ∈ 3^{v_3(n)+1}ℤ_3`, which are the conditions in `ℚ_3`; so `K ∩ Lⁿ = K ∩ L'ⁿ` for all `n` and `L ≇ L'`.

## N01 — Untouched text: `README.md`, Layer 2, paragraph on Rem. 4.12 (line 251): "the p-adic closure of `L'`" means that `L'` is p-adically closed

Carried over, not affected by this change. `L'` is the p-adically closed target of Thm. 4.3 and a p-adic closure is another object (1.2); "the proof uses that `L'` is p-adically closed only through its value group" says what is meant.

## Previous findings

The previous review, of `bc39a71`, had no finding. Its remarks, against this head:

- C01 (Eisenstein polynomial "for `L`", 1.3) — not repaired: line 187 still reads "Eisenstein polynomial for `L` with coefficients in `K`". Untouched text: C02 above.
- C02 (second Check of 1.5) — not repaired: line 223 still reads "The hypothesis on the p-rank is needed: `ℚ_p(√p)` and `ℚ_p(√(up))` have p-rank `2`". Untouched text: C03 above.
- N01 ("the p-adic closure of `L'`", Layer 2) — not repaired: line 251 still reads "The proof uses the p-adic closure of `L'` only through its value". Untouched text: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "The new text says the converse is proved here for `ℚ_p` only" (overview 32–34, Scope 542–545) | new roadmap's Main Theorem and scope at this head; `F` finite with `G_F ≅ G_{ℚ_p}` | new roadmap: `G_K ≅ G_{ℚ_p}` iff `K ≡ ℚ_p`; `F ≠ ℚ_p` "not built here". `G_F^ab ≅ Ẑ × μ(F) × ℤ_p^n`, `n = [F:ℚ_p]`: `ℤ_p`-rank `n + 1 = 2` forces `n = 1` | description, both READMEs agree | none |
| Description, supplier row "PadicallyClosedFields: §1.1, §3.3, Layer 7"; consumer bullet (503–507) | new roadmap's easy direction, Neukirch Check, Dependencies of its Layer 6, its supplier list; `K = ℚʰ` | cites §1.1, §3.3, Layer 7 and nothing else of this roadmap. `K = ℚʰ`: p-rank `1`, `K₀ = ℚʰ`, completion `ℚ_p`, degree `1`, `G_K ≅ G_{ℚ_p}` (Layer 7, first Check) | row and bullet true | none |
| Description: "The old entry claimed the open-subgroup converse and 'Layer 5 … Thm. 6.15'" | README at the merge base `328cbd6`, Downstream consumers | old bullet: "a field whose absolute Galois group is an open subgroup of `G_{ℚ_p}` is p-adically closed. Layer 5's uniqueness and definability … (Thm. 6.15)" | true | none |
| Record: 23 units editorial | diff of the folder against main, hunk by hunk | three hunks: overview (29–34), Downstream consumers (502–507), Scope boundary (542–545); 0 hunks inside Layers 0–7; 0 headings, 0 Lean declarations changed | editorial is right: no hypothesis, conclusion or id changes | none |
| Description: order with the other open pull request of the same author changing this README | merge of the two heads as the overlap data gives it; lines 33, 502 | heads still conflict in this README; "planned" kept only for CiFieldsAndArtinsConjecture, not on main, not added here | true at this head | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `bc39a71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed) | — | — | — | the folder is unchanged since `bc39a71`; no `*Needs:*` line or supplier citation was added or changed |

- Source locators checked against the text: 0 (see Not verifiable); no passage changed.
- Library declarations opened at the pin: none needed; no Lean name or Lean file of this folder changed.
- Cross-roadmap citations resolved: GaloisCharacterizationOfPadicallyClosedFields at this head (its changes since `bc39a71` leave its citations of §1.1, §3.3 and Layer 7 as they were, now written "§§1.1 and 3.3 and PadicallyClosedFields Layer 7" in its Layer 6 Dependencies).
- Record: 8 layers at the merge base, 8 at the head; no heading, id, item or Lean declaration removed, retitled or added.
- Dependency check: `depcheck: 55 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 328cbd6e9868 (CYCLE, UNRESOLVED and HELD block)`. Check of citation signs: `signs: 0 problem(s)`.
- Automatic checks: all passed in the worker's run. Elaboration of `TauCetiRoadmap/PadicallyClosedFields/Suggested.lean`: exit 0, thirteen `sorry` warnings, no error.
- Files changed outside the folder: only `TauCetiRoadmap/GaloisCharacterizationOfPadicallyClosedFields/` (the pull request's own new roadmap) and the pull request's fingerprint record. `metadata.toml` of this folder is unchanged by the pull request; main's copy carries `core = true`, added on main after the branch point.
- Pull request text against the head: title, the layer line citing "PadicallyClosedFields Layer 7", the supplier row and the paragraph "Edit to PadicallyClosedFields" hold, with the omission of C01.

Overlap check: read AxKochenErshov, SaturationAndQuantifierElimination, DefectOfValuedFields (as in the previous reviews; nothing of theirs is touched), this folder at the head of the open pull request adding CiFieldsAndArtinsConjecture, GaloisCharacterizationOfPadicallyClosedFields (this pull request); nothing shared: the change adds no object, and the consumer keeps only the converse for `ℚ_p`.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder is unchanged since `bc39a71` and no source text was readable); largest share Prestel–Roquette, about 66 of about 72 locators; no layer added, removed or reordered, so the arrangement was not compared, and the contents page could not be read.

Research link: Layers 1–5 are Prestel–Roquette 1984 and Macintyre 1976; Layer 6 is Jarden–Roquette 1980 and Kochen 1969; Layer 7 is the direction that Efrat 1995 and Koenigsmann 1995 reverse and that the Efrat–Koenigsmann Main Theorem (Gitin–Koenigsmann–Stock 2026) uses as its easy half. Rests on the README's references and the consumer's README, not on a source read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Prestel–Roquette, *Formally p-adic fields*, Lecture Notes in Mathematics 1050, Springer 1984 (venue as the earlier review verified by its DOI record); Macintyre, J. Symbolic Logic 41 (1976), as the README gives it, not verified.

## Not verifiable

- Prestel–Roquette, *Formally p-adic fields* (LNM 1050): every locator of the sampled sections 0.1–0.3, 1.1–1.5 and 3.1–3.4, none of which the change touches; no text is held for this roadmap, an earlier review found the DOI resolving only to the publisher's paywalled page, and no other copy was looked for.
- Efrat 1995 (Rem. 4.4, Layer 7) and Jarden–Ritter 1979 (second Check of Layer 7): not read. The degree argument in the table is computed from local class field theory, not taken from them.
- Macintyre 1976, Jarden–Roquette 1980, Kochen 1969: not read.

Automatic checks set aside as false positives: a hand run of the checks reports the three files of the new roadmap folder GaloisCharacterizationOfPadicallyClosedFields as changes outside this folder that are not a supplier addition; that folder is this pull request's own new roadmap and has its own review.

## Source issues

- none

## For the human reviewers

- Not tested: Prestel–Roquette carries about 66 of about 72 locators and could not be read; wording, locators and arrangement were not compared with it, in this review or the earlier ones.
- Merge order: #7234 and #7245 (same author) both edit the overview and Downstream consumers of `TauCetiRoadmap/PadicallyClosedFields/README.md` and their heads conflict; the description says the second to merge is rebased and then drops "planned" for the roadmap the first adds.
