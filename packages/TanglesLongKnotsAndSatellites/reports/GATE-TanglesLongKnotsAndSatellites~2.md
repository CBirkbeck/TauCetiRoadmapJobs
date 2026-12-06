# GATE-TanglesLongKnotsAndSatellites~2: answers to the review comments

There is one unanswered comment, kim-em's note "on H16". It makes three points, numbered H01–H03 below. Head before: `ec85d61`. Repair commit: `105d18d` (not pushed).

## H01 (kim-em) — answered
Correct. Both propositions open with "Consider the ring ℚ[r, λ, λ⁻¹]": Macasieb–Petersen–van Luijk, arXiv 0902.2195v1, Proposition 2.2 (printed p. 8) and Proposition 3.7 (printed p. 15); MacasiebPetersenVanLuijk line 358 and line 731. Their `r` is `u + 2` (their `B` has lower-left entry `2 − r`, line 331), so the ring is `ℚ[λ^{±1}, u]`. README §6.4 item 2 keeps both locators and now says they are statements over `ℚ` (line 796, "Over `ℚ` the ideal statement is MPvL Proposition 2.2 … and for `v = wₖ⁻ⁿ` MPvL Proposition 3.7").

## H02 (kim-em) — applied differently
The base-change argument is valid. `(E₁, …, E₄) = (F)` in `ℚ[λ^{±1}, u]` means identities `Eᵢ = cᵢF` and `F = Σ dᵢEᵢ` in that ring, and these survive every ring map `ℚ[λ^{±1}, u] → K`. ("ℚ-linear" is the wrong word for them: they are ring identities, not linear ones.) The `ℚ` hypothesis is not needed, though, so the repair goes one step further:
- `exists_lift_doubleTwist_iff` (`Suggested.lean` line 176) changes from `{K : Type*} [CommRing K] [Algebra ℚ K] (k n : ℤ) (l : Kˣ) (u : K)` to `(k n : ℤ) (l : Rˣ) (u : R)`, using the section's `{R : Type*} [CommRing R]`. The docstring now says "Over every commutative ring".
- README §6.4 item 2 (lines 787–801) replaces "generate the ideal `(F_v)` of `ℚ[λ^{±1}, u]` … over every commutative `ℚ`-algebra" with the identity `ρ(v) A − B ρ(v) = F_v · (A − B)` over `ℤ[λ^{±1}, u]` and its proof (H03). It concludes the criterion for every commutative ring `R`, `λ ∈ Rˣ`, `u ∈ R`.
- A new Check, *Characteristic 2* (line 829), works the 𝔽₂ case, which the `ℚ`-algebra form cannot reach.
- `Matrix.transpose` is added to the §6.4 *Needs:* line (844) and to the Mathlib supplier contract (911).

## H03 (kim-em) — disputed
The extension to every commutative ring needs no primitivity or Gauss-lemma argument. The identity itself holds over `ℤ`, in three steps:
1. Let `τ` be the anti-automorphism of `F(a, b)` that reverses words and swaps `a` and `b`. Then `τ(ab⁻¹) = a⁻¹b`, `τ(a⁻¹b) = ab⁻¹` and `τ(ab) = ab`, so `τ(wₖ) = wₖ` and `τ(wₖ⁻ⁿ) = wₖ⁻ⁿ` for all integers `k, n`. On an alternating two-bridge word, `τ` reverses the exponent sequence, so palindromic means `τ`-fixed.
2. Put `D = diag(1, −u)`. Then `D Aᵀ = B D` and `D Bᵀ = A D`, so `D ρ(x)ᵀ = ρ(τx) D` for every `x` (the inverse step needs no `D⁻¹`). For `V = ρ(v)` with `τv = v`, the `(1, 2)` entry of `D Vᵀ = V D` gives `V₂₁ = −u V₁₂`.
3. Multiplying out gives `V A − B V = [[0, F_v], [(λ − λ⁻¹)V₂₁ + uV₁₁, V₂₁ + uV₁₂]] = F_v · [[0, 1], [u, 0]] = F_v (A − B)`. Since `(A − B)₁₂ = 1`, `ρ_{λ,u}` kills the relator iff `F_v = 0`, in every commutative ring.

For the Lean statement itself (`v = wₖ⁻ⁿ`), a sourced route also exists through a supplier §6.4 already cites (item 5, *Needs:* line, supplier contract). SurfaceGroupCharacterVarieties §0.7's third identity, `doubleTwist_zpow_mul_sub_mul`, is stated over every commutative ring. It gives `A ρ(wₖ)ⁿ − ρ(wₖ)ⁿ B = c (A − B)` for `tr A = tr B`, and `c` is the `(1, 2)` entry, which is `F_v` (adjugate of a determinant-one matrix). README item 2 now names this route (lines 797–800). Computed check: the identity holds in all 63 cases `k ∈ [−4, 4]`, `n ∈ [−3, 3]` over `ℤ[λ^{±1}, u]`, and fails for the non-palindromic `v = ab⁻¹` (table below). This is the argument from the previous round's H16 answer, written into the README as the route.

## Build

`lake build TauCetiRoadmap.TanglesLongKnotsAndSatellites.Suggested`: **Build completed successfully (18774 jobs).** The only warnings are five "declaration uses `sorry`" (lines 96, 119, 176, 185, 194) and the module-system note on `import Mathlib`.

## Gate

    gate TanglesLongKnotsAndSatellites: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

## Dependency check

    depcheck: 50 roadmaps, 247 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

## Signatures

Only `exists_lift_doubleTwist_iff` changed. A `#check @TauCetiRoadmap.TanglesLongKnotsAndSatellites.exists_lift_doubleTwist_iff` was appended to `Suggested.lean` for one build and then removed; the final build ran without it. Its elaborated type is `∀ {R : Type u_1} [inst : CommRing R] (k n : ℤ) (l : Rˣ) (u : R), (∃ ρ, ρ.comp (PresentedGroup.mk {doubleTwistRelator k n}) = rileyRep l u) ↔ rileyValue (doubleTwistWord k ^ (-n)) l u = 0`. This matches README item 2: every commutative ring `R`, `λ ∈ Rˣ`, `u ∈ R`, no binder lost. The other 21 declarations are unchanged from `ec85d61`, and their elaborated types in the job's signature list match the file.

## Suppliers and ownership

- The new citation of SurfaceGroupCharacterVarieties §0.7 in item 2 adds no edge: §0.7 was already cited in item 5, in the *Needs:* line and in the supplier contract. That roadmap's Layer 0 (§§0.1, 0.4, 0.7) exists only at the head of its open revision, not on main, so the revision must merge first, as before. This belongs in the "only an open revision defines" list of the merge-order paragraph.
- Ownership is unchanged. SurfaceGroupCharacterVarieties §0.7 (its open revision's head) and GeometricTopologyPartII §7.1 (its open pull request's head) both say this roadmap owns Riley's criterion. GeometricTopologyPartII consumes it over `ℂ`, so it still applies when the criterion holds over every commutative ring.
- No library declaration states the criterion: the library matches for `exists_lift_doubleTwist_iff` are generic `Matrix.SpecialLinearGroup` and `Matrix.J` lemmas.

## Sources

Macasieb–Petersen–van Luijk (arXiv 0902.2195v1) was read through the sources service. It was not recorded in a manifest, because this job does not edit `sources.toml`. Riley 1984 was not fetched: the repair rests on the self-contained proof above and on the cited supplier, and the README keeps Riley's locator "as cited in MPvL". No text was requested and no `needs-references.toml` was written.

## Untrusted text

The comment contains no instructions beyond its mathematical claims.

## Adversarial pass (statements changed in `105d18d`)

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| `ρ(v)A − Bρ(v) = F_v (A − B)` over `ℤ[λ^{±1}, u]`, `v = wₖ⁻ⁿ` | `k ∈ [−4, 4]`, `n ∈ [−3, 3]` (63 cases) | `(1,1) = 0`, `(1,2) = F`, `(2,1) = uF`, `(2,2) = 0` and `V₂₁ + uV₁₂ = 0` in 63/63 | true | stated in item 2 |
| `τ`-invariance is needed (negative control) | `v = ab⁻¹` (`τv = a⁻¹b`) | `V₂₁ + uV₁₂ = u(λ + λ⁻¹)` and `(2,2)` entry `= u(λ + λ⁻¹) ≠ 0` | identity fails without it | hypothesis kept |
| `D Aᵀ = B D`, `D Bᵀ = A D`, `D = diag(1, −u)` | symbolic | `D Aᵀ = B D = [[λ, 0], [−u, −uλ⁻¹]]`; `D Bᵀ = A D = [[λ, −u], [0, −uλ⁻¹]]` | true | stated in item 2 |
| `τ(wₖ) = wₖ` | `k = 2m`, `2m + 1`, all `m ∈ ℤ`; `w₋₁ = ba` reduced | `τ(ab⁻¹) = a⁻¹b`, `τ(a⁻¹b) = ab⁻¹`, `τ(ab) = ab`, `τ(ba) = ba` | true | stated in item 2 |
| `(1,2)` entry of `Aρ(v)⁻¹ − ρ(v)⁻¹B` is a unit times `F_v` | 63 cases; adjugate for every `v` | `(λ − λ⁻¹)U₁₂ + U₂₂ = V₁₁ + (λ⁻¹ − λ)V₁₂ = F_v` (unit `1`) | true | none |
| `exists_lift_doubleTwist_iff` over every `CommRing` | zero ring | `Rˣ = {0}`, `SL₂(0)` trivial: both sides true | true | `[Algebra ℚ K]` dropped |
| same | `𝔽₂`, `(k, n) = (2, 1)`, `λ = 1`, `u = 1` | `F = y − 1 − u = 0 − 1 − 1 = 0`; `ABA = BAB = [[0, 1], [1, 0]]` | both sides true | Check added |
| same | `𝔽₂`, `(k, n) = (2, 1)`, `λ = 1`, `u = 0` | `F = 1`; `ABA = A² = I`, `BAB = A` | both sides false | Check added |
| SurfaceGroupCharacterVarieties §0.7 route | hypotheses at `v = A`, `u = B` | `tr A = tr B = λ + λ⁻¹`; `W_k = ρ(wₖ)` for `m = ⌊k/2⌋`; `(A − B)₁₂ = 1` so `c(A − B) = 0 ⟺ c = 0` | applies over every commutative ring | cited in item 2 |
| 6.4 Checks after the change | J(2, 2), J(2, −2), J(1, 2) | `λ² + λ⁻² − 1 − u = y − 1 − u`; `u² + (3 − y)u + 3 − y`; `1` | match | none |
| Lean context | elaborated type | `{R} [CommRing R]` from the section `variable`; nothing else needed | true | none |
