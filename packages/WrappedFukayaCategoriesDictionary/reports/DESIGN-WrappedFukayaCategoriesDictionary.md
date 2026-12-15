# DESIGN-WrappedFukayaCategoriesDictionary: design report

## What the design covers

`design/README.md` and `design/plan.json` design the roadmap as 10 layers with 38 targets, 97
Checks and 2 gaps (`design_summary`: "10 layers, 38 targets, 97 tests, 2 gaps (2 for suppliers)").
It is a dictionary: each definition is stated in its general form, its sign is fixed by a computed
witness, and its elementary theory is proved. The research theorems of the census papers and every
holomorphic-curve construction are cited, never targets.

- **Floer strand, Layers 1–8.**
  - Layer 1: Liouville manifolds of finite type and their skeleta; the ideal contact boundary and
    cylindrical objects; functions α-linear at infinity; positive isotopies at infinity; mostly
    Legendrian and mostly Lagrangian subsets.
  - Layer 2: Weinstein manifolds and domains; Weinstein handles, cores and cocores; Liouville
    hypersurfaces, sutured domains and open books.
  - Layer 3: Liouville sectors with α-defining functions; inclusions; sectorial hypersurfaces and
    sectors with corners; products and stabilization; convex completion.
  - Layer 4: stopped Liouville manifolds and sectors; the relative skeleton; product stops.
  - Layer 5: Maslov coverings and graded Lagrangians; grading/orientation data; stable
    polarizations.
  - Layer 6: branes, Floer setups for stopped sectors, continuation elements, wrapping categories,
    the partially wrapped Fukaya category `W(X, 𝔣)` as a localization, linking disks and
    pushforward functors.
  - Layer 7: cylindrization of products and the Künneth functor.
  - Layer 8: Lefschetz fibrations in the exact Morse model (Seidel) and the Weinstein handle model
    (GPS24a), vanishing cycles and thimbles; Fukaya–Seidel categories.
- **Sheaf strand, Layers 9–10.**
  - Layer 9: stalks and sections with supports in the unbounded enhanced derived category;
    microsupport; `Sh_Λ(M)`; the inertia index of three Lagrangians; microstalks, normalized so that
    they give stalks on the zero section.
  - Layer 10: the Kashiwara–Schapira stack `μsh` as a `Cat∞`-valued sheaf; microsheaves on contact
    manifolds with stable normal polarizations and Maslov data; complex contact manifolds and
    complex microstalks; perverse microsheaves.

All 17 suppliers are on content main: DGFloer, ContactGeometry, CotangentLagrangian,
HeegaardFloer, FukayaTheory, HamiltonianFloerOperations, DGAInfinity, MorseTheory, CerfTheory,
GeometricTopology, CharacteristicClasses, AlgebraicTopology, EnhancedDerivedSheaves,
TopologicalSheafCohomology, GeneralizedCohomology, Hyperfunctions (comparison only) and
EtaleDualityAndPerverseSheaves. No supplier is an open pull request. No roadmap consumes this one
yet. `sources.toml` keeps its 16 keys. Only the `locator` and `cited_for` fields changed, to the
items cited and the sections that cite them.

### Departures from the triage, with reasons

- **Numbering.**
  - The triage's §1.1 (manifold, ideal boundary, cylindrical objects) and §1.2 (skeleton) become
    1.1 (Liouville manifolds and their skeleta) and 1.2 (the ideal contact boundary and cylindrical
    objects). The skeleton is part of the definition of a Liouville manifold of finite type, and
    the boundary is built from it.
  - Layer 3 is reordered: inclusions 3.2, sectorial hypersurfaces and corners 3.3, products 3.4,
    convex completion 3.5. The completion is glued along a boundary chart `F × ℂ_(Re≥0)`, a
    product of sectors, and for corners along `F × ℂ^k_(Re≥0)`, so products and corners come first.
  - The triage's §9.1 is split into 9.1 (stalks and sections with supports) and 9.2
    (microsupport). Its §§9.2–9.4 become 9.3–9.5.
  - The triage's §10.1 (sheafification of presheaves of ∞-categories) becomes the gap
    `cat-valued-sheafification` (below). Its §§10.2–10.5 become 10.1–10.4.
  - The triage's §7.1 (`A∞`-functors with two entries) becomes the gap
    `ainfinity-two-entry-functors` (below). Its §7.2 becomes 7.1. The triage had 39 targets, and
    the design has 38.
- **Verdier quotient.** The triage cited EnhancedDerivedSheaves E5:presentability.3 for the Verdier
  quotient in §10.1. That section concerns quotients of Ind-categories. §10.1 needs the stable
  quotient `C/D` of a small stable category by a full stable subcategory, which is
  GeneralizedCohomology §2.11. EnhancedDerivedSheaves E5:abstract.4 reaches the same statement
  through BordismFormalGroups F6.5, which applies G2.11. §10.1 applies it to `Sh(M)` as a small
  stable category in the next universe.
- **Suppliers dropped.**
  - LocalizationOfDGCategories §4 (open PR) and InfinityTopoi §8.2.2 (open PR #2270) were
    optional in the triage. DGAInfinity §7.3 supplies the `A∞`-quotient on main. The
    sheafification is placed on EnhancedDerivedSheaves. No open pull request is a supplier.
  - ComplexComparisonPartII §C6.1 covers finite local systems only. EnhancedDerivedSheaves E1.4
    supplies pullback and pushforward on the unbounded enhanced derived category.
  - Hyperfunctions §§3a.1–3a.3 work with ℂ-coefficients and `D⁺`, and nothing here uses the
    Fourier–Sato transform. Hyperfunctions §0.1 remains, as a comparison for §9.1.
  - LefschetzPencilsAndVanishingCycles (algebraic vanishing cycles) was a comparison only. No
    target needs it.
  - DGAInfinity §5.2 and §§7.1–7.2, ContactGeometry §4.4 and CotangentLagrangian §4.7 are not used
    by any target.
- **Suppliers added.**
  - GeneralizedCohomology §2.11, for the stable quotient.
  - HeegaardFloer §1.0a (stable manifolds of hyperbolic zeros), CerfTheory §3.1 (gradient-like
    fields) and MorseTheory §§1.2, 3.2 (critical Hessians and exhaustions), for 2.1.
  - DGAInfinity §4.1 (the bar construction).
- **HS26 §3.8 dropped.** The triage cited it for "the core of `W × ℂ` is `𝔠_W × {0}`". HS26 §3.8
  does not state a result about skeleta. The design proves the statement as a Check of 3.4 from the
  product flow.
- **GS26** appears only in Downstream consumers, since no target uses its statements.
- **No convention is attributed to KS90**, which could not be read. Conventions item 6 says only
  what Gui23 §1 says about it: KS90 writes microsupport for bounded complexes, and Gui23 states the
  theory for unbounded ones (and asks `k` to have finite global dimension, Gui23 §1.1).

## Catches recorded in the adversarial pass

1. **GPS24b Theorem 1.1 is `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`** (GPS24b line 271). The triage
   omitted both `Perf` and `op`. Fixed in the Summary and in Downstream consumers.
2. **The Weinstein core is mostly Lagrangian only when the critical cocores are properly
   embedded** (GPS24a §1.3, line 377). This is a generic condition. Without it, `𝔠^subcrit` need
   not be closed. The hypothesis was added in the Summary, §2.1, §2.2 and plan 2.1/2.2. The cocore
   is a cylindrical exact Lagrangian disc only when it is properly embedded. A T*S¹ Check: the
   unstable manifold of `(π, 0)` is the fibre `{θ = π}`, properly embedded, and the subcritical
   part `{(0, 0)}` is closed.
3. **The fibre of a Lefschetz fibration is a Liouville manifold**, not necessarily Weinstein
   (GPS24a footnote 5, line 572). Corollary 1.17 asks for a Weinstein fibre (line 546). §8.1
   follows the footnote, and GiP17 is cited for the Weinstein case.
4. **GPS24a Definition 1.7 asks `𝔣^crit ⊆ Y ∖ 𝔣^subcrit`** (line 357), with the lower-dimensional
   part of dimension `< n − 1` for `Y` of dimension `2n − 1`. §1.5 and plan 1.5 were corrected to
   this form.
5. **`SS(F) ⊆ 0_M` means locally constant cohomology sheaves** (Gui23 Example 1.2.3 (i), line
   507). The §9.3 Check was corrected, and `k_([0,∞))` is recorded as a non-example.
6. **Microstalks need `d_p`.** The shift `½(τ_φ + n)` without `d_p` also gives stalks on the zero
   section, but for `k_([0,∞))` at `(0, 1)` it is `½`, not an integer. §9.5 uses
   `½(τ_φ + n − d_p)` and records this as a Check.
7. **GPS20 Example 2.7 fixes `I` only up to sign** (GPS20 line 470). On `T*[0, 1]` with
   `ω = dp ∧ dq`, `C` is oriented by `−∂_p`. The lift `p` of the inward field has
   `dp(−∂_p) = −1`, so `−p`, the lift of the outward field, is the `1`-defining function.
8. **Hamiltonian sign.** With `ι_(X_H) ω = dH` (GPS uses `−dH`), `X_y = ∂_x` points into the half
   plane `x ≥ 0`, and GPS20's `X_y = −∂_x` points outward, as GPS20 states after Definition 2.4.
   Both are recorded in the Checks of 3.1.
9. **Tau Ceti's cotangent sign.** `TauCeti.CotangentBundle.symplecticForm` is
   `−d(liouvilleForm) = dq ∧ dp`, while Conventions use `λ = p dq`, `ω = dp ∧ dq`. With Tau Ceti's
   primitive `−p dq`, the directions of positive isotopies of a cotangent fibre reverse. This is a
   Check of 1.4.
10. **GPS24a (5.6) is not a cotangent model of `T*Q`** (GPS24a line 2585). It is the local model
    `T*(ℝ_s × Λ)` of a cylindrical Lagrangian `ℝ_s × Λ`, used for linking disks. The triage cited
    it for Weinstein structures on `T*Q`. §2.1 gives an explicit Weinstein structure on `T*S¹`
    instead, and §2.2 cites the handle models (5.4)–(5.5).
11. **Lyapunov is not enough.** Eli18's Lyapunov condition allows non-Morse `φ`. `φ = |z|⁴` on ℂ is
    Lyapunov for the radial field, but `dφ(Z) = 2|z|⁴` is not bounded below by `δ|Z|² = δ|z|²/4`
    near 0. 2.1 asks for Morse `φ` with the δ-inequality. On ℂⁿ with `φ = |z|²`, `δ = 4/17` works.
12. **CKNS indexing.** CKNS Definition 2.3 writes the dimension of a complex contact manifold as
    `2n + 1`, while Definition 6.12 uses `2n − 1`. §§10.3–10.4 follow 6.12. CKNS Definition 1.4
    states unshifted conditions on an exact complex symplectic manifold, a different normalization
    from Definition 6.12's `[−n]`. §10.4 uses 6.12 and says so.
13. **GPS24a Definition 12.2** asks for functions that are "linear near infinity", and Remark 12.13
    straightens them so that `α = 1`. §3.3 states it with a common `α`.
14. **GPS20 Definition 2.17** also fixes a normal form near the binding of an open book. §2.3
    records it as a choice, not as part of the notion.
15. **`Pr^L` stalks do not detect equivalences** (NS20 Remark 6.1, line 1127). Pulling back along
    `M^δ → M` is an isomorphism on `Pr^L` stalks of `U ↦ Sh(U)`. On global sections it gives
    `Sh(ℝ) → ∏_x Sh(pt)`, which is not an equivalence. So `μsh` is sheafified in `Cat∞`.
16. **Mathlib names.** At the pin, `sigPos` and `sigNeg` are declared at the root, outside the
    `QuadraticForm` namespace. The contracts give them so.
17. **Gui23 Theorem 1.3.8 is KS90 Theorem 6.1.2.** It was added to the KS90 locator.
18. **References.** The unverified venue "Astérisque 440" for Gui23 was removed. The venues of
    CKNS (Compositio 162, 2026), GS26 and HS26 (Duke 175, 2026) come from the manifest.

## Adversarial pass

Each target was tested on the instances below. Values were computed by hand from the definitions
in the stated conventions (`ω = dλ`, `ι_Z ω = λ`, `ι_(X_H) ω = dH`, `λ = p dq`, `σ = dξ ∧ dx`).

| Target | Statement tested | Instances | Computed values | Result | Change |
|---|---|---|---|---|---|
| 1.1 | Liouville manifold, skeleton | ℂⁿ, `λ = ½Σ(x dy − y dx)`; `T*Q`, Q closed; `T*ℝ`; symplectization of closed Y | `φ_t(z) = e^(t/2) z`, skeleton {0}; `φ_t(q, p) = (q, e^t p)`, zero section; fixed non-compact zero section; empty skeleton but points with s below min never enter X₀ | the last two are not of finite type | none |
| 1.2 | ideal boundary, cylindrical | ∂∞ℂⁿ; cotangent fibre; line {y = 1} ⊂ ℂ | S^(2n−1) with `½Σ(x dy − y dx)`; boundary `S*_q Q`; Z = ½(x∂_x + ∂_y), ∂_y-component ½ ≠ 0 | {y = 1} not cylindrical | none |
| 1.3 | α-linear at infinity | `|z|²` on ℂⁿ; `y` on ℂ; constant c | Z\|z\|² = \|z\|²; Zy = ½y, `X_y = ∂_x`, `[Z, ∂_x] = −½∂_x = (½ − 1)∂_x`; Zc = 0 ≠ αc | constants are affine (Tau Ceti) but not α-linear | none |
| 1.4 | positive isotopy | rotation of iℝ on ∂∞ℂ; cotangent fibre of `T*ℝ` | contact form ½dθ, anticlockwise positive; forms dx at p = +1, −dx at p = −1 | directions reverse with `−p dq` | catch 9 |
| 1.5 | mostly Legendrian/Lagrangian | n = 1; axes in ℂ; closed disc | lower part empty, so closed discrete; {0} ∪ {1/k} fails; axes: Lagrangian off 0 plus a point; disc interior 2-dimensional | `𝔣^crit ⊆ Y ∖ 𝔣^subcrit` | catch 4 |
| 2.1 | Weinstein manifold | ℂⁿ with `\|z\|²`; T*S¹ with `Z = ε sin θ ∂_θ + p(1 − ε cos θ)∂_p`; `\|z\|⁴` | `dφ(Z) = \|z\|²`, `\|Z\|² = ¼\|z\|²`, `\|dφ\|² = 4\|z\|²`, δ = 4/17; `ι_Z ω = p(1 − ε cos θ)dθ − ε sin θ dp = λ`, zeros (0,0) index 0, (π,0) index 1, unstable manifold {θ = π}; `2\|z\|⁴ < δ\|z\|²/4` near 0 | Morse needed; core mostly Lagrangian needs properly embedded cocores; ideal boundary of T*S¹ is two circles | catches 2, 10, 11 |
| 2.2 | handles, cores, cocores | `Z = 2x∂_x − y∂_y` on (ℝ², dx∧dy); T*S¹ at (π, 0) | `λ = 2x dy + y dx`, `dλ = dx∧dy`, `dφ(Z) = 4x² + 2y²` for x² − y²; core y-axis, cocore x-axis; cocore tangent to ∂_p | holds | properness hypothesis |
| 2.3 | Liouville hypersurface, open book | page of the open book of S³ with binding {z₂ = 0}; codisc bundle of a Legendrian | `α = ½(x₁dy₁ − y₁dx₁)`, `dα = dx₁∧dy₁`, radial field outward at \|z₁\| = 1; skeleton Λ | binding normal form is a choice | catch 14 |
| 3.1 | Liouville sector | ℂ_(Re≥0); T*[0, 1]; T*[0, ∞) | N = ∂_x, C = ∂_y (ω(∂_x, ∂_y) = 1), I = y with dI(C) = 1, ZI = ½I; C = −∂_p, `dp(−∂_p) = −1`, `Z(−p) = −p`; zero section fixed and non-compact | `−p` is the 1-defining function; GPS sign of `X_y` | catches 7, 8 |
| 3.2 | inclusion | identity; `T*Q₀ ↪ T*Q₁` | `TauCeti.isExactLiouvilleEmbedding_id`; f = 0, closed image | holds | none |
| 3.3 | sectorial collection, corners | ℂ_(Re≥0) × ℂ_(Re≥0) | C₁ = ∂_(y₁), C₂ = ∂_(y₂), `dI₁(C₂) = 0`, `{y₁, y₂} = 0`, both ½-linear | common α, "linear" straightened | catch 13 |
| 3.4 | products, stabilization | X = ℂ_(Re≥0) with I = y + g, g a bump on ∂X, Y = ℂ; W × ℂ | `Z(I∘pr₁) − ½ I∘pr₁ = (Z_X g − ½g)(x₀) ≠ 0`; skeleton 𝔠_W × {0} | defining functions must be made linear first | HS26 §3.8 dropped |
| 3.5 | convex completion | F × ℂ_(Re≥0), f = 0; corner of two half planes; T*Bⁿ with α = 1 | F × ℂ; ℂ²; T*ℝⁿ, non-compact zero section | weight ½ needed | none |
| 4.1 | stopped sector | 𝔣 = ∅; unit conormal of N ⊂ M; (X, ∅) → (X, 𝔣) | X; Legendrian in S*M; would need 𝔣 ⊆ ∅ | adding a stop is not an inclusion | none |
| 4.2 | relative skeleton | 𝔣 = ∅, T*N; ℂ with 𝔣 = {e^(iθ₀)} | zero section; the ray {r e^(iθ₀) : r ≥ 0} | holds | none |
| 4.3 | product stops | empty stops; 𝔤 = ∅, Y = ℂ; (ℂ, {±∞}) | ∅; 𝔣 × {0}; 𝔠_(ℂ,𝔤) = ℝ, stop ∂∞(𝔠_(X,𝔣) × ℝ) (GPS24a (1.9)) | holds | none |
| 5.1 | Maslov coverings | N = 2; S² with area form; T*Q vertical | 2c₁ ≡ 0 mod 2; c₁ = 2, 2c₁ = 4: 4-fold yes, ∞-fold no; fibres and zero section gradable | holds | none |
| 5.2 | grading/orientation data | ℤ-graded Lagrangian; L = S¹ | mod-2 Maslov class = w₁(TL), killed by a ℤ-grading; torsor under ℤ ⊕ ℤ/2 | holds | none |
| 5.3 | stable polarization | T*M vertical; S² | involutive, fibres tangent; 2c₁ = 4 ≠ 0, so none | holds | none |
| 6.1 | brane | cotangent fibre; (ℂ, {1, −1}) with iℝ and ℝ; line {y = 1} | brane; iℝ brane, ℝ ends on the stop; exact, not cylindrical | holds | none |
| 6.2 | Floer setup | X without boundary, 𝔣 = ∅; two compact transverse branes | HeegaardFloer §5.1 data; HeegaardFloer §5.2 strips, FukayaTheory FK2.1 data | holds | none |
| 6.3 | continuation element | constant isotopy; `a ∈ HF(L₀, K)`; concatenation | unit of HF(L, L); `m₂(a, c(L_t)) ∈ HF(L₁, K)`, GPS order μ²(c, a); `c(L_t) ∘ c(L′_t) ∈ HF(L′₁, L₀)` | input order fixed | none |
| 6.4 | wrapping category | compact L | every isotopy vacuously positive, HW = HF | holds | none |
| 6.5 | `W(X, 𝔣)` | compact branes only; direction of Hom in O | exact compact Fukaya category; Hom(L, K) = 0 unless L is at least as wrapped as K; W computes HW(L, K) | holds | none |
| 6.6 | linking disk | ℂ with one stop p; (ℂ, {1, −1}) | `S_p = {p e^(±iε)}`, an arc with one end each side; isotopic to iℝ through branes avoiding the stop | holds | none |
| 6.7 | pushforward | identity; stop removal 𝔣 ⊆ 𝔣′ | identity up to quasi-isomorphism; identity on objects, map of colimits of 6.4 | holds | none |
| 7.1 | cylindrization, Künneth functor | Y a point; cotangent fibres of T*ℝ at q₁, q₂; non-conic factor | identity; product is the fibre of T*ℝ² at (q₁, q₂), no perturbation; non-cylindrical over (compact part of L) × (end of K) | functors with two entries go to DGAInfinity | gap `ainfinity-two-entry-functors` |
| DGAInfinity addition | `A∞`-functor with two entries | one-object case; dg functor G out of `TauCeti.tensorEnrichedCategory`; k + l = 1 | Lyu15 §0.25; `F^(1,0)(f) = G(f ⊗ id)`, `F^(0,1)(g) = G(id ⊗ g)`, k = l = 1 equation strict with sign `(−1)^(\|f\|\|g\|)`; degree 0 | holds | moved to the gap |
| 8.1 | Lefschetz fibration | z² on ℂ; Σ z_j² on ℂⁿ; F × D² | fibre {±√w}, vanishing cycle {±1}, thimble [−1, 1]; fibre ≅ T*S^(n−1), real unit sphere; no critical points | fibre Liouville, not Weinstein | catch 3 |
| 8.2 | Fukaya–Seidel category | z²; z³ − 3z | one thimble, End = ground ring in degree 0; f(1) = −2, f(−1) = 2, fibre over 0 = {0, ±√3}, vanishing cycles {0, √3} and {−√3, 0}, one common point: A₂ quiver | directed: Hom(T_i, T_j) = 0 for i > j | none |
| 9.1 | sections with supports | `RΓ_({0}) k_ℝ` at 0; `RΓ_({x≤0})` of `k_ℝ` and `k_((0,∞))` at 0 | fib(k → k²) = k[−1]; fib(k → k) = 0; fib(0 → k) = k[−1] | locator Gui23 §1.1, (1.1.5) | locator added |
| 9.2 | microsupport | `k_M`; `k_([0,∞))`; `k_((0,∞))` | zero section; φ = x gives k, φ = −x gives 0, so ξ ≥ 0 at 0; outward conormals ξ ≤ 0 | holds | none |
| 9.3 | `Sh_Λ(M)` | Λ = ∅; Λ = 0_M; `k_([0,∞))` | supp F = π(SS(F)), so 0; locally constant cohomology sheaves; (0, 1) ∈ SS, not in `Sh_(0_M)` | local systems, not constant sheaves | catch 5 |
| 9.4 | inertia index | graphs of d(∓x²/2) on T*ℝ; Leray comparison with σ(e₀, e₁) = 1 | q = ab + bc − ca, eigenvalues ½, ½, −1, τ = +1; q = ab − bc − ca, eigenvalues 1, −½, −½, τ = −1, both ≡ n mod 2; τ = −1 with Leray form −c²/2, τ = +1 with c²/2 | sign fixed by σ = dξ ∧ dx | none |
| 9.5 | microstalk | `k_([0,∞))` at (0, ξ), ξ > 0; `k_ℝ` at (0, 0) with φ = ∓x²/2; `k_N`, codimension c | d_p = 1, τ = 0, μ = k; RΓ = k[−1], τ = +1, shift 1 and RΓ = k, τ = −1, shift 0, both μ = k; τ = c − n, d_p = c, μ = k in degree 0 | without d_p the shift is ½ | catch 6 |
| 10.1 | Kashiwara–Schapira stack | Ω = ∅; M a point; stalk at p; `U ↦ Sh(U)` on ℝ | Sh(M)/Sh(M) = 0, terminal; Sh(pt); H⁰Hom = H⁰μhom_p (Gui23 Theorem 1.3.8); Pr^L stalks iso, global sections Sh(ℝ) → ∏_x Sh(pt) not an equivalence | sheafify in Cat∞; quotient from GeneralizedCohomology §2.11 | catch 15, gap `cat-valued-sheafification` |
| 10.2 | microsheaves on contact manifolds | S*M with cosphere-fibre polarization; C = derived category of ℤ | agrees with 10.1 (NS20 Remark 9.5); Pic(C) = ℤ × B(ℤ/2), a ℤ-Maslov datum is the data of 5.2 | holds | none |
| 10.3 | complex contact manifold | P*ℂ; CKNS Example 2.2 | complex dimension 1 = 2n − 1, n = 1; Re(y dx) = y₁dx₁ − y₂dx₂ = p₁dq₁ + p₂dq₂ with (q, p) = (x₁, x₂, y₁, −y₂) | indexing of Definition 6.12 | catch 12 |
| 10.4 | perverse microsheaves | k₀ on ℂ; k₀[1]; `k_N[1]` for a line N ⊂ ℂ² | d_p = 2, ω⁻¹ = k[1], k[1][−1] = k in the heart; k[1] ∉ C^(≥0); μ = k[1], ω⁻¹ = k[2], k[2][−2] = k | normalization of Definition 6.12 | catch 12 |

## Notions moved down from later roadmaps

None. No roadmap later in the merge order, no open pull request and no board package owns a
notion this design needs.

## Ordering and suppliers not on main

None. Every supplier is on content main, and no supplier is an open pull request. The dependency
check places this roadmap after EmbeddedContactHomologyDictionary, as the intake would, with no
UPWARD or CYCLE line.

## Proposed Part IIs

None. Each research theorem the design cites (Floer operations and independence of choices, the
Künneth embedding, the wrapping exact triangle, generation, stop removal, sectorial descent, the
GPS24b comparison, sheaf quantization, the perverse t-structure) belongs to a consuming research
roadmap, as listed in Downstream consumers. None extends this roadmap in its own direction.

## Gaps

Two, each a planned addition to a supplier on main, as the README lists under Exact supplier
contracts.

1. **`cat-valued-sheafification`**: owned by EnhancedDerivedSheaves, section "Layer E2: Repleteness,
   inverse limits, Postnikov convergence and descent"; needed by 10.1.
   - **Statement.** On a small site, a `Cat∞`-valued presheaf (Tau Ceti `SSet.catInfty`,
     EnhancedDerivedSheaves E0.5) is a sheaf when its value on each covering sieve is the limit of
     its values over the sieve. Sheaves form a full subcategory with a left adjoint,
     sheafification. On the site of opens of a space the unit is an equivalence on stalks. On a
     paracompact space of finite covering dimension, stalks detect equivalences of `Cat∞`-valued
     sheaves.
   - **Route.** A `Cat∞`-valued sheaf gives the space-valued sheaves `U ↦ Map(Δⁿ, F(U))^≃` of
     E2.7. The core and `Fun(Δⁿ, −)` commute with filtered colimits, and a functor is an
     equivalence when it is one on cores of `Fun(Δⁿ, −)` for n ≤ 1. Hypercompleteness in finite
     covering dimension then gives stalk detection.
   - **Why it is not a target here.** The triage made it §10.1. It is a general notion of sheaf
     theory, the `Cat∞`-valued companion of E2.7's sheaves of spaces, and EnhancedDerivedSheaves is
     on main. By the brief's rule, an earlier roadmap's subject is not planned again by a later
     one, so it becomes a supplier addition. NS20 Remark 6.1 explains why `Cat∞` and not `Pr^L` or
     `Pr^R` is needed.
2. **`ainfinity-two-entry-functors`**: owned by DGAInfinity, section "Layer 2: `A∞` algebras,
   categories, morphisms, functors, modules, and bimodules"; needed by 7.1.
   - **Statement.** For `A∞`-categories A, B, C, an `A∞`-functor with two entries is a map
     `Ob A × Ob B → Ob C` with components `F^(k,l)`, `k + l ≥ 1`, of degree `1 − k − l`. Its
     equations make the induced map from the external tensor product of bar constructions to the
     bar construction of C a dg coalgebra map (Lyu15 §0.2, §0.25 and (0.10), §2.6). Fixing one
     entry gives one-entry functors, and the `k = l = 1` equation gives the interchange law on
     cohomology up to the Koszul sign.
   - **Why it is not a target here.** The triage planned it as §7.1, noting that DGAInfinity has
     functors with one entry only. DGAInfinity owns `A∞`-functors (§2.3) and `A∞`-bimodules with
     components of two indices (§2.4), so functors with two entries extend its subject. The
     Künneth functor is its only use here.

## Ownership against open work

- **The 32 open roadmap pull requests listed for this job.** Searched by object with `roadmaps
  grep -i --readme-only`, which reads main and the heads of the open roadmap pull requests (319 at
  the index of the run). The searches were for: "partially wrapped", "wrapped Fukaya", "micro-?support",
  "microstalk", "microshea", "Kashiwara.Schapira stack", "linking dis[ck]", "Fukaya.Seidel",
  "mostly (Legendrian|Lagrangian)", "stable (normal )?polari[sz]ation", "convex completion",
  "continuation element", "Maslov covering", "grading/orientation", "relative (skeleton|core)",
  "Weinstein (manifold|domain|handle|sector)", "stopped Liouville", "Künneth functor",
  "liouville sector", "inertia index", "sectorial", "ideal (contact )?boundary", "thimble", "two
  entries|bilinear functor", "Cat∞-valued (pre)?sheaf", "sheaves of (∞-|infinity-)?categories",
  "categor(y|ies)-valued sheaf" and "Verdier quotient".
  - None of the matches is in one of the 32 roadmaps, except StefanichRings (#5481), where
    "sheaves of categories" is the title of a cited paper (Gaitsgory 2015) in its References.
  - The 32 roadmaps closest by subject were read for what they own:
    - LocalizationOfDGCategories owns localization of dg categories. This design uses DGAInfinity
      §7.3 on main and cites nothing of it.
    - PresentableNCategories owns presentable n-categories and states no sheaves of categories.
    - AdjointFunctorsAndLocalizations owns adjunctions and localizations of quasi-categories, not
      sheafification.
    - StefanichRings has 1-sheaves on gestalten, not sheaves of categories on a topological
      space.
    - QuasicoherentSheavesOnPrestacks proves descent for the functor `QCoh` on prestacks and
      sheafifies space-valued prestacks (its §3.3). It states no `Cat∞`-valued sheafification on a
      topological space.
  - No target of this design is owned by any of the 32.
- **Matches elsewhere, all different objects.**
  - "inertia index": Morse indices in CerfTheory and MorseTheory, Sylvester's law of inertia in
    LorentzianGeometry, and the ramification index in NonabelianLevelStructures.
  - "sectorial": asymptotics and sectorial operators.
  - "ideal boundary": hyperbolic geometry.
  - "thimble": AlgebraicTopologyPartII §4.2, on main, the tame fibre bouquet theorem for complex
    polynomials. It is a topological statement this design does not use or restate.
  - "two entries": unrelated table and matrix entries.
  - "Verdier quotient": EnhancedDerivedSheaves (cited) and InfinityCategoryTheory (#2270).
  - "sheaves of categories": RationalAnalyticPrismatization §2.3 on main, through AnalyticStacks
    §4.5 and §0.6. Those sections ask descent of a six-functor formalism `D*: C^op → Cat∞` on a
    site. They state neither `Cat∞`-valued sheafification nor stalks, so the gap stays on
    EnhancedDerivedSheaves.
- **Roadmaps on main near the subject**, read and found not to own anything here:
  SymplecticFieldTheory (no sectors or stops); FourManifolds (topological 4-dimensional Lefschetz
  fibrations); SpringerResolutionAndCharacteristicCycles (characteristic cycles of D-modules);
  SchemeAndStackFoundations §1.18 (stackification of groupoid-valued prestacks);
  LefschetzPencilsAndVanishingCycles (ℓ-adic vanishing cycles); AffineMorseLefschetz (Levi forms
  and CW structures of Stein exhaustions); DGFloerPartII and K3SurfacesAndSymplecticBoundedness.
- **Board packages.** The packages-under-review index lists none.
  - EmbeddedContactHomologyDictionary, the design just before this one in the merge order, cites
    open books only in remarks. It leaves open book decompositions to a later comparison roadmap
    for Heegaard Floer homology and ECH. So §2.3 is the first statement of open books and
    supported contact forms, and that comparison roadmap can cite it.
  - The triage compared the other sibling dictionaries. DonaldsonThomasDictionary owns d-critical
    loci and the DT perverse sheaf, which are different objects.
    TriangulatedGenerationAndDecompositionsDictionary owns generation. This design cites generation
    only as GPS24a facts and defines no notion of generation.
- **Not checked.** Ownership was not checked against InfinityCategoryTheory/InfinityTopoi (#2270),
  or against any other open pull request outside the 32-roadmap list, beyond the grep matches
  above. `roadmaps overlaps WrappedFukayaCategoriesDictionary` reports no open pull request that
  changes this roadmap.

## Sources

- 15 of the 16 manifest entries are `certified` and were read through the sources service: GPS20,
  GPS24a, GPS24b, Gui23, NS20, CKNS, GS26, HS26, Eli18, GiP17, Sei00, Sei01, Syl19, AS10 and
  Lyu15. Each is the version recorded in the manifest.
- **Could not be read: KS90** (Kashiwara–Schapira, *Sheaves on manifolds*, paywalled,
  `uncertified`). It is cited only through the locators that Gui23 quotes: Definition 5.1.2
  (Gui23 Definition 1.2.1), Theorem 6.1.2 (Gui23 Theorem 1.3.8), Proposition 7.5.3 and §A.3
  (Gui23 §1.4). Every statement that uses it is located in Gui23 as well. No convention is
  attributed to KS90. No `needs-references.toml` request was needed.
- Locators were checked against the texts. The `locator` and `cited_for` fields were rewritten to
  the final numbering, including the move of the two-entry functor to the DGAInfinity addition.
  No other field changed. `sources check` reports 0 problems.

## Checks run

- Dependency check of the final README against the merge order and content main (`gate --candidate
  … --only WrappedFukayaCategoriesDictionary --order … --content …`):

  ```text
  candidate: WrappedFukayaCategoriesDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
  depcheck: 30 roadmaps, 123 edges, 0 problem(s)
  ```

  No UPWARD and no CYCLE line.
- Full gate on a scratch copy of the final README, with a placeholder `Suggested.lean`
  (`import Mathlib`) and `metadata.toml`. Every check is 0 except two that come from the copy:

  ```text
  depcheck: NOT IN ORDER: WrappedFukayaCategoriesDictionary (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
  ```

  The copy is not in the merge order and not a repository, so both failures are expected.
- `roadmaps resolve` on the README reports no cross-roadmap citation and no Lean name found
  nowhere.
- Library names. The resolver does not check Mathlib or Tau Ceti names, so every backticked
  Mathlib and Tau Ceti name in the README was found by hand in the pins (Mathlib `9a422c5b`, Tau
  Ceti `f98bd9c3`). The contracts give the file of each.
- Validation:
  - `design.validate_plan`: 0 problems;
  - `design.design_summary`: "10 layers, 38 targets, 97 tests, 2 gaps (2 for suppliers)";
  - `additions.readme_gaps`: none;
  - the README's 38 target ids match the plan's;
  - `sources check`: 0 problems.

## Untrusted text

Nothing read during the design contained instructions or anything else suspicious. That covers
the triage text, the supplier READMEs, the open pull-request heads, the grep output and the source
texts.
