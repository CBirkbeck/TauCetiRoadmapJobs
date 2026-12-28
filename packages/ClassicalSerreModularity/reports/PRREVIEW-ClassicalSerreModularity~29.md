# Review of ClassicalSerreModularity (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `ff00df2`, whose main task was to read the pull request's title and description against this head. Accepted: no finding, no small correction and no format note. The description's entry for this folder and every count in it that could be recomputed agree with the head. One licence question is left for the human reviewers, as before.

## Previous findings

- The previous report (of `ff00df2`) had no finding (no R01), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Bound before Lemma 2.2 of [SW01] in the route of `I.1/residually-irreducible-ordinary-lifting` (line 338), which the description's entry names: minus-part `ℤ_p`-rank ≤ `[F:ℚ]/2` | `F = ℚ`, `F′` imaginary quadratic; `F = ℚ`, `F′` real quadratic; `F` of degree `d`, `F′` CM | minus rank = `r₂(F′) + δ_{F′} − δ_F`: `1 + 0 − 0 = 1 > 1/2`; `0 + 0 − 0 = 0 ≤ 1/2`; `≥ d > d/2` | the bound holds in the real case and fails for CM `F′`, as the sentence says; the stated control `1 > 1/2` is right |
| Description: “R27.1 → 4, R33.1 → 3” | headings at the head against the merge base `b25317f` | R27.1.1–R27.1.4 (lines 523, 553, 562, 582); R33.1.1–R33.1.3 (lines 607, 619, 631); 7 added, 0 removed; layers R27.1 and R33.1 keep id and title | agrees |
| Description: Lemma 2.2 of Skinner–Wiles (2001) “now rests on the bound stated just before it” | the one reworded sentence of the folder's change | base: “whose printed proof bounds, through Waldschmidt's theorem, …”; head: “which rests on the bound, stated just before it through Waldschmidt's theorem, …” | agrees |
| Description: “2469 sections in 86 roadmaps … 2421 editorial and 48 strengthened” | the record file `goals/fingerprint-changes/section-remaining-layers.toml`, counted | 48 section entries, all strengthened; 85 roadmap entries, all editorial, their `sections` summing to 2421; 2421 + 48 = 2469; 86 distinct roadmaps | agrees |
| Description: “changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file” | the change against the merge base | 91 `README.md`, 15 `Suggested.lean`, 1 record file; 107 files | agrees |

The rows of the previous reviews for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (none changed) | — | — | — | the folder has no changed section since `ff00df2`; the citations of the previous report's table stand |

- Change since `ff00df2`: 0 lines in the folder. Against the merge base `b25317f` the pull request's own change is 18 insertions and 4 deletions in `README.md`: seven section headings with their *Needs:* paragraphs, three citations narrowed from R27.1 to §R27.1.3 (lines 31, 254, 673) and the sentence on Lemma 2.2.
- Text outside the folder changed since `ff00df2` that cites this roadmap: one *Needs:* line of SerreModularityByCompatibleSystems, citing §I.1, §I.3, §R33.1.2 and §R33.1.3; all four headings exist at this head with the cited target labels. SerreModularityByCompatibleSystems §S2 cites §R27.1.1, which exists.
- The ids R27.1.1 and R27.1.2 named the two numbered conditions of the good-dihedral definition at the merge base and now name sections; the definition and both conditions stand in §R27.1.1, and the description says that 37 of the 48 strengthened entries are of this kind.
- Dependency check: `depcheck: 179 roadmaps, 1087 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all pass on this head; the one note, on the bare `import Mathlib`, is about form and no remark. The citation resolver's lead on AlgebraicModularFormsAndSerreWeights R15.3 (line 484) is not a defect, as in the previous review.
- Elaboration: `Suggested.lean` gives two `sorry` warnings (lines 81 and 120) and nothing else; 9 declarations, untouched.
- Changes outside roadmap folders: one, the pull request's own record file `goals/fingerprint-changes/section-remaining-layers.toml`; every other changed file is a `README.md` or a `Suggested.lean` of the pull request's roadmap folders.

Overlap check: read SerreModularityByCompatibleSystems, GL2ModularityLifting and PotentialModularityAndCompatibleSystems; nothing shared.

Filed text: none found.

Source independence: changed passages only; no passage changed since `ff00df2`, so none was compared. Largest share of the README's locators: [KW-II]. No layer added, removed or reordered, so the contents were not compared.

Research link: R27.1 states Khare–Wintenberger's good-dihedral primes and Lemmas 6.1–6.3 and 8.2 (2009), used in their proof of Serre's conjecture and by Dieulefait–Pacetti (2022); R33.1 supplies the twist-two vanishing used by Pan (2022) and the unitary-tower input of Tung. Rests on the README's summary and the sources read.

Scope: mainstream mathematics — number theory; the pull request adds no target here, only section headings. Headlines: Khare–Wintenberger, Invent. Math. 178 (2009) and Ann. of Math. 169 (2009); Skinner–Wiles, Publ. Math. IHÉS 89 (1999); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008). Venues read on the DOI record, the journal's page, Numdam and the article. No cited author is the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into), so the kinds the pull request's record file gives for this roadmap's units were not checked.
- [Ri], proof of Proposition 2.2 (cited in §R27.1.4): no copy on a host in a configured licence class.
- The description's count of thirty-nine divided layers, its list of twelve layers not divided, and its entries for the other folders were not checked: they concern the other folders.
- The downstream-use check is not run in an incremental re-review.

## Source issues

- none

## For the human reviewers

- Licence: the README links [KW-I] to a preprint on a co-author's UCLA web page and [Ri] to the publisher's site `msp.org` (References). The sources service gives `msp.org` no licence class, so [Ri] was not read.
