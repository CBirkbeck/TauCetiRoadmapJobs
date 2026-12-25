Triage (claude) of REPORT-BridgelandStability~1 at 257d073
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/BridgelandStability/README.md`, Layer 4, §4.2, item
"Bayer's Lemma 2.9 (with Corollary 2.10)", unchanged on main at `257d073`: for pre-stability
conditions `σ = (Z, P)`, `τ = (W, P')`, with `σ` having the support property for `Q`, and `ε > 0`,
the strict inequality `|W(x) − Z(x)| < sin(πε) |Z(x)|` at every nonzero **lattice** vector `x ∈ Λ`
with `Q(x) ≥ 0`, together with `edist P P' < 1/4` or a common heart, gives the **strict** bound
`edist P P' < ε`. `Suggested.lean` does not pin this item.

**The source.** The roadmap's sentence is the published one: Bayer, Lemma 2.9 (printed page 5;
`Bayer2019` lines 177–181) has the strict hypothesis (1) at `v ∈ Λ` with `Q(v) ≥ 0` and the strict
conclusion `d(P, Q) < ε`. Its proof (`Bayer2019` lines 183–190) bounds the phase of each object
strictly, which gives only `≤ ε` for the supremum. So the defect is in the source and was carried
over; that does not make the statement true.

**Counterexample, checked by hand.** I verified the reporter's example step by step.

- Take `C = D^b(E)` for an elliptic curve `E`, `Λ = ℤ²`, `v = (rank, degree)`, and the standard
  stability condition `σ₀` with `Z₀(r, d) = −d + i r`. By Atiyah's classification every primitive
  class is the class of a semistable sheaf, so the phases `φ` with `P₀(φ) ≠ 0` are dense in `ℝ`.
- Translate by an element of the cover of `GL⁺(2, ℝ)` to get `σ = (Z, P)` with `Z(x) ∉ ℝ` for all
  nonzero `x ∈ Λ` (the real locus of `Z_ℝ` is a line in `ℝ²`; choose it of irrational slope). The
  phases of `σ` are still dense. `Z_ℝ` is injective, so `Q = |Z_ℝ|²` is a quadratic form with
  trivially negative definite kernel condition and `Q ≥ 0` everywhere: the support property holds,
  and the hypothesis must be tested at every nonzero `x ∈ Λ`.
- Fix `0 < ε < 1/4`, `a = πε`, and `T(x + iy) = x cos(a) e^{ia} + iy`. Its determinant is
  `cos² a > 0`, and `T(i) = i`. Since `cos(a) e^{ia} − 1 = −sin² a + i sin a cos a = i sin(a) e^{ia}`,
  one has `|T u − u| = |Re u| sin a`. Hence `|T u − u| < sin(a) |u|` exactly when `u` is not real,
  and equality holds for real `u ≠ 0`.
- Let `τ = (W, P')` be the translate of `σ` by the lift of `T` fixing the phase `1/2`:
  `W = T ∘ Z`, `P'(f(φ)) = P(φ)` with `f` increasing, `f(1/2) = 1/2`. As `Z(x)` is never real and
  nonzero on `Λ`, the strict hypothesis holds at every nonzero `x ∈ Λ`.
- `T u = u + (Re u) i sin(a) e^{ia}`, so `⟨u, T u⟩ ≥ |u|² (1 − sin a) > 0` and the angle `θ` from
  `u` to `T u` is acute with `sin θ ≤ |T u − u| / |u| ≤ sin a`; thus `|f(φ) − φ| ≤ ε` for all `φ`,
  with `f(0) = ε` (the real direction goes to the direction `e^{ia}`). Since
  `φ^±_τ(E) = f(φ^±_σ(E))`, `edist P P'` is the supremum of `|f(φ) − φ|` over the phases occurring
  in `σ`; these are dense and `f` is continuous, so `edist P P' = ε`. This is `< 1/4`, so the
  alternative hypothesis `edist P P' < 1/4` holds as well.

All hypotheses of the item hold and `edist P P' = ε`, not `< ε`. The statement is false as written.

**What is true instead.** (i) With the hypothesis at lattice vectors (weak or strict), the
conclusion `edist P P' ≤ ε` is what the source's proof gives. (ii) With the strict hypothesis at
every nonzero vector of `Λ_ℝ` with `Q ≥ 0` and `Λ` of finite rank, the ratio
`|W_ℝ − Z_ℝ| / |Z_ℝ|` is continuous and homogeneous of degree 0 on the cone `Q ≥ 0` minus the
origin, where `Z_ℝ` does not vanish (support property), so it attains a maximum `s < sin(πε)` on
the compact unit-sphere section; (i) applied with a smaller `ε' < ε` with `sin(πε') ≥ s` gives
`edist P P' ≤ ε' < ε`. I checked this reduction by hand; that (i) and (ii) are proved in Lean I
take from the reporter (the pull request https://github.com/TauCetiProject/TauCeti/pull/67669,
merged, names them `SupportProperty.edist_slicing_le` and `SupportProperty.edist_slicing_lt`; they
are newer than the pinned Tau Ceti, where I found neither, so I did not read their statements in
the pin). The reporter also states that `1/4` can be weakened to `1/2` and the heart to
`P((c, c + 1])`; these are strengthenings, not errors of the roadmap, and I did not check them.

**Corollary 2.10 is unaffected.** Its proof (`Bayer2019` lines 196–200) uses only that closeness of
central charges forces closeness of slicings, for which form (i) suffices; local injectivity uses
`W = Z`. The uses of Corollary 2.10 in §6.1 and in "Downstream consumers" need no change.

## Correction

One item changes: `TauCetiRoadmap/BridgelandStability/README.md`, Layer 4, §4.2, the bullet
"Bayer's Lemma 2.9 (with Corollary 2.10)". Its sentence beginning "If `|W(x) − Z(x)| < sin(πε)
|Z(x)|` …" should be restated as two statements, with the same standing hypotheses (`σ`, `τ`
pre-stability conditions, `σ` with the support property for `Q`, `ε > 0`, and either
`edist P P' < 1/4` or `P((0, 1]) = P'((0, 1])`):

- if `|W(x) − Z(x)| ≤ sin(πε) |Z(x)|` for all `x ∈ Λ` with `Q(x) ≥ 0`, then `edist P P' ≤ ε`;
- if `|W_ℝ(x) − Z_ℝ(x)| < sin(πε) |Z_ℝ(x)|` for all nonzero `x ∈ Λ_ℝ` with `Q(x) ≥ 0`, then
  `edist P P' < ε`.

The item should add a short remark that Bayer's Lemma 2.9 as printed (strict hypothesis on `Λ`,
strict conclusion) holds only with `≤ ε` in the conclusion, the bound `ε` being reached as a
non-attained supremum for a `GL⁺(2, ℝ)`-translate on an elliptic curve. The Corollary 2.10 sentence
of the same bullet, the other bullets of §4.2, §6.1 and `Suggested.lean` stay as they are.
