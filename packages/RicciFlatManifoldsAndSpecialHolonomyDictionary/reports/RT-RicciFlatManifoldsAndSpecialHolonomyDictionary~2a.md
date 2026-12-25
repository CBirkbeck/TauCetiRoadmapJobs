<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45177#issuecomment-8070104787 -->
Red team round 2 pass a (claude) of c2d1079

Verdict: accepted

**Source independence:** 13 passages compared with 9 sources (CHNP15, CGN25, CH24, CH13, Huy99, DHMV24, HHN15, Nor23, Liu24), none shared beyond formulas, lists of hypotheses and one eight-word derivation step; largest share CHNP15, 48 of 192 locators; contents compared with CHNP15 (Sections 2 to 7): independent, its Sections 2 and 3 feed Layers 1, 5, 6, §4.2 and Layer 8 in another order and scope, and Layers 2, 3, 7 and 9 have no counterpart there.

**Research link:** Layers 5, 6 and 8 are the vocabulary of Crowley–Goette–Nordström (2025) and Corti–Haskins–Nordström–Pacini (2015); Layers 2 and 3 that of Conlon–Hein (2013, 2024); Layer 7 that of Fine–Yao (2018) and Liu (2024); Layer 9 that of Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016). Rests on the cached texts read and the README's consumer list.

**Scope:** mainstream mathematics — headline notions are stated in Corti–Haskins–Nordström–Pacini, Duke Math. J. 164 (2015); Crowley–Goette–Nordström, Invent. Math. 239 (2025); Fine–Yao, Duke Math. J. 167 (2018); Debarre–Huybrechts–Macrì–Voisin, J. Amer. Math. Soc. 37 (2024); Huybrechts, Invent. Math. 135 (1999). Venues from the filed DOIs and the arXiv texts; publisher pages not opened.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. Two small corrections and one format note, none blocking. Every finding
and small correction of round 1 (both passes) is repaired at this head, and the repairs are correct
on the instances that refuted the originals. One repair left a stale pointer behind (C01). The
README (1709 lines), `Suggested.lean` (173 lines), the four supplier units and `additions.json` were
read whole, and the statements were recomputed (record below). The dependency check and the section
check are clean.

Source independence: 13 passages compared with 9 sources (CHNP15, CGN25, CH24, CH13, Huy99, DHMV24, HHN15, Nor23, Liu24), none shared beyond formulas, lists of hypotheses and one eight-word derivation step; largest share CHNP15, 48 of 192 locators; contents compared with CHNP15 (Sections 2 to 7): independent, its Sections 2 and 3 feed Layers 1, 5, 6, §4.2 and Layer 8 in another order and scope, and Layers 2, 3, 7 and 9 have no counterpart there.

Research link: Layers 5, 6 and 8 are the vocabulary of Crowley–Goette–Nordström (2025) and Corti–Haskins–Nordström–Pacini (2015); Layers 2 and 3 that of Conlon–Hein (2013, 2024); Layer 7 that of Fine–Yao (2018) and Liu (2024); Layer 9 that of Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016). Rests on the cached texts read and the README's consumer list.

Scope: mainstream mathematics — headline notions are stated in Corti–Haskins–Nordström–Pacini, Duke Math. J. 164 (2015); Crowley–Goette–Nordström, Invent. Math. 239 (2025); Fine–Yao, Duke Math. J. 167 (2018); Debarre–Huybrechts–Macrì–Voisin, J. Amer. Math. Soc. 37 (2024); Huybrechts, Invent. Math. 135 (1999). Venues from the filed DOIs and the arXiv texts; publisher pages not opened.

## Round 1 findings at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| 1a/F01 and 1b/F01 (P2): the hyperkähler K3 surface of §4.2 admitted `(ω_I, ω_J, −ω_K)` | repaired | §4.2 (line 599): "such that `ω_J + iω_K` is of type (2, 0) for the complex structure I with `ω_I = g_Σ(I·, ·)` … equivalently, `(ω_I, ω_J, ω_K)` is a hyperkähler triple in the sense of HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2, oriented at every point, for the orientation of `ω_I²`". The first bullet proves the two forms agree and the fourth Check is the negative control. Recomputed: with `IJ = K`, `σ(Iu, v) = −ω_K + iω_J = iσ`; with `IJ = −K`, `−iσ`; `dz₁ ∧ dz₂ = (dx⁰² − dx¹³) + i(dx⁰³ + dx¹²)`; the flipped seven-dimensional form is `e¹²³ + e¹ω_I + e²ω_J + e³ω_K` for `(e¹, e², e³) = (dθ, du, −dt)`, the form of the third Check of §1.4 after `t¹, t² ↦ −t¹, −t²`. §§8.3, 8.4 and the Summary's third statement use "hyperkähler K3 surfaces (§4.2)" and are true with the clause (`det A_ϑ = 1`). The supplier section §0.2 does state `J₁J₂ = ±J₃` and the oriented case `J₁J₂ = J₃`. |
| 1a/F02 (P2): "central extension" in the SpinGeometry unit | repaired | unit 4.5, second bullet: "form an extension … by `H⁰(M; ℤ/2)`, in which conjugation by a spin diffeomorphism over f acts on the kernel by `ε ↦ ε ∘ f⁻¹`; on a connected M each diffeomorphism preserving P has exactly two lifts and the extension is central", with the Check on `S¹ ⊔ S¹`. Recomputed: a lift maps `P_x → P_(f(x))`, so the conjugate of ε acts at y by `ε(f⁻¹(y))`; the swap sends `(−1, +1)` to `(+1, −1)`. |
| 1a/C01: Needs of §9.1 | repaired | line 1163 lists ComplexKahlerGeometry §5.5 and CharacteristicClasses §3.2; both exist on main. |
| 1a/C02: two unused contract rows | repaired | §5.1 (lines 699–702) and §9.3 (lines 1221–1224) now state the comparisons. Checked: ComplexCurveModuli, Conventions item 4, makes a restricted family proper with compact connected fibres, locally `U × Δ` or `xy = s(b)` over a complex manifold; with no nodal fibre it is a proper surjective holomorphic submersion. RepresentationTheory/SpinRepresentations §4.2 is the irreducibility under compact real Spin. |
| 1a/C03: dimension of smooth fibres held by definition | repaired | §9.7 defines a Lagrangian smooth fibre by "σ restricts to zero" and proves dimension n from `2n − n`. |
| 1a/N02: unused K3Surfaces §§5.2 and 3.1 | repaired | both Needs lines say what is used; `r*I₋ = J₊` follows from `r*ω^I₋ = ω^J₊` and r an isometry. |
| 1b/C01: CH13 locator for the Eguchi–Hanson rate | repaired | §3.2, first Check cites Example 4.5; CH13 line 664 gives rate −2n on `K_D`, D of dimension n − 1, so −4 for D = ℙ¹; CH13 line 607 gives the potential `Σ c_(n,k) r^(2−2nk)`, exponents 2, −2, −6 for n = 2. |
| 1b/C02: `f(σ)` on a real form | repaired | §9.2: "for the complex quadratic extension of f". Recomputed `f_ℂ(λσ + β + μσ̄) = (n/2)∫β²(σσ̄)^(n−1) + nλμ + (1 − n)λμ`. |
| 1b/C03: Cha16, Theorem 2.4 (ii) for `S^[n]` | repaired | §9.3 cites Huy99, 2.2 (Huy99 line 518, every K3 surface and every n). |
| 1b/N01 (ids in five Needs lines) | settled by the repair's reason | the reason holds: the section check reads suppliers on main, where the units are not yet; the prose and the contracts carry the ids. Not raised again. |
| 1a/N01, 1b/N02 (two adders of C-1.6) | unchanged | N01 below. |

New error introduced by a repair: one, C01.

## C01 — The last Check of §4.2 points to "(third bullet)" for the one-end statement, which is now the fourth

A reader who follows the pointer lands on the decay of `Ψ*g − g_∞`, which says nothing about ends. The
Check "The compactness clause does not follow from the decay" ends "an ACyl Calabi–Yau threefold has
one end (third bullet)" (line 665). The repair of round 1 put the bullet on the two forms of the
orientation clause first, so the list after "Prove" now reads: orientation clause, the cylinder is
Calabi–Yau, decay of g and J, **Truncations** (one end), phase rotation. Write "(fourth bullet)" or
"(the bullet on truncations)". The other ordinal pointers were rechecked after the insertion and
are right: "§1.4, third Check" (lines 656 and 949), "§3.1, first Check" (106), "second bullet"
(454), "§9.1, second Check" (1379), "the first Check" of §8.4 (1121), "by the previous bullet" (630).

## C02 — The first Check of §9.1 uses two theorems of K3Surfaces that §9.1 neither cites nor lists

"A K3 surface is IHS with n = 1" (line 1168) needs that every analytic K3 surface is Kähler and
simply connected; neither follows from the definition (trivial canonical bundle and `H¹(O) = 0`),
and the Needs line of §9.1 names no K3Surfaces section. K3Surfaces owns both: §1.1 (analytic K3
surfaces and their Kähler structure) and §2.1 (simple connectivity), which §9.3 already cites for
the projective case. Add "K3Surfaces §§1.1 and 2.1 (first Check only)" to the Needs line and the
Dependencies sentence, or cite them in the Check. K3Surfaces is on main and cites nothing of this
roadmap, so no cycle arises.

## N01 — The id C-1.6 of ComplexComparisonPartII is added by this package and by SeveralComplexVariablesDictionary

Its package and open pull request add a unit C-1.6 on holomorphic vector fields and submersions,
another statement: the second to merge renumbers its addition and its citations.

## Adversarial pass: record

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| §1.1 metric and orientation; `wedge_curryLeft_pullbackThreeForm_eq_iff` | h arbitrary; `(λ Id, λ⁻¹)`; h = 2 Id; c = 0; G not symmetric | identity ⇔ `cG = det(h) hᵀh`; then `c⁹ = det(h)⁹`, so `c = det h`, `G = hᵀh`; `λ⁻² = λ⁷` only at λ = 1; `(2⁷)² = 4⁷`; c = 0 forces det G = 0 and `0 ≠ det(h) hᵀh` | true as typed, both directions |
| §1.1 scaling and uniqueness route | c > 0; −φ | `B_(cφ) = c³B = (c^(2/3)g) ⊗ (c^(7/3)vol)`, 2/3 + 7/3 = 3; unit volume of `g/a` is `|a|^(−7/2)` vol | holds |
| `standardThreeForm` indices | seven terms | (0,1,2), (0,3,4), (0,5,6), (1,3,5), −(1,4,6), −(2,3,6), −(2,4,5) = e¹²³, e¹⁴⁵, e¹⁶⁷, e²⁴⁶, −e²⁵⁷, −e³⁴⁷, −e³⁵⁶ | agrees with φ₀ |
| §1.2 Checks | `α = (π, 0, 0)`; −Id | x₂, x₃ ↦ −x₂, −x₃ sends e²⁴⁶ to −e²⁴⁶; `(−Id)*φ₀ = −φ₀` | holds |
| §1.4 `β_θ`, positivity, metric | θ standard at ∂₀; `ω = Aθ`; ω = 2θ; −ω | three terms `dx¹²∧ω_K`, `dx²³∧ω_I`, `dx³¹∧ω_J`, each `dx⁰¹²³`, total 6/6; `s = Aᵀt`, `s′ = D^(−1/3)s`, `θ′ = D^(1/3)θ`, metric `D^(−2/3)(AAᵀ)_ab dtᵃdtᵇ + D^(1/3)g_θ`, `Q = AAᵀ/D^(2/3)`, `μ_ω = D^(2/3)μ_θ`; 2θ: Q = Id, μ = 4μ_θ, g = 2g; `β_(−ω) = −β_ω`; normalising matrix `det(Q)^(1/6)Q^(−1/2)` has determinant 1 | holds |
| §2.2 cones | m = 2, 3; ℂ | warped formula of RiemannianGeometry §1.3 with f = r: `Ric(V, W) = Ric_L − (m − 2)g_L`; S² of radius 2 has Ric = ¼g; `ι_(r∂_r)ω₀(v) = −½ d(r²)(J₀v)`, so `ω₀ = −¼ d(d(r²)∘J₀)`; on ℂ `(i/2)∂∂̄|z|² = dx∧dy` | holds |
| §2.3 | `ℂ⁴/±`, `ℂ³/±`; conifold; homogeneity | det = 1, −1; degree 2 in z over `r ∝ |z|^(2/3)` gives 3; `L_(r∂_r)Ω₀ = ∇Ω₀ + nΩ₀` | holds; CH13 Example 4.1 does give the conifold for D = ℙ¹ × ℙ¹ (H the square root of K_D, CH13 line 605) |
| §3.1 one end and Checks | M with a compact extra component; two-ended `ℝ × L`; `h = |x|^(−λ−2) sin|x|` | image of Φ connected, so a non-compact second component is impossible; ψ′ unbounded on (R, R + 2); `∂^α h = O(|x|^(−λ−2))`, enough for PositiveMass §0.1 (`|α| ≤ 2`), not `O(|x|^(−λ′−j))` for `j > λ − λ′ + 2` | holds |
| §3.4 | change of variables; matrix form; δ_λ | `xy − zw = Σz_i²`; `[[as, at], [bs, bt]]` of determinant 0; `δ_λ*g₀ = λ^(4/3)g₀`, `δ_λ*Ω₀ = λ²Ω₀ = (λ^(2/3))³Ω₀`, area `λ^(−4/3)a` | holds |
| §4.1 Checks | `1 + t⁻¹`; ℝ × X | `f ≈ 1 + 1/(2t)`, `f″ ≈ t⁻³`; complement of (−1, 1) × X is `[0, ∞) × (X ⊔ X)` | holds |
| §4.2 (repaired) | standard triple; flipped triple; model; full cylinder with ψ | row of the table above; `ω_∞³ = 6 dt du vol`, `Ω∧Ω̄ = −2i dt du · 4 vol`; `Ψ*ω − ω_∞ = (ψ′ − 1)dt∧du = d((ψ − t)du)`, `Ψ*Ω − Ω_∞ = d(−i(ψ − t)σ)` | holds; C01 |
| §5.2, §5.3 | λ³φ; ±φ₀ | `g = λ²g_φ`; opposite orientations, related by −Id | holds |
| §6.1 route | `u⁻¹ Hol u ⊆ G₂` | `(u⁻¹)*φ₀` fixed, metric g at x since u is an isometry | holds |
| §7.1 third Check | φ₀ against the displayed form | `e¹(e⁴⁵ + e⁶⁷)`, `e²(e⁴⁶ − e⁵⁷)`, `−e³(e⁴⁷ + e⁵⁶)` term by term | holds |
| §7.2 `∗φ_ω` | θ standard; `ω = Aθ`; last Check | ψ₀ pulled back by `(−t¹, −t², t³)`: `μ − dt²³ω_I − dt³¹ω_J − dt¹²ω_K`; cofactor identity `ds^b∧ds^c = D(A⁻¹)_(ae) τ^e` gives coefficient `D^(2/3)(AAᵀ)⁻¹ = Q⁻¹`; `d(f^(1/3)ω_I) = (1/6)f^(−2/3) cos x⁰ dx⁰²³` | holds |
| §8.1, §8.2 | quartic pencil | `−K_Z = 4H − E` primitive; `E|_S = C ∼ 4H|_S`; `N = ⟨4⟩`, primitive since `4/k²` even-lattice square only for k = 1; Tau Ceti's `IntegralLattice` allows degenerate forms, so "N is an even lattice" needs no non-degeneracy | holds |
| §8.3 | A_ϑ; r⁻¹; negated J, K; flat map | det = `(−cos² − sin²)(−1) = 1`, `A² = Id`; conjugating gives −ϑ; pullback `(ω_J, ω_I, −ω_K)` by a map of determinant +1 | holds |
| §8.4 | `F = (u, c − t, θ, r)`; `t(z) = e^(iϑ)z̄` | `du∧(−dt)∧dθ = dθ∧dt∧du`; mixed terms `du∧r*ω^I₋ + dθ∧r*ω^J₋ − dt∧r*ω^K₋`; `φ_∞ = dv∧ω^I + du∧ω^J + dt∧ω^K − dt∧dv∧du`; pullback condition `e^(−iϑ)r*(ω^I₋ + iω^J₋) = ω^I₊ − iω^J₊`, `r*ω^K₋ = −ω^K₊`; `i z̄ = u + iv`, so `ξ₋ = ζ₊`, `ζ₋ = ξ₊` | holds |
| §9.2 | n = 1; 2σ; `e^(iθ)σ` | `c = 2` on a K3 lattice (bilinear form `½∫αβ`); factors `4^(n−1)`, `4^(2n−1)`; phases cancel | holds |
| §9.4, §9.5 | `q(α) = 0`; K3; K3^[2] | `q(tα + β) = 2tq(α, β) + q(β)`, coefficient of tⁿ; degree `4i + 4(n − i) = 4n`; `td = Â` when c₁ = 0, so odd Todd classes vanish; `(t + 6)(t + 4)/8`, 3 at 0, `1/8 = 3/4!`; `∫l²m² = (3/3)(0 + 2) = 2` | holds |
| §9.6 | `k = 𝔽̄_p`; a henselian non-complete R | the cardinality sentence is about Charles's datum, whose R is finite flat over W(k), so `|K̄| = |k|^ℵ₀`; `(2n)!q(α)ⁿ = n!2ⁿα²ⁿ` is `c = (2n)!/(n!2ⁿ)`; degree 4n, twist 2n even | holds |
| §9.7 (repaired) | elliptic K3; `S₁ × S₂ → S₁`; the open set | fibre dimension 2 − 1; base of dimension n = 2 and `σ| = σ₂ ≠ 0`; the critical set is closed and f is proper, so its image is closed | holds |
| unit RiemannianGeometry 1.4 | T²; S²; ℝP²; cone of angle 2πβ | {1}; SO(2); O(2) with Hol⁰ = SO(2); dense cyclic group for β irrational | holds |
| unit SpinGeometry 4.5 (repaired) | `S¹ ⊔ S¹` swap; T² with `R(x, y) = (−y, x)` | row above; R fixes P₀, so it acts linearly on the twists, fixing 0 and (1, 1) | holds |
| unit ComplexKahlerGeometry 1.5 | point base; `ℂ² ∖ 0 → ℂ` | `X × pt → pt` gives reflexivity; fibres ℂ* and ℂ | holds |
| unit ComplexComparisonPartII C-1.6 | node; cusp; dual numbers | zero divisors; `(y/x)² = x`; nilpotent | holds |

## Suggested.lean

| declaration | context | README | result |
| --- | --- | --- | --- |
| `elementaryThreeForm`, `standardThreeForm`, `pullbackThreeForm` | no section variables, real bodies | §1.1 | determinant of coordinates; φ₀ (row above); `φ(h·, h·, h·)` |
| `wedge_curryLeft_pullbackThreeForm_eq_iff` | binders h, φ, hφ, G, c, hc explicit | §1.1, "The metric and the orientation" | same statement; true both ways |
| `g2`, `g2LieAlgebra` | none; closure fields proved | §1.2 | stabiliser and infinitesimal stabiliser |
| `g2_le_specialOrthogonalGroup`, `isCompact_g2`, `g2LieAlgebra_le_skew`, `finrank_g2LieAlgebra`, `isOpen_range_pullbackThreeForm_standardThreeForm` | none | §1.2 | each matches; none is one step from the pinned library (no compact G₂, no octonion automorphism group, at the pin) |
| `example : −1 ∉ g2` | proved | §1.2, second Check | one proved test of a kept definition |

Headline theorems: the four statements of the Summary. Linear G₂ is stated; the other three are
named in the module docstring with what each lacks, and I confirmed at the pin that there is no
definite or hyperkähler triple, no Todd class and no hyperkähler K3 surface. The elaborated type
of each declaration was compared with its README statement; no binder is lost. No `set_option`,
no `lemma`, no sorry'd data. No Lean was run in this pass.

## Supplier citations

Every citation of another roadmap on a Needs line, of the README and of the four added units, has
a row; each cited section was opened on main, under `Completed/` or at its open head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.2 | K3Surfaces §2.1 | yes | yes | `σ = ω_J + iω_K`, `IJ = K = −JI` |
| 4.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 | yes (open head) | yes | oriented triples at every point; §0.2 gives `J₁J₂ = ±J₃` |
| 4.2 | CalibratedGeometry §5.3 | yes | yes | |
| 8.4 | GeometricTopology §1.3 | yes | yes | |
| 8.4 | K3Surfaces §5.2 | yes | yes | the sphere `aI + bJ + cK` on the fixed smooth K3 |
| 9.1 | ComplexKahlerGeometry §§2.5, 5.5 and 6.1 | yes | yes | |
| 9.1 | CharacteristicClasses §3.2 | yes | yes | |
| 9.1 | AlgebraicTopology §§6.1 and 6.2 | yes | yes | C02 for what the first Check also uses |
| 9.3 | ComplexKahlerGeometry Layer 1 (its section on deformation equivalence) | the unit this package adds | yes | id 1.5 free on main (last unit 1.4) |
| 9.3 | ComplexKahlerGeometry §§6.3 and 7.3 | yes | yes | |
| 9.3 | SchemeAndStackFoundations §4.14 | yes | yes | |
| 9.3 | ComplexComparisonPartII §C-1.1 | yes | yes | |
| 9.3 | K3Surfaces §§1.1 and 2.1 | yes | yes | |
| 9.3 | K3Surfaces §3.1 | yes | yes | proper smooth holomorphic families, with SmoothBundlesConnections B1.5 |
| 9.7 | ComplexComparisonPartII Layer C-1 (its section on normal complex spaces) | the unit this package adds | yes | id C-1.6 free on main (last unit C-1.5); N01 |
| 9.7 | ComplexTori §1.1 | yes | yes | cited facts only |
| 5.3, 6.2 | SpinGeometry Layer 4 (its section on spin diffeomorphisms) | the unit this package adds | yes | id 4.5 free on main (last unit 4.4a) |
| 6.1, 6.2 | RiemannianGeometry Layer 1 (its section on the Riemannian holonomy group) | the unit this package adds | yes | id 1.4 free on main; its §1.2 states the parallel-transport characterisation, its §1.3 the constant-scaling law and local isometries |
| 3.1 | PositiveMass §0.1 | yes | yes | decay for `|α| ≤ 2`, `FiniteEndedAE` |
| 8.2 | IntegralLattices Layers 0 and 5 | yes | yes | Layer 0 is the Tau Ceti carrier, which allows a radical |
| 1.3 | CalibratedGeometry §5.3 | yes | yes | `|Ω(u)| = 1` on unitary frames, Ω parallel |
| 1.4 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (open head) | yes | the matrix Q with `2Q_ab μ`, volume `det(Q)^(1/3)μ`; no orientation sign there, which §1.4 adds |
| 2.1 | CalibratedGeometry §§4.3 and 5.3 | yes | yes | Kähler manifolds; Calabi–Yau n-folds with a parallel holomorphic volume form |
| 2.1 | ComplexKahlerGeometry §6.1 | yes | yes | local Kähler and curvature identities |
| 2.1 | RiemannianGeometry §1.1 | yes | yes | curvature identities |
| 2.2 | RiemannianGeometry §1.3 | yes | yes | warped products and constant scaling |
| 2.2 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes (open head) | yes | the cone metric, `coneDist` with `min(π, d)` |
| 2.2 | ComplexKahlerGeometry §6.1 | yes | yes |  |
| 2.3 | CalibratedGeometry §5.3 | yes | yes |  |
| 3.1 | HopfRinow Layer 3 | yes (Completed) | yes | the Hopf–Rinow equivalence, for completeness |
| 3.2 | ComplexKahlerGeometry §6.1 | yes | yes |  |
| 3.2 | PositiveMass §0.1 | yes | yes | the weighted decay convention of §3.1 |
| 3.2 | HopfRinow Layer 3 | yes (Completed) | yes |  |
| 3.3 | CalibratedGeometry §5.3 | yes | yes |  |
| 3.4 | MinimalModelProgramDictionary §6.2 | yes (open head) | yes | the resolved conifold, `x = as, y = bt, z = at, w = bs` |
| 3.4 | CalibratedGeometry §4.3 | yes | yes |  |
| 3.4 | ComplexComparisonPartII §C-1.1 | yes | yes | scheme analytification |
| 5.1 | SmoothBundlesConnections §B2.5 | yes | yes | frame bundles and reductions of the structure group |
| 5.1 | DifferentialGeometry §§0.3 and 0.4 | yes (bold labels 0.3, 0.4) | yes | rough forms and pullback; bundled smooth forms |
| 5.2 | DifferentialGeometry §§0.4 and 1.1 | yes (bold labels 0.4, 1.1) | yes | bundled forms and the exterior derivative |
| 5.3 | ComplexKahlerGeometry §5.3 | yes | yes | the Fréchet topology on smooth sections |
| 5.3 | GeometricTopology §3.1 | yes | yes | the topological group `Diff(M)` |
| 6.1 | SmoothBundlesConnections §§B3.3 and B5.2 | yes | yes | the Levi-Civita connection induced from the frame bundle; based and restricted holonomy |
| 6.2 | ComplexKahlerGeometry §5.3 | yes | yes |  |
| 6.2 | GeometricTopology §3.1 | yes | yes |  |
| 7.1 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.2 | yes (open head) | yes | definite triples; hyperkähler triples on oriented four-manifolds |
| 7.1 | K3Surfaces §2.1 | yes | yes |  |
| 7.1 | DifferentialGeometry Layer 1 | yes | yes | the exterior derivative, for closed forms |
| 7.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (open head) | yes |  |
| 8.1 | ComplexComparisonPartII §§C-1.1 and C5.4 | yes | yes | analytification; integration over analytic cycles and the Chern normalisation |
| 8.1 | ComplexKahlerGeometry §4.1 | yes | yes | holomorphic bundles and their sections |
| 8.1 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods |
| 8.1 | K3Surfaces §2.1 | yes | yes |  |
| 8.2 | K3Surfaces §2.1 | yes | yes | the integral cup lattice and markings |
| 8.2 | Completed/IntegralLattices Layer 1 | yes (Completed) | yes | finite quadratic forms |
| 8.3 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.3 | yes (open head) | yes | rotation of a triple by `A ∈ SO(3)`; the twistor sphere |
| 9.2 | ComplexKahlerGeometry §5.5 | yes | yes | complex-coefficient integration and de Rham cohomology |
| 9.2 | AlgebraicTopology §§6.1 and 6.2 | yes | yes | universal coefficients in §6.1; products in §6.2 |
| 9.2 | K3Surfaces §2.1 | yes | yes | the n = 1 comparison with the cup lattice |
| 9.5 | IndexTheory §7.3 | yes | yes | Hirzebruch–Riemann–Roch on compact complex n-folds, no Kähler condition |
| 9.5 | CharacteristicClasses §§3.2 and 6.1 | yes | yes | Chern classes; the Todd sequence in §6.1 |
| 9.6 | EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2 and F.6 | yes | yes | proper and smooth base change, cospecialisation in F.2.3, ℓ-adic limits in F.4.2, trace and cycle classes in F.6 |
| 9.6 | ComplexComparisonPartII §C6.6 | yes | yes | the Artin comparison, integral and rational |
| 9.6 | ComplexComparisonPartII §C-1.1 | yes | yes |  |
| 1.4 | SmoothBundlesConnections B3.3 and SmoothBundlesConnections B5.2 | yes | yes | Needs of the unit added to RiemannianGeometry |
| 1.5 | SmoothBundlesConnections B1.5 | yes | yes | Needs of the unit added to ComplexKahlerGeometry: Ehresmann's theorem for proper surjective submersions onto a connected base |
| C-1.6 | ComplexKahlerGeometry K3 (§3.4) | yes | yes | Needs of the unit added to ComplexComparisonPartII: the convergent germ rings are factorial domains |
| 4.5 | SpinGeometry G4.2 and SpinGeometry G4.4 | yes (its own §§4.2 and 4.4) | yes | Needs of the unit added to SpinGeometry |

## Checks run

- Dependency check: `depcheck: 134 roadmaps, 645 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED
  line). It read the citations of HyperkahlerAndQuaternionKahlerGeometryDictionary,
  LengthSpacesAndPointedLimitsDictionary and MinimalModelProgramDictionary against the heads of the
  open pull requests that add those roadmaps.
- The two citations the citation search found nowhere (SpinGeometry §4.5, ComplexKahlerGeometry
  §1.5) are units this package adds.
- Ownership: the READMEs on main, under `Completed/` and at the 136 open heads were searched for
  G₂-structures, the Beauville–Bogomolov–Fujiki form and Fujiki constant, hypersymplectic
  structures, twisted connected sums, Lagrangian fibrations, the Riemann–Roch polynomial,
  K3^[n]-type, asymptotically conical and cylindrical metrics, Calabi–Yau and Kähler cones,
  deformation equivalence, normal complex spaces, the holonomy group and spin diffeomorphisms. No
  second owner: the hits are uses in prose (HyperkahlerAndQuaternionKahlerGeometryDictionary names
  this roadmap's objects as outside its scope; SeveralComplexVariablesDictionary, FourManifolds and
  TangentialBordism use a notion without defining it).

## Verified sound

- Declarations read: 11 of 11. Targets read: 31 sections, the Conventions and 4 supplier units,
  every line.
- Checks tested: the 94 bullets under **Checks.** in the README and the 14 of the units were read;
  those carrying a computation were recomputed (record above). None false, none vacuous.
- Locators verified in this pass, read at their place: CH13 Examples 4.1, 4.4 and 4.5; CGN25 Section
  2.1 and Definitions 2.2 and 2.3; CHNP15 Definitions 2.11, 2.12, 2.29, 2.31, 2.32, 3.3 and 3.5, Lemma
  3.6, eq. (3.10); CH24 Definitions 1.3 and 1.4, Remark 1.5; Huy99 1.1 and 2.2; DHMV24 Section 2.1,
  eqs. (3)–(5), Section 3 opening; HHN15 Definition 1.1; Nor23 eqs. (1.4)–(1.7), Definition 1.8,
  Theorem 1.9, Construction 1.10; Liu24 Definition 2.1; Cha16 Definition 2.3 and Theorem 2.4; FY17
  Lemma 2.2. 34 items, none fails.
- Library names: every declaration of the two contract lists ("From Mathlib", "From Tau Ceti") and
  those the units name were found at the pins by name, among them the wedge with its two-term
  determinant normalisation, `Orientation.formHodgeStar`, `TauCeti.SmoothForm.IsClosed`,
  `TauCeti.Diff`, `TauCeti.Diffeotopy` with `trans` and `symm`,
  `TauCeti.ComplexAnalyticSpace.ofManifold`, `TauCeti.OrthonormalFrameBundle` and
  `TauCeti.IntegralLattice.k3Lattice`.
- Policy: the pull request changes only the package folder; no gap, no process words, no
  pull-request number, no machine path in the README, the Lean file, the units or the manifest.
- Filed text: 22 sections compared; departures: none. (One target, board issue 41467.) The rows
  `corrected:` of the earlier reports (§§4.2, 6.1, 7.2, 8.4, 9.3) correct statements false as filed
  and stand; the round 1 repair touched seven filed sections and kept each (§9.7 now uses the filed
  wording "σ restricts to zero"). The filed need SchemeAndStackFoundations §5.8 for
  Riemann–Roch is kept as the comparison of §9.5 beside IndexTheory §7.3, which is the owner of
  the statement on compact complex manifolds that the filed section asks for.

## Not verifiable

- CdlO90: uncertified, text not held; §3.4's facts that rest on it are also cited to CH13, Example
  4.4, which I read.
- CVZ24, KR24, SZ24, Mat99, Mat00, Mat01, MSYZ25, Kov03, LZ26 and Bry05 were not reopened in this
  pass; their locators were verified in round 1.
- Journal volumes and years were taken from the filed DOIs and the README, not from publisher pages.
- Whether `Suggested.lean` elaborates was taken from the elaborated types supplied with the file
  and from the repair's report; the file did not change in the repair.

## Source issues

- **Gap** in CGN25 at Section 2.1, first paragraph: the source says a triple of closed 2-forms with equal nowhere-zero squares and vanishing mixed wedges has `ω_J + iω_K` holomorphic for I; it should also ask that the triple be oriented (`IJ = K`), since `(ω_I, ω_J, −ω_K)` satisfies the relations; affects nothing.
- **Error** in FY17 at Lemma 2.2, printed page 5: the source says the 3-form on `X × T³` is a G₂-structure exactly when the triple spans a maximal definite subspace; it should also require the triple to be positive, since `(ω_I, ω_J, −ω_K)` gives signature (3, 4); affects a stated result.
- **Misprint** in CHNP15 at eq. (3.10): the source says the gluing map sends t to `T + 1 − t` on the region `T < t < T + 1`, which that map carries to (0, 1); it should be a reflection of the gluing region onto itself, such as `2T + 1 − t`; affects nothing.

## For the human reviewers

- Licence: CdlO90 (Nuclear Phys. B 342, 1990) is recorded as uncertified and cited by pages only; the README says so in its References.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c2d1079527e4badf4ec2cd6a77571ec57d898e02", "job": "RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
