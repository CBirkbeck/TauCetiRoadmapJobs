# FIX-DESIGN-MeanCurvatureFlowDictionary~2

This round repairs the design (`packages/MeanCurvatureFlowDictionary/design/README.md`,
`design/plan.json`, `sources.toml`) against the review REV-DESIGN-MeanCurvatureFlowDictionary. That
review has two findings (F01, F02), five small corrections (C01–C05) and two format notes (N01, N02).
There is one review, so plain ids are used. In its tables the review calls the findings R01 and R02;
these are F01 and F02. All nine items were verified. F01 is applied differently, because its first
repair is not allowed, so the review's own alternative is used. Everything else is applied. Nothing is
disputed.

## F01 (P2) — applied differently

Old: the Gaussian area was a planned addition to Varifolds Layer 6 (`gap:gaussian-area`). New: section
**1.5 The Gaussian area of a measure** of this roadmap: the definition for every k ≥ 0, additivity,
monotonicity, the scaling law, the radial form, the area-ratio bound and three Checks. A sentence says
that its subject belongs to Varifolds Layer 6.

The finding is right. Varifolds on main (`TauCetiRoadmap/Varifolds/README.md`, Layer 6: 6.1–6.5) has no
Gaussian area. The open draft revision of Varifolds (head e99547e) adds `### 6.3b Gaussian area` with the
same four facts. A port of the planned addition would therefore give Varifolds Layer 6 a second section on
the same object.

Why not the first repair: citing `Varifolds §6.3b` would make an open revision of a roadmap on main a
dependency of this roadmap. The brief forbids that: a pull request that revises an existing roadmap is
never a dependency, and that roadmap is cited as it is on main. The revision is also a draft, and its
author is not in the list of open pull requests this brief gives. So I took the review's alternative:
state the Gaussian area here, in a section of its own, with a sentence naming the layer where it belongs.
This also settles C05, since 1.4 needs k = 0, which Varifolds Layer 6 excludes ("From here on
1 ≤ k ≤ N" on main and at that head).

Changes made with it:
- 1.4, 2.3, 4.1 and 4.2 now cite 1.5 in their text and in their Needs lines.
- The Dependencies of Layers 1, 2 and 4 drop "the Gaussian area of Layer 6". Layer 1 adds the two Mathlib
  lemmas, and Layer 2 cites 1.5.
- The Summary, the Layer guide and the Conventions now point to 1.5.
- Scope now reads "thirty sections", owns 1.5 and says its subject belongs to Varifolds Layer 6. The
  "Cited, not redefined" bullet no longer lists the Gaussian area.
- In the supplier contracts, the "Planned addition" bullet is gone, Varifolds §3.2 is used for the weight
  form of the dilation, and the two Mathlib entries now cite 1.5.
- In `plan.json`, the `gaps` list is empty, the four `gap:gaussian-area` prerequisites became
  `target:1.5`, there is a new target 1.5 with 4 API items and 3 tests, and the summary and the Varifolds
  supplier entry were rewritten (the `Layer 6` section dropped).
- In `sources.toml`, ColdingMinicozzi2012 and CCMS2020 now cite Target 1.5.

## F02 (P2) — applied

Old: in 4.2, "with bounded area ratios, Θ(𝓜, X) = 0 at every X off the support." New: the same claim
at every X = (x, t) off the support with t ∈ I, proved. The second Check adds that on
I = (−∞, 0) the point (0, 0) is off the support with density √(2π/e). Plan 4.2 follows.

The proof: the support is closed in ℝ^N × I, so some ball B_ε(x) carries no mass of μ_s for
s ∈ (t − ε², t]. The radial form then gives `Θ ≤ Λ π^(−n/2) ∫_{ε²/(4r²)}^∞ u^(n/2) e^(−u) du`, which tends
to 0. In the plan, the API item and the `shrinking_circle` test changed.

Verified: on (−∞, T), the point (a, T) is not in ℝ^N × I, and `Θ((a, T), r) = F_(0,1)(Sⁿ(√(2n)))` for
every r, which is 1.520 for n = 1. Pattern: every other statement about the support or density either
takes points of the support, whose time lies in I by 3.2 (3.3, 3.5, 3.6, 4.3), or says "off the plane"
spatially (4.2, first Check). None needed a change.

## C01 (small correction) — applied

2.1: "translations do not" became the exact statement: Σ + v is a self-shrinker exactly when v is tangent
to Σ everywhere, since H⃗ is unchanged and `(x + v)^⊥ = x^⊥ + v^⊥`. Examples: a hyperplane within itself,
a cylinder along its axis (yes); the sphere about c ≠ 0 (no). Plan 2.1 follows.

No other translation claim was found (2.4, 2.5).

## C02 (small correction) — applied

1.3: ADS is cited for the notation {M_t : −∞ < t < T} of Definitions 1.2 and 1.3. 2.3: footnote 2 →
footnote 3, which gives their reason for counting Euclidean factors. 2.1: completeness from CMS2023
Definition 1.8, proper embedding from CCMS2021 §1.3, page 4. Plan locators and `sources.toml` follow.

Evidence: ADS2020 lines 117–121; LeeZhu2024 line 218 (footnote mark) and line 252 (footnote text);
CMS2023 line 168; CCMS2021 line 170. The garbled Lee–Zhu extraction shows only the reason they give, so
the "other papers" claim was dropped rather than moved. In `sources.toml`, the entries changed are
ADS2020, LeeZhu2024 (with its `version_note`), CMS2023 and CCMS2021.

## C03 (small correction) — applied

6.3: "curvature H_neck" (s = (N − 2)/H_neck) is marked as the roadmap's reading, with Haslhofer–Kleiner's
use (Definition 1.17, proof of Theorem 1.21; agreement up to 1 + O(δ)). 6.5: δ-closeness in item 3 is
marked as the reading of Daniels-Holgate's "δ-graph over" condition. Plan and `sources.toml` follow.

Evidence: HaslhoferKleinerSurgery lines 1023 and 1047–1051 (necks through boundary points with
H = H_neck); DanielsHolgate2022 line 590 (Definition 3.11(iii)). The HaslhoferKleinerSurgery locator now
adds the proof of Theorem 1.21, printed pages 26–28.

## C04 (small correction) — applied differently

The vacuous Check "K♯ ⊆ K⁻" is replaced: on the solid cylinder (U = ℝ^N, s = 1, p on the axis),
K♯ = K⁻ satisfies items 1 and 3 but fails item 4 when δ′(δ) < 1. K⁻ ∩ B(p, 10Γ) is convex, while a set
close to two disjoint caps is disconnected there.

The review's "K♯ has two components" needs where the caps' tips lie, which Definition 2.2 leaves open, so
I proved the local statement instead. In `plan.json`, the API item K♯ ⊆ K⁻ (part of the definition)
stays, and a new test `trivial_replacement` was added.

## C05 (small correction) — applied

Settled by F01: 1.5 states the Gaussian area for k ≥ 0, says that the factor is 1 for k = 0 and that
Varifolds Layer 6 reads 1 ≤ k ≤ N, and has a k = 0 Check (counting measure of m points, at most m = Λ/ω₀).

## N01 (format note) — applied

"the census papers" → "the sources cited in this layer" (Layer 5 opening) and "the papers named below"
(Downstream consumers). Those are the only two occurrences.

## N02 (format note) — applied

The "Planned addition" bullet is gone with F01, and no other process word was introduced. A grep for
"planned", "gap" and "census" finds nothing.

## Questions for the author (not findings)

- 3.1, second API bullet: the bullet now asks for M without boundary and slices that are proper
  embeddings, on an open I or as the restriction of such a flow on a larger open interval. This excludes
  the endpoint case, where 1.1 gives only continuity: the shrinking sphere on (−∞, T] has a constant
  slice at T. Plan 3.1 follows.
- 5.5: CDS2023 §2.1 (CDS2023 line 239) does ask for empty interior at every t ≥ 0. The definition now says
  t ≥ 0, the time 0 included, as the source does. All Checks of 5.5 still hold at t = 0: F_0 lies in the
  sphere, the point or the hyperplane by the Checks of 5.3. Plan 5.5 follows.

## Adversarial pass (new or changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.5 definition, plane value | k = 2 plane at distance d; k = 0 point; k = 1 line, N = 2 with factor N | `(4πt₀)^(−1)·4πt₀·e^(−d²/4t₀) = e^(−d²/4t₀)`; `e^(−d²/4t₀)`; `(4πt₀)^(−1/2) → ∞` as t₀ ↓ 0 | holds; wrong factor excluded | Check |
| 1.5 scaling | `H¹⌞C_R`, x₀ = 0, t₀ = 4 | `μ_(0,2) = H¹⌞C_(R/2)`; both sides `√π (R/2) e^(−R²/16)` | holds | none |
| 1.5 radial form | line through x₀ (k = 1), `μ(B_ρ) = 2ρ` | `∫ρ²e^(−ρ²/4t₀)dρ = 2√π t₀^(3/2)`; total `(4πt₀)^(−1/2)·2√π t₀^(1/2) = 1` | holds | none |
| 1.5 area-ratio bound | k = 1, Λ = 2; k = 2; k = 0, m points | bound 1 = line value; `∫ρ³/(2t₀)e^(−ρ²/4t₀) = 4t₀`, giving Λ/π = Λ/ω₂; `F ≤ m`, `ω₀ = π⁰/Γ(1) = 1` | holds | Check (k = 0) |
| 1.5 circle Check | R = √2, t₀ = 1; maximise `√π u e^(−u²/4)` | `1.7725·1.4142·0.6065 = 1.5203`; derivative zero at u = √2 | holds | Check |
| 4.2 vanishing off the support | shrinking circle on (−∞, 0) at (0, 0); static line, d > 0, r = d/4; plane vanishing at 0, t > 0 | 1.520 ≠ 0 (t ∉ I); `e^(−4) = 0.018 ≤ 2π^(−1/2)Γ(3/2, 4) = 0.046`; Θ = 0 | false without t ∈ I, true with it | hypothesis, Check |
| 4.1 bound through 1.5 | multiplicity-k plane | ratios `kω_n`, bound `kω_n/ω_n = k = λ` | holds | citation |
| 2.1 translates | plane through 0 with v = e₁ and v = e_N; `S¹(√2) × ℝ` with v = e₃ and e₁; `Sⁿ(√(2n)) + c` | `P + e₁ = P`; `H + x^⊥/2 = e_N/2 ≠ 0`; unchanged; off-centre; `⟨c, ν⟩ + √(2n)` not constant | iff holds | bullet |
| 6.3 Check K♯ = K⁻ | Γ = 10, δ′ < 1 | caps meet `B(0, 99)` and their images meet `B(0, 100)`; `K⁻ ∩ B` convex | item 4 fails | Check |
| 6.3 H_neck reading | neck of radius s at a boundary point | H = (N − 2)/s·(1 + O(δ)) | agrees up to 1 + O(δ) | wording |
| 3.1 bullet | sphere on (−∞, T); on (−∞, T]; on (−∞, T − 1] | Brakke flow; constant slice at T, not an embedding; restriction of the open flow | holds | hypotheses |
| 5.5 t ≥ 0 | closed unit ball; unit sphere; hyperplane | `F_0 = B̄` has interior; `F_0 ⊆` sphere; `F_t ⊆ P` | definitions and Checks hold | wording |

## Cross-roadmap citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | Varifolds §2.3 | yes, on main | yes: `‖[Σ]‖ = Hᵏ⌞Σ` | |
| 1.5, supplier contracts | Varifolds §3.2 | yes, on main | yes: `‖V_{x,λ}‖(A) = λ^{−k}‖V‖(x + λA)` | weight form used by the scaling law |
| 1.5, Summary, Scope | Varifolds Layer 6 | yes, on main | named as the home of the subject; "From here on 1 ≤ k ≤ N" | no section cited |
| 1.4 | Varifolds §2.3 | yes, on main | yes | unchanged |

## Checks

- Dependency check, final output. No UPWARD or CYCLE line, and the edge count is the same as on the
  unedited README:

      candidate: MeanCurvatureFlowDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
      depcheck: 24 roadmaps, 103 edges, 0 problem(s)

- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere. It does not check names
  outside TauCetiRoadmap on this host, so I opened the new Mathlib names at the pin:
  - `MeasureTheory.lintegral_eq_lintegral_meas_lt` (`MeasureTheory/Integral/Layercake.lean`, namespace
    `MeasureTheory`; it assumes only `0 ≤ᵐ f` and `AEMeasurable f`);
  - `GaussianFourier.integral_rexp_neg_mul_sq_norm`
    (`Analysis/SpecialFunctions/Gaussian/FourierTransform.lean`, line 329, gives `(π/b)^(finrank/2)`).
- `plan.json` round-trips as `json.dumps(indent=1)`. `validate_plan` returns no problem, the summary is
  "6 layers, 30 targets, 98 tests, 0 gaps", and a DFS over the `target:` prerequisites finds no cycle.
  `sources.toml` parses as TOML.
- Elaboration: this is the design stage, so there is no `Suggested.lean`, no `#check` file and no
  elaboration step.
- Ownership: the Gaussian area of a measure read in dimension k is stated by no roadmap on main. I
  checked with `roadmaps grep` for "Gaussian area" and "4πt"; the main hits are heat kernels on ℝ. Among
  the open heads, only the Varifolds revision above (§6.3b) states it. The board's `packages/Varifolds`
  is an older copy without it. None of the 26 roadmaps in `open-pull-requests.md` states it.
- No source was fetched, and no `needs-references.toml` was written.

## For the maintainer

- The Varifolds revision §6.3b and this roadmap's 1.5 state the same object. If that revision reaches
  main, this roadmap should cite `Varifolds §6.3b` in place of 1.5 for k ≥ 1, and keep only the k = 0
  case here (or Varifolds could add k = 0). Until then, Varifolds on main has no Gaussian area, and this
  design no longer plans an addition to it, so no supplier gets a duplicate section.
- No other roadmap cites this design. New plan name: `TauCeti.gaussianArea` (target 1.5). No existing
  name changed.
