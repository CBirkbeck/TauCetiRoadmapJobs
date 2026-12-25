<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45177#issuecomment-8068348810 -->
Red team round 1 pass b (claude) of 3afa4df

Verdict: needs_changes

**Source independence:** 24 passages compared with 9 sources (CHNP15, CGN25, CH24, CH13, Huy99, DHMV24, FY17, HHN15, Cha16), none shared beyond formulas and hypothesis lists of under a dozen words; largest share CHNP15, 47 of 190 locators; contents compared with CHNP15 (its Sections 2 to 8): independent, no run of layers maps onto a run of its sections.

**Research link:** Layers 5, 6 and 8 are the vocabulary of Crowley–Goette–Nordström (2025) and Corti–Haskins–Nordström–Pacini (2015) on twisted connected sums; Layers 2 and 3 that of Conlon–Hein (2013, 2024); Layer 7 that of Fine–Yao (2018) and Liu (2024); Layer 9 that of Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016). Rests on the sources read and the README's consumer list.

**Scope:** mainstream mathematics — headline notions are stated in Duke Math. J. 164 (2015), 173 (2024) and 167 (2018), Invent. Math. 135 (1999) and 239 (2025), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 184 (2016); venues read from the publisher DOIs of the filed text and the arXiv texts, publisher pages not opened.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The definition of a hyperkähler K3 surface in §4.2 admits triples of the wrong orientation, for which the Calabi–Yau cylinder is not Calabi–Yau and the product 3-form of §8.4 is not a G₂-structure

   An implementer who formalises §4.2 as written gets a first target that is false, and §§8.3–8.4 and
   the third statement of the Summary inherit the missing hypothesis. In §4.2 (line 598) a hyperkähler
   K3 surface is "a K3 surface with closed forms satisfying `ω_I² = ω_J² = ω_K²` nowhere zero and
   `ω_I ∧ ω_J = ω_J ∧ ω_K = ω_K ∧ ω_I = 0`". These relations do not see the sign of a form. Take a
   hyperkähler K3 surface in the intended sense, with `σ = ω_J + iω_K` of type (2, 0) for I, and
   replace the triple by `(ω_I, ω_J, −ω_K)`: the three relations still hold, the metric and I (given by
   `ω_I = g(I·, ·)`) are unchanged, and `ω_J − iω_K = σ̄` is of type (0, 2). Then
   `Ω_∞ = (du − i dt) ∧ (ω_J − iω_K)` has type (1, 2) for the complex structure of the cylinder, so it
   is not a holomorphic volume form and the first bullet of §4.2 ("the cylinder is a Calabi–Yau
   threefold", line 612) fails. On the seven-dimensional end,
   `φ = dθ ∧ dt ∧ du + dθ ∧ ω_I + du ∧ ω_J − dt ∧ ω_K` is, in the coordinates of the Conventions, the
   form with the mixed terms of the wrong sign whose `B` has signature (3, 4): this is the roadmap's
   own computation in the third Check of §1.4 (`B(∂_(x⁰), ∂_(x⁰)) = −dt¹²³ ∧ dx⁰¹²³`, which I
   recomputed term by term: the three contributions are −2, −2, −2). So the "exactly when" of the
   first Check of §8.4 and of the Summary's third statement compares two forms that are not
   G₂-forms. The README knows the distinction elsewhere (Conventions, line 112, on unoriented
   triples; §7.1, "oriented or not"; §1.4), and the Needs line of §4.2 already cites
   HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2, whose triples are oriented, but the text of
   §4.2 never uses it. The wording follows CGN25, Section 2.1 (CGN25 lines 355–360), which states the
   same three relations and then asserts that `ω_J + iω_K` is holomorphic for I; that does not follow
   from them (see Source issues). K3Surfaces §2.1 does normalise `σ = ω_J + iω_K`, but the sentence in
   §4.2 gives the three relations as the definition.

   Smallest change: in the definition of §4.2 add the clause "and `ω_J + iω_K` is of type (2, 0) for
   the complex structure I with `ω_I = g_Σ(I·, ·)`, that is, the triple is an oriented hyperkähler
   triple in the sense of HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 for the orientation of
   `ω_I²`", and add the negative control as a Check: `(ω_I, ω_J, −ω_K)` satisfies the three wedge
   relations, its `Ω_∞` has type (1, 2), and its 3-form on the seven-dimensional end has signature
   (3, 4) by the third Check of §1.4. With the clause the instance above is excluded (`σ̄` is of type
   (0, 2)), the phase rotation of the fourth bullet still preserves the condition, and `A_ϑ` of §8.3,
   of determinant 1, carries oriented triples to oriented triples.

**Summary.** One finding (P2), three small corrections, two format notes. The finding is a missing
orientation hypothesis in the definition of a hyperkähler K3 surface in §4.2, which makes the first
target of §4.2 and the matching statement of §8.4 false on an explicit triple. Everything else
recomputed (the table below) came out as stated.

Source independence: 24 passages compared with 9 sources (CHNP15, CGN25, CH24, CH13, Huy99, DHMV24, FY17, HHN15, Cha16), none shared beyond formulas and hypothesis lists of under a dozen words; largest share CHNP15, 47 of 190 locators; contents compared with CHNP15 (its Sections 2 to 8): independent, no run of layers maps onto a run of its sections.

Research link: Layers 5, 6 and 8 are the vocabulary of Crowley–Goette–Nordström (2025) and Corti–Haskins–Nordström–Pacini (2015) on twisted connected sums; Layers 2 and 3 that of Conlon–Hein (2013, 2024); Layer 7 that of Fine–Yao (2018) and Liu (2024); Layer 9 that of Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016). Rests on the sources read and the README's consumer list.

Scope: mainstream mathematics — headline notions are stated in Duke Math. J. 164 (2015), 173 (2024) and 167 (2018), Invent. Math. 135 (1999) and 239 (2025), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 184 (2016); venues read from the publisher DOIs of the filed text and the arXiv texts, publisher pages not opened.

## C01 — The rate of the Eguchi–Hanson metric is not in the example of CH13 that the first Check of §3.2 cites

The Check (line 480) gives "(CH13, Example 4.1)" for the statement that the potential differs
from `r²` by terms in `r⁻²` and that the rate is 4. Example 4.1 (CH13 lines 594–606) identifies
Calabi's metric on the canonical bundle of ℂP¹ with Eguchi–Hanson and its cone with ℂ²/ℤ₂, and
says nothing about the potential or the rate; the rate `−2n` of Calabi's metric on `K_D` is the
first sentence of Example 4.5 (CH13 line 664), which gives 4 for n = 2. Cite "CH13, Examples 4.1
and 4.5", and mark the expansion of the potential as the roadmap's own computation (it is correct:
`√(r⁴ + a⁴) + a² log(r² / (√(r⁴ + a⁴) + a²)) = r² + O(r⁻²)`).

## C02 — In §9.2 the values `f(σ) = 0` and `f(σ + σ̄) = 1` are taken on a form defined only on real classes

§9.2 (line 1154) defines f for `α ∈ H²(X; ℝ)`, and the targets two lines below evaluate it at σ,
which is not real. The meaning is the ℂ-quadratic extension, for which
`f(λσ + β + μσ̄) = (n/2) ∫ (σσ̄)^(n−1) β² + λμ` (my computation: the first term gives `nλμ`, the
second `(1 − n)λμ`). Say "for the complex quadratic extension of f" before `f(σ) = 0`.

## C03 — Cha16, Theorem 2.4 (ii) is about moduli spaces of sheaves over ℂ, not about `S^[n]` for every n

The cited fact of §9.3 (line 1210) gives "Cha16, Theorem 2.4 (ii)" for `S^[n]` being irreducible
holomorphic symplectic. That item (Cha16 lines 202–203) is about `M_H(v)` for a Mukai vector with
condition (C), which asks `v² > 0`; the Hilbert scheme is the case `v = (1, 0, 1 − n)` with
`v² = 2n − 2`, so n = 1 is not covered. The statement is true and Huy99, 2.2, cited in the same
paragraph, gives it for all n: cite Huy99, 2.2 here, or say "for n ≥ 2" beside Cha16.

## N01 — Five Needs lines name an added supplier section by its layer and in words, where the text and the supplier contracts give its id

§§5.3, 6.1, 6.2, 9.3 and 9.7 write "SpinGeometry Layer 4 (its section on spin diffeomorphisms)",
"RiemannianGeometry Layer 1 (…)", "ComplexKahlerGeometry Layer 1 (…)" and "ComplexComparisonPartII
Layer C-1 (…)", while the prose and `## Exact supplier contracts` cite §4.5, §1.4, §1.5 and
§C-1.6. Once the units are in their suppliers, the Needs lines should carry the ids.

## N02 — The id C-1.6 of ComplexComparisonPartII is added by this package and by the open pull request of SeveralComplexVariablesDictionary

That pull request adds `### C-1.6 Holomorphic vector fields and holomorphic submersions of complex
spaces`, another statement (so there is no duplication of content): the second to merge renumbers
its addition and its citations.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | CalibratedGeometry §5.3 | yes | yes | `IsNormalizedHolomorphicVolumeForm`, modulus 1 on unitary frames |
| 1.4 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (open head) | yes | `ω_a ∧ ω_b = 2Q_ab μ`, metric with volume `det(Q)^(1/3) μ`, oriented triples |
| 2.1 | CalibratedGeometry §§4.3 and 5.3 | yes | yes | Kähler metrics; a normalised form is parallel |
| 2.1 | ComplexKahlerGeometry §6.1 | yes | yes | Kähler iff `∇J = 0` |
| 2.1 | RiemannianGeometry §1.1 | yes | yes | first Bianchi identity |
| 2.2 | RiemannianGeometry §1.3 | yes | yes | curvature of warped products |
| 2.2 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes (open head) | yes | Euclidean cone with `cos(min(π, d))` distance |
| 2.2 | ComplexKahlerGeometry §6.1 | yes | yes | |
| 2.3 | CalibratedGeometry §5.3 | yes | yes | |
| 3.1 | PositiveMass §0.1 | yes | yes | decay for `|α| ≤ 2`, finite-ended structure |
| 3.1 | HopfRinow Layer 3 | yes (completed) | yes | one unit, no section ids |
| 3.2 | ComplexKahlerGeometry §6.1; PositiveMass §0.1; HopfRinow Layer 3 | yes | yes | |
| 3.3 | CalibratedGeometry §5.3 | yes | yes | |
| 3.4 | MinimalModelProgramDictionary §6.2 | yes (open head) | yes | `x = as, y = bt, z = at, w = bs`, as the third Check uses |
| 3.4 | CalibratedGeometry §4.3 | yes | yes | complex submanifolds calibrated |
| 3.4 | ComplexComparisonPartII §C-1.1 | yes | yes | scheme analytification |
| 4.2 | K3Surfaces §2.1 | yes | yes | `σ = ω_J + iω_K` normalised there (see R01) |
| 4.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 | yes (open head) | yes | oriented triples; not used by the text of 4.2 as it stands (R01) |
| 4.2 | CalibratedGeometry §5.3 | yes | yes | |
| 5.1 | SmoothBundlesConnections §B2.5 | yes | yes | frame bundles, reductions to closed subgroups |
| 5.1 | DifferentialGeometry §§0.3 and 0.4 | yes | yes | bold-label units 0.3, 0.4 |
| 5.2 | DifferentialGeometry §§0.4 and 1.1 | yes | yes | |
| 5.3 | ComplexKahlerGeometry §5.3 | yes | yes | Fréchet topology on sections, any second-countable base |
| 5.3 | GeometricTopology §3.1 | yes | yes | `Diff(M)`; topological group for compact M only, and 5.3 uses the group only |
| 5.3 | SpinGeometry Layer 4 (addition §4.5) | unit in the package | yes | reviewed below |
| 6.1 | RiemannianGeometry Layer 1 (addition §1.4) | unit in the package | yes | reviewed below |
| 6.1 | SmoothBundlesConnections §§B3.3 and B5.2 | yes | yes | induced connections; based holonomy |
| 6.2 | ComplexKahlerGeometry §5.3; GeometricTopology §3.1 | yes | yes | M closed here |
| 6.2 | SpinGeometry Layer 4; RiemannianGeometry Layer 1 (additions) | units in the package | yes | |
| 7.1 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.2 | yes (open head) | yes | |
| 7.1 | K3Surfaces §2.1 | yes | yes | |
| 7.1 | DifferentialGeometry Layer 1 | yes | yes | d, naturality, `d² = 0`, Leibniz |
| 7.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (open head) | yes | |
| 8.1 | ComplexComparisonPartII §§C-1.1 and C5.4 | yes | C-1.1 yes; C5.4 heading and K3Surfaces §1.1's use of it read, body not | |
| 8.1 | ComplexKahlerGeometry §4.1 | yes | heading read | holomorphic bundles |
| 8.1 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods, the named Tau Ceti theorem |
| 8.1 | K3Surfaces §2.1 | yes | yes | |
| 8.2 | K3Surfaces §2.1 | yes | yes | marking, lattice of signature (3, 19) |
| 8.2 | Completed/IntegralLattices Layer 1 | yes | yes | evenness, signature |
| 8.2 | IntegralLattices Layers 0 and 5 | yes | yes | carrier; primitive embeddings |
| 8.3 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.3 | yes (open head) | yes | rotation by `A ∈ SO(3)` |
| 8.4 | GeometricTopology §1.3 | yes | yes | gluing along the boundary with collars |
| 8.4 | K3Surfaces §5.2 | yes | exists; nothing in 8.4 uses it | carried from the filed Needs line |
| 9.1 | ComplexKahlerGeometry §§2.5 and 6.1 | yes | yes | |
| 9.1 | AlgebraicTopology §§6.1 and 6.2 | yes | yes | universal coefficients; cup products |
| 9.2 | ComplexKahlerGeometry §5.5; AlgebraicTopology §§6.1 and 6.2; K3Surfaces §2.1 | yes | yes | |
| 9.3 | ComplexKahlerGeometry Layer 1 (addition §1.5) | unit in the package | yes | reviewed below |
| 9.3 | ComplexKahlerGeometry §§6.3 and 7.3 | yes | yes | `b_k = Σ h^(p,k−p)`; closed submanifolds of projective space are compact Kähler |
| 9.3 | SchemeAndStackFoundations §4.14 | yes | yes | Hilbert schemes |
| 9.3 | ComplexComparisonPartII §C-1.1 | yes | yes | |
| 9.3 | K3Surfaces §§1.1, 2.1 and 3.1 | yes | 1.1 and 2.1 yes; 3.1 exists, not used by the text | carried from the filed Needs line |
| 9.5 | IndexTheory §7.3 | yes | yes | compact complex n-folds, no Kähler condition |
| 9.5 | CharacteristicClasses §§3.2 and 6.1 | yes | yes | Chern classes; Todd sequence |
| 9.6 | EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2 and F.6 | yes | F.2.2, F.2.3, F.6 read: yes; F.2.1, F.4.2 headings | cospecialisation, separably closed extension, trace |
| 9.6 | ComplexComparisonPartII §C6.6; ComplexComparisonPartII §C-1.1 | yes | yes | integral Artin comparison |
| 9.7 | ComplexComparisonPartII Layer C-1 (addition §C-1.6) | unit in the package | yes | reviewed below |
| 9.7 | ComplexTori §1.1 | yes | yes | translation quotients |
| RiemannianGeometry 1.4 (addition) | SmoothBundlesConnections B3.3 and B5.2; its own §§1.2 and 1.3 | yes | yes | §1.2 states the parallel-transport characterisation, §1.3 the constant-scaling law and local isometries |
| SpinGeometry 4.5 (addition) | its own G4.2 and G4.4 | yes | headings read | |
| ComplexKahlerGeometry 1.5 (addition) | its own 1.2; SmoothBundlesConnections B1.5 | yes | yes | regular holomorphic zero sets; Ehresmann |
| ComplexComparisonPartII C-1.6 (addition) | its own §C-1.1; ComplexKahlerGeometry K3 (§3.4) | yes | yes | stalk comparison; factorial germ rings |

## The adversarial pass

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| Conventions, `B_(φ₀)(e₁, e₁)` | `ι_(e₁) φ₀ = e²³ + e⁴⁵ + e⁶⁷` | square `2(e²³⁴⁵ + e²³⁶⁷ + e⁴⁵⁶⁷)`; wedge with φ₀: 2 + 2 + 2 = 6 | true |
| Conventions, normalisation constants | n = 1, 2, 3 | `(−1)^(n(n−1)/2) iⁿ` against `i^(n²)`: i = i; (−1)(−1) = 1 = i⁴; (−1)(−i) = i = i⁹; `(n!/2ⁿ)^(1/2)` = 2^(−1/2), 2^(−1/2), (3/4)^(1/2) | true |
| Conventions, cones | ℂ | `ι_(r∂_r) ω₀ = −½ d(r²)∘J₀`; `(i/2)∂∂̄|z|² = dx ∧ dy`; with `d^c = i(∂̄ − ∂)`, `dd^c = 2i∂∂̄`, so `¼ dd^c r²` | true |
| Conventions, `φ_ω` witness | standard triple | pullback of `e¹²³ + e¹ω_I + e²ω_J − e³ω_K` by `(−t¹, −t², t³)` is `dt¹²³ − Σ dtᵃ ∧ ω_a`, determinant 1 | true |
| Conventions, cylinder witness | `(e¹, e², e³) = (dθ, du, −dt)` | `e¹²³ = dθ ∧ dt ∧ du`; `−e³ ∧ ω_K = dt ∧ ω_K` | true |
| 1.1 uniqueness, and `wedge_curryLeft_pullbackThreeForm_eq_iff` | h = 1; h = 2 Id; pairs `(λ Id, λ⁻¹)`; c = 0; G not positive | identity gives `cG = det(h) hᵀh`; with `c² = det G`, `a = det h / c` has `a⁹ = 1`, so a = 1; c = 0 fails both sides; `λ⁹ = 1` only for λ = 1; `(2⁷)² = 4⁷` | true as typed, positivity of G not needed |
| 1.1 scaling | c = 8, c = −1 | `8^(2/3) = 4`, `8^(7/3) = 2⁷`; `B_(−φ) = −B_φ` | true |
| 1.1 Check, `e¹²³` | | `ι_u e¹²³` in forms of three covectors, square 0 | true |
| 1.2 `g2_le_specialOrthogonalGroup`, `isCompact_g2`, `g2LieAlgebra_le_skew`, `finrank_g2LieAlgebra`, open orbit | −Id; the torus `(α₁, α₂, α₃)`; a scalar | `(−Id)*φ₀ = −φ₀`; `α = (π, 0, 0)` sends `e²⁴⁶` to `−e²⁴⁶`; a scalar c acts on B by 9c; 21 − 7 = 14; 49 − 14 = 35 | true |
| 1.3 | `Ω₀`, `iΩ₀` | `Re Ω₀ = dx²⁴⁶ − dx²⁵⁷ − dx³⁴⁷ − dx³⁵⁶`; `ω₀²/2 − dx¹ ∧ Im Ω₀ = ψ₀` term by term; `e^(−iπ/6)` multiplies `Ω₀` by −i | true |
| 1.4 | θ standard; `(ω_I, ω_J, −ω_K)`; `ω = 2θ`; general `ω = Aθ` | the ε-sum for θ at ∂₀ is `6 dx⁰¹²³`, so `β_θ(∂₀, ∂₀) = dx⁰¹²³`; each of its three terms changes sign for the second triple, giving `−dx⁰¹²³`; `Q = AAᵀ / det(A)^(2/3)`, `μ_ω = det(A)^(2/3) μ_θ`, metric `Q_ab dtᵃ dtᵇ ⊕ g_ω`; for 2θ: Q = Id, `μ = 4 dx⁰¹²³`; B on `∂_(x⁰)` for the non-positive triple: −2 − 2 − 2 = −6 | true |
| 2.1 | flat ℂⁿ; `e^(z₁) dz₁ ∧ dz₂`; scaling | `|Ω|` scales by `c^(−n)` under `g ↦ c² g` | true |
| 2.2 | ℝᵐ; sphere of radius 2 in dimension 3; circle of length 2πβ; m = 2 | `Ric = (m − 2) g`; `¼ g ≠ g`; flat for all β | true |
| 2.3 | ℂⁿ; `ℂ⁴/±`; `ℂ³/±`; conifold | `det(−Id₄) = 1`, `det(−Id₃) = −1`; degree `(4 − 2)/(2/3) = 3` | true |
| 3.1 one end; Checks | two-ended `ℝ × L`; `h = |x|^(−λ−2) sin |x|` | `Φ*g ≤ (1 + C₀R^(−λ)) g₀`; `∂^α h = O(|x|^(−λ−2))`, fails `O(|x|^(−λ′−j))` for `j > λ − λ′ + 2` | true |
| 3.2, 3.3 | Eguchi–Hanson; `e^(iθ)Ω` against fixed `Ω₀`; a cone | potential `r² + O(r⁻²)`, rate 4; `|(e^(iθ) − 1)Ω₀|` constant; cone incomplete | true (locator: C01) |
| 3.4 | change of variables; `δ_λ` | `xy − zw = Σ z_i²`; Frobenius norm `2Σ|z_i|²` invariant; `λ^(−4/3) δ_λ* g₀ = g₀`, area `λ^(−4/3) a` | true |
| 4.1 | `1 + e^(−t)`; `1 + t⁻¹`; `ℝ × X` | `f″ ≈ t⁻³`; rate `δ/c` under `c² g` | true |
| 4.2 | model; full cylinder; `(ω_I, ω_J, −ω_K)` | `ω_∞³ = 6 dt du vol`; `Ω ∧ Ω̄ = −8i dt du vol`; for the third triple `Ω_∞` of type (1, 2) | first bullet false on the third instance: R01 |
| 5.1–5.3 | `x₁φ₀`; `φ₀, −φ₀` on ℝ⁷; `((1 − s) + sc)φ` | orientation flips across `x₁ = 0`; `vol` continuous and nonzero along paths | true |
| 6.1, 6.2 | T⁷; `S¹ × V`; non-trivial spin structure on T⁷ | holonomy 1; stabiliser of a unit vector SU(3); `O(7) = SO(7) × {±1}` so the conjugacy clause does not depend on orientation | true |
| 7.1, 7.2 | standard; `(ω_I, ω_J, f dx⁰³ + dx¹²)`, `f = 1 + ½ sin x⁰` | wedges: `q = diag(1, 1, f)`, off-diagonal 0; `Q⁻¹ω` first entry `f^(1/3) ω_I`, differential `(1/6) f^(−2/3) cos x⁰ dx⁰²³`; `∗φ_θ = μ − dt²³ω_I − dt³¹ω_J − dt¹²ω_K` from ψ₀; general case `D^(2/3)(AAᵀ)⁻¹ = Q⁻¹` | true |
| 8.1, 8.2 | quartic pencil | `−K_Z = 4H − E`; `H|_S² = 4`, not divisible since `D² = 1` is odd; `H³(Z) = H¹(C)` | true |
| 8.3 | ϑ = π/2; identity; flat ℝ⁴ | `det A_ϑ = 1`, `A_ϑ² = Id`; swap x¹, x² and negate x³: `(ω_I, ω_J, ω_K) ↦ (ω_J, ω_I, −ω_K)`, determinant +1 | true |
| 8.4 | `F(θ, t, u, x) = (u, c − t, θ, r(x))`; `t(z) = e^(iϑ) z̄` | `du ∧ (−dt) ∧ dθ = dθ ∧ dt ∧ du`; mixed terms `du ∧ r*ω^I + dθ ∧ r*ω^J − dt ∧ r*ω^K`; extra-twisted: `e^(−iϑ) r*(ω^I₋ + iω^J₋) = ω^I₊ − iω^J₊`; collars `(T, T + 2)` exactly cylindrical since ρ = 1 for t ≥ T; agrees with CGN25 with `T = ℓ + 1` | true for oriented triples (R01) |
| 9.1 | K3; torus; `S₁ × S₂` | `σ ∧ σ̄ = 4 dx₁dy₁dx₂dy₂`; `h^(2,0) = 2` | true |
| 9.2 | `α = λσ + β + λ̄σ̄`; `e^(iθ)σ`; 2σ; K3 | `nλλ̄ + (1 − n)λλ̄`; factors `4^(n−1)`, `4^(2n−1)`; `½∫α²` would give c = 2 | true (C02) |
| 9.3 | n = 1; torus | `b₂ = 22` against 6; `v² = 2n − 2` | true (C03) |
| 9.4 | `tα + β`, `q(α) = 0` | `(2n choose n) ∫αⁿβⁿ = 2ⁿ c q(α, β)ⁿ`; `(2n)!/(n! 2ⁿ)` = 1, 3 | true |
| 9.5 | K3; K3^[2] | degrees `4i + 4(n − i) = 4n`; `t/2 + 2`; `(t + 6)(t + 4)/8`, value 3 at 0, leading `1/8 = 3/4!`; `∫l²m² = (c/3)(q(l)q(m) + 2q(l, m)²) = 2` | true |
| 9.6 | `k = 𝔽̄_p`; K3 | `|K̄| = |k|^ℵ₀ ≤ 2^ℵ₀` iff `|k| ≤ 2^ℵ₀`; degree 4n twist 2n | true |
| 9.7 | elliptic K3; `S^[n] → ℙⁿ`; `S₁ × S₂ → S₁` | `σ|_({s} × S₂) = σ₂ ≠ 0` | true |
| addition RiemannianGeometry 1.4 | flat torus; S²; ℝP²; cone of angle 2πβ | rotation through A; `O(2)` against `SO(2)`; rotation through 2πβ, dense for irrational β | true |
| addition SpinGeometry 4.5 | T² and `R(x, y) = (−y, x)` | R fixes the Lie structure and its twist by (1, 1), exchanges (1, 0) and (0, 1); agrees with Arf invariants (one odd, three even) | true |
| addition ComplexKahlerGeometry 1.5 | elliptic curves; `ℂ² ∖ 0 → ℂ` | automorphism orders 4 and 6; fibres `ℂ ∖ 0` and ℂ | true |
| addition ComplexComparisonPartII C-1.6 | node; cusp; dual numbers | `(y/x)² = x`, t not in `ℂ{t², t³}` | true |

Elaborated signatures: the eleven elaborated types the worker produced were compared with the
README statements; none lost a binder, and the generality of each equals the README's (ℝ⁷ as
`Fin 7 → ℝ`, indices 0 to 6). No Lean was run in this pass.

## Verified sound

- Declarations read: 11 and one proved `example` (the whole file). No `set_option`, no `lemma`, no
  sorry'd data; the three definitions with proofs (`g2`, `g2LieAlgebra`) have real bodies. No
  padding found: none of the six theorems follows from the library or from another in one step,
  and the `example` tests the sign of φ₀ in `g2`.
- Headline theorems: the four statements of the Summary. The first is stated (six theorems); the
  module docstring names the other three as not statable and what each lacks. I confirmed that the
  pinned Tau Ceti has no definite or hyperkähler triples and that its manifold Hodge star takes the
  metric as given.
- Targets read: all 31 sections, the Conventions, and the 4 addition units with `additions.json`.
- Locators verified: about 118, in 20 of the 22 sources (list under Not verifiable for the rest).
- Checks tested: every Check of the README and of the four units (table above); none false, none
  vacuous.
- Sibling citations checked: 61 rows above; every cited section exists at main or at the open head.
- Ownership: searched the roadmaps on main and the open heads for G₂-structures, the
  Beauville–Bogomolov–Fujiki form, the Fujiki constant, hypersymplectic structures, twisted
  connected sums, Lagrangian fibrations, asymptotically conical and cylindrical metrics, spin
  diffeomorphisms, deformation equivalence, normal complex spaces and the Riemannian holonomy
  group: no other owner. TangentialBordism and FourManifolds use spin diffeomorphisms without
  defining them; RiemannianGeometry uses holonomy in its Synge item without defining it.
- Additions: each id is the next free one of its layer on main (RiemannianGeometry 1.4, SpinGeometry
  4.5 after 4.4a, ComplexKahlerGeometry 1.5, ComplexComparisonPartII C-1.6); none carries a record
  line or a gap; `positive-definite-triples` is stated here as §1.4 with the sentence on where it
  belongs.
- Dependency check: `depcheck: 131 roadmaps, 625 edges, 0 problem(s)`.
- Section check: `sections: citations of roadmaps not on main read against the head of the open
  pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c);
  LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482
  at 392e33b)` and `sections: 0 finding(s)`.
- Policy: no pull-request numbers, process words, machine paths or gaps in the README, the Lean
  file or the units.
- Filed text: 22 sections compared; departures: none. The five rows marked corrected in the
  earlier reports (the asymptotically cylindrical definition, the parallel spinor, the
  torsion-free hypersymplectic lemma, the twisted connected sum, the K3^[n]-type) were checked
  against the mathematics and stand. R01 is not a departure: the filed text (board issue 41467,
  "Asymptotically cylindrical Calabi–Yau manifold") names "a hyperkahler K3 surface" without
  defining it.

## Not verifiable

- CdlO90: uncertified, text not held; the potential and pp. 246–268 not checked.
- KR24, and CGN25 Theorems 1, 4 and 5 (consumer list only): not opened.
- CGN25, Section 1.1 and Introduction (the spinor correspondence, the questions (i)–(iii)); Bry05,
  Section 2.1 (Schouten) and Sections 2.4–2.5 beyond their headings; CH13, the sentence after
  Lemma 1.6; HHN15, the paragraph after Remark 1.2; Nor23, Section 1.3 beyond the line on the
  negated structure: locators found, statements not compared word for word.
- The bodies of SpinGeometry G4.2 and G4.4, ComplexComparisonPartII §C5.4, ComplexKahlerGeometry
  §4.1 and EtaleCohomologyFoundations §§F.2.1 and F.4.2 were checked by heading and keyword only.
- Whether `Suggested.lean` elaborates was taken from the worker's elaborated signatures.

## Source issues

- **Gap** in CGN25 at Section 2.1, first paragraph: the source says that a triple of closed forms with equal nowhere-zero squares and vanishing mixed products makes `ω_J + iω_K` holomorphic for I; it should also ask that the triple be oriented (IJ = K), since `(ω_I, ω_J, −ω_K)` satisfies the relations; affects nothing.
- **Error** in FY17 at Lemma 2.2: the source says the 3-form on `X × T³` is a G₂-structure exactly when the triple spans a maximal definite subspace; it should ask that the triple be positive, since `(ω_I, ω_J, −ω_K)` gives signature (3, 4); affects a stated result.
- **Misprint** in CHNP15 at eq. (3.10): the source says the gluing map sends t to `T + 1 − t` on the region `T < t < T + 1`; it should send that region to itself, as `2T + 1 − t` does; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` was not compared with public formalisations of G₂ outside the pinned libraries; I know of none with these names.
- Not tested: CdlO90, the only source of the explicit potential in §3.4, is behind a paywall and cited by pages alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3afa4df26442c50e4d476b7b85d7f1ca96c054cf", "job": "RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
