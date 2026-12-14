# Review of PoincareBendixson (pull request #6303 at ca3a4ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 468 changed lines since `c5d46a6`. The seven new sections of Layer 2 (2.4 chain recurrence to 2.10 periodic discs) were checked statement by statement, every Check and route was recomputed, and the comparisons with ArithmeticDynamics §2.18, SolitaryWavesAndBlowUp §6.4 and LyapunovStabilityOfODEs §1.2 were checked against those roadmaps: all are true, and no layer or item of the README on `main` is lost. There are two small corrections, the `*Needs:*` line of 2.8 and one sentence of the description, and two format notes; none blocks. Left for a human: whether this roadmap is the right home for the new sections, which none of its own results uses, and two ownership overlaps with other roadmaps.

## C01 — The three comparisons that close 2.8 use sections of other roadmaps that its *Needs:* line does not list

An implementer or the graph of stated needs reads 2.8 as resting on Mathlib alone, but the paragraph on the Fatou set uses ArithmeticDynamics §2.18, and the next two paragraphs state equivalences with the stability of SolitaryWavesAndBlowUp §6.4 and with `IsLyapunovStable` of LyapunovStabilityOfODEs §1.2 (README 634–651). The *Needs:* line (670–671) lists only Mathlib. All three statements are true. For the first, a Fatou point has an open neighbourhood on which the iterates are uniformly equicontinuous, which gives `EquicontinuousAt`. For the second, with `X₀ = X` and `dist₀ = dist` the stability of `{x}` is `Metric.equicontinuousAt_iff` with `φ t x = x`. For the third, under the uniqueness hypothesis stated there, the existence clause and the bound match, and the 1.2 bullet `f x₀ = 0` gives the fixed point.

The smallest repair is to add the three sections to the *Needs:* line, marked as used by the comparisons only. None of the three roadmaps names this one on a *Needs:* line, so this creates no cycle. The alternative is to mark the three paragraphs as comparisons that are not targets of 2.8.

## C02 — The description's open points omit the two targets of this roadmap that its definitions rely on

The description says that "theorems that a definition needs in order to be well defined or to identify two sets are stated as targets, listed under the open points", but its first open point names no section of PoincareBendixson. Two qualify:
- 2.9, *The orbit as a set* (README 687–693): `IsTopologicalSink T x` is defined at the point `x`, and calling the orbit `O` a sink needs it.
- 2.5, *Equivalence* (471–476): the chain-recurrence classes need chain equivalence to be an equivalence relation.

Adding "PoincareBendixson §2.5 (chain equivalence is an equivalence relation) and §2.9 (a sink depends only on its orbit)" to that item would make the sentence true.

## N01 — Seven names in code font in 2.4–2.9 are declared nowhere

The names are `chainRecurrentSet` (391), `chainClass` (465), `IsTrappingRegion` (509), `IsAttractingBlock` (510), `IsFiltrating` (557), `maximalInvariantSet` (560) and `IsTopologicalSink` (678). `Suggested.lean` declares none of them, while every other name of this roadmap's own in code font is declared there. A reader cannot tell these proposed names from declarations, and HyperbolicDynamicsAndThermodynamicFormalism §8.13 already cites `IsTopologicalSink` as if it were one. Saying once that they are proposed names, or writing them in prose, would settle it. They should not be added to the Lean file, since no headline theorem needs them.

## N02 — The new sections cite no source for their definitions

A reader cannot match the conventions of 2.4–2.10 with the papers that use them. Two that I read agree with the text:
- Renormalizable maps in 2.10 are defined as in Crovisier–Pujals–Tresser, *Mildly dissipative diffeomorphisms of the disk with zero entropy*, arXiv:2005.14278, §1 b, p. 3: a disc whose first `k − 1` images miss it and whose `k`-th image lies in it, with `k > 1`.
- The one-step chains of 2.4 are the ε-pseudo-orbits of Bonatti–Crovisier, *Récurrence et généricité*, arXiv:math/0306383, §1.2.1.

A locator for each definition would help a reader; which sources to cite is the author's choice.

## Previous findings

The previous review was of the pull request that brought this roadmap to `main`.
- C01 (the unused hypothesis `hW` of `Flow.exists_fixed_mem_of_closure_subset`): repaired on `main`. The declaration takes any subset `W` and its docstring says "open or not". The README, 7.3, says the bullet "holds for a flow on any subset `W` of `S²`, open or not".
- D01 (LyapunovStabilityOfODEs 2.2 restates the ω-limit set of a bounded solution without citing this roadmap): stands. LyapunovStabilityOfODEs is now on `main`, and its 2.2 (README 213–249) still names no section of this roadmap. That text lies outside this folder and is untouched by the change; it is listed for the human reviewers.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.4 Check: a periodic point is chain recurrent | `fⁿ x = x`, `T = 0` and `T = 5` | time `nT ≥ T`; `φ (nT) x = x`, so `(x, x)` lies in every `V`; at `T = 0` the time is `0` | holds with no hypothesis |
| 2.4 maps: chain ⇒ one-step chain; converse under `UniformContinuousOn` | `(V,1)`-chain with `tᵢ = 3`; one-step `W`-chain of length `n` repeated `T` times | inserted `f yᵢ, f² yᵢ ∈ A` (`MapsTo`); `nT` steps cut into `n` blocks of `T`, each `(f^[T] y_{jT}, y_{(j+1)T}) ∈ V` | holds |
| 2.4 Check `x/2` on `ℝ` | maximum `M = |yᵢ|`, attained at `i ≥ 1` | `M < M/2 + ε`, so `|x| ≤ M < 2ε` for every `ε`: only `0` | holds |
| 2.4 Check circle lift `x + sin²(πx)/(2π)` | derivative, periodicity, fixed points | `F′ = 1 + sin(2πx)/2 ∈ [1/2, 3/2]`; `F(x+1) = F x + 1`; fixed iff `sin(πx) = 0`: only `0` | homeomorphism; whole circle chain recurrent, orbits not recurrent |
| 2.4 Check: one-step without uniform continuity | `n = 2`, `ε = 0.6`: chain `0, 2, 4.5, 0` | `f 0 = 2`; `f 2 = 4`, `|4 − 4.5| = 0.5 < ε`; `f 4.5 = 0`; `f^[t] y = 0` needs `f^[t−1] y = 2m + 1/m`, never a value | `0` one-step recurrent, not chain recurrent |
| 2.4 Check `x/2` on `[0,1]`, `1` to `1/2` | `ε = 0.2`, `T = 2` | `y₁ < 0.25 + 0.2 = 0.45`; `y < 0.45 ⇒ y/4 + 0.2 < 0.32`; never `1/2` | `1` does not chain to `1/2` |
| 2.5 Check `x²` on `[0,1]` (seeded) | `ε = 0.2`, `T = 3`; `x = 1/2`, `c = 3/8`, `ε = 1/8` | `0.9^16 = 0.185 < 0.2`: `1` chains to `0`; from `0`: `y < 0.4 ⇒ y² + 0.2 < 0.36`; from `1/2`: `y ≤ 3/8 ⇒ y² + 1/8 ≤ 17/64 < 3/8` | classes `{0}`, `{1}`; `1/2` not recurrent |
| 2.5 equivalence and the route for maps (C02) | `T = 3`, chain of `L = 7` steps | `7 = 3 + 4`, blocks of 3 and 4 `≤ 2T − 1 = 5`; transitivity is concatenation | holds |
| 2.6 Checks and the attractor of a block | `x/2`, `D = [−1,1]`; `−x/2`, `U = (−1,3)`; `2x`, `(−1,1)` | `Λ = ⋂ [−2⁻ⁿ, 2⁻ⁿ] = {0}`; `f '' [−1,3] = [−3/2, 1/2] ⊄ U`; `f² '' [−1,3] = [−1/4, 3/4] ⊆ U`; `f⁻¹' [−1,1] = [−1/2, 1/2]` | holds |
| 2.6 route for `Λ ⊆ f '' Λ` | `y ∈ Λ`, sets `f^[n] '' D ∩ f⁻¹' {y}` | nonempty since `y ∈ f^[n+1] '' D`; closed (`T₁`, `f` continuous); decreasing; intersection is a preimage in `Λ` | holds |
| 2.6 gloss on 2.3 and 6.3 (affected; 2.3 and 6.3 seeded) | `sin x`, `A = [0,π]`, `N = [π/2, π]`; 6.3 annulus, `N = {1 ≤ r ≤ 3/2}` | `int_A N = (π/2, π] ⊇ φ t '' N` for `t > 0`; `int_A N = {1 ≤ r < 3/2}`, radius decreasing; `U ∩ A ⊆ N` with `U` open ⟺ `φ t '' N ⊆ int_A N` | gloss matches 2.3's Lean hypotheses |
| 2.7 Check square (seeded) | `f(x,y) = (x/2, 2y)` | `f '' ([−1,1] × ℝ) = [−½,½] × ℝ ⊆ V`; `f⁻¹' (ℝ × [−1,1]) = ℝ × [−½,½] ⊆ W`; maximal invariant set `{(0,0)}` | holds |
| 2.7 full orbits in a filtrating set | `x` in the right side; backward points `vₙ ∈ V` | unique by injectivity; `f⁻¹' W ⊆ W` puts `vₙ ∈ W`; `f '' V ⊆ V` puts `fⁿ x ∈ V` | both inclusions hold |
| 2.7 homeomorphism swap | `V` trapping for `h` | `h '' cl V ⊆ V ⟺ h.symm⁻¹' cl V ⊆ V`: repelling for `h.symm`; same for `W` | holds |
| 2.8 Checks (seeded) | `x e^(−t)`, `2x`, `y = 0.1` | `|φ t y| ≤ 0.1` for `t ≥ 0`; `|φ.reverse t y| = 0.1 eᵗ`; `2ⁿ · 0.1` unbounded; `2⁻ⁿ · 0.1` | forward and backward as stated |
| 2.8 Check `z e^(i‖z‖t)` | `z₀ = 1`, `η = 0.1`, `t = π/0.1` | flow law holds since `‖φ t z‖ = ‖z‖`; angle `ηt = π`; distance `1.1 + 1 = 2.1 = (2+η)‖z₀‖` | `z₀` not stable, circles stable |
| 2.8 iterates (converse) | `n = mq + r` | `(Tʳ a, Tʳ b) ∈ V` for `(a,b) ∈ W`, `r < m` (uniform continuity), `a = T^{mq} x` | holds |
| 2.8 comparison, LyapunovStabilityOfODEs §1.2 (C01) | `f = 1`, `φ t y = y + t`; `f = −x`, `φ t y = y e^{−t}` | isometries but no zero of `f`: `IsLyapunovStable` false; `f 0 = 0`, `|φ t y| ≤ |y|`: both sides true | holds |
| 2.8 comparison, SolitaryWavesAndBlowUp §6.4 (C01) | `{x}`, `φ t x = x`, `X₀ = X`, `dist₀ = dist`, `𝕋 = [0,∞)` and `ℝ` | `dist(φ t y, x) < ε` for all `t ∈ 𝕋` is `Metric.equicontinuousAt_iff` (pin) with `φ t x = x` | holds, both time ranges |
| 2.8 comparison, ArithmeticDynamics §2.18 (C01) | `U` open, `x ∈ U`, `UniformEquicontinuousOn` | `U ∈ 𝓝 x`, so the within-`U` equicontinuity is `EquicontinuousAt`; `2x`: Julia set `ℝ`, `0` forward unstable in 2.8 | consistent |
| 2.9 orbit as a set (C02) | `n = 2`, disjoint open `W₀`, `W₁` | `y ∈ N′ ∩ G₀ ⇒ Tᵏ y ∈ G_{k mod 2}` by induction, `V`-close to `Tᵏ x` | holds |
| 2.9 Check `−∛x` | `y = 8` | `T² y = 8^{1/9} ≈ 1.26`; `T y = −2`; `T³ y = −8^{1/27} ≈ −1.08`; all distances `≤ |y − 1| = 7` | period-2 sink |
| 2.9 Check `z + 1` on `OnePoint ℂ` | `m = 5`, `y = −5` | `T⁵(−5) = 0 ∉ {‖z‖ > 1} ∪ {∞}`; `−m → ∞` | `∞` attracts, is not stable |
| 2.9 Check on `ℓ²` | `λₙ = (n+1)/(n+2)`, `k = 10`, `n = 1000` | `λₙ^10 ≈ 0.990`, so `‖T^10(ρ eₙ)‖ ≈ 0.99ρ > ρ/2`; `Σ λₙ^{2k} xₙ² → 0` | sink without uniform attraction |
| 2.9 uniform attraction and iterates | `N ∩ ⋂_{k<k₀} T^{−k}(int U)`; `−∛x` with `n = 2` | contains `O` as `Tᵏ O = O`; `T²y = y^{1/9}` makes `{1}` a sink; preimage `T⁻¹ N` covers `−1` | holds |
| 2.10 divisibility and renormalization | `p = 2`, `p′ = 3`; `p = q = 2` | `T³ Δ′ ⊆ T Δ ∩ Δ = ∅`; `T^{2a+b} Δ′ ⊆ T^b Δ`; `int_Δ Δ′ ∩ int_D Δ ⊆ int_D Δ′` | holds |
| 2.10 Check piecewise `f` | `f(±1/6)` from both pieces; `f(±1)` | `∓1/3` both sides; `∓3/4`; `T Δ` has `x ∈ [−7/12, −5/12]`; `T² Δ = [11/24, 13/24] × [−1/8, 1/8] ⊂ int Δ` | trapped, period 2 |
| 2.10 Check: periods only 1, 2 | `x = 0.1` under `f²` | `0.1 → 0.35 → 0.4625 → 0.4906 → 1/2`; `f²(x) = 3/8 + x/4` for `x ≥ 1/6`, fixed point `1/2` | not infinitely renormalizable |
| 2.10 Check `(−x, y/2)` | trapped `Δ′` of period `p ≥ 2` | `T^{2p}(x,y) = (x, y/4ᵖ)` keeps minimum `a`; `a > −1` contradicts interior, so `a = −1`, max `1`; `(0,0) ∈ Δ′ ∩ T Δ′` | not renormalizable with a trapped disc |
| Headline theorems (6.1–6.3, 7.2–7.4, 8.1–8.3) | unchanged by the change | `Suggested.lean` unchanged; elaborates with 43 `sorry` warnings only | rows of the review on `main` stand |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.8 | ArithmeticDynamics §2.18 | yes, at this head (README 1989) | yes: Fatou set by `UniformEquicontinuousOn` on an open neighbourhood | comparison in prose; not on *Needs:* (C01) |
| 2.8 | SolitaryWavesAndBlowUp §6.4 | yes, added by this pull request (README 1374) | yes: stability of a set with `X₀`, `dist₀`, `𝕋`; covers `{x}` | not on *Needs:* (C01) |
| 2.8 | LyapunovStabilityOfODEs §1.2 | yes, on `main` (README 101; `IsLyapunovStable`, Suggested.lean 43) | yes: existence clause and bound; `f x₀ = 0` bullet | not on *Needs:* (C01) |
| 2.10 | ArithmeticDynamics §2.28b | yes, added by this pull request (README 2243) | yes: quadratic-like renormalization; it points back to 2.10 in matching terms | pointer only, no statement used |

- Source locators: the change adds none. Two texts were read to compare definitions: CrovisierPujalsTresser2020 (arXiv v3) §1 b, p. 3, lines 113–123; BonattiCrovisier2004 (arXiv v1) §1.2.1, lines 273–284.
- Library declarations opened at the pin:
  - Mathlib/Topology/UniformSpace/HeineCantor.lean: `CompactSpace.uniformContinuous_of_continuous`, `IsCompact.uniformContinuousOn_of_continuous`.
  - Mathlib/Topology/UniformSpace/Defs.lean: `UniformContinuousOn`.
  - Mathlib/Topology/MetricSpace/Pseudo/Defs.lean: `Metric.uniformity_basis_dist`.
  - Mathlib/Dynamics/PeriodicPts/Defs.lean: `Function.periodicPts`, `Function.minimalPeriod`.
  - Mathlib/Topology/Compactness/Compact.lean: `IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`.
  - Mathlib/Topology/Homeomorph/Defs.lean: `Homeomorph.image_symm` (`image h.symm = preimage h`), `Homeomorph`.
  - Mathlib/Topology/UniformSpace/Equicontinuity.lean: `EquicontinuousAt`, `UniformEquicontinuousOn`.
  - Mathlib/Topology/MetricSpace/Equicontinuity.lean: `Metric.equicontinuousAt_iff`.
  - Mathlib/Topology/UniformSpace/Equiv.lean: `UniformEquiv`.
  - Mathlib/Topology/Defs/Filter.lean: `LocallyCompactSpace`.
  - Mathlib/Analysis/Normed/Lp/lpSpace.lean: `lp`.
  - Mathlib/Topology/Compactification/OnePoint/Basic.lean: `OnePoint`.

  Every module the new contract lines name is the right one. Mathlib and Tau Ceti have no chain recurrence, trapping region, filtrating set, sink or periodic disc.
- Cross-roadmap citations resolved: the four above. The consumers HyperbolicDynamicsAndThermodynamicFormalism §8.10 and §8.13 (head 810 and 863) and the ArithmeticDynamics scope (head 10379) cite 2.7–2.10 for what those sections state.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folders named as this pull request's own.
- Automatic checks: all passed. Elaboration of `Suggested.lean`, which the change leaves untouched: 43 `sorry` warnings and nothing else. No declaration was added, so no one-tactic probe or `#check` comparison was needed. The thirteen lister flags were read: each hypothesis is present as an unnamed binder.
- Record: no layer, id or item of the README at `c5d46a6` is removed or renumbered; Layer 2 keeps its id and subject, its title extended. No roadmap links to the old heading anchor.
- Downstream use: not repeated (incremental review; the change adds no headline theorem). The pull request's title and description were read against this head (C02).

Overlap check: read ConesOfRankKAndMonotoneFlows (main and #5417), LyapunovStabilityOfODEs, HyperbolicDynamicsAndThermodynamicFormalism (main and this head), LienardSystemsAndTheVanDerPolOscillator, HartmanGrobmanTheorem and PeriodicOrbitsAndThePoincareMap (open).
- Maximal invariant sets: owner this roadmap, 2.7; HyperbolicDynamics §8.10 cites it.
- Sinks of continuous maps: owner 2.9; HyperbolicDynamics §8.13 cites it; HartmanGrobman's hyperbolic sinks of linear fields are another object.
- Stability of equilibria of vector fields: owner LyapunovStabilityOfODEs §1.2; 2.8 compares and defines no predicate.
- Stability of sets: owner SolitaryWavesAndBlowUp §6.4; 2.8 compares.
- Stable and asymptotically stable fixed points of maps: also stated by PeriodicOrbitsAndThePoincareMap §1.1 (open #3907, README 82–86, Scope 638). The owner is this roadmap, which is on `main`: PeriodicOrbitsAndThePoincareMap would cite 2.8–2.9 for the case of the whole space (human reviewers below).

Source independence: changed passages only. 2 passages compared with 2 sources (2.10 with Crovisier–Pujals–Tresser §1 b; 2.4 with Bonatti–Crovisier §1.2.1), none shared (longest common run 3 words). The other new passages cite no source. The largest share of locators is Teschl's, unchanged by the change, which adds no locator. Contents were not compared: the change adds, removes and reorders no layer.

Research link: 2.2 and 6.3 are the planar input of Feng–Wang–Wu (2017, proof of Theorem 5.1) for monotone semiflows. The new 2.10 states the periodic discs and renormalizability of Crovisier–Pujals–Tresser (arXiv 2020, §1 b), whose Theorem A divides zero-entropy mildly dissipative disc diffeomorphisms into generalized Morse–Smale and infinitely renormalizable ones. This rests on README 2.2, 6.3 and 2.10, and on their text.

## Not verifiable

- The published versions of Crovisier–Pujals–Tresser and of Bonatti–Crovisier: only the arXiv texts were read, and only for N02; the README cites neither.
- The description's account of how the sections were read and repaired: process, not checkable against the head.

Automatic checks set aside as false positives: the citation resolver lists as found nowhere 17 names that this roadmap's own `Suggested.lean` declares and `JoinedIn.exists_injective_path`, which ArcwiseConnectedness declares. The signature lister reports section hypotheses dropped from 13 declarations, but each is present in the elaborated type as an unnamed binder.

## Source issues

- none

## For the human reviewers

- Scope: no result of this roadmap uses the new sections 2.4–2.10. They serve HyperbolicDynamicsAndThermodynamicFormalism §§8.10, 8.13 and the ArithmeticDynamics scope (line 10379). README lines 11–15 call them general topological dynamics that other roadmaps reuse.
- Ownership: PeriodicOrbitsAndThePoincareMap (open #3907, README 82–86, Scope 638) owns stable and asymptotically stable fixed points of maps on a subset. For the whole space these are 2.8's fixed-point form and 2.9's sinks of period 1.
- Ownership: LyapunovStabilityOfODEs 2.2 (on `main`, README 213–249) states nonemptiness, compactness and attraction of the ω-limit set of a bounded solution without citing this roadmap's 1.1 and 1.3. That text is outside this folder and untouched by the change.
