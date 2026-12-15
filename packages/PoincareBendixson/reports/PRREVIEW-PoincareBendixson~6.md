# Review of PoincareBendixson (pull request #6303 at 98088af)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 468 changed lines since `c5d46a6`. The folder's text is the one the previous review read; the seven new sections of Layer 2 (2.4 to 2.10) were recomputed statement by statement, with every Check and route, and the comparisons of 2.8 and 2.10 with ArithmeticDynamics §§2.18 and 2.28b, SolitaryWavesAndBlowUp §6.4 and LyapunovStabilityOfODEs §1.2 were read against those roadmaps: all hold, and no layer or item of the README on `main` is lost. Two small corrections and two format notes of the previous review stand unrepaired; none blocks. Left for a human: whether this roadmap is the home of sections none of its own results uses, and two ownership overlaps.

## C01 — The three comparisons that close 2.8 rest on sections of other roadmaps that its *Needs:* line does not list

An implementer who reads the *Needs:* line of 2.8 (README 670–671) takes the section to rest on Mathlib alone, but its last paragraphs (634–651) assert that every point of the Fatou set of ArithmeticDynamics §2.18 is forward stable, that at a fixed point of a semiflow the stability of `{x}` in SolitaryWavesAndBlowUp §6.4 is the stability of 2.8, and that `IsLyapunovStable f x₀` of LyapunovStabilityOfODEs §1.2 is the case of a fixed point of a semiflow of solutions. The supplier contracts name none of the three roadmaps either. The three statements are true (values in the table below).

The smallest repair is one of two. Either say in those paragraphs that they are comparisons and not targets of 2.8; or add the three sections to the *Needs:* line, marked as used by the comparisons only, with a contract entry each. ArithmeticDynamics names 2.8 to 2.10 in its Scope and at its §2.23a, in prose, so the second option should be checked for direction before it is chosen.

## C02 — The description's list of targets that definitions rely on names no section of this roadmap

The description says that "theorems that a definition needs in order to be well defined or to identify two sets are stated as targets, listed under the open points", and its first open point lists sections of five roadmaps, PoincareBendixson not among them. Two targets of the new text are of that kind: in 2.5, *Equivalence* (README 471–476), without which the chain-recurrence classes are not classes; and in 2.9, *The orbit as a set* (687–693), without which a predicate at the point `x` does not define a property of the orbit `O`. Adding "PoincareBendixson §2.5 (chain equivalence is an equivalence relation) and §2.9 (a sink depends only on its orbit)" to that item makes the sentence true.

## N01 — Seven names in code font in 2.4 to 2.9 are declared nowhere

`chainRecurrentSet` (391), `chainClass` (465), `IsTrappingRegion` (509), `IsAttractingBlock` (510), `IsFiltrating` (557), `maximalInvariantSet` (560) and `IsTopologicalSink` (678) are in neither `Suggested.lean` nor the pinned libraries, while the roadmap's other names in code font are declared in the Lean file. A reader cannot tell a proposed name from a declaration. Saying once that they are proposed names, or writing them in prose, settles it; no headline theorem needs them in the Lean file.

## N02 — The new sections give no source for their definitions

A reader cannot match the conventions of 2.4 to 2.10 with the papers that use them. Two texts I read agree with the README: the renormalizable maps of 2.10 are those of Crovisier–Pujals–Tresser, arXiv:2005.14278v3, §1 b, p. 3 (a disc that its first `k − 1` images miss and its `k`-th image enters, `k > 1`; nested attracting periodic domains of arbitrarily large periods), and the one-step chains of 2.4 are the ε-pseudo-orbits of Bonatti–Crovisier, arXiv:math/0306383v1, §1.2.1. A locator per definition would help; which sources to cite is the author's choice.

## Previous findings

The previous review accepted this text with two small corrections and two format notes; the folder has not changed since the head it read.
- C01 (the *Needs:* line of 2.8): not repaired; "*Needs:* Mathlib `EquicontinuousAt`, `Metric.equicontinuousAt_iff`, …" is unchanged. It is C01 above.
- C02 (the description's open points): not repaired; the first open point still begins "Targets that definitions rely on: HyperbolicDynamicsAndThermodynamicFormalism §8.8" and names no section of this roadmap. It is C02 above.
- N01 and N02: not repaired; N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.4 Check: periodic point | `f^[n] x = x`, `n ≥ 1`, any `T`, `T = 0` | single time `nT ≥ T`; `φ(nT) x = x`, pair on the diagonal; at `T = 0` time `0` | chain recurrent, no hypothesis |
| 2.4 maps: chain ⇒ one-step chain; converse | `(V,1)`-chain with `tᵢ = 3`; one-step `W`-chain of `n` steps run `T` times | inserted pairs `(f(f^[k] y), f^[k+1] y)` diagonal; `nT` steps = `n` blocks of `T`, each `(f^[T] y, y′) ∈ V` | holds |
| 2.4 Check `x/2` on `ℝ` | maximum `M` at `i ≥ 1` | `M < M/2 + ε`, so `|x| ≤ M < 2ε` | set is `{0}` |
| 2.4 Check circle lift | `F x = x + sin²(πx)/(2π)` | `F′ = 1 + sin(2πx)/2 ∈ [1/2, 3/2]`; `F(x+1) = F x + 1`; fixed iff `x ∈ ℤ` | all chain recurrent, none but `0` recurrent |
| 2.4 Check without uniform continuity | `n = 2`, `ε = 0.6`: `0, 2, 4.5, 0` | `f 0 = 2`; `f 2 = 4`, `|4 − 4.5| = 0.5`; `f 4.5 = 0`; values of `f` are `0, 2, 2n+2`, never `2m + 1/m` | one-step recurrent, not chain recurrent |
| 2.4 Check `x/2` on `[0,1]` | `ε = 0.2`, times `≥ 2` | `y₁ < 0.25 + 0.2 = 0.45`; then `y/4 + 0.2 < 0.32` | `1` does not chain to `1/2` |
| 2.5 Check `x²` (seeded) | `ε = 1/4`; `x = 1/2`, `c = 3/8`, `ε = 1/8` | `y < 1/2 ⇒ y² + 1/4 < 1/2`; `y₁ < 1/4 + 1/8 = c`; `c² + 1/8 = 17/64 < 3/8` | classes `{0}`, `{1}`; `1/2` not recurrent |
| 2.5 equivalence; route for maps | `T = 3`, 7 steps | `7 = 3 + 4`, block lengths in `[T, 2T − 1] = [3, 5]`; transitivity by concatenation | holds |
| 2.5 Check rotations | rational angle `1/2` | isometry; jumps of `ε` per step drift to any point; every point periodic | one class, not aperiodic |
| 2.6 regions, blocks, iterates | `x/2`, `−x/2` with `U = (−1,3)`, `2x` | `f '' [−1,1] = [−½,½]`; `[−3/2, 1/2] ⊄ U`, `f² '' [−1,3] = [−1/4, 3/4] ⊆ U`; `f⁻¹' [−1,1] = [−½,½]` | Checks hold |
| 2.6 attractor of a block | `y ∈ Λ`, sets `f^[n] '' D ∩ f⁻¹' {y}` | nonempty as `y ∈ f^[n+1] '' D`; compact, decreasing; `Λ ⊆ f '' D ⊆ interior D` | `f '' Λ = Λ`, attraction |
| 2.6 gloss on 2.3 and 6.3 (affected) | `sin x`, `A = [0,π]`, `N = [π/2,π]` | `U ∩ A` open in `A` and inside `N`, so `φ t '' N ⊆ int_A N = (π/2, π]` | gloss agrees with 2.3 |
| 2.7 maximality; full orbits | `f(x,y) = (x/2, 2y)`; identity | `f '' cl V = [−½,½] × ℝ`; `f⁻¹'(ℝ × [−1,1]) = ℝ × [−½,½]`; backward points in `W` since `f⁻¹' W ⊆ W`; set `{(0,0)}` | holds |
| 2.8 Checks | `x e^(−t)`; `2x`; `z e^(i‖z‖t)` with `z₀ = 1`, `η = 0.1` | `|φ t y| ≤ |y|`; `2ⁿ|y|` unbounded; at `t = π/η` distance `1.1 + 1 = 2.1 = (2+η)‖z₀‖` | as stated |
| 2.8 iterates (converse) | `n = mq + r`, `r < m` | `(T^{mq}x, T^{mq}y) ∈ W ⇒ (Tⁿx, Tⁿy) ∈ V` by uniform continuity of `T^[r]` | holds |
| 2.8 vs LyapunovStabilityOfODEs §1.2 (C01) | `f = 1`, `φ t y = y + t`; `f = −x` | isometries, no zero of `f`: `IsLyapunovStable` false; `f 0 = 0`, `|y e^{−t}| ≤ |y|`: both true | fixed point needed, as stated |
| 2.8 vs SolitaryWavesAndBlowUp §6.4 (C01) | `{x}`, `X₀ = X`, `dist₀ = dist`, `𝕋 = [0,∞)` and `ℝ` | existence clause automatic; bound `dist(φ t y, x) < ε` is `Metric.equicontinuousAt_iff` with `φ t x = x` | equal |
| 2.8 vs ArithmeticDynamics §2.18 (C01) | open `U ∋ x`, `UniformEquicontinuousOn` | `U ∈ 𝓝 x`; entourage pairs `(x, y)` with `y ∈ U` give `EquicontinuousAt` | Fatou points forward stable |
| 2.9 orbit as a set (C02) | `n = 2`, disjoint `W₀, W₁`, `Gⱼ ⊆ Wⱼ` with `T Gⱼ ⊆ Wⱼ₊₁` | `Tᵏy ∈ U = G₀ ∪ G₁` and `Tᵏy ∈ W_{k mod 2}` give `Tᵏy ∈ G_{k mod 2}` | set form ⇔ stability |
| 2.9 Checks | `−∛x`, `y = 8`; `z + 1`, `m = 5`; `ℓ²`, `k = 10`, `n = 1000` | `T²y = 8^{1/9} ≈ 1.26`, `Ty = −2`; `T⁵(−5) = 0`; `λₙ^10 ≈ 0.990 > 1/2` | period-2 sink; attraction without stability; no uniform attraction |
| 2.9 iterates, uniform attraction | `m = kn + r` | `T^{kn}M ⊆ G`, `(Tʳx, Tʳz) ∈ V` on `G`; `N ∩ ⋂_{k<k₀} T^{−k}(int U)` contains `O` | holds with continuity only |
| 2.10 divisibility, renormalization (seeded) | `p = 2`, `p′ = 3`; `p = q = 2` | `T³Δ′ ⊆ TΔ ∩ Δ = ∅`; `T^{2a+b}Δ′ ⊆ T^bΔ`; `int_Δ Δ′ ∩ int_D Δ ⊆ int_D Δ′` | holds |
| 2.10 Check piecewise `f` | `f(1/6)` both pieces; `Δ = [1/3,2/3] × [−½,½]` | `−1/3` twice; `TΔ` has `x ∈ [−7/12, −5/12]`; `T²Δ = [11/24, 13/24] × [−1/8, 1/8]`; `f² x = 3/8 + x/4` | trapped, period 2; periods only 1, 2 |
| 2.10 Check `(−x, y/2)` | trapped `Δ′`, `p ≥ 2` | `T^{2p}(x,y) = (x, y/4ᵖ)` keeps least abscissa `a`; interior forces `a = −1`, max `1`; `(0,0) ∈ Δ′ ∩ TΔ′` | renormalizable, not with a trapped disc |
| Headline theorems (6.1–6.3, 7.2–7.4, 8.1–8.3) | not changed | `Suggested.lean` identical to `main`; elaborates with 43 `sorry` warnings only | stand as accepted on `main` |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.8 | ArithmeticDynamics §2.18 | yes, at this head (README 1989) | yes: Fatou set by `UniformEquicontinuousOn` on an open neighbourhood | prose comparison; not on *Needs:* (C01) |
| 2.8 | SolitaryWavesAndBlowUp §6.4 | yes, added by this pull request (README 1374) | yes: stability of a set with `X₀`, `dist₀`, `𝕋`; covers `{x}` | not on *Needs:* (C01) |
| 2.8 | LyapunovStabilityOfODEs §1.2 | yes, on `main` (README 101); Tau Ceti `IsLyapunovStable` in `TauCeti/Analysis/ODE/LyapunovStability/Basic.lean` | yes: existence clause, bound, and the bullet `f x₀ = 0` | not on *Needs:* (C01) |
| 2.10 | ArithmeticDynamics §2.28b | yes, added by this pull request (README 2247) | yes: renormalization around a critical point by quadratic-like maps | pointer only; no statement used |

- Source locators: the change adds none. Texts read for the comparison of definitions: CPT20 (arXiv v3) lines 113–123; BC03 (arXiv v1) lines 273–284.
- Library declarations opened at the pin (16): `CompactSpace.uniformContinuous_of_continuous`, `IsCompact.uniformContinuousOn_of_continuous` (Topology/UniformSpace/HeineCantor.lean); `UniformContinuousOn`; `Metric.uniformity_basis_dist`; `Function.periodicPts`, `Function.minimalPeriod`; `IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`; `Homeomorph.image_symm` (`image h.symm = preimage h`); `EquicontinuousAt`, `UniformEquicontinuousOn`; `Metric.equicontinuousAt_iff`; `UniformEquiv`; `LocallyCompactSpace`; `lp`; `OnePoint`; `Flow.restrictNonneg`, `Flow.reverse` (Dynamics/Flow.lean). Each is in the module the contract lines name. Neither library has chain recurrence for maps or flows, trapping regions, filtrating sets, sinks or periodic discs.
- Cross-roadmap citations resolved: the four above; and the consumers' citations of the new sections, HyperbolicDynamicsAndThermodynamicFormalism §§8.10, 8.13 and its contract, ArithmeticDynamics §2.23a and Scope, each for what 2.7 to 2.10 state.
- Dependency check: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folders named as the pull request's own.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 43 `sorry` warnings, nothing else; no `set_option`. The change adds no declaration, so no one-tactic probe was due; a flagged signature was read (`Transversal.subsingleton_omegaLimit_inter` carries `Continuous j` and `Function.Injective j` as unnamed hypotheses and the Jordan-separation instance).
- Record: no layer, id or item of the README at `c5d46a6` is removed or renumbered; Layer 2 keeps its id, its title extended. No README of the tree links to the old heading anchor.
- Downstream use: not repeated (a review of the change; it adds no headline theorem). The title and description were read against this head (C02); what they say of this folder (Layer 2 title, the Scope sentence on single maps, seven sections) agrees with it.

Overlap check: read ConesOfRankKAndMonotoneFlows, LyapunovStabilityOfODEs, HyperbolicDynamicsAndThermodynamicFormalism (main and this head) and PeriodicOrbitsAndThePoincareMap (open). Maximal invariant sets: owner 2.7, cited by HyperbolicDynamics §8.10. Sinks of continuous maps: owner 2.9, cited by HyperbolicDynamics §8.13. Stability of equilibria of vector fields: owner LyapunovStabilityOfODEs §1.2; 2.8 compares and defines no predicate. Stability of sets: owner SolitaryWavesAndBlowUp §6.4. Stable and asymptotically stable fixed points of maps: also stated by the open PeriodicOrbitsAndThePoincareMap; this roadmap, on `main`, is the owner (human reviewers below).

Source independence: changed passages only; 2 passages compared with 2 sources (2.10 with CPT20 §1 b, 2.4 with BC03 §1.2.1), none shared; the other new passages cite no source; largest share Teschl, unchanged, the change adding no locator; contents not compared, since the change adds, removes and reorders no layer.

Research link: 2.2 and 6.3 are the planar input of Feng–Wang–Wu (2017) for monotone semiflows (README 2.2). The new 2.10 states the periodic discs and renormalizability that Crovisier–Pujals–Tresser (arXiv 2020, §1 b, Theorem A) use for zero-entropy mildly dissipative disc diffeomorphisms (their text, read here).

## Not verifiable

- The published versions of Crovisier–Pujals–Tresser and Bonatti–Crovisier: only the arXiv texts were read, for N02 and the wording comparison; the README cites neither.
- The description's account of how the sections were read and repaired: process, not checkable against the head.

Automatic checks set aside as false positives: the citation resolver lists as found nowhere 17 theorem names that this roadmap's own `Suggested.lean` declares, and `JoinedIn.exists_injective_path`, a name prefix of declarations of ArcwiseConnectedness. The signature lister reports section hypotheses dropped from 13 declarations, where they are present in the elaborated type as unnamed binders.

## Source issues

- none

## For the human reviewers

- Scope: no result of this roadmap uses 2.4 to 2.10; they serve HyperbolicDynamicsAndThermodynamicFormalism §§8.10 and 8.13 and ArithmeticDynamics. README lines 11–15 present them as general topological dynamics that other roadmaps reuse.
- Ownership: the open PeriodicOrbitsAndThePoincareMap (#3907, Layer 1) states stable and asymptotically stable fixed points of maps; for the whole space these are 2.8 at a fixed point and the sinks of period 1 of 2.9.
- Ownership: LyapunovStabilityOfODEs 2.2 (on `main`, README 213) states the ω-limit set of a bounded solution without citing this roadmap's 1.1 and 1.3; that text is outside this folder and untouched.
