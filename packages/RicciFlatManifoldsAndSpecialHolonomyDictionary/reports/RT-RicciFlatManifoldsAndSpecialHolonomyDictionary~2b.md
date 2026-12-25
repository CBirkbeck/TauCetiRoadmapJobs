<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45177#issuecomment-8070134779 -->
Red team round 2 pass b (claude) of c2d1079

Verdict: accepted

**Source independence:** 13 passages compared with 10 sources (CHNP15, CH13, CH24, Huy99, Mat01, DHMV24, Liu24, HHN15, CGN25, FY17), none shared beyond formulas, standard names and hypothesis lists of under a dozen words; largest share CHNP15, 48 of 193 locators; contents compared with CHNP15 (its Sections 1 to 8): independent, its Section 2 feeds Layers 1, 5 and 6 and its Section 3 feeds Layers 4 and 8, in another order and scope.

**Research link:** Layers 5, 6 and 8 are the vocabulary of Crowley–Goette–Nordström (2025) and Corti–Haskins–Nordström–Pacini (2015) on twisted connected sums; Layers 2 and 3 that of Conlon–Hein (2013, 2024); Layer 7 that of Fine–Yao (2018) and Liu (2024); Layer 9 that of Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016). Rests on the sources read and the README's consumer list.

**Scope:** mainstream mathematics — headline notions are stated in Duke Math. J. 164 (2015), 173 (2024) and 167 (2018), Invent. Math. 135 (1999) and 239 (2025), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 184 (2016); venues read from the publisher DOIs of the filed text and the arXiv texts, publisher pages not opened.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and two format notes, none blocking. Both round-1
findings are repaired at this head, and the repairs are true on the instances that refuted the
originals. One repair left a stale pointer (C01). The README (1709 lines), `Suggested.lean` (173
lines) and the four supplier units were read whole, and the statements were recomputed (tables
below). The dependency check and the section check are clean.

Source independence: 13 passages compared with 10 sources (CHNP15, CH13, CH24, Huy99, Mat01, DHMV24, Liu24, HHN15, CGN25, FY17), none shared beyond formulas, standard names and hypothesis lists of under a dozen words; largest share CHNP15, 48 of 193 locators; contents compared with CHNP15 (its Sections 1 to 8): independent, its Section 2 feeds Layers 1, 5 and 6 and its Section 3 feeds Layers 4 and 8, in another order and scope.

Research link: Layers 5, 6 and 8 are the vocabulary of Crowley–Goette–Nordström (2025) and Corti–Haskins–Nordström–Pacini (2015) on twisted connected sums; Layers 2 and 3 that of Conlon–Hein (2013, 2024); Layer 7 that of Fine–Yao (2018) and Liu (2024); Layer 9 that of Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016). Rests on the sources read and the README's consumer list.

Scope: mainstream mathematics — headline notions are stated in Duke Math. J. 164 (2015), 173 (2024) and 167 (2018), Invent. Math. 135 (1999) and 239 (2025), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 184 (2016); venues read from the publisher DOIs of the filed text and the arXiv texts, publisher pages not opened.

## Earlier findings, one by one

| earlier remark | state at this head | witness |
| --- | --- | --- |
| Round 1, passes a and b, F01 (P2): the hyperkähler K3 surface of §4.2 admits `(ω_I, ω_J, −ω_K)` | repaired | §4.2 now reads "such that `ω_J + iω_K` is of type (2, 0) for the complex structure I with `ω_I = g_Σ(I·, ·)` … equivalently, `(ω_I, ω_J, ω_K)` is a hyperkähler triple in the sense of HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2, oriented at every point". Recomputed: on ℝ⁴, `I∂₀ = ∂₁`, `J∂₀ = ∂₂`, `K∂₀ = ∂₃`, `I∂₂ = ∂₃`, so `IJ = K`; `σ(Iu, v) = ∓ω_K ± iω_J = ±iσ(u, v)` for `IJ = ±K`; the flipped triple gives `σ̄` of type (0, 2) and is excluded. The cited supplier sections say what is used: §0.2 there has "J₁J₂ = ±J₃" and "oriented … when J₁J₂ = J₃"; §1.2 there asks an oriented triple at every point; K3Surfaces §2.1 has "IJ=K=−JI". `A_ϑ` (det 1) and the phase rotation keep the clause. |
| Round 1, pass a, F02 (P2): "central extension" in the unit added to SpinGeometry | repaired | The unit now says "an extension … in which conjugation by a spin diffeomorphism over f acts on the kernel by `ε ↦ ε ∘ f⁻¹`; on a connected M … the extension is central", with the Check on `S¹ ⊔ S¹`. Recomputed: `(f, λ)(id, ε)(f, λ)⁻¹ = (id, ε ∘ f⁻¹)`; the swap sends `(−1, +1)` to `(+1, −1)`; for connected M the kernel is `{±1}`, central. |
| Pass a, C01 (Needs of §9.1) | repaired | Needs line of §9.1 now lists ComplexKahlerGeometry §5.5 and CharacteristicClasses §3.2; both headings exist on main. |
| Pass a, C02 (two contract rows used by no section) | repaired | §5.1 states the comparison with RepresentationTheory/SpinRepresentations Layer 4 (§4.2 there proves "odd full-spin irreducibility" for compact real Spin on complex spinors; dimension 2³ = 8); §9.3 states the comparison with ComplexCurveModuli §2.3 for smooth members only. Checked: a node chart `xy = s(b)` with s nowhere zero is a submersion over the base manifold. |
| Pass a, C03 (§9.7 dimension by definition) | repaired | The definition asks only that σ restrict to zero; the dimension is a target, `2n − n`. |
| Pass a, N02 (unused Needs items) | repaired | §8.4 and §9.3 say what K3Surfaces §5.2 and §3.1 give. `g(r*I₋ u, v) = ω^J₊(u, v)` gives `r*I₋ = J₊`. |
| Pass b, C01 (CH13 locator) | repaired | "CH13, Example 4.5: rate −2n" read at CH13 line 664; Example 4.1 gives the expansion `Σ c_(n,k) r^(2−2nk)` (CH13 line 607), exponents 2, −2, −6 for n = 2. |
| Pass b, C02 (`f(σ)` on a real form) | repaired | "for the complex quadratic extension of f". Recomputed `f_ℂ(λσ + β + μσ̄) = (n/2)∫β²(σσ̄)^(n−1) + nλμ + (1 − n)λμ`. |
| Pass b, C03 (Cha16 (ii) for `S^[n]`) | repaired | "Huy99, 2.2" read at Huy99 lines 518–524: it covers every n. |
| Pass b, N01 (Needs by layer for the added units) | settled as answered | The answer (the section check refuses the ids until the units are in their suppliers) is right: the ids are free on main and the check reads main. Not raised again. |
| Passes a and b, two adders of ComplexComparisonPartII §C-1.6 | stands | N01 below. |

One repair introduced a slip: C01.

## C01 — The last Check of §4.2 cites "third bullet" for the one-end statement, which is now the fourth

A reader who follows the pointer lands on the decay of `Ψ*g − g_∞`, which says nothing about ends,
and cannot see why "no other Ψ helps". The fifth Check of §4.2 (line 665) says "an ACyl Calabi–Yau
threefold has one end (third bullet)". The repair of the orientation finding put a new bullet first
("The two forms of the orientation clause agree"), so the bullets now run: orientation clause,
cylinder is Calabi–Yau, decay of g and J, **Truncations** (which proves one end), phase rotation.
Write "(fourth bullet)" or "(the bullet on truncations)". The other pointers of this kind were
checked and are right (line 454, 550, 630, 776, 829, 949, 1121, 1379).

## C02 — The route of the holonomy principle in the unit added to RiemannianGeometry applies §1.2 to a field not yet known to be differentiable

An implementer following the route is stuck at "which is parallel because its restriction to every
path is a transported value (§1.2)" (`additions/riemannian-holonomy.md`, lines 24–28).
RiemannianGeometry §1.2 on main states that "a tensor field is parallel exactly when every parallel
transport preserves it", for a tensor field that is given; here the field `y ↦ T_y` has just been
defined pointwise by transport and its smoothness is the missing step. The statement is true. One
clause closes it: "it is smooth, since on a normal coordinate ball about any y₀ it is the transport
of `T_(y₀)` along the radial geodesics, the solution of a linear ordinary differential equation
depending smoothly on the endpoint".

## N01 — The id C-1.6 of ComplexComparisonPartII is added by this package and by SeveralComplexVariablesDictionary

Its open pull request adds `### C-1.6 Holomorphic vector fields and holomorphic submersions of complex spaces`, another statement: the second to merge renumbers its addition and its citations.

## N02 — Wording in §9.7

"the fibres over the points where f is a submersion form an open set of B" (line 1391): fibres are
not points of B. Would read better as "the points of B over which f is a submersion form an open set".

## Suggested.lean: declarations

No section, `variable` or `include` in the file; every binder is explicit. Elaborated types compared
with the README; no binder lost. No Lean was run in this pass.

| declaration | README | values computed | result |
| --- | --- | --- | --- |
| `elementaryThreeForm` (def, body) | §1.1 | rows `(u_i, u_j, u_k)`, …; on `(e_i, e_j, e_k)` the identity matrix, value 1 | is `e^ijk` |
| `standardThreeForm` (def, body) | Conventions | indices (0,1,2)+(0,3,4)+(0,5,6)+(1,3,5)−(1,4,6)−(2,3,6)−(2,4,5) = `e¹²³ + e¹⁴⁵ + e¹⁶⁷ + e²⁴⁶ − e²⁵⁷ − e³⁴⁷ − e³⁵⁶` | is φ₀ |
| `pullbackThreeForm` (def, body) | §1.1 | `φ(h·, h·, h·)`; `(ab)*φ = b*(a*φ)` | matches |
| `wedge_curryLeft_pullbackThreeForm_eq_iff` | §1.1 | left side is `6 uᵀ(hᵀh)v · det h` (pinned wedge has the factor `(k! l!)⁻¹` over all permutations, so a 7-form `c e¹…⁷` evaluates to c on the basis); identity ⇔ `cG = det(h) hᵀh`; c = 0 fails both sides; else `a = det h / c` has `a⁹ = 1`, a = 1; `6 * u ⬝ᵥ G.mulVec v * c` parses as `6 (uᵀGv) c` | true both ways |
| `g2`, `g2LieAlgebra` (defs, proved fields) | §1.2 | stabiliser; `Σ_i φ₀(…, a v_i, …) = 0` | match |
| `example : −1 ∉ g2` (proved) | §1.2, second Check | `(−Id)*φ₀ = −φ₀`, value −1 ≠ 1 on `(e₁, e₂, e₃)` | one proved test of `g2` |
| `g2_le_specialOrthogonalGroup` | §1.2 | h fixes `B_(φ₀) = g₀ ⊗ vol₀`, so `hᵀh = 1`, `det h = 1` (the iff above with G = 1, c = 1) | true; not one step from the library |
| `isCompact_g2` | §1.2 | closed in the units topology and inside O(7), where inversion is transpose | true |
| `g2LieAlgebra_le_skew` | §1.2 | `a·B = 0` gives `a + aᵀ = −tr(a)·1`; trace: `2 tr a = −7 tr a`, so `tr a = 0`, `aᵀ = −a` | true |
| `finrank_g2LieAlgebra` | §1.2 | 21 − 7 = 14 | true |
| `isOpen_range_pullbackThreeForm_standardThreeForm` | §1.2 | 49 − 14 = 35 = dim Λ³; finite-dimensional, one Hausdorff vector topology | true |

Headline theorems (the four statements of the Summary): linear G₂ is stated (six theorems); the
hypersymplectic statement, the matching condition and Riemann–Roch are named in the module
docstring as not statable, each with its missing carrier. The pinned Tau Ceti has no G₂-form, no
definite triple and no Todd class (grep by object). No stand-in, no padding found.

## The adversarial pass

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| Conventions, normalisation | n = 1, 2, 3 | `(−1)^(n(n−1)/2)(i/2)ⁿ`: i/2, 1/4, i/8; `Ω_CH = (n!/2ⁿ)^(1/2) Ω` | true |
| Conventions, cones | `d^c = (i/2)(∂̄ − ∂)`, `i(∂̄ − ∂)` | `dd^c = i∂∂̄`, `2i∂∂̄`; `ι_(r∂_r)ω₀ = −½ d(r²)∘J₀` | true |
| Conventions, φ_ω and cylinder witnesses | standard triple | `φ₀ = e¹²³ + e¹ω_I + e²ω_J − e³ω_K`; pullbacks by `(−t¹, −t², t³)` and `(dθ, du, −dt)` give the displayed forms, both of determinant 1 | true |
| 1.1 uniqueness route, scaling | `g ⊗ vol = g′ ⊗ vol′`; c = 8 | `|a| = |a|^(−7/2)`; `a^(9/2) = c³`, a = 4, volume 2⁷ | true |
| 1.2 Lie algebra, Checks | α = (π, 0, 0); −Id | `e²⁴⁶ ↦ −e²⁴⁶`; `(−Id)*ψ₀ = ψ₀` | true |
| 1.3 | Ω₀, iΩ₀ | `Re Ω₀ = e²⁴⁶ − e²⁵⁷ − e³⁴⁷ − e³⁵⁶`; `−e¹ ∧ Im Ω₀ = −e¹²⁴⁷ − e¹²⁵⁶ − e¹³⁴⁶ + e¹³⁵⁷`; `(−i)(i) = 1` | true |
| 1.4 | θ at ∂₀; ω = Aθ; ω = 2θ | the ε-sum is `2·3 dx⁰¹²³`, so `β_θ(∂₀, ∂₀) = dx⁰¹²³`; `Q = AAᵀ/D^(2/3)`, `s′ = D^(−1/3)Aᵀt`, `ds′² = Q_ab dtᵃdtᵇ`, `g = D^(1/3) g_θ`; for 2θ: Q = Id, μ = 4, g = 2g | true |
| 2.1–2.3 | S² of radius 2 (m = 3); `ℂ⁴/±`, `ℂ³/±`; conifold | `Ric = ¼ g ≠ g`; det 1, −1; degree 2 in z = 3 in r; CH13 Example 4.1: C₁ over ℙ¹ × ℙ¹ is the conifold (H the root of K, ι = 2) | true |
| 3.1 one end; Checks | K = ∅; two-ended warped product; `h = |x|^(−λ−2) sin|x|` | limit of a radial segment cannot lie in the image; `Φ*g = g₀` for r ≥ R + 2, ψ′ unbounded below; j-th derivative of size `|x|^(−λ−2)` | true |
| 3.4 | change of variables; δ_λ | `xy − zw = Σ z_i²`; `[[as, at], [bs, bt]]`; area `λ^(−4/3)a`, `λ^(−4/3)δ_λ*g₀ = g₀` | true |
| 4.1 Checks | `1 + t⁻¹` | `f″ ≈ t⁻³` | true |
| 4.2 | model; flipped triple; full cylinder | `ω_∞³ = 6 dt du vol`; `Ω ∧ Ω̄ = −8i dt du vol`; `Ψ*Ω = Ω_∞ + d(−i(ψ − t)σ)`; flipped form = §1.4's third Check after `t¹, t² ↦ −t¹, −t²` | true (pointer: C01) |
| 6.1 | `a·g`, route | converse uses the holonomy principle of the added unit | true |
| 7.2 | `∗φ_θ` from ψ₀; general A; `f = 1 + ½ sin x⁰` | `ψ₀ = vol + e²³ω_I + e³¹ω_J − e¹²ω_K`; cofactor of `D^(−1/3)Aᵀ` gives `D^(2/3)(AAᵀ)⁻¹ = Q⁻¹`; `d(f^(1/3)ω_I) = (1/6) f^(−2/3) cos x⁰ dx⁰²³` | true |
| 8.3 | A_ϑ; negated J, K; flat map | det 1, `A² = 1`; conjugation gives −ϑ; `(ω_J, ω_I, −ω_K)` | true |
| 8.4 | F on collars; `t(z) = e^(iϑ)z̄` | `du ∧ (−dt) ∧ dθ = dθ ∧ dt ∧ du`; ρ(t − T + 1) = 1 for t ≥ T; `v₋ = cos ϑ v₊ + sin ϑ u₊`, `u₋ = sin ϑ v₊ − cos ϑ u₊`; each of the three terms of `φ_∞` preserved; `2(ℓ + 1) + 2 = 2ℓ + 4` | true |
| 9.2 | `λσ + β + λ̄σ̄`; σ; 2σ; n = 1 | `nλλ̄ + (1 − n)λλ̄`; 0; `4^(n−1)`, `4^(2n−1)`; bilinear form of ½∫α² is ½∫αβ, so c = 2 | true |
| 9.4, 9.5 | `tα + β`; K3; K3^[2] | `C(2n, n)∫αⁿβⁿ = 2ⁿ c q(α, β)ⁿ`; `t/2 + 2`; `(t + 6)(t + 4)/8`, 3 at 0, leading 1/8 = 3/4!; `∫l²m² = 2`; weights: odd Todd monomials contain an odd Chern class | true |
| 9.6 | trace under `ℤ_ℓ(1) ≅ ℤ_ℓ` | a sign convention would enter as `(±1)^(2n) = 1`; `|k|^ℵ₀ ≤ 2^ℵ₀` iff `|k| ≤ 2^ℵ₀` | true |
| 9.7 | `S₁ × S₂ → S₁`; critical set | σ restricts to σ₂ ≠ 0; image of the closed critical set under the proper f is closed | true (wording: N02) |
| unit RiemannianGeometry 1.4 | S², ℝP², cone 2πβ | rotation through the area; O(2); dense cyclic group | true (route: C02) |
| unit SpinGeometry 4.5 | swap of `S¹ ⊔ S¹`; R on T² | `(−1, +1) ↦ (+1, −1)`; R fixes the Lie structure and the twist by (1, 1), consistent with one odd and three even structures | true |
| unit ComplexKahlerGeometry 1.5 | k = 0; B a point; `ℂ² ∖ 0 → ℂ` | reflexive; fibres ℂ* and ℂ | true |
| unit ComplexComparisonPartII C-1.6 | node, cusp, dual numbers | zero divisors; `(y/x)² = x`; nilpotent | true |

## Supplier citations

"Opened" means the body was read in this pass at main (f508605) or at the open head; "heading" means
the section was found by its heading and its content was taken from the two round-1 passes, which
read it.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3, 2.1, 2.3, 3.3, 4.2 | CalibratedGeometry §5.3 | yes | yes | opened: `IsNormalizedHolomorphicVolumeForm`, modulus 1 on unitary frames, parallel on Kähler manifolds |
| 2.1, 3.4 | CalibratedGeometry §4.3 | yes | yes | heading |
| 1.4, 7.1, 7.2, 8.3 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (open head) | yes | opened: `2Q_ab μ`, volume `det(Q)^(1/3)μ`, `J₁J₂ = ±J₃`, oriented triples |
| 4.2, 7.1 | HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 | yes (open head) | yes | opened |
| 8.3 | HyperkahlerAndQuaternionKahlerGeometryDictionary §1.3 | yes (open head) | yes | heading |
| 2.1, 2.2, 3.2, 9.1 | ComplexKahlerGeometry §6.1 | yes | yes | heading |
| 5.3, 6.2 | ComplexKahlerGeometry §5.3 | yes | yes | heading |
| 9.1, 9.2 | ComplexKahlerGeometry §5.5 | yes | yes | heading: complex-coefficient integration and de Rham cohomology |
| 9.1 | ComplexKahlerGeometry §2.5 | yes | yes | heading |
| 9.3 | ComplexKahlerGeometry §§6.3 and 7.3 | yes | yes | headings |
| 8.1 | ComplexKahlerGeometry §4.1 | yes | yes | heading |
| 9.3 | ComplexKahlerGeometry Layer 1 (added §1.5) | unit in the package | yes | id free on main (last unit 1.4) |
| 2.1 | RiemannianGeometry §1.1 | yes | yes | heading |
| 2.2 | RiemannianGeometry §1.3 | yes | yes | heading |
| 6.1, 6.2 | RiemannianGeometry Layer 1 (added §1.4) | unit in the package | yes | id free on main (last unit 1.3); no bare `§1.4` in that README |
| 2.2 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes (open head) | yes | heading "The cone metric" |
| 3.1, 3.2 | PositiveMass §0.1 | yes | yes | heading |
| 3.1, 3.2 | HopfRinow Layer 3 | yes (completed) | yes | "Layer 3: the Hopf–Rinow equivalence" |
| 3.4 | MinimalModelProgramDictionary §6.2 | yes (open head) | yes | heading |
| 3.4, 8.1, 9.3, 9.6 | ComplexComparisonPartII §C-1.1 | yes | yes | heading |
| 8.1 | ComplexComparisonPartII §C5.4 | yes | yes | heading |
| 9.6 | ComplexComparisonPartII §C6.6 | yes | yes | heading |
| 9.7 | ComplexComparisonPartII Layer C-1 (added §C-1.6) | unit in the package | yes | id free on main (last unit C-1.5); N01 |
| 4.2, 7.1, 8.1, 8.2, 9.2, 9.3 | K3Surfaces §2.1 | yes | yes | opened: `σ = ω_J + iω_K`, `IJ = K` |
| 9.3 | K3Surfaces §§1.1 and 3.1 | yes | yes | headings |
| 8.4 | K3Surfaces §5.2 | yes | yes | heading |
| 5.1 | SmoothBundlesConnections §B2.5 | yes | yes | heading |
| 6.1 | SmoothBundlesConnections §§B3.3 and B5.2 | yes | yes | B5.2 opened |
| 5.1, 5.2 | DifferentialGeometry §§0.3, 0.4 and 1.1 | yes | yes | bold-label units |
| 7.1 | DifferentialGeometry Layer 1 | yes | yes | "Layer 1: the exterior derivative" |
| 5.3, 6.2 | GeometricTopology §3.1 | yes | yes | heading |
| 8.1 | GeometricTopology §1.5 | yes | yes | heading |
| 8.4 | GeometricTopology §1.3 | yes | yes | heading |
| 5.3, 6.2 | SpinGeometry Layer 4 (added §4.5) | unit in the package | yes | id free on main (last unit 4.4a) |
| 8.2 | Completed/IntegralLattices Layer 1 | yes | yes | nondegeneracy is a predicate there, so "N is an even lattice" needs none |
| 8.2 | IntegralLattices Layers 0 and 5 | yes | yes | headings |
| 9.1, 9.2 | AlgebraicTopology §§6.1 and 6.2 | yes | yes | headings |
| 9.1, 9.5 | CharacteristicClasses §§3.2 and 6.1 | yes | yes | headings |
| 9.5 | IndexTheory §7.3 | yes | yes | heading |
| 9.3 | SchemeAndStackFoundations §4.14 | yes | yes | heading |
| 9.6 | EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2 and F.6 | yes | yes | headings; F.4.2 lies in Layer EC.6, the layer the filed text names |
| 9.7 | ComplexTori §1.1 | yes | yes | heading |
| RiemannianGeometry 1.4 (unit) | SmoothBundlesConnections B3.3 and B5.2; its own §§1.2 and 1.3 | yes | yes | §1.2 opened (C02) |
| SpinGeometry 4.5 (unit) | its own G4.2 and G4.4 | yes | yes | headings |
| ComplexKahlerGeometry 1.5 (unit) | its own 1.2; SmoothBundlesConnections B1.5 | yes | yes | headings |
| ComplexComparisonPartII C-1.6 (unit) | its own §C-1.1; ComplexKahlerGeometry K3 (§3.4) | yes | yes | headings |

Comparisons outside Needs lines, opened: RepresentationTheory/SpinRepresentations §4.2;
ComplexCurveModuli §2.3 and its node charts; ExceptionalThetaCorrespondencesForG2 §0.1 (heading).

## Checks run

- Dependency check: `depcheck: 134 roadmaps, 645 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull
  request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c);
  LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at
  392e33b)` and `sections: 0 finding(s) against f5086050fb35 (CYCLE, UNRESOLVED and HELD, NO-NEEDS
  and UNSECTIONED (a roadmap new to main) block)`.
- The two citations found nowhere by the citation search (SpinGeometry §4.5, ComplexKahlerGeometry
  §1.5) are units this package adds.

## Verified sound

- Declarations read: 11 and one proved `example` (the whole file). No `set_option`, no `lemma`, no
  sorry'd data, no section variables.
- Targets read: all 31 sections, the Conventions, the 4 units and `additions.json` (five records,
  one per planned statement; the fifth is §1.4 of this roadmap, which says where it belongs).
- Locators verified in this pass: 14 read at their statement (CH13 Examples 4.1, 4.4 and 4.5; Huy99
  2.2; CHNP15 Remark 2.30 and eq. (3.10) with the relations before it; Mat01 Theorem 1 and the remark
  after it; DHMV24 Section 2.1, eq. (3); Liu24 Definition 2.1; HHN15 Definition 1.1; CH24 Definition
  1.4 and Remark 1.5 (1); CGN25 Section 2.1, first paragraph; FY17 Lemma 2.2), and 6 found at their
  number without reading further (Huy99 1.1, 1.9, 1.11, 2.1; Mat00 Theorem 1 and Corollary 2). The
  other locators were verified in round 1 and their sentences are unchanged.
- Checks tested: every Check of the README and of the units (table above); none false, none
  vacuous.
- Sibling citations checked: the rows above; every cited section exists at main or at the open head.
- Ownership, searched by object at main and the open heads: G₂-structures, the
  Beauville–Bogomolov–Fujiki form, the Fujiki constant, twisted connected sums, Lagrangian
  fibrations, hypersymplectic structures, Calabi–Yau cones, the Riemannian holonomy group, normal
  complex spaces, spin diffeomorphisms, deformation equivalence. No other owner; the matches are
  uses in prose (SeveralComplexVariablesDictionary and TropicalAndBerkovichArithmetic use normal
  complex spaces without defining them; FourManifolds and TangentialBordism use spin
  diffeomorphisms).
- Policy: no pull-request numbers, process words, machine paths, gaps or source line numbers in the
  README, the Lean file or the units; the pull request changes only the package folder.
- Section pointers ("third bullet", "last Check"): 16 checked, one stale (C01).
- Filed text: 22 sections compared; departures: none. The rows `corrected:` of the earlier reports
  (the asymptotically cylindrical definition, the parallel spinor, the torsion-free hypersymplectic
  lemma, the twisted connected sum, the K3^[n]-type) stand; the definition of a hyperkähler K3
  surface makes precise a term the filed text (board issue 41467, "Asymptotically cylindrical
  Calabi–Yau manifold") names without defining.

## Not verifiable

- CdlO90: uncertified, text not held.
- KR24, CVZ24, SZ24, Kov03, MSYZ25, LZ26, Bry05, Nor23, Mat99 and Cha16 were not reopened in this
  pass; their locators stand on the round-1 readings.
- The bodies of the supplier sections marked "heading" above were not reread.
- Whether `Suggested.lean` elaborates was taken from the worker's elaborated signatures.
- Journal volumes and years were taken from the filed DOIs and the README, not from publisher pages.

## Source issues

- **Gap** in CGN25 at Section 2.1, first paragraph: the source says that a triple of closed forms with equal nowhere-zero squares and vanishing mixed products makes `ω_J + iω_K` holomorphic for I; it should also ask that the triple be oriented (IJ = K); affects nothing.
- **Error** in FY17 at Lemma 2.2: the source says the 3-form on `X × T³` is a G₂-structure exactly when the triple spans a maximal definite subspace; it should ask that the triple be positive, since `(ω_I, ω_J, −ω_K)` gives signature (3, 4); affects a stated result.
- **Misprint** in CHNP15 at eq. (3.10): the source says the gluing map sends t to `T + 1 − t` on the region `T < t < T + 1`; it should send that region to itself, as `2T + 1 − t` does; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` was not compared with public formalisations of G₂ outside the pinned libraries; I know of none with these names.
- Not tested: CdlO90, the only source of the explicit potential cited in §3.4, is behind a paywall and cited by pages alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c2d1079527e4badf4ec2cd6a77571ec57d898e02", "job": "RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
