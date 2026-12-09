# Review of RankZeroOneBSDPartII (pull request #4811 at ac43bb3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7d85c93`. The change replaces `gap:eisenstein-local-dictionary` by citations of three EllipticCurves units in the *Needs:* lines of §§0.1, 4.1, 4.2 and 5.2 and in the EllipticCurves contract. I read each unit at this head and recomputed the README's Checks that rest on them (the nineteen-a3 point count, the 3/8 density, the supersingular valuations at p = 3, the squareclass dictionary at 3); each unit states what the contract sentence credits it with. There is no finding. The previous review left no finding; its one small correction is not repaired and is repeated as C01. There is one format note on untouched text, and two points for the human reviewers.

## C01 — With the gap slug gone, "the local dictionary" in §§0.1, 1.1 and 2.1 and in the EulerSystemsAndKolyvaginSystems contract names nothing this README defines

An implementer of §2.1 reads "The local dictionary gives good ordinarity and E(ℚ_p)[p]=0" (line 145), and the *Needs:* line of §2.1 (line 156) names no EllipticCurves unit, so the section does not say where the two facts come from. At the merge base the phrase echoed the slug in the *Needs:* lines and in the contract heading; this head removes every occurrence of the slug, and the new contract sentence (line 512) uses "dictionary" only for Layer 5's twist statement. The phrase remains at lines 63, 102, 145 and 530. This was C01 of the previous review; the text is unchanged since.

The smallest repair is a clause at the end of the contract sentence on line 512: "; these three units are the local dictionary used in §§0.1, 1.1 and 2.1 and in the EulerSystemsAndKolyvaginSystems contract below." Alternatively, replace the phrase at the four places by a citation of EllipticCurves Layer 4, "A Galois-stable subgroup of order p at a good odd prime (discrete strand)".

## N01 — Untouched text: `TauCetiRoadmap/RankZeroOneBSDPartII/README.md`, the locator lines of the layers (for example §0.1, line 65, and §4.1, line 289) cite line numbers of a text extraction

27 lines give locators such as "CGLS lines 79–95, 219 and 2145" beside the theorem and printed page. A reader holding the published paper cannot resolve them. The theorem and page locators already there suffice; the line numbers can be dropped in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract (line 512), clause 1: EllipticCurves Layer 2 supplies kernel and quotient characters | 11.a3 at p=5; complex conjugation at p=3 | φ_C=1, ψ_C=ω₅≠1, dual swaps them; ω₃(c)=−1 so exactly one of φ(c), ψ(c) is −1; agrees with φψ=ω here | holds | none |
| Clause 2: Layer 4 gives ordinarity | p=3, supersingular assumed | root valuation 1/(p²−1)=1/8; product over p−1=2 points: 2/8=1/4=1/(p+1), not an integer | holds; CGLS line 86–87 (Fontaine) agrees | none |
| Clause 2: E(ℚ_p)[p]=0 when φ∉{1,ω}; connected/étale alternative | connected, étale × α=1, α≠1 | connected φ=ωα⁻¹, étale φ=α; φ∈{1,ω} iff α=1 iff a_p≡1 mod p; 11.a3: a₅=1, φ=1, 5-torsion present | holds; matches Check of §0.1 | none |
| Clause 3: Layer 5 (iv), twist dictionary at 3 | φ∈{1,η,ω,ωη}; classes 1,2,3,6 | η=χ₂ (2 nonresidue mod 3), ω₃=χ₋₃ (class 6); admissible class 2,1,2,1; classes 3,6: v(Δ)=6, additive | holds; matches §4.1 | none |
| §0.1 *Needs:* (sample) | CGLS Theorem 5.2.1 hypothesis | source: E[p]ss=F_p(φ)⊕F_p(ψ), φ restricted to G_p ≠ 1, ω, r∈{0,1} (CGLS line 2145, p. 574) | locator holds; units cited exist | none |
| §4.1 *Needs:* (sample) | classes of 2 and 18; BKLOS §2 | 18=2·3², same class; BKLOS lines 78–84 define local-condition subsets and height as product of norms at odd valuation | holds | none |
| §4.2 *Needs:* | real place | BKLOS Prop. 10.1 (line 674, p. 14): c=1/3 or 1 according to A[φ](ℝ)≅ℤ/3 or 0; sign twist exchanges them | holds | none |
| §5.2 *Needs:* (sample of §5.1 feeds it): nineteen-a3 | y²+y=x³+x²+x mod 3; Δ; tangent at (0,0) | b₂,b₄,b₆,b₈=4,2,1,0, Δ=−64−27+72=−19; affine points 2+2+1=5, total 6, a₃=−2≡1; tangent y=x gives x³=0; density (3/4)·(1/2)=3/8 | matches lines 372–385 | none |
| CGLS Corollary 5.2.3, Remark 5.2.4, p. 575 | CGLS lines 2198–2215 | corollary assumes only a rational 3-isogeny; remark gives 41.6% and 25% for 19a3; README keeps the good-at-3 hypothesis | locators hold | none |

- Previous review: accepted, no finding; its small correction C01 is not repaired (the folder's text is unchanged since the head it read) and is C01 above.
- Source locators checked against the text: 7 (CGLS lines 79–95, 2145, 2198, 2206–2215; BKLOS lines 78–84, 674; printed pages 518–519, 574, 575 read from the running heads). The rest of the seeded sample (§§0.2, 1.1–3.3, 4.3, 4.4, 5.1, 5.3) lies in untouched text the change does not affect; §5.1's values were recomputed because §5.2 uses them.
- Cross-roadmap citations resolved at this head: EllipticCurves Layer 2 "The characters of a Galois-stable subgroup of prime order", Layer 4 "A Galois-stable subgroup of order p at a good odd prime (discrete strand)", Layer 5 "Quadratic twists of a subgroup of order p at a good odd prime, and the case p = 3": all three present under those titles in `TauCetiRoadmap/EllipticCurves/README.md`, whose Downstream consumers names this roadmap. The slug `eisenstein-local-dictionary` occurs nowhere under `TauCetiRoadmap/`.
- Record: 0 layers or headings removed or retitled against the merge base; 0 Lean declarations changed.
- Dependency check: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. EllipticCurves is on main.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so the one-tactic probe and the `#check` comparison do not apply. Changes outside the pull request's own folders: none.
- Declared gaps: `quadratic-analytic-factorization` and `cgls-ordinary-control` unchanged and stated in the contracts (lines 518, 526). The other open revision of this README changes only the first of these contract lines, away from the lines changed here; the two merge without conflict in this folder.
- Pull request text: the description's "Citations in 27 consumer roadmaps" and its EllipticCurves row (five titled units in Layers 2 to 5) describe this folder's change; nothing in it is contradicted by this head. Downstream-use check not run (review of a change).

Overlap check: read CMRankZeroConverse, RankOneConverse, HeegnerPointEulerSystems; the one object the change touches, the kernel and quotient characters of a cyclic p-isogeny with their local behaviour at p, is owned by EllipticCurves (Layers 2, 4, 5) and cited here; none of the three states it.

Source independence: 6 passages compared with 2 sources (changed passages only: the four *Needs:* lines and the contract sentence, and the §0.1 statement they attach to, against CGLS lines 79–95, 2145, 2198–2215 and BKLOS lines 78–84); none shared; largest share CGLS; contents not compared, no layer added, removed or reordered.

Research link: Layer 3 is the p-converse at Eisenstein primes of Castella–Grossi–Lee–Skinner (2022, Theorem 5.2.1); Layer 4 combines it with the 3-isogeny Selmer bounds of Bhargava–Klagsbrun–Lemke Oliver–Shnidman (2019) for positive proportions of rank-zero and rank-one twists, toward Goldfeld's conjecture. Rests on the README and CGLS §5.2.

## Not verifiable

- none

## Source issues

- none (the two gaps at CGLS Corollary 5.2.3 and Remark 5.2.4, printed p. 575, recorded by the earlier full review, stand as recorded there).

## For the human reviewers

- **Scope.** `TauCetiRoadmap/RankZeroOneBSDPartII/README.md` §§5.2–5.3 state the twist result with a good-at-3 hypothesis that CGLS Corollary 5.2.3 (p. 575) does not carry, and a 3/8 ceiling against the remark's 41.6%.
- **Not tested.** `Suggested.lean` declares nothing; its docstring names every headline as not statable at the pins, so the build tests no mathematics of this roadmap.
