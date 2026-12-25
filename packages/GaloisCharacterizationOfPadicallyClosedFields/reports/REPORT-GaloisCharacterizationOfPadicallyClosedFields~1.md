Triage (claude) of REPORT-GaloisCharacterizationOfPadicallyClosedFields~1 at 8a9057b
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/GaloisCharacterizationOfPadicallyClosedFields/Suggested.lean`
pins, under the docstring "`x` is `p`-rigid with respect to `S` (Gitin–Koenigsmann–Stock Def. 2.67):
`S + xS ⊆ ⋃_{i < p} xⁱS`",

    def IsPRigid (S : Subgroup Kˣ) (x : Kˣ) : Prop :=
      ∀ s ∈ S, ∀ t ∈ S, (s : K) + x * t ≠ 0 → ∃ i < p, ∃ u ∈ S, (s : K) + x * t = (x : K) ^ i * u

with no hypothesis on `S`. The guard `s + x t ≠ 0` is not in the docstring, not in `README.md` §2.2
("`x ∈ K^×` is `p`-rigid when `S + xS ⊆ ⋃_{0 ≤ i < p} xⁱS`") and not in the source.

**The source, read at its locators.**

- Def. 2.67 (GKS lines 1264–1269): `x` is `p`-rigid if `S + xS ⊆ ⋃_{i=0}^{p−1} xⁱS`, with no
  exclusion of `0`. Def. 2.61 (GKS lines 1201–1202) is the same with `S ∪ xS` on the right, which is
  the case `p = 2`.
- That the inclusion is meant literally, with `0 ∈ S + xS` counting as a failure, is stated by the
  source itself in the proof of Prop. 2.62 (GKS line 1220): "Note that `−1` is non-rigid, so
  `−1 ∈ H`". With `x = −1`, `s = t = 1` the sum is `0`, which lies in no `xⁱS ⊆ K^×`. Under the
  pinned guard this step is unavailable.

**What I checked by hand.**

- The two definitions differ exactly on `−S`: `s + x t = 0` with `s, t ∈ S` holds for some `s, t`
  iff `x ∈ −S`. Without the guard such `x` is never `p`-rigid; with the guard it may be.
- The guard makes `−1` rigid in cases where the source needs it non-rigid. `K = 𝔽₃`, `S = 1`,
  `p = 2`, `x = −1`: the only sum is `1 + (−1) = 0`, so the guarded condition is vacuous and `−1` is
  "rigid". Then with `H = S = 1`: `O⁻(S, H) = (1 − S) \ H = {0}`, which satisfies the closure
  property, and every `x ∉ H` (only `−1`) is guarded-rigid, yet the only valuation ring of `𝔽₃` is
  `𝔽₃` itself, with unit `−1 ∉ H`, so `Val(S, H) = ∅`. So `README.md` §2.1, Prop. 2.62 (iii) ⇒ (i),
  is false if "rigid" is read as the pinned definition at `p = 2`. (§2.1's `S`-rigid is not pinned
  separately; the pinned `IsPRigid` at `p = 2` is its only Lean form.)
- The hull also changes when `−1 ∉ S`: in the same example the unguarded hull is `⟨−1⟩ = 𝔽₃^×`
  (`−1` is non-rigid), the guarded one is `1` (`−1` is guarded-rigid; `1` is non-rigid since
  `1 + 1 = −1 ∉ S`, but it is already in `S`).
- The pinned theorem `exists_valuationSubring_of_index_nonRigidHull` is unaffected: it assumes
  `−1 ∈ S`, so `−S = S`, the elements on which the definitions differ lie in `S`, and
  `nonRigidHull p S` is the same subgroup either way. The other uses of `p`-rigid in `README.md`
  (§2.2 Checks, §2.5, the classical case of Prop. 3.33) concern `x ∉ S` with `−1 ∈ S` and are also
  unaffected. So the defect is in the definition as a library definition, not in the headline.
- The replacement, read as data at the merged commit of the linked pull request
  (`TauCeti/RingTheory/Valuation/RigidElement/Basic.lean`): `TauCeti.IsPRigid p S x` is
  `∀ s ∈ S, ∀ t ∈ S, ∃ i < p, ∃ u ∈ S, (s : K) + x * t = (x : K) ^ i * u`, and
  `not_isPRigid_of_neg_mem : -x ∈ S → ¬ IsPRigid p S x`. This is the source's definition.

**Taken from the reporter, and verified:** the `𝔽₃` example above. Not relied on: the statement that
the examples were checked in Lean.

**The report's second item** (`README.md` §2.1, Lem. 2.64) is outside this job's anchor but is also
right: the source states the lemma "Given `S ≤ H_S ≤ H`" (GKS line 1230), while the README states it
under `S ≤ H ≤ K^×` only. I checked both counterexamples by hand. `𝔽₇`, `S = H = {±1}`,
`a = b = 2`: `1 − S = {0, 2}`, `O⁻(S, H) = {0, 2}`, `ab = 4 ∉ 1 − S`, and `a² = 4 ∉ S`. `𝔽₁₇`,
`S = H = {±1, ±4}`, `a = b = 2`: `1 − S = {0, 2, 5, 14}`, `ab = 4 ∉ 1 − S`,
`⟨H, a⟩ = {±1, ±2, ±4, ±8}`, `O⁻(S, ⟨H, a⟩) = {0, 5, 14}` and `5 · 5 = 8 ∉ 1 − S`.

## Correction

- `TauCetiRoadmap/GaloisCharacterizationOfPadicallyClosedFields/Suggested.lean`, the definition
  pinned for §2.2: `IsPRigid` should be the literal inclusion of Def. 2.67, without the guard:
  for all `s, t ∈ S` there are `i < p` and `u ∈ S` with `s + x·t = xⁱ·u` in `K`. Consequently an
  element of `−S`, in particular `−1`, is never `p`-rigid. `nonRigidHull` and
  `exists_valuationSubring_of_index_nonRigidHull` keep their statements; under `−1 ∈ S` the hull is
  unchanged. The pin can equally import `TauCeti.IsPRigid` and `TauCeti.nonRigidHull` once the pin
  of Tau Ceti contains them.
- `README.md`, Layer 2, §2.1 (Def. 2.61) and §2.2 (Def. 2.67): the wording is already the literal
  inclusion; add that `S + xS` is taken in `K`, so `0 ∈ S + xS` (that is, `x ∈ −S`) makes `x`
  non-rigid, and `−1` is never rigid (as the proof of Prop. 2.62 uses).
- `README.md`, Layer 2, §2.1, the bullet for Lem. 2.64: restate with the source's hypothesis
  `H_S ≤ H` (equivalently, every `x ∉ H` is rigid): if `S ≤ H_S ≤ H` and `a, b ∈ O⁻(S, H)` have
  `ab ∉ 1 − S`, then `a² ∈ S` and `O⁻(S, ⟨H, a⟩)` satisfies the closure property.
