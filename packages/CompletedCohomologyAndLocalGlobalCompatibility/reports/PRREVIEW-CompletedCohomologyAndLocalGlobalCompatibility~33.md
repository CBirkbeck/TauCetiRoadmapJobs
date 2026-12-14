# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5277 at a7e3662)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `5a55bde`: the proof route of §2.6 now reads "the relative Borel–Moore model of its §4.2", which settles the previous small correction, and the section meant, CompletedCohomologyPartII §4.2, states the relative chain model that the route uses. The title and the description were read against this head and agree with it for this folder (§§5.13–5.15 added, no heading or declaration removed, 24 README files and seven Lean files). No finding; one small correction and one carried format note, neither blocking. Nothing is left for a human to decide.

## C01 — The commit hashes called "the pins of `lake-manifest.json`" are not the manifest's

The opening sentence of "From Mathlib and Tau Ceti" in the supplier contracts (`README.md` line 2845) and the module docstring of `Suggested.lean` (lines 12–14) give Mathlib `1b1ccf4b…` and Tau Ceti `2fd255d9…` as "the pins of `lake-manifest.json`". The manifest at this head pins Mathlib `9a422c5b…` and Tau Ceti `f98bd9c3…`, so a reader who checks the contract against the named commits checks another library. The text is `main`'s and this pull request does not change it; nothing stated depends on it, since the 30 library files the contract names all exist at the manifest's pins and `Suggested.lean` elaborates there. Either the two current hashes, or the sentence without hashes ("at the pins of `lake-manifest.json`"), would be true.

## N01 — EP 2.16 is a definition, not a lemma

In §5.13 (the statement, line 2445, and the source line, line 2454), "the rationality Lemmas 2.14–2.17" and "2.14–2.17" include EP Definition 2.16. "Lemmas 2.14, 2.15 and 2.17, with Definition 2.16" would be exact.

## Previous findings

The previous review (of `5a55bde`) had no finding. Its two remarks:

- C01 — repaired: "with the degree-one descent edge map of CompletedCohomologyPartII §6.3 on the relative Borel–Moore model of its §4.2, followed by modular-curve duality" (§2.6, lines 979–981).
- N01 — not repaired: "the rationality Lemmas 2.14–2.17" stands in §5.13, and its source line reads "2.9 and 2.14–2.17"; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.6 route: "the relative Borel–Moore model of its §4.2", the possessive referring to CompletedCohomologyPartII | the two sections numbered 4.2: this README's and the supplier's | This README §4.2 is "Fibres of the away-from-p family": no chain complex. Supplier §4.2 defines `𝒫_•(L) = lim_{r,s} C_•(Z_r, L/ϖ^s)` "and its relative counterpart `𝒫^{BM}`" | the sentence now names the section that has the object | none |
| Same route, on the object: degree-one homology of the relative model against `H̃^{BM}_1(K^p)` of §2.6 | `L = O`; then Y compact (empty cusp set) | Supplier §4.2: `H_n(𝒫(L)) = lim_r H_n(Z_r, L)`; relative form gives `lim_r H_1(X_r, C_r; O) = H̃^{BM}_1`. Empty boundary: `𝒫^{BM} = 𝒫`, ordinary homology, as §2.6's first Check says | agree | none |
| §2.6 `*Needs:*`: "CompletedCohomologyPartII §§4.2 and 6.3 (relative chain model and homological hyper-Tor descent)" against the reworded sentence | headings at this head; the supplier's folder is unchanged against `main` | §4.2 "Completed equivariant chain complex"; §6.3 "Completed homological hyper-Tor descent", `H_i_cts(U, H̃_j(O) ⊗ W₀) ⇒ H_{i+j}(Y_U, W₀)`, `*Needs:* §4.2`; its Check: χ enters once, not χ² | the prose and the `*Needs:*` line now cite the same two sections | none |
| Description: "35 new units in 16 supplier roadmaps", "Citations in 8 consumer roadmaps", "README files (24) and seven Lean files" | the New units table; files changed against the merge base | Table: 16 rows, 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35. Diff: 24 `README.md` and 7 `Suggested.lean` in 24 folders (16 suppliers + 8 consumers), none outside `TauCetiRoadmap/` | agree | none |
| Description, this folder: new units §§5.13–5.15 for CompletedCohomologyAndLocalGlobalCompatibilityPartII, "§5.13 for two" | headings at this head; the consumer's citations | Headings 5.13, 5.14, 5.15 present after 5.12; two supplier-contract subsections "for §5.15" added; consumer cites §5.13 (its §§3.1, 3.3, 3.5), §5.14 (its §2.2), §5.15 (its §5.2). No heading or Lean declaration removed | agree | none |
| Description: "#4811 is on `main`, which is merged into this pull request" | history of the head | the head contains the merge commits of #4811, #4355, #4396, #4628, #5337; merge base with `main` is `0d4c554` | agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `5a55bde`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6 | CompletedCohomologyPartII §4.2 | yes, on main and at this head | yes: the completed chain complex and its relative counterpart `𝒫^{BM}` | the prose citation reworded this round ("its §4.2") |
| §2.6 | CompletedCohomologyPartII §6.3 | yes | yes: derived coinvariants of the twisted chain model and the homological descent spectral sequence, whose degree-one edge map is the map used | unchanged |
| §2.6 | CompletedCohomologyPartII §§3.3, 3.7 | yes | yes (completed homology with its Borel–Moore form; integral completed duality) | unchanged |
| §2.6 | ModularCurvesPartII §§14.1, 14.11 | yes | yes (geometric weight coefficient systems; parabolic Poincaré pairing, perfect rationally) | unchanged |

- Source locators checked against the text: 0. The changed line carries no locator, none of the fifteen sampled targets lies in it (§2.6 is not sampled), and the README flags no locator as unverified.
- Library declarations opened: none; the 30 library file paths named in the supplier contracts were tested for existence at the manifest's pins (all present). `Suggested.lean` is unchanged and states no theorem.
- Cross-roadmap citations resolved: the six section ids of two roadmaps in the `*Needs:*` line of §2.6; the text of CompletedCohomologyPartII §§4.2 and 6.3 was read at this head.
- Record: 7 layers at the merge base and at the head; no layer or heading removed or retitled; against the merge base the folder differs by 71 insertions and 6 deletions (§§5.13–5.15, two supplier-contract subsections, the sentences of §5.1 and this round's word).
- Dependency check: `depcheck: 29 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head as the worker ran them. Elaboration of `Suggested.lean`: exit 0, no output.
- Pull request text: the title and the description's prose as quoted (cut inside "Notes for review"; what follows the cut was not read this round) against this head; it has no summary block.
- Files changed outside the folder since `5a55bde` (ArithmeticKTheoryPartII, DeformationAndDerivedPatchingAlgebra, GL2ModularityLifting) lie in folders the pull request names as its own; each has its own review.

Overlap check: the scopes of GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp and HilbertModularVarietiesAndShimuraCurvesPartII were read in the earlier reviews and the change touches no statement; nothing shared. The completed chain models and the homological descent are owned by CompletedCohomologyPartII and cited. #5417 also changes this folder and merges with this head without conflict. The second §SR.5.4, of #4856, concerns SmoothRepresentationsOfLocalGroups: the second to merge renumbers its addition and its citations.

Source independence: changed passages only: the one changed line of §2.6 cites a roadmap section and no source, so 0 passages were compared with sources this round and no new locator gives a share to report; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016) and Emerton–Paškūnas (2020); §§5.14–5.15 are inputs of Böckle–Iyengar–Paškūnas's density of crystalline points (2023). Rests on the README's summary and on EP §§1–2, BIPD §§3–4.

## Not verifiable

- The description's claims about folders other than this one were not checked here beyond the counts above; each folder has its own review.
- The part of the description after the cut of the quoted text (inside "Notes for review") was not read this round.

## Source issues

- none

## For the human reviewers

- none
