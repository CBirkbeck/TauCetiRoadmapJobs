# Review of PositiveMass (pull request #6212 at 7da0b3f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `5fb24ec`. I checked the seven narrowed GeometricCurrents range citations against that roadmap at the merge base and at this head, every supplier citation of the changed sections, the source locators the changed sentences of 3.1 and 3.3 carry, the targeted build and the dependency check; there is no finding, since no stated result changes and every cited section exists and states what 3.1 and 3.3 use. There is one small correction (the narrowed range "G5–G7" still contains the new GeometricCurrents sections G6.5a and G6.7, so the description's claim that the citations name exactly what they named on `main` does not hold) and one format note on untouched text; neither blocks, and nothing is left for a human to decide.

## C01 — The narrowed range "G5–G7" still contains the new GeometricCurrents sections G6.5a and G6.7

As written, the needs of 3.1 and 3.3 include strictly minimizing cones (G6.5a) and the varifolds of currents modulo p (G6.7), and through them G4c, G4d, G4e, G4f and G4i: the very sections the narrowing of "G3–G7" and "G1–G7" was meant to leave out. An implementer of 3.1 or 3.3 would take them for prerequisites, though neither route uses them: both use G5's homological minimizers, G6.6's regularity in ambient dimension at most 7 and G7's barriers and sheeting.

At this head GeometricCurrents places G6.5a between G6.5 and G6.6 and G6.7 between G6.6 and G7 (its README, the headings at lines 1615 and 1666), so any range from G5 to G7 contains both. G6.5a needs G1, G2, G4i and G5; G6.7 needs G4e, G4f and G6.1; G4i needs G2, G4a–G4c, G4e and G4f; G4e needs G1, G2, G4c and G4d. On `main`, "G1–G7" covered 16 units; at this head "G1–G3a, G4–G4b and G5–G7" covers 18, those 16 together with G6.5a and G6.7.

Two repairs would do, at the author's choice. Either narrow the range in the seven changed places, writing "G5–G6.5, G6.6 and G7" for "G5–G7" (3.1 at lines 577 and 611, 3.3 at lines 693 and 705, the Layer 3 Dependencies at line 726, Scope and ownership at line 1134, the GeometricCurrents contract at line 1245); "G6.1–G6.6" would not do, since it again contains G6.5a. Or keep the ranges and add one sentence to the GeometricCurrents contract at line 1245 saying that they exclude G6.5a and G6.7. GeometricCurrents' own consumer paragraph (its README, lines 1784–1789) repeats the same ranges and would follow. Until then the description's sentence "they now name exactly the sections they named before" does not hold for the seven PositiveMass citations; after the repair it does.

## N01 — Untouched text: "VariationalMethods V2.3, V5.1" in 3.0 (line 548), the Layer 3 Dependencies (line 729), Scope and ownership (line 1128) and the supplier contract (lines 1226–1227)

VariationalMethods numbers these sections 2.3 ("Energy space and forcing maps") and 5.1 ("The compact-pair specialization"), with no letter, so a search for "V5.1" there finds nothing. 3.0's own *Needs:* line (line 556) already writes them §2.3 and §5.1, which would serve in all four places.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| Range "G1–G7" (main) → "G1–G3a, G4–G4b and G5–G7" (lines 611, 705, 726, 1134, 1245) | GeometricCurrents units at merge base and head | main: 16 units. Head range: 18 = those 16 + G6.5a, G6.7. Head "G1–G7": 29; excluded 11 = G3b, G3c, G4c–G4k | narrowing incomplete: C01 |
| Range "G3–G7" (main) → "G3, G3a, G4–G4b and G5–G7" (lines 577, 693) | same | main: 14 units (G3 to G7). Head: 16 = those 14 + G6.5a, G6.7 | C01 |
| Transitive needs of the head range | GC needs lines: G6.5a ← G1, G2, G4i, G5; G6.7 ← G4e, G4f, G6.1; G4i ← G4a–c, G4e, G4f | closure adds G4c, G4d, G4e, G4f, G4i: 5 of the 9 excluded G4 units | C01 |
| G6.6 and G7 needs at head | G6.6 *Needs:* G6.1–G6.5 | neither G6.6 nor G7 needs G6.5a or G6.7, so 3.1 and 3.3 do not need them transitively | C01 stands |
| 3.1 torus obstruction (changed sentence) | d=3, identity of T³; any map S³→T³ | flat T³: Scal=0, degree 1, no PSC metric needed. S³→T³ lifts to ℝ³, degree 0 | consistent |
| 3.1 against Schoen–Yau 2017, Theorem 5.2 | αᵢ = f*θᵢ, f: M→T^d of degree k≠0 | f_*(α_(d−1)∩…∩α₁∩[M]) = k·(primitive class in H₁(T^d)=ℤ^d) ≠ 0; Theorem 5.2 excludes PSC | supported; source covers all n, README 3≤d≤7 |
| 3.1 dimension against G6.6 | G6.6 `locallyMinimizingIntegralHypersurface_regular`: ambient 2≤n≤7 | slices of M^d, d≤7, have ambient dimension d, d−1, …, 3, all ≤ 7 | inside range |
| 3.1 Check: equator S^k ⊂ S^(k+1), φ=1 | k=2 | left k(k−1)Vol = 2Vol; right Scal_M+\|A\|² = k(k+1)+0, so 6Vol; left < right | the Check holds |
| 3.3 (seeded; changed sentence) | log cutoff φ_R on R≤r≤R² in ℝ³ | \|dφ_R\| = 1/(r log R); ∫ = 2π(log R)⁻²·log R = 2π/log R → 0 | the Check holds |
| 3.3 dimension against G7 | G7 `minimizingHypersurface_smoothLocalLimit`: 2≤n≤7 | 3.3 works with AE manifolds, 3≤n≤7 | inside range |
| 3.0 (seeded; cited by 3.1's changed *Needs:*) | unit S³, `a_3Δ⁺+Scal = 8Δ⁺+6` | λ₁=6, φ=1; Lee–Parker (1.1): S̃ = φ^(1−p)(aΔφ+Sφ) = λ₁φ^(−4/(k−2)) = 6 | holds |
| 8.1 headline (`Suggested.lean:128`) | Schwarzschild n=3, `h = 1+(m/2)r⁻¹` | mass 2·(m/2) = m by 0.4's law; n=8 excluded, G7's Simons cone in ambient 8 singular | binders 3≤n≤7, (n−2)/2<t match README 1013–1016 |
| 8.1 rigidity (`Suggested.lean:154`) | flat ℝⁿ | mass 0; isometric to `EuclideanSpace ℝ (Fin n)` | holds |
| R5a–R5b, cited by 3.1 and 3.3 (affected by R5a.4, R5a.5) | RiemannianGeometry diff at R5b | R5b gains only a sentence on branched immersions; R5b now uses R5a.4; R5a.5 gives the normal graphs of 3.3's sheets | no remark |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | GeometricCurrents G1–G3a, G4–G4b | yes, head headings 165–559, 764–804 | yes: currents, mass, homology classes, flat compactness | |
| 3.1 | GeometricCurrents G5–G7 (G5's homotopy formula, G6) | yes, head headings 1254–1687 | yes: homological minimizers, G5 homotopy formula, G6.6 regularity for 2≤n≤7, G7 barriers | also contains G6.5a, G6.7: C01 |
| 3.1 | RiemannianGeometry R1, R5a–R5b | yes, head headings 107, 2324, 2889 | yes: R5b's stability form is unchanged but for one added sentence | R5a gains R5a.4–R5a.5; R5b uses R5a.4 |
| 3.1 | AlgebraicTopology Stages 2–3, 6–7 | yes, on main (Stage k = its §§k.x, README lines 91–112) | yes: cup and cap products, Poincaré duality, degree, Euler–Poincaré | untouched |
| 3.1 | DifferentialGeometry 2, 10, 12.2–12.5 | yes, on main (Layers 2, 10, 12) | yes: orientation, degree, Laplacian and divergence | untouched |
| 3.1 | Surfaces S3 (RiemannianGeometry/Surfaces, Layer 3: 3.1–3.2) | yes, on main; identical at this head | yes: 3.2 states the disk formula with reflex corners and no cusps, the connection-form boundary term, and common-arc cancellation with endpoint angles | same orientation and exterior-angle conventions as PositiveMass 3.1 |
| 3.1 | GeometricTopology, smoothing-and-triangulation comparison, item 1 | yes, on main | yes: smooth implies PL, for triangulating compact surfaces | untouched |
| 3.1 | PositiveMass 3.0 | yes | yes: conformal positivity from λ₁ > 0 | |
| 3.3 | GeometricCurrents G1–G3a, G4–G4b | yes | yes | |
| 3.3 | GeometricCurrents G5–G7 (G7 sheeting) | yes; G7 gives sheet convergence with total integer multiplicity | yes | C01 |
| 3.3 | RiemannianGeometry R5a–R5b | yes | yes | |
| Layer 3 Dependencies | GeometricCurrents G1–G3a, G4–G4b and G5–G7 | yes | yes | C01 |
| Layer 3 Dependencies | RiemannianGeometry R1, R5a–R5c | yes; R5c at head heading 3026 | yes: R5c item 1 gives the principal eigenfunction used by 3.0 | |
| Layer 3 Dependencies | Surfaces S3 | yes, on main | yes | as for 3.1 |
| Layer 3 Dependencies | AlgebraicTopology Stages 2–3, 6–7 | yes, on main | yes | as for 3.1 |
| Layer 3 Dependencies | DifferentialGeometry 2, 10, 12.2–12.5 | yes, on main | yes | as for 3.1 |
| Layer 3 Dependencies | GeometricTopology, smoothing-and-triangulation comparison, item 1 | yes, on main | yes | as for 3.1 |
| Layer 3 Dependencies | UnboundedOperators UO-D06 | yes, its §4.7 on main | yes: closed forms and the Friedrichs extension | |
| Layer 3 Dependencies | VariationalMethods V2.3, V5.1 | its §2.3 and §5.1 on main | yes | prefix: N01 |
| Layer 3 Dependencies | ComplexKahlerGeometry K5a | yes, its §5.1 on main | yes | |
| Scope and ownership (line 1134) | GeometricCurrents G1–G3a, G4–G4b and G5–G7 | yes | yes | C01 |
| Contract (line 1245) | GeometricCurrents G1–G3a, G4–G4b and G5–G7 | yes | yes | C01 |

- **Previous review.** The previous AI review of this folder was an acceptance whose one finding was already repaired; nothing was open. This change touches neither of its two untouched-text remarks (the section comment at `Suggested.lean:120`; 8.4's covers).
- **Record.** The README at `5fb24ec` against the head: 7 lines change, no heading or layer is removed or retitled, and `Suggested.lean` is unchanged.
- **Source locators read against the text: 6.** Schoen–Yau 2017 (arXiv v1): Theorems 5.1, 5.2 and 5.3, Proposition 5.4 and the mass normalization (SchoenYau2017 lines 1847–1921, printed pp. 40–41, page 41 also read as a rendered image). Lee–Parker: equation (1.1) (LeeParker1987 line 73).
- **Cross-roadmap citations resolved: the 22 rows above, in 9 other roadmaps and PositiveMass itself.** GeometricCurrents and RiemannianGeometry at this head; AlgebraicTopology, DifferentialGeometry, Surfaces, GeometricTopology, UnboundedOperators, ComplexKahlerGeometry and VariationalMethods on main; PositiveMass 3.0 itself.
- **Library declarations.** The elaborated types of the 7 declarations agree with README 0.1–0.2 and 8.1, including both theorems' hypotheses (3≤n≤7, (n−2)/2<t, Scal≥0, integrability for `TauCeti.riemannianVolume`, connected, complete); no binder is lost and none changed since `main`.
- **Automatic checks.** Every check passed.
- **Dependency check:** `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `lake env lean TauCetiRoadmap/PositiveMass/Suggested.lean` exits 0, with `sorry` warnings only at `:128` and `:154`.

Overlap check: read Yamabe and EinsteinConstraintEquations (main), PositiveScalarCurvature (open head), and RiemannianGeometry and GeometricCurrents (this head). Each consumes PositiveMass by section: Yamabe uses 0, 3 and 8 (0.2, 0.4, 3.0, 3.2, 8.1, 8.3); EinsteinConstraintEquations uses §0–§3 and §8; PositiveScalarCurvature uses §3.1 (its README lines 551, 1083, 1215, 1313). Integral-current minimization and regularity are owned by GeometricCurrents, which PositiveMass consumes; nothing is shared. One other open pull request changes this folder; the two merge cleanly, and the description's merge-order block says that whichever merges second is rebased onto the first.

Source independence: changed passages only. 7 changed lines compared; all are GeometricCurrents range citations with no source wording. The two changed sentences (3.1, 3.3) were compared with Schoen–Yau 2017 §5: nothing shared. Largest share of locators: Cecchini–Zeidler, about 24 of 56 (Lee–Parker 19, Schoen–Yau 10). The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 8 states the Riemannian positive mass theorem of Schoen–Yau (1979, 2017) and Witten (1981), and Cecchini–Zeidler's (2021) single-end spin version; the Yamabe roadmap on main applies 8.1 and 8.3 to the Yamabe problem (Lee–Parker 1987). Rests on the README overview and references, and Schoen–Yau 2017 §5.

## Not verifiable

- Schoen–Yau 1979, CMP 65, §3–§4 (cited in the changed sentence of 3.3): the sources service fetched Project Euclid's open-archive page (euclid.cmp/1103904790), which returned a bot-protection page instead of the text. The README marks it uncertified.
- Schoen–Yau, *On the structure of manifolds with positive scalar curvature* (3.1, untouched locator): Springer, marked uncertified; not fetched.

## Source issues

- **Misprint** in SchoenYau2017 at the proof of Proposition 5.4, p. 41: the source writes the exponent of u in the conformal metric near infinity without its closing parenthesis; it should be 4/(n−2); affects nothing.
- **Misprint** in SchoenYau2017 at the proof of Proposition 5.4, p. 41: the citation of Lohkamp's observation is an unresolved reference mark; it should name Lohkamp's paper; affects nothing.

## For the human reviewers

- none
