# FIX-RT-CoarseGeometryOfGroupsDictionary~1: repair of red-team round 1 (passes a and b)

Two reviews. Pass a has one finding (F01, P2), one small correction (C01) and one format note
(N01). Pass b has no finding, four small corrections (C01–C04) and two format notes (N01, N02).
The two N01 notes are the same and are settled once. Every item was checked against the sources
and the pins and is right; all are applied. `Suggested.lean` changes in three docstrings and in one
signature (C03 drops an unused instance); no name is added, renamed or removed.

## RT-CoarseGeometryOfGroupsDictionary~1a/F01 (P2) — applied

`Suggested.lean`, docstring of `HasConvergenceProperty.isClosed_limitSet`: "…is closed: it is the
closure of the set of points `b` …" → "…is closed. When `Y` has at least three points, it is the
closure of the set of points `b` …; with at most two points `Y` is discrete and the limit set is
empty." The theorem's type is unchanged.

Evidence that the finding is right: `Y = {p, q}` discrete, `ℤ` acting trivially. A compact set
avoiding `p` lies in `{q}`, one avoiding `q` lies in `{p}`, so every infinite `Φ` is collapsing for
`(p, q)` and for `(q, p)`; the set `A` of the docstring is `Y`, with closure `Y`. In a discrete
space `𝓝[≠] x = ⊥`, so no `AccPt` holds and `limitSet G Y = ∅`. One point: `a = b = p`, `K = L = ∅`,
`A = {p}`, `Λ = ∅`. A compact Hausdorff space with at most two points is finite and T1, hence
discrete, so the new clause "with at most two points `Y` is discrete and the limit set is empty" is
true. For at least three points I redid both inclusions of the README route (5.1): the first uses
three distinct points and injectivity of `y ↦ γy`; the second uses regularity of `Y`, the inverse
collapsing set for `(b, a)` and `G`-invariance of `A`. Check on `ℤ` acting on `OnePoint ℝ` by
translations: `A = {∞}`, `Λ = {∞}` = closure of `A`.

Pattern: the README states the identification in 5.1 with the two-point case apart already
("With at most two points `Y` is discrete and `Λ` is empty. Otherwise …"); no other statement
identifies `Λ` with a closure (searched for "closure" in both files).

## RT-CoarseGeometryOfGroupsDictionary~1a/C01 (small correction) — applied

2.2: "Example 5.42 shows that on spaces that are not proper this differs from metric properness,
and metric properness is what the papers use." → "…says "properly discontinuous", and so does
Sta24, §1, on locally compact CAT(0) spaces, which are complete by its §2.3 and geodesic, hence
proper by the Hopf–Rinow theorem. On proper spaces the two notions agree (below). On spaces that
are not proper they differ (DK18, Example 5.42), and this roadmap takes metric properness, under
which no infinite group acts geometrically on a bounded space."

Evidence: Sta24 line 64–65 defines a geometric action as properly discontinuous and cocompact;
Sta24 line 390–392 (§2.3) makes CAT(κ) spaces complete. Of the other 2.2 consumers, LR24 (line
3278) says "proper, cocompact and isometric", OP25 (line 61) and MT26 (line 81) "properly and
cocompactly", and Choi25, Theorem 7.13, acts geometrically on a general metric space; so no single
convention is "what the papers use", and I did not write the reviewer's "the papers work on proper
spaces" either, which Choi25 does not bear out. The new justification is computed: for a nonempty
bounded `X`, `B = X` gives `{g : gX ∩ X ≠ ∅} = G`, which metric properness forces to be finite,
while DK18's literal form admits the infinite group of Example 5.42 (DK18 line 6864), as the 2.2
Check already shows. The Sta24 entry of `sources.toml` gets the locator `§1 (Main Theorem); §2.3`.

## RT-CoarseGeometryOfGroupsDictionary~1b/C01 (small correction) — applied

3.1, half-plane Check: "the larger of `arsinh(2/y)` … and `arsinh(y/2)` … is smallest at `y = 2`"
→ "the smaller of … is largest at `y = 2`".

Recomputed: the distance from `1 + yi` to `Re z = −1` is `arsinh(2/y)`, decreasing in `y`; to the
unit semicircle `arsinh((|z|² − 1)/(2 Im z)) = arsinh(y/2)`, increasing. Slimness asks for the
distance to the union, the minimum; its supremum over `y` is at the crossing `y = 2`, value
`arsinh 1 = log(1 + √2)`, which agrees with `cosh d(1 + 2i, −1 + ti) = t/4 + 2/t ≥ √2` and with
`arccosh √2 = log(1 + √2)`. No number changes.

## RT-CoarseGeometryOfGroupsDictionary~1b/C02 (small correction) — applied

`Suggested.lean`, docstring of `IsGeometricAction`: "with metric properness in place of proper
discontinuity, as its Example 5.42 requires" → "with metric properness in place of proper
discontinuity; the two differ on spaces that are not proper, by its Example 5.42".

Evidence: DK18 line 6864–6866 (Example 5.42) only exhibits a properly discontinuous action that is
not metrically proper; Definition 5.68 (DK18 line 7211–7212) keeps "properly discontinuous".
Pattern: the README's other uses of Example 5.42 (1.4 Check, 2.2 opening and Check) say only that
the notions differ; the 2.2 opening was reworded under ~1a/C01 above.

## RT-CoarseGeometryOfGroupsDictionary~1b/C03 (small correction) — applied

`HasConvergenceProperty.isConvergenceAction`: `[ContinuousConstSMul G Y]` dropped from the
signature (the reviewer's first option). Docstring: "…makes an action a convergence action (Bow99,
Lemma 1.2, for actions by homeomorphisms). The maps `y ↦ γ • y` need not be continuous…". README
5.1 bullet: added "This holds for every action of `G` on `Y`, by homeomorphisms or not: the route
uses only that `Y` is compact Hausdorff, hence regular."

Proof checked at the new generality: if infinitely many `γ` have `γK ∩ L ≠ ∅` for compact sets `K,
L` of distinct triples, take an infinite collapsing subset `Ψ` for `(a, b)`. Cover `K` by finitely
many sets on which two coordinates `i ≠ j` lie in closed neighbourhoods `C_i, C_j` missing `a`
(regularity); for each, cover `L` by finitely many sets on which one of the coordinates `i, j`, one
not equal to `b`, lies in a closed `D` missing `b`. Pigeonhole gives infinitely many `γ ∈ Ψ` with
`γC_k ∩ D ≠ ∅`, against collapsing. The action on triples is coordinatewise, and no continuity of
`y ↦ γy` enters. The README's net route needs none either. Degenerate cases: finite `G` (both sides
trivially true), `|Y| ≤ 2` (no triples), empty `Y` with infinite `G` (hypothesis false). Pattern:
`isClosed_limitSet` keeps the instance, which its route uses: `G`-invariance of the set `A` needs
`g⁻¹L` compact. No other declaration carries `ContinuousConstSMul`. The module docstring now says
"for an action by homeomorphisms" before the closedness clause.

## RT-CoarseGeometryOfGroupsDictionary~1b/C04 (small correction) — applied

3.1, route of "one base point suffices": "Bound `(x|y)_p` and `(z|w)_p` … through `z` and through
`w`, and split … which … is smallest." → "Bound `(x|y)_p` … through `z` or `w`, and `(z|w)_p`
through `x` or `y`, according to which … is largest. If `(x|z)_p` is, then `(x|y)_p ≥ (y|z)_p − δ`
and `(z|w)_p ≥ (x|w)_p − δ`; the other three cases are symmetric."

All four cases computed: largest `(x|z)`: sum `≥ (y|z) + (x|w) − 2δ`; `(y|w)`: through `w` and `y`,
sum `≥ (x|w) + (y|z) − 2δ`; `(y|z)`: through `z` and `y`, sum `≥ (x|z) + (y|w) − 2δ`; `(x|w)`:
through `w` and `x`, sum `≥ (y|w) + (x|z) − 2δ`. Each is at least the minimum minus `2δ`. The
statement is unchanged.

## RT-CoarseGeometryOfGroupsDictionary~1a/N01, RT-CoarseGeometryOfGroupsDictionary~1b/N01 (format note) — applied

1.5 and `## Exact supplier contracts`: the instance name
`SimpleGraph.instIsEmptyElemForallObjOppositeFinsetComponentComplFunctorEndOfFinite` →
"Mathlib's unnamed instance `[Finite V] : IsEmpty G.end` in
`Combinatorics/SimpleGraph/Ends/Properties.lean`" (contracts: "the unnamed instance
`[Finite V] : IsEmpty G.end`"). At the pin the file has `instance [Finite V] : IsEmpty G.end` (line
26) with `variable {V : Type}`, so "vertex types in `Type`" stays true. Both occurrences replaced.

## RT-CoarseGeometryOfGroupsDictionary~1b/N02 (format note) — applied

4.3, after the citation of DK18, Definition 11.131 and Corollary 11.133: added "Uniform is meant in
DK18's sense: the quotient of the space of distinct triples by `G` is compact. BV25's "uniform",
recorded in 5.4, means that every point is conical." DK18 line 18916–18917: uniform when
`Trip(Z)/G` is compact; BV25 line 2272–2273 (Remark 6.8): uniform when all points are conical.
The Scope's "uniform convergence actions" (Tukia, Bowditch) is DK18's sense and stays.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| docstring of `isClosed_limitSet` (new clause) | two discrete points, `ℤ` trivial; one point; empty `Y`; translations on `OnePoint ℝ` | `A = Y`, `Λ = ∅` (clause: `Λ = ∅` ✓); `A = {p}`, `Λ = ∅` ✓; `Λ = ∅`; `A = Λ = {∞}` | true | F01 |
| `isConvergenceAction` without `ContinuousConstSMul` | proof by finite covers; finite `G`; `\|Y\| ≤ 2`; empty `Y`, infinite `G` | pigeonhole contradiction with collapsing; both sides true; no triples; hypothesis false (needs `a b : Y`) | true | C03 |
| 2.2 "no infinite group acts geometrically on a bounded space" | nonempty bounded `X`; empty `X`; finite group on a point | `{g : gX ∩ X ≠ ∅} = G` finite; not geometric; geometric | true | ~1a/C01 |
| 2.2 Sta24 setting is proper | Sta24 §2.3 completeness; geodesic | complete + locally compact + length ⇒ proper (Hopf–Rinow) | true | ~1a/C01 |
| 3.1 base-point route | the four cases of the largest product | each sum `≥` other pairing `− 2δ` | true | C04 |
| 3.1 half-plane Check | `y = 1, 2, 4` on `Re z = 1` | `min(arsinh 2, arsinh ½) = arsinh ½`; `arsinh 1`; `min(arsinh ½, arsinh 2) = arsinh ½`; max at `y = 2` | true | ~1b/C01 |
| 4.3 uniform clause | DK18 Def. 11.131; BV25 Rem. 6.8 | `Trip(Z)/G` compact; all points conical | accurate | N02 |

## Checks

- Elaboration: `lake env lean packages/CoarseGeometryOfGroupsDictionary/Suggested.lean` from the
  content checkout: 10 warnings "declaration uses `sorry`" (lines 68, 75, 105, 128, 135, 141, 159,
  197, 205, 224), no error.
- `#check @name` for all 24 declarations in one scratch copy: 24 types printed, no error. Each
  compared with its README statement; the only change is `HasConvergenceProperty.isConvergenceAction`,
  whose binders are now `{G Y} [Group G] [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
  [MulAction G Y]`, as README 5.1 now says. The file has no `variable`, so no binder is lost.
- Dependency check: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Full gate on a scratch copy of the three files: every check `0` except `git=1` ("not a
  git repository"), which comes from the scratch copy.
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere (the generated
  instance name of the worker's list is gone; the three dotted names it listed are this roadmap's
  own declarations in `Suggested.lean`).
- No new source was fetched; `needs-references.toml` is not written. `additions.json` stays
  `{"additions": []}`; no supplier addition, no gap.
- Ownership: no new construction was added, so no new ownership question; open pull requests
  were not searched again for this round.

## For the maintainer

- No Lean name changed. `HasConvergenceProperty.isConvergenceAction` is strictly more general
  (one instance argument fewer); no other roadmap cites it.
- The questions of pass a for the author (agreement of the `AccPt` limit set with Bow99's net form)
  and both reviews' "For the human reviewers" sections ask for no edit and none was made.
