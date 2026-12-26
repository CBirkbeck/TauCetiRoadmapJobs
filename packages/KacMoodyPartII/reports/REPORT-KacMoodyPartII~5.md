Triage (claude) of REPORT-KacMoodyPartII~5 at 84a0380
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/KacMoodyPartII/README.md`, Layer 1, section 1.5
("Signed modules in finite type and their Casimir"), "Prove:" paragraph. The anchor occurs once, and
the README is the same at the commit the reporter read and on main (only `PROGRESS.md` and
`STATUS.md` of the folder differ). "The eigenvalue condition" is the hypothesis of the preceding
clause: on a finite-dimensional module, in finite type, "every `K_y` acts diagonalizably with
eigenvalues in `±q^ℤ`". So the anchor asserts: for `y` in the span of the `dᵢhᵢ`, `K_y` acts
diagonalizably with eigenvalues in `±q^ℤ` on every finite-dimensional module. The field is fixed by
the Conventions, item "Fields": Layer 1 is "over every `(k, q)` of the QuantumEnvelopingAlgebras
conventions (`q ≠ 0`, no `qᵢ` a root of unity)", and section 1.1 says "in every characteristic". No
hypothesis on the characteristic is stated anywhere in 1.5, so characteristic two is in scope.
`TauCetiRoadmap/KacMoodyPartII/Suggested.lean` pins nothing of 1.5 (its header lists the
classification of signed modules among the statements not pinned), so no pinned statement is
involved; the defect is in the README.

**Checked by hand: the statement fails in characteristic two.** Simply connected `A₁`: `Y = ℤh`,
`d = 1`, `Kᵢ = K_h`. Let `k` have characteristic two, `q ∈ k^×` not a root of unity (for instance
`k = 𝔽₂(q)`), `M = k²`, `E` and `F` acting by `0`, `K_(nh)` by `uⁿ` with `u = [[1, 1], [0, 1]]`.
Then `(u − 1)² = 0` and `u² = 1 + 2(u − 1) = 1`, so `u` is invertible with `u⁻¹ = u`, and
`n ↦ uⁿ` is a homomorphism from `Y`. The relations: `K E K⁻¹ = q²E` and `K F K⁻¹ = q⁻²F` read
`0 = 0`; `EF − FE = 0` and `(K − K⁻¹)/(q − q⁻¹) = (u − u)/(q − q⁻¹) = 0`, the denominator being
nonzero because `q² ≠ 1`; rank one has no Serre relation. So `M` is a finite-dimensional module,
`h` is in the span of the `dᵢhᵢ`, and `K_h = u` is a nontrivial unipotent, not diagonalizable. The
statement as written is false for this `(k, q)`.

**Checked by hand: it holds when `2 ≠ 0` in `k`, for the `ℤ`-span.** On a finite-dimensional `M`,
conjugation by `Kᵢ` scales the powers `Fᵢⁿ` by the pairwise distinct scalars `qᵢ^(−2n)`, so the
nonzero ones are linearly independent in `End(M)` and `Fᵢ` is nilpotent, say `Fᵢ^s = 0`. The
rank-one commutation formula then gives that `∏_(|c|<s) (Kᵢ² − qᵢ^(2c))` acts by zero. Its roots
`±qᵢ^c` are pairwise distinct exactly when `−1 ≠ 1` and `qᵢ` is not a root of unity, so `Kᵢ` is
diagonalizable with eigenvalues `±qᵢ^c = ±q^(dᵢc)`. The `Kᵢ` commute, so they are simultaneously
diagonalizable, and `K_y = ∏ Kᵢ^(nᵢ)` for `y = Σ nᵢdᵢhᵢ` has eigenvalues in `±q^ℤ`. The only step I
did not recompute is the vanishing of the product from `Fᵢ^s = 0`; it is the standard rank-one
argument and is the content of `aeval_simpleK_smul_eq_zero_of_f_pow_smul_eq_zero` in the reporter's
pull request (below). Characteristic two is where the roots `qᵢ^c` become double, which is what the
counterexample uses.

**Checked by hand: "span" must be the `ℤ`-span.** Adjoint `A₁` (`Y = ℤϖ`, `h = 2ϖ`, the datum of
the section's own second check), `k` of characteristic not two containing `ι` with `ι² = −1`: the
one-dimensional module with `E, F ↦ 0`, `K_ϖ ↦ ι` is a module (`K_h = −1 = K_h⁻¹`), and `ι` is not
in `±q^ℤ` (`ι = ±qⁿ` gives `q^(4n) = 1`, so `n = 0` and `ι = ±1`, false). Here `ϖ` is in the
`ℚ`-span of `h` inside `Y` but not in its `ℤ`-span. Since `Y` is a lattice, the `ℤ`-span is the
natural reading of "span" and I do not count this as a second error, but the wording should say it.

**Same cause, same section (found while reading; partly outside the anchor).** In characteristic two
`−1 = 1` in `k`, so `k_σ` and `τ_σ` do not depend on `σ` and every `M_(λ,σ)` equals `M_(λ,1)`. For
`Y ≠ 0` there are `2^(rank Y) > 1` characters `σ : Y → {±1}`, so three further assertions of 1.5
fail there as written: "the direct sum of its sign components" (the components coincide), the
`k_σ ⊗ V(λ)` being "pairwise non-isomorphic", and the bullet that the data `(λ, σ)` are unique. The
non-example of section 1.1's Checks ("a nontrivial character `σ`" giving a module not of type 1) is
likewise only a non-example when `2 ≠ 0`.

**Read in the reporter's pull requests (as data; neither named declaration is in the pinned Tau
Ceti).** In the diff of TauCeti pull request 71079 (no `sorry` in the diff), file
`TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/TorusEigenvalues.lean`, I read the
statements:

- `iSup_eigenspace_k_eq_top_of_mem_closure_simpleTorus`: under `[NeZero (2 : K)]`,
  `[Module.Finite K M]`, `IsGenericQuantumParameter q` and
  `y ∈ AddSubgroup.closure (Set.range D.simpleTorus)`, the eigenspaces of `K_y` for the eigenvalues
  `ε qⁿ`, `ε ∈ ℤˣ`, `n ∈ ℤ`, span `M`. This is the anchor's claim with the hypothesis `2 ≠ 0` added
  and the span read as the subgroup generated.
- `isInternal_signComponent_of_closure_union_eq_top`: under the same hypotheses, if the `dᵢhᵢ`
  together with a set `S` generate `Y` and every `K_y`, `y ∈ S`, satisfies the eigenvalue condition,
  then `M` is the internal direct sum of its sign components.

They agree with the corrected statement; the verdict rests on the hand checks above, not on them.
The counterexamples are not formalized there. The roadmap pull request 8000 that the account
mentions is open and changes sections 1.1 and 1.5 of the README along the lines of the correction
below; I read its diff as data and did not rely on it.

## Correction

`TauCetiRoadmap/KacMoodyPartII/README.md`, Layer 1 (KMII1). No item is deleted; `Suggested.lean`
needs no change.

- **Section 1.5, "Prove:" paragraph, the anchor clause.** Restate as: when `2 ≠ 0` in `k`, for
  every `y` in the subgroup of `Y` generated by the `dᵢhᵢ` (their `ℤ`-span), `K_y` acts
  diagonalizably with eigenvalues in `±q^ℤ` on every finite-dimensional module, so the eigenvalue
  condition need only be assumed for a set of `y` that generates `Y` together with the `dᵢhᵢ`. Add
  that in characteristic two the condition is not automatic (simply connected `A₁`, `k²`,
  `E, F ↦ 0`, `K_h ↦` a unipotent `u ≠ 1`, where `u = u⁻¹`), and that the saturation of the span is
  too large (adjoint `A₁`, `K_ϖ ↦ √−1` on a one-dimensional module).
- **Section 1.5, the classification in the same paragraph.** The decomposition into sign
  components, and the simple summands `k_σ ⊗ V(λ)` being pairwise non-isomorphic, are for `2 ≠ 0`
  in `k`. In characteristic two only `σ = 1` occurs (`k_σ = k`, `τ_σ = id`): a finite-dimensional
  module on which every `K_y` acts diagonalizably with eigenvalues in `q^ℤ` is a type-1 weight
  module and is semisimple with simple summands the `V(λ)`, `λ ∈ X⁺`, by 1.3. The general statement
  over every `(k, q)` is kept; only the role of the sign is made to depend on whether `−1 = 1`.
- **Section 1.5, the bullet on uniqueness of `(λ, σ)`.** `λ` is unique over every `(k, q)`; `σ` is
  unique when `2 ≠ 0` in `k`, and in characteristic two every `σ` gives the same eigencharacter.
- **Section 1.5, Checks.** The two checks with `σ(h) = −1` and `σ(ϖ) = −1` are for `2 ≠ 0` in `k`.
- **Section 1.1, Checks, the non-example.** The module `k` with `K_y ↦ σ(y)` for a nontrivial `σ`
  fails to be of type 1 only when `2 ≠ 0` in `k`; in characteristic two it is the trivial module.
- **Downstream consumers, item (S).** No rewording is needed, but the consumer (generic complete
  reducibility of finite-dimensional modules in finite type) receives the automatic eigenvalue
  condition only for `2 ≠ 0` in `k`.
