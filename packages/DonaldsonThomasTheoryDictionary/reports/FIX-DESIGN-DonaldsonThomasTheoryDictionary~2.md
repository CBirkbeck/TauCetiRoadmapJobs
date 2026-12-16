# FIX-DESIGN-DonaldsonThomasTheoryDictionary~2

Repair of the review REV-DESIGN-DonaldsonThomasTheoryDictionary (5 findings, 8 small corrections, 4
format notes, 4 questions for the author).
Files changed: `packages/DonaldsonThomasTheoryDictionary/design/README.md`, `design/plan.json`,
`sources.toml`.

This is a design: there is no `Suggested.lean`, so no `#check` and no elaboration step ran.

## F01 (P2) — applied

Old: the axioms of 9.1 were vacuum, creation and weak commutativity, as in JOY21 Definition 4.1. New:
translation covariance [D, Y(u, z)] = (d/dz)Y(u, z) is an axiom (BLM24 Definition 3.1, p. 31), and
the JOY21 omission is stated. The first Check derives only the derivative identity. A new
negative-control Check uses the review's k[x] example (0 ≠ x³).

## F02 (P2) — applied differently

Old: P_Φ was undefined, and 3.3 said the ω "are related by" Θ_Φ. New: 2.4 defines P_Φ and Λ_Φ
(JOY15 Definition 2.34, (2.37)). 3.3 gives Θ_Φ its source, target and normal-form characterisation
(BBDJS15 (5.17)), plus the square (6.10). The differences: Λ_Φ is in 2.4, next to Q. The point
Check tests that Θ_Φ does not change under z ↦ −z.

## F03 (P2) — applied

Old: 6.1 had one SF and no Π^vi, and 6.4 applied Π^CF to ε̄. New: 6.1 has S̲F̲ ⊇ SF,
K(St/F) over ℚ, corrected operations, Π^vi_n (JS12 (2.9), Definition 2.13) and S̄F(F, χ, ℚ) with
Π̄. 6.3 adds SF_al, SF^ind_al and S̄F^ind_al (JS12 Proposition 3.4). 6.4 defines Π^CF and writes
(5.8) as Π^CF∘Π̄. There are three new Checks.

## F04 (P2) — applied differently

Old: King stability, 𝔐^(ζ-ss)_d, M^(ζ-ss)_d and Tr(W)^ζ_d were undefined. New: 4.2 defines them
in DM20's conventions: ζ ∈ ℍ^(Q₀), slope −Re Z/Im Z, μ-generic. M^(ζ-ss)_d is the good moduli
space (gap good-moduli-space). Checks cover 1 → 2 and the Jordan quiver; 7.1 and 8.2 cite 4.2. The
difference: ζ is ℍ-valued, not ℚ-valued.

## F05 (P2) — applied

Repair (a). Old: 4.5 gave only the groups H^BM of a stack. New: 4.5 computes flat pullback, cap
product and proper pushforward on approximations B′_N = 𝔛′ ×_𝔛 B_N, independent of choices (DAV24
§2.3.2; DM20 §2.2), and compares H^n(𝔛) with H^n(B_N). 11.3 requires π_M representable by
separated finite-type schemes, computes τ_k on approximations and restricts the log DT instance.

## C01 (small correction) — applied

6.1 names both spaces of JOY07B Definition 3.1: S̲F̲(F), with all ρ, and SF(F) ⊆ S̲F̲(F), with ρ
representable. Pushforward along any 1-morphism is stated for S̲F̲ only (JOY07B Definition 3.4).
K(St/F) is BRI12 Definition 3.10 with ℚ-coefficients. The χ^na Check now says that it lives on
S̲F̲(Spec K), since B𝔾_m → Spec K is not representable.

## C02 (small correction) — applied

5.4 Needs: "Layer 3 (slicings and phases)" → §2.2, §3.1, §0.1 (slicings and phases), §1.2
(t-structures of a slicing). 10.4 Needs: "Layer 3" → §3.1 (support property with respect to a
quadratic form). The contracts line is changed the same way. In plan.json, the
BridgelandStability supplier sections are now §0.1, §1.2, §2.2, §3.1, §7.1, §7.2.

## C03 (small correction) — applied

2.3 Needs now reads "§§1.18–1.21 (stacks, smooth morphisms from schemes, quotient stacks)". The
lisse-étale wording is gone. The sheaf bullet gives S_X by its values on smooth t : T → X, and global
sections as compatible families (JOY15 Proposition 2.49, Corollary 2.52). 2.4 Needs adds
SchemeAndStackFoundations §1.22 for line bundles on X_red.

## C04 (small correction) — applied

6.4 now opens: a Calabi–Yau threefold is smooth projective with K_X ≅ O_X and H¹(O_X) = 0 (JS12
Definition 3.15, p. 31, with the H¹ assumption from its §5 on). The plan hypothesis is changed to
match. The skyscraper Check is unchanged.

## C05 (small correction) — applied

5.1: "τ is a permissible weak stability condition (JS12 Example 3.8)" → "For K algebraically
closed, τ is permissible: for X smooth this is JS12 Example 3.8, and for any projective X it is
JOY07C Example 4.16 (pp. 22–23) with Theorem 4.20 (p. 24)". Purity and τ keep any field. A plan
hypothesis is added.

## C06 (small correction) — applied

0.1 now defines locally constructible functions: f·1_C is constructible for every constructible C
(JOY06 Definition 4.3). It names CF(F) ⊆ LCF(F) and the group CF_ℤ(F) ⊆ CF(F) of ℤ-valued
constructible functions.

## C07 (small correction) — applied

3.1, last Check: "its H^(−1) vanishes" → "Its hypercohomology in degree −1 is H⁰(ℂ^×, L_Q) = 0,
while that of ℚ_X[1] is ℚ". The Check also notes that the cohomology sheaf in degree −1 is L_Q,
which is not zero.

## C08 (small correction) — applied

10.2: "V an affine space of dimension n with a good linear action" → "V the affine space of
dimension n with any good μ̂-action, X × V with the diagonal action, and 𝔸ⁿ with the trivial
action". This is the relation at DL01 p. 6.

## N01 (format note) — not actionable in this package: the gap words become supplier-section citations only once the five additions exist

The review agrees that the gap words are right for a design. No change.

## N02 (format note) — applied

In the README contracts, the good-moduli-space Checks now cite ALP13 "Examples 8.2 and 8.4,
p. 2380" instead of "Examples 8.1–8.4". This agrees with the plan.

## N03 (format note) — applied

The third Check of 6.2 now says "the whole stack of representations of dimension vector (1, 1)" in
place of 𝔐_(1,1). The same clash was in 7.2: its zero fibre 𝔐_(d,0) is now 𝔐⁰_d (bullet, third
Check, plan).

## N04 (format note) — not actionable in this package: the renumbering depends on which SchemeAndStackFoundations revision merges first

This is recorded under maintainer notes. The design cites the addition by its gap slug, so no number
can go stale here.

## Evidence F01

JOY21 Definition 4.1 (p. 68) lists three axioms: vacuum, creation and weak commutativity. BLM24
Definition 3.1 (p. 31) includes [T, Y(a, z)] = ∂_z Y(a, z). BLM24 Theorem 4.3 (p. 44) covers
Joyce's construction, which 9.2 already cites. AffineLieAlgebras §A6.1 on main lists covariance
`[T, a_(n)] = −n a_(n−1)` as an independent axiom, beside the derivative identity.

On the review's example V = k[x], Y(Dx, z)v = (e^(zD)Dx)·v = ∂_z Y(x, z)v. So the derivative
identity holds there while covariance fails, and only covariance is extra. Goddard's argument
derives the derivative identity from vacuum, creation and locality alone. Both sides are local
with every Y(v, w), the derivative of a local field being local, and both send 1 to e^(zD)Du.

## Evidence F02

- BBDJS15 Definition 5.2 (pp. 49–50) defines P_Φ. Theorem 5.4 (p. 51) gives
  Θ_Φ : PV_(U,f) → Φ|_X^*(PV_(V,g)) ⊗ P_Φ for a closed embedding with f = g∘Φ that maps Crit f
  onto Crit g. It also gives (a) compatibility with σ, τ and the identity, (b) dependence on Φ|_X
  only, and (c) composition.
- §5.1, (5.17) (p. 52) characterises Θ_Φ on the local model U × ℂⁿ with g = f ⊞ Σ z_j²: the inverse
  Thom–Sebastiani map with (2.12) (p. 14), and dz₁ ∧ ⋯ ∧ dz_n trivialising P_Φ.
- (2.12) is natural only up to the sign of an orientation of S^(n−1). Theorem 3.1 (p. 26) gives
  PV_Ψ = det(dΨ|_X)·id. So z ↦ −z acts by −1 on PV_(ℂ,z²) and by −1 on P_Φ, and the signs cancel.
  This is the new 3.3 Check.
- (6.9)–(6.10) (p. 63) give Λ_Φ and the commuting square.

JOY15 Definition 2.34 with (2.37) (pp. 23–24) defines P_Φ, and Λ_Φ by β = γ∘α. Proposition 2.27
(p. 21) gives independence of the embedding. Charts are only locally closed embeddings, so 3.3
shrinks U and V to neighbourhoods of the critical loci first. This changes no PV.

## Evidence F03

All references are to printed pages.

- JS12 Definition 2.5 (p. 18) gives the two spaces.
- Definition 2.10 with Theorem 2.11 (pp. 20–21) gives the operator Π^μ by the integral (2.9) over
  T_G with weight |W_t|/|W| on [X^t/C_G(t)], independent of choices.
- Definition 2.13 and Proposition 2.14 (p. 21) give Π^vi_n with μ_n(H) = 1 iff dim H = n:
  projections summing to the identity.
- Definitions 2.15–2.16 (pp. 22–23) give S̄F(F, χ, ℚ) with relations (i)–(iii) and the coefficients
  F(G, T_G, Q) of JOY07B Definitions 6.7–6.8 (pp. 44–45). Proposition 2.17 (p. 23) gives the torus
  normal form, on which Π^vi_n is "dim T = n".
- §3.1 (p. 26) and JOY07A Definition 5.5 (p. 33) give algebra stabilisers. JOY07A Definition 5.13
  (p. 37) gives SF^ind_al = {Π^vi_1 f = f}, and Theorem 5.17 (p. 45) the Lie subalgebra. JS12
  Proposition 3.4 (p. 26) gives the 𝔾_m normal form.
- Definition 5.13 (pp. 61–62) gives Π^CF and (5.6), Ψ̃ = Ψ̃^(χ,ℚ)∘Π̄. Definition 5.15 (p. 62) gives
  (5.7)–(5.8), with Π^CF∘Π̄.
- JOY07B (p. 8) states the inclusion SF(F) ⊂ S̲F̲(F). Definition 3.4 (p. 10) gives pushforward
  along any φ on S̲F̲ and along representable φ on SF, and pullback along finite-type φ on both.

## Evidence F04

DM20 §3.1 (pp. 26–27) and Definition 3.1 (p. 27) give ζ ∈ ℍ^(Q₀), Z = ζ·d, the slope
Ξ_ζ = −Re Z/Im Z, semistability by Ξ_ζ(ρ′) ≤ Ξ_ζ(ρ), μ-genericity ⟨d, e⟩ = 0 on Λ^ζ_μ, and King
conditions Im ζ_i = 1, Re ζ_i ∈ ℚ. Remark 3.3 (p. 27) gives the degenerate case and the affine
quotient. Tr(W)^ζ_d is on p. 33.

DM20 linearises by the character (39), Π_i det(g_i)^(m Re ζ_i). The central scalars act trivially
on Rep_d, so a semi-invariant of weight χ^k is multiplied by t^(k m Σ_i Re ζ_i d_i) under them.
Semi-invariants therefore exist only when Σ_i Re ζ_i d_i = 0, that is at slope 0. At other slopes one
must first shift all Re ζ_i by the slope, which changes no semistability.

4.2 therefore defines M^(ζ-ss)_d intrinsically, as the good moduli space (ALP13 Theorem 11.5,
p. 2388). It cites the identification with King's quotient. Tr(W) descends by the universal
property for maps to algebraic spaces (ALP13 Theorem 6.6, p. 2375). In the 1 → 2 Check, x₂ > x₁
matches θ = (−1, 1) in the χ_θ example of the open CountingBundlesAndHallAlgebrasOfCurves revision
(#4856, its §7.4).

## Evidence F05

DAV24 Definition 2.3 (p. 14) defines stacks exhausted by global quotient stacks. §2.3.2 (p. 15)
uses B_N = (Y × A′)/G (a scheme by EG98 Proposition 23) and gets independence of choices from DM20
§2.2. DM20 §2.2 with Proposition 2.16 (pp. 20–22) compares approximations through open immersions
whose complements have growing codimension, and through affine fibrations, both smooth.

Flat pullback (the planned MixedHodgeModulesAndIrregularHodgeTheory addition), cap products and
proper pushforward (§1.2) commute with smooth pullback, so they glue across approximations. The
complement of A′ in Hom(ℂ^M, ℂ^r) is the matrices of rank < r, of codimension M − r + 1, so A′ is
highly connected and H^n(𝔛) → H^n(B_N) is an isomorphism for M ≫ 0.

MR24 Theorem A (p. 2): the log DT space is a proper Deligne–Mumford stack. Hence the restricted
instance sentence in 11.3. The gap flat-pullback-borel-moore now lists 4.5 among its consumers, and
good-moduli-space lists 4.2.

## Checks

Dependency check on the edited README, identical to the unedited one:

    candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
    depcheck: 36 roadmaps, 150 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The gate was re-run after the last README edit.

`roadmaps resolve` on the edited README, checked against main and 323 open pull requests: no
cross-roadmap citation and no Lean name found nowhere.

`validate_plan` (the tool's own module) on `plan.json` gives `[]`. `design_summary` gives "design of
DonaldsonThomasTheoryDictionary: 12 layers, 39 targets, 155 tests, 5 gaps (5 for suppliers)", up
from 147 tests.

`plan.json` keeps its `json.dumps(indent=1)` form with no trailing newline. I checked agreement by
script: every target's statement, locator, api statements and tests equal the README's header,
bullets and Checks. The one difference, the 0.2 locator, is deliberate and was there before.
`sources.toml` parses, and each changed key's `cited_for` equals the sections that cite it.

Ownership against open pull requests was checked through the roadmaps search. I searched for King
stability, θ- and ζ-semistable, virtual rank and virtual indecomposable, stack functions,
stabilisation isomorphisms, translation covariance, and Borel–Moore homology of stacks.

- The only overlap is #4856, a revision of CountingBundlesAndHallAlgebrasOfCurves. It adds GIT
  character quotients X//_θ G for products of general linear groups (its §7.4).
- That roadmap is later in the merge order, so citing it would be upward. 4.2 defines slope
  stability and the good moduli space, and does not restate the GIT construction.
- The Scope paragraph "Related roadmaps" states this as a plain fact. No section number or
  pull-request number is cited, so there is no gate edge.

## Supplier citations of changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes: stacks, 2-fibre products, smooth morphisms, quotient stacks | lisse-étale wording dropped (C03) |
| 2.4 | SchemeAndStackFoundations §1.22, §2.11 | yes | yes: §1.22 quasi-coherent modules on stacks; §2.11 Kummer sequence for μ₂-torsors | §1.22 added (C03) |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2; ComplexManifolds §7.5 | yes | yes: determinants; holomorphic canonical bundles | unchanged |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes: six operations; middle perverse sheaves | unchanged |
| 4.2 | QuiverRepresentations §0.1, §1.1; SchemeAndStackFoundations §1.17, §1.21; ZigzagPreprojective §6.1 | yes | yes | unchanged; good moduli spaces through the gap |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes: compactly supported cohomology, supports, proper pushforward | flat pullback is the planned addition |
| 5.4, 10.4, contracts | BridgelandStability §0.1, §1.2, §2.2, §3.1 | yes | yes: filtrations and slicings; t-structures of a slicing; pre-stability conditions; the support property | replaces "Layer 3" (C02) |
| 6.1 | ReductiveGroups §7.1 | yes | yes: maximal tori, the pinned `TauCeti.HopfIdeal.IsMaximalTorus` | new supplier, on main, not in the merge order |
| 6.1 | GroupSchemesOverABase §3.5 | yes | yes: centralizers, normalizers and the Weyl group of a torus | new supplier, on main, not in the merge order |
| 6.1 | MotivesAndAlgebraicCycles §4.20 | yes | yes: the scissor ring | unchanged |
| 6.4 | GrothendieckEulerForms §5.4, §7.2; ComplexComparisonPartII §C3.2c | yes | yes: Ext-Euler values; numerical quotients; the coherent-sheaf stack | §C3.2c added (𝔐 is now named in 6.4) |
| 9.1 | AffineLieAlgebras §A6.1 | yes | yes: covariance listed as an independent axiom | agreement Check |
| 11.3 | TopologicalKTheory T3; CharacteristicClasses C6.2; MixedHodgeModulesAndIrregularHodgeTheory §1.2; AlgebraicTopology Layer 6 | yes | yes | unchanged; 4.5 is now named as the stack provider |

## Adversarial pass

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| 9.1 covariance | k[x], D(xⁿ) = x^(n+1); graded-commutative A with a degree-2 derivation | z⁰ terms 0 against x³; (De^(zD)u)·v on both sides | example excluded, derivation case passes | axiom; Checks 2 and 3 |
| 9.1 derivative identity | the same k[x] | Y(Dx, z)v = (e^(zD)Dx)·v = ∂_z Y(x, z)v | holds without covariance | first Check reworded |
| 2.4 P_Φ, Λ_Φ | the stabilisation of 2.2 | γ = ±ξ∧dz; (γ∘α)^⊗2 = ι_S\|_R | P_Φ trivial with two sections; β exists | Check extended |
| 3.3 Θ_Φ | (pt, pt, 0, id) ↪ (pt, ℂ, z², 0), coordinates z and −z | PV_Ψ = det = −1; dz ↦ −dz | signs cancel; no untwisted ℚ ≅ PV_(ℂ,z²) is canonical | Check rewritten |
| 4.2 King stability | Q = 1 → 2, d = (1, 1), ζ_j = x_j + i | Ξ(S₂) = −x₂, Ξ(ρ) = −(x₁ + x₂)/2 | ss iff x₂ ≥ x₁, stable iff x₂ > x₁, M a point | Check added |
| 4.2 μ-generic | degenerate ζ on 1 → 2 | χ_Q(e₁, e₂) = −1, χ_Q(e₂, e₁) = 0 | not generic | in that Check |
| 4.2 degenerate case | Jordan quiver, d = 1; one vertex, no arrows | M₁ = 𝔸¹; M_d = pt, only d = 1 stable | matches the two Checks of 8.2 | Check added |
| DM20 character (39) | d with Σ Re ζ_i d_i ≠ 0 | scalars act by t^(kmΣ Re ζ_i d_i) | no semi-invariants away from slope 0 | M^(ζ-ss)_d defined as good moduli space |
| 4.5 operations | f : pt → B𝔾_m | B_N = ℙ^(M−1), B′_N = ℂ^M ∖ 0; H^BM_k(ℂ^M ∖ 0) = 0 for even k < 2M | fundamental class ↦ [pt], degrees ≤ −4 ↦ 0 | Check added |
| 4.5 cohomology of B_N | matrices of rank < r in Hom(ℂ^M, ℂ^r) | codimension M − r + 1 | A′ highly connected | stated in the bullet |
| 6.1 Π^vi_n | U × [Spec K/𝔾_m^k]; BGL₂ | μ_n(T_G); Π^vi_1 = [BGL₂] − ½[BT], Π^vi_2 = ½[BT] | sum is [BGL₂] (JS12 Proposition 2.14 (ii)) | two Checks |
| 6.1 χ^na | pt against 𝔾_m × B𝔾_m | 1 against 0; B𝔾_m → Spec K not representable | lives on S̲F̲, not SF | Check corrected |
| 6.3 SF_al | δ₂ for Vect_K | Π^vi_1(δ₂) = δ₂ − ½[BT → 𝔐] ≠ δ₂ | δ₂ ∈ SF_al ∖ SF^ind_al | Check added |
| 6.4 (5.8) | 𝔐^α_ss ≅ M^α × B𝔾_m; skyscraper class | Π^CF∘Π̄(δ_ss) = 1; −χ(M, −ν_M) = χ(M, ν_M); −χ(X) | agrees with JS12 Proposition 5.17 | Check updated |
| 11.3 on stacks | M = B𝔾_m, 𝒳 = B𝔾_m × X, I from F on X | (−1)^(k+1)∫_X ch_(k+2)(F)·γ on each ℙ × X | independent of the approximation | Check added |
| 11.3 τ₀(1) = 0 | M × X | degree count unchanged | holds | none |
| 5.1 permissibility | K not algebraically closed | no claim made | definitions of purity and τ unaffected | C05 |
| 10.2 relation | good μ̂-actions on 𝔸ⁿ, linear or not | relation imposed for all | as at DL01 p. 6 | C08 |

## Maintainer notes

- N01 and N04 belong to the package stage. The five gap slugs become supplier-section citations once
  the additions exist. The good-moduli-space addition and the open SchemeAndStackFoundations revision
  (§§1.26–1.27) both go to its Layer 1, so the second to merge renumbers.
- Questions for the author:
  - 7.2: PAD23 §2.10 uses the classical zero fibre, which is now said explicitly, and D_sg = 0 when
    W = 0 is correct.
  - 4.5, class D: the "indexed by topological classes" sentence was not a GRO19 statement. It is now
    derived: π₀(M_X^top) ≅ K⁰_sst(X) (4.4) injects into K⁰_top(X^an). Class D is defined for smooth
    complex varieties, as GRO19 Definition 4.8 has it.
  - The analytic addition: it is several units, left to the supplier's package.
  - 4.2 characteristic: the formula d Tr(W) = Σ_a Tr(∂_a W·da) holds in every characteristic, so no
    change.
- Two new supplier roadmaps are cited by 6.1, both on main and outside the merge order: ReductiveGroups
  §7.1 and GroupSchemesOverABase §3.5. The edge count reported by the gate did not change.
- The `sources.toml` `cited_for` lists changed as follows:
  - BBDJS15 adds 2.4.
  - DM20 adds 4.2 and 4.5.
  - JOY07A adds 6.3.
  - JOY07B drops 6.4: its Definition 5.13 moved to the 6.1 header.
  - JS12 adds 6.1.
  - BLM24 adds 9.1.
  - ALP13 adds 4.2.
