# Review of SpinGeometry (pull request #9035 at 4113bca)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 53 changed lines since `2115292`. I checked the one new section, §4.5 on spin diffeomorphisms at the end of Layer 4: its definitions, the extension by `H⁰(M; ℤ/2)` with its conjugation action, the isotopy statement and the four Checks hold on every instance I computed (two and three circles, S¹, the flat torus, rank zero), so it is accepted with no findings. Two small corrections ask §4.5 to name the actual providers of three inputs (that twisting commutes with pullback, homotopy invariance over `[0, 1] × M`, the orientation-preserving subgroup), and three format notes cover bookkeeping and a Check that cannot detect the direction of the conjugation action; nothing is left for a human to decide.

## C01 — §4.5's Needs line credits G4.4 with "compatibility with pullback", which G4.4 does not state, and leaves out the homotopy invariance that the isotopy route uses

Someone proving the isotopy bullet or the torus Check from the cited sections will not find either input there. G4.4 (lines 1311–1366) states that the twist acts freely and transitively on the classes of one orientation. The only pullback compatibility it states is for ordered direct sums ("Ordered direct sums are associative and commute with pullback", line 1316; the same at line 1335). It says nothing about twisting and pullback. The route also uses the fact that restricting `H¹([0, 1] × M; ℤ/2)` to either end inverts pullback along the projection, and the Needs line (lines 1523–1524) names no provider for that.

Both inputs already exist. The pinned Tau Ceti proves that twisting commutes with pullback as `TauCeti.OrthonormalFrameLift.twistPullbackEquiv` (`TauCeti/Topology/VectorBundle/OrthonormalFrame/Twist.lean`); `TauCeti.SpinStructure.twist` is the sign-twist instance of it. TopologicalKTheory T6.4 (item 4 of its T6) proves homotopy invariance of numerable principal bundles over X × I, and this README's own supplier contract already credits T6.4 with it (line 2757). No supplier edge is lost, because Layer 4 already depends on T6.4. A corrected Needs line would read: "… G4.4's torsor of lifts; Tau Ceti `TauCeti.OrthonormalFrameLift.twistPullbackEquiv` (twisting commutes with pullback); TopologicalKTheory T6.4 (homotopy invariance of numerable principal bundles over X × [0, 1]); …".

## C02 — `TauCeti.Diff` is cited as the group of orientation-preserving diffeomorphisms, but it is the group of all self-diffeomorphisms

In the second bullet of §4.5 (line 1487), "a subgroup of the orientation-preserving diffeomorphisms (Tau Ceti `TauCeti.Diff`)" sends an implementer to the wrong carrier. `TauCeti.Diff I M n` is the group of all Cⁿ self-diffeomorphisms (`TauCeti/Geometry/Diffeomorphism/Group.lean`). The pinned Tau Ceti has the orientation-preserving subgroup itself, as `Diffeomorph.orientationPreservingSubgroup` (`TauCeti/Geometry/Manifold/Orientation/Preserving.lean`), a subgroup of `TauCeti.Diff I M n` for an orientation `TauCeti.Manifold.Orientation`. Name that subgroup in the parenthetical and on the Needs line, and keep `TauCeti.Diff` as the ambient group.

## N01 — The Check on two circles cannot tell `ε ↦ ε ∘ f⁻¹` from `ε ↦ ε ∘ f`

The swap of `S¹ ⊔ S¹` is an involution, so the two directions give the same value there. The Check therefore tests non-centrality but not the direction the second bullet states. Three copies of one spin structure on circles, permuted cyclically by f (circle i to circle i + 1), would pin it: conjugation sends `(−1, +1, +1)` to `(+1, −1, +1)`, while `ε ∘ f` would give `(+1, +1, −1)`.

## N02 — §4.5's consumer and its Tau Ceti inputs are missing from the roadmap's lists

The Downstream consumers paragraph (line 2342) names no consumer of G4.5. RicciFlatManifoldsAndSpecialHolonomyDictionary §§5.3 and 6.2 cite it. Layer 4's Dependencies (line 1533) and the From Tau Ceti contract (line 2446) do not name `TauCeti.Diff` or `TauCeti.Diffeotopy`. A sentence appended at the end of each list, as a supplier addition may do, would cover all three.

## N03 — Untouched text: README Summary, last paragraph: the layer guide still says Layer 4 ends with the rank-two criterion

"Layer 4 proves the results on spin structures, ending with frames on CW skeleta and the rank-two criterion" no longer describes the end of Layer 4. A supplier addition keeps old lines, so this belongs to the roadmap's next revision.

## Verified sound

**Previous review.** The previous review (~31) of this folder raised no findings, so there is nothing to check for repair.

**Scope of the change.** The diff only adds lines: 53 insertions and 0 deletions, all at lines 1473–1525 between G4.4a's last Check and Layer 4's Examples. The id 4.5 does not occur anywhere in the README at the merge base, so it was free. No layer, item or heading is removed or retitled. Nothing changes outside the five folders the brief names as the pull request's own. `Suggested.lean` is unchanged. Open pull request #6810 carries SpinGeometry identical to main, so the two do not conflict.

**Adversarial table** (rows for every statement §4.5 adds, the G4.4 statement it relies on, and the headline):

| Statement | Instances | Values on each side | Result; change |
| --- | --- | --- | --- |
| 4.5 transport and preservation | round S¹, rotation R_α; f(θ)=θ+ε sin θ, \|ε\|<1 | R_α isometry: pullback of the trivial cover is trivial, of z↦z² is connected; both preserved. f: f*g=(1+ε cos θ)²dθ², metric change gives the same classes | holds; none |
| 4.5 independence of the metric | g, g′; composites f*g→g→g′ and f*g→f*g′→g′ | both composite metric changes end at g′ and are joined in the contractible metric space, so f*P′ ≃ transport of f*P | holds; none |
| 4.5 subgroup | f, h preserving P; f⁻¹ | (f∘h)*P ≃ h*(f*P) ≃ h*P ≃ P; (f⁻¹)*P ≃ (f⁻¹)*(f*P) ≃ (f∘f⁻¹)*P = P | holds; C02 on the carrier named |
| 4.5 automorphisms are H⁰(M; ℤ/2) | n=2 over a point; n=1 over S¹; S¹⊔S¹; M=∅ | φ(p)=p·h(p) with ρ(h)=1 gives h=±1, central so constant on fibres: groups of order 2, 2, 4, 1 = \|H⁰\| | holds; none |
| 4.5 conjugation ε ↦ ε∘f⁻¹ | Φ over f, p over x; three circles, f cyclic | Φ(Φ⁻¹(p)·ε(f⁻¹x)) = p·ε(f⁻¹x); (−,+,+) ↦ (+,−,+), whereas ε∘f gives (+,+,−) | holds; N01 |
| 4.5 connected M: two lifts, central | connected M, constant ε | torsor under ℤ/2 has 2 lifts; ε∘f⁻¹ = ε | holds; none |
| 4.5 isotopies preserve P | S¹ with f_t(θ)=θ+tε sin θ; M = point | class a ∈ H¹(I×M) with i₀*a = 0; i₀* inverts pr*, so a = 0 and f*P ≃ P; point: trivial | holds; C01 on the inputs |
| 4.5 Check, swap of S¹⊔S¹ | ε=(−1,+1) | ε∘f⁻¹ = (ε(circle 2), ε(circle 1)) = (+1,−1) ≠ ε: not central | holds; none |
| 4.5 Check, identity and S¹ | lift f̃ of degree 1; f̃_t = (1−t)x + t f̃(x) | derivative (1−t)+t f̃′ > 0, f̃_t(x+1) = f̃_t(x)+1: a diffeotopy ending at f; identity has lifts ±1 | holds; none |
| 4.5 Check, torus R(x,y)=(−y,x) | R_*e₁=e₂, R_*e₂=−e₁; dual a₁, a₂ | R*a₁=a₂, R*a₂=a₁, R*(a₁+a₂)=a₁+a₂; dR frame (∂_y,−∂_x), det +1; P₀, P₀·(a₁+a₂) fixed; P₀·a₁ ↔ P₀·a₂ | holds; none |
| 4.5 Check, orientation reversal | S¹, r(θ) = −θ | dr∂_θ = −∂_θ; transported frames are positive for −o; equivalences keep the orientation, so r*P ≄ P for both structures | holds; none |
| 4.5 in rank zero | M = point; two points with signs (+,−) | μ₂ branch: automorphisms are H⁰; the orientation sign is separate data (G4.2, G4.4), so the reversal Check concerns n ≥ 1 | holds within G4.2's conventions; none |
| G4.4 torsor as §4.5 uses it | S¹, T² | \|H¹\| = 2, 4 per orientation; Nicolaescu Remark 12.2.28 twists cocycles ε·g̃, which pull back cocycle by cocycle | holds; pullback compatibility is Tau Ceti's, not G4.4's (C01) |
| Headline `nonempty_spinStructure_iff_exists_eulerClass_eq_two_smul` (unchanged) | TS²; e=1 on S²; nontrivial oriented plane bundle on ℝP² | e = ±2 = 2(±1), spin; 1 ∉ 2ℤ, not spin; H²(ℝP²;ℤ) = ℤ/2 with 2H² = 0, so e ≠ 0 is not divisible: both sides false | holds; statement untouched |

**Citations of the changed section** (§4.5 cites no other roadmap; this table is evidence):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.5 | G4.2: lifts, pullback, metric-change transport, equivalences | yes, lines 1168–1272 | yes: pullback, B^(−1/2) transport, naturality under pullback and bundle isometries, composite metric changes, frame-preserving equivalences | none |
| 4.5 | G4.4: torsor of lifts, compatibility with pullback | yes, lines 1311–1366 | torsor yes; pullback compatibility only for direct sums | C01 |
| 4.5 | Tau Ceti `TauCeti.Diff` | `Geometry/Diffeomorphism/Group.lean` | all Cⁿ self-diffeomorphisms; the orientation-preserving subgroup is `Diffeomorph.orientationPreservingSubgroup` | C02 |
| 4.5 | Tau Ceti `TauCeti.Diffeotopy` | `Geometry/Diffeomorphism/Diffeotopy/Basic.lean` | yes: level-preserving diffeomorphism of I × M starting at the identity, `final`, `mfderiv_cylinderMap_inl` | none |
| 4.5 (route, uncited) | TopologicalKTheory T6.4 | main, T6 item 4 | yes: homotopy invariance of numerable principal bundles over X × I | C01 |

Downstream use: RicciFlatManifoldsAndSpecialHolonomyDictionary §§5.3 and 6.2 (quotients by spin diffeomorphisms and by Diff₀(M)), 5 clauses: diffeomorphisms preserving P form a subgroup → §4.5 second bullet; preservation does not depend on the metric → §4.5 first bullet; final maps of diffeotopies preserve P → §4.5 third bullet with `TauCeti.Diffeotopy`; lifts form an H⁰ torsor, two on connected M → §4.5 second bullet; Diff(M) → `TauCeti.Diff`. Every clause has a provider.

Overlap check: I read SeibergWittenTheory, SpectralManifolds, SpinRepresentations, CharacteristicClasses and SmoothBundlesConnections on main, and searched all open heads by object (spin diffeomorphisms, diffeomorphisms preserving or acting on spin structures). SeibergWittenTheory §8.3 has naturality of its Spinᶜ invariants (its own object). FourManifolds and TangentialBordism only use spin diffeomorphisms. Nothing is shared, so SpinGeometry owns §4.5. Mathlib and the pinned Tau Ceti have no diffeomorphism action on spin structures.

- Library declarations opened at the pin (6): `TauCeti.Diff` (Group.lean:269), `TauCeti.Diffeotopy` (Diffeotopy/Basic.lean:102), `Diffeomorph.orientationPreservingSubgroup` (Orientation/Preserving.lean:918), `TauCeti.OrthonormalFrameLift.twistPullbackEquiv` (OrthonormalFrame/Twist.lean:312), and the module docstrings of `TauCeti.SpinStructure` (SpinStructure/Basic.lean) and `TauCeti.SpinStructure.twist` (SpinStructure/Twist/Sign.lean).
- Source locators read: Nicolaescu Proposition 12.2.25 and Remark 12.2.28, p. 669 (nicolaescu lines 30950, 30957–30980); Exercise 12.2.30, p. 670 (line 30984); Kirby Chapter IV, p. 35, on the circle's spin structures (kirby lines 1196–1210). The seeded sample (G1.2, G1.3, G2.3, G3.1–G3.3, G4.1, G4.3, G4.4a, G5.0, G5.2, G6.0, G6.2, G6.3, G6.7) lies entirely in untouched text that the change does not affect, so I resampled none of it.
- Dependency check: `depcheck: 138 roadmaps, 681 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SpinGeometry/Suggested.lean` exits 0; the only warning is `sorry` at line 129. The elaborated signatures of the two declarations match the README, as in review ~31. The worker's checks passed at this head, including the supplier-gap check (0 gaps). My own run of the gate, made without the pull request's folder list, flagged the consumer roadmap's three files as outside the folder; that folder is the pull request's own, and the worker's run passed.
- Fingerprints: no unit of this folder changes fingerprint. Filed text: none found.

Source independence: 8 changed passages compared (the statement, three bullets, four Checks) with 2 sources read directly (Nicolaescu §12.2.3, pp. 668–670; Kirby Chapter IV, pp. 33–35), none shared; §4.5 cites no source; largest share of the README's locators nicolaescu, 45 of about 63 source mentions; arrangement not compared (no layer added, removed or reordered).

Research link: §4.5 supplies the equivalence "homotopy up to spin diffeomorphism" and the spin-diffeomorphism moduli quotients that Crowley–Goette–Nordström (Invent. Math. 239, 2025, Section 1.1) use for the ν̄-invariant and disconnected G₂ moduli, cited by RicciFlatManifoldsAndSpecialHolonomyDictionary §§5.3 and 6.2; the Lichnerowicz and index layers follow Lawson–Michelsohn 1989, Chapter II (READMEs; CGN25 §1.1).

Scope: mainstream mathematics — spin geometry: Kirby, The Topology of 4-Manifolds, Springer LNM 1374 (1989), title page verified; Lawson–Michelsohn, Spin Geometry, Princeton University Press 1989, not opened; the added notion is Crowley–Goette–Nordström's equivalence, Invent. Math. 239 (2025), verified on arXiv and publisher record; no cited author matches the PR author.

## Not verifiable

- Lawson–Michelsohn, *Spin Geometry*, and Atiyah–Bott–Shapiro, *Clifford modules*, are settled as uncertified and were not opened; no changed passage cites them.
- Crowley–Goette–Nordström, arXiv:1505.02734v5, Section 1.1: I read only a fetched summary of the arXiv HTML, not the text line by line. It is used only for the Scope and Research link lines, and this folder cites no locator from it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
