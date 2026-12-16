# Review of SubcriticalBooleanPercolation (pull request #6620 at 3fd91dc)

**Verdict:** accepted

**Summary.** Accepted: every statement was recomputed, including the degenerate cases (`d = 0`, `d = 1`, `γ = 0`, `m_d ∈ {0, ∞}`, radii `≤ 0`), the explicit constants `21^d`, `161^d`, `3381^d` and all numerical Checks, and each locator was read in the four sources; nothing false or unsupported was found, and the Lean file elaborates with `sorry` as its only warning. There are two small corrections (a supplier pointer in the scope section and the description, and a hypothesis of 3.2 that the route of 4.5 does not secure) and four format notes, none blocking. Two facts are left for the human reviewers.

## C01 — The scope section points to SpatialPointProcessFoundations §§5.1, 5.3 and 6.1–6.2 for facts that are in §§5.1, 5.2 and 6.1

A reader who follows the pointer to check that "superposition, mapping, restriction and void probabilities" are the supplier's facts finds the Mecke equation at §5.3 and marking at §6.2, neither of which this roadmap uses, and does not find the void probabilities. On main, SpatialPointProcessFoundations has "5.2 Laplace functional and void probabilities", "5.3 The Mecke equation and factorial moments", "6.1 Mapping, restriction and superposition" and "6.2 Marking". In the "Consumed" bullet of Scope and ownership (line 548), write §§5.1, 5.2 and 6.1.

The description repeats it ("its §§5.1, 5.3 and 6.1–6.2 state the Poisson facts used here"); the right text is "its §§5.1, 5.2 and 6.1".

## C02 — The route of 4.5 applies the recursion lemma without securing its bound on `g`

In the finite case of 4.5 (line 515) `α₀` is chosen only so that `10^s K π_γ ≤ 1/2` beyond `α₀/10`, and 3.2 is then applied "as in 4.3". In 4.3 the hypothesis `g ≤ 1/4` on `[10, ∞)` of 3.2 comes from `γ m_d < C(d)`, which is not available at a general `γ ∈ Λ̂(ν)`: with `f(α) = K π_γ(α₀ α)` and `g(α) = γ K² ε(α₀ α/10)` one needs `γ K² ε(α₀) ≤ 1/4` as well, as the route of 4.4 says for its `M`. An implementer following the sentence meets an unmet hypothesis of `decade_recursion`. Add "and `γ K² ε(α₀) ≤ 1/4`" to the choice of `α₀` (possible since `m_d < ∞`). The factor `10^s` in the first condition is not needed by 3.2, which treats `ρ > 1` itself; it does no harm.

## N01 — Page numbers of [G] and [LP]

The pages given for [G] (pp. 3, 4–8, 10–12) are those of the arXiv v2 reprint, while the reference entry gives the journal range 1209–1220; say in the entry that pages refer to the arXiv version. In the authors' version of [LP], Theorem 16.4 and its proof are entirely on p. 169 (§16.3 opens p. 170), so "pp. 169–170" would read "p. 169".

## N02 — Two outside declaration names in code font

`ProbabilityTheory.germGrainSet_inter_nonempty_iff_measure_ne_zero_of_isOpen` (1.1 route and Prior formalization) and `TauCeti.Probability.IsPoissonRandomMeasure.capacityFunctional_germGrainSet` (Prior formalization) are PaperLib's; neither is in the pinned Mathlib or Tau Ceti, and the second carries the pinned library's namespace, so a reader searching the pins finds nothing. In the route of 1.1, where the name stands without its file, add "(not in the pinned libraries)".

## N03 — The recursion lemma in the Lean file

`decade_recursion` and its four private helpers are a proved statement about two real functions; it costs an implementer nothing and the README keeps the statement, so the file would be an acceptance test of the same strength without the hundred lines of proof. Keeping it is harmless; offered only.

## N04 — A Check that would tie the model to the fixed-radius one

With `ν = δ_r` this roadmap's percolation (open balls, chains of balls at distance `< 2r`) and that of InfiniteVolumeGibbsPointProcesses §4.1 (steps `≤ 2r`) are two definitions of one threshold. A Check saying that `criticalIntensity d δ_{1/2}` lies between `C(d) 2^d` and the supplier's `z_d` for the open-ball convention, or simply that `z₁ = ∞` there is consistent with `γ_c(δ_r) > 0` at `d = 1` here, would tell a reader the two conventions were compared.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 components of a ball union | `δ_{(0,1)}+δ_{(2,1)}` in ℝ; `x ∉ Σ`; `δ_{(0,0)}`; `d = 0` | Σ = (−1,1)∪(1,3), 2 not in component of 0; both sides false; Σ = ∅; ball is point iff r > 0 | true | none |
| 1.2 measurability | `r ≤ 0` crossings; rational-point negative control; `d = 0` | r = 0: event `{0 ∈ Σ}`, r < 0: ∅; balls `B(q, |q−z|)` cover ℚ^d, miss z; all sets ∅ or `{μ(A) ≠ 0}` | true | none |
| 2.1 superposition, translation | `γ₁ = γ₂ = 0`; doubling a configuration | intensity `(γ₁+γ₂)•m = γ₁•m + γ₂•m`; point mass at 0; doubled counts even, not Poisson(2) | true | none |
| 2.2 Boolean model of balls | atom of ν at 0; `d = 0`; `m_d = ∞` | grain `{0}` ∉ closure Σ with positive probability; read-off law δ₀ ≠ ν; hypothesis `meanVolume_lt_top` false, statement vacuous there | true with `hd`, `hν` | none |
| 2.3 one-ball laws | `d = 2`, `ν = ½δ₁+½δ₄`, `r = 1`, `γ = 1`; `a = 2`; `d = 1` inclusion; `d = 0` | exponents 9π/2, 2π: 0.99999928 ≥ 0.99813256; `P(A>2)` = 0.99813256; `(−r,r) ⊆ (c−ρ,c+ρ)` iff `|c|+r ≤ ρ`; d = 0 true value `1−e^{−γ}` vs formula 0 for r > 1 | true for `d ≥ 1` | none |
| 2.4 covering dichotomy | `γ = 0`, `m_d = ∞`; `d = 0`, `ν = δ₁`; `m_d < ∞` bound | Σ = ∅, P = 0; P = 1 − e⁻¹ = 0.632121 ≠ 0; `P ≤ pⁿ + γnκ_d ε(L/2) → 0` (L → ∞, then n → ∞) | true for `d ≥ 1` | none |
| 3.1 renormalisation | nets; `d = 0`; `d = 1`; atom of ν at α | `(10.5/0.5)^d = 21^d`, `(80.5/0.5)^d = 161^d`, product `3381^d`; π = 0, D = 0; spheres `{±10}`, 2 ≤ 21; closed `[α,∞)` needed for `P(H̃)` | true | none |
| 3.2 decade recursion | `f = 2`, `g = 0`; `f = ½`, `g = ¼` | `f(10⁴) = 2⁸ = 256`; constant ½ satisfies recursion, no decay; proof elaborates without `sorry` | true (proved) | none |
| 3.3 annulus crossings | `δ_{(0,2α)}`; net of unit sphere; `d = 0` | D = 4α, no crossing, so `{D ≥ 4α}` ⊄ crossing, `{D > 4α}` ⊆; `(21/20)/(1/20) = 21`; 0 ≤ 0 ≤ … | true | none |
| 4.1 explicit constant | `d = 1, 2`; `m_d = 0`; `m_d = ∞` | `C(1) = 1/45724644`, `C(2) = 1/522685767231684`; `f ≤ C₀²γm_d < ¼`, `g ≤ γC₀²m_d < ¼`; `0·∞ = 0 < C` only at γ = 0 | true | none |
| 4.2 `γ_c > 0 ⇔ m_d < ∞` | `d = 0`; `m_1 = ∞` in ℝ; `m_d = 0` | `m_0 = 1`, `γ_c = ∞`; only γ = 0 in the supremum, `γ_c = 0`; every γ admitted | true, no `d ≥ 1` needed | none |
| 4.3 moments of D | density `3ρ⁻⁴` on `[1,∞)`, d = 1; `d = 0`; Tonelli | `m_{1+s} < ∞` iff s < 2; D = 0 with `m_s = ∞`; `∫ s t^{s−1} ε(t) dt = m_{d+s}`; geometric sum `≤ (10ρ/A)^s/(1−10^{−s})` | true for `d ≥ 1` | none |
| 4.4 openness of Λ̂ | `m_d = ∞`, d ≥ 1; `d = 0`; recursion with `K = 21^d·3381^d` | Λ̂ = ∅; Λ̂ = (0,∞); `Kπ(Mα) ≤ (Kπ(Mα/10))² + (γ+η)K²ε(Mα/10)` since `C₀ ≤ K`; `π_{γ+η} ≤ π_γ + ηλ_d(B(0,100M))` | true | none |
| 4.5 moments of volume, count, diameter | Poisson tails; `d = 0`; `m_d = ∞`; radii ≤ 0 counted | `e^{20(½−log 2)} = 0.021006` vs exact 0.003454; `P(Po(8) ≥ 4) = 0.957620 ≥ ½`; `s/0 = 0`, moments 1; all three ∞; count of all centres is `Po(u/2)` | true for `d ≥ 1` | route of 4.5: C02 |
| Lean vs README, all 13 `sorry` statements | elaborated types read against the prose | `m_d` natural power (0⁰ = 1 = m₀), `m_{d+s}` real power; `hd` present in 2.2, 2.3, 2.4, 4.3, 4.5 and absent where `d = 0` holds | agree | none |

- Source locators checked against the text: 16 (G: 7, GT18: 5, GT17: 3, LP: 1); all at the stated place, with the page nuance of N01.
- Library declarations opened at the pin: 9 Tau Ceti (`Poisson/Basic.lean`, `Construction.lean`, `Independence.lean`, `Laplace.lean`, `Superposition/Basic.lean`, `Exp/Negative.lean`) and 9 Mathlib (`Measure/Support.lean`, `Measure/GiryMonad.lean`, `Measure/Continuity.lean`, `BorelSpace/Order.lean`, `Lebesgue/VolumeOfBalls.lean`, `EMetricSpace/Diam.lean`, `InfiniteSum/Real.lean`); all exist with the stated content. No Boolean-model or germ–grain declaration exists in the pinned Tau Ceti.
- Cross-roadmap citations resolved on main: 7 (table below).
- Elaboration: `sorry` the only warning, 13 of them; `decade_recursion` proved. One-tactic probe (`simp`, `rfl`, `trivial`, `infer_instance`) closes none of the 13.
- Automatic checks: all passed on this head; the two "lost binder" leads are `[MeasurableSpace Ω]` on `germGrainMeasure` and `booleanSet`, which do not use it.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Downstream use: 4.2 `γ_c(ν) > 0 ⇔ m_d < ∞`, 4 clauses: law → `booleanLaw` (2.1, pinned `poissonLaw`); percolation event → `Percolates` (1.1, measurable by 1.2); `γ_c` → `criticalIntensity` (2.1); moment → Mathlib `lintegral`. Stated in Lean.
- Downstream use: 4.5 with 4.4, 6 clauses: `Λ̂(ν)` → `annulusSubcriticalSet` (2.1) with `CrossesAnnulus` (1.1); `D`, `|C|`, `#C` → `clusterDiam`, `clusterVolume`, `clusterBallCount` (1.1, measurable by 1.2); moments `m_{d+s}` → Mathlib; `d ≥ 1`, `s > 0` → hypotheses. Stated in Lean.
- Downstream use: 2.4 covering dichotomy, 3 clauses: event `{Σ = ℝ^d}` → `ballUnion` (1.1, measurable by 1.2); law → `booleanLaw`; `γ > 0 ∧ m_d = ∞` → explicit. Stated in Lean.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | RandomClosedSetsAndBooleanModels §4.1 | yes, main | yes: `IsBooleanModel`, almost sure closedness of the union set | copies in Lean agree with the owner's text |
| 2.2 (bullet, Check) | RandomClosedSetsAndBooleanModels §4.2 | yes, main | yes: volume fraction `1 − exp(−γ E V_d(Ξ₀))` | Check only |
| supplier contracts | RandomClosedSetsAndBooleanModels Conventions, §1.2 | yes, main | yes: `Eucl`, `compactsMeasurableSpace` | |
| Summary, Scope | RandomClosedSetsAndBooleanModels, Downstream consumers | yes, main | yes: "continuum percolation, which takes the Boolean model of 4.1" | |
| Scope | InfiniteVolumeGibbsPointProcesses §§4.1–4.2 | yes, main | yes: fixed-radius zero–one law, threshold, scaling, bounds | not a supplier |
| Scope | InfiniteVolumeGibbsPointProcesses, beyond-scope list | yes, main | yes: "percolation with random radii (Hall, Gouéré)" | |
| Scope | SpatialPointProcessFoundations §§5.1, 5.3, 6.1–6.2, 7.4 | yes, main | partly: void probabilities are §5.2 | C01 |

Overlap check: read ShotNoiseAndCampbellTheorem, RandomClosedSetsAndBooleanModels, SpatialPointProcessFoundations, and InfiniteVolumeGibbsPointProcesses; the Boolean model → RandomClosedSetsAndBooleanModels §4.1 (consumed); the fixed-radius threshold → InfiniteVolumeGibbsPointProcesses §§4.1–4.2 (not restated); random radii, clusters of open-ball unions and the covering dichotomy → this roadmap, owned nowhere else on main or in the open pull requests searched.

Source independence: 9 passages compared with 4 sources (routes of 2.4, 3.1, 3.2, 3.3, 4.1, 4.4, 4.5 twice, and the docstring of 3.1), none shared beyond formulas; largest share G, 7 of 16 locators; contents compared with G (§§1, 2, 3.1–3.3): independent, since Layers 1–2 have no counterpart there and Layer 3 joins G §3.1, Lemma 3.7 of §3.2 and GT17 Proposition 12.

Research link: Layers 3–4 are Gouéré (2008), Theorems 2.1–2.2, and Gouéré–Théret (2017, Appendix A; 2018, Theorems 1–2), the subcritical regime of continuum percolation with unbounded radii; rests on the README's references and the four texts read.

## Not verifiable

- The description's sentence that Tau Ceti's main branch, after the pin, has `TauCeti.IsBooleanModel`, `TauCeti.germGrainMeasure`, `TauCeti.booleanSet`: only the pin was read; they are absent there.
- The PaperLib, random-fields and formal-papers-2023 declarations named under Prior formalization: outside repositories, not opened.
- Whether the printed pages of the published [G] and [LP] agree with the arXiv and authors' versions read.

## Source issues

- **Error** in GT18 at proof of Theorem 8, p. 5: the source says the event that the diameter is at least 4α lies in the crossing event from S(α) to S(2α); it should be diameter strictly greater than 4α (one open ball B(0, 2α)); affects nothing.
- **Misprint** in GT18 at proof of Lemma 12, p. 8: the source says the union bound carries the factor K²(1+r)²(1+s)²; it should be K²(1+r)^d(1+s)^d, as in the statement and the next line; affects nothing.
- **Misprint** in GT17 at proof of Theorem 11, p. 21: the source says that all such α belong to the set I of intensities; it should be all such λ; affects nothing.

## For the human reviewers

- Licence: [LP] was read from the authors' version on a page of the first author's institute (`stoch.math.kit.edu/img/Last/lastpenrose2017.pdf`), cited in References line 644.
- Reuse: the route of 1.1 (README lines 105–107) credits PaperLib (google-deepmind/formal-papers) for its first clause; no Lean text of that repository was compared with `Suggested.lean`.
