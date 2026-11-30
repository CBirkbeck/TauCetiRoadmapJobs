# Review of AlmostPeriodicityAndBohrSets (pull request #3191 at 5b8ff51)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the previous review of this head, and this round read the pull request's title and description against it: every sentence that can be checked against the head agrees with it (the numerical claims for Bogolyubov and Bogolyubov–Ruzsa, the class of groups for Freiman–Ruzsa, the boundaries, the suppliers, the pins, the provenance). There are no small corrections and no format notes. Two points remain for the human reviewers (reused Lean shapes, and the books of Layers 8–10 that could not be read).

## Previous findings

The previous review, of this same head, had no finding (R), no small correction and no format note; its one earlier small correction (step 1 of the proof of 5.5) was recorded there as repaired and the passage is unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: Bogolyubov on compact groups, "radius-`1/2` Bohr set of total dimension `≤ 4α⁻²`" against 4.4 and `bogolyubov` | Parseval count; `G = S₃`, `A = A₃`, `α = 1/2`; `A = G` | Parseval `Σ d‖M‖²_HS = α`, on `Spec` `‖M‖² ≥ α³/4`, so `Σ d ≤ 4/α²`. `S₃`: `Spec` = trivial and sign, dimension `2 ≤ 16`; measure `1/2 ≥ 5⁻⁴` | description, README and Lean agree | none |
| Description: Bogolyubov–Ruzsa, "rank `O(L⁴)`, radius `e^{−O(L)}`, `L = log(e/α)`" against 5.5 and `bogolyubov_ruzsa` | the Lean bounds; `α = 1`, `A = G` | Lean: rank `≤ C·log(e/α)⁴`, finite widths `≥ exp(−C·log(e/α))`, measure `≥ exp(−C·log(e/α)⁵)`. `α = 1`: `L = 1`, rank `≤ C`, `2A − 2A = G` | agree | none |
| Description: Freiman–Ruzsa "in torsion-free groups and vector spaces over `𝔽_p`; arbitrary abelian groups out of scope" | README summary, Layer 7 row, Scope and ownership | README: covering by `e^{O(L⁵)}` translates, rank `O(L⁴)`, `L = log 2K` resp. `log 2pK`; other abelian groups listed as outside | agree | none |
| Description: suppliers and boundaries | each named roadmap against Scope and ownership and the supplier contracts | CompactGroups, AmenableGroups (Layers 1, 2), BanachSpaceTheory B2/B5, SuccessiveMinima, CompactGroupsPartII §5.1 are suppliers; the six non-restated owners are each listed with the section the description gives | agree | none |

The rows for the untouched statements stand as in the previous review, of `5b8ff51`.

- Source locators checked against the text: none reopened; the folder did not change and the seeded sample falls in no changed passage.
- Library declarations opened at the pins: none new; the pins in the lake manifest are Mathlib `1b1ccf4b` and Tau Ceti `2fd255d`, as the description and the supplier contracts say.
- Cross-roadmap citations resolved again this round: CompactGroupsPartII §5.1 at its open head (heading "5.1 compact abelian Fourier theory", with `exists_irrepClass_characterEquiv` and `exists_characterBasis`); FourierAnalyticAdditiveCombinatorics at its open head still leaves Bohr sets as objects, their size, their progressions and Chang's lemma to others; AmenableGroups Layers 1 and 2 on main, and the open revision of AmenableGroups keeps both ids and cites §10.1 here as owner of the Ryll-Nardzewski theorem.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 20 `sorry` warnings, nothing else. The file is unchanged, so the signature comparison and the one-tactic probe of the earlier reviews stand.
- Pull request text: title and description read sentence by sentence against the head and the folder's change (a new roadmap, 73 headings and 34 declarations added, none removed); no sentence contradicted and no change left unstated. The description says it adds a roadmap, names the open supplier and states the restriction of Layer 7.

Overlap check: read FourierAnalyticAdditiveCombinatorics, CompactGroupsPartII, AmenableGroups (main and its open revision), CompactGroups, BanachSpaceTheory, and the listing for GowersInverseTheorem and GowersUniformityNorms; compact abelian characters, coefficient and Parseval: owner CompactGroupsPartII §5.1, cited here; Bogolyubov in finite abelian groups: owner FourierAnalyticAdditiveCombinatorics Layer 4; the Ryll-Nardzewski fixed-point theorem: owner this roadmap §10.1, cited by the open revision of AmenableGroups; nothing else shared. The overlap listing reports no dropped id, no other pull request changing this roadmap and no second copy.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round; largest share Sanders2012, 10 of about 25 locators, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again (independent in the earlier review). The books cited for Layers 8–10 could not be read.

Research link: Layers 2 and 5–7 are the Croot–Sisask lemma (Croot–Sisask 2010) and the Bogolyubov–Ruzsa and Freiman–Ruzsa bounds of Sanders 2012 and 2013, with Ruzsa's and Green–Ruzsa's modelling; Layer 11 is Følner 1954 and Beiglböck–Bergelson–Fish 2010 per the README's References. Rests on the README and on the five texts read in the earlier rounds.

## Not verifiable

- de Leeuw–Glicksberg 1961 (10.5): no legal copy found in the earlier rounds; not sought again, nothing changed.
- Ruzsa 2009, Theorem 3.5 (7.3): book chapter not held; read only as quoted in Sanders 2012, Lemma 11.2, as the README and the description both say.
- The other texts listed in the earlier reviews (Namioka–Asplund, Følner, Beiglböck–Bergelson–Fish, Grothendieck, Eberlein, Ellis, Namioka, Chang, Bourgain, the books of Layers 8–10, LeanAPAP, openai/math): not sought again.
- The description's statements about its own preparation (the topic check script passing, the earlier review pass and its thirty findings, the cross-check of overlaps) describe work not visible in the folder and were not checked.

## Source issues

- none

## For the human reviewers

- **Licence.** `BohrSet` in `Suggested.lean` is said to follow LeanAPAP's `BohrSet`, and the description's Provenance paragraph names openai/math at `adc7f124`; both are stated to be Apache-2.0. Neither repository was opened.
- **Not tested.** Layers 8–10 cite three books (Burckel; Berglund–Junghenn–Milnes; Ruppert) that could not be read; wording and arrangement were not compared with them.
