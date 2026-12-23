<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43469#issuecomment-7978468247 -->
Red team round 2 pass a (claude) of 35f77c9

Verdict: needs_changes

**Source independence:** 14 passages compared with 6 sources (CW, KMOS07, Man03, GR24, CHLS07, GPS20), none shared beyond what the mathematics forces (closest: the index-pair conditions of §10.1 beside Man03 §5 and the group `Γ_H` of §2.4 beside GR24 §1.2, lists of conditions in the forced order); largest share KMOS07, 31 of 246 locators; contents compared with KMOS07 §4: independent (§§8.1–8.3 have no counterpart, its §§4.3, 4.4, 4.6 have none here, the functional precedes the blow-up here, and the remaining order is forced by the needs lines of §§9.1–9.3).

**Research link:** Layers 1–3 state the capacities and embedding functions of Abbondandolo–Benedetti–Edtmair (2025), Haim-Kislev–Ostrover (2026) and McDuff–Siegel (2025); Layers 5–6 the fillings and merodromies of Casals–Gao (2024); Layers 8–10 the monopole groups and homotopy types of Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Kang–Park–Taniguchi (2026). Rests on the README's references and the texts opened.

**Scope:** mainstream mathematics — headlines in Artstein-Avidan–Ostrover, IMRN 2014, Haim-Kislev, GAFA 29 (2019), and Kronheimer–Mrowka–Ozsváth–Szabó, Ann. of Math. 165 (2007). Venues from the README's references; Manolescu, Geom. Topol. 7 (2003), verified from its running head. No cited author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The volume of a symplectic manifold, which defines the volume constraint and full fillings, is given no owner, and the pinned Tau Ceti has it

   An implementer of §3.1 or §3.2 is not told which object `vol X` is, and the one reading the
   needs lines offer is wrong. Convention 4 (line 58) defines the volume as `∫ ωⁿ/n!`, §3.1 (line
   494) uses `vol X = ∫ ω²/2` for an arbitrary symplectic four-manifold of finite volume, §3.2 uses
   `vol(D, s ω_D)` and `vol M`, and the needs lines of §§1.1 and 3.1 cite Mathlib's
   `MeasureTheory.volume`, which is Lebesgue measure on `ℂⁿ` and says nothing about a manifold. The
   integral of a top form that the library and DifferentialGeometry §5.2 provide
   (`TauCeti.integralTopForm`) is, as that section says, "zero unless `ω` is compactly supported":
   for the README's own first example, the open ball `X = E(1, 1)` taken as a manifold, `ω₀²/2` is
   not compactly supported, so that reading gives `vol X = 0` in place of `1/2`, and the volume
   constraint `c_X(x) ≥ (x/(2 vol X))^{1/2}` loses its meaning. The filed text (board issue 41461,
   "Infinite staircase", its Needs) cites DifferentialGeometry for the symplectic volume; the README
   carries no citation for it at all.

   The object exists at the pin: `TauCeti.SmoothTwoForm.liouvilleMeasure σ n`
   (`TauCeti/Geometry/Symplectic/Manifold/LiouvilleMeasure.lean`), the measure `|σⁿ/n!|`, with the
   three facts the Checks of §§3.1–3.2 use: an embedding pulling `τ` back to `σ` carries the measure
   of `σ` to the restriction of that of `τ` (`MeasurableEmbedding.map_liouvilleMeasure`), `r • σ`
   multiplies it by `|r|ⁿ` (`TauCeti.SmoothTwoForm.liouvilleMeasure_smul`), and for the standard form
   on `ℂ^ι` it is Lebesgue measure
   (`TauCeti.SymplecticForm.liouvilleMeasure_constSmooth_stdSymplecticForm`). It is absent from the
   paragraph "Tau Ceti already has …" of the scope section and from the supplier contracts.

   The smallest repair: in Convention 4, say that the volume of `(M, ω)` is the total mass of
   `TauCeti.SmoothTwoForm.liouvilleMeasure ω n`, which on `ℂⁿ` is Lebesgue measure by the third
   declaration; add the definition to the needs lines of §§3.1 and 3.2 (the Mathlib entry stays for
   `ℂⁿ`), to the list under "From Tau Ceti" and to the scope paragraph; and let the first Check of
   §3.1 and the third of §3.2 name the embedding and scaling facts. Tested on the instance above:
   for `X = E(1, 1)` the restricted Lebesgue measure has mass `1/2`, the bound reads
   `c_X(x) ≥ √x`, and `x/2 ≤ λ² · ½` is the README's Check. The row for "Infinite staircase" in the
   table of the filed text then reads `cited:` the Tau Ceti declaration, for the filed
   "DifferentialGeometry (symplectic volume)".

**Summary.** One finding (P2), two small corrections, one format note. Every finding and
correction of round 1 is repaired at this head, and the repairs introduced no error that I could
find. The two Lean theorems are true as typed, every cited supplier section and pinned
declaration exists where it is cited, and the dependency and section checks are clean. The
finding is new to this round: the volume of a symplectic manifold, on which Layer 3 rests, is
given no owner, although the pinned Tau Ceti has it.

## Round 1, finding by finding

- **Pass a, F01 (the name "infinite staircase" in §3.3): repaired.** §3.3 now reads "The function
  `c_X` **has an infinite staircase** if on some bounded interval it is piecewise linear with
  infinitely many corners, its pieces alternate between up-sloping and horizontal segments, and the
  corners accumulate at a single point `a_acc`", and CGHMP Definition 1.2 stands beside it as "an
  infinite staircase in CGHMP's sense". The second Check is the filed Check 3. I opened MSi25 §1.2b
  (MSi25 lines 191–218): it speaks of an infinite staircase with an accumulation point and of outer
  and inner corners, as the new sentence says. Model recomputed: rise `½ + ⅛ + ⋯ = ⅔`, limit `5/3`.
- **Pass b, F01 (existence of surgery data in §6.2): repaired.** The paragraph now opens "The
  section states, to be proved: surgery data exist for every `L`-compressing disk `D` that meets the
  closure of `L` only in `γ`", with the two steps and their routes. I checked the new mathematics:
  `T_pD + T_pL = (T_pγ)^ω` (both are Lagrangian and contain `γ̇`, and they meet in a line); the
  Darboux coordinates (`dI₂ ∧ d(θ₁ + θ₂) + d(I₁ − I₂) ∧ dθ₁ = dI₁ ∧ dθ₁ + dI₂ ∧ dθ₂`); the
  fibration of `T*(ℝ × S¹)` over the conormal bundle `N = {s = 0, p_θ = 0}` by the planes
  `{θ, p_s constant}`, which are Lagrangian and whose union over the circle contains the zero
  section, as the second fibre translation needs; `(|x|² + |y|²)² = 4µ² + 4|π|²`; and the tube
  estimate `∫ dA/|w| ≈ 2η(1 + log(ε/η))`. The closure hypothesis is needed and its
  counterexample is correct. CotangentLagrangian §4.5 states the germ with prescribed derivative
  along a compact boundaryless `Q`, which the circle `γ` is.
- **Pass b, F02 (two filed citations): repaired.** The needs line of §5.5 lists
  SymplecticFieldTheory §6.1, and its last Check makes the comparison (recomputed on the unknot:
  `ε(t) = −1`, `ε(a) = 0` kill `2a²` and `1 + t^{−1}`; the ungraded `ε(a) = 1` sends `[a, a]` to
  `2`). §5.2 has the sentence on CombinatorialHeegaardFloer §3.11, which exists on main and states
  the bidegrees through the two numbers.
- **Small corrections and notes of round 1: all applied**, except pass a's N02, which the repair
  kept with a reason that holds (HeegaardFloer §4.6f does state the ball, the cylinder and the
  form). §2.5 scaling Check: "with the cited fact that this radius does not change the pseudo-index
  (EH90)"; recomputed `sξ ∩ h_s(S⁺) = s(ξ ∩ h(s^{−1}S⁺))`. §2.1: "`C¹` on each of finitely many
  closed intervals covering a period". §1.5: "vanishes on a nonempty open subset of `U`", which is
  the field `exists_isOpen_eqOn_zero` of `TauCeti.IsHZNormalized` at the pin. §2.5: "GH18 §1, (1.3)
  and Example 1.8 (1.12)" (GH18 lines 129, 260, 287). §4.3: "the trivialization whose section
  `s_{τ′}` is `z` times the product one gives `1`". §5.5: "every homogeneous `x` with `|x| ≠ 0`".
  §1.1 defines `B̄(r)` and `P̄(a)`. §6.3 writes `ℰ`. Layer 10's Dependencies say "Layer 8".

## C01 — The module docstring of `Suggested.lean` says that the connection induced on a determinant line is not at the pins; it is

The first "not statable" item ends "so the spinor bundle of a three-dimensional `Spinᶜ`
structure, and the connection induced on a determinant line, are not at the pins". The first half
is right: `TauCeti.SpinCStructure.halfSpinorBundle` takes `SpinCStructure F E 4`. The second is
not: for a principal `Spinᶜ(n)`-bundle in every rank `n`, a connection form induces a covariant
derivative on the determinant line (`TauCeti.AssociatedBundle.covariantDerivative` on
`CliffordAlgebra.spinCGroup.detLineBundle n hQ P`), and
`CliffordAlgebra.spinCGroup.covariantDerivative_add_mpullback_proj_realDetLiftForm_apply`
(`TauCeti/Geometry/Manifold/VectorBundle/SpinC/Connection.lean`) computes its change by `i a`,
with the change `i a/2` on rank-four spinors beside it. The conclusion stands, since the
functional needs the three-dimensional spinor bundle and its Dirac term. Write that the missing
carrier is the three-dimensional spinor bundle with its Clifford multiplication, and that the
induced connection on the determinant line exists only in the principal-bundle form. The same
declarations are the library's form of the second Check of §8.2 ("`B^t` changes by `2b`"), and
§8.2 and the scope paragraph would be more exact for naming them.

In the same sentence "the half-spinor bundles of rank four" reads as bundles of rank four; they
are the rank-two half-spinor bundles of a rank-four structure, as §8.2 says.

## C02 — The triple `(Σ^{−V^0_λ} I^µ_λ, 0, n(Y, s, g))` of §10.3 is not an object of the category as §10.2 defines it

§10.2 takes objects `(X, q)` with `X` a pointed `G`-space, and the first entry of the displayed
triple (line 1823) is a formal desuspension. Man03 §6 (printed p. 907) can write it because it
first agrees that a triple whose first entry is an object `(X, m, n)` means `(X, m + m′, n + n′)`;
§10.2 does not state that convention. Either state it in §10.2, or write the object out: with
`V^0_λ = ℝ^a ⊕ ℂ^b` (forms and spinors), the first Checks of §10.2 give
`SWF(Y, s) = (I^µ_λ, a, b + n(Y, s, g))`.

## N01 — §3.3 calls a function with infinitely many corners on a bounded interval "piecewise linear"; one clause ("piecewise linear on every compact subinterval that avoids `a_acc`") would say what is meant.

## Declarations of `Suggested.lean`

| declaration | section and context | binders | README | values computed |
|---|---|---|---|---|
| `closedEllipsoid` (def) | Layer 1, no variables | `{ι} [Fintype ι] (a : ι → ℝ)` | §1.1 | `n = 1`, `a = π`: `‖z‖² ≤ 1`, the unit disc, area `π` |
| `IsGeneralizedClosedCharacteristic` (structure) | section `ClosedCharacteristics`, `{ι} [Fintype ι]` | `K γ T`, six `Prop` fields | §2.1 | unit disc, `γ = e^{2πit/T}`: `γ̇ = I • v`, `v = (2π/T)γ`, `Re⟪v, y − γ⟫ ≤ (2π/T)(‖y‖ − 1) ≤ 0`; reversed loop: `v = −(2π/T)γ`, at `y = 0` the pairing is `+2π/T`: excluded |
| `closedCharacteristicAction` (def) | same | `γ T` | §2.1 | `−(I • deriv γ) = v`; `½ · T · (2π/T) · 1 = π` |
| `ehzCapacity` (def) | same | `K` | §2.2 | `sInf`; on `Ē(1, 2)` the set lies in `{1, 2, 2, 3, …}` and contains `1` |
| `exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid` | same | `ha` explicit; `hγ` | §2.1 | normal cone at a boundary point is the ray of `∇q`; `Re⟪∇q(z), z⟫ = 2q = 2`, so the action is `σ(T) = ∫₀ᵀ s`; `s ≤ ‖γ̇‖/min‖∇q‖` is integrable; `z_j(T) = e^{2πiσ(T)/a_j} z_j(0)` and periodicity give `σ(T) ∈ a_j ℤ` for `j` with `z_j(0) ≠ 0`; `σ(T) = 0` would make `γ` constant; `ι` empty: the frontier is empty, vacuous. True as typed |
| `ehzCapacity_closedEllipsoid` | same | `[Nonempty ι]`, `ha` | §2.2 | coordinate circle of `j₀`: `‖z‖² = a/π`, `v = (2π/a)γ = ∇q(γ)`, action `½ · a · (2π/a)(a/π) = a`; lower bound `m a_j ≥ min a`; `⨅` over a finite nonempty type is the minimum. True as typed |

Neither theorem follows from one library lemma; nothing is padding. The elaborated types supplied
with the package agree with these readings; no declaration has lost a binder (the two theorems
carry `ha`, and the second `[Nonempty ι]`, in their own signatures). No Lean was run in this pass.
Headlines: the README's Summary names three; the first is stated, the other two are named in the
docstring with what they lack (C01 corrects one clause of the reason, not the conclusion). No
`set_option`, no sorry'd data, no `lemma`; four Mathlib imports.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions 1–2 | `ω₀(1, i)`; `H = π‖z‖²` | `Im(1̄·i) = 1`; `X_H = −J∇H = −2πi z`, period `1` | agree | none |
| Convention 4, §§3.1–3.2 | `X = E(1, 1)` as a manifold | Lebesgue mass `½`; compactly supported top-form integral `0` | no owner cited | S01 |
| 1.1 | `(1, 2)`; ball; cylinder | `1, 2, 2, 3, 4, 4`; `⌈k/n⌉πr²`; `kπr²` | agree | none |
| 1.4 the capacity `d` | bounded/unbounded pairs; `∅` | `c_Z ≤ 2c_Z` in the mixed case; `d(B) = π`, `d(Z) = 2π`, `d(E(a)) = min a_j`; `d(∅) = 0` | 1-normalized, not normalized | none |
| 1.5 | `F = f(π‖z‖²)`; annulus | `X_F = 2πf′(y∂_x − x∂_y)`, period `1/|f′|`; `c_HZ(A) ≤ 4π < ∞` | agree; the pinned predicate extends `IsHZNormalized` by the two further conditions the README lists | none |
| 2.1 | ball, ellipsoid, polydisc face, linear symplectic `A` | `πr²`; `T`; `π`; `J A^{−T} = A J` from `AᵀJA = J` | agree | none |
| 2.3 | free orbit; sphere of `ℂᵏ`; `S¹/(ℤ/2)` | `1`; `k`; `1` over `ℚ`, `∞` over `ℤ` | agree; GR24's convention is one less (GR24 line 93) | none |
| 2.4–2.5 | mode `k`; scaling; ball | `−Jẋ = 2πk x`, `πk‖x_k‖²`; `A_{H_s}(sx) = s²A_H(x)`; `⌊(k+n−1)/n⌋π` (CHLS07 line 294) | agree | none |
| 3.1–3.4 | `c_X(1)`; MS12; `P(1, 1)`; model stairs | `1/w(X)`; `c(a) ≥ √a`; ball volume `≤ ½ < 1`; `5/3`, outer corners `2 − 2^{−k−1}`, `k` even | agree | N01 |
| 4.1–4.3 | `z^d` on the disc; change of trivialization; `S¹ × S²` | `d`; `+Σ m_i d_i − Σ n_j e_j`; empty | agree | none |
| 5.1–5.3 | unknot; triple point; base point; `(x₀ + t³, y₀ − t)` | `y = ∓3x(1 − x²)^{1/2}`, `(f₊ − f₋)″(0) = −6`; `2, 4, 2`; `m(t⁻) − m(t⁺) = U − D = −2ρ`; `z = z₀ + y₀(x − x₀) − ¾|x − x₀|^{4/3}` | agree | none |
| 5.4–5.5 | `|t|` odd; odd `a`; unknot | `∂(ta − at) = −t∂a − (∂a)t`; `2a² = 0`, `a² ≠ 0` mod 2; `ε(t) = −1` | agree | none |
| 6.2 model | `X = (−ix, iy)` at `(1, 0)`; balanced graphs; mirror | `ι_Xω₀(1, 0) = Im(i) = 1 = dµ(1, 0)`; `d(½|w| dθ) = ½|w|^{−1}dA`; period `πε`; windings `−1` on `Ω₁`, `+1` on `Ω₂(s)`; mirror integral `< 0` | agree | none |
| 6.2 existence | `L` accumulating at an interior point of `D`; assembly | no data; `(π, µ)` proper, `Ψ^{−1}(D) = A_{δ₊}` by injectivity | statement consistent | none |
| 6.3 | disc with two marked points; triple `(L, ∂L, P)` | `H̃₀` of two arcs `= ℤ`, `A_η = v₁/v₂`; `H₀(∂L, P) = 0`; rank `b + t − 1` | agree | none |
| 7.1–7.2 | `ℂⁿ`, `T*M`, `T*ℝ`; energy | `ι_Zω₀ = λ₀`; `ι_{p∂_p}(dp ∧ dq) = p dq`; backward flow of a domain reaches the zero section; `Σ_j (f_{j−1} − f_j)(x_j)` | agree | none |
| 8.2–8.4 | `(e₁e₂e₃)²`; gauge change; variation | `(e₁e₂)²e₃² = 1`; `¼∫h ∧ (2F₀ + dβ) = ½∫h ∧ F₀`, `½(2πi)(−2πi) = 2π²`; `−¼∫c ∧ 2F = ½⟨c, ∗F⟩` | agree with KMOS07 §4.2 (KMOS07 line 805) | none |
| 9.1–9.2 | two eigenvalues; normal operator | `ψ → φ₁` at `−∞` for `λ₁ > λ₂` (KMOS07 Example 4.4.1 agrees); kernel `0`, cokernel `1` for `λ₁ > 0 > λ₂`; invertible for both positive | agree | none |
| 9.3–9.4 | matrices; `S³`; completion | entry by entry with KMOS07 lines 1165–1221; gradings `≥ [ξ₋]` and `≤ [ξ₋] − 1`, `j = 0`; countable against uncountable | agree | none |
| 10.1–10.2 | linear flow; Manolescu's instance; `(V_i⁺ ∧ X, q + e_i)` | `N/L ≃ (V⁻)⁺`, `k = dim V⁻`; morphism sets as Man03 line 775; `(E⁺ ∧ X, 2 dim E, 0) ≅ (X, dim E, 0)` | agree | none |
| 10.3 | `V = ℝ`, `l = −1`; boundary condition; flat ball; `G_s` | index `S¹`, desuspended `S⁰`; inward operator `−D`, so no component of eigenvalue `≤ 0`, index `∫ + (η − k)/2` as Man03 (7); `D⁺(z^m v) = 0`; `(zg̃)^p = z^p c = 1` | agree; the displayed triple needs a convention | C02 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.3, 1.4 | HeegaardFloer §4.6f | yes | yes | ball, cylinder, `ω₀`; nonsqueezing |
| 1.2 | HeegaardFloer §4.1 | yes | yes | symplectic foundations |
| 1.5 | DGFloer §§6.0–6.1, 6.5 | yes | yes | |
| 1.5, 6.2 | HamiltonianReduction §§R1a.1, R1a.4 | yes | yes | under SymplecticGeometry on main |
| 2.1 | ConvexAnalysisAndDuality §3.7 | yes | yes | |
| 2.1, 2.4 | DGFloer §§6.1, 6.4 | yes | yes | |
| 2.2 | DGFloer §§7.4–7.5 | yes | yes | |
| 2.3 | GeneralizedCohomology §5.7 | yes | in part | Borel construction; rational coefficients come from AlgebraicTopology §2.1, as the text says |
| 2.3, 4.1, 4.3, 8.2 | CharacteristicClasses §§2.2–2.3, 3.0 | yes | yes | |
| 2.3, 4.1–4.2, 6.2–6.3, 8.1 | AlgebraicTopology §§2.1, 2.6, 6.4–6.5 | yes | yes | |
| 3.1–3.2 | (none for the volume of a symplectic manifold) | — | — | S01 |
| 4.2, 5.1, 6.1, 7.1 | ContactGeometry §§2.1, 4.1, 4.3, 5.3 | yes | yes | under SymplecticGeometry on main |
| 4.2–4.3 | EmbeddedContactHomologyDictionary §§1.3, 1.4, 3.1 | yes, at its open head | yes | directly before this roadmap in the merge order |
| 5.2 | CombinatorialHeegaardFloer §3.11 | yes | yes | comparison only |
| 5.4 | DGAInfinity §1.1; SymplecticFieldTheory §§0.3, 0.5 | yes | yes | |
| 5.5 | SymplecticFieldTheory §6.1 | yes | yes | augmentations `ε : A → ℚ` of a chain algebra; the section does not ask for a grading condition, which the comparison does not need |
| 6.1–6.2 | CotangentLagrangian §2.2 | yes | yes | |
| 6.2 | CotangentLagrangian §§1.4, 4.1, 4.5 | yes | yes | fibre translation by a closed form; relative primitive on a tube; germ along compact `Q` |
| 6.2 | CotangentLagrangian §4.2 | yes | in part | stated for compact `Q` without boundary; the route says so and uses the argument on a disk where the forms already agree near the boundary |
| 6.3, 8.3 | SmoothBundlesConnections §§B4.2, B5.2 | yes | yes | |
| 6.3 | ClusterAlgebras §§1.1–1.2 | yes | yes | |
| 7.1–7.2 | WrappedFukayaCategoriesDictionary §§1.1, 3.1, 4.1, 6.2 | yes | yes | §1.1 has the two Checks quoted |
| 7.1 | DGFloer §6.2 | yes | yes | |
| 7.2 | FukayaTheory §§2.1–2.2; HamiltonianFloerOperations §2.2; PseudoholomorphicCurveAnalysis §2.2; HeegaardFloer §5.2 | yes | yes | FukayaTheory's headings carry both `2.1` and `FK2.1` |
| 8.2, 8.4, 9.2, 10.3 | SpinGeometry §§3.1–3.3, 6.1, 6.3 | yes | yes | |
| 8.2, 10.3 | FourManifolds §4.1 | yes | yes | |
| 8.2 | SeibergWittenTheory §§1.2–1.4 | yes | yes | four-dimensional spinor bundles, Spinᶜ connections, curvature normalization |
| 8.3 | SeibergWittenTheory §§1.2, 4.1, 4.3 | yes | yes | §1.2 the positive spinor bundle restricted to a slice of the cylinder; §§4.1 and 4.3 are the four-dimensional Sobolev completions and global Coulomb gauge, cited as the counterparts of the three-dimensional ones stated here, which the section says |
| 8.4 | SeibergWittenTheory §1.4 | yes | yes | `c₁(L)_ℝ = [iF_A/(2π)]`; with `F_{B₀^t} = −2πi ϕ` of the third Check this gives `[ϕ] = c₁(s)`, as used |
| 8.5 | SeibergWittenTheory §10.1 | yes | yes | parametrized real blowup, four-dimensional |
| 9.2 | SeibergWittenTheory §1.2 | yes | yes | |
| 9.2–9.3 | HeegaardFloer §§2.2, 2.4 | yes | yes | |
| 10.2 | GeneralizedCohomology §§2.4, 5.1 | yes | yes | |

The five statements planned for suppliers are sections of this roadmap (§§4.1, 4.2, 8.1, 10.1,
10.2), each with a needs line and a sentence saying where it belongs; `additions.json` records
them with this roadmap as supplier; no gap wording remains. The pull request changes only the
package folder. No list of another roadmap's sections lacks its sign on a needs line or in a
Dependencies paragraph.

Dependency check:

    depcheck: 86 roadmaps, 346 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
    sections: 0 finding(s) against 50296bc5508d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Source independence: 14 passages compared with 6 sources (CW, KMOS07, Man03, GR24, CHLS07, GPS20), none shared beyond what the mathematics forces (closest: the index-pair conditions of §10.1 beside Man03 §5 and the group `Γ_H` of §2.4 beside GR24 §1.2, lists of conditions in the forced order); largest share KMOS07, 31 of 246 locators; contents compared with KMOS07 §4: independent (§§8.1–8.3 have no counterpart, its §§4.3, 4.4, 4.6 have none here, the functional precedes the blow-up here, and the remaining order is forced by the needs lines of §§9.1–9.3).

Research link: Layers 1–3 state the capacities and embedding functions of Abbondandolo–Benedetti–Edtmair (2025), Haim-Kislev–Ostrover (2026) and McDuff–Siegel (2025); Layers 5–6 the fillings and merodromies of Casals–Gao (2024); Layers 8–10 the monopole groups and homotopy types of Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Kang–Park–Taniguchi (2026). Rests on the README's references and the texts opened.

Scope: mainstream mathematics — headlines in Artstein-Avidan–Ostrover, IMRN 2014, Haim-Kislev, GAFA 29 (2019), and Kronheimer–Mrowka–Ozsváth–Szabó, Ann. of Math. 165 (2007). Venues from the README's references; Manolescu, Geom. Topol. 7 (2003), verified from its running head. No cited author is the pull request's author.

## Verified sound

- Declarations read: 6 of 6; both theorems recomputed (table above).
- Targets read: all 39 numbered sections with every Check, the Conventions, the scope section, the
  supplier contracts and the references; every line of the README and of the Lean file.
- Locators verified in the cached texts this round: 37, chosen first among those round 1 did not
  record: CW §4.6.1 and Definition 4.10; KMOS07 §§2.4, 4.1, 4.2, Examples 4.2.1 and 4.4.1,
  Definitions 4.4–4.6 and 4.12, Remark 4.5.1, Propositions 2.6 and 3.1, §4.7 (the maps `i, j, p`
  and the finite-dimensional model); Man03 Theorem 1 (printed p. 891), §5 with Theorem 4 and
  Proposition 4, §6 (printed pp. 907–910: the category, the cutoff, `n(Y, c, g)`, the warning on
  the normal), §9 (printed p. 917); GR24 §1.2; CHLS07 §2.3.1; GPS20 §2.2, Examples 2.2–2.3, §3.2;
  MSi25 §1.2b; GH18 (1.3), Example 1.8, (1.12); PT20 Lemmas 4.11–4.15 and §4.5 (headings).
- Checks tested: all 199 bullets read; those with computable content recomputed (rows above);
  none false, none vacuous.
- Sibling citations checked: 29 rows, every cited section id of 23 roadmaps resolved to its
  heading on main or, for EmbeddedContactHomologyDictionary, at its open head; the sections the
  repair added (CotangentLagrangian §§1.4, 4.1, 4.2, 4.5, 4.7; SymplecticFieldTheory §6.1;
  CombinatorialHeegaardFloer §3.11) read in full.
- Pinned declarations: all 24 Tau Ceti names and 6 Mathlib names of the README found in the files
  the supplier contracts give; `TauCeti.IsHZNormalized`,
  `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible` and
  `TauCeti.contractibleHZCapacity_annulus_eq_top` read against their glosses.
- Ownership: searched the pinned Tau Ceti by object for the symplectic volume (found: S01), the
  three-dimensional spinor bundle (absent) and the induced connection on the determinant line
  (found: C01). No roadmap on main or open head owns the objects of Layers 1–10 beyond those
  cited; the closest (WrappedFukayaCategoriesDictionary, EmbeddedContactHomologyDictionary) are
  cited for what they own.
- No process words, pull-request numbers, machine paths or extraction line numbers in the README
  or the Lean file.
- Filed text: 25 sections compared; departures: S01

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 are uncertified: the group property of `Γ_H`, the independence
  of the pseudo-index of the radius, Propositions 4 and 5 of EH90 and the integral signs of KM07
  Definition 22.1.3 were not read.
- KMOS07 was read in its arXiv version 2; the numbering of the published article was not compared.
- EN18, ENS02, Ng03, EHK16, CG24, STZ19, LM18, Lin18, KLMM26, Man16, KPT26, AAO08, AAO14, AK22,
  HK19, HKO26, ABE25, MS12, CGHMP, CGHM18 and Hut14 were not reopened this round; their locators
  rest on the two passes of round 1.
- No Lean was elaborated in this pass.

## Source issues

- **Misprint** in KMOS07 at §4.5, before Definition 4.4 and in Definition 4.6 (arXiv version 2, p. 19): the source says the moduli space from a to b is the stable manifold of a met with an unstable manifold; it should be the unstable manifold of a met with the stable manifold of b, as its next paragraph uses; affects nothing.
- **Misprint** in Man03 at §6, printed p. 907: the source says the cut-off field with the sign of l plus the projected c generates the flow; it should be its negative, the downward field whose trajectories §1 (p. 891) writes; affects nothing.
- **Misprint** in GR24 at §1.2: the source says the Fadell–Rabinowitz index is the largest exponent with nonzero power of the generator; it should be one more, so that the unit sphere of a k-dimensional complex space has index k; affects nothing.

## For the human reviewers

- **Licence.** The filed text gives the licence class of the sources as unknown; every text read is the arXiv copy recorded in `sources.toml`, and five works (EH90, FR78, Che02, HZ94, KM07) are cited by locator only.
- **Not tested.** GR24 and CW are cited from arXiv with no journal in the reference list; they carry cited remarks, not a headline fact.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "35f77c9df57b9a8c14632014761ad6494ad5584c", "job": "RT-SymplecticContactAndFloerTopologyDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
