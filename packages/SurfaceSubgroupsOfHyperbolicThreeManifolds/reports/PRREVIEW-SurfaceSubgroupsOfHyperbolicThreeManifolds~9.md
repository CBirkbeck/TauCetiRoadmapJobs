# Review of SurfaceSubgroupsOfHyperbolicThreeManifolds (pull request #7242 at d4a97ac)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The two findings of the previous review that this folder could repair are repaired, the boundary of the convex hull (§0.3) by its hypothesis and the use of Cooper–Futer's Theorem 2.2 in §11.8 by a volume hypothesis in §11.4 that step 9 of §11.8 now verifies with a computed bound; the third is deferred to a change outside the folder. There are two small corrections and no format note, none blocking; nothing is left for a human to decide.

## C01 — The cited theorems of §§0.8, 0.13 and 0.14 other than the λ-lemma still carry an author and no theorem number

The λ-lemma now has its locator (Mañé–Sad–Sullivan, §I.2, p. 193, proved in §II; read there, and correct). In §0.8 "Bers–Royden", "Slodkowski", "Tukia–Väisälä" and "Douady–Earle" (lines 443–458), in §0.13 "M. Hall" (line 610) and in §0.14 the enclosing theorem with its two monographs (line 648) are still cited without a theorem or section, so a reader cannot find the statement whose hypotheses are restated. Give each its number, as the other sections of Layer 0 do.

## C02 — In step 9 of §11.8 the end of the renamed `Z′` in a special cusp is contained in a slab; the text says it is one

Since step 6, `Z′` is the convex thickening. Line 2606 says "a special cusp is an excellent rank-one cusp (BC §3), after conjugation the slab `{|Im z| ≤ c, t ≥ h}`". That describes the special cusp of the piece `Q̂`; the thickening lies between that slab and the corresponding cusp of the thickened piece, and nothing in steps 3–6 makes its end a slab exactly. The bound needs only the containment: with `c` the half-width of the cusp of the thickened piece, `Th₁(Z′)` meets the cusp inside `{|Im z| ≤ c + t sinh 1, t ≥ h/e}`, and the volume computed there is as stated. Say "lies in an excellent rank-one cusp of the thickened piece, after conjugation in the slab …".

## Previous findings

- R01 — not repaired: deferred (D02)
- R02 — repaired: §11.4 now assumes "nonempty boundary such that `Th₁(Y)` has finite volume" and shows it for compact `∂Y`; step 9 of §11.8 bounds the volume of `Th₁(Z′)` in the special cusps (C02 on its wording).
- R03 — repaired: "when `A` is not contained in a round circle, `∂CH(A)` is a complete hyperbolic surface in its path metric"; the two-point and three-point hulls are a negative-control Check.
- C01 — repaired: §0.4 labels the compact noncuspidal core (3), as Kapovich–Liu's Theorem 1.4 does; §§0.4, 0.6 and 7.3 cite "(3)".
- C02 — partly repaired: "Mañé–Sad–Sullivan, the λ-lemma, §I.2, p. 193, proved in §II"; the other citations are as before (C01 of this report).
- C03 — repaired: "The bound on an elementary group, outside the item's hypothesis: for `Γ = ⟨z ↦ 2z⟩` …".
- C04 — repaired: "`Γ_Y` being torsion free as the fundamental group of the aspherical 3-manifold `Y`, whose universal cover is convex in `ℍ³`".
- C05 — repaired: "a rejoining of a covering surface descends to a rejoining of the covered one, the rejoined surfaces still covering".
- N01 — repaired: the conditions of §0.6 are (1)–(4), and §§0.6, 3.6 and 7.3 cite "(4)" where they cited "(5)".

## Deferred findings

- D01 — stands
- D02 — stands

## Verified sound

Abbreviations: CF Cooper–Futer (arXiv 1705.02890v3), BC Baker–Cooper (arXiv 1408.4691v2), KL Kapovich–Liu, TN Thurston's notes, MSS Mañé–Sad–Sullivan.

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| 0.3 boundary of the hull | `A = {0, ∞}`; three points; `ℝ̂`; a non-round Jordan curve | axis, ideal triangle, plane: all in a round circle, now excluded; the Jordan curve keeps two boundary components | repaired |
| 0.4 labels (3), (4) | KL Thm 1.4; every citation of §0.4 by label | (3) compact core, (4) finite-volume neighbourhood; lines 313, 315, 380, 1633, 2246 cite the right one; no "(2)" of §0.4 left | holds |
| 0.6 conditions (1)–(4) | citations at lines 380–382, 1112, 1626 | (2) ⇒ (3) ⇒ (4) ⇒ (1); §3.6 uses (4) ⇒ (1), §7.3 uses (2) ⇒ (4); no "(5)" left | holds |
| 0.8 λ-lemma locator | MSS p. 193 (line 42), §II (line 350) | stated in item 2 of §I on p. 193; §II is its proof | holds |
| 0.8 first Check | `f_t(z) = z·|z|^t` | `|μ| = |t|/|2 + t| ≤ |t|`; labelled elementary | holds |
| 8.4 Lemma 4.1, direction | wording against the previous round's reading of the counting paper, p. 17 | rejoining upstairs gives rejoining downstairs, covers preserved | repaired |
| 11.4 second item | compact `∂Y`; `Y = M` closed; CF Thm 2.2 (line 208) | `Th₁(Y) ∖ Y` in the closed 1-neighbourhood of `∂Y`, compact; `∂Y = ∅` excluded; CF assume `∂Y ≠ ∅` only and use the covering theorem | holds |
| 11.4 torsion-freeness | `Γ_Y = π₁Y`, `Ỹ` convex | `Ỹ` contractible of dimension 3, so `π₁Y` has no torsion | holds |
| 11.5 step 5 (uses 11.4) | its `Y` | "convex of finite volume with compact boundary": the compact case of §11.4 | holds |
| 11.8 step 6 renaming | CF proof of Thm 7.3 (lines 1276–1278) | CF rename `Z′` to its convex thickening | holds |
| 11.8 step 9 volume | slab `{|Im z| ≤ c, t ≥ h}` mod `z + a` | `sinh d((x + iy, t), {Im z = c}) = (y − c)/t`; `d(·, {t ≥ h}) = log(h/t)`; `∫_{h/e}^∞ 2a(c + t sinh 1)t⁻³ dt = a(e²c/h² + 2e sinh 1/h)` | holds; C02 |
| 11.8 one immersed slope (Lean) | unchanged statement; elaboration | `sorry` warning only; `m = 0` excluded as before | holds |

The rows of the previous review, of `77b6e6a`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | CATZeroSpaces §§1.1, 3.3 | yes | yes | CN midpoints; nearest-point projections |
| 0.3 | RealSemisimpleLieGroups §5.4 | yes | yes | convexity of the squared distance |
| 0.3 | GeometricTopology §7.1 | yes | yes | hyperbolic space and its isometries |
| 0.4 | GeometricTopology §§7.3, 7.3.1 | yes | yes | finite-volume manifolds; horoball patterns |
| 0.4 | CoarseGeometryOfGroupsDictionary §5.4 | yes | yes | geometrically finite convergence actions |
| 0.4 | FuchsianOrbifoldsPartII §0.3 | yes | yes | finite-area Nielsen core, cited at "(3)" |
| 0.4 | KleinianGroups §1.3 | yes | yes | covolume and cofiniteness |
| 0.6 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 4.2, 5.4 | yes | yes | quasi-isometries, word metrics, quasiconvex subgroups |
| 0.8 | TeichmullerGeometry §§5.2, 7.4 | yes | yes | Douady–Earle extension; quasiconformal maps |
| 3.6 | TeichmullerGeometry §§5.2, 7.4 | yes | yes | as for 0.8 |
| 7.3 | CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | |
| 7.3 | CATZeroCubeComplexes §§8.1, 9.2, 9.3 | yes | yes | at its open head: `H`-walls, walls at infinity, the boundary criterion |
| 11.8 | GeometricTopology §8.1 | yes | yes | Dehn's lemma |
| 11.8 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | Selberg's lemma |

§§8.4 and 11.4, also changed, cite this roadmap's sections only.

- Source locators checked against the text this round: 6 (MSS §I.2 and §II; CF Theorem 2.2 and its proof, Definition 7.1, the proof of Theorem 7.3; BC §3, excellent rank-one cusps). None of the seeded sample's sections changed beyond the label "(4)" in §3.6.
- Cross-roadmap citations resolved: the 14 rows above, on main and at the open head of CATZeroCubeComplexes.
- Elaboration: `lake env lean` of `Suggested.lean`, unchanged since `77b6e6a`: seven `sorry` warnings and nothing else.
- Dependency check: `depcheck: 64 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 328cbd6e9868`.
- The worker's automatic checks all passed at this head; nothing changes outside the roadmap folder.
- Title and description against this head: the change since `77b6e6a` alters nothing they describe (no section, target, supplier or declaration added or removed).
- Overlap check: read GeometricallyFiniteKleinianGroups, VirtualPropertiesOfThreeManifoldGroups, HomogeneousDynamicsOnHyperbolicManifolds (open); TeichmullerGeometry, CoarseGeometryOfGroupsDictionary, PlanarQuasiconformalMaps (main); the diff adds no object. Moduli of ring domains and removable sets: owner PlanarQuasiconformalMaps (D02). Walls of quasi-Fuchsian subgroups and peripheral walls: owner this roadmap.

Source independence: changed passages only; 6 passages compared with 5 sources (MSS, CF, BC, KL, TN), none shared; largest share Kahn–Wright, as in the previous review; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 3–7 are Kahn–Markovic's surface subgroup theorem (2012), its cusped and ubiquitous forms (Kahn–Wright 2021; Cooper–Futer 2019) and the walls that Bergeron–Wise (2012) turn into cubulations, on the way to Agol's virtual Haken theorem. Layers 9–10 are the Ehrenpreis conjecture (Kahn–Markovic 2015). This rests on the README Summary and on KW §1.

Scope: mainstream mathematics — Kahn–Markovic, Ann. of Math. 175 (2012) and 182 (2015), and Geom. Topol. 16 (2012); Kahn–Wright, Duke Math. J. 170 (2021); Cooper–Futer, Geom. Topol. 23 (2019); Bergeron–Wise, Amer. J. Math. 134 (2012). Venues verified from Crossref and arXiv journal references. No cited author matches the pull request's author.

## Not verifiable

- Tukia–Väisälä, Douady–Earle, Bers–Royden, Slodkowski, M. Hall, Johannson and Jaco–Shalen (§§0.8, 0.13, 0.14): not read; the README gives no theorem numbers to check (C01).
- Kahn–Markovic's counting paper was not opened again for Lemma 4.1; the new wording was compared with the previous review's reading of p. 17.

## Source issues

- none

## For the human reviewers

- none
