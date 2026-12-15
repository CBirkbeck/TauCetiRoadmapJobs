# Review of HodgeClassesForJacquetLanglands (pull request #4856 at 63d529e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 33 lines changed since `a3c0f35`, together with the pull request's title and description. The change replaces the supplier gap for the one-point rigidity of the de Rham property in §0.2 by a citation of HeckeStacksAndLocalShtukas §HS2.19, item 3, which this pull request adds; that section exists, states the rigidity used, and its hypotheses cover the use (`GL_N` over `ℤ_ℓ`, a connected smooth scheme over a finite extension of `ℚ_ℓ`). No finding; one small correction (the title counts 154 closed gaps, the description 156) and two format notes carried from the previous review, none blocking. One fact is left for the human reviewers.

## C01 — The title says 154 closed supplier gaps, the description 156

A reader cannot tell which total is meant. The title reads "Close 154 declared supplier gaps …"; the description opens with "This pull request closes 156 of these declarations", and its own parts add up to that: "130 gap declarations become ordinary citations" and "26 declarations closed by statements of the consumer", `130 + 26 = 156`. The title is the one written for an earlier head.

The smallest change is the title, "Close 156 declared supplier gaps …". I did not recount declaration by declaration: comparing the `gap:` slugs of each changed folder at the merge base and at this head gives 159 slugs gone in 27 folders, a number that also counts slugs a folder only mentions, so it bounds the total from above and does not decide between the two; the description also speaks of "28 consumer roadmaps", which is worth checking in the same pass. What the description says of this folder is right at this head: the gap `derham-local-system-cohomology` becomes a citation of the new HeckeStacksAndLocalShtukas §HS2.19, item 3, with that roadmap a new supplier, and §1.3 with `Suggested.lean` is as described.

## N01 — ClassFieldTheory's quadratic norm criterion is cited under two ids

As in the previous review: the `*Needs:*` line of §7.6 (line 1842) cites ClassFieldTheory §W.4, the Layer 7 Dependencies (line 1942) and the supplier contract still say §5.4. Both resolve; one id throughout would save the lookup.

## N02 — The two Lean theorems sit in a namespace `IsExteriorStar` that has no predicate

As in the previous review: `IsExteriorStar.comp_self` and `IsExteriorStar.map_similitude` live under `TauCetiRoadmap.HodgeClassesForJacquetLanglands.IsExteriorStar`, so `hL.comp_self` is not available as dot notation on `LinearMap.IsExteriorStar`. The statements are unaffected.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report had no finding (no R01). Its small correction C01 listed six inherited supplier gaps: one is repaired at this head, "the one-point rigidity of HeckeStacksAndLocalShtukas §HS2.19, item 3" (line 259), and the token `gap:derham-local-system-cohomology` no longer occurs; the other five are deferred (D01).
- Its format notes N01 and N02 are unchanged and written again above.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / supplier side | Result |
| --- | --- | --- | --- | --- |
| §0.2, one-point rigidity as applied (changed) | `G = GL_N`, `𝒢 = GL_N/ℤ_ℓ`, `p = ℓ`; `X` = component base-changed to `E′_w` | frames torsor of a rank-`N` lattice, `X` connected and smooth over `ℚ_ℓ`, de Rham stalk at a special point | HS2.19 item 3: pro-étale `𝒢(ℤ_p)`-torsor over smooth connected `E`-scheme, de Rham at one classical point ⇒ de Rham; `GL_N` split, reflex field `ℚ_ℓ`; `E′_w/ℚ_ℓ` finite separable, so smooth over `ℚ_ℓ` | hypotheses covered |
| §0.2, connectedness (negative control) | `Sh_K` with two components, special point on one only | README line 352: rigidity is not applied to the whole variety; each component has a special point | item 3 requires `X` connected; on a disconnected `X` one point says nothing about the other component | consistent |
| §0.2, degenerate rank | `N = 1`, `G = G_m`, torsor of bases of `ℤ_ℓ(1)` | a character sheaf, de Rham at every point | HS2.19 item 3's own example: bases of `ℤ_p(1)`, de Rham and bounded by `μ(z) = z` | agrees |
| Supplier contract paragraph for HeckeStacksAndLocalShtukas (added) | read against HS2.19 item 3 and its contract row for PadicHodgeTheory Layer 7 | "de Rham torsors being defined by the de Rham lisse sheaves of PadicHodgeTheory Layer 7" | HS contract row: Layer 7 de Rham lisse sheaves "define the de Rham torsors"; for `GL_N` the frames torsor is de Rham iff the lattice's sheaf is | agrees |
| Description sentence on this folder | gap slugs at merge base and head | "derham-local-system-cohomology … becomes a citation of HeckeStacksAndLocalShtukas, a new supplier" | slug absent at head; `### From TauCetiRoadmap.HeckeStacksAndLocalShtukas` is the one heading added; HS2.19 absent from `main`'s README | agrees |
| Title against description (C01) | totals | 154 | `130 + 26 = 156`; 159 removed slugs in 27 folders as an upper bound | disagree |

The rows for untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.2 | HeckeStacksAndLocalShtukas §HS2.19 | yes, added by this pull request at the end of its layer | yes: item 3, a torsor over a smooth connected scheme de Rham at one classical point is de Rham | verified this round; new supplier, earlier in the merge order, on `main` |
| §0.2 | PadicHodgeTheory §§3.1, 3.3, 3.6, 7.2 | yes | yes, as the contract paragraph restates (admissibility, finite extensions, character criterion, de Rham comparison) | citation unchanged; the gap token left the line |
| §0.2 | AutomorphicBundles §§0.1–0.2, 3.4–3.5, 3.7–3.8 | yes | exists; untouched by the diff, not re-read | as in earlier reviews |
| §0.2 | AutomorphicSpectralTheory §4.7 | yes | exists; untouched, not re-read | |
| §0.2 | AdelicAlgebraicGroups §§3.4, 4.3 | yes | exists; untouched, not re-read | |
| §0.2 | AutomorphicFormsOnReductiveGroups §§7.4, 7.6 | yes | exists; untouched, not re-read | |
| §0.2 | ShimuraData §§3.1, 3.3, 4.3, 4.9 | yes | exists; untouched, not re-read | |
| §0.2 | ComplexKahlerGeometry §K6.1 | yes | exists; untouched, not re-read | the gap beside it is D01 |
| §0.2 | ShimuraVarieties §§4.3, 6.7, 8.1 | yes | exists; untouched, not re-read | |
| §0.2 | ComplexComparisonPartII §C6.6 | yes | exists; untouched, not re-read | |
| §0.2 | EtaleCohomologyFoundations §§F.2.1–F.2.2, F.3 | yes | exists; untouched, not re-read | |
| §0.2 | ClassicalAdicEtaleCohomology §8.2 | yes | exists; untouched, not re-read | |
| §0.2 | MotivesAndAlgebraicCycles §7.15 | yes | exists; untouched, not re-read | |
| §0.5 | GL2AutomorphicRepresentationsAndTransfer §§R16.4.5, R17.3.1, R17.3.5–R17.3.8, R17.3.13 | yes | exists; §R17.3.13 read in the review of `1d53fcf` | unchanged since `a3c0f35` |
| §0.5 | AutomorphicFormsOnReductiveGroups §§2.6, 5.4 | yes | exists; untouched, not re-read | |
| §6.1 | GL2AutomorphicRepresentationsAndTransfer §§R16.4.4, R17.3.1, R17.4.16 | yes | exists; untouched, not re-read | |
| §6.1 | MetaplecticAutomorphicForms §§3.3, 3.16, 3.23, 3.24, 3.45, 5.6, 6.13, 6.14 | yes | exists; §3.45 read in the review of `1d53fcf` | unchanged since `a3c0f35` |
| §6.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | exists; untouched, not re-read | |
| §10.3 | GL2AutomorphicRepresentationsAndTransfer §R17.3.13 | yes | exists; read in the review of `1d53fcf` | |
| §10.3 | MotivesAndAlgebraicCycles §§2.3, 7.15 | yes | exists; untouched, not re-read | |
| §10.7 | GL2AutomorphicRepresentationsAndTransfer §§R17.3.6, R17.3.7, R17.3.13 | yes | exists; untouched, not re-read | |
| §10.7 | MotivesAndAlgebraicCycles §7.1 | yes | exists; untouched, not re-read | |
| §10.8 | GL2AutomorphicRepresentationsAndTransfer §R17.3.13 | yes | exists; untouched, not re-read | |
| §10.8 | MotivesAndAlgebraicCycles §7.15 | yes | exists; untouched, not re-read | |
| §10.9 | GL2AutomorphicRepresentationsAndTransfer §R17.3.13 | yes | exists; untouched, not re-read | |
| §10.9 | MotivesAndAlgebraicCycles §§2.2–2.3, 2.6–2.7 | yes | exists; untouched, not re-read | |

- Source locators checked against the text (1): IP23, Remark 11.10, printed p. 90 (`IP23` line 4133), cited by the new contract paragraph as "the de Rham input": the remark uses that every subquotient is de Rham at the places above `ℓ`. The seeded sample falls in the changed passages only at §0.2.
- Library declarations opened at the pin: none needed; the diff changes no Lean statement and names no declaration.
- Cross-roadmap citations resolved at this head (1 read in full, 25 resolved): HeckeStacksAndLocalShtukas §HS2.19 with its `*Needs:*` line, its source line ([PaRa24], Proposition 2.6.3, with Liu–Zhu's rigidity) and its contract row for PadicHodgeTheory Layer 7; no cross-roadmap citation of the README is unresolved.
- Record: against the merge base no layer is removed, retitled or added; one heading added (`### From TauCetiRoadmap.HeckeStacksAndLocalShtukas`); the Lean file is as at `a3c0f35`.
- Dependency check: `depcheck: 33 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. HeckeStacksAndLocalShtukas is on `main` and earlier in the merge order, and does not cite this roadmap.
- Automatic checks: all passed at this head (one note on `import Mathlib`, not a remark). Elaboration: two `sorry` warnings (lines 67, 81), nothing else; no `set_option`, no definition.
- Changes outside the folder against `main`: only the 50 other roadmap folders the pull request names as its own (51 README files, twelve Lean files, as the description says).
- Other open pull requests: the one other pull request changing this roadmap merges cleanly with this one; no cited id is dropped or defined only by an open revision; none of the ids two pull requests both add is cited by this roadmap.

Overlap check: read MetaplecticAutomorphicForms, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicLFunctionsAndLocalFactorsPartII (the results list is empty); nothing shared by the changed passages; the one-point rigidity is owned by HeckeStacksAndLocalShtukas §HS2.19 and cited, not restated, here.

Source independence: changed passages only; 2 passages compared with 1 source (the reworded sentence of §0.2 and the new contract paragraph against IP23, Remark 11.10, p. 90); none shared; largest share IP23, about 127 of 147 locators; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds toward Ichino–Prasanna (2023), Hodge classes and the Jacquet–Langlands correspondence, whose main theorem gives a Hodge class realising the correspondence on products of quaternionic Shimura varieties; the changed passage is the de Rham input of its Remark 11.10. Rests on the README's summary and IP23.

## Not verifiable

- [PaRa24], Proposition 2.6.3, the source HeckeStacksAndLocalShtukas §HS2.19 gives for the rigidity: not read in this folder's review; it belongs to that folder's own review.

## Source issues

- none

## For the human reviewers

- This acceptance relies on HeckeStacksAndLocalShtukas §HS2.19, GL2AutomorphicRepresentationsAndTransfer §R17.3.13 and MetaplecticAutomorphicForms §3.45 as they stand at this head; each is added by this pull request and assessed in its own folder's review.
