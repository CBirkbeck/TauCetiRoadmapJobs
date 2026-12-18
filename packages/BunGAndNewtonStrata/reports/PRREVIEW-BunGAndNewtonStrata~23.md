# Review of BunGAndNewtonStrata (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `d6ad8f0`: the folder is unchanged, and this round read the pull request's title and description against this head. Every sentence the description writes about this folder (its list entry, its paragraph on the two rewritten passages, its line in the list of folders) holds at this head, and the 8 changed lines of the folder against the merge base are all stated. Accepted, with no finding, no small correction and one format note carried from the previous review, not blocking; nothing is left for a human to decide.

## N01 — Untouched text: the *Needs:* lines of §§1.46 and 1.47 leave out sections that their Checks cite

- §1.46: its Checks cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14; none is in its *Needs:* line (line 1045).
- §1.47: its first Check cites §1.42, which is not in its *Needs:* line (line 1064).

List them, or mark them "(Checks only)". This pull request touches neither section.

## Previous findings

The previous review, of `d6ad8f0`, had no finding and no small correction.

- N01 (*Needs:* lines of §§1.46 and 1.47) — not repaired; untouched text. Raised again as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §1.20's citation of VectorBundlesAndIsocrystals §4.2, “Stable-bundle division endomorphism comparison” (the description's "name §4.2") | isocrystal slopes `λ = 1/3`, `1/2`, `0` | bundle slope `−λ`: −1/3, −1/2, 0; supplier gives invariant `d/h` mod ℤ: 2/3, 1/2, 0; dimension `h²`: 9, 4, 1; §1.20's Remark: 2/3 for `λ = 1/3` | the unit stands in §4.2 and gives the sign §1.20 states; `1/2` cannot tell the signs apart, `1/3` does |
| Contract line for VectorBundlesAndIsocrystals Layer 5, as the description quotes it: vanishing of `H⁰` for negative slopes, local vanishing of `H¹` for nonnegative slopes | `O(−1)`, `O`, `O(1)` on `X_C`; `O` on `X_S` | `H⁰(O(−1)) = 0`; `H¹(X_C, O) = 0`; `H¹(X_C, O(1)) = 0`; `H¹(O(−1)) = C/E ≠ 0`; `H¹(X_S, O) = H¹_proét(S, E)`, zero only after a pro-étale cover | holds; "local" is needed and present; the unit stands in Layer 5 of the supplier at this head, and the description's wording equals the README's |
| §§2.8 and 3.10's citation of VectorBundlesAndIsocrystals §6.1, “Slope-zero bundles and E-local systems” | `O` and `O(1) ⊕ O(−1)` on `X_C` | `O`: slopes (0), local system `E`; `O(1) ⊕ O(−1)`: degree 0, slopes (1, −1), outside the equivalence | the unit stands in §6.1 and requires every geometric slope zero, as §2.8's "trivial at every geometric point" does |

The rows for the other statements stand as in the previous review, of `d6ad8f0`: the folder changed by no line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.20 | VectorBundlesAndIsocrystals §4.2, “Stable-bundle division endomorphism comparison” | yes, fourth unit of §4.2 | yes | unchanged since `d6ad8f0` |
| §§2.8, 3.10 | VectorBundlesAndIsocrystals §6.1, “Slope-zero bundles and E-local systems” | yes, third unit of §6.1 | yes | unchanged |
| §§2.8, 4.8 | VectorBundlesAndIsocrystals §6.1, “Geometric family filtrations and cohomology” | yes, the title of §6.1 | yes | unchanged |
| §4.8 | VectorBundlesAndIsocrystals §4.2, “Geometric classification of vector bundles” | yes, second unit of §4.2 | yes | unchanged |

- Description against the head, sentence by sentence for this folder (three places; the description was read in full from the pull request, past the point where the quoted copy is cut). List entry: "no layer is divided" (0 headings removed or added against the merge base `05dde72`); §§1.20, 2.8, 3.10 and 4.8 name §4.2 and §6.1 (lines 619, 625, 1187, 1193, 1527, 1612); the layer citations kept, as named: Layer 1 in §1.20 (lines 617–625), Layer 4 in §2.19 (line 1364), Layer 6 in the Dependencies of Layers 3 and 4 (lines 1580, 1620). Paragraph on rewritten text: contract line 1881 lists *Slope-dependent cohomology vanishing* under Layer 5 with the description's wording, and reference line 1902 gives Kot97 as Compositio Mathematica 109 (1997), 255–339, with its DOI. List of folders: also changed by the meta pull request marking the core roadmaps, whose head merges cleanly with this one. 8 of 8 changed lines of the folder (16 with their removed counterparts) are covered.
- The title describes the pull request as a whole; for this folder the description says that no layer is divided, and the head agrees.
- Cross-roadmap citations resolved at this head: the 4 section citations of the table and the 7 unit titles of the contract's Layer 5 and Layer 6 lists, each in the layer named (VectorBundlesAndIsocrystals is unchanged since `d6ad8f0`).
- Record: no layer, heading or id removed or retitled against the merge base; `Suggested.lean` unchanged against the merge base (0 declarations removed, added or restated).
- Files changed outside the folder since `d6ad8f0` (DiamondsAndVStacksPartII, EllipticCurveModularity) are folders of this pull request with reviews of their own; this roadmap cites neither change.
- Seeded sample: every target is untouched text that earlier reviews read; the folder has no changed line for it to fall in.
- Automatic checks: all passed. Dependency check output: `depcheck: 43 roadmaps, 156 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BunGAndNewtonStrata/Suggested.lean` gives two `declaration uses sorry` warnings (lines 102 and 131) and nothing else.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and AdmissiblePairsAndPadicHodgeStructures; nothing shared. The three cite this roadmap for `B(G)`, `J_b` and `Bun_G` without owning them, and the folder is unchanged since the previous review. No id this README cites is dropped by an open pull request, and this pull request drops none of its ids.

Source independence: changed passages only. 0 passages compared: the folder has no changed line since `d6ad8f0`. Largest share of the README's source lines: FS, 30 of 81, as counted in an earlier review. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers 2–4 build the geometry of Bun_G from Fargues–Scholze (Geometrization of the local Langlands correspondence, 2021, Chapters III and V) on Kottwitz's B(G) (1985, 1997); HeckeStacksAndLocalShtukas consumes them. This rests on the README's summary and on FS Chapters III and V as read in an earlier review.

Scope: mainstream mathematics — Kottwitz, Compositio Math. 56 (1985) and 109 (1997); Rapoport–Richartz, Compositio Math. 103 (1996); Fargues–Scholze, Astérisque (SMF, 2026); Viehmann, Duke Math. J. 173 (2024). Venues read from Numdam and Crossref records. No cited author is the pull request's author; Mathlib's isocrystals are the lowest rung.

## Not verifiable

- Volume and page range of Fargues–Scholze in Astérisque: not available from the Crossref record of DOI 10.24033/ast.1270 when an earlier review read it; the README cites the authors' copy.
- FS page numbers in the copy the References list (the author's page): not compared in this round, as in the previous reviews.

## Source issues

- none

## For the human reviewers

- none
