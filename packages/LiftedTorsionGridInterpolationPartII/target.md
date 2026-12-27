Verdict: part-ii
Name: LiftedTorsionGridInterpolationPartII
Base: LiftedTorsionGridInterpolation
Owner: none

# Lifted torsion grid interpolation, Part II: the sheet of a test prime, local analysis on deep discs, Newton lifting, rivers, wraps and the Frobenius data on the grid

This target was filed as board issue #46057. Its filed text (`packages/LiftedTorsionGridInterpolationPartII/filed.md`)
is the specification: sixteen sections in three layers, every theorem of §§1–15 restating a declaration of
the collection's Lean in fifteen files of `lean/OAI/NumberTheory/RankCircuits/Crystal`, and §16 a comparison
with the manuscript. The report (`packages/LiftedTorsionGridInterpolationPartII/reports/TARGET-LiftedTorsionGridInterpolationPartII.md`)
records the searches and spot checks.

## Scope

**The family.** LiftedTorsionGridInterpolation is filed in three parts, each its own target.

| Part | Roadmap | Board state (2026-12-27) |
| --- | --- | --- |
| I | LiftedTorsionGridInterpolation | target #46056, claimed; triaged in parallel on another worker, no brief yet |
| II | this roadmap | target #46057 |
| III | LiftedTorsionGridInterpolationPartIII | target #46830, open |

Part I owns values (a non-archimedean absolute value v on ℂ with an element s, 0 < v(s) < 1, and the balls
B_i), budgeted filtrations with their soft filtrations, fractions and packs, the two estimates, pull-backs and
tensor filtrations, the quadratic order O of a Frobenius trace, sheets with poles, the clean class, sparse
integration, centre and crystal filtrations with the full class, tiles, stones and effects. Part II, this
roadmap, continues Part I in the same direction: it instantiates Part I's sheet at a test prime of a job of an
elliptic curve environment, proves that this sheet carries both of Part I's classes, and builds on it the
local analysis and the Frobenius tools that Part III needs. Part III constructs Frobenius data at every test
datum and does the global interpolation. So the verdict is `part-ii`, starting where Part I stops.

**What this part owns** (the filed text, sections renumbered by C1).

1. *Layer 1, the test prime and local analysis.*
   - 1.1 (filed §1): test data, their place w, the value p = (v, s) with s^16 = q, deep, wet and sky points,
     the sheet of a test datum (M = d, L = G_N, pin b) and the grid facts; headline 1.1(d), the sheet is
     clean and full.
   - 1.2 (§2): drops and taps; interpolation on deep discs; the passage of a tap's budget to a drop's in a
     soft filtration and in fractions.
   - 1.3 (§3): stars (nonzero points of G_d), the beacon, the shifted coordinate l_A and key_A; ρ-exact
     values and solvability of l_A(P) = c.
   - 1.4 (§4): defects, echoes (approximately additive functions on the sky), zooms by q^i, and the echoes
     ice_i, heat_A, fire_i, smoke_i with additivity to depth 16i.
   - 1.5 (§5): Newton lifting of points: the division-free Bezout identity, one Newton step multiplying the
     budget by 8 and doubling the depth, and the headline 1.5(d) with budget n³D.
2. *Layer 2, on the sheet of a test prime.*
   - 2.6 (§6): chord certificates, slopes in soft filtrations, and the merge theorem.
   - 2.7 (§7): sparse and spray filtrations, and sparse integration into fractions of the crystal filtration.
   - 2.8 (§8): spans, paths and rivers; the spring; the reduction along a river (headline 2.8(f)).
   - 2.9 (§9): Frobenius to depth 16, the spin, and the Frobenius effect (headline 2.9(c)).
   - 2.10 (§10): the norm form of lifting the exponent, fuse, float, bubbly numbers and foam, and
     multiplicative integration (headline 2.10(e)).
   - 2.11 (§11): halos based at a pole (lamp_a) and their budgets for deep twists.
   - 2.12 (§12): wraps, their laws, the split into stones and the budget of a wrap with deep twist.
3. *Layer 3, the Frobenius data.*
   - 3.13 (§13): Frobenius data as a structure of hypotheses, the action of O on grids and the adjunction for
     the Weil pairing χ_d (headline 3.13(d)).
   - 3.14 (§14): effects of the elements of O.
   - 3.15 (§15): correction factors, and the bridge and the join (headlines 3.15(d), (e)).
4. A closing section "Relation to the manuscript" (the filed §16), not a `### k.n` target.

**Boundaries.**

- *Part I's objects are cited, never restated*: values and balls, filtrations, Fr, packs and hardening, the
  estimates, pull-backs and tensor filtrations, the order O with ω² = −q + τω, conjugation and size, sheets,
  poles, X_a, Y_a, η_a, den_A, Mild_A, Approx_n, peaks, the clean class, keys and dictionaries, sparse
  integration, centre and crystal filtrations, beads, samples and the full class, quads and tiles, stones and
  the bead combination, and effects with their laws.
- *The environment's objects are cited*: the torus, grids, the phase and χ_n, theta data, σ, ψ_z, S(d, z)
  and their calculus, the coordinates x, y, ζ and the slope, chord slopes, theta models with the action of
  the automorphisms of ℂ, bad primes, environments, jobs, main and full (EllipticCurveEnvironments); the
  sections X, Y, zeta sums, elliptic functions on a set, ρ_w with its ultrametric law, transport across
  automorphisms, δ_w, N_w, the slack and weights (EllipticCurveEnvironmentsPartII); separation of torsion,
  the grid maximum principle, filled families, the Schwarz bound and coins (EllipticCurveEnvironmentsPartIII);
  buoys, halos with their laws and interpolation on standard discs (EllipticCurveEnvironmentsPartVI).
- *Not here, the construction of Frobenius data.* 3.13(a) is a structure whose fields are hypotheses
  everywhere in this part. Part III builds one at every test datum, given the class of place data
  (LocalDifferentsThroughEmbeddings 3.8(b)), from EllipticCurveEnvironmentsPartVI 2.2(c), (d), (f), and proves
  τ² + 1 ≤ 4q. The characteristic relation for an actual Frobenius element is EllipticCurveEnvironmentsPartVI
  2.2(e); here the relation 3.13(b) follows from the deep field of the data. These are different hypotheses,
  so there is no second owner.
- *Not here, the classical theory, which stays a comparison*: the formal group and its logarithm
  (EllipticCurves §1.10), the Frobenius in the endomorphism ring (§1.12), reduction (§4.2) and the adjoint law
  of the Weil pairing (Layer 2; Tau Ceti `TauCeti.Isogeny.weilPairing_eq_weilPairing_dual`); Hensel lifting on
  Weierstrass curves (Tau Ceti `WeierstrassCurve.Affine.exists_nonsingular_residue_eq`) and quantitative
  Newton lifting of a root over a discrete valuation ring (MassFormula §1.1); lifting the exponent for natural
  numbers (PrimitivePrimeDivisors §1.4, Mathlib `Nat.multiplicity_pow_sub_pow`) and for a prime element of a
  domain (Mathlib `emultiplicity_pow_prime_pow_sub_pow_prime_pow`); the local parameter x/y and its additivity
  defect (EllipticCurveEnvironmentsPartIII 1.1(b)–(c)), which is not the echo calculus of 1.4.

**Consolidation.** I compared the target with every open target and design on the board by object (report).
No other target or design plans test data, drops and taps, echoes and zooms, Newton lifting with budgets in a
filtration, rivers, foam, lamps based at a pole, wraps, correction factors or Frobenius data on the complex
grid. The two other parts of this roadmap own Part I's and Part III's objects. FrobeniusShearsOnGrids (Parts
II–IV) restates other files of the same Crystal folder (Litmus, Seal, Breeze, Whirl, Maneuver, Mesh, Sole,
Occlusion, Duet, Wire, …), on the internal master grid, and builds on Parts I and III, not on this part.
EllipticCurveEnvironmentsPartVI owns the halos and the disc interpolation this part applies. No merge, and no
duplicate.

## Corrections and conventions (binding on the design)

- **C1, section ids.** Keep the filed numbering with the filed § number as the minor id, as the family does
  (EllipticCurveEnvironments and its parts, AnalyticRankFromPrimeSumsPartII): Layer 1 is 1.1–1.5, Layer 2 is
  2.6–2.12, Layer 3 is 3.13–3.15. Clause letters stay as filed. New clauses take the next free letter of their
  section and are never inserted between filed clauses: 1.5(e) for G1, 2.10(f) for G2, 3.13(e) for G3. The
  Conventions say once that "§n(x)" in a consumer's filing is clause (x) of the section whose minor id is n.
  Part III's filing cites §§1, 8, 9(a), 12(a)–(c), 13(a)–(b), 14(d), 15(e) and §16; they are 1.1, 2.8, 2.9(a),
  2.12(a)–(c), 3.13(a)–(b), 3.14(d), 3.15(e) and "Relation to the manuscript".
- **C2, supplier ids.** Cite each supplier at the ids of its own text, not at the filed § letters:
  - Part I (LiftedTorsionGridInterpolation) at the ids its brief and design fix. If they keep the family
    convention, filed Part I §n is 1.n for n ≤ 8 and 2.n for 9 ≤ n ≤ 16, and §17 is its "Relation to the
    manuscript". Follow its design if it renumbers.
  - EllipticCurveEnvironments (README of content PR #9292): §1 → 1.1, §3 → 1.3 (χ_n is 1.3(c)), §§5–7 →
    2.5–2.7, §8(d) → 3.8(d), §9(a) → 3.9(a), §10 → 3.10(c)–(d), §12 → 4.12, §13(c), (d) → 4.13(c), (d).
  - EllipticCurveEnvironmentsPartII (board design): §1(b), (d) → 1.1(b), (d); §2(e) → 1.2(e); §3(b), (d) →
    1.3(b), (d); §7(a)–(d) → 2.7(a)–(d); §11(d) → 3.11(d); §14(a)–(d) → 4.14(a)–(d); §15(b) → 4.15(b).
  - EllipticCurveEnvironmentsPartIII (board design): §1(e), (f) → 1.1(e), (f); §2(c), (e) → 1.2(c), (e);
    §3(c) → 1.3(c); §§5–6 → 2.5–2.6.
  - EllipticCurveEnvironmentsPartVI (board brief, C1 there): §1(d)(iii) → 1.1(d)(iii); §2 → 2.2; §3(b),
    (g)–(i) → 3.3(b), 3.3(g)–(i), with the roman subclauses 3.3(h)(ii), (vi); its "Notation" stays a
    Conventions bullet named Notation.
  - Signed citations for names with an open content PR (EllipticCurveEnvironments, LocalDifferentsThroughEmbeddings
    #9539); the bare form `Name id` on *Needs:* lines for board-only suppliers (Part I, EllipticCurveEnvironmentsPartII,
    III, VI) until they reach a PR.
- **C3, homonyms.** Fix one meaning per symbol in the Conventions and say where the others live:
  - ρ: the disc function ρ_w here; the complex number t/2 + i√(4q − t²)/2 of Part I's order (Part I's filed
    §8); the radicand of a base (EllipticCurveEnvironments 4.12).
  - Δ: 4α³ + 27β² in 1.5 and 2.6, with Δ_E = −16Δ the discriminant; Part I's difference operator Δ_g f in
    2.7, 2.8 and 2.10; state which discriminant EllipticCurveEnvironmentsPartII 2.7(c), (d) uses (both are
    units at a good prime, so no estimate changes).
  - N: the full level, except in 3.15, where N = q + 1 − τ (as filed).
  - t: a point of G in Layer 3; the trace is τ (Part I writes t).
  - σ: an automorphism of ℂ in 2.9 and Layer 3; the theta function in 1.1 and 2.11.
  - s: the value's element (s^16 = q); s_w is the slack. v: the absolute value |·|_w here; Part III's filing
    uses v for the embedding of a test datum. b: the pin (auxiliary torsion point); the coefficients of E are
    written α = a, β = b in 1.5 (as filed). ε = v(s); EllipticCurveEnvironments has a multiplier ε(l).
  - clean: Part I's clean sheets; EllipticCurveEnvironmentsPartVI's clean place (its 3.3(j)) and the Lean's
    `Rain.clean` (q ∉ 𝔅) are other notions.
  - key_A is not a key of a basket (Part I's filed §11); lamp_a is not a lamp of EllipticCurveEnvironmentsPartVI
    3.3(b); ice_i here is not the `ice` of FrobeniusShearsOnGridsPartIII (Crystal/Whirl).
- **C4, the Frobenius data stay hypotheses.** 3.13(a) is a structure with six fields (σ; τ; τ² + 1 ≤ 4q; σ a
  Frobenius to depth 16; the deep relation on full; the polynomial pairs at every (i, j)); every statement
  of 3.13–3.15 takes it as data. No sorry'd instance and no axiom. Part III's construction is cited as the
  consumer that discharges it.
- **C5, division.** The Lean divides with x/0 = 0. Every quotient in the README carries its side condition:
  key_A and foam (s ≠ 0, n ≠ 0 in fuse_n), the unit denominators of fractions, tail (x(P) − x(tail point) a
  unit, 2.8(e)), corr (lamp₁ a unit, 3.15(b)), wraps (D(x) a unit, 2.12(a)).
- **C6, statuses.** T1 as filed for every section: the routes are complete from Mathlib, Tau Ceti, the cited
  roadmaps and earlier sections, and the budget inequalities are written out (U ≥ 100, U^10000 < d²). The
  spot checks of the report (1.5(a), 2.6(a), 3.13(c), 3.15(b) and every displayed budget comparison of
  2.8–3.15) found no error; the design writes the remaining ones.
- **C7, the acceptance test.** `Suggested.lean` states what is statable at the pins:
  - G2 over any field with a non-archimedean `AbsoluteValue` (Mathlib `IsNonarchimedean`);
  - 1.5(a), the Bezout identity c_x(3x² + α) − c_y·2y + c_e·err = 1 and the quadratic update of err, as
    identities over a field with 2 ≠ 0 and Δ ≠ 0;
  - 2.6(a), the chord certificate f(x − u) + g(y + w) = 1 for a chord slope (EllipticCurveEnvironments 3.9(a)
    restated as two equations);
  - G3, the abstract adjunction, with Mathlib `LinearMap.IsAdjointPair` (Mathlib/LinearAlgebra/SesquilinearForm/Basic.lean)
    on a ℤ-bilinear map into `Additive M` and Mathlib `QuadraticAlgebra ℤ (−q) τ` for O.

  The headlines 1.1(d), 1.5(d), 2.8(f), 2.9(c), 2.10(e), 3.13(d), 3.15(d)–(e) live on Part I's filtrations and
  on the environment's jobs, which are roadmap carriers, not declarations at the pins (EllipticCurveEnvironments'
  `Suggested.lean` stops at `ThetaBase`). The README says they are not statable at the pins; the file defines no
  Env, Job, Rain or Series again, with or without sorry.
- **C8, Relation to the manuscript.** The filed §16 becomes the closing section, with M1 = OAI26BSD cited by
  printed number and page (Sources). It may add one line: §4.10.1 (p. 273) fixes the auxiliary point of order
  prime to the level, divisible by two primes, while the job's pin has order d⁸ (EllipticCurveEnvironments
  4.13(c)); Part III's filing records the same difference, so the line cross-refers rather than repeats.

## Final targets

Notation as in the filed text and C3: J a job of an environment E with d = ℓ^k, N = 32d^32, main, full,
G = G_d; r a test datum (q, the test-prime statement, e: K → ℂ_q) with place w, v = |·|_w, ρ = ρ_w, s^16 = q,
ε = v(s); C⁽ⁿ⁾ the crystal filtration of the pin b at depth n and Q⁽ⁿ⁾ its stone with itself (Part I).

**Headlines, as filed.**

- **1.1(d) (the two classes).** For every test datum r of a job of an environment, the sheet of r (M = d, the
  theta data of E, the value (v, s), L = G_N) is clean (Part I's class of clean sheets) and full (Part I's
  class of full sheets). Lean: `Rain` instances `Clean`, `Full` (Crystal/Rain.lean:125, :137).
- **1.5(d) (Newton lifting).** For a filtration S on X with budgets ℕ, n ≥ 16, A: X → T² with ρ(A(t)) = 1 and
  x∘A, y∘A ∈ S⁽¹⁶⁾_D, there is P: X → T² with A(t) − P(t) deep for every t and x∘P, y∘P ∈ S⁽ⁿ⁾_(n³D).
  Lean: `basin` (Crystal/Basin.lean:131).
- **2.8(f) (reduction along a river).** For a river of span U (U a span: 100 ≤ U, q ≤ U, U^10000 < d²),
  t ↦ x(A(t) + beacon), y(A(t) + beacon) and s·ζ(A(t) + beacon) lie in Fr(C⁽ᵁ²⁾)_(U^50). Lean: `reduced`
  (Crystal/Meander.lean:195).
- **2.9(c) (Frobenius effect).** For σ a Frobenius to depth 16, U a span and n ≤ U², the spin t ↦ σ·t of σ
  on G has the effect (b, n, q, U^60) of Part I. Lean: `Frost.effect` (Crystal/Frost.lean:98).
- **2.10(e) (multiplicative integration).** For bubbly-valued f, u: G → ℂ, a pole a, 0 < D,
  4(n + 1)D < d², t ↦ f(t + g)u(t) in the D-th set of the spray filtration of (a, g) at depth n + 9 for every
  g, and f·u in the D-th set of the sparse filtration of a at depth n + 9: f ∈ Fr(C⁽ⁿ⁾)_(n((n+1)D+6)).
  Lean: `foam_collect` (Crystal/Bubbles.lean:177).
- **3.13(d) (adjunction).** Given Frobenius data at r, with π the spin of σ and π̄ = τ − π:
  χ_d(πx, y) = χ_d(x, π̄y), and χ_d(α·x, y) = χ_d(x, ᾱ·y) for every α ∈ O, for x, y ∈ G. Lean: `dual`
  (Crystal/Winter.lean:150), χ_d being `Grid.chi` (EC/Phase.lean).
- **3.15(d) (bridge).** Given Frobenius data, for y ∈ Γ_d, a span U, n ≤ U, a wrap h of degree 1 and twist y
  and a wrap g of degree d′ and twist σ·y: t ↦ s^(24n)·h(π̄t)/g(t) ∈ Fr(C⁽²⁵ⁿ⁾)_(d′+U^100). Lean: `bridge`
  (Crystal/Rime.lean:141).
- **3.15(e) (join).** Given Frobenius data, for m, k ∈ ℤ, y ∈ Γ_d, a span U, n ≤ U, wraps h (d′, y),
  f (e, m·y), g (l, k·σ·y), 2m²d′ + e + 2 ≤ i, 2k²d′ + 3 ≤ j and i, j < d²:
  t ↦ s^(24n)·h(m t₁ + k π̄t₂)/(f(t₁)g(t₂)) ∈ Fr(Q⁽²⁵ⁿ⁾)_((i, jq + l + U^110)). Lean: `join`
  (Crystal/Rime.lean:168).

**Further theorems of the filing** (final targets as filed, each with its Lean declaration in its Source
line): 1.2(b)–(c) (`Tap.interp`, `Tap.at_drop`, `Tap.fr_scaled`, `Tap.fr`), 1.3(d) (`Star.l_surj`,
`deep_surj`), 1.4(b)–(e) (`Echo.bound`, `Echo.mult`, `Echo.err`, `Echo.add`, `ice_add`, `fire_add`), 2.6(c)
(`merge`), 2.7(a)–(b) (`collect`, `collect_small`), 2.8(b) (`spring`), 2.11(c) (`lamp_small`), 2.12(d)–(e)
(`split`, `Wrap.fr_deep`), 3.13(b)–(c) (`level`, `pi_bijective`, `chi_pi`), 3.14(d) (Crystal/Ice.lean `effect`),
3.15(c) (`corr_pow`, `cross`) and the "also" clause of 3.15(e) (`bar_effect`).

**General forms (new clauses beside the filed ones, C1).**

- **G1 = 1.5(e) (Newton lifting at every place over a good prime).** Let E be a theta model with integers
  a, b (EllipticCurveEnvironments 3.10(c)), w a place of ℂ over a prime p that is good for E
  (EllipticCurveEnvironments 4.11: p ≥ 5 and p ∤ 4a³ + 27b²), v = |·|_w, and s ∈ ℂ with 0 < v(s) < 1; call P
  deep if ρ_w(P) ≤ v(s)^16. Then 1.5(a)–(d) hold for the value (v, s). The filed 1.5 is the case of a test
  datum. The route is the filed one: it uses v(2) = v(4a³ + 27b²) = 1 (p good; EllipticCurveEnvironmentsPartII
  2.7(d) gives |Δ|_w = 1), the surjectivity of x and the coordinate distances of EllipticCurveEnvironmentsPartII
  2.7(c)–(d), and nothing of the job. At a prime dividing 4a³ + 27b² the statement fails as written: Δ⁻¹ ∉ B_0,
  so the Newton step of 1.5(b) is not integral.
- **G2 = 2.10(f) (lifting the exponent for an absolute value).** Let K be a field with a non-archimedean
  absolute value v, p a prime with 0 < v(p) < 1, and x ∈ K with v(x − 1)^(p−1) < v(p). Then
  v(x^n − 1) = v(n)·v(x − 1) for every n ∈ ℕ. The filed 2.10(a) is the case K = ℂ, v = |·|_w, p = q and
  v(x − 1) < ε^8 (then v(x − 1)^(q−1) < ε^(8(q−1)) ≤ ε^16 = v(q)). Route: Tau Ceti
  `TauCeti.exists_pow_sub_one_eq_mul_unit` on the valuation ring R of v (local, with Jacobson radical
  {v < 1}; Mathlib `ValuationSubring`), with c = (x − 1)^(p−1)/p, so that p(x − 1)c = (x − 1)^p and v(c) < 1;
  integers prime to p are units of R. The threshold is sharp: a primitive p-th root of unity ζ in ℂ_p has
  v(ζ − 1)^(p−1) = v(p), and v(ζ^p − 1) = 0 while v(p)·v(ζ − 1) > 0. Neither Mathlib nor Tau Ceti has this
  equality for an absolute value (report).
- **G3 = 3.13(e) (the abstract adjunction, and every level).** Let A be an abelian group, M a commutative
  group, χ: A × A → M a bicharacter, q, τ ∈ ℤ, and π an additive bijection of A with π∘π = τπ − q and
  χ(πx, πy) = χ(x, y)^q. Then α·x = re(α)x + im(α)πx makes A a module over O = ℤ[ω]/(ω² − τω + q) (Mathlib
  `QuadraticAlgebra ℤ (−q) τ`), and χ(α·x, y) = χ(x, ᾱ·y) for every α ∈ O, that is, α and ᾱ form an adjoint
  pair. Route: the filed route of 3.13(d) (y = πy′, π̄π = q, bilinearity). Instances: 3.13(d) at level d,
  and, given Frobenius data, every level n dividing N, where 3.13(b) gives the action on G_n and the route of
  3.13(c) gives χ_n(πx, πy) = χ_n(x, y)^q (v(n) = 1 since q is prime to N, χ_n(x, y) ∈ K since G_n ⊆ full).

## Suppliers

All are earlier in the merge order or must be placed before this part (Risks).

- **LiftedTorsionGridInterpolation (Part I)** — the base. Filed §§1–3 (values, filtrations, Fr, packs,
  estimates), 5 (pull-backs, tensors), 8 (the order O), 9–10 (sheets, Mild, Approx, peaks, the clean class),
  11 (keys), 12 (sparse integration), 13 (centre and crystal filtrations, beads, samples, the full class),
  14 (quads and tiles), 15 (stones, the bead combination), 16 (effects and their laws (a)–(d)). Target #46056,
  no ORDER line yet.
- **EllipticCurveEnvironments** (ORDER 93; content PR #9292): 1.1, 1.3(c), 2.5–2.7 (2.6(b) translation of
  sections), 3.8(d), 3.9(a), 3.10(c)–(d), 4.11 (good primes, for G1), 4.12, 4.13(c)–(d).
- **EllipticCurveEnvironmentsPartII** (ORDER 173; board design): 1.1(b), (d), 1.2(e), 1.3(b), (d), 2.7(a)–(d),
  3.11(d), 4.14(a)–(d), 4.15(b).
- **EllipticCurveEnvironmentsPartIII** (ORDER 639; board design): 1.1(e)–(f), 1.2(c), (e), 1.3(c), 2.5, 2.6.
- **EllipticCurveEnvironmentsPartVI** (board brief; design #47825 blocked; no ORDER line): Notation (the world
  of a place of K), 1.1(d)(iii) (buoys), 3.3(b), 3.3(g)–(h) (halos, their absolute value and forward
  differences), 3.3(i) (interpolation on standard discs, used by 1.2(b) with r = ε^8, A = 1). It does not cite
  this part, so there is no cycle. Its 2.2 is a comparison for 3.13 (C4).
- **Mathlib**: `AbsoluteValue`, `IsNonarchimedean`, `Valuation.integer`/`ValuationSubring` (local ring),
  `IsAlgClosed.exists_pow_nat_eq` (s with s^16 = q), `QuadraticAlgebra`, `LinearMap.IsAdjointPair`,
  `Polynomial` (degree bounds of 3.13(a)).
- **Tau Ceti**: `TauCeti.exists_pow_sub_one_eq_mul_unit` (TauCeti/RingTheory/Jacobson/LiftingTheExponent.lean;
  for a commutative ring R, v in the Jacobson radical, p(x − 1)v ∣ (x − 1)^p and the prime-to-p part of n a
  unit), for 2.10(a) and G2. Comparisons only: `WeierstrassCurve.Affine.exists_nonsingular_residue_eq`,
  `TauCeti.Isogeny.weilPairing_eq_weilPairing_dual`.
- **Comparisons only**: EllipticCurves §§1.10, 1.12, 4.2 and Layer 2; PrimitivePrimeDivisors §1.4; MassFormula
  §1.1.

The filed text asks no supplier for an addition. Every supplier clause it cites is stated where cited (report).

## Consumers

- **LiftedTorsionGridInterpolationPartIII** (#46830): 1.1 (test data, the value, the two classes, the grid facts
  of 1.1(c)), 2.8(a) (spans), 2.9(a) (Frobenius to depth 16), 2.12(a)–(c) (wraps), 3.13(a)–(b) (the structure it
  constructs and the action of O), 3.14(d), 3.15(e) (the join), and the comparison of §16.
- Through Part III, the collection's two end goals named in the filing (ZerosOfEllipticLFunctions and
  RankAndOrderOfVanishing) and the FrobeniusShearsOnGrids parts that build on Part III.
- No other open target cites this part (board search of "LiftedTorsionGridInterpolationPartII": #46056, #46057,
  #46830 only).

## Sources

- **OAI26BSD** — OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, December 19,
  2026 edition, repository openai/math (commit 25d68c0), PDF read from the authors' repository
  (`author-page`, certified). Printed page numbers equal page positions. Cited: §4.10 (p. 272), §4.10.1
  (pp. 272–273; the pairing law on p. 273), Definition 4.112 (p. 273), Theorem 4.113 (p. 274) and its proof,
  §4.10.2 (p. 274), §4.10.3 and Definition 4.115 (p. 276), Definition 4.116 (p. 277), Theorem 4.121 (p. 286)
  and its proof. Not peer reviewed.
- **OAI26lib** — the formal library of the same repository, `lean/OAI/NumberTheory/RankCircuits/Crystal/`
  Rain, Drops, Stars, Log, Basin, Merge, Spray, Meander, Frost, Bubbles, Beacon, Wrap, Winter, Ice, Rime, and
  `EC/Phase.lean` (`Grid.chi`), read as text at commit 25d68c0 (`author-page`, certified; Apache 2.0 licence
  file, no copyright line in these files). Every filed file-line locator matches the file (report); no file has
  a sorry. Cited by path and declaration name in the README.
- The manifest is `packages/LiftedTorsionGridInterpolationPartII/sources.toml` (both keys, `sources check`: 0
  problems). No text is missing; no `needs-references.toml` was written.

## Risks

- **Suppliers not yet sequenced.** Part I (#46056) and EllipticCurveEnvironmentsPartVI (brief only; design
  blocked) have no ORDER line, and EllipticCurveEnvironmentsPartII and III are board designs. This part comes
  after all four. If a supplier's design renumbers, C2 follows it. The section check may refuse signed
  citations of board-only suppliers; use the bare form there (C2).
- **Part I's ids are not fixed yet.** Its brief is being written in parallel. The design must read Part I's
  brief (or design) before writing Needs lines, and keep the filed Part I § numbers only as a last resort.
- **The acceptance test is thin.** Only G2, G3 and the identities of 1.5(a) and 2.6(a) are statable at the pins
  (C7). A design that redefines Env, Job, Rain or Part I's Series in `Suggested.lean`, or uses sorry'd data,
  fails principle 6.
- **Homonyms** (C3). ρ, Δ, N, t, σ, s, v, b, ε, clean, key, lamp and ice each carry two or three meanings
  across this family; a section that mixes them is wrong on the page.
- **Budget arithmetic.** About forty displayed inequalities between powers of U and depths carry the T1
  statuses of 2.8–3.15; the Lean closes them by its own tactic and shows none. The report checks the displayed
  ones; the design writes every one it uses.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built; the manuscript is a
  preprint, not peer reviewed. The filed routes are self-contained from Mathlib, Tau Ceti and the cited
  roadmaps, so no statement rests on the manuscript.
