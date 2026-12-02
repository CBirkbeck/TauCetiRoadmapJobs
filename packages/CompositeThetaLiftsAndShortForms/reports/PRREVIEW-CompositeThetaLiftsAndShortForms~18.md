# Review of CompositeThetaLiftsAndShortForms (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `3bbfe1e`. The two lines rename "the seesaw identity" to "the chain identity", in the Summary and in the list of what this roadmap does not own. Both now agree with ThetaLiftChainsAndTheSeesawIdentity at this head (3.20 and its Layer 3 are retitled "The chain identity", and its scope lists the chain identity as its own), and no other use of the old name remains in the folder. Accepted with no findings, one small correction and two format notes, none blocking. The small correction is that the Summary sentence the change rewords names the input of the chain identity as "the Poincaré series" of a source form; 3.20 is stated for its image under the Poincaré map, which is the projection of a Poincaré series. Both format notes are in untouched text and are carried over from the previous review. The scope and licence questions about the formal proof that the family follows remain for the human reviewers.

## C01 — The reworded Summary sentence names the input of the chain identity as "the Poincaré series" of `φ`, but 3.20 is stated for the image of `φ` under the Poincaré map.

This change rewords the sentence at lines 8–11 of the Summary. This family's renaming keeps standard names for standard objects, so the sentence would mislead a reader who takes "the Poincaré series" in its standard sense. At this head, ThetaLiftChainsAndTheSeesawIdentity 3.20 is the identity `Θ_ϑ(𝒫_{g,t}φ) = c·comp_ϑ(Ψ)(φ)`, where `𝒫` is the Poincaré map of its 2.19 (a Riesz representative on the forms of principal level). By its 4.2 (c), `𝒫_{g,t}φ = pr_𝒜(Poin(𝔣_φ))` is the orthogonal projection to `𝒜(Y_0)` of the Poincaré series `Poin(𝔣_φ)`. The two agree only when `Poin(𝔣_φ)` is almost everywhere a form in `𝒜(Y_0)`. The lower chain `Θ_ϑ` is defined on forms of principal level (5.5 here, line 1461).

The smallest repair would be to write "of the image under the Poincaré map (the projection of a Poincaré series to the forms of principal level) of a ramified source form `φ`" in place of "of the Poincaré series of a ramified source form `φ`" (line 9). The family index's reworded sentence (`TauCetiRoadmap/ShortGRH/README.md`, line 135) has the same phrase.

## N01 — Untouched text: the *Origin:* line of 6.1 uses none of the forms the family index prescribes.

Line 1556. The phrase "this roadmap's own formulation:" would fit; OneSidedPrimeSumBoundsAndAdmissibleData §7.3 and ThetaLiftChainsAndTheSeesawIdentity 4.1 use it for sections of the same kind.

## N02 — Untouched text: in the *Needs:* line of 6.1 and in the contract from OneSidedPrimeSumBoundsAndAdmissibleData, `N` names a submodule.

Lines 1608–1609 and 1671. Elsewhere in this README `N` is the level prime. Writing `M′`, as the statement of 6.1 does, would avoid the clash.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Summary, lines 8–11 (changed): the chain identity writes the `m`-fold chain of the image of `φ` as a nonzero constant times `B_ϑ φ` | supplier 3.20 at head; counts of lifts | head 3.20: `c ∈ ℂ^×`, one `c` per `(g, t)` for all twists, `Ψ` per twist, `φ ∈ 𝒮_X^ram`; `Y_0→⋯→Y_m` and `X_0→⋯→X_m`: `m` arrows each | name, constant and counts agree; input named loosely (C01) |
| Supplier 3.20, the statement the changed text cites: dependence of `c` on `t` | `t ↦ λt`, `λ ≠ 0`; `t = 0` | 2.19 (a): `𝒫_{g,λt} = λ𝒫_{g,t}`, so `c_{g,λt} = λc_{g,t}` with the same `Ψ`; at `t = 0` the left side is `0`, matched by `Ψ = 0` | consistent with "nonzero constant", "neither side asserted nonzero" |
| Supplier 4.2 (c) against "the Poincaré series of `φ`" | `Poin(𝔣_φ)` in `𝒜(Y_0)` or not | `𝒫φ = pr_𝒜 Poin(𝔣_φ)`; equal to `Poin(𝔣_φ)` only if `Poin(𝔣_φ)` is a.e. in `𝒜(Y_0)` | C01 |
| Not owned here, line 1649 (changed): "the lower chain and the chain identity: ThetaLiftChainsAndTheSeesawIdentity" | supplier at head | supplier: Owned here, line 2076 "The chain identity … (Layer 3)"; heading 3.20 "The chain identity" (line 1761) | agrees |
| Residual uses of the old name | "seesaw" in folder, base and head | base: 41 occurrences, 2 not in the roadmap name; head: 39, all in `ThetaLiftChainsAndTheSeesawIdentity` | renaming complete |
| Other uses of "chain identity" | all READMEs on main and at open heads | RowTowerAndRallisIdentities 5.6 (open, another family): the adjoint identity of a descent, a different object; unrelated "cochain identity" hits | no second owner |
| Description: "changes names only"; "No statement, hypothesis, formula, section number or citation in a dependency statement" | folder diff | 2 lines; no *Needs:* line, heading or locator changed | correct for this folder |
| Description: "Fifteen headings are retitled"; "The family index follows in three places"; "five `Suggested.lean` … only module docstrings" | PR diff since `3bbfe1e` | 15 headings removed and 15 added; index: 3 hunks; 5 Lean files, every changed line before the end of the module docstring (lines 44, 47, 36, 29, 42) | correct |

- Source locators checked against the text: none. The two changed lines carry no locator, and the seeded targets lie in text the change neither touches nor affects.
- Library declarations opened: none. `Suggested.lean` declares nothing (an empty namespace), so there were no signatures to compare and no one-tactic probe to run. Its docstring names the three headlines (4.9, 5.4, 5.7) as not statable, with the carriers they lack.
- Cross-roadmap citations resolved (5): ThetaLiftChainsAndTheSeesawIdentity 2.19, 3.20, 4.2 and its scope (lines 1201, 1761, 1924, 2076); OneSidedPrimeSumBoundsAndAdmissibleData 5.2 (§3.20 cited as "the chain identity", line 1005). None of the sections this README cites in Layers 1–6 changed in the supplier: its changed hunks are in its Summary, Layers 3–4 and its scope.
- The record: the merge-base README and the head both have 6 layers; 0 headings removed or retitled; no item changed.
- Automatic checks: all of the worker's checks pass at this head. A hand run of the gate without the pull request's folder list flags only the 15 files of its own sibling folders and family index, which the brief names as the pull request's own. Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and no output; the file has a single `import Mathlib`.
- Changes outside the folder: none beyond the nine sibling folders and the family index that the pull request owns.
- Overlap check: read ThetaLiftChainsAndTheSeesawIdentity and OneSidedPrimeSumBoundsAndAdmissibleData (at this head), the ShortGRH index, and LocalGainOfThetaChains (open). The one object the change names, the chain identity, is owned by ThetaLiftChainsAndTheSeesawIdentity (Layer 3, 3.20) and cited as such here and by OneSidedPrimeSumBoundsAndAdmissibleData. LocalGainOfThetaChains states nothing about it. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages compared, citing no source at a locator: both are the roadmap's own name for a route object, and [ShortProof] calls it `seesaw_identity`; none shared. The largest share is [ShortProof], on 62 lines against 6 for the four published works. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData. This is part of the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions. Its inputs adapt Stepanov's method (Bombieri 1973), Borel 1963, Green 1980 and Benson–Doty 2009. This line rests on the README and its References.

## Not verifiable

- The seeded targets (1.1, 1.8, 2.3, 2.6, 2.9, 2.11, 3.1, 3.7, 4.4, 4.5, 4.6, 5.1, 5.3, 5.5, 5.6) lie in text the change neither touches nor affects. Under the rules of a review of the change, they were not re-checked.
- The description's count for the GRH target list (102 areas, 149 roadmaps, 2,705 items) concerns the umbrella files, not this folder, and was not recomputed.

## Source issues

- none

## For the human reviewers

- Scope: 62 lines of the README cite [ShortProof], against 6 for published works. [ShortProof] is an unpublished formal Lean proof in a GitHub repository (`lsernau/grh-lean`, commit `72fead1`), the route this family follows. The four published works are cited for adapted lemmas only.
- Licence: in earlier rounds, files of that repository were read through the sources service as its owner's page. The repository's licence was not checked.
- Naming: after this change, the supplier titled "theta lift chains and the seesaw identity" calls its main identity "the chain identity" and says that it is not the seesaw identity. The description leaves renaming the folder to the reviewers.
