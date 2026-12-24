Triage (claude) of REPORT-KacMoodyPartII~3 at 5006ff2
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/KacMoodyPartII/README.md`, Layer 1, section 1.5
("Signed modules in finite type and their Casimir") introduces "a character `σ : Y → {±1}`", the
spaces `M_(λ,σ) = {u : K_y u = σ(y)q^⟨λ,y⟩u}`, and in its "Prove:" paragraph states that in finite
type every finite-dimensional module on which every `K_y` acts diagonalizably with eigenvalues in
`±q^ℤ` is the direct sum of its sign components. The anchor occurs once, and the README is the same
at the commit the reporter read and on main (no commit touches the folder in between). The Fields
convention puts Layer 1 over every `(k, q)` with `q ≠ 0` and no `qᵢ` a root of unity; section 1.1
says "in every characteristic". The README never says whether `{±1}` is the group of order two or
the subgroup `{x ∈ k : x² = 1}` of `k^×`. `TauCetiRoadmap/KacMoodyPartII/Suggested.lean` pins
nothing about signed modules, so the defect is in the README only.

**Checked by hand.**

- Counterexample for signs in the group of order two: `k = 𝔽₂(q)`, `q` transcendental (so not a
  root of unity), simply connected `A₁`, `Y = ℤh`, `M = k` the trivial module (`E, F ↦ 0`,
  `K_y ↦ 1`). It is finite-dimensional and each `K_y` is diagonalizable with eigenvalue
  `1 = q⁰ ∈ ±q^ℤ`. For `σ(h) = −1` and for `σ = 1` one has `σ(y)q^⟨0,y⟩ = 1` in `k`, because
  `−1 = 1`; so `M_(0,σ) = M_(0,1) = M`. The sign components of the two distinct characters are both
  the whole nonzero module, and their sum is not direct. More generally, when `2 = 0` in `k`,
  `M_(λ,σ) = M_(λ,σ')` for all `σ, σ'`, so the statement fails for every nonzero module as soon as
  `Y ≠ 0` (there are then at least two characters `Y → {±1}`).
- The statement holds when `2 ≠ 0` in `k`. A module as in the hypothesis is the direct sum of the
  joint eigenspaces of the commuting diagonalizable `K_y`. For a nonzero joint eigenspace the
  eigenvalue `χ(y)` is multiplicative in `y` with values in `±q^ℤ`. Since `q` is not a root of
  unity and `−1 ≠ 1`, the map `{±1} × ℤ → k^×`, `(ε, n) ↦ εq^n`, is injective (`εq^n = ε'q^m` gives
  `q^(2(n−m)) = 1`, so `n = m`, then `ε = ε'` in `k`, so `ε = ε'`); hence `χ(y) = σ(y)q^(n(y))`
  with `σ` a character and `n : Y → ℤ` additive, and `n = ⟨λ, ·⟩` for one `λ ∈ X` by perfectness of
  the pairing. So `M = ⊕_(λ,σ) M_(λ,σ)`, the pairs `(λ, σ)` being distinguished by the same
  injectivity. Grouping by `σ` gives the sign components; each is a `U`-submodule because `Eᵢ`,
  `Fᵢ` send `M_(λ,σ)` to `M_(λ±αᵢ,σ)`. Finite type is not used in this step, only in the
  semisimplicity and classification that follow in the same sentence.
- With `{±1}` read inside `k^×` the statement is true in every characteristic (in characteristic two
  only `σ = 1` exists and the statement says the module is a type-1 weight module). So the README
  is right under one reading and false under the other, and it does not choose; the reading by the
  group of order two is the one used in Tau Ceti.

**Read in the reporter's pull request (as data; the pinned Tau Ceti has no `signComponent` or
`signedWeightSpace`).** In the diff of TauCeti pull request 67207, new file
`TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/SignComponent.lean` (no `sorry` in the
diff), signs are `Multiplicative Y →* ℤˣ` and I read the statements:

- `isInternal_signComponent`: under `[NeZero (2 : K)]`, `[Module.Finite K M]`,
  `IsGenericQuantumParameter q` and, for every `y`, the eigenspaces of `K_y` for the values
  `ε q^n` (`ε : ℤˣ`, `n : ℤ`) spanning `M`, `DirectSum.IsInternal (signComponent D q M)`. No
  finite-type hypothesis.
- `iSupIndep_signComponent`: independence, under `[NeZero (2 : K)]` and generic `q`.
- `iSup_signedWeightSpace_eq_top`: the spanning, with no hypothesis on the characteristic.

These match the hand argument: only directness needs `2 ≠ 0`. The proofs were not re-elaborated
here; the verdict rests on the hand computation.

**Relation to the earlier report.** `packages/KacMoodyPartII/reports/REPORT-KacMoodyPartII~2.md`
confirmed the same defect for another sentence of 1.5 (uniqueness of `(λ, σ)`) and its correction,
item 3, already restates the sentence at this anchor. The README has not yet been corrected, so
this report stands on its own and its correction is the same as that item.

**Taken from the reporter:** the counterexample and the declaration names, each checked as above.

## Correction

In `TauCetiRoadmap/KacMoodyPartII/README.md`, Layer 1, section 1.5; `Suggested.lean` does not
change. To be made together with the correction of `REPORT-KacMoodyPartII~2`, with which it agrees.

1. **The definition of signs (first sentence of 1.5).** State that a sign is a character
   `σ : Y → {±1}` with values in the group of order two, acting on `k` through its image in `k^×`;
   when `2 = 0` in `k` every sign acts trivially, so `k_σ = k`, `τ_σ = id` and `M_(λ,σ) = M_λ`.
2. **The sentence at the anchor ("Prove:" paragraph of 1.5).** Restate with the hypothesis and
   keep generality over every `(k, q)`:
   - when `2 ≠ 0` in `k`: every finite-dimensional module on which every `K_y` acts
     diagonalizably with eigenvalues in `±q^ℤ` is the direct sum of its sign components over the
     characters `σ : Y → {±1}`, each signed (this part for every symmetrizable datum); in finite
     type it is semisimple, with simple summands the `k_σ ⊗ V(λ)`, `λ ∈ X⁺`, pairwise
     non-isomorphic for distinct `(λ, σ)`;
   - in every characteristic: such a module is the sum of its signed weight spaces `M_(λ,σ)`;
   - when `2 = 0` in `k`: `±q^ℤ = q^ℤ`, all sign components coincide with the module, which is a
     type-1 weight module; in finite type it is a direct sum of the `V(λ)`, `λ ∈ X⁺`, pairwise
     non-isomorphic (the case `σ = 1`).
3. **Checks of 1.5.** Add a negative control: over `𝔽₂(q)`, simply connected `A₁`, the trivial
   module equals its sign component for both characters of `Y = ℤh`, so the hypothesis `2 ≠ 0`
   cannot be dropped from the direct-sum statement.

The equivalence along `τ_σ`, the isomorphism with `k_σ ⊗ −` and the Casimir statement of 1.5 are
right in every characteristic and stay as written.
