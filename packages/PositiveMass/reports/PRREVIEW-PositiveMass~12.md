# Review of PositiveMass (pull request #6212 at 93fe9e5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `5fb24ec`. I checked the seven narrowed GeometricCurrents range citations against that roadmap at the merge base and at this head, every supplier citation of the changed sections, the source locators of the changed sentence of 3.1, the build and the dependency check; there is no finding, since no stated result changes and every cited section exists and states what 3.1 and 3.3 use. The folder is unchanged since the previous review, so its small correction stands (the range "G5–G7" still contains the new sections G6.5a and G6.7), a second small correction concerns two sentences of the description that the head contradicts, and there is one format note on untouched text; none blocks, and nothing is left for a human to decide.

## C01 — The narrowed range "G5–G7" still contains the new GeometricCurrents sections G6.5a and G6.7

As written, the needs of 3.1 and 3.3 include strictly minimizing cones (G6.5a) and the varifolds of currents modulo p (G6.7), and through their needs lines G4c–G4f and G4i: the sections the narrowing of "G3–G7" and "G1–G7" was meant to leave out. An implementer of 3.1 or 3.3 would take them for prerequisites, though neither route uses them: both use G5's homological minimizers, G6.6's regularity in ambient dimension at most 7 and G7's barriers and sheeting.

At this head GeometricCurrents places G6.5a between G6.5 and G6.6 and G6.7 between G6.6 and G7 (its README, the headings at lines 1615 and 1666), so every range from G5 to G7 contains both. G6.5a needs G1, G2, G4i and G5; G6.7 needs G4e, G4f and G6.1; G4i needs G2, G4a–G4c, G4e and G4f; G4e needs G1, G2, G4c and G4d. G6.6 needs only G6.1–G6.5. On `main` "G1–G7" covered 16 units; at this head "G1–G3a, G4–G4b and G5–G7" covers 18, those 16 and G6.5a and G6.7.

The smallest change is to write "G5, G6.1–G6.5, G6.6 and G7" for "G5–G7" in the seven changed places (3.1 at lines 577 and 611, 3.3 at lines 693 and 705, the Layer 3 Dependencies at line 726, Scope and ownership at line 1134, the GeometricCurrents contract at line 1245); "G6.1–G6.6" would not do, since it again contains G6.5a. Or the ranges could stay with one sentence in the GeometricCurrents contract saying that they exclude G6.5a and G6.7. This remark was C01 of the previous review; the folder has not changed since.

## C02 — Two sentences of the description say the PositiveMass citations are narrower than the head makes them

The description says "The two GeometricCurrents sentences on what PositiveMass §3.1 and §3.3 use name G3, G3a, G4–G4b, G5, G6.1–G6.5, G6.6 and G7 instead of G3–G7". At this head both sentences read "G3, G3a, G4–G4b and G5–G7" (GeometricCurrents README, lines 1785 and 1790), and so do the citations in PositiveMass. It also says of the seven PositiveMass citations "they now name exactly the sections they named before"; by the count in C01 they name two more, G6.5a and G6.7.

Both sentences become true once C01's first repair is made here and in the two GeometricCurrents sentences. Otherwise the description would say: "name G3, G3a, G4–G4b and G5–G7 instead of G3–G7; of the new sections these ranges still contain G6.5a and G6.7, which PositiveMass does not use".

## N01 — Untouched text: "VariationalMethods V2.3, V5.1" in 3.0 (line 548), the Layer 3 Dependencies (line 729), Scope and ownership (line 1128) and the supplier contract (lines 1226–1227)

VariationalMethods numbers these sections 2.3 ("Energy space and forcing maps") and 5.1 ("The compact-pair specialization"), with no letter, so a search for "V5.1" there finds nothing. 3.0's own *Needs:* line (line 556) already writes them §2.3 and §5.1, which would serve in all four places.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| Range "G1–G7" (main) → "G1–G3a, G4–G4b and G5–G7" (lines 611, 705, 726, 1134, 1245) | GeometricCurrents units at merge base and head | main: 16 units. Head range: 18 = those 16 + G6.5a, G6.7. Excluded at head: G3b, G3c, G4c–G4k (11) | narrowing incomplete: C01 |
| Range "G3–G7" (main) → "G3, G3a, G4–G4b and G5–G7" (lines 577, 693) | same | main: 14 units. Head: 16 = those 14 + G6.5a, G6.7 | C01 |
| Transitive needs of the head range | needs lines: G6.5a ← G1, G2, G4i, G5; G6.7 ← G4e, G4f, G6.1; G4i ← G2, G4a–c, G4e, G4f; G4e ← G1, G2, G4c, G4d | closure adds G4c, G4d, G4e, G4f, G4i | C01 |
| G6.6 needs at head | *Needs:* G6.1–G6.5 | G6.6 does not need G6.5a or G6.7; 3.1 and 3.3 do not need them through it | C01 stands |
| 3.1 torus obstruction (seeded; changed sentence) | flat T³, identity map; S³→T³ | T³: Scal=0, degree 1, no PSC metric claimed. S³→T³ lifts to ℝ³: degree 0 | consistent |
| 3.1 against Schoen–Yau 2017, Theorems 5.1–5.2 | αᵢ = f*θᵢ, f: M→T^d of degree k≠0 | ⟨α₁∪…∪α_d,[M]⟩ = k ≠ 0, so α_(d−1)∩…∩α₁∩[M] ≠ 0; Theorem 5.2's last clause excludes PSC | supported; README restricts to 3≤d≤7 |
| 3.1 dimension against G6.6 | G6.6: ambient 2≤n≤7 | slices have ambient dimension d, d−1, …, 3, all ≤ 7 for d ≤ 7; d=8 would need n=8, excluded | inside range |
| 3.1 Check: equator S^k ⊂ S^(k+1), φ=1 | k=2 | left Scal_Σ·Vol = k(k−1)Vol = 2Vol; right (k(k+1)+0)Vol = 6Vol; 2 < 6 | inequality fails, as stated |
| 3.1 constants a_k = 4(k−1)/(k−2) | k=3, 4, 7; k=2 | 8, 6, 24/5, all > 2; k=2 divides by 0 | Check holds |
| 3.3 (seeded; changed sentence) | φ_R = 1 − log(r/R)/log R on R≤r≤R² in ℝ² | \|dφ_R\| = 1/(r log R); ∫ = 2π(log R)⁻²·(log R² − log R) = 2π/log R → 0 | Check holds |
| 3.3 dimension against G7 | G7's smooth local limit: 2≤n≤7 | 3.3 works with 3≤n≤7 | inside range |
| 3.0 (seeded; cited by 3.1's changed *Needs:*) | unit S³, 8Δ⁺+6 | λ₁=6, φ=1; conformal scalar curvature λ₁φ^(−4) = 6 | holds |
| 8.1 headline (untouched; cited statement) | Schwarzschild n=3, h = 1+(m/2)r⁻¹; flat ℝⁿ | mass 2·(m/2) = m by 0.4; flat: mass 0, isometric to ℝⁿ | elaborated binders 3≤n≤7 unchanged |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | GeometricCurrents G1–G3a, G4–G4b | yes, head headings 165–559, 764–804 | yes: currents, mass, integral homology classes, flat compactness | |
| 3.1 | GeometricCurrents G5–G7 | yes, head headings 1254–1687 | yes: G5 homological minimizers and admissible variations, G6.6 regularity for 2≤n≤7, G7 | contains G6.5a, G6.7: C01 |
| 3.1 | RiemannianGeometry R1, R5a–R5b | yes, head headings 107, 2324, 2889 | yes: R5b's second variation and stability | R5a gains R5a.4–R5a.5 |
| 3.1 | AlgebraicTopology Stages 2–3, 6–7 | yes, on main (Stage k = its §§k.x, lines 92–112) | yes | untouched |
| 3.1 | DifferentialGeometry 2, 10, 12.2–12.5 | yes, on main | yes | untouched |
| 3.1 | Surfaces S3 (the roadmap RiemannianGeometry/Surfaces) | yes, on main, Layer 3 (3.1–3.2); unchanged by this pull request | yes: Gauss–Bonnet for disks with corners | |
| 3.1 | GeometricTopology, smoothing-and-triangulation comparison, item 1 | yes, on main (maps to its Layer 11.3) | yes: smooth implies PL | untouched |
| 3.1 | PositiveMass 3.0 | yes | yes | |
| 3.3 | GeometricCurrents G1–G3a, G4–G4b | yes | yes | |
| 3.3 | GeometricCurrents G5–G7 (G7 sheeting) | yes; G7 gives sheet convergence with total integer multiplicity, 2≤n≤7 | yes | C01 |
| 3.3 | RiemannianGeometry R5a–R5b | yes | yes | |
| Layer 3 Dependencies | GeometricCurrents G1–G3a, G4–G4b and G5–G7 | yes | yes | C01 |
| Layer 3 Dependencies | RiemannianGeometry R1, R5a–R5c | yes; R5c at head heading 3026 | yes | |
| Layer 3 Dependencies | Surfaces S3; AlgebraicTopology Stages 2–3, 6–7; DifferentialGeometry 2, 10, 12.2–12.5; GeometricTopology item 1 | yes, on main | yes | as for 3.1 |
| Layer 3 Dependencies | UnboundedOperators UO-D06 | yes, on main | yes | |
| Layer 3 Dependencies | VariationalMethods V2.3, V5.1 | its §2.3 and §5.1 on main (headings at lines 350, 695) | yes | prefix: N01 |
| Layer 3 Dependencies | ComplexKahlerGeometry K5a | yes, on main | yes | |
| Scope and ownership (line 1134) | GeometricCurrents G1–G3a, G4–G4b and G5–G7 | yes | yes | C01 |
| Contract (line 1245) | GeometricCurrents G1–G3a, G4–G4b and G5–G7 | yes | yes | C01 |

- **Previous review.** It had no finding. Its C01 is not repaired (the folder is unchanged since the head it read) and is C01 here; its N01, on untouched text, is N01 here.
- **Record.** The README at `5fb24ec` against the head: 7 lines change, all GeometricCurrents range citations; no heading, layer or item is removed or retitled, and `Suggested.lean` is unchanged.
- **Source locators read against the text: 5.** Schoen–Yau 2017 (arXiv v1): Theorems 5.1, 5.2 and 5.3, Proposition 5.4 and the mass normalization (SchoenYau2017 lines 1847–1921, printed pp. 40–42).
- **Cross-roadmap citations resolved: the 19 rows above.** GeometricCurrents and RiemannianGeometry at this head; the others on main.
- **Library declarations.** The elaborated types of the 7 declarations of `Suggested.lean` were compared with README 0.1–0.2 and 8.1; no binder is lost and nothing changed since `main`.
- **Automatic checks.** Every check passed.
- **Dependency check:** `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `lake env lean TauCetiRoadmap/PositiveMass/Suggested.lean` exits 0, with `sorry` warnings only at `:128` and `:154`.

Overlap check: read Yamabe and EinsteinConstraintEquations (main), PositiveScalarCurvature (open head), and GeometricCurrents and RiemannianGeometry (this head). Yamabe consumes PositiveMass 0.2, 3.0, 8.1 and 8.3; EinsteinConstraintEquations §§0.1–0.4, §1.1 and §2.2; PositiveScalarCurvature §3.1. Integral-current minimization and regularity are GeometricCurrents', which PositiveMass consumes; nothing is shared. One other open pull request changes this folder; the two merge cleanly, and the description's merge-order block gives the rule for the second to merge.

Source independence: changed passages only. 7 changed lines compared, all GeometricCurrents range citations with no source wording; the changed sentence of 3.1 was compared with Schoen–Yau 2017 §5 (1 source): nothing shared. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 8 states the Riemannian positive mass theorem of Schoen–Yau (1979, 2017) and Witten (1981), and the single-end spin version of Cecchini–Zeidler; the Yamabe roadmap on main applies 8.1 and 8.3 to the Yamabe problem (Lee–Parker 1987). Rests on the README overview and references, and on Schoen–Yau 2017 §5.

## Not verifiable

- Schoen–Yau 1979, §3–§4 (cited in the changed sentence of 3.3): Project Euclid, no readable legal copy through the sources service; the README marks it uncertified.
- Schoen–Yau, *On the structure of manifolds with positive scalar curvature* (3.1): Springer, marked uncertified; not readable.

## Source issues

- **Misprint** in SchoenYau2017 at the proof of Proposition 5.4, p. 41: the source writes the exponent of u in the conformal metric near infinity without its closing parenthesis; it should be 4/(n−2); affects nothing.
- **Misprint** in SchoenYau2017 at the proof of Proposition 5.4, p. 41: the citation of Lohkamp's observation is an unresolved reference mark; it should name Lohkamp's paper; affects nothing.

## For the human reviewers

- none
