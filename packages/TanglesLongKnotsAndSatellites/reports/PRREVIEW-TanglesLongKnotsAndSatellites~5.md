# Review of TanglesLongKnotsAndSatellites (pull request #3779 at 105d18d)

**Verdict:** needs changes

**Summary.** Changes are needed. This head repairs all seven findings of the previous review, but the full pass found two new ones, both about meridian signs: the product identity of §3.1 fails for tangles whose endpoints have mixed orientations, and in the odd-`l` presentation of §6.2 the generator `b` is the inverse of a positive meridian, not a positive meridian. There are three small corrections and no format note. One question goes to the author, and two facts (a table of MPvL restated inline, and an unrefereed preprint used as a relay locator) are left to the human reviewers.

## R01 (P2) — In §3.1 the identity `β₁ ⋯ βₘ = τ₁ ⋯ τₙ` is false when the endpoints of the tangle have mixed orientations

An implementer who proves 3.1 for the `(m, n)`-tangles of Layer 1 (which include caps and cups, and carry an orientation sign at each endpoint, 1.1) cannot prove the first bullet. The section defines `βᵢ` as going around `pᵢ` "positively for the orientation of `T` at `pᵢ`" (line 351) and then claims that `xᵢ ↦ βᵢ` is induced by the inclusion of the punctured face through its standard free basis, and that "the products `β₁ ⋯ βₘ` and `τ₁ ⋯ τₙ` are both the class of the boundary circle" (lines 355–359).

Take the `(2, 0)`-tangle consisting of one boundary-parallel arc with both endpoints on the bottom face. By 1.2 its exterior is a genus-one handlebody, `π₁(E_T) = ℤ = ⟨μ⟩`. Both `β₁` and `β₂` are positive meridians of the same arc, so `β₁ = β₂ = μ` and `β₁β₂ = μ²`. The boundary circle `∂D² × {0}` slides along the side wall to `∂D² × {1}`, which bounds the unpunctured top face, so its class is `1`, and the empty product of the `τⱼ` is `1`. So `μ² = 1` is claimed in `ℤ`. In the standard basis the boundary circle is `x₁x₂`, and here `x₁ = μ`, `x₂ = μ⁻¹`: the loops `xᵢ` are `βᵢ^{εᵢ}`, with `εᵢ` the endpoint sign. The second bullet ("the signed meridian classes of 1.2") already assumes this.

Smallest repair: either define `βᵢ`, `τⱼ` as the images of the standard basis loops (counterclockwise around `pᵢ`), noting that each is the positive meridian of its component raised to the endpoint sign, or keep the oriented meridians and state `ι_bot(xᵢ) = βᵢ^{εᵢ}` and `β₁^{ε₁} ⋯ βₘ^{εₘ} = τ₁^{ε′₁} ⋯ τₙ^{ε′ₙ}`. For braids, string links and long knots all signs are `+1`, and in 1.3 the signs at `pᵢ × {0}` and `pᵢ × {1}` agree, so 1.3, 3.2 and 3.3 stand as written; the cap would make a good negative-control Check.

## R02 (P2) — In §6.2 the odd-`l` presentation `⟨a, b | a wₖⁿ b = wₖⁿ⁺¹⟩` does not have two positive meridians as generators: `b` is the inverse of one

The section opens "with `a`, `b` the positive meridians of the two bridges of the diagram" (line 721) and applies this to both the even and the odd presentation; an implementer who sets up the odd-`l` isomorphism with both generators sent to positive meridians will find it does not exist. For `k = 2m` the word `wₖ = (ab⁻¹)ᵐ(a⁻¹b)ᵐ` has exponent sum `0` in `a` and in `b`, so the relator `a wₖⁿ b wₖ^{−(n+1)}` abelianizes to `a + b`: in `H₁ = ℤ` one has `b = −a`, while all positive meridians of a knot map to `+1`. Concretely, `(k, n) = (2, 0)` gives `ab = ab⁻¹a⁻¹b`, that is `a = b⁻¹`, in the group `ℤ` of the unknot `J(2, 1)`. (In the even case the relator abelianizes to `a − b`, as it should.) This is how the source has it: MPvL, §2.3, after equation (6), compare (6) with the Schubert-form presentation by `a ↦ a`, `b ↦ b⁻¹` for odd `l`, and their loops satisfy `b₀ = a₀⁻¹`.

For the same reason the last bullet, "`a` and `b` are conjugate (the relation says `b = wₖ⁻ⁿ a wₖⁿ`), so either normally generates" (line 735), holds only for even `l`; for odd `l` it is `a` and `b⁻¹` that are conjugate.

Smallest repair: in the odd-`l` bullet say that `a` and `b⁻¹` are the positive meridians (abelianization `a ↦ 1`, `b ↦ −1`), and scope the conjugacy bullet to `l = 2n`, adding that for odd `l` the conjugate pair is `a`, `b⁻¹`. A Check "`J(2, 1)`: the relation `ab = w₂` gives `a = b⁻¹` and the group `ℤ`" would pin the sign.

## C01 — The Summary states Riley's normal form with no condition on the coefficients

"every nonabelian representation is conjugate to one of these" (line 36) is §6.4 item 1 without its hypothesis. Over `ℝ`, a representation with `|tr ρ(a)| < 2` is not conjugate in `SL₂(ℝ)` to any `A(λ)`, `λ ∈ ℝˣ`. Adding "over an algebraically closed field" makes the sentence the one the layer proves.

## C02 — In §6.4, items 2 and 5, the unit "`±λ^{2j}`" is `1`

Item 2 says the `(1, 2)` entry of `A ρ(v)⁻¹ − ρ(v)⁻¹ B` is "a unit `±λ^{2j}` times `F_v`" (line 791), and item 5 says the same of `S_{n−1}(zₖ) eₖ − S_{n−2}(zₖ)` (line 816). From item 2's own identity `VA − BV = F_v (A − B)` one gets `A V⁻¹ − V⁻¹ B = F_v · V⁻¹(A − B)V⁻¹`, and `V⁻¹(A − B)V⁻¹ = A − B` because `V₂₁ = −u V₁₂` and `det V = 1` (its `(1, 2)` entry is `V₁₁V₂₂ + u V₁₂² = 1`). So both entries equal `F_v` exactly; I confirmed this for all 91 pairs `k ∈ [−6, 6]`, `n ∈ [−3, 3]`. It also agrees with MPvL Proposition 3.7, whose `F_{k,n} = (λ − λ⁻¹)W₁₂ + W₂₂` for `W = Wₖⁿ` is `V₁₁ + (λ⁻¹ − λ)V₁₂` for `V = W⁻¹`. As written the text is true but leaves the implementer an undetermined `j` and sign; would you state the equality?

## C03 — In §5.3 the existence argument for relative Seifert surfaces names a group in which `P` is not a cycle

"the class of `P` minus `w λ_V` vanishes in `H₁(V ∖ P, ∂V)`" (line 607): `P` does not lie in `V ∖ P`. What is meant, and what holds, is that `[P] − w[λ_V] = 0` in `H₁(V) = ℤ`, generated by `λ_V`.

## Questions for the author

- Does KnottedSurfaceMovies §1.1 admit `M = C`? Its Convention 1 takes `M` a compact smooth 3-manifold with boundary and a fixed collar of `∂M`, while this README makes `C = D² × [0, 1]` a manifold with corners (Conventions, line 80) and uses it as that `M` (1.1, line 153). KnottedSurfaceMovies itself uses `D² × I` in a Check of its §1.1 and in its §4.5, so I could not tell whether its carrier is meant to allow corners away from the marked points or whether a corner smoothing is silently applied; in the second case the corner-smoothing comparison of 1.1 here would be consumed before it is built.

## Earlier findings

All of the previous review's remarks are repaired at this head.

- R01 (supplier cycle through GraphManifolds): repaired. The README no longer cites GraphManifolds as a supplier; the cable space is defined here ("`V` minus an open tube around the cable curve, for every `q ≥ 1`"), and the dependency check reports no cycle.
- R02 (closure theorem only equinumerosity): repaired. `exists_closure_bijective` now carries the clause `cl K z = invStereo (K.toEmbedding (circleParam z))` for `z ≠ 1`.
- R03 (`e₂`): repaired, "`e₂ = y − 1 − u`"; recomputed.
- R04 (two clauses of the normal form): repaired, "when `ρ_{λ,u}` factors through `G` and `u ≠ 0` they are conjugate in `SL₂(K̄)`" and "on the free group `F(a, b)` this fails".
- R05 (companion meridian in 5.5): repaired, "`q₁c + p₁d = 1`, by 4.1 applied to `T(q₁, p₁)`".
- R06 (fibredness at `mn = 0`): repaired, "fibred iff `|mn| ≤ 1`".
- R07 (second owner of stacking laws): repaired; 1.1 now transports DiagrammaticCoherence §1.1's laws and Scope lists them as not owned.
- C01–C07 and N01: all applied (the two-strand lemma is gone from the Lean file; Proposition 3.7 is cited; the §0.7 sentences, the pattern convention, the midpoint, the through-arc Check and the cyclic-cover route are corrected; the import is the single `import Mathlib` with four `TauCeti.*` modules).
- The question on `[CharZero K]`: settled, the criterion is now stated and proved over every commutative ring by the symmetry route, which I checked by hand (`D Aᵀ = B D`, `D Bᵀ = A D` for `D = diag(1, −u)`).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 tangles, stacking, ball tangles | cap–cup `(2,2)`; `σ₁`; stack through-arcs | through-arcs: vertical 2, `σ₁` 2, cap–cup 0; stack ≤ min of factors | true; laws cited from DiagrammaticCoherence §1.1 | question (carrier with corners) |
| 1.2 exteriors | vertical `n`; one circle; boundary-parallel arc | `H₁ = ℤⁿ`, `H₂ = 0`; circle: `ℤ`, `ℤ`; arc: `π₁ = ℤ` | true | none |
| 1.3 closure formula | `σ₁²`; cap–cup `(2,2)` | relators give `x₁x₂ = x₂x₁`, `ℤ²`; cap–cup: `F₂/(τᵢ = βᵢ) = ℤ`, unknot | true | none |
| 2.1 long knots, closure | `z = e^{−iθ}`; `t = 0, 1` | `t = cot(θ/2)`; image `(sin θ, 0, 0, cos θ)`; `t = 0 ↦ z = −1`, `t = 1 ↦ −i`: argument increases | true | none |
| 3.1 basing and meridians | `(2,0)` boundary-parallel arc | `β₁β₂ = μ²` in `ℤ`; boundary circle and empty `τ`-product `= 1`; `x₁x₂ = μμ⁻¹` | product claim false for mixed signs | R01 |
| 3.2 string-link groups | `σ₁²`; long trefoil | `x₁ ↦ β₁β₂β₁β₂⁻¹β₁⁻¹` (GT 4.2.8); `ℤ →` nonabelian group not onto | true | none |
| 3.3 parallel strands | unknot; `H₁`; trefoil word | `F₂ ∗_ℤ ℤ = F₂`; `ℤ²` with `μ = a + b`; `aλ⁻¹a⁻¹λ ↦ [μ, λ⁻¹] = 1` | true | none |
| 4.1 torus-knot group | `(2,3)`: `(c,d) = (−1,1), (2,−1)`; `(0,1)` | `v⁻¹u = x`; `v²u⁻¹ = (xyx) y (xyx)⁻¹`; `u²μ⁻⁶ ↦ 0`; `(0,1)`: `ℤ` | true | none |
| 4.3 cable-space groups | `q = 1`; filling along `l` | `⟨x,m,l | [m,l], x = mᵖl⟩ = ℤ²`; filling: `x^q = mᵖ`, `x ↦ p`, `m ↦ q` | true | none |
| 5.1 incompressibility | pattern in a ball; core; Whitehead | `w_geom = 0`: `μ_V ↦ 1`; core: `T² × I`; Whitehead `w = 0`, `w_geom = 2` | true | none |
| 5.2 satellite group | `J = U`; framing | `λ_U = 1` kills `μ_A`, returns `π₁(X_{P(U)})`; `lk` unchanged for framing `0` | true | none |
| 5.3 Schubert, cables | Whitehead; `C_{3,2}(T)`; cable surface; `χ` count | `g = 1`; `2·1 + 1 = 3`; `χ = −|p|(q−1)`, `q+1` boundaries; `χ(F) ≤ 1 − 2g(V,P) − 2|w|g(J)` by norm additivity | true; sources unread | C03 |
| 5.4 Seifert's formula | `C_{3,2}(T)`; `w = 0` | `(t−1+t⁻¹)(t²−1+t⁻²)`, breadth `6`; `w = 0`: second summand `0` | true (McConkey–Seaton eq. (1) read) | none |
| 5.5 iterated satellites | `(p₁,q₁) = (3,2)` | `x₁ ↦ 3`, `m₁ ↦ 2`; `q₁c + p₁d = 1` gives image `1` | true | none |
| 6.1 `J(k,l)`, two-bridge form | `J(2,4)`, `J(−2,3)`, `J(±1,l)`; determinants | `−4/7 ≡ 3/7`; `p = |l ∓ 1|`, `q ≡ ±1`; `3, 5, 7, 9, 1` | true (MPvL §§1, 2.2.1, 2.3) | none |
| 6.2 presentations | `(k,n) = (2,1), (1,1), (−1,1)`; odd `l`: `(2,0)` | `aba = bab`; `a = b`; `w₋₁ = ba`; odd: relator `↦ a + b`, `a = b⁻¹` | odd case: `b` not a positive meridian | R02 |
| 6.3 Alexander, genus, fibred | `V = [[εm,1],[0,εn]]`; `mn = 0, ±1, ±2` | `mn(1−t)² + t`; `det(V+Vᵀ) = 4mn − 1`; values of the Check reproduced | true (MPvL Lemma 7.3(1)) | none |
| 6.4 items 2–5, Checks | 91 pairs `k ∈ [−6,6]`, `n ∈ [−3,3]` | `VA − BV = F(A − B)` exactly; `deg_u F = (|2kn−1|−1)/2`, leading `±1`; all six Check polynomials, `z₂`, `e₂` reproduced; unit `= 1` | true | C02 |
| 6.4 item 1 | reducible, parabolic, `u = y − 2` | common line forces `u = 0`, `λ² ≠ 1`; `diag(d, d⁻¹)` scales the corner by `d²`; at `u = y − 2` characters `λ⁻¹`, `λ` | true over `K̄`; Summary drops the field | C01 |
| 6.4 Check, characteristic 2 | `𝔽₂`, `λ = 1`, `u = 0, 1` | `u = 1`: `ABA = BAB = [[0,1],[1,0]]`; `u = 0`: `A² = I ≠ A` | true | none |
| `exists_closure_bijective` | pinning clause at `z ≠ 1` | `stereoInvFun` at `2x` gives `(2x, ‖x‖²−1)/(‖x‖²+1)`; `circleParam` inverts the Cayley map | states the theorem | none |
| `nonempty_knotGroup_torusKnot_mulEquiv` | `(0,1)`, `(1,5)`, `(2,3)` | `ℤ`, `ℤ`, `B₃` | true | none |
| `exists_lift_doubleTwist_iff` | zero ring; `n = 0`; 91 pairs | `R = 0`: both sides true; `n = 0`: `F = 1`, `A ≠ B` unless `R = 0`; `(1,2)` entry of `A − B` is `1` | true over every commutative ring | none |
| `exists_conj_rileyA_rileyB` | reducible; parabolic; char 2 | as in item 1; no division by 2 used | true | none |
| `exists_mvPolynomial_rileyValue_doubleTwist` | 91 pairs | all values in `ℤ[u, y]`, e.g. `J(4,−2)`: `u⁴ + (7−y)u³ + (17−5y)u² + (16−7y)u + 5 − 2y` | true | none |

- Downstream use: Riley's criterion and normal form as GeometricTopologyPartII §7.1 consumes them, 6 clauses: group generated by two conjugate elements → 6.4 item 1, `exists_conj_rileyA_rileyB`; `A`, `B` → `rileyA`, `rileyB`; two-bridge relation `va = bv` with `v` fixed by the reversing anti-automorphism → 6.4 item 2 (covers GeometricTopology 4.4.8's `aW = Wb` with `v = W⁻¹`); extension iff `F = 0` → `exists_lift_doubleTwist_iff`; `F ∈ ℤ[u, y]` → `exists_mvPolynomial_rileyValue_doubleTwist`; recursion → 6.4 item 5 via SurfaceGroupCharacterVarieties §§0.4, 0.7 at the head of its open revision. The elaborated criterion needs only `[CommRing R]`.
- Downstream use: `π₁(X_{J(k,2n)}) ≅ ⟨a, b | a wₖⁿ = wₖⁿ b⟩` (GeometricTopologyPartII §7.3), 4 clauses: knot `J(k, l)` → 6.1 (GeometricTopology 4.2, 4.10.1), not yet a Lean carrier, as the docstring says; knot group → `TauCeti.SmoothCircleEmbedding.KnotGroup`; presented group → `DoubleTwistGroup`; meridian generators → 6.2 (even case sound; odd case R02).
- Downstream use: Schubert's genus formula, 6 clauses: satellite, winding, wrapping → GeometricTopology 4.11; `X_J` → GeometricTopology 5.1; incompressible companion torus → 5.1 (GeometricTopology 8.1); genus → GeometricTopology 4.3; `g(V, P)` → 5.3; the formula → 5.3 (no satellite carrier at the pins, named in the docstring).
- Source locators checked against the text: 16 (MPvL §1 and Figure 1, §2.2.1, Propositions 2.1, 2.2, Remark 2.3, §2.3 with equations (4)–(6), Figure 4 and the 4-plat list, Proposition 3.7, Lemma 7.3 and the fibred list; Budney §2 and Figure 2; Hatcher Example 1.24; McConkey–Seaton equation (1)).
- Library declarations opened at the pins: `TauCeti.torusKnot` (KnotTheory/TorusKnot), `TauCeti.SmoothAmbientIsotopic` and `TauCeti.SmoothEmbedding.SmoothAmbientIsotopic`, `TauCeti.Diffeotopy`, `TauCeti.SmoothCircleEmbedding.KnotGroup`, Mathlib `stereoInvFun`, `FundamentalGroup.mul_def`, `MulEquiv.inv'`, `Monoid.PushoutI.of_injective`; 31 Tau Ceti and 8 Mathlib names of the supplier contracts located.
- Cross-roadmap citations resolved: GeometricTopology on main (4.2.8 with Artin.P/A/G/T and the *Pure braid* Check, 4.4.7–4.4.9, 4.6.5, 4.10, 4.11, 4.11.2, 4.12.1, 5.1, 5.2, 8.1, 8.5.2), GraphsOfSpaces §§5.1, 6.1, 6.2 and KnottedSurfaceMovies §1.1 at their open heads, DiagrammaticCoherence §1.1, AlgebraicTopology 1.4, FreeGroupsAndLimitGroups Layer 4, SurfaceGroupCharacterVarieties §§0.1, 0.4, 0.7 at the head of #3797 (named in the description's dependency block) and §7.5.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else. `#check @name` on the five theorems and `rileyValue`: types match the README, no binder lost. One-tactic probe (`rfl`, `simp`, `infer_instance`, with and without `intros`): none of the five closes.
- Overlap check: read GeometricTopologyPartII, GraphManifolds, GeometricTopology (main and the open revision whose head was supplied), DiagrammaticCoherence, KhovanovHomology, KnottedSurfaceMovies, SurfaceGroupCharacterVarieties. Riley's normal form, criterion and polynomial and the `J(k, l)` groups: owned here, consumed by GeometricTopologyPartII §§7.1–7.3. Coordinate-free double-twist identities: SurfaceGroupCharacterVarieties §0.7. Stacking and juxtaposition laws: DiagrammaticCoherence §1.1. Tangles rel boundary: KnottedSurfaceMovies §1.1. Cable spaces: the space and its group here, the Seifert structure in GraphManifolds §3.2, each roadmap saying so. Centre of torus-knot groups: GeometricTopology 8.5.2.

Source independence: 10 passages compared with 4 sources (MPvL, Budney, Hatcher, McConkey–Seaton), none shared beyond forced formulas and a four-word idiom; largest share MPvL, 17 of 35 citations; contents compared with MPvL: independent (its §§2.2–2.3, 3 and 7 meet only Layer 6, in another order). Schubert, Schultens, Burde–Zieschang, Rolfsen, Lickorish could not be read.

Research link: Layer 6 supplies the `J(k, l)` groups, Riley's normal form and the Riley polynomial that Macasieb–Petersen–van Luijk (2011) use for character varieties of two-bridge knots; Layer 5 states Schubert's genus formula (1953) and Seifert's satellite Alexander formula (1950). Rests on the README (§6.4, Downstream consumers) and MPvL §§2–3.

## Not verifiable

- Schubert 1953 and Schultens 2021, Theorem 2 (5.3): no legal copy found; the genus formula was checked by an independent argument (the `χ` count in the table), not against these texts.
- Burde–Zieschang, Propositions 3.28(b), 12.13, 12.15, 13.26(c): book, no legal copy; MPvL cite Chapter 12 and Proposition 13.26 for the same facts.
- Rolfsen §§3.C, 3.D; Lickorish Theorem 6.15; Seifert 1950: no legal copy; Lickorish's statement was read as restated in McConkey–Seaton, equation (1).
- Riley 1984, Theorem 1, and Hoste–Shanahan, Proposition 1: paywalled; read only as cited in MPvL (proof of Proposition 2.2; §2.3).
- Habegger–Lin 1990 (2.2): not readable; it is cited for the definition of string links and the combing argument only.

## Source issues

- **Error** in MPvL at Remark 2.3, printed page 9 (arXiv version): the source says the representations for `(λ₀, r₀)` and `(λ₀⁻¹, r₀)` are conjugate in general only in a group larger than `SL₂(ℂ)`, and not in `SL₂(ℂ)` for `r₀ = 0`; it should be that for `r₀ ≠ 2` they are conjugate in `SL₂(ℂ)`, and for `r₀ = 2`, `λ₀² ≠ 1` not conjugate even in `GL₂(ℂ)`; affects a stated result.

## For the human reviewers

- README 6.1, lines 697–699, restates inline, with its locator, the four continued-fraction words of the 4-plat list in MPvL §2.3. I treated them as formulas, not as reused material.
- README 5.4 and References cite McConkey–Seaton, arXiv 2509.22939 (September 2025, a preprint), only as a readable restatement of Lickorish, Theorem 6.15; the primary locators (Seifert 1950, Lickorish) could not be read.
