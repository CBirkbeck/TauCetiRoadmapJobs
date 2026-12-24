# Repair report: FIX-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary~3

One review (REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary~2, of the design head 420f388):
two findings F01–F02, two small corrections C01–C02 and one format note N01. Both findings were
verified and applied; the small corrections and the note were verified and applied (C01 with a more
exact locator than the one proposed, C02 with a route of my own). Files changed:
`packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/design/README.md`, `design/plan.json`,
`sources.toml`. The design has no `Suggested.lean`, so no Lean was elaborated and no `#check` file
was needed.

## F01 (P2) — applied

Summary: "it is flow invariant exactly when s = s′, as for the BMS measure" → "when it is not zero,
it is flow invariant exactly when s = s′, and the BMS measure … is flow invariant". 2.6 *Flow*:
"exactly when `s = s′`" → "when `s = s′` …, and, when `m_{μ,ν} ≠ 0`, only then". New fifth Check of
2.6: the reviewer's instance, as a negative control.

Evidence: the identity `(g^τ)_* m_{μ,ν} = e^{(s′ − s)τ} m_{μ,ν}` is right, so `m = 0` is invariant for
all `s, s′`. Instance recomputed: with the 2.4 convention `ν_y = e^{sβ_ξ(x, y)} ν_x` and
`β_∞(x, y) = log(Im y/Im x)` (1.1, second Check), `μ_x = δ_∞` has dimension `0` and `ν_x = (Im x) δ_∞`
dimension `1`; `z ↦ z + 1` fixes `∞` and `Im`, so both are invariant under it; `μ_i × ν_i = δ_{(∞,∞)}`,
and `(∞, ∞) ∉ ∂²X`, so `m_{μ,ν} = 0`. Other occurrences searched (`flow invariant`, `exactly when s`):
the third Check of 2.6 (on `ℝ`, `m = e^{(s₁ − s₂)a} da ≠ 0`) and the plan's `flow_flip` test (s = s′)
were already right; the plan's `productMeasure_flow` now carries the same clause.

## F02 (P2) — applied

7.2 *Kleiner–Leeb's terms*: "KL97's Weyl sectors with tip `p` … are the Weyl sectors defined here
when `p` is special" → KL97's sectors at `p` correspond to all faces of the spherical complex at `p`;
at a special `p`, ours are those of theirs whose boundary at infinity is a chamber. The second Check
gains the ray `[0, ∞) × {0}`.

Evidence: KL97, §4.1.1, pp. 149–150 (KL97 lines 1333–1351): Weyl polyhedron = intersection of
half-apartments; Weyl sector with tip `p` = Weyl polyhedron of `(E, W(p))`, and these sectors
match the faces of the spherical Coxeter complex `(S_p E, W(p))`. With the reflections in the axes of
`ℝ²` and `p = 0`, the ray is `{x ≥ 0} ∩ {y ≥ 0} ∩ {y ≤ 0}`, a KL97 sector over a vertex. The corrected
statement holds under either reading of KL97 (all Weyl polyhedra of `(E, W(p))`, or only the cones over
faces): a Weyl polyhedron of `(E, W(p))` is a cone `p + C`, `C` an intersection of half-spaces bounded
by linear walls when `p` is special; if `∂_∞(p + C)` is a chamber `w∂Δ`, then `C = wΔ`, and
`p + wΔ = g(p + Δ)` for `g ∈ W(p)` with linear part `w` (it exists since the linear parts of `W(p)`
generate `W` at a special point); conversely `y + Δ` at a special `y` is bounded by walls through `y`.
Other occurrences: the fourth Check (non-special `1/4`) and the Scope sentence are consistent and
unchanged; the plan's `kl_terms` and `quadrant` entries now say the same.

## Small corrections and the format note

All verified; none disputed.

- C01, applied with a more exact locator: the poset of spherical cosets is defined in Dav08 §7.1 on
  p. 125 (Dav08 lines 5206–5239: running head "THE COMPLEX Σ 125", heading "The Poset of Spherical
  Cosets", equation (7.1)), and `Σ(W, S)` as its realization in §7.2 on p. 126 (lines 5249–5282). The
  review's "§7.2, p. 126" covers only the second half, so 6.4 now reads "(Dav08, §7.1, p. 125, for the
  poset, and §7.2, p. 126, for its realization)", and the manifest locator "§7.2 (pp. 125-126)" reads
  "§7.1 (p. 125), §7.2 (p. 126)". This also answers the review's "Not verifiable" question on p. 125.
- C02, applied with my own route (the review's sketch, "the unipotent part gives the same limit for
  `g^{−n}x`", needs the structure of `g` on `V⁺_g` that it does not state). Converse of the
  attracting-fixed-point item of 3.1: nonarchimedean `K`: `‖g^{±n}‖ ≤ C|λ₁|^{±n}` on `V⁺_g` (binomial
  coefficients have absolute value at most `1`), so the powers are uniformly bi-Lipschitz on `ℙ(V⁺_g)`
  and shrink no neighbourhood; `ℝ` or `ℂ`: a `g`-stable `P ⊆ V⁺_g` through `v` with `dim P/Kv` equal to
  `1` (or `2` for a non-real pair over `ℝ`) on which `g` is, up to a scalar, `y ↦ ζy` with `|ζ| = 1`, a
  plane rotation, or the unipotent of the existing Check. Same pattern in the forward half of the
  route: "the spectral radius … (Mathlib `spectralRadius`)" only sees eigenvalues in `K`, so it gives
  no decay over `ℝ` (a rotation block has empty real spectrum); it now says that every eigenvalue in
  `K̄` of `g` on `V^<_g` has modulus `< |λ₁|`, so `‖gⁿ‖ = o(|λ₁|ⁿ)` there, by Gelfand's formula over
  `ℂ` (after extending scalars from `ℝ`) and the Jordan form over a splitting field when `K` is
  nonarchimedean.
  The adversarial pass on this item found a false case: for a trivially valued `K` (complete and
  nonarchimedean, so admitted by 3.1), `ℙ(V)` is discrete, every fixed point is attracting, and nothing
  is proximal (`diag(2, 1)` over `ℚ` with the trivial absolute value). The item now begins "If the
  absolute value of `K` is nontrivial", with this instance as a new last Check. The definitions are
  unchanged, and every local field of the filed text has a nontrivial absolute value.
- N01, applied: `V⁺_g` is now introduced as the subspace that becomes, over `K̄`, the sum of the
  generalized eigenspaces for the eigenvalues of modulus `|λ₁(g)|`, defined over `K` as `ker f(g)`,
  where `f` is the product of the irreducible factors of the characteristic polynomial whose roots have
  that modulus (one modulus per factor, since conjugate roots have the same absolute value). This
  works for inseparable factors too, where the Galois-fixed field would only be the perfect closure.
  Then "proximal exactly when `dim V⁺_g = 1`".

## Checks

Dependency check (`gate --candidate … --only NonpositiveCurvatureAndDiscreteGroupsDictionary`):

```text
candidate: NonpositiveCurvatureAndDiscreteGroupsDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 495 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections …`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (#6376 at 46f2fb3); GromovHyperbolicGroups (#7168 at b78d487); LatticesInLieGroups (#7217 at 6d68aca)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The process-residue scan of the README
returns no hit. No *Needs:* line changed: the new Checks use only sections each section already needs
(2.6: 1.1 and 2.4; 3.1: nothing new; 7.2: 5.5).

## Adversarial pass on the changed and added statements

| Statement | Instances | Values on each side | Result | Change |
|---|---|---|---|---|
| 2.6 flow identity and the new "only then when `m ≠ 0`" | `ℝ`, `μ_x = e^{s₁x}δ_{+∞}`, `ν_x = e^{−s₂x}δ_{−∞}`; `ℍ²`, `δ_∞` and `(Im x)δ_∞`; BMS (`s = s′ = δ`) | `m = e^{(s₁ − s₂)a}da`, image under `a ↦ a + τ` has density `e^{(s₁ − s₂)(a − τ)} = e^{(s₂ − s₁)τ}·e^{(s₁ − s₂)a}`, so invariant iff `s₁ = s₂`; `m = 0`, invariant with `s = 0`, `s′ = 1`; factor `e^0 = 1` | equivalence holds for `m ≠ 0`; fails for `m = 0` | F01 |
| Summary, *Conformal measures* | as above | as above | now agrees with 2.6 | F01 |
| New 2.6 Check (zero measure) | `x = i`, `x = 2i + 3`, `γ = z + 1` | `ν_{2i+3}/ν_i = 2 = e^{β_∞(i, 2i + 3)} = e^{log 2}`; `γ_*ν_i = δ_∞ = ν_{i+1}` since `Im(i + 1) = 1`; `μ_i × ν_i` gives mass `1·1` to `(∞, ∞) ∉ ∂²X` | `m = 0` | added |
| 7.2 KL97 comparison at a special tip | `ℝ²`, reflections in the axes, `p = 0`; type `Ã₂` at a special vertex; tree, `W_aff = {±x + 2n}` at a vertex `n` | KL97 polyhedra at `0`: `ℝ²`, 4 half-planes, 2 axes, 4 quadrants, 4 half-axes, `{0}`; chamber at infinity only for the 4 quadrants = `0 + wΔ`, `w` in the 4-element `W`. `Ã₂`: three walls through `p`, `6` cones of angle `π/3` = `|S₃|` sectors here. Tree: `[n, ∞)`, `(−∞, n]`, `{n}`, `ℝ`; one-point boundary only for the two rays | identification holds after the restriction to chamber boundary; the ray `[0, ∞) × {0}` excluded | F02 |
| 7.2 at a non-special tip (unchanged fourth Check) | walls `(1/2)ℤ`, `p = 1/4` | `W(1/4) = {1}`, only polyhedron `ℝ`, boundary `{±∞}`, not one chamber; sectors here `[1/4, ∞)`, `(−∞, 1/4]` | consistent with "when `p` is special" | none |
| "every point is special when `T = V`" | `p ∈ E`, linear reflection `r` | `x ↦ r(x − p) + p = r(x) + (p − r(p))`, translation part `p − r(p) ∈ V = T` | holds | none |
| 3.1 `V⁺_g = ker f(g)` and "proximal iff `dim V⁺_g = 1`" | `diag(2, 2, 1/4)`; `diag(3/2) ⊕ [[1, −1], [1, 1]]`; rotation `R_θ`, `θ ∉ πℤ`; `diag(p, 1)` over `ℚ_p`; companion of `X^p − t` over `𝔽_p((t))` | `f = (X − 2)²`, dim `2`, not proximal; `f = X − 3/2`, dim `1`, proximal; `f = X² − 2cos θ X + 1`, dim `2`, not proximal; moduli `1/p`, `1`, `f = X − 1`, `V⁺ = ℚ_p e₂`; one root `t^{1/p}`, `f = X^p − t`, dim `p ≥ 2`, not proximal (unique eigenvalue, not simple) | agrees with every Check of 3.1 | N01 |
| 3.1 forward route | `diag(2, 1)`; `diag(2) ⊕ R_θ` over `ℝ` | `[x : y] ↦ [2ⁿx : y]`; real spectrum of `R_θ` empty, so Mathlib's real spectral radius is `0`, true modulus `1 < 2`, `‖R_θⁿ‖ = 1 = o(2ⁿ)` | decay needs the moduli in `K̄` | C02 |
| 3.1 converse, `ℝ`/`ℂ` | `diag(1, e^{iθ})` over `ℂ`; `diag(1, −1)`, `diag(1) ⊕ R_θ`, `[[1, 1], [0, 1]]` over `ℝ` | `[1 : y] ↦ [1 : e^{inθ}y]`, `|y|` fixed; `[1 : (−1)ⁿy]`; `[1 : R_{nθ}y]`, `|y|` fixed; `uⁿ[−n : 1] = [0 : 1]` with `[−n : 1] = [1 : −1/n] → [1 : 0]` | no neighbourhood converges uniformly | C02 |
| 3.1 converse, nonarchimedean | `u = [[1, 1], [0, 1]]` over `ℚ_p` | `uⁿ = [[1, n], [0, 1]]`, `|n|_p ≤ 1`, `‖u^{±n}‖ = 1`, so `u` is an isometry of `ℙ¹(ℚ_p)` for `‖x ∧ y‖/(‖x‖‖y‖)`; moduli `1, 1`, not proximal | consistent | C02 |
| 3.1 "proximal iff attracting" for trivially valued `K` | `ℚ` with `|·| = 1` on `ℚ^×`, `diag(2, 1)` | moduli `1 = 1`, not proximal; `ℙ(ℚ²)` discrete, `U = {[e₁]}`, `gⁿ(U) = U` | false without "nontrivial" | hypothesis added; new Check |
| 6.4 Davis locator | Dav08 printed pp. 125, 126 | poset (7.1) under "THE COMPLEX Σ 125", §7.1; §7.2 heading and `Σ` under "126 CHAPTER SEVEN" | split locator | C01 |

## Notes for the maintainer

- No name another roadmap cites changed: no section id, heading or Lean name was added, removed or
  renamed. The planned additions to RealSemisimpleLieGroups (Layer 2, expected §2.6; Layer 5, expected
  §5.8) and the plan's `gaps` entries are unchanged.
- The attracting-fixed-point item of 3.1 now assumes a nontrivial absolute value. The comparison with
  HigherTeichmullerTheoryDictionary §4.2 is over `ℝ` and is unaffected.
- Ownership against open pull requests: this round adds no construction (only qualifications, routes,
  Checks and a locator), so nothing new needed an owner search. No source was fetched, and nothing was
  added to `needs-references.toml`.
- Suspicious text in the review: none.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Bowen–Margulis–Sullivan measure | §2.6 (with the Summary) | same: the filed "invariant under the geodesic flow" is for `m = m_{μ,μ}`, still stated; the general `m_{μ,ν}` equivalence (beyond the filed text) now needs `m_{μ,ν} ≠ 0` (F01) |
| Proximal element | §3.1 | same: definitions unchanged; the matrix comparison with attracting fixed points (beyond the filed text, which asks for attracting fixed points only on `G/P`) now assumes a nontrivial absolute value, which every local field of the filed text has (C02); `V⁺_g` reworded (N01) |
| Davis realization of a building | §6.4 | same; Davis locator split into §7.1, p. 125 and §7.2, p. 126 (C01) |
| Weyl sector | §7.2 | same: definition and both filed Checks unchanged; the comparison with KL97 (beyond the filed text) corrected (F02), and the second filed Check gains the KL97 ray at `0` |

## Beyond the filed text

Added in this round: the zero-measure Check of 2.6; the nontrivial-absolute-value hypothesis of the
attracting-fixed-point item of 3.1 and its trivial-absolute-value Check; the closing argument of that
item's route; the KL97 ray at `0` in the second Check of 7.2; the locator Dav08 §7.1, p. 125.

## Doubts about the filed text

None new.
