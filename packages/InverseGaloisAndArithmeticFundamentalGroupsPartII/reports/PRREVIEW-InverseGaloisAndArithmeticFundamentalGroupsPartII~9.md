# Review of InverseGaloisAndArithmeticFundamentalGroupsPartII (pull request #5314 at c153c4a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 349 changed lines since `66d1f26`. I checked every source locator that replaces a line number of the text extraction against the source at its printed page (EVW16, HW10, SMA59, HAT91, WAH08, CD95), the fifteen sampled sections against EVW16, HW10 and SMA59, the supplier sections the changed passages cite (GeometricTopology §§3.12–3.13, AlgebraicTopology §§5.10 and 8.21, and the sections of InverseGaloisAndArithmeticFundamentalGroups, ReductiveGroups, ClassifyingSpaces and DGAInfinity named in the changed units), the Tau Ceti declarations of §2.6 at the pin, the build and the dependency check. The previous review's correction on line-number locators is repaired and no finding remains. There are three small corrections, two of them on untouched text for a separate pull request, and no format notes; nothing is left for the human reviewers.

## C01 — The description does not say that this README's source locators were rewritten

A reader of the description expects the change to this folder to be the four converted gaps, §2.1's route sentence, §2.6's route, the Tau Ceti entries and the corrected arc contract. About seventy further lines of the README change: every locator of the form "`<key>` lines N" is deleted or replaced by the source's own number (for example "EVW16 lines 815–827" in §1.2 is now "the notation after Lemma 4.5", and "SMA59 lines 15–17, 124–129" in §2.1 is now "pp. 621, 624"), and the References entries for EVW16, SMA59 and HAT91 no longer speak of a cached text. No statement changes.

A sentence under "Notes for review" would cover it: "In InverseGaloisAndArithmeticFundamentalGroupsPartII, source locators that gave a line of a text extraction now give the theorem, section or printed page; no statement changes."

## C02 — Untouched text: four supplier gaps declared on main remain

`gap:reductive-salvetti-homotopy-type` (ReductiveGroups Layer 11B), `gap:algtop-borel-construction` (AlgebraicTopology Layer 5), `gap:geomtop-arc-isotopy-extension` (GeometricTopology §3.3) and `gap:dga-graded-tor-spectral-sequences` (DGAInfinity Layer 5) are still open contracts (the four paragraphs "What … must provide" of the supplier contracts, lines 1866, 1906, 1940 and 1962). Each would be stated in its supplier as a new section at the end of the named layer, or here if it is special to this roadmap, and cited in place of the token. The description says why the third is kept.

## C03 — Untouched text: README.md, three passages describe a §5.16 of ArithmeticStatisticsPartVIII that it no longer has

"Downstream consumers" (line 1549) says that ArithmeticStatisticsPartVIII takes the étale Betti bound "from its own §5.16 (*Uniform Betti numbers of Hurwitz schemes*)"; "Scope and ownership" (lines 1647–1653) says that its §5.16 states the component-ring stability, the graded `Tor` spectral sequences, the K-complex bound, the arc spectral sequence and the stability theorems, and that "it imports nothing from this roadmap"; the DGAInfinity contract (lines 1969–1971) says that its §5.16 (*Tor spectral sequences over graded algebras*) states the same spectral sequences. At this head ArithmeticStatisticsPartVIII §5.16 is "Top-degree traces and the uniform trace estimate", and its Scope and ownership says that this roadmap owns all of these, that it imports §0.2 and §5.3 from here, and that its §5.16 states neither the `Tor` spectral sequences nor the Betti bound.

The three passages would say instead that ArithmeticStatisticsPartVIII consumes §0.2 and §5.3 of this roadmap and states none of its theorems.

## Previous findings

The review of `85a65fc` had no finding; its two small corrections are accounted for.

- C01 (line-number locators) — repaired: "(EVW16 (4.5.1)–(4.5.3), p. 18; the notation after Lemma 4.5)", "(HW10, proof of Proposition 7.2, p. 35)", "Locators give the theorem number, the page and the section of the arXiv version". No "`<key>` line N" remains in the README or in `Suggested.lean`.
- C02 (four inherited gaps) — not repaired (untouched text): C02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| EVW16 locators (65 clauses) | each numbered item's page read from the running heads | (1.3.2), §1.4: p. 3; §1.11, §2.1: p. 8; (4.3.1): p. 17; (4.5.1)–(4.5.3): p. 18; Lemma 4.7: p. 19; (7.8.3): p. 35 | all agree | none |
| New locators for HW10, SMA59 | HW10 lines 1625–1667; SMA59 lines 15, 124 | Lemma 7.1 p. 34, its proof ends p. 35; Proposition 7.2 p. 35; Theorem B p. 621, Theorem 4 p. 624 | agree | none |
| Sample 0.7: `U_D` | EVW16 Lemma 3.5; `S₃`, transpositions, `D = 1` | source: `Σ_(g∈c) r_g^(D|g|)`, central; README: degree `D d = 2`, three summands | supports | none |
| Sample 1.2: `A(M)`, `δ(M)` | `R = k[t]`, `M = R`; `M = k` | `R[t] = 0`, `R/tR = k` in degree 0, `A(R) = 0`; `Tor_1(k, k) = k[1]` | agrees with (4.5.1)–(4.5.2) and the Checks | none |
| Sample 1.7: Lemma 4.7 | `i = 0, 1`; `b ≥ 2` | `i ≤ 1`: definition of `δ`; `(b−u−1)A1 + a + δ + A1 u ≤ δ + bA1` since `a ≤ A1` | holds with the shifted splice | none |
| Samples 1.11–1.13 | (4.1.1); `S_g` on an empty tuple, `∂s = b` | differential as in (4.1.1); `d S_g(;s) = r(b g b⁻¹) s = s r_g` by `r_g r_h = r_(ghg⁻¹) r_g` | agrees with Lemma 4.11's proof | none |
| Sample 1.15: Proposition 4.12 | `G` trivial, `R = k[t]` | `H_q K(R) = k` in degree `q` (`q` even), `0` (`q` odd); bound `A2 + q` | holds | none |
| Sample 1.16: Proposition 4.13 | `G` trivial, `M = k`, source constants `A1 = 0`, `A2 = 1` | source bound `1 + 0 + 0 + 1 = 2`; `H_3 K(k) = k[3]`, degree 3; with `A1 ≥ 1`: `1 + 3 + 4 + 2 = 10 ≥ 3` | README's constants needed; source issue | none |
| Samples 2.1, 2.2 | SMA59 Theorems B, 4; HW10 §7 | square diffeomorphisms equal to the identity near the boundary contractible; `A ⊂ F`, at most one arc at each `p_i` | supports | none |
| Samples 3.1, 3.3 | (5.0.2); Lemma 5.4 | `M_p = ⊕_n H_p(Hur_n)`; `d¹ = Σ (−1)^i [s_(q,i)⁻¹]`, removing `g_i`, prefixing `g_i^(g_(i+1)⋯g_q)` | agrees with §1.11's differential | none |
| Sample 4.2: Theorem 6.1 | `p = 0`; `p > 0` | `n > 3A0 p + A2 + A0 + 2` gives `n ≥ b + A0 + 3` for `b = A2 + 3A0 p`, and `n ≥ b + A0 + 2` for `b = A2 + 1` | holds | none |
| §2.6 against HW10 Proposition 7.2 | `d ≤ ⌊(p+1)/2⌋ ≤ p`; `k ≤ |Λ| − 2` | join `(|Λ| − d − 2)`-connected, `≥ |Λ| − p − 2 ≥ k − p` | holds; the sphere links come from the combinatorial balls | none |
| §3.2, §3.4 against AlgebraicTopology §5.10 | `X(n)_q = ∅` for `q ≥ n` | §5.10 converges when `X_q = ∅` for large `q`; `d¹` the alternating face sum | covers the use | none |
| Tau Ceti names of §2.6 and of the fat realization | 10 names and `fatRealization.skeleton` searched at the pin `f98bd9c` | each declared in the file the README names | present | none |
| `Suggested.lean` | elaboration at this head | exit 0; warnings: `sorry` at two declarations only | holds | none |
| Description against the head | sentences on this folder | `LinearEquiv.coe_toLinearMap` in `unmarkedStabilizer`; arc contract's three hypotheses; §2.1 and §2.6 notes; locator rewrite not stated | agrees but for C01 | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.3.2 *The Hurwitz braid action* | yes | yes | title present under §IG.3.2 on main |
| 0.4 | InverseGaloisAndArithmeticFundamentalGroups §IG.5.2 *Marked topological Hurwitz spaces* | yes | yes | exists |
| 0.4 | AlgebraicTopology Layer 5 | yes | no, inherited gap | Borel construction; C02 |
| 0.5 | InverseGaloisAndArithmeticFundamentalGroups §IG.5.1, §IG.5.2 | yes | yes | exists |
| 0.5 | ClassifyingSpaces Stage 4, item 17 | yes | yes | ClassifyingSpaces maps the item to its Layer 2, §2.3 (local coefficients) |
| 0.5 | AlgebraicTopology §5.3 | yes | yes | finite covers and transfer |
| 0.6 | InverseGaloisAndArithmeticFundamentalGroups §IG.3.2 *The braid-orbit monoid* | yes | yes | exists |
| 0.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.3.2 *Extracting an element of a single class* | yes | yes | exists |
| 1.2, 1.3, 1.5, 1.6, 1.7, 1.10, 1.16, 1.17 | DGAInfinity Layer 5 | yes | no, inherited gap | graded `Tor` spectral sequences; C02 |
| 1.13 | InverseGaloisAndArithmeticFundamentalGroups §IG.3.2 *The braid-orbit monoid* | yes | yes | exists |
| 2.1 | GeometricTopology §3.13 | yes | yes | verified: closed subgroup, permutation of a finite `P` |
| 2.1 | GeometricTopology §3.12 | yes | yes | verified: `TauCeti.DiscDiff 2` weakly contractible; straightening of compact families |
| 2.1 | GeometricTopology §3.3, §1.7.2 | yes | yes | exists |
| 2.1 | ReductiveGroups Layer 11A | yes | yes | plane configurations and braids, label 11A |
| 2.1 | AlgebraicTopology §8.1 | yes | yes | exists |
| 2.2 | AlgebraicTopology Layer 4; GeometricTopology §3.3 | yes | yes | exists |
| 2.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.5.1 | yes | yes | exists |
| 2.3 | AlgebraicTopology Layer 5 | yes | no, inherited gap | Borel construction; C02 |
| 2.5 | GeometricTopology §3.3, §1.7.2, Layer 3 (§3.13) | yes | yes, except arc systems | arc isotopy extension is the inherited gap; C02 |
| 2.6 | AlgebraicTopology Layer 4, §8.21 | yes | yes | verified: join bound; criterion with barycentric spheres |
| 2.6 | GeometricTopology §3.3, §1.7.2 | yes | yes, except arc systems | C02 |
| 3.1 | AlgebraicTopology Layer 2, §5.1 | yes | yes | exists |
| 3.2 | AlgebraicTopology §5.10, Layer 5 (§5.5), Layer 8 | yes | yes, except Borel | verified §5.10; C02 |
| 3.2 | InverseGaloisAndArithmeticFundamentalGroups §IG.5.2 | yes | yes | exists |
| 3.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.3.2 *The Hurwitz braid action* | yes | yes | exists |
| 3.3 | AlgebraicTopology Layer 5 (§5.1) | yes | yes, except Borel | C02 |
| 3.4 | AlgebraicTopology §5.10, Layer 5 | yes | yes | verified: first page, `d¹`, convergence |
| 4.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.5.2 | yes | yes | exists |
| 4.4 | InverseGaloisAndArithmeticFundamentalGroups §IG.5.2 *Forgetting the boundary marking* | yes | yes | exists |
| 4.4 | AlgebraicTopology Layer 2, §5.3, Layer 5 | yes | yes, except Borel | C02 |
| 5.1 | ReductiveGroups Layers 11A, 11B | yes | no for 11B, inherited gap | Salvetti homotopy type; C02 |
| 5.1 | InverseGaloisAndArithmeticFundamentalGroups §§IG.5.1, IG.5.2; AlgebraicTopology Layer 4, §5.3 | yes | yes | exists |
| 5.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.5.2, §IG.5.3, §IG.5.5, with the six titles named | yes | yes | each title present on main |
| 5.3 | ReductiveGroups Layer 11A | yes | yes | exists |

- The previous review's remarks: no finding; C01 repaired, C02 carried as C02 (see "Previous findings").
- Source locators checked against the text: 65 clauses for EVW16 by item and printed page, 9 for HW10, 3 for SMA59, 1 each for HAT91, WAH08 and CD95; the fifteen sampled sections read at their locators.
- Library declarations searched at the pin (Tau Ceti `f98bd9c`, unchanged since the previous review): the ten names of §2.6's *Needs:* line under `TauCeti/AlgebraicTopology/SimplicialComplex/` and `TauCeti.fatRealization.skeleton` in `FatRealization/Skeleton.lean`.
- Cross-roadmap citations resolved: the 34 rows above, at this head for the pull request's own folders and on main for the others.
- Automatic checks: the worker's all passed on this head; the four inherited gaps are C02; the whole-Mathlib import is a note, not a remark. None set aside.
- Elaboration: exit 0, `sorry` the only warning (two declarations). No declaration added, removed or restated against main, so the signatures and the one-tactic probe stand as on main.
- Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Against `main` the pull request changes 15 files, all in its own ten folders.
- The README as a record: 6 layers, no heading and no layer removed, retitled or added; each removed gap token is replaced by the supplier section that states it.

Overlap check: read SurfaceBundlesAndMappingClassGroupsOfSpheres (open), InverseGaloisAndArithmeticFundamentalGroups, GeometricTopology and TeichmullerGeometry (main). One shared object: the isomorphism of the braid group with the mapping class group of the marked disc, which this roadmap's §2.1 owns on main and SurfaceBundlesAndMappingClassGroupsOfSpheres Layer 2 states again without citing it; this roadmap is on main and earlier, so the citation is owed by the open roadmap, and the change under review does not touch the statement. One tree-wide open pull request also changes this README and merges cleanly with this head.

Source independence: changed passages only; 3 passages (the bad-simplex paragraph of §2.6, the reworded locator clauses of §§1.2, 1.3 and 2.6, the References sentences) compared with 2 sources (HW10 lines 1649–1667, EVW16 lines 773–827), none shared beyond a forced five-word term ("bad simplex of maximal dimension"); largest share EVW16, 66 of 88 source-key citations; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–4 build the arc resolution, its spectral sequence and the homological stability theorem for Hurwitz spaces of Ellenberg–Venkatesh–Westerland (2016), used for Cohen–Lenstra-type counts over function fields; the arc-complex connectivity is Hatcher–Wahl's (2010). Rests on the README's summary and on EVW16 §§4–6 and HW10 §7 as read.

## Not verifiable

- PAL60, Theorem A, in §2.1: settled as uncertified; cited by its locator alone.
- The pages of the published versions of EVW16 and HW10: the locators give the arXiv pages, as the References say, and only the arXiv texts were read.

## Source issues

- **Error** in EVW16 at Proposition 4.13, p. 21: the source says the degree of `H_q(K(M))` is bounded with slope `A1 = A(R)` in `q`; it should require `A1 ≥ 1`, since for trivial `G` and `M = k` the bound is 2 while `H_3` has degree 3; affects a stated result.
- **Misprint** in EVW16 at §5.2, p. 23: the source says `A_q = B_n/L_q` for every `q`, with `L_q` trivial for `q ≥ n − 2`; it should restrict to `0 ≤ q < n`, a `q`-simplex needing `q + 1` distinct endpoints; affects nothing.
- **Misprint** in EVW16 at (7.8.3), p. 35: the source says the stabilization isomorphism goes from `n` to `n + D` branch points; it should go from `n` to `n + deg U = n + D|g|`; affects nothing.
- **Gap** in HW10 at Proposition 7.2, p. 35: the source says the extension over the disc is simplicial for some triangulation and treats the link of a simplex as a sphere; it should take a combinatorial triangulation, whose links off the boundary are spheres; affects the proof.

## For the human reviewers

- none
