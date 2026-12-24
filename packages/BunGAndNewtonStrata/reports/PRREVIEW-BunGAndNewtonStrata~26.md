# Review of BunGAndNewtonStrata (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of 55 changed lines since `7bbc75a`: all 55 lie in `PROGRESS.md`, `STATUS.md` and `metadata.toml` and come from a merge of `main`; `README.md` and `Suggested.lean` are unchanged, and the pull request's own change to the folder is still the 8 README lines the previous review read (citations of VectorBundlesAndIsocrystals §§4.2 and 6.1, the contract line for its Layers 5 and 6, the Kot97 reference). Those citations resolve at this head, the description states every one of the changes, and the automatic checks and the elaboration pass. Accepted, with no finding, no small correction and one format note carried from the previous review, not blocking; nothing is left for a human to decide.

## N01 — Untouched text: the *Needs:* lines of §§1.46 and 1.47 of `README.md` leave out sections that their Checks cite

- §1.46: its Checks cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14; none is in its *Needs:* line (line 1045).
- §1.47: its first Check cites §1.42, which is not in its *Needs:* line (line 1064).

List them, or mark them "(Checks only)". This pull request touches neither section; the point is for a separate pull request.

## Previous findings

The previous review, of `7bbc75a`, had no finding and no small correction.

- N01 (*Needs:* lines of §§1.46 and 1.47) — not repaired: lines 1045 and 1064 are as before; untouched text. Raised again as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §1.20's citation of VectorBundlesAndIsocrystals §4.2, “Stable-bundle division endomorphism comparison” | isocrystal slopes `λ = 2/5`, `1/3`, `1/2`, `0` | supplier: `End(O(d/h)) = D_{d/h}`, invariant `d/h` mod ℤ, dimension `h²`; bundle slope `−λ` gives 3/5 (25), 2/3 (9), 1/2 (4), 0 (1); §1.20's Remark: 2/3 for `λ = 1/3` | agrees; `1/2` cannot tell the signs apart, `1/3` and `2/5` do |
| Contract line: VectorBundlesAndIsocrystals Layer 5, “Slope-dependent cohomology vanishing” (`H⁰ = 0` for negative slopes, local vanishing of `H¹` for nonnegative slopes) | `O(−1)`, `O`, `O(1)` on `X_C`; `O` on `X_S` | `H⁰(O(−1)) = 0`, `H¹(O(−1)) ≠ 0`; `H¹(X_C, O) = H¹(X_C, O(1)) = 0`; `H¹(X_S, O) = H¹_proét(S, E)`, zero only after a pro-étale cover | holds; the unit stands in Layer 5 of the supplier at this head and says "after some pro-étale cover" |
| §§2.8 and 3.10's citation of VectorBundlesAndIsocrystals §6.1, “Slope-zero bundles and E-local systems” | `O` and `O(1) ⊕ O(−1)` on `X_C` | `O`: slopes (0), local system `E`; `O(1) ⊕ O(−1)`: degree 0, slopes (1, −1), excluded by "every geometric HN slope zero" | the unit requires what §2.8's "trivial at every geometric point" gives |

The diff since `7bbc75a` changes no statement; the rows for the other statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.20 | VectorBundlesAndIsocrystals §4.2, “Stable-bundle division endomorphism comparison” | yes, a unit of §4.2 | yes | the supplier's README is unchanged since `7bbc75a` |
| §§2.8, 3.10 | VectorBundlesAndIsocrystals §6.1, “Slope-zero bundles and E-local systems” | yes, a unit of §6.1 | yes | unchanged |
| §§2.8, 4.8 | VectorBundlesAndIsocrystals §6.1, “Geometric family filtrations and cohomology” | yes, the title of §6.1 | yes | unchanged |
| §4.8 | VectorBundlesAndIsocrystals §4.2, “Geometric classification of vector bundles” | yes, a unit of §4.2 | yes | unchanged |

- The change since `7bbc75a`: `PROGRESS.md` (+9), `STATUS.md` (+27, −18), `metadata.toml` (+1, `core = true`); the folder's diff against `main` at this head is `README.md` alone (8 insertions, 8 deletions), so the three files are `main`'s text. `core = true` under `topic = "math.NT"` is right for this roadmap.
- Description against the head: the entry "BunGAndNewtonStrata (the published version of Kottwitz's paper)" matches the Kot97 reference line; the **Citations** paragraph covers the four *Needs:* and proof-outline citations of §§4.2 and 6.1; the VectorBundlesAndIsocrystals entry states the move of *Slope-dependent cohomology vanishing* into Layer 5, which the contract line follows. "91 READMEs and 15 `Suggested.lean` files" recounted from the diff against `main`: 91 and 15. The pull request's own changes outside `TauCetiRoadmap/` are the record file alone.
- Cross-roadmap citations resolved at this head: the 4 of the table and the 7 unit titles of the contract's Layer 5 and Layer 6 lists, each in the layer named.
- Record: no layer, heading or id removed or retitled against the merge base `b25317f`; `Suggested.lean` unchanged against it.
- Seeded sample: every target is untouched text that earlier reviews read; the diff has no README line for it to fall in.
- Automatic checks: all passed, the supplier-gap check included. Dependency check: `depcheck: 110 roadmaps, 513 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BunGAndNewtonStrata/Suggested.lean` gives two `declaration uses sorry` warnings (lines 102 and 131) and nothing else.
- Filed text: none found.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and AdmissiblePairsAndPadicHodgeStructures; nothing shared. No other open pull request changes this folder, no id this README cites is dropped by one, and this pull request drops none of its ids. The ids that two pull requests add to ReductiveGroups and SchemeAndStackFoundations are not cited by this roadmap; the description says that the second to merge renumbers its own.

Source independence: changed passages only. 0 passages compared: the diff since `7bbc75a` adds no README or Lean text. Largest share of the README's source lines: FS, 30 of 81, as counted in an earlier review. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers 2–4 build the geometry of Bun_G from Fargues–Scholze (Geometrization of the local Langlands correspondence, 2021, Chapters III and V) on Kottwitz's B(G) (1985, 1997); HeckeStacksAndLocalShtukas consumes them. This rests on the README's summary and on FS Chapters III and V as read in an earlier review.

Scope: mainstream mathematics — Kottwitz, Compositio Math. 56 (1985) and 109 (1997); Rapoport–Richartz, Compositio Math. 103 (1996); Fargues–Scholze, Astérisque (SMF, 2026); Viehmann, Duke Math. J. 173 (2024). Venues read from Numdam and Crossref records. No cited author is the pull request's author; Mathlib's isocrystals are the lowest rung.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds the pull request's fingerprint-change record gives this roadmap's sections: the fingerprint report could not be made at this head, so the record's entry for this folder (one `editorial` entry of 6 sections) was read but not checked.
- Volume and page range of Fargues–Scholze in Astérisque: not available from the Crossref record of DOI 10.24033/ast.1270 when an earlier review read it; the README cites the authors' copy.
- FS page numbers in the copy the References list: not compared in this round, as in the previous reviews.

## Source issues

- none

## For the human reviewers

- none
