### 4.2 Relatively separably closed subfields of henselian fields

Let `(M, W)` be a henselian valued field of any height (for instance complete of height one) and
`K ⊆ M` a subfield separably closed in `M`: every element of `M` separable algebraic over `K` lies in
`K` (for instance `K` relatively algebraically closed in `M`). Prove that `K`, with the restricted
valuation, and its closure `K̄` in `M` are henselian, and that `K̄` is separably closed in `M`. With
`M = K̂` in height one this is the converse of the fourth bullet of §4.1: a field separably closed in
its henselian completion is henselian.

Route: a simple root in `M` of a monic polynomial over the valuation ring of `K` with a simple
residue root is separable over `K`, so lies in `K`: `K` is henselian. For a monic `f` over the
valuation ring of `K̄` with a simple residue root, the roots in `K` of monic polynomials over `K`
approaching `f` with the same residue root converge to the root of `f` in `M` (continuity of roots,
§4.1), which thus lies in `K̄`. For `x ∈ M` separable over `K̄` with minimal polynomial `f`, a monic
`g` over `K` of the same degree close to `f` is separable and has a root `β` close to `x`; Krasner's
lemma over the henselian `K̄` gives `x ∈ K̄(β)`, the degrees give `β ∈ K̄(x) ⊆ M`, so `β ∈ K` and
`x ∈ K̄`.

*Needs:* §4.1; LocalFieldsRamificationPartII §4.1; Mathlib `HenselianLocalRing`.

**Checks.**
- For `M = ℚ_p` and `K = ℚ_p ∩ ℚ̄`, the algebraic elements of `ℚ_p`, which form a relatively
  algebraically closed subfield, `K` is henselian and `K̄ = ℚ_p`.
- The hypothesis is needed. For `p` odd, `ℚ ⊆ ℚ_p` is not separably closed in `ℚ_p`: `1 + p²` is a
  square in `ℚ_p` by Hensel's lemma (its residue is `1`), and not in `ℚ`, as `p² < 1 + p² < (p + 1)²`;
  and `ℚ` with the `p`-adic valuation is not henselian.
- Complete, not henselian. `ℚ((t))` with the composite valuation of the first Check of §4.1 is
  complete and not henselian, so it is not an admissible `M`.
