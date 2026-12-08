# Repair report: FIX-DESIGN-NormalizedLinksAndModelFunctions~3

Files changed: `packages/NormalizedLinksAndModelFunctions/design/README.md`,
`packages/NormalizedLinksAndModelFunctions/design/plan.json` (27 targets, 71 → 73 tests, 0 gaps) and
`packages/NormalizedLinksAndModelFunctions/sources.toml`. There was one review
(`REV-DESIGN-NormalizedLinksAndModelFunctions~2`). It raised two findings (its adversarial table calls
them R01 and R02), two small corrections and one format note. Both findings are true, and so are the
three lesser remarks. F01 is applied as the review's first option. F02 is applied with a different route.

## F01 (P2) — applied

3.1, first definition: "a prime divisor `E` on a normal integral scheme `Y`" → "on an integral scheme `Y`
… normal at the generic point `ξ_E` of `E`". Added, with its proof: for Nagata `X_α`,
`Y` may be normal (the sources' definition). New 3.1 Check: the review's example. 5.2 route: Euclid ends at
`ord_E` on a blow-up regular along `E`.

## F02 (P2) — applied differently

5.4 route: "§7.7 … extends them to a log-smooth pair (JM Remark 3.3)" → principalize, by §7.7, the
coordinate divisor's closure times an ideal of the non-isomorphism locus. Then 5.3's inequality, its
equality case and LocalUniformization §1.2's minimality give `v ∈ QM(Y, D)`. New Check: the reviewer's
blow-up instance. The §6.3 converse construction was not needed.

## C01 (small correction) — applied

1.7, fourth Check: "every local ring and residue field is `k`, which carries only the trivial absolute
value" → "a seminorm on `k` bounded by `1` is trivial (`p(λ)p(λ⁻¹) = 1` with both factors at most `1`),
and so is an absolute value on `κ(ξ) = k` extending the trivial one of `k`". The conclusion is unchanged.

## C02 (small correction) — applied

2.2: "(a valuative point in the sense of AdicCoefficientsAndComparisonsPartII §PA.1.3)" → "(for `X`
Noetherian, a valuative point …, whose pointed schemes are quasi-compact and quasi-separated)". The same
restriction now appears in the §PA.1.3 supplier contract and in plan 2.2. 2.6 uses §PA.1.7 only for `X` of
finite type over a field, which is quasi-compact.

## N01 (format note) — applied

`sources.toml` locators gain MN Propositions 2.4.11, 3.1.9; Fa (3.13); BFJ16 Lemma 1.4, §§2.1, 3.2,
Remark 3.3; BJ Example 2.5. A scan of every README citation found more omissions, now added: BFJ08
Lemma 1.10; dF Lemma 2.13; JM Proposition 3.1, Remarks 3.3, 3.4; the scope-only sections of JM, MN, Fa,
BFJ16, BJ, BdFFU.

## Evidence

**F01.** JM §1.3 (`JM` lines 315–319) takes `E` on a *normal* scheme proper and birational over `X`. JM's
`X` is excellent, and BdFFU §2.1 and BFJ08 §1.4 work on varieties. The instance was recomputed:

- `A[1/π] = F` because `Spec A = {0, 𝔪}` and `π ∈ 𝔪`.
- `𝒪_{Y,η} = F[t]_{(t − 1/π)}` is a discrete valuation ring.
- A normal integral `Y′` proper and birational over `Y` would have `Γ(Y′, 𝒪)` finite over `A[t]` and
  integrally closed in `F(t)`, so equal to `Ā[t]`. Reducing modulo `t` would then make `Ā` finite over `A`.

For an explicit `A` the Check cites SchemeAndStackFoundations §0.22 on main: the non-Japanese discrete
valuation ring `A₀` of Stacks 00PB and 09E1, whose finite extension `A₀[f]` has non-finite integral
closure. `A₀[f]` is local, because `A₀[f]/𝔪 = k[T]/(T − a₀)^p`, and it is one-dimensional, being integral
over `A₀`.

The review offered two repairs. Option (b) would narrow the 5.2 bullet. Option (a) keeps it at Layer 5's
generality, which the principle of a general library asks for. All other uses of divisorial points
(3.1 `X^div`, 4.4, 5.6, 5.7) are on Nagata schemes, where the two notions agree by the new clause.

The new clause rests on SchemeAndStackFoundations §0.20 (*IsNagata.of_finiteType*,
*nagata_normalization_finite*) and §0.21 (quasi-excellent ⇒ Nagata), both on main, and on
`TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`, which I opened at the pinned Tau
Ceti (`TauCeti/AlgebraicGeometry/Normalization/Finite.lean:120`).

In the 5.2 route, the pointer "(5.5)" pointed forward into a section that consumes 5.2. It is replaced by
LocalUniformization §2.2, the monoidal-transform input that 5.5 itself uses, and 5.2's *Needs* line and
plan prerequisites gain §2.2.

Pattern sweep: the README was searched for every requirement that a model be normal. 3.1's `X^div` route
(`Y` of finite type over a field), 4.4 (its route ends on a normal model, still divisorial), 5.6 and 5.7
(quasi-excellent `X`) are unaffected.

**F02.** The faulty step is in JM itself. Remark 3.3 (`JM` lines 784–785) asks for a divisor restricting to
`D_W` and containing `Exc(π)`, and Remark 3.4 (`JM` lines 794–798) proves its claim through it. The instance
was recomputed:

- `E = {u = 0} = {y₁ = y₂}`, which is not in `V(y₁y₂)`.
- Near `p` the route principalizes `u·y₁·y₂`, for instance by blowing up `p`. In the chart
  `(z₁, z₂) = (y₁, y₂/y₁)` this is `z₁³z₂(1 − z₂)`, a unit times a monomial at the centre of `v`.
- `v(z₁) = 1` and `v(z₂) = √2 − 1`, so `ρ(x) = Mon(1, √2 − 1)`. Pushed down to `Y₀`, `ρ(x)` gives `y₁` the
  value `1` and `y₂` the value `1 + (√2 − 1) = √2`, and minimality gives equality with `v`.

Each step of the new route uses only:

- the bijection `Val_Y → Val_X` (first item of 5.4);
- 5.3's first two bullets on the regular `Y`, namely that the centre of `ρ(x)` generizes `c(x)`, the
  inequality, and the equality case for ideals of divisors supported on `D`;
- the fact that the local equations of `D` are prime, and that a divisor of a monomial in prime elements
  of a domain is a unit times a monomial;
- the minimality clause of LocalUniformization §1.2 (read at its open head: "bounded above on `R` by
  every real valuation with these two properties");
- §7.7 on main ("preserves `Reg(X)∖V(J)` … For regular X it contains `X∖V(J)`").

I did not use the review's suggested route through the converse of LocalUniformization §6.3. It would add
Abhyankar's equality and a rank reduction that this statement does not need, and the review itself had
not checked it.

Pattern sweep for F02:

- JM Remark 3.3 is also cited among 5.5's locators. 5.5's route (closure in a fibre product, then §7.5 and
  §7.7) extends no coordinates and is unchanged.
- JM Lemma 3.6 and Proposition 3.7 also use Remark 3.3, but the README cites neither of them.
- 5.7's third bullet follows JM Corollary 4.10, whose proof (`JM` lines 1108–1115) resolves an ideal on
  `X` and does not need the extension.
- The §7.7 contract's clause "and the strictly monomial points" was consumed only by the removed step. It
  now reads "an isomorphism off the zero locus of the ideal on a regular scheme".
- 5.4's *Needs* line gains LocalUniformization §1.2, which its `emb_𝒳` uniqueness route already used.
- JM's `version_note` in `sources.toml` records the gap.

**C02.** AdicCoefficientsAndComparisonsPartII §PA.1.1 on main says: "Work under these precise hypotheses: X
quasi-compact and quasi-separated".

## Adversarial pass (statements added or changed)

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 3.1 divisorial, `Y` normal at `ξ_E` | reviewer's `A[t]`, `η = V(πt − 1)`; `ord` at `0 ∈ 𝔸²`; cusp cylinder `y² = x³` in `𝔸³`, `E = {x = y = 0}` | `𝒪_{Y,η} = F[t]_{(t−1/π)}` DVR: divisorial, no normal model exists; blow-up `E`, residue trdeg `1 = 2 − 1`: divisorial under both definitions; `𝒪_{Y,ξ_E}` not a DVR, "ord_E" not multiplicative (`2·ord(y) = 2 ≠ 3 = 3·ord(x)` on `y² = x³`), excluded | holds; the wrong variant "normal `Y`" fails on the first instance; dropping normality fails on the third |
| 3.1 Nagata ⇒ normal `Y` | `Y` the cusp cylinder over a field; `Y` normal | normalization `𝔸²`, finite, one point over `ξ_E`; identity | holds |
| 3.1 dimension zero | `X = Spec k` | no prime divisor on a zero-dimensional `Y`, no divisorial point | agrees with the existing Check |
| 3.1 new Check | `A = A₀[f]` | `A[1/π] = F`; `Γ(Y′, 𝒪) = Ā[t]`, so mod `t` `Ā` would be finite over `A` | holds |
| 5.2 divisorial ⇔ rational, route | `α = (1, 2)` on `V(uw)`; `(2, 2)`; `(1, √2)`; `α = (1)` on `D = {η}` above | `(1,1)`, then `(1,0)`, `ord_{E′}(u) = 1`, `ord_{E′}(w) = 2`; `2·ord_E` after one blow-up; value group `ℤ + ℤ√2` of rank 2; `E = D` on `Y`, regular at `η` | holds without finite normalization |
| 5.4 quasi-monomial ⇒ `QM(Y, D)`, route | reviewer's chart, `α = (1, √2)`; `Y₀ = X = 𝔸²_ℚ`, `y = (u, w)`; `α = 0` | `z₁³z₂(1 − z₂)`, `ρ(x) = Mon(1, √2 − 1)`, values `1`, `√2` on `y`; `𝔍 = 𝒪`, `𝔡 = (uw)` already monomial, `μ = id`, `ρ(x) = x`; `r = 0`, `𝔡 = 𝒪`, `x` the zero cell | holds |
| 5.4 new Check | the same chart | `v(u) = v(y₁ − y₂) = min(1, √2) = 1`, `v(w′) = √2`; `val_{(u,w′),(1,√2)}(y₁) = 1`, `(y₂) = √2`: minimality both ways | holds; `(Y₀, E + L)` is SNC, an isomorphism off `E` |
| 1.7 Check (C01) | `k = ℚ` | `|1/2|₂ = 2 > 1`, so `|·|₂` is not bounded by `1`; `p(λ)p(λ⁻¹) = 1` forces `p(λ) = 1`; the old wording was false for `|·|₂` on `ℚ` | holds as reworded |
| 2.2 comparison (C02) | `⊔_ℕ 𝔸¹`; `X` Noetherian | not a pointed scheme (not quasi-compact), so no claim; Noetherian ⇒ qcqs, so a pointed scheme | holds |
| §7.7 contract | `Y₀` regular | the preserved open contains `Y₀ ∖ V(𝔠)` | as stated on main |

## Checks run

Dependency check, run after the last edit:

    candidate: NormalizedLinksAndModelFunctions is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 47 roadmaps, 209 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The unedited README gives the same output (47 roadmaps, 209 edges),
so the change from last round's 46 and 207 comes from the other roadmaps, not from this repair.

- `sources check`: 0 problems.
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere. The one library name
  added, `TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`, was opened at the pinned Tau
  Ceti by hand.
- No README line exceeds 110 characters, and the README contains no process words or machine paths.
- `plan.json` re-serialises identically with `indent=1`.
- The *Needs* lines of 3.1, 5.2 and 5.4 agree with their plan prerequisites. The SchemeAndStackFoundations
  supplier entry gains §0.20 (and names §0.22 for a Check).
- There is no `Suggested.lean` at the design stage, so there was no elaboration and no `#check` step.

## For the maintainer

- No layer id, section id or proposed name changed, so no other roadmap's citation is affected.
- Ownership: the repair adds no construction another roadmap could own; it changes routes, a definition's
  hypothesis and Checks. All new citations go to suppliers this roadmap already uses: SchemeAndStackFoundations
  §§0.20–0.22 on main, LocalUniformization §§1.2 and 2.2 at its open head, and
  ResolutionOfSingularitiesCharacteristicZero §7.7 on main. Ownership against the other open pull
  requests was not re-checked this round.
- The author question in the review (BFJ08 Proposition 1.14) needs no change to the README. BFJ08 takes
  the colimit of `Div(π)` over all simple modifications (`BFJ08` lines 609–615). Those dominating the
  blow-up of `0` are cofinal among them (principalize `𝔪` and subdivide), so both colimits are the same
  group.
- The review's "For the human reviewers" items (the ownership of the dual complexes shared with
  LogCalabiYauPairs, and the licence of the operator-local sources) were left to the humans, as instructed.
