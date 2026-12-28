# Review of DiamondsAndVStacksPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `ff00df2`, with no finding; the folder is unchanged and this round read the pull request's title and description against the head. There is one small correction, to the description: #7690, which it lists as an open pull request adding a different SchemeAndStackFoundations §0.32, merged on 2026-12-28, so the renumbering the description promises "of the one that merges later" now falls to this pull request, and with it this roadmap's citations of §§0.32–0.34. There are no format notes; the two notes for a human on the References are unchanged.

## C01 — The description lists #7690 among the open pull requests that add a SchemeAndStackFoundations §0.32, but #7690 has merged, so `main` now has a §0.32 that is not the one this roadmap cites

A reader of the description takes the clash of ids as undecided ("Of this pull request and any one of them, the one that merges later renumbers its own sections and their citations"). For #7690 it is decided: it merged on 2026-12-28 (merge commit `b91c5b6`), and `TauCetiRoadmap/SchemeAndStackFoundations/README.md` on `main` now has "0.32 Flat monomorphisms induce isomorphisms of local rings" after §0.31. At this head the same id is "0.32 G-rings under strict henselization", with §0.33 (universal injectivity tested at closed points) and §0.34 (weak normality) after it; GitHub reports the head as conflicting with `main`. Within this head every citation resolves to the section meant, so nothing in the folder is wrong as it stands; once the branch takes `main`, the three additions move to the next free ids (§§0.33–0.35 as `main` is now) and this roadmap's citations must follow: the *Needs:* lines of D10.10 (line 1172), D10.11 (lines 1194 and 1202) and D11.18 (lines 1706 and 1714), the Dependencies of Layer D10 (line 1242), Scope and ownership (line 1758) and the SchemeAndStackFoundations contract (lines 1804–1810).

The text that would be right: in the paragraph on DiamondsAndVStacksPartII, drop #7690 from the open pull requests ("#7685 §§0.32–0.34, #7710 §§0.32–0.33, and #8268 and #9165 §0.32") and say that #7690, now on `main`, has taken §0.32, so that this pull request's sections on G-rings under strict henselization, universal injectivity at closed points and weak normality carry the ids they take after `main`'s §0.32, with the citations in DiamondsAndVStacksPartII renumbered to match.

## Previous findings

The previous report, of `ff00df2`, had no finding (no R0n), no small correction and no format note.

## Verified sound

**Adversarial pass** (statement | instances | values on each side | result | change). The diff changes no statement; the rows are for statements the description's paragraph on this roadmap cites.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| D7.12 example (line 273): `T ↦ T + p` on the Gauss completion of `ℂ_p(T)` | C = ℂ_p, α = T, ε = p | Gauss norm: `|T − c| = max(1, |c|) ≥ 1`, so d = 1; `|p| = 1/p < 1 = d`; `|T + p − c| = max(1, |p − c|) = max(1, |c|)` | isometric shift, as stated | none |
| D7.12 non-example (line 273): C = ℚ_p, L = ℚ_p(√p) | α = √p, ε = p | `|c| ∈ p^ℤ`, `|√p| = p^(−1/2)`, so d = p^(−1/2) and `|p| < d`: ε admissible; but `(√p + p)² = p + 2p√p + p² ≠ p`, and `T² − p` is Eisenstein | shift is no automorphism; algebraic closedness is what fails | none |
| D7.12 statement, degenerate case | X = X', f = id | K(x') → K(x) is the identity, K(x)⁺ = K(x')⁺ | true | none |
| SchemeAndStackFoundations §0.32 at this head, as D10.10 uses it | R = k a field; R = ℤ_p | k^sep a field, a G-ring; ℤ_p^sh has completion W(𝔽̄_p), generic fibre a characteristic-0 field extension, closed fibre 𝔽̄_p: regular | consistent with D10.10's use (normality passes to the completion) | none |
| Description's counts | record file; diff against the merge base `b25317f` | 48 section entries, all strengthened; 85 roadmap entries, editorial, 2421 sections; 2421 + 48 = 2469; 86 roadmaps; 91 READMEs and 15 `Suggested.lean` changed, plus the record | as the description says | none |
| Description: "the first's seven gaps" | README at `b25317f` and at the head | 7 distinct `gap:` slugs at the merge base; 0 at the head; the record marks D7.3 strengthened and the roadmap's other 94 sections editorial | as the description says | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

**Supplier citations the remark touches** (no section changed since `ff00df2`).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D10.10 | SchemeAndStackFoundations §0.32 | yes, at this head ("0.32 G-rings under strict henselization") | yes: R^sh of a noetherian local G-ring is a G-ring, so normality passes to (R^sh)^∧ | `main` now has another §0.32 (C01) |
| D10.11 | SchemeAndStackFoundations §0.34 | yes, at this head ("0.34 Weakly normal and absolutely weakly normal rings") | yes | shifts with §0.32 (C01) |
| D11.18 | SchemeAndStackFoundations §§0.33, 0.34 | yes, at this head | yes: universal injectivity tested at closed points; weak normality | shifts with §0.32 (C01) |
| D10.7 | AdicSpacesPartII R0.23 *pseudoaffinoid-jacobson* | yes, at this head | yes | #9165 adds another R0.23; the description says so |
| D9.7, D11.4 | AdicSpacesPartIII R2.15; AdicSpacesPartIV R4.10 | yes, at this head; AdicSpacesPartIV is on `main` | yes | unchanged |

- Source locators checked against the text: none; the folder has no changed passage, and the targets of the seeded sample were not reopened.
- Library declarations opened at the pin: none; `Suggested.lean` is unchanged and its two elaborated signatures are as at `ff00df2`.
- Cross-roadmap citations resolved: the 5 rows above, at this head; the id clash of §0.32 was read on `main` and in the diff of #7690; the sections #7685, #7710, #8268 and #9165 add under §§0.32–0.34 and R0.23 are as the description names them.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form and is not raised. Dependency check output: `depcheck: 165 roadmaps, 1042 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean`; the only message is the `sorry` warning of the theorem at line 74.
- Pull request text: the title and the description's prose were read against the head. The paragraph on this roadmap agrees with the head (seven gaps closed; §§0.32–0.34, R0.23, R2.15, D7.12; D7.3 strengthened; R4.10 in D9.7; R0.23 used in D10.7) except for C01. The headings the change adds (D7.12 and the contract `From TauCetiRoadmap.AdicSpacesPartIV`) are both named; no heading, layer or Lean declaration is removed.
- Two adders of one id: SchemeAndStackFoundations §§0.32–0.34 and AdicSpacesPartII R0.23 are added by this pull request and by others (#7685, #7710, #8268, #9165); the second to merge renumbers its addition and its citations.

Filed text: none found.

Overlap check: read DiamondSixOperations, DiamondsAndVStacks, GeometricSatakeAndFusionPartII; nothing shared. #6810 also changes this folder and merges cleanly with this head.

Source independence: changed passages only: 0 passages compared (the folder has no changed passage); largest share GLE, 52 of 75 locator paragraphs; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers D10–D11 state the integral-model and specialization theorems of Gleason (GLE, 2020) and Anschütz–Gleason–Lourenço–Richarz (AGLR, 2022), used by Kisin–Pappas–Zhou (KPZ, 2024) for local models and by Gleason–Lim–Xu (GLX, 2022) for connected components of affine Deligne–Lusztig varieties; rests on the README Summary and AGLR §2.2.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Scholze–Weinstein, Annals of Mathematics Studies 207, Princeton University Press 2020; Gleason, Mathematische Annalen 391 (2024); Anschütz–Gleason–Lourenço–Richarz, Annals of Mathematics 204 (2026); venues verified in Crossref's records; no cited author is the pull request's author; D7.12 specialises SW20 §10.2.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made, since the head conflicts with the branch it merges into; the record's entries for this roadmap (D7.3 strengthened, the rest editorial) were read but not checked against a merge.

## Source issues

- none

## For the human reviewers

- Licence: LOU17 (arXiv:1711.06903) and BHA17 (lecture notes on the author's page) are cited from open copies with no journal reference recorded (`TauCetiRoadmap/DiamondsAndVStacksPartII/README.md`, References). This pull request does not change them.
- GLE and AGLR are cited in the References as arXiv preprints only; Crossref records them as Mathematische Annalen 391 (2024) and Annals of Mathematics 204 (2026). Whether the entries should carry the journal references is yours to decide.
