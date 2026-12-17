# Review of SubcriticalBooleanPercolation (pull request #6620 at 42aab53)

**Verdict:** accepted

**Summary.** Accepted: the 108 changed lines repair both small corrections and the two format notes on locators and outside names of the previous review, and the new sentences (the support of a sum of Dirac masses in 1.1, the event `{A > a}` for `a < 0` in 2.3, stationarity and measurability of `G(x, α)` in 3.1, the choice of `α₀` in 4.5, the connection indicator in the comparison with Jacob's model) were each recomputed and are true. No finding and no small correction; two format notes are carried, both offers made before and not taken. The two facts left for the human reviewers stand.

## N01 — The recursion lemma in the Lean file

`decade_recursion` and its four private helpers are a proved statement about two real functions; the file would be an acceptance test of the same strength without them. Keeping them is harmless; offered only, as before.

## N02 — A Check that would tie the model to the fixed-radius one

With `ν = δ_r` this roadmap's percolation and that of InfiniteVolumeGibbsPointProcesses §4.1 define one threshold by two conventions (open balls meeting, against steps `≤ 2r`). A Check comparing the two would tell a reader they were compared. Offered only, as before.

## Previous findings

The previous review, of `3fd91dc`, had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: Scope and ownership now reads "states the same facts in §§5.1, 5.2 and 6.1 as copies of the pinned declarations"; the description says the same.
- C02 — repaired: the route of 4.5 now chooses `α₀` with "`γ K² ε(α₀) ≤ 1/4` (possible since `m_d < ∞` by 2.4, so `ε(t) → 0`)" and names `f` and `g`.
- N01 — repaired: the entry for [G] says "page numbers refer to this version"; [LP] is cited as "Theorem 16.4, p. 169" in 2.4 and in References.
- N02 — repaired: the route of 1.1 now has "(not in the pinned libraries)" after the PaperLib name.
- N03 — not taken (an offer): written again as N01.
- N04 — not taken (an offer): written again as N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1, bullet on sums of Dirac masses | `∑_{n≥1} δ_{(0, 1+1/n)}` in ℝ; `δ_{(0,0)}`; `d = 0` | support contains `(0,1)` of mass 0; `Σ = ⋃ (−1−1/n, 1+1/n) = (−2, 2)` either way; meeting condition `r, r' > 0` open | true | none |
| 1.1, route: only nonempty balls in a chain | support points `(0,1)`, `(1/2, 0)` | `B(1/2, 0) = ∅` meets nothing, so no chain passes through it; first ball contains `x` | true | none |
| 2.3, the variable `A` | `a = −1`, `ν = ½δ_{−2} + ½δ_4`, `d = 2`; `a = 2`; no ball | `a = −1`: event = `{A > 0}`, exponent `γ·½·4π = 2πγ` both sides (`λ(B(0, ρ/2)) = 0` at `ρ = −2`); empty: `A = 0`, `{A > a}` false for `a ≥ 0` | true | none |
| 3.1, stationarity and measurability of `G(x, α)` | `d = 0`; `d = 1`, component `(−9α, 8α]`-type end; Lean `RenormEvent` | `d = 0`: `B(x, 8α)` is the space, event ∅; open component reaching norm `8α` contains rationals of norm `> 8α`; Lean restricts to `ball x (10α) ×ˢ univ` and adds `δ_{(x,α)}` | true | none |
| 3.3, negative control | `δ_{(0, 2α)}` for `d = 1` and `d = 0` | `d = 1`: `Σ = (−2α, 2α)`, `D = 4α`, points `±2α` not in `Σ`; `d = 0`: `Σ` a point, `D = 0` | true | none |
| 4.5, finite case of the route | `f(α) = Kπ_γ(α₀α)`, `g(α) = γK²ε(α₀α/10)`, `K = 21^d·3381^d ≥ C₀` | `Kπ(α₀α) ≤ KC₀π(α₀α/10)² + γKC₀ε(α₀α/10) ≤ f(α/10)² + g(α)`; `g ≤ γK²ε(α₀) ≤ ¼` for `α ≥ 10`; `f ≤ ½` on `[1,10]`; `m_d = ∞` gives crossing probability 1 | hypotheses of 3.2 met | none |
| Summary and Conventions, `m_t` with `ρ_+` | `t = 0`; `ν = δ_{−1}` | `m_0 = 1` (`0⁰ = 1`); `m_t = 0` for `t > 0`, as `ENNReal.ofReal ρ ^ d` in Lean | agree | none |
| Prior formalization, connection indicator | radii `0`, `1` at distance `½`; radii `1`, `1` at distance `2` | without positivity `½ < 0 + 1` gives an edge to `∅`; with it none; tangent balls: `2 < 2` false, no edge | true for `d ≥ 1` | none |

The rows of the previous review, of `3fd91dc`, stand for every statement the change does not touch; `Suggested.lean` is unchanged.

- Source locators checked against the text: 2 changed ones. GT18 p. 6 (GT18 line 267–268: `A` as a supremum with the value `0` for the empty set, and `P(A > a)` for `a > 0`); [LP] Theorem 16.4 on printed p. 169, §16.3 opening p. 170.
- Library and Lean: `RenormEvent`, `radiusTail`, `annulusSubcriticalSet` and `booleanLaw_oneBall` in `TauCetiRoadmap/SubcriticalBooleanPercolation/Suggested.lean` read against the changed prose; they agree.
- Cross-roadmap citations resolved on main: 4 (table below).
- Elaboration: `sorry` the only warning, 13 of them; `decade_recursion` proved; no `set_option`.
- Automatic checks: all passed on this head.
- Dependency check: `depcheck: 38 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Pull request text: title and description read against the head; the description already carries §§5.1, 5.2 and 6.1 and the positivity of both radii; no sentence is contradicted.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Dependencies (2.2) | RandomClosedSetsAndBooleanModels §4.1 | yes, main | yes: construction and almost sure closedness of the union set | line reflowed only |
| Scope | SpatialPointProcessFoundations §5.1 | yes, main | yes: definition, existence and uniqueness of Poisson random measures | not a supplier |
| Scope | SpatialPointProcessFoundations §5.2 | yes, main | yes: void probabilities | repairs C01 |
| Scope | SpatialPointProcessFoundations §6.1 | yes, main | yes: mapping, restriction and superposition | repairs C01 |

Overlap check: read ShotNoiseAndCampbellTheorem, RandomClosedSetsAndBooleanModels, SpatialPointProcessFoundations and InfiniteVolumeGibbsPointProcesses as in the previous review; the change moves no object: the Boolean model → RandomClosedSetsAndBooleanModels §4.1 (consumed), the fixed-radius threshold → InfiniteVolumeGibbsPointProcesses §§4.1–4.2, random radii and the covering dichotomy → this roadmap.

Source independence: changed passages only; 5 passages compared with 2 sources (2.3 on `A` with GT18 p. 6, the route of 4.5 with GT18 Theorem 8, 2.4 with [LP] Theorem 16.4, and the new bullets of 1.1 and 3.1, which have no counterpart), none shared beyond formulas; largest share G, 7 of 16 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 3–4 are Gouéré (2008), Theorems 2.1–2.2, and Gouéré–Théret (2017, Appendix A; 2018, Theorems 1–2), the subcritical regime of continuum percolation with unbounded radii; rests on the README's references and the four texts read.

## Not verifiable

- The description's sentence that Tau Ceti's main branch, after the pin, has `TauCeti.IsBooleanModel`, `TauCeti.germGrainMeasure`, `TauCeti.booleanSet`: only the pin was read; they are absent there.
- The PaperLib, random-fields and formal-papers-2023 declarations named under Prior formalization: outside repositories, not opened.
- Whether the printed pages of the published [G] agree with the arXiv version, which the entry now says its pages refer to.

## Source issues

- none

## For the human reviewers

- Licence: [LP] was read from the authors' version on a page of the first author's institute (`stoch.math.kit.edu/img/Last/lastpenrose2017.pdf`), cited in the References entry for [LP].
- Reuse: the route of 1.1 credits PaperLib (google-deepmind/formal-papers) for its first clause; no Lean text of that repository was compared with `Suggested.lean`.
