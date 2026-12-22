# Review of QuasiIsometries (pull request #6800 at 667d896)
**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review. The README now cites CoarseGeometryOfGroupsDictionary for the notions that roadmap owns, keeps every section id, and keeps as targets only what the dictionary does not state. Every statement was recomputed on instances and none is false; `Suggested.lean` elaborates with `sorry` as the only warning and none of its theorems closes in one tactic. There is one small correction (a scope sentence that still claims the carrier of the word metric) and two format notes, none blocking. Three questions are left for the human reviewers.

## C01 — The scope paragraph still lists the carrier of the word metric as owned here, while the dictionary on main owns it

A reader of the two scope sections cannot tell which roadmap builds the type synonym. In *Scope and ownership*, line 748, the list **Owned here** has "the type synonym carrying the word metric, its normed-group structure". `TauCetiRoadmap/CoarseGeometryOfGroupsDictionary/README.md` on main says in its Conventions that the word metric of `P` "lives on a type synonym of `G`", lists "the word metric as a metric space" among what it owns, and says that §3.1 here is its 1.4. §3.1 here (lines 381–389) is already written the right way round: it takes the metric from the dictionary and proposes the name `WithWordMetric` and the layout of the synonym.

The scope bullet would agree with §3.1 if it read, for instance, "the proposed name and layout of the dictionary's type synonym for the word metric, its coarse geodesicity, the count of balls and properness". The isometric left action in §3.1 (line 389) is the dictionary's "left multiplication is an isometry" given as an instance; a clause saying so would close the matter.

## N01 — The action predicates carry other names than the dictionary's

§4.1 (lines 504–508) introduces `IsMetricallyProperSMul` and `IsCoboundedSMul` as the dictionary's notions "as type classes". The dictionary declares them as `IsMetricallyProperAction` and `IsCoboundedAction`, with the same bodies over a pseudometric space. Naming those two beside the classes would let a reader match them.

## N02 — The branch predates the dictionary's arrival on main

The branch was cut from main on 16 December; CoarseGeometryOfGroupsDictionary reached main on 17 December. In the branch's own tree the 22 citations of it on `*Needs:*` lines therefore name a roadmap that is not there. They resolve, with no cycle, once main is merged into the branch (checked on a copy: 22 unresolved lines, then none). The description already says so in other words.

## Previous findings

- R01 (the roadmap owned what CoarseGeometryOfGroupsDictionary on main owns) — repaired. §1.1 opens "Coarse Lipschitz maps are those of CoarseGeometryOfGroupsDictionary §1.2"; §§1.2–1.5, 2.3, 3.1–3.4, 4.1 and 5.1 do the same and keep as targets only what it does not state; the scope section has a paragraph **Left to CoarseGeometryOfGroupsDictionary**; the supplier contracts list its §§1.1–1.4, 2.1, 2.2; the Cayley-distance identity and the finite change of generators are gone from `Suggested.lean`, and the uniformly bounded form of §3.3 says how it differs. All section ids are kept. One sentence of the scope paragraph remains (C01).
- N01 (§§2.2 and 5.3 had no locator) — repaired: §2.2 compares with cornulierHarpe16, Remark 3.B.2, and says the length-space case is proved without a source; §5.3 compares with Proposition 4.C.11(3). Both read at the locator.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, constants `L < 1` | `c = ½, b = 1`; `c = 0` | Upper: `½d + 1 ≤ d + 1`. Lower: `d ≤ ½·d(f) + ½ ≤ d(f) + 1`. `c = 0` forces `d = 0` | Implies the dictionary's condition with `L = 1`, same additive constant | none |
| §1.1 coarse bounds | floor `ℝ → ℤ`; `x ↦ |x|`; iff with `L = 2, C = 1` | Floor: `|x − x′| ≤ |⌊x⌋ − ⌊x′⌋| + 1`. `|x| = |−x|` at distance `2x`. `d ≤ 2d(f) + 2` iff `d/2 − 1 ≤ d(f)` | Checks true; iff holds for `L ≠ 0` | none |
| §1.3 constants of a pair of bounds | `L₁ = ½, C₁ = 3, L₂ = 2, C₂ = 1` | `c = 2, b = 3`: upper `½d + 3 ≤ 2d + 3`; lower `d ≤ 2d(f) + 1 ≤ 2d(f) + 6` | `(max(L₁, L₂, 1), max(C₁, C₂))` works since `c ≥ 1` | none |
| §1.4 quasi-isometries and quasi-inverses | `ℤ → ℝ`; `[0, ∞) → ℝ`; empty map to a point; `x ↦ 2x` | Density radius `½`; point `−t` at distance `t`; no `i` exists; `|2x − (±x + a)|` unbounded | Agrees with the dictionary's two forms, empty case included | none |
| §1.5 quasi-isometric spaces | `ℚ ⊂ ℝ`; empty space; `Fin n → ℝ` | Dense, radius any `ε`; no map into empty from nonempty, range not quasi-dense otherwise; `‖x‖∞ ≤ ‖x‖₂ ≤ √n‖x‖∞` | Targets and Checks true, `n = 0` included | none |
| §1.6 quasi-isometry group | `ℝˣ → QI(ℝ)`; `n ↦ ⌊an⌋`; bounded or empty `X` | `|ax − bx|` unbounded for `a ≠ b`; `|⌊an⌋ − ⌊bn⌋| ≥ |a − b|n − 1`; one class | Injective; uncountably many classes; trivial group | none |
| §2.1 criterion (Lean) | `ℤ`, `r = L = 1, C = 0`, `f(n) = 3n`; `(ℝ, √)` to `ℝ` | Chain `|m − n|` steps, image `3|m − n| = KLd`. `√`-metric: `r`-chain needs `t/r²` steps against `√t` | Criterion true; affine bound needed | none |
| §2.2 length and geodesic spaces | `ℝ`, `r = 1`: `0` to `½`; curve of length `< d + r` | Geodesic: `⌈d/r⌉ ≤ d/r + 1`; one step for `½ > L·½ + 0`. Length space: `⌈(d + r)/r⌉ ≤ d/r + 2` | Constants `(r, r⁻¹, 1)` and `(r, r⁻¹, 2)` correct; `d = 0`, `x ≠ x′` needs one step | none |
| §2.3 quasi-geodesics | spiral; `s ↦ ⌊s⌋`; shortest walk | `|γ′|² = 1 + (t/(1+t))² ≤ 2`, `| |γs| − |γs′| | = |s − s′|`; `|⌊s⌋ − ⌊s′⌋| ≤ |s − s′| + 1`; `|i − j| ≤ L·d + C`, `d ≤ r|i − j|` | Checks true; both directions of the characterization go through, empty `X` included | none |
| §3.1 word metric (C01) | `ℤ`, family `(1)`; all elements of infinite `G` | Ball `2n + 1 ≤ 3ⁿ`, equal at `n = 0, 1`; all distances `≤ 1`, closed unit ball infinite and discrete | Count and properness claims true; carrier is the dictionary's | C01 |
| §3.3 change of generators (headline, Lean) | `ℤ`: all elements against odd numbers; `K = 0`; `ι` empty | Even `= odd + odd`, so `K = 2`; `K′ = 1`. `K = 0` forces `G = 1`, `0 ≤ 0` | True for families of any size | none |
| §3.4 maps out of a word metric (Lean) | inverse letter; `ℤ → ℤ/5`, class of `4` | Apply the hypothesis at `g·s⁻¹`: `d(φ(gs⁻¹), φg) ≤ K`. `4 = −1`, length `1 = min(|4|, |−1|)` | True | none |
| §4.1 action predicates | `ℤ` on `ℝ²`; `ℚ` on `ℝ`; `B ⊂ B(x₀, ρ)` | Strip not covered by a bounded set; `ℚ ∩ [−1, 1]` infinite; `gB ∩ B ≠ ∅` gives `d(gx₀, x₀) ≤ 2ρ` | Orbit criteria and Checks true; bodies equal the dictionary's | N01 |
| §4.2 generation (Lean) | `ℤ` on `ℝ`, `s = [0, 1]`, `r = 1`; `ℤ × ℤ/2` on `ℝ × {0, 3}` | `B = [−1, 2]`, `S = {−3, …, 3}`; `S ⊂ ℤ × {0}` | Generates; fails without coarse connectedness | none |
| §4.3 Milnor–Schwarz (headline, Lean) | `ℤ` on `ℝ`; `D∞` on `ℝ`; `ℤ` on `(ℝ, √)` | `d(x₀, tx₀) ≤ 2·diam B`; `r i · sr j` acts as `−x − (j − i)`; `n ≤ c√n + b` fails | Both bounds and density true; Lean form equivalent up to constants | none |
| §4.4 topological form (headline, Lean) | `ℤⁿ` on Euclidean space; `2ⁿx` | Bounded set lies in a compact ball, so proper discontinuity gives finiteness; orbit of `0` is a point | Hypotheses give those of §4.3 through §§2.2, 4.1 | none |
| §5.1 quasi-isometric groups | `Multiplicative ℚ`; trivial group; `ℤ` | No finite family; bounded word metric with finite balls is finite; `ℤ` unbounded | Definition includes finite generation; Checks true | none |
| §5.2 finite index, finite kernel (headlines, Lean) | `ℤ ⊂ D∞`; `ℤ × ℤ/2 → ℤ`; virtual isomorphism | Index 2; kernel of order 2; `G₂` finitely generated through `H₁/N₁ ≅ H₂/N₂` | True; proof sketch's actions are isometric, proper, cobounded | none |
| §5.3 `ℤⁿ` in Euclidean space (headline, Lean) | `n = 2` standard family; `n = 0` | `√(a² + b²) ≤ |a| + |b| ≤ √2·√(a² + b²)`; both sides a point | `(√2, 0)` Check true | none |
| §5.4 free groups (headline, Lean) | `k = 1, 2`; `m = 3` | `rank − 1 = k(2 − 1)`: ranks `2, 3`; index 2, rank 3 | Every rank `≥ 2` reached with `k = m − 1 ≥ 1` | none |

Supplier citations, resolved against main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | CoarseGeometryOfGroupsDictionary §1.2 | yes | yes | coarse Lipschitz maps, composites, the lower bound |
| §1.2 | CoarseGeometryOfGroupsDictionary §1.1 | yes | yes | close maps, equivalence, right composition |
| §1.2 | CoarseGeometryOfGroupsDictionary §1.2 | yes | yes | left composition with a coarse Lipschitz map |
| §1.3 | CoarseGeometryOfGroupsDictionary §1.2 | yes | yes | embeddings, isometries, composites |
| §1.4 | CoarseGeometryOfGroupsDictionary §1.2 | yes | yes | the two forms, coarse inverses, closeness |
| §1.5 | CoarseGeometryOfGroupsDictionary §1.2 | yes | yes | equivalence relation, bounded spaces |
| §1.6 | CoarseGeometryOfGroupsDictionary §§1.1, 1.2 | yes | yes | closeness and composition |
| §2.1 | CoarseGeometryOfGroupsDictionary §1.2 | yes | yes | coarse inverse, for invariance |
| §2.3 | CoarseGeometryOfGroupsDictionary §1.3 | yes | yes | segments, discrete form, extension with `(L, C + L)` |
| §3.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | word metric on a synonym, isometric left action, finite balls |
| §3.2 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | `dist_cayleySimpleGraph` |
| §3.2 | GraphSymmetryAndCayleyGraphs §§3.1, 3.2 | yes | yes | connectivity criterion; left regular action |
| §3.3 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | finite change of generators |
| §3.4 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | homomorphisms are Lipschitz |
| §4.1 | CoarseGeometryOfGroupsDictionary §2.1 | yes | yes | cobounded, ball form, proper spaces |
| §4.1 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | metric properness, comparison on proper spaces, finite index |
| §4.3 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | finite change of generators; §2.2 Check on the empty space |
| §4.4 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | properly discontinuous iff metrically proper on proper spaces |
| §5.1 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4 | yes | yes | quasi-isometric groups, independence of families, finite groups |
| §5.2 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2 | yes | yes | finite balls; the action on a word metric |

- Source locators read at the text: 13 in cornulierHarpe16, arXiv v4 (Definitions 3.A.3, 3.A.8, 3.B.1(b)(c), 3.B.5, 4.B.2, 4.C.1; Remark 3.B.2; Propositions 3.B.7(5), 3.B.9(1), 4.B.10(1), 4.C.11(3); Corollary 4.B.11; Theorem 4.C.5(1)); each supports the sentence that cites it.
- Library declarations opened at the pins: 24 (Mathlib `Generators.lean`, `WordMetric.lean`, `WordProd.lean`, `SimpleGraph/Cayley.lean`, `FreeGroup/Basic.lean`, `FreeGroup/Reduce.lean`, `Dihedral.lean`, `PiL2.lean` and the action files; Tau Ceti `Topology/MetricSpace/Length.lean`, `Combinatorics/SimpleGraph/Cayley/Basic.lean`, `GroupTheory/FreeGroup/Schreier.lean`, `Topology/Algebra/GroupAction/Macbeath/Basic.lean`). No quasi-isometry, coarse Lipschitz map or word-metric synonym exists at either pin.
- Cross-roadmap citations resolved: 22 of the dictionary and 2 of GraphSymmetryAndCayleyGraphs on main; the ids AsymptoticDimension on main cites here (§§1.3–1.5, 2.1, 3.1–3.4, 5.1–5.3) all stand; the consumer claims about DehnFunctions, HyperbolicGroups, EndsOfGroups and GrowthOfGroups hold at their open heads.
- Elaboration: `lake env lean` on `Suggested.lean`, 11 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on a copy: none of the 11 theorems closes. Signatures read against the README: the two action classes depend only on `SMul` and `Bornology`, as §4.1 says; no hypothesis is lost.
- Dependency check: `depcheck: 84 roadmaps, 329 edges, 0 problem(s)`. Section check on this tree: 22 unresolved citations of CoarseGeometryOfGroupsDictionary, 0 cycles; on a copy with main's dictionary added: `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED`.
- Downstream use: the Milnor–Schwarz lemma, 8 clauses: isometric action → Mathlib `IsIsometricSMul`; nonempty → hypothesis; coarsely geodesic → §2.1; metrically proper → §4.1 and dictionary §2.2; cobounded → §4.1 and dictionary §2.1; finite generation → §4.2; word metric of a finite family → dictionary §1.4 and §3.1; quasi-isometry → §1.4. Stated in `Suggested.lean`.
- Downstream use: quasi-isometry of free groups of rank at least 2, 3 clauses: the relation → §5.1; finite index → §5.2; rank of the kernel → Tau Ceti `Subgroup.rank_sub_one_eq_index_mul_rank_sub_one`. Stated in `Suggested.lean`.
- Title and description read against the head: accurate (new roadmap, the cited dictionary sections, the declarations named). No change outside the folder. Filed text: none found.

Overlap check: read CoarseGeometryOfGroupsDictionary, AsymptoticDimension and ThompsonGroupF on main, and HyperbolicGroups, EndsOfGroups, GrowthOfGroups, DehnFunctions, LamplighterGroups and GromovHyperbolicGroups at their open heads. Coarse maps, quasi-geodesics, word metrics and action predicates: CoarseGeometryOfGroupsDictionary, cited here (the carrier's scope sentence is C01). Coarsely geodesic spaces, the Milnor–Schwarz lemma and its consequences: this roadmap; GromovHyperbolicGroups restates them and says so (left to the human reviewers). The realization of a graph: HyperbolicGroups §2.1, not here.

Source independence: 9 passages compared with 1 source, cornulierHarpe16, none shared; largest share cornulierHarpe16, 15 of 41 locators; contents compared with cornulierHarpe16: independent (Layers 1, 2, 3, 4 touch its 3.A, 3.B, 4.B, 4.C, skipping 3.C–3.E and 4.A, with Layer 5 unmatched; the order is forced by the needs of §§2.1, 3.1, 4.3 and 5.2). clayMargalit17, 13 locators, could not be read.

Research link: the Švarc–Milnor lemma (Švarc 1955; Milnor 1968) is the entry to quasi-isometry invariants of groups; the README names Dehn functions, hyperbolicity, ends, growth and asymptotic dimension as consumers, and AsymptoticDimension on main cites these sections. Rests on the README and on main.

Scope: mainstream mathematics — geometric group theory; headline targets in Clay–Margalit (eds.), Princeton University Press 2017, Bridson–Haefliger, Springer 1999, Löh, Springer 2017, Cornulier–de la Harpe, EMS 2016 (arXiv text read, Theorem 4.C.5), Milnor, J. Differential Geom. 2 (1968). Venues as in the earlier reviews; no cited manuscript is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17 (Theorems 2.2, 7.1–7.6, Corollary 7.4, Exercises 9, 11–15, §§7.1, 7.4): no legal copy; this covers the source locators of the sampled §§1.4, 1.6, 2.3, 3.3, 4.4, 5.2 and 5.4.
- bridsonHaefliger99 and loeh17 (Springer) and milnor68, svarc55: not readable legally; their locators in §§1.3–1.5, 3.3 and 4.3 are unchecked.
- Agreement of the arXiv v4 numbering of cornulierHarpe16 with the EMS printing; the README cites the arXiv numbering.

Automatic checks set aside as false positives: the section check — its 22 unresolved lines all name CoarseGeometryOfGroupsDictionary, which is on main but entered it one day after this branch was cut, so the branch's tree lacks it; with main's copy added the check reports nothing, and no cycle. The nine names reported as undeclared are six Mathlib or Tau Ceti declarations and three names the README marks as proposed.

## Source issues

- none

## For the human reviewers

- GromovHyperbolicGroups (#7168, its §§1.1, 1.2, 1.4) states coarsely geodesic spaces, the Švarc–Milnor lemma and its consequences again and says it restates this roadmap's (§§2.1, 4.2–4.4, 5.2–5.4); which of the two keeps them is a maintainer's call.
- The README (Conventions, *Names*; References) takes names from D. Kaysin's `lean-coarse-geometry` and from two open Mathlib pull requests; that repository and its licence were not opened.
- The Clay–Margalit volume, which the Summary calls the main source (13 locators), could not be read: wording and arrangement are untested against it.
