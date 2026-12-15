# Review of PositiveMass (pull request #6212 at dc994a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `93fe9e5`, with the title and description read against this head. The seven GeometricCurrents citations now read "G5, G6.1–G6.5, G6.6 and G7" in place of "G5–G7", which repairs the previous small correction: the ranges no longer contain G6.5a or G6.7, and the description's two sentences about them are now true. There is no finding and no small correction; one format note on untouched text is carried over, and nothing is left for a human to decide.

## N01 — Untouched text: "VariationalMethods V2.3, V5.1" in 3.0 (line 548), the Layer 3 Dependencies (line 729), Scope and ownership (line 1128) and the supplier contract (lines 1226–1227)

VariationalMethods numbers these sections 2.3 ("Energy space and forcing maps") and 5.1 ("The compact-pair specialization"), with no letter, so a search for "V5.1" there finds nothing. 3.0's own *Needs:* line (line 556) already writes them §2.3 and §5.1, which would serve in all four places.

## Previous findings

- The previous review, of `93fe9e5`, had no finding (no R-numbered point). Its remarks are accounted for below.
- C01 — repaired: lines 577, 611, 693, 705, 726, 1134 and 1245 now read "G5, G6.1–G6.5, G6.6 and G7"; G6.5a and G6.7 lie outside every range.
- C02 — repaired: the description's sentences now agree with the head; the two GeometricCurrents sentences on PositiveMass §3.1 and §3.3 read "G3, G3a, G4–G4b, G5, G6.1–G6.5, G6.6 and G7".
- N01 — not repaired (untouched text): "VariationalMethods V2.3, V5.1" stands at lines 548, 729, 1128 and 1226–1227; N01 here.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| Range "G1–G3a, G4–G4b, G5, G6.1–G6.5, G6.6 and G7" (lines 611, 705, 726, 1134, 1245) | GeometricCurrents headings at this head, against "G1–G7" on main | main: 16 headings (G1, G2, G3, G3a, G4, G4a, G4b, G5, G6, G6.1–G6.6, G7). Head: those 16 less the G6 container heading (a pointer paragraph); G6.5a, G6.7 excluded | narrowing complete |
| Range "G3, G3a, G4–G4b, G5, G6.1–G6.5, G6.6 and G7" (lines 577, 693) | same, against "G3–G7" on main | main: 14 headings. Head: the same less the G6 container; G3b, G3c, G4c–G4k, G6.5a, G6.7 (13 new units) excluded | narrowing complete |
| "G6.1–G6.5" does not contain G6.5a | heading order at head: G6.5 (line 1622), G6.5a (1654), G6.6 (1686), G6.7 (1708) | the range ends at G6.5, before G6.5a; G6.6 is named separately | holds |
| Transitive needs of the named sections | needs lines of G6.1–G6.5 and G6.6; text of G5 and G7 | G6.1 ← G1–G2, G5; G6.2 ← G6.1, G4a–G4b, G5; G6.3 ← G6.2; G6.4 ← G6.3; G6.5 ← G6.1, G6.2; G6.6 ← G6.1–G6.5. No mention of G3b–c, G4c–k, G6.5a, G6.7 in G5, G6.1–G6.5, G6.6, G7 | closure stays inside the named sections (plus PDE and other roadmaps' sections already there on main) |
| 3.1 torus obstruction (seeded; changed sentence), dimension against G6.6 | G6.6: ambient 2 ≤ n ≤ 7; d = 3, 7, 8 | slices have ambient dimension d, d−1, …, 3: d=3 → {3}; d=7 → {7,…,3}; d=8 would need n=8, excluded by 3 ≤ d ≤ 7 | inside range |
| 3.3 (seeded; changed sentence), log cutoff | φ_R = 1 − log(r/R)/log R on R ≤ r ≤ R² in ℝ² | ∫\|dφ_R\|² = 2π(log R)⁻²(log R² − log R) = 2π/log R → 0 | Check holds; G7 range 2 ≤ n ≤ 7 covers 3 ≤ n ≤ 7 |
| Description: "seven in PositiveMass" | diff of the folder against main | 7 lines changed, each one range citation; 0 headings, 0 Lean declarations changed | description agrees |

The rows of the previous review for untouched statements stand as in the previous review, of `93fe9e5`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | GeometricCurrents G1–G3a, G4–G4b | yes, head headings G1, G2, G3, G3a, G4, G4a, G4b | yes: currents, mass, integral homology classes, flat compactness | |
| 3.1 | GeometricCurrents G5, G6.1–G6.5, G6.6, G7 | yes, head headings (G5; G6.1–G6.5; G6.6; G7) | yes: homological minimizers and admissible variations, regularity for 2 ≤ n ≤ 7, barriers | |
| 3.1 | RiemannianGeometry R1, R5a–R5b | yes, head headings | yes: R5b's second variation and stability | |
| 3.1 | AlgebraicTopology Stages 2–3, 6–7 | yes, on main (Stage k = its §§k.x) | yes | untouched |
| 3.1 | DifferentialGeometry 2, 10, 12.2–12.5 | yes, on main | yes | untouched |
| 3.1 | RiemannianGeometry/Surfaces S3 | yes, on main, Layer 3 (S3); unchanged by this pull request | yes: Gauss–Bonnet for disks with corners | |
| 3.1 | GeometricTopology, smoothing-and-triangulation comparison, item 1 | yes, on main (mapped to its Layer 11.3) | yes: smooth implies PL | untouched |
| 3.1 | PositiveMass 3.0 | yes | yes | |
| 3.3 | GeometricCurrents G1–G3a, G4–G4b, G5, G6.1–G6.5, G6.6, G7 | yes | yes; G7's sheeting interface | |
| 3.3 | RiemannianGeometry R5a–R5b | yes | yes | |
| Layer 3 Dependencies | GeometricCurrents G1–G3a, G4–G4b, G5, G6.1–G6.5, G6.6, G7 | yes | yes | |
| Layer 3 Dependencies | RiemannianGeometry R1, R5a–R5c | yes, head headings | yes | |
| Layer 3 Dependencies | Surfaces S3; AlgebraicTopology Stages 2–3, 6–7; DifferentialGeometry 2, 10, 12.2–12.5; GeometricTopology item 1 | yes, on main | yes | as for 3.1 |
| Layer 3 Dependencies | UnboundedOperators UO-D06; ComplexKahlerGeometry K5a | yes, on main | yes | |
| Layer 3 Dependencies | VariationalMethods V2.3, V5.1 | its §2.3 and §5.1 on main | yes | prefix: N01 |
| Scope and ownership (line 1134); contract (line 1245) | GeometricCurrents G1–G3a, G4–G4b, G5, G6.1–G6.5, G6.6, G7 | yes | yes | |

- **Record.** README at the merge base against the head: 7 lines change, all GeometricCurrents range citations; no heading, layer or item is removed or retitled; `Suggested.lean` is unchanged.
- **Cross-roadmap citations resolved: the 16 rows above.** GeometricCurrents and RiemannianGeometry at this head; the others on main.
- **Source locators.** None re-read: the diff changes no sourced sentence beyond its range citation; the locators of 3.1 and 3.3 stand as checked in the previous review.
- **Pull request text.** Title and description read against this head: the sentences bearing on PositiveMass (the two GeometricCurrents sentences, "seven in PositiveMass", the shared-folder entry) agree with it; the count of 34 sections matches the description's table (13 + 6 + 5 + 5 + 5).
- **Changes outside the folders the pull request owns:** none.
- **Automatic checks.** Every check passed.
- **Dependency check:** `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `lake env lean TauCetiRoadmap/PositiveMass/Suggested.lean` exits 0, with `sorry` warnings only at `:128` and `:154`.

Overlap check: read Yamabe and EinsteinConstraintEquations (main), PositiveScalarCurvature (open head), and GeometricCurrents and RiemannianGeometry (this head); nothing shared. Integral-current minimization and regularity are GeometricCurrents', which PositiveMass consumes. One other open pull request changes this folder; the two merge cleanly, and the description's merge-order block gives the rule for the second to merge.

Source independence: changed passages only. 7 changed lines compared, all GeometricCurrents range citations with no source wording (0 sources bear on them): nothing shared. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 8 states the Riemannian positive mass theorem of Schoen–Yau (1979, 2017) and Witten (1981), and the single-end spin version of Cecchini–Zeidler; the Yamabe roadmap on main applies 8.1 and 8.3 to the Yamabe problem (Lee–Parker 1987). Rests on the README overview and references, and on Schoen–Yau 2017 §5.

## Not verifiable

- Schoen–Yau 1979, §3–§4 (cited in the changed sentence of 3.3): no readable legal copy; the README marks it uncertified.
- Schoen–Yau, *On the structure of manifolds with positive scalar curvature* (3.1): marked uncertified; not readable.

## Source issues

- none

## For the human reviewers

- none
