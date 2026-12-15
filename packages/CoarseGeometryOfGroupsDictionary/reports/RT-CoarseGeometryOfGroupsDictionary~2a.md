<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34652#issuecomment-7722059648 -->
Red team round 2 pass a (claude) of dbc961b

Verdict: accepted

**Source independence:** 11 passages compared with 6 sources (DK18, Bow99, Bow12, BV25, SpW13, Sta24), none shared beyond what the mathematics forces; largest share DK18, 69 of 143 citations; contents compared with DK18: independent (Layer 2 draws on its Ch. 5, Layer 1 on Chs. 2 and 7–9, Layers 3 and 4 on Ch. 11 with Chs. 3 and 4, Layers 5–7 on other sources; the order is forced by the needs lines 4.1 → 1.4, 3.1; 5.3 → 2.1; 6.2 → 3.1, 5.4).

**Research link:** The notions are those in which Blayac–Viaggi 2025 (Definition 6.7), Bowditch 2012 (Definitions 1 and 2), Špakula–Willett 2013, Stadler 2024, Linton 2025 and Lafont–Ruffoni 2024 state their theorems; this rests on the README's consumers' table and on the statements I opened in the first four.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; no finding, no small correction, one format note, not blocking. Every earlier remark is
repaired at this head and no repair introduced an error. The full pass was run again on the whole
of `packages/CoarseGeometryOfGroupsDictionary/README.md` (1279 lines) and
`packages/CoarseGeometryOfGroupsDictionary/Suggested.lean` (230 lines); no Lean was run.

## Round 1 repairs, remark by remark

| earlier remark | status | the repaired passage at this head | checked how |
|---|---|---|---|
| pass a, F01 (P2): the docstring of `HasConvergenceProperty.isClosed_limitSet` identified the limit set with a closure without excluding small spaces | repaired | Lean lines 201–204: "…is closed. When `Y` has at least three points, it is the closure of the set of points `b` …; with at most two points `Y` is discrete and the limit set is empty." | `ℤ` acting trivially on two discrete points: `A = Y`, `Λ = ∅`; the new clause reads `Λ = ∅`, true. For at least three points both inclusions redone (row 5.1 of the pass below). |
| pass a, C01: 2.2 said metric properness "is what the papers use" | repaired | README lines 340–345: DK18's Definition 5.68 and Sta24, §1, say "properly discontinuous"; the two notions agree on proper spaces; "this roadmap takes metric properness, under which no infinite group acts geometrically on a bounded space" | Sta24 line 64 (geometric = properly discontinuous and cocompact), Sta24 line 392 (CAT(κ) spaces are complete by definition), DK18 line 7211. Bounded nonempty `X`: `B = X` gives `{g : gX ∩ X ≠ ∅} = G`, finite only for finite `G`. |
| pass b, C01: wrong extremum in the half-plane Check of 3.1 | repaired | README line 451: "the smaller of `arsinh(2/y)` … and `arsinh(y/2)` … is largest at `y = 2`" | `y = 1, 2, 4`: minima `arsinh ½`, `arsinh 1`, `arsinh ½`. |
| pass b, C02: the docstring of `IsGeometricAction` overstated DK18, Example 5.42 | repaired | Lean lines 97–99: "…in place of proper discontinuity; the two differ on spaces that are not proper, by its Example 5.42" | DK18 line 6864. |
| pass b, C03: `HasConvergenceProperty.isConvergenceAction` carried an unused `ContinuousConstSMul` | repaired | Lean lines 197–199 (binders `Group G`, `TopologicalSpace Y`, `CompactSpace Y`, `T2Space Y`, `MulAction G Y`); README line 723: "This holds for every action of `G` on `Y`, by homeomorphisms or not" | Proof redone without continuity (row 5.1 below). `isClosed_limitSet` keeps the instance and uses it (invariance of `A` needs `g⁻¹L` compact). |
| pass b, C04: the route of "one base point suffices" named a split that does not close | repaired | README lines 428–431: split on the largest of the four products; "If `(x|z)_p` is, then `(x|y)_p ≥ (y|z)_p − δ` and `(z|w)_p ≥ (x|w)_p − δ`" | All four cases: each sum is at least the other pairing minus `2δ`. |
| passes a and b, N01: generated instance name | repaired | README lines 257–259 and 1188–1190: "Mathlib's unnamed instance `[Finite V] : IsEmpty G.end`" | `Mathlib/Combinatorics/SimpleGraph/Ends/Properties.lean` has `instance [Finite V] : IsEmpty G.end` under `variable {V : Type}`. |
| pass b, N02: two meanings of "uniform" | repaired | README lines 676–678: DK18's sense (compact quotient of triples) against BV25's (every point conical) | DK18 line 18916, BV25 line 2272. |

No repair introduced a new error: the three changed docstrings and the changed 2.2, 3.1, 4.3 and
5.1 passages were each recomputed as above.

## N01 — The needs line of 6.2 omits two sections its own API uses

In 6.2 the needs line (line 949) lists 3.1, 5.4 and 6.1, while the API statement that a hyperbolic
group is hyperbolic relative to the empty set (lines 955–960) uses 4.1 for the hypothesis and 1.4
for the identification of the graph distance with `d_S`. The layer's Dependencies paragraph (line
1001) does say so; adding "1.4, 4.1" to the needs line would make the two agree. Both are earlier
sections, so no order changes.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 (and Dependencies of Layer 1) | GraphSymmetryAndCayleyGraphs 3.1 | yes, on main | yes: connectivity of `mulCayley S` iff `closure S = ⊤` | realised at the pin by `TauCeti.connected_mulCayley_iff` |
| 3.1 (tree Check) | ContinuumRandomTrees 1.3 | yes, on main | yes: `FourPointCondition` in the same arrangement of the four points as the `δ = 0` four-point form of 3.1; real trees satisfy it | Check only |
| 7.1 (Check) | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, on main | yes: bandwidth at most `N` on `ℓ²(ℤ)` | compared |
| 6.2 (Check) | FreeGroupsAndLimitGroups 4.7 | yes, on main | yes: Bass–Serre tree of a graph of groups | compared |
| 5.1 (Check), Scope | FuchsianOrbifoldsPartII 0.1 | yes, on main | yes: limit set | compared |
| Scope | BallQuotientsAndComplexHyperbolicLattices 5.1, 5.2, 6.1 | yes, on main | yes | compared |
| Scope | ArithmeticFuchsianGroups 2.2 | yes, on main | yes | compared |
| Scope | TropicalAndBerkovichArithmetic 7.3 | yes, on main | yes | compared |
| Scope | GeometricTopology 7.2; TeichmullerGeometry 5.2 | yes, on main | yes | compared |
| Scope | CATZeroSpaces | yes, on main | yes | not consumed |
| Scope | InjectiveMetricSpacesAndTightSpans, Conventions and 4.5 | yes, at its open head | yes: `IsFourPointHyperbolic δ X`, a four-point predicate | comparison only; neither supplies the other |

Dependency check, output in full: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`. No UPWARD or
CYCLE line. `additions.json` is `{"additions": []}`; the README has no gap and no "must provide".

Ownership against open work: searched the open roadmap heads and main, by object, for
quasi-isometries, word metrics, Gromov hyperbolicity, hyperbolic groups, quasi-geodesics,
quasiconvex subgroups, ends of groups, geometric actions, Gromov and visual boundaries, convergence
actions, conical and bounded parabolic points, relative hyperbolicity, propagation and Roe
algebras, and the declaration names of the Lean file. The only hits are the compared sections
above (the uniform Roe algebra of `ℤ` in OperatorAlgebraDynamics, the four-point predicate of
InjectiveMetricSpacesAndTightSpans) and unrelated uses of the words (finite propagation speed in
the hyperbolic-equation roadmaps, quasiconvex functions). LengthSpacesAndPointedLimitsDictionary,
the closest open roadmap, was read for these objects and states none. No board package with a
README states them. This roadmap is the owner.

## Declarations of `Suggested.lean`

No `variable` line; every binder is in the declaration's own signature. Each elaborated type was
compared with its README statement; none differs.

| declaration | layer | instance context | README | agrees |
|---|---|---|---|---|
| `dist_mulCayley_eq_wordLength` | 1.4 | `Group G`; `P : Group.Generators G ι`, any `ι` | line 205 | yes |
| `wordLength_le_iSup_mul_wordLength` | 1.4 | `Group G`, `Finite ι` | line 217 | yes |
| `IsCocompactAction`, `IsCoboundedAction` | 2.1 | `SMul G X`; topological, pseudometric | lines 301–303 | yes |
| `IsMetricallyProperAction`, `IsGeometricAction` | 2.2 | `SMul G X`, `PseudoMetricSpace X` | lines 336–339 | yes |
| `isGeometricAction_iff` | 2.2 | `Group G`, `PseudoMetricSpace X`, `ProperSpace X`, `Nonempty X`, `MulAction G X`, `IsIsometricSMul G X` | line 361 | yes |
| `IsGromovHyperbolicWith`, `IsRipsHyperbolicWith` | 3.1 | `PseudoMetricSpace X`, `δ : ℝ` | lines 406–417 | yes |
| `isGromovHyperbolicWith_two_mul_of_basepoint` | 3.1 | `PseudoMetricSpace X` | line 425 | yes |
| `isGromovHyperbolicWith_three_mul` | 3.3 | `IsGeodesicSpace X`, `0 ≤ δ` | line 524 | yes |
| `isRipsHyperbolicWith_four_mul` | 3.3 | `PseudoMetricSpace X` | line 527 | yes |
| `IsQuasiconvex`, `IsQuasiconvex.exists_prod_eq` | 4.2 | `Group G`, any family `P` | lines 615–640 | yes |
| `distinctTriples`, `IsConvergenceAction`, `IsCollapsing`, `HasConvergenceProperty`, `limitSet` | 5.1 | `Group G`, `MulAction G Y`, `TopologicalSpace Y` | lines 703–716 | yes |
| `HasConvergenceProperty.isConvergenceAction` | 5.1 | compact Hausdorff `Y`, any action | line 721 | yes |
| `HasConvergenceProperty.isClosed_limitSet` | 5.1 | compact Hausdorff `Y`, `ContinuousConstSMul G Y` | line 730 | yes |
| `IsLoxodromic` | 5.2 | `Group G`, `MulAction G Y` | line 779 | yes |
| `IsParabolicPoint`, `IsParabolicPoint.not_isLoxodromic` | 5.3 | `Group G`, `MulAction G Y`, `TopologicalSpace Y` | lines 818, 830 | yes |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| two forms of a quasi-isometry (1.2) | `ℤ ⊂ ℝ`; both directions | `d(x, x′) ≤ 2C + L·d(fx, fx′) + C`; coarse inverse `(L, L(2D + C))`, closeness `L(D + C)` and `D`; `(1, 1)` for `ℤ ⊂ ℝ`, constant coarse inverse if `C < 1` | true | none |
| quasi-geodesics (1.3) | `γ(t/d)`; floor extension; `t + sin t` | `|s − t|/d · d`; lower bound `L⁻¹|s − t| − C − L⁻¹`; `2h − 2 sin h` | true | none |
| `dist_mulCayley_eq_wordLength` | trivial `G`, empty `ι`; free group `a`, `ab` | `0 = 0`; `1 = |a⁻¹ab|`, `|ab·a⁻¹| = 3`; pinned `mulCayley s = fromRel (∃ g ∈ s, · * g = ·)` | true | none |
| `wordLength_le_iSup_mul_wordLength` | empty `ι`; `ℤ` with `{2, 3}` against `{1}`; all of `ℤ` as `P` | `0 ≤ 0`; `|1| = 2`, `|7| = 3`, `|n|/3 ≤ |n|_{2,3} ≤ 2|n|`; no bound without `Finite ι` | true | none |
| ends (1.5) | free group; realisation argument | sphere of radius `n + 1` has `4·3ⁿ` points; complement of closed edges at `F`: components of the graph without `F ∪ N(F)`, plus finitely many open edges inside `N(F)` | true | none |
| cocompact actions (2.1) | dense subgroup of `ℓ²(ℕ)`; proper space | `U + D = ℓ²`, `D + K` meagre; closure of a bounded set is compact | true | none |
| `isGeometricAction_iff` and the three equivalent conditions (2.2) | empty `X`; infinite `G` on a point; `G` with zero pseudometric | right side true, left false without `Nonempty`; both false; all three conditions false | true | none |
| four-point form, base-point theorem (3.1) | products at base `p` | `(x|y) + (z|w) ≥ min(…) − δ′` with `δ′ = 2δ` is the four-point form with `+ 4δ`, that is `2δ`-hyperbolic | true | none |
| ideal triangle (3.1) | `1 + 2i` | `sinh d = 2/2 = 1` and `(5 − 1)/4 = 1`; `cosh d = t/4 + 2/t ≥ √2` | true | none |
| extended product and topology (3.2) | inf–liminf form; `ℝ` | Gromov's inequality passes to `X̄` with the same `δ`; diagonal and double liminf have the same infimum (pass to a subsequence); `U(ξ, R)` contains `U(η, R + δ)` when `(ξ|η) > R + δ`; `(+∞|x)₀ = max(x, 0)` | true | none |
| `isGromovHyperbolicWith_three_mul` | nearest point of `[x, z]` to `p`; one point, `δ = −1` | `(x|y)_p ≤ d(p, n) ≤ (x|z)_p + 3δ`; `cthickening (−1)` is the closure, `0 + 3 ≤ 0` false | true with `0 ≤ δ` | none |
| `isRipsHyperbolicWith_four_mul` | both cases of the minimum; `d(q, y) > d(x, y)` | `d(q, z) ≤ 4δ`; `d(q, z) ≤ 4δ + D − a − b ≤ 4δ`; `d(x, q) < 2δ` | true | none |
| hyperbolic groups (4.1) | `ℤ²` in `ℓ¹`; half-unit perturbation | `4n ≤ 2n + 2δ` fails; each side changes by at most `2` | true | none |
| `IsQuasiconvex.exists_prod_eq` (4.2) | `h = 1`; `K < 0`; `2ℤ ≤ ℤ`; finite index | empty list; no `K`-quasiconvex subgroup; `T = {0, ±2}`, `|2m|_T = |m|`; `d_P(hr, h) = |r|` | true | none |
| `HasConvergenceProperty.isConvergenceAction` (5.1) | finite covers of two compact sets of triples; `|Y| ≤ 2` | pigeonhole gives infinitely many `γ` of a collapsing set with `γC ∩ D ≠ ∅`, `a ∉ C`, `b ∉ D`; no continuity used; no triples | true | none |
| `HasConvergenceProperty.isClosed_limitSet` (5.1) | both inclusions for `|Y| ≥ 3`; two points; finite `G`; disc twist | `K = {p}`, `L = Y ∖ U`; `gΨ` collapses for `(a, gb)`; `Λ = ∅`; `A = Λ = ∅`; limit set the irrational radii, not closed | true | none |
| conical points (5.2, 5.4) | dilations and translations of `OnePoint ℝ`; free group on its boundary | `a = 0`, `b = ∞`; no sequence; limits start with `w_(n+1)` and `w_n⁻¹`, distinct in a reduced word, and `b` does not depend on `η` | true | none |
| `IsParabolicPoint.not_isLoxodromic` (5.3) | loxodromic `g ∈ G_p`; the malnormal Check | powers of `g` fix `q ≠ p`; `Y ∖ {tp}` compact and invariant | true | none |
| relative hyperbolicity (6.2) | coned-off `ℤ²` over `ℤ × 0`; `{G}` in the dynamical form; `ℤ` on `OnePoint ℤ` | circuit of `6` distinct vertices for each `n ≠ 0`, distance within `2` of the height difference; second point neither conical nor parabolic; same conclusion | true | none |
| propagation (7.1) | singletons; closed neighbourhood form; shift | closed ball; support in the union of closed balls, inside `cthickening R A`; `prop Sᵏ = |k|` | true | none |

## Headline theorems and padding

Headlines of the README Summary: Cayley distance equals word length; change of finite generators;
one base point suffices; slim gives `3δ`; Gromov gives `4δ`-slim; geometric actions on proper
spaces; convergence property gives a convergence action; closed limit sets; no loxodromic in a
parabolic stabiliser; finite generation of quasiconvex subgroups. All ten are stated; none is
absent or forced through a stand-in. One-tactic probe: none of the ten follows from one tactic or
one library lemma, and none restates a definition. Each of the fourteen definitions has a real
body and is used by a stated theorem.

## Verified sound

- Declarations read: 24 of 24. Targets read: all 20 sections of Layers 1–7, with Conventions,
  consumers, scope and contracts.
- Library names opened at the pins: 43, each in the file the README names, among them
  `SimpleGraph.mulCayley`, `SimpleGraph.mulCayley_adj'`, `Group.Generators.wordLength`,
  `Group.Generators.IsGeodesic`, `Group.Generators.normedGroup` (a `def`),
  `ProperlyDiscontinuousSMul`, `properlyDiscontinuousSMul_iff_properSMul`,
  `SubMulAction.ofStabilizer` (carrier `{a}ᶜ`), `SubMulAction.ofStabilizer.conjMap`,
  `Metric.cthickening`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`,
  `TauCeti.Group.conedOffCayleyGraph`, `Subgroup.limitSet_zpowers_upperRightHom`,
  `Subgroup.limitSet_zpowers_dilation`, `TauCeti.PoincareDisc.isometry_radialGeodesic`.
- Locators verified against the text this round: 34 (Bow12: Definitions 1 and 2, (F1),
  Proposition 2.1 and the definition after it, Lemma 2.2, §6 definitions, Proposition 6.1, the
  remark on perfect spaces, Theorem 7.10; Bow99: §1 definitions, Proposition 1.1, Lemma 1.2, §2
  definitions, Lemma 2.1, Lemma 2.2 and the remark after it, the limit set; BV25: Definition 6.7,
  Remark 6.8; SpW13: Definitions 1.2, 1.3, 2.1 and the coefficient convention; Sta24: §1, §2.3;
  DK18: Example 5.42, Definition 5.68, Exercise 11.23, Definition 11.47, Definition 11.120,
  Example 11.121, Remark 11.128, Definition 11.131).
- Checks tested: all read; those with numerical or structural content recomputed (table above);
  none false, none vacuous.
- Sibling citations checked: 15 sections in 12 roadmaps (table above).
- Policy: no `set_option`, `lemma`, `#eval`, pull-request number, machine path or gap in either
  file; the pull request changes only the package folder and its reports.

## Not verifiable

- Elaboration: no Lean was run in this pass; the types were read from the file itself.
- DK18, Bow99 and Bow12 were read in the authors' files; their numbering was not compared with
  the printed editions.
- The labels of the consumers' table (Lin25, LR24, Tso26, MT26, GT24, LIP24, OP25, Choi25, GLW26,
  OS24) were not reopened this round.

## Source issues

- none

(The eight items of the first round's register stand; nothing new was found.)

Source independence: 11 passages compared with 6 sources (DK18, Bow99, Bow12, BV25, SpW13, Sta24), none shared beyond what the mathematics forces; largest share DK18, 69 of 143 citations; contents compared with DK18: independent (Layer 2 draws on its Ch. 5, Layer 1 on Chs. 2 and 7–9, Layers 3 and 4 on Ch. 11 with Chs. 3 and 4, Layers 5–7 on other sources; the order is forced by the needs lines 4.1 → 1.4, 3.1; 5.3 → 2.1; 6.2 → 3.1, 5.4).

Research link: The notions are those in which Blayac–Viaggi 2025 (Definition 6.7), Bowditch 2012 (Definitions 1 and 2), Špakula–Willett 2013, Stadler 2024, Linton 2025 and Lafont–Ruffoni 2024 state their theorems; this rests on the README's consumers' table and on the statements I opened in the first four.

## For the human reviewers

- **Scope.** The roadmap is a dictionary: its ten headline statements are textbook lemmas and exercises (DK18, Exercises 7.83 and 11.23, Lemmas 11.27 and 11.28; Bow99, Lemma 1.2), not research theorems. Its sources are published.
- **Licence.** `IsGromovHyperbolicWith` has the name of `Metric.IsGromovHyperbolicWith` in google-deepmind/formal-papers, as the open roadmap InjectiveMetricSpacesAndTightSpans reports; that repository was not opened, so binders and statement were not compared.
- **Licence.** DK18, Bow99 and Bow12 were read on their authors' pages; numbering was not compared with the AMS, de Gruyter and IJAC editions (`sources.toml`, version notes).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dbc961b736cfb277bb03ca490f4244317c3c6f0a", "job": "RT-CoarseGeometryOfGroupsDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
