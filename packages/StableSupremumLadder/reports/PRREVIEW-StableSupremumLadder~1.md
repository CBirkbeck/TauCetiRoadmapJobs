# Review of StableSupremumLadder (pull request #5302 at 239bb18)

**Verdict:** accepted

**Summary.** Accepted: no finding. The formulas were recomputed (ladder exponent and its two marginals, the tail `a^{1/α−1}/Γ(1/α)` of the gap lengths, the terminal-jump law and the record weight, the two sides of the duality at `F = e^{−qσ}`), every Check was evaluated, the Duquesne–Le Gall locators were read at their pages, and each supplier section was opened; all agree with the statements, and the Lean file builds with `sorry` as its only warning. There are one small correction (a supplier citation that points at a literature pointer instead of the two sections that give the fact) and three format notes, none blocking. Bertoin's and Kyprianou's books could not be read, and three points are left for the human reviewers.

## C01 — The converse "this Laplace functional characterizes a Poisson random measure" is cited to a supplier section that only points to the literature for it

In step 4 of the route of §2.3 (line 466) the passage from "Poisson counts on short strips" to `IsPoissonRandomMeasure` for the whole point measure is cited to SpatialPointProcessFoundations §5.2, and the supplier contracts repeat it ("and the characterization it records", line 996). That section proves the direct formula (`IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg`); for the converse it has one sentence giving a book locator and no target. An implementer who opens §5.2 finds nothing to apply.

The fact is nevertheless owned by the supplier: its §2.2 states that the Laplace functional determines the law of a random measure (`map_eq_of_laplaceFunctional_eq`, for a finite `P`), and its §5.1 gives a Poisson random measure of any σ-finite intensity (`isPoissonRandomMeasure_poissonLaw`), whose Laplace functional is the same by §5.2; so the law of the point measure is `poissonLaw (Leb|_{(0,∞)} ⊗ N*)`, and being Poisson is a property of the law together with measurability (step 3). The smallest change: in step 4, in the *Needs* line of §2.3 and in the contract line, cite SpatialPointProcessFoundations §2.2 and §5.1 for the converse beside §5.2.

## N01 — `Suggested.lean` imports another roadmap's module

Line 2 imports `TauCetiRoadmap.SpectrallyPositiveLevyProcesses.Suggested`, where the aim is Mathlib and `TauCeti.*` modules only. The module docstring says why (the stable process, `restart`, `stopBefore` and `IsExcursionMeasure` exist only there), and SpectrallyPositiveLevyProcesses on main imports its own suppliers the same way; the file builds through that chain. Nothing to change unless the project decides otherwise (see the last section).

## N02 — `stoppedAbove` has the short name of a Mathlib declaration

Mathlib has `MeasureTheory.stoppedAbove` (`Mathlib.Probability.Martingale.BorelCantelli`). Inside the roadmap's namespace the local definition wins, but a file that opens both `MeasureTheory` and `TauCetiRoadmap.StableSupremumLadder` gets "ambiguous term" (it happened in a scratch `#check @stoppedAbove`). A longer name, for instance one that says "path", would avoid it.

## N03 — Two inputs are named without a declaration or a locator

Step 5 of §3.2 (line 688) uses the strong law of large numbers along integers; Mathlib's `ProbabilityTheory.strong_law_ae` provides it and could be listed in the *Needs* line, or the step could use the Chebyshev and Borel–Cantelli argument that §4.2 writes out. In §3.3 (line 718) "DLG's `λ/ψ^{−1}(λ)`" has no locator; it is in DLG §1.4.3, p. 43.

## Questions for the author

- §4.1 (line 752) says that Duquesne's display of the excursion marks shows `(S_{d_j}, X_{d_j})` where the increments are meant. In the arXiv version of the paper (math/0509522v1, p. 7, read through OCR) the last two entries of that point measure carry the increment sign. Is the remark about the printed version only? The Annals text could not be read, so this was not checked; if it holds for the print only, saying "in the printed version" would help a reader who holds the preprint.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `reverseAt`, `map_reverseAt` | `x(s) = −s`; `x = 1_{[1,∞)}`, `t = 2`; `t = 0` | drift: `−t + (t−s) = −s`; step: `1 − x((2−s)−)` is `0` for `s<1`, `1` for `s≥1`; `t=0`: both sides constant `x_0` | holds; càdlàg on every path, jump `x_0` at `t` only | none |
| 1.2 `lintegral_jumpPointMeasure` | Poisson rate `λ`, `G = 1_{(0,t]}`; Brownian `f = r²`; `ν{0}` | `λt = λt`; `0 = 0` while grid sums tend to `b − a`; `LevyTriplet.measure_zero` gives `ν{0} = 0`, so no mass at `r = 0` on the right | holds | none |
| 1.3 closedness, zero test, `ae_supZeroSet` | `−min(s, |s−√2|)`; `s − 2·1_{[1,∞)}`; tent then `s−2` then `−1`; `r > r'` | `Z∩[1,2] = {√2}`; `S−x = 2` at `1`, `Z ⊇ [0,1)`; `S−x = 3−s` on `[2,3)`, `2` at `3`; `Icc` empty, `B = ∅` | holds; Checks true | none |
| 2.1 `IsSupMarkovLocalTime`, `exists_tendsto_supGapCount` | `L_t = t`; `2L`; `E[(N/Π)²]`; `E[(1−h)^N]`; paths `x, y` of the Check | `A_z = z` passes restart, fails support; `(2−p)/Π(u)²`; `p(1−h)/(p+(1−p)h) → 1`; `N_1(3/2)` is `1` and `0`, `N'_1(3/2) = 0` both | holds; wrong models excluded by the support clause | none |
| 2.2 regeneration, `exists_ladder` | `z = 0`; `q = λ = 0` | `A_0 = 0` a.s., left side `1`, right `e^0 = 1`; both `1` | holds | none |
| 2.3 marked excursions, `N*` | `ω = −s` then `1/2`; `G = 1`; uniqueness | `freezeTime = 1`, `lifetime = ∞`; both sides `∞`; `N*(A) = ` mean count on `(0,1] × A` | holds | none |
| 2.4 Markov property under `N*` | `F = G = 1`; `x = 1 − |1−s|`, `y = −1` | both `N*(σ > t)`; `firstPassage 1 x = ∞`, path continues below `0` | holds | none |
| 3.1 `ladderExponent`, `exists_pos_ladder` | `α = 3/2, q = λ = 1`; `q = 0`; `λ = 0`; `q = λ = 0`; `λ → ∞` | `1/(2/3) = 3/2 = αλ^{α−1}`; `λ^{α−1}`; `q^{1−1/α}`; `0`; `(b(q) − b)λ^{α−1}` bounded forces `b(q) = b` | holds; plain quotient would give `0/0 = 0` | none |
| 3.2 normalized local time, count | `α = 2`; tail of `q^{1−1/α}`; variance bound | `ε⁻¹·2(ε/√2)S^B = S`; `a^{1/α−1}/Γ(1/α)`, `√π` at `α = 2`, agreeing with `√(πa/2)·N_a → ℓ` for `B`; `≤ 2z/N*(inf ω < −ε)` | holds | none |
| 3.3 `IsSupLocalTime.ladder` | `α = 2`; `α = 3/2, q = 8` | `(q − λ²)/(√q − λ) = √q + λ`; `8^{1/3} = 2`, `e^{−2}` against `e^{−4}` for `Φ` | holds | none |
| 4.1 supports, terminal jump | `f = 1{z > δ}`, `α = 3/2, δ = 1/4`; jump to a new supremum at `t`; ladder-height tail | `δ^{1−α}/(α(α−1)Γ(−α)) = δ^{1−α}/Γ(2−α) = 2/√π`; `S_s < S_t` but `L_s = L_t`; tail of `λ^{α−1}` is `δ^{1−α}/Γ(2−α)`, the same | holds; (1.3) as DLG p. 22 | none |
| 4.2 record jumps | `δ ↓ 0`; D03's weight | `w ∼ δ^{1−α}/Γ(2−α)`; `∫_δ^∞ rπ(dr) = αδ^{1−α}/Γ(2−α)`, ratio `1/α` | holds; `0 < δ < u` eventually on `𝓝[>] 0` | none |
| 4.3 duality | `F = e^{−qσ}`; local time `2L` | left `N((1−e^{−qζ})/q) = q^{1/α−1}`; right `∫ e^{−zq^{1−1/α}} dz = q^{1/α−1}`; `2q^{1/α−1}` | holds; statement is DLG Prop. 1.1.4 with `L_∞ = ∞` | none |
| Conventions: `Q` is a probability | `n = 0` in `HasIndepIncrements` | `iIndepFun.isProbabilityMeasure` closes it (elaborated) | holds | none |
| `π(dr) = r^{−1−α}/Γ(−α) dr` | sign of `Γ(−α)`; exponent | `Γ > 0` on `(−2, −1)`; `∫(e^{−λr} − 1 + λr) r^{−1−α} dr = Γ(−α)λ^α` | holds | none |
| Lean context | `#check @name` for all 48 declarations | every theorem carries `hα`, `hQ`, `hL`, `hN` explicitly; section variables are implicit carriers only | README and Lean generality agree | none |

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LevyProcesses §1.1 | yes | yes | `IsLevyProcess`, with `X_0 = 0` a.s. |
| 1.1 | SkorokhodSpace §1.1 | yes | yes | `Cadlag.ofFun` |
| 1.1 | SkorokhodSpace §1.4 | yes | yes | `measurable_eval₂`, `measure_ext_of_eval` |
| 1.1 | SkorokhodSpace §1.5 | yes | yes | `Cadlag.stop` |
| 1.2 | LevyProcesses §1.1 | yes | yes | |
| 1.2 | LevyProcesses §2.1 | yes | yes | `tendsto_integral_div`, bounded continuous `f` vanishing near `0` |
| 1.2 | LevyProcesses §5.1 | yes | yes | any filtration with independent later increments |
| 1.2 | SpectrallyPositiveLevyProcesses §1.4 | yes | yes | `ν(dx) = x^{−1−α}/Γ(−α) dx`, in prose there |
| 1.2 | SpectrallyPositiveLevyProcesses §4.2 | yes | yes | `stopBefore` |
| 1.2 | SkorokhodSpace §1.1 | yes | yes | `finite_setOf_jumpSize_gt` |
| 1.2 | SkorokhodSpace §1.4 | yes | yes | |
| 1.2 | SkorokhodSpace §3.1 | yes | yes | `measurable_maxJump` |
| 1.3 | SpectrallyPositiveLevyProcesses §1.1 | yes | yes | no negative jumps a.s. |
| 1.3 | SpectrallyPositiveLevyProcesses §2.1 | yes | yes | `runningInf`, `firstPassageBelow` |
| 1.3 | SpectrallyPositiveLevyProcesses §2.4 | yes | yes | `T_0 = 0`; upward regularity iff unbounded variation |
| 1.3 | SkorokhodSpace §1.4 | yes | yes | |
| 1.3 | SkorokhodSpace §1.5 | yes | yes | |
| 1.3 | SkorokhodSpace §3.1 | yes | yes | `runningSup` |
| 2.1 | LevyProcesses §5.1 | yes | yes | |
| 2.1 | SpectrallyPositiveLevyProcesses §1.4 | yes | yes | `map_scale`, for `α ∈ (1, 2]` |
| 2.1 | SpectrallyPositiveLevyProcesses §2.1 | yes | yes | `negPath`; the hull keeps independent increments |
| 2.1 | SpectrallyPositiveLevyProcesses §2.4 | yes | yes | |
| 2.1 | SpectrallyPositiveLevyProcesses §3.2 | yes | yes | `restart`, `reflected_add` on every path |
| 2.1 | SkorokhodSpace §1.2 | yes | yes | `ofContinuous` |
| 2.1 | SkorokhodSpace §1.4 | yes | yes | |
| 2.1 | SkorokhodSpace §1.5 | yes | yes | |
| 2.1 | SkorokhodSpace §3.1 | yes | yes | |
| 2.1 | SkorokhodSpace §3.2 | yes | yes | `firstPassage`, strict |
| 2.2 | LevyProcesses §5.1 | yes | yes | |
| 2.2 | SpectrallyPositiveLevyProcesses §2.1 | yes | yes | |
| 2.2 | SpectrallyPositiveLevyProcesses §3.2 | yes | yes | |
| 2.2 | SkorokhodSpace §1.5 | yes | yes | |
| 2.2 | SkorokhodSpace §3.1 | yes | yes | |
| 2.3 | LevyProcesses §5.1 | yes | yes | |
| 2.3 | SpectrallyPositiveLevyProcesses §2.1 | yes | yes | |
| 2.3 | SpectrallyPositiveLevyProcesses §4.2 | yes | yes | `stopBefore`; its counting route, restated here |
| 2.3 | SpatialPointProcessFoundations §5.1 | yes | yes | definition includes measurability; `intensity_eq` |
| 2.3 | SpatialPointProcessFoundations §5.2 | yes | the formula yes; the converse is a literature pointer there | C01: §2.2 and §5.1 give it |
| 2.3 | MarkovChainsAndRenewal 7.2 | yes | yes | for `λ > 0`; rate `0` treated in the step |
| 2.3 | StochasticCalculus §0.6 | yes | yes | |
| 2.3 | SkorokhodSpace §1.4 | yes | yes | |
| 2.4 | LevyProcesses §5.1 | yes | yes | |
| 2.4 | SpectrallyPositiveLevyProcesses §2.4 | yes | yes | |
| 2.4 | SpectrallyPositiveLevyProcesses §3.2 | yes | yes | |
| 2.4 | SpectrallyPositiveLevyProcesses §4.4 | yes | yes | the model route, for `X − I` |
| 2.4 | SkorokhodSpace §1.4 | yes | yes | |
| 2.4 | SkorokhodSpace §1.5 | yes | yes | `stop`, `shift` |
| 2.4 | SkorokhodSpace §3.1 | yes | yes | |
| 2.4 | SkorokhodSpace §3.2 | yes | yes | `measurable_firstPassage`, fixed barrier, as the step says |
| 3.1 | SpectrallyPositiveLevyProcesses §1.2 | yes | yes | `logLaplace_map_eq` |
| 3.1 | SpectrallyPositiveLevyProcesses §1.4 | yes | yes | |
| 3.1 | SpectrallyPositiveLevyProcesses §2.3 | yes | yes | `−I_{e_q}` exponential of rate `Φ(q)`, independent of `X_{e_q} − I_{e_q}` |
| 3.1 | SpectrallyPositiveLevyProcesses §2.4 | yes | yes | |
| 3.2 | LevyProcesses §5.1 | yes | yes | |
| 3.2 | SpectrallyPositiveLevyProcesses §1.4 | yes | yes | |
| 3.2 | SpectrallyPositiveLevyProcesses §2.1 | yes | yes | |
| 3.2 | SpectrallyPositiveLevyProcesses §2.4 | yes | yes | |
| 3.2 | SpatialPointProcessFoundations §5.1 | yes | yes | infinite count on infinite intensity |
| 3.2 | SpatialPointProcessFoundations §5.3 | yes | yes | Mecke, `SFinite` intensity; here σ-finite |
| 3.2 | SkorokhodSpace §1.4 | yes | yes | |
| 3.2 | SkorokhodSpace §1.5 | yes | yes | |
| 3.2 | SkorokhodSpace §2.3 | yes | yes | `tendsto_modulus` |
| 3.2 | SkorokhodSpace §3.1 | yes | yes | |
| 4.1 | SkorokhodSpace §1.1 | yes | yes | `jumpSize` is a distance |
| 4.1 | SpectrallyPositiveLevyProcesses §1.4 | yes | yes | |
| 4.2 | SpatialPointProcessFoundations §5.1 | yes | yes | |
| 4.2 | SkorokhodSpace §1.1 | yes | yes | |
| 4.2 | SkorokhodSpace §3.1 | yes | yes | |
| 4.3 | SpectrallyPositiveLevyProcesses §2.2 | yes | yes | `lintegral_exp_firstPassageBelow` |
| 4.3 | SpectrallyPositiveLevyProcesses §4.1 | yes | yes | `lifetime` |
| 4.3 | SpectrallyPositiveLevyProcesses §4.2 | yes | yes | `IsExcursionMeasure`, `ae_excursionAt`, compensation formula |
| 4.3 | SpectrallyPositiveLevyProcesses §4.3 | yes | yes | `ae_apply_zero` (unbounded variation), `lintegral_one_sub_exp_lifetime` |

- Source locators checked against the text: 14 in DLG (pp. 19–24, 27, 43, 48; printed pages read from the page feet) and 3 in D03 through the OCR of arXiv:math/0509522v1, pp. 7–8; all agree.
- Library declarations opened at the pin: `Submartingale.ae_tendsto_limitProcess` (`Mathlib/Probability/Martingale/Convergence.lean`, ℕ-indexed, finite measure), `TendstoInMeasure.exists_seq_tendsto_ae` and `tendstoInMeasure_ae_unique` (`Mathlib/MeasureTheory/Function/ConvergenceInMeasure.lean`, no finiteness assumption), `ContinuousMap.measurableSpace` (Borel), `iIndepFun.isProbabilityMeasure`, `strong_law_ae`; Tau Ceti has `Cadlag`, `IsLevyProcess`, `IsPoissonRandomMeasure` and no reversal, supremum local time or ladder process.
- Cross-roadmap citations resolved: 72, all found on main; one points at the wrong subsection (C01).
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Build: `lake build TauCetiRoadmap.StableSupremumLadder.Suggested` completed, `sorry` the only warning of the file (29 targets); no `set_option`, no sorried data.
- One-tactic probe on a scratch copy (`simp`, `rfl`, `infer_instance`): none of the 29 targets closes. The two proved declarations are marked as a check and as a projection of a target.
- Headlines (Summary): counting local time, marked excursions, ladder process, supports and overshoots and records, duality; each is stated in `Suggested.lean`.
- Overlap check: read StableHeightProcess, StableLevyTrees, SpectrallyPositiveLevyProcesses, LevyProcesses, SkorokhodSpace; the supremum local time, `N*`, the ladder process, the reversal and the jump compensation formula are owned here and cited by the first two; `−I`, Itô's measure `N` and first passage are owned by SpectrallyPositiveLevyProcesses and cited here; nothing has two owners. Ownership against the open pull requests was checked by search over their heads.

Downstream use: `exists_isSupLocalTime` (the local time the height-process roadmap reads on reversed paths), 5 clauses: stable law `Q` → SpectrallyPositiveLevyProcesses §1.4; `supApprox`, convergence in measure → §3.2 and Mathlib `TendstoInMeasure`; Borel, monotone on every path → §2.1 step 12; good sequence → §3.2 step 3; prefix functional on `reverseAt t x` → §§1.1, 3.2.

Downstream use: `IsSupLocalTime.ladder`, 4 clauses: inverse `A_z` → `supInverse`, SkorokhodSpace §3.2; restart → SpectrallyPositiveLevyProcesses §3.2 and §2.1; exponent → `ladderExponent`, §3.1; diagonal value → the `if` branch of the definition.

Downstream use: `lintegral_reverseAt_excursion`, 5 clauses: `N` → `IsExcursionMeasure`, SpectrallyPositiveLevyProcesses §4.2; `ζ` → its §4.1; reversal → §1.1; `L` and `A_z` → §§3.2, 2.1; stopping → SkorokhodSpace §1.5. A scratch `#check` of the three statements elaborated with no further instance argument.

Source independence: 14 passages compared with 2 sources (DLG, D03), none shared beyond a quoted four-word phrase; largest share DLG, 31 of 64 source mentions; contents compared with DLG (its §§1.1.1–1.1.2 against four layers and thirteen sections): independent. B96 and K14 could not be read.

Research link: Layers 2–4 state Lemmas 1.1.1–1.1.3, (1.3), Proposition 1.1.4 and (2.10) of Duquesne and Le Gall (2002) for the stable process, the inputs of their height process and of their convergence theorem for Galton–Watson forests; Duquesne (2003) fixes the same normalization. Rests on DLG as read and the README.

## Not verifiable

- B96 (Bertoin, *Lévy Processes*): no legal copy found; the locators into chapters IV and VII (Lemmas IV.1–IV.3, Theorem IV.4, Proposition IV.5, Theorem IV.10, Corollary IV.11, Theorem VII.4 (ii)) were not read. The route of §2.1 was checked as mathematics, step by step.
- K14 (Kyprianou), Theorem 4.4, (4.7), p. 99: paywalled; not read. §1.2 proves its statement without it.
- D03, printed p. 1003: the journal text is not reachable; Remark 3.1, the normalization and (4) were read in the arXiv version by OCR, where the normalizing constant of (4) is partly illegible.

Automatic checks set aside as false positives: the scan for TeX syntax flagged subscripts such as `A_{z−}` that stand inside inline code spans wrapping over a line end (lines 348–349, 425–426, 479–480); they are code, not TeX.

## Source issues

- none

## For the human reviewers

- Licence: README "Prior work" (line 1010) names the author's own Lean library random-trees-lean (tag v1.0.1, Apache-2.0) as proving versions of §§1.1, 1.2, 3.2–3.3, 4.1. It was not opened; `Suggested.lean` was not compared with it.
- Not tested: B96 has the second largest share of the locators (21 mentions) and could not be read; the wording and order of §2.1's thirteen steps were not compared with its §IV.2.
- Scope of the Lean file: `Suggested.lean` line 2 imports SpectrallyPositiveLevyProcesses' `Suggested.lean`, since the stable process on `D` is not in the pinned Tau Ceti; main's supplier does the same. Whether headlines may rest on a roadmap's module is a project decision.
