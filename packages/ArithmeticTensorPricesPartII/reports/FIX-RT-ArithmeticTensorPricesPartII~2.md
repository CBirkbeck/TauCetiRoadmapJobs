# FIX-RT-ArithmeticTensorPricesPartII~2

Repair of red-team round 2 (passes a and b) on the head b0f2d1d. Three findings (two of them the
same defect), one small correction and two format notes; all applied. Only
`packages/ArithmeticTensorPricesPartII/README.md` changed; `Suggested.lean`, `sources.toml`,
`metadata.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-ArithmeticTensorPricesPartII~2a/F01, RT-ArithmeticTensorPricesPartII~2b/F01 (P2) — applied

5.4 step 3: "a restriction of the union of the rays times the star" → words of (Σ T_i)^⊗n
grouped by letter counts give ray(Σ T_i) ≤ B·ray(σ), B the weight-1 basket, plus a proved basket
bound. Basket definition moved from 8.2 step 3 to 5.2; 8.2 cites 5.4. New Check "Mixed words".

Evidence that the finding holds (both witnesses recomputed):

- Pass a: X = E_bc(Q) ⊗ E_cd(Q) with Q = 17^(n/2) has rank Q² across {c}; m restrictions of
  T₁^⊗n ⊗ σ^⊗n or T₂^⊗n ⊗ σ^⊗n give rank at most m·2^n·Q there; Q² ≤ 2^(n/d)·2^n·Q would need
  √17 ≤ 2^(1 + 1/d) ≤ 4, false (√17 = 4.123).
- Pass b (now the Check): M = T₁^⊗(n/2) ⊗ T₂^⊗(n/2) has Q = 32^(n/2) = 2^(2.5n) indices at b and
  at c. A functional λ supported on the c-indices of M that kills the c-span of A exists when
  N·2^n < Q; λ(M) = Σ_(i,j) λ_j e_(i,j) ⊗ e_i has rank Q across {b} (disjoint supports at a), and
  λ(A′) rank ≤ N·2^n. So N ≥ 2^(1.5n) > 2^n ≥ 2^⌊n/d⌋ for every d ≥ 1.
- No clash with 5.4(e): the union ray T₁ ∨ ray T₂ is not stable (its k-fold sampling contains the
  mixed products T₁^⊗(jm) ⊗ T₂^⊗((k−j)m)), so 5.4(e) does not apply to it; the sum law itself is
  true, as both reviews say.

The new route is the library's (OAI26lib, Tropical/Laws.lean `Tx.ordinary_sum` with
`Realizes.sum_mux`; Tropical/Trajectory.lean `Basket.price_le` with `rounded_pack`, read at
d8a83e9), written in my own words. Choices made: the basket definition sits with the other
trajectory definitions of 5.2 (both reviews offered 5.2 or 5.4; 5.2 is the first section that
needs trajectories and is cited by 5.4 and 8.2); the bound is stated for every positive weight
and L ≥ 0, since 8.2 uses it with weights ‖a − b‖/P (L = P) and with the alphabet (L = w(W)).
Pattern search: "union" occurs elsewhere only in the definitions of 5.2 and the menus of 8.4,
which are correct. The analogous step of 8.4(a) (Σ_j t_j asymptotically below {t_j ⊗ Δ_g(#J)})
is true and unchanged: asymptotic spanning allows words over a finite set 𝒜 of pairs (ℓ, a), and
taking as letters the sums over the words of each type of length ℓ, restrictions of products of
ℓ elements t_j ⊗ Δ_g(#J), spans (s ⊗ x)^⊗n exactly with at most (ℓ + 1)^(m·#J·n/ℓ) words, entropy
→ 0 as ℓ grows.

## RT-ArithmeticTensorPricesPartII~2a/F02 (P2) — applied

7.1 step 1: "the R² upward triangles … with 0 ≤ a, b < R, which tile an R-by-R parallelogram" →
"…, one in each unit cell of an R-by-R parallelogram". Each cell [a, a + 1] × [b, b + 1] is the
upward triangle plus the downward one across its diagonal. Counts unchanged.

Recomputed: the downward triangles sharing a side are indexed by (a′, b′) with 0 ≤ a′ < R,
−1 ≤ b′ < R, and a′ = R, 0 ≤ b′ < R: R(R + 1) + R = R² + 2R, as stated. No other "tile" of the
grid in the README (the "tiles" of 7.2 and 9.0 are other objects).

## RT-ArithmeticTensorPricesPartII~2b/C01 (small correction) — applied

9.0 step 1: "by the sum bound of 8.4(a)" → "by the sum bound of 8.4(a) applied to the nonzero
summands, which form a nonempty family of at most #J tensors when the sum is nonzero (a zero sum
satisfies the law, as ρ_p(0) = 0)".

Recomputed: with J′ the nonzero summands, 8.4(a) gives j ∈ J′ with p(Σ) ≤ p(t_j) + w_p(s)·log₂ #J′
≤ p(t_j) + w_p(s)·log₂ #J (w_p ≥ 0), so ρ_p(Σ) ≤ ρ_p(t_j)·2^(w_p(s)·log₂ #J). Pass b's witness
(T₁ = 0, T₂ = I₂) now returns j = 2. Pattern: 9.0 step 6 uses 8.4(a) additively on the pieces of
T^⊗n, where a returned zero piece still gives a true bound; unchanged.

## RT-ArithmeticTensorPricesPartII~2b/N01 (format note) — applied

Locator of 5.4: Trajectory.lean now names also Basket, Basket.price_le; Laws.lean names also
Tx.ordinary_sum, IsPrice.sum_nonzero (all found at d8a83e9: Trajectory.lean `structure Basket`
and `Basket.price_le`; Laws.lean `Tx.ordinary_sum`, `IsPrice.sum_nonzero`).

## RT-ArithmeticTensorPricesPartII~2a/N01 (format note) — applied

6.1: "for every price H on a finite set J over any field" → "for every price H on a finite set J
of at least two parties over any field", as in the summary, in SpectralPointsOfPlacedTensors 4.1
("a finite type with at least two parties") and in the Lean hypothesis `hJ : 2 ≤ Fintype.card J`.

## Pass a's question for the author (9.0 step 2, the lower bound of the overhead)

Not a finding; answered in the README by one clause, since the old sentence described a single
relay and read as one bound. OAI26lib Flat/Upgrade.lean (d8a83e9): relays are kernels with integer
entries, and a good profile prices one at most at its upper price (`Gives.price_le`, used through
`log_le`). The upper bound is `Chain.upper` by strong induction, adding a point of largest norm
last (`Step.upper`: overhead minus width does not increase). The lower bound is `Cap.ready` with
`Ready.lower`: cap steps add two far opposite points ±z, the label on s ∪ {±z} restricts at no cost
to the wire between them, so the label on s relays to a product of wires priced exactly by
tightness, at a cost of their total length minus V₁(s) plus ε. 9.0 step 2 now says this.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.2 basket is a trajectory | weights ω_i > 0, nonzero letters; p = 0 | p_i ≤ n/ω_i, so entries ≤ Π d_i^(n/ω_i) = 2^(O(n)), largest entry ≥ Π (max\|T_i\|)^(n/ω_i) = 2^(−O(n)); B(n) ∋ ⟨1⟩ | trajectory axioms hold | definition added |
| 5.4 step 3, type grouping | #I = 1; one site; pass b's T₁, T₂ | #I = 1: σ = ⟨1⟩, B(n) ∋ T^⊗n; one site: F ≡ 0 and c = 0; M ∈ B(n) at n_1 = n_2 = n/2 | comparison holds, (n + 1)^#I ≤ 2^⌊n/d⌋ for large n | rewritten |
| 5.4 step 3, basket bound | weights 1, #I = 2, k = 1, n = 3, p = (2, 1) | q = (1, 1), Σ q_i = 2 ≤ k + #I = 3; surplus factors 1 and 2 ≤ n; k·v ≤ (k + 2)L, so v ≤ (1 + 2/k)L → L | holds; needs L ≥ 0 (empty basket gives v = 0) | L ≥ 0 stated |
| 5.4 step 3, constant c | S = {a, b, c}, d_w(a, b) = 1, d_w(a, c) = 2, #I = 4 | w(ray σ) = (0 + 1 + 2)·2 = 6 = c·log₂ 4 | agrees with the Check "Sum constant" | none |
| 5.4 Check "Mixed words" | n = 2, 4 | Q = 32, 1024; N·2^n < Q needs N < 8, 64; so N ≥ 8 = 2^(1.5·2), 64 = 2^(1.5·4) | matches 2^(1.5n) | Check added |
| 8.2 step 3 basket uses | W with weights ‖a − b‖/P; alphabet with L = w(W) | v(ray E_ab(2)) = ‖a − b‖ = (‖a − b‖/P)·P; w(ray letter) ≤ s·P·weight = w(W)·weight | both instances have L ≥ 0 | citation of 5.4 |
| 7.1 step 1 | R = 1, 2 | R = 1: one upward triangle, half of one cell; downward 1 + 2 = 3; R = 2: 4 + 4 = 8 | "one in each unit cell" true, "tile" false | reworded |
| 9.0 step 1 | T₁ = 0, T₂ = I₂ at distance 1; zero sum T₁ = I₂, T₂ = −I₂ | j = 2: ρ_p(I₂) = 2 ≤ 2·2^(w·1); zero sum: 0 ≤ anything | law holds | clause added |
| 9.0 step 2 | s one point; s a pair; equilateral triangle of side 1 | 0 = 0; ‖a − b‖ = V₁; V₁ = 3/2, the value the overhead identity gives | consistent with 9.3 Check (product 4 = 2^(3/1.5)) | clause added |
| 6.1 | one party | the Lean statement already has `2 ≤ Fintype.card J`; SPPT 4.1 defines prices only for ≥ 2 parties | README now agrees | wording |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | SpectralPointsOfPlacedTensors 4.1 | yes, open head | yes | prices on at least two parties |
| 9.0 step 2 | SpectralPointsOfPlacedTensors 6.5 | yes, open head | yes | L/2 is a width; three points: half the perimeter |
| 9.0 step 2 | SpectralPointsOfPlacedTensors 8.1 | yes, open head | yes | W(S) = V₁ of the hull |

The changed text of 5.2, 5.4, 7.1, 8.2 and 9.0 step 1 cites only sections of this roadmap; no
`*Needs:*` line and no Dependencies paragraph changed (8.2 already lists 5.2 and 5.4).

## Checks run

- `lake env lean packages/ArithmeticTensorPricesPartII/Suggested.lean` from the content checkout:
  exit 0, 0 errors, 15 warnings "declaration uses `sorry`" (the 15 theorems). The Lean file is
  unchanged; I compared the elaborated type of `IsPrice.isBusemannConvex_and_crossingInequality`
  (`2 ≤ Fintype.card J → …`) with the amended README 6.1. No other declaration's README statement
  changed, so no `#check` file was needed.
- Dependency check (command of the brief):

```
depcheck: 39 roadmaps, 145 edges, 0 problem(s)
```

  No UPWARD, CYCLE or moved line.
- Scratch package gate (old README and Lean committed, then the new ones, `gate . --base HEAD~1`):
  every counter 0, `OK`.

## For the maintainer

- No Lean name changed, none added or removed; no other roadmap is affected. The new README terms
  (baskets in 5.2, the basket bound in step 3 of 5.4) are this roadmap's own.
- Ownership against open pull requests: the new material is the route of this roadmap's own 5.4(b);
  no other roadmap on main or among the 41 open heads listed states trajectory functionals or
  baskets (checked in round 1 by object; unchanged).
- No source added; no request for references.
