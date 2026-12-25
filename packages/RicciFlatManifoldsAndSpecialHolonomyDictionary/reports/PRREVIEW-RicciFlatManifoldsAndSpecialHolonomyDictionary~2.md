# Review of RicciFlatManifoldsAndSpecialHolonomyDictionary (pull request #9035 at 4113bca)
**Verdict:** accepted

**Summary.** Accepted: no findings. This head is the one the previous review read, and an independent second pass recomputed the conventions (φ₀, ψ₀, the volume-form normalisation, the cylinder and hypersymplectic 3-forms), the four headline statements, every Check of the fifteen sampled sections and their source locators, and found nothing false; the Lean file elaborates with `sorry` as its only warning and no statement closes in one tactic. Three small corrections of the previous review are still open and one format note is added, none blocking. Nothing is left for a human to decide.

## C01 — ComplexComparisonPartII §C-1.6 is added, with another subject, by pull request #8696 as well

This pull request adds §C-1.6 "Normal complex spaces" at the end of Layer C-1 of ComplexComparisonPartII (line 462 of that README at this head). Pull request #8696 adds, at the same place and under the same id, "Holomorphic vector fields and holomorphic submersions of complex spaces" (line 462 of that README at its head), and SeveralComplexVariablesDictionary there cites §C-1.6 for vector fields. The second of the two to merge renumbers its addition and its citations; here those are §9.7 (text and *Needs:* line), the Dependencies of Layer 9, Scope and ownership, and the contract for ComplexComparisonPartII.

## C02 — The Summary does not name the results the dictionary serves

The Summary opens (line 3) with "the objects in which recent work on Ricci-flat manifolds with special holonomy states its theorems" and names none of that work, so a reader who stops there cannot tell what the dictionary is for. Downstream consumers (line 1438) gives it: the ν̄-invariant and disconnected G₂ moduli (CGN25), the classification of AC Calabi–Yau manifolds (CH24), Kähler compactifications of ℂⁿ (LZ26), compactness for torsion-free hypersymplectic four-manifolds with boundary (Liu24), Riemann–Roch polynomials of hyper-Kähler fourfolds (DHMV24), D-equivalence for K3^[n]-type (MSYZ25) and the Tate conjecture for K3 surfaces (Cha16). One clause in the first two sentences naming these would do; the pull request's summary block already does.

## C03 — §§5.3 and 6.2 call the diffeomorphisms preserving P "the spin diffeomorphisms of SpinGeometry §4.5"

In §5.3 (line 760), the second variant of §6.2 (line 851) and the second Check of §6.2 (line 873), "the diffeomorphisms preserving P" are identified with "the spin diffeomorphisms of SpinGeometry §4.5". The §4.5 this pull request adds to SpinGeometry separates the two: f *preserves* P when it has a lift, and a *spin diffeomorphism* is f with a chosen lift; the latter form an extension of the former by `H⁰(M; ℤ/2)`. No quotient changes, since a lift acts on metrics and 3-forms through f alone, but the two texts use one term for two groups. "The diffeomorphisms preserving P (the underlying maps of the spin diffeomorphisms of SpinGeometry §4.5)" would agree with the supplier.

## N01 — The matrix q of a hypersymplectic triple is used in §7.1 before §7.2 introduces it, with a different factor

§7.1 speaks of "structures whose matrix q is a positive multiple of the identity" and its first Check writes `ω_a ∧ ω_a = 2 q_aa μ₀` (lines 909 and 921), while §7.2 introduces q by `ω_a ∧ ω_b = q_ab μ` (line 931). Nothing depends on the factor, because only `Q = q/det(q)^(1/3)` is used; one convention, stated where q first appears, would spare the reader the comparison.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: φ₀, ψ₀, B_φ | e₁; SU(3) splitting | `ι_(e₁)φ₀ = e²³+e⁴⁵+e⁶⁷`; square ∧ φ₀ = `6e¹²³⁴⁵⁶⁷`; `ω₀²/2 − dx¹∧ImΩ₀` gives ψ₀'s seven terms | true | none |
| Conventions: volume-form normalisation | n = 1, 2, 3 | `(−1)^(n(n−1)/2) iⁿ`: i, 1, i = `i^(n²)`; factor `(n!/2ⁿ)^(1/2)`: 2^(−1/2), 2^(−1/2), (3/4)^(1/2) | true | none |
| Conventions: cylinder and hypersymplectic forms | standard triple on ℝ⁴ | pullback of φ₀ by (−t¹,−t²,t³,x) gives `dt¹²³ − Σdtᵃ∧ω_a`; (e¹,e²,e³) = (dθ,du,−dt) gives the cylinder form | true | none |
| §2.1 Calabi–Yau manifolds (sample) | c²g with cⁿΩ; `e^(z₁)dz₁∧dz₂` | unitary frames scale by 1/c, `|cⁿΩ(u/c)| = 1`; modulus `|e^(z₁)|` ≠ 1 | true | none |
| §2.2 cones (sample) | S² radius 2 (m = 3); circle 2πβ; ℂ | Ric_L = ¼g_L ≠ 1·g_L; m = 2: 0 = 0; `ι_(r∂r)ω₀ = g(ξ,·) = −½d(r²)∘J₀` | true | none |
| §2.3 Calabi–Yau cones (sample) | ℂ⁴/±1, ℂ³/±1, conifold | det(−Id) = +1, −1; residue degree 4 − 2 = 2 in z, r ∝ \|z\|^(2/3) gives degree 3 = n | true | none |
| §3.3 AC Calabi–Yau (sample) | `e^(iθ)Ω` with Ω₀ fixed; cone itself | `Φ*Ω − Ω₀ → (e^(iθ)−1)Ω₀`, length \|e^(iθ)−1\| ≠ 0; radial segment to apex has length r < ∞ | true | none |
| §4.1 ACyl (sample) | c²g; `dt²+(1+t⁻¹)h`; ℝ×X | t′ = ct gives rate δ/c; `−f″/f` ≍ t⁻³, not exponential; cross-section X ⊔ X, U = (−1,1)×X | true | none |
| §5.2 torsion-free (sample) | λ³φ; S¹×V | `g_(λ³φ) = (λ³)^(2/3) g = λ²g`; `dθ∧ω+ReΩ` is φ₀ term by term, `∗φ = ω²/2 − dθ∧ImΩ` | true | none |
| §6.1 holonomy G₂ (sample) | T⁷; S¹×V; u changed by O(7) | Hol = {1} ⊊ G₂, π₁ = ℤ⁷; Hol fixes ∂_θ, so ⊆ SU(3); G₂ not normal in O(7), hence "for some u" | true | none |
| §7.1 hypersymplectic (sample) | (ω_I,ω_J,ω_K); (ω_I,ω_J,−ω_K) | `β_θ(∂₀,∂₀) = +dx⁰¹²³`; `β = det(A)β_θ = −dx⁰¹²³`, B of signature (3,4) | true | N01 |
| §7.2 torsion-free triples (sample) | ω = Aθ; f = 1+½sin x⁰ | `Σ(ds∧ds)_aθ_a = Σ(dt∧dt)_d((AAᵀ)⁻¹ω)_d`; q = diag(1,1,f), `d(f^(1/3)ω_I) = (1/6)f^(−2/3)cos x⁰ dx⁰²³` | true | N01 |
| §8.2 polarising lattices (sample) | Bl_C ℙ³; 2ℤ ⊂ ℤ | E\|_S = C ∼ 4H\|_S, N = ℤH\|_S ≅ ⟨4⟩, signature (1,0); K3 has no orientation-reversing diffeomorphism (signature −16) | true | none |
| §8.4 connected sums (sample) | F = (u, c−t, θ, r); `t(z) = e^(iϑ)z̄` | `F*φ₋ = dθdtdu + du∧r*ω^I₋ + dθ∧r*ω^J₋ − dt∧r*ω^K₋`; `v₋ = cosϑ v₊ + sinϑ u₊`; ϑ = π/2: v+iu ↦ u+iv | true | none |
| §9.2 BBF form (sample) | n = 1; 2σ; α = λσ+β+λ̄σ̄ | cf bilinear `(c/2)∫αβ` primitive iff c = 2; factors 4^(n−1), 4^(2n−1); `n\|λ\|² + (1−n)\|λ\|² = \|λ\|²` | true | none |
| §9.4 Fujiki constant (sample) | tα+β, q(α) = 0; K3^[2] | tⁿ-coefficients: `(2n choose n)∫αⁿβⁿ = 2ⁿc q(α,β)ⁿ`; `(2n)!/(n!2ⁿ)` = 1, 3 | true | none |
| §9.6 ℓ-adic transport (sample) | n = 1; \|k\| ≤ 2^ℵ₀ | q is the cup form, independent of the datum; `\|k\|^ℵ₀ ≤ 2^ℵ₀` iff \|k\| ≤ 2^ℵ₀ | true | none |
| §9.7 Lagrangian fibrations (sample) | elliptic K3; S₁×S₂ → S₁ | 2-forms vanish on curves; fibre {s}×S₂ has dimension 2 = n but σ restricts to σ₂ ≠ 0 | true | C01 |
| H1 Linear G₂ (Lean, §§1.1–1.2) | general h, G, c with c² = det G | LHS = `6 uᵀhᵀhv det h`; `cG = det h·hᵀh` gives c⁹ = (det h)⁹, c = det h, G = hᵀh; 49 − 35 = 14 = 21 − 7 | true | none |
| H2 hypersymplectic headline | ω = cθ | Q = Id, μ_ω = c²μ_θ; pullback by `Id ⊕ √c Id` gives `∗φ = c²μ − Σdtᵇᶜ∧cθ_a`, the stated formula | true | none |
| H3 matching condition | rectangular F; general ϑ | match iff `r*ω^J₋ = ω^I₊`, `r*ω^I₋ = ω^J₊`, `r*ω^K₋ = −ω^K₊`; A_ϑ has det 1, A_ϑ² = Id, so r is an isometry | true | none |
| H4 Riemann–Roch | K3; K3^[2] | odd td_j vanish; a₁ = ½, a₀ = 2; (t+6)(t+4)/8: value 3, leading 1/8 = 3/4!; `3∫l²m² = 3·2` | true | none |
| §§5.3, 6.2 spin variant | identity of connected M | preserves P with two lifts ±1: the group of pairs is a double cover of the group of maps | true; term differs | C03 |
| Summary opening | first two sentences | no result named; Downstream consumers names seven | form | C02 |
| RiemannianGeometry §1.4 (addition) | S², ℝP², cone of angle 2πβ | Hol(S²) = SO(2) (rotation by area); Hol(ℝP²) = O(2), Hol⁰ = SO(2); β irrational: ⟨rot 2πβ⟩ dense, not closed | true | none |
| SpinGeometry §4.5 (addition) | S¹⊔S¹ swap; R(x,y) = (−y,x) on T² | (−1,+1) ↦ (+1,−1); R*dx = −dy, R*dy = dx: fixes P₀ and the (1,1)-twist, swaps (1,0), (0,1) | true | C03 |
| ComplexKahlerGeometry §1.5 (addition) | ℂ×ℍ/ℤ²; ℂ²∖0 → ℂ | Aut₀ orders 4 and 6; fibres ℂ∖0 and ℂ, b₁ = 1 and 0 | true | none |
| ComplexComparisonPartII §C-1.6 (addition) | cusp, node, ℂ[ε]/ε² | (y/x)² = x, y/x ↦ t ∉ ℂ{t²,t³}; xy = 0 with x, y ≠ 0; ε² = 0 | true | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | CalibratedGeometry §5.3 | yes | yes | `|Ω(u)| = 1` on unitary frames, same formula as the Conventions |
| 1.4 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (open head dcb1c3c) | yes | Q, g_ω with volume `det(Q)^(1/3)μ`, oriented triples, `Q ↦ AQAᵀ` |
| 2.1 | CalibratedGeometry §§4.3 and 5.3 | yes | yes | Kähler predicate; normalised Ω parallel on Kähler manifolds |
| 2.1 | ComplexKahlerGeometry §6.1 | yes | yes | Kähler iff ∇J = 0 |
| 2.1 | RiemannianGeometry §1.1 | yes | yes | curvature identities |
| 2.2 | RiemannianGeometry §1.3 | yes | yes | warped-product connection and Ricci formulas |
| 2.2 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes (open head 53b7c0e) | yes | Euclidean cone with `coneDist` |
| 2.2 | ComplexKahlerGeometry §6.1 | yes | yes | as above |
| 2.3, 3.3 | CalibratedGeometry §5.3 | yes | yes | as above |
| 3.1 | PositiveMass §0.1 | yes | yes | AE ends, decay for \|α\| ≤ 2 |
| 3.1 | HopfRinow Layer 3 | yes (Completed) | yes | completeness equivalences |
| 3.2 | ComplexKahlerGeometry §6.1; PositiveMass §0.1; HopfRinow Layer 3 | yes | yes | as above |
| 3.4 | MinimalModelProgramDictionary §6.2 | yes (open head 392e33b) | yes | Y, the map x = as, y = bt, z = at, w = bs |
| 3.4 | CalibratedGeometry §4.3 | yes | yes | complex submanifolds calibrated |
| 3.4 | ComplexComparisonPartII §C-1.1 | yes | yes | scheme analytification |
| 4.2 | K3Surfaces §2.1 | yes | yes | σ = ω_J + iω_K, IJ = K |
| 4.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 | yes | yes | oriented hyperkähler triples on 4-manifolds |
| 4.2 | CalibratedGeometry §5.3 | yes | yes | n = 3 normalisation |
| 5.1 | SmoothBundlesConnections §B2.5 | yes | yes | frame bundles and reductions |
| 5.1 | DifferentialGeometry §§0.3 and 0.4 | yes (bold labels) | yes | rough and bundled forms |
| 5.2 | DifferentialGeometry §§0.4 and 1.1 | yes | yes | forms; exterior derivative |
| 5.3 | ComplexKahlerGeometry §5.3 | yes | yes | Fréchet topology on smooth sections |
| 5.3 | GeometricTopology §3.1 | yes | yes | Diff(M) |
| 5.3 | SpinGeometry §4.5 | yes (added here) | yes | see C03 |
| 6.1 | RiemannianGeometry §1.4 | yes (added here) | yes | holonomy group, conjugation, scaling, holonomy principle |
| 6.1 | SmoothBundlesConnections §§B3.3 and B5.2 | yes | yes | Levi-Civita on frames; based holonomy |
| 6.2 | ComplexKahlerGeometry §5.3; GeometricTopology §3.1; SpinGeometry §4.5; RiemannianGeometry §1.4 | yes | yes | as above; Diff(M) a topological group for compact M |
| 7.1 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.2 | yes | yes | as above |
| 7.1 | K3Surfaces §2.1 | yes | yes | hyperkähler K3 triples |
| 7.1 | DifferentialGeometry Layer 1 | yes | yes | exterior derivative |
| 7.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes | yes | normalised matrix |
| 8.1 | ComplexComparisonPartII §§C-1.1 and C5.4 | yes | yes | analytification; Chern normalisation |
| 8.1 | ComplexKahlerGeometry §4.1 | yes | yes | holomorphic bundles |
| 8.1 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods |
| 8.1 | K3Surfaces §2.1 | yes | yes | K3 surfaces |
| 8.2 | K3Surfaces §2.1 | yes | yes | cup lattice and markings |
| 8.2 | Completed/IntegralLattices Layer 1 | yes | yes | lattices with forms |
| 8.2 | IntegralLattices Layers 0 and 5 | yes | yes | carrier; primitive embeddings |
| 8.3 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.3 | yes | yes | SO(3) rotation of the triple |
| 8.4 | GeometricTopology §1.3 | yes | yes | gluing along the boundary |
| 8.4 | K3Surfaces §5.2 | yes | yes | sphere aI + bJ + cK |
| 9.1 | ComplexKahlerGeometry §§2.5, 5.5 and 6.1 | yes | yes | holomorphic forms; integration; Kähler |
| 9.1 | CharacteristicClasses §3.2 | yes | yes | Chern classes |
| 9.1 | AlgebraicTopology §§6.1 and 6.2 | yes | yes | universal coefficient sequence (item of §6.1); cup products |
| 9.1 | K3Surfaces §§1.1 and 2.1 | yes | yes | Kähler classes; simple connectivity |
| 9.2 | ComplexKahlerGeometry §5.5; AlgebraicTopology §§6.1 and 6.2; K3Surfaces §2.1 | yes | yes | as above |
| 9.3 | ComplexKahlerGeometry §1.5 | yes (added here) | yes | families, deformation equivalence, diffeomorphic fibres |
| 9.3 | ComplexKahlerGeometry §§6.3 and 7.3 | yes | yes | `b_k = Σh^(p,k−p)`; projective submanifolds compact Kähler |
| 9.3 | SchemeAndStackFoundations §4.14 | yes | yes | Hilbert schemes |
| 9.3 | ComplexComparisonPartII §C-1.1 | yes | yes | analytification |
| 9.3 | K3Surfaces §§1.1, 2.1 and 3.1 | yes | yes | analytic K3; local families |
| 9.5 | IndexTheory §7.3 | yes | yes | Hirzebruch–Riemann–Roch on compact complex n-folds |
| 9.5 | CharacteristicClasses §§3.2 and 6.1 | yes | yes | Chern classes; Todd sequence |
| 9.6 | EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2 and F.6 | yes | yes | proper and smooth base change, separably closed invariance, cospecialisation, adic realisation, purity trace |
| 9.6 | ComplexComparisonPartII §§C6.6 and C-1.1 | yes | yes | integral Artin comparison with cups and traces |
| 9.7 | ComplexComparisonPartII §C-1.6 | yes (added here) | yes | see C01 |
| 9.7 | ComplexTori §1.1 | yes | yes | translation quotients |
| RiemannianGeometry 1.4 (addition) | SmoothBundlesConnections B3.3, B5.0 and B5.2 | yes | yes | B5.0: smooth dependence for smooth families; its own §§1.2, 1.3 state the transport characterisation and scaling |
| ComplexKahlerGeometry 1.5 (addition) | SmoothBundlesConnections B1.5 | yes | yes | Ehresmann for proper surjective submersions, connected base |
| ComplexComparisonPartII C-1.6 (addition) | ComplexKahlerGeometry K3 (§3.4) | yes | yes | convergent germ rings factorial |

Overlap check: read HyperkahlerAndQuaternionKahlerGeometryDictionary (pull request #6774), CalibratedGeometry, K3Surfaces, PositiveScalarCurvature, SymplecticContactAndFloerTopologyDictionary (pull request #8127); shared objects and owners: definite triples, hyperkähler triples and rotations, Eguchi–Hanson → HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2, 1.2, 1.3, 2.2, cited here, and its scope leaves compact IHS manifolds and higher-dimensional AC Calabi–Yau metrics out (its line 1362); normalised holomorphic volume forms and the Kähler calibration → CalibratedGeometry §§4.3, 5.3, cited; hyperkähler K3 structures and the K3 lattice → K3Surfaces §2.1 and Tau Ceti, cited; nothing shared with the other two. A search of all open roadmaps and main for G₂-structures, hypersymplectic structures, the BBF form, IHS manifolds, twisted connected sums, Calabi–Yau cones, the Riemannian holonomy group, deformation equivalence of complex manifolds, normal complex spaces and spin diffeomorphisms found no second owner.

Downstream use: Linear G₂ (Summary 1), 6 clauses: ℝ⁷ → Mathlib `Fin 7 → ℝ`; 3-forms → Mathlib `ContinuousAlternatingMap`; φ₀, pullback → §1.1 `standardThreeForm`, `pullbackThreeForm`; ι, ∧ → Mathlib `curryLeft`, Tau Ceti `ContinuousAlternatingMap.wedge`; G₂ ⊂ SO(7), compact → §1.2 `g2`, Mathlib `Matrix.specialOrthogonalGroup`; dimension, open orbit → §1.2 `g2LieAlgebra`. Stated in Lean.

Downstream use: hypersymplectic headline (Summary 2), 6 clauses: closed forms on an oriented 4-manifold → Tau Ceti `TauCeti.SmoothForm.IsClosed`; definite → HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2; positive → §1.4; G₂-structure with g_φ → §5.1; coclosed → §5.1 with Tau Ceti `TauCeti.SmoothForm.hodgeStar`; torsion-free → §7.2. Not statable: the pins have no definite triple and no g_φ, as the docstring says (grep of both libraries: none).

Downstream use: matching condition (Summary 3), 5 clauses: ACyl Calabi–Yau threefold → §4.2; hyperkähler K3 → §4.2 with K3Surfaces §2.1; circles and F → §8.4; product G₂-structure → §5.2; ϑ-rotation → §8.3. Not statable: no hyperkähler K3 at the pins.

Downstream use: Riemann–Roch (Summary 4), 6 clauses: IHS → §9.1; c₁(L) → CharacteristicClasses §3.2; χ(X, L) → IndexTheory §7.3; q_X → §9.2; td_k → CharacteristicClasses §6.1; ∫ and c_X → ComplexKahlerGeometry §5.5, §9.4. Not statable: no Todd class at the pins (grep: none).

Source independence: 34 passages compared with 15 sources (CHNP15, CH24, CH13, HHN15, LZ26, FY17, Liu24, CGN25, Nor23, Huy99, DHMV24, Cha16, Mat99, Mat01, Mat00), none shared beyond forced formulas and lists of hypotheses (longest shared run about 8 words, CGN25 line 453); largest share CHNP15, 38 of 157 locators; contents compared with CHNP15: its Section 2 is spread over Layers 1, 5 and 6 and its Section 3 over Layers 4 and 8, Layers 2, 3, 7 and 9 have no counterpart: independent.

Research link: Layers 5, 6 and 8 are the notions in which Crowley–Goette–Nordström (2025) state the ν̄-invariant and G₂ moduli; Layers 2–3 those of Conlon–Hein (2024); Layer 7 those of Liu (2024); Layer 9 those of Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016). Rests on the README's Downstream consumers and on CGN25 §§1.1, 2.1–2.3, CH24 §1.2, DHMV24 §2, read.

Scope: mainstream mathematics — differential and complex geometry; headline targets in CHNP15 (Duke Math. J. 164, 2015), FY17 (Duke Math. J. 167, 2018), CGN25 (Invent. Math. 239, 2025), Huy99 (Invent. Math. 135, 1999), DHMV24 (J. Amer. Math. Soc. 37, 2024); venues from the filed DOIs and the sources' own headers, publisher pages not opened; no cited author is the pull request's author.

- Previous review: no findings to repair; its three small corrections are unchanged at this head (the folder has no change since) and stand as C01–C03.
- Source locators checked against the text: about 95, covering the fifteen sampled sections and the Conventions: CHNP15 lines 452–535, 560–579, 697–748, 822–968; CH24 74–130, 205–212; CH13 101–153, 594–666; HHN15 63–93; LZ26 187–192; FY17 23–90, 198–251; Liu24 260–269, 1404–1411; CGN25 18–32, 137–142, 353–466; Nor23 309–372; Huy99 123–129, 262–276, 346–357, 511–533; DHMV24 149–157, 212–257, 287–293; Cha16 128, 189–207; Mat99 19–55; Mat01 12–17; Mat00 14–29. The README flags no locator as unverified.
- Library declarations opened at the pins: Tau Ceti `TauCeti.CayleyDickson.associativeForm` (Algebra/CayleyDickson/Imaginary.lean), `TauCeti.IntegralLattice.k3Lattice`, `IsPrimitiveEmbedding`, `TauCeti.ComplexAnalyticSpace.ofManifold`, `Diffeotopy`, `kahlerTwoForm`, `iteratedCovariantDerivative`, `exists_diffeomorph_normalBundle_subset`, `Orientation.formHodgeStar`; grep found no G₂ group, Riemannian holonomy group, hypersymplectic or definite triple, hyperkähler structure, BBF form or Todd class in either library.
- Cross-roadmap citations resolved: 60 rows above (every *Needs:* citation of the 31 sections and of the four additions), on main and at the open heads of HyperkahlerAndQuaternionKahlerGeometryDictionary, LengthSpacesAndPointedLimitsDictionary and MinimalModelProgramDictionary.
- Automatic checks, run again: dependency check "depcheck: 136 roadmaps, 674 edges, 0 problem(s)"; section check "sections: 0 finding(s)", the three open suppliers read at their heads; no change outside the folder other than the four supplier additions; all five planned supplier statements are written (four additions and §1.4 here), no gap wording.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. The elaborated types of the six theorems carry every binder explicitly and match §§1.1–1.2. One-tactic probe on a copy of the file (`simp`; `rfl`; `first | infer_instance | decide | aesop`): all six fail each time. The one proved `example` (−Id ∉ G₂) tests the kept definition. No `set_option`, no sorried data.
- Filed text: 22 sections compared; departures: none. Definite triple, hyperkähler manifold and hyperkähler rotation are cited to HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2, 1.1–1.3 (the name the filed "HyperkahlerAndQuaternionKahlerGeometry" has now). Corrected rows, each traced to its finding in the earlier reports: §4.2 (compactness clause), §6.1 ("for some spin structure"), §7.2 (positivity), §8.4 (circle lengths and 2T + 2 − t), §9.3 (projective S). The filed text (board issue 41467) opens its "Why it matters" with no end goal; the results named in C02 come from the README's own Downstream consumers.
- `metadata.toml`: `topic = "math.DG"`, `core = true`: right for geometry.

## Not verifiable

- CdlO90 (Nuclear Phys. B 342) is recorded as uncertified; its text was not read. It is cited through CH13, Example 4.4, which was.
- Journal venues were taken from the filed DOIs and the arXiv texts; publisher pages were not opened.
- The MSYZ25 locators of §9.3 and the Kov03 locator of §8.4 lie outside the sample and were checked only for existence of the cited items.

## Source issues

- **Error** in FY17 at Lemma 2.2, p. 5: the source says the 3-form (2) is a G₂-structure whenever the triple spans a maximal definite subspace; it should also require ω = Aθ with det A > 0 for an oriented θ, since (ω_I, ω_J, −ω_K) gives signature (3, 4); affects a stated result.
- **Misprint** in CHNP15 at eq. (3.10), p. 21: the source's gluing map sends t to T + 1 − t on the region t ∈ (T, T + 1), whose image is (0, 1); it should be 2T + 2 − t on a collar of t = T + 1 (so CGN25, before eq. (15)); affects nothing.

## For the human reviewers

- none
