### 4.5 Tilted maximisers of a supermodular function; invariant minimisers

Let `L` be a lattice and `K` a linearly ordered field. A function `w : L → K` is *supermodular*
when `w a + w b ≤ w (a ⊓ b) + w (a ⊔ b)` for all `a, b`, that is, when `−w` is submodular in the
sense of §4.1; a function `μ : L → K` is *modular* when `μ a + μ b = μ (a ⊓ b) + μ (a ⊔ b)` for all
`a, b`. Let `w` be supermodular and `μ` modular and monotone, and put `w_θ = w − θ · μ` for
`θ ∈ K`. For `ε ≥ 0` in `K`, an element `a` is an *`ε`-maximiser* of `w_θ` when
`w_θ c ≤ w_θ a + ε` for every `c ∈ L`, and a *maximiser* when it is a `0`-maximiser. A *convex
subgroup* `J` of `K` is an additive subgroup that contains every `x` with `0 ≤ x ≤ j` for some
`j ∈ J`; `a` is a *`J`-maximiser* of `w_θ` when every `c ∈ L` has some `j ∈ J` with
`w_θ c ≤ w_θ a + j`.

- (i) *The two-tilt inequality.* For all `s, t ∈ K` and `a, b ∈ L`:
  `w_t a + w_s b + (t − s) · (μ (a ⊔ b) − μ b) ≤ w_t (a ⊓ b) + w_s (a ⊔ b)`.
- (ii) *Approximate maximisers at two tilts.* Let `s ≤ t`, let `a` be an `ε`-maximiser of `w_t`
  and `b` an `ε′`-maximiser of `w_s`. Then `a ⊔ b` is an `(ε + ε′)`-maximiser of `w_s`, `a ⊓ b` is
  an `(ε + ε′)`-maximiser of `w_t`, `(t − s) · (μ (a ⊔ b) − μ b) ≤ ε + ε′`, and, if `s < t`,
  `μ (a ⊔ b) − μ b ≤ (ε + ε′) / (t − s)`.
- (ii′) *Errors in a convex subgroup.* Let `s ≤ t`, let `a` be a `J`-maximiser of `w_t` and `b` a
  `J`-maximiser of `w_s`. Then `a ⊔ b` is a `J`-maximiser of `w_s`, `a ⊓ b` is a `J`-maximiser of
  `w_t`, and `(t − s) · (μ (a ⊔ b) − μ b) ∈ J`.
- (iii) *Order across tilts.* If `μ` is strictly monotone and `s < t`, every maximiser of `w_t`
  lies below every maximiser of `w_s`. At one tilt `θ`, the maximisers of `w_θ` form a sublattice:
  this is the statement of §4.1 for the submodular function `−w_θ`
  (`TauCeti.IsSubmodular.isSublattice_minimizers`, with the whole lattice as the sublattice).
- (iv) *Invariant minimisers.* Let a group act on `L` by lattice automorphisms with finite orbits,
  and let `f : L → K` be submodular and invariant under the action. Then the join of the orbit of a
  minimiser of `f` is a minimiser of `f` fixed by every element of the group.
- (v) *Generality.* Clause (i), clause (ii) without its last inequality, and clause (ii′) hold for
  `K` any linearly ordered commutative ring; clause (iv) holds as soon as the orbit of the given
  minimiser is finite; and the monotonicity of `μ` is used only in (ii), (ii′) and (iii).

Route. (i) As `μ` is modular, `w_t` is supermodular; writing `w_s = w_t + (t − s) · μ` at `b` and
at `a ⊔ b`, the inequality becomes the supermodularity of `w_t` at `a, b`. (ii) In (i),
`w_t (a ⊓ b) ≤ w_t a + ε` gives `w_s b + (t − s) · (μ (a ⊔ b) − μ b) ≤ w_s (a ⊔ b) + ε`, whose
middle term is nonnegative, `μ` being monotone and `s ≤ t`; with `w_s (a ⊔ b) ≤ w_s b + ε′` this
bounds the middle term by `ε + ε′` and gives `w_s b ≤ w_s (a ⊔ b) + ε`, so `a ⊔ b` is an
`(ε + ε′)`-maximiser of `w_s`. Symmetrically, `w_s (a ⊔ b) ≤ w_s b + ε′` in (i) gives
`w_t a ≤ w_t (a ⊓ b) + ε′`, so `a ⊓ b` is an `(ε + ε′)`-maximiser of `w_t`; dividing by
`t − s > 0` gives the last inequality. (ii′) The same computation with `j₁ ∈ J` for `c = a ⊓ b` and
`j₂ ∈ J` for `c = a ⊔ b`: the error of any `c` against `a ⊔ b` (or `a ⊓ b`) is its error against
`b` (or `a`) plus `j₁` (or `j₂`), and `0 ≤ (t − s) · (μ (a ⊔ b) − μ b) ≤ j₁ + j₂ ∈ J`, so the
convexity of `J` gives membership. (iii) For maximisers `a` of `w_t` and `b` of `w_s`, (ii) at
`ε = ε′ = 0` gives `(t − s) · (μ (a ⊔ b) − μ b) ≤ 0` with `t − s > 0` and `μ (a ⊔ b) ≥ μ b`, so
`μ (a ⊔ b) = μ b`, and strict monotonicity gives `a ⊔ b = b`, that is `a ≤ b`. The sublattice
statement: `−w_θ = −w + θ · μ` is submodular, `θ · μ` being modular. (iv) The minimisers of `f`
form a sublattice (§4.1); by invariance every element of the orbit is a minimiser, so its finite
join is one; an automorphism permutes the orbit and keeps finite joins, so it fixes the join.
(v) No step divides except the last inequality of (ii), and only (iv) uses a finite orbit, that of
the given minimiser.

The targets of this section are the six clauses above, (v) giving the generality in which (i),
(ii), (ii′) and (iv) hold. The exact case at one tilt
(`s = t`, `ε = ε′ = 0`) of (ii) is the uncrossing of §4.1 (`TauCeti.IsSubmodular.isMinOn_sup_inf`)
applied to `−w_t`.

*Needs:* §4.1; Tau Ceti `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`,
`TauCeti.IsSubmodular.isSublattice_minimizers`.

**Checks.**
- The bound of (ii) is attained. On the chain `0 < 1 < 2` with `μ = 0, 1, 2` and `w = 0, 3/2, 2`
  (supermodular and modular with equality, as on every chain), take `s = 0` and `t = 1`. Then
  `w_1 = 0, 1/2, 0`, so `a = 2` is a `1/2`-maximiser of `w_1`; `w_0 = 0, 3/2, 2`, so `b = 1` is a
  `1/2`-maximiser of `w_0`; and `(t − s) · (μ (a ⊔ b) − μ b) = 1 = ε + ε′`, while `a ⊔ b = 2` and
  `a ⊓ b = 1` are exact maximisers of `w_0` and `w_1`. The exact maximisers of `w_θ` are `2`, `1` and
  `0` at `θ = 0, 1, 2`: they decrease as the tilt grows, which the reversed convention `w + θ · μ`
  would turn around.
- Strict monotonicity is needed in (iii). For `μ` constant (modular and monotone) and `w = 0`, every
  element maximises every `w_θ`, so on the chain `1 < 2` the maximiser `2` of `w_t` is not below the
  maximiser `1` of `w_s`.
- Convexity of `J` is needed in (ii′). In `K = ℚ` take the subgroup `ℤ`, which is not convex, and the
  chain above with `s = 0` and `t = 1/2`: `w_(1/2) = 0, 1, 1`, so `a = 2` maximises `w_(1/2)`;
  `b = 1` has `w_0 c ≤ w_0 1 + j` with `j ∈ {0, 1} ⊆ ℤ` for every `c`; but
  `(t − s) · (μ 2 − μ 1) = 1/2 ∉ ℤ`, although `0 ≤ 1/2 ≤ 0 + 1`.
- The join of the orbit is needed in (iv). On the subsets of `{1, 2}` with the swap and `f = 0`, the
  minimiser `{1}` is not fixed by the swap; the join `{1, 2}` of its orbit is.
