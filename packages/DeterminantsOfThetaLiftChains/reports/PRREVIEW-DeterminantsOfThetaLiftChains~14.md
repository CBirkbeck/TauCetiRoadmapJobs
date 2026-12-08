# Review of DeterminantsOfThetaLiftChains (pull request #3533 at 73cfb5f)
Folder: `TauCetiRoadmap/ShortGRH/DeterminantsOfThetaLiftChains/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines added since `2580282`, and of the pull request's title and description against this head. Accepted, with no findings. The added lines are one paragraph of the supplier contracts, naming the sections taken from SiegelWeilAndRallisFormulasOnUnitaryGroups and IntegralRepresentationsOfGeneralLinearGroups; all ten sections exist under those numbers with the subjects given, each is used on a *Needs:* line here, and the description's sentence on the contracts is now true of the head. No small correction; one format note, carried from the previous review and not blocking. One fact about the main source is left for the human reviewers.

## N01 — The target "Prove the presentation by bases" in the Conventions sits outside every layer

The sentence (Determinants, lines 142–144) is a statement to prove with no *Needs:* line and no layer, so a reader of the layers does not meet it. It would fit as a Check of the convention or as a clause of 4.4, where `Z` and `Z_j` are used.

## Previous findings

The previous report had no findings; its remarks were one small correction and one format note.

- C01 — repaired: "SiegelWeilAndRallisFormulasOnUnitaryGroups §2.7 (…), §§4.4, 4.5 (…), §§5.1, 5.3 (…), §§6.8, 6.9 (…); IntegralRepresentationsOfGeneralLinearGroups §2.4 (…), §3.1 (…), §3.4 (…)" now stands in "From other roadmaps of the family" (lines 1840–1847).
- N01 — not repaired: "Prove the presentation by bases: for every basis `y` of the source, …" still stands in the Conventions (N01 above).

## Verified sound

| Statement | Instances tried | Roadmap side | Supplier side | Result |
|---|---|---|---|---|
| Contract for IntegralRepresentationsOfGeneralLinearGroups §3.4 (integral branching, equivariant in characteristic `0`), as used in the *Needs:* of 5.10 | `n = 1`, `n⁺ = 2`: `κ(1) = 3 = γ(1) + κ′(1) = 2 + 1`, any `e`; general `N` by summing columns | 5.10: power of `s` is `e` plus columns losing a box, `= e + 2`; bound `(L^L)³` | §3.4 (a): `s^{λ_γ+e} = s^{e+2}`; (d): `3 ≥ 0 + 1 ≥ 0`, `3 − 0 − 1 = 2 = γ(1)`, `0 + 1 − 0 = 1 = κ′(1)`; (b): `(L^{3L})²` for the squared norm | agrees: degrees `3 + 2e = (1 + e) + (2 + e)`; `(L^L)³ = L^{3L}` |
| Contract for SiegelWeilAndRallisFormulasOnUnitaryGroups §§4.4, 4.5 ("target rank more than twice the source rank, and injectivity"), as used in 2.2 and 4.2 | ranks `(n, m) = (1, 3)`, `(1, 2)`, `(0, 1)` | 2.2 and 4.2: range `rank V > 2 rank W`: `3 > 2` in, `2 > 2` out, `1 > 0` in | §4.5: `2n < m`: `2 < 3` in, `2 < 2` out, `0 < 1` in; (c) gives injectivity on forms fixed by `J` | agrees on all three; the boundary `m = 2n` is excluded on both sides |
| The added paragraph (10 sections of 2 roadmaps), against the cited READMEs and the *Needs:* lines here | each section opened at this head; each searched in this README | cited in 3.5 (§2.7), 2.2 and 4.2 (§§4.4, 4.5), 3.4 (§§5.1, 5.3), 3.6 (§§6.8, 6.9), 3.10 (§2.4), 5.10 (§§3.1, 3.4) | headings and statements carry the glosses: §2.7 constancy; §5.3 unimodular indices; §6.8 constant term along the new line; §2.4 (e) polarisation; §3.1 (c) pairing | agrees, 10 of 10 |

The rows of the previous review, of `2580282`, stand for every untouched statement.

- Change since `2580282`: 9 inserted lines in `README.md`, all inside `## Exact supplier contracts`; no statement, layer, heading or Lean declaration changed. Against the merge base: one heading added (`### From Mathlib`), none removed, 6 layers kept.
- Cross-roadmap citations resolved at this head (10): SiegelWeilAndRallisFormulasOnUnitaryGroups §§2.7, 4.4, 4.5, 5.1, 5.3, 6.8, 6.9; IntegralRepresentationsOfGeneralLinearGroups §§2.4, 3.1, 3.4. Both roadmaps are on main and are revised by this pull request; the ten headings keep their numbers.
- Library declarations opened: none (the change names none).
- Source locators checked: none fall in the changed passage (it cites no source); the seeded sample's sections are untouched and stand as in the previous reviews.
- The title and description against this head: the title names the family and holds for this folder; the paragraph on this roadmap was read sentence by sentence (route of 3.12 from 3.9; `κ` a limit that may be `0`; four conditions on eight characters, lines 942 and 1016; `LinearMap.normDet u ^ 2`, lines 139–142; remarks of 3.6, 3.9, 3.10, 5.5), and its last sentence, that the contracts name Mathlib and five roadmaps of the family, is now true (lines 1814–1847, 1855). The folder's change against main (one heading added, no section, layer or Lean declaration removed, no new supplier roadmap) is not misstated. No sentence is contradicted.
- Changes outside the folder: none outside the pull request's own ShortGRH folders. The family index changed since `2580282`; its sentences on this roadmap (no comparison layer; Theorem C in §6.3; the entry of the list) hold at this head.
- Automatic checks: all passed. Dependency check: `depcheck: 46 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, no output. The file declares nothing (every headline is named in the docstring as not statable), so there is no signature to compare and no one-tactic probe to run.

Overlap check: read SiegelWeilAndRallisFormulasOnUnitaryGroups and IntegralRepresentationsOfGeneralLinearGroups (this pull request; the sections cited), with NormsOfThetaLiftsAndExchangeIdentities, ThetaLiftChainsAndTheSeesawIdentity, WeilRepresentationsOnBanachSpacesOfData and ThetaLiftsForDefiniteUnitaryGroups as read in the previous review; the change adds contracts only, nothing shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 1 passage compared (the added paragraph of the contracts) with 2 texts (the headings and statements of the ten cited sections of the two READMEs); nothing shared beyond section titles, which a contract names. Largest share: ShortProof, 54 of about 75 source citations. The arrangement was not compared: the change adds, removes or reorders no layer.

Research link: Theorem C is the lower bound in the route of [ShortProof] (grh-lean, proof credited to Alpöge, 2026) to the Riemann hypothesis for Dirichlet L-functions; Layers 2 and 3 build on the Rallis inner product formula (Rallis 1984), the regularised Siegel–Weil formula (Kudla and Rallis 1994; Ichino 2004; Gan, Qiu and Takeda 2014) and Kudla's seesaw (1984). Rests on the README's Summary and References.

## Not verifiable

- The [ShortProof] declarations `New.Space.height_sum_le` and `New.Rows.inf_le_firstMinimum_sum`, named in the *Needs* of 3.12: the text of [ShortProof] held here is its repository README only (untouched since the previous reviews).
- Kudla (1984), Kudla and Rallis (1994) and Ichino (2004), named in the origin of 3.12 without locators: not among the texts held (untouched).
- The description beyond the point where the quoted copy is cut was not read.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof] (README References), an unpublished 2026 formal Lean proof (grh-lean, commit 72fead1), with 54 of about 75 source citations; the proof route of 3.12 is the roadmap's own derivation, with no refereed source.
- The recorded decisions of 2026-12-07 (classes for cocycles, the Hecke algebra, profinite rings, quotient measures, Weyl modules, the formal group, Fitting ideals) name nothing this folder states; none was needed here, and the head changes nothing of theirs in this folder.
