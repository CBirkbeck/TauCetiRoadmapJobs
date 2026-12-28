Triage (claude) of REPORT-QuantumGroupsAtRootsOfUnity~3 at 6633c62
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, Layer 1,
§1.5, last item. The README is unchanged between the commit the reporter read (`2995feba00c0`) and
main (only `PROGRESS.md` and `STATUS.md` of the folder differ). §1.5 first lists three facts with
Sawin's elementary proofs: a surjection onto `Δ(λ)` from a module with no weight above `λ` splits
(Lemma 5); every extension of `Δ(λ)` by `∇(μ)` splits; hence `Ext¹(M, N) = 0` for `M`
Weyl-filtered and `N` dual-Weyl-filtered (Lemma 6). It then states the multiplicity formula,
Donkin's criterion and closure under kernels of surjections, and gives their route for every
field and every `q`: "the standard highest-weight argument from the `Ext¹` vanishing, by
induction on the weights of `M`; kernel closure also uses `Ext²(M, ∇(μ)) = 0` for Weyl-filtered
`M`, proved the same way." So the roadmap asserts that the `Ext²` vanishing is obtained, like
the `Ext¹` vanishing, from the facts of §§1.3–1.5 by a formal highest-weight induction. §1.5's
*Needs* are 1.4 and Mathlib `CategoryTheory.Abelian.Ext` only; no other input (induction
functors, Kempf vanishing, projective objects of truncated categories) is planned before the
uses of §1.5 in 4.1 and 8.1. The vanishing statement itself is true (it is the case `i = 2` of
the `Ext` vanishing the roadmap quotes from Jantzen 1987, Part II, 4.13 at `q = 1`); what is
wrong is the route. `Suggested.lean` pins no `Ext` statement and is not affected.

**Checked myself: the facts the route names do not imply the `Ext²` vanishing.** The reporter's
example, worked by hand. Let `A` be the path algebra of the quiver with vertices `1 < 2`, arrows
`a : 1 → 2` and `b : 2 → 1`, modulo all paths of length 2. Its indecomposable modules are `L(1)`,
`L(2)`, `P(1)` (top `L(1)`, socle `L(2)`) and `P(2)` (top `L(2)`, socle `L(1)`); `P(1) = I(2)`
and `P(2) = I(1)`. With the order `1 < 2`, the largest quotient of `P(i)` with composition
factors `≤ i` gives `Δ(1) = L(1)`, `Δ(2) = P(2)`, and dually `∇(1) = L(1)`, `∇(2) = I(2)`.

- Every structural fact of §§1.3–1.5 that the route can use holds: `Hom(Δ(i), M)` is the space
  of vectors of weight `i` killed by the arrow raising the weight (universal property of 1.3);
  `End Δ(i) = k`; `Hom(Δ(i), ∇(j))` is `k` for `i = j` and `0` otherwise (`Hom(P(2), I(2))` is
  top-to-socle, `Hom(P(2), L(1)) = 0 = Hom(L(1), I(2))`); `L(i)` is the image of
  `Δ(i) → ∇(i)`; the anti-involution exchanging `a` and `b` gives a duality fixing the simples
  and exchanging `Δ` and `∇`; a surjection onto `Δ(i)` from a module with no weight above `i`
  splits (`Δ(2)` is projective, and modules with only the weight `1` are semisimple); and all
  `Ext¹(Δ(i), ∇(j))` vanish (`Δ(2)` is projective, `∇(2)` is injective, and
  `Ext¹(L(1), L(1)) = 0` because there is no loop at `1`).
- `Ext²(Δ(1), ∇(1)) = Ext²(L(1), L(1)) ≠ 0`: the minimal projective resolution of `L(1)` is
  `… → P(1) → P(2) → P(1) → L(1)` (the kernel of `P(1) → L(1)` is `L(2)`, the kernel of
  `P(2) → L(2)` is `L(1)`), so `Ext²(L(1), L(1)) = Hom(P(1), L(1)) = k`.
- Donkin's criterion also fails there: `P(1)` is projective, so `Ext¹(P(1), ∇(j)) = 0` for both
  `j`, but its only proper submodule is `L(2)`, which is not `Δ(2)`, so `P(1)` has no filtration
  by `Δ`'s. So the "if" direction of the criterion is not a formal consequence of the `Ext¹`
  vanishing either; it too needs the missing input (in the standard proofs it uses the `Ext²`
  vanishing, or equivalently the `Δ`-filtration of truncated projectives).

So "proved the same way" cannot be carried out: an argument using only the listed facts would
prove a false statement for `A`. A proof needs an input special to `U_k`. The effect on the
roadmap is real, not only wording: §1.5 has no supplier for this input, and 4.1 and 8.1 consume
the kernel closure and the criterion.

**Checked myself: the reporter's reduction (steps 1 and 5 of its account).** For
`x ∈ Ext²(Δ(λ), ∇(μ))` represented by `0 → ∇(μ) → E' → E → Δ(λ) → 0`, the pullback of `x` along
`E → Δ(λ)` is zero. If `P` is a finite-dimensional type-1 module with
`Hom(P, M) = M_λ` for all `M` with weights in a finite set `S` containing the weights of `E`,
then `P → Δ(λ)` lifts through `E` and kills `x`; and if the kernel `K` of `P → Δ(λ)` is
Weyl-filtered, `Ext¹(K, ∇(μ)) = 0` by §1.5 and the long exact sequence makes
`Ext²(Δ(λ), ∇(μ)) → Ext²(P, ∇(μ))` injective, so `x = 0`. This is correct, stays inside the
finite-dimensional category `Rep_q(G)`, and reduces the vanishing to: the truncation `P` of
`U_k 1_λ` to `S` has a Weyl filtration with top factor `Δ(λ)`.

**Taken from the reporter, not verified by me.** Steps 2–4 of the account (the upper bound
`dim ≤ N = Σ_ν dim Δ(ν)_λ · dim Δ(ν)` for a module generated in weight `λ`, with a Weyl
filtration of the kernel in the case of equality; the lower bound over `ℚ(v)`; the comparison
`dim P_(ℚ(v)) ≤ dim P_k` through the finite `ℤ[v, v⁻¹]`-module truncation). They are the
argument that the generalized Schur algebra has dimension `Σ (dim Δ(ν))²` over every field, and
are plausible; only step 4 is in the linked pull request
(`finrank_quotient_weightsOutside_le_of_ker_le`, read in its description, not elaborated; newer
than the pin). I did not consult Jantzen 1987 or the supplementary notes of
Andersen–Stroppel–Tubbenhauer for this triage; their proofs of the higher `Ext` vanishing go
through induction from the Borel part and Kempf vanishing, which the roadmap plans only in 7.1.

## Correction

Layer 1, §1.5 of `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`. The statements of §1.5
stay; the route sentence and the item list change.

- State the vanishing as an item of its own: `Ext²(M, ∇(μ)) = 0` for every Weyl-filtered `M` and
  every `μ ∈ X⁺` (equivalently `Ext²(Δ(λ), ∇(μ)) = 0` for all `λ, μ`), over every field and at
  every `q`.
- Replace "proved the same way" by a route that names the non-formal input. The route that keeps
  §1.5 inside Layer 1: for `λ ∈ X⁺` and a finite set `S` of weights containing those of the
  `Δ(ν)` for `ν` in a finite saturated set `Γ ∋ λ` of dominant weights, the truncation `P_S(λ)`
  of `U_k 1_λ` to `S` (QuantumEnvelopingAlgebras' `U̇_A`, base changed) represents `M ↦ M_λ` on
  modules with weights in `S`, has dimension `Σ_(ν ∈ Γ) dim Δ(ν)_λ · dim Δ(ν)` independently of
  `k` and `q` (upper bound from the `Ext¹` vanishing; lower bound over `ℚ(v)`, where the `Δ(ν)`
  are simple, transported by semicontinuity of the fibre dimension of the finite
  `ℤ[v, v⁻¹]`-module truncation), and therefore the kernel of `P_S(λ) → Δ(λ)` is filtered by
  `Δ(ν)`, `ν > λ`. The `Ext²` vanishing follows by lifting through the middle term of a Yoneda
  2-extension and the long exact sequence. This adds the truncations of `U_k 1_λ` and their base
  change to §1.5's content and *Needs* (QuantumEnvelopingAlgebras, the idempotented form and
  `V_A(λ)`; 1.2–1.3 for the characters).
- Alternatively, the vanishing may be taken from 7.1 (Frobenius reciprocity, the tensor identity
  and Kempf vanishing, as in Jantzen 1987, Part II, 4.13). 7.1 does not need §1.5, so this is not
  a cycle, but then Donkin's criterion and kernel closure, and with them 4.1 and 8.1, move behind
  7.1 and its crystal-basis input, which defeats the "elementary part" of Layer 4 and Milestones
  A and B; and it needs the comparison of Yoneda `Ext` in `Rep_q(G)` with the derived functors on
  all type-1 modules. The first route is the one to prefer.
- Restate the route for Donkin's criterion accordingly: the "only if" direction and the
  multiplicity formula follow from the `Ext¹` vanishing by induction on a filtration; the "if"
  direction and kernel closure use the `Ext²` vanishing (or directly the Weyl filtration of the
  `P_S(λ)`), not the `Ext¹` vanishing alone.
- The sentences on `q = 1` (LanglandsParameterStacks §4.1; Jantzen 1987, Part II, 4.13, 4.16,
  4.17) need no change.

`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/Suggested.lean` needs no change.
