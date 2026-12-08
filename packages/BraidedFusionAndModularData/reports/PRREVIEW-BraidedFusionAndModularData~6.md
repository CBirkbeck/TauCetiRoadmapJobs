# Review of BraidedFusionAndModularData (pull request #4744 at 33ad66b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the previous review of this head, so this round read the pull request's title and description against the head: the scope sentence, the source locators, the supplier list, the file list and the count of seven `sorry` statements all agree with it. There is one small correction (a paragraph of the description still labels the earlier head and its CI run as current) and no format note. The three points for the human reviewers stand.

## C01 — One paragraph of the description calls the earlier head and its CI run "current"

A reader who stops at the third paragraph takes `9cafc59` for the head under review and the first linked CI run for the head's run. That paragraph says "Current repair `9cafc595c28b222a16230da1d3b47d9c1d873acf` addresses F01, C01–C04 and N01–N02" and "Current-head GitHub CI … passed", while the head is `33ad66b`; the later follow-up paragraph says so itself ("Previous-head hosted CI and AI approval are historical"), so the two paragraphs disagree about which head is current.

The smallest change: in the third paragraph write "Repair `9cafc59` addressed F01, …" and "CI on that head passed", leaving the follow-up paragraph as the statement about the current head.

## Previous findings

- The previous report, of the same head `33ad66b`, had no finding, no small correction and no format note; its repaired N01 (the repeated fusion-matrix convention in 2.2) stays repaired: the convention is stated once, at README lines 120–125.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 Verlinde formula, as `verlinde` (the description's "actual Verlinde formula with the dual output class") | pointed `C₃`, `S_ab = ω^(2ab)`, `d = 1`, `dim = 3`, `(SE)_xw = ω^(−2xw)` | right: `(1/3) Σ_x ω^(2x(y+z−w))` = 1 if `w = y+z`, else 0; left: `N_yz^w = δ_(w,y+z)` | equal; without `E` the sum gives `δ_(w,−y−z)`, wrong for `y=1,z=0` | none |
| 1.1 fusion-character identity, as `verlinde_diagonalization` (the description's "(8.49) … without modularity") | `C₃` as above; symmetric `Rep(C₂)` (all `S` entries 1, `S` singular) | `C₃`: left `S_(i+j,l) = ω^(2(i+j)l)`, right `ω^(2il)ω^(2jl)`; `Rep(C₂)`: left 1, right `1·1/1` | equal in both, so no modularity needed; matches EGNO (8.49) at EGNO line 11195 with `X = l` | none |
| 3.1 Gauss product, as `gauss_mul` (the description's "under explicit S-invertibility") | `C₃`, `θ = (1, ω, ω)`; `Rep(C₂)` control | `C₃`: `τ+ = 1+2ω`, `τ− = 1+2ω²`, product `1+2(ω+ω²)+4 = 3 = dim`; `Rep(C₂)`: `2·2 = 4 ≠ 2`, `det S = 0` | true under the hypothesis; hypothesis needed | none |

The rows for the other statements stand as in the previous review, of `33ad66b`; the diff since then is empty.

- Pull request text read against the head, sentence by sentence: title; scope sentence (matches README Summary and the three Lean statements named); "Adds one folder with README.md, metadata.toml and Suggested.lean" (the folder holds exactly these; no change outside it); "seven `sorry` goals" (seven, at `Suggested.lean` lines 68–114); the follow-up paragraph for `33ad66b`. One sentence out of date: C01.
- Source locators of the description checked against the text: 4 (EGNO (8.49) = Proposition 8.13.10, EGNO line 11195; Corollary 8.14.4 with (8.54), line 11315; Proposition 8.15.4 with (8.59), line 11481, stated for a modular category; DGNO Proposition 3.7, DGNO lines 197 and 760).
- Cross-roadmap citations resolved again, 7: PivotalSpherical §6.4 and §§11.1, 11.3–11.5 (on main), §11.6 (only at the head of its open revision, which the description names: "including its open §11.6 revision"); FiniteTensorAndExactModuleCategories §§0.4–0.5 and TensorMoritaAndCentres §§3.1–3.2 (open, new roadmaps, both named in the description); FuchsianOrbifolds Layer 2 and PresentationsOfMonoidalCategories (on main). The citation resolver reports none missing.
- Library declarations opened at the pin: none anew; no Lean statement and no library citation changed.
- Dependency check: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning (seven declarations); no `set_option`, no sorry'd data.
- Seeded sample: no passage changed, so no target of the sample falls in a changed passage; 2.2, 1.1 and 3.1 were recomputed above because the description cites them.

Overlap check: as in the previous review, no layer or ownership changed: read TensorGroupActionsAndEquivariantization, ConcreteFusionCategories, TensorMoritaAndCentres, PivotalSpherical (main and its open revisions), OcneanuRigidity, PresentationsOfMonoidalCategories; FPdim of the centre is owned by PivotalSpherical §11.6 and TensorMoritaAndCentres §3.1, the Deligne product by FiniteTensorAndExactModuleCategories §§0.4–0.5; centralizers, the transparent centre, `S`/`T` identities and Gauss sums are owned only here.

Source independence: changed passages only: 0 passages changed, so none compared anew (the description's 4 locators were read in 2 sources, EGNO and DGNO, and it quotes neither); largest share EGNO, 18 of 19 locators; contents not compared again (no layer added, removed or reordered; independent in the earlier review).

Research link: The targets are the non-degeneracy criterion of Drinfeld–Gelaki–Nikshych–Ostrik 2010 (Proposition 3.7) and the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.20; the README places them beside Huang's Verlinde proof for vertex operator algebras. Rests on the README and on the two texts read.

## Not verifiable

- The description's statements about external validation runs and their hashes, and which commit each linked CI run built, were not checked: they concern services outside the repository.
- Open pull requests other than those named in the overlap line were not read again in this incremental re-review.

## Source issues

- **Misprint** in EGNO at the definition preceding Corollary 8.14.5, printed page 228: the source says the fusion matrix `N^Z` has `(X,Y)` entry the multiplicity of `Z` in `X ⊗ Y`; it should be the multiplication-by-`Z` matrix, entry the multiplicity of `Y` in `Z ⊗ X`; affects a stated result.

## For the human reviewers

- **Scope / sources.** 18 of the README's 19 source locators are to one textbook (EGNO 2015), read from an author's page; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Merge order.** README 1.2 (line 96) consumes PivotalSpherical §11.6, which exists only in the same author's open revision of PivotalSpherical; FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres are also still open. The description lists all three as dependencies.
- **Authorship.** The README (lines 20–23) states that drafting was AI-assisted.
