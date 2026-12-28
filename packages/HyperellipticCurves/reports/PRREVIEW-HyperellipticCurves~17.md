# Review of HyperellipticCurves (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff00df2`, and this round reads the pull request's title and description against this head. Accepted, with no finding, no small correction and no format note. The pull request's one change to this roadmap is still the clause of 3.4 that cites EllipticCurves §4.5b.2 in place of Layer 4.5b; that section exists at this head and states the patching 3.4 takes as its model, and the description covers the change in its paragraph on citations. Nothing is left for a human to decide.

## Previous findings

- The previous review (at `ff00df2`) had no finding, small correction or format note. `README.md`, `Suggested.lean` and `metadata.toml` are unchanged since, and EllipticCurves §4.5b.2, the one section the pull request's clause cites, reads as it did.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4, the clause this pull request changes (line 915) | EllipticCurves §4.5b.2 | yes, at this head (line 1651): "Patching local minimal changes of variables" | yes: a principal defect ideal gives the global scale `u`, finite approximation one global `(r, s, t)` | Cited as the model of the argument; 3.4's own input over a PID is Mathlib's Chinese remainder theorem, in its *Needs:* |
| 3.4, *Needs:* (line 944, unchanged) | EllipticCurves Layers 4.5a–4.5b | yes (§§4.5a.x, 4.5b.1–4.5b.6 at this head) | yes: global minimality, defect ideal, patching | A layer citation reaches the sections |

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 3.4: scalar triples `Λ_g` move `(v(e), v(det M))` by `(g+1, 2)k` and leave the defect ideal and `Δ` alone | `g = 2`, scalar `λ`: `M = λ·1`, `e = λ³` | defect law `e⁻² det M³`: `−2·3k + 3·2k = 0`; 1.2's law `e⁻²⁰ det M³⁰`: `−20·3k + 30·2k = 0` | Holds: both exponents vanish |
| 3.4: for even `g`, `2E = (g+1)D` and `L = −E + (g/2)D` give `E + (g+1)L = 0`, `D + 2L = 0` | general even `g`; `g = 2` | `E + (g+1)L = −gE + (g/2)(g+1)D = −(g/2)(2E − (g+1)D) = 0`; `D + 2L = (g+1)D − 2E = 0`; at `g = 2`: `L = D − E`, `E + 3L = 3D − 2E = 0` | Holds |
| 3.4: patching over a PID modelled on EllipticCurves §4.5b.2 | `ℤ`, `W: y² = 3⁶(x⁶+1)`, change `(1, 27, 0)` | `v₃(Δ(W)) = 60 + 6 = 66`; factor `27⁻²⁰ = 3⁻⁶⁰`; after: `v₃ = 6 < N₂ = 10` | Holds: one global scale makes it minimal at 3 |

The rows for the untouched statements stand as in the previous review, of `ff00df2`.

- Change since `ff00df2`: none in the folder (0 lines). Against the merge base `b25317f` the folder differs in one line of `README.md` (the clause of 3.4); no layer, heading or Lean declaration is removed, added or renamed.
- Source locators checked against the text: 0 in this round (no passage changed; the seeded sample does not fall in changed text).
- Cross-roadmap citations resolved: EllipticCurves §4.5b.2 and Layers 4.5a–4.5b, at this head (README lines 1651–1674).
- Dependency check, my run: `depcheck: 167 roadmaps, 1141 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Section check, my run: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: the worker's run passed every check. Changes outside the pull request's own roadmap folders and its record file: none.
- Elaboration of `TauCetiRoadmap/HyperellipticCurves/Suggested.lean` with `lake env lean`: 16 `declaration uses sorry` warnings and nothing else.
- Title and description, read at this head: no sentence names this roadmap. Its change falls under "Citations elsewhere of a single section's title or object name that section" and under the closing paragraph "In the other changed READMEs only citations change", both true of the clause of 3.4. The closing counts hold at this head: 91 READMEs and 15 `Suggested.lean` files differ from `main`, plus the classification file. Nothing is contradicted or left unstated for this folder.

Filed text: none found.

Overlap check: read CurvesOverFiniteFields, CyclicCoverDescent, CanonicalModelsAndGonality (as in the previous review; the list by results is empty) and EllipticCurves §4.5b.2. EllipticCurves owns the patching for Weierstrass curves over `𝓞_K`; 3.4 owns it for `𝒢_g` over a PID and cites it. Nothing shared. One other open pull request touches this folder, and its head merges cleanly with this one.

Source independence: changed passages only; nothing in the folder changed since `ff00df2`, and the pull request's one changed clause is a pointer of a few words, compared with 2 texts in the earlier reviews (Liu, arXiv:2109.07318v3, p. 5; EllipticCurves §4.5b.2), none shared. Largest share as counted earlier, not recounted: DDMM (arXiv:1808.02936v2), about 27 of about 229 locator lines. The arrangement was not compared: no layer is added, removed or reordered.

Research link: Layers 2–5 hold the genus-two theory behind the LMFDB's genus-2 data: Igusa's invariants (Igusa 1960), Liu's minimal models and conductor (1993–1994) and global Weierstrass equations (arXiv 2021, v3 2022), the cluster pictures of Dokchitser–Dokchitser–Maistret–Morgan (2018), and 2-descent after Poonen–Schaefer (1997). Rests on the README's summary and References.

Scope: mainstream mathematics — number theory; Igusa, Ann. of Math. 72 (1960); Liu, J. reine angew. Math. 453 (1994) and Trans. AMS 375 (2022); Lockhart, Trans. AMS 342 (1994); Dokchitser–Dokchitser–Maistret–Morgan, Math. Ann. 385 (2022); venues verified in Crossref's records. No cited author matches the pull request's author; the pinned Tau Ceti has hyperelliptic models.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample (0.1, 0.2, 0.5, 1.4, 1.5, 2.1, 2.4, 2.5, 2.7, 3.5, 3.6, 4.7, 4.12, 5.1, 5.6): none of its source locators falls in changed text, so this re-review did not read them against their sources.
- The fingerprint changes: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into, so there is no merge to check), so the kind the pull request's record gives this roadmap's one changed section was not checked.
- The description's counts of fingerprint changes (2469 sections, 2421 editorial, 48 strengthened) and its accounts of the other folders: they concern the whole tree, not this folder.

## Source issues

- none

## For the human reviewers

- none
