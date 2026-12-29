# Review of RelativeFarguesFontainePartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental review of the unchanged folder. The title and description accurately account for this folder's changes against the base. There are no small corrections and two carried format notes; D01 stands, and no additional question requires a human decision.

## N01 — Library-file line numbers in the supplier contract will drift

In `TauCetiRoadmap/RelativeFarguesFontainePartII/README.md`, lines 2224 and 2226, the line-number locators after the Tau Ceti declarations identify this pin only. The declaration names and module paths suffice; the line numbers could go. This carries N01 of the preceding review.

## N02 — Untouched text: the antecedent in README.md's Scope and ownership is unclear

In `TauCetiRoadmap/RelativeFarguesFontainePartII/README.md`, line 2198, “Their specializations supply integral period geometry and Berkovich arithmetic” follows the sentence about Fréchet–Stein rings. It would read more clearly directly after the earlier sentence ending with the analytic-field differential criterion in §11.2. This is unchanged from the merge base and belongs in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- No R-numbered findings remained in the review of `ff00df2`.
- N01 — not repaired: the two Tau Ceti contract paragraphs retain library-file line numbers at lines 2224 and 2226; carried as N01.
- N02 — not repaired: “Their specializations” remains at line 2198, unchanged from the merge base; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.4 convolution identity, cited in the description | Linear-factor polygons with slopes 1 and 3; r=1/2, 2, 4 | L(P⋆Q)=min(4,1+r,2r): 1,3,4. L(P)+L(Q)=min(r,1)+min(r,3): 1,3,4. | Equal; convolution vertices (0,4),(1,1),(2,0) give the claimed slope convention | None |
| §10.3 free quotient, cited in the description | C₂ swaps the factors of A=𝔽₂×𝔽₂ | g(1,0)−(1,0)=(1,1), a unit; Aᴳ=𝔽₂; rank=2; G×X and X×_(X/G)X each have four geometric points | (g,x)↦(x,gx) is bijective; characteristic dividing the group order causes no failure | None |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

- Changes verified: 0 lines since `ff00df2`; against the merge base, 13 insertions and 15 deletions, with no heading or Lean declaration removed; library pins unchanged.
- Description checked against §§0.4, 1.13, 10.3 and the supplier contracts: all three closures described are present; the Citations paragraph covers §§6.1 and 10.6. No folder-specific omission or contradiction found.
- Source locators reopened: 1, FF17 §1.5.1, printed p. 66; the earlier misprint persists. No seeded-sample target falls in a changed passage.
- Six relevant pinned declarations reopened: `TauCeti/Analysis/Convex/InfLegendre.lean`, lines 62, 148, 169; `TauCeti/AlgebraicGeometry/Quotient/FiniteGroup/Glued/Fppf.lean`, lines 93, 101, 108.
- Elaboration: `Suggested.lean` and a separate `#check @name` probe of all five real declarations succeed, with only four `sorry` warnings; no required binder disappeared and no signature changed.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent dependency check: `depcheck: 170 roadmaps, 1180 edges, 0 problem(s)`. Independent section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Both reviewed files are regular files; `metadata.toml` retains `core = true`. All other changed paths belong to folders expressly assigned their own reviews or the PR's fingerprint-change record.
- Filed text: none found.

Overlap check: read the scopes of RelativeFarguesFontaine, VectorBundlesAndIsocrystals and PadicHodgeTheory; no changed ownership claim. Relative geometry, bundle classification and p-adic Hodge comparisons remain with those owners; the convolution and free-quotient inputs are Tau Ceti's. The overlap report lists no dropped cited id; the same-folder revision #6810 merges cleanly. Colliding additions in other folders are outside this folder's citations and already addressed in the description.

Source independence: changed passages only; 0 new passages or sources to compare. FF17 remains the largest source, as in the preceding review; no layer was added, removed or reordered, so the earlier arrangement check stands.

Research link: Layers 0–10 are the function theory of the curve of Fargues–Fontaine (2017), on which the classification of vector bundles and p-adic Hodge theory on the curve rest; Layer 11 states results of Kedlaya–Temkin (2016), Berger (2008) and Poonen (1993). Rests on the README's References.

Scope: mainstream mathematics — p-adic Hodge theory. Fargues–Fontaine, Astérisque 406 (SMF, 2018), as the README and the pinned library's reference give it (text read: the authors' 2017 copy); Berger, Algebra & Number Theory 2 (2008), and Poonen, L'Enseignement Math. 39 (1993), read from the texts; Kedlaya–Temkin read as arXiv 1506.00742v6. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the head conflicts with the branch it merges into, so the worker could not produce a merged fingerprint report; the record's kinds were not assessed.
- FF17's published numbering in Astérisque 406: only the authors' 16 April 2017 version cited by the README was read, as in the preceding review.

## Source issues

- **Misprint** in FF17 at §1.5.1, printed p. 66: the source says the two functions of the convolution take values in ℝ∪{−∞}; it should be ℝ∪{+∞}, as for the preceding Legendre transform; affects nothing.

## For the human reviewers

- none
