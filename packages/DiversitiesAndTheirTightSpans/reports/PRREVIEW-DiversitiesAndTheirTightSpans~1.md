# Review of DiversitiesAndTheirTightSpans (pull request #5544 at d21c516)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the fifteen sections was recomputed on small instances and read against Bryant–Tupper 2012, Bryant–Tupper 2014 and Espínola–Piątek at its locator, and the three places where the README departs from a source (the extra case in 3.1, the real-valued radii in 3.1, the hypotheses `n ≥ 2` and nonempty sets in 5.1) are corrections of the sources that hold. There are two small corrections and four format notes, none blocking. One fact about scope is left for the human reviewers.

## C01 — The reference [EP] gives the authors of the published article in the wrong order

The reference line reads "B. Piątek and R. Espínola, … Nonlinear Anal. 95 (2014) 229–245" (References, line 544), and the pull request description repeats that order. The journal article (DOI 10.1016/j.na.2013.09.005, Crossref record) is by R. Espínola and B. Piątek, in that order, which is also what the key `EP` suggests; only the arXiv version v1 lists Piątek first. A reader looking the article up by first author is sent to the wrong name. Write "R. Espínola and B. Piątek" for the journal reference.

## C02 — The supremum characterisation of 2.2 assumes a diversity, but its route uses only the pseudo-diversity axioms

Theorem 2.2 and `mem_tightSpan_iff` take `IsDiversity δ`. The route (lines 146–156) uses `δ(∅) = 0` and `f ≥ δ ≥ 0` and nothing else: strict positivity on sets of two or more points never enters, in either direction. As stated, the theorem therefore does not apply to the `L¹` and cut diversities of Layer 5, which are pseudo-diversities, although its proof covers them. Either state 2.2 for a pseudo-diversity (the Lean hypothesis becomes `IsPseudoDiversity δ`), or add a clause saying that strictness is not used.

## N01 — The Layer 3 section comment of `Suggested.lean` has another title than the README

`Suggested.lean` line 177 reads "Layer 3: hyperconvexity, injectivity and the envelope"; the README heading is "Layer 3: hyperconvexity and the injective envelope". Use one title.

## N02 — The "Prior formalization" paragraph describes a search made at one moment

"…in the roadmaps or open pull requests, or in an index of public Lean repositories" (lines 521–523) is not timeless: a reader a year on cannot tell which pull requests were open. "No Lean development of … is in Mathlib or Tau Ceti at the pins" says what the README can vouch for.

## N03 — The [EP] locators are those of the arXiv version

Thm. 2.15, Prop. 3.10, Thm. 3.11, Lemma 4.1 and Thm. 4.2 were found under those numbers in arXiv:1303.7146v1; the reference line gives the journal article first. A clause "numbering of the arXiv version" on the reference line would say which text the numbers belong to.

## N04 — The pointer to L1MetricsAndTheCutCone in 5.2 names no section

"the cut semimetric of `U` (L1MetricsAndTheCutCone)" (line 477): the cut semimetric is in that roadmap's Conventions, item 2, and its §1.0. Name the section, as the pointer in 4.1 does.

## Verified sound

Adversarial table (values computed by this review).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 diversity axioms, monotonicity, overlapping unions | `δ = |A| − 1` on any set; cut diversity of `{1}` on `{1,2,3}` | triangle: `|A∪C| ≤ |A∪{b}| + |C∪{b}| − 1`; cut of `{2,3}` is `0` | holds; check true | none |
| 1.2 nonexpansive, embedding | `φx = φy`, `x ≠ y` | `δ₁({x,y}) = δ₂({φx}) = 0` against `δ₁ > 0` | injectivity automatic for diversities | none |
| 2.1 tight function below admissible | two points, `δ = 1`; arbitrary `δ`; empty family | tight span `(t, 1−t, 1)`; `g ≡ 1` lies above; chain infimum bounded below by `δ(A)` | holds with no hypothesis on `δ` | none |
| 2.2 `mem_tightSpan_iff` | `{1,2,3}`, `|A|−1`, `f = (½, 3/2, 2)`; `X = ℕ`, `f = 0`; `A = ∅` | single-set sup: `½, 3/2, 2, 0` equal `f`; `3·½ < 2`; unbounded family has `⨆ = 0` | LUB form needed; holds | C02 |
| 2.3 `δ_T` a diversity | `F = ∅`, `{f}`, two points | `0`; `sup(δ − f) = 0`; bound `∑ f({p})`; family and choice forms agree both ways | holds | none |
| 2.4 Kuratowski embedding | two points; `Y = ∅` | `κ(a) = (0,1,1)`, `δ_T({κa,κb}) = 1 − 0 = 1`; `δ_T({f}) = 0 = f(∅)` | holds | none |
| 3.1 hyperconvex ⇔ injective | two points with `r = (½,½,1)`; `X` empty; `f = κ(x)` | `δ({a,b}) = 1 > ½`; empty `X` neither hyperconvex nor injective; `δ*({x,x*}) = f({x}) = 0` | holds; the source's `δ*` fails (D1), the added case repairs it | none |
| 3.1 real-valued `r` | sets outside `ψ(D)` | `δ(U∪V) ≤ δ(U∪{q₀}) + δ({q₀}∪V)`; outside sets carry `≥ 1` copy of `δ₂({p₀,y})` | hypothesis verified | none |
| 3.2 tight span hyperconvex | `F = ∅`, `g ∈ F`, `g ∉ F` | `ω(∅) = 0`; `Φ_F ≤ Φ_{F∖{g}}`; `sup(ω − Φ_F) ≤ r(F)` | holds | none |
| 3.3 envelope | `g(A) = δ_Y(π(A) ∪ {φf})` | `g` admissible, `g ≤ f`, so `g = f`; `φ` injective before 2.4(3) is used | holds; universes `u`, `v` free | none |
| 3.4 `κ` surjective | two points; `X` empty | segment `≠ {κa, κb}` and not hyperconvex; one tight function, no point | both sides false together | none |
| 4.1 diameter diversity | two points; equilateral triple, `g = (½,½,½)`; `X` empty; `F = ∅` | `f({a,b}) = max(1, ½) = 1`; `f = (½; 1; 1)`, LUB at `{1}`: `1 − ½`; `⨆` over empty `= 0` | holds; `δ_T({f₁,f₂}) = max(0, sup(g₁−g₂)) = sup|g₁−g₂|` | none |
| 4.2 completeness | `Y = {sₙ}`; `Y = ∅` | `δ(Y) ≤ ∑ d(y, sₘ) ≤ r(Y) + |Y|ε`; `d(x, sₙ) ≤ limsup_m d(sₙ, sₘ)` | holds | none |
| 4.3 fixed points | `i = 0, 1` split points; `|A|−1` on a countable set | `δ ≤ i·c + ∑ r_{y_j}(A)`; tight `f` has `f({x}) ≤ 1`, so `d_T ≤ 2`; a fixed `f` would be `|A|`, not tight | holds; remark on [EP, Thm. 3.11] true | none |
| 5.1 cyclic inequality | `n = 1`; `{0}, ∅, {1}`; `n = 2`; three singletons for `|A|−1` | `2 > 1`; `2 > 1`; `2δ = δ + δ`; `4 > 3` | hypotheses needed; holds with them | none |
| 5.2 cut combinations | `|A|−1` on three points; `X` empty; `|X| = 1` | weights `½, ½, ½` give `3/2 ≠ 2`; both sides say `δ(∅) = 0`; both say `δ = 0` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | InjectiveMetricSpacesAndTightSpans §§1.1, 4.1 | yes, at the head of its open pull request | yes: extremal functions (1.1), tight span with the supremum distance (4.1) | a pointer in prose, not a `*Needs:*` item |
| 5.2 | L1MetricsAndTheCutCone (no section) | yes, at the head of its open pull request | yes: cut semimetric, Conventions item 2 and §1.0 | pointer only; N04 |

- Source locators checked against the text: 38 (BT12 24, BT14 9, EP 5), all found at the cited number; BT12 lines 40–46, 165–196, 267–284, 405–413, 503–506, 523–553, 573–589, 730, 862–868, 1001–1026, 1099–1117, 1156, 1234–1236, 1274–1292, 1297–1301, 1384–1390; BT14 lines 128–136, 160–170, 298–327, 415–432; EP lines 249–276, 786–818, 825–834, 1057–1065.
- Library declarations opened at the pin: `zorn_le_nonempty₀` (`Mathlib/Order/Zorn.lean` 126), `Minimal` (`Mathlib/Order/Defs/Unbundled.lean` 240), `Metric.diam` (`Mathlib/Topology/MetricSpace/Bounded.lean` 415), `MeasureTheory.integral_add` and `integral_mono` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean` 238, 681), `finRotate` (`Mathlib/Logic/Equiv/Fin/Rotate.lean` 27). No hyperconvexity, tight span or diversity in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 2 (table above); no `*Needs:*` line cites a roadmap.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else. `#check @name` with universes shown: every binder of the README statements is present; 3.1 tests types in `max u v`, 3.3 has `Y` in a free universe. One-tactic probe (`simp`, `rfl`, `trivial`, `simp_all`, `exact?`) on all 13 theorems: none closes.
- Headline theorems (2.4, 3.1, 3.2, 3.3, 3.4, 4.1, 4.2, 4.3, 5.1, 5.2, with 2.1–2.3) are all stated; none is called not statable.
- Downstream use: the tight span is an injective diversity, 4 clauses: diversity `δ` → 1.1; `δ_T` a diversity → 2.3; `δ_T` hyperconvex → 3.2; hyperconvex ⇒ injective → 3.1. The scratch statement `IsInjectiveDiversity.{u, max u v} (tightSpanDiversity δ)` follows from the three declarations as they stand, with the classical equality on the tight span.
- Downstream use: completeness for the diameter diversity of a metric space, 3 clauses: diameter diversity → 4.1 definition; hyperconvex → 3.1; Cauchy for `dist` → `Metric.diam_pair`. Elaborates against 4.2 with no extra hypothesis.

Overlap check: read InjectiveMetricSpacesAndTightSpans, L1MetricsAndTheCutCone, AxiomaticCharacterizationsOfEntropy (all open; none on main is close); extremal functions and the metric tight span: owner InjectiveMetricSpacesAndTightSpans, used here only inside the comparison 4.1 through Mathlib's `Minimal`; cut semimetric: owner L1MetricsAndTheCutCone; nothing owned twice, no shared fully qualified name.

Source independence: 9 passages compared with 3 sources (the definitions of the Summary, 2.1 and 3.1, the routes of 3.3, 4.2, 4.3, 5.1 and 5.2, the docstring of `IsHyperconvex`), none shared beyond formulas; largest share BT12, 33 of 52 locators; contents compared with BT12: Layers 2 and 3 run beside its §§2 and 3 in an order the needs lines of 3.1 (on 2.1–2.2), 3.2 (on 2.1–2.3) and 3.3 (on 2.4) force; Layers 1, 4 and 5 have their own scope: independent.

Research link: Layers 2–4 are the tight-span and hyperconvexity theory of Bryant–Tupper (2012), with the fixed-point theorem of Espínola–Piątek (2014); Layer 5 states the `L¹` and cut-diversity results that Bryant–Tupper (2014) use for hypergraph cut and flow bounds. Rests on the three sources as read.

## Not verifiable

- The numbering of the journal version of [EP] (Nonlinear Anal. 95): paywalled; the locators were checked in arXiv:1303.7146v1 only.
- The numbering of the journal versions of [BT12] and [BT14]: checked in arXiv v5 and v3, the versions the README links.

## Source issues

- **Gap** in BT12 at Theorem 3.3, proof that injective implies hyperconvex, pp. 19–20: the source says the one-point extension `δ*` is a diversity after checking monotonicity and the triangle inequality; it should treat `f({x}) = 0` separately, where `δ*({x, x*}) = 0`; affects the proof.
- **Gap** in BT12 at Theorem 3.3, proof that hyperconvex implies injective, p. 20: the source says to put `r = ∞` on sets outside the image, though `r` is real-valued in Definition 3.2; it should use a finite value such as `δ(C ∪ {q₀}) + δ₂({p₀, y})`; affects the proof.
- **Gap** in BT12 at Lemma 3.7, p. 24: the source says the pulled-back function on the tight span is a diversity before the map is known to be injective; it should first derive injectivity from the identity `g = f` just proved; affects the proof.
- **Gap** in BT12 at Theorems 2.8, 3.3 and 3.6, pp. 16, 19, 23: the source says a tight function exists below any admissible one, with no proof; it should give the Zorn argument on chains of admissible functions; affects the proof.
- **Gap** in BT12 at Lemma 2.6, p. 13: the source says the formula holds for every `f ∈ F`; it should assume `F` has at least two members, since for `F = {f}` the infimum runs over the empty set; affects a stated result.
- **Misprint** in BT12 at Example 1, p. 8: the source says `f23 = max(d12, d123 − f3)` and names tetrahedron vertices `u(1), …, u(4)`; it should be `f12 = max(d12, d123 − f3)` and `u(0), …, u(3)`; affects nothing.
- **Error** in BT14 at Proposition 5, p. 7: the source says the cyclic inequality holds for any finite subsets `A1, …, An`; it should assume `n ≥ 2` and every `Ak` nonempty (it fails for `n = 1` and for `{0}, ∅, {1}`); affects a stated result.
- **Misprint** in BT14 at Proposition 5, proof, last display, p. 7: the source says the sum has terms `|y_{i+1} − y_1|` and bounds it by two terms at `A_i`; it should be half the sum of `|y_{k+1} − y_k|` round the cycle, bounded by half the sum of `δ(A_k ∪ A_{k+1})`; affects nothing.

## For the human reviewers

- Scope: all 52 source locators go to three refereed articles of 2012–2014 by two groups of authors (BT12, BT14, EP); the README names no roadmap that consumes this one. Whether the subject is in scope is yours to decide.
