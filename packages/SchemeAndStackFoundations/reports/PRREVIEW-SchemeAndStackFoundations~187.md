# Review of SchemeAndStackFoundations (pull request #8224 at c434c44)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 70 changed lines since `aac8359`. The change adds §2.26 (the restriction sequence of a section regular on a module, and the layers of a module on `nD`) and §3.9 (Riemann–Roch along a divisor, interpolation of germs, and surjectivity onto the zero scheme, on proper schemes of dimension at most one); the folder's text is the same as at the head the previous review read. I recomputed every statement, route and Check on explicit instances and opened the two cited Tau Ceti declarations at the pin: all are true, and there is no finding. Accepted, with five small corrections and two format notes, none blocking; nothing is left for a human to decide.

## C01 — Six other open pull requests add a §2.26 to this README, and four of them merge first, but the description speaks only of §3.9

Pull requests #7673, #7685, #7710 and #8015 each add a different section numbered §2.26 at the end of Layer 2, and the description's own order for this folder places them before this pull request; #8268 and #8864 add a §2.26 as well and come after. The second to merge renumbers its addition and its citations. For §2.26 that is this pull request: the heading at README line 6696 moves, and with it the citations of SchemeAndStackFoundations §2.26 in TwistedBundlesAndHermitianPencilsPartIV (its 1.1, 5.3 and 8.3, the Dependencies, the scope and the supplier contracts). The description has a paragraph of this kind for §3.9 and for HeightsRationalPointsAndObstructions §2.30; a third, for §2.26, naming those four pull requests, would complete it.

## C02 — #7685 adds to this README the vector-bundle case of both statements of §2.26, so after both merge the roadmap states that case twice

The §2.28 that #7685 adds (*thickDivisor_filtration*) states `0 → M(−nD) → M → M|_{nD} → 0` for a vector bundle `M` on `X`, and the filtration of a vector bundle on `nD` with graded pieces `M|_D ⊗ O(−jD)`. These are §2.26's *Restriction* with `s` the canonical section of `O(nD)`, and its *Layers* with the sentence "vector bundles on `nD` satisfy it". Its §2.29(b) is the Euler-characteristic step of §3.9(1). Whichever lands second would make the vector-bundle statement a stated consequence of the general one, in one sentence, rather than leave the two side by side.

## C03 — The new sections generalise statements that exist for locally free modules, and only clause (1) of §3.9 says so

An implementer who knows the special case starts from it. §2.26's *Restriction* (line 6698) generalises Tau Ceti's `AlgebraicGeometry.Scheme.IdealSheafData.shortExact_tensor_toPushforwardSubscheme` (`TauCeti/AlgebraicGeometry/IdealSheaf/TensorSequence.lean`); §3.9(3) generalises `AlgebraicGeometry.Scheme.IdealSheafData.surjective_tensorRestriction_of_subsingleton_cohomology_one` in the same file; and for `M` locally free and `A = O(Z)`, §3.9(1) is §3.3's twist formula `deg E(D) = deg E + r·deg D`. The route of (1) names its Tau Ceti counterpart and says "here `M` need only be free along `Z`"; one such clause in each of the other places would do.

## C04 — The route of §3.9 uses §2.26's restriction sequence, but its *Needs:* line does not list §2.26

The route of (1) (lines 7271–7275) shows that multiplication by `s` is injective with cokernel `(M ⊗ A^j)|_Z`, and the route of (3) (line 7280) writes `0 → I → M → M|_Z → 0`. Both are §2.26's *Restriction*, for `M ⊗ A^j` and for the image of `M ⊗ A⁻¹`. The *Needs:* line (line 7282) lists §§2.6 and 3.3 only, so a schedule read from it does not place §3.9 after §2.26. Add §2.26 there, or say in the route that the sequence is re-derived.

## C05 — The last Check of §3.9 needs `x` to be a rational point

The Check at line 7295 takes "one point `x`" of `ℙ¹`, a uniformiser `u` and `l = 2`, and gives `dim O_(ℙ¹,x)/(u²) = 2`. At a closed point of degree `d` the dimension is `2d` (4 at a point of degree 2 of `ℙ¹_ℝ`), so the stated value holds only for `d = 1`; the Check's conclusion holds at every point. "a rational point `x`" makes it exact.

## N01 — The title of §2.26 says "flat along a multiple divisor", and the text never ties the phrase to its condition

The condition (the kernel of `x^b` is `x^a·M` for `a + b = n`) is the vanishing of `Tor_1^{O_(nD)}(O_(bD), M)` for `b ≤ n`; it holds for every flat `O_(nD)`-module and for some that are not flat (`k[x,y]/(x², y)` over `k[x,y]/(x²)`). One clause saying so would tell the reader which flatness the title means.

## N02 — `## Downstream consumers` does not name the roadmap the two sections serve

A line "TwistedBundlesAndHermitianPencilsPartIV uses §2.26 in its 1.1, 5.3 and 8.3 and §3.9 in its 5.2" would keep that list a full record.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.26 *Restriction* | `M = k[t]`, `s = t`; `M = k[t]/(t)`, `s = t`; `s` a unit | `0 → k[t] → k[t] → k → 0` exact; kernel `k ≠ 0`, hypothesis fails; `Z = ∅`, cokernel 0 | true; regularity needed | C03 |
| 2.26 *Layers*, forward | `M = k[x]/x³`, `n = 3`; `M = k[x,y]/(x², y)`, `n = 2` | `ker x = x²M`, `ker x² = xM`, layers `k, k, k`; `ker x = xM`, layers `k, k` | true; boundary cases `a = 0`, `b = 0` hold since `xⁿM = 0` | N01 |
| 2.26 *Layers*, converse | `M = k[x]/x³ ⊕ k[x]/x`, `n = 3` | `ker x = x²M ⊕ k ≠ x²M`; `M/xM = k² → xM/x²M = k` not injective | both sides fail together | none |
| 2.26 route, injectivity and induction | `x^j v = x^(j+1) w`; `x^b v = 0`, `v = x^c u`, `c < n − b` | `v − xw ∈ ker x^j = x^(n−j)M ⊆ xM` as `n − j ≥ 1`; `x^(b+c)u = 0`, `b + c < n` gives `u ∈ xM` | holds | none |
| 2.26 Checks | `ℙ²`, line, `n = 2`; `M = O_D` on `2D`; `s = 0`; `n = 1` | layers `O_D`, `I/I² = O_D(−1)`; `ker x = O_D ≠ 0 = xM`; zero map not injective; condition reads `xM = 0` | true | none |
| 3.9 hypotheses | `Z` for `s` regular on `O_X`, `dim X ≤ 1` | `Z` avoids points with artinian local ring, so has dimension 0 and is finite | "finite over `k`" follows | none |
| 3.9(1) | `ℙ¹`, `A = O(2)`, `M = O`; double line in `ℙ²`, `A = O(1)`; `Z = ∅` | `2n + 1 = 1 + n·1·2`; `χ(O_X(n)) = 2n + 1 = 1 + n·2`; `χ` constant | true | C02, C03 |
| 3.9(1) Checks 1–2 | `ℙ¹`, `O(1)`; `L₁ ∪ L₂`, `M = O_(L₁)` | `1 + n`; ranks 1 at `a`, 0 at `b`; true value `1 + n`, formula with `r = 1` gives `1 + 2n` | true | none |
| 3.9(2) | `ℙ¹`, `L = O(2)`, rational `x`, `l = 2`; point of degree 2, `L = O(1)`, `l = 1` | `3 > 2`, a square of a linear form works; `2 ≤ 2`, no linear form vanishes there | true; strict inequality needed | none |
| 3.9(2) Checks 3–4 | `u = 0`, `l = 1`; uniformiser, `l = 2` | quotient `O_x` infinite-dimensional, germ map injective; `2 ≤ 2` at a rational point, `2d` at degree `d` | Check 3 true; Check 4 exact for rational `x` | C05 |
| 3.9(3) | `ℙ¹`, `A = O(1)`: `M = O(1)`; `M = O(−1)`; `M = O ⊕ k(z)`, `z ∈ Z` | `H¹(O) = 0`, `k² → k` onto; `H¹(O(−2)) = k`, hypothesis fails, `0 → k` not onto; `k² → k²` onto | true, also for `M` not free on `Z` | C03, C04 |
| 3.9(3) route | `0 → K → M ⊗ A⁻¹ → I → 0` | `H¹(M ⊗ A⁻¹) → H¹(I) → H²(K) = 0` by §2.6 `proper_fibreDimension_vanishing`, `d = 1` | holds | none |

§§2.26 and 3.9 cite no other roadmap (their *Needs:* lines name §0.4, §§2.6 and 3.3 of this roadmap and two Tau Ceti declarations), so there is no table of supplier citations.

- Previous review (at `0205b7e`): no finding; its C01–C05, N01, N02 stand at this head, the folder's text being unchanged (`git diff 0205b7e c434c44` on the folder is empty). C01 now counts #8268 and #8864 too.
- Record: 70 lines added, 0 removed; no layer, section, Check or heading removed or renumbered; §2.26 follows §2.25 and §3.9 follows §3.8, each before its layer's Examples; no bare `§2.26` or `§3.9` on main. The change adds no list line.
- Library declarations opened at the pin: `AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf` (`TauCeti/AlgebraicGeometry/IdealSheaf/RestrictionEulerCharacteristic.lean`, for a `FiniteLocallyFreeSheaf`); `AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support` (`TauCeti/AlgebraicGeometry/VectorBundle/EulerCharacteristic.lean`, constant rank `r`, finite support); `shortExact_tensor_toPushforwardSubscheme` and `surjective_tensorRestriction_of_subsingleton_cohomology_one` (`TauCeti/AlgebraicGeometry/IdealSheaf/TensorSequence.lean`). Each is the locally free case; none states the new sections.
- Sources: the seeded sample meets the change at 2.26 only; it cites no source and its derivation is written out in its route, checked line by line above. 0 locators in the changed text.
- Cross-roadmap: the 14 citations of SchemeAndStackFoundations §§2.26 and 3.9 in TwistedBundlesAndHermitianPencilsPartIV read against the sections; #7685's §§2.28–2.29 and #8268's §2.27 of this README read at their heads.
- Automatic checks, run again: `depcheck: 137 roadmaps, 692 edges, 0 problem(s)`; `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`; `signs: 0 problem(s)`; no supplier gap; every file changed outside the folder lies in the pull request's own folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits with 66 warnings, all `declaration uses sorry`; the change adds no declaration and no backticked name of the roadmap's own.
- Downstream use: PartIV 1.1 layer statement, 3 clauses: `D` with local equation → §2.26 hypotheses; the kernel condition → §2.26 *Layers*; the isomorphisms → §2.26 *Layers*. PartIV 5.2, 3 clauses: the count → §3.9(1); the lift → §3.9(2) and (3); `H¹` vanishing → its own hypothesis.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (main and open heads); nothing shared. The vector-bundle filtration on `nD` is also added by #7685 to this same roadmap (C02), so its owner is this roadmap either way.

Source independence: changed passages only; 6 passages compared with 1 source (Stacks, Section 33.44 and Definition 31.14.1), none shared; 0 locators in the changed text; contents not compared, no layer added, removed or reordered.

Research link: §§2.26 and 3.9 are the layer and Euler-characteristic computations on thickened curves that TwistedBundlesAndHermitianPencilsPartIV uses towards the Tate conjecture for divisors on surfaces over finite fields; §3.9(1) extends Stacks, Lemma 33.44.9. Rests on the README and on Stacks §33.44.

Scope: mainstream mathematics — the change adds two standard sections on coherent cohomology and curves; Stacks project, Lemma 33.44.9 (0AYY) and Definition 31.14.1 (01WR), read at the tags, state the vector-bundle form of §3.9(1) and the divisors of §2.26. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: the worker's fingerprint report could not be made, and the pull request has no record file under `goals/fingerprint-changes/`; whether the two added sections need one was not determined here.

## Source issues

- none

## For the human reviewers

- none
