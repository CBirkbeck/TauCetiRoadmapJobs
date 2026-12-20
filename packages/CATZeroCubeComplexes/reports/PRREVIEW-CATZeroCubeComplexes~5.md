# Review of CATZeroCubeComplexes (pull request #7208 at 46a83a3)
**Verdict:** needs changes

**Summary.** Changes are needed. The three lines added since the last review (a consumer entry for SurfaceSubgroupsOfHyperbolicThreeManifolds) are correct, but none of the three findings of that review is repaired: §9.4 still gives the stabilizer of an essential hyperplane codimension one, §7.4 still says "for some (equivalently every) vertex", and §5.2 still calls the projection a combinatorial retraction. There are two small corrections and one format note, none blocking. Nothing is left for a human to decide.

## R01 (P1) — §9.4 says the stabilizer of an essential hyperplane has codimension one; it is the stabilizer of a halfspace that does, and the Check of §8.1 is a counterexample

The third item of §9.4 (lines 1199–1200) is unchanged: "hyperplane stabilizers are quasiconvex … and, for an essential hyperplane, of codimension one (§7.4)". An implementer cannot prove this, and a consumer who takes hyperplane stabilizers as codimension-one subgroups gets a false input.

Take `G = D∞ = ⟨s, t | s², t²⟩` acting on the line with vertices `ℤ`, `s` by `k ↦ 1 − k` and `t` by `k ↦ −1 − k`. The action is proper and cocompact and `D∞` is hyperbolic. The hyperplane at `1/2` has halfspaces `{k ≥ 1}` and `{k ≤ 0}`; both contain orbit points arbitrarily far from it and its orbit is infinite, so it is essential in the sense of §7.4 and of §7.6. Its stabilizer is `⟨s⟩`, which exchanges the two halfspaces. The orbits of `⟨s⟩` on `ℤ` are the pairs `{k, 1 − k}`, so the coset graph is a ray, with one end: `⟨s⟩` does not have codimension one, as the README's own Check in §8.1 computes. The stabilizer of the halfspace is trivial, with `e(D∞, 1) = 2`.

The smallest repair: "the stabilizer of each halfspace of an essential hyperplane has codimension one (§7.4), and so does the hyperplane stabilizer when none of its elements exchanges the two halfspaces". It would help to say there which sense of "essential" is meant, since §7.4 and §7.6 define two.

## R02 (P1) — In §7.4, "cuts properly for some (equivalently every) vertex x" is not an equivalence, and with "some" the stabilizer of an essential halfspace need not have codimension one

The definition (lines 808–810) is unchanged and lets an implementer take either quantifier. They give different notions, and the first item of the section ("the stabilizer of an essential halfspace has codimension one", lines 815–816) is false for one of them.

Let `S` be the star with centre `c` and leaves `ℓ_q`, `q ∈ ℤ²`, and `X = S × ℝ` with the line cubulated at the integers. Let `G = ℤ² × ℤ` act by `(q, n) · (ℓ_p, m) = (ℓ_{p+q}, m + n)` and `(q, n) · (c, m) = (c, m + n)`. Let `h = {(ℓ_0, m) | m ∈ ℤ}`, a halfspace with infinite orbit `{ℓ_q × ℤ}`.

- For `x = (ℓ_0, 0)`: `h ∩ G x = {(ℓ_0, m)}` and `G x ∖ h = {(ℓ_p, m) | p ≠ 0}` are both unbounded.
- For `x′ = (c, 0)`: `h ∩ G x′ = ∅`.
- The stabilizer of `h` is `K = 0 × ℤ`, normal with `G/K = ℤ²`, so `e(G, K) = e(ℤ²) = 1`.

So `h` is essential if "some" is read and not if "every" is read, and only the second reading makes the theorem true. The sentence follows Roller, §11, definition (i) before Proposition 11.1, which has the same slip; Roller's proofs use the notion for every x.

The smallest repair is to write "if for every vertex x both `h ∩ G x` and its complement in `G x` are unbounded", and to drop "equivalently". The route's sentence "conversely, `A = {g | g x ∈ h}` for a vertex x" then stands as written.

## R03 (P2) — The projection of §5.2 is not a combinatorial map in the sense the Conventions fix, so "combinatorial retraction" misstates the first item

The Conventions take combinatorial maps from PolyhedralAndCubicalComplexesDictionary §6.3, where each cube goes by an isometry onto a face of the same dimension (`IsCombinatorialMap` in `Suggested.lean` asks for `unitCube (X.dim i) ≃ᵢ cubeFace G`). The first item of §5.2 (lines 521–523), unchanged, says the projection "extends to a combinatorial retraction `X → Y`", and its own parenthesis says cubes are collapsed. For X an edge and Y one of its ends, the retraction sends a 1-cube to a 0-cube. Stated with the roadmap's predicate, the item is false.

The smallest repair: "extends to a cellular retraction `X → Y` that maps each cube onto a cube of Y by the orthogonal projection onto a face, collapsing the directions of the hyperplanes not meeting Y". The 1-Lipschitz claim is unaffected.

## C01 — `metadata.toml` lacks `core = true`

The file still holds only `topic = "math.GR"`. The roadmap is geometric group theory and topology, which the repository's filing rules count as core. Add the line `core = true` after the topic.

## C02 — The description's list of consumers omits the one this head adds

The description says "Its consumers are RightAngledArtinGroupsAndSpecialCubeComplexes, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial and RelativelyHyperbolicGroupsAndDehnFilling." The README's Downstream consumers (lines 1360–1362) now name SurfaceSubgroupsOfHyperbolicThreeManifolds as well. Add it to that sentence: "…, RelativelyHyperbolicGroupsAndDehnFilling and SurfaceSubgroupsOfHyperbolicThreeManifolds".

## N01 — A stray space in "Lyndon– Schupp" (§2.2, line 274).

## Questions for the author

- §9.4 states superconvexity for bi-infinite combinatorial geodesics. AGM, Definition 5.12, says only "geodesic", and the proof of AGM, Lemma 5.15, differentiates a coordinate of a locally geodesic path, which suggests geodesics of the Euclidean metric. Is the combinatorial form the one CubulatedHyperbolicGroupsAreVirtuallySpecial §2.5 needs? I did not check that section's use, so I do not know whether both forms should be stated.

## Previous findings

- R01 — not repaired: lines 1199–1200 still read "hyperplane stabilizers are quasiconvex … and, for an essential hyperplane, of codimension one (§7.4)". Raised again as R01.
- R02 — not repaired: lines 808–809 still read "*cuts properly* if for some (equivalently every) vertex x both `h ∩ G x` and its complement in `G x` are unbounded". Raised again as R02.
- R03 — not repaired: line 521 still reads "the projection `π_Y` of §1.3 on vertices extends to a combinatorial retraction `X → Y`". Raised again as R03.
- The small correction on `metadata.toml` and the format note on "Lyndon– Schupp" are not taken up either; they stand as C01 and N01.

## Verified sound

| target | instance | README side | other side (source or computation) | result |
|---|---|---|---|---|
| Downstream consumers, new entry | SurfaceSubgroupsOfHyperbolicThreeManifolds §§7.3, 11.7 at its open head | uses §§8.1, 8.2 for peripheral walls; §9.2 walls with the §9.3 hypothesis for quasi-Fuchsian walls | §11.7 needs "CATZeroCubeComplexes §§8.1, 8.2"; §7.3 needs "§§8.1, 9.2, 9.3"; its contracts list the same four | sound |
| 8.2 properness (cited by the new entry) | `ℤ²`, one `ℤ × 0`-wall; then add the `0 × ℤ`-wall | `#((0,0),(n,0)) = 0`, not proper; then proper | translates `ℤ × (ℕ + k)` never separate points of second coordinate 0: count 0; translates `(ℕ + k) × ℤ`, `k = 1..n`: count n | sound |
| 9.2 geometric walls (cited by the new entry) | `ℤ` on `ℝ`, `H = 1`, `Z = {0}` | wall `{ℕ, −ℕ}`, intersection `{0}` H-finite | `U = {g ≥ 0}`, `V = {g ≤ 0}`, `U ∩ V = {0}`, one coset of the trivial group | sound |
| 9.4 hyperplane stabilizers | `D∞` on the line, hyperplane at 1/2 | stabilizer has codimension one | stabilizer `⟨s⟩`, orbits `{k, 1 − k}`, quotient a ray, one end; halfspace stabilizer trivial, two ends | R01 |
| 7.4 cuts properly | star over `ℤ²` times a line, `G = ℤ² × ℤ` | some ⇔ every | x on a leaf: both parts unbounded; x on the centre: `h ∩ G x = ∅`; stabilizer `0 × ℤ`, quotient `ℤ²`, one end | R02 |
| 5.2 projection | an edge onto one end | combinatorial retraction | 1-cube goes to a 0-cube; `IsCombinatorialMap` asks for an isometry onto a face of dimension `X.dim i` | R03 |

The rows for the untouched statements stand as in the previous review, of `e50dbb3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | SurfaceSubgroupsOfHyperbolicThreeManifolds (as a consumer; its §§7.3 and 11.7) | yes, at the head of its open pull request | yes: those sections cite this roadmap's §§8.1, 8.2, 9.2, 9.3 for what the entry says | a consumer entry, not a need |

- Source locators checked this round: none new; the diff cites no source. The locators the three findings rest on (Roller §11 (i), the Dictionary's §6.3) were read again at this head's text.
- Cross-roadmap citations resolved: the new entry against SurfaceSubgroupsOfHyperbolicThreeManifolds at its open head (its §§7.3, 11.7, its Layer 7 Dependencies and its supplier contract for this roadmap); this roadmap's §§8.1, 8.2, 9.2, 9.3 exist and state H-walls, properness from the number of separating walls, geometric walls and the boundary criterion.
- No file outside the folder is changed by the pull request; `Suggested.lean` and `metadata.toml` are unchanged since `e50dbb3`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `sorry` warnings and no error, as before.
- Dependency check: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`; no upward or cyclic edge.
- Section check: 59 unresolved citations (39 of PolyhedralAndCubicalComplexesDictionary, 19 of GromovHyperbolicGroups, 1 of AlgebraicTopology §1.7); no cycle, no held need, no section without needs.
- No unit of the folder changes fingerprint.

Overlap check: read SurfaceSubgroupsOfHyperbolicThreeManifolds (open, newly named here) and, as before, PolyhedralAndCubicalComplexesDictionary, CubicalHierarchiesAndCombination, RightAngledArtinGroupsAndSpecialCubeComplexes, CubulatedHyperbolicGroupsAreVirtuallySpecial, RelativelyHyperbolicGroupsAndDehnFilling (open), CoarseGeometryOfGroupsDictionary and GraphsOfSpaces (main). H-walls, geometric walls and the boundary criterion: this roadmap; the walls of quasi-Fuchsian subgroups and the peripheral walls: SurfaceSubgroupsOfHyperbolicThreeManifolds, which cites this roadmap for the former. Nothing has two owners.

Source independence: changed passages only: 1 passage (the new consumer entry) compared, it cites no source and shares no wording with one; largest share HW, 34 of about 140 locators in the layers; the arrangement was not compared again, since the diff adds, removes and reorders no layer.

Research link: Layers 6–9 (Sageev's dual complex, the Hruska–Wise criteria, the Bergeron–Wise criterion, superconvex cores) are the cubulation inputs of Agol's virtual Haken theorem (Agol 2013) and of Agol–Groves–Manning (2016), which uses Lemma 5.13 and the cubical subdivision. This rests on the README's downstream consumers and on those texts, read.

Scope: mainstream mathematics — headlines in Sageev (Proc. London Math. Soc. 71, 1995), Nica (Algebr. Geom. Topol. 4, 2004), Niblo–Reeves (Geom. Topol. 1, 1997), Hruska–Wise (Compos. Math. 150, 2014), Bergeron–Wise (Amer. J. Math. 134, 2012), Caprace–Sageev (GAFA 21, 2011); Nica's and Niblo–Reeves' venues read from the texts' running heads, the others as the README gives them.

## Not verifiable

- Sageev 1995, §4 and Theorems 4.10 and 4.13: paywalled; checked as stated in Roller §10.
- Chepoi 2000; Bandelt–Chepoi, §2; Haglund–Wise, *Special cube complexes*; Sageev–Wise 2015; Niblo–Reeves 2003; Bożejko–Januszkiewicz–Spatzier: no legal copy read. The README marks each "not consulted".
- Lyndon–Schupp, Chapter V §1; Wise, *From riches to raags*, §2: books with no open copy.
- Haglund 2008, Theorems H and 2.28: checked only as cited in AGM.
- Munro 2025, Theorem 2.1: checked only as cited in PolyhedralAndCubicalComplexesDictionary §8.1.

Automatic checks set aside as false positives: the check that every cited section exists reports 59 citations as unresolved. All are sections of PolyhedralAndCubicalComplexesDictionary and GromovHyperbolicGroups, or AlgebraicTopology §1.7. Each exists at the head of the open pull request that the description names as a dependency, and the check reads main only.

## Source issues

- **Error** in Roller at §11, definition (i) before Proposition 11.1, p. 85: the source says a halfspace cuts properly if both parts of some orbit are unbounded, and that this then holds for all orbits; it should require it for every point, since orbits of different points can differ; affects a stated result.
- **Error** in CS11 at Proposition 3.5, last sentence, p. 14: the source says the essential core embeds as an invariant convex subcomplex; it should say an invariant convex subcomplex splits as the core times a bounded factor (`ℤ/2 × ℤ` on a strip); affects a stated result.
- **Gap** in AGM at Lemma 5.13, p. 27: the source states the lemma for the fundamental group of any nonpositively curved cube complex; it should assume a proper cocompact action, which the proof uses through a compact set K; affects the proof.
- **Error** in Agol at §6: the source says the union of all hyperplanes is a locally convex subcomplex of the cubical subdivision; it should say each embedded hyperplane is, the union failing where two hyperplanes cross; affects the proof.
- **Misprint** in HW at Remarks 2.2–2.3, pp. 7–8: the source says duplicate vacuous walls are allowed, yet condition (3) of Remark 2.3 excludes duplicates of every partition; it should exempt the vacuous wall; affects nothing.

## For the human reviewers

- none
