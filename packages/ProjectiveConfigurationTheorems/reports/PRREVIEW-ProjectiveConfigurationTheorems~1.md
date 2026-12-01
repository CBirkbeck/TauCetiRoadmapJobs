# Review of ProjectiveConfigurationTheorems (pull request #3406 at 14f7c69)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed (the determinant identity of 3.1 holds over `ℤ` with constant exactly 1; Desargues, Pappus, Fano and the Pascal equivalence were enumerated on the literal hypotheses over `𝔽₂` and `𝔽₃`; every Check was recomputed) and the Schultz locators were read at the text. There is one small correction and one format note, neither blocking. Left to the human reviewers: the scope (classical theorems whose main source is a set of course notes), the link to a third party's copy of Hartshorne's notes, and the formal developments named as prior work, which were not opened.

## C01 — The overview promises, for each non-degeneracy hypothesis, a Check that violates the conclusion without it; 3.2 and 4.1 do not have them

The sentence in the Summary (line 8), "for each, a Check gives a configuration that satisfies the others and violates the conclusion", is true of 1.1, 1.2, 1.3 and 3.1, where the Checks together with the stated symmetries do cover every hypothesis. In 3.2 the only negative Check (the double line `z² = 0`) removes all twenty non-collinearity conditions at once, and no Check drops the tangency condition, the incidence of `p i` with `t i`, or the vanishing of `Q`; in 4.1 no Check drops the affine independence of the triangle. A reader who relies on the sentence will look for Checks that are not there.

The smallest change is to restrict the sentence to Layers 1 and 3.1, or to add the two missing ones. For 4.1 one that works: `P₀, P₁, P₂ = (0, 0), (1, 0), (2, 0)` and `r = (1/2, 1/2, 1/2)` give three points on one line while `∏ rᵢ = 1/8 ≠ −1/8`. For 3.2: in the Check on `x² + y² = z²`, replacing the tangent at `[1:0:1]` by the secant through `[1:0:1]` and `[0:1:1]` (the line `[1:1:−1]`) keeps every other hypothesis, and the three diagonals are then not concurrent (their determinant is 672).

## N01 — The parenthesis on Schultz's Theorem IV.5 in 1.1 omits its dimension hypothesis

Theorem IV.5 (p. 71) is stated for a projective incidence space of dimension at least three, as well as with the centre off the vertices; the plane case of 1.1 rests on Theorem V.18, which the same line already cites. Adding "in dimension at least three" to the parenthesis (line 97) would say so.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `desargues` | All configurations with every meeting point enumerated in the planes over `𝔽₂`, `𝔽₃`; cases `A = A'`, `O = A`; four Checks | 7560 and 499824 configurations, 0 failures; Check meets `[1:−1:0],[1:0:−1],[0:1:−1]` sum to 0; three negative Checks give `e₁,e₂,e₃`-type triples, non-collinear | holds | none |
| 1.2 `IsPappian`, `isPappian_iff` | Literal definition over `𝔽₂`, `𝔽₃` (repeated points and a point at the meet included); quaternion Check `a = i, b = j`; `ℚ` Check; rank ≤ 2; skew lines | 19992 and 600912 configurations, 0 failures; `Y = [1:i:i−k]`, `Z = [1:1−j−k:1−j]`, relation forces `−2βk = 0`; over `ℚ` determinant of `[0:1:1],[3:6:8],[3:2:4]` is 0; rank ≤ 2 vacuous | holds | none |
| 1.2 route, general `a, b` | Left-module relation for `X, Y, Z` | first coordinate `β + γb = 0`; difference of the others `γ(a − bab⁻¹) = 0` | holds | none |
| 1.3 `isCollinear_diagonal_iff` | All quadrangles over `𝔽₂`, `𝔽₃`; Check with `{A, B, C}` collinear | `𝔽₂`: 168 of 168 collinear; `𝔽₃`: 0 of 5616; negative Check meets `C, B, A` collinear over `ℚ` | holds | none |
| 2.1 definitions | Plane over a field; sets of 0, 1, 2 points in an abstract plane | on `ℙ K (Fin 3 → K)` agrees with rank ≤ 2; small sets collinear by `mkLine` and `exists_config` | determines the object | none |
| 2.2 Hessenberg | Reduction of degenerate positions (`A = A'`, `O` a vertex) by incidence only; generic position: seven distinct points | `OA = OB` would put `A, B, A', B'` on one line; `A = B'` forces `A = O` | reduction holds; generic case is Schultz Theorem V.21 | none |
| 2.3 `isPappianPlane_projectivization` | Membership instance in the elaborated term; Pappus over `𝔽₂`, `𝔽₃` | instance is `Configuration.ofField`'s (`v ∈ w ↔ orthogonal v w`); 0 failures | holds | none |
| 3.1 `exists_quadraticForm_iff_isCollinear` | Identity at 300 random integer hexagons; equivalence on all admissible hexagons over `𝔽₂`, `𝔽₃`; five Checks | both determinants equal each time (e.g. 1114732584 = 1114732584); 27888 and 2330640 hexagons, 0 failures; meets `[1:2:2],[1:3:7],[0:1:5]` det 0; off-conic det 288; Pappus meets `[2:2:3],[6:6:5],[3:3:4]` det 0 | holds, characteristic 2 included | none |
| 3.2 `brianchon` | `Q = 0`; line in the conic; `2 = 0`; Check on `x² + y² = z²`; Check on `z² = 0` | `Q = 0` vacuous (a line has ≥ 3 points); `det M = 2M₀₁M₀₂M₁₂`; vertices as stated, diagonals det 0, `O = [1:−1:−17]`; double line: `det[(2,4,1),(9,0,5),(0,0,1)] = −36` | holds | none |
| 4.1 `menelaus` | Barycentric determinant; `r = (−1,−1,4/3)`; two midpoints; `r = (0,1,s)`; constant `s` over `𝔽₇` | `det = ∏(1 − rᵢ) + ∏ rᵢ`; both sides `4/3`; `r₂ = r₂ − 1`; both sides 0; `3s² − 3s + 1` vanishes at `s = 2, 6` mod 7 | holds | none |
| C01 (Summary sentence) | Checks of 3.2 and 4.1 read | one negative Check in 3.2, none in 4.1 | sentence too wide | restrict or add Checks |

- Source locators checked against the text: 11 in Schultz (Theorems IV.5 p. 71, V.18 p. 99, V.19 p. 100, V.21 p. 103 with its remarks, V.23 p. 106, VII.24, VII.25, VII.26 pp. 169–171 and the remark after VII.24, Exercises 1 and 2 of II.3 pp. 23–24, the standing `1 + 1 ≠ 0` of VII.6); all agree, and the misprint the README reports in Exercise 2 is real.
- Library declarations opened at the pin: 22 (`Projectivization/Collinear.lean` 42, 47, 73, 85, 113; `Constructions.lean` 38, 65, 73, 98, 103; `Basic.lean` 112; `Independence.lean` 48; `Combinatorics/Configuration.lean` 75, 80, 86, 335, 480; `QuadraticForm/Basic.lean` 357, 628; `Matrix/ToLinearEquiv.lean` 160; `AffineSpace/Ceva.lean` 135; `RingTheory/LittleWedderburn.lean` 169; Tau Ceti `LinearAlgebra/CrossProduct.lean` 74 and `OnePoint/CrossRatio.lean` 88, 377).
- Cross-roadmap citations resolved: 1 (PolylogarithmFunctions §5.8 on main, the field-general cross-ratio).
- Automatic checks: all passed at this head; dependency check `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the 13 elaborated signatures were compared with the README statements, no binder lost, nothing changed. One-tactic probe (`rfl`, `simp`, `trivial`) closes none of the 8 theorems.
- Headline theorems (Desargues, Pappus and commutativity, Fano, Hessenberg, the Pappian plane over a field, Pascal with its converse, Brianchon, Menelaus): all eight are stated; no padding.
- Overlap check: the three closest-roadmap lists are empty; read StronglyRegularGraphsAndDesigns, DistanceRegularGraphsCodesAndPolygons and PolylogarithmFunctions §5.8 (found by searching for the objects); nothing shared (finite planes as designs and the cross-ratio stay with those roadmaps, and this README excludes both).
- Source independence: 12 passages compared with 1 source, none shared; largest share Schultz, 11 of about 20 locators; contents compared with Schultz: independent (Layers 1 and 2 both draw on its V.3, Layer 3 on VII.6, Layer 4 on an exercise of II.3; the order is the roadmap's own). Hartshorne and Bordg could not be read.
- Research link: none found. The headline targets are classical; the README and Schultz (lines 4171–4174, 9016) connect 2.2 to Hessenberg's theorem as completed by Cronheim (1953) and to Bordg's 2018 formal proof, and name no current research that uses them.

## Not verifiable

- Hartshorne, *Foundations of Projective Geometry* (Theorems 6.1, 6.9, 6.11, Proposition 5.8, axioms P5, P6, P7 with their pages): the only copy named is on a third party's page, which is not a legal place to read it; no locator of it was checked.
- Bordg, *Projective Geometry* (the theories and lemma names used in the route of 2.2, and the claim that the proof does not use his fourth axiom): the Archive of Formal Proofs pages could not be fetched through the sources service.
- The descriptions of the public formal developments under "Prior formalization" (atlas-lean, math-proof/lemma, lean-eval, lean-pool, LeanGeo): those repositories were not opened.
- Ownership against open pull requests was checked by searching all open heads for the objects; no other roadmap states these theorems.

## Source issues

- **Misprint** in Schultz at Exercise 2 of Section II.3, p. 24: the source says the Menelaus product has middle factor `u/(1 − u)` for `q = a + u(c − a)`; it should be `(1 − u)/u`; affects a stated result.
- **Misprint** in Schultz at Exercise 3 of Section II.3, p. 24: the source says the Ceva product has middle factor `u/(1 − u)` in the same parametrisation; it should be `(1 − u)/u`; affects a stated result.
- **Misprint** in Schultz at Pappus' Theorem, Section V.3, p. 99: the source says the two triples consist of noncollinear points; it should be that each triple is collinear; affects nothing.
- **Misprint** in Schultz at Theorem VII.25, p. 171: the source says the concurrent lines are `A₁A₄`, `A₂A₃` and `A₂A₃`; it should be `A₁A₄`, `A₂A₅` and `A₃A₆`; affects nothing.

## For the human reviewers

- **Scope.** The headline theorems are classical (the latest is Hessenberg's, 1905); the main source, Schultz, is a set of course notes (11 of about 20 locators), Hartshorne's are lecture notes; 4.1 is Menelaus' theorem. The README names no current research using them.
- **Licence.** The References entry for Hartshorne (`TauCetiRoadmap/ProjectiveConfigurationTheorems/README.md` line 567) links to a copy on another person's page at Columbia, not the author's; its text was not read.
- **Licence.** The README (line 488) says the licence of facebookresearch/atlas-lean restricts machine-learning use; that repository and the other four named were not opened, so the Lean statements were not compared with them.
- **Not tested.** Bordg's Isabelle entry, which the route of 2.2 follows for the exceptional positions, could not be read; the route's account of it was not checked.
