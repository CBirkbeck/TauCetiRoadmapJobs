Triage (claude) of REPORT-KacMoodyPartII~2 at 9c95e31
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/KacMoodyPartII/README.md`, Layer 1, section 1.5
("Signed modules in finite type and their Casimir") introduces "a character `σ : Y → {±1}`", the
module `k_σ` (`K_y ↦ σ(y)`), the spaces `M_(λ,σ) = {u : K_y u = σ(y)q^⟨λ,y⟩u}`, and then states, as
its one bulleted item, that the data `(λ, σ)` of a simultaneous eigencharacter `y ↦ σ(y)q^⟨λ,y⟩`
are unique. The anchor occurs once; the folder is unchanged between the commit the reporter read
and main. The README never says whether `{±1}` is the abstract group of order two or the subgroup
`{x ∈ k : x² = 1}` of `k^×`, and nothing excludes characteristic two: the Summary and Conventions
take any field `k` with `q` not a root of unity, and section 1.1 says its rank-one theorem holds
"in every characteristic". `TauCetiRoadmap/KacMoodyPartII/Suggested.lean` pins nothing about signed
modules (its header lists the classification of 1.5 as not statable at the pins), so the defect is
in the README only.

**Checked by hand.**

- The reason the README gives is right in every characteristic: if `q^⟨μ,y⟩ = ±1` for all `y`,
  then `q^(2⟨μ,y⟩) = 1`, so `⟨μ,y⟩ = 0` for all `y` because `q` is not a root of unity, and
  `μ = 0` because the pairing is perfect. So `λ` is always determined.
- `σ` is determined exactly when `1 ≠ −1` in `k`. If `σ(y)q^⟨λ,y⟩ = σ'(y)q^⟨λ',y⟩` for all `y`,
  then `λ = λ'` by the previous point and `σ(y) = σ'(y)` as elements of `k`; this gives equality
  of the signs iff the map `{±1} → k` is injective, that is iff `2 ≠ 0` in `k`.
- Counterexample for the abstract group of order two: `k = 𝔽₂(q)` (`q` transcendental, so not a
  root of unity), `Y = X = ℤ` with the multiplication pairing, `σ(1) = −1`. The pairs `(0, σ)` and
  `(0, 1)` are different and both give the constant eigencharacter `1`; `k_σ` and `k_1` are the
  same module (the trivial one).
- With `{±1}` read as a subgroup of `k^×` the statement is true in every characteristic, and in
  characteristic two there is only the trivial sign. So the README is correct under one reading
  and false under the other, and it does not choose. The reading with the group of order two is
  the one a formalization takes naturally (characters `Y → ℤˣ`), and it is the one taken in Tau
  Ceti.
- The same dependence on `2 ≠ 0` affects two more clauses of 1.5 under the order-two reading: in
  characteristic two `M_(λ,σ) = M_(λ,σ')` for all `σ, σ'`, so a module is not the *direct* sum of
  its sign components indexed by `σ`, and `k_σ ⊗ V(λ) ≅ k_σ' ⊗ V(λ)`, so the summands are not
  pairwise non-isomorphic. The other statements of 1.5 (the equivalence along `τ_σ`,
  `τ_σ^* ≅ k_σ ⊗ −`, the Casimir eigenvalue) hold in every characteristic; in characteristic two
  `τ_σ` is the identity.
- The non-example in the Checks of section 1.1 (the module `k` with `K_y ↦ σ(y)` for a nontrivial
  `σ : Y → {±1}` "is not of type 1"): type 1 requires `σ(y) = q^n` for some `n` at a `y` with
  `σ(y) = −1`; then `q^(2n) = 1`, so `n = 0` and `−1 = 1`. This is a contradiction iff `2 ≠ 0`
  in `k`. In characteristic two, under the order-two reading, the module is the trivial module,
  which is of type 1 and lies in `O_int`; under the `k^×` reading there is no nontrivial `σ` and
  the check is vacuous.

**Read in the reporter's pull request (as data; newer than the pinned Tau Ceti, which has none of
these names).** In the diff of TauCeti pull request 65422, file
`TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/Signed.lean`, signs are monoid
homomorphisms `Multiplicative Y →* ℤˣ` and the eigencharacter is
`fun (p : (Multiplicative Y →* ℤˣ) × X) (y : Y) => ((p.1 (.ofAdd y) : ℤ) : K) * q ^ D.pairing p.2 y`.
I read the three statements:

- `zpow_pairing_eq_units_iff`: for `IsGenericQuantumParameter q` in a division ring,
  `(∀ y, ∃ ε : ℤˣ, q ^ D.pairing mu y = ε) ↔ mu = 0`; no hypothesis on the characteristic. This is
  the README's reason.
- `injective_sign_mul_zpow_pairing`: injectivity of the map above, under `[NeZero (2 : K)]` and
  `IsGenericQuantumParameter q`.
- `not_injective_sign_mul_zpow_pairing`: non-injectivity for every `q`, given `(2 : K) = 0` and a
  `σ ≠ 1`.

These say what the report says, and agree with the hand computation. The proofs were not
re-elaborated here; the verdict rests on the hand computation above.

**Why confirmed and not rejected.** The reading that makes the README true is available, so this
is imprecision and not a false theorem in every reading; but the README claims generality over
every `(k, q)`, leaves the meaning of `{±1}` open, and the item is false for the reading a
formalizer adopts by default. A statement right in substance but imprecise is confirmed.

## Correction

All in `TauCetiRoadmap/KacMoodyPartII/README.md`, Layer 1; nothing in `Suggested.lean` changes.

1. **Section 1.5, first sentence (definition of signs).** Say which group the signs live in and
   what happens in characteristic two. Proposed: a sign is a character `σ : Y → {±1}` with values
   in the group of order two, acting on `k` through its image in `k^×`; when `2 = 0` in `k` every
   sign acts trivially, `k_σ = k`, `τ_σ = id` and `M_(λ,σ) = M_λ`, so the signed theory collapses
   to the type-1 theory. (Equivalently: signs are counted as characters into
   `μ₂(k) = {x ∈ k : x² = 1}`, of which there is only the trivial one in characteristic two.)
2. **Section 1.5, the item at the anchor.** Restate as: for a simultaneous eigencharacter
   `y ↦ σ(y)q^⟨λ,y⟩`, the weight `λ` is unique in every characteristic, since `q^⟨μ,y⟩ = ±1` for
   all `y` forces `μ = 0`; the sign `σ` is unique if and only if `2 ≠ 0` in `k` (or `σ` is the only
   character `Y → {±1}`). In characteristic two only the image of `σ` in `k^×`, which is trivial,
   is determined.
3. **Section 1.5, the "Prove:" paragraph.** Keep the equivalence along `τ_σ`, the isomorphism with
   `k_σ ⊗ −` and the Casimir statement for every `(k, q)`. For the finite-type classification, add
   the hypothesis: when `2 ≠ 0` in `k`, a finite-dimensional module with every `K_y`
   diagonalizable with eigenvalues in `±q^ℤ` is the direct sum of its sign components over the
   characters `σ : Y → {±1}`, and its simple summands `k_σ ⊗ V(λ)`, `λ ∈ X⁺`, are pairwise
   non-isomorphic for distinct `(λ, σ)`. When `2 = 0`, `±q^ℤ = q^ℤ`, such a module is a type-1
   weight module, and it is a direct sum of the `V(λ)`, `λ ∈ X⁺`, pairwise non-isomorphic (the
   case `σ = 1`). This keeps the statement general over every `(k, q)` rather than restricting the
   layer to characteristic different from two.
4. **Section 1.1, Checks, the non-example.** Add "when `2 ≠ 0` in `k`": for a nontrivial character
   `σ : Y → {±1}` and `2 ≠ 0` in `k`, the module `k` with `Eᵢ, Fᵢ ↦ 0`, `K_y ↦ σ(y)` is integrable
   in Kashiwara's sense but not of type 1. (In characteristic two it is the trivial module.)

The Checks of 1.5 (`σ(h) = −1` giving eigenvalues `−q^k`; the adjoint `A₁` module seen only by
`K_ϖ`) describe modules different from their unsigned counterparts only when `2 ≠ 0`; a
parenthetical to that effect would suffice there.
