# Review of CompositeThetaLiftsAndShortForms (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `3bbfe1e`. The two changed lines replace "the seesaw identity" by "the chain identity", once in the Summary and once in the list of what this roadmap does not own; both were read against ThetaLiftChainsAndTheSeesawIdentity at this head, whose Layer 3 and 3.20 carry the new title and whose scope lists the chain identity as its own, and no other use of the old name remains in the folder. Accepted with no findings, one small correction and two format notes, none blocking; the head is the one the previous review read, so its three remarks stand unrepaired. The small correction is that the reworded Summary sentence calls the input of the chain identity "the Poincaré series" of a source form, where 3.20 takes its image under the Poincaré map, the projection of a Poincaré series. The scope and licence questions about the formal proof the family follows are left to the human reviewers.

## C01 — The reworded Summary sentence gives the input of the chain identity as "the Poincaré series" of `φ`; 3.20 is stated for the image of `φ` under the Poincaré map.

A reader who takes "Poincaré series" in its standard sense, as this family's renaming now invites for every standard name, gets the wrong object on the left of the identity. At this head ThetaLiftChainsAndTheSeesawIdentity 3.20 (line 1761) reads `Θ_ϑ(𝒫_{g,t}φ) = c·comp_ϑ(Ψ)(φ)`, with `𝒫` the Poincaré map of its 2.19 (line 1201), a Riesz representative in the forms of principal level `𝒜(Y_0)`; its 4.2 (c) (line 1986) gives `𝒫_{g,t}φ = pr_𝒜(Poin(𝔣_φ))`, the orthogonal projection of a Poincaré series, and the supplier's own summary (line 54) says "the orthogonal projection … of a Poincaré series". The two objects agree only when `Poin(𝔣_φ)` already lies in `𝒜(Y_0)`, which nothing asserts.

The smallest change, in the Summary at lines 9–10: "of the image under the Poincaré map (the projection of a Poincaré series to the forms of principal level) of a ramified source form `φ`" in place of "of the Poincaré series of a ramified source form `φ`". The family index has the same phrase in the sentence this pull request rewords (`TauCetiRoadmap/ShortGRH/README.md`, line 135).

## N01 — Untouched text: the *Origin:* line of 6.1 uses none of the five forms the family index prescribes.

`README.md` line 1556 ("the reading of 4.8 and 4.9 (d) on the standard notions; not part of the formal proof"). The index (line 200) lists five forms; "this roadmap's own formulation:" would fit.

## N02 — Untouched text: in the *Needs:* line of 6.1 and in the contract from OneSidedPrimeSumBoundsAndAdmissibleData, `N` names a submodule.

`README.md` lines 1608–1609 and 1670. Everywhere else in this README `N` is the level prime; `M′`, which the statement of 6.1 uses, would avoid the clash.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Summary, lines 8–11 (changed): the chain identity writes the chain of `m` lifts of the image of `φ` as a nonzero constant times `B_ϑ φ` | supplier 3.20 at head; count of lifts on each side | 3.20: `c ∈ ℂ^×`, chosen per `(g, t)` before `ϑ`; `φ ∈ 𝒮_X^ram`; `Y_0→⋯→Y_m` and `X_0→⋯→X_m` have `m` arrows each | name, constant, domain and counts agree; input named loosely (C01) |
| Supplier 3.20 (cited by the changed text): the constant under `t ↦ λt`, and `t = 0` | `λ ≠ 0`; `t = 0` | 2.19 (a): `𝒫_{g,λt} = λ𝒫_{g,t}`, so left side scales by `λ`; `t = 0`: left side `0`, matched by `Ψ = 0`, `c` any unit | consistent with "nonzero constant"; neither side claimed nonzero |
| "the Poincaré series of `φ`" against supplier 4.2 (c) | `Poin(𝔣_φ) ∈ 𝒜(Y_0)` or not | `𝒫φ = pr_𝒜 Poin(𝔣_φ)`; equals `Poin(𝔣_φ)` only in the first case | C01 |
| Not owned here, line 1649 (changed): "the lower chain and the chain identity: ThetaLiftChainsAndTheSeesawIdentity" | supplier's scope and headings at head | Owned there: line 2076 "The chain identity and the unfolding that proves it (Layer 3)"; headings at 1232 and 1761 | agrees |
| Residual uses of the old name in the folder | count of "seesaw", base and head | base 41, head 39; at head 0 outside the roadmap name `ThetaLiftChainsAndTheSeesawIdentity` | renaming complete here |
| "chain identity" as a name elsewhere | READMEs on main and at open heads | on main: MorseNovikov, Polylogarithms, SobolevMapsBetweenManifolds, PadicDifferentialEquationsAndRigidCohomology use the words for chain-rule or chain-complex identities, different objects | no second owner |
| Description: "It changes names only"; no statement, section number or dependency citation changes | folder diff | 2 lines replaced; no heading, `*Needs:*` line, locator or Lean line touched; 6 layers at base and head | correct for this folder |
| Description's table row: seesaw identity (3.20) → chain identity, "…; CompositeThetaLiftsAndShortForms" | folder diff; index diff | both changed lines are that renaming; index hunk at line 135 and 277 likewise | correct |

- Previous review (same head): it had no findings; its small correction and two format notes are not repaired, since nothing changed, and are carried here as C01, N01, N02 after re-reading each passage.
- Source locators checked against the text: 0. The changed lines carry no locator, and none of the fifteen seeded targets lies in changed or affected text.
- Library declarations opened: 0. `Suggested.lean` declares nothing (an empty namespace after one `import Mathlib`); its docstring names the three headlines (4.9, 5.4, 5.7) as not statable with the carriers they lack. No signature comparison or one-tactic probe applies.
- Cross-roadmap citations resolved: 5 (ThetaLiftChainsAndTheSeesawIdentity 2.19, 3.20, 4.2 (c) and its scope, at lines 1201, 1761, 1986, 2076; OneSidedPrimeSumBoundsAndAdmissibleData 5.2, line 1005, which cites §3.20 as "the chain identity").
- The record: 6 layers at the merge base and at the head; 0 headings removed, retitled or added; no item changed.
- Automatic checks: all of the worker's checks pass at this head. Dependency check: `depcheck: 32 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and prints nothing.
- Changes outside the folder: none beyond the nine sibling folders and the family index, which are the pull request's own.

Overlap check: read ThetaLiftChainsAndTheSeesawIdentity, OneSidedPrimeSumBoundsAndAdmissibleData and the ShortGRH index (at this head); LocalGainOfThetaChains (open) was searched for the renamed object and states nothing about it. The one object the change names, the chain identity, is owned by ThetaLiftChainsAndTheSeesawIdentity (Layer 3, 3.20) and cited from here. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages compared, neither citing a source at a locator (the new name is the roadmap's own; [ShortProof] calls the object `seesaw_identity`), none shared; largest share [ShortProof], as in the previous review (62 lines against 6 for the four published works, not recounted). No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData, part of the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions; inputs adapt Stepanov's method (Bombieri 1973), Borel 1963, Green 1980, Benson–Doty 2009. Rests on the README and its References.

## Not verifiable

- The seeded targets (1.1, 1.4, 1.9, 2.1, 2.2, 2.5, 2.11, 3.3, 4.3, 4.7, 4.8, 5.2, 5.5, 5.6, 5.7) lie in text the change neither touches nor affects; under the rules of a review of the change they were not checked against [ShortProof].
- The description's figures for the GRH target list (102 areas, 149 roadmaps, 2,705 items) concern the umbrella files, not this folder, and were not recomputed.

## Source issues

- none

## For the human reviewers

- Scope: the README's locators go overwhelmingly to [ShortProof], an unpublished formal Lean proof in a public repository, the route this family follows; the four published works are cited for adapted lemmas only (README, References).
- Licence: the licence of the [ShortProof] repository was not checked in this review.
- Naming: after this change the supplier titled "theta lift chains and the seesaw identity" calls its main identity "the chain identity" and says it is not the seesaw identity of the literature; the description leaves renaming the folder to reviewers.
