# Review of FlatLevelSetsInPhaseTransitions (pull request #7207 at 7a082a3)
**Verdict:** accepted

**Summary.** Accepted: the one change to the folder since the last review repairs the misread constant in the route of 2.4 (the paraboloids slid from above now have opening `10³ε` and centres `‖y'‖ ≤ 10⁻²`), and the recomputation confirms that the overlap step now follows. The pull request's title and description agree with this head for this roadmap. Two format notes are carried over from the previous review, none blocking; there is no finding and no small correction, and nothing is left for a human to decide.

## N01 — The first Check of 3.4 writes `‖ν' − ν‖ ≤ ε`, which is off by a factor `1 + O(ε²)`

In the first Check of 3.4 (line 441), the slab hypothesis for the hyperplane `ν'ᗮ` says `sin φ ≤ ε`, with `φ` the angle between `ν` and `ν'`, while `‖ν' − ν‖ = 2 sin(φ/2)`; for `sin φ = ε = 0.1` this is `0.10013`. "Slope of order `ε`" would be exact.

## N02 — The References list Caffarelli–Córdoba 1995, which the text does not cite

The text cites only Caffarelli–Córdoba 1993 (1.2, 2.4, 3.4); the density estimate of the 1995 paper enters through AllenCahnPhaseTransitions §4.1. Cite it where the density estimate enters (the routes of 1.3 and 2.3), or drop the entry.

## Previous findings

The previous review, of `11f636f`, had no finding (it accepted). Its other remarks:

- C01 — repaired: "sliding paraboloids of opening `10³ε` and centres `‖y'‖ ≤ 10⁻²` from above, which touch `∂F` in `{‖x'‖ < 1/10, x_n ≥ −ε/2}` because `0 ∈ ∂F`". The repair introduces no new problem (table below).
- N01 — not repaired: "`ψ` is linear with slope of order `‖ν' − ν‖ ≤ ε`". Written again as N01.
- N02 — not repaired: the References still list Caffarelli–Córdoba, Comm. Pure Appl. Math. 48 (1995), uncited in the text. Written again as N02.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.4 route, second family: paraboloid `x_n = (a/2)‖x' − y'‖² + c` above `∂F`, `a = 10³ε`, `‖y'‖ ≤ 10⁻²` | `0 ∈ ∂F`; contact point with `x_n ≤ ε` | `c ≥ −a·10⁻⁴/2 = −ε/20`, so `x_n ≥ −ε/20 ≥ −ε/2`; `‖x' − y'‖² ≤ 2(ε + ε/20)/a = 0.0021`, `‖x'‖ ≤ 0.0559 < 1/10` | true | none |
| 2.4 route, overlap of the two projections | `‖z'‖ < 1/10`, second contact set in `{‖x'‖ < 1/10}` | `‖x' − z'‖ < 2/10 < 3/10`: the second projection lies in the disc of radius `3/10` about `z'`; overlap `≥ c₀ − μ·ω_{n−1}(3/10)^{n−1} ≥ c₀/2` for small `μ` | true | none |
| 2.4 route, the old value `a = 10ε/3` | same computation | `‖x' − y'‖² ≤ 0.6001`: no localisation; the repair was needed, and `a` must exceed about `250ε` | confirms C01 | none |
| 2.4 statement (untouched, cited by the changed text) | `F = {x_n < ε}` | no `0 ∈ ∂F`: conclusion fails; the README assumes `0 ∈ ∂F` | true | none |

The rows for all other statements stand as in the previous review, of `11f636f`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | MinimalConesAndBernsteinProblem §1.1 | this pull request | yes | competitors, half-spaces minimize; since `11f636f` §1.1 changed only in which bullet carries a Lean name |
| 2.4 | MinimalConesAndBernsteinProblem §1.2 | this pull request | yes | density estimates, `P(F; U) = Hⁿ⁻¹(∂F ∩ U)`; unchanged since `11f636f` |
| 2.4 | GeometricMeasureTheory §2.3 | main | yes | tangential area formula |

- Change since `11f636f`: 7 lines of the README, all in the route of 2.4; no section, target, source, statement or Lean declaration added or removed.
- Pull request text against this head: the title and the paragraph on this roadmap (Harnack inequality and improvement of flatness for level sets, the analogues for minimal boundaries in 2.4 and 3.4, minimizers for `n ≤ 7` in 4.4, the `tanh` statement for `n ≤ 8` with `|u| ≤ 1` in 4.6, topic `math.AP`, "adds three roadmaps", a `Suggested.lean` with definitions and headlines) each agree with the head; the folder is new (882 added lines, 32 headings, 11 declarations, nothing removed).
- Elaboration: `lake env lean` on `Suggested.lean` gives seven `sorry` warnings and nothing else.
- Dependency check: `depcheck: 53 roadmaps, 179 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks of the worker: all passed at this head (one note on `import Mathlib`, never a remark).
- Cross-roadmap citations resolved this round: 3 (the table above). Source locators reopened: none (see below).

Overlap check: read PDE, RiemannianGeometry/MinimalSurfaces, GeometricCurrents; nothing shared beyond what the previous review recorded (harmonic functions and maximum principles, PDE; perimeter minimizers, MinimalConesAndBernsteinProblem; Allen–Cahn foundations, AllenCahnPhaseTransitions; excess-decay regularity, GeometricCurrents G6.3). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only — 1 passage (the second-family sentence of the route of 2.4) compared with 1 source (Savin survey, proof of Theorem 5.3, as recorded by the previous review), nothing shared beyond the two constants; largest share Savin 2009, 25 of about 50 locator lines; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–4 are Savin's proof (Ann. of Math. 2009) of De Giorgi's conjecture for `n ≤ 8` under the limits `±1`; del Pino–Kowalczyk–Wei (2011) show the dimension is sharp. Rests on the README's Summary and Checks of 4.1 and 4.5, and on the two abstracts read.

Scope: mainstream mathematics — Savin, Ann. of Math. 169 (2009), 41–78, carries every headline; the set statements are in Savin's survey, Current Developments in Mathematics 2009, International Press (2010). Both DOIs resolve to the publishers' pages. No cited author matches kim-em; lowest rung uses Mathlib's harmonic functions and the pinned Poisson integral.

## Not verifiable

- Savin survey, proof of Theorem 5.3 (the sampled target 2.4, where the change falls): not reopened this round; the author's copy was not at the address tried and no text is recorded for the roadmap. The values `10³ε` and `‖y'‖ ≤ 10⁻²` are those the previous review read there, and the computation above shows they make the step true.
- Caffarelli–Córdoba 1993 (2.4): not read, as in the previous review.

Automatic checks set aside as false positives: when run by hand without the list of this pull request's other roadmap folders, the check for changes outside the folder reports AllenCahnPhaseTransitions, GeometricCurrents, MinimalConesAndBernsteinProblem and RiemannianGeometry/MinimalSurfaces; they are this pull request's own folders, each with its own review, and the worker's run passed.

## Source issues

- none

## For the human reviewers

- none
