<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34471#issuecomment-7713158438 -->
Review (claude) of 48da03d

Verdict: needs_changes

**Source independence:** 16 passages compared with 5 sources (DK18, Bow12, Bow99, BV25, SpW13), none shared beyond what a definition forces; largest share DK18, 54 of 92 citations; contents compared with DK18: independent (Layer 1 draws on its chapters 8, 7, 9, Layer 2 on 5, Layers 3 and 4 on 11, 3, 4, and Layers 5 to 7 are not from it).

**Research link:** The sections are the vocabulary in which Bowditch (2012) and Blayac–Viaggi (2025) state relative hyperbolicity, Špakula–Willett (2013) state Roe-algebra rigidity, and Llosa Isenrich–Py (2024), Tsouvalas (2026) and the other papers of the README's downstream table state their theorems; rests on the README's table and on the five texts read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The limit set of 5.1 is not closed for an arbitrary action by homeomorphisms; the statement needs the convergence hypothesis

   In 5.1 the limit set is defined for any action by homeomorphisms on a topological space (the points that are accumulation points of some orbit), and the API under "proved here" (line 636) then says "The limit set is closed and `G`-invariant" with no hypothesis. An implementer would try to prove closedness in that generality and fail.

   Counterexample: let `ℤ` act on the closed unit disc by powers of `f(r·e^{iθ}) = r·e^{i(θ + 2πr)}`, a homeomorphism of a compact metrisable space. On a circle of irrational radius every orbit is dense in the circle, so every point of the circle is an accumulation point of an orbit. On a circle of rational radius every orbit is finite and has no accumulation point, and orbits never leave their circle. The limit set is therefore the set of points of irrational modulus, which is dense in the disc and not closed. The source makes the statement only for a convergence group on a compactum with at least three points (Bow99, §2, the paragraph defining `Λ`; Bow99 line 494–497).

   Smallest change: keep `G`-invariance and emptiness for finite `G` as they stand, and state closedness for a convergence action on a compact Hausdorff space with at least three points, as Bow99 does. The rotation above is not a convergence action (an irrational circle gives the Check already in 5.1), so the repaired statement excludes it; it would make a good negative-control Check. The proof of closedness in that setting goes through attracting points of collapsing subsets, that is through Bow99, Proposition 1.1, which 5.1 cites and does not prove, so the repaired statement belongs with the cited statements unless a direct route is given.

2. **F02** (P2) The four-point form of `δ`-hyperbolicity has two owners: 3.1 here and InjectiveMetricSpacesAndTightSpans

   The scope section (lines 949–951) says "The four-point condition with an arbitrary constant belongs here (3.1). A roadmap on injective metric spaces and tight spans that writes it with constant `δ′` should cite 3.1". That roadmap is not hypothetical: it is an open roadmap (pull request 3911), and at its head `TauCetiRoadmap/InjectiveMetricSpacesAndTightSpans/README.md` defines the predicate itself, as `IsFourPointHyperbolic δ X` with the inequality `dist w x + dist y z ≤ max (dist w y + dist x z) (dist x y + dist w z) + δ` (Conventions, the bullet "Hyperbolicity", about line 77), and proves a theorem about it in its §4.5 (about line 469). It cites nothing for the predicate. So two texts each state the same object, and this one hands the citation to the other. A sentence in one roadmap cannot make another roadmap cite it.

   I checked the constants: its `δ` is this roadmap's `2δ` (expanding `(x|z)_w ≥ min((x|y)_w, (y|z)_w) − δ` and adding `d(w,x) + d(w,y) + d(w,z)` gives `d(x,z) + d(w,y) ≤ max(d(x,y) + d(w,z), d(y,z) + d(w,x)) + 2δ`), which agrees with what that README says of the Gromov-product form.

   Smallest change: treat it as 3.1 already treats ContinuumRandomTrees 1.3 at `δ = 0`. Keep the Gromov-product definition and the base-point and slim-triangle results as this roadmap's own, state the four-point form as the comparison "`X` is `δ`-hyperbolic if and only if it satisfies the four-point condition of InjectiveMetricSpacesAndTightSpans (Conventions) with constant `2δ`", list that roadmap under the supplier contracts, and replace the two sentences of the scope section by the plain fact. If instead the author wants the predicate owned here, the scope section must say that the open roadmap states it too and that the order between the two is undecided; it cannot say "should cite".

**Summary.** The design is careful and almost everything in it survives recomputation: the constants, the witnesses, the library names at the pins and nearly all sampled locators are right. Two points need a change: the limit set of 5.1 is said to be closed for every action by homeomorphisms, which is false without the convergence hypothesis, and the four-point form of hyperbolicity has a second owner in the open roadmap InjectiveMetricSpacesAndTightSpans, which this text tells to cite 3.1 instead of settling the ownership. There are seven small corrections and two format notes, none blocking.

## C01 — DK18, Exercise 5.41 does not state the three-way equivalence of 2.2

In 2.2 (lines 319–323) the equivalence of metric properness, proper discontinuity and the neighbourhood condition on a proper space is given with the locator "DK18, Exercise 5.41". Exercise 5.41 characterises metric properness by sublevel sets and by `dist(g_n x, x) → ∞` (DK18 line 6855–6863). The equivalence of proper and metrically proper on a proper space is the unnumbered remark just before it (DK18 line 6853), and the neighbourhood condition is not there at all. The statement is true and proved in the README; cite "the remark before Exercise 5.41" for the first two and mark the third as proved here.

## C02 — DK18, Remark 11.128 with Theorem 11.50 supports less than 4.2 cites them for

Under "Cited, not proved here" in 4.2 (lines 567–569), the locator covers "quasi-isometrically embedded, hence hyperbolic" (DK18 line 18816–18820). It does not state that quasiconvexity is independent of the generating family, nor that a quasiconvex subgroup is finitely generated. Both are true and standard; give them a locator that states them, or say they are standard and not found at this locator.

## C03 — The inequality attributed to DK18, Exercise 11.26 is not the one printed there

In 3.1 (line 383) the README states `(x|u)_p ≥ min((x|y)_p, (y|z)_p, (z|u)_p) − 2δ`. The exercise prints the middle term as `(x, z)_p` (DK18 line 17163–17165), which makes its statement a one-step consequence of the definition. The README's version is the intended one and is true (apply the inequality twice). Say "after DK18, Exercise 11.26" or note the misprint, so a reader who opens the book is not puzzled.

## C04 — Two dictionaries that exist nowhere are given ownership and spoken of in the present tense

The scope section says Anosov representations "belong to the higher Teichmüller dictionary" and cube complexes "belong to the polyhedral dictionary" (lines 993–997), and Downstream consumers says "A dictionary of higher Teichmüller theory cites" seven sections (line 894). Neither roadmap is on main, in an open pull request, in the merge order or among the board's packages. Say that these subjects are outside this roadmap and that such dictionaries are planned, and put the consumer's citations in the conditional.

## C05 — "One-ended" in 1.5 is a predicate of `(G, S)` until the cited invariance is used

1.5 defines `e_S(G)` for a chosen `S` and then says "`G` is one-ended if `e_S(G) = 1`" (line 233), while independence of `S` is cited and not proved (lines 245–246). The two readings (for some `S`, for every `S`) agree by the cited theorem, so nothing is false; but the README should choose one, as 4.1 does for hyperbolic groups ("for some finite set `S`").

## C06 — "No peripheral subgroups" in 5.4 rests on a cited theorem although it stands under "proved here"

The API of 5.4 (lines 732–733) says an action in which every point is conical is geometrically finite with no peripheral subgroups. The first half is immediate. The second needs that a conical point is not bounded parabolic, which is Tukia's theorem, cited in 5.3 from Bow12, Proposition 6.1 and not proved in this roadmap. Move the clause to the cited statements, or add 5.3's cited statement to its route.

## C07 — Two attributions are slightly off: local finiteness and the boundary of 4.3

GraphSymmetryAndCayleyGraphs 3.1 states adjacency, regularity and connectivity; local finiteness of Cayley graphs is not stated there (the Tau Ceti instance `TauCeti.fintypeNeighborSetMulCayley` exists, in `TauCeti/Combinatorics/SimpleGraph/Cayley/Basic.lean`). Lines 265–266 and 960 attribute both to 3.1; cite the declaration alone for local finiteness. Likewise 4.3 cites DK18, §11.15 for `∂_S G`, but that section defines the boundary by geodesic rays in the Cayley graph, while 4.3 uses the sequential boundary of the vertex set; a clause saying the two agree by the cited DK18, Theorem 11.104 would close the gap.

## N01 — A Check worth adding to 2.2: every group acts geometrically on the empty space

With `B = ∅` the empty space is cobounded (2.1 says so) and metric properness is vacuous, so an infinite group acts geometrically on it. Say so, or require the space to be nonempty where "geometric" is defined.

## N02 — "Up to rotation and reversal" in 6.1 is the README's gloss, not Bowditch's

Bow12, §2 identifies cycles under cyclic permutation only (Bow12 line 326–328). The finiteness claim is unaffected.

## Questions for the author

- 4.1 and 4.3 carry the generating set (`∂_S G`), with independence of `S` cited from DK18 and not a target. Does the planned consumer need a boundary of `G` itself? If so, the equivariant homeomorphism between `∂_S G` and `∂_{S′} G` would have to be a target somewhere; I could not tell from the text which roadmap would own it.
- Is the `2δ` of DK18, Lemma 11.28 known to be false, or only unproved there? The README's `4δ` is what I could verify.

## Verified sound

Dependency check, run on the design README against the merge order:

    candidate: CoarseGeometryOfGroupsDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary
    depcheck: 24 roadmaps, 100 edges, 0 problem(s)

No UPWARD or CYCLE line. No supplier gap, no `set_option`, no machine path, no pull-request number in the README, plan or manifest. The design has no Lean file; this lane does not elaborate, and nothing was elaborated.

Adversarial pass (sampled targets, headlines, and the targets the findings touch):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, four-point form | expand at base `w` | `d(x,z)+d(w,y) ≤ max(d(x,y)+d(w,z), d(y,z)+d(w,x)) + 2δ`; README's form is this with `y, z` swapped | agrees | none |
| Conventions, word metric witness | free group, `1, a` times `b` | `d(1,a)=1`, `d(b,ab)=|b⁻¹ab|=3` | agrees | none |
| 1.2 two forms | general; `ℤ ⊂ ℝ` | `d(x,x′) ≤ 2C + L·d(fx,fx′) + C`, so lower bound `d/L − 3C`; converse `L(d + 2D + C)`, `d(f̄fx,x) ≤ L(D+C)`; for `ℤ ⊂ ℝ`: `L=1, C=0, D=½` gives `(1,1)` | agrees | none |
| 1.2 Check, `C < 1` | `(L,C)`-coarse Lipschitz `ℝ → ℤ` | `|fx − fx′| ≤ L|x−x′| + C < 1` for close points, so constant | agrees | none |
| 1.3 piecewise constant extension | discrete `(L,C)` | upper `L(|s−t|+1)+C`; lower `(|s−t|−1)/L − C ≥ |s−t|/L − (C+L)` since `L ≥ 1` | agrees | none |
| 1.3 Check `t + sin t` | `π ± h` | `2h − 2 sin h ≈ h³/3`; `|s−t| − 2 ≤ |f s − f t| ≤ 2|s−t|` | agrees | none |
| 1.4 Check `{2,3}` on `ℤ` | `1,…,7` | `2,1,1,2,2,2,3` | agrees | none |
| 1.4 Check `BS(1,2)` | `t^k a t^(−k)` | equals `a^(2^k)`, length `≤ 2k+1` | agrees | none |
| 1.4 Cayley distance | Mathlib `mulCayley` at the pin | adjacency `u ≠ v ∧ ∃ g ∈ s, u*g = v ∨ u = v*g`: right multiplication, letters `1` give no edge | route sound | none |
| 1.5 ends | finite group; `ℤ`; free group | `IsEmpty G.end` for finite `V` at the pin; `2`; sphere of radius `n+1` has `4·3ⁿ` points | agrees | C05 |
| 2.1 non-locally-compact Check | countable dense `D ≤ ℓ²(ℕ)` | invariant open set contains `B + D = ℓ²`, so quotient indiscrete; `D + K` countable union of nowhere dense sets | agrees | none |
| 2.2 last implication | `g_n k_n → k′`, `k_n → k` | `d(g_m⁻¹g_n k, k) = d(g_n k, g_m k) → 0` | agrees | C01 |
| 2.2 empty space | `X = ∅` | metrically proper and cobounded hold vacuously | degenerate, not false | N01 |
| 3.1 one base point | products at `p` | target reads `(x|y)+(z|w) ≥ min(…) − 2δ`, the four-point form of constant `2δ` | agrees | none |
| 3.1 ideal triangle | `1+2i`, sides `Re z = ±1`, unit circle | `cosh d = t/4 + 2/t`, min `√2` at `t = 2√2`; `sinh d = 2/y` and `y/2`, equal at `y = 2`, value `arsinh 1` | agrees | none |
| 3.1 bounded space, square | `diam`; square of side `n` | products in `[0, diam]`; `2√2·n` against `2n + 2δ` | agrees | none |
| 3.2 extended product | `ℝ`, base `0` | `(n|x)_0 = (|x|+x)/2 = max(x,0)` for large `n`; inf–liminf form keeps Gromov's inequality with the same `δ` (liminf of a min ≥ min of liminfs) | agrees | none |
| 3.2 asymptotic rays | Hausdorff distance `≤ D` | `|t−s| ≤ D + d(ρ₁0,ρ₂0)`, so `d(ρ₁t,ρ₂t) ≤ 2D + d(ρ₁0,ρ₂0)` | agrees | none |
| 3.3 slim ⇒ `3δ` | nearest point `m` of `[x,z]` | `(x|y)_p ≤ d(p,[x,y]) ≤ d(p,m)+δ ≤ (x|z)_p + 3δ` | agrees | none |
| 3.3 `δ` ⇒ `4δ`-slim | both cases at `q`, `d(z,y)=d(q,y)` | case `(x|z)`: `d(q,z) ≤ 2δ`; case `(y|z)`: `d(q,z) ≤ 2δ + 2(x|y)_q ≤ 4δ` | README's `4δ` correct; the source's `2δ` covers one case | none |
| 3.3 Check equilateral | side `1` in `ℝ²` | `(x|y)_p = ½`, `d(p,[x,y]) = √3/2` | agrees | none |
| 4.1 Checks | free group; `ℤ²` | common prefix is an ultrametric product; `4n ≤ 2n + 2δ` fails | agrees | none |
| 4.2 Checks | `ℤ²` diagonal | `ℓ¹` distance of `(n,0)` to the diagonal is `n`; with `{x,y,xy}` coordinate sum `2n` in `n` letters forces all letters `xy` | agrees | none |
| 4.3 Check | free group | `(aⁿ|aⁿb)_1 = n`, `(aⁿ|bᵐ)_1 = 0` | agrees | C07 |
| 5.1 limit set closed | twist `r·e^{iθ} ↦ r·e^{i(θ+2πr)}` of the disc | limit set = points of irrational modulus, not closed | **false as stated** | R01 |
| 5.1 Checks | trivial action on 3 points; translations, dilations of `OnePoint ℝ` | one triple fixed by infinitely many; limit sets `{∞}`, `{0,∞}` | agrees | none |
| 5.2 conical | dilations; translations; trivial group on 2 points | `2ⁿ·0 → 0`, `2ⁿy → ∞`; translations send all to `∞` so `a = b`; `γ_n = 1` works on 2 points | agrees | none |
| 5.3 BV25 form ⇒ Bowditch form | loxodromic `g ∈ G_p` | `gⁿ{q} ∩ {q} ≠ ∅` for all `n`, `{q}` compact in `Y∖{p}` | agrees | none |
| 5.3 Checks | `ℤ` on `OnePoint ℝ`, `OnePoint ℝ²` | quotients circle (compact), `(ℝ/ℤ)×ℝ` (not) | agrees | none |
| 5.4 free group Check | `γ_n = (w₁⋯w_n)⁻¹` | `γ_nξ` starts with `w_(n+1)`, `γ_nη` with `w_n⁻¹ ≠ w_(n+1)` | agrees | C06 |
| 6.1 | infinite complete graph; locally finite | infinitely many triangles on an edge; finitely many walks of each length | agrees | none |
| 6.2 coned-off `ℤ²`, `H = ℤ×0` | Tau Ceti definition at the pin | `|b−d| ≤ dist ≤ |b−d| + 2`; the six-vertex circuit through `H, (0,0)` exists for each `n ≠ 0` | agrees | none |
| 6.2 `{G}` and `∅` | one-vertex graph; Cayley graph | vertex stabiliser `G`; `≤ |S|` edge orbits, edge stabilisers of order `≤ 2` | agrees | none |
| 7.1 set form, algebra | `A = {x}`; shift; rank-one projection | `cthickening R {x}` is the closed ball; `prop Sᵏ = |k|`; coefficients `v_i v_j/‖v‖² ≠ 0` | agrees | none |
| 3.1 four-point ownership | the open tight-spans roadmap | its constant `δ` = `2δ` here | same object, two owners | R02 |

Library declarations opened at the pins: every name of the supplier contracts and of the needs lines (about 70) resolves, in the file named where one is named (Mathlib: `Topology/MetricSpace/GromovProduct.lean`, `GroupTheory/Generators.lean`, `Geometry/Group/WordProd.lean`, `Geometry/Group/WordMetric.lean`, `Combinatorics/SimpleGraph/Cayley.lean`, `Ends/Defs.lean`, `Ends/Properties.lean`, `Topology/Algebra/ConstMulAction.lean`, `Topology/Algebra/ProperAction/CompactlyGenerated.lean`, `Topology/CWComplex/Classical/Basic.lean`, `Analysis/Normed/Lp/lpSpace.lean` and the others listed; Tau Ceti: `Topology/MetricSpace/Length.lean`, `Combinatorics/SimpleGraph/Cayley/Basic.lean`, `GroupTheory/ConedOffCayleyGraph.lean`, the three Poincaré files, `Analysis/Complex/Fuchsian/LimitSet.lean`). Mathlib's word-metric file does record the relation to the Cayley-graph distance as open, as 1.4 says. `Group.Generators.normedGroup` is a definition. `TauCeti.PoincareDisc` has `dist z 0 = artanh ‖z‖`, as the Conventions say. Neither pinned library has quasi-isometries, Gromov hyperbolicity, convergence actions or propagation (searched by object).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4, 1.5, 6.1 | GraphSymmetryAndCayleyGraphs 3.1 | yes, on main | connectivity yes; local finiteness no | C07 |
| 3.1 Check | ContinuumRandomTrees 1.3 | yes, on main | yes: same four-point inequality, base point first, real trees satisfy it | |
| 7.1 Check | OperatorAlgebraDynamics D2.BoundedSequenceTranslation | yes, on main | yes: bandwidth `⟨δ_i, Tδ_j⟩ = 0` for `|i−j| > N` | |
| 6.2 Check | FreeGroupsAndLimitGroups 4.7 | yes, on main | yes: Bass–Serre tree of a graph of groups | comparison only |
| 5.1 Check, scope | FuchsianOrbifoldsPartII 0.1 | yes, on main | yes: limit set by orbits in the upper half-plane | comparison only |
| scope | BallQuotientsAndComplexHyperbolicLattices 5.1, 5.2, 6.1 | yes, on main | headings match (cocompact lattices, proper discontinuity, cusps) | comparison only |
| scope | GeometricTopology 7.2; TeichmullerGeometry 5.2 | yes, on main | yes: quasi-isometries used inline | comparison only |
| scope | CATZeroSpaces | yes, on main | yes; it leaves the boundary at infinity untreated | |

Sources, sampled targets: 1.2 (DK18, Definitions 8.5, 8.9, 8.10, Exercise 8.11, Examples 8.2(1), 8.6(1)), 1.3 (paragraph after Lemma 8.8), 1.4 (Exercise 7.83, Convention 7.84), 1.5 (Definitions 9.3, 9.6, 9.8, Lemma 9.5, Corollary 9.20), 3.1 (Definitions 11.1, 11.2, 11.24, Exercises 11.23, 11.25, Proposition 4.67), 3.2 (Definitions 3.78, 11.97, Exercises 11.99, 11.102, Lemmas 11.100, 11.101, 11.103, Theorem 11.104), 3.3 (Lemmas 11.22, 11.27, 11.28, Corollary 11.29), 4.1 (Definition 11.120, Example 11.121, Corollary 11.43; LIP24 §1; Tso26 §2.1), 4.3 (§11.15, Definition 11.131, Corollary 11.133), 5.2 (Bow99 §2, Lemma 2.1; Bow12 §6; BV25 Definition 6.7), 5.3 (Bow12 §6, Proposition 6.1; Bow99 Lemma 2.2 and the remark after it), 5.4 (Bow12 §6; BV25 Definition 6.7, Remark 6.8), 6.1 (Bow12 §2, (F1), Proposition 2.1, Lemma 2.2), 6.2 (Bow12 Definitions 1, 2; DK18 Definition 11.221), 7.1 (SpW13 Definitions 1.2, 1.3, 2.1 and the coefficient `e_xx T e_yy`). All found at their locators and supporting the statements, except as in C01–C03 and C07. The README's remarks on DK18 (the floor map, the constant of Lemma 11.28) are correct; see Source issues. The author flagged no locator as unverified.

Completeness: all 20 targets have hypotheses, a locator or "proved here", and a needs line; each layer has its dependencies; the layer order is forced by the needs lines (4 needs 1 and 3; 5.3 needs 2.1; 6 needs 3, 5) and is not a source's.

Overlap check: read InjectiveMetricSpacesAndTightSpans, BallQuotientsAndComplexHyperbolicLattices, CATZeroSpaces, ContinuumRandomTrees, and the board's LengthSpacesAndPointedLimitsDictionary; the four-point form of `δ`-hyperbolicity is shared with InjectiveMetricSpacesAndTightSpans, owner unsettled (R02); the four-point condition at constant `0` is ContinuumRandomTrees' and is cited; nothing else shared.

Downstream use: a hyperbolic group with a generating set and its boundary, as the planned higher Teichmüller dictionary would use it (plan, consumers), 6 clauses: finite generating set → Mathlib `Group.Generators.ofSet`; word metric → 1.4; Gromov hyperbolic → 3.1; boundary and its topology → 3.2; action by homeomorphisms → 3.2 and 4.3; independence of `S` → cited from DK18, not a target, so the consumer carries `S` (see Questions).

Downstream use: BV25, Definition 6.7 (README, downstream table), 8 clauses: compact metrisable `Y` → Mathlib; action by homeomorphisms → Conventions; convergence action → 5.1; conical → 5.2; parabolic → 5.3; bounded → 5.3 with 2.1; geometrically finite and finitely generated peripherals → 5.4; relatively hyperbolic → 6.2. The README adds the three-point hypothesis, which BV25 omits, and says why.

Downstream use: finite propagation operators on `ℓ²(X; H)` (SpW13, Definition 2.1), 4 clauses: `ℓ²(X; H)` → Mathlib `lp`; coefficient `T_yx` → Conventions; propagation → 7.1; bounded geometry → 7.1.

Source independence: 16 passages compared with 5 sources (DK18, Bow12, Bow99, BV25, SpW13), none shared beyond what a definition forces; largest share DK18, 54 of 92 citations; contents compared with DK18: independent (Layer 1 draws on its chapters 8, 7, 9, Layer 2 on 5, Layers 3 and 4 on 11, 3, 4, and Layers 5 to 7 are not from it).

Research link: The sections are the vocabulary in which Bowditch (2012) and Blayac–Viaggi (2025) state relative hyperbolicity, Špakula–Willett (2013) state Roe-algebra rigidity, and Llosa Isenrich–Py (2024), Tsouvalas (2026) and the other papers of the README's downstream table state their theorems; rests on the README's table and on the five texts read.

## Not verifiable

- The nine papers of the downstream table other than BV25, SpW13, LIP24 and Tso26 were not opened: they are cited only as future users, outside the sample.
- Bow12, Theorem 7.10 was confirmed only through the paper's own reference to it in §1.
- DK18 was read in the authors' file; its numbering was not compared with the printed edition, as the manifest says.
- No Lean was elaborated: the design has no Lean file and this lane does not elaborate.
- Ownership against open pull requests was checked through the search over their heads; the planned dictionaries named in C04 were looked for on main, in the merge order, in the open roadmaps and in the board's packages.

## Source issues

- **Misprint** in DK18 at Example 8.6(1), printed page 254: the source says the floor function is `(0, 1)`-coarse Lipschitz; it should be `(1, 1)`-coarse Lipschitz, since no map with unbounded image is `(0, C)`; affects nothing.
- **Misprint** in DK18 at Definition 8.9, equation (8.3), printed page 255: the source compares `f ∘ f̄` with the distance function of `Y`; it should be the identity map of `Y`; affects nothing.
- **Gap** in DK18 at Lemma 11.28, printed page 370: the proof of Part 1 treats one of the two cases of Gromov's inequality as if without loss of generality; the other case gives `4δ`, so the argument proves `4δ`-thin triangles, not `2δ`; affects a stated result.
- **Misprint** in DK18 at Lemma 11.27, printed page 370: the proof quotes Lemma 11.22 with `− 2δ` and concludes with `− 3δ` on the wrong side; it should be `dist(p, xy) ≤ (x, y)_p + 2δ` and `(y, z)_p ≤ (x, y)_p + 3δ`; affects nothing.
- **Misprint** in DK18 at Lemma 11.100, printed page 399: the source writes the extended inequality with `+ δ`; it should be `− δ`, as its use in Lemma 11.101 shows; affects nothing.
- **Misprint** in DK18 at Exercise 11.26, printed page 370: the source's minimum has `(x, z)_p` as middle term, which makes the claim immediate; it should presumably be `(y, z)_p`; affects nothing.
- **Misprint** in BV25 at Definition 6.7: the source names the conical point `p` and then states the condition for a point `x`; it should use one letter; affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary. Its own results are textbook exercises; the deeper equivalences (independence of generators, Tukia, Yaman, Bowditch's Theorem 7.10) are cited and not targets (README Summary and each "Cited, not proved here"). Whether that fits "no bypassed theory" is yours to decide.
- Licence: DK18 was read from the authors' file on an author's page; the README uses that file's numbering, not compared with the AMS edition (manifest, version note).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "48da03d21795bc3c226d8cc467578543cabaa43e", "job": "REV-DESIGN-CoarseGeometryOfGroupsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
