# Review of BraidedFusionAndModularData (pull request #4744 at 33ad66b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the previous review of this head, so this round read the pull request's title and description, as they stand now, against the head: the scope sentence, the source locators, the supplier list, the file list, the hash of `Suggested.lean` and the count of seven `sorry` statements all agree with it. One small correction remains, half repaired since the last round (one sentence of the description still calls the CI run of the earlier head "Current-head"); there is no format note. The three points for the human reviewers stand.

## C01 — The third paragraph of the description still calls the CI run of the earlier head "Current-head"

A reader who follows the first CI link takes it for the run that built the head under review. The paragraph now opens correctly in the past tense ("Repair `9cafc59…` addressed F01, C01–C04 and N01–N02"), but it still ends "Current-head [GitHub CI](…/runs/48138619347/…) passed". That run built `9cafc595c28b222a16230da1d3b47d9c1d873acf` (the run's recorded head commit), not the head `33ad66b`; the run of the head is 48163270976, which the two later paragraphs link, and the follow-up paragraph itself says "Previous-head hosted CI and AI approval are historical". So two different runs are each called the current head's.

The smallest change: in the third paragraph write "CI on that head passed" (or "CI on `9cafc59` passed") in place of "Current-head GitHub CI passed", keeping the link.

## Previous findings

- C01 (the previous report had no finding; this was its one small correction) — partly repaired: "Repair `9cafc59…` addressed F01, …" is now past tense; "Current-head [GitHub CI](…48138619347…) passed" remains, and that run built `9cafc59`. Written again above as C01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 Verlinde formula, as `verlinde` (the description's "actual Verlinde formula with the dual output class") | semion: `S=[[1,1],[1,−1]]`, `d=(1,1)`, `dim=2`, `E=I` | `N_11^0`: right `(1/2)(1·1·1/1 + (−1)(−1)·1/1) = 1`, left 1; `N_11^1`: right `(1/2)(1 + (−1)³) = 0`, left 0 | equal | none |
| 1.1 fusion-character identity, as `verlinde_diagonalization` (the description's "separately stated without modularity") | semion `i=j=1`, `l=0,1`; symmetric `Rep(C₂)` (`S` all ones, singular) | semion: left `S_0l = 1`, right `S_1l²/d_l = 1` for both `l`; `Rep(C₂)`, `i=j=1`: left `S_0l = 1`, right `1·1/1` | equal in both; no invertibility needed | none |
| 3.1 Gauss product, as `gauss_mul` (the description's "under explicit S-invertibility") | semion `θ=(1,i)`; `Rep(C₂)` control | semion: `τ+ = 1+i`, `τ− = 1−i`, product `2 = dim`; `Rep(C₂)`: `2·2 = 4 ≠ 2`, `det S = 0` | true under the hypothesis; hypothesis needed | none |
| 3.2 `(ST)³ = τ− S²`, as `st_cube` (convention the description's Gauss sentence rests on) | semion, `T = diag(1, −i)` | `ST = [[1,−i],[1,i]]`, `(ST)³ = (2−2i)·I`; `τ− S² = (1−i)·2I` | equal; with `τ+` it would be `(2+2i)·I`, wrong | none |

The rows for the other statements stand as in the previous review, of `33ad66b`; the diff since then is empty.

- Pull request text read against the head, sentence by sentence: title; scope sentence (matches the README Summary and the three Lean statements it names); "Adds one folder with README.md, metadata.toml and Suggested.lean" (the folder holds exactly these; nothing changes outside it); the stated SHA256 of `Suggested.lean` (recomputed at the head: equal); "seven `sorry` goals" (seven, `Suggested.lean` lines 68–117); the sentence on the centre's carriers and the SL₂ presentation (agrees with the module docstring, lines 16–22); the follow-up paragraph for `33ad66b` (its CI run built `33ad66b`). One sentence out of date: C01.
- Source locators of the description: 4, unchanged in the description since the previous review, where each was read in the text (EGNO (8.49), Corollary 8.14.4, Proposition 8.15.4; DGNO Proposition 3.7); the README still cites the same four.
- Cross-roadmap citations resolved again, 7: PivotalSpherical §6.4 and §§11.1, 11.3–11.5 (on main; headings present), §11.6 (only at the head of its open revision, still open, which the description names: "including its open §11.6 revision"); FiniteTensorAndExactModuleCategories §§0.4–0.5 and TensorMoritaAndCentres §§3.1–3.2 (open new roadmaps, both named in the description and still open); FuchsianOrbifolds Layer 2 and PresentationsOfMonoidalCategories (on main). The citation resolver reports none missing.
- Library declarations opened at the pin: none anew; no Lean statement and no library citation changed.
- Dependency check: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` at the head: `sorry` the only warning (seven declarations, lines 68, 77, 84, 93, 102, 107, 114); no `set_option`, no sorry'd data.
- Seeded sample: no passage changed, so no target of the sample falls in a changed passage; 2.2, 1.1, 3.1 and 3.2 were recomputed above, on an instance the previous round did not use, because the description cites them.

Overlap check: as in the previous review, no layer or ownership changed: read TensorGroupActionsAndEquivariantization, ConcreteFusionCategories, TensorMoritaAndCentres, PivotalSpherical (main and its open revisions), OcneanuRigidity, PresentationsOfMonoidalCategories; FPdim of the centre is owned by PivotalSpherical §11.6 and TensorMoritaAndCentres §3.1, the Deligne product by FiniteTensorAndExactModuleCategories §§0.4–0.5; centralizers, the transparent centre, `S`/`T` identities and Gauss sums are owned only here.

Source independence: changed passages only: 0 passages changed, so none compared anew (the description's 4 locators are in 2 sources, EGNO and DGNO, and it quotes neither); largest share EGNO, 18 of 19 locators; contents not compared again (no layer added, removed or reordered; independent in the earlier review).

Research link: The targets are the non-degeneracy criterion of Drinfeld–Gelaki–Nikshych–Ostrik 2010 (Proposition 3.7) and the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.20; the README places them beside Huang's Verlinde proof for vertex operator algebras. Rests on the README and on the two texts read.

## Not verifiable

- The description's statements about the external validation run, its receipt and its report hash were not checked: they concern a service outside the repository. (The source hash it gives was checked and equals that of `Suggested.lean` at the head.)
- Open pull requests other than those named in the overlap line were not read again in this incremental re-review.

## Source issues

- **Misprint** in EGNO at the definition preceding Corollary 8.14.5, printed page 228: the source says the fusion matrix `N^Z` has `(X,Y)` entry the multiplicity of `Z` in `X ⊗ Y`; it should be the multiplication-by-`Z` matrix, entry the multiplicity of `Y` in `Z ⊗ X`; affects a stated result.

## For the human reviewers

- **Scope / sources.** 18 of the README's 19 source locators are to one textbook (EGNO 2015), read from an author's page; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Merge order.** README 1.2 (line 96) consumes PivotalSpherical §11.6, which exists only in the same author's open revision of PivotalSpherical; FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres are also still open. The description lists all three as dependencies.
- **Authorship.** The README (lines 20–23) states that drafting was AI-assisted.
