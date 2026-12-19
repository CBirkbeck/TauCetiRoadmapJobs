# FIX-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~2

This round repairs the review REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsion, which raised 1 finding, 4 small corrections and 2 format notes.
Files changed: `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/design/README.md` and `design/plan.json`. `sources.toml` is unchanged, because no new source is cited.

## F01 (P2) — applied

2.2, first sentence. Old: "… if its total degree is at most g and the absolute values of its coefficients add up to at most 2^g; "size g" always means …". New: "… when two bounds hold together: its total degree is at most g, and Σ abs(c) ≤ 2^g, the sum running over its coefficients c. Size is a bound and not an exact value, …"

Evidence: the old sentence followed LSABC26 src/Definitions/Size/Polynomial.lean, module docstring, lines 7–8 of that file at the cited commit, clause by clause.

Pattern. I scanned the whole README for runs of 8 or more words shared with the 63 cached files of LSABC26 (a mechanical comparison of word runs). Seven further sentences were close copies, and each was rewritten:
- the Summary's parenthesis on size;
- the Summary's headline for 4.1, which follows Lib/Height/Hypersurface.lean, docstring of `cardLE_of_forall_hasBoundedHeightRelation`;
- the second description of size g over S in 2.2 ("a sum of at most 2^g terms, each ±1 times a product …", which follows Lib/Elimination/Ball.lean), now "ε₁·m₁ + … + ε_N·m_N with N ≤ 2^g …";
- the finiteness bullet of 2.2;
- 2.3's "Zariski tangent space … to the zero set of these relations";
- 2.5(i)'s "integral up to a simple pole along …", now "differs from an integral vector by c·o, … c has a pole of order at most one";
- the first Check of 2.6 ("along the axes").

1.1 route (i) now writes the §3.9 formula as #support − #cycles. The runs that remain are 12 words or fewer and are names of notions or formulas ("has a relation of degree κ and height H", "tangent to the relations of size g"). The plan statement of 2.2 and its finiteness API line were reworded to match.

The Checks of 2.2 were recomputed against the new wording (table below).

## C01 (small correction) — applied differently

Scope paragraph. Old: "… belong to its Part II, and the comparison … to its Part III." New: "no other roadmap plans [the proof of 𝒮]: … every count … deduced from them [holds] under 𝒮 as a hypothesis. … the passage from number fields to rigid points … [is] planned for its Part II; the comparison … for a third part. Layer 1 is used only by that continuation." Summary, Downstream consumers and plan `consumers` follow.

Why the change differs from the review:
- **Part II exists.** EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII is a board package. It is triaged `part-ii` with this roadmap as its base: `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/` is on the board's main, with its target and triage report. Its design cites this roadmap by section (§§1.2, 2.1–2.3, 2.5, 2.7, 2.9, 3.1, 6.3). So it is still named.
- **The passage from fields to rigid points is not unowned.** It is that design's subject: minor sets and relative minima, then the count of fields unramified outside m from 6.3.
- **Part III** is only a target request, so it is now "a third part".
- **The proof of 𝒮 is unowned.** `roadmaps grep` finds no match for "Witt.vanishing", "short.tangent" or "log tangent" on main or in any open roadmap pull request. The scope paragraph now says so.

## C02 (small correction) — applied

1.2 route (ii). Old: "Hermite … applied to the intermediate fields of A over ℚ". New: embedded fields lie in A₀ = `algebraicClosure` of ℚ in A, an algebraic, hence separable, closure (`algebraicClosure.isAlgClosure`, `IsSepClosure.of_isAlgClosure_of_perfectField`); K ↦ K injects U(d, m) into the subfields Hermite counts (S: primes dividing m, infinite place). Contract now in the supplier's wording (L ⊆ K^s); Needs, plan follow.

Evidence:
- The supplier states Hermite's theorem for "subfields L ⊆ K^s with K ⊆ L and [L : K] ≤ n" (ArithmeticGaloisDuality README on main, *Hermite: finitely many extensions of bounded degree unramified outside a finite set*, under §R02.3.1).
- Both Mathlib names exist at the pin: `Mathlib/FieldTheory/AlgebraicClosure.lean:182` and `Mathlib/FieldTheory/IsSepClosed.lean:249`, the latter at the root namespace.
- For the maintainer: the pinned Tau Ceti `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le` (`TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.lean:214`) is stated for the intermediate fields of an arbitrary extension Ω of K, so it applies to A directly.

## C03 (small correction) — applied

Old → new:
- 5.1 *Needs:* "§§2.3, 2.5, 2.6, 2.7, 2.9 and 3.1; Tau Ceti `Nat.monotone_tower`" → "§§2.3, 2.4, 2.5, 2.6, 2.7, 2.9 and 3.1; Mathlib `Rat.logHeight₁_eq_log_max`; Tau Ceti `NumberField.absLogHeight₁_ratCast`, `Nat.monotone_tower`". The route's q_a ≤ e^(2h) uses these two height facts.
- 5.2 *Needs:* now includes §2.4.
- The Layer 5 Dependencies follow.

Pattern: the same omission existed elsewhere.
- 6.2's statement uses R(g, C, η, ·) (2.7) and growth scales (2.9), but its *Needs:* listed only §§4.2 and 6.1. It now lists §§2.7, 2.9, 4.2 and 6.1.
- The Layer 6 Dependencies sentence for 6.1 lacked §2.7, which its *Needs:* line already had.
- The plan prerequisites of 5.1, 5.2 and 6.2 follow.

## C04 (small correction) — applied

1.1. Old: "since the index of a permutation is invariant under conjugation (ArithmeticStatisticsPartV §3.9)". New: renumbering conjugates by any element of S_n; §3.9's ind(g) = #support(g) − #cycles(g), for every g ∈ S_n, depends only on the cycle type, preserved by conjugation (`Equiv.Perm.cycleType_conj`). Route (ii) and the contract follow.

Evidence:
- ArithmeticStatisticsPartV §3.9 on main opens "Let `1 ≠ G ≤ S_n` be transitive". It lists "`ind(g) = #` support `(g) − #` cycles `(g)` for `g ∈ S_n`" among the facts the development requires.
- `Equiv.Perm.cycleType_conj` is in `Mathlib/GroupTheory/Perm/Cycle/Type.lean:138`, in `namespace Equiv.Perm`.
- Pattern: 1.1 route (ii), on isomorphic fields, used the same bare "conjugate permutations have equal index". It now uses the cycle type too.

## N01 (format note) — disputed

The note asks whether the letters in the headings ("1.1 (a)") should go. They are kept, for three reasons:
- **The README defines them.** The Conventions bullet *Lettered statements* says what the letters mean and where (b) of Layer 1 went. The reader is not missing a list.
- **The continuation refers to them.** The filed statements of the continuation refer to these units by letter (§2(h)(iii)–(v), §6(c)). The letters in the headings make those references findable.
- **Part II uses the same style.** Its design letters its own sections the same way.

Dropping the letters would rename 17 headings with no change to the mathematics. A format note is applied only where it makes the text clearer, and a repair does not rename sections (rule 4a).

## N02 (format note) — applied

6.1 route. Old: "Let k = σ(s+4) + 1, the number of points compared in 5.2, … Q = 49·(κ+1)^k", with U_i^k and exp(49·(κ+1)^k·L/Q). New: "Let k = σ(s+4) as in 5.2, which compares the k + 1 points y_0, …, y_k; … Q = 49·(κ+1)^(k+1)", with U_i^(k+1), "4.1, in k + 1 variables", exp(49·(κ+1)^(k+1)·L/Q) = e^L. The letter k now means σ(s+4) in 5.2 and in 6.1. The numerics were recomputed (table below).

## Questions for the author (answered; not findings)

The review asked whether the source's convention at m = 0 agrees with 1.2(i), where every K is unramified outside 0. It does:
- LSABC26 src/Lib/NumberField/Order.lean defines `primesDividing m` as `{v | v.p ∣ m}` (line 378 of that file at the cited commit). At m = 0 it therefore contains every prime.
- `NumberField.unramifiedOutside` (Discriminant/FieldCounts.lean) uses `IsUnramifiedOutside ℚ K (primesDividing ℚ m)`.

So the source's U(d, 0) is also the set of all fields of degree at most d. No change.

## Checks

- Dependency check (`gate --candidate …`):
  ```
  candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsion is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
  depcheck: 50 roadmaps, 175 edges, 0 problem(s)
  ```
  No UPWARD or CYCLE line.
- Section check (`gate --sections …`): `sections: 0 finding(s) against dc0e3e44195d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Worker checks, run locally:
  - `depgraph.sign_problems`: 0 problems.
  - `lanes.design.validate_plan`: [].
  - `design_summary`: "6 layers, 19 targets, 48 tests, 1 gap (1 for suppliers)", unchanged.
  - `board.file_problems` on README, plan, sources.toml and the DESIGN report: [].
  - `gates.manifest_text_problems`: [].
- Lean: a design has no `Suggested.lean`, so there was no `#check` comparison or elaboration. Every Mathlib and Tau Ceti name added to the README was checked at the pins with file and line (above).
- Ownership against open pull requests: checked with `roadmaps grep` for the proof of 𝒮 (above). No other ownership changes.

## Changed supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticStatisticsPartV §3.9 | yes, on main | yes: ind(g) = #support(g) − #cycles(g) for every g ∈ S_n | numbering independence now via cycle type (C04) |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | yes, on main | yes, for subfields of a fixed separable closure; applied with K^s = the relative algebraic closure of ℚ in A | step added (C02) |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 size (new wording) | 2X²+2X+2; X−12; X²−2; g = 0; zero polynomial | Σ abs(c) = 6 ≤ 8, > 4; 13 ≤ 16, > 8; 3 ≤ 4; at g = 0 only 0, ±1 (Σ ≤ 1, degree 0); zero: degree 0, Σ = 0 | Checks of 2.2 unchanged and true | none |
| 2.2 signed-sum description | 3a² − b over {a, b}; integer n over ∅; 0 | a·a + a·a + a·a − b: N = 4 ≤ 2², products of ≤ 2 members; n = abs(n) copies of ±1 (empty product), N ≤ 2^g iff abs(n) ≤ 2^g; 0 = empty sum | agrees with "integers n with abs(n) ≤ 2^g" (API) | none |
| 1.1 numbering independence | ℚ(∛2) in S₃; n = 1 | transposition: support 2 − 1 cycle = 1, its conjugates by any h ∈ S₃ are transpositions; 3-cycle: 3 − 1 = 2; S₁: 0 − 0 = 0 | holds; Checks of 1.1 unchanged | none |
| 1.1(ii) route | φ : K → K′ | γ∘(τ∘φ⁻¹) = (γ∘τ)∘φ⁻¹, so τ ↦ τ∘φ⁻¹ intertwines; after numbering, conjugate in S_n | holds | none |
| 1.2(ii) finiteness route | A = ℂ; A = an algebraic closure of ℚ; m = 1; m = 0; d = 0 | A₀ = algebraic numbers in ℂ, char 0 so perfect, separable closure; U(2,2) = 4 fields ⊆ subfields of A₀; m = 1: S = {∞}, only ℚ (U(d,1) = {ℚ}); m = 0: S infinite, Hermite inapplicable, U(2,0) infinite (Check); d = 0: U empty | consistent with 1.2(ii) and its Checks | none |
| 6.1 route numerics (k + 1) | σ = σ₀, s = 0 | k = σ(4) = 2^(2^20), k + 1 ≤ κ = T₂(σ(16)); log₂49 ≈ 5.61 ≤ 6; κ ≥ 16: 6 + κ² = 262 ≤ κ³ = 4096; κ⁴ = 2^(4·2^a) = T₂(a+2); σ(16) + 2 ≤ σ(22) by 2.9(ii); exp(49(κ+1)^(k+1)·L/Q) = e^L | holds; L/Q ≥ Q^(κ−1) ≥ 1, so 4.1 applies (H ≥ 1, k + 1 ≥ 1) | none |
| Summary headline 4.1 (reworded) | k = 0 excluded; κ = 0 | k ≥ 1 stated; κ = 0: no tuple satisfies a nonzero constant, U empty, 0 ≤ exp(49H) | same as 4.1 | none |
| 2.5(i) reworded sentence | x = (3, 9) at 3 | ξ = (1/3, 2/3) = c·o with c = 1/3 (ord₃ = −1): in the unit ball; ξ = (1/3, 0): −2c ∈ ℤ₃ forces c ∈ ℤ₃, then ξ₁ − c ∉ ℤ₃: not in the unit ball | agrees with the Check (norms 1 and 3) | none |
| Scope: no roadmap plans 𝒮 | `roadmaps grep` "Witt.vanishing", "short.tangent", "log tangent" | no match on main or in any open roadmap pull request; Part II's design assumes 𝒮 (its §§11.1–11.3) | true | none |

## For the maintainer

- No section number, heading or backticked name of this roadmap changed. Part II's citations (§§1.1, 1.2, 2.1–2.3, 2.5, 2.7–2.9, 3.1, 6.3) remain valid.
- The scope now says that no roadmap plans the proof of 𝒮, so every count in the continuation is conditional on 𝒮. The review raises the same point for the humans.
- The review's scope warning (LSABC26 is an unrefereed rewriting of the release that maintainers' decision 1 names) and its licence and personal-mathematics questions are for the human reviewers. Nothing was changed because of them.
