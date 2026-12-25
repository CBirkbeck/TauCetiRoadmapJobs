<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45177#issuecomment-8067994504 -->
Red team round 1 pass a (claude) of 3afa4df

Verdict: needs_changes

**Source independence:** 9 passages compared with 6 sources (CHNP15, CGN25, CH24, DHMV24, Cha16, Liu24), none shared beyond formulas and lists of hypotheses; largest share CHNP15, 46 of 188 locators; contents compared with CHNP15 (its Sections 2 and 3 cover README Layers 1, 5, 6 and parts of 4 and 8 in another order and scope): independent.

**Research link:** the sections are the vocabulary of Crowley–Goette–Nordström 2025 (G₂ moduli), Conlon–Hein 2024 (AC Calabi–Yau classification), Liu 2024 (hypersymplectic compactness), Debarre–Huybrechts–Macrì–Voisin 2024 (Riemann–Roch polynomials) and Charles 2016 (Tate conjecture for K3 surfaces); README "Downstream consumers" and the cached texts.

**Scope:** mainstream mathematics — headline sources read in the cached arXiv texts: Corti–Haskins–Nordström–Pacini, Duke Math. J. 164 (2015); Crowley–Goette–Nordström, Invent. Math. 239 (2025); Debarre–Huybrechts–Macrì–Voisin, J. Amer. Math. Soc. 37 (2024); Huybrechts, Invent. Math. 135 (1999). Venues as the README and filed DOIs give them; publisher pages not opened.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The definition of a hyperkähler K3 surface in §4.2 admits the triple (ω_I, ω_J, −ω_K), for which the cylinder is not Calabi–Yau and the product 3-form is not a G₂-form

   An implementer who formalises §4.2 as written proves a false statement at its first bullet, and
   §8.4 then glues forms that are not G₂-structures. In §4.2 (README line 598) a hyperkähler K3
   surface is "a K3 surface with closed forms satisfying `ω_I² = ω_J² = ω_K²` nowhere zero" and
   vanishing mixed wedges. If `(ω_I, ω_J, ω_K)` satisfies this, so does `(ω_I, ω_J, −ω_K)`; the
   Conventions (line 113) and §7.1 themselves name this unoriented triple. For it, with the complex
   structure I of ω_I, the form `ω_J − iω_K` is the conjugate of the (2, 0)-form `ω_J + iω_K` (on flat
   ℂ², `dz₁ ∧ dz₂ = (dx⁰² − dx¹³) + i(dx⁰³ + dx¹²)`), so it has type (0, 2), and
   `Ω_∞ = (du − i dt) ∧ (ω_J − iω_K)` has type (1, 2): it is not a holomorphic volume form, and the
   bullet "the cylinder is a Calabi–Yau threefold" (line 612) fails. In seven dimensions the form of
   the Conventions becomes `dθ ∧ dt ∧ du + dθ ∧ ω_I + du ∧ ω_J − dt ∧ ω_K`; with
   `(e¹, e², e³) = (dθ, du, −dt)` this is `e¹²³ + e¹ ∧ ω_I + e² ∧ ω_J + e³ ∧ ω_K`, the form of the
   third Check of §1.4 after `t¹, t² ↦ −t¹, −t²`, whose B has signature (3, 4) by that Check (I
   recomputed `B(∂_(t¹), ∂_(t¹)) = +1` and `B(∂_(x⁰), ∂_(x⁰)) = −1`). So `φ_(T,±)` of §8.4 and the
   matching statement of the Summary fail on this instance. The sentence comes from CGN25, Section 2.1
   (CGN25 line 355–360), which asserts that `ω_J + iω_K` is holomorphic for I with no orientation
   condition; CHNP15, Definition 3.1 (CHNP15 line 822) avoids the problem by carrying the complex
   structure and `Ω_S` as data. Smallest change: in §4.2 add to the definition "and `ω_J + iω_K` is of
   type (2, 0) for the complex structure I whose Kähler form is ω_I; equivalently the triple is an
   oriented hyperkähler triple (HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2) for the
   orientation `ω_I²`". The Needs line of §4.2 already lists that section. On the instance above the
   added clause fails, as it should; `A_ϑ` of §8.3 has determinant 1, so ϑ-hyperkähler rotations keep
   the clause; K3Surfaces §2.1 normalises `σ = ω_J + iω_K` with `IJ = K`, so its triples satisfy it.
   The filed text (board issue 41467, "Asymptotically cylindrical Calabi–Yau manifold") names "a
   hyperkahler K3 surface" without defining it, so this is no departure.

2. **F02** (P2) The unit added to SpinGeometry calls the spin diffeomorphisms a central extension by `H⁰(M; ℤ/2)`, which is false when a diffeomorphism permutes components

   The second bullet of the unit "Spin diffeomorphisms" (`additions/spin-diffeomorphism.md`, line 21)
   says that "the spin diffeomorphisms form a central extension of the group of diffeomorphisms
   preserving P by `H⁰(M; ℤ/2)`"; the unit is stated for every manifold, and writes the kernel as
   `H⁰(M; ℤ/2)`, not `ℤ/2`. Take `M = S¹ ⊔ S¹` with the same spin structure on both circles and f the
   swap of the two components, which preserves orientation and P. For a lift f̃ of f and the sign
   `ε = (−1, +1)`, the conjugate `f̃ ε f̃⁻¹` is `(+1, −1) ≠ ε`: the kernel `(ℤ/2)²` is normal and not
   central. A reader of the supplier would take centrality as a target. Smallest change: "form an
   extension of the group of diffeomorphisms preserving P by `H⁰(M; ℤ/2)`, on which that group acts
   by `ε ↦ ε ∘ f⁻¹`; the extension is central when M is connected". On the instance above the
   corrected sentence gives the swap action, and for connected M the kernel `ℤ/2` is central. The
   heading of the bullet would then read "The group and its extension". Nothing in this roadmap uses
   centrality (§§5.3 and 6.2 use only the subgroup and the diffeotopy statement).

**Summary.** Two findings (both P2), three small corrections and two format notes. The README
(1675 lines), `Suggested.lean` (173 lines) and the four supplier units were read whole. Every Check
was recomputed; the two findings are a missing orientation hypothesis in the definition of a
hyperkähler K3 surface (§4.2), which makes the first target of §4.2 and the G₂-forms of §8.4 false
on an explicit triple, and a "central extension" in the unit added to SpinGeometry that is not
central on a disconnected manifold. The dependency check and the section check are clean.

## C01 — The Needs line of §9.1 omits what its statement uses for `∫_X (σσ̄)ⁿ > 0` and `c₁(X) = 0`

§9.1 (line 1131) asks to prove `c₁(X) = 0` and `∫_X (σσ̄)ⁿ > 0`, but its Needs line cites only
ComplexKahlerGeometry §§2.5 and 6.1, AlgebraicTopology §§6.1 and 6.2 and Mathlib. Integration of
complex-valued forms is ComplexKahlerGeometry §5.5, which §9.2 cites, and the first Chern class is
ComplexComparisonPartII §C5.4 (or CharacteristicClasses §3.2), which §§8.1 and 9.5 cite. Adding
both to the Needs line of §9.1 and to its Dependencies sentence creates no cycle.

## C02 — Two rows of the supplier contracts are used by no section, and one describes nodal families as a case of the families of §9.3

Under "From the other named roadmaps" (lines 1622–1625) the rows for
RepresentationTheory/SpinRepresentations Layer 4 and ComplexCurveModuli Layer 2 refer to "the
cited spinor comparisons of 5.1, 5.3 and 6.1" and "the families in 9.3", but those sections never
mention either roadmap, so a reader cannot find what is compared. ComplexCurveModuli Layer 2 is
headed "restricted analytic nodal families": its families have nodal fibres and are not the proper
holomorphic submersions of §9.3, so "the case of curves of the families in 9.3" holds only for
their smooth members. Say in §9.3 (and §5.1) in one clause what is compared, with that
restriction, or drop the two rows.

## C03 — The target "the smooth fibres of a Lagrangian fibration have dimension n" in §9.7 holds by the definition

The definition of §9.7 (line 1359) already asks that a fibre along which f is a submersion be "a
compact complex submanifold of dimension n", so the first statement after "Prove" asks an
implementer for nothing. Either define Lagrangian by "σ restricts to zero" alone and keep the
dimension as the target (it follows from `dim X − dim B = 2n − n`), or mark the sentence as a
sanity check.

## N01 — The id C-1.6 is taken by two additions to ComplexComparisonPartII

The package of SeveralComplexVariablesDictionary, and its open pull request, add a unit with the id
C-1.6 on another subject (holomorphic vector fields and submersions): the second to merge renumbers
its addition and its citations.

## N02 — K3Surfaces §5.2 in the Needs line of §8.4 and K3Surfaces §3.1 in that of §9.3 are used by no statement of those sections

Both come from the filed Needs lines; a clause saying what each is used for (the twistor sphere
behind the rotation of §8.3; families of K3 surfaces as instances of the families of §9.3) would let
a consumer follow the edge. Likewise RiemannianGeometry already carries the label R1.4 on its
§2.2, so a reader may confuse it with the new §1.4; the citation "RiemannianGeometry §1.4" with the
title, as the README writes it, avoids this.

## Adversarial pass: record

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| Conventions, φ₀ witness | `u = v = e₁` | `ι_(e₁)φ₀ = e²³+e⁴⁵+e⁶⁷`; square `2(e²³⁴⁵+e²³⁶⁷+e⁴⁵⁶⁷)`; wedge φ₀ = 6 e¹…⁷ (three terms, signs +,+,+) | holds |
| Conventions, ψ₀ and §1.3 | termwise | `ω₀²/2 = e²³⁴⁵+e²³⁶⁷+e⁴⁵⁶⁷`; `−dx¹∧Im Ω₀ = −e¹²⁴⁷−e¹²⁵⁶−e¹³⁴⁶+e¹³⁵⁷`; `Re Ω₀ = e²⁴⁶−e²⁵⁷−e³⁴⁷−e³⁵⁶` | holds |
| Conventions, volume normalisation | n = 1, 2, 3 | `(−1)^(n(n−1)/2) iⁿ`: i, 1, i = `i^(n²)`; `(n!/2ⁿ)^(1/2)`: 2^(−1/2), 2^(−1/2), (3/4)^(1/2); hyperkähler: `(1/4)(ω_J²+ω_K²) = vol` | holds |
| Conventions, cones | ℂ | `(i/2)∂∂̄ = (1/2)dd^c` for `d^c = (i/2)(∂̄−∂)`, `(1/4)dd^c` for ComplexKahlerGeometry's `d^c = i(∂̄−∂)` (its Conventions) | holds |
| Conventions, hypersymplectic and cylinder witnesses | standard triple | `φ₀ = dt¹²³ + dt¹ω_I + dt²ω_J − dt³ω_K`; pullbacks by `(−t¹,−t²,t³)` and by `(dθ, du, −dt)` reproduce both displayed forms; orientation `dθ∧dt∧du∧vol` | holds |
| §1.1 metric and orientation; Lean `wedge_curryLeft_pullbackThreeForm_eq_iff` | h arbitrary; G = λ Id, c = λ⁻¹; h = 2 Id; c = 0 | identity ⇔ `cG = det(h) hᵀh`; with `c² = det G`: `det(h)⁹ = c⁹`, so `c = det h`, `G = hᵀh`; λ⁻² = λ⁷ only at λ = 1; (4 Id, 2⁷): 2¹⁴ = 4⁷; c = 0 gives no solution | holds, both directions |
| §1.1 scaling | c > 0; −φ; 8φ₀ | `B_(cφ) = c³B`; metric `c^(2/3)`, volume `c^(7/3)`; 8φ₀: 4g₀, 2⁷ | holds |
| §1.2 group and Lie algebra | −Id; α = (π, 0, 0); scalars | `(−Id)*φ₀ = −φ₀`, fixes ψ₀; e²⁴⁶ ↦ −e²⁴⁶; scalar c acts by 3c; 49 − 35 = 14 = 21 − 7 | holds |
| §1.4 positivity | θ standard, v = ∂₀; (ω_I, ω_J, −ω_K); ω = 2θ; A diagonal | `β_θ(∂₀,∂₀) = dx⁰¹²³` (three equal terms of 1/3); det A = −1; signature (3, 4) (B = +1 on ∂_t, −1 on ∂_x); 2θ: Q = Id, μ = 4vol, g = 2g; normalised triple has `det = 1`, matrix `det(Q)^(1/3) Id` | holds |
| §2.1–2.3 | flat ℂⁿ, ℂ⁴/±, ℂ³/±, conifold, S² of radius 2, circle of length 2πβ | `det(−Id₄) = 1`, `det(−Id₃) = −1`; degree 4 − 2 = 2 in z = 3 in r; Ric = (1/4)g ≠ g; `Ric(g_L) = (m−2)g_L` at m = 2 gives 0 | holds |
| §3.1–3.3 | two-ended `ℝ × L`; `h = |x|^(−λ−2) sin|x|`; Eguchi–Hanson; phase `e^(iθ)` | ψ′ unbounded on (R, R+2); `∂^α h = O(|x|^(−λ−2))`, not `O(|x|^(−λ′−j))` for j > λ−λ′+2; potential `u − a⁴/(2u) + …`, rate 4; `|(e^(iθ)−1)Ω₀|` constant | holds |
| §3.4 | linear change of coordinates; dilation | `xy − zw = Σ z_i²`; matrix `(a, b)ᵀ(s, t)`; `λ^(−4/3)δ_λ*g`: area `λ^(−4/3)a`, cone metric preserved since `δ_λ*g₀ = λ^(4/3)g₀` | holds |
| §4.1–4.2 | `1 + t⁻¹`; full cylinder with ψ; model normalisation; **(ω_I, ω_J, −ω_K)** | `−f″/f ∼ t⁻³`; `Ψ*ω = ω_∞ + d((ψ−t)du)`, `Ψ*Ω = Ω_∞ + d(−i(ψ−t)σ)`; `ω_∞³ = 6 dt∧du∧vol`, `(i/8)Ω∧Ω̄ = dt∧du∧vol`; unoriented triple: Ω_∞ of type (1, 2) | R01 |
| §5.1–5.3 | `x₁φ₀`; λ³φ; ±φ₀ on ℝ⁷ | orientation flips across x₁ = 0; `g = λ²g_φ`; opposite orientations, related by −Id | holds |
| §6.1–6.2 | T⁷; S¹ × V; conjugation by O(7) | holonomy {1}; stabiliser of a unit vector SU(3); −Id central, so "for some u" is needed and present | holds |
| §7.1–7.2 | hyperkähler; `(ω_I, ω_J, f dx⁰³ + dx¹²)`; A diagonal of determinant 1 | Q = Id; q = diag(1, 1, f), `d(f^(1/3)ω_I) = (1/6) f^(−2/3) cos x⁰ dx⁰²³`; `∗φ_ω = vol − Σ dtᵇdtᶜ a_a⁻²ω_a`, matching `Q^(aa)` | holds |
| §8.1–8.2 | quartic pencil in ℙ³ | `−K_Z = 4H − E`, restriction to S trivial; `C ∼ 4H|_S`, N = ⟨4⟩, H primitive (H = 2D would give D² = 1, odd) | holds |
| §8.3 | ϑ = π/2; A_ϑ; flat ℝ⁴ map | `e^(iπ/2)(ω^I − iω^J) = ω^J + iω^I`; det A_ϑ = 1, A_ϑ² = Id; pullbacks (ω_J, ω_I, −ω_K) | holds |
| §8.4 | F on collars; `t(z) = e^(iϑ)z̄` | `du∧(−dt)∧dθ = dθ∧dt∧du`; pullback `du∧r*ω^I + dθ∧r*ω^J − dt∧r*ω^K`; circle lengths ζ∓ ↔ ζ±; `φ_∞ = dv∧ω^I + du∧ω^J + dt∧ω^K − dt∧dv∧du`, preserved exactly under (1.7); `i z̄ = u + iv` | holds (for oriented triples, R01) |
| §9.1–9.2 | K3; torus; S₁ × S₂; `α = λσ + β + λ̄σ̄`; 2σ | `σσ̄ = 4 dx₁dy₁dx₂dy₂`; `f = (n/2)∫β²(σσ̄)^(n−1) + n|λ|² + (1−n)|λ|²`; factors `4^(n−1)`, `4^(2n−1)`; n = 1: f = ½∫α², bilinear-primitive form ∫α² | holds |
| §9.3–9.5 | n = 1, 2; `q(α) = 0` | b₂ = 22 against 6; `(2n)!/(n!2ⁿ)` = 1, 3; coefficient of tⁿ: `C(2n,n)∫αⁿβⁿ = 2ⁿ c q(α,β)ⁿ`; `(t+6)(t+4)/8`: value 3 at 0, leading 1/8 = 3/4!; `∫l²m² = (3/3)(0 + 2) = 2` | holds |
| §9.6 | k algebraically closed of characteristic p | `|K̄| = |k|^ℵ₀ ≤ 2^ℵ₀` iff `|k| ≤ 2^ℵ₀`; a finite flat discrete valuation ring over W(k) is complete, residue field k | holds |
| §9.7 | elliptic K3; S₁ × S₂ → S₁ | fibre a curve, σ restricts to 0; fibre `{s} × S₂`, σ restricts to σ₂ ≠ 0 | holds; C03 |
| RiemannianGeometry unit | flat torus; S²; ℝP²; cone of angle 2πβ | {1}; SO(2); O(2) with Hol⁰ = SO(2); group generated by rotation 2πβ, dense for irrational β | holds |
| SpinGeometry unit | T² with R(x, y) = (−y, x); **S¹ ⊔ S¹ with the swap** | R* exchanges coordinate classes, fixes twists 0 and (1, 1); conjugate of (−1, +1) is (+1, −1) | R02 |
| ComplexKahlerGeometry unit | `ℂ × ℍ/ℤ²`; ℙ¹ against an elliptic curve; `ℂ² ∖ 0 → ℂ` | automorphism orders 4 and 6; b₁ = 0, 2; fibres ℂ* and ℂ | holds |
| ComplexComparisonPartII unit | node; cusp; `ℂ[ε]/(ε²)` | zero divisors; `(y/x)² = x`, t ∉ ℂ{t², t³}; nilpotent | holds |

## Suggested.lean: declarations

| declaration | context | README | result |
| --- | --- | --- | --- |
| `elementaryThreeForm`, `standardThreeForm`, `pullbackThreeForm` (defs, real bodies) | no section variables | §1.1, Conventions | `e¹²³(e₁,e₂,e₃) = 1`; seven terms with the signs of φ₀; `φ(h·,h·,h·)` |
| `wedge_curryLeft_pullbackThreeForm_eq_iff` | explicit binders h, φ, G, c, `c² = det G` | §1.1, "The metric and the orientation" | same statement; true both ways (table above); wedge is the determinant normalisation of `ContinuousAlternatingMap.wedge` in `TauCeti/Analysis/Normed/Module/Alternating/Wedge/Specializations.lean` |
| `g2`, `g2LieAlgebra` (defs, proved closure fields) | none | §1.2 | stabiliser; `Σ_i φ₀(…, a v_i, …) = 0` |
| `g2_le_specialOrthogonalGroup`, `isCompact_g2`, `g2LieAlgebra_le_skew`, `finrank_g2LieAlgebra`, `isOpen_range_pullbackThreeForm_standardThreeForm` | none | §1.2 | each matches; none follows in one tactic from the library (each needs the computation of `B_(φ₀)`) |
| `example : −1 ∉ g2` (proved) | none | §1.2, second Check | a proved test of the kept definition `g2`; one in the file |

Headline theorems (the four statements of the Summary): linear G₂ is stated in full; the
hypersymplectic statement, the matching condition and Riemann–Roch are named in the module
docstring as not statable, with the missing carrier of each (the metric of a G₂-structure and
definite triples; hyperkähler K3 surfaces, the pin having only algebraic K3 surfaces under
`TauCeti/AlgebraicGeometry/K3Surface`; Todd classes and `χ(X, L)`). I found no stand-in and no
statable headline missing. The elaborated types of the eleven declarations were compared with the
README statements; no binder is lost, no `set_option`, no `lemma`, no sorry'd data.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | CalibratedGeometry §5.3 | yes | yes | `|Ω(u)| = 1` on unitary frames, parallel |
| 1.4 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (open head) | yes | Q with `2Q_ab μ`, volume `det(Q)^(1/3)μ`, oriented triples |
| 2.1 | CalibratedGeometry §§4.3 and 5.3 | yes | yes | |
| 2.1 | ComplexKahlerGeometry §6.1 | yes | yes | heading and subject read |
| 2.1 | RiemannianGeometry §1.1 | yes | yes | curvature identities |
| 2.2 | RiemannianGeometry §1.3 | yes | yes | warped products, constant scaling |
| 2.2 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes (open head) | yes | `coneDist` with `min(π, d)` |
| 2.2 | ComplexKahlerGeometry §6.1 | yes | yes | |
| 2.3 | CalibratedGeometry §5.3 | yes | yes | |
| 3.1 | PositiveMass §0.1 | yes | yes | decay for `|α| ≤ 2`, any order t, `FiniteEndedAE` |
| 3.1 | HopfRinow Layer 3 | yes (Completed) | yes | |
| 3.2 | ComplexKahlerGeometry §6.1; PositiveMass §0.1; HopfRinow Layer 3 | yes | yes | |
| 3.3 | CalibratedGeometry §5.3 | yes | yes | |
| 3.4 | MinimalModelProgramDictionary §6.2 | yes (open head) | yes | `x = as, y = bt, z = at, w = bs` |
| 3.4 | CalibratedGeometry §4.3 | yes | yes | |
| 3.4 | ComplexComparisonPartII §C-1.1 | yes | yes | scheme analytification |
| 4.2 | K3Surfaces §2.1 | yes | yes | `σ = ω_J + iω_K`, `IJ = K`; see R01 |
| 4.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 | yes (open head) | yes | oriented triples |
| 4.2 | CalibratedGeometry §5.3 | yes | yes | |
| 5.1 | SmoothBundlesConnections §B2.5 | yes | yes | heading and subject read |
| 5.1 | DifferentialGeometry §§0.3 and 0.4 | yes (bold labels) | yes | |
| 5.2 | DifferentialGeometry §§0.4 and 1.1 | yes (bold labels) | yes | |
| 5.3 | ComplexKahlerGeometry §5.3 | yes | yes | Fréchet topology on sections |
| 5.3 | GeometricTopology §3.1 | yes | yes | |
| 5.3 | SpinGeometry Layer 4 (its section on spin diffeomorphisms) | the unit this package adds | yes | R02 on the unit |
| 6.1 | RiemannianGeometry Layer 1 (its section on the Riemannian holonomy group) | the unit this package adds | yes | |
| 6.1 | SmoothBundlesConnections §§B3.3 and B5.2 | yes | yes | Levi-Civita on the frame bundle; based and restricted holonomy |
| 6.2 | ComplexKahlerGeometry §5.3; GeometricTopology §3.1 | yes | yes | |
| 6.2 | SpinGeometry Layer 4; RiemannianGeometry Layer 1 (the added units) | the units this package adds | yes | |
| 7.1 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.2 | yes (open head) | yes | |
| 7.1 | K3Surfaces §2.1 | yes | yes | |
| 7.1 | DifferentialGeometry Layer 1 | yes | yes | |
| 7.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (open head) | yes | |
| 8.1 | ComplexComparisonPartII §§C-1.1 and C5.4 | yes | yes | |
| 8.1 | ComplexKahlerGeometry §4.1 | yes | yes | heading and subject read |
| 8.1 | GeometricTopology §1.5 | yes | yes | |
| 8.1 | K3Surfaces §2.1 | yes | yes | |
| 8.2 | K3Surfaces §2.1 | yes | yes | markings |
| 8.2 | Completed/IntegralLattices Layer 1 | yes | yes | |
| 8.2 | IntegralLattices Layers 0 and 5 | yes | yes | |
| 8.3 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.3 | yes (open head) | yes | rotation by A ∈ SO(3) |
| 8.4 | GeometricTopology §1.3 | yes | yes | |
| 8.4 | K3Surfaces §5.2 | yes | not used by a statement | N02 |
| 9.1 | ComplexKahlerGeometry §§2.5 and 6.1 | yes | yes | C01 for what is missing |
| 9.1 | AlgebraicTopology §§6.1 and 6.2 | yes | yes | universal coefficients in §6.1 |
| 9.2 | ComplexKahlerGeometry §5.5; AlgebraicTopology §§6.1 and 6.2; K3Surfaces §2.1 | yes | yes | |
| 9.3 | ComplexKahlerGeometry Layer 1 (its section on deformation equivalence) | the unit this package adds | yes | |
| 9.3 | ComplexKahlerGeometry §§6.3 and 7.3 | yes | yes | §7.3: closed submanifolds of projective space are compact Kähler |
| 9.3 | SchemeAndStackFoundations §4.14 | yes | yes | |
| 9.3 | ComplexComparisonPartII §C-1.1 | yes | yes | |
| 9.3 | K3Surfaces §§1.1, 2.1 and 3.1 | yes | §§1.1, 2.1 yes; §3.1 not used by a statement | N02 |
| 9.5 | IndexTheory §7.3 | yes | yes | compact complex n-folds, no Kähler condition |
| 9.5 | CharacteristicClasses §§3.2 and 6.1 | yes | yes | Todd sequence in §6.1 |
| 9.6 | EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2 and F.6 | yes | yes | cospecialisation in F.2.3; separably closed extension in F.2.2; trace in F.6; traits in its Conventions |
| 9.6 | ComplexComparisonPartII §C6.6; ComplexComparisonPartII §C-1.1 | yes | yes | |
| 9.7 | ComplexComparisonPartII Layer C-1 (its section on normal complex spaces) | the unit this package adds | yes | N01 |
| 9.7 | ComplexTori §1.1 | yes | yes | |
| 1.4 | SmoothBundlesConnections B3.3 and SmoothBundlesConnections B5.2 | yes | yes | the unit added to RiemannianGeometry; its own §§1.2, 1.3 state the transport characterisation and constant scaling |
| 1.5 | SmoothBundlesConnections B1.5 | yes | yes | the unit added to ComplexKahlerGeometry; proper surjective submersion, connected base |
| C-1.6 | ComplexKahlerGeometry K3 (§3.4) | yes | yes | the unit added to ComplexComparisonPartII; factorial germ rings; §C-1.1 already needs K3–K4, so no new direction of supply |
| 4.5 | SpinGeometry G4.2 and SpinGeometry G4.4 (its own sections) | yes | yes | the unit added to SpinGeometry |

## Checks run

- Dependency check: `depcheck: 128 roadmaps, 614 edges, 0 problem(s)`; no UPWARD, CYCLE or moved
  line for this roadmap.
- Section check: 0 findings (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). It read the
  citations of HyperkahlerAndQuaternionKahlerGeometryDictionary,
  LengthSpacesAndPointedLimitsDictionary and MinimalModelProgramDictionary against the heads of the
  open pull requests that add them.
- The two citations the citation search found nowhere, SpinGeometry §4.5 and ComplexKahlerGeometry
  §1.5, are the units this package adds; the ids are free on main (the last units of those layers
  are 4.4a and 1.4).
- Ownership: searched every roadmap on main and at the open heads for the Beauville–Bogomolov–Fujiki
  form, the Fujiki constant, G₂-structures, twisted connected sums, hypersymplectic structures,
  Lagrangian fibrations, asymptotically conical and cylindrical metrics, Kähler cones, K3^[n]-type,
  the Riemannian holonomy group, deformation equivalence of compact complex manifolds, normal
  complex spaces and spin diffeomorphisms. No other roadmap states any of them (the matches are
  uses in prose, references, and other meanings of "deformation equivalence"); ComplexComparisonPartII
  uses normal analytic spaces at its lines 2075 and 2187 without defining them.

## Verified sound

- Declarations read: 11 of 11 (10 named, 1 proved example). Targets read: 31 sections of the
  README and 4 supplier units, every line.
- Checks tested: the 93 bullets under **Checks.** in the README and the 12 of the units were all
  read, and every one that carries a computation was recomputed (the values are in the record
  above); none false, none vacuous.
- Locators: about 100 numbered items located in the cached texts of CHNP15, CGN25, Nor23, FY17,
  Liu24, CH24, CH13, LZ26, HHN15, Bry05, Huy99, DHMV24, Cha16, MSYZ25, Mat99, Mat00, Mat01, Kov03 and
  SZ24, each at the number the README gives and on the subject it is cited for. Read in full at
  their place: CHNP15 Proposition 2.4, Definitions 2.11, 2.12, 2.29, 2.32, Proposition 2.33, Theorem
  2.35, eqs. (2.2), (2.3), (2.5), (2.9c), (2.16)–(2.18), Definitions 3.1, 3.3, 3.5, 3.9, Theorem 3.4,
  Lemma 3.6, eqs. (3.7), (3.10), (3.11); CGN25 Sections 2.1–2.2, Definitions 2.2–2.3, Theorem 2.1;
  CH24 Definitions 1.3–1.4, Remark 1.5, Proposition 1.6, Theorem C; FY17 Lemmas 2.2, 2.4, 2.5;
  Liu24 Definition 2.1 and eq. (1); DHMV24 Sections 2.1–2.2 and Theorem 1.7; Cha16 Definition 2.3,
  Theorem 2.4, Proposition 1.5; HHN15 Remark 1.2. None fails.
- Sibling citations checked: the 61 rows above; pinned declarations checked: the wedge, `Diff`,
  `Diffeotopy`, `ComplexAnalyticSpace.ofManifold`, `OrthonormalFrameBundle`, the Hodge star.
- Policy: the pull request changes only the package folder (README, `Suggested.lean`, the units,
  `additions.json`, `sources.toml`, `metadata.toml`, two reports); no gap, no process words, no
  machine path, no `set_option`, no `lemma`.
- Filed text: 22 sections compared; departures: none. (One target, board issue 41467.) The six rows
  `corrected:` of the package's report (§§4.2, 6.1, 7.2, 8.4 twice, 9.3) were checked against the
  findings that caused them: each corrects a statement that is false as filed (I recomputed the
  unoriented triple for §7.2 and the circle lengths for §8.4). The two entries carried as citations
  (definite triples, hyperkähler manifolds and rotations) are stated by
  HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.1–1.3 with the filed normalisation.

Source independence: 9 passages compared with 6 sources (CHNP15, CGN25, CH24, DHMV24, Cha16,
Liu24), none shared beyond formulas and lists of hypotheses; largest share CHNP15, 46 of 188
locators; contents compared with CHNP15 (its Sections 2 and 3 cover README Layers 1, 5, 6 and parts
of 4 and 8 in another order and scope): independent.

Research link: the sections are the vocabulary of Crowley–Goette–Nordström 2025 (G₂ moduli),
Conlon–Hein 2024 (AC Calabi–Yau classification), Liu 2024 (hypersymplectic compactness),
Debarre–Huybrechts–Macrì–Voisin 2024 (Riemann–Roch polynomials) and Charles 2016 (Tate conjecture
for K3 surfaces); README "Downstream consumers" and the cached texts.

Scope: mainstream mathematics — headline sources read in the cached arXiv texts: Corti–Haskins–Nordström–Pacini, Duke Math. J. 164 (2015); Crowley–Goette–Nordström, Invent. Math. 239 (2025); Debarre–Huybrechts–Macrì–Voisin, J. Amer. Math. Soc. 37 (2024); Huybrechts, Invent. Math. 135 (1999). Venues as the README and filed DOIs give them; publisher pages not opened.

## Not verifiable

- CdlO90 (Candelas–de la Ossa) is cited by its pages only and its text was not read; the facts of
  §3.4 that rest on it are also cited to CH13, Example 4.4 and CH24, Theorem C (1), which I read.
- The constant in CHNP15, eq. (3.10): the extraction prints `T + 1 − t`, and may have lost a
  factor; the README does not use that constant (it uses `2T + 2 − t`, which I checked).
- CVZ24 (the remark after its (1.1), cited in the Conventions for unoriented triples) and KR24 were
  not opened; the mathematical content of that remark is carried by
  HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2, which I read.
- The journal volumes and years of the sources were taken from the README and the filed DOIs, not
  from publisher pages.
- No Lean was run in this pass; the padding probe was made by reading the definitions and the
  pinned wedge.

## Source issues

- **Gap** in CGN25 at Section 2.1, first paragraph: the source says a triple of closed 2-forms with equal squares and vanishing mixed wedges has `ω_J + iω_K` holomorphic for I; it should also ask the triple to be oriented, since `(ω_I, ω_J, −ω_K)` satisfies the conditions; affects a stated result.
- **Error** in FY17 at Lemma 2.2, printed page 5: the source says the 3-form on X × T³ is a G₂-structure exactly when the triple spans a maximal definite subspace; it should also require `det A > 0`, otherwise B has signature (3, 4); affects a stated result.
- **Misprint** in CHNP15 at eq. (3.10): the source says the gluing map reflects t on the region (T, T + 1) while the pieces are truncated at t = T + 1; it should reflect about the truncation level, `t ↦ 2T + 2 − t` on (T, T + 2); affects nothing.

## For the human reviewers

- Licence: CdlO90 (Nuclear Phys. B 342, 1990) is recorded as uncertified and cited by pages only; the README says so in its References.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3afa4df26442c50e4d476b7b85d7f1ca96c054cf", "job": "RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
