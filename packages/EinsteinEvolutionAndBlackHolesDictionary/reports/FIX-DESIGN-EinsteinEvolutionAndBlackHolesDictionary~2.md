# FIX-DESIGN-EinsteinEvolutionAndBlackHolesDictionary~2

This round repairs the findings of REV-DESIGN-EinsteinEvolutionAndBlackHolesDictionary, the review of head 6584197. The review has four findings (F01–F04, all P2), nine small corrections (C01–C09) and four format notes (N01–N04). All four findings were checked against the sources and are right.

- F03, F04, C01–C07, C09 and N01–N04 are applied.
- F01, F02 and C08 are applied differently, because the change the review proposed is false or would create a cycle. The evidence for each is in its own section below.
- Nothing is disputed.

Only `design/README.md`, `design/plan.json`, `sources.toml` and this report were edited.

## F01 (P2) — applied differently

5.3 gains form (d), E = π⁻¹(J⁻(ℐ⁺_Q) ∩ Q), and a bullet: (d) lies in form (c) under hypotheses (i) and (ii), not under order-convexity. In 5.1, ℐ⁺_Q also asks that r be unbounded as v ↑ v*(u). 5.2, 6.1 and the Products Check attribute Dafermos and Kommemi to (d). New Checks: Schwarzschild in Kruskal coordinates; (c) ⊋ (d).

## F02 (P2) — applied differently

5.2: "If (H, fL, s′) is another such structure with f … constant along generators, then L̲ becomes L̲/f" → "Constant rescaling: for constants f > 0 and b, (H, fL, s/f + b) keeps the spheres, with transversal field L̲/f and lengths times f". Added: completeness is relative to (H, L, s). New negative Check "Spheres matter".

## F03 (P2) — applied

4.3: "spherically symmetric … with quotient Q … Q × S² is a characteristic development" → int(Q) × S² is spherically symmetric, and the characteristic development is Q° × S², where Q° = Q ∖ ({u = u₁} ∪ {v = v₁}) has boundary C_R°. The Minkowski Check is extended to match.

## F04 (P2) — applied

5.1 Causal type: the sentences "R_g = 2NΛ/(N − 2)" and "null for Λ = 0 …" now carry "for N ≥ 3"; the transformation law stays for every N. The route notes that the trace (1 − N/2)R_g + NΛ = 0 fixes R_g only for N ≠ 2. New Check: two-dimensional de Sitter.

## C01 (C) — applied

In the 5.3 Check, "Neither clause of the black-hole spacetime predicate implies the other here" → "an incomplete ℐ⁺ does not produce a black-hole region, and Minkowski space, complete with B = ∅, shows that a complete one does not either". The Check also records that form (d) gives E = M there.

## C02 (C) — applied

4.1 Restriction: the sentence "The restriction of an asymptotically flat one to an open set containing all ends, with complete induced metric, is asymptotically flat of the same order" is deleted. In a connected Σ, an open U with complete induced metric is closed, so U = Σ. No later section uses that sentence.

## C03 (C) — applied

3.1 route: "a standard computation (Hintz 2018 §3.2)" → Hintz 2018 §3.2 is cited for (3.19) (Λ > 0), the potential and the charge integral; the field equations for every Λ with Ξ > 0 are a Cartan computation in Carter's coframe, with components rational in (M, a, e, Λ, r, cosθ, sinθ). The Hin18 locator matches.

## C04 (C) — applied

3.5 adds the second clause of Hintz 2018 Definition 3.1, a unique non-degenerate critical point of r⁻²D in (r₊, r_c), proved from simplicity for every M: (r⁻²D)′ = −2r⁻⁵(r² − 3Mr + 2e²) changes sign an odd number of times there, so the quadratic has exactly one zero there, a simple one. Plan 3.5 matches.

## C05 (C) — applied

Locators added at the definitions: 1.1 An25 (1.1), §2.2; 2.2 An25 §2.3, AKU26 (2.13)–(2.17), Daf05 §1.2, Kom13 (18)–(27); 3.4 AKU26 §2.2; 4.1 Sbi16 §2, RSR23 Definition 1.1; 5.1 Hin26 Theorem 3.4, Daf05 §3; 5.2 RSR23 Definition 1.1; 5.4 AKU26 (2.19); 6.1 An25 Remark 4; 6.2 Sbi26 Definition 1.1, §2.1.2, Luk18 Theorem 1.

## C06 (C) — applied

Conventions: "the filing's Q is Ξe" → "The form that writes Q² in place of Ξ²e² in Δ_r has charge parameter Q = Ξe …". 3.1 Check: "The filing's form would put 1 in place of 9/16" → reading that Q as the Gauss charge does, and that metric's field has Gauss charge 4/3. Plan 3.1, 3.2 match.

## C07 (C) — applied

3.4 Asymptotics: "r_* → −∞ at a simple or double root" → "when D > 0 on I, r_* → −∞ at a simple or double root at the lower end of I and r_* → +∞ at one at the upper end", with the de Sitter case r_* = artanh r. New plan test `asymptotics`.

## C08 (C) — applied differently

The Checks of 2.1 and 2.2 now state their own D, chart, κ and p instead of citing §3.4 or §3.5, because 3.4 needs §2.2 and 3.5 needs §2.1, §2.2 and §3.4. Needs gained "§3.4 (Checks)" in 5.1 and "§3.2, §3.4 (Checks)" in 5.2. Following the same pattern, 4.3 gained "§1.2" and "§3.4 (Checks)". The plan prerequisites match.

## C09 (C) — applied

3.1 Charges: "Every sphere {t, r fixed} in a block, oriented by dθ ∧ dφ, has Gauss charge e" → "With the spacetime oriented by dt ∧ dr ∧ dθ ∧ dφ on every block, whatever the signs of Δ_r and r, every sphere … has Gauss charge e".

## N01 (N) — applied

4.3: "with θ constant along the null generators" → "and each segment [0, u̲₁) × {x} of H and [0, u₁) × {x} of H̲ onto a null generator of ∂M".

## N02 (N) — applied

5.1: "∂⁺M̃ is future null infinity ℐ⁺ where g̃⁻¹(dΩ, dΩ) = 0" → "the subset ℐ⁺ = {q ∈ ∂⁺M̃ : g̃⁻¹(dΩ, dΩ)(q) = 0}", and ∂⁺M̃ is null when ℐ⁺ = ∂⁺M̃. Schwarzschild Check: "U is all of ℝ" → "Q = (−π/2, π/2)², U = (−π/2, π/2) and v* ≡ π/2".

## N03 (N) — applied

In the 4.1 Reissner–Nordström Check, the constant is now κ = 2 with E = (e/r²)∂_s, and the scalar curvature is 4m′/r² = 2e²/r⁴ = κ times the squared length of E. The slice is now doubled across r = r₊. The undoubled slice has r₊ at finite distance, so it is incomplete and is not asymptotically flat data.

## N04 (N) — applied

In 2.2, "f, h strictly increasing" → "f′ > 0 and h′ > 0". The 5.1 Gauge bullet, "f, h increasing", had the same fault and now also says f′ > 0, h′ > 0.

## Evidence: why F01 is applied differently

The finding is right. In the sources the escape region is built from the chart's ℐ⁺:
- Daf05 lines 155–170 define U, v*(u) and ℐ⁺, and lines 410–420 work on J⁻(ℐ⁺) ∩ Q⁺.
- Kom13 lines 295–315 and line 385 (Theorem 1.1 III and VI) do the same; lines 299–301 take the causal relation in the ambient ℝ^(1+1).
- DR08 lines 653–663 (§2.5.1) define the black-hole region as Q ∖ J⁻(ℐ⁺).

The review's proposed comparison was "(d) is contained in form (c) when Q is order-convex". That comparison is false in two ways.

1. **No quotient with a centre is order-convex.** In Minkowski space the quotient is {−π/2 < ũ ≤ ṽ < π/2}. It contains (−1, −1) and (1, 1) but not (1, −1), which lies between them coordinatewise. So the hypothesis would exclude the headline examples, where (d) = (c) = M. Hypothesis (i) only asks for a monotone curve inside Q, which Minkowski space has.
2. **It fails even when Q is order-convex.**
   - Take Q = (0, 1)² with r = 1 + 1/v. Here U = (0, 1) and v* ≡ 1, so (d) = M. But r ≤ 1 + 1/v on J⁺, so (c) = ∅. The sup of r is reached at the lower end of the v-interval. The new 5.1 clause, "r unbounded as v increases to v*(u)", excludes this case. Daf05 lines 163–165 take this as given ("clearly a unique v*(u)").
   - Take the L-shaped Q = ((0, ½) × (0, 2)) ∪ ((0, 1) × (0, 1)) with r = 1 + χ(u)/(1 − v), where χ is smooth, vanishes on (0, ½] and is positive on (½, 1). This Q is order-convex, the 5.1 clause holds, U = (½, 1) and v* ≡ 1. The point (0.25, 1) lies in (d). But J⁺ of that point lies in [0.25, ½) × [1, 2), where r ≡ 1, so the point is not in (c). Hypothesis (ii) excludes this case.

With (i), (ii) and the 5.1 clause, the proof goes through (route in 5.3). The sequence w_k ↑ v*(u′) with r(u′, w_k) → ∞ comes from the 5.1 clause. (ii) makes v < v*(u′), so a monotone curve to (u′, w_k) exists for large k.

## Evidence: why F02 is applied differently

The finding is right, but its witness does not fit the definition. With s′ = r + c(ω) on the same cone H = {t − r = u₀, r ≥ r₁}, the level set {s′ = σ} misses the generators where σ − c(ω) < r₁ whenever σ < r₁ + max c. So "each generator meets each level set once" fails. The new Check keeps H and the clause: s′ = r₁ + (r − r₁)/f(ω) together with fL gives fL(s′) = 1. Every generator meets every level set {r = r₁ + f(ω)τ} once, and the transversal field gets the angular part (2(r − r₁)/(f²r²))∇f. The constant rescaling the review suggested is stated as given.

## Evidence: why C08 is applied differently

The review says that listing the Checks of 2.1 and 2.2 as "(Checks)" Needs creates no cycle. That is false for these two sections: 3.4's Needs line is "§2.2; …" and 3.5's is "§1.2, §2.1, §2.2, §3.1, §3.2, §3.4; …". Adding §3.5 to 2.1 would give the cycle 2.1 → 3.5 → 2.1, and adding §3.4 to 2.2 would give 2.2 → 3.4 → 2.2. The Checks now carry their own data: the metric function D, the chart u = t − r_*, v = t + r_* with dr_*/dr = 1/D, κ = 2 and p = 0. They cite no later section. For 5.1 and 5.2 the review's change was applied as proposed.

## Pattern repairs (other places)

- **F01.**
  - Every place that attributed the spherical sources to form (c) now attributes them to form (d): the E-completeness of 5.2, the restricted reading of 6.1, and the Products Check of 5.3, where "as in Dafermos 2005 §3" is removed. The 6.1 Prove bullet now covers form (d) under (i) and (ii).
  - The new Minkowski and Kruskal Checks and the 5.3 Check on Minkowski minus J⁺(0) compute form (d) next to the other forms.
  - The 5.1 Gauge bullet now also says that gauge changes preserve the behaviour of r as v increases.
- **F02.** The 5.2 Scaling Check now replaces s by s/2 together with L by 2L, so that it is a constant rescaling.
- **F03.** The reconstruction bullet is the only statement that turns a reduced development into a characteristic development; every use of "characteristic development" in the README was checked. The 4.3 Reissner–Nordström Check claims only a reduced development over R with Q_max = R, so the far faces do not affect it.
- **F04.** No other statement in the README divides by N − 2. The SemiRiemannianFoundations §2.5 citation states Ric = (2Λ/(d − 2))g for d ≥ 3 only, which matches the new restriction.
- **C05.**
  - Every locator added to the README is mirrored in plan.json and in `sources.toml`:
    - An25: Remark 4.
    - Kom13: "Theorem 1.1 (parts III and VI)" instead of pages.
    - Sbi16: §2.
    - Luk18: section scheme, "§1; Theorem 1".
    - Hin18: proof of Proposition 3.2, and the potential and charge integral of §3.2.
  - The reviewer's checks of the four plan locators were reused.
- **C06.** No other occurrence of "filing" or "filed" remains in the README or the plan (`grep -c` gives 0 for both).
- **C08.** The Needs lines were compared with the plan prerequisites by script. They agree, and the plan's target prerequisites have no cycle. 4.3 gained target:1.2 and target:3.4, 5.1 gained target:3.4, and 5.2 gained target:3.2 and target:3.4.

## Adversarial pass on the new and changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.3 (d) ⊆ (c) under (i), (ii) | Minkowski with centre; Schwarzschild in Kruskal coordinates; Q = (0, 1)², r = 1 + v/(1 − u) | Minkowski: r = (tan ṽ − tan ũ)/2 → ∞ as ṽ ↑ π/2, U = (−π/2, π/2), (d) = (c) = M. Kruskal: (d) = {r > 2M} = (c). Product: sup over v of r = 1 + 1/(1 − u) < ∞, U = ∅, (d) = ∅; ingoing rays give r → ∞ as u ↑ 1, (c) = M | true, inclusion can be strict | F01, new Checks |
| review's order-convex comparison | Minkowski quotient; Q = (0, 1)², r = 1 + 1/v; L-shaped Q with χ | (−1, −1), (1, 1) ∈ Q, (1, −1) ∉ Q. r = 1 + 1/v: U = (0, 1), (d) = M, r ≤ 1 + 1/v on J⁺, (c) = ∅. L-shape: (0.25, 1) ∈ (d), r ≡ 1 on J⁺ ⊆ [0.25, ½) × [1, 2) | false as proposed | (i), (ii) and the 5.1 clause instead |
| 5.3 Schwarzschild Kruskal Check | M = 1 | −U_K V_K = (r/2 − 1)e^(r/2) > −1 iff r > 0, so the chart is {V_K > 0, U_K V_K < 1}. For fixed U_K < 0, r → ∞ as V_K → ∞. U_K = 0 gives r = 2. U_K > 0 gives V_K < 1/U_K with r → 0. So U = (−π/2, 0), E = {U_K < 0} = {r > 2} | true | added |
| 5.3 Minkowski minus J⁺(0), form (d) | quotient {ũ < 0} | U = (−π/2, 0), v* ≡ π/2, (d) = M, B = ∅ | true | C01 |
| 5.2 constant rescaling | Minkowski cone, f = 2, b = 3 | levels {s/2 + 3 = σ} = {r = 2σ − 6}: same spheres. g(2∂_r, ½(2∂_u − ∂_r)) = −2. Affine parameters double | true | F02 |
| 5.2 Spheres matter Check | r₁ = 1, f = 1 + ½cos θ, at r = 2, θ = π/2 | f = 1, ∇f = −½∂_θ, angular part (2·1/(1·4))(−½∂_θ) = −¼∂_θ. Null: −4 − 4b + 4·(1/16) = 0 gives b = −15/16. L̲′ = 2∂_u − (15/16)∂_r − ¼∂_θ ≠ 2∂_u − ∂_r | rescaling law for non-constant f false | added |
| review's F02 witness s′ = r + c(ω) | same H, c non-constant | level σ < r₁ + max c misses generators with c(ω) > σ − r₁ | violates the level-set clause | witness replaced |
| 4.3 Q° reconstruction | Minkowski reduced data, u₀ = −2, v₀ = 2 | Q° = [−2, u₁) × [2, v₁), boundary {u = −2} ∪ {v = 2}; data on [0, u₁ + 2) and [0, (v₁ − 2)/4) | true | F03 |
| 5.1 causal type, N ≥ 3 | 2D de Sitter; N = 4 de Sitter Λ = 3; N = 4 Minkowski | 2D: g̃ = −dT² + dθ², g̃⁻¹(dΩ, dΩ) = −sin²T = −1 at T = π/2, R_g = 2, law 0 + 2cos²T + 2sin²T = 2. N = 4: R_g = 12 = 2·4·3/2; Minkowski R_g = 0 | false for N = 2, true for N ≥ 3 | F04, new Check |
| 3.5 second clause of Hintz Def 3.1 | M = 1, e = 0, Λ = 1/27; M = 0, e = 1, Λ = 3; M < 0 | first: critical point r = 3, D(3) = 1 − 2/3 − 1/9 = 2/9 > 0, q′(3) = 3 ≠ 0. M = 0: r⁴ − r² − 1 = 0 has one positive root, no pair (r₊, r_c). M < 0: q > 0 on r > 0, r⁻²D decreasing | true for every M | C04 |
| 3.4 asymptotics | Schwarzschild; de Sitter static patch | r_* = r + 2M log(r − 2M) → −∞ at 2M (lower end); d(artanh r)/dr = 1/(1 − r²), → +∞ at r = 1 (upper end) | true | C07 |
| 4.1 RN Check, κ = 2 | M = 1, e = ½ | m′ = e²/(2r²), 4m′/r² = 1/(2r⁴) = 2·(e/r²)²; r₊ = 1 + √3/2 is a simple zero of D, so the distance ∫ dr/√D to r₊ is finite | true | N03 |
| 2.2 RN–de Sitter Check | general (M, e, Λ) | m = (r/2)(1 − D) = M − e²/(2r) + Λr³/6, ϖ_Λ = M | true | C08 |
| 3.1 charge Check | Λ = −3, a = ½, e = 1 | Ξ = 3/4, Ξ²e² = 9/16; Q = 1 read as charge parameter gives Gauss charge 1/Ξ = 4/3 | true | C06 |
| 5.1 Schwarzschild Check | exterior chart | t ± r_* range independently over ℝ, so Q = (−π/2, π/2)², v* ≡ π/2 | true | N02 |
| 1.2 AKU sign Check | AKU26 (2.3), (2.4) | F = −(Ω²e/(2r²)) du ∧ dv is the 1.2 field with p = 0; (2.4) with du ∧ dv ∧ dθ ∧ dφ gives Gauss charge e | same sign | question 1 |

## Supplier citations in the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.3 | LorentzianGeometry §4.2, §4.4, §7.6 | yes, main | yes | unchanged citation |
| 5.1 | WaveEquationsOnLorentzianManifolds §11.2 | yes, main (heading "The Penrose compactification of Minkowski space") | yes | unchanged citation |
| 5.1 | SemiRiemannianFoundations §2.5 | yes, main | yes, d ≥ 3 only, as the new N ≥ 3 now says | unchanged citation |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.3 | yes, main (heading "Decay and the radiation field") | yes | now also named in the locator; already in Needs |
| Supplier contract | WaveEquationsOnLorentzianManifolds §10.4 | no, planned addition | — | added the sentence "The section asserts no solution theory" |

## Checks run

- **Dependency check.** Run after the last edit. It shows no UPWARD and no CYCLE line:

      candidate: EinsteinEvolutionAndBlackHolesDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
      depcheck: 36 roadmaps, 138 edges, 0 problem(s)

  The review saw 35 roadmaps and 133 edges. The original README, run against today's corpus, also gives 138 edges, so the difference comes from corpus drift, not from this round.
- **Plan validator.** `design.validate_plan` returns `[]`. It reports "design of EinsteinEvolutionAndBlackHolesDictionary: 6 layers, 18 targets, 95 tests, 1 gap (1 for suppliers)".
  - The test count rose from 90. The new tests are 3.4 `asymptotics`, 5.1 `two_dimensional_de_sitter`, 5.2 `spheres_matter`, and 5.3 `schwarzschild_kruskal` and `c_larger_than_d`.
  - The new planned API entry is 5.3 `TauCeti.escapeRegion.spherical_subset`.
  - `plan.json` keeps its one-space layout and trailing newline.
- **Citation resolver.** `roadmaps resolve` checked main 0e76eb8 and 310 open heads. It lists only "156: WaveEquationsOnLorentzianManifolds §10.4: WaveEquationsOnLorentzianManifolds has no 10.4 (checked main)", which is the planned supplier addition. It found no Lean name missing.
- **Manifest.** `sources check` reports 0 problems for `sources.toml`.
- **Lean.** This is the design stage, so there is no `Suggested.lean`, no elaboration and no `#check`.
- **Sources.** No new fetch was needed. Every new locator was read in the cached texts: Daf05, Kom13, DR08, Hin18, Hin26, CK26, RSR23, An25, Sbi16, Sbi26, Luk18 and AKU26. AKU26 (2.3)–(2.5) were read on a rendered page of the cached PDF, because the text extraction is damaged there. The image was deleted afterwards.
- **Ownership.** The only new notion is the escape region of form (d), a past set of the chart's null infinity. It sits inside 5.3, which this roadmap owns. `roadmaps grep` for the causal past of ℐ⁺ and for "escape region" finds no owner on main or in any open pull request; the only hit is an unrelated polynomial escape region in ArithmeticDynamics. No open pull request adds a WaveEquationsOnLorentzianManifolds §10.4.
- **Line lengths.** No new line exceeds 100 characters. The six over-long README lines were already present before this round.

## Questions for the author (answered)

- **Sign of e in Angelopoulos–Kehle–Unger.** Their e has the sign of the Gauss charge of 1.2.
  - Their (2.3) is F = −(Ω²e/(2r²)) du ∧ dv, which is the 1.2 field with p = 0.
  - Their (2.4) recovers e as the Gauss charge for the orientation du ∧ dv ∧ dθ ∧ dφ.
  - Their (2.5), ϖ = m + e²/(2r), and (2.13)–(2.14) agree with (R3)–(R4) at κ = 2 (AKU26 lines 709–798, read on the rendered page).
  - The 1.2 charge-signs Check now says so.
- **WaveEquationsOnLorentzianManifolds §10.4.** Yes. The supplier contract now ends with "The section asserts no solution theory."

## For the maintainer

- **Changed names.** No section id, layer id or existing Lean name changed, so no other roadmap cites anything that moved. The new planned name `TauCeti.escapeRegion.spherical_subset` is cited nowhere else.
- **WaveEquationsOnLorentzianManifolds §10.4.** The planned supplier addition is unchanged apart from the sentence about solution theory. The package stage writes it.
- **Implicit assumption in a source.** Daf05 lines 163–165 treat the uniqueness of v*(u) as clear in that paper's setting. 5.1 works for a general quotient, so it states the property it needs as the clause "r unbounded as v increases to v*(u)".
- **Suspicious instructions.** None were found in the review or in the texts read.
