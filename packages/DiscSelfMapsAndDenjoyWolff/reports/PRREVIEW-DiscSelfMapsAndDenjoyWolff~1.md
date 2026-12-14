# Review of DiscSelfMapsAndDenjoyWolff (pull request #3340 at 62350ae)

**Verdict:** needs changes

**Summary.** Needs changes, for one finding: the proof route of the Julia–Wolff–Carathéodory theorem (3.1) asserts that `(1 − |z|)/(1 − |F z|) → 0`, which is false for the roadmap's own example `(1 + 3z²)/(3 + z²)` (there `F(z) = −z` and the quotient is identically `1`), so the bound it gives for `f′` does not tend to `0`; the step is taken from Abate's proof, which has the same error, and a two-line change repairs it. All twelve theorems and four definitions are true as stated and agree with `Suggested.lean`. There are four small corrections and one format note, none blocking; three facts are left to the human reviewers.

## R01 (P2) — The route of 3.1 asserts `(1 − |z|)/(1 − |F z|) → 0`, which fails for `f = (1 + 3z²)/(3 + z²)`

An implementer who follows the route of 3.1 is asked to prove a false intermediate statement, and the bound for the angular limit of `f′` that rests on it does not tend to `0`. The route (lines 253–259) says "the infimum formula of 2.3 applied to `F` shows `(1 − |z|)/(1 − |F z|) → 0` as `z → σ`" and ends with the bound `2M² (1 − |z|)/(1 − |F z|) → 0`.

Take the README's example `f(z) = (1 + 3z²)/(3 + z²)` with `σ = τ = 1`, `β = 1` (4.2). Then `(1 + f)/(1 − f) = 2(1 + z²)/(1 − z²)`, so `H = 2(1 + z²)/(1 − z²) − (1 + z)/(1 − z) = (1 − z)/(1 + z)` and `F = (H − 1)/(H + 1) = −z`. Hence `(1 − |z|)/(1 − |F z|) = 1` for every `z`, `β_F(1) = 1`, and the stated bound is the constant `2M²`. (The theorem itself holds here: the quantity to bound is `|F′| |σ − z|²/|τ − F z|² = |1 − z|²/|1 + z|² → 0`.) The step comes from the source: Abate's proof of Theorem 1.2.7 (p. 45; chapter 1.2 text, lines 367–368) deduces from its formula for `F` that `F` has non-tangential limit `τ` at `σ` and so `β_F(σ) = ∞`, but that formula is `0/0` at `σ`, and `F = −z` tends to `−1`.

What 2.3 does give is that the supremum of 2.3 for `F` at the pair `(σ, τ)` is infinite (a finite value `c` would give Julia's inequality for `f` with the constant `β/(1 + 1/c) < β`). From this `(σ − z)/(τ − F z) → 0` inside every Stolz region: if `|τ − F z_ν|/|σ − z_ν|` stayed bounded along a sequence in `stolzRegion σ M`, then `(1 − |F z_ν|)/(1 − |z_ν|)` would be bounded, a subsequence of `F z_ν` would tend to the Julia point of `F` at `σ` (2.1), which is not `τ`, and `|τ − F z_ν|` would stay away from `0`. Replace the false sentence by this one, and the last bound by `|F′(z)| |σ − z|²/|τ − F z|² ≤ 2M |σ − z|/|τ − F z| → 0`, which follows from `|F′| ≤ (1 − |F|²)/(1 − |z|²) ≤ 2|τ − F|/(1 − |z|)` and `|σ − z| < M(1 − |z|)`. The limits of `f` and of the difference quotient then follow as the route says.

## C01 — In 4.2, the agreement of the source's last clause with the roadmap's needs 3.2 as well as 3.1

The locator paragraph of 4.2 (lines 397–398) says that Abate phrases the last clause with the angular limit of `|f′|` in place of `β(σ)` and that "by 3.1 these agree when either is finite". Theorem 3.1 assumes `β(σ)` finite. The other direction (angular limit `σ` of `f` and a finite angular limit of `|f′|` give `β(σ)` finite) is 3.2, whose hypothesis holds because `f(rσ) → σ`; Abate's proof of Corollary 1.2.16 cites Proposition 1.2.8 for it. Write "by 3.1 and 3.2".

## C02 — The route of 3.4 leaves the equality clause open when a coefficient is infinite or `τ₁ = τ₂`

The route (lines 323–324) sets these cases aside "for the inequality" only, while the statement asserts "equality iff automorphism" in all cases. Both sides are false there: with some `β(σⱼ) = ∞` the right side is `∞` (the other factor is positive by 1.4) and the left is finite; with `τ₁ = τ₂` the left side is `0` and the right is positive; and an automorphism has finite coefficients and distinct boundary values at distinct points. One sentence saying so closes the route.

## C03 — Two clauses of the cited theorems are not carried over, and both are statable with the roadmap's objects

Abate's Theorem 1.2.7 also covers the infinite case: when `β(σ) = ∞`, `(τ − f z)/(σ − z)` tends to `∞` in every Stolz region, for every boundary point `τ` (from `|τ − f z|/|σ − z| ≥ (1 − |f z|)/(M(1 − |z|))`). Without it a reader cannot conclude from 3.1 that a finite angular derivative forces `β(σ)` finite. It would fit as one more sentence of 3.1.

The equality clause of Theorem 1.2.14 is listed as not treated, yet the route of 4.3 uses its content. It can be stated without the word "parabolic": equality in the pointwise inequality of 4.1 at one point of D holds if and only if `f` is an automorphism with `β(τ) = 1` (the argument of 2.2 with `β = 1`, `σ = τ`). The author may prefer to keep the boundary as it is; then 4.3 would say that it proves what it needs of that case itself.

## C04 — Three inputs of the routes are missing from the *Needs:* lines or the supplier list

`TauCeti.norm_deriv_div_one_sub_norm_sq_le` (file `TauCeti/Analysis/Complex/Conformal/SchwarzPick/Derivative.lean`) is on the *Needs:* line of 3.1 but not under "From Tau Ceti". The route of 4.3 uses the maximum modulus principle ("`h` maps D into D") and the step from "isometry of the Poincaré disc" to "automorphism" (Tau Ceti `TauCeti.PoincareDisc.isometry_iff_exists_eq_unitDiscStandardAutomorphismIsometryEquiv`, in `…/Conformal/Poincare/SchwarzPick.lean`); neither is on its *Needs:* line. Add the three.

## N01 — The Check of 4.3 reports how it was verified

"checked exactly for `n = 5`" (line 453) describes a computation, not the mathematics; `f^[n](z) = 1 + (z − 1)/2ⁿ` holds for every `n` because `f(z) − 1 = (z − 1)/2`, and the Check would say that.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.1 Horocycles | `σ = 1`, general `R`; `z_ν = (ν−1)σ/(ν+1)`; `R ≤ 0` | disc centre `1/(1+R)`, radius `R/(1+R)`; quantity `4/(4ν) = 1/ν`; quantity `≥ 0` so empty | true |
| 1.2 Stolz regions | `M ≤ 1`; `σ = 1` | `|σ−z| ≥ 1−|z|` gives empty; `stolzRegion 1 M = Complex.stolzSet M` closes by `rfl` at the pin | true |
| 1.3 Angular limits | `M ≤ 1`; `M > 1`, `z = rσ`; `‖σ‖ < 1` | filter `⊥`, empty condition; `1−r < M(1−r)`, `σ` in closure; region is a neighbourhood, ordinary limit | true |
| 1.4 Dilation coefficient | `(1+z)/2`; `3z²/4`; `z²`; rotation | `1/2` radially and as lower bound; `≥ (1/4)/(1−|z|) → ∞`; `1+|z| → 2`; `1` | true |
| 1.5 Boundary Schwarz | `z/2` at `0`, `1/2`; rotation; chain | sides `1, 1` at `0` (not a rotation); `3/2 > 1`; `1 = 1`; `1−t = (1−|a|)(1−|z|)/(1+|a||z|)` | true; `z ≠ 0` needed |
| 2.1 Julia's lemma | `(1+z)/2`, `β = 1/2`; pointwise ⇔ horocycle form; uniqueness | defect `|1−z|²(1−2x+|z|²)/8 = |1−z|⁴/8`; `R ↓ q_σ(z)` gives `≤`; discs of diameter `< |τ₁−τ₂|/2` disjoint | true |
| 2.2 Equality case | `φ = (2z+1)/(z+2)`; `(1+z)/2` | `|1−φ|²/(1−|φ|²) = |1−z|²/(3(1−|z|²))`, `β = 1/3`: equality; defect `|1−z|⁴/8 ≠ 0` | true both ways |
| 2.3 Best horocycle constant | `(1+z)/2`; `3z²/4`; `z_ν` | ratio `1/2 − (1−r)/(2(3+r)) → 1/2`; every sup `∞`; quotient `≤ B′(ν+1)/(B′+ν)` | true incl. `∞` |
| 3.1 Julia–Wolff–Carathéodory | `iz`; `φ` at `1`; `(1+3z²)/(3+z²)` at `±1` | quotient `≡ i = βτσ̄` (conjugate gives `−i`); `φ′(1) = 1/3`; `f′(−1) = −1`; at `1`: `F = −z`, `(1−|z|)/(1−|F|) ≡ 1` | statement true; route false: R01 |
| 3.2 Radial derivative | `3z²/4`; `z²`; `β = ∞` branch | `limsup|f| = 3/4`, `β = ∞ ≠ 3/2`; `2r → 2 = β`; `|τ−f(rσ)| ≤ M′(1−r)` gives `β ≤ M′` | true; hypothesis needed |
| 3.3 Interior fixed point | `z²`; `iz`; closest point | `β = 2`; `β = 1`, `f = τσ̄z`; `|z₀| = (1−R)/(1+R)`, closed disc at `τ′` has norms `≥ |z₀|` | true |
| 3.4 Two-point inequality | `φ` at `±1`; `z²` at `1, i`; `τ₁ = τ₂`; `β = ∞`; discs | `1 = (1/3)·3`; `2 < 4`; `0 <` product; finite `< ∞`; intervals meet iff `R₁R₂ ≥ 1` | true; C02 |
| 4.1 Wolff's lemma | `φ` at `1`, `−1`; `(1+z)/2`; tangency | `E(1,R) → E(1,R/3)`; `β(−1) = 3`; `E(1,R) → E(1,R/2)`; `ρ = d/(2+d) ∈ (0, 1/2]`, `p ∈ D` | true, unique |
| 4.2 Wolff point | `φ`; `(1+3z²)/(3+z²)`; `z = rτ` | `β(1) = 1/3 = (1−½)/(1+½)`, `β(−1) = 3`; fixed points roots of `(z−1)³`, `f′(1) = 16/16`; `|f(rτ)| ≥ r` | true; C01 |
| 4.3 Denjoy–Wolff | `(1+z)/2`; `φ`; parabolic non-automorphism | `1 + (z−1)/2ⁿ → 1`; radii `R/3ⁿ`; `|3+z²|² − |1+3z²|² = 8(1−|z|⁴)` | true |
| 4.4 Interior case | `z/2`; `iz`; `z²` | `z/2ⁿ → 0`; `iⁿz` has no limit, excluded as bijective; not injective, `→ 0` | true; hypothesis needed |

Downstream use: Denjoy–Wolff (the README's last headline; it names no consumer), 5 clauses: holomorphic self-map → Mathlib `DifferentiableOn`, `MapsTo`; no fixed point → hypothesis; Wolff point → 4.1 with `horodisc` (1.1); iterates → Mathlib `Nat.iterate`; locally uniform convergence → Mathlib `TendstoLocallyUniformlyOn`. Stated in `Suggested.lean` as `denjoy_wolff`.

Downstream use: Julia–Wolff–Carathéodory, 5 clauses: `β(σ)` finite → 1.4; the point `τ` → 2.1; angular limit → 1.2, 1.3; difference quotient and `deriv f` → Mathlib; value `β τ σ̄` → Check of 3.1. Stated as `julia_wolff_caratheodory`.

Overlap check: read BlochLandauAndSchottky, NevanlinnaPickInterpolation, ConformalMapping, ConformalMappingPartII; nothing shared (each uses the Schwarz–Pick files of Tau Ceti as this roadmap does; none states horocycles, the dilation coefficient, Julia's or Wolff's lemma, or iteration of self-maps; a search of main and of the open heads for these objects found no other owner).

Source independence: 20 locators and 5 further passages (the definitions of 1.1 and 1.2, the routes of 2.1, 2.2 and 4.1) compared with 1 source, none shared beyond standard names; largest share Abate 1989, 20 of 20 locators; contents compared with Abate §§1.2.1, 1.2.2, 1.3.1, 1.3.2: independent (Layers 1–3 lie inside §1.2.1 with the definitions regrouped; Layer 4 draws on §1.2.2, §1.3.2, §1.3.1; the order of the items is forced by the *Needs:* lines 1.5 → 2.1 → 2.3 → 3.1 → 4.2 → 4.3).

Research link: the headline results are the disc case from which Abate (1989) develops iteration on hyperbolic Riemann surfaces and domains of regular type (§1.3.3) and common fixed points of commuting maps (§1.3.4); this rests on the source read, the README names no consumer.

- Source locators checked against the text: 20 of 20 at the stated theorem, equation and printed page (Abate, chapters 1.2 and 1.3, pp. 37–52 and 64–67).
- Library declarations opened at the pins: 5 of Mathlib and 10 of Tau Ceti, each in the file the README names; `DifferentiableOn.invFunOn` is in `…/Conformal/Inverse/Function.lean`.
- Cross-roadmap citations: none; no section cites another roadmap, so there is no citation table.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as the only warning (12).
- Signatures: the 16 elaborated types compared with the README statements; no binder lost, generality equal.
- One-tactic probe (`rfl`, `simp`, `simp_all`, `norm_num`, `infer_instance`): closed 0 of 12 theorems.
- Pull request text read against the head: no sentence contradicted; it adds the roadmap, with no supplier.

## Not verifiable

- The README's descriptions of lean-CA, atlas-lean and math-proof/lemma, and of the Koenigs files of lean-CKMA: not opened (only `CKMA/Analysis/Complex/Hardy.lean` at `a3d5c53` was read, and it is as described).
- The description's account of sympy checks and of the earlier search of outside repositories: not rerun; the identities themselves were recomputed by hand above.

## Source issues

- **Error** in Abate 1989 at Lemma 1.2.4, p. 40: the source says equality at any one point of the disc forces a rotation; it should be equality at one point other than the origin (`z/2` has equality at `0`); affects a stated result.
- **Error** in Abate 1989 at the proof of Theorem 1.2.7, p. 45: the source says the auxiliary map `F` has non-tangential limit `τ₀` at `σ`, so its dilation coefficient is infinite; it should be only that `(σ − z)/(τ₀ − F(z))` tends to `0` non-tangentially (for `(1 + 3z²)/(3 + z²)`, `F = −z`); affects the proof.

## For the human reviewers

- Scope: every locator of the README is to one book, M. Abate, *Iteration theory of holomorphic maps on taut manifolds* (Mediterranean Press, 1989), chapters 1.2 and 1.3, read from the author's page; the README names no downstream consumer.
- Licence: `HasNontangentialLimit` in `Suggested.lean` has the name and argument order of `CKMA.HasNontangentialLimit` (lean-CKMA, Apache-2.0, `CKMA/Analysis/Complex/Hardy.lean`); the body differs (open regions, all real `M`), and the README credits it.
- Licence: the README records that atlas-lean's licence restricts machine-learning use and says nothing is taken from it; that repository was not opened in this review.
