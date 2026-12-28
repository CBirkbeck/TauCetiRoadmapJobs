# Review of AutomorphismsOfTheAffinePlane (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `e177323`: the folder is byte-for-byte what the previous review accepted, and this round read the pull request's title and description against the folder's change (12 lines of README §§2.1, 4.2, 4.3 and References) and against this head. They agree: no sentence is contradicted and no change to this folder that a reader must know of is left unstated. No finding, no small correction and no format note. A human still decides on the sources that could not be read legally (Freudenburg, Kambayashi, Makar-Limanov's notes, Serre's books).

## Previous findings

The previous report had no finding (R), no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §4.3, route of the amalgam statement (the pull request's text; no statement changed since `e177323`) | `c(σ) ∈ U₁ ∖ C`, `c(τ) ∈ U₂ ∖ C`; `Γ` preserves `U₁`, `U₂`, `C` | `σ • c(τ) ∈ U₂ ∖ C`, so `c(στ) = c(σ) · σ • c(τ)` is a reduced word of 2 letters: length 2 > 1; for `c(τ) ∈ C` the product stays in `U₁`: length ≤ 1 | holds, as the route says for `L ≤ 1` | none |
| §4.3, length of `U` against `r` of §2.3 | word `a₁ t₁ a₂`, `aᵢ ∈ Aff₂ ∖ B`, `t₁ ∈ J ∖ B` | length of §4.3: 3; `r` of §2.3: 1 | differ, as the sentence says | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `e177323`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | AnabelianGeometryAndNonabelianChabauty §0.1 | yes (`main`, heading "0.1 Continuous cocycles and H¹") | yes | unchanged since the previous review; resolved again at this head |

- Source locators checked against the text: 0 new; no change since `e177323`.
- Library declarations opened at the pin: 2, both present as §4.2's *Needs* line cites them: `TauCeti.GaloisDescent.span_invariants_eq_top` (`TauCeti/RepresentationTheory/GaloisDescent/Span.lean`), `TauCeti.GaloisDescent.liftBaseChange_invariants_bijective` (`TauCeti/RepresentationTheory/GaloisDescent/Discrete.lean`).
- Record: against the merge base the folder changes by 12 README lines (9 insertions, 3 deletions); no heading, layer, item or Lean declaration is removed, added or restated; `metadata.toml` has `core = true`.
- Fingerprint changes: §§2.1, 4.2 and 4.3 are recorded as editorial and read so (a reworded remark, one added *Needs* entry, a definition of length inside a route; no hypothesis or conclusion changes).
- Dependency check: `depcheck: 163 roadmaps, 1116 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed; no change outside the pull request's own folders and its record file.
- Elaboration of `Suggested.lean`: 9 warnings, all `declaration uses sorry`; no error.
- The pull request's text, checked against this head: the title (corrections to roadmaps on `main`, so a revision); the table row for this roadmap (0 blocking; small corrections only, which is what the 12 lines are); "in 22 files" (22 files under the roadmap folders change, plus the record); "Six Lean files change" (six, none in this folder, whose Lean file is untouched); "No section id and no `*Needs:*` id is renumbered" (true here: 0 headings removed or added); "Outside the roadmap folders, this pull request adds only" the record file (true). No section, headline, declaration or supplier roadmap of this folder is removed or added, so nothing a reader must know of is unstated.

Overlap check: read LocallyNilpotentDerivationsAndExponentialMaps, the only roadmap of the three closest-roadmap lists; exponential maps on the plane (§5.3) and cancellation (§5.5) are its and are cited here, the automorphism group, the amalgam and forms of the plane are this roadmap's; nothing shared.

Source independence: changed passages only: no passage changed since `e177323`, 0 passages compared with 0 sources; largest share Freudenburg 2017, about 8 of 29 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 2–4 are the structure theorem of Jung (1942) and van der Kulk (1953) and Kambayashi's theorem (1975), which Dutta, Gupta and Lahiri (2020) state as Theorem 2.8 and extend to `𝔸²`-forms over one-dimensional Noetherian domains; README and dgl2020.

Scope: mainstream mathematics — the change adds no section or target; the one source it adds, Serre's *Cohomologie galoisienne* (Springer, Lecture Notes in Mathematics 5, 1994, by its DOI record), restores a citation a review asked for. Kambayashi, J. Algebra 35 (1975), and Dutta–Gupta–Lahiri, Nagoya Math. J. 239 (2020), verified earlier from their DOI records.

## Filed text

Filed text: none found.

## Not verifiable

- Serre, *Cohomologie galoisienne*, Chapter III, §1 (§4.4): paywalled, cited by locator without the text.
- Kambayashi 1975 (§2 Theorem 1; §4 Lemma 2 and Theorem 3), the source of §§4.2–4.4: paywalled, cited by locator without the text.
- Makar-Limanov's lecture notes, §3 and Lemma 9 (§2.1), Freudenburg 2017 (Theorems 4.5 and 5.2) and Serre, *Corps locaux*, Chapter X (§4.2): no legal copy read.
- The description's count of five small points for this roadmap: the earlier reading that produced it is not among the files of this review; the folder's change consists of four small corrections, consistent with it.

## Source issues

- none

## For the human reviewers

- Not tested: Freudenburg 2017, the source with the largest share of the locators, and Kambayashi 1975, Makar-Limanov's notes and Serre's *Cohomologie galoisienne*, cited in §§2.1, 4.3 and 4.4, could not be read; their wording was not compared.
