# Review of TopologicalManifolds (pull request #7231 at a92d2cd)
**Verdict:** needs changes

**Summary.** Changes are still needed: the two findings of the previous review stand unchanged at this head. Kirby's lemma in §3.2 is stated for every homeomorphism of the torus and is false for orientation-reversing ones, and the routes to `Θ₅ = 0` and `Θ₆ = 0` take the stems `π₅ˢ = 0` and `π₆ˢ = ℤ/2` from a Check of StringOrientation §2.3, which proves neither. The only change since the previous review, three lines naming PositivityOfUniversalPairings as a consumer of §3.5, is correct. One small correction is carried over and there is no format note; the three questions for the humans stand.

## R01 (P2) — Kirby's lemma in §3.2 is false as stated: an orientation-reversing homeomorphism of `Tⁿ` is not stable

§3.2 asks for a proof of "every homeomorphism `h` of `Tⁿ`, with the stable structure given by the covering `e : ℝⁿ → Tⁿ`, is stable" (lines 350–351), so an implementer is asked to prove a false statement. Take `r(x₁, …, x_n) = (−x₁, x₂, …, x_n)` on `Tⁿ`. In the charts given by `e` it is the restriction of a linear reflection of `ℝⁿ`, which has local degree `−1` at every point. By the definition of the same section, `r` would have to agree near each point with a stable homeomorphism of `ℝⁿ`, and those have local degree `+1` everywhere: each factor is the identity on an open set. The Check of §4.1 says the same of a reflection of `ℝⁿ`. The route shows the gap: it normalises the action on `π₁` by Proposition 4, which gives only matrices in `SL_n(ℤ)`, so it does not reach an `h` whose action has determinant `−1`.

The same paragraph says that "smooth and PL manifolds are stable manifolds" (lines 342–343). The transition maps of a stable atlas preserve orientation, so this holds for oriented manifolds only; the Möbius band has no stable atlas.

The smallest repair is to state the lemma for orientation-preserving homeomorphisms of `Tⁿ` and to write "oriented smooth and PL manifolds". Two uses then need one clause each. In §4.1 (lines 631–633) choose the PL homeomorphism `k : Tⁿ → τ̃` so that `k⁻¹ ∘ f̃` preserves orientation, composing `k` with a coordinate reflection of `Tⁿ` if necessary. In §4.3 (lines 728–730) say how hypothesis (H) is met when `M` is not orientable, or which notion of stable atlas KS use there.

## R02 (P2) — The stems `π₅ˢ = 0` and `π₆ˢ = ℤ/2` are taken from a Check of StringOrientation §2.3, which does not prove them

§3.4 step (2) needs `π₅ˢ = 0` to make a homotopy 5-sphere a framed boundary, and §6.2 needs `π₆ˢ = ℤ/2` to make the Kervaire–Arf invariant a bijection on `Ω₆^fr`. Both cite "StringOrientation §2.3, the value … in its Checks" (lines 414–415 and 979–980). StringOrientation §2.3 on main proves `Ω_n^fr ≅ π_nS` and takes `π₃S ≅ ℤ/24` from EllipticCohomology; its only mention of the other stems is the Check line "`π₄=π₅=0` and `π₆=ℤ/2` on both sides of the unit" (its line 496), a sanity value with no route and no target. So `Θ₅ = 0`, `Θ₆ = 0`, `Γ₅ = Γ₆ = 0`, the five-dimensional case of §4.1 and the smoothing theorem of §6.2 rest on two values that no cited section proves.

A section that proves exactly these values exists: the pull request that adds SurgeryTheory, on which this one already depends, adds StableHomotopyKTheory §7.36, "The stable stems in degrees four to six". The smallest repair is to cite StableHomotopyKTheory §7.36 for the two stems in §§3.4 and 6.2, in their `*Needs:*` lines (lines 431 and 995), in the Dependencies of Layers 3 and 6 (lines 572 and 1115) and under StableHomotopyKTheory in the supplier contracts, keeping StringOrientation §2.3 for `Ω_n^fr ≅ π_nˢ` alone. The description's phrase "StringOrientation (framed Pontryagin–Thom and the low stems)" changes with it. The alternative is to prove the two stems in this roadmap.

## C01 — `metadata.toml` lacks the line `core = true`

The file holds only `topic = "math.GT"`. The roadmap is topology, and FourManifolds and GeometricTopology on main carry `core = true` after the same topic. Without the key, workers that pick core roadmaps pass this one over. Add the line.

## Questions for the author

- In §4.3 (lines 726–727) the conclusion has `σ` "extending `ρ` near any closed subset of `U`" and a concordance "rel `U × ℝˢ`". The second clause already forces `σ = ρ` on all of `U`, which is the form of FNOP Theorem 4.16; the first clause then adds nothing. Which form does KS Essay I Theorem 5.1 state? I could not read the book. The question stands from the two previous reviews.

## Previous findings

- R01 — not repaired: "every homeomorphism `h` of `Tⁿ`, with the stable structure given by the covering `e : ℝⁿ → Tⁿ`, is stable" (lines 350–351, unchanged). Written again as R01.
- R02 — not repaired: "(StringOrientation §2.3, the value `π₅ˢ = 0` in its Checks)" (lines 414–415) and the same for `π₆ˢ = ℤ/2` (lines 979–980), unchanged. Written again as R02.
- C01 — not applied: `metadata.toml` is still the one line `topic = "math.GT"`. Written again as C01.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.2 Kirby's lemma (unchanged text) | reflection `r` of `Tⁿ`; translation | `r` has local degree −1; stable maps of `ℝⁿ` have +1; translation `x + tv → x` isotopic to id | false for det −1 | R01 |
| 3.4 `Θ₅ = 0` (unchanged text) | stems; `Σ = S⁵` | `π₅(BO) = π₄(O) = 0`; `L₆(ℤ) = ℤ/2`, 1 + 1 = 0 after `S³ × S³`; `π₅ˢ = 0` only a Check where cited | route holds; one input unowned | R02 |
| 6.2 `Θ₆ = 0` (unchanged text) | two framed classes | invariant 1 on `S³ × S³`, 0 on `S⁶`: bijective only if `π₆ˢ` has 2 elements; that value only a Check where cited | route holds; one input unowned | R02 |
| 3.5 automorphisms of the form of `#_r (S² × S²)`, cited by the new consumer line | `r = 1` | isometries of `[[0,1],[1,0]]`: `±id`, `±swap`, 4 in all; reflection × reflection acts as −1 on both classes, degree (−1)(−1) = +1 | holds; consumer line describes it correctly | none |
| 3.5 bounding with a prescribed kernel, cited by the new consumer line | `M = S² × S²`, `K₂` = second factor | `V′ = S² × D³`: `H₂(M) → H₂(V′) = ℤ` kills exactly the `∂D³` class, kernel `K₂` of rank 1 | holds; consumer line describes it correctly | none |

The rows for the untouched statements stand as in the previous review, of `4c91697`.

- The change: three lines added under Downstream consumers (lines 1651–1653); no section, target, source, `*Needs:*` line or Lean declaration changes. Nothing changes outside the folder.
- The new consumer line resolved: PositivityOfUniversalPairings, at the head of its open pull request, cites "TopologicalManifolds §3.5" for exactly the two items named (its Layer 14 route, README lines 1626–1628, and the `*Needs:*` line at 1657), for even forms. The line makes no supplier edge here, so no cycle arises.
- Cross-roadmap citations re-resolved for the findings: StringOrientation §2.3 on main (line 496, a Check); StableHomotopyKTheory §7.36 exists at the head of the pull request that adds SurgeryTheory.
- Dependency check, run as given: `depcheck: 55 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check, run as given: 85 lines, all of the form "no roadmap has that name", for SurgeryTheory (64), WhiteheadTorsionAndSCobordism (17), GeometricTopologyPartII (2), PseudoIsotopy (1) and DiffeomorphismGroupsOfThreeManifolds (1); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TopologicalManifolds/Suggested.lean` gives ten `sorry` warnings and nothing else. The file did not change since the previous review.
- Pull request text against this head: the title and description still describe the change; the added consumer line needs no mention. The one phrase that a repair of R02 changes is named there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4 | StringOrientation §2.3 | yes | partly | `Ω^fr ≅ πˢ` proved; `π₅ˢ = 0` only a Check (R02) |
| 6.2 | StringOrientation §2.3 | yes | partly | `π₆ˢ = ℤ/2` only a Check (R02) |

The changed passage is not a section with a `*Needs:*` line and cites no supplier; the other rows stand as in the previous review.

Overlap check: read PositivityOfUniversalPairings (open, its Layer 14 and Scope), SurgeryTheory (open) and FourManifolds (main). Shared with PositivityOfUniversalPairings: Wall's realization of automorphisms of the form of `#_r (S² × S²)` and bounding with a prescribed kernel, owned here (§3.5) and cited there; its odd-form case is stated there and not here. The other shared objects are as in the previous review.

Source independence: changed passages only; 1 passage (the consumer line) compared with 0 sources, since it cites none and summarises §3.5 in the roadmap's own words; largest share KS, about 52 of about 150 locator mentions; contents not compared again (no layer added, removed or reordered), and KS's text could not be read.

Research link: the headline targets are the foundational theorems of Kirby–Siebenmann (1977), Kirby (1969) and Edwards–Kirby (1971) that four-manifold topology builds on (Freedman–Quinn 1990; Friedl–Nagel–Orson–Powell use them throughout). Rests on the README and on FNOP.

Scope: mainstream mathematics — geometric topology; headline targets in Kirby–Siebenmann, *Foundational Essays*, Annals of Mathematics Studies 88, Princeton University Press 1977, Kirby, Ann. of Math. 89 (1969), and Edwards–Kirby, Ann. of Math. 93 (1971); the two journal records seen through their DOIs this round, the publisher's page in the previous round. No cited author matches the pull request's author.

## Not verifiable

- Kirby–Siebenmann, *Foundational Essays* (Princeton University Press, 1977): no legal open copy; as in the previous review, every KS locator that FNOP does not quote is unchecked.
- Kirby, Ann. of Math. 89 (1969) (§§3.2 and 4.1): paywalled. R01 rests on a computation, not on the paper's wording.
- Wall, J. London Math. Soc. 39 (1964), both papers (§3.5, which the new consumer line names): not read; the line was checked against §3.5 and against the consumer's own text, not against Wall.

Automatic checks set aside as false positives: the 85 lines of the section check that say no roadmap is named SurgeryTheory, WhiteheadTorsionAndSCobordism, PseudoIsotopy, DiffeomorphismGroupsOfThreeManifolds or GeometricTopologyPartII. The check reads only this branch's tree, and those five suppliers are open pull requests that the description lists as merging first.

## Source issues

- none

## For the human reviewers

- **Homotopy spheres stated twice.** The project's never-cite list names HomotopySpheres, so this head states `Θ_n`, `Θ₅ = 0` and `Θ₆ = 0` itself (README §§3.4, 6.1, 6.2). HomotopySpheres on main states `Θ_n` and `Θ₆ = 0` too. A human decides which stands.
- **Inputs of FourManifolds owned by a later roadmap.** FourManifolds §§3.4 and 3.6 take the punctured-torus immersion, `BTOP`, `TOP/PL` and `ks` from gaps addressed to GeometricTopology. This roadmap, later in the merge order, states them (§§1.3, 3.1, 3.2, 5.1, 5.2) and cites FourManifolds §§3.4 and 3.6.
- **Not tested against KS.** Kirby–Siebenmann's book, the source with the largest share of locators, could not be read; wording and arrangement were checked through FNOP's quotations only.
