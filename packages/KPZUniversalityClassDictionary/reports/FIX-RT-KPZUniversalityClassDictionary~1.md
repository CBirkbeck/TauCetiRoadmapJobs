# FIX-RT-KPZUniversalityClassDictionary~1: repair of red-team round 1

Two red-team passes (RT-KPZUniversalityClassDictionary~1a and ~1b) both accepted the package with
no finding. Together they list ten items: five small corrections and five format notes. Pass a's
C02 (ii)–(iii) and pass b's C03 are the same item and share one section, so there are nine
sections. All were checked against main, the pins and the cached sources. None is disputed. Two are
applied differently: pass a's N02 and pass b's C01.

## RT-KPZUniversalityClassDictionary~1a/C01 (small correction) — applied

1.2 route: "by Hadamard … the inclusion–exclusion series … equals the Fredholm series on (s, R]" →
"the void probability series of DeterminantalPointProcesses §2.4 applies on the bounded window
{0} × (s, R]". Hadamard (§1.1) now dominates the series as R → ∞. §2.4 is added to 1.2's
*Needs:*, the Layer 1 Dependencies and the contract.

## RT-KPZUniversalityClassDictionary~1a/C02, RT-KPZUniversalityClassDictionary~1b/C03 (small correction) — applied

(i) StochasticCalculus contract: "Brownian last passage … (3.2, 5.1, 8.3)" → "(5.1, 8.3)". 3.2 uses
only Mathlib `ProbabilityTheory.IsBrownianReal`. (ii) 5.3 *Needs:* adds "5.2 for the Walsh Check".
(iii) 9.1 *Needs:* and Layer 9 Dependencies add "2.1 and 5.1 for the Checks". The guide now says
that Checks of Layer 9 borrow Layer 2's bridge map.

## RT-KPZUniversalityClassDictionary~1a/N01 (format note) — applied

`Suggested.lean`, docstring of `IsNegativeDirectedMetric`: "(DDV Definition 3.1 with the sign
reversed)" → "(DDV Definition 3.1)". DDV Definition 3.1 defines the negative sign itself, in its
second sentence (DDV2024 lines 718–721).

## RT-KPZUniversalityClassDictionary~1a/N02 (format note) — applied differently

7.2: "space-time white noise on (0, ∞) × ℝ" → "… on ℝ × ℝ (5.1 with D = ℝ; no filtration is
involved, and only its values on functions vanishing outside (0, T] × ℝ enter)". In 5.1, "after
t₀ = 0" presupposes a filtration, which the Wick-ordered definition never uses; QRV uses L²(ℝ²)
(QRV2022 line 1515).

## RT-KPZUniversalityClassDictionary~1b/C01 (small correction) — applied differently

"the Airy point process of RandomMatrices §8.4" → "the joint count laws of the Airy kernel
(RandomMatrices §§8.3–8.4)". This covers the 1.2 Check, the guide, "Cited, not redefined", Downstream
consumers and the contract (now split into §8.4 and §8.3). RandomMatrices §8.3 defines joint count
laws and leaves random configurations out of scope, so "determinantal process" would overclaim.

## RT-KPZUniversalityClassDictionary~1b/C02 (small correction) — applied

4.2: "and that L_ε → d as ε → 0, are theorems (DOV Lemma 10.2 and Corollary 10.7)" → "invariant …
(DOV Lemma 10.2), and that L_ε → d uniformly on bounded sets as ε → 0 (DDV §1, after (1.2); it
follows from the bound of DOV Corollary 10.7)". Confirmed: DDV2024 lines 54–56; DOV2022 line 2476.

## RT-KPZUniversalityClassDictionary~1b/N01 (format note) — applied

Conventions, heat kernels: `ProbabilityTheory.gaussianPDFReal 0 t x` →
`ProbabilityTheory.gaussianPDFReal 0 t.toNNReal x`. At the pin the variance argument has type `ℝ≥0`
(`Mathlib/Probability/Distributions/Gaussian/Real.lean`, line 49). This is the only occurrence
with an argument.

## RT-KPZUniversalityClassDictionary~1b/N02 (format note) — applied

3.1, first two sentences: now "Let X be a set. A function e : X × X → (−∞, +∞] that vanishes on
the diagonal … and satisfies the triangle inequality … is called a directed metric of positive
sign on X", then the negative sign by reversal. Same content; the 13-word run shared with DDV is
gone.

## RT-KPZUniversalityClassDictionary~1b/N03 (format note) — applied

`additions/wiener-full-support.md`: new last Check. The standard Brownian bridge law gives positive
measure to the tube {sup over [0, 1] of |X| < ε} around the zero path, because
|ω(t) − tω(1)| < ε when sup |ω| < ε/2. But {X(1) > 0} is open with measure 0, so the support is
the paths vanishing at both ends.

## Pattern repairs beyond the named lines

- *Needs:* scan (a script comparing every section's in-roadmap and supplier references with its
  *Needs:* line, then each hit classified by hand). Only the three omissions the reviews name were
  real. The other hits are source locators (CH14 Definitions 2.2–2.3, DOV Lemma 10.2, AKQ
  Lemma 4.2, …) or mentions that are not dependencies: 5.3's motivation "needed by 7.2", 7.1's
  example "the Hariya–Yor law of 8.3", and 7.2's out-of-scope comparison with 7.1 (QRV Theorem 4).
- Contract-against-*Needs:* comparison, the pattern of (i) above, for the Mathlib and Tau Ceti
  entries: 1.2 *Needs:* adds Tau Ceti `Real.airyAi`, `TauCeti.IsDeterminantal`,
  `TauCeti.PointMeasure`; 2.1 adds `MeasureTheory.Measure.pi`; 5.3 adds `HilbertBasis`; 9.1 adds
  `ContinuousMap.borel_eq_iSup_comap_eval`. The Layer 2, 5 and 9 Dependencies follow.
- "Airy point process" as a citation of RandomMatrices: all five occurrences are repaired (above). The
  Examples line of Layer 1, "The Airy point process at one time", names this roadmap's own
  one-time slice by its literature name and cites nothing, so it stays.
- "sign reversed": no other occurrence. "(0, ∞) × ℝ" as a noise carrier: no other occurrence.

## The adversarial pass (changed statements)

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 1.2 route, void series on {0} × (s, R] | K_Ai positive semidefinite? diagonal locally integrable? window bounded?; R ≤ s | Σ cᵢcⱼK_Ai = ∫₀^∞ (Σ cᵢAi(xᵢ+u))² ≥ 0; K_Ai(x, x) continuous; closure {0} × [s, R] compact; R ≤ s: empty window, P = 1 = the k = 0 term, other terms 0 | holds |
| 1.2 route, R → ∞ | k-th term; s → −∞ | Hadamard: det ≤ ∏ K_Ai(xᵢ, xᵢ), so the term is ≤ Tᵏ/k! with T = ∫_s^∞ K_Ai(x, x) dx < ∞ for every real s (bounded below, RandomMatrices §8.4 Check); Σ Tᵏ/k! = e^T; the events {N(s, R] = 0} decrease to {N(s, ∞) = 0} | holds |
| 1.2 Check, joint count laws | one window B, z = 0; m windows | E z^N(B) = Σₙ (z − 1)ⁿ/n! ∫_(Bⁿ) det; at z = 0 this is Σ (−1)ⁿ/n! ∫ det = det(I − K_B), as in DeterminantalPointProcesses §2.4 and RandomMatrices §8.3; the Fredholm expansion of det(I + K_W M_g) with g = Σ (zⱼ − 1)1_(Bⱼ) gives the same coefficients ∏ (zⱼ − 1)^(nⱼ)/nⱼ!; absolute convergence needs |zⱼ − 1| ≤ 2 and Σ 2ᵏTᵏ/k! < ∞ | holds |
| 3.1 reworded definition | e ≡ ⊥ (negative sign); e(x, y) = y − x; e ≡ 0 | ⊥ fails e(x, x) = 0; y − x: equality in both inequalities, of both signs; 0: of both signs | same content as before |
| 4.2, L_ε → d | the bound of DOV Corollary 10.7 at u_ε = (ε^(−1/2)x, s; ε^(−1/2)y, t) | \|L_ε − d\| ≤ εC(t − s)^(1/3) log^(4/3)(2(‖u_ε‖ + 2)/(t − s)) log^(2/3)(‖u_ε‖ + 2), with ‖u_ε‖ ≤ ε^(−1/2)‖u‖; ε · polylog(ε^(−1/2)) → 0, and r^(1/3)log^(4/3)(c/r) stays bounded as r → 0, so convergence is uniform on bounded sets, including near s = t | holds |
| 5.3 / 9.1 *Needs:* | cycle? | 5.2 needs 5.1 and StochasticCalculus; 2.1 needs 1.1 and StochasticCalculus; 5.1 needs suppliers only. All are earlier, so no cycle | holds |
| 7.2 noise carrier | QRV's ℝ² basis; integrand support | white noise for Lebesgue measure on ℝ × ℝ is 5.1 with D = ℝ; K_(x,t)u vanishes for s ≥ t and, as u lives on (0, T], for s ≤ 0; L²(ℝ²) has an orthonormal basis of bounded functions (Haar), as 5.3 asks | holds |
| Conventions, `gaussianPDFReal 0 t.toNNReal x` | t = 1, x = 0; t ≤ 0 | (√(2π·1))⁻¹ = 0.399 = g₁(0); for t ≤ 0, t.toNNReal = 0 (a junk value, outside the convention's t > 0) | holds |
| guide sentence (cross-strand) | every reference from Layers 5–9 to Layers 1–4 and back | only 9.1's β = 0 Check (the bridge map of 2.1); every other hit is a source locator | holds |
| addition Check (bridge support) | ε = 1; {X(1) > 0} | Wiener mass of the tube {sup over [0, 1] of \|ω\| < ½} is > 0 by the unit's statement, and \|ω(t) − tω(1)\| ≤ ½ + ½ = 1 on it; bridge paths have X(1) = 0, so {X(1) > 0} has measure 0 although it is open | holds |
| StochasticCalculus contract without 3.2 | what 3.2 uses | 3.2 takes Brownian motions through `ProbabilityTheory.IsBrownianReal` and claims no existence; neither Wiener space (§1.2) nor filtered motion (§1.3) is used | holds |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | DeterminantalPointProcesses §2.4 | yes (main, "The void probability series") | yes | a.e. positive semidefinite kernel, locally integrable diagonal, bounded window = compact closure; K_Ai on Fin 1 × ℝ satisfies all three |
| 1.2 | DeterminantalPointProcesses §1.1 | yes | yes | Hadamard, for the domination as R → ∞ |
| 1.2 | RandomMatrices §8.4 | yes | yes | F₂ and the trace bound (a Check there) |
| 1.2 (Check) | RandomMatrices §8.3 | yes ("Determinantal point processes from continuous kernels") | yes | joint count laws, their factorial moments and void probabilities; the Airy kernel is among its limit kernels |
| 4.2 | none (sources only) | — | — | DDV §1 after (1.2); DOV Lemma 10.2, Corollary 10.7 |
| 5.3 | 5.2 (own) | yes | yes | its last bullet and its deterministic Check |
| 9.1 | 2.1, 5.1 (own) | yes | yes | the bridge map; independence over disjoint slabs |

## Checks run

- **Elaboration.** `lake env lean packages/KPZUniversalityClassDictionary/Suggested.lean`, run from the
  content checkout: 3.8 s, no errors, 12 `declaration uses sorry` warnings (one per theorem). The
  supplier addition `additions/wiener-full-support.lean` also elaborates (13 s, one sorry warning).
- **Binders.** I put `#check @name` for all 24 declarations in a scratch copy and elaborated it
  once. The 24 elaborated types match, byte for byte after whitespace normalisation, the types
  recorded before this round. Only a docstring changed, and every README statement keeps its
  generality.
- **Dependency check** (`gate --depcheck … --movable --content …`):

      depcheck: 30 roadmaps, 120 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- **Scratch gate.** I ran `gate . KPZUniversalityClassDictionary --base HEAD~1` with the unedited
  package as the base. Every count was 0 (`set_option`, `prnum`, `residue`, `private-paths`,
  `imports`, `statement-hygiene`, `readme-ids-missing`, `depcheck`, `gaps`, `stray-files`, …), and
  the result was `OK`.
- **Supplier addition placement** (`additions.package_problems` against main): 0 problems.
  `additions.json`, `design/plan.json` and `sources.toml` are unchanged. The corrected locators
  (DDV §1; DOV Lemma 10.2 and Corollary 10.7) were already in the manifest.

## For the maintainer

- No Lean name changed, and no roadmap cites this one. The new citations, DeterminantalPointProcesses
  §2.4 and RandomMatrices §8.3, are both on main and add no roadmap edge: the edge count stays at 120.
- No new construction was introduced, so ownership is unchanged. No item is a re-raise.
- The addition's new Check is part of the unit `additions/wiener-full-support.md` and ports with
  it into StochasticCalculus §8.4.
