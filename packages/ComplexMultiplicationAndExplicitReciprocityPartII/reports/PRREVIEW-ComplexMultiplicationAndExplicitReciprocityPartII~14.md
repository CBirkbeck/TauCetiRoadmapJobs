# Review of ComplexMultiplicationAndExplicitReciprocityPartII (pull request #4811 at e402987)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `fdb3467`: the folder is unchanged, and this round read the pull request's title and description against the head. The title's count holds (78 gap declarations closed in 28 consumer roadmaps, one of them this roadmap's hermitian-balancing gap, now GeometryOfNumbersAndQuadraticArithmetic §2.11), and the paragraph on ClassFieldTheory §13.3 and the narrowed sign-identity gap agrees with the README. No finding; two small corrections (a count in the description, and the gaps this roadmap carries from `main`) and four format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — "Four gaps looked at here are not closed" leaves out the gap of this roadmap that the same section says stays declared

Under "Gaps that stay declared" the description opens with "Four gaps looked at here are not closed" and lists two of ExplicitNumberFields and two of AdelicImagesAndModularCurves. The paragraph after the list says that this roadmap "keeps `gap:narrow-cm-norm-different` declared only for the sign identity", and the head agrees: the token stands in the *Needs:* line of §4.4, in the Layer 4 Dependencies and in the ClassFieldTheory contract (README lines 604, 634, 1032). Earlier the description also says that `gap:hecke-motive-periods` of AutomorphicPadicLFunctionsPartII stays declared. A reader who stops at the count takes four as the whole list.

The opening sentence would be right as "Six gaps looked at here are not closed: the four listed below, `gap:narrow-cm-norm-different` of ComplexMultiplicationAndExplicitReciprocityPartII, narrowed to the sign identity (below), and `gap:hecke-motive-periods` of AutomorphicPadicLFunctionsPartII (above)." The 78 of the title is unaffected: neither slug is counted among the closures.

## C02 — Five supplier gaps of this roadmap are carried from `main`

The README still declares `gap:absolute-hodge-padic-comparison` (AutomorphicBundles §1.3), `gap:narrow-cm-norm-different` (ClassFieldTheory Layer 13, now only the sign identity `χ_E/F(d_F)=(-1)^(g/2)`), `gap:etale-order-discriminant` (GlobalNumberFields Layer 11), `gap:quantitative-cm-torus-orbit` (ShimuraVarieties §§4.1–4.6) and `gap:quantitative-siegel-hermitian-reduction` (GeometryOfNumbersAndQuadraticArithmetic §2.7). All five are on `main`; this pull request adds none and closes a sixth. Each has the same repair as the one closed here: state it in the supplier as a new section at the end of the named layer and cite it, or state it in this roadmap where it is special to it. Not blocking.

## N01 — Untouched text: locators that point into a text extraction

About a hundred locators of the form "A line 1520" (§2.6) or "C line …" (§4.6) remain in Layers 0–13 and the supplier contracts, in text this pull request does not change. A reader of the published paper cannot resolve them; each already has a theorem number or a printed page beside it, so the parenthetical line numbers could go.

## N02 — The gap sentence for ClassFieldTheory uses g without saying what it is

In "From TauCetiRoadmap.ClassFieldTheory" the contract reads "χ_E/F(d_F)=(-1)^(g/2)". The sentence before it fixes g as the degree of F; "for F totally real of degree g" in the gap sentence would make it self-contained.

## N03 — Untouched text: line numbers after Tau Ceti declaration names have drifted

In "From Tau Ceti", the paragraph on abelian varieties gives `AbelianVariety` at line 95 and `dim` at line 118 of `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`; at the pin they stand elsewhere. The names and files suffice; the line numbers could be dropped.

## N04 — §2.6 could name the declaration the pinned Tau Ceti has for the positivity of Q₀

The pinned Tau Ceti proves that the norm form Q₀(f_a)=Tr_F/ℚ(aā) is positive definite, as `TauCeti.StarLinearSelf.normForm_posDef` in `TauCeti/NumberTheory/NumberField/CMField/StandardQuadraticLine.lean`. §2.6 uses this and has no `*In Tau Ceti:*` line; one could be added after the statement, which stays as it is.

## Previous findings

- none: the previous report (of `fdb3467`) had no finding. Its format notes N01–N04 concern text that has not changed and are written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| ClassFieldTheory §13.3, cited by §4.4 and the contract (norm image; g even when no finite prime ramifies) | F=ℚ, E=ℚ(i); F=ℚ(√3), E=ℚ(ζ₁₂) | g=1: 2 ramifies, Cl⁺(ℚ)=1, Nm onto. g=2: disc E=144=12², unramified; h⁺(F)=2, Cl(E)=1, image trivial = ker χ, index 2; g even | Holds on both |
| Retained gap `χ_E/F(d_F)=(-1)^(g/2)` (§4.4 contract) | F=ℚ(√3), E=ℚ(ζ₁₂), g=2 | Different (2√3), norm −12; unit 2+√3 has norm +1, so no totally positive generator: class nontrivial, χ=−1; right side (−1)¹=−1 | Agree; §13.3 does not state it, so the gap is minimal |
| GeometryOfNumbersAndQuadraticArithmetic §2.11, cited by §13.3 of this README | R=L=ℤ[i], h=k·x̄y, N=1; R=ℤ[2i], L=ℤ[i]; v=2 in ℤ[i] | Gram diag(2k,2k), D=4k², h(1,1)=k. disc ℤ[2i]=4·(−4)=−16, D=16, [L:R·1]=2. [ℤ[i]:2ℤ[i]]=4 | The contract in this README (n, r, R, L, h, N, D, bounds on σ(h(v_i,v_j)) and the index) is §2.11.1 word for word in content |
| Title: 78 gap declarations closed | Slug sets of every changed README and Lean file, merge base against head | 85 (folder, slug) removals in 31 folders; 7 of them in 3 folders that only relayed a gap; 78 in 28 consumers; none added. This folder: 1 removed | Title and "28 consumer roadmaps" hold |
| `relative_class_number_growth`, `distant_cm_isogenies` (`Suggested.lean`) | Elaboration at this head | Two `sorry` warnings (lines 50, 72), nothing else; file identical to the base's | Unchanged |

The rows of the previous reviews for untouched statements stand as in the previous review, of `fdb3467`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4 *Needs:* and Layer 4 Dependencies | ClassFieldTheory §13.3 | yes, "13.3 Norms from a CM quadratic extension to the narrow class group" | yes: Nm: Cl(E)→Cl⁺(F), surjective if a finite prime ramifies, else image ker χ_E/F of index 2 and g even | the different identity is not there; kept as the declared gap |
| §13.3 route and *Needs:*, Layer 13 Dependencies | GeometryOfNumbersAndQuadraticArithmetic §2.11 | yes, "2.11 Short independent vectors of hermitian lattices over CM orders" | yes: 2.11.1 gives the independent vectors and the index bound with D=max(2,\|disc R\|,N,det Gram_L(q)) | same hypotheses as the contract here |
| "From TauCetiRoadmap.ClassFieldTheory" | ClassFieldTheory §13.3 | yes | yes | as the first row |
| "From TauCetiRoadmap.GeometryOfNumbersAndQuadraticArithmetic" | GeometryOfNumbersAndQuadraticArithmetic §2.11 | yes | yes | as the second row |

- Source locators checked against the text: none; the folder did not change and no sampled target lies in a changed passage.
- Library declarations opened at the pin: none new this round.
- Cross-roadmap citations resolved at this head: 2 (ClassFieldTheory §13.3, GeometryOfNumbersAndQuadraticArithmetic §2.11); neither supplier folder changed since `fdb3467`.
- Folder against the base: 20 README lines (10 insertions, 10 deletions), no heading, layer or declaration removed; 10 layers at the merge base and at the head.
- Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (a note on the bare `import Mathlib`, not raised). Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else. Every file the pull request changes lies in one of its own roadmap folders.
- Pull request text read against the head: title count recomputed (above); the paragraph on §13.3 and the retained sign identity, the table row "GeometryOfNumbersAndQuadraticArithmetic §2.10, §2.11, §6.12", "Every cited roadmap is on `main`" and "No other Lean changes" agree with this folder; one count is off (C01).
- Overlaps: the two open pull requests that conflict with this one do so in other folders; none drops an id this README cites; the two ids added twice (DiophantineApproximationAndTranscendence §5.8, PadicHodgeTheory §8.4) are not cited by this README, and the description already says the second to merge renumbers.

Overlap check: read ClassFieldTheory, GeometryOfNumbersAndQuadraticArithmetic, ArakelovGeometryAndAbelianHeights, FaltingsFinitenessAndIsogenyTheoremsPartII, GrossZagierAndArithmeticHeightsPartII; norm image and parity owned by ClassFieldTheory §13.3 (cited), hermitian balancing over CM orders owned by GeometryOfNumbersAndQuadraticArithmetic §2.11 (cited), the different identity a declared gap on ClassFieldTheory; nothing else shared.

Source independence: changed passages only; the folder has no changed passage since `fdb3467`, so 0 passages were compared; largest share A, 42 of 80 bracketed locators; no layer added, removed or reordered, so contents were not compared again.

Research link: Layers 0–9 prove the averaged Colmez formula of Andreatta–Goren–Howard–Madapusi Pera (2018); Layers 10–12 are Tsimerman's (2018) Galois-orbit bounds for CM points, used for André–Oort for A_g; Layer 13 gives the CM height bounds of Pila–Tsimerman used by Masser–Zannier (2020). Rests on the README summary and on A and PT as read.

## Not verifiable

- The targets of the seeded sample (0.4, 1.2, 1.4, 1.5, 2.1, 2.5, 3.1, 4.2, 4.2b, 4.2c, 4.4, 4.6, 12.4, 13.1, 13.5) lie outside any changed passage and their locators were not re-opened in this incremental re-review.
- Armitage's theorem behind [A] Lemma 9.5.4 is in a text not in the cache (as in the previous reviews).
- Whether the open pull requests #4628 and #4629 touch this folder's files could not be read from their diffs (too large to list); the overlap data shows their conflicts with this pull request in other folders only.

## Source issues

- none

## For the human reviewers

- none
