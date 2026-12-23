Triage (claude) of REPORT-ClusterAlgebras~1 at 52d6c4d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is still present on main, in
`TauCetiRoadmap/ClusterAlgebras/README.md` §1.5, P1 (polynomial mutation), quantum realization:
"On the opposite algebra use `B̃↦−B̃`, `Λ↦−Λ` and `H_j↦H_j^rev` in every direction; prove
preservation of w and compatibility with mutation." The seeds here are seeds of the scalar
system (§1.2: `ν=1`, no normalization), so P1's mutation at k is: mutate B̃, replace `H_k` by
`H_k^rev`, and replace `H_j` by `H_j(κ_{kj}T)` for `j≠k`, with
`κ_{kj}=h_{k,r_k}^{[β_kj]_+}h_{k,0}^{−[−β_kj]_+}`. Write τ for the opposite transport of the
anchor. Read as a statement to prove, "compatibility with mutation" is `τ(μ_k s)=μ_k(τ s)`;
nothing in §1.5 weakens it to a gauge or a unit. `Suggested.lean` pins no opposite-algebra
statement, so only the README is affected.

**Checked by hand: the two orders differ by a unit.** Fix `j≠k`, `r=r_j`, `κ=κ_{kj}`.

- Mutate, then transport: `H_j(κT)` has coefficients `κ^l h_l`; its reversal has coefficient
  `κ^{r−l}h_{r−l}` at `T^l`, that is `(H_j(κT))^rev = κ^r · H_j^rev(κ⁻¹T)`.
- Transport, then mutate: the matrix is `−B̃`, so `β_kj` changes sign, and `H_k^rev` has its
  endpoints interchanged; the dilation factor is
  `h_{k,0}^{[−β_kj]_+}h_{k,r_k}^{−[β_kj]_+}=κ⁻¹` (this is the fact §1.2 already asks to prove:
  "the reversal of `H_k` with the entry `−β_kj` has dilation factor `κ_{kj}⁻¹`"). The result is
  `H_j^rev(κ⁻¹T)`.

So the j-th polynomial of `τ(μ_k d)` is `κ_{kj}^{r_j}` times that of `μ_k(τ d)`. Matrix
mutation commutes with negation, the form and the weights agree, and the polynomial at k
agrees (`(H_k^rev)^rev=H_k`). Hence the states are equal exactly when `κ_{kj}^{r_j}=1` for all
`j≠k`, which is not automatic.

**Counterexample checked by hand.** `R=ℤ`, `B=((0,1),(−1,0))`, degrees 1, `H_0=1−T`,
`H_1=1+T`, mutation at 0. Here `β_01=1`, `κ_01=h_{0,1}=−1`. Mutate then reverse:
`H_1↦1−T↦−1+T`. Reverse then mutate: matrix `−B`, `H_0^rev=−1+T`, `β_01=−1`,
`κ=h_{0,0}(H_0^rev)⁻¹=−1`, `H_1^rev=1+T↦1−T`. The results `−1+T` and `1−T` differ by `−1`.
The roadmap's own §1.2 example (`H=1+2T` over ℚ) shows it does intend non-endpoint-one
polynomials in the scalar system, so this case is in scope.

**What remains true (checked by hand).** The exchange element at k is preserved by τ: with
`β_k↦−β_k` and `h_l↦h_{r_k−l}` the sum
`Σ_l h_l M(−e_k+l[β_k]_+ +(r_k−l)[−β_k]_+)` is reindexed by `l↦r_k−l` and unchanged. So the
mutated chart is the same, w and column compatibility are preserved (two sign changes), and
`τ(μ_k s)` and `μ_k(τ s)` have the same matrix, form, weights and chart and polynomials
differing by the scalar units `e_j=κ_{kj}^{r_j}` (`e_k=1`): they are gauge equivalent in the
sense of §1.2 with `c=1`. By §1.2's gauge statement their exchange elements at j differ by
`e_j`, mutability agrees, and the chart rings, cluster algebras, upper cluster algebras and
upper bounds over R coincide. On endpoint-one states `κ=1` and the two orders are equal. This
is enough for the consumer in §2.1 (P2 / Q2: "Negative interaction is transported through
P1's opposite algebra and coefficient reversal"), which compares chart algebras.

**Taken from the reporter, read as data.** The merged commit `0031c995` of
`TauCetiProject/TauCeti` (file `TauCeti/Algebra/Cluster/ExchangeData/Opposite.lean`, newer
than the pin) states `ExchangeData.mutation_opposite_polynomial_of_ne` (the polynomial of
"transport then mutate" is the scale by `reversalUnit k j = (κ_{kj}^{r_j})⁻¹` of that of
"mutate then transport") and `ExchangeData.mutation_opposite_eq_iff` (equality of the two
states iff all `reversalUnit k j = 1`, `j≠k`). I read both statements; they agree with the
hand computation above. I did not elaborate them. The verdict rests on the computation, not
on these names.

## Correction

One item changes: `TauCetiRoadmap/ClusterAlgebras/README.md`, §1.5, P1, the opposite-algebra
sentence of the quantum realization (no change to `Suggested.lean`). It should say, in place
of "prove preservation of w and compatibility with mutation":

- The opposite transport τ is `B̃↦−B̃`, `Λ↦−Λ`, `H_j↦H_j^rev` in every direction, with the same
  weights and the chart read in the opposite algebra. Prove that it preserves w, column
  compatibility, `H_k(1)` and admissibility, and the exchange element at every k, so a
  direction is mutable for `τ(s)` exactly when it is for s and the mutated charts coincide.
- Prove that `(H_j(κT))^rev=κ^{r_j}H_j^rev(κ⁻¹T)`, hence that `τ(μ_k s)` and `μ_k(τ s)` have the
  same matrix, form, weights and chart, and that for `j≠k` the polynomial of `τ(μ_k s)` is
  `κ_{kj}^{r_j}` times that of `μ_k(τ s)`. They are gauge equivalent (§1.2) with `c=1`,
  `e_j=κ_{kj}^{r_j}`, `e_k=1`; so τ corresponds mutation paths up to gauge, and the chart
  rings and the §1.3 algebras over R are carried to those of the opposite algebra.
- The two orders are equal exactly when `κ_{kj}^{r_j}=1` for all `j≠k`; in particular on
  endpoint-one states τ commutes with mutation.
- A worked example for the examples list: `B=((0,1),(−1,0))`, `H_0=1−T`, `H_1=1+T` over ℤ,
  mutation at 0 gives `−1+T` in one order and `1−T` in the other.

§2.1 (P2 / Q2) needs no rewording: its transport of the negative-interaction case uses only
the chart algebras, which the corrected statement supplies.
