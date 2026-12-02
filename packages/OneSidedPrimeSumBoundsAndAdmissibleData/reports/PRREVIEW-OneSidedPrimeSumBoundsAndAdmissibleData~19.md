# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3415 at 59c91a9)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `14d8d67` (0 lines), so this round read the pull request's title and description, which gained a bullet on 5.1 (2) of IdelicReciprocityCountsAndCyclotomicClassGroups, against this head. What they say of this folder (the seesaw identity of ThetaLiftChainsAndTheSeesawIdentity §3.20 becomes "the chain identity", names only) is what the seven changed lines against the merge base show, and the description's counts for the whole change (five corrected passages, fifteen retitled headings, four places in the family index, five `Suggested.lean` files changed in module docstrings only) were recounted at this head and hold. No finding and no small correction; six format notes, none blocking, all carried from the previous review; two points are left to the human reviewers.

## N01 — The symbol `c_ss` keeps the abbreviation of the name the change retires

The notation table (line 128) and 5.2 (line 1005) call `c_ss` "the constant of the chain identity", so nothing in the README explains the subscript. It is [ShortProof]'s notation (`New.Data.seesawConst`). You could add "(written `c_ss` as in [ShortProof], `New.Data.seesawConst`)" to the table entry, or rename the symbol; it occurs only in this README.

## N02 — Untouched text: README 7.4 (e), line 1518, reuses `C_q` for an arbitrary constant

In (d) `C_q` is the constant that the item produces. The hypothesis of (e), `|R_q(y)| ≤ C_q·y^{β−1}` for all large `y`, is meant for any constant; "for some constant `C`" would say so.

## N03 — Untouched text: the module docstring of `Suggested.lean` does not mention Layer 7

The docstring lists, layer by layer, what the file does not state and is silent on the comparisons of Layer 7. One line for Layer 7 would complete the list.

## N04 — Untouched text: README 3.7, line 797, gives the letter `m` two meanings within three lines

The modulus `q₀d` is "written `m` there"; the next sentence uses `m` for the rank of the data. "Its modulus" for the first `m` would remove the clash.

## N05 — Untouched text: the *Needs:* line of 6.2, line 1153, cites a supplier section for a step the method takes from 0.2

It ends with RiemannHypothesisStatementsAndConsequences §8.4a "for the value of the constant"; the method obtains that value from the transform of 0.2, whose own *Needs:* line already names §8.4a.

## N06 — The family index keeps the wording that the description says the pull request corrects elsewhere

The description says that the Summary of CompositeThetaLiftsAndShortForms no longer says the chain of lifts is applied to "the Poincaré series" of a source form, since ThetaLiftChainsAndTheSeesawIdentity §3.20 applies it to the image under the Poincaré map `𝒫_{g,t}`. The family index, in a sentence this pull request rewords (`TauCetiRoadmap/ShortGRH/README.md`, lines 134–135), still reads "the chain `Θ_ϑ` applied to the Poincaré series of a ramified source form". The index introduces the map two lines earlier, so the sentence can be read correctly; "applied to the image of a ramified source form under the Poincaré map" would match §3.20 and this README's 5.2 (line 1006, `ι_ξ(𝒫φ)`).

## Previous findings

The previous review, of `14d8d67`, accepted the folder with no finding and no small correction; there is nothing to repair. Its six format notes stand in unchanged text and are N01–N06 here, each read again at its line.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 5.2, `c_ss` bullet (lines 1005–1008), against ThetaLiftChainsAndTheSeesawIdentity §3.20 at this head (heading at line 1761; that README unchanged since `14d8d67`) | quantifier order; `ξ = 1` | Supplier: one `c ∈ ℂ^×` per `(g, t)`, for all twists. README: `ι_ξ(𝒫φ) = c_ss·B_ξ(Ψ)φ`; at `ξ = 1`, `ι_1(c_ss^{−1}𝒫φ) = B_1(Ψ)φ`, `c_ss ≠ 0`. | agree |
| Description, row "the seesaw identity (3.20) → the chain identity … OneSidedPrimeSumBoundsAndAdmissibleData" | folder diff against the merge base | 7 lines changed: six "the seesaw identity" → "the chain identity", one "the seesaw constant" → "the constant of the chain identity"; 0 formulas, headings, locators, Lean lines | as described |
| Description, "five passages that it corrects (the last five bullets below)" | the bullets and the diff | Composite Summary; Determinants 5.9; Norms docstring 7.3 (c) → (b); Idelic docstring with 10.1 (1); Idelic 5.1 (2): 5 bullets, each found in the diff | 5 = 5 |
| Description, new bullet on Idelic 5.1 (2) | that README at this head against the merge base | one clause added, "When the image of `Γ` in `G_{ℚ_p}` is open, a lattice in a class is potentially crystalline"; the argument after it rewrapped only | as described |
| Description, "Fifteen section headings are retitled, and so is the title" | added heading lines of the diff | 15 `##`/`###` headings, 1 README title (and its `Suggested.lean` docstring title) | 15 = 15 |
| Description, "The family index follows in four places" | diff of the index | lines 134–135, the layer guide's "chain identity", the Crystalline title, "value-field modules" in its entry | 4 = 4 |
| Description, "in the five `Suggested.lean` files that change, only module docstrings do" | diff of `*/Suggested.lean` | 5 files, 12 lines each side, every one docstring prose; 0 declarations | holds |
| Record against the merge base | layers | 8 layers at both; 0 removed, retitled or added | kept |
| Headlines 0.2, 6.2 (c), 6.3 conditional (`Suggested.lean`, unchanged) | elaboration at this head | three `declaration uses sorry` warnings (lines 83, 97, 106), nothing else | stated |

The rows for the untouched statements stand as in the previous review, of `14d8d67`.

- Seeded sample: the folder has no changed passage, so none of the fifteen sampled targets falls in changed text; they stand as in the earlier reviews.
- Cross-roadmap citations resolved at this head: ThetaLiftChainsAndTheSeesawIdentity §§2.19, 3.20; IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (line 729 here; the one supplier README changed since `14d8d67`, in its Layer 5 only, which this README does not cite).
- Remaining "seesaw" in this folder: the supplier's roadmap name and `New.Data.seesawConst` (line 1023); no "Kisin module" or "odd classes".
- Overlap check: read ThetaLiftChainsAndTheSeesawIdentity (head), CompositeThetaLiftsAndShortForms (head) and the ShortGRH index (head); the identity of §3.20 with its constant is owned by ThetaLiftChainsAndTheSeesawIdentity, as this README's "Not owned here" says; nothing else shared. No other open pull request changes this roadmap; it drops no id and cites none that an open pull request drops.
- Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. The pull request changes 16 files, all in the ShortGRH family's folders and index.
- Source independence: changed passages only; the folder has none since `14d8d67`, so 0 passages compared this round; largest share of the locators [ShortProof], not recounted; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, reached by the route of [ShortProof] with Landau's theorem (Landau 1905); Layer 7 ties the route's remainders to the explicit formula for Riesz sums, Arakelov degrees and Weil heights. Rests on the README's overview and References.

## Not verifiable

- The description's count of the generated GRH target list (102 areas, 149 roadmaps, 2,705 items): the list is generated outside this folder and was not regenerated here.
- The untouched sampled targets and the negative statements about [ShortProof] in Layer 7 were not read again in this round.

## Source issues

- none

## For the human reviewers

- Scope: the route follows [ShortProof], a Lean formalization in a public repository (folder `grh` of lsernau/grh-lean at `72fead1`); the README cites no refereed publication for the route itself.
- The description leaves to the reviewers whether to rename the folder ThetaLiftChainsAndTheSeesawIdentity; this README, lines 48–49, reads "`ThetaLiftChainsAndTheSeesawIdentity` (… the chain identity)".
