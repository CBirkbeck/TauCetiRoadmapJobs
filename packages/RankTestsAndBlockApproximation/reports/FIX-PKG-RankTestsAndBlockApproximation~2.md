# Repair report: FIX-PKG-RankTestsAndBlockApproximation~2

Review settled: `REV-PKG-RankTestsAndBlockApproximation` (findings F01–F04, small correction C01, no format notes). Only `packages/RankTestsAndBlockApproximation/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. No finding touches a Lean statement.

## F01 (P1) — applied

The finding is right. With E_c(α)(u, v) = (U_α u + c_α v, V_α v) and φ(u, v) = (x·u, v), φ∘E_c(α) = E_(x·c)(α)∘φ, so φ : E_c → E_(x·c). The review's instance checks out: φ(E_2(0,1)) = (4,0) ≠ (1,0) = E_1(φ(0,1)).
Old: "(a) E_(x·c) ≅ E_c …, through (u, v) ↦ (x·u, v)". New: "(a) … φ(u, v) = (x·u, v) is an isomorphism E_c → E_(x·c), so E_(x·c) ≅ E_c". The route now says "so φ is a map of representations from E_c to E_(x·c)". New Check *Direction of φ* gives the computed witness and the inverse-direction map (x⁻¹·u, v).

Other places: Scope and ownership ("the scaling isomorphism E_(x·c) ≅ E_c") states only the symmetric isomorphism, which is correct, so it is unchanged. Route (c) uses (a) only through the isomorphism class, so it is unchanged. `Suggested.lean` does not state 3.1.

## F02 (P2) — applied

The finding is right. For n = 0, [n²] is empty, so every input w has Σ_m w(m) = 0, and word_G(w) is the empty Kronecker product, the 1 × 1 identity on M^∅. This agrees with the Lean `word` (`Matrix.kroneckerPi` over `Fin 0`). Neither `word` nor `Works` assumes n ≥ 1.
Old: "…It has row sum zero only for z = 0." New: "For the input w : [n²] → ℤ constant equal to z, … Σ_m w(m) = n²·z. For n ≥ 1 this sum is zero exactly when z = 0. For n = 0 every input has sum zero, and its word is … the 1 × 1 identity on M^∅."

## F03 (P2) — applied

The finding is right. When ι is empty, C^ι = 0 and the output is 0, and the score is 0/0, which the convention of 8.1 (and the Lean `DetectorTest.score`, real division) sets to 0. Base change keeps this.
Old: "The full test of 8.1 has score (dim C)^(q+1) over k and …". New: "For ι nonempty, the full test … ; For ι empty both scores are 0, by the convention of 8.1." I checked for the same pattern: the 8.6 Check *Vacuum at the full test* is under 8.6's standing hypothesis that I is nonempty, and the 8.2 Check *Gap and scores* gives a range that contains 0. Neither needed a change.

## F04 (P2) — applied

The finding is right. At ε = −1/4 the product moves by 1/16 − 1/4 = −3/16, which is not at most 4ε = −1.
Old: "…bounds it for ε ≤ 1/2." New: "…for 0 ≤ ε ≤ 1/2: at ε = 0, 1/4 and 1/2 the bound reads 0 ≤ 0, 5/16 ≤ 1 and 3/4 ≤ 2. For ε < 0 it fails: …". Same pattern in route 8.6(b): the general step "each moved by at most ε·r₀" now says "for some ε ≥ 0 (here ε = n^(−20))".

## Small correction C01 — applied

In 7.3, step 0 of the route now disposes of an empty R before step 1 uses 2.3(a), which assumes M is nonempty. With R empty the empty array satisfies (zero), and with d = 1 it satisfies (gap), so 1 − n^(−10) ≤ α. Bernoulli then gives α^(n²) ≥ 1 − n^(−8), so n⁴·2^n·α^(n²) ≥ 2⁴·2²·(1 − 2^(−8)) = 255/4 > τ, which contradicts largeness. Hence R is nonempty, and then M is nonempty. The theorem itself (and `not_isTester`, which has no nonemptiness hypothesis on R) is unchanged, as the review asked.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.1(a), φ : E_c → E_(x·c) | One loop, U = V = k, zero operators, c = 1, x = 2, input (0,1) | φ(E_1(0,1)) = φ(1,0) = (2,0); E_2(φ(0,1)) = E_2(0,1) = (2,0). Reverse: φ(E_2(0,1)) = (4,0), E_1(φ(0,1)) = (1,0) | The new direction intertwines and the old one does not | Restated (a); Check added |
| 3.1(a), degenerate | x = 1; c = 0 with U_α = 2, V_α = 3 on k, x = 5 | x = 1: φ = id, E_c → E_c. c = 0: φ∘E_0(u,v) = (10u, 3v) = E_0∘φ(u,v) | Holds | none |
| 3.1(a), inverse map | Same instance, ψ(u,v) = (u/2, v) : E_2 → E_1 | ψ(E_2(0,1)) = ψ(2,0) = (1,0); E_1(ψ(0,1)) = (1,0) | Holds; this is the map named in the Check | none |
| 3.1 Check J_2 (recomputed) | E_1 in the basis b₁ = (0,1), b₂ = (1,0) | E_1 b₁ = (1,0) = b₂, E_1 b₂ = 0, matching J_2 e₁ = e₂, J_2 e₂ = 0 (1.2) | Still true | none |
| 7.3 step 0, R empty | n = 2; n = 4 (smallest n with n⁵ ≥ 1000); α ≥ 1 − n^(−10) | n = 2: n⁴·2^n·(1 − n^(−8)) = 64·255/256 = 63.75 > 2^(−2000). n = 4: 256·16·(1 − 4^(−8)) ≈ 4096 > τ | The contradiction holds for every n ≥ 2 | Step 0 rewritten |
| 7.3 step 0, (gap) for empty R | d = 1, n ≥ 1 | 0 < 1 < 2^n = 2 (n = 1); the condition on the rows is vacuous | The empty array is admissible in (gap), in the README and in the Lean `IsTester` | none |
| 7.3 step 0, Bernoulli | y = n^(−10), N = n², n = 2 | (1 − 2^(−10))^4 ≈ 0.99610 ≥ 1 − 2^(−8) ≈ 0.99609 | Holds (`one_add_mul_le_pow`, a = −y ≥ −2) | none |
| 8.2 Check, constant words | n = 0, z = 1; n = 1, z = 3; n = 2, z = 1; n = 2, z = 0 | n = 0: sum 0, word = [1] on M^∅. n = 1: sum 3 ≠ 0, word = G(3). n = 2: sum 4 ≠ 0. z = 0: sum 0 | Matches the new Check | Rewritten |
| 8.3 Check, scores kept | C = k, q = 0, #ι = 1; ι empty; C = k × k, q = 1, #ι = 3 | 1 = 1; 0/0 = 0 on both sides; (2·3)²/3² = 4 over k and 4 over K | Matches the qualified Check | Qualified |
| 8.6(b) route, product step with ε ≥ 0 | q + 1 = 2, r₀ = 1, a = (1,1), b = (1/2,1/2), ε = 1/2; one-sided case a = (1, 0), b = (1/2, 1/2) | 1 − 1/4 = 3/4 ≤ (1/2)·4 = 2; 0 − 1/4 = −1/4 ≤ 2 | Signed upper bound holds by telescoping: Σ_i r₀^q·max(0, a_i − b_i) ≤ (q+1)ε r₀^(q+1) ≤ ε(2r₀)^(q+1) | ε ≥ 0 stated |
| 8.6 Check, products move little | ε = −1/4, 0, 1/4, 1/2 | −3/16 vs −1 (fails); 0 ≤ 0; 5/16 ≤ 1; 3/4 ≤ 2 | True exactly on the stated range | Range 0 ≤ ε ≤ 1/2 |

## Checks

- **Elaboration.** `lake env lean packages/RankTestsAndBlockApproximation/Suggested.lean`, run from the content checkout, exited 0 with exactly ten warnings `declaration uses 'sorry'` (lines 222, 230, 365, 370, 376, 390, 434, 605, 619, 630) and no errors. The Tau Ceti imports already had object files, so no build was needed.
- **Signature check.** I appended `#check @name` for all 60 declarations to a scratch copy of the file and elaborated it once (exit 0). The file is unchanged, so the elaborated types are those of the worker's list of elaborated signatures. I compared the ones the findings touch: `DetectorTest.score` (real division, so 0 for empty ι, as F03 says), `word` (allows n = 0, as F02 says), and `not_isTester` and `IsTester` (no nonemptiness of R, as C01 keeps). Nothing changed.
- **Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 59 roadmaps, 207 edges, 0 problem(s)
```

- **Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## Citations and ownership

The changed sections (3.1, 7.3, 8.2, 8.3, 8.6) add no supplier citation and no `*Needs:*` item. The only cross-roadmap mention among them is in prose in 3.1, and it is unchanged:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | QuiverRepresentations §1.1 | yes, on main (TauCetiRoadmap/RepresentationTheory/QuiverRepresentations, "1.1 Vertex spaces and elementary representations") | yes | Prose context only; the extension inputs are the pinned Tau Ceti declarations on the Needs line |

New library citation: Mathlib `one_add_mul_le_pow` (Mathlib/Algebra/Order/Ring/Pow.lean, `1 + n * a ≤ (1 + a) ^ n` for `-2 ≤ a`), already on the 7.3 Needs line. The repair introduces no carrier or construction, so ownership is as the review found it. The citation leads `Tuple.ofMatrices`, `Tuple.withOps` and `Vault.Corrects` are declarations of this roadmap's `Suggested.lean`, and all three elaborate.

## For the maintainer

- No names changed, no section was renumbered, and no other roadmap is affected.
- The review's question for the human reviewers is about attribution: the `Slot` and `Vault` declarations are adapted from OAI26lib, which is Apache-2.0. It needs a human decision, and this round changes nothing for it.
- No suspicious instructions were found in the review text.
