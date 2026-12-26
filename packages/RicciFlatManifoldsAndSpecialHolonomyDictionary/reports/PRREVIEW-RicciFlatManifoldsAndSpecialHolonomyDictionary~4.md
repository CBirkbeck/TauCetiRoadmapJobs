# Review of RicciFlatManifoldsAndSpecialHolonomyDictionary (pull request #9035 at e8a1c23)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair introduces no new problem. §9.3 now derives the diffeomorphism of deformation equivalent manifolds from SmoothBundlesConnections §B1.5 along the chain of families, and its Needs line, the Layer 9 Dependencies and the supplier contracts all name that section. The earlier small correction and format note are repaired as well; there are no small corrections, no format notes, and nothing new for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §9.3 says §1.5 "is an equivalence relation and preserves complex dimension", then takes fibre diffeomorphisms from SmoothBundlesConnections §B1.5 and composes them along the chain; Needs, Dependencies and both supplier contracts follow.
- C01 — repaired: the description's summary block and prose now say that G₂ is a compact fourteen-dimensional subgroup of SO(7) and that "the GL(7, ℝ)-orbit of φ₀ is open".
- N01 — repaired: §7.1 defines q once by `ω_a ∧ ω_b = 2 q_ab μ₀`, and §7.2 refers to that definition; the Checks of both sections use the same normalisation.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §9.3 diffeomorphism along a chain | K3 surface versus complex two-torus (third Check) | Complex dimensions 2 = 2, so §1.5 alone cannot separate them; b₂ = 22 versus binom(4,2) = 6, so §B1.5 does | Check now rests on a cited section | R01 repaired |
| §9.3 use of §B1.5 | Family `ℂ × ℍ / ℤ² → ℍ`, fibres at τ = i and τ = exp(πi/3) | Proper surjective submersion, ℍ connected; both fibres real 2-tori, b₁ = 2; automorphism orders 4 and 6 | Diffeomorphic, not biholomorphic: the conclusion claimed is the one supplied | none |
| §9.3 chain of length k | k = 0 and k = 2 | k = 0: X = X′, identity; k = 2: two fibre diffeomorphisms and three biholomorphisms compose to X ≅ X′ | Composition as stated | none |
| §7.1 definition of q | Standard triple on ℝ⁴, μ₀ = dx⁰¹²³ | `ω_I ∧ ω_I = 2 dx⁰¹²³`, so q = Id; without the 2, q = 2 Id; Q = Id either way, det 1 versus 8 | Agrees with the supplier's `2Q_ab μ` and Liu24 §2.1 | N01 repaired |
| §7.2 independence of Q | μ₀ ↦ fμ₀; q ↦ cq, c > 0; c < 0 | q ↦ q/f, det ↦ det/f³, Q unchanged; c > 0 likewise; c = −1 gives Q ↦ −Q | "positive constant factor" is the right qualifier | none |
| §7.2 Check on ℝ⁴ | `(ω_I, ω_J, (1 + s) dx⁰³ + dx¹²)`, s = ½ sin x⁰ | `ω₃ ∧ ω₃ = 2(1 + s) dx⁰³¹² = 2(1 + s) dx⁰¹²³` (even permutation), q₃₃ = 1 + s; `(Q⁻¹)₁₁ = (1 + s)^(1/3)`; differential `(1/6)(1 + s)^(−2/3) cos x⁰ dx⁰²³` | Matches the Check with `μ₀ = dx⁰¹²³` | none |
| §7.2 hyperkähler Check | `ω_a ∧ ω_b = 2δ_ab vol`, μ₀ = vol | q = Id, det 1, Q = Id; `d(Σ Q^(ab) ω_b) = dω_a = 0` | Consistent with the §7.1 normalisation | none |
| Description's orbit sentence | φ₀ under `t·Id` in GL(7, ℝ) | `(t Id)*φ₀ = t³φ₀`, distinct from φ₀ for t ≠ 1; G₂-orbit is {φ₀} | Acting group now explicit | C01 repaired |

Rows for untouched statements stand as in the previous review, of 21b1eb5.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.2 | yes, at its open head | yes | §0.2 defines Q by `ω_a ∧ ω_b = 2Q_ab μ`: the same factor as the new sentence |
| 7.1 | K3Surfaces §2.1 | yes | yes | Hyperkähler triples |
| 7.1 | DifferentialGeometry Layer 1 | yes | yes | Unchanged since the previous review |
| 7.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes, at its open head | yes | Independence of μ: Q/f under μ ↦ fμ |
| 9.3 | ComplexKahlerGeometry §1.5 | yes, at this head | yes | Families, equivalence relation, equal complex dimension; nothing more is now attributed to it |
| 9.3 | SmoothBundlesConnections §B1.5 | yes, on main | yes | Proper surjective submersion, connected base: transport diffeomorphisms `π⁻¹(b) ≃ π⁻¹(b₀)` |
| 9.3 | ComplexKahlerGeometry §§6.3 and 7.3 | yes | yes | Unchanged |
| 9.3 | SchemeAndStackFoundations §4.14 | yes | yes | Hilbert and Quot schemes |
| 9.3 | ComplexComparisonPartII §C-1.1 | yes | yes | Scheme analytification |
| 9.3 | K3Surfaces §§1.1 and 2.1 | yes | yes | Unchanged |
| 9.3 | K3Surfaces §3.1 | yes | yes | Unchanged |

- Source locators checked against the text: Liu24 §2.1 (the pointwise matrix with the factor 2, Liu24 line 214), §2.2 and Definition 2.1 (line 268), §5.1 with eq. (45) (lines 1404–1409). The changed sampled targets are 7.1 and 7.2; the new locator "Sections 2.1–2.2" is correct.
- Cross-roadmap citations resolved: eleven rows above; SmoothBundlesConnections is on main and unchanged by this pull request, and earlier in the merge order.
- Library declarations: none touched by the change; `Suggested.lean` is unchanged since 21b1eb5.
- Automatic checks: all passed at this head, including the targeted build, the dependency check, the section check and the supplier-gap check. Run again: `depcheck: 156 roadmaps, 863 edges, 0 problem(s)`; `sections: 0 finding(s)` (citations of HyperkahlerAndQuaternionKahlerGeometryDictionary, LengthSpacesAndPointedLimitsDictionary and MinimalModelProgramDictionary read at their open heads).
- Elaboration of `Suggested.lean`: six `sorry` warnings and nothing else.
- Outside the folder: only the four supplier folders and the fingerprint record the pull request declares; none changed since 21b1eb5. No unit of this folder changes fingerprint.
- Pull request text: the description states the §B1.5 import and the GL(7, ℝ)-orbit; no sentence contradicts this head.
- Filed text: 2 sections compared (torsion-free hypersymplectic structure; K3^[n]-type, board issue 41467); departures: none. The filed `ω_i ∧ ω_j = q_ij μ` and the head's `2 q_ab μ₀` give the same Q and the same definite and torsion-free triples (computed above), and the README says so.

Overlap check: the previous audit of HyperkahlerAndQuaternionKahlerGeometryDictionary, CalibratedGeometry, K3Surfaces, PositiveScalarCurvature and SymplecticContactAndFloerTopologyDictionary stands; the change adds no object. Definite triples stay with the first, calibrations with the second, K3 geometry with the third; Ehresmann's theorem stays with SmoothBundlesConnections §B1.5 and is cited, not restated. The shared ComplexComparisonPartII id is D01.

Source independence: changed passages only; 4 passages compared with 2 sources (Liu24, FY17), none shared beyond a formula the mathematics forces; largest share CHNP15, 38 of 157 locators, as counted earlier; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: Layers 5, 6 and 8 are the notions in which Crowley–Goette–Nordström (2025) state the ν̄-invariant and G₂ moduli; Layers 2–3 those of Conlon–Hein (2024); Layer 7 those of Liu (2024); Layer 9 those of Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016). Rests on the README's Downstream consumers and on CGN25 §§1.1, 2.1–2.3, CH24 §1.2, DHMV24 §2, read.

Scope: mainstream mathematics — differential and complex geometry; headline targets in CHNP15 (Duke Math. J. 164, 2015), FY17 (Duke Math. J. 167, 2018), CGN25 (Invent. Math. 239, 2025), Huy99 (Invent. Math. 135, 1999), DHMV24 (J. Amer. Math. Soc. 37, 2024); venues from the filed DOIs and the sources' own headers, publisher pages not opened; no cited author is the pull request's author.

## Not verifiable

- CdlO90 remains settled as uncertified; no changed passage needed its text.

## Source issues

- none

## For the human reviewers

- none
