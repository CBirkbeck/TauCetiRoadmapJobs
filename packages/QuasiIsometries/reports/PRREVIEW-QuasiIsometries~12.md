# Review of QuasiIsometries (pull request #6800 at 8f33da8)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 74 lines changed since `667d896`. The corrections are right: the second Milnor–Schwarz bound now has `max C 1`, which the stabilizer of the base point needs, and the zero-distance cases of §§2.2, 2.3 and 4.2 are handled; the new sentence on Cornulier–de la Harpe, Definition 3.B.5, agrees with the source. The small correction and the two format notes of the previous review are repaired, and this review has none. Three questions stay with the human reviewers.

## Previous findings

- C01 (the scope paragraph claimed the carrier of the word metric) — repaired: **Owned here** now reads "the name and layout `WithWordMetric` of the dictionary's type synonym for the word metric", and §3.1 says the isometric left action is "the dictionary's isometric left multiplication as an instance".
- N01 (the action predicates carry other names than the dictionary's) — repaired: §4.1 names `IsMetricallyProperAction` and `IsCoboundedAction` beside the two classes; both are declared with those bodies in `TauCetiRoadmap/CoarseGeometryOfGroupsDictionary/Suggested.lean` on main.
- N02 (the branch predated the dictionary's arrival on main) — repaired: the branch contains main, and every `*Needs:*` citation resolves with no cycle.

The previous review had no finding.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.3 second bound, `+ max C 1` | group of order 2 on a point; `n = 0` with `g ≠ h`; `n ≥ 1` | Point: `B = s`, `S = G`, word length `1` against `1·0 + 0`. `n = 0`: `g⁻¹h` fixes `x₀ ∈ B`, length `≤ 1`. Else length `≤ n ≤ L·d + C` | Bound true with `max C 1`, false with `C`; new Check true | none |
| §4.3 sketch, "an arbitrary `x₀` is added to `s`" | `s ∪ {x₀}` | Still bounded, translates still cover, `x₀ ∈ s` | Lemma follows for every `x₀` | none |
| §4.2 sketch of generation | `n = 0`; `n ≥ 1`; `ℤ` on `ℝ`, `s = [0,1]`, `r = 1` | `n = 0`: `g•x = x ∈ B`, so `g ∈ S`. Step: `xᵢ₊₁ ∈ gᵢ•B ∩ gᵢ₊₁•B`. `ℤ`: `g = 5` is a product of steps in `{−3..3}` | Sketch correct | none |
| §2.2 sketch, `n = max 1 ⌈d/r⌉` | `d = 0`, `x ≠ x′`; `d = r/2`; `d = 3r` | `⌈0⌉ = 0` gives no walk, `max` gives `1 ≤ 0 + 1`; `1 ≤ 3/2`; `3 ≤ 4` | `(r, r⁻¹, 1)` holds, pseudometric case included | none |
| §2.3 converse sketch, sample at `t + k < t′` and `t′` | `t = t′`; `t′ − t = 5/2` | One point, `x = x′`. Points `t, t+1, t+2, t′`: 3 steps `≤ (t′−t) + 1`, each `≤ c + b` | Chain of scale `c + b` with at most `c·d + cb + 1` steps | none |
| §2.3, geodesic segment "between points at positive distance" | `d(x, y) = 0`, `d = 2` | Dictionary §1.3 states the reparametrization `t ↦ γ(t/d)` for `d > 0` only | Sentence now matches the dictionary | none |
| §2.1, graph of Definition 3.B.5 | read at the source | Vertex set is the largest Hausdorff quotient, edges for `0 < d ≤ c` (cornulierHarpe16 lines 2862–2868); here `x ≠ x′`, `d ≤ r` | Sentence true | none |
| Conventions and module docstring, free additive constant | `(c, b′)` free against `(c, c·b)` | `c″ = max c 1`, `b″ = max b b′` gives `b′ ≤ c″·b″`; conversely `c·b` is a constant | Same condition under `∃ c b` | none |
| §5.2 sketch, `G₂` finitely generated | `H₁ ≤ G₁` of finite index, `N₁`, `N₂` finite | `H₁` f.g. (Schreier), so `H₁/N₁ ≅ H₂/N₂` f.g.; `H₂ = ⟨N₂, lifts⟩`; `G₂ = ⟨H₂, representatives⟩` | Correct | none |

The rows for the untouched statements stand as in the previous review, of `667d896`.

Supplier citations of the changed sections, resolved against main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | CoarseGeometryOfGroupsDictionary §1.3 | yes | yes | reparametrized segment for `d > 0`, restriction, composition, extension with `(L, C + L)` |
| §3.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | word metric on a synonym, isometric left multiplication |
| §4.1 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2 | yes | yes | `IsCoboundedAction`, `IsMetricallyProperAction` |
| §4.3 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | finite change of generators |
| §5.2 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2 | yes | yes | finite balls; the action on a word metric |

- Source locators read at the text: 2 in cornulierHarpe16, arXiv v4 (Definitions 3.B.1 and 3.B.5).
- Library declarations opened at the pins: 3 in Tau Ceti `Topology/MetricSpace/Length.lean` (`IsLengthSpace`, `IsGeodesicSegment`, `IsGeodesicSpace`, the last on a pseudometric space, so distinct points at distance `0` occur); Mathlib `Geometry/Group/WordMetric.lean` for the word-length names.
- Cross-roadmap citations resolved: the 5 above on main; the consumer sentence on HyperbolicGroups holds at its open head (it cites §§2.2, 4.3, 5.2, 5.3 here and the spiral of §2.3).
- Elaboration: `lake env lean` on `Suggested.lean`, 11 `sorry` warnings and nothing else. The change touches its module docstring only; no statement changed, so the one-tactic probe of the previous review stands. The two classes of §4.1 depend only on `SMul` and `Bornology`, as the README says.
- Dependency check: `depcheck: 119 roadmaps, 534 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Sign check of the `*Needs:*` lines: 0 problems.
- Title and description read against this head: accurate; the branch contains main, as the description says. No change outside the folder. `metadata.toml`: `math.GR`, `core = true`.
- Filed text: none found.

Overlap check: read CoarseGeometryOfGroupsDictionary, AsymptoticDimension and ThompsonGroupF on main, and HyperbolicGroups at its open head, for the changed passages; EndsOfGroups, LamplighterGroups and GromovHyperbolicGroups as in the previous review. Coarse maps, quasi-geodesics, word metrics and action predicates: CoarseGeometryOfGroupsDictionary, cited here. Coarsely geodesic spaces, the Milnor–Schwarz lemma and its consequences: this roadmap; GromovHyperbolicGroups restates them (left to the human reviewers).

Source independence: changed passages only; 2 passages compared with 1 source, cornulierHarpe16, none shared; largest share cornulierHarpe16, 16 of 42 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent. clayMargalit17 could not be read.

Research link: the Švarc–Milnor lemma (Švarc 1955; Milnor 1968) is the entry to quasi-isometry invariants of groups; the README names Dehn functions, hyperbolicity, ends, growth and asymptotic dimension as consumers, and AsymptoticDimension on main cites these sections. Rests on the README and on main.

Scope: mainstream mathematics — geometric group theory; headline targets in Clay–Margalit (eds.), Princeton University Press 2017, Bridson–Haefliger, Springer 1999, Löh, Springer 2017, Cornulier–de la Harpe, EMS 2016 (arXiv text read, Theorem 4.C.5), Milnor, J. Differential Geom. 2 (1968). Venues as in the earlier reviews; no cited manuscript is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17 (Theorem 7.5 and Office Hour 7, §7.4, cited in the changed sketches of §§4.3 and 5.2): no legal copy.
- bridsonHaefliger99, loeh17, milnor68, svarc55 in the citation list of §4.3: not readable legally; the list itself did not change.

Automatic checks set aside as false positives: the nine names reported as presented as this roadmap's own and undeclared are six Mathlib or Tau Ceti declarations and three names the README marks as proposed.

## Source issues

- none

## For the human reviewers

- GromovHyperbolicGroups (#7168, its §§1.1, 1.2, 1.4) states coarsely geodesic spaces, the Švarc–Milnor lemma and its consequences again and says it restates this roadmap's (§§2.1, 4.2–4.4, 5.2–5.4); which of the two keeps them is a maintainer's call.
- The README (Conventions, *Names*; References) takes names from D. Kaysin's `lean-coarse-geometry` and from two open Mathlib pull requests; that repository and its licence were not opened.
- The Clay–Margalit volume, which the Summary calls the main source (13 locators), could not be read: wording and arrangement are untested against it.
