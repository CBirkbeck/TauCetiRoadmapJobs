# Review of TightBindingAlphaModel (pull request #4632 at 3639fa8)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. Layer 1.1 states again, shifted by 1, three results that the supplier `TightBindingAlphaModelDimensionlessConstants` already states in its §3.1 and §3.2, and the quantity `2 / n` of Layer 2.1 is called the geodesic curvature of a sphere, which it is not (it is the normal curvature; great circles have geodesic curvature 0). There are eight small corrections and one format note, none blocking. The roadmap declares its own framework and results to be new, with no published source and no named consumer: whether that is in the project's scope is left to the human reviewers.

## R01 (P2) — Layer 1.1 restates, after subtracting 1, three results that the supplier TightBindingAlphaModelDimensionlessConstants already states

Two roadmaps would each carry the same three facts as targets, and an implementer of this one would prove again what the supplier owns. `CM d` is defined as `CoherenceConstantSq d - 1`, so `CM 2 = 0`, `CM 3 = 0` and `0 < CM 4` (README 1.1; `CM_two`, `CM_three`, `CM_four_pos` in `Suggested.lean`) are `CoherenceConstantSq 2 = 1`, `CoherenceConstantSq 3 = 1` and `1 < CoherenceConstantSq 4`. The supplier, at the head of its open pull request, states exactly these: its §3.1 has `CoherenceConstantSq_two`, `CoherenceConstantSq_three` and the closed form `CoherenceConstantSq_four_eq` (`(99 - 42√5)/5 ≈ 1.01699`), and its §3.2 states `1 < C²` at `d = 4` (`geometricGap_four_pos`) and for every `d ≥ 4`. I recomputed the values: `d = 2` gives `8/3 · 3/8 = 1`, `d = 3` gives `2 · 1/2 = 1`, `d = 4` gives `≈ 1.0170`.

The smallest change: in 1.1, keep the definition of `CM` and replace the three targets by one sentence citing `TightBindingAlphaModelDimensionlessConstants` §3.1 and §3.2 for the three values, and remove `CM_two`, `CM_three` and `CM_four_pos` from `Suggested.lean` (1.2 then lists that citation as what it needs). If a statement about `CM` is wanted here, state one the supplier does not have.

## R02 (P2) — `2 / n` is not the geodesic curvature of a sphere of diameter `n`

The Conventions line and the docstring of `sphereGeodesicCurvature` ("Geodesic curvature `2 / n` of a 2-sphere of diameter `n`") assert something false. Geodesic curvature belongs to a curve on a surface, not to the surface, and the geodesics of a round sphere (great circles) have geodesic curvature 0; a circle of latitude at polar angle `φ` on the sphere of radius `r` has `cot φ / r`. The value `2 / n = 1 / r` (with `r = n / 2`) is the normal curvature of every curve on the sphere, equivalently each principal curvature, or the curvature of a great circle as a curve in space. The other two quantities are right for diameter `n`: Gaussian curvature `1/r² = 4/n²`, and the chord of an arc of length `a` is `2r sin(a/(2r)) = n sin(a/n)`.

The smallest change: call the quantity the principal (normal) curvature in the Summary, the Conventions, the heading and text of 2.1 and the docstrings, and rename `sphereGeodesicCurvature` and `tendsto_sphereGeodesicCurvature` to match. The limit statement itself is true.

## C01 — The Summary says the bit count "opens strictly at `d ≥ 4`", but the layers prove `0 < CM d` only at `d = 4`, and `CM d` is also positive at `d = 0`

A reader takes from the Summary that `0 < CM d` exactly when `d ≥ 4`. Layer 1.1 states `0 < CM 4` only; the statement for all `d ≥ 4` is the supplier's §3.2 (monotonicity), not a target here. Below the threshold the picture is not uniform either: `CM 0 = 1` (at `d = 0`, `θ = π`, so `CoherenceConstantSq 0 = (−2)·(−1) = 2`; I confirmed `CM 0 = 1` by elaboration) and `CM 1 = −1`. So `bitsAvailable G hbar c 0 A = ⌊A / bitArea⌋₊`, not 0. Either say "opens at `d = 4`" and cite the supplier for `d ≥ 4`, or restrict `d` (for example `2 ≤ d`) in the definition's description, and add `d = 0` as a Check.

## C02 — Five of the eleven statements in `Suggested.lean` close in one step and ask an implementer for nothing

On a copy of the file: `tendsto_sphereGeodesicCurvature` is `exact tendsto_const_div_atTop_nhds_zero_nat 2` (Mathlib, `Mathlib/Analysis/SpecificLimits/Basic.lean`); `softCoupling_bounds` is `positivity` plus `div_le_one`; `cosmologicalConstantBits_pos` is `positivity` after unfolding; `horizonArea_cosmologicalConstantBits` is `field_simp` and `norm_num` after unfolding; `darkRingTransfer_posSemidef` is C04 below. If they are kept as sanity checks on the definitions, mark them as such in their docstrings, or move them to the README as Checks; the file would then state what the roadmap is for (see C07).

## C03 — The hypotheses `1 ≤ N` and `ℓ ≠ 0` of the horizon-area identity in 2.2 are not needed

`12 π / cosmologicalConstantBits N ℓ = N · (4 ℓ² log 2)` holds for every `N : ℕ` and `ℓ : ℝ`: for `N = 0` or `ℓ = 0` the constant is `3π / 0 = 0` in Lean, and both sides are 0. I proved the statement without the two hypotheses by elaboration. As mathematics the hypotheses are the right ones (the constant is undefined otherwise), so this needs only a sentence: say that they are kept for the mathematical reading, or drop them from the Lean statement.

## C04 — Layer 3.2 is titled positive semidefiniteness but states a bare quadratic-form inequality, and the result is one Mathlib lemma

Mathlib has `Matrix.PosSemidef`, and `Matrix.posSemidef_vecMulVec_self_star` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`) says `vecMulVec a (star a)` is positive semidefinite. Since `darkRingTransfer N κ v = softCoupling κ • vecMulVec v v`, the statement `(darkRingTransfer N κ v).PosSemidef` follows from that lemma and `PosSemidef.smul`; I checked this by elaboration. State 3.2 as `(darkRingTransfer N κ v).PosSemidef` and cite the Mathlib lemma as its input. The value behind it: `x ⬝ᵥ T x = softCoupling κ · (v ⬝ᵥ x)² ≥ 0`.

## C05 — The docstring of `softCoupling_bounds` promises more than the statement

It says the factor "equals `1` at `κ = 0`"; the statement is only `0 < softCoupling κ ∧ softCoupling κ ≤ 1`. Remove the clause or move it to the README as a Check.

## C06 — The squared Planck length has two names

The Conventions and `Suggested.lean` call it `planckLenSq`; "Scope and ownership" cites the supplier's `planckLengthSq`, which is the name at the head of `HorizonThermodynamicsAndUnruh` (its Conventions and Layer 3). Use the supplier's name in both places, so that the redeclared definition can be matched to its owner. The same paragraph would say plainly that `Nreal`, `theta`, `CoherenceConstantSq`, `planckLengthSq` and `bitArea` are the suppliers' definitions, repeated in `Suggested.lean` only so the statements elaborate.

## C07 — The README names no statement the roadmap exists for

There is no downstream consumer and no sentence saying which result the three layers serve; the layers (a threshold, three limits, a rank-one matrix) share no object and none uses another, apart from 1.2 using 1.1. Add one or two sentences saying what later statement needs `bitsAvailable`, the three limits and `darkRingTransfer` together, and which roadmap or published result would consume it.

## C08 — The two published references carry no locator

Layer 2.2 rests on the bit area `4 ℓ² log 2` and the de Sitter horizon area `12 π / Λ`; the References give only the page ranges of the whole articles. Give the section or equation at the claim. (Both values are right: `S = A / (4ℓ²)` with one bit `= log 2` gives `4 ℓ² log 2`; horizon radius `√(3/Λ)` gives `4π · 3/Λ`.) I could not open either article, so I do not say which locator is correct.

## N01 — Supplier citations give no section, and no target lists what it needs

"`HorizonThermodynamicsAndUnruh` (`bitArea`)" would be "`HorizonThermodynamicsAndUnruh`, Conventions and Layer 3"; "`TightBindingAlphaModelDimensionlessConstants` (`CoherenceConstantSq`)" would be its Conventions and §3.1. A `*Needs:*` line per target (1.2 needs 1.1; 3.2 needs 3.1) would make the dependencies explicit.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `CM 2 = 0` | d=2: N=3, θ=π/3 | prefactor 8/3; bracket 11/6·3/4−1 = 3/8; C²=1; CM=0 | true | R01 (supplier §3.1) |
| 1.1 `CM 3 = 0` | d=3: N=4, θ=π/4 | prefactor 2; bracket 3·1/2−1 = 1/2; C²=1 | true | R01 |
| 1.1 `0 < CM 4` | d=4: N=5, θ=π/5 | 6/(5·0.6545)=1.8335; 4.5·0.3455−1=0.5547; C²≈1.0170 | true | R01 (supplier §3.2) |
| `CM` as a gate | d=0, 1, 5, d→∞ | CM 0 = 1 (elaborated); CM 1 = −1; C²(5)≈1.037; limit π²/3−2≈1.29 | gate open at d=0 | C01 |
| 1.2 availability iff | A<0; A=a₀; G<0 with a₀=−1, A=−2 | floor 0 vs false; floor 1 vs true; floor 2 ≥ 1 but −1 ≤ −2 false | true; positivity needed | none |
| 2.1 principal curvature limit | n=0 junk; n→∞ | 2/0=0; 2/n→0, one Mathlib lemma | true; misnamed | R02, C02 |
| 2.1 Gaussian curvature limit | r=n/2 | 1/r²=4/n² →0 | true | none |
| 2.1 chord step | a=0; r=n/2 | 0→0; chord 2r sin(a/2r)=n sin(a/n)→a | true | none |
| 2.2 positivity | N=0; ℓ=0; N=1, ℓ=1 | 0 (not positive); 0; 3π/log 2 > 0 | true; both hypotheses needed | C02 |
| 2.2 horizon area | N=0; ℓ=0; generic | 0=0; 0=0; 12π·ℓ²N log2/(3π)=4ℓ²N log 2 | true without hypotheses | C03 |
| 3.1 soft-coupling bounds | κ=0; κ=−1; κ=−2 | 1; 1/0=0 (fails 0<); −1 | true; 0 ≤ κ sufficient | C02, C05 |
| 3.2 transfer matrix | N=0; κ=−2 | trivial; quadratic form −(v·x)² < 0 | true; `PosSemidef` proved from Mathlib | C04 |

- Source locators checked against the text: 0 (every target's source is "new framework definition"; the two articles could not be read).
- Library declarations opened at the pin: 2 (`tendsto_const_div_atTop_nhds_zero_nat`, `Mathlib/Analysis/SpecificLimits/Basic.lean`:51; `Matrix.posSemidef_vecMulVec_self_star`, `Mathlib/LinearAlgebra/Matrix/PosDef.lean`:453).
- Cross-roadmap citations resolved: 4 at the suppliers' open heads (`CoherenceConstantSq`, `bitArea`, `planckLengthSq`, `bitAreaOfLength`); definitions agree term by term with the copies here.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 227 edges, 0 problem(s)`; both suppliers are open pull requests that add new roadmaps, named in the description.
- Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else. `#check`-level comparison: no section variables in the file, every binder explicit; signatures equal the README statements.
- One-tactic probe on a copy of the file: 5 of 11 close in one step (C02, C04); `CM_two`, `CM_three`, `CM_four_pos`, the availability iff, the Gaussian limit and the chord limit did not close with a single `norm_num`/`simp`.
- Downstream use: the README names no statement (C07); taking the Summary's three items: (1) `bitsAvailable` threshold, 3 clauses: `CoherenceConstantSq` → supplier Conventions; `bitArea` → supplier Conventions; `0 < CM 4` → supplier §3.2 (R01). (2) horizon area, 2 clauses: `cosmologicalConstantBits` → Conventions here; bit area → supplier `bitAreaOfLength`. (3) transfer matrix, 2 clauses: `softCoupling` → 3.1; positive semidefiniteness → Mathlib (C04).
- Overlap check: read HorizonThermodynamicsAndUnruh, TightBindingAlphaModelDimensionlessConstants (no roadmap on main is close); shared objects `Nreal`, `theta`, `CoherenceConstantSq` and its values at d = 2, 3, 4 (owner: TightBindingAlphaModelDimensionlessConstants, R01), `planckLengthSq`, `bitArea` (owner: HorizonThermodynamicsAndUnruh).

Source independence: 0 passages compared with 0 sources (the README has no source locators; neither cited article could be read); largest share: none; contents not compared.

Research link: none found. The README states that the framework, its definitions and its results are introduced by this roadmap; the two articles cited (Bekenstein 1973; Gibbons and Hawking 1977) are background for the constants `4 ℓ² log 2` and `12 π / Λ` only (README, scope note and References).

## Not verifiable

- Bekenstein, Phys. Rev. D 7 (1973) 2333–2346: no legal copy found (the DOI resolves to the publisher's paywalled page only); the bit-area convention was checked by computation, not against the text.
- Gibbons and Hawking, Phys. Rev. D 15 (1977) 2738–2751: the same; `12 π / Λ` was checked by computation.
- The description's sentence that all 11 theorems were proved locally before the proofs were replaced: no proof is in the pull request.

## Source issues

- none

## For the human reviewers

- **Scope.** The README (scope note, line 5) says the framework and its results are "new definitions and results introduced by this roadmap"; no target cites a published source, and I found no refereed statement or later theory using them.
- **Scope.** Each target is a closed-form evaluation or a one-line inequality on real numbers (five close in one tactic); the two suppliers are open pull requests by the same author and exist to serve this roadmap.
- **Not tested.** Neither cited article could be read, and the README has no source locators, so wording and arrangement were compared with no source.
