# Review of TightBindingAlphaModel (pull request #4632 at 51b27b3)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: 1.1 says the velocity band of the supplier is non-empty for every `d ≥ 4`, which is false at `a = 0` or `t = 0`; the supplier states it for `t, a ≠ 0` and `2 ≤ d` and gives `a = 0` as its own negative control. Every stated result of Layers 1 to 4 was recomputed and is true, and the previous review's finding and correction are repaired. There are five small corrections (the last conjunct of the closing chain is its own hypothesis times `2π`; the bit conjunct at general `d` is provided by no layer; `v` names two things in 4.3; the module docstring is out of date; `latticeTotalGap` does not cite the supplier's `latticeUnifiedGap`) and two format notes. Scope and the reuse of the author's public formalisation are left to the human reviewers.

## R01 (P2) — The sentence of 1.1 on the velocity band drops the hypotheses `t ≠ 0`, `a ≠ 0` (and `2 ≤ d`) under which the supplier states it, and is false without them

A reader takes from 1.1 that the band opens for every chain with `d ≥ 4`, and that the positivity condition `0 < CM d` is equivalent to the band being non-empty; neither holds for a degenerate chain. In 1.1 (line 18): "the velocity band of `c` (§3.4–§3.5), which is empty exactly at `d = 2, 3` and non-empty for `d ≥ 4`". At the supplier's head, 3.5 states "The band opens at `d = 4`" for `t ≠ 0`, `a ≠ 0` and `4 ≤ d`, its closing sentence says the band is empty exactly at `d = 2, 3` "for `2 ≤ d` and `t, a ≠ 0`", and its Check is the counter-instance: at `a = 0` the speed limit `maxCurrent t 0 d` is `0`, the threshold is `≥ 0`, so the band `(v*, 0]` is empty at `d = 4` although `CM 4 ≈ 0.017 > 0`. The README has no standing convention `t, a ≠ 0` (3.3 and 4.3 carry them as explicit hypotheses).

The smallest change: write "which, for `2 ≤ d` and `t, a ≠ 0`, is empty exactly at `d = 2, 3` and non-empty for `d ≥ 4`", and let the last sentence of 1.1 (the one that identifies the condition `0 < CM d` with the opening of the band) carry the same hypotheses. The band itself is the subject of the supplier's 3.5 alone (3.4 is the Robertson relation), and the supplier's 5.2 calls "the second gap" the growth of the velocity and of the excess from `d = 4` on, while the "dynamical form" is the phrase of 3.5; citing 3.5 for the band would make the pointer exact.

## C01 — The last conjunct of the closing chain is the hypothesis `a² = 4 ℓ² log 2` multiplied by `2π`

The conjunct "the algebraic closure at one point" of 4.3 (line 87), `2 * Real.pi * a ^ 2 = 8 * Real.pi * ℓ ^ 2 * Real.log 2`, is the hypothesis `hbit` of the same theorem times `2π` (on a copy of the file, `linear_combination (2 * Real.pi) * hbit` closes it), so it asks an implementer for nothing, and the prose after it ("are one and the same scale") reads as a conclusion where the identification of the lattice spacing with the side of one bit is the assumption. What the hypothesis does buy is in the conjuncts before it: with it, the Clausius relation for `bitEta a` gives the coupling `8π ℓ²` with the `ℓ` of the cosmological constant. Would you either mark the conjunct as a restatement of the hypothesis, or say in that bullet that the common scale is assumed (`a² = 4 ℓ² log 2`) and that the content is the Clausius conjunct?

## C02 — The bit conjunct of 4.3 is stated for every `d ≥ 4`, but 1.2 proves it only at `d = 4`, so "no conjunct is proved again here" is not accurate

4.3 concludes `1 ≤ bitsAvailable G hbar c d A` for `4 ≤ d` and says (line 89) "each conjunct is a result of a supplier node or of Layers 1–2 and 4.2, and no conjunct is proved again here". Target 1.2 is the equivalence at `d = 4` only, and 4.3's `*Needs:*` line does not list 1.2, so the conjunct at `d = 5` is a result of no layer. Two further conjuncts fall outside that sentence: the soft coupling is Layer 3.3 (which the `*Needs:*` line does list), and the closure is the hypothesis (C01). The smallest repair is to state 1.2 for every `4 ≤ d` (`1 ≤ bitsAvailable G hbar c d A ↔ bitArea G hbar c ≤ A`; the same argument, with `0 < CM d` from the supplier's 5.2), keep `d = 4` as its instance, add 1.2 to the `*Needs:*` of 4.3, and write "Layers 1–3 and 4.2".

## C03 — In 4.3 the letter `v` is both the speed bounded by `maxCurrent` and the vacuum expectation value in `m = y v`

The hypotheses of 4.3 (line 77) take `0 < v ≤ maxCurrent t a N`, and the staggered-mass bullet (line 83) then writes "mass `m = y v` of a Yukawa coupling", the supplier's notation, in which `v` is a vacuum expectation value. Read literally, the mass is tied to the speed. In `Suggested.lean` the mass `m` is a free real and the bound `|m| ≤ |E|` holds for every `m` (the supplier's 6.2), so no statement changes. Write "the staggered (Kogut–Susskind) mass `m`, an arbitrary real" or rename one of the two letters.

## C04 — The module docstring of `Suggested.lean` names five redeclared supplier definitions; the file redeclares nineteen

The docstring says that `theta`, `coherenceConstantSq`, `CM`, `planckLengthSq` and `bitArea` are redeclared locally. The file also repeats `maxCurrent`, `chainSpectralGap`, `stringTension`, `openChainAdj`, `pathSublattice`, `staggeredPathHamiltonian`, `tauStep`, `areaEntropy`, `horizonBitEnergy`, `unruhTemperature`, `areaChange`, `heat`, `Clausius` and `bitEta` (each compared with the supplier's body at its open head: identical, up to the supplier's `letI` for decidability in `openChainAdj`). The README's second scope bullet has the full list; the docstring would say the same, or point to that bullet.

## C05 — `latticeTotalGap` is the supplier's `latticeUnifiedGap` with the string tension added, and 4.2 does not say so

The supplier's Conventions define `latticeUnifiedGap N d = min (chainSpectralGap N) (massConstantSq d)` and its 5.3 proves it positive for `2 ≤ N`, `4 ≤ d`. Here `latticeTotalGap N d β = min (chainSpectralGap N) (min (CM d) (stringTension β))`, which is `min (latticeUnifiedGap N d) (stringTension β)` by associativity of `min`; 4.2 rebuilds it from the three components and cites 5.1 and 5.2 without 5.3. A reader comparing the two roadmaps cannot tell whether a second "unified gap" is meant. One clause in 4.2 ("the supplier's `latticeUnifiedGap` of 5.3, together with the string tension") and 5.3 in the `*Needs:*` line settle it.

## N01 — `tightBindingAlphaModel_closing` carries `ha : a ≠ 0`, which the README's hypothesis list does not name and which follows from `0 < v ≤ maxCurrent t a N` (then `|a * t| > 0`). List it in 4.3 or drop it from the signature.

## N02 — The Summary's item (4) names seven of the ten conjuncts of the closing chain; the Clausius coupling, the Planck-scale soft coupling and the closure, which the last revisions added, are missing from it.

## Previous findings

- R01 of the previous report (`CM` had two owners): repaired. 1.1 now reads "`CM d = coherenceConstantSq d - 1` is the supplier's `massConstantSq d`" and cites §5.2 for the three facts; the second scope bullet lists `CM` "(the supplier's `massConstantSq`)" among the suppliers' definitions; the docstring of `CM` says the same.
- C01 of the previous report (spelling of the supplier's names; `Nreal`): repaired. The names are `coherenceConstantSq…`, and the Conventions say "`Nreal d = (d : ℝ) + 1` is a local abbreviation".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `CM 2 = CM 3 = 0`, `0 < CM d` for `d ≥ 4` | d = 0…6, 10, 100, 10⁴ | CM: 1, −1, 0, 0, 0.01703, 0.03704, 0.05622, 0.1147, 0.2651, 0.28961 | true for `d ≥ 2`; supplier 5.2 states all three | none |
| 1.1 velocity-band sentence | a = 0, d = 4 | `maxCurrent = 0`, band `(v*, 0]` with `v* ≥ 0` is empty; CM 4 > 0 | false without `t, a ≠ 0` | R01 |
| 1.2 `1 ≤ bitsAvailable … 4 A ↔ bitArea ≤ A` | A = b; b/2; A < 0; d = 5 | ⌊1⌋₊ = 1; ⌊½⌋₊ = 0; ⌊neg⌋₊ = 0; both sides agree; d = 5 same argument | true for `0 < G, hbar, c` | C02 |
| 2.1 three limits | n = 0 junk; a = 0; a < 0 | 2/n, 4/n² → 0; n·sin(a/n) → a (a = 0: constant 0) | true | none |
| 2.2 positivity; `12π/Λ = N·4ℓ² log 2` | N = 0; ℓ = 0; N = 1, ℓ = 1 | N = 0 or ℓ = 0: Λ = 3π/0 = 0, 12π/0 = 0 = RHS; else 12π·ℓ²N log 2/(3π) | true for all N, ℓ; positivity needs both hypotheses | none |
| 3.1, 3.2 soft coupling, PSD | κ = 0; κ = −1; v = 0 | κ = 0: 1; κ = −1: 1/0 = 0, so `0 <` fails and `0 ≤ κ` is used; zero matrix PSD | true | none |
| 3.3 `0 < α_G`, soft coupling in (0,1) | N = 0, 1, 2; a < 0; t < 0 | cos(π/(N+1)) = −1, 0, ½; N = 1: α_G = 0, soft = 1 ∉ (0,1); a < 0 fine (a², \|a t\|) | true; `2 ≤ N` needed | none |
| 3.3 source | `Mass.lean` read | source: `m* = 1/(2 t a²)`, `0 < α_G` for `0 < G`, `0 < t`, `2 ≤ N`, spacing positive | supports it; `a ≠ 0` here is wider and still true | none |
| 4.1 `CM_mem_Ico` | d = 3…4999 | strictly increasing; CM 4 = (94 − 42√5)/5 = 0.017029; sup below π²/3 − 3 = 0.289868 | true | none |
| 4.2 `latticeTotalGap_pos` | N = 0, 1, 2, 4; β → 0, ∞ | chain gap −4, 2, 2, 1; −log tanh β > 0 for β > 0; `lt_min` of three supplier facts | true; equals `min (latticeUnifiedGap N d) (stringTension β)` | C05 |
| 4.3 entropy, bit energy | G, hbar, c > 0 | kB·c³·(4Għ/c³·log 2)/(4Għ) = kB log 2; H c³/(8πG)·bitArea > 0 | true | none |
| 4.3 staggered bound, step bound | any m; v ≤ maxCurrent | H² = m² + t²A², so E² ≥ m²; \|a\|/v ≥ \|a\|/(2\|a t\| cos) = tauStep | true; supplier 6.2 and 7.1 verbatim | C03 |
| 4.3 Clausius conjunct | a² = 4ℓ² log 2 | heat = κ T A l₀²/2; area change = R A l₀²/2; η = 1/(4ℓ²); R = 2π/η·T = 8πℓ² T | true; supplier 4.3 verbatim | none |
| 4.3 closure | hbit | 2π·(4ℓ² log 2) = 8πℓ² log 2 | hypothesis × 2π | C01 |

- Source locators checked against the text: 1 (the formalisation cited in 3.3, `Mass.lean`, read at its repository: `effMass_eq`, `gravitationalCoupling_pos`); the README flags none as unverified; the other nine sampled targets cite suppliers or nothing.
- Cross-roadmap citations resolved at the suppliers' open heads: TightBindingDiscreteLatticeAlphaModelDimensionlessGap Conventions, §3.2, §3.4–§3.5, §5.1, §5.2, §6.2, §7.1, §10.1, §10.3 with 9 declaration names; HorizonThermodynamicsAndUnruh Conventions, 1.3, 3.1, 3.3, 4.3, Layer 4 with `bitAreaOfLength`; all exist as cited.
- Library declarations opened at the pin: `tendsto_const_div_atTop_nhds_zero_nat` (Mathlib/Analysis/SpecificLimits/Basic.lean), `Real.hasDerivAt_sin` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Deriv.lean), `Matrix.posSemidef_vecMulVec_self_star` (Mathlib/LinearAlgebra/Matrix/PosDef.lean), `Matrix.PosSemidef.smul` (used at the pin). No object of the roadmap occurs in the pinned Mathlib or Tau Ceti.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings, nothing else; no `set_option`, no sorry'd data. The elaborated types of the 43 declarations were compared with the README: no binder lost; one extra hypothesis (N01).
- One-tactic probe on a copy: the statements closing in one step are `tendsto_sphereNormalCurvature`, `cosmologicalConstantBits_pos`, `softCoupling_bounds`, `darkRingTransfer_posSemidef` (each already marked a sanity check), and the closure conjunct (C01); `latticeTotalGap_pos` is `lt_min` of three supplier facts.
- Dependency check: `depcheck: 47 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder. Title and description read against the head: no sentence contradicted.
- Downstream use: the closing chain 4.3, 10 clauses: bit gate → supplier 5.2 and 1.2 (at `d = 4` only, C02); horizon bit → HorizonThermodynamicsAndUnruh 3.1, 3.3; curvature → 2.1; Λ → 2.2; total gap → 4.2; staggered bound → supplier 6.2; step bound → supplier 7.1; Clausius → HorizonThermodynamicsAndUnruh 4.3; soft coupling → 3.3; closure → the hypothesis (C01).
- Overlap check: read TightBindingDiscreteLatticeAlphaModelDimensionlessGap, HorizonThermodynamicsAndUnruh (no roadmap on main is close); shared objects: `theta`, `coherenceConstantSq`, `massConstantSq` = `CM`, `chainSpectralGap`, `stringTension`, `maxCurrent`, `tauStep`, the staggered Hamiltonian (owner: TightBindingDiscreteLatticeAlphaModelDimensionlessGap, cited); `planckLengthSq`, `bitArea`, `areaEntropy`, `horizonBitEnergy`, `unruhTemperature`, `Clausius`, `bitEta` (owner: HorizonThermodynamicsAndUnruh, cited); `latticeTotalGap` extends the first supplier's `latticeUnifiedGap` (C05).

Source independence: 6 passages compared with 1 source (`Mass.lean` of the cited formalisation); the README's 3.3 paraphrases its module docstring and the docstring of `gravitationalCoupling` shares with it a run of about nine words that is mostly formula; largest share: that source, 1 of 1 external locators; contents compared: the source is one file on one topic, no layer maps onto it: independent.

Research link: none found. The README says the framework and its definitions are proposed by this roadmap (scope note; 2.2; scope section); its only external source is the author's own unpublished formalisation, and its References list Mathlib declarations only.

## Not verifiable

- The value `12π/Λ` of the de Sitter horizon area was checked by computation (radius `√(3/Λ)`, area `4π·3/Λ`), not against Gibbons and Hawking 1977; the README cites no text for it.
- That the cited formalisation compiles was not checked; its statements were read, not built.

Automatic checks set aside as false positives: three names in `*Needs:*` lines (the positivity of the chain gap, the strict monotonicity of the coherence constant, the positivity of the string tension) were read as this roadmap's own declarations; each is the supplier's theorem, cited with the supplier's name and section.

## Source issues

- none

## For the human reviewers

- **Scope.** The README (scope note, line 5; 2.2; scope section) says its definitions and results are "proposed by this roadmap" with no external source; I found no refereed statement of them and no later theory that uses them.
- **Scope.** The headline 4.3 is a conjunction of ten facts; four are the suppliers' theorems verbatim, one is its own hypothesis, and six further statements are marked sanity checks by the README. Both suppliers are open pull requests by the same author.
- **Licence.** `effMass`, `gravitationalCoupling` and `gravitationalCoupling_pos` in `Suggested.lean` follow `src/ProperTimeGeneralRelativity/Mass.lean` of `naype888-cloud/Proper-Time-General-Relativity` (Apache 2.0, unpublished; copyright line names Eduardo Nava-Hernandez); one docstring is nearly the same.
