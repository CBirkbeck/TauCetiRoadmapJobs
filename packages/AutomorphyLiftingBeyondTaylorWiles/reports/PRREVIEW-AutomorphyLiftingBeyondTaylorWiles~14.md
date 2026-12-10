# Review of AutomorphyLiftingBeyondTaylorWiles (pull request #4856 at 146eab3)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `cb1d41f` (0 lines), so this round read the pull request's title and description against the folder's change and re-resolved the one citation that change rests on, ArithmeticLocallySymmetricSpaces ALS.6.5, at this head. The title and the quoted part of the description agree with what the folder does (one declared gap becomes a citation of the new unit ALS.6.5; nothing is removed or renumbered). There are no findings and no small corrections; one format note, carried over, does not block. Nothing is left for a human to decide beyond the final approval.

## N01 — Line-number locators remain throughout the README

Carried over from the previous review. The README gives locators of the form "CG18 line N" beside the theorem and printed page on 43 lines (for example in the locator paragraph of §2.8, line 759). They point at lines of a text extraction a reader does not have; the theorem number and printed page next to each suffice. The text is the one on `main`, so this is for a separate pull request.

## Previous findings

- none: the previous report (at `cb1d41f`) had no finding and no small correction.
- N01 of that report — not repaired: the folder is unchanged; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.8 (cites ALS.6.5): degrees outside [q₀, q₀+l₀] | (n,F) = (2, imaginary quadratic), (3, ℚ), (2, CM quartic) | d=3, (q₀,l₀)=(1,1): outside {0,3}; d=5, (2,1): {0,1,4,5}; d=6, (2,2): {0,1,5,6} = {0,1,d−1,d} | holds; needs H⁰, H¹ at m and m^*, which ALS.6.5 gives |
| ALS.6.5 as cited: Hecke action on H⁰ and Eisenstein polynomial | n=2, χ=1; n=3, i=1; Gaussian identity at n=2 | [2,1]_q = 1+q, polynomial (X−1)(X−q); [3,1]_q = 1+q+q²; (1+t)(1+qt) = 1+(1+q)t+qt² both sides | holds; Eisenstein, so non-Eisenstein m kills H⁰ |
| ALS.6.5 hypotheses against the use in §2.8(2) and the contract sentence | (3,ℚ), (2, CM quartic); p>n unramified; m, m^∨ | ALS.6.5 assumes exactly these, non-neat levels included, coefficients k, and covers the dual ideal of ALS.5a.4 | hypotheses cover the use; dévissage to O/ϖᵃ is §2.6 here |

Rows for untouched statements stand as in the previous review, of `cb1d41f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.8, Layer 2 Dependencies, Scope and ownership, supplier contracts (ArithmeticLocallySymmetricSpaces, KTheoryLowDegrees) | ArithmeticLocallySymmetricSpaces ALS.6.5 | yes, at this head (added by this pull request; untouched since `cb1d41f`) | yes | H⁰ = H¹ = 0 after localisation at a non-Eisenstein ideal of Galois type, for (3,ℚ) and (2, CM quartic), p>n unramified, also at the dual ideal |

- Change since `cb1d41f`: 0 lines in the folder; outside it, ArithmeticLocallySymmetricSpaces changed only in ALS.0.1 (the Cartan-involution record lines), not in ALS.6.5 or any section this roadmap cites.
- Seeded sample: no sampled section lies in a changed passage (there is none); §2.3 is used by §2.8, whose row is above.
- Cross-roadmap citations resolved at this head: 1 (ALS.6.5, statement, route and needs line read); source locators checked: 0 (no changed passage).
- Record: against `main` the folder's change is the 14 lines (7 insertions, 7 deletions) that replace `gap:congruence-character-localized-h1` by ALS.6.5; no heading, layer, item or declaration removed. Eight inherited gap slugs remain, each with its contract, as on `main`.
- The diff outside the pull request's 37 roadmap folders is empty.
- Dependency check: `depcheck: 34 roadmaps, 171 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head. `lake env lean` on `Suggested.lean`: exit 0, no output; the file declares nothing (its docstring names each headline and the carrier it lacks), so no `#check @name` comparison and no one-tactic probe applied.
- Pull-request text: title and the quoted part of the description read against the folder's change. "58 gap declarations become ordinary citations: 53 of the new units" covers this folder's one citation; the table of new units lists §ALS.6.5; "README files (37) and four Lean files" matches the diffstat (41 files); KTheoryLowDegrees as a first-time supplier of ArithmeticLocallySymmetricSpaces matches the needs line of ALS.6.5. No sentence is contradicted by this folder, and the folder removes no section, declaration or supplier that the text would have to state.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure and GlobalGaloisDeformations as in the previous review (the folder is unchanged), and ArithmeticLocallySymmetricSpaces ALS.6.5 at this head; shared object: the localized H⁰/H¹ vanishing (owner ArithmeticLocallySymmetricSpaces ALS.6.5), cited and not restated. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; none changed since `cb1d41f`, so 0 passages compared; largest share CG18; contents not compared, since the change adds, removes or reorders no layer.

Research link: the roadmap's headline targets are the conditional modularity-lifting theorems of Calegari–Geraghty (2018), §9 and Theorem 9.19, used by Calegari–Geraghty–Harris (2020); §3.9 is their Lemma 9.6 under the residual hypothesis alone. Rests on the README and on CG18 as read.

## Not verifiable

- The part of the description after the cut of the quoted text was not read; it is outside this check.

## Source issues

- **Misprint** in CG18 at Lemma 9.6 (proof), published p. 416: the source says the composite of the two degeneracy maps has determinant T_x² − (1 + N(x))²; it should be (N(x) + 1)² − T_x², the determinant of the displayed matrix; affects nothing.

## For the human reviewers

- none
