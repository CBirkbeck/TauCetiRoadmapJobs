# FIX-RT-EllipticCurveEnvironments~2: report

This round answers passes a and b of red-team round 2. Each pass has one finding, and both are the same claim: clause 1.3(d) can be stated at the pins, and `Suggested.lean` wrongly says it cannot. The finding is settled once, below. Each pass also has one format note. Both notes are true and both are applied; they are listed after the finding.

## RT-EllipticCurveEnvironments~2a/F01, RT-EllipticCurveEnvironments~2b/F01 (P2) — applied

**What changed.**
- `Suggested.lean` gains the theorem `gridPairing_eq_weilPairing` (1.3(d)). It imports two Tau Ceti modules and `Mathlib.Analysis.Complex.Polynomial.Basic`. The docstring now lists 1.3(d) under "Stated here".
- README 1.3(d) now names e_n explicitly: Tau Ceti's pairing, read through `PeriodPair.weierstrassPoint`. It also names the theorem.
- The route, the Needs line, the Dependencies, the contracts and the scope list are updated to match.

**The finding holds.** The docstring said that the pins have "no analytic Weil pairing of a complex torus". That is not a reason to leave 1.3(d) out. ModularCurvesPartII §1.5 on main makes no second, analytic object. Its e_N is "the Tau Ceti pairing `e_N(S,T)=τ_S^*g_T/g_T`", "evaluated on the corresponding torsion sections" of the lattice curve. Every carrier of the statement exists at the pins. I opened each one:
- `TauCeti.Isogeny.weilPairing` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/WeilPairing/Basic.lean`). It asks for `[DecidableEq F] (W) [W.IsElliptic] [IsSepClosed F] (N) [NeZero N] (hN : (N : F) ≠ 0)`. Its value lies in `Additive (rootsOfUnity N F)`, on `Submodule.torsionBy ℤ W.toAffine.Point N`.
- `PeriodPair.weierstrassCurve`, which is y² = x³ − (g₂/4)x − g₃/4, with its `IsElliptic` instance.
- `PeriodPair.weierstrassPoint`, which sends z to (℘(z), ℘′(z)/2) off Λ and to 0 on Λ (both in `…/Elliptic/Uniformization.lean`).
- `PeriodPair.nsmul_weierstrassPoint_eq_zero_iff` (`…/Elliptic/Torsion.lean`).
- `UpperHalfPlane.periodPair τ`, which has ω₁ = τ and ω₂ = 1, so its lattice is Λ_τ.

The round-1 reply said the statement would need theta data. That reply was wrong: only τ enters, exactly as in 1.3(d).

**The statement.** It is written as both reviews proposed.
- For β, τ ∈ ℍ, n with `[NeZero n]`, and P, Q ∈ T², take n-torsion points S, T of `τ.periodPair.weierstrassCurve` with `(S : _) = τ.periodPair.weierstrassPoint (u(P̃) + v(P̃)τ)`, and the same for T and Q.
- Then `gridPairing β n P Q` equals the value `(weilPairing … S T).toMul` in ℂ, the proof of n ≠ 0 in ℂ being `Nat.cast_ne_zero.mpr (NeZero.ne n)`.
- The coordinate c(P̃) is written out in the statement. `periodCoord` (2.5) is declared later in the file, and the theorem belongs to Layer 1.
- There is no separate hypothesis P ∈ G_n, because the hypothesis on S implies it. An n-torsion S with image c(P̃) exists exactly when n·c(P̃) ∈ Λ_τ (`nsmul_weierstrassPoint_eq_zero_iff`). That holds exactly when nP̃ ∈ ℤ², since c maps ℤ² onto Λ_τ and 1, τ are ℝ-independent. So the statement is not vacuous on G_n. The README sentence and the docstring say this.
- The instances `IsSepClosed ℂ` (Mathlib `IsSepClosed.of_isAlgClosed` from `Complex.isAlgClosed`) and `DecidableEq ℂ` are found by instance search. No `open Classical` or `set_option` is used.

**The sign, worked by hand.**
- Tau Ceti's translation is `f ↦ f(X + P)`. Its docstring says that translating a function by P is evaluating it at g + P, where g is the generic point.
- For T = λ/n with λ ∈ Λ, take g_T(z) = exp(η(λ)z)·σ_Λ′(z − λ/n²)/σ_Λ′(z) with Λ′ = Λ/n. Then σ_Λ′(z) = σ_Λ(nz)/n, so η′(ω/n) = nη(ω), and g_T is Λ-periodic. Its divisor is [n]^*(T) − [n]^*(O).
- For S = μ/n this gives e_n(S, T) = exp((η(λ)μ − η(μ)λ)/n). This is the formula ModularCurvesPartII §1.5 writes.
- Legendre's relation, from the contour integral of ζ around a fundamental parallelogram with Im(ω₁/ω₂) > 0, is η(ω₂)ω₁ − η(ω₁)ω₂ = 2πi. With ω₁ = τ and ω₂ = 1 it reads η(1)τ − η(τ) = 2πi.
- So B(λ, μ) = η(λ)μ − η(μ)λ is alternating, with B(1, τ) = 2πi.
- At P = [(i/n, j/n)] and Q = [(k/n, l/n)], put μ = i + jτ and λ = k + lτ. Then e_n = exp(B(k + lτ, i + jτ)/n) = exp(2πi(kj − li)/n) = e((jk − il)/n). This is χ_n by 1.3(c), with the arguments in the same order.

**Pattern.** I searched the README, `Suggested.lean` and the addition for other claims that the pins lack the pairing ("no analytic", "not statable", "pins lack"). There are none. Lines 7 and 14 of the Summary call e_n "the analytic Weil pairing", which is ModularCurvesPartII §1.5's own name for it. That is true, so those lines are unchanged.

## Small corrections and notes applied

- **2a/N01.** Theorem 3.7 of OAI26BSD starts on p. 25, and its clause (iv) with the eigenvalue formula is on p. 26 (OAI26BSD lines 1180–1217, page break at line 1202, printed running head "26").
  - In "Relation to the manuscript", "(p. 25)" is now "(pp. 25–26)".
  - The same locator is repaired in `## References`, which now reads "Definitions 3.4–3.6 (p. 25) and Theorem 3.7 (pp. 25–26)", and in the `sources.toml` locator of OAI26BSD.
- **2b/N01.** `World` is a declaration of EC/Atlas.lean (OAI26lib lines 16 and 20). The README's 4.11 locator cites "EC/Atlas.lean (World, …)", and no README line cites a file EC/World. In the `sources.toml` locator of OAI26lib, "RankCircuits/Place, RankCircuits/EC/World and Extend (located)" now reads "RankCircuits/Place and RankCircuits/EC/Extend (located)".

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `gridPairing_eq_weilPairing`, n = 1 | E[1] = {O} | S = O forces c(P̃) ∈ Λ_τ, so P̃ ∈ ℤ² ∩ [−1/2, 1/2)² = {0}; left φ(0, 0)² = 1; right a value in μ₁ = {1} | 1 = 1 | none |
| same, n = 3 | P = [(1/3, 0)], Q = [(0, 1/3)]; lifts (1/3, 0), (0, 1/3); c = 1/3, τ/3 | left e((0·0 − 1·1)/3) = e(−1/3); right μ = 1, λ = τ: exp((η(τ) − η(1)τ)/3) = exp(−2πi/3) | agree | none |
| same, arguments exchanged | P = [(0, 1/3)], Q = [(1/3, 0)] | left e(1/3); right exp((η(1)τ − η(τ))/3) = e(1/3) | agree | none |
| same, n = 2, junk lifts | P = [(1/2, 0)], Q = [(0, 1/2)]; `torusLift` gives (−1/2, 0), (0, −1/2) | left e(−1/2) = −1; right μ = −1, λ = −τ: exp((η(τ) − η(1)τ)/2) = −1 | agree | none |
| same, alternation | P = Q = [(1/2, 1/2)], lift (−1/2, −1/2) | left 1 (1.3(c)); right 1 (Tau Ceti `weilPairing_self`) | agree | none |
| same, wrong chart (negative control) | c′(u, v) = uτ + v, P, Q as in the n = 3 row | right becomes e₃(τ/3, 1/3) = e(1/3), against left e(−1/3) | the statement fixes c(u, v) = u + vτ, as `periodCoord` and 1.3(d) do | none (the Check of 1.3 already pins the order) |
| same, independence of choices | lifts moved by l ∈ ℤ²; another β | left: 1.3(c) (any lifts; β fixes torsion lifts); right: `weierstrassPoint(z + l) = weierstrassPoint(z)` by `PeriodPair.weierstrassPoint_add` and `weierstrassPoint_coe` | both sides depend on P, Q only | none |
| same, vacuity | P ∈ G_n | S := image of c(P̃) is n-torsion by `nsmul_weierstrassPoint_eq_zero_iff` | an S exists for every P ∈ G_n, and for no other P | stated in the README and the docstring |
| same, context | `#check @gridPairing_eq_weilPairing` | binders β, τ, n, `[NeZero n]`, P, Q, S, T, hS, hT, all explicit; no section variable | complete | none |
| README 1.3(d) route, "c(z) ∈ Λ_τ iff z ∈ ℤ²" | z = (1/2, 0); z = (1, −2) | 1/2 ∉ Λ_τ; 1 − 2τ ∈ Λ_τ | holds (1, τ are ℝ-independent) | none |
| ModularCurvesPartII §1.5 contract | (a, b, c, d) = (1, 0, 0, 1), ω = (1, τ), N = 3 | exp(−2πi·1/3) = ζ₃⁻¹ = e₃(1/3, τ/3), its first Check | holds | contract says which e_N |
| N01 locators | OAI26BSD pp. 25–26 | Theorem 3.7 starts on p. 25 and its clause (iv) is on p. 26 | holds | locator widened |

## Checks run

**Elaboration.** `lake env lean packages/EllipticCurveEnvironments/Suggested.lean`, run from the content checkout, gives 8 warnings `declaration uses 'sorry'` (lines 107, 127, 235, 247, 282, 289, 313, 412) and no other message. The new theorem is at line 127. The imported Tau Ceti modules already had object files, so nothing was built.

**Signatures.** A scratch copy of the file with `#check @name` for all 39 declarations elaborated with no error. I compared each elaborated type with the worker's `signatures.md`, after normalising namespace and whitespace. The 38 old declarations are unchanged, so the new imports changed no instance. The one new type is:

```lean
gridPairing_eq_weilPairing : ∀ (β : HamelProjection) (τ : ℍ) (n : ℕ) [inst : NeZero n] (P Q : RealTorus)
  (S T : ↥(Submodule.torsionBy ℤ τ.periodPair.weierstrassCurve.toAffine.Point ↑n)),
  ↑S = τ.periodPair.weierstrassPoint (↑(torusLift P).1 + ↑(torusLift P).2 * ↑τ) →
    ↑T = τ.periodPair.weierstrassPoint (↑(torusLift Q).1 + ↑(torusLift Q).2 * ↑τ) →
      gridPairing β n P Q = ↑↑(Additive.toMul (((TauCeti.Isogeny.weilPairing τ.periodPair.weierstrassCurve n ⋯) S) T))
```

It agrees with README 1.3(d): the same τ, the same n ≥ 1, the same chart and the same order of arguments.

**Imports.** I ran `#min_imports` on a scratch copy. It reported the header as minimal, though it could be shortened. I removed the one module it named as redundant that this round had added (`Mathlib.FieldTheory.IsSepClosed`), and the file still elaborates. The lines of the header from before this round are untouched.

**New library names.** A scratch file resolves all of these at the pins:
- `Complex.isAlgClosed`
- `IsSepClosed.of_isAlgClosed`
- `Submodule.torsionBy`
- `rootsOfUnity`
- `PeriodPair.weierstrassCurve`
- `PeriodPair.weierstrassPoint`
- `PeriodPair.nsmul_weierstrassPoint_eq_zero_iff`
- `PeriodPair.weierstrassPoint_add`
- `TauCeti.Isogeny.weilPairing`
- `UpperHalfPlane.periodPair`

**Dependency check:**

```
depcheck: 156 roadmaps, 811 edges, 0 problem(s)
```

**Section check:**

```
sections: 0 finding(s) against 8c829145cad8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations (`roadmaps resolve`).** The one lead is EllipticFunctionsLiouvilleTheory §4.5, the unit this package adds (main ends that layer at §4.4). It reports no Lean name as missing.

**Ownership.** No declaration of the pinned Tau Ceti relates `weilPairing` to `weierstrassPoint` (grep of the library), so the theorem is not padding and does not follow from one library lemma. `gridPairing` occurs in no roadmap, on main or in an open pull request, outside this package. The comparison is this roadmap's clause 1.3(d), from the filed §3 Remark. The evaluation of e_N belongs to ModularCurvesPartII §1.5, which this roadmap cites. No declaration of `Suggested.lean` takes the name of a declaration of another roadmap.

**Supplier citations of the changed section:**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | ModularCurvesPartII §1.5 | yes, main | yes | e_N((aω₁ + bω₂)/N, (cω₁ + dω₂)/N) = exp(−2πi(ad − bc)/N) for Im(ω₂/ω₁) > 0, with e_N the Tau Ceti pairing on the torsion points of the lattice curve; used at ω = (1, τ) |

## For the maintainer

- There is one new Lean name: `TauCetiRoadmap.EllipticCurveEnvironments.gridPairing_eq_weilPairing`. No existing name, section id or clause letter changed.
- `Suggested.lean` now imports `TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.MulByInt.WeilPairing.Basic` and `TauCeti.Analysis.SpecialFunctions.Elliptic.Uniformization`. Both modules already had object files at the pin.
- 1.3 now also needs Tau Ceti declarations, but no new roadmap, so the supplier edges are unchanged. The other parts of the family cite 1.3 and are not affected.
- I quoted no passage of a review or of a source as suspicious. Neither review contained instructions.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §3 (its Remark: χ_n(P, Q) = e_n(c(P̃), c(Q̃)), the analytic Weil pairing of ℂ/Λ_τ) | 1.3(d) | reworded: the statement is unchanged. The sentence identifying e_n with Tau Ceti's pairing through `PeriodPair.weierstrassPoint`, and the Lean name, are added. |
| §15 (What the manuscript states) | Relation to the manuscript | same statement; the page locator of Theorem 3.7 is corrected to pp. 25–26, a plain slip |

## Beyond the filed text

- The Lean statement `gridPairing_eq_weilPairing` of 1.3(d).
- The Mathlib contract line for `Complex.isAlgClosed`, `Submodule.torsionBy` and `rootsOfUnity`.
- The Tau Ceti contract lines for `PeriodPair.weierstrassCurve`, `PeriodPair.weierstrassPoint`, `PeriodPair.nsmul_weierstrassPoint_eq_zero_iff` and `TauCeti.Isogeny.weilPairing`.
- The clause naming e_n in the ModularCurvesPartII §1.5 contract.
