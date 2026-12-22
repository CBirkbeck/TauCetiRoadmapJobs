# Repair report: FIX-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~8

This round answers REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~7. That review has one finding, F01;
its adversarial table calls it R01. It has no small corrections and no format notes.

Files changed: `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md` and `design/plan.json`.
`sources.toml` is unchanged: OAI26CC already lists `10.1` and `10.4` under `cited_for`, and no new source is
cited.

The package is at the design stage and has no `Suggested.lean`, so no elaboration and no `#check` comparison
were run.

## F01 (P2) — applied

**What changed.** §10.1 gains the filed definitions:

- charts `U_i ∋ i`, units `g_ij` = frame on `U_j` over frame on `U_i`;
- stalkwise cocycle and coboundary;
- ratio on `U_i^L ∩ U_i^M`;
- inverse image on `f⁻¹(U_(f(i)))`;
- projectivity.

A `ℙ¹` Check pins the direction of `g_ij`. `plan.json` 10.1 matches.

**Why the finding is right.** The filed §1(b) defines atlases, lines, coboundaries, the ratio and the inverse
image, and fixes the direction "frame j over frame i". OAI26CC has the same definitions (TateDivisorsSurface.lean,
`Atlas`, `Line`, `Coboundary`, `ratio`, `inverseImage`; OAI26CC lines 52–80; the docstring of the field `g` at
line 55 gives the direction). Before this round, §10.1 had only "atlases of units satisfying the cocycle
condition", and no other place in the README defined them.

The direction is not a matter of form. §10.4's degree is computed from these units (`ord_v(a·g_(vη))`), so
reversing the reading changes the sign of the degree. Witness, now a §10.1 Check, over `k = 𝔽_q`:

- On `ℙ¹` put `t = x₁/x₀`. Give `O(1)` the frame `x₀` on `{x₀ ≠ 0}` and the frame `x₁` at `∞`. Then
  `g_(∞η) = x₀/x₁`, whose order at `∞` is `1`, so `deg O(1) = log q`.
- Under the reversed reading, the units of `O(1)` have `g_(∞η) = t`, whose order at `∞` is `−1`. That gives
  `deg O(1) = −log q`, which contradicts §10.4's comparison "`deg` is `log q` times the degree".

**The same pattern elsewhere, repaired.** I searched the README and `plan.json` for "atlas", "frame",
"cocycle", "coboundary", "g_ij", "ratio" and "transition unit". Every other use of these objects had the same
gap: the direction or the definition was left implicit. Each is now explicit:

- §10.1, Picard package bullet. "Lines (atlases of units satisfying the cocycle condition)" now reads "the
  lines on `X` (above)". The pullback law names `f^*L` and the pullback along `f`.
- §10.1, Kummer bullet. "Lifts of `1` … whose differences … are the `g_ij`" now reads "lifts `λ_i` … with
  `λ_j − λ_i = g_ij` on `U_i ∩ U_j`". This is OAI26CC's `Extension.diff` (OAI26CC lines 247–250).
- §10.2 (b). The standard class map is now named: a line goes to the bundle with frames `e_i` on `U_i` and
  `e_j = g_ij·e_i`. This is the reading under which the standard package satisfies the laws of §10.1 (see the
  pass below).
- §10.4, degrees. "The transition unit of `L` from its frame at `v` to its frame at `η`" now reads
  "`a·g_(vη)`, where `g_(vη)` is its frame at `η` divided by its frame at `v` (§10.1)". This is the filed
  §3(a) reading: "the rational section `a` times the generic frame, read in the frame at `v`".
- Filed §1(a), projectivity. This filed definition of the same statement file was also absent from the design,
  and §§10.3–10.4 use it ("smooth projective", "base"). It is now in the §10.1 paragraph, with the remark
  that over a field it is the projectivity of the Conventions. The review's filed-text row had raised this
  point without making it a finding.
- `plan.json`:
  - 10.1: statement extended; new test `transitionDirection`; prerequisites `AlgebraicGeometry.Proj` and
    `AlgebraicGeometry.IsClosedImmersion` added.
  - 10.2: the standard class map named.
  - 10.4: the direction of `g_(v,eta)` stated.
- §10.1 *Needs:* gains Mathlib `AlgebraicGeometry.Proj` (`Mathlib/AlgebraicGeometry/ProjectiveSpectrum/Scheme.lean:864`,
  `def «Proj»` in namespace `AlgebraicGeometry`) and `AlgebraicGeometry.IsClosedImmersion`
  (`Mathlib/AlgebraicGeometry/Morphisms/ClosedImmersion.lean:42`). Both were checked at the pin.
  The pinned Mathlib has no class of projective morphisms: a search of `Mathlib/AlgebraicGeometry` for
  `IsProjective` finds none. That is why the statement file's own definition is carried.

The package laws, the headline hypotheses and the frames of 8.2 are unchanged. The frames of 8.2 are a
different object: frames of bundles on a corner.

## Checks run

**Dependency gate:** no UPWARD and no CYCLE line.

```
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 282 edges, 0 problem(s)
```

**Section gate:** no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 320ecc716bb8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**

- `roadmaps resolve` on the README lists one item: JacobianChallenge §E.8. This is the proposed supplier unit,
  whose delivery earlier rounds settled.
- The tool did not check Lean names outside TauCetiRoadmap ("no pinned Lake packages on this host"). I checked
  the two new Mathlib names by hand at the pin (above).
- `plan.json` round-tripped exactly with `indent=1`, unescaped Unicode and a final newline before the edit. It
  was rewritten in the same form.
- The added lines contain no `$`, no HTML comment, no gap wording, no line locator and no machine path.
- No cross-roadmap citation was added or changed. The *Needs:* lines of §§10.2 and 10.4 are unchanged.

## Adversarial pass (changed statements)

| statement | instances | values | result | change |
|---|---|---|---|---|
| §10.1 atlas reading `g_ij = e_j/e_i`, cocycle | `O(1)` on `ℙ¹`, frames `x₀` (points other than `∞`), `x₁` (`∞`) | `g_(0∞) = t`, `g_(∞0) = t⁻¹`, `g_(0∞)·g_(∞0) = 1 = g_(00)`; in general `e_k = g_jk e_j = g_jk g_ij e_i` | cocycle holds as filed | added |
| §10.1 coboundary `g_ij = u_j/u_i` | trivial bundle, global frame `e`, `e_i = u_i e`; and `O(1)` | `e_j/e_i = u_j/u_i`. For `O(1)`: `O(U₀)^× = O(U₁)^× = k^×`, so `u_∞/u_0 ∈ k^×`, while `g_(0∞) = t ∉ k^×` | trivial ⇒ coboundary; `O(1)` not a coboundary | added |
| §10.1 ratio | `ratio(O(1), O(1))`; `ratio(O, O(1))` | units `t/t = 1`, a coboundary (`u = 1`). `1/t = t⁻¹` equals the unit of `O(−1)` (frames `1/x₀`, `1/x₁`: `x₀/x₁`) | classes `0` and `−cl O(1)`, as the sub law needs | added |
| §10.1 inverse image | `f = id`; `f : Spec k → ℙ¹` at `t = 0` | `id^*L = L`. The point: chart `f⁻¹(U₀) = Spec k`, unit `f^♯(g_00) = 1` | trivial on a point, as it must be | added |
| §10.1 projectivity | `Y = Spec k` with `I = {0,1}`, `X = ℙ¹_k`; `X = 𝔸¹_k`; `X = ∅`, `I = ∅` | `Spec k ×_ℤ Proj ℤ[x₀,x₁] = ℙ¹_k`, identity a closed immersion. `𝔸¹` is not proper, so it is not closed in any `ℙⁿ_k`. `Proj ℤ` (degree 0 only) `= ∅`, and `∅ → ∅` is closed | projective; not projective; projective. A nonempty `X` needs `I ≠ ∅` | added |
| §10.1 direction Check / §10.4 degree | `O(1)` on `ℙ¹_(𝔽_q)` with `a = 1` and with `a = t` | `a = 1`: `ord_∞(x₀/x₁) = 1`, else `0`, so `deg = log q`. `a = t`: `ord_0(t·1) = 1`, `ord_∞(t·t⁻¹) = 0`, so `deg = log q`. Reversed reading: `ord_∞(t) = −1`, so `deg O(1) = −log q` | filed reading gives `log q · deg`; the reversed reading contradicts §10.4 | Check added |
| §10.1 Kummer lifts `λ_j − λ_i = g_ij` | standard extension, by the torsor of frames of `O(1)` | lifts `x₀` on `U₀`, `x₁` on `U₁`; `x₁ = t·x₀`, so `λ_∞ − λ_0 = t = g_(0∞)`. Reversed: `−t`-cocycle, the class of `O(−1)` | agrees with OAI26CC `Extension.diff` and with the frame reading | made explicit |
| §10.2 (b) standard class map `e_j = g_ij e_i` | package laws on `ℙ¹` | iso law: `O(1)` vs `O(1)`, ratio `1`, same class. Sub law: `g^L/g^M = (e^L_j⊗e^M_j^∨)/(e^L_i⊗e^M_i^∨)`, the bundle `L⊗M^∨`. Pull law: frames `f^*e_(f(i))` | all three laws hold for the standard map | clause added |

The other Checks of §§10.1, 10.2 and 10.4 (`F₀ = 0`, the empty scheme, the identity pullback, unit pullback,
zero transitions, `A = Spec K`, the zero continuation) do not involve the transition units. Recomputed, they
are unchanged.

## Notes for the maintainer

- No name that another roadmap cites has changed, and no supplier citation changed.
- The settled points from earlier rounds stand:
  - the delivery of the supplier units (round 6);
  - the SchemeAndStackFoundations §2.26 numbering collision with #7673, #7685 and #7710. The second of these
    to merge renumbers its addition and its citations.

## Beyond the filed text

- The §10.1 Check *Direction of the transition units* (`ℙ¹`, `O(1)`), and its test `transitionDirection` in
  `plan.json`.
- The remark that the statement file's projectivity over a field is the projectivity of the Conventions.
- The explicit standard class map of §10.2 (b): frames `e_j = g_ij·e_i`. Filed §2(a) gives only "one chart per
  point realises every line bundle".
- The Mathlib prerequisites `AlgebraicGeometry.Proj` and `AlgebraicGeometry.IsClosedImmersion` on §10.1's
  *Needs:* line.

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
|---|---|---|
| 1(a) | §10.1, opening paragraph | reworded: the filed projectivity (closed immersion `(f, g)` into `Y × Proj ℤ[x_i]`, `I` finite) was absent from the design and is now carried, with its comparison over a field |
| 1(b) | §10.1, opening paragraph and Picard package bullet | reworded: atlas (one chart per point, `g_ij` = frame `j` over frame `i`), line (stalkwise cocycle), coboundary (`g_ij = u_j/u_i` in stalks), ratio (charts `U_i^L ∩ U_i^M`), inverse image (charts `f⁻¹U_(f(i))`, pulled-back units) now carried as filed |
| 1(e) | §10.1, Kummer package bullet | reworded: the lifts now satisfy `λ_j − λ_i = g_ij`. This direction is the one OAI26CC's `Extension.diff` has; the filed "differ by the `g_ij`" leaves it open |
| 2(a) | §10.2 (b) | reworded: the standard class map named (frames `e_j = g_ij·e_i`), the reading under which "one chart per point realises every line bundle" |
| 3(a) | §10.4, degrees | reworded: `g_(vη)` is the frame at `η` divided by the frame at `v`, "the generic frame read in the frame at `v`" as filed |
