# Review of RankZeroOneBSDPartII (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7d85c93`. The change swaps `gap:eisenstein-local-dictionary` for citations of three new EllipticCurves units, in the *Needs:* lines of §§0.1, 4.1, 4.2 and 5.2 and in the EllipticCurves contract. I checked each unit at this head. Layer 2 gives the kernel and quotient characters with φψ = ω. Layer 4 gives ordinarity, the connected/étale alternative and E(ℚ_p)[p] = 0 when φ|G_p ∉ {1, ω}. Layer 5 gives the p = 3 twist dictionary. Each supplies what the contract sentence says it supplies, and the README's own Checks in §§0.1, 4.1 and 5.2 agree with them. There is no finding. The previous review had left no finding open. There is one small correction (the phrase "the local dictionary" has lost what it referred to), no format notes, and two standing points for the human reviewers.

## C01 — Once the gap slug is removed, "the local dictionary" in §§0.1, 1.1 and 2.1 and in the EulerSystemsAndKolyvaginSystems contract no longer refers to anything this README names

Someone implementing §2.1 reads that "the local dictionary gives good ordinarity and E(ℚ_p)[p]=0" (line 145). The *Needs:* line of §2.1 (line 156) names no EllipticCurves unit, so the section does not say where those two facts come from. At the merge base the phrase echoed the slug `gap:eisenstein-local-dictionary`, which appeared in the *Needs:* lines of §§0.1, 4.1 and 5.2 and in the EllipticCurves contract. This head removes every occurrence of the slug. The new contract sentence (line 512) uses the word "dictionary" only for Layer 5's part, "the good unramified versus bad ramified twist dictionary". The phrase "the local dictionary" is still used at lines 63, 102, 145 and 530.

The smallest repair is one clause at the end of the contract sentence on line 512: "; these three units are the local dictionary used in §§0.1, 1.1 and 2.1 and in the EulerSystemsAndKolyvaginSystems contract below." Another option is to replace the phrase at those four lines with a citation of EllipticCurves Layer 4, "A Galois-stable subgroup of order p at a good odd prime (discrete strand)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract, line 512, clause 1: Layer 2 supplies the kernel and quotient characters | 11.a3 at p=5; E/ℚ at p=3 with complex conjugation c | φ_C=1, ψ_C=ω₅≠1, and the dual swaps them; ω₃(c)=−1, so exactly one of φ(c), ψ(c) is −1. This matches Conventions φψ=ω and §0.1's ψ=ωφ⁻¹ | holds (EllipticCurves README line 722) | none |
| Clause 2: Layer 4 supplies ordinarity | p=3, supersingular reduction assumed | each nonzero root of [3](T) has valuation 1/(p²−1)=1/8; the product over the p−1=2 points of C has valuation 1/4, not in ℤ, a contradiction | holds (line 1140); agrees with CGLS lines 86–88 | none |
| Clause 2: E(ℚ_p)[p]=0 under φ∉{1,ω} | 4 cases: connected/étale × α trivial or not | connected: φ=ωα⁻¹; étale: φ=α. φ∈{1,ω} exactly when α=1, i.e. a_p≡1 mod p. 11.a3: a₅=1, excluded | holds; matches the Check of §0.1, line 60 | none |
| Clause 3: Layer 5 (iv), the twist dictionary at p=3 | φ∈{1,η,ω,ωη}; classes 1, 2, 3, 6 | admissible class: 2, 1, 2, 1 respectively; classes 3 and 6 have odd v₃(d) and additive reduction (v(Δ)=6). The 9x twist of y²=x³−x has Δ=6⁶, c₄=432 | holds (line 1678); matches the Checks of §4.1, lines 283 and 286 | none |
| §0.1, *Needs:* changed; Check at p=3 | η(Frob)=−1, η on inertia =1 | étale case with α=η: φ=η, ψ=ωη; ωη is −1 on inertia; η·ωη=ω | consistent with Layers 2 and 4 | none |
| §4.1, *Needs:* changed (sample) | the classes of 2 and 18; v₃(j)<0 | 18=2·3², one squareclass; j is twist-invariant, so a nonintegral j forces bad reduction for every twist, and A₃ is empty | holds | none |
| §4.2, *Needs:* changed (sample) | real place; finite-place ratio 1 or 3 | BKLOS Prop. 10.1: 1/3 or 1, and the sign twist flips φ(c). Global ratios (1/3, 1) or (1, 3) reach T₀ and T_{±1}. E′ local 3-torsion is zero via the dual clause of Layer 4 | holds | none |
| §5.2, *Needs:* changed (sample): nineteen-a3 | #E(𝔽₃) at x=0,1,2; density | 2+2+1+1=6, so a₃=−2≡1 mod 3, α=1, φ=1 (étale); admissible class is 2. Density (2/3)/(8/9)·½ = 3/8 | matches line 385 | none |
| CGLS Corollary 5.2.3 and Remark 5.2.4, p. 575 | text at CGLS lines 2198–2215 | the corollary assumes only a rational 3-isogeny; the remark gives 41.6% and 25% for 19a3. The README keeps the good-at-3 hypothesis (§5.3) | locators hold | none |

- Previous review (of an earlier head of this folder): accepted with no finding left open, so there was nothing to repair.
- Source locators checked against the text: 11 of §§4.1, 4.2 and 5.2, all of which hold. CGLS: Corollary 5.2.3 (line 2198, printed p. 575), Remark 5.2.4 (lines 2206–2215) and the standing hypotheses (lines 79–95, pp. 518–519). BKLOS: §2 (lines 78–84, p. 2), lines 180–185 (p. 4), §9.2 (line 654, p. 14), Proposition 10.1 (line 674, p. 14), Theorem 10.5 (line 713, pp. 15–16), Proposition 10.7 (line 764, p. 17) and §11 (lines 798–811, p. 18). The rest of the seeded sample (§§0.2, 1.1, 2.1–2.3, 3.1–3.3, 4.3, 4.4, 5.1 and 5.3) lies in untouched text the change does not affect.
- Cross-roadmap citations resolved at this head: EllipticCurves Layer 2 "The characters of a Galois-stable subgroup of prime order" (README line 722), Layer 4 "A Galois-stable subgroup of order p at a good odd prime (discrete strand)" (line 1140) and Layer 5 "Quadratic twists of a subgroup of order p at a good odd prime, and the case p = 3" (line 1678). The titles match. EllipticCurves' Downstream consumers lists this roadmap (line 2226), and Néron–Ogg–Shafarevich (Layer 4, line 1062) gives good reduction of E′. The slug no longer appears anywhere in the repository at this head.
- Library at the pins: Tau Ceti `WeierstrassCurve.eq_zero_of_mem_kerReduction_of_nsmul_eq_zero_of_forall_prime_dvd` (FormalGroup/Point/Torsion/Free.lean), `WeierstrassCurve.quadraticTwistOf` and `WeierstrassCurve.j_quadraticTwistOf` (QuadraticTwist/Basic.lean). Neither library has an isogeny kernel character, so the docstring's statement that the Layer 4 headlines are not statable still holds.
- Dependency check: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. EllipticCurves is on main. In the merge order RankOneConverse is at line 411 and this roadmap at line 415.
- Automatic checks: the worker's run passed every check. The diff outside the pull request's own folders is empty. Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing, so neither the one-tactic probe nor the `#check` comparison applies.
- Declared gaps: `quadratic-analytic-factorization` and `cgls-ordinary-control` are unchanged and still declared in the README. `eisenstein-local-dictionary` is now a citation of sections that exist at this head, so it is not an unsupplied dependency; the board's design plan still lists that slug.
- Downstream-use check: not run, since this is a review of a change.

Overlap check: read CMRankZeroConverse, RankOneConverse, HeegnerPointEulerSystems. The one object the change touches is the local dictionary of a cyclic p-isogeny; EllipticCurves owns it (Layers 2, 4 and 5) and it is cited here. HeegnerPointEulerSystems uses the kernel character only as a hypothesis, and the other two do not state it.

Source independence: 6 passages compared with 2 sources (changed passages only: the four *Needs:* lines and the contract sentence, against CGLS lines 79–95 and 2198–2215 and BKLOS lines 78–84 and 798–811); no wording shared. The largest share is CGLS, with 46 of 63 source mentions. Contents were not compared, since no layer was added, removed or reordered.

Research link: Layer 3 proves the p-converse of Castella–Grossi–Lee–Skinner (2022, Theorem 5.2.1 and Corollary 5.2.2) at Eisenstein primes. Layer 4 combines it with the three-Selmer bounds of Bhargava–Klagsbrun–Lemke Oliver–Shnidman (2019, Theorems 2.5–2.6) to get positive proportions of rank-zero and rank-one twists, in the direction of Goldfeld's conjecture. This rests on the README's motivation and on CGLS §5.2.

## Not verifiable

- none

Automatic checks set aside as false positives: my own run of the checks did not know which folders belong to this pull request. It reported the 45 changed files in the pull request's other roadmap folders as changes outside this folder. Each one is in a folder this pull request owns, and the worker's run, which knows the list, passed.

## Source issues

- none (the two CGLS gaps recorded by the earlier full review, at Corollary 5.2.3 and Remark 5.2.4 on printed p. 575, stand as recorded there).

## For the human reviewers

- **Scope.** `TauCetiRoadmap/RankZeroOneBSDPartII/README.md` lines 11 and 466–468 add a good-at-3 twist hypothesis to CGLS Corollary 5.2.3 (p. 575). The roadmap's §5.3 shows the corollary as printed is not reached by this method for y²+xy+3y=x³.
- **Not tested.** `Suggested.lean` declares nothing, and its docstring names every headline as not statable at the pins, so the build tests no mathematics of this roadmap.
