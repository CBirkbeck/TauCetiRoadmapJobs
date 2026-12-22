# FIX-RT-DiscreteAndEuclideanGeometryDictionary~2: repair of red-team round 2

Both reviews of round 2 (pass a and pass b) accept the roadmap and raise no finding (no R or F
item). Pass a lists two small corrections. Pass b lists two small corrections and two format notes.
Each was checked against its source and applied: one by a different wording (pass b C01, below) and
one by the option the reviewer offered first (pass a C02). Neither "For the human reviewers"
section lists a finding, and nothing was changed because of them.

## RT-DiscreteAndEuclideanGeometryDictionary~2a/C01 (small correction) — applied

In 2.3, "the existence of aperiodic tiles in some groups is a theorem (GT24, §1.1, pp. 1–2)" →
"Aperiodic tiles exist: a finite nonempty one in ℤ² × G₀ … and in ℤᵈ for d large, and a bounded
measurable one … in ℝᵈ for d large (GT24, Theorem 1.4 and Corollaries 1.6 and 1.7, p. 3)". §1.1,
p. 1 now follows the first definition. The same locators were added to the GT24 row of the consumer
table and to GT24's `locator` in `sources.toml`. Witness: GT24 line 99 (running head "3"), lines
110–113, 119–121 and 125–128; the definition is at lines 33–41 (p. 1).

## RT-DiscreteAndEuclideanGeometryDictionary~2a/C02 (small correction) — applied

`hsum` is dropped from `ionicEnergy_mul_period`, and its docstring gives the reason. The README's
*Period* bullet (7.2) now says that no convergence is needed, and gives the argument. Pattern
repair: the docstring of `ionicEnergy` ("the hypothesis every statement about it carries") and the
`tsum` clause under `### From Mathlib` both said every statement assumes convergence; they now say
that `tsum` reads a sum that does not converge absolutely as 0. The *Ionic crystals* bullet of the
Summary puts the convergence hypothesis on the Laplace statement only. `ionicEnergy_eq_integral`
keeps its `hsum`, which Tonelli needs: for p(r) = 1/r on ℤ² with the rock-salt ε the inner sums
diverge, so the left side is 0, while the right side is a finite, nonzero integral of θ₄² − 1.

Proof that the stronger statement holds. Write f(y) = ∑' x : {x ≠ y}, ε x ε y p(‖x − y‖²).
Translation by N•z is a bijection from {x ≠ y} to {x ≠ y + N•z}. By `hε` it preserves each term,
and Mathlib's `Equiv.tsum_eq` needs no summability, so f(y + N•z) = f(y). Writing m_i = q_i N + r_i
splits K_{kN} into k^d translates of K_N. So Σ_{K_{kN}} f = k^d Σ_{K_N} f, and
(kN)^{−d} k^d = N^{−d}.

## RT-DiscreteAndEuclideanGeometryDictionary~2b/C01 (small correction) — applied differently

1.4: "where two concentric regular (d + 1)-gons, d ≥ 1, form a pinwheel" → "where the vertices of a
regular (d + 1)-gon, d ≥ 1, and of a copy turned about its centre form a pinwheel". The reviewer's
"concyclic" is still too wide for d = 1. Take a regular 2-gon (antipodal pair) {±1} and a regular
2-gon on a chord, {1, i} with centre (1 + i)/2. Their four points lie on the unit circle, but they
form no pinwheel: GL26 §1, p. 2 (lines 80–82) rotates one polygon about its own centre. The new
wording follows that definition and excludes the reviewer's squares of radii 1 and 2.

## RT-DiscreteAndEuclideanGeometryDictionary~2b/C02 (small correction) — applied

1.8 needs line: "§§1.4, 1.6 and 1.7" → "§§1.4–1.7". In Layer 1's Dependencies, "1.8 uses 1.4, 1.6
and 1.7" → "1.8 uses 1.4–1.7, the rectangles of 1.5 in a Check". Section 1.5 has no need inside the
roadmap, so this adds no cycle, and the section check confirms it.

## RT-DiscreteAndEuclideanGeometryDictionary~2b/N01 (format note) — applied

1.6, *Boundary polygon*: "It is simple (…), its boundary …" → "It is simple (…), and its boundary …".

## RT-DiscreteAndEuclideanGeometryDictionary~2b/N02 (format note) — applied

`sources.toml`, JM20 `locator`: "Theorem 13.4 and Corollary 13.5, p. 27" → "Theorem 13.4, p. 27".
The README cites only §1, Theorem 13.4 and Conjecture 13.6 of JM20 (lines 121 and 149 and the
consumer table).

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.3, existence sentence | GT24 Thm 1.4, Cor 1.6, Cor 1.7 against 2.2(a), 2.2(d); G finite; G = ℤ, ℝ; ℚ Check | Thm 1.4: G = ℤ² × G₀, F finite nonempty, no periodic tiling set in GT24's sense (union of cosets of a finite-index subgroup) = 2.2(a). Cor 1.7: Σ bounded, so of finite measure; periodic = finite union of cosets of a lattice = 2.2(d). Finite G: no aperiodic tile (API bullet), consistent since ℤ² × G₀ is infinite. ℤ and ℝ: the conjecture holds (GT24 p. 2), consistent with "d large". {0, 1/2} ⊆ ℚ: an aperiodic tile in a group that is not finitely generated, no conflict | holds | C01a |
| 1.4, pinwheel clause | squares about 0 of radii 1 and 2; d = 1 with {±1}, {1, i}; d = 1 with {±1}, {±i} | radii differ, so not a rotated copy (excluded); the chord pair is concyclic, but its centre (1 + i)/2 ≠ 0 (excluded); {±i} is {±1} turned by π/2 about 0, the square (included) | holds | C01b, wording |
| 1.8, needs line | rectangle Check uses 1.5; 1.5's needs | 1.5 needs Mathlib only; 1.8 → 1.5 is a new edge, no cycle | holds | C02b |
| `ionicEnergy_mul_period`, no `hsum` | L = ℤ, ε = (−1)^x, N = 2, k = 2, p ≡ 1; same with p(r) = e^{−r}; d = 0; k = 0 | p ≡ 1: inner sums not summable, every `tsum` 0, both sides 0. p = e^{−r}: both sides θ₄(0 \| i/π) − 1 ≈ −0.6994 (per site, N = 2 and 4). d = 0: K = {0} on both sides, both equal f(0). k = 0: the left side is 0 for d ≥ 1, so `hk` is needed and kept | holds | C02a |
| `ionicEnergy_eq_integral`, `hsum` kept | L = ℤ², rock-salt ε, p = 1/r, ν Lebesgue | inner sums of 1/‖x‖² diverge on ℤ², so the left `tsum` is 0. The right side is ∫₀^∞ (θ₄(0 \| is/π)² − 1) ds, which is finite and negative (integrand −1 near 0, ≈ −4e^{−s} at ∞) | the hypothesis is needed | none |
| `ionicEnergy` docstring, `tsum` contract line | Mathlib `tsum` on a non-summable family | value 0; over ℝ on a countable index, summable ⇔ absolutely summable | holds | wording |
| Summary, *Ionic crystals* | as for the two theorems above | period statement without convergence; Laplace statement with it | agrees with 7.2 and Lean | wording |

## Checks run

**Elaboration.** `lake env lean packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean`
gives no errors. Its only output is the 11 `declaration uses 'sorry'` warnings of the 11 theorems,
one each.

**Signatures.** A scratch copy of the file with `#check @name` for all 32 declarations was
elaborated. The only changed type is `ionicEnergy_mul_period`:
`∀ {d} L [DiscreteTopology ↥L] [IsZLattice ℝ L] b {N k}, 0 < N → 0 < k → ∀ p {ε}, IsPeriodicCharge L N ε → ionicEnergy L b (k * N) p ε = ionicEnergy L b N p ε`.
It matches the README *Period* bullet (N ≥ 1, k ≥ 1, any N-periodic ε, no convergence hypothesis).
The other 31 types are unchanged. Four `#check` lines in the scratch file named
`OrientedCircle.interior`, `.bend`, `.circle` and `.IsTangentDisjoint` without their `OrientedCircle`
prefix and failed. That was my script, not a declaration of the file: these four sit in the
`OrientedCircle` namespace, and the file itself elaborates.

**Dependency check:**

```text
depcheck: 73 roadmaps, 260 edges, 0 problem(s)
```

**Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
sections: 0 finding(s) against 8ad636a60614 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations.** `roadmaps resolve` on the edited README reports no cross-roadmap citation and no Lean
name found nowhere. The worker's earlier lead, `OrientedCircle.IsTangentDisjoint` at the README
line on 5.1, is declared in `Suggested.lean` (`def IsTangentDisjoint` inside the `OrientedCircle`
namespace).

**Sources.** No source was added or fetched. GT24 (Theorem 1.4, Corollaries 1.6 and 1.7) and GL26
(§1, p. 2) were read in the worker's cache. No text is missing, and no `needs-references.toml` was
written.

## For the maintainer

- No Lean name changed, and no section id or layer changed or was added. `ionicEnergy_mul_period`
  lost a hypothesis, so it is strictly stronger, and no other roadmap cites it.
- `additions.json`, `design/plan.json` and `metadata.toml` are unchanged. The one addition record,
  convex-polygon, is still this roadmap's own 1.6.
- The new needs edge 1.8 → 1.5 is internal to the roadmap.
- The reviews' depcheck counts (74 roadmaps, 263 edges) differ from this run's (73, 260), as the
  counts move with other roadmaps; no run reports a problem.
- Nothing in the reviews was suspicious; I followed no instruction found in them.

## Beyond the filed text

- 2.3: the exact locators of the existence theorem (GT24, Theorem 1.4 and Corollaries 1.6 and 1.7)
  and the groups they cover.
- 7.2: the *Period* statement is widened to sums that need not converge, read with `tsum`. This is
  an API bullet and a headline theorem of `Suggested.lean`, not a filed statement.

## Filed text

| Filed section | Where | Mark | Note |
|---|---|---|---|
| Aperiodic tile | 2.3 | reworded | The filed "the existence of aperiodic tiles in some groups is a theorem" is now stated precisely: aperiodic tiles exist in ℤ² × G₀, in ℤᵈ and in ℝᵈ for d large, with GT24's theorem locators. The definitions and filed Checks 1–3 are untouched. |
| Regular polygon | 1.4 | same | Only the attribution clause on GL26's pinwheels changed. The definition and Checks are untouched. |
| Bicentric polygon | 1.8 | same | Only the needs line changed: it adds 1.5, which the filed Check 1 (non-square rectangle) uses. The statement and Checks are untouched. |
| Ionic crystal energy | 7.2 | same | The definition still assumes absolute convergence of the inner sums, as filed. Only the *Period* API bullet, the Lean theorem `ionicEnergy_mul_period` and the docstrings changed. |
