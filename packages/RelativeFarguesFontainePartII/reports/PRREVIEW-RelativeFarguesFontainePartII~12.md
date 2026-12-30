# Review of RelativeFarguesFontainePartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review found no finding. Since the head last reviewed, `README.md` and `Suggested.lean` are unchanged; the folder's 58 changed lines are the generated `STATUS.md` and `PROGRESS.md`, which a merge of `main` brought in. The title and description still describe this folder's change against the base. There are no small corrections and two carried format notes, neither blocking; D01 stands, and nothing is left for a human to decide.

## N01 — Library-file line numbers in the supplier contract will drift

In `TauCetiRoadmap/RelativeFarguesFontainePartII/README.md`, lines 2224 and 2226, the two Tau Ceti contract paragraphs give line numbers after the declarations' files ("lines 59 and 112", "line 62", "lines 444 and 563", "lines 93, 101, 108"). They are right at this pin, which moved since the last review, and will go stale at a later one. The declaration names and module paths suffice; the line numbers could go.

## N02 — Untouched text: the antecedent in README.md's Scope and ownership is unclear

In `TauCetiRoadmap/RelativeFarguesFontainePartII/README.md`, line 2198, "Their specializations supply integral period geometry and Berkovich arithmetic" follows the sentence about Fréchet–Stein rings, which it does not refer to. It would read more clearly directly after the sentence ending with the analytic-field differential criterion of §11.2. The sentence is unchanged from the merge base and belongs in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- No R-numbered finding remained in the review of `5ec944d`.
- N01 — not repaired: lines 2224 and 2226 keep the library-file line numbers; carried as N01.
- N02 — not repaired: "Their specializations" stands at line 2198, unchanged from the merge base; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 coefficient diagonal Δ, ghost coordinates (Fⁿx), F∘Δ=W(F)∘Δ=Δ∘F, Δ([a])=[[a]] (cited by the changed status text) | E=ℚ_p, A=𝔽_p: W(A)=ℤ_p, F=id | Ghost vector of Δ(x): (x,x,x,…); Dwork congruence wₙ−φ(wₙ₋₁)=0 mod pⁿ. All three composites have ghost vector (x,x,…). [[a]]: n-th ghost [a]^(pⁿ)=[a]=Fⁿ[a] | All identities hold; ghost vector lies in the image | None |
| §2.3 θ_Q surjective when Frobenius on R/π is (cited by the changed status text) | Q=X^p; R=ℤ_p; R=p-adic completion of ℤ_p[X] | R=ℤ_p: tilt 𝔽_p, W=ℤ_p, θ=id, onto. R=ℤ_p[X]^: Frobenius on 𝔽_p[X] misses X; tilt 𝔽_p, θ:ℤ_p→R has image ℤ_p, not onto | Statement holds; the hypothesis is needed | None |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

- Changes verified: since `5ec944d`, 0 lines of `README.md` and `Suggested.lean`; 58 lines of `STATUS.md` and `PROGRESS.md`, identical to `main`'s copies. Against the merge base `47be388`: 13 insertions and 15 deletions in `README.md`, no heading and no Lean declaration removed, 12 layers kept with their ids and titles.
- Description checked against the head: "three of six" supplier gaps closed (§1.13's own statement; infimal convolution and the free finite-group quotient from the pinned Tau Ceti) matches the diff; the three remaining contracts are D01's. No sentence about this folder is contradicted and no change of it is left unstated.
- Pinned declarations reopened after the pin moved, 8: `TauCeti/Analysis/Convex/InfimalConvolution.lean` lines 59, 112; `TauCeti/Analysis/Convex/InfLegendre.lean` lines 62, 148, 169; `TauCeti/AlgebraicGeometry/Quotient/FiniteGroup/Glued/Fppf.lean` lines 93, 101, 108; `Glued/Basic.lean` lines 444, 563 also stand.
- Source locators: none reopened; no seeded-sample target lies in a changed passage, and the README flags no locator as unverified.
- Supplier citations: no changed section cites another roadmap, so no citation table is owed; the citation resolver reports none found nowhere.
- Elaboration: `Suggested.lean` elaborates at this head with four `sorry` warnings and nothing else; the file and its elaborated signatures are unchanged since the last review.
- Automatic checks: all passed at this head, the targeted build and the supplier-gap check included (three gaps inherited from main, which are D01). Run again here: `depcheck: 169 roadmaps, 1173 edges, 0 problem(s)`; `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Outside the folder: against the base, the pull request changes only the roadmap folders that have reviews of their own and its fingerprint-change record. `metadata.toml` keeps `core = true`. Filed text: none found.

Overlap check: read the scopes of RelativeFarguesFontaine, VectorBundlesAndIsocrystals and PadicHodgeTheory; nothing shared that changed. Relative geometry, bundle classification and the p-adic Hodge comparisons stay with those owners. No cited id is dropped by an open pull request; the one other open pull request that changes this folder, #6810, merges cleanly with this head. The two colliding additions (AdicSpacesPartII R0.23, ReductiveGroups 3A.8) are in other folders, are not cited here, and are stated in the description.

Source independence: changed passages only; 0 new passages or sources to compare (the changed lines are generated status text). FF17 remains the source with the largest share; no layer was added, removed or reordered, so the earlier comparison of contents stands.

Research link: Layers 0–10 are the function theory of the curve of Fargues–Fontaine (2017), on which the classification of vector bundles and p-adic Hodge theory on the curve rest; Layer 11 states results of Kedlaya–Temkin (2016), Berger (2008) and Poonen (1993). Rests on the README's References.

Scope: mainstream mathematics — p-adic Hodge theory. Fargues–Fontaine, Astérisque 406 (SMF, 2018), as the README and the pinned library's reference give it (text read: the authors' 2017 copy); Berger, Algebra & Number Theory 2 (2008), and Poonen, L'Enseignement Math. 39 (1993), read from the texts; Kedlaya–Temkin read as arXiv 1506.00742v6. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report could be produced for this head, so the kinds in the pull request's record were not assessed.
- `STATUS.md` and `PROGRESS.md` name library declarations (the coefficient diagonal, the ramified Fontaine map) that the pinned Tau Ceti does not yet contain; these generated files describe a later library commit and were not checked against it.
- FF17's published numbering in Astérisque 406: only the authors' 16 April 2017 version cited by the README was read, as in the preceding reviews.

## Source issues

- none

## For the human reviewers

- none
