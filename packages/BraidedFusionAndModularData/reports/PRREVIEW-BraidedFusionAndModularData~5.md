# Review of BraidedFusionAndModularData (pull request #4744 at 33ad66b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The only change since the previous review removes the repeated statement of the fusion-matrix convention in 2.2, which was that review's one format note; the remaining sentence on the array printed before [EGNO] Corollary 8.14.5 was read against the source again and the eigenvector statement it sits beside was recomputed. There are no small corrections and no format notes. The three points for the human reviewers (the source base, the dependency on an open revision of PivotalSpherical, the authorship statement) stand.

## Previous findings

- N01 — repaired: 2.2 now ends "`N^Z=(N_XY^Z)` fixes the output label and is not the multiplication-by-`Y` matrix used here."; the convention "row `Z`, column `W` equal to `N_YZ^W`" is stated once, three lines above.

(The previous report had no finding and no small correction.)

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2, eigenvector statement for row `Z`, column `W` = `N_YZ^W` (the convention the shortened sentence refers to) | pointed `C₃`, `S_ab = ω^(2ab)`, `d = 1`; `Y=Z=1`, so `W=2` | left `Σ_W N_YZ^W S_XW = S_X2 = ω^(4X) = ω^X`; right `S_XY S_XZ/d_X = ω^(2X)ω^(2X) = ω^X` | true, eigenvalue `S_XY/d_X` | none |
| 2.2, sentence on the array before EGNO Cor. 8.14.5 | source text at EGNO lines 11329–11340; `C₃`, `Z=0` versus multiplication by `Y=1` | source: `N^Z = (N^Z_XY)` indexed by `X,Y`; fixed-output `N^0_XY = δ_(Y,−X)` (an involution); multiplication by `1`: `M_ZW = δ_(W,Z+1)` (order 3) | sentence accurate: different matrices | none |
| 2.2, Verlinde formula against EGNO (8.54) | source text at EGNO line 11315–11321 | source: `Σ_X s_XY s_XZ s_XW* / dim X = dim(C) N_YZ^W`; README: the same with `S_X,Wᘁ`, divided by `dim(C)` | agrees | none |

The rows for untouched statements stand as in the previous review, of `9cafc59`.

- Source locators checked against the text: 2 (EGNO Corollary 8.14.4 with (8.54); the definition preceding Corollary 8.14.5 and that corollary, printed page 228). Of the seeded sample only 2.2 falls in the changed passage.
- Library declarations opened at the pin: none anew; the diff changes no Lean statement and no library citation.
- Cross-roadmap citations resolved: none touched by the change; the citation resolver reports none missing.
- Dependency check: `depcheck: 50 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning (seven declarations, lines 68–114); no `set_option`; the file is unchanged since `9cafc59`.
- Pull request text read against the head: the description's last paragraphs state this change ("remove the repeated fusion-matrix convention; retain the source-array correction. Only README.md changes"), which is what the diff shows; title, file list, suppliers and the seven `sorry` statements agree with the head.

Overlap check: as in the previous review, no layer or ownership changed: read TensorGroupActionsAndEquivariantization, ConcreteFusionCategories, TensorMoritaAndCentres, PivotalSpherical (main and its open revision), OcneanuRigidity, PresentationsOfMonoidalCategories; FPdim of the centre is owned by PivotalSpherical §11.6 and TensorMoritaAndCentres §3.1, the Deligne product by FiniteTensorAndExactModuleCategories §§0.4–0.5; centralizers, the transparent centre, `S`/`T` identities and Gauss sums are owned only here.

Source independence: changed passages only: 1 passage compared with 1 source (EGNO), none shared; largest share EGNO, 18 of 19 locators; contents not compared again (no layer added, removed or reordered; independent in the earlier review).

Research link: The targets are the non-degeneracy criterion of Drinfeld–Gelaki–Nikshych–Ostrik 2010 (Proposition 3.7) and the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.20; the README places them beside Huang's Verlinde proof for vertex operator algebras. Rests on the README and on the two texts read.

## Not verifiable

- Open pull requests other than those named in the overlap line were not read again in this incremental re-review.

## Source issues

- **Misprint** in EGNO at the definition preceding Corollary 8.14.5, printed page 228: the source says the fusion matrix `N^Z` has `(X,Y)` entry the multiplicity of `Z` in `X ⊗ Y`; it should be the multiplication-by-`Z` matrix, entry the multiplicity of `Y` in `Z ⊗ X`; affects a stated result.

## For the human reviewers

- **Scope / sources.** 18 of the README's 19 source locators are to one textbook (EGNO 2015), read from an author's page; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Merge order.** README 1.2 (line 96) consumes PivotalSpherical §11.6, which exists only in the same author's open revision of PivotalSpherical; FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres are also still open. The description lists all three as dependencies.
- **Authorship.** The README (lines 20–23) states that drafting was AI-assisted.
