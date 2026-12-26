# FIX-RT-ResolutionInPositiveCharacteristicPartVI~1

Repair of the package after red-team round 1 (passes a and b) on 2f3fdf3: five findings, two of
them reported by both passes, nine small corrections and five format notes. One section below for
each finding, overlapping findings settled once; then a section for each small correction and
format note, then the checks, the adversarial pass and the filed text.

## RT-ResolutionInPositiveCharacteristicPartVI~1a/F01, RT-ResolutionInPositiveCharacteristicPartVI~1b/F03 (P2) — applied

9.1 gains (c), extension of coefficient maps (`φ^` unique fixing `T`, `dist(φ^, ψ^) = dist(φ, ψ)`,
isometric automorphism for a motion), and (d), a Tate subring is mapped into itself by a ring
endomorphism at distance `< 1` from the identity. Both have routes. The route of 9.2(a) cites 9.1(c)
instead of "(9.3)". Steps 1, 2 and 4 of 9.3 and its status cite 9.1(c) and (d).

Evidence and remarks.

- The cycle was real: the route of 9.2(a) used the extension, which appeared only in step 1 of 9.3,
  and 9.3 needs 9.2. Both now cite 9.1, which needs only 6.2. No line cites forward.
- (c) is OAI26lib NA/BoundedSeries/Extension.lean (extend, dist_extend, extend_id,
  bijective_extend, isometry_extend; OAI26lib (Extension.lean) lines 38, 73, 92, 164, 172).
  The source proves it for ultrametric normed commutative rings with `‖1‖ ≤ 1`. The README states
  it for the fields `D`, `L` of 9.1, the setting of every use. The route builds the inverse by
  stripping constant terms, as the source does (lines 102–162).
- (d) is OAI26lib NA/BoundedSeries/Filtration.lean `IsTateSubring.preserved` (OAI26lib
  (Filtration.lean) lines 376–388). I left out the scale hypothesis that pass b's wording and the
  source carry. The route uses it only for non-integral `x ∈ Q`, and there
  `f(x) = f(C(d))·f(C(d⁻¹)x)` with `‖d‖ ≥ ‖x‖` and `f(C(d)) ∈ Q`, which is already assumed. The
  statement without it is true and more general. 9.3 applies it to `χ^`, where `χ(L) ⊆ Q`.
- Pass a placed the extension in 9.2, pass b in 9.1. I followed pass b: the extension involves no
  formal square, and 9.1 already holds the other facts on bounded series that 9.2 and 9.3 use.

## RT-ResolutionInPositiveCharacteristicPartVI~1a/F02, RT-ResolutionInPositiveCharacteristicPartVI~1b/F02 (P2) — applied

New 6.1(d): the semilinear projection over every field of characteristic `p`. New 6.2(d): the
bounded projection, for an orthonormal p-basis and integral `A`. Both have complete routes.
6.1(b), 7.4 step 1, 8.3 step 4 and 9.1(b) now cite them instead of OAI26lib locators. Statuses:
6.1 "(a)–(d) T1", 6.2 "(d) T1", 9.1 "(b) T1 given 6.2(d)", 7.4 keeps T2. Three Checks added.

Evidence and remarks.

- *Hypotheses.* Pass a asked which hypothesis on `K` the projection needs. In the formal-series case
  there is none: OAI26lib (AS/FormalSeries.lean) lines 31–35 take the scalar retraction from
  Mathlib `Module.Projective.exists_dual_eq_one` over any field. So 6.1 keeps "every field of
  characteristic `p`", and its (b) is supported there. The bounded form needs a finite p-basis with
  monomial bound `1` (OAI26lib (AS/Projection.lean) lines 43–45, 65), which is an orthonormal
  p-basis in the sense of ResolutionInPositiveCharacteristicPartIV §3.1. Every orthonormal p-basis
  is finite by that definition, so 8.3 ("an orthonormal p-basis") meets the hypothesis of 6.2(d).
- *Disputed sentence in pass a's witness.* Pass a says the projection "has no reason to carry
  `K[T]` into `K[T, y_A]`". It does. The cover has a unit linear coefficient, so descending
  induction gives `K[T] = K[c(T), T^q]` (see the route of 6.1(d)). Every polynomial is therefore
  `Σ a_jk·α_A(T^j·y_A^k)` with `a_jk ∈ K`, and `π` sends it to `Σ P(a_jk)·T^j·y_A^k`. OAI26lib
  (AS/FormalSeries.lean) lines 228–235 give this route and line 306 the statement. The finding
  itself, that no section stated the projection, was right, and is applied.
- *Same pattern elsewhere.* 7.4 step 1 (6.1(d)), 8.3 step 4 (6.2(d)) and 9.1(b) (6.2(d)). No other
  route uses a projection along a substitution. The projection lemma of 5.3 is a different object,
  AdicSpacesPartII §R0.23(a).

## RT-ResolutionInPositiveCharacteristicPartVI~1b/F01 (P2) — applied differently

The false clause "`τ(b_i) = C(b_i) + O(T)` has the same residues" in the route of 8.2(a) is
replaced by the source's argument. Peel off constant terms of p-sums in `B(K)` to get distortion
`1` of `τ(b)` and orthonormality of `T`, `C(b)`, then pass to fractions and the completion. This
works for every motion. The Dependencies line drops ResolutionInPositiveCharacteristicPartIV
§3.2, and the reviewer's instance becomes a Check.

Why the suggested repair was not used.

- It rests on residues `b̄_i + T·u_i` with `u_i ∈ κ[[T]]` and on reducing a p-relation in the
  residue field of `M` modulo `T`. The residue ring of the unit ball of `B(K)` is not `κ[[T]]`: an
  integral series of norm `1` can have zero coefficientwise reduction
  (ResolutionInPositiveCharacteristicPartIV §2.1, Checks). The text supplies no reduction modulo
  `T` on the residue field of `M`.
- Its last clause, "they are the `b̄_i` themselves when `τ` has trivial reduction", is false as
  well. Trivial reduction makes every coefficient of `τ(b_i) − C(b_i)` of norm `< 1`, but the
  norm can still be `1`, so the residues in `M` may differ.
- The new route is OAI26lib NA/BoundedSeries/FractionField.lean `norm_pow_le_norm_pSum` and
  `norm_pow_le_norm_pSum_of_constantCoeff` (OAI26lib (FractionField.lean) lines 133, 177–203,
  then 318–330 for the fraction field and the completion). It uses only that `τ` has constant
  term the identity.
- The reviewer's instance holds. In `𝔽_p(s)((t^ℝ))` with orthonormal p-basis `(s)`, Part IV
  §3.5(d) gives the motion with `τ(s) = C(s) + T`, since `‖C(s) + T‖ = 1 ≤ ‖s‖`. Then
  `j(τ(s)) − j(C(s)) = j(T)` has norm `1`. This is the new Check of 8.2.
- Pattern: no other route of the README claims that a motion keeps residues in `M`. 8.4 step 1
  uses only the conclusion of 8.2(a). The residue statements in 4.1 step 3 and 10.1 step 3 are
  about other objects (residues in a complete field `N`, and coefficientwise reductions).

## RT-ResolutionInPositiveCharacteristicPartVI~1a/C01 (small correction) — applied

7.1's remark now names Tau Ceti `PowerSeries.subst_add_eq_iff_coeff_eq_zero`. 7.2 names
`PowerSeries.cartier` (modulus `p^t`, index `0`) and `PowerSeries.coeff_cartier`. Both are also in
Scope and under "From Tau Ceti", checked at the pin in `TauCeti/RingTheory/PowerSeries/Additive.lean`
line 95 and `Cartier.lean` lines 54, 63.

## RT-ResolutionInPositiveCharacteristicPartVI~1a/C02, RT-ResolutionInPositiveCharacteristicPartVI~1b/C03 (small correction) — applied differently

The comparison with TropicalAndBerkovichArithmetic §0.17a now stands in Scope and ownership, after
AdicSpacesPartII §R0.23: for a Banach space over a complete trivially valued field tensored with a
complete isometric extension, the separation of (d) is §0.17a. It is not in the unit:
§0.17a needs AdicSpacesPartII §R0.18, so citing it from a section of AdicSpacesPartII Layer R0
would point against the merge order.

## RT-ResolutionInPositiveCharacteristicPartVI~1a/C03 (small correction) — applied

`exists_algebraic_frame` now takes `{D : Type*} {M : Type u}`. Elaborated type: `D : Type u_2`,
`M : Type u_1`. Nothing else changed.

## RT-ResolutionInPositiveCharacteristicPartVI~1a/C04 (small correction) — applied

The Conventions bullet "Formal statements" and the module docstring now call 4.3 and 5.4 the
headline theorems and 4.2 "the deep statement through which 5.4 is reached". The Summary is
unchanged.

## RT-ResolutionInPositiveCharacteristicPartVI~1a/C05, RT-ResolutionInPositiveCharacteristicPartVI~1b/C04 (small correction) — applied

The status of 3.1 changes from "T1 from Layer 2" to "T1": its route and *Needs:* use only
Mathlib's spectral norm and Galois theory. The status of 3.3, "T1 from Layer 2", stays, since its
route uses 2.1–2.3.

## RT-ResolutionInPositiveCharacteristicPartVI~1b/C01 (small correction) — applied

2.3 now has "complete ultrametric normed commutative `K`-algebras", as filed §2(iv) has them.

## RT-ResolutionInPositiveCharacteristicPartVI~1b/C02 (small correction) — applied

Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm` (over any commutative ring, checked at the
pin, `ProductSeminorm.lean` lines 88–90, 168) is now named beside AdicSpacesPartII §R0.5 in four
places: the Conventions (base not a complete Tate ring), 5.3 step 1, the *Needs:* lines of 2.3 and
5.3, and the unit TropicalAndBerkovichArithmetic §0.33 (its text and *Needs:*). 2.3 is included
because its `K` may be trivially normed, which is not a Tate ring.

## RT-ResolutionInPositiveCharacteristicPartVI~1a/N01, RT-ResolutionInPositiveCharacteristicPartVI~1b/N02 (format note) — applied

Every "its §x" and "§x there" for another roadmap now carries that roadmap's full name: the
Conventions (ResolutionInPositiveCharacteristicPartIV §§1.2, 1.3, 2.1, 2.2, 5.1, 5.2, 7.1, 8.1,
8.3), the route of 2.1 (TropicalAndBerkovichArithmetic §§0.12, 0.14), the route of 6.2(b)
(ResolutionInPositiveCharacteristicPartIV §2.1(b)) and Scope (§3.5).

## RT-ResolutionInPositiveCharacteristicPartVI~1a/N02 (format note) — applied

Docstrings were added to `one_act`, `mul_act`, `map_act` and `triangular` of `FrameAction`.

## RT-ResolutionInPositiveCharacteristicPartVI~1b/N01 (format note) — not actionable in this package: the second adder of an id renumbers its addition at the port

The ids AdicSpacesPartII §R0.23, DerivedDeRhamCohomology §0.27 and SchemeAndStackFoundations §0.32
are the next free ones on main, as the worker's check requires. Whichever package or pull request
merges second renumbers its unit and its citations. Nothing in this package changes.

## RT-ResolutionInPositiveCharacteristicPartVI~1b/N03 (format note) — applied

Under "From Tau Ceti": `Subring.unitClosedBall` in `TauCeti/Analysis/Normed/Ring/Ultra.lean`
(line 284 at the pin), `TauCeti.unitBallIdeal` in `UnitBall.lean` (line 93).

## Checks

**Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristicPartVI/Suggested.lean`
from the content checkout prints only `declaration uses 'sorry'` for the four theorems
(lines 177, 201, 228, 249). There are no errors and no other warnings.

**Binder check.** A scratch copy of the file with `#check @…` for all 13 declarations elaborated
once, and I compared each type with the README. The only change from the supplied signatures is
`D : Type u_2` in `exists_algebraic_frame`, from C03. Every other binder (`[Finite ι]`,
`[CompleteSpace _]`, `[IsAlgClosed _]`, radii, residue-field and completeness hypotheses) is as
before.

**Dependency check.**

    depcheck: 140 roadmaps, 689 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Form scans.** These are the worker's `scan_process_residue`, `scan_tex_residue` and `scan_latex`
on the README and on the changed unit; all return `[]`. No code span is split over a line end.
`roadmaps resolve` lists the same three leads as before (ResolutionInPositiveCharacteristicPartIV
exists only as a board design; ProfiniteCohomologyPartII §1.7 and TropicalAndBerkovichArithmetic
§0.33 are this package's units) and no unresolved Lean name.

**Ownership of the new clauses.** I searched main and the open heads (`roadmaps grep`) and the
ResolutionInPositiveCharacteristicPartIV design for additive substitutions, extensions of motions
to bounded series and isometric automorphisms of `B(D)`. Nothing matched. The pinned Tau Ceti
`RingHom.ext_powerSeries_of_bounded` needs the image of the variable to have norm `< 1`, so it does
not cover `B(D)`. The four clauses are special to this roadmap (additive substitutions and Tate
subrings at `p` are its own notions), so they stand in it.

## Adversarial pass on the changed statements

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 6.1(d) semilinearity | `A = (1, X)`, `K = 𝔽_p(t)`, `λ(t^i) = 0` for `0 < i < p` | `P(t) = 0`, `P(t^p) = t`; `π(C(t))·π(C(t^(p−1))) = 0`, `π(C(t^p)) = C(t)` | semilinear, not multiplicative | Check |
| 6.1(d) polynomials | `e = 0`; `e = 2` with `c = X + X^p` | `q = 1`: `K[T] = K[c, T]`; `X^p = (X + X^p)^p − X^(p²)`, `X = c − X^p` | `K[T] = K[c(T), T^q]` | none |
| 6.1(d) perfect `K` | `A = (1, X)` | `λ = id`, `P(a) = a^(1/p)`, `π = α_A⁻¹` | agrees | Check |
| 6.1(d) series in `T^q` | `A = (1, X)`, `f = Σ_k T^k` | `y_A = T^p`, `α_A(y_A^k) = T^(pk)`; the clause gives `π(f(T^p)) = Σ_k P(1)·y_A^k = Σ_k T^(pk)`; directly `π(T^(pk)) = π(α_A(T^(pk))) = T^(pk)`, as `α_A` fixes series with coefficients in `𝔽_p` | agree | none |
| 6.1(d) on `y_A` | `A = (0, X + X^p)` | `y_A = Σ (−1)^i T^(p^i)`, `α_A(y_A) = T`, so `π(T) = y_A`, in the subring generated | agrees with (b) | none |
| 6.2(d) norm bound | perfect `K`, `A = (1, X)`, `‖a‖ = 1/2` | `‖π(C(a))‖ = 2^(−1/p) > 1/2`; `‖π(C(a))‖^p = 1/2` | bound attained, `π` not contractive | Check |
| 6.2(d) bound on `C_0` | orthonormal `(s)` of `𝔽_p(s)((t^ℝ))`, `a = t + s` | `a = (t^(1/p))^p + 1^p·s`, `C_0(a) = t^(1/p)`, `‖C_0(a)‖^p = ‖t‖ ≤ ‖a‖ = 1` | holds | none |
| 6.2(d) integrality of `c⁻¹` | `c = X + tX^p`, `‖t‖ < 1` | `c⁻¹ = Σ_i (−1)^i t^((p^i − 1)/(p − 1)) X^(p^i)`; `c(c⁻¹) = X` term by term | integral when the linear coefficient is a unit | none |
| 9.1(c) uniqueness | identity against `T ↦ T + T²` | agree on constants, differ at `T` | `F(T) = T` needed | Check of 9.3 |
| 9.1(c) automorphism | `φ = C∘σ`, `σ(s) = s^p` on `𝔽_p(s)((t))` | `φ^` isometric, `C(s)` not in its image | motion hypothesis needed | Check |
| 9.1(c) distance | `ψ = C`, `f = C(a)` | `‖τ^(C(a)) − C(a)‖ = ‖τ(a) − C(a)‖`; coefficientwise `‖τ^(f) − f‖ ≤ sup_n ‖τ(a_n) − C(a_n)‖` | `dist(τ^, id) = dist(τ, C)` | none |
| 9.1(c) inverse | `τ = C` | `f_(n+1) = (f_n − C(b_n))/T`, `b_n` the `n`-th coefficient, `γ(f) = f` | `C^ = id` | Check |
| 9.1(d) tube step | `p = 2`, `n = 0`, `s = 1/2` | `(s^(n+1))^p = 1/4 ≤ s^(n+2) = 1/4` | closes, at equality | none |
| 9.1(d) non-integral `x` | trivially normed `L` | every element of `B(L)` has norm `≤ 1` | no `d` needed there | none |
| 9.1(d) | `f = id` | `Q ⊆ Q` | holds | none |
| 8.2(a) distortion | `τ(s) = C(s) + T`, `p = 2`, `c_0 = T`, `c_1 = 1` | p-sum `T² + C(s) + T`, norm `1`; constant term `s` gives `‖c_1(0)‖² = 1 ≤ 1`; remainder `T²·1` gives `‖c′_0(0)‖² = 1 ≤ 1` | bounds hold for a motion without trivial reduction | route |
| 8.2(a) old clause | same `τ` | `j(τ(s)) − j(C(s)) = j(T)`, norm `1` | false, as pass b says | replaced; Check |
| 2.3 | noncommutative `S` | Frobenius on `S ⊗_K T` is not a ring map | the route needs it | "commutative" |

## Supplier citations of the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design | yes | orthonormal p-basis: finite, members of norm `1`, distortion `1` (Dependencies paragraph) |
| 9.1 | ResolutionInPositiveCharacteristicPartIV §2.2 | board design | yes | motion: contractive `D → B(M)` with constant term the inclusion (Dependencies paragraph) |
| 8.2 Check | ResolutionInPositiveCharacteristicPartIV §3.2 (Checks), §3.5(d) | board design | yes | `(s)` orthonormal in `𝔽_p(s)((t^ℝ))`; unique contractive lift with `Y = C(s) + T` |
| Scope | TropicalAndBerkovichArithmetic §0.17a | main | yes | separation over a complete trivially valued field with a complete isometric extension (comparison) |
| 2.3, 5.3, §0.33 unit | Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm` | pin | yes | over `[CommRing A]` with seminormed modules |

## Filed text

| filed section | where | row |
|---|---|---|
| §2 (iv), second clause | 2.3 | reworded: "commutative" from the clause's own context restored in the statement (C01 of pass b) |
| §2, Route and Needs (TropicalAndBerkovichArithmetic §0.17a) | Scope and ownership | cited: TropicalAndBerkovichArithmetic §0.17a, as a comparison beside AdicSpacesPartII §R0.23 |
| §3 (i), status | 3.1 | reworded: status T1. The filed "from §2" pointed at the norm facts that stood in filed §2; they are Mathlib's here (`spectralNorm_unique`) |
| §8 | 6.1, 6.2 | same; clause (d) added to each (beyond the filed text) |
| §9 | 7.1, 7.2 | same; Tau Ceti comparisons added |
| §10 (i) | 7.4 | same; the projection "taken by statement" is now 6.1(d); status T2 kept |
| §11 (i), (ii) | 8.2, 8.3 | same statements; the route of 8.2(a) corrected (RT~1b/F01), step 4 of 8.3 cites 6.2(d) |
| §13 (ii), (iii) | 9.2, 9.3 | same statements; the facts the filed route of (iii) takes "by statement" (step (2) and the two facts on extensions) are 9.1(d) and 9.1(c); (iii) status "T1 given 9.1(d) (T2) and 9.1(c)", as filed with the inputs named |

## Beyond the filed text

6.1(d) and 6.2(d) (the semilinear and bounded projections), 9.1(c) (extension of coefficient maps)
and 9.1(d) (Tate subrings under perturbations of the identity), each with a route and an OAI26lib
locator; Checks in 6.1 (two), 6.2, 8.2 and 9.1; Tau Ceti comparisons `PowerSeries.cartier`,
`PowerSeries.subst_add_eq_iff_coeff_eq_zero` and `TauCeti.Huber.BanachModule.productSeminorm`;
Mathlib `Module.Projective.exists_dual_eq_one` on the *Needs:* line of 6.1.

## Doubts about the filed text

- 9.3 (filed §13(iii)) assumes that the extension of `χ` to `B(L)` preserves scales. Once 9.1(d) is
  stated as it is true, without a scale hypothesis, the route of 9.3 no longer uses this. The
  statement keeps it as filed. A review may call it an unused hypothesis, which would be a small
  correction.

## For the maintainer

- No section id changed and none was removed. 6.1, 6.2 and 9.1 gain clauses (d), (d) and
  (c)–(d). ResolutionInPositiveCharacteristicPartVII cites 4.3, 5.4, 8.4, 10.3, 10.4 and the
  degree bound of 7.1, all unchanged.
- The unit TropicalAndBerkovichArithmetic §0.33 changed in two places only: its first paragraph and
  its *Needs:* line now name Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm`. Its id and
  placement are unchanged.
- No source was fetched. The OAI26lib files I read were already in the worker's cache at
  commit 25d68c0. `sources.toml`, `metadata.toml`, `additions.json` and `design/plan.json` are
  unchanged; no `gaps` entry turned out to be stated already.
