# FIX-PKG-LogVolumesOfLabelledMatricesAndTheirModels~3: repair report

Review settled: `REV-PKG-LogVolumesOfLabelledMatricesAndTheirModels~2` (four findings F01–F04 and the format note N01). All four findings were verified true and repaired, in `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md` only. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## F01 (P1) — applied

Verified. The pinned `Alphabet` structure in `Suggested.lean` lets `Coord` be empty, and so does EntropyProfilesAndGaussianModels (its Conventions: "Layers 1–5 hold on every coordinate alphabet"). For N = ∅ the empty maps form a splitting, Ω has one point and one partition, so there is exactly one path, and S is trivial. Every finitely supported ξ is 0, so (N) is vacuous.

Changes (old → new):
- §3.4(c): "S is not a group" → "If N is nonempty, S is not a group". New Check *The empty alphabet*: S is the trivial group.
- §3.3 Check: "*Copies are not onto.*" → "*… when N is nonempty.*", with "For a coordinate n".
- §6.4 Check: "It fails (N)" → "When N is nonempty it fails (N): ξ = √(12/log s(n))·1_n, var(ξ) = 12, difference 0 < e^(−5)". New Check *The empty alphabet*: (N) holds vacuously.
- Same pattern repaired in the Layer 6 Examples, the §7.1 Check (family on the empty alphabet) and the Layer 7 Examples.

## F02 (P2) — applied

Verified. Over the zero ring (1) = (0), so `IsLabelIncreasing` holds for any labellings, since its premise `t k i ≠ 0` is never met. RealisationOfMatrixRankFunctionals §1.1 also says that the zero matrix is label-increasing between any two labellings. §4.1 Check *Direction*: added "Over a nonzero ring, for example ℤ:" in front. I also appended the zero-ring case as a negative control: "Over the zero ring (1) = (0), which is label-increasing between any two labellings." I checked the other negative label-increasing claims: the §6.1(b) route already handles the zero ring, and the §6.3 and §8.3 Checks live over rings that carry a convex log volume, which are nonzero by 6.1(b).

## F03 (P2) — applied

Verified. `primeOrder` is `-WithZero.log (𝔭.valuation K z)`, and that is 0 at z = 0, although 0 ∈ 𝔭. In the §5.3 Check *The sign of ord*, "positive on the multiples of 𝔭" now reads "positive on the nonzero elements of 𝔭 (and ord_𝔭(0) = 0)". The rest still holds: 5.3(c) gives ord ≥ 0 on 𝓞_K, including at 0, so the terms of the weighted sum are nonnegative. I searched the other ord claims (5.4 equality clause, 6.3 Checks, 7.2 route): each already excludes 0 or treats a = 0 separately.

## F04 (P2) — applied

Verified at the pinned `Mathlib/NumberTheory/NumberField/House.lean`: `house_nonneg` (l. 51), `house_mul_le` (53), `house_add_le` (59), `house_pow` (62), `house_nat_mul` (71), `house_intCast` (76) and `one_le_house_of_isIntegral` (95), all on an arbitrary element of K except the last, which needs a nonzero integral element. The clause "equality only at z = 0" on 𝓞_K follows from the last one.

Change: the §5.1(a) target is deleted. These facts now stand before "Prove:" as Mathlib inputs (with `house_sum_le_sum_house`, l. 47), and are listed in Scope and ownership and in From Mathlib. Old (b) and (c) are now (a) and (b). The renamed references are fixed in 5.2, 7.1, 7.2 and the Tau Ceti contract. No other package cites §5.1's sub-items.

## Note N01

Not applied, and not disputed. The note asks for section signs only once the four suppliers reach the content repository. EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals are still open pull requests, and the two DimensionModules roadmaps are still board packages. Signed citations of them would come out UNRESOLVED at the section gate.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.4(c) with N nonempty | binary alphabet, τ_a(n) = 2n + a; m = τ_1(0) = 1 | x_(1_1) at t ∈ (0, 1] is π_({1}); two outcomes differing only at 1 have equal 0-th halves (ω(0), ω(2), …), so x_(1_1) ≠ copy_0(y) | copy_0 not onto, so S is no group | hypothesis added |
| 3.4(c), empty N | N = ∅ | #Ω = 1, #Setoid(Ω) = 1, #paths = 1, #S = 1 | S is the trivial group | new Check |
| 6.4 Check, J₀ and (N), N nonempty | s(n) = 2, ξ = √(12/log 2)·1_n | var = (12/log 2)·log 2 = 12; pair(·, 0) = max(1, 0) = 1, pair(·, −5) = max(1, −5) = 1; 1 − 1 = 0 < e^(−5) ≈ 0.0067 | J₀ fails (N) | qualified |
| 6.4 Check, empty N | N = ∅ | only ξ = 0, var = 0 ≠ 12 | (N) vacuous; J₀ has (H): J₀(v, c·p) = c·J₀(v, p), and (U): max(β, 0) ≤ e^β | new Check |
| 7.1 Check, empty N | K = ℚ, A_(ℓ) = ℤ | (O): a ∈ (ℓ^e) ⇔ a = 0 or ord_ℓ(a) ≥ e ⇔ order ≥ e for Δ_ℓ (6.3 Checks); (B) as in the Check; (N) vacuous | a family with local coefficients ℤ | qualified |
| 4.1 Check, direction | ℤ; zero ring | over ℤ, forward needs 0 ≤ 1 (true), reverse needs 1 ≤ 0 (false); over the zero ring the entry is 0, so both directions hold | the Check needs a nonzero ring | qualified, plus negative control |
| 5.3 Check, sign of ord | K = ℚ, 𝔭 = (2): z = 12, z = 2, z = 0 | ord = 2, 1, 0; 0 ∈ (2) with ord 0 | positive exactly on 𝔭 ∖ {0} | wording fixed |
| 5.1(a), formerly (b) | rows (12, −5), (1 + i, 1), (0, 0), (1/2) over ℚ | masses 17, √2 + 1 ≈ 2.414, 0, 1/2 (< 1, outside 𝓞_K) | bound ≥ 1 needs integrality; equality to 0 only at the zero row | Check reworded |
| 5.1(a), product row | a = (2), w with rows (1, 1), c = 2 | mass((aw)_1) = mass((2, 2)) = 4 ≤ house(2)·2 = 4 | equality, as expected | none |
| 5.2(b) via `house_sum_le_sum_house` | a = (1 −1), f constant; a = (1 1) | house(0) = 0 ≤ 2; house(2) = 2 ≤ 2 | holds | citation changed |
| 7.2 route, powers | a = 12, n = 1, 2 | house(12²) = 144 = 12² (`house_pow`); house(12) = 12 ≥ 1 (`one_le_house_of_isIntegral`); log(144 + 1)/2 ≈ 2.4884 ≤ log 12 + (log 2)/2 ≈ 2.8315 | holds | citation changed |

## Checks

- `lake env lean packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean` (from the content checkout): exit 0. The only messages are nine "declaration uses 'sorry'" warnings, at lines 319, 329, 345, 353, 363, 415, 484, 523 and 536. The file was not changed in this round.
- Signatures: no declaration changed, so the worker's elaborated signatures still apply. None of the changed README items (§§3.3, 3.4, 4.1, 5.1, 5.2, 5.3, 6.4, 7.1, 7.2) has a declaration of its own. `Alphabet.Splitting.symmetries`, `IsLabelIncreasing` and `primeOrder` are definitions with unchanged bodies, and they agree with the repaired prose.
- Depcheck output:

```text
depcheck: 55 roadmaps, 191 edges, 0 problem(s)
```

- Sections output:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Gate failures listed in the brief: none.
- Supplier citations in the changed sections were checked again. RealisationOfMatrixRankFunctionals §1.1 (head of its open pull request) defines label-increasing matrices and states the zero-matrix clause. DimensionModulesAndDefinableSubspacesPartII §13.1 is still at line 427 of its board package. No citation was added or changed except the Mathlib ones.
- Ownership: no new construction was added. The house facts move to Mathlib, their owner. Ownership against the open pull requests is unchanged from the reviewed round.

## For the maintainer

- The design package LogVolumesOfLabelledMatricesAndTheirModelsPartII cites §§6.1 and 6.4 of this roadmap, J₀ and Δ_ℓ, in its Checks. J₀ now fails (N) only on a nonempty alphabet. That design's README never uses the failure of (N) or the lower tail bound of J₀, so nothing there has to change.
- No Lean name changed. Inside §5.1 the sub-items are relabelled ((b) → (a), (c) → (b)); no other package cites them.
- No text was flagged as suspicious.
