# Review of GeometricTopology (pull request #7224 at 966ff0b)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 81 changed lines since `f50dae0`. Checked: the rewritten passages of the overview, Layers 5.3, 8.1 and 8.5.2, *Downstream consumers*, *Scope and ownership* and the module docstring; the new passage from complements to exteriors and its product theorem, step by step and against Hatcher's notes at the two cited places; every citation of DehnSurgeryIntersectionGraphs at this head. The previous review's finding is repaired and the mathematics of the new passage is sound. One finding remains, created by that repair: the product theorem for incompressible tori in `T² × [0, 1]` is now a target to prove in Layer 8.1 and also in DehnSurgeryIntersectionGraphs §4.3, in the same pull request. There are two small corrections and one format note, none blocking, and nothing for a human to decide.

## R01 (P2) — The product theorem for a closed incompressible torus in `T² × [0, 1]` is now a target to prove in two roadmaps of this pull request

An implementer would prove the same theorem twice, and a reader cannot tell which statement is the one of record.

- Layer 8.1 (line 8397) now says: "Prove the product theorem: a closed incompressible torus in the interior of `T² × [0, 1]` cobounds with `T² × {0}` a region homeomorphic to `T² × [0, 1]`."
- DehnSurgeryIntersectionGraphs §4.3 states Waldhausen's Proposition 3.1 (a connected incompressible surface in `F × I` disjoint from `F × {1}` is a boundary-parallel annulus or parallel to `F × {0}`) and ends "prove it here for `F` a torus". Its §6.1 uses exactly the closed-torus case ("By Waldhausen's theorem (§4.3) `W ≅ T² × [0, 1]`") and lists §4.3 for it on its *Needs:* line.

For a closed torus the two statements are the same. GeometricTopology is the supplier and cannot cite the later roadmap, so the single owner is Layer 8.1. The smallest repair is in DehnSurgeryIntersectionGraphs: in §4.3, cite GeometricTopology §8.1 for the closed-torus case and keep as its own target only the case of a surface with boundary (the annulus alternative, which Lemma 2.5.3 uses); in §6.1, cite GeometricTopology §8.1 in the route and on the *Needs:* line in place of §4.3. Nothing in GeometricTopology changes.

## C01 — The description attributes to DehnSurgeryIntersectionGraphs §6.1 a taming lemma derived from Brown's collaring theorem, which the head does not contain

The description says fillings of an arbitrary neighbourhood are identified with those of a smooth tube "through a taming lemma … that §6.1 derives from GeometricTopology's Brown collaring theorem (§2.1) and its existence and uniqueness of smooth structures … (§§11.2 and 11.2.1)", and lists "Brown's collaring theorem" among what is consumed. At this head §6.1 proceeds by shrinking the neighbourhood and Waldhausen's theorem for `T² × I`, and cites GeometricTopology §§1.5, 5.2 and 11.2 only; the new roadmap cites neither §2.1 nor §11.2.1 anywhere, and the consumer entry added to GeometricTopology (line 10541) correctly omits them. Would read: "…identified with fillings of a smooth tube in §6.1, by shrinking the neighbourhood to one with locally flat boundary (tame by GeometricTopology §11.2) and the product theorem for incompressible tori in `T² × I`", with "Brown's collaring theorem" dropped from the list.

## C02 — Untouched text: the Kirby–Siebenmann bullet of *Scope and ownership* (`TauCetiRoadmap/GeometricTopology/README.md`, line 10870) names FourManifolds' contract `gap:tangent-microbundle-stable-classifier` and says no roadmap meets it

Inherited from `main`; the change does not affect it. In a separate pull request: either add the stable classification of tangent microbundles as a new section here and cite it, or describe the missing statement in words and name the roadmap that would own it, without the token.

## N01 — One line of the module docstring of `Suggested.lean` (line 56) runs to 128 characters

Break it after "GeometricTopology, Part II's, which starts from these statements;".

## Earlier findings

- R01 of the previous review (the step from open complements to compact exteriors was unowned): repaired. Layer 8.1 now has "Prove the passage from complements to exteriors, which with the extension theorem gives `gordon_luecke`" with a route, and its *Needs:* line gained Layers 5.2, 1.1 and 1.7. The product theorem it added is R01 above.
- C01 (8.5.2 and the docstring still gave the proof to Part II): repaired; 8.5.2 reads "(proved in DehnSurgeryIntersectionGraphs §6.2)" and the docstring lists the filling form and Property P as DehnSurgeryIntersectionGraphs' and the deduction on complements as a target of this roadmap.
- C02 (description on Property P and on 8.1's deduction): repaired.
- C03 (inherited gap token): not repaired, untouched text; C02 above.
- N01 (consumer entry) and N02 (overview wording): repaired.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 8.1 passage from complements to exteriors | both unknots; unknot vs trefoil; two nontrivial knots | unknots: carried onto each other; groups `ℤ` vs `⟨a,b | a²=b³⟩` nonabelian, hypothesis empty; nontrivial: `g⁻¹(X_J) = X_K ∪ T²×I ≅ X_K` | holds | none |
| torus `T = g⁻¹(∂X_J)` lies in `int ν(K) ∖ K` and separates its ends | thin tube with `ν(J) ∩ g(X_K) = ∅` | `∂X_J` splits `S³∖J` into `int X_J ⊇ g(X_K)` and `ν(J)∖J`; preimages contain `X_K` and the end at `K` | holds | none |
| `T` incompressible in `T² × (0,1)` | `J` nontrivial; `J` unknot | nontrivial: `π₁(∂X_J) → π₁(X_J) ≅ π₁(S³∖J)` injective, so injective into the smaller set; unknot: kernel `⟨λ⟩`, excluded by the case split | holds | none |
| 8.1 product theorem | `T²×{1/2}`; boundary of a tube about `(1,0)×{1/2}`; boundary of a tube about a knotted null-homotopic circle | first: region `T²×[0,1/2]`; second and third: meridian bounds a disc, compressible, and complement region has `H₁` of rank 3 ≠ 2 | true; incompressibility needed | R01 (two owners) |
| irreducibility of `T² × [0,1]` | Hatcher Prop. 1.6 and the remark on p. 9 | remark gives universal cover `ℝ³` of the interior for surface bundles with fibre not `S²`, `ℝP²`; `T²×I = S¹ × annulus` | supports | none |
| vertical tori step | Hatcher, proof of Lemma 2.7, p. 37; closed horizontal surface | p. 37: surface in `T×I` isotoped vertical or horizontal; a closed horizontal surface would cover the annulus, impossible with boundary | supports | none |
| Gordon–Luecke filling theorem owned by DehnSurgeryIntersectionGraphs §6.2 | unknot `1/n`; trefoil `+1`; meridian | unknot: `S³`; trefoil `+1`: `|π₁| = 120`; meridian: `S³` | consistent with §6.2's hypotheses | none |
| Property P owned by §6.5 | unknot `+1`; slope `0` | `S³` simply connected (nontriviality needed); `H₁ ≅ ℤ` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| overview (line 59) | DehnSurgeryIntersectionGraphs | yes | yes: §6.2 and §6.5 | ownership pointer |
| 5.3 (lines 6716, 6735, 6740) | DehnSurgeryIntersectionGraphs §§6.2, 6.5 | yes | yes: every neighbourhood, non-meridional slope; §6.5 from §6.2 and Poincare3D §15.1 | not on a *Needs:* line |
| 8.1 (lines 8365, 8380) | DehnSurgeryIntersectionGraphs §6.2 | yes | yes | proof pointer; statement consumed as stated |
| 8.5.2 (line 8831) | DehnSurgeryIntersectionGraphs §6.2 | yes | yes | proof pointer |
| *Downstream consumers* (line 10541) | DehnSurgeryIntersectionGraphs | yes | Layers listed equal the sections that roadmap cites (1.5, 1.7.2, 3.3, 4.11, 5.1–5.4, 8.1–8.4, 11.2) | none |
| *Scope and ownership* | DehnSurgeryIntersectionGraphs §§6.2, 6.5 | yes | yes | none |

- Source locators checked against the text: 2 (`hatcher-3m` line 315–338, Proposition 1.6 on printed p. 8 with its remark on p. 9; `hatcher-3m` line 1385–1412, Lemma 2.7 on p. 36 with the cited step of its proof on p. 37). The seeded sample (2.3, 3.4, 3.12, 4.4.7, 4.7.4, 4.7.7, 4.10.1, 4.10.2, 4.11.2, 6.1, 6.3, 8.3, 9.2, 10.2, 11.1) lies outside the changed and affected passages and was not rechecked.
- Layers the new route cites, opened: 1.1 (collars), 1.7 (circle counts and classification of compact surfaces), 5.1 (independence of the neighbourhood, deformation retraction, exterior of a nontrivial knot not a solid torus), 5.2, 8.1 (loop theorem, knot-group theorem), 8.4 (vertical or horizontal), 11.2 (a homeomorphism of smooth `3`-manifolds is isotopic to a diffeomorphism).
- Cross-roadmap citations resolved: DehnSurgeryIntersectionGraphs §§4.3, 6.1, 6.2, 6.5 and its supplier list at this head.
- Record: the README at the merge base against the head: no layer, heading, item or Lean declaration removed, renumbered or retitled.
- Dependency check: `depcheck: 50 roadmaps, 182 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f50dae0cdcdd`.
- Elaboration of `Suggested.lean` (only its docstring changed): no error, `sorry` the only warning. Every automatic check passed.
- Overlap check: read DehnSurgeryIntersectionGraphs (this pull request), GeometricTopologyPartII and CharacteristicSubmanifoldsOfThreeManifolds (open heads), and searched every open head and `main` for the product theorem in `T² × I`; GraphManifolds, SurfacesInFourManifolds and TeichmullerGeometry on `main` do not state it. Shared objects: the product theorem for closed incompressible tori in `T² × [0, 1]`, owner GeometricTopology 8.1 (R01); the Gordon–Luecke filling theorem and Property P, statements GeometricTopology 5.3 and 8.1, proofs DehnSurgeryIntersectionGraphs §§6.2 and 6.5.

Source independence: changed passages only. 4 passages compared with 1 source (Hatcher, *Notes on Basic 3-Manifold Topology*), none shared beyond a standard phrase of three words; in the changed passages the largest share of locators is Hatcher's notes, 2 of 3. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5.3 and 8.1 state the Gordon–Luecke theorem (Gordon–Luecke 1989) and Property P (Kronheimer–Mrowka 2004), which DehnSurgeryIntersectionGraphs proves; 8.1's new deduction is the step Gordon–Luecke call an easy consequence. Rests on the README's overview and references.

Scope: mainstream mathematics — the change adds no section and no headline target; its one new statement, the product theorem in `T² × I`, is Waldhausen's (Ann. of Math. 87, 1968) and is asked for by the previous review; the theorems touched are Gordon–Luecke, J. Amer. Math. Soc. 2 (1989), venues read from the texts in the previous round.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
