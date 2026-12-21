# Review of GeometricTopology (pull request #7219 at 9aa30ab)
**Verdict:** accepted

**Summary.** Both previous blocking findings are repaired: the bundle-classification and obstruction-theory inputs are cited, and the Kirby–Siebenmann construction explicitly assumes (KS). No new blocking defect was found in the 129 changed lines. There are no small corrections and one carried-forward format note; the deferred fingerprint issue stands, and the previously recorded ownership question remains for the maintainers.

## N01 — Some TypeAHeckeAlgebras citations retain the former numbering

Untouched text in `TauCetiRoadmap/GeometricTopology/README.md`, lines 4201, 4442 and 4622, still uses H1/H2/H4a. TypeAHeckeAlgebras explains the correspondence at lines 58–59; using its present numbering would save that lookup. This is the previous N02, unchanged and nonblocking.

## Deferred findings

- D01 — stands.

## Previous findings

- R01 — repaired: §11.6's Needs line (10683–10689), Layer 11 Dependencies and the supplier contracts now cite GeneralizedCohomology §2.9 and AlgebraicTopology §§4.10 and 8.9; all three provide the claimed inputs.
- R02 — repaired: lines 10626–10647 use the pinned mapping-path fibration, explicitly assume (KS), and construct the obstruction class and difference torsor through AlgebraicTopology §8.9. No unsupported principal-fibration or delooping assertion remains.
- C01 — repaired: lines 10595–10600 and 11351–11355 specify the topology induced by the homeomorphism and its inverse, matching the pin.
- C02 — not repaired: deferred (D01).
- N01 — repaired: the new boundary Check, lines 10676–10681, distinguishes the absolute class from FNOP's relative invariant.
- N02 — not repaired: carried above as N01.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| TOP(n) topology and inversion | n = 0; h(x) = 2x on ℝ | TOP(0) = 1; h gives (2x, x/2); inversion swaps this to (x/2, 2x) | Matches the pinned induced topology | none |
| Agreement with map-only topology | τ = compact-open topology of maps | τ_pair is initial for id and inversion; τ_pair = τ iff inversion is τ-continuous | Both directions follow from the initial topology | none |
| Kister existence and uniqueness, reflowed | Trivial rank-one microbundle over ℝ; rank zero | F = ℝ × ℝ, p = pr₁; rank zero gives F = B and the identity projection | Same statement as FNOP 6.17 | none |
| Principal-bundle classification specialized to TOP(n) | B = S¹, n = 1; n = 0 | [S¹, BTOP(1)] = ℤ/2: cylinder and Möbius band; n = 0 gives one class on both sides | GeneralizedCohomology §2.9 covers disconnected groups | none |
| Mapping-path replacement and homotopy fibre | f : point → ℝ at 0; γ(t) = t | Shrinking gives γ(st) = st; s = 0 is constant, s = 1 is γ; endpoint fibre at k imposes γ(1) = k | Retraction and fibre agree with the pin | none |
| Obstruction coefficients under (KS) | F = K(ℤ/2, 3) | π₁F = π₂F = 0; π₃F = ℤ/2; other positive πᵢF = 0; Aut(ℤ/2) = 1 | Only degree-four obstruction and degree-three differences remain | none |
| CW approximation and transport of ks | Identity approximation of S⁴ | H⁴(S⁴; ℤ/2) = ℤ/2; pullback sends 0 to 0 and 1 to 1 | Direction and degree of transport agree | none |
| Vanishing criterion, both directions | Path fibration over K(ℤ/2, 4), maps from S⁴ of classes 0 and 1 | Pullback obstruction 0: lift exists; obstruction 1: no null-homotopy, hence no lift | Tests the obstruction-theory specialization | none |
| Vertical-homotopy classes form an H³ torsor | Constant map from S³; from a point | [S³, K(ℤ/2, 3)] = ℤ/2 = H³(S³); point: one lift class and H³ = 0 | Difference construction gives the stated torsor | none |
| Fixed-skeleton versus adjustable-skeleton criterion | D⁴, partial lift of degree 1 mod 2 on its boundary S³ | Obstruction cochain = 1, so fixed lift fails; H⁴(D⁴) = 0, so changing the 3-skeleton permits extension | Supplier contract preserves the distinction | none |
| Absolute ks and PL vanishing under (KS) | D⁴; S⁴ with a PL tangent reduction | H⁴(D⁴) = 0; for S⁴, H⁴ = ℤ/2 but the existing lift forces ks = 0 | Vanishing follows from a lift, not merely dimension | none |
| New boundary Check | D⁴; closed E₈ manifold minus an open ball | Both have absolute H⁴ = 0 and relative H⁴ = ℤ/2; relative invariants are respectively 0 and 1 | Absolute and relative invariants differ | none |
| Gluing computation in the boundary Check | Cap punctured E₈ by D⁴ | ks(E₈) = 8/8 = 1 mod 2; 1 = ks(punctured E₈) + 0 | FNOP 9.2(1), (4), (5) give 1 | none |

Untouched statements and their adversarial rows stand as in the previous review, of `6b34b0b`.

Supplier citations and ownership references in the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.6, Layer 11 Dependencies, contracts | GeneralizedCohomology §2.9 | yes, main, lines 909–955 | yes: numerable principal bundles, all topological groups, natural classification | No well-pointedness requirement for the join model |
| 11.6, Layer 11 Dependencies, contracts | AlgebraicTopology §4.10 | yes, main, line 1220 onwards | yes: CW approximation and weak-equivalence invariance of singular cohomology | BTOP is path-connected |
| 11.6, Layer 11 Dependencies, contracts | AlgebraicTopology §8.9 | yes, main, lines 3868–3927 | yes: lifting, difference cochains, realization, naturality and first-obstruction independence | (KS) supplies connectivity and trivial monodromy |
| 11.6 ownership prose | TopologicalManifolds Layers 1 and 2 | yes, #7231 | yes: microbundles, classifiers and stable normal bundles | Ownership reference, not a prerequisite |
| 11.6 ownership prose | TopologicalManifolds Layer 5 | yes, #7231, §§5.1–5.2 | yes: proves (KS) and constructs ks | This roadmap assumes (KS) explicitly |
| 11.6 and downstream consumers | FourManifolds §§3.5, 3.6, 3.8 and 4.2 | yes, main | consumer reference: TOP charts, normal invariants, classification and characteristic-surface formulas | Its tangent-classifier contract is at lines 3395–3407 |

- Sources: 15 locators in 3 cached texts checked: FNOP Proposition 6.2, Definition 6.3, Theorem 6.17, §9.2 opening and Theorem 9.2(1), (4), (5); Rudyak (2.6), (2.7), Corollary 8.8, §20 opening, (20.1), (20.2), Theorem 20.1; Hatcher, Theorem 3.43, printed p. 254.
- Pinned library: 12 declarations reopened, including the two homeomorphism instances (`TauCeti/Topology/Homeomorph/CompactOpen.lean`, 53, 119); Milnor classifier, fibre and map (`TauCeti/Topology/FiberBundle/Principal/MilnorJoin/Bundle.lean`, 68, 400, 637), contractibility (`Contractible.lean`, 179); mapping-path space and shrinking homotopy (`TauCeti/Topology/Homotopy/MappingPath/Basic.lean`, 40, 81), fibre (`Fiber.lean`, 59), endpoint fibration (`LiftingFunction.lean`, 310), Serre comparison (`TauCeti/Topology/Homotopy/HurewiczFibration/Basic.lean`, 98), singular cohomology (`TauCeti/AlgebraicTopology/Cohomology/Basic.lean`, 150).
- Citations: all 3 new supplier sections resolve on main and provide the stated inputs; 3 additional ownership/consumer rows are resolved above. No new supplier gap was found.
- Automatic checks: all passed at this head, including the targeted build, dependency, section and supplier-gap checks. Independent reruns returned `depcheck: 64 roadmaps, 238 edges, 0 problem(s)` and `sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GeometricTopology/Suggested.lean` exited successfully with 40 `sorry` warnings and no other diagnostic. The Lean file and its declarations are unchanged; no changed signature or new headline required a padding probe.
- Seeded sample: none of the 15 sampled targets is changed or affected by these repairs; their previous review stands. The additional source check is §11.6 and its new boundary example.
- Record and scope: no layer or tracked item is removed or renumbered; no file changes outside the three named roadmap folders and the designated fingerprint record. `metadata.toml` has `core = true`; D01 remains deferred.
- Pull request text: the description now names (KS), both new suppliers, the obstruction route and the boundary Check. Its account matches this head; no correction is needed.

Overlap check: read the relevant ownership of TopologicalManifolds, GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, DehnSurgeryIntersectionGraphs, GraphManifolds and SurfacesInFourManifolds, plus GeneralizedCohomology, AlgebraicTopology and FourManifolds. In the changed scope, bundle classification belongs to GeneralizedCohomology §2.9, CW approximation and obstructions to AlgebraicTopology §§4.10 and 8.9, and mapping-path replacements to Tau Ceti. The previously recorded overlap with TopologicalManifolds §§1.2–1.3, 1.5, 2.2 and 5.2 remains: GeometricTopology is on main, so the open roadmap consumes or narrows around its §11.6. The other closest roadmaps add no competing ownership in the changed scope. No cited id is dropped; the description supplies the shared-folder merge policy.

Source independence: changed passages only; 8 passages compared with 3 sources, with no copied expression identified beyond forced mathematical wording. FNOP and Rudyak tie for the largest share, 7 of the 15 checked locators each. No layer was added, removed or reordered, so the previous arrangement check stands.

Research link: §11.6 states the carriers of Kirby and Siebenmann's obstruction theory (Foundational Essays, 1977; Rudyak, 2016), which Freedman–Quinn's classification of topological 4-manifolds uses through the Kirby–Siebenmann invariant, as surveyed by Friedl–Nagel–Orson–Powell (2019, §9.2). Rests on the README's §11.6 and on FNOP §§6 and 9.2.

Scope: mainstream mathematics — §11.6's statements are in Kister, Ann. of Math. (2) 80 (1964); Kirby–Siebenmann, Princeton University Press (1977); Stern, Topology 14 (1975); Rudyak, World Scientific (2016). Venues read from FNOP's bibliography; none is the pull request author's.

## Not verifiable

- The original Kister, Stern, Kirby–Siebenmann and Boardman–Vogt texts were not independently checked; the changed passages were checked against the cached FNOP and Rudyak texts. No new inaccessible source is required.

## Source issues

- **Misprint** in rudyak2016 at Corollary 8.8, arXiv v2: the source says the space is K(ℤ/2.3); it should be K(ℤ/2, 3); affects nothing.
- **Gap** in rudyak2016 at the proof of Corollary 8.8, arXiv v2: the source says the vanishing follows from a theorem numbered “??” twice; it should be a resolved reference to the homotopy-group computation; affects the proof.
- **Misprint** in fnop2019 at Definition 6.15, printed p. 48: the source says U is a neighbourhood of the base space B; it should be a neighbourhood of the point b; affects nothing.

## For the human reviewers

- Ownership: §11.6 says it “belongs with” TopologicalManifolds, which also states these objects and consumes FourManifolds. FourManifolds on main addresses its contract to GeometricTopology. The maintainers decide where the section finally lives.
