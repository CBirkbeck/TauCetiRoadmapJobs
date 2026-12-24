Triage (claude) of REPORT-SobolevMapsBetweenManifolds~1 at 3ae0c80
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SobolevMapsBetweenManifolds/README.md` §2.6
(Layer 2, "Locality on measurable equality sets") asks for "scalar truncation facts": for smooth
truncations `T_R : ℝ → ℝ` equal to the identity on `[-R,R]`, the derivatives of `T_R ∘ u`
identify one derivative field on the increasing regions `{|u| ≤ R}`, and "if that field and `u`
are locally integrable", that field is the ordinary weak derivative of `u`. The only property of
`T_R` the text states is smoothness and `T_R = id` on `[-R,R]`; nothing is said about `T_R(s)`
for `|s| > R` (no bound, no monotonicity, no support condition, no bound on `T_R'`). The
README is unchanged between the reporter's `5006ff29e224` and main for this folder, so the
anchor is the text on main. `Suggested.lean` does not pin this statement (no truncation or
cutoff declaration there). The statement is consumed in §4.8 (measurable patching) and in §5.4
("Supply the truncation-to-weak-derivative reconstruction using §2.6", for the identification
of the inhomogeneous local class with `W^{1,p}_loc(M; F)` without continuity).

The first sentence of the pair (one field on the truncation regions) is correct as written: it
follows from locality on equality sets, since `T_R ∘ u = T_S ∘ u` on `{|u| ≤ min(R,S)}`. Only
the reconstruction sentence (the anchor) is at issue.

**The counterexample, checked by hand.** I worked through the reporter's construction myself and
it is correct. Notation as in the report: heap-ordered binary tree `i = 1, 2, …`,
`J_i = [a_i, b_i]`, `a_i = 3i + 1/2`, `b_i = a_i + 4^{-i}` (disjoint, locally finite, none
containing an integer); jumps `(p_1, q_1) = (0, 1)`, children of `i` carry `(p_i, a_i)` and
`(b_i, q_i)`; `K_i` the Cantor interval of node `i` (`K_1 = [0,1]`) and `I_i` its removed middle
gap (middle `7/8`); `u = 0` on `(-∞, 0]`, `u = 1` on `[1, ∞)`, and on `I_i` smooth nondecreasing
from `a_i` to `b_i`, constant near both ends.

- By induction on the tree, `p_i` and `q_i` are the constant values of `u` immediately to the
  left and to the right of `K_i` (the left child keeps the left value and receives `a_i`, the
  left-end value of `I_i`, on its right; symmetrically for the right child).
- `u ∈ L¹_loc(ℝ)`: there are `2^d` gaps of depth `d`, each of length `(7/8)·16^{-d}`, and
  `u ≤ 3·2^{d+1} + 1` on them, so the integral over `[0,1]` is at most
  `∑_d (7/8)·8^{-d}·(3·2^{d+1} + 1) < ∞`; the Cantor set is null.
- `D := u'` on the gaps, `0` elsewhere, is nonnegative with `∫ D = ∑_i (b_i − a_i) = ∑ 4^{-i} = 1/3`.
- `T_n` (for integers `n ≥ 1`): the identity on `[-n, n]`; on each `J_i` with `a_i > n` a smooth
  passage from `T_n(p_i)` to `T_n(q_i)`, constant near the ends; smooth interpolation elsewhere.
  The recursion is well founded because `p_i, q_i ∈ {0, 1} ∪ {a_j, b_j : j an ancestor of i}`
  and ancestors have smaller index. Hence `T_n(a_i) = T_n(p_i)` and `T_n(b_i) = T_n(q_i)` when
  `a_i > n`.
- Let `S = {i : a_i ≤ n}`, a finite set closed under parents. For a node `i ∉ S` whose parent is
  in `S` (or `i = 1 ∉ S`), the left child `c` carries `(p_i, a_i)` with
  `T_n(p_i) = T_n(a_i)`, and by induction every descendant `d` of `c` has
  `T_n(p_d) = T_n(q_d) = T_n(p_i)`, so `T_n` is constant equal to `T_n(p_i)` on `J_d`; likewise
  the right subtree gives the constant `T_n(q_i)`. So `T_n ∘ u` equals `T_n(p_i)` almost
  everywhere on the left half of `K_i`, passes smoothly (constant near the ends) to `T_n(q_i)`
  on `I_i`, and equals `T_n(q_i)` almost everywhere on the right half; it matches the neighbouring
  values of `u` outside `K_i`, because those are `p_i` and `q_i`, which are `0`, `1` or
  endpoints of `J_j` with `j ∈ S`, fixed by `T_n`. The finitely many such `K_i` cover the Cantor
  set and the rest of `[0,1]` is the finitely many gaps `I_j`, `j ∈ S`, where `T_n ∘ u = u` is
  smooth. Therefore `T_n ∘ u` agrees almost everywhere with a smooth function `w_n`, so it is
  weakly differentiable with derivative `w_n'`.
- `{|u| ≤ n}` is, up to a null set, `(-∞, 0] ∪ [1, ∞) ∪ ⋃_{j ∈ S} I_j`, and there `w_n' = u' = D`.
  So the single field identified by the truncations is `D`, and `u`, `D` are locally integrable.
- `D` is not a weak derivative of `u`: a function on `ℝ` with weak derivative `D ∈ L¹` is almost
  everywhere equal to an absolutely continuous primitive of `D`, which would give
  `1 − 0 = ∫_0^1 D = 1/3`.

So every hypothesis the anchor states holds and its conclusion fails. Boundedness of `T_n` does
not rescue it either: the `T_n` above are bounded (their values on `[n, ∞)` are values of `T_n`
at earlier points); what fails is any control of `T_n` at infinity, since `T_n` takes values such
as `1` at arbitrarily large arguments, with unbounded derivative.

**The corrected statement.** `TauCeti.hasWeakFDerivOn_of_forall_truncation` is newer than the
pinned Tau Ceti (the pin has no `Analysis/Sobolev/WeakDeriv/Truncation.lean`; it has only the
one-variable `TauCeti.HasWeakFDerivOn.ae_eq_on_eq_real`). I read its statement in the merged
commit `aacbfd0` of `TauCetiProject/TauCeti`, file
`TauCeti/Analysis/Sobolev/WeakDeriv/Truncation.lean`, as data: for `u : E → ℝ`, `T : ℕ → ℝ → ℝ`
with `T n = id` on `[-n, n]`, the extra hypothesis
`∀ n, ∀ᶠ s in cocompact ℝ, T n s = 0 ∨ n ≤ |T n s|`, weak derivatives `Dn n` of `T n ∘ u`, `u`
and `D` locally integrable on `Ω`, and `Dn n = D` almost everywhere on `{|u| ≤ n}`, it concludes
`HasWeakFDerivOn μ Ω u D`. No smoothness of `T n` and no derivative bound is assumed. The
counterexample violates exactly the added hypothesis. The same file states the monotone and the
compactly supported cases as corollaries, and `exists_forall_ae_eq_of_forall_truncation` for
the first (correct) sentence. I did not elaborate these; that the commit is merged is taken from
the reporter and the commit page. Independently, the corrected statement is the expected one:
for the standard choices (`T_R(s) = max(−R, min(s, R))`, or `T_R(s) = R·T(s/R)` with `T` smooth,
odd, the identity on `[-1,1]`, constant outside `[-2,2]`) one has `|D(T_R ∘ u)| ≤ C|D|` and
`D(T_R ∘ u) → D`, `T_R ∘ u → u` in `L¹_loc` by dominated convergence, which is the "passage to
the limit" the roadmap has in mind; these choices satisfy the added hypothesis.

The roadmap is therefore right in substance (for the truncations it means) and wrong as written
(for the truncations it allows): a missing hypothesis, as reported.

**Overlaps.** The one open pull request that changes this roadmap (#6810) was not needed for
the verdict; the anchor is on main.

## Correction

One item changes: the scalar truncation facts of §2.6, Layer 2, in
`TauCetiRoadmap/SobolevMapsBetweenManifolds/README.md`. The locality statement of §2.6, its
checks and its *Needs* line are unchanged, and nothing in `Suggested.lean` changes.

The two truncation sentences should say, in substance:

- (field) For functions `T_R : ℝ → ℝ` equal to the identity on `[-R, R]` such that every
  `T_R ∘ u` is weakly differentiable on `Ω`, the derivatives of the `T_R ∘ u` agree almost
  everywhere on `{|u| ≤ min(R, S)}`, so they define one field `D`, unique almost everywhere,
  with `D(T_R ∘ u) = D` almost everywhere on `{|u| ≤ R}`. No integrability is assumed or
  concluded here.
- (reconstruction) Assume in addition a condition at infinity on the truncations: for each
  `R`, for all sufficiently large `|s|`, either `T_R(s) = 0` or `|T_R(s)| ≥ R`. Monotone
  truncations (for instance `max(−R, min(s, R))` and its smoothings) and compactly supported
  ones satisfy it. If `u` and `D` are locally integrable on `Ω`, then `D` is the weak derivative
  of `u`. Smoothness of `T_R` is not needed for this statement.
- A check should record why the condition is there: without it the statement fails, by a
  Cantor-type function on `ℝ` that passes from `0` to `1` across a null Cantor set, whose
  values on the gaps are large and whose pointwise derivative has integral `1/3`, together with
  truncations that return to bounded values at arbitrarily large arguments.

The downstream uses need no restatement, only that they use truncations of the admissible kind:
§5.4's "truncation-to-weak-derivative reconstruction using §2.6" (finite-dimensional normed
target, where the probes are compactly supported, the vector-valued form being
reconstruction from compactly supported `C¹` functions on the target vanishing at `0`) and
§4.8's measurable patching. Once the Tau Ceti pin contains them, §2.6 can name
`TauCeti.exists_forall_ae_eq_of_forall_truncation`,
`TauCeti.hasWeakFDerivOn_of_forall_truncation` and
`TauCeti.hasWeakFDerivOn_of_forall_hasCompactSupport` as the suppliers of these facts.
