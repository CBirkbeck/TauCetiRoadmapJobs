# Review of PadicallyClosedFields (pull request #7245 at 0e9618f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `328cbd6`. Accepted: the change rewrites the Downstream consumers entry for GaloisCharacterizationOfPadicallyClosedFields and one boundary line of Scope and ownership, adds no section, target, source or Lean declaration, and both new passages are true and agree with Layer 7, 1.1, 3.3 and the consumer's §6.1 and scope at this head. There are five small corrections (three on the change or on text it affects, two on untouched text) and one format note on untouched text, none blocking. No cited source could be read legally, so the locators of the sampled sections remain for the human reviewers.

## C01 — The overview still says the consumer "proves the converse of Layer 7", which the new boundary line denies

The change makes Scope and ownership say that only the converse for `ℚ_p` is GaloisCharacterizationOfPadicallyClosedFields' and that the converse for `F ≠ ℚ_p` "is not built in either roadmap" (lines 542–545). The overview (lines 31–33) was left as "GaloisCharacterizationOfPadicallyClosedFields, which proves the converse of Layer 7". Layer 7 is stated for every p-rank `d` and every finite `F/ℚ_p`, so a reader of the overview expects the full converse, which the consumer's own scope excludes. Would read: "which proves the converse of Layer 7 for `ℚ_p`: `G_K ≅ G_{ℚ_p}` implies `K ≡ ℚ_p`".

## C02 — This pull request and #7234 edit touching lines of the same README, the description states no order, and "planned" is left for a roadmap this pull request adds

The description says the edits are kept small "because #7234 also edits this file", but not which of the two is rebased on the other. Merging this head with the head of #7234 (`041b2c1`) gives a content conflict in `TauCetiRoadmap/PadicallyClosedFields/README.md`: #7234 rewrites lines 501–502 and 507–508 of the README on main, this head lines 504–506 between them, and both leave the overview sentence of lines 31–33 to the other. One sentence in the description naming the order settles it.

Whichever merges second should also drop "planned": at this head the overview (line 31, "two planned roadmaps") and Downstream consumers (lines 501–502, "are planned roadmaps of the same series") still call GaloisCharacterizationOfPadicallyClosedFields planned, while this pull request adds its folder, so the sentence is out of date the moment it merges.

## C03 — In the new consumer bullet the clause "whose relative algebraic closure of `ℚ` is the henselization of `ℚ` at `p`" reads as a restriction, and it is automatic

Downstream consumers, lines 505–507: "the p-adically closed fields of p-rank `1` whose relative algebraic closure of `ℚ` is the henselization of `ℚ` at `p`". Every p-adically closed field `L` of p-rank `1` satisfies it: `L₀` is p-adically closed of p-rank `1` and algebraic over `ℚʰ` (3.3, fourth bullet), and `ℚʰ` is itself p-adically closed of p-rank `1` (1.1), so it has no proper algebraic extension of p-rank `1` and `L₀ = ℚʰ`. The sentence is true, but a reader takes the relative clause for a condition that cuts down the class, against the first Check of 3.4 ("the p-adically closed fields of p-rank `1` are those elementarily equivalent to `ℚ_p`"). Would read: "the p-adically closed fields of p-rank `1`; for each, the relative algebraic closure of `ℚ` is the henselization of `ℚ` at `p`".

## C04 — Untouched text: `README.md`, 1.3, second step of Lem. 3.5 (line 186): "an Eisenstein polynomial for `L` with coefficients in `K`" has a false reading

Not affected by this change; for a separate pull request. The polynomial is Eisenstein for the valuation of `K`. Read with the valuation of `L`, its constant term would be an element of `K` with the value of a prime element of `L`, and for `K = ℚ_p ⊆ L = ℚ_p(√p)` there is none; with the valuation of `K` the step holds there (`X² − p`, root `√p`). "An Eisenstein polynomial over `K`, for the valuation of `K`" removes the doubt.

## C05 — Untouched text: `README.md`, 1.5, second Check (line 222): the pair `ℚ_p(√p)`, `ℚ_p(√(up))` does not show that the p-rank hypothesis of Cor. 3.11 is needed

Not affected by this change; for a separate pull request. For that pair the equivalence of Cor. 3.11 holds anyway (`p` is a square in the first only, and the fields are not isomorphic), so the Check shows the corollary silent, not its hypothesis necessary. An instance where the equivalence fails: `K = L = ℚ_3`, `L' = ℚ_27` (p-rank `3`). For `a = 3^k·ζ·w` in `ℚ_3` (`ζ = ±1`, `w ∈ 1 + 3ℤ_3`), `a` is an `n`-th power in `ℚ_27` exactly when `n ∣ k`, `ζ` is an `n`-th power in `μ_26` (for `ζ = −1`: `n` odd, as in `μ_2`) and `log w ∈ 3^{v_3(n)+1}ℤ_3`, which are the conditions in `ℚ_3`; so `K ∩ Lⁿ = K ∩ L'ⁿ` for all `n` and `L ≇ L'`.

## N01 — Untouched text: `README.md`, Layer 2, paragraph on Rem. 4.12 (line 250): "the p-adic closure of `L'`" means that `L'` is p-adically closed

Not affected by this change. `L'` is the p-adically closed target of Thm. 4.3 and a p-adic closure is another object (1.2); "the proof uses that `L'` is p-adically closed only through its value group" says what is meant.

## Previous findings

The previous review of this folder (on pull request #7234, at `2644f16`) had no finding. Its remarks, against this head:

- C01 (no stated order between #7234 and #7245): not repaired; the description names #7234 and gives no order. C02 above.
- C02 ("outside the exceptional set"): concerns text of #7234 that this head does not contain; not applicable.
- C03 (Eisenstein polynomial "for `L`", 1.3): not repaired; line 186 still reads "Eisenstein polynomial for `L` with coefficients in `K`". Untouched text: C04 above.
- C04 (second Check of 1.5): not repaired; line 222 still reads "The hypothesis on the p-rank is needed: `ℚ_p(√p)` and `ℚ_p(√(up))` have p-rank `2`". Untouched text: C05 above.
- N01 ("the p-adic closure of `L'`", Layer 2): not repaired; line 250 still reads "The proof uses the p-adic closure of `L'` only through its value". Untouched text: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Consumer bullet: Layer 7 gives `K ≡ ℚ_p ⇒ G_K ≅ G_{ℚ_p}` | `K = ℚʰ`; `K ≡ ℚ_p` general | `d = 1`; `K₀ = ℚʰ`; completion `F = ℚ_p`, so `G_K ≅ G_{K₀} ≅ G_{ℚ_p}` | agrees with Layer 7 and its first Check, and the consumer's §6.1 | none |
| Consumer bullet: fields `≡ ℚ_p` are the p-adically closed fields of p-rank `1` with `L₀ = ℚʰ` (cites 1.1, 3.3) | `L` of p-rank `1`; `ℚ_p(√p)` | `L₀ ⊇ ℚʰ` algebraic, same p-rank `1`, `ℚʰ` p-adically closed ⇒ `L₀ = ℚʰ` always; `ℚ_p(√p)`: `e = 2`, p-rank `2`, `≢ ℚ_p` | true; relative clause automatic | C03 |
| Consumer bullet: "It proves the converse, `G_K ≅ G_{ℚ_p} ⇒ K ≡ ℚ_p`" | consumer's summary and §6 at this head | Main Theorem there: `G_K ≅ G_{ℚ_p}` iff `K ≡ ℚ_p` in the ring language | agrees | none |
| Boundary line: converse of Layer 7 for `ℚ_p` is `G_K ≅ G_{ℚ_p} ⇒ K ≡ ℚ_p` | `F` finite with `G_F ≅ G_{ℚ_p}` | `G_F^ab ≅ Ẑ × μ(F) × ℤ_p^{[F:ℚ_p]}`; rank of `G_{ℚ_p}^ab` is `1`, so `[F : ℚ_p] = 1`, `F = ℚ_p` | consistent with second Check of Layer 7 (Jarden–Ritter pairs have degree `(p − 1)p > 1`) | none |
| Boundary line: converse for `F ≠ ℚ_p` phrased as "`K` p-adically closed", not built in either roadmap | open subgroups of `G_{ℚ_p}`; consumer's scope | open subgroups are the `G_F`, `F/ℚ_p` finite; conclusion `K ≡ F` would be false (Jarden–Ritter, normal vs non-normal of degree `(p − 1)p`); consumer's scope lists it as not built | true as phrased; agrees with the consumer | none |
| Overview: "which proves the converse of Layer 7" (untouched, affected) | Layer 7 with `d = 2`, `F = ℚ_p(√p)` | Layer 7 covers it; the consumer proves nothing for `F ≠ ℚ_p` | overclaims against the new boundary line | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (GaloisCharacterizationOfPadicallyClosedFields bullet) | GaloisCharacterizationOfPadicallyClosedFields, as consumer of §§1.1, 3.3 and Layer 7 | yes, in this pull request: its §6.1, §6.3 and Dependencies of Layer 6 | yes: "p-adically closed of p-rank `1` (PadicallyClosedFields §1.1 and §3.3), and PadicallyClosedFields Layer 7 gives `G_K ≅ G_F`" | a consumer entry; no `*Needs:*` line changed |
| Scope and ownership (boundary line) | GaloisCharacterizationOfPadicallyClosedFields, as owner of the converse for `ℚ_p` | yes: its Main Theorem and its scope line on `F ≠ ℚ_p` | yes | no supplier edge |

- Source locators checked against the text: 0 (see Not verifiable); the changed passages carry no source locator.
- Library declarations opened at the pin: none needed; the change touches no Lean name.
- Cross-roadmap citations resolved: GaloisCharacterizationOfPadicallyClosedFields summary, §6.1, §6.2 Check, §6.3, Dependencies, Downstream consumers and Scope at this head; the README of this folder at the head of #7234.
- Record: 8 layers at the merge base, 8 at the head; no heading, id, item or Lean declaration removed, retitled or added. The removed consumer text ("Layer 5's uniqueness and definability of the p-valuation (Thm. 6.15)") was a consumer note; Thm. 6.15 stays in Layer 5, and the consumer cites no Layer 5 item.
- Dependency check: `depcheck: 48 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier: the roadmap it names is a consumer.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, thirteen `sorry` warnings, no error. Files changed outside the folder: only `TauCetiRoadmap/GaloisCharacterizationOfPadicallyClosedFields/`, the pull request's own.
- Pull request text against the head: the paragraph "Edit to PadicallyClosedFields" and the supplier row "§1.1, §3.3, Layer 7" hold at this head; the order with #7234 is missing (C02).

Overlap check: read AxKochenErshov, SaturationAndQuantifierElimination, DefectOfValuedFields (scope lines on main), CiFieldsAndArtinsConjecture and this folder at the head of #7234, LogicAndDefinabilityInNumberTheoryPartII, LocalFieldsRamificationPartII, GaloisCharacterizationOfPadicallyClosedFields (this pull request); nothing shared: the change adds no object, and GaloisCharacterizationOfPadicallyClosedFields' scope gives p-adically closed fields, their completions and Layer 7 to this roadmap and keeps the converse for `ℚ_p`.

Source independence: changed passages only; 2 passages compared with 0 sources (the changed passages carry no source locator and no source text was readable); largest share Prestel–Roquette, about 66 of about 72 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared, and the contents page could not be read.

Research link: Layers 1–5 are Prestel–Roquette 1984 and Macintyre 1976; Layer 6 is Jarden–Roquette 1980 and Kochen 1969; Layer 7 is the direction that Efrat 1995 and Koenigsmann 1995 reverse and that the Efrat–Koenigsmann Main Theorem (Gitin–Koenigsmann–Stock 2026) uses as its easy half. Rests on the README's references and the consumer's README, not on a source read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Prestel–Roquette, *Formally p-adic fields*, Lecture Notes in Mathematics 1050, Springer 1984 (venue as the earlier review verified by its DOI record); Macintyre, J. Symbolic Logic 41 (1976), as the README gives it, not verified.

## Not verifiable

- Prestel–Roquette, *Formally p-adic fields* (LNM 1050): every locator of the sampled sections 0.1–0.3, 1.1–1.5 and 3.1–3.4, none of which the change touches; no text is held for this roadmap, the earlier review found the DOI resolving only to the publisher's paywalled page, and no other copy was looked for.
- Efrat 1995 (Rem. 4.4, Layer 7) and Jarden–Ritter 1979 (second Check of Layer 7), which the changed lines rest on through Layer 7: not read. The degree argument in the table above is computed from local class field theory, not taken from them.
- Macintyre 1976, Jarden–Roquette 1980, Kochen 1969: not read; none is cited by the changed passages.

## Source issues

- none

## For the human reviewers

- Not tested: Prestel–Roquette carries about 66 of about 72 locators and could not be read; wording, locators and arrangement were not compared with it, in this review or the earlier ones.
- Merge order: #7234 and #7245 (same author) both edit Downstream consumers of `TauCetiRoadmap/PadicallyClosedFields/README.md` and their heads conflict; the second to merge must be rebased, and should drop "planned" for the roadmap the first adds.
