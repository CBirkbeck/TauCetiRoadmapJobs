# Review of CharacteristicSubmanifoldsOfThreeManifolds (pull request #7202 at 8e5296a)
**Verdict:** needs changes

**Summary.** Changes are needed, but only two one-line hypotheses: every finding of the previous review is repaired at this head (the one on `metadata.toml` is deferred). "Homotopically atoroidal implies atoroidal" is false when a boundary component of genus at least `2` compresses (R01), and the compression statement of §1.1 can end in discs or in spheres bounding no ball, which the Conventions do not call incompressible (R02). There is one small correction and one format note, and nothing is left for a human to decide.

## R01 (P2) — "Homotopically atoroidal implies atoroidal" fails when a boundary component of higher genus is compressible

The Conventions (lines 115–117) define homotopically atoroidal for a compact irreducible `M` by "every subgroup of `π₁(M)` isomorphic to `ℤ²` is conjugate into `π₁` of a boundary component" and add "it implies atoroidality (§2.3)". The deduction in §2.3 (lines 363–371) starts from "`π₁(T)` conjugate into `π₁(T₀)` for a boundary torus `T₀`", so it covers only the case in which the boundary component is a torus; nothing excludes a compressible component of genus `≥ 2`, whose image in `π₁(M)` can contain `ℤ²`.

An instance: let `M` be `T² × [−1, 1]` with one `1`-handle attached to `T² × {1}` and one to `T² × {−1}`. It is compact, orientable and irreducible (a boundary connected sum of `T² × I` and two solid tori), with two boundary components of genus `2`. `π₁(M) = ℤ ∗ ℤ² ∗ ℤ`, and by the Kurosh subgroup theorem every `ℤ²` in it is conjugate into the factor `ℤ²`, which lies in the image `ℤ² ∗ ℤ` of `π₁` of a boundary component: `M` is homotopically atoroidal. The torus `T² × {0}` is incompressible and is not `∂`-parallel: `M` has no torus boundary, and neither side is `T² × [0, 1]`. So `M` is not atoroidal.

The smallest repair: in the Conventions and in §2.3 state the implication for `∂M` incompressible (then a boundary component carrying `ℤ²` is a torus, and the argument of §2.3 applies), or define the notion with "of a torus component of `∂M`". §5.1, the only user, already assumes incompressible boundary.

## R02 (P2) — Compressing a surface need not end in an incompressible surface or the empty surface

§1.1 (lines 160–162) asks to prove that "compressing a surface along a disc and discarding sphere components that bound balls terminates … and leaves an incompressible surface or the empty surface". By the Conventions no sphere and no disc is incompressible, and `M` is not assumed irreducible or closed here, so the conclusion fails in two ways. In `S¹ × D²`, two meridian discs joined by a tube form a properly embedded annulus; compressing it along a meridian disc of the tube leaves the two meridian discs, which are essential discs and not incompressible surfaces. In `S¹ × S² # T³`, a torus obtained by tubing the essential sphere to itself along an arc compresses to that sphere, which bounds no ball and is not discarded.

The smallest repair: "leaves a surface each of whose components is incompressible, a disc, or a sphere bounding no ball (possibly empty)", or restrict the sentence to closed surfaces in an irreducible `M`, which is the case §§2.1 and 3.2 use.

## C01 — In §2.2 the word "consequently" does not give non-acylindricity for a planar base

§2.2 (lines 337–339) says an essential annulus with boundary in `∂ₕN` is vertical over an essential two-sided curve of `B`, and "consequently an `I`-bundle over `B` with `χ(B) < 0` is not acylindrical relative to `∂ₕN`". For `B` a pair of pants every simple closed curve is peripheral and, as the third Check of §1.5 says, no such annulus is essential. The statement is still true, by the Conventions' definition: the vertical annulus over a boundary-parallel curve is incompressible with boundary in `∂ₕN` and is parallel into `∂ᵥN`, not into `∂ₕN`. Would read: "consequently, or through the vertical annulus over a boundary-parallel curve when `B` has no essential two-sided curve, …".

## N01 — Two points of form in `Suggested.lean`

The section comment reads "Layer 8: excellent knots" where the README's layer is "excellent `1`-manifolds", and line 44 of the module docstring runs past 100 characters.

## Deferred findings

- D01 — stands

## Verified sound

Earlier findings (previous review, at 692f9b0):

- R01 — repaired: §1.5 "every `π₁`-injective map `(S¹ × [0, 1], S¹ × {0, 1}) → (M, ∂M ∖ int P)` is homotopic relative to the boundary into `∂M`"; §6.2 "or onto a frontier annulus of `C` together with two collars"; §6.3 and §6.4 follow; the Check "An annular frontier" computes the instance of that finding.
- R02 — repaired: the clause is gone, and the Check "Homotopic in `M`, not in `Σ`" (§6.3) records the torus-bundle instance.
- R03 — repaired: no needs line names SeifertFiberedSpaces or GeometricTopologyPartII; the needs go to GeometricTopology §§8.4, 8.5, 8.5.1 and GraphManifolds §§2.1, 2.2, 2.7, 2.8, all on main (table below), and §2.2 proves the incompressibility of `∂ₕN` itself.
- R04 — repaired: `centralizer_eq_jsjTorus_or_le_seifertPiece` is stated and elaborates; the docstring no longer lists the centralizer theorem as not stated.
- C01 — not repaired: deferred (D01)
- C02 — repaired: §4.2 "whose frontier is a union of properly embedded annuli and tori of `M`".
- N01 — repaired: none of the four sentences remains.

| statement | instances tried | values computed (README side / other side) | result | change |
|---|---|---|---|---|
| Conventions, homotopically atoroidal ⇒ atoroidal; §2.3 | `T² × [−1,1]` with a 1-handle on each end | every `ℤ² ≤ ℤ∗ℤ²∗ℤ` conjugate into boundary image `ℤ²∗ℤ` / `T²×{0}` incompressible, not `∂`-parallel | false | R01 |
| §1.1 (sample) compression | tubed meridian discs in `S¹×D²`; tubed sphere in `S¹×S² # T³` | README: incompressible or empty / two essential discs; a sphere bounding no ball | false | R02 |
| §1.1 (sample) subsurface criterion | annulus of slope `p` in `∂(S¹×D²)`; complement of a meridian | `π₁(S) → π₁(G) → π₁(M)` injective when no complementary disc / meridian annulus compresses | holds | none |
| §1.2 (sample) | annulus `∂`-compressed in `M` with incompressible `∂M`; Hatcher Lemmas 1.10, 1.11 | disc with inessential boundary, ball ⇒ `∂`-parallel; Lemma 1.11 is for torus boundary, as README says | holds | none |
| §1.3 (sample) | `Σ(2,3,7)`, trefoil exterior, `T³`; GeometricTopology §8.5.1 | `1/2+1/3+1/7 < 1`, no essential curve, no horizontal torus; §8.5.1 states the interior comparison | holds | none |
| §1.4 usefulness, products Check | `B³`; `F×I`, `F` annulus | sphere boundary ⇒ `B³`, excluded; crossings even, meridian disc of `annulus×I` crosses 4 times | holds | none |
| §1.5 pared, pared acylindrical | pants `× I`; `(T²×I, ∂)`; consumers' definitions | figure-eight cylinder: ends not freely homotopic in genus-2 `∂M` / Geometrization §5.3 and ScalarCurvature §0.1 use the same definition | holds | none |
| §2.1 (sample), Lean Waldhausen | `T³` coordinate tori; unknot and trefoil tori in `S³` | classes differ in `H₂` ⇒ not homotopic / null-homotopic but compressible, excluded by hypotheses | holds | none |
| §2.2 (sample) | pants base; Klein bottle base; closed nonorientable `χ<0` | no essential annulus over pants, still not acylindrical rel `∂ₕN` via peripheral curve; `∂ₕ → B` double cover | holds | C01 |
| §2.3 (sample) `I`-bundle theorem | `K̃`; degree-3 annulus in `∂(S¹×D²)`; `M ≃ B` | index 2; index 3 on a subsurface, not a component; closed surface subgroup of a surface group has finite index | holds | none |
| §3.2, Lean bound and `card_le` | Sol bundle, `T³`, `Σ_g×S¹` | `m' = 1, 0, 0 ≤ m = 1, 1, 3g−3`; independent ⇒ no product between distinct members ⇒ Hatcher 1.7 applies | holds | none |
| §3.3 union lemma | `Σ_g×I` with two caps; doubled `B ×~ I`; GraphManifolds §2.8 | horizontal `F_i` ⇒ `N_i` twisted `I`-bundle, `χ(B) = 1−g < 0`, vertical annulus / circle bundle over `B` | holds | none |
| §4.2 (sample) JS pairs | rectangle `E×[0,1]`; solid torus of degree `d`; `D²×I` | same solid torus in both parametrisations; `d = k·w`, `d=1` frontier `∂`-parallel (CFW10 line 1022) | holds | none |
| §4.3 (sample) | solid tori of degree 2; `K̃`; CFW10 Convention 4.14, lines 1047–1051; Hatcher Theorem 2.3 (b) | two annuli ⇒ `I`-pair over annulus, one ⇒ `D²(2)` / `M(0,1;1/2,1/2) = M(−1,1;)` | holds | none |
| §5.1 (sample) | `ℤ²` meeting or missing the fibre in closed Euclidean base; `T³` plane | central extension splits over finite index iff `e = 0`; rational plane not containing the fibre is horizontal | holds | none |
| §5.3 (sample) torus theorem, Checks | `S²(3,6,6)` with `(3,−1),(6,1),(6,1)`; parallel annuli in `P` | `χ = −1/3`, `e = 0`, horizontal genus `≥2`, no torus / pushed annulus not parallel into `P` | holds | none |
| §5.3 topological form of pared | pants `× I`; `T²×I ♮ S¹×D²`; two-handle example of R01 | pared and acylindrical rel `P` both hold; both fail in the last | holds | none |
| §5.4 (sample), Lean Scott | `T³`, closed hyperbolic, `Σ_g×S¹` | both alternatives / hypothesis empty / centre `ℤ` | holds | none |
| §6.2 (sample) simple pieces, minimal family | `M₁` glued to `M₂`, `M₃` along parallel annuli; pants `× I` glued along three annuli, two parallel; NS97 Definition 3.1, §4 | `{E₁,E₂}` not enough, `{E₁,E₂,Q''}` minimal, solid torus JS pair appears / source: parallel to frontier, product regions | holds | none |
| §6.3 pared acylindrical pieces | the two gluings above; composite knot (figure-eight # trefoil) | no simple piece keeps parallel frontier annuli; hyperbolic piece has torus frontier, not the gluing annulus | holds | none |
| §6.3 Bass–Serre step | subgroup of `π₁(C)` conjugate into a `Σ`-vertex group | fixes a path, so its first edge: conjugate in `π₁(C)` into a component of `P_C`; `ℤ²` ⇒ torus edge | holds | none |
| §6.4 last bullet | pants `× I`; `(M₁, E)` | `Σ = M`, not pared acylindrical / `Σ = E×I`, pared acylindrical | holds | none |
| §6.5 (sample), Lean centralizer | Sol; no JSJ torus and Seifert; closed hyperbolic; AFW15 Theorem 3.1 (line 1097) | `C(g) = π₁(T)`; `U = M`; hypothesis empty / cases (1), (3), with `C(g) ≤ hπ₁(C)h⁻¹` | holds | none |
| §6.6 (sample) | CFW10 lines 1949–1951; alternation of sides | even count, source says "a pair" | holds | none |
| §7.3 (sample), Lean finiteness | `T³`; closed hyperbolic; GeometricTopology §8.3 | `GL₃(ℤ)` infinite, `T³` Seifert so excluded / `π₀ Homeo ↠ Out(π₁)` through Waldhausen's theorem | holds | none |
| §8.1, §8.2 Lean Myers | Myers99 lines 376–386, 398–400; knot in `B³`; empty `J` | definition and Lemma 5.2 match; sphere parallel to `∂B³` bounds no ball | holds | none |
| §9.1 Lean Bonahon, §9.2 | `p = 1`; `(z,w) ↦ (z̄,w̄)` | genus-one case of Waldhausen for `S³`; acts by `−1` on `ℤ/p`, nontrivial for `p ≥ 3` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 2.1, 2.3, 3.1, 5.1, 5.2, 5.4, 7.3 | GeometricTopology §§1.3, 3.3, 8.1, 8.2, 8.3, 8.3.1, 11.2 | yes (main) | yes | loop and sphere theorems, Kneser finiteness for surfaces, hierarchies, Waldhausen's theorem, patterns |
| 1.3 | GeometricTopology §§7.3, 8.3.1, 8.4, 8.5.1 | yes (main) | yes | §8.5.1: interior atoroidality against boundary parallelism in the compact core |
| 1.4, 6.2, 7.1 | GeometricTopology §8.3.1 | yes (main) | yes | items 1–3 |
| 1.5, 5.3 | GeometricTopology §§7.2, 7.3 | yes (main) | yes | Checks |
| 2.2, 9.2 | GeometricTopology §§1.7, 1.7.2 | yes (main) | yes | surfaces, torus mapping classes |
| 3.2, 6.5, 6.6 | GeometricTopology §§8.5, 8.5.1 | yes (main) | yes | JSJ theorem, closed and torus boundary |
| 3.3, 4.1, 4.3, 5.1, 5.3, 7.2, 9.1 | GeometricTopology §8.4 | yes (main) | yes | vertical or horizontal; the two fibrations of `K̃`; classification; lens spaces |
| 8.2 | GeometricTopology §§1.3, 11.2 | yes (main) | yes | handle attachment, triangulations |
| 9.1, 9.2 | GeometricTopology §9.1 | yes (main) | yes | Heegaard splittings, Waldhausen for `S³` |
| 3.1 | GraphManifolds §1.3 | yes (main) | yes | gluing along boundary tori |
| 4.1 | GraphManifolds §§2.1, 2.8 | yes (main) | yes | base of a Seifert space; horizontal surface iff Euler number `0` |
| 4.2, 4.3 | GraphManifolds §2.2 | yes (main) | yes | `V(p, q)`, core of multiplicity `q` |
| 3.3, 5.3 | GraphManifolds §2.8 | yes (main) | yes | cutting along a horizontal surface gives an `I`-bundle |
| 6.5 | GraphManifolds §2.7 | yes (main) | yes | the fibre generates a normal cyclic subgroup |
| 2.1, 3.1, 6.3, 6.5 | GraphsOfSpaces §§5.1, 5.3, 6.1, 6.2 | yes (main) | yes | injectivity, tree of spaces, splitting, gluing |
| 9.2 Check | DiffeomorphismGroupsOfThreeManifolds §7.4 | yes (open head, a new roadmap) | yes | generalized Smale conjecture; Check only |

- Source locators checked against the text this round: 21, all of which hold (Hatcher Lemmas 1.10, 1.11, 1.16, 1.17, 1.18, Propositions 1.7, 1.14, Theorem 2.3; NS97 Definition 3.1, §4; AFW15 Theorems 1.8, 2.4, 3.1, Proposition 1.9, the Definition before 1.8; CFW10 Remarks 3.21, 4.7, 4.21, Definitions 4.4, 4.20, Convention 4.14 with §4.2, §6.1.1; Myers99 §5, Lemma 5.2, proof of Lemma 5.3).
- Library declarations opened at the pin: `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` (`TauCeti/Geometry/Manifold/Haken.lean`); the others as recorded in the previous review, unchanged at this pin.
- Cross-roadmap citations resolved: every cited section found, 16 rows above over 4 roadmaps (3 on main, 1 at an open head); the statements used were reread.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`; no upward or cyclic edge.
- Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (11 theorems). The elaborated types of all 13 declarations were compared with the README; the two definitions keep only `[MetricSpace M]`, all their bodies mention. One-tactic probe (`rfl`, `trivial`, `infer_instance`, `simp`) closes none of the 11.
- Downstream use: the union lemma for acylindrical caps (TamenessAndTheCoveringTheorem), 5 clauses: `C` irreducible with incompressible boundary → §§1.1, 1.3; caps excellent → §§8.1, 8.2; gluing → §3.1; atoroidal → §3.3 with §2.2; not Seifert → GeometricTopology §8.4, GraphManifolds §2.8.
- Downstream use: pared acylindricity of the complementary pieces (PositivityOfUniversalPairings, HyperbolizationOfHakenManifolds), 5 clauses: `Σ` → §6.1; frontier `P_C` → §4.2; pared → §1.5; pared acylindrical → §1.5 (now the consumers' notion); maps into `Σ` → §6.3. The torus theorems and the centralizer theorem (GeometrizationAndItsConsequences), 4 clauses each: all at the pins and stated in Lean.

Overlap check: read GeometrizationAndItsConsequences, SeifertFiberedSpaces, HyperbolizationOfHakenManifolds, PositivityOfUniversalPairings, ScalarCurvatureAndHyperbolicVolume (open), GraphManifolds, DehnSurgeryIntersectionGraphs, GeometricTopology (main). Pared manifolds, the `I`-bundle theorem and characteristic submanifolds: this roadmap, as the others say. The JSJ theorem: GeometricTopology §§8.5, 8.5.1. Nothing else shared.

Source independence: 21 passages compared with 5 sources (Hatcher, NS97, AFW15, CFW10, Myers99); none shared beyond forced lists of hypotheses and one quoted phrase of 11 words; largest share CFW10, about 22 of 100 mentions of a source in the layers; contents compared with CFW10 (§§2–6): independent.

Research link: Layer 6 and §§3.1–3.2 are the topological inputs of Calegari–Freedman–Walker (2010) on positivity of the universal pairing; Layers 5–7 are the Jaco–Shalen–Johannson theorems that Aschenbrenner–Friedl–Wilton (2015) use for centralizers; §3.3 serves Agol (2013), Corollary 9.4. Rests on the README and on CFW10, AFW15, Agol13.

Scope: mainstream mathematics — Jaco–Shalen, Mem. Amer. Math. Soc. 21 (1979); Johannson, Lecture Notes in Math. 761, Springer (1979); Scott, Amer. J. Math. 102 (1980); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Myers, Topology Appl. 49 (1993); Bonahon, Topology 22 (1983). Venues read in AFW15's bibliography and Myers99's references; no cited work is the pull request author's.

## Not verifiable

- Hempel, *3-Manifolds*, Theorem 10.5 (§2.3): a book with no legal open copy.
- Jaco–Shalen, Mem. AMS 220, and Johannson, LNM 761 and LNM 722 (§§5.2, 5.3, 6.1–6.3, 7.1–7.3): paywalled.
- Scott, Amer. J. Math. 102 (1980) (§§5.2, 5.4) and Waldhausen, Ann. of Math. 87 (1968), §5 (§2.1): paywalled.
- Feustel, Trans. AMS 217 (1976) (§5.3), Bonahon, Topology 22 (1983) (§§9.1–9.2), Morgan in *The Smith Conjecture* (§1.5), Myers, Topology Appl. 49 (1993) in its own numbering (§§8.1–8.2): paywalled; Myers' statements were read as recalled in arXiv:math/9901106.

## Source issues

- **Error** in CFW10 at Definition 4.4: the source says the characteristic submanifold is fixed by an atoroidal, acylindrical complement with fewest frontier components; it should keep the boundary-torus collars of Remark 4.21, which that rule deletes (figure-eight exterior: the empty set wins); affects a stated result.
- **Gap** in CFW10 at §6.1.1: the source says each JSJ torus of the glued manifold is a component of `S` or meets `S` in two essential circles; it should also allow tori disjoint from `S` in the interior of a side, and any even number of circles; affects the proof.
- **Misprint** in Myers99 at the proof of Lemma 5.3, p. 13: the source recalls the 1993 Theorem 1.1 for any compact properly embedded 1-manifold meeting sphere components twice; it should require the 1-manifold nonempty (the empty one in `S³` has non-excellent exterior); affects nothing.

## For the human reviewers

- none
