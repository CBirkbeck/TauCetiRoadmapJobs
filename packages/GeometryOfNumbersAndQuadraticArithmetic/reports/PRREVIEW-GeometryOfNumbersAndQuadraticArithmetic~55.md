# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff00df2`, and this round read the pull request's title and description against the head. For this folder they are right: its whole change against the merge base is 12 README lines that narrow citations of EnhancedDerivedSheaves E5:spectra-comparison to its sections .1 and .2, which the description's **Citations** paragraph and its entry "EnhancedDerivedSheaves: E5:spectra-comparison → 2" cover. The build, the dependency check and the section check are clean, and the narrowed citations resolve at this head. There are no findings and no small corrections; one format note remains, not blocking, and one licence fact is left for the human reviewers.

## N01 — The *Needs:* line of **Spectra and stable equivalences** in §6.1a (line 1923) still cites the whole layer E5:spectra-comparison

Its paragraph names only E5:spectra-comparison.1's Eilenberg–Mac Lane objects, so the line could read "E5:spectra-comparison.1". The *Needs:* of **C₂ actions** (line 1934) names one object of each section and would be clearer as ".2 / `symmetricSpectra_equiv_spectra` and .1 / `eilenbergMacLane`", though the layer citation reaches both.

## Previous findings

- The previous review (of this pull request at `ff00df2`) had no finding (no R item) and no small correction.
- Its N01 (two *Needs:* lines citing the whole layer): not changed; lines 1923 and 1934 read "and E5:spectra-comparison; pointed-space suspension …" and "and E5:spectra-comparison / `symmetricSpectra_equiv_spectra`, `eilenbergMacLane`"; N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| EnhancedDerivedSheaves E5:spectra-comparison.1, `Mod_{HR}(Sp) ≃ D(R)`, cited by the pull request's lines for §6.8a (`eilenbergMacLane`, `moduleSpectra_equiv_derived`) | R = ℤ, M = N = ℤ/p; R = ℤ, M = ℤ | resolution `ℤ →p ℤ` tensored with ℤ/p is `ℤ/p →0 ℤ/p`: H₀ = H₁ = ℤ/p, so π₀ = π₁ = ℤ/p; `π_n Hℤ` = ℤ for n = 0, else 0 | agrees with the supplier's Checks in .1 and .2 and with "unit `eilenbergMacLane R`" in §6.8a | none |
| §6.1a derived two-adic completion, citation E5:spectra-comparison.2 / `symmetricSpectra_towerComparison` | Hℤ; H(ℤ/3) | lim ℤ/2^a = ℤ₂, lim¹ = 0; 2^a invertible on ℤ/3, every cofibre 0, completion 0 | .2 states the tower comparison with projections and transitions, as the line uses | none |

The diff since `ff00df2` changes no statement; the rows of the earlier reviews for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1.6 (statement and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.2 / `symmetricSpectra_equiv_spectra` | yes, heading at README line 1947 | yes | supplier folder unchanged in these sections since `ff00df2` |
| §6.1a two-adic completion (text and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.2 / `symmetricSpectra_towerComparison` | yes, line 1963 | yes | |
| §6.1a Spectra paragraph (text) | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes, heading at line 1931 | yes: `eilenbergMacLane`, `eilenbergMacLane_homotopy` | |
| §6.8a perfect derived enhancement (text and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.1 / `eilenbergMacLane`, `moduleSpectra_equiv_derived` | yes, line 1933–1935 | yes, with `moduleSpectra_equiv_derived_unit` | |

- Lines changed in the folder since `ff00df2`: 0. Against the merge base `b25317f`: 24 (12 insertions, 12 deletions), README only; 0 headings, layers, items or declarations added, changed or removed.
- Source locators checked against the text: 0 this round; no seeded sample target has a statement or locator in changed or affected text.
- Library declarations opened at the pin: 0 new; no changed line names one.
- Cross-roadmap citations resolved at this head: 4 distinct (E5:spectra-comparison.1 and .2 with the six object names the pull request's lines attach to them, all found in those two sections).
- Elaboration: `lake env lean` on `Suggested.lean`: `sorry` warnings only, no error, no other diagnostic.
- Automatic checks: all passed. Dependency check: `depcheck: 166 roadmaps, 1126 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Changes outside the pull request's own folders: none besides its fingerprint-change record.
- The pull request's text against the head, for this folder: the title holds; "In the other changed READMEs only citations change" holds (the 12 lines change an id each and nothing else); "EnhancedDerivedSheaves: E5:spectra-comparison → 2" matches the supplier's two headings; "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" matches the diff against the merge base (91, 15, one file under `goals/fingerprint-changes/`); the shared-folders block names #3027 and #2772 for this folder and states the rule for which rebases. This folder merges into `main` without conflict. `metadata.toml` has `core = true`.

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory, HermitianFormsAndLattices as listed closest; the change adds no object, so nothing new is shared. No id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.

Filed text: none found.

Source independence: changed passages only; nothing in the folder changed since `ff00df2`, and the pull request's 12 lines alter ids only, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the contents were not compared.

Research link: Layer 4 states Margulis's theorem on the Oppenheim conjecture via Ratner-type rigidity (Dani–Margulis 1993; Margulis–Tomanov 1994) and Duke's equidistribution (Duke 1988); Layer 6 is Schlichting's hermitian K-theory of exact categories (Schlichting 2010), used by Berrick–Karoubi–Schlichting–Østvær 2015. Rests on the README's Summary and References.

Scope: mainstream mathematics — number theory and K-theory; the change adds no section, target or source. Venues read in cached texts: Gan–Hanke–Yu, Duke Math. J. 107 (2001), its own first page; Ratner, Duke Math. J. 63 (1991), and Schlichting, J. K-Theory 5 (2010), from bibliographies. Duke, Invent. Math. 92 (1988), as the README gives it. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the report of them could not be made at this head, because the head does not merge into `main` without conflict (the conflicts lie in the PadicHodgeTheory, PeriodsAndSpecialValues and SchemeAndStackFoundations READMEs, not in this folder), so the kinds the pull request's record under `goals/fingerprint-changes/` gives for this folder, and the description's counts of fingerprints (2469 sections, 2421 editorial, 48 strengthened), were not checked.
- The fifteen seeded sample targets have no statement or locator in changed or affected text and were not read again this round.
- The description's entries for the other folders were not checked here; each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- Licence: README line 1888 (untouched by this change) links Schlichting's *Negative K-theory of derived categories* to a copy on another mathematician's university page, not the author's or the publisher's.
