# Review of AutomorphyLiftingBeyondTaylorWiles (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `05a3627` (0 lines), so this round read the pull request's title and description as they now stand (187 closed declarations, 106 new units in 27 suppliers, 51 README files, fifteen Lean files) against the folder's change and against this head, and resolved again the one citation that change rests on, ArithmeticLocallySymmetricSpaces ALS.6.5. The text agrees with what the folder does: one declared gap becomes a citation of the new unit ALS.6.5, and nothing is removed or renumbered. There are no findings and no small corrections; two format notes, on text that is the same on `main`, do not block. Nothing is left for a human to decide beyond the final approval.

## N01 — Line-number locators remain throughout the README

Carried over from the previous review. The README gives locators of the form "CG18 line N" beside the theorem and printed page on 46 lines (for example in the locator paragraph of §2.8 and in the three entries of the References). They point at lines of a text extraction a reader does not have; the theorem number and printed page next to each suffice. The text is the one on `main`, so this is for a separate pull request.

## N02 — Eight supplier contracts are still declared as gaps, as on `main`

The README keeps eight statements it asks of suppliers without a section to cite (localized range and duality, and localized perfect models, in ArithmeticLocallySymmetricSpaces; simultaneous Hecke finiteness in IntegralHeckeAndGaloisDeterminants; the big-image Taylor–Wiles places in GlobalGaloisDeformations; completed products of character rings and paired cohomology-action patching in DeformationAndDerivedPatchingAlgebra; proper support in AutomorphicSpectralTheory; fixed-exponent descent at a tame place in CompletedCohomologyPartII). This pull request did not introduce them and they do not block; each would be closed as the ninth was here, by a new section at the end of the supplier's layer and a citation, or by a section of this roadmap where the statement is special to it.

## Previous findings

- none: the previous report (at `05a3627`) had no finding and no small correction.
- N01 of that report — not repaired: the folder is unchanged; written again above as N01.
- N02 of that report — not repaired: the eight declared gaps stand as on `main`; written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.8 (cites ALS.6.5): degrees outside [q₀, q₀+ℓ₀] | (n,F) = (3, ℚ), (2, CM quartic) | (3,ℚ): d = 8−3 = 5, ℓ₀ = 1·⌊2/2⌋ = 1, q₀ = 2, outside = {0,1,4,5}; (2,CM): d = 2·3 = 6, ℓ₀ = 2·1 = 2, q₀ = 2, outside = {0,1,5,6} | both are {0,1,d−1,d}: H⁰, H¹ at m and m^* (ALS.6.5) plus duality cover them |
| ALS.6.5 as cited: Gaussian binomial identity and Hecke polynomial on H⁰ | n=2, q=3; n=3, q=2 (χ trivial) | (1+t)(1+3t) = 1+4t+3t², and [2,1]₃ = 4, 3·[2,2]₃ = 3; (1+t)(1+2t)(1+4t) = 1+7t+14t²+8t³, and [3,1]₂ = 7, 2·[3,2]₂ = 14, 8·[3,3]₂ = 8 | agree; roots 1, q, …, q^{n−1}, so the eigensystems on H⁰ are Eisenstein |
| Description, counts against this head | files in the diff against the merge base; the arithmetic of the title | 66 files = 51 `README.md` + 15 `Suggested.lean`, in 51 folders, all under `TauCetiRoadmap/`; 140 + 47 = 187; 107 + 33 = 140 | agrees with title and prose |

Rows for untouched statements stand as in the previous review, of `05a3627`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.8, Layer 2 Dependencies, Scope and ownership, supplier contracts (ArithmeticLocallySymmetricSpaces, KTheoryLowDegrees) | ArithmeticLocallySymmetricSpaces ALS.6.5 | yes, at this head (added by this pull request) | yes | H⁰ = H¹ = 0 after localisation at a non-Eisenstein ideal of Galois type, for (3,ℚ) and (2, CM quartic), p>n unramified, every level, neat or not, also for the dual ideal, with the Hecke action on H⁰ explicit |

- Change since `05a3627`: 0 lines in the folder. The README of ArithmeticLocallySymmetricSpaces changed by one line since then, in the wording of ALS.4.14's proof sentence, not in ALS.6.5; ALS.6.5 was read again at this head; KTheoryLowDegrees §11.6 heading present.
- Seeded sample: no sampled section lies in a changed passage (there is none); §2.8 is the changed text's citing section, and its row is above.
- Cross-roadmap citations resolved at this head: 2 (ALS.6.5, KTheoryLowDegrees §11.6); source locators checked: 0 new (venue lines of CG18, CGH20 and KT17 read for the scope check).
- Record: against `main` the folder's change is 14 lines (7 insertions, 7 deletions) that replace the declared gap on localized H⁰/H¹ by ALS.6.5 (seven occurrences at this head); no heading, layer, item or declaration removed. Eight inherited gap slugs remain, as on `main`.
- The pull request's diff against its merge base: 66 files in 51 folders, all under `TauCetiRoadmap/`; nothing outside the roadmap folders.
- Dependency check: `depcheck: 42 roadmaps, 152 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head. `lake env lean` on `Suggested.lean`: exit 0, no output; the file declares nothing (its docstring names each headline and the carrier it lacks), so no `#check @name` comparison and no one-tactic probe applied.
- Pull-request text (the title and the description as far as quoted to this review; the remainder was outside this check): title "Close 187 …" = 140 citations + 47 closed by statements of the consumer; "51 README files and fifteen Lean files" matches the diff, and this folder's `Suggested.lean` is not among the fifteen; this folder's change is one of the 107 citations of new units. No sentence read is contradicted by this folder, and the folder removes no section, declaration or supplier that the text would have to state.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure and GlobalGaloisDeformations as in the previous review (the folder is unchanged), and ArithmeticLocallySymmetricSpaces ALS.6.5 at this head; shared object: the localized H⁰/H¹ vanishing (owner ArithmeticLocallySymmetricSpaces ALS.6.5), cited and not restated. One other open pull request changes this roadmap (the marking of core roadmaps); the two heads merge cleanly. No open pull request drops an id this roadmap cites. The ids that this pull request and another open one both add (in AutomorphicLFunctionsAndLocalFactors and IgusaVarietiesAndTorsionConcentrationPartII) are not cited by this roadmap.

Source independence: changed passages only; none changed since `05a3627`, so 0 passages compared; largest share CG18; contents not compared, since the change adds, removes or reorders no layer.

Research link: the roadmap's headline targets are the conditional modularity-lifting theorems of Calegari–Geraghty (2018), §9 and Theorem 9.19, used by Calegari–Geraghty–Harris (2020); §3.9 is their Lemma 9.6 under the residual hypothesis alone. Rests on the README and on CG18 as read.

Scope: mainstream mathematics — number theory (automorphy lifting). Headlines are carried by Calegari–Geraghty, Invent. Math. 211 (2018), venue and DOI read on the article's first page; Khare–Thorne and Calegari–Geraghty–Harris read as arXiv texts. No cited author matches the pull request's author. The revision adds no section, target or source.

## Not verifiable

- The description's list of the 106 new units, its count of 29 consumer roadmaps and its split 107 + 33 were checked only through the totals and through this folder's own change, not roadmap by roadmap; the part of the description beyond what was quoted to this review was not read.

## Source issues

- **Misprint** in CG18 at Lemma 9.6 (proof), published p. 416: the source says the composite of the two degeneracy maps has determinant T_x² − (1 + N(x))²; it should be (N(x) + 1)² − T_x², the determinant of the displayed matrix; affects nothing.

## For the human reviewers

- none
