# Review of PoincareBendixson (pull request #6303 at 6be1d50)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines changed since `98088af`, all in the paragraph of 2.8 that compares Lyapunov stable points with the Fatou set of ArithmeticDynamics §2.18. The new sentences are true and repair the previous small correction on the *Needs:* line of 2.8; the title and description were read against this head and contradict it nowhere. One small correction (the description's list of targets that definitions rely on) and two format notes stand from the previous review; none blocks. Left for a human: the scope of 2.4 to 2.10 and two ownership overlaps.

## C01 — The description's list of targets that definitions rely on names no section of this roadmap

The description says that "theorems that a definition needs in order to be well defined or to identify two sets are stated as targets, listed under the open points", and its first open point, which begins "Targets that definitions rely on: HyperbolicDynamicsAndThermodynamicFormalism §8.8", lists sections of five roadmaps, PoincareBendixson not among them. Two targets of this folder are of that kind: in 2.5, *Equivalence*, without which the chain-recurrence classes are not classes; and in 2.9, *The orbit as a set*, without which a predicate at the point `x` does not define a property of the orbit. Adding "PoincareBendixson §2.5 (chain equivalence is an equivalence relation) and §2.9 (a sink depends only on its orbit)" to that item makes the sentence true.

## N01 — Seven names in code font in 2.4 to 2.9 are declared nowhere

`chainRecurrentSet`, `chainClass`, `IsTrappingRegion`, `IsAttractingBlock`, `IsFiltrating`, `maximalInvariantSet` and `IsTopologicalSink` are in neither `Suggested.lean` nor the pinned libraries, while the roadmap's other names in code font are declared in the Lean file, so a reader cannot tell a proposed name from a declaration. Saying once that they are proposed names, or writing them in prose, settles it.

## N02 — Sections 2.4 to 2.10 give no source for their definitions

A locator per definition would let a reader match the conventions with the papers that use them (for instance Crovisier–Pujals–Tresser, arXiv:2005.14278v3, §1 b, for the periodic discs of 2.10, and Bonatti–Crovisier, arXiv:math/0306383v1, §1.2.1, for the one-step chains of 2.4, both read by the previous review). Which sources to cite is the author's choice.

## Previous findings

The previous review, of `98088af`, had no finding; its two small corrections and two format notes are accounted for here.

- C01 (the comparisons of 2.8 and its *Needs:* line) — repaired: "The comparisons are remarks, not targets of this section, which rests on none of the sections they name." The *Needs:* line stays Mathlib only, consistently.
- C02 (the description's open points) — not repaired: the first open point still begins "Targets that definitions rely on: HyperbolicDynamicsAndThermodynamicFormalism §8.8" and names no section of this roadmap. It is C01 above.
- N01 (seven undeclared names in code font) — not repaired: the names stand as before in 2.4 to 2.9. N01 above.
- N02 (no source for the definitions of 2.4 to 2.10) — not repaired: the sections cite no source. N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.8, changed sentence: Fatou points of ArithmeticDynamics §2.18 are forward stable "by the bullet *Uniform equicontinuity*" | `x ∈ U` open, `UniformEquicontinuousOn (n ↦ f^[n]) U`; `f = 2x` on `ℝ` at `0` | open `U ∋ x` is a neighbourhood, so the bullet's hypothesis holds for the family `n ↦ T^[n]`; no continuity of `f` used. `2ⁿ|y|` unbounded: `0` not Fatou, not stable | holds; bullet is the right one |
| 2.8, changed sentence: "this paragraph and the next" compare with "three other roadmaps" | count of roadmaps named | this paragraph: ArithmeticDynamics §2.18; next paragraph (one block): SolitaryWavesAndBlowUp §6.4, LyapunovStabilityOfODEs §1.2; total 3 | holds |
| 2.8, changed sentence: the section "rests on none of the sections they name" | *Needs:* line; the five *Prove* bullets | *Needs:* lists seven Mathlib names, no roadmap; no bullet mentions a Fatou set, a stable set or a vector field | holds |
| 2.8 bullet *Uniform equicontinuity* (cited by the change) | `φ t y = y + t`; `T x = 2x` at `0` | isometries: `dist(φ t x, φ t y) = dist(x, y)`, uniformly equicontinuous, stable; `2ⁿ δ/2 ≥ 1` for large `n`: neither hypothesis nor conclusion | consistent |

The rows of the previous review for the untouched statements stand as in that review, of `98088af`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.8 | ArithmeticDynamics §2.18 | yes, at this head (heading "2.18 Classical Fatou and Julia sets") | yes: `classicalFatou f` is the set of `x` with an open `U ∋ x` on which the iterates are `UniformEquicontinuousOn` | remark, declared as such; not a need |
| 2.8 | SolitaryWavesAndBlowUp §6.4 | yes, at this head (heading "6.4 Stability of invariant sets", added by this pull request) | yes: stability of a set with `𝕋`, `X₀`, `dist₀`; covers `{x}` | remark; text unchanged since `98088af` |
| 2.8 | LyapunovStabilityOfODEs §1.2 | yes, on `main` (heading "1.2 Lyapunov stability"); `IsLyapunovStable` in Tau Ceti, `TauCeti/Analysis/ODE/LyapunovStability/Basic.lean` | yes: `IsLyapunovStable f x₀` | remark; text unchanged since `98088af` |

- Source locators: the change adds none and touches none; the seeded sample falls in the changed passage only at 2.8, which cites no source.
- Library declarations opened at the pin (2): `IsLyapunovStable` (file above); `UniformEquicontinuousOn`, as named by ArithmeticDynamics §2.18 and by the bullet of 2.8.
- Cross-roadmap citations resolved: the three above, and the citations of this folder by HyperbolicDynamicsAndThermodynamicFormalism (§§8.10, 8.13, its contract for §§2.7, 2.9) and ArithmeticDynamics (§2.23a and Scope, for 2.8 to 2.10): each section exists at this head.
- Dependency check: `depcheck: 31 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folders named as the pull request's own.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 43 `sorry` warnings, nothing else; no `set_option`. The file is unchanged since `98088af`, so no probe was due.
- Record: the change removes and renumbers nothing; Layer 2 keeps its id, as at `98088af`.
- Title and description against this head: 61 sections in the table (6 + 10 + 14 + 10 + 2 + 7 + 1 + 11) in eight roadmaps, as the title says; the seven PoincareBendixson sections and their titles agree with the headings 2.4 to 2.10; the Layer 2 title and the Scope sentence ("2.6, 2.7, 2.9 and 2.10 are stated for a single map") are as quoted; HyperbolicDynamicsAndThermodynamicFormalism's contract for §§2.7 and 2.9 is there. The one omission is C01. The description is cut in the copy read; what follows the cut was not checked.

Overlap check: read ConesOfRankKAndMonotoneFlows, LyapunovStabilityOfODEs, HyperbolicDynamicsAndThermodynamicFormalism (as in the previous review; the change touches no ownership). Maximal invariant sets: owner 2.7. Sinks of continuous maps: owner 2.9. Stability of equilibria of vector fields: owner LyapunovStabilityOfODEs §1.2; 2.8 compares only. Stability of sets: owner SolitaryWavesAndBlowUp §6.4. Stable fixed points of maps: this roadmap, on `main`, over the open PeriodicOrbitsAndThePoincareMap (human reviewers below).

Source independence: changed passages only; 1 passage compared (the comparison paragraph of 2.8), which cites no source, so with 0 sources, none shared; largest share Teschl, unchanged, the change adding no locator; contents not compared, since the change adds, removes and reorders no layer.

Research link: 2.2 and 6.3 are the planar input of Feng–Wang–Wu (2017) for monotone semiflows (README 2.2). 2.10 states the periodic discs and renormalizability that Crovisier–Pujals–Tresser (arXiv 2020, §1 b, Theorem A) use for zero-entropy mildly dissipative disc diffeomorphisms (their text, read by the previous review).

## Not verifiable

- The part of the description after the cut of the copy read: not checked against the head.
- The description's account of how the sections were read and repaired: process, not checkable against the head.

## Source issues

- none

## For the human reviewers

- Scope: no result of this roadmap uses 2.4 to 2.10; they serve HyperbolicDynamicsAndThermodynamicFormalism §§8.10 and 8.13 and ArithmeticDynamics. The README's overview presents them as general topological dynamics that other roadmaps reuse.
- Ownership: the open PeriodicOrbitsAndThePoincareMap (Layer 1) states stable and asymptotically stable fixed points of maps; for the whole space these are 2.8 at a fixed point and the sinks of period 1 of 2.9.
- Ownership: LyapunovStabilityOfODEs 2.2 (on `main`) states the ω-limit set of a bounded solution without citing this roadmap's 1.1 and 1.3; that text is outside this folder and untouched.
