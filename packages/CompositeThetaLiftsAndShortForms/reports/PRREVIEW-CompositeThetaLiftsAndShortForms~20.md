# Review of CompositeThetaLiftsAndShortForms (pull request #3415 at 14d8d67)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of 5 changed lines since `06d5fff`, with the pull request's title and description read against this head. The one change in the folder rewrites the Summary sentence on the chain identity so that its input is the image of a ramified source form under the Poincaré map, as ThetaLiftChainsAndTheSeesawIdentity 3.20 and 4.2 (c) state it; this repairs the small correction of the previous review, and the description's account of this folder is right. Accepted with no findings, one small correction and two format notes, none blocking: the description counts three corrected passages where the head has a fourth, in a sibling folder, and the two format notes of the previous review are carried. The scope and licence questions about the formal proof the family follows are left to the human reviewers.

## C01 — The description says the pull request corrects three passages; the head corrects a fourth, in IdelicReciprocityCountsAndCyclotomicClassGroups.

A reader of the description expects every other change to be a name. The description reads "It changes names only, apart from three passages that it corrects (the last three bullets below)". At this head the module docstring of `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/Suggested.lean` also changes in substance: the bullet on the odd cocycles said they are "odd under complex conjugation" and now says "for `e > 0`, odd under complex conjugation", and 10.1 (1) of that README gains the sentence that the word *odd* refers to the condition for `e > 0`, so that `Sha_0(O, ν)` contains the homomorphisms with `z(g^c) = z(g)` as well. The definition in 10.1 (1) already carried the condition only for `e > 0`; the docstring did not.

The smallest change is to the description alone: "four passages" (and "the last four bullets"), with one more bullet after the one on NormsOfThetaLiftsAndExchangeIdentities, for instance: "In the module docstring of the `Suggested.lean` of IdelicReciprocityCountsAndCyclotomicClassGroups, the bullet on the odd cocycles now requires oddness under complex conjugation only for `e > 0`, as 10.1 (1) defines them; 10.1 (1) now says so in a sentence. The docstring required it for every `e`." What the description says of this folder (the table row on the chain identity and the bullet on the Summary) agrees with the head.

## N01 — Untouched text: the *Origin:* line of 6.1 uses none of the five forms the family index prescribes.

`README.md` line 1557 ("the reading of 4.8 and 4.9 (d) on the standard notions; not part of the formal proof"). The index (`TauCetiRoadmap/ShortGRH/README.md`, line 200) lists five forms; "this roadmap's own formulation:" would fit.

## N02 — Untouched text: in the *Needs:* line of 6.1 and in the contract from OneSidedPrimeSumBoundsAndAdmissibleData, `N` names a submodule.

`README.md` lines 1609–1610 and 1672. Everywhere else in this README `N` is the level prime; `M′`, which the statement of 6.1 uses (line 1602), would avoid the clash.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (of `06d5fff`) had no findings (no R01); its remarks are accounted for here.
- C01 of the previous report — repaired: "of the image under the Poincaré map (the orthogonal projection of a Poincaré series to the forms of principal level) of a ramified source form `φ`" (Summary, lines 9–11).
- N01, N02 of the previous report — not repaired (untouched text); carried above as format notes.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Summary, lines 8–13 (changed): the chain identity writes the chain of `m` lifts of the image of `φ` under the Poincaré map as a nonzero constant times `B_ϑ φ` | supplier 3.20 (line 1761) at this head | 3.20: `Θ_ϑ(𝒫_{g,t}φ) = c·comp_ϑ(Ψ)(φ)`, `c ∈ ℂ^×`, `φ ∈ 𝒮_X^ram`; README: image under the Poincaré map, nonzero constant, ramified `φ` | agree |
| The parenthesis "the orthogonal projection of a Poincaré series to the forms of principal level" | supplier 2.19 (line 1214), 4.2 (c) (line 1986), 2.7 (line 256) | `𝒫 : 𝒮_X → 𝒜(Y_0)`; `𝒫_{g,t}φ = pr_𝒜(Poin(𝔣_φ))`; `𝒜(Y_0)` = forms of principal level on `U(Y_0)` | agree; holds for every `g`, `t` |
| Same parenthesis when `Poin(𝔣_φ)` already lies in `𝒜(Y_0)`, and when `t = 0` | degenerate cases | first: `pr_𝒜` is the identity there, `𝒫φ = Poin(𝔣_φ)` (4.2 (c), last sentence); `t = 0`: `𝒲_φ = 0`, both sides `0` | consistent |
| Count of lifts on each side of the sentence | `Y₀ → ⋯ → Y_m`, `U(X₀) → ⋯ → U(X_m)` | `m` arrows each; supplier's "In standard terms" of 3.20 has `m` lifts `ι_j^ϑ` | agree |
| Other uses of "Poincaré" in the folder | whole README | 1 line (line 10), the changed one | nothing else to bring into line |
| Description: fifteen headings retitled, index follows in four places, five `Suggested.lean` files with docstring changes only | diff against the base | 15 `##`/`###` headings changed plus the title; 4 changed passages in the index; 5 Lean files, every changed line inside a module docstring | agree |
| Description: "three passages that it corrects" | diff against the base | Summary here, DeterminantsOfThetaLiftChains 5.9, the 7.3 locator, and the oddness clause of the Idelic docstring: 4 | C01 |

The rows for the untouched statements stand as in the previous review, of `06d5fff`.

- Source locators checked against the text: 0. The changed lines carry no locator, and none of the fifteen seeded targets lies in changed or affected text.
- Library declarations opened: 0. `Suggested.lean` is unchanged and declares nothing; its docstring names the headlines as not statable. No signature comparison or one-tactic probe applies.
- Cross-roadmap citations resolved: 4 (ThetaLiftChainsAndTheSeesawIdentity 2.7, 2.19, 3.20, 4.2 (c), at this head).
- The record: 6 layers at the merge base and at the head; no heading removed, retitled or added; 9 lines changed against the base, all in the Summary and in one scope bullet.
- Automatic checks: all of the worker's checks pass at this head. Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and prints nothing.
- Changes outside the folder: none beyond the nine sibling folders and the family index, which are the pull request's own.

Overlap check: read ThetaLiftChainsAndTheSeesawIdentity, OneSidedPrimeSumBoundsAndAdmissibleData and the ShortGRH index (at this head), and LocalGainOfThetaChains (open) as in the previous review; the one object the change names, the Poincaré map, is owned by ThetaLiftChainsAndTheSeesawIdentity (2.19, 4.2) and cited from here. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage compared with 1 text (the supplier's 2.19, 3.20 and 4.2, the roadmap family's own wording, no external source at a locator), none shared; largest share [ShortProof], as in the previous review (not recounted). No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData, part of the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions; inputs adapt Stepanov's method (Bombieri 1973), Borel 1963, Green 1980, Benson–Doty 2009. Rests on the README and its References.

## Not verifiable

- The fifteen seeded targets (1.1, 1.3, 1.4, 1.6, 1.9, 2.3, 2.7, 3.1, 4.1, 4.3, 4.4, 4.6, 4.7, 4.9, 5.5) lie in text the change neither touches nor affects; under the rules of an incremental re-review they were not checked against [ShortProof].
- The description's figures for the GRH target list (102 areas, 149 roadmaps, 2,705 items) concern the umbrella files, not this folder, and were not recomputed.
- The description's account of how the change was checked (two readers) cannot be checked from the files.

## Source issues

- none

## For the human reviewers

- Scope: the README's locators go overwhelmingly to [ShortProof], an unpublished formal Lean proof in a public repository, the route this family follows; the four published works are cited for adapted lemmas only (README, References).
- Licence: the licence of the [ShortProof] repository was not checked in this review.
- Naming: the supplier titled "theta lift chains and the seesaw identity" calls its main identity "the chain identity" and says it is not the seesaw identity of the literature; the description leaves renaming the folder to reviewers.
