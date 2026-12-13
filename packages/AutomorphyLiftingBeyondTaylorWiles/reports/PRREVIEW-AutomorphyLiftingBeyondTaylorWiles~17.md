# Review of AutomorphyLiftingBeyondTaylorWiles (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `90aa369` (0 lines), so this round read the pull request's title and description as they now stand (113 closed declarations, 85 new units in 26 suppliers, 51 README files, seven Lean files) against the folder's change and against this head, and re-resolved the one citation that change rests on, ArithmeticLocallySymmetricSpaces ALS.6.5. The text agrees with what the folder does: one declared gap becomes a citation of the new unit ALS.6.5, and nothing is removed or renumbered. There are no findings and no small corrections; two format notes, on text that is the same on `main`, do not block. Nothing is left for a human to decide beyond the final approval.

## N01 — Line-number locators remain throughout the README

Carried over from the previous review. The README gives locators of the form "CG18 line N" beside the theorem and printed page on 46 lines (for example in the locator paragraph of §2.8). They point at lines of a text extraction a reader does not have; the theorem number and printed page next to each suffice. The text is the one on `main`, so this is for a separate pull request.

## N02 — Eight supplier contracts are still declared as gaps, as on `main`

The README keeps eight statements it asks of suppliers without a section to cite (localized range and duality, and localized perfect models, in ArithmeticLocallySymmetricSpaces; simultaneous Hecke finiteness in IntegralHeckeAndGaloisDeterminants; the big-image Taylor–Wiles places in GlobalGaloisDeformations; completed products of character rings and paired cohomology-action patching in DeformationAndDerivedPatchingAlgebra; proper support in AutomorphicSpectralTheory; fixed-exponent descent at a tame place in CompletedCohomologyPartII). This pull request did not introduce them and they do not block; each would be closed as the ninth was here, by a new section at the end of the supplier's layer and a citation, or by a section of this roadmap where the statement is special to it.

## Previous findings

- none: the previous report (at `90aa369`) had no finding and no small correction.
- N01 of that report — not repaired: the folder is unchanged; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.8 (cites ALS.6.5): degrees outside [q₀, q₀+l₀] | (n,F) = (3, ℚ), (2, CM quartic) | d=5, (q₀,l₀)=(2,1): outside = {0,1,4,5}; d=6, (2,2): {0,1,5,6}; both = {0,1,d−1,d} | holds; needs H⁰, H¹ at m and m^*, which ALS.6.5 gives, the rest by duality |
| ALS.6.5 as cited: Hecke polynomial on H⁰ | n=3, χ=1, q=2 | ∏(X−q^j) = (X−1)(X−2)(X−4) = X³−7X²+14X−8; degrees [3,1]₂=7, 2·[3,2]₂=14, 2³·[3,3]₂=8 | agree; roots 1, q, q²: eigensystems on H⁰ are Eisenstein |
| Description, counts against this head | gap slugs removed per README against the merge base; table of new units; files in the diff | slugs removed 116 in 27 READMEs = 113 + 1 (stated as not needed) + 2 (stated as not counted); 95 + 18 = 113; table 26 rows, 85 units; 51 READMEs + 7 `Suggested.lean` | agrees with title and prose |

Rows for untouched statements stand as in the previous review, of `90aa369`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.8, Layer 2 Dependencies, Scope and ownership, supplier contracts (ArithmeticLocallySymmetricSpaces, KTheoryLowDegrees) | ArithmeticLocallySymmetricSpaces ALS.6.5 | yes, at this head (added by this pull request) | yes | H⁰ = H¹ = 0 after localisation at a non-Eisenstein ideal of Galois type, for (3,ℚ) and (2, CM quartic), p>n unramified, every level, neat or not, with the Hecke action on H⁰ explicit |

- Change since `90aa369`: 0 lines in the folder. ArithmeticLocallySymmetricSpaces changed elsewhere in its README since then (18 hunks, none in ALS.6.5; its statement read again at this head); KTheoryLowDegrees §11.6 heading present.
- Seeded sample: no sampled section lies in a changed passage (there is none); §2.3 is used by §2.8, whose row is above.
- Cross-roadmap citations resolved at this head: 2 (ALS.6.5, KTheoryLowDegrees §11.6); source locators checked: 0 (no changed passage).
- Record: against `main` the folder's change is 14 lines (7 insertions, 7 deletions) that replace the declared gap on localized H⁰/H¹ by ALS.6.5 (seven occurrences at this head); no heading, layer, item or declaration removed. Eight inherited gap slugs remain, as on `main`.
- The pull request's diff against its merge base: 58 files in 51 folders, all under `TauCetiRoadmap/`; nothing outside the roadmap folders.
- Dependency check: `depcheck: 36 roadmaps, 163 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head. `lake env lean` on `Suggested.lean`: exit 0, no output; the file declares nothing (its docstring names each headline and the carrier it lacks), so no `#check @name` comparison and no one-tactic probe applied.
- Pull-request text (read in full, 64,943 characters): title "Close 113 …" = 95 citations + 18 closed by statements of the consumer; "85 new units in 26 supplier roadmaps" matches the table, which lists §ALS.6.5; "README files (51) and seven Lean files" matches the diff; the note on the merge of `main` says that Layer 2's dependencies here keep LocalGaloisDeformationRings §2.33 and add ALS.6.5, and the head's line has both; the shared-folder list names the one other open pull request that changes this folder. No sentence is contradicted by this folder, and the folder removes no section, declaration or supplier that the text would have to state.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure and GlobalGaloisDeformations as in the previous review (the folder is unchanged), and ArithmeticLocallySymmetricSpaces ALS.6.5 at this head; shared object: the localized H⁰/H¹ vanishing (owner ArithmeticLocallySymmetricSpaces ALS.6.5), cited and not restated. One other open pull request changes this roadmap (the marking of core roadmaps); the two heads merge cleanly and the description names it. No open pull request drops an id this roadmap cites.

Source independence: changed passages only; none changed since `90aa369`, so 0 passages compared; largest share CG18; contents not compared, since the change adds, removes or reorders no layer.

Research link: the roadmap's headline targets are the conditional modularity-lifting theorems of Calegari–Geraghty (2018), §9 and Theorem 9.19, used by Calegari–Geraghty–Harris (2020); §3.9 is their Lemma 9.6 under the residual hypothesis alone. Rests on the README and on CG18 as read.

## Not verifiable

- The description's split of the 95 citations into 84 of new units and 11 of sections on `main`, and its count of 27 consumer roadmaps, were checked only through the totals (116 slugs removed in 27 READMEs), not roadmap by roadmap.

## Source issues

- **Misprint** in CG18 at Lemma 9.6 (proof), published p. 416: the source says the composite of the two degeneracy maps has determinant T_x² − (1 + N(x))²; it should be (N(x) + 1)² − T_x², the determinant of the displayed matrix; affects nothing.

## For the human reviewers

- none
