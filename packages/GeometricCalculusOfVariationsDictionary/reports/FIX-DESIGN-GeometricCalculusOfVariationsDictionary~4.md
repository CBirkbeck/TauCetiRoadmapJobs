# FIX-DESIGN-GeometricCalculusOfVariationsDictionary~4

Repair of the review REV-DESIGN-GeometricCalculusOfVariationsDictionary~3 (one finding, F01; small
corrections C01; format notes N01, N02). Files changed: `packages/GeometricCalculusOfVariationsDictionary/design/README.md`
and `packages/GeometricCalculusOfVariationsDictionary/design/plan.json`; `sources.toml` unchanged
(no new source).

## F01 (P2) — applied

Verified. The pinned `LipschitzOnWith.extend_real` (Mathlib `Topology/MetricSpace/Lipschitz.lean`,
line 310) extends one real-valued function; `extend_pi` keeps the constant only for the sup norm,
and `extend_finite_dimension` (`Analysis/Normed/Module/FiniteDimension.lean`, line 211) has a
constant that depends on the space. Neither pinned library has Kirszbraun's theorem (grep of both
trees: no match). DeLellisSpadaro2011 says the same in the proof of Lemma 1.8 (line 527: the easy
extension gives √n Lip(f)). I recomputed the reviewer's instance (rows below). The cone formula
(1.10) (DeLellisSpadaro2011 lines 541–561) works for Q = 1 as it stands, because the splitting
case of Proposition 1.6 cannot occur with a single sheet.

Old → new, 1.3: the route ended "for Q = 1, componentwise extension by Mathlib
`LipschitzOnWith.extend_real`". It now ends: "for Q = 1 the cone extension (1.10) … applies as it
stands …, constants independent of n, Kirszbraun not needed; componentwise extension … gives only
√n Lip(f) and no sup bound". I added the instance as a new last Check of 1.3 and dropped the
lemma from the Needs line of 1.3, from the 1.3 entry of Layer 1's Dependencies and from the plan's
prerequisites of 1.3.

The same pattern appears in one other place. The Mathlib entry of the supplier contracts now says
what the lemma does: real-valued McShane extension in the extrinsic form of 3.2, whose route
("extends with the same bounds by McShane's formula followed by truncation at ±1") is exactly this
lemma. So `LipschitzOnWith.extend_real` now stands on the Needs line of 3.2 and in the plan's
prerequisites of 3.2. In the plan, the `lipschitzExtension` API line of 1.3 now says that C does
not depend on n, and the plan's tests of 1.3 gain a "componentwise extension" non-example. Nothing
else in the roadmap uses Lipschitz extension into ℝⁿ: I grepped "extension", "extends", "McShane"
and "componentwise".

## Small corrections and format notes

C01, N01 and N02 are applied, as follows. None is disputed.

- **C01.** Added §3.2 and GeometricCurrents §§G6.1 and G6.7 to the Needs line of 4.1, to the 4.1
  entry of Layer 4's Dependencies, and to the plan's prerequisites of 4.1. §G6.1 is added beside
  the §G6.7 the note names because 4.1 also allows G = ℤ, whose cycles have the associated
  varifold of §G6.1. §3.2 needs nothing from Layer 4, so this makes no cycle; the section check
  confirms it.
  - The same pattern appears in two other places. 4.2 takes 𝐅(|T|, V) of a mod-2 cycle, so I added
    GeometricCurrents §G6.7 to it. 4.4 takes varifold limits of |Φ_j(x_j)|, so I added
    GeometricCurrents §§G6.1 and G6.7 to it. Each change went to the Needs line, the Dependencies
    and the plan.
- **N01.** The first Check of 6.2 now reads: along u ∘ Ψ_t, the convention of 6.2, the first inner
  variation is the outer one along ⟨ξ, ∇u⟩, and along −⟨ξ, ∇u⟩ under u ∘ Ψ_t⁻¹ (the second Check
  of 6.1). It vanishes because ∫⟨∇u, ∇φ⟩ = −∫ φ Δu = 0. The plan's test was updated to match.
- **N02.** 3.2 now defines 𝐅 on S, T ∈ 𝐈_n(M; G), "of the dimension of the varifolds above",
  instead of 𝐈_k(M; G), and its metric bullet says 𝐈_n(M; G). Every other use of 𝐅 in the roadmap
  is on n-cycles (3.3–3.5, 4.1, 4.2; grep of "𝐅"). The plan's statement of 3.2 now says
  "n-currents".

## Adversarial pass on the changed text

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 1.3 route, Q = 1 cone extension | h Lipschitz on ∂B₁ → ℝⁿ, P = h(x₀), f(x) = \|x\| h(x/\|x\|) + (1 − \|x\|)P | on ∂B_r: \|f(rθ) − f(rφ)\| = r\|h(θ) − h(φ)\| ≤ Lip(h)\|rθ − rφ\|; radial derivative h(θ) − P with \|h(θ) − h(x₀)\| ≤ 2 Lip(h); for s ≤ r, s\|θ − φ\| ≤ \|rθ − sφ\| since \|rθ − sφ\|² − s²\|θ − φ\|² = (r − s)(r + s − 2s cos α) ≥ (r − s)²; so Lip(f) ≤ 3 Lip(h); \|f(x) − P′\| ≤ \|x\| max\|h − P′\| + (1 − \|x\|)\|P − P′\| ≤ max_{∂B₁}\|h − P′\| | constants 3 and 1, independent of n (the source's 6(Q*)² and 2Q at Q* = 1 are larger, so they hold too) | route replaced |
| 1.3 new Check (componentwise extension) | Q = 1, B = {0, …, n} ⊆ ℝ, f(k) = e₁ + ⋯ + e_k | \|f(k) − f(j)\| = √\|k − j\| ≤ \|k − j\|, equality at \|k − j\| = 1: Lip f = 1; f_i = 1_{k ≥ i} is 1-Lipschitz; on (k − 1, k): g_k = x − k + 1 (slope 1), g_i = 1 + min(x − k + 1, k − x) for i < k, g_i = min(x − k + 1, k − x) for i > k (the terms with j < i give x − i + 1 ≥ x − k + 2, never smaller); so \|g′\| = √n a.e.; for x < 0, g_i(x) = f_i(0) + \|x\| = \|x\|, so \|g(x)\| = √n\|x\| → ∞ while sup_B\|f\| = \|f(n)\| = √n | Check true; tests the independence of n | added |
| 1.3 Lipschitz extension statement (unchanged) | n = 1, Q = 1 | McShane gives constant 1 = C | consistent with the new Check (which needs n ≥ 2 to separate) | none |
| 3.2 Needs: McShane in the extrinsic form | f admissible on G_n(M) ⊆ G_n(ℝ^L), \|f\| ≤ 1, Lip ≤ 1 | `extend_real` gives a 1-Lipschitz g on G_n(ℝ^L); max(−1, min(1, g)) is still 1-Lipschitz, has \|·\| ≤ 1, and equals f on G_n(M) | the lemma is the input the route uses | Needs line, plan |
| 3.2 𝐅 on 𝐈_n(M; G) | S = T; S = [[Σ]], T = 0 for a closed hypersurface Σ | 𝐅 = 0; 𝐅 = F([[Σ]]) + ‖\|Σ\|‖(M) ≥ area(Σ) > 0; 𝐅(\|S\|, \|T\|) is defined because \|S\| is an n-varifold, which needs dim S = n | holds; for k ≠ n the varifold term would be undefined | restricted to n |
| 4.1, 4.2, 4.4 Needs | G = ℤ/2 and G = ℤ | \|φ_i(x)\| is §G6.7's varifold for ℤ/2 and §G6.1's for ℤ; 𝐅 is 3.2's; 3.2 cites nothing in Layer 4 | no cycle (section check: 0 findings) | Needs lines, Dependencies, plan |
| 6.2 first Check | u harmonic C², ξ ∈ C_c^∞; n = 1, u = x | u ∘ Ψ_t = u + t⟨ξ, ∇u⟩ + o(t) in C¹, since D(u ∘ Ψ_t) = Du(x + tξ)(I + tDξ) = Du + t(ξᵀD²u + ∇uᵀDξ) + o(t) uniformly; outer variation ∝ ∫⟨∇u, ∇φ⟩ = −∫φΔu = 0; for u = x, φ = ξ, ∫ξ′ = 0 | holds; the sign agrees with the Conventions witness (+∫u′²ξ′ along u ∘ Ψ_t) | sign stated for both conventions |

## Checks

The dependency check showed no UPWARD or CYCLE line:

```
candidate: GeometricCalculusOfVariationsDictionary is not in the merge order yet; checked as if placed after PolyhedralAndCubicalComplexesDictionary (the intake inserts it when its design is accepted)
depcheck: 109 roadmaps, 499 edges, 0 problem(s)
```

The section check found nothing:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HarmonicMapsDictionary (#7289 at 1e55253); PolyhedralAndCubicalComplexesDictionary (#6414 at 03c1044)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round. There is no `Suggested.lean` at the design stage, so
nothing was elaborated.

Newly cited supplier sections, checked on main: GeometricCurrents §G6.1 ("Intrinsic varifolds and
variation", the associated varifold of an integral current) and §G6.7 ("Varifolds of currents
modulo p", the associated varifold of a class rectifiable modulo p). Both exist and state what
4.1, 4.2 and 4.4 use.

## For the maintainer

- No name that other roadmaps cite changed. No section was renumbered, added or deleted.
- The two planned GeometricCurrents additions (constancy modulo p, small fillings modulo p) were
  not touched.
- The plan now lists 122 tests (one added to 1.3 in this round).

## Beyond the filed text

- 1.3: a new Check, the componentwise-extension non-example showing that C(m, Q) does not depend
  on n. The route clause for Q = 1 is the design's own text, not filed text.
- Needs additions: Mathlib `LipschitzOnWith.extend_real` on 3.2; §3.2 and GeometricCurrents
  §§G6.1 and G6.7 on 4.1; §G6.7 on 4.2; §§G6.1 and G6.7 on 4.4.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Q-valued function | 1.3 | same: the filed text and its three Checks are carried; the Lipschitz-extension bullet whose route changed, and the added Check, are the design's additions |
| F-metric in geometric min-max theory | 3.2 | reworded: "integral or mod-two rectifiable cycles" is now explicitly 𝐈_n(M; G), as the filed "finite n-varifolds" already requires (N02) |
| Almgren–Pitts width | 4.1 | same: only the Needs line changed (C01) |
| Almost minimizing varifold | 4.2 | same: only the Needs line changed |
| Min-max minimal hypersurface | 4.4 | same: only the Needs line changed |
| Stationary point under inner variations, Check 1 | 6.2, first Check | corrected: N01. Filed: "its inner variations being outer variations along −⟨ξ, ∇u⟩"; now "along u ∘ Ψ_t, the convention of this section, … along φ = ⟨ξ, ∇u⟩ (along −⟨ξ, ∇u⟩ for the convention u ∘ Ψ_t⁻¹ …)". The filed sign is the one for u ∘ Ψ_t⁻¹; under 6.2's convention u ∘ Ψ_t the direction is +⟨ξ, ∇u⟩ |
