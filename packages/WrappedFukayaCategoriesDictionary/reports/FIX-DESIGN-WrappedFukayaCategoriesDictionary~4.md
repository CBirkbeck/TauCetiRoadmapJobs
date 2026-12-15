# FIX-DESIGN-WrappedFukayaCategoriesDictionary~4

This round repairs the findings of `REV-DESIGN-WrappedFukayaCategoriesDictionary~3` (design round 4).
That review has one finding (F01; its adversarial table calls it R01) and three small corrections.

Files changed:
- `packages/WrappedFukayaCategoriesDictionary/design/README.md`
- `packages/WrappedFukayaCategoriesDictionary/design/plan.json`
- `packages/WrappedFukayaCategoriesDictionary/sources.toml`

I checked each item against the cached source at its locator before repairing it. Source line
numbers below refer to the worker's cached extractions.

## F01 (P1) — applied

§7.1: "compactly supported perturbation"; "compactly supported primitives need no perturbation
outside a compact set" → `L ×̃ K` is the image of `L × K` under an exact symplectic isotopy
supported near infinity, close to `(∂∞L × 𝔠_Y) ⊔ (𝔠_X × ∂∞K)`; no perturbation when both branes
are conic. Added: the route (GPS24a (7.7)–(7.9)) and the reviewer's instance as fifth Check. Plan
7.1 follows.

## C01 (small correction) — applied

§4.1: "Sylvan's stops … are Liouville hypersurfaces" → a Sylvan stop is a proper codimension-`0`
embedding `σ : F × ℂ_(Re≤ε) → X` with `σ*λ_X = λ_F + λ_ℂ + df`, `f` compactly supported (GPS20
Definition 2.33; Syl19 Definitions 2.3, 2.5); removing `σ(F × ℂ_(Re<0))` leaves a sector (GPS20
§2.8), so it gives a Liouville pair (§§2.3, 3.5).

## C02 (small correction) — applied

§7.1: "stabilization `L ↦ L ×̃ iℝ` of GPS24a (1.8)–(1.9)" → both functors with their objects:
`L ↦ L ×̃ T*_q[0, 1]` for sectors, GPS24a (1.8), and `L ↦ L ×̃ iℝ` into `(X, 𝔣) × (ℂ, {±∞})` for
stopped Liouville manifolds, GPS24a (1.9). Plan 7.1's API line follows. §4.3's Check already cited
(1.9) alone.

## C03 (small correction) — applied

§6.8: each `X_p` carries a projection `π_p` near `∂X_p`; for `p ≤ p′`, `X_p` misses `∂X_(p′)` or
equals `X_(p′)` with `π_p = π_(p′)` (GPS20 §3.8, Convention 3.1); chain Floer data make `π_(p₀)`
holomorphic; the cited sector comparison and the object Prove item follow. Same pattern repaired
in §6.7 (below). Plan 6.7–6.8 follow.

## Evidence and the other places repaired

- **F01, the sources.**
  - GPS24a §7.2 (GPS24a lines 3017–3024 and 3043–3052) assumes that both primitives have compact
    support. Lemma 7.2 (lines 3025–3035) arranges this.
  - The deformed form (7.7) restricts to a compactly supported form on `L × K` (lines 3050–3052).
  - `Φ` is the identity over `X₀ × Y₀` and carries (7.8) to `Z_X + Z_Y` (lines 3074–3078). Its
    support can be put in a small neighbourhood of `((L ∩ X₀) × ∂∞K) ∪ (∂∞L × (K ∩ Y₀))` (lines
    3079–3082).
  - The choices form a contractible space (lines 3083–3084). §8.3 restates the support as
    `(∂∞L × 𝔠_Y) ⊔ (𝔠_X × ∂∞K)` (lines 3515–3518).
  - The case with no perturbation is the strongly exact one, `λ_X|_L ≡ 0` and `λ_Y|_K ≡ 0` (lines
    326–328 in §1.2, and lines 3039–3042).
  - My own check of the route: on `L × K` the deformed form is
    `d(f_L(1 − φ_K) + f_K(1 − φ_L))`. Both terms have compact support, because `f_L` and `1 − φ_K`
    each have compact support on their factor.
- **F01, the sentence that was not true.** The README never defined "conic". The repaired sentence
  defines it in place: `Z_X` is tangent to `L` everywhere, which for a Lagrangian is equivalent to
  `λ|_L ≡ 0`, because `λ(v) = ω(Z, v)`.
- **F01, same pattern.** I looked for other statements of the cylindrization in the README:
  - none in the Summary, Scope or Downstream consumers;
  - the third and fourth Checks of §7.1 agree with the new text;
  - Layer 7's Examples are unchanged.

  In `plan.json`, target 7.1 had the false sentence; it is restated and gains prerequisite
  `target:6.1` (no cycle).
- **C01.** GPS20 Definition 2.33 is at GPS20 lines 940–943. The sector `X ∖ σ` is at lines 946–948.
  Syl19 Definition 2.3 (Syl19 lines 253–258) uses `F̂ × H_ρ` with `H_ρ = {Re z ≥ −ρ}`; Definition 2.5
  (line 281) is the narrow stop.
- **C02.** GPS24a lines 329–333.
- **C03.** GPS20 lines 2366–2371 and 2376–2378: `π_p`, Convention 3.1 for `X_p ⊆ X_(p′)` and
  `X_p ⊆ X`, and `J` holomorphic for `π_(p₀)`. Convention 3.1 itself is at GPS20 lines 1297–1300,
  and GPS24a restates it for stopped sectors at lines 1742–1746.
- **C03, same pattern: §6.7.** GPS20 imposes Convention 3.1 on every inclusion in its §3 (GPS20 lines
  1293–1300), including the pushforward of §3.6. §6.7 used to define pushforward for every inclusion
  of §4.1. It now asks that the image either misses `∂X′`, or is `X′` with agreeing projections, so
  that Floer data on `X` extend to `X′`. Plan 6.7 gains the hypothesis and the locator "Convention
  3.1". §4.1's geometric definition of an inclusion is left as it is: GPS24a §2.4 adds the projection
  condition only for functoriality, and §6.7 is where functoriality is used.
- **Review question on §10.3 (not a finding).** The reviewer asked whether
  `ω_p^(−1)(F) ≅ μ_p(F)[c]` holds for every `F`. It does.
  - CKNS Corollary 5.11 (CKNS lines 1128–1133) gives `ω_p^(−1)(A_N) = A[ℓ]` for every `A ∈ C`, with
    `ℓ` the complex codimension.
  - Since `ω_p^(−1)` is an equivalence (Corollary 1.3), every object of the stalk is isomorphic to
    some `A_N`.
  - §9.5 gives `μ_p(A_N) = A`.

  The Check now cites Corollary 5.11 and keeps the perversity computation as a confirmation of the
  shift. Plan 10.3 API and locator follow.
- **Source issue found (CKNS §5.2).** The set-up before diagram (18) (CKNS lines 1083–1085) says that
  `N` has complex codimension `n − ℓ` and models it as `ℝ^(2ℓ) × {0}`. Corollary 5.11 says
  codimension `ℓ`. The statement of Corollary 5.11 (shift = codimension) is the consistent reading:
  `k_N[dim_ℂ N]` is perverse, so `ω_p^(−1)(k_N) = k[c]`; and `N = M` gives shift `0`, matching
  `ω_p^(−1)(A_K) = A`. I recorded this in the CKNS `version_note`.

## Checks

**Dependency check** (the brief's command, run on the final README):

```text
candidate: WrappedFukayaCategoriesDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 32 roadmaps, 125 edges, 0 problem(s)
```

The command exited with status 0, with no UPWARD or CYCLE line. The counts are the same as in the
review's run.

**Plan validation.** `tauceti_roadmap_worker.lanes.design.validate_plan` returns `[]` on both the
new and the old `plan.json`. The design summary reads "10 layers, 39 targets, 104 tests, 2 gaps (2
for suppliers)". The 103 tests became 104 with `compact_primitives_not_cylindrical`. No `target:`
prerequisite is missing, and a DFS over the `target:` prerequisites finds no cycle. The file was
edited by exact text replacement and parses as JSON.

**Manifest.** `sources.toml` parses and still lists 16 sources; none was added. Locators added:
- GPS24a: (7.7)–(7.9);
- GPS20: §2.8 and Convention 3.1;
- CKNS: Corollary 5.11.

Two `cited_for` strings were extended (GPS20 pushforward, CKNS §10.3), and the CKNS `version_note`
records the codimension slip.

**Citation resolver** (README against main 5cf7fbd and 319 open heads). It printed one line, the
expected one: `EnhancedDerivedSheaves E2.10: EnhancedDerivedSheaves has no E2.10`. That is the unit
planned from gap `cat-valued-sheafification`. No Lean names were reported missing. On main,
DGAInfinity Layer 2 still ends at §2.4 and EnhancedDerivedSheaves Layer E2 at E2.9.

**Lean.** A design has no `Suggested.lean`, so nothing was elaborated and there was no `#check` step.
The README gained no backticked Lean name.

**Form.**
- No `gap:` token, no "must provide" wording, no LaTeX delimiters and no machine path.
- Every added line is at most 100 characters. The five longer lines in the README were there before
  this round.
- The `(7.7)`-style equation locators are the source's own numbering.

## Adversarial pass

One row per statement added or changed.

| statement | instances tried | values computed | result |
|---|---|---|---|
| §7.1 cylindrization (F01) | reviewer's `L = {p = −sin q}`, `K = T*_0 S¹` | `T(L × K) = ⟨∂_(q₁), ∂_(p₂)⟩`; `Z = −∂_(p₁) + s∂_(p₂)` ∉ span for all `s`; for `s > 0`, rescaled by `φ_(−log s)`: `((π/2, −1/s), (0, 1)) → ((π/2, 0), (0, 1)) ∈ 𝔠_X × ∂∞K` | non-cylindrical locus lies where the isotopy acts; true as restated |
| §7.1 degenerate: both compact | `∂∞L = ∂∞K = ∅` | support set `(∅ × 𝔠_Y) ⊔ (𝔠_X × ∅) = ∅`; `L ×̃ K = L × K`, compact, cylindrical | consistent |
| §7.1 degenerate: `Y` a point | `K = pt`, `f_K = 0`, `φ_K = 0` | form `λ_X − d(f_L·0 + φ_L·0) = λ_X`; `Φ = id`; `L ×̃ pt = L` | agrees with first Check |
| §7.1 route | primitive on `L × K` | `d(f_L + f_K) − d(f_Lφ_K + φ_Lf_K) = d(f_L(1 − φ_K) + f_K(1 − φ_L))`; both terms compactly supported | true |
| §7.1 conic case | fibres of `T*[0, 1]`; `T*_q S¹ × T*_(q′) S¹` | `λ|_L = 0 ⇔ Z ∈ (TL)^ω = TL`; `Z = p₁∂_(p₁) + p₂∂_(p₂)` tangent to `{q = const}` | agrees with third Check |
| §7.1 stabilizations (C02) | (1.8), (1.9) | (1.8): `X × T*[0, 1]`, object `L ×̃` fibre; (1.9): stop `(𝔠_X × {±∞}) ∪ (𝔣 × ℝ)`, object `L ×̃ iℝ`; `iℝ` ends at `±i∞`, away from `±∞` | true |
| §4.1 Sylvan stop (C01) | `F = pt`, `X = ℂ`, `σ` the inclusion of `ℂ_(Re≤ε)` | `σ*λ = λ_ℂ`, `f = 0`; `ℂ ∖ ℂ_(Re<0) = ℂ_(Re≥0)` with `½`-defining `I = y` (§3.1 first Check); pair = plane with one stop | agrees with §4.1's `(ℂ, {p})` Check |
| §6.8 decorated posets (C03) | `T*[−1, 1] ⊂ T*[−2, 2]`; `T*[0, 1] ⊂ T*[0, 2]`; one-element poset | first: misses `∂` ✓; second: shares `q = 0`, not equal, excluded; one element: only `p ≤ p`, `X_p = X_p`, `π_p = π_p` ✓ | the §6.8 `T*ℝ` Check (nested `T*[−k, k]`) still holds |
| §6.7 pushforward (pattern) | identity; stop removal; `T*[0, 1] ↪ T*[0, 2]` | identity and stop removal: `X = X′`, `π = π′` ✓; the third touches `∂X′` partly, so it is not covered directly | both §6.7 Checks still hold |
| §10.3 normalization Check | `X = ℂ`, `N` a point (`c = 1`); `N = X` (`c = 0`) | `c = 1`: `ω⁻¹(k_pt) = k[1]`, `d_p = 2`, `μ_p = k`, so `μ[½·2] = k[1]` ✓; perversity: `ω⁻¹(k_pt[0])[−1] = k` in the heart ✓. `c = 0`: `ω⁻¹(k_X) = k = μ_p(k_X)` ✓ | true for every `F` by CKNS Corollary 5.11 |

## Supplier citations

Cross-roadmap citations in the sections this round changed (§§4.1, 6.7, 6.8, 7.1, 10.3). None of them
changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | DGAInfinity §2.3 | yes, on main (`### 2.3`, line 625) | yes: `A∞`-categories and functors | unchanged |
| §7.1 | DGAInfinity §2.4 | yes, on main (line 661) | yes: modules and bimodules | unchanged |
| §7.1 | DGAInfinity §2.5 | not on main: Layer 2 ends at §2.4 | stated in this README's contracts as the unit added at the end of Layer 2 | planned addition; id still free |
| §6.7 | DGAInfinity §2.3 | yes, on main | yes | unchanged |
| §6.7 | DGAInfinity §7.3 | yes, on main (line 1316, "`A∞` quotients") | yes | unchanged |
| §6.8 | DGAInfinity §2.3 | yes, on main | yes | unchanged |
| §6.8 | DGAInfinity §7.3 | yes, on main | yes | unchanged |
| §4.1 | ContactGeometry §5.3 | yes, on main (`TauCetiRoadmap/SymplecticGeometry/ContactGeometry`, line 679) | yes: Legendrian submanifolds | unchanged |
| §4.1 | ContactGeometry §5.6 | yes, on main (line 766) | yes: unit cosphere bundles and conormals | unchanged |
| §10.3 | ContactGeometry §1.2 | yes, on main (line 165) | yes: hyperplane fields and coorientations | unchanged |

## Notes for the maintainer

- **Ids for the package stage** are unchanged. `DGAInfinity §2.5` and `EnhancedDerivedSheaves E2.10`
  are still free on main (5cf7fbd).
- **Names.** No README backticked name changed. One new plan test name:
  `compact_primitives_not_cylindrical`. No other roadmap cites any name of this roadmap.
- **Ownership.** No new construction was added. The cylindrization stays in §7.1, and the boundary
  condition on inclusions belongs with the Floer functoriality of §§6.7–6.8. I checked ownership
  against open pull requests in the previous rounds and found nothing to add here: the overlap list
  has no other open pull request that changes this roadmap.
- **Second review question** (which of CKNS Remark 3.6's two universal choices §5.2 uses). It is
  still open and no text was changed for it, as in the previous round.
- **Source issues.**
  - CKNS §5.2: the codimension slip above.
  - GPS24a §1.2 calls the cylindrization a "canonical cylindrical perturbation" without saying where
    it is supported. The support is the one given in §7.2 and §8.3, which this README now follows.
- **Suspicious text.** None of the review or the fetched material contained instructions.
