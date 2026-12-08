# Review of CohomologyOfFunctorsOnTestRings (pull request #3533 at 73cfb5f)
Folder: `TauCetiRoadmap/ShortGRH/CohomologyOfFunctorsOnTestRings/`
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `2580282`: the folder is identical to the one the previous review accepted, and this round read the pull request's title and description against it. Accepted with no finding. Every sentence of the description about this folder (the retitled 3.4 and 8.3, the hypotheses and route of 8.8 (c), the move of the comparison of `ℙ^d` to 8.4, 8.2 without 5.6, the paragraph of 1.4 (a), the derivations kept in Layer 8) agrees with the head, and the description leaves no change of this folder unstated. There is no small correction and there are two format notes carried from the previous review, neither blocking. One fact is left for the human reviewers.

## N01 — Two routes re-derive facts about valuation rings of algebraically closed fields that suppliers on `main` state

The route of 8.5 (d) (i) (lines 1842–1846) proves that `Γ(Spec D, −)` is the stalk at the closed point; ArcTopologyAndDescent §6.1 states this for torsion sheaves on an aic valuation domain. The route of 8.6 (c) (lines 1928–1930) re-argues that `A_𝔭` is henselian; ClassicalAdicEtaleCohomology §6.1 states that a valuation ring whose fraction field is algebraically closed is strictly henselian. Both routes could cite those sections and keep only the steps particular to them.

## N02 — Untouched text: the route of 8.1 (a) re-argues the same henselianity

In the route of 8.1 (a), lines 1647–1649, `A_𝔭` is proved henselian from the splitting of monic polynomials; ClassicalAdicEtaleCohomology §6.1 states it. This would be for a separate pull request.

## Previous findings

The previous review, of `2580282`, had no finding, no small correction and two format notes.

- N01 (8.5 (d) (i) and 8.6 (c) re-derive supplier facts) — not repaired: "is henselian, so the map to `κ(𝔭)` from the étale `A_𝔭`-algebra of an affine open of `U` containing the point lifts to `A_𝔭`". Written again as N01.
- N02 (untouched 8.1 (a)) — not repaired: "It is henselian, since a monic polynomial over `A_𝔭` splits into linear factors". Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.8 (c), `π*(1)·η = u·c₁(O(1))`, `u` a unit (cited by the description) | `A` a valuation ring of `ℚ̄` over `p ≠ ℓ`; `N = 𝔪/ℓ♭𝔪` | `H²((ℙ¹_A)_ét, ℤ/ℓ) = H²(A)·1 ⊕ H⁰(A)·c₁ = 0 ⊕ ℤ/ℓ`; `(ℓ♭)^{1/2} ∈ 𝔪` has valuation `1/2`, elements of `ℓ♭𝔪` valuation `> 1`, so `N ≠ 0`; a non-zero element of `ℤ/ℓ` is a unit | holds |
| 8.8 (a), the map `(u, v) ↦ [1 + uv : v]` | `(0, 0)`, `(−1, 1)`, a row `(s, t)` with `t` a unit | `(1 + uv) − u·v = 1`, unimodular; `(0,0) ↦ [1 : 0]`; `(−1,1) ↦ [0 : 1]`; `(s,t) ∼ (1 + (s/t − 1)·1, 1) = (s/t, 1)` | holds |
| Description: "8.8 (c) states its hypotheses on `A` and takes the non-vanishing of `η` from … 5.4 (c), so that 8.8 (e) does not depend on 5.5" | *Needs* of 8.8 at head and at the merge base | head: 1.1, 2.1, 2.4–2.7, 5.1, 5.4, 5.6, 8.1, 8.2; merge base: also 3.1, 5.5, 6.2, 7.2, 8.4; the route ends "do not use 5.2 or 5.5" | description true |
| Description: "the comparison of `ℙ^d` moves from 8.8 (a) to 8.4" | `d = 0, 1` | 8.4 states `ℙ^d ⊆ h_{ℙ^d_k}` with Hodge cohomology `⊕_p H^q(ℙ^d_k, Ω^p)`; `d = 1`: `H⁰(𝒪) = k`, `H¹(Ω¹) = k`; `d = 0`: `k`; 8.8 (a) keeps a pointer | description true |
| Description: "8.2 no longer needs 5.6" | *Needs* of 8.2 at head and at the merge base | head: 1.1, 1.3, 2.3, 2.6, 8.1; merge base: 1.1, 1.3, 2.3, 2.6, 5.6, 8.1; the text proves the step by 2.3 (d) | description true |
| Description: "3.4 and 8.3 are retitled under the same numbers" | headings at the merge base and at head | both keep their numbers and gain "on test rings"; 8 layers on each side, none removed, retitled or added | description true |
| Description: "1.4 (a) explains why properness is a condition on functors" | 1.4 (a), lines 297–304, against 4.1 | `W_z` a quotient of `h_T`, proper by 4.1 (a), field points from places by 4.1 (b) | description true |
| Description: "8.5 (d), (e), 8.6 (c), 8.8 (e)" stand in the comparison layer | *Needs* lines of Layers 1–7 | all four are in Layer 8; no *Needs* line of Layers 1–7 lists a section 8.x | description true |

The rows for the statements of the folder stand as in the previous review, of `2580282`: the folder has not changed.

- The change since `2580282`: 0 lines in the folder (the diff of the folder between the two heads is empty); the seeded sample falls in no changed passage. Since `2580282` no line added or removed elsewhere in the family names this roadmap.
- The description against the change from `main`: 338 lines in `README.md` (239 insertions, 99 deletions), 2 headings retitled, 0 Lean declarations changed, 0 layers removed, retitled or added; the set of supplier sections cited (roadmap and section) is the same at the merge base and at the head, so no supplier is added or dropped. The family has 25 folders, as the description says. The title describes the family, not this folder alone, and nothing in this folder contradicts it.
- Cross-roadmap citations resolved again for the passages the description names: EtaleCohomologyFoundations §0.9, §F.2.1, §F.2.2 on `main` (headings present); PadicComparisonForFunctorCohomology §2.1 at this head.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 46 roadmaps, 203 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` is silent. The file has the single `import Mathlib`, no `set_option` and no declaration (its docstring names the five headlines and what each lacks), so no one-tactic probe and no `#check` comparison applies.
- Outside the folder the pull request changes only the other folders of the family and the family index, which are its own.
- Overlap check: read PadicComparisonForFunctorCohomology, ArcTopologyAndDescent, ClassicalAdicEtaleCohomology; as in the previous review, proper and smooth base change are owned by EtaleCohomologyFoundations §§F.2.1, F.2.2 and cited in 8.5 (d), 8.6 (c); strict henselianity of valuation rings of algebraically closed fields by ClassicalAdicEtaleCohomology §6.1 (N01, N02); `Vⁿ` as `ℓ`-adic étale cohomology is owned here (8.3) and consumed by PadicComparisonForFunctorCohomology. Nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; the folder has no changed passage since `2580282`, so 0 passages were compared this round and the earlier comparison stands (7 passages with 3 sources, nothing shared beyond the standard hypotheses). Largest share: [ShortProof], 38 pointer paragraphs. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 8 identifies this cohomology with torsion étale cohomology through v-descent (Bhatt–Mathew 2021, Proposition 5.2, Theorem 5.4) and derives 4.3 and 5.6 (b) for schemes from proper and smooth base change (SGA 4 XII, XVI; Stacks §§59.89, 59.91), which the ShortGRH route uses for Galois representations. Rests on the README's statement of purpose and on BM21 §5.

## Not verifiable

- SGA 4, Exposé XII, 5.1 and Exposés XV 2.1, XVI 1.2 (Origins of 8.5 and 8.6): no legal copy was available (Lecture Notes in Mathematics 305 is paywalled); an earlier review checked the content in Stacks Tags 095S and 0EYQ.
- The end of the description, after the cut inside the paragraph on SecondMomentsOfPoincareSeries: not quoted to this review.

Automatic checks set aside as false positives: a run of the checks by hand reports the files of the other 24 folders of the family and the family index as changes outside the folder; they are the pull request's own.

## Source issues

- none

## For the human reviewers

- The source with the largest share of locators is [ShortProof], a public formal-proof repository (folder `grh` of `lsernau/grh-lean` at `72fead1`), not a refereed text; its pointers were checked in an earlier review, its wording was not compared.
- The decisions on modules of cocycles, Hecke algebras, profinite rings, quotient integration, Weyl modules, the formal group and colength name nothing in this folder; none was needed and none was applied here.
