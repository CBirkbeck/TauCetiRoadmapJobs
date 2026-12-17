<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36674#issuecomment-7793455156 -->
Red team round 1 pass b (claude) of eb2fc85

Verdict: accepted

**Source independence:** 17 passages compared with 13 sources, none reproduced (longest shared run seven words, a standard name; see N01); largest share KS08, 40 of 358 source citations; contents compared with KS08: independent (only 10.1–10.4 draw on its §§3–6, in an order the needs lines 10.2 → 10.1 and 10.4 → 10.1–10.3 force, and the other eleven layers have no counterpart there).

**Research link:** Layers 2–3 define the objects of Joyce (2015) and Brav–Bussi–Dupont–Joyce–Szendrői (2015); Layer 6 those of Joyce–Song (2012); Layers 7–8 those of Kontsevich–Soibelman (2011), Davison–Meinhardt (2020) and Davison–Hennecart–Schlegel Mejia; Layer 10 those of Kontsevich–Soibelman (2008). Rests on the README's sources, read at their locators.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding. Three small corrections and two format notes, none blocking. The whole of
`packages/DonaldsonThomasTheoryDictionary/README.md` (2536 lines), `Suggested.lean` (77 lines) and the five
units under `additions/` were read; every Check that states a value was recomputed (table below).

## C01 — Two proof routes attribute to Orbifolds §4.3 a descent statement that it makes only for submersions

An implementer who opens Orbifolds §4.3 for the step finds a theorem with a hypothesis the two uses do
not meet. Orbifolds §4.3 asks to "prove realization descent for the Čech nerve of a numerable
surjective submersion" from local sections, a partition of unity and the barycentric contraction; its
setting is Lie groupoids. The new unit EtaleHomotopyTypes §5.4 (`packages/DonaldsonThomasTheoryDictionary/additions/betti-descent-smooth-surjections.md`,
second paragraph) says that "Orbifolds §4.3 builds from exactly these data a weak equivalence" and
applies it to `U^an → V^an` with `V` singular or nonreduced (its own first two Checks: the node and
`Spec ℂ[ε]/ε²`); README 4.5 (the Atlases bullet, line 913) applies "the barycentric construction of
Orbifolds §4.3" to `S^an × EG^an → (S^an × EG^an)/G^an`, again not a map of manifolds. The unit does
give the argument (the barycentric section and the straight-line homotopy) and says that no manifold
structure is used, so the statement of §5.4 is supported; only the attribution is off. Smallest change:
in the unit, state the topological step as part of what §5.4 proves ("for a continuous surjection
`p : E → B` with local sections over an open cover carrying a subordinate locally finite partition of
unity, the fat realization of the Čech nerve of `p` maps to `B` by a weak equivalence, by the argument
of Orbifolds §4.3, which uses no smoothness"), and in README 4.5 cite EtaleHomotopyTypes §5.4 for that
step, keeping Orbifolds §4.3 as the source of the method. Tested on the node `V : xy = 0`,
`U = V × 𝔸¹`: the step is then a statement about the continuous map `V^an × ℂ → V^an`, which the
reworded sentence covers and a theorem about submersions does not.

## C02 — The affine splitting theorem holds for every K-algebra, so the finite-type hypothesis of `sSections_map_eq_span_idempotents` is not needed

The Lean statement and the sentence of README 2.1 ("This holds for every finitely generated K-algebra
A", line 289) are true; the hypothesis `[Algebra.FiniteType K A]` can be dropped, which a general
library would prefer. Proof without it: let `f : A` with `df ∈ I·Ω_A` and let `P ⊇ I` be a prime. The
image of `df` in `Ω_(κ(P)/K)` is zero, and in characteristic 0 the kernel of `d` on a field extension
of `K` is the algebraic closure of `K` in it, which is `K`; so `f` has a value `c_P ∈ K` at every
point of `V(I)`. The sets `V(f − c) ∩ V(I)`, `c ∈ K`, are pairwise disjoint, cover `V(I)`, and are
open in the constructible topology, which is compact; so finitely many values occur, the sets are
clopen, and `f` minus the corresponding combination of idempotents lies in every prime over `I`,
hence in `√I`. The converse (lifting an idempotent modulo the nil ideal `√I/I²`) never used
finiteness. Instance: `A = K^ℕ`, `I = 0`, where `f = (a_n)` with infinitely many values has a
transcendental image in a non-principal ultrapower of `K`, so `df ≠ 0`, as the statement requires.
The author may prefer to keep the hypothesis; if it is dropped, the docstring's "for every finitely
generated `K`-algebra" and line 289 change with it.

## C03 — The Conventions bullet on descendents does not say which two things "differ by (−1)^k"

In the Conventions (lines 97–98), "For stable pairs the two differ by (−1)^k" follows a sentence that
names one operator and two complexes, so a reader cannot tell what is compared; `ch_(k+2)(I•)` and
`ch_(k+2)(𝔽)` differ by −1, not by (−1)^k. Section 11.3 (Sign conventions, lines 2224–2225) has the
intended statement: `τ_k(γ)` and the operator `π_*(ch_(k+2)(𝔽)·π_X^*γ ∩ π^*c)` differ by (−1)^k,
since (−1)^(k+1)·(−1) = (−1)^k. Say that in the Conventions.

## N01 — The definition of an ind-constructible category in 10.1 keeps the order of the items of its source

The bullet "Ind-constructible categories" (lines 1852–1866) lists objects, bundles of morphisms,
compositions, the A∞ identities, the weak unit and local regularity in the order of KS08 Definition 8.
No sentence is reproduced (the longest shared run is the name "bundles of morphisms of degree n"), and
a definition's data can hardly be listed otherwise; a rewording that leads with what the roadmap uses
(the bundles `EXTⁱ` and the stack of objects) would remove the resemblance. Optional.

## N02 — The header of `Suggested.lean` could say that the theorem is the only statable headline of four

The module docstring lists what is stated and what is not; a first sentence "one of the four headline
statements of the README is statable at the pins" would let a reader match it against the README's
list at a glance. Wording only.

## Running table: declarations of `Suggested.lean`

| declaration | context | README statement | values computed | result |
|---|---|---|---|---|
| `sSections` (def, real body) | `K` a field, `A` a commutative `K`-algebra, `I` an ideal; no section variables | 2.1, affine form: `ker(A/I² → Ω_A/I·Ω_A)` | `A = K[x]`, `I = (x²)`, char ≠ 2, 3: preimage of `I·Ω` is `{f : f′ ∈ (x²)}`, image in `K[x]/(x⁴)` is `K ⊕ K·x³`, as the first Check of 2.1. `I = ⊤`: `A/I² = 0`. Wrong model "`ker(A/I → Ω/IΩ)`" is excluded: it is not well defined on `A/I` | is the stated object |
| `sSections_map_eq_span_idempotents` | adds `IsAlgClosed K`, `CharZero K`, `Algebra.FiniteType K A`; all binders explicit in the elaborated type | 2.1, affine form, and the second headline | `A = K[x]`, `I = (x²)`: image in `K[x]/(x)` is `K`, idempotents `{0, 1}`, span `K`. `A = K × K`, `I = 0`: `Ω = 0`, both sides `K²`. `A = 0`: both `⊥`. `I = ⊤`: both `⊥`. Char `p`, `A = K[x]`, `I = 0`: left `K[x^p]`, right `K` (fails, hypothesis needed). `K = ℝ`, `A = ℂ`, `I = 0`: left `ℂ`, right `ℝ` (fails, hypothesis needed). Both inclusions proved by hand (C02) | true as typed; README generality equals the Lean's |

The elaborated types of both declarations were compared with README 2.1; no binder is lost and nothing
changed. No Lean was run in this pass.

## Running table: the adversarial pass on the README

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 0.1 naive and stack pushforward | `[Spec K/μ₂] → Spec K`; `B𝔾_m → Spec K` | `m_φ = χ(pt)/χ(μ₂) = 1/2`, naive value 1; `χ(Ker) = χ(𝔾_m) = 0`, undefined | agrees with JOY06 Definition 5.1, which allows a kernel of nonzero Euler characteristic |
| 0.1 pullback on CF needs finite type | `⊔_ℕ Spec K → Spec K` | pullback of 1 has infinite support, locally constructible only | correct |
| 0.2 Euler obstruction | smooth `V`; cusp; node; `P ∉ V` | `s(P, V) = [P]`, Eu = 1; `μ⁻¹(0) = Spec K[t]/(t²)`, a Cartier divisor, `s = 2[pt]`, Eu = 2; 1 + 1 = 2; empty fibre, 0 | correct, and equal to the Checks of the added unit §5.14 |
| 0.3 critical loci | `x³` in char ≠ 3 and char 3; `x^p` in char `p`; `x^k` over ℂ | ideal `(3x²) = (x²)`; `d(x³) = 0`; Crit = 𝔸¹; Milnor fibre `k` points | correct |
| 1.1 Behrend function | smooth of dim `n`; fat point; node; `B𝔾_m`; product of fat points | `(−1)ⁿ`; cone `Spec K[x, t]/(x²)`, multiplicity 2 over a point, ν = 2, Milnor formula `(−1)(1 − 3) = 2`; cone `X × 𝔸¹`, `c = −[L₁] − [L₂]`, ν(0) = −2; `1 = (−1)¹ν`, ν = −1; 4 | correct |
| 2.1 sheaf `S_X` | fat point; smooth; char `p` | `d(a + bx + cx² + ex³) ≡ (b + 2cx)dx`, so `K ⊕ K·x³`; `K_X`; `x^p ∈ ker d`, `S⁰ = 0` | correct; splitting needs char 0 |
| 2.2 d-critical loci | `f = 1` on 𝔸¹; `Spec K[x, y]/(x, y)²`; stabilisation | image 1 in `O_(X_red)`, not in `S⁰`; ideal needs `(n − 2) + 3 = n + 1 > n` generators; `Crit(f ⊞ z²) = Crit(f) × 0` | correct |
| 2.4 canonical bundle on stacks | `B𝔾_m`, `s = 0` | pullback formula `(𝔤^∨)^⊗(−2) = 𝔤^⊗2`; κ gives `(Λ¹𝔤)^⊗2` | agree |
| 2.4 `J_Φ` normalisation | stabilisation by `z²` | `q = dz⊗dz` gives `(ξ∧dz)^⊗2`; full Hessian would give twice that | convention pinned |
| 2.5 Bussi's structure | `y = x²` in `ℂ²`; `Ψ(x, y) = (2x, y/2)`; `f = x³/3 − x` | graph of `d(x³/3)`; `Ψ^*(du∧dv) = dx∧dy`, image `v = u²/8`, potential `u³/24`, pulls back to `x³/3`; `f(±1) = ∓2/3`, `f + 2/3 = (x − 1)²(x + 2)/3` | correct |
| 3.1 twist | connected double cover of `ℂ^×` | `H⁻¹` of the twist is `H⁰(L_Q) = 0`, of `ℚ[1]` is ℚ | correct |
| 3.2 twisted monodromy | `f = 0`; `Σ z_i²`, `n = 1, 2`; `x³` | τ = `(−1)^(dim U)`; `M = (−1)ⁿ`, τ = 1; rank 2, eigenvalues the primitive cube roots, τ = −M; stalk Euler characteristic `(−1)ⁿ(1 − χ(MF))`, for `x³` equal to 2 | correct, equal to ν of 1.1 |
| 3.3, 3.4 DT perverse sheaf | point with `z ↦ −z`; `B𝔾_m` with `K^(1/2) = 𝔤` | both signs change, same `Θ_Φ`; `𝔤 ⊗ 𝔤^∨ = O` on pt, `K_(𝔾_m)` on `𝔾_m` | correct |
| 4.2 Euler-form dimensions | `Q = (1 → 2)`, `d = (0, 1)`, `e = (1, 0)` | `−χ_Q(e, d) = 1 = dim Ext¹(S₁, S₂)`; relative dimension of `p` is `χ_Q(d, e) = 0`, and `p` is an isomorphism there | correct |
| 4.2 slope stability | `d = (1, 1)`, `ζ_j = x_j + i`; signs of θ | `−x₂ ≤ −(x₁ + x₂)/2 ⟺ x₂ ≥ x₁`; `Ξ(e) ≤ Ξ(d) ⟺ θ(e) ≤ 0` | correct |
| 4.2 char 2 | `Sym²` of the standard representation of `GL₂` | a complement `xy + αx² + βy²` needs β = 1, α = 1 and α = β = 0 | no complement; correct |
| 4.2 potentials | three loops, `W = Z[X, Y]` | derivatives `[Y, Z]`, `[Z, X]`, `[X, Y]` | correct |
| 4.3 framed moduli | `(m, n, d) = (1, 0, 1)`, `(0, 1, 2)`, `(0, n, d ≤ n)`, `(1, 1, d)` | empty; empty; Grassmannian of dimension `d(n − d)`; `𝔸^d` | nonemptiness criterion and dimension formula correct |
| 4.4 rigidification | zero object; `O ⊕ O[1]`; a family with zero generic fibre | `Aut(0) = 1`; `Ext⁻¹ ⊇ Hom(O, O)`; `End` is a nonzero torsion module, so `Ext⁻¹` of the special fibre is nonzero and the family is not universally gluable | "open and closed" confirmed |
| 4.5 Borel–Moore homology of stacks | `BG`, `G` connected; `B𝔾_m`; `pt → B𝔾_m`; `𝔸¹ × B𝔾_m` | `H^BM_n ≅ H^(−n − 2 dim G)`; degrees −2, −4, …; `[ℙ^(M−1)] ↦ [ℂ^M ∖ 0]`, other classes land in even degree `< 2M`, zero; `ℋ^(2j+1) = ℚ_(𝔸¹)[1]` | correct |
| 4.5 discrete group | `ℂ^×` discrete | `H¹ = Hom(ℂ^×, ℚ) ≠ 0` | correct |
| 5.1 Gieseker order | `O_C ⊕ O_p`; `O ⊕ O` on integral `X` and on `ℙ¹ ⊔ pt`; line bundle on a curve | degree 0 beats degree 1; semistable, not stable; destabilised by `O_pt ⊕ 0`; stable | correct |
| 5.2 tilt slopes | `ω = αH`, `B = bH` | both sides `(ch₂H − b ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b ch₀H³))`, so `w = b²/2 + α²/6`; `μ_(ω,B) = (μ_H − b)/α` | correct |
| 5.3 Mukai pairing | `O_S`, `k(x)` | −2, −1, 0 against `−χ` = −2, −1, 0 | correct |
| 6.1 classes | `[GL₂]`; E-polynomial mod 2; `χ^na` on `pt` and `𝔾_m × B𝔾_m` | `𝕃(𝕃 − 1)²(𝕃 + 1)`; nonzero; 1 and 0 | correct |
| 6.1, 6.3 virtual rank | `BGL₂`; `BB` | `μ₂(T∖Δ) = 1`, `μ₁(T∖Δ) = −1`: `Π₂ = ½[BT]`, `Π₁ = [BGL₂] − ½[BT]`; `Π₁[BB] = [BB] − [BT]`; `Π₁` fixes `[BGL₂] − ½[BB]` | correct |
| 6.2 Hall product | Vect; `Q = (1 → 2)` | `δ₁ * δ₁ = (1 + 𝕃)δ₂`; `δ_(S₂) * δ_(S₁)` all of dimension `(1, 1)`, the other order one point | order convention pinned |
| 6.3 ε | Vect, class 2 | `½(1 − 𝕃)δ₂`, simple pole at 𝕃 = 1 | correct |
| 6.4 Lie algebra and invariants | Jacobi; stable case; point class | cyclic sum `b(a − c) + c(b − a) + a(c − b) = 0`; `−χ(M, −ν_M) = χ(M, ν_M)`; `−χ(X)` | correct; formula is JS12 (5.6)–(5.8) with `χ^na` |
| 7.1 CoHA grading | one vertex; regrading; `W = 0` | `1·1 ∈ H⁻² = 0`; shift `χ_Q(γ₂, γ₁) − χ_Q(γ₁, γ₂)`, +1 for `(1 → 2)`; `H^(n − χ(γ,γ))` | correct |
| 7.2 categorical product | `d = e = 1` | `t₁t₂⁻¹` is the cotangent line of `ℙ¹`, `RΓ(O(−2)) = ℂ[−1]` | correct |
| 7.2 hypothesis on `W` | Jordan quiver, `W = x³/3 − x` | zero fibre `{0, ±√3}` reduced; `W(x) + W(y)` has nodes at `(1, −1)`, `(−1, 1)` on its zero fibre | correct |
| 8.1 roots | `A₂` form on `ℕ²`; `−2mn` on ℕ; zero form | `(m, m) = 2` only at `e₁, e₂, e₁ + e₂`, the last fails `0 > 0`; difference `2 − 2s + 4Σm_im_j ≥ 2(s − 1)²`; `Σ = {1}` | correct; definition is DHSMB (3.1) |
| 8.1 finiteness | partial sums | distinct, in a finite set | correct, uses cancellation and torsion-freeness, both assumed |
| 8.2 BPS sheaves | Jordan quiver, `W = 0` and `W = x³/3 − x`; three-vertex quiver | `ℚ_(𝔸¹)[1]`; `ℚ₁ ⊕ ℚ₋₁`; pairings −2, −2, −6, −1, −3, −3, kernel `e₃ − e₁ − e₂`, `8 > 4 + 4` fails | correct |
| 9.1 covariance is independent | `k[x]`, `D(xⁿ) = x^(n+1)` | `z⁰` coefficients 0 and `x³` | correct; JOY21 Definition 4.1 has three axioms only |
| 9.2 sign of `E•` | `BGL₁ × BGL₁` | `c₁ = 2(h₁ − h₂)` against `−2(h₁ − h₂)` | convention pinned; formula is JOY21 (4.10) |
| 10.1 finite type is needed | `k⟨x, y⟩/(x yⁿ x)` | `x yⁿ x ∉ 𝔫I + I𝔫` for every `n` | `Ext²(k, k)` infinite-dimensional; correct |
| 10.2 Milnor fibres | `x^k`; smooth point | `Z = [μ_k]Σ(T^k/𝕃)^j`, limit `−[μ_k]` | correct |
| 10.4 products | `xy`; `(1 − [μ₂])²` | coefficient `(n − 1)(𝕃 − 1)𝕃^(−n)`, `MF₀ = 1 − 𝕃`; 1 with the fibre product, 𝕃 with convolution | correct |
| 10.4 invariants | one spherical object; two orthogonal ones | `𝕃^(n²/2)/[GL(n)]`; `𝕃/(𝕃 − 1)² = (𝕃^(1/2)/(𝕃 − 1))²` | correct; weight is KS08 Definition 17 |
| 11.1 stable pairs | `(O_C(D), s_D)` | `χ = deg D + 1 − g`, so `Sym^(n+g−1)C` | correct |
| 11.2 Fitting support | `O_C^(⊕2)` | `Fitt₀ = (f²) = Ann²` | correct |
| 11.3 descendents | `τ₀(1)`; `τ₀(D)` on ideal sheaves | degree −2, zero; `(−1)¹(−D·β) = D·β` | correct |
| addition §5.14 | double point; node; bundle | `2[pt]`; `2[pt]`; `i`-th term `s_(i−e)(E ⊕ O) ∩ [X]` against §5.4's definition | correct |
| addition §1.33 | `[𝔸¹/𝔾_m]`, `[ℙ¹/𝔾_m]`, `B(ℤ/p)`, `Bμ_p` | relation not transitive on `[ℙ¹/𝔾_m]` | correct; statements are ALP13 Definition 4.1, Theorem 4.16, Theorem 6.6 |
| additions §1.6, §1.7, §5.4 | `z²` on the disc; `z ↦ z²`; doubled origin | monodromy −1; `f_*f^* = 2`; extra degeneracy | correct |

## Headline theorems and padding

The README names four headline statements. The affine splitting of `S_X` is statable and stated. The
Behrend values need the local Euler obstruction, the twisted monodromy needs vanishing cycles, and the
tilt-slope identity needs the Chern character on a threefold; the pins have none of these (searched:
no Chern or Segre class on Chow groups, no perverse sheaves, no nearby or vanishing cycles on analytic
spaces, no algebraic stacks, no Néron–Severi group, in Tau Ceti or Mathlib), and the module docstring
names each with what it lacks. No statable headline is absent, and nothing is stated through a
stand-in. Neither declaration is padding: the theorem needs the characteristic-0 argument above and
the lifting of idempotents.

## Dependencies

Output of the dependency check: `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`. No UPWARD or CYCLE
line. All suppliers are on main except QuasicoherentSheavesOnPrestacks and
MinimalModelProgramDictionary, which are open pull requests adding new roadmaps, both earlier in the
merge order. CountingBundlesAndHallAlgebrasOfCurves is later in the order and is named only as a
related roadmap that 6.2 does not use. Every `*Needs:*` line was read against the section's text;
forward references (7.1 in the Checks of 8.2, AlgebraicModuliForArithmeticGeometry §7.3 in the Checks
of 5.4) occur in Checks only.

Supplier additions: the five planned statements are each written as a unit (SchemeAndStackFoundations
§5.14 and §1.33, MixedHodgeModulesAndIrregularHodgeTheory §1.6 and §1.7, EtaleHomotopyTypes §5.4), and
the README contains no gap. On main the last units of the four layers are §5.13, §1.32, §1.5 and
§5.3b, and no sentence of the suppliers reserves the new ids. Each unit is in its supplier's
generality, cites sources only with locators the README gives (ALP13, BBDJS15 §2.6, VER76), carries no
record line, and was checked as above. The suppliers' `Suggested.lean` files state headline theorems
and carry no per-section signatures, so no declaration is owed.

Ownership: searched by object on main and in the 40 open roadmaps whose files were given, for the
Behrend function, d-critical loci, Mukai vectors, tilt stability, stable pairs in the sense of 11.1,
motivic and cohomological Hall algebras, stack functions, the local Euler obstruction of a variety,
Gieseker stability, Fitting supports, good moduli spaces, Segre classes of cones, flat pullback on
Borel–Moore homology, ind-constructible categories and noncommutative Hilbert schemes. No second owner:
MinimalModelProgramDictionary §7.3 has Gieseker stability of torsion-free sheaves and is cited;
BridgelandStability §7 has abstract tilts and is cited; ScatteringDiagrams and
MixedHodgeModulesAndIrregularHodgeTheory mention Hall algebras only as out of scope or in a reference.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §1.18 | yes: "Stacks in groupoids, stackification and 2-fibre products" | yes (heading and opening statement read) |  |
| 0.1 | SchemeAndStackFoundations §1.21 | yes: "Quotient stacks, line bundles with a section, root stacks" | yes (heading and opening statement read) |  |
| 0.1 | SchemeAndStackFoundations §1.19 | yes: "Representable morphisms, algebraic stacks and Deligne–Mumford stacks" | yes (heading and opening statement read) |  |
| 0.1 | SchemeAndStackFoundations §1.20 | yes: "Inertia, the setoid criterion, properties of morphisms and presentatio" | yes (heading and opening statement read) |  |
| 0.1 | EtaleCohomologyFoundations §F.2.5 | yes: "Compact-support cohomology" | yes |  |
| 0.1 | EtaleCohomologyFoundations §F.4.2 | yes: "Classical realization and finite-level cohomology limits" | yes (heading and opening statement read) |  |
| 0.1 | EtaleCohomologyFoundations §F.4.3 | yes: "Classical/pro-étale realization comparison" | yes (heading and opening statement read) |  |
| 0.1 | EtaleCohomologyFoundations §F.4.5 | yes: "Rational realization and finite-dimensional cohomology" | yes |  |
| 0.2 | NashBlowups §2.1 | yes: "Definition" | yes |  |
| 0.2 | NashBlowups §2.2 | yes: "Properness and the modification property" | yes (heading and opening statement read) |  |
| 0.2 | SchemeAndStackFoundations §5.2 | yes: "Proper pushforward, flat pullback and the localisation sequence" | yes |  |
| 0.2 | SchemeAndStackFoundations §5.4 | yes: "Projective bundles and Chern classes" | yes |  |
| 0.2 | SchemeAndStackFoundations §5.14 | yes, as a unit this package adds | yes | "Segre classes of cones and of closed subschemes", read in full |
| 0.3 | ComplexComparisonPartII §C-1.1 | yes: "Analytic local models and scheme analytification" | yes (heading and opening statement read) |  |
| 0.3 | ComplexManifolds §7.5 | yes: "The holomorphic cotangent and canonical bundles" | yes (heading and opening statement read) |  |
| 1.1 | SchemeAndStackFoundations §1.18 | yes: "Stacks in groupoids, stackification and 2-fibre products" | yes (heading and opening statement read) |  |
| 1.1 | SchemeAndStackFoundations §1.21 | yes: "Quotient stacks, line bundles with a section, root stacks" | yes (heading and opening statement read) |  |
| 1.1 | SchemeAndStackFoundations §5.5 | yes: "Normal cones, deformation to the normal cone and refined Gysin maps" | yes (heading and opening statement read) |  |
| 1.1 | SchemeAndStackFoundations §1.19 | yes: "Representable morphisms, algebraic stacks and Deligne–Mumford stacks" | yes (heading and opening statement read) |  |
| 1.1 | SchemeAndStackFoundations §1.20 | yes: "Inertia, the setoid criterion, properties of morphisms and presentatio" | yes (heading and opening statement read) |  |
| 1.1 | VirtualFundamentalClass §1.5 | yes: "Normal cones and deformation" | yes (heading and opening statement read) |  |
| 1.1 | VirtualFundamentalClass §5.3 | yes: "Intrinsic normal cone" | yes |  |
| 2.1 | ComplexComparisonPartII §C-1.1 | yes: "Analytic local models and scheme analytification" | yes (heading and opening statement read) |  |
| 2.1 | ComplexManifolds §7.5 | yes: "The holomorphic cotangent and canonical bundles" | yes (heading and opening statement read) |  |
| 2.3 | SchemeAndStackFoundations §1.18 | yes: "Stacks in groupoids, stackification and 2-fibre products" | yes (heading and opening statement read) |  |
| 2.3 | SchemeAndStackFoundations §1.21 | yes: "Quotient stacks, line bundles with a section, root stacks" | yes (heading and opening statement read) |  |
| 2.3 | SchemeAndStackFoundations §1.19 | yes: "Representable morphisms, algebraic stacks and Deligne–Mumford stacks" | yes (heading and opening statement read) |  |
| 2.3 | SchemeAndStackFoundations §1.20 | yes: "Inertia, the setoid criterion, properties of morphisms and presentatio" | yes (heading and opening statement read) |  |
| 2.4 | SchemeAndStackFoundations §1.22 | yes: "Quasi-coherent modules on stacks" | yes |  |
| 2.4 | SchemeAndStackFoundations §1.15 | yes: "Torsors, torsor classes and the multiplicative group" | yes (heading and opening statement read) |  |
| 2.4 | SchemeAndStackFoundations §2.11 | yes: "Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforwar" | yes |  |
| 2.4 | AlgebraicVectorBundles §3.1 | yes: "Stalks and pullback of powers" | yes (heading and opening statement read) |  |
| 2.4 | AlgebraicVectorBundles §3.2 | yes: "The determinant of an extension" | yes (heading and opening statement read) |  |
| 2.4 | ComplexManifolds §7.5 | yes: "The holomorphic cotangent and canonical bundles" | yes (heading and opening statement read) |  |
| 2.5 | ComplexManifolds §7.1 | yes: "Holomorphic trivializations" | yes (heading and opening statement read) |  |
| 2.5 | ComplexManifolds §7.5 | yes: "The holomorphic cotangent and canonical bundles" | yes (heading and opening statement read) |  |
| 2.5 | ComplexManifolds §7.2 | yes: "Cocycle gluing and bundle operations" | yes (heading and opening statement read) |  |
| 2.5 | ComplexManifolds §7.3 | yes: "Holomorphic line bundles" | yes (heading and opening statement read) |  |
| 2.5 | ComplexManifolds §7.4 | yes: "The normal bundle of a complex hypersurface" | yes (heading and opening statement read) |  |
| 2.5 | ComplexKahlerGeometry §1.3 | yes: "Type calculus, the Nijenhuis tensor and the eigenbundles" | yes (heading and opening statement read) |  |
| 2.5 | ComplexKahlerGeometry §2.5 | yes: "Holomorphic-form sheaves and the Dolbeault theorem" | yes (heading and opening statement read) |  |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes: "Analytic local models and scheme analytification" | yes (heading and opening statement read) |  |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes: "Algebraically constructible Betti complexes and the six operations" | yes |  |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes: "Middle perverse sheaves" | yes (heading and opening statement read) |  |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | yes, as a unit this package adds | yes | "Analytically constructible complexes on complex analytic spaces", read in full |
| 3.1 | SchemeAndStackFoundations §1.15 | yes: "Torsors, torsor classes and the multiplicative group" | yes (heading and opening statement read) |  |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes: "Algebraically constructible Betti complexes and the six operations" | yes |  |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.4 | yes: "Betti nearby and vanishing cycles" | yes |  |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes: "Middle perverse sheaves" | yes (heading and opening statement read) |  |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes: "Algebraically constructible Betti complexes and the six operations" | yes |  |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes: "Middle perverse sheaves" | yes (heading and opening statement read) |  |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | yes, as a unit this package adds | yes | "Analytically constructible complexes on complex analytic spaces", read in full |
| 3.4 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes: "Algebraically constructible Betti complexes and the six operations" | yes |  |
| 3.4 | SchemeAndStackFoundations §1.18 | yes: "Stacks in groupoids, stackification and 2-fibre products" | yes (heading and opening statement read) |  |
| 3.4 | SchemeAndStackFoundations §1.21 | yes: "Quotient stacks, line bundles with a section, root stacks" | yes (heading and opening statement read) |  |
| 3.4 | SchemeAndStackFoundations §1.19 | yes: "Representable morphisms, algebraic stacks and Deligne–Mumford stacks" | yes (heading and opening statement read) |  |
| 3.4 | SchemeAndStackFoundations §1.20 | yes: "Inertia, the setoid criterion, properties of morphisms and presentatio" | yes (heading and opening statement read) |  |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.1 | yes: "Test rings and their comparison functors" | yes (heading and opening statement read) | open pull request, earlier in the merge order |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.2 | yes: "The module-category functor" | yes (heading and opening statement read) | open pull request, earlier in the merge order |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.4 | yes: "Perfect, almost perfect and locally free modules" | yes (heading and opening statement read) | open pull request, earlier in the merge order |
| 4.1 | QuasicoherentSheavesOnPrestacks §2.1 | yes: "Prestacks and their points" | yes (heading and opening statement read) | open pull request, earlier in the merge order |
| 4.1 | EnhancedDerivedSheaves §E5:animation.1 | yes: "Sifted colimits and animation" | yes (heading and opening statement read) |  |
| 4.1 | EnhancedDerivedSheaves §E5:animation.4 | yes: "Animated rings as commutative algebras and their modules" | yes (heading and opening statement read) |  |
| 4.1 | DGAInfinity §1.2 | yes: "DG categories" | yes (heading and opening statement read) |  |
| 4.1 | DGAInfinity §1.3 | yes: "DG modules and bimodules" | yes (heading and opening statement read) |  |
| 4.1 | DGAInfinity §5.5 | yes: "Triangulated closure, perfect modules and compact objects" | yes (heading and opening statement read) |  |
| 4.1 | DerivedModuleAlgebra Layer 4 | yes: "perfect complexes, finite models and effectivity" | yes (heading and opening statement read) |  |
| 4.2 | QuiverRepresentations §0.1 | yes: "Multiplication and generators" | yes (heading and opening statement read) |  |
| 4.2 | QuiverRepresentations §1.1 | yes: "Vertex spaces and elementary representations" | yes (heading and opening statement read) |  |
| 4.2 | SchemeAndStackFoundations §1.17 | yes: "Categorical and geometric quotients" | yes (heading and opening statement read) |  |
| 4.2 | SchemeAndStackFoundations §1.21 | yes: "Quotient stacks, line bundles with a section, root stacks" | yes (heading and opening statement read) |  |
| 4.2 | SchemeAndStackFoundations §1.33 | yes, as a unit this package adds | yes | "Good moduli spaces", read in full |
| 4.2 | ZigzagPreprojective §6.1 | yes: "The Ginzburg algebras and their Calabi--Yau completions" | yes (heading and opening statement read) |  |
| 4.3 | SchemeAndStackFoundations §1.17 | yes: "Categorical and geometric quotients" | yes (heading and opening statement read) |  |
| 4.3 | SchemeAndStackFoundations §4.14 | yes: "Hilbert and Quot schemes" | yes (heading and opening statement read) |  |
| 4.4 | SchemeAndStackFoundations §1.19 | yes: "Representable morphisms, algebraic stacks and Deligne–Mumford stacks" | yes (heading and opening statement read) |  |
| 4.4 | SchemeAndStackFoundations §2.18 | yes: "Derived categories of quasi-coherent complexes" | yes (heading and opening statement read) |  |
| 4.4 | SchemeKTheoryOperations §1.3 | yes: "Perfect objects and derived operations" | yes (heading and opening statement read) |  |
| 4.4 | AlgebraicModuliForArithmeticGeometry §5.1 | yes: "Inertia subgroups and rigidification" | yes |  |
| 4.4 | AlgebraicModuliForArithmeticGeometry §7.3 | yes: "Picard stack carriers and algebraic representability inputs" | yes (heading and opening statement read) |  |
| 4.4 | ComplexComparisonPartII §C3.2c | yes: "Algebraicity of the coherent-sheaf stack" | yes (heading and opening statement read) |  |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | yes: "Prestacks and their points" | yes (heading and opening statement read) | open pull request, earlier in the merge order |
| 4.5 | EtaleHomotopyTypes §5.2 | yes: "Betti realization of simplicial varieties" | yes (heading and opening statement read) |  |
| 4.5 | EtaleHomotopyTypes §5.4 | yes, as a unit this package adds | yes | "Betti descent for smooth surjections onto separated schemes", read in full |
| 4.5 | AlgebraicTopology Layer 2 | yes: "relative singular chains and homology" | yes (heading and opening statement read) |  |
| 4.5 | AlgebraicTopology Layer 6 | yes: "cohomology, products, and manifold duality" | yes (heading and opening statement read) |  |
| 4.5 | Orbifolds §4.3 | yes: "The fat classifying model (O4-N)" | in part | stated there for numerable surjective submersions; see C01 |
| 4.5 | Orbifolds §4.9 | yes: "Thin and diagonal models and the fat–thin comparison (O4-T)" | yes |  |
| 4.5 | CharacteristicClasses §C1.1b | yes: "1.1b Numerable joins and frame specialization" | yes |  |
| 4.5 | CharacteristicClasses §C3.2 | yes: "3.2 Stiefel–Whitney and Chern classes" | yes (heading and opening statement read) |  |
| 4.5 | CharacteristicClasses §C5.2 | yes: "5.2 The torus Chern–Weil isomorphism and Borel's theorem" | yes (heading and opening statement read) |  |
| 4.5 | TopologicalKTheory §T2 | yes: "K-rings, universal properties and exterior operations" | yes |  |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes: "Algebraically constructible Betti complexes and the six operations" | yes |  |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes: "Middle perverse sheaves" | yes (heading and opening statement read) |  |
| 4.5 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | yes, as a unit this package adds | yes | "Flat pullback on Borel–Moore homology", read in full |
| 5.1 | SchemeAndStackFoundations §2.6 | yes: "Quasi-coherent cohomology" | yes |  |
| 5.1 | SchemeAndStackFoundations §4.14 | yes: "Hilbert and Quot schemes" | yes (heading and opening statement read) |  |
| 5.1 | MinimalModelProgramDictionary §7.3 | yes: "Slope stability and Gieseker stability" | yes | open pull request, earlier in the merge order; used by a Check only |
| 5.2 | BridgelandStability §7.1 | yes: "Torsion pairs and the Happel–Reiten–Smalø tilt" | yes |  |
| 5.2 | BridgelandStability §7.2 | yes: "Tilting stability conditions" | yes (heading and opening statement read) |  |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | yes: "Abstract intermediate extension and torsion tilting" | yes (heading and opening statement read) |  |
| 5.2 | SchemeAndStackFoundations §5.8 | yes: "Grothendieck–Riemann–Roch and Hirzebruch–Riemann–Roch" | yes (heading and opening statement read) |  |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes: "The relative numerical group Num(X/S)" | yes (heading and opening statement read) |  |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes: "Numerical Néron–Severi theorem for proper schemes over a field" | yes (heading and opening statement read) |  |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes: "Ampleness, the Nakai–Moishezon criterion and Kleiman's criterion" | yes (heading and opening statement read) |  |
| 5.3 | SchemeAndStackFoundations §5.8 | yes: "Grothendieck–Riemann–Roch and Hirzebruch–Riemann–Roch" | yes (heading and opening statement read) |  |
| 5.3 | SchemeAndStackFoundations §5.10 | yes: "Adjunction, Riemann–Roch on surfaces, Noether's formula, numerical equ" | yes (heading and opening statement read) |  |
| 5.3 | K3Surfaces §0.1 | yes: "Surface and differential objects" | yes |  |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes: "Numerical Néron–Severi theorem for proper schemes over a field" | yes (heading and opening statement read) |  |
| 5.4 | BridgelandStability §2.2 | yes: "Pre-stability conditions" | yes (heading and opening statement read) |  |
| 5.4 | BridgelandStability §3.1 | yes: "The support property" | yes (heading and opening statement read) |  |
| 5.4 | BridgelandStability §0.1 | yes: "Filtrations and slicings" | yes (heading and opening statement read) |  |
| 5.4 | BridgelandStability §1.2 | yes: "The t-structures of a slicing" | yes (heading and opening statement read) |  |
| 5.4 | SchemeAndStackFoundations §1.33 | yes, as a unit this package adds | yes | "Good moduli spaces", read in full |
| 6.1 | MotivesAndAlgebraicCycles §4.20 | yes: "The scissor ring and motivic measure" | yes |  |
| 6.1 | SchemeAndStackFoundations §1.18 | yes: "Stacks in groupoids, stackification and 2-fibre products" | yes (heading and opening statement read) |  |
| 6.1 | SchemeAndStackFoundations §1.21 | yes: "Quotient stacks, line bundles with a section, root stacks" | yes (heading and opening statement read) |  |
| 6.1 | SchemeAndStackFoundations §1.19 | yes: "Representable morphisms, algebraic stacks and Deligne–Mumford stacks" | yes (heading and opening statement read) |  |
| 6.1 | SchemeAndStackFoundations §1.20 | yes: "Inertia, the setoid criterion, properties of morphisms and presentatio" | yes (heading and opening statement read) |  |
| 6.1 | ReductiveGroups §7.1 | yes: "Borel subgroups and maximal tori" | yes (heading and opening statement read) |  |
| 6.1 | GroupSchemesOverABase §3.5 | yes: "Centralizers and normalizers" | yes (heading and opening statement read) |  |
| 6.2 | ComplexComparisonPartII §C3.2c | yes: "Algebraicity of the coherent-sheaf stack" | yes (heading and opening statement read) |  |
| 6.2 | SchemeAndStackFoundations §4.14 | yes: "Hilbert and Quot schemes" | yes (heading and opening statement read) |  |
| 6.4 | GrothendieckEulerForms §5.4 | yes: "The Ext-Euler value" | yes (heading and opening statement read) |  |
| 6.4 | GrothendieckEulerForms §7.2 | yes: "Numerical quotients" | yes (heading and opening statement read) |  |
| 6.4 | ComplexComparisonPartII §C3.2c | yes: "Algebraicity of the coherent-sheaf stack" | yes (heading and opening statement read) |  |
| 7.1 | QuiverRepresentations §4.1 | yes: "Projective resolutions and native Ext" | yes (heading and opening statement read) |  |
| 7.1 | GrothendieckEulerForms §5.8 | yes: "Quiver comparison" | yes (heading and opening statement read) |  |
| 7.1 | AlgebraicTopology Layer 6 | yes: "cohomology, products, and manifold duality" | yes (heading and opening statement read) |  |
| 7.1 | SchemeAndStackFoundations §1.33 | yes, as a unit this package adds | yes | "Good moduli spaces", read in full |
| 7.2 | SchemeAndStackFoundations §1.21 | yes: "Quotient stacks, line bundles with a section, root stacks" | yes (heading and opening statement read) |  |
| 7.2 | SchemeAndStackFoundations §1.22 | yes: "Quasi-coherent modules on stacks" | yes |  |
| 7.2 | SchemeAndStackFoundations §1.22a | yes: "Cohomologically affine morphisms and linearly reductive group schemes" | yes |  |
| 7.2 | SchemeAndStackFoundations §2.6 | yes: "Quasi-coherent cohomology" | yes |  |
| 7.2 | SchemeAndStackFoundations §2.18 | yes: "Derived categories of quasi-coherent complexes" | yes (heading and opening statement read) |  |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | yes: "Classical quotient stacks" | yes | open pull request, earlier in the merge order |
| 7.2 | EnhancedDerivedSheaves §E5:presentability.3 | yes: "Verdier quotients, compactness and group actions" | yes (heading and opening statement read) |  |
| 7.2 | StablePeriodicCurved §2.4 | yes: "Iwanaga–Gorenstein rings and the singularity category" | yes (heading and opening statement read) | for rings; the quotient-stack category is defined in 7.2 itself |
| 7.2 | StablePeriodicCurved Layer 7 | yes: "matrix factorizations" | yes (heading and opening statement read) |  |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes: "Algebraically constructible Betti complexes and the six operations" | yes |  |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes: "Middle perverse sheaves" | yes (heading and opening statement read) |  |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes: "Middle perverse sheaves" | yes (heading and opening statement read) |  |
| 8.2 | SchemeAndStackFoundations §1.33 | yes, as a unit this package adds | yes | "Good moduli spaces", read in full |
| 9.1 | AffineLieAlgebras §A6.1 | yes: "Formal vertex algebras and the Borcherds identity" | yes |  |
| 9.2 | CharacteristicClasses §C3.2 | yes: "3.2 Stiefel–Whitney and Chern classes" | yes (heading and opening statement read) |  |
| 10.1 | DGAInfinity §2.3 | yes: "`A∞` categories and functors" | yes (heading and opening statement read) |  |
| 10.1 | DGAInfinity §3.4 | yes: "Kadeishvili's theorem" | yes (heading and opening statement read) |  |
| 10.1 | DGAInfinity §9.2 | yes: "Dualizing bimodules and Calabi–Yau structures" | yes (heading and opening statement read) |  |
| 10.2 | JetSchemesAndArcSpaces §4.1 | yes: "The jet scheme" | yes (heading and opening statement read) |  |
| 10.2 | MotivesAndAlgebraicCycles §4.20 | yes: "The scissor ring and motivic measure" | yes |  |
| 10.3 | AlgebraicVectorBundles §3.1 | yes: "Stalks and pullback of powers" | yes (heading and opening statement read) |  |
| 10.3 | AlgebraicVectorBundles §3.2 | yes: "The determinant of an extension" | yes (heading and opening statement read) |  |
| 10.4 | MotivesAndAlgebraicCycles §1.7 | yes: "Other adequate quotients" | yes (heading and opening statement read) |  |
| 10.4 | MotivesAndAlgebraicCycles §2.3 | yes: "Realizing pure motives and identifying homological quotients" | yes (heading and opening statement read) |  |
| 10.4 | ScatteringDiagrams §0.3 | yes: "Filtered algebras and their completions" | yes (heading and opening statement read) |  |
| 10.4 | ScatteringDiagrams §4.3 | yes: "Quantum coefficients" | yes |  |
| 10.4 | BridgelandStability §0.1 | yes: "Filtrations and slicings" | yes (heading and opening statement read) |  |
| 10.4 | BridgelandStability §3.1 | yes: "The support property" | yes (heading and opening statement read) |  |
| 11.1 | SchemeAndStackFoundations §2.18 | yes: "Derived categories of quasi-coherent complexes" | yes (heading and opening statement read) |  |
| 11.1 | SchemeAndStackFoundations §4.14 | yes: "Hilbert and Quot schemes" | yes (heading and opening statement read) |  |
| 11.1 | EnhancedDerivedSheaves §E1.3 | yes: "The enhanced derived category" | yes (heading and opening statement read) |  |
| 11.1 | EnhancedDerivedSheaves §E1.8 | yes: "Quasicoherent derived sheaves and base change" | yes (heading and opening statement read) |  |
| 11.2 | SchemeAndStackFoundations §1.21 | yes: "Quotient stacks, line bundles with a section, root stacks" | yes (heading and opening statement read) |  |
| 11.2 | SchemeAndStackFoundations §3.4 | yes: "Picard groups: divisor classes, excision, Picard groupoids" | yes (heading and opening statement read) |  |
| 11.2 | SchemeAndStackFoundations §4.14 | yes: "Hilbert and Quot schemes" | yes (heading and opening statement read) |  |
| 11.2 | SchemeAndStackFoundations §5.10 | yes: "Adjunction, Riemann–Roch on surfaces, Noether's formula, numerical equ" | yes (heading and opening statement read) |  |
| 11.3 | TopologicalKTheory §T2 | yes: "K-rings, universal properties and exterior operations" | yes |  |
| 11.3 | CharacteristicClasses §C3.2 | yes: "3.2 Stiefel–Whitney and Chern classes" | yes (heading and opening statement read) |  |
| 11.3 | CharacteristicClasses §C6.2 | yes: "6.2 The Chern character" | yes |  |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes: "Algebraically constructible Betti complexes and the six operations" | yes |  |
| 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | yes, as a unit this package adds | yes | "Flat pullback on Borel–Moore homology", read in full |
| 11.3 | AlgebraicTopology §4.5 | yes: "Cofibrations and CW transport" | yes (heading and opening statement read) | mapping cylinders, relative and double |
| 11.3 | AlgebraicTopology Layer 6 | yes: "cohomology, products, and manifold duality" | yes (heading and opening statement read) |  |
| 1.6 | EnhancedDerivedSheaves §§0.1–0.4 | yes: "Enhanced derived sheaf categories", "Replacements on ringed sites", "Tensor, internal Hom and derived limits", "Coherent derived functors" | yes | unit this package adds to MixedHodgeModulesAndIrregularHodgeTheory; §0.1 gives the derived category of module sheaves on a ringed site with its t-structure and `Dᵇ`; §0.3 the tensor and internal Hom the unit carries to constructible complexes |
| 1.6 | EnhancedDerivedSheaves §E1.4 | yes: "Tensor, internal Hom, pullback, pushforward and change of coefficients" | yes (heading and opening statement read) | unit this package adds to MixedHodgeModulesAndIrregularHodgeTheory |
| 1.6 | ComplexComparisonPartII §C-1.1 | yes: "Analytic local models and scheme analytification" | yes | unit this package adds to MixedHodgeModulesAndIrregularHodgeTheory; states scheme analytification and that a separated scheme has Hausdorff analytification, which is what the unit's comparison for separated varieties uses |
| 1.7 | ComplexComparisonPartII §C-1.1 | yes: "Analytic local models and scheme analytification" | yes | unit this package adds to MixedHodgeModulesAndIrregularHodgeTheory; states that the analytification of a smooth morphism is locally a projection from a product with an open polydisc, also over a singular base: the step the unit's proof route uses |
| 1.7 | ComplexComparisonPartII §C-1.2 | yes: "Complex analytic quotients and completed stalks" | yes | unit this package adds to MixedHodgeModulesAndIrregularHodgeTheory; `completedAnalyticStalkComparison`: the map of local rings, its isomorphism on completions and its flatness, for a complex scheme locally of finite type: the inputs of the unit's flatness argument |
| 5.4 | Orbifolds §4.3 | yes: "The fat classifying model (O4-N)" | in part | unit this package adds to EtaleHomotopyTypes; §4.3 proves realization descent for the Čech nerve of a numerable surjective submersion from local sections, a partition of unity and the barycentric contraction; the unit applies the same construction to a continuous surjection with local sections, and gives the argument itself; see C01 |
| 5.4 | Orbifolds §4.9 | yes: "Thin and diagonal models and the fat–thin comparison (O4-T)" | yes | unit this package adds to EtaleHomotopyTypes; states the lemma on proper simplicial spaces for arbitrary simplicial spaces with closed-cofibration latching inclusions, and the identification of the realization of a diagonal with the iterated realization: the two generic statements the unit uses |
| 5.4 | CharacteristicClasses §C1.2b | yes: "1.2b Bundle and coefficient comparisons, and Čech cohomology (C1.2b)" | yes | unit this package adds to EtaleHomotopyTypes; proves that the counit `|Sing X| → X` of `sSetTopAdj` is a weak equivalence for every space, which the unit applies levelwise |
| 5.4 | ComplexComparisonPartII §C-1.1 | yes: "Analytic local models and scheme analytification" | yes | unit this package adds to EtaleHomotopyTypes; states the natural isomorphism of analytic spaces for `X ×_Z Y` of locally finite-type complex schemes, the local product-with-a-polydisc form of the analytification of a smooth morphism over singular or nonreduced bases, and that a separated scheme has Hausdorff analytification: the three comparisons the unit names |
| 5.4 | GeneralizedCohomology §G2.1 | yes: "2.1 Pointed simplicial substrate and the Kan–Quillen model (G2.1)" | yes | unit this package adds to EtaleHomotopyTypes; weak equivalences of simplicial sets are the maps whose realization is a weak homotopy equivalence, the notion in which the unit's conclusion is stated |

The units SchemeAndStackFoundations §5.14 and §1.33 cite only sections of their own roadmap (§0.3, §5.1–§5.5; §1.18–§1.23), each read and found to state what is used.

## Verified sound

- Declarations read: 2 of 2. Bold README targets read: all, in 39 sections of 12 layers, with every
  Check (189 bullets) recomputed or, where it cites a theorem, matched to the source's statement.
- Source locators verified against the texts: 116 (theorem, definition or section number, and the
  printed page), in all 40 sources; all agree. ALP13 and VER76 were checked on their printed
  journal pages. Formulas compared symbol by symbol: JOY06 Definition 5.1, JS12 (5.6)–(5.8), JOY21
  Definition 4.1 and (4.10)–(4.11), DHSMB (3.1), GRO19 Definition 4.8, KS08 Definition 17 and
  Proposition 7, FT24 (8) and Definition 1.1, BMT14 Definition 3.2.3, DL01 Notation 3.5.4, REI05
  Lemma 1.2, DAV24 §2.3.2, ALP13 Definition 4.1 and Theorem 4.16.
- Sibling citations checked: 178 (table above), all found at the cited roadmap's current text;
  19 library names (13 of Tau Ceti, 6 of Mathlib) found at the pins with the stated content.
- The three source misprints the README reports (BMT14, KS08, the characteristic in JOY15) are real.
- Policy: no pull-request number or process narrative in the README, the Lean file or the units; no
  `lemma`, no `set_option`, no sorry'd data; every section has locators; no locator by extraction line;
  the change touches only the package folder.

## Not verifiable

- WeakStabilityConditions, an open roadmap close in vocabulary, was not among the roadmaps whose
  files were given; its summary plans tilt stability for a later roadmap and states none itself.
  Ownership against open pull requests outside the 40 given was not checked.
- BM14 §5, DHSM §1.2.5 and §6, MSY25 §0.3.3 and §5.3.1, HAI24 §5.1, NES25 §6.3, MR24 §5.4, LW15 Definitions 2.1–2.5 and the page
  numbers inside PAD23 §§2.8–2.13: the locators were matched by number and page only, the statements
  not compared in detail.
- The cited existence theorems (BBDJS15 Theorems 5.4 and 6.9, BBBJ15 Theorem 4.8, JS12 Theorems 2.11
  and 5.14, AHLH23 Theorem 7.27, DM20 Propositions 2.16–2.17 for general perverse coefficients) were
  not re-derived; the last is the README's own extension of the source's proof and was read for
  plausibility only.
- No Lean was elaborated in this pass; the signatures were read from the recorded elaborated types.

## Questions for the author

- 4.5, Coefficients and pushforward: the claim that DM20's proof of Propositions 2.16 and 2.17 applies
  to every perverse sheaf on `[Y/G]` rests on reading that proof. Would a sentence naming the one
  property of `P` used (its pullback to `Y × A′` is an external product with the constant sheaf) as a
  hypothesis that 3.4's objects satisfy make the target self-contained?

Source independence: 17 passages compared with 13 sources, none reproduced (longest shared run seven words, a standard name; see N01); largest share KS08, 40 of 358 source citations; contents compared with KS08: independent (only 10.1–10.4 draw on its §§3–6, in an order the needs lines 10.2 → 10.1 and 10.4 → 10.1–10.3 force, and the other eleven layers have no counterpart there).

Research link: Layers 2–3 define the objects of Joyce (2015) and Brav–Bussi–Dupont–Joyce–Szendrői (2015); Layer 6 those of Joyce–Song (2012); Layers 7–8 those of Kontsevich–Soibelman (2011), Davison–Meinhardt (2020) and Davison–Hennecart–Schlegel Mejia; Layer 10 those of Kontsevich–Soibelman (2008). Rests on the README's sources, read at their locators.

## Source issues

- **Error** in JOY15 at Theorem 2.1 (a), algebraic version, with the conventions of §1, printed pages 6–9: the source says the sheaf splits as constants plus `S⁰` over any algebraically closed field of characteristic not 2; it should be characteristic 0, since `x^p` on the affine line is a section outside both summands; affects a stated result.
- **Misprint** in BMT14 at Definition 3.2.3, printed page 12: the source says the tilt slope of a subobject is compared with the twisted slope μ of the quotient; it should be the tilt slope ν of the quotient; affects nothing.
- **Misprint** in KS08 at Proposition 7, printed page 54: the source says the quadratic summand is half of the second composition applied to α twice; it should be half the pairing of the differential of α with α; affects nothing.
- **Gap** in JOY21 at Definition 4.1, printed page 68: the source says a graded vertex algebra satisfies the identity, creation and weak commutativity axioms; it should also require translation covariance, which they do not imply (a polynomial ring with a non-derivation); affects nothing.

## For the human reviewers

- Scope: the roadmap states definitions and Checks and, by its own summary, proves no theorem of its sources; `Suggested.lean` holds one theorem, an affine lemma on Joyce's sheaf `S_X` (README lines 8–10, 286–293).
- Scope: several sources are cited as arXiv preprints with no journal reference in the README's list, among them JOY21, DHSM, DHSMB, GRO19 and PAD23 (References, lines 2497–2536).
- Not tested: ownership against WeakStabilityConditions and other open roadmaps outside the 40 given.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "eb2fc85920dd386afe4c42aecc12762feef18373", "job": "RT-DonaldsonThomasTheoryDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
