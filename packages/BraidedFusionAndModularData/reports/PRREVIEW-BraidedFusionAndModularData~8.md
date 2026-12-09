# Review of BraidedFusionAndModularData (pull request #4744 at 33ad66b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the previous review of this head, so this round read the pull request's title and description, as they stand now, against the head: the scope sentence, the four source locators, the supplier list, the file list, the hash of `Suggested.lean`, the count of seven `sorry` statements and both CI sentences agree with it. The one small correction of the previous round is repaired; there is no small correction and no format note. The three points for the human reviewers stand.

## Previous findings

- C01 (the previous report had no finding; this was its one small correction) — repaired: the third paragraph now reads "CI on that historical head [passed]", linking the run of `9cafc59`; "current-head [CI]" is said only of the run that built `33ad66b`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 Verlinde formula, as `verlinde` (the description's "actual Verlinde formula with the dual output class") | Fibonacci: `S=[[1,φ],[φ,−1]]`, `d=(1,φ)`, `dim=2+φ`, `E=I` | `N_ττ^τ`: `(φ³ − 1/φ)/(2+φ) = ((2φ+1) − (φ−1))/(2+φ) = 1`; `N_ττ^1`: `(φ² + 1)/(2+φ) = 1`; both left sides 1 | equal | none |
| 1.1 fusion-character identity, as `verlinde_diagonalization` (the description's "separately stated without modularity") | Fibonacci `i=j=τ`; `l=1`, `l=τ` | `l=1`: left `S_11 + S_τ1 = 1+φ`, right `φ²/1 = φ+1`; `l=τ`: left `φ − 1`, right `(−1)²/φ = φ−1` | equal | none |
| 2.1 square identity, as `sMatrix_sq`, and `s_fourth` | Fibonacci | `S² = [[1+φ²,0],[0,φ²+1]] = (2+φ)·I`; `S⁴ = (2+φ)²·I`; `det S = −(2+φ) ≠ 0` | equal | none |
| 3.1 Gauss product, as `gauss_mul` (the description's "under explicit S-invertibility") | Fibonacci, `θ_τ = e^{4πi/5}` | `τ+τ− = 1 + φ⁴ + 2φ²cos(4π/5) = 1 + (3φ+2) − φ³ = 1 + 3φ + 2 − 2φ − 1 = φ+2 = dim` | equal | none |

The rows for the other statements stand as in the previous review, of `33ad66b`; the diff since then is empty.

- Pull request text read against the head, sentence by sentence: title; scope sentence (matches the README Summary and the Lean statements `verlinde`, `gauss_mul`, `verlinde_diagonalization`, the last without the determinant hypothesis); "Adds one folder with README.md, metadata.toml and Suggested.lean" (the folder holds exactly these; nothing changes outside it); the stated SHA256 of `Suggested.lean` (recomputed at the head: equal); "seven `sorry` goals" (seven, `Suggested.lean` lines 68–117); the sentence on the centre's carriers and the SL₂ presentation (agrees with the module docstring, lines 16–22); "Only README.md changes" of the follow-up paragraph (the Lean hash is the validated one). No sentence contradicts the head and no change of the pull request is left unstated (it adds a new roadmap; nothing removed or renumbered).
- Source locators of the description: 4, each still cited by the README (EGNO (8.49) in the docstring of `verlinde_diagonalization`, Corollary 8.14.4, Proposition 8.15.4; DGNO Proposition 3.7); read in the texts in the earlier rounds, unchanged since.
- Cross-roadmap citations resolved again, 7: PivotalSpherical §6.4 and §§11.1, 11.3–11.5 (on main; headings present), §11.6 (only at the head of its open revision, which is still open and which the description names: "including its open §11.6 revision"); FiniteTensorAndExactModuleCategories §§0.4–0.5 and TensorMoritaAndCentres §§3.1–3.2 (open new roadmaps, both still open and named in the description); FuchsianOrbifolds Layer 2 and PresentationsOfMonoidalCategories (on main). The citation resolver reports none missing.
- Library declarations opened at the pin: none anew; no Lean statement and no library citation changed.
- Dependency check: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` at the head: `sorry` the only warning (seven declarations, lines 68, 77, 84, 93, 102, 107, 114); no `set_option`, no sorry'd data.
- Seeded sample: no passage changed, so no target of the sample falls in a changed passage; 2.2, 1.1, 2.1 and 3.1 were recomputed above on the Fibonacci category, an instance the earlier rounds did not use, because the description cites them.

Overlap check: as in the previous review, no layer or ownership changed: read TensorGroupActionsAndEquivariantization, ConcreteFusionCategories, TensorMoritaAndCentres, PivotalSpherical (main and its open revisions), OcneanuRigidity, PresentationsOfMonoidalCategories; FPdim of the centre is owned by PivotalSpherical §11.6 and TensorMoritaAndCentres §3.1, the Deligne product by FiniteTensorAndExactModuleCategories §§0.4–0.5; centralizers, the transparent centre, `S`/`T` identities and Gauss sums are owned only here.

Source independence: changed passages only: 0 passages changed, so none compared anew (the description's 4 locators are in 2 sources, EGNO and DGNO, and it quotes neither); largest share EGNO, 18 of 19 locators; contents not compared again (no layer added, removed or reordered; independent in the earlier review).

Research link: The targets are the non-degeneracy criterion of Drinfeld–Gelaki–Nikshych–Ostrik 2010 (Proposition 3.7) and the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.20; the README places them beside Huang's Verlinde proof for vertex operator algebras. Rests on the README and on the two texts read.

## Not verifiable

- The description's statements about the external validation run, its receipt and its report hash, and about the two hosted CI runs, were not checked: they concern services outside the repository. (The source hash it gives was checked and equals that of `Suggested.lean` at the head.)
- Open pull requests other than those named in the overlap line were not read again in this incremental re-review.

## Source issues

- **Misprint** in EGNO at the definition preceding Corollary 8.14.5, printed page 228: the source says the fusion matrix `N^Z` has `(X,Y)` entry the multiplicity of `Z` in `X ⊗ Y`; it should be the multiplication-by-`Z` matrix, entry the multiplicity of `Y` in `Z ⊗ X`; affects a stated result.

## For the human reviewers

- **Scope / sources.** 18 of the README's 19 source locators are to one textbook (EGNO 2015), read from an author's page; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Merge order.** README 1.2 (line 96) consumes PivotalSpherical §11.6, which exists only in the same author's open revision of PivotalSpherical; FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres are also still open. The description lists all three as dependencies.
- **Authorship.** The README (lines 20–23) states that drafting was AI-assisted.
