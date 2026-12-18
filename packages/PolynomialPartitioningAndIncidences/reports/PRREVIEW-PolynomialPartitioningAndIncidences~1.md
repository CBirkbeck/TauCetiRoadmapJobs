# Review of PolynomialPartitioningAndIncidences (pull request #7221 at 6876234)
**Verdict:** needs changes

**Summary.** Needs changes. There are three findings, and none of them makes a stated theorem false. First, the pinned Tau Ceti already proves that the zero set in §1.1 is Lebesgue-null, so the roadmap should cite that theorem instead of restating it. Second, another open roadmap, IncidenceGeometryAndTheCrossingLemma, also plans the planar incidence count and the Szemerédi–Trotter bound, and the scope section does not name it. Third, a Check in §2.4 gives a false reason for the bound `max 1 (2D)`. The other statements check out against Guth–Katz, Kaplan–Matoušek–Sharir and Guth's notes, with their hypotheses, routes and Lean forms: the polynomial ham sandwich theorem, the partitioning theorem, the incidence theorem and its consequences. There are four small corrections and two format notes, and nothing is left for a human to decide.

## R01 (P2) — The pinned Tau Ceti already proves the null zero set of §1.1, so `volume_zeroSet` restates a library theorem as a target

An implementer would follow the route of §1.1 (lines 73–79) to prove a theorem the library already has, and `Suggested.lean` (lines 35–38) carries that theorem with `sorry`. The theorem is `MvPolynomial.volume_setOfPred_eval_eq_zero` in `TauCeti/MeasureTheory/Measure/MvPolynomialZeroLocus.lean`. It states that `volume {x : ι → R | eval x P = 0} = 0` for every `P ≠ 0`, where `ι` is finite and `R` is a measurable domain whose `volume` is σ-finite and has no atoms. With `R = ℝ` and `ι = Fin n` this is `volume_zeroSet` verbatim. I checked this on a scratch copy of `Suggested.lean`: I added the import of that module and replaced the `sorry` by `exact MvPolynomial.volume_setOfPred_eval_eq_zero f hf`, and the file elaborated with that declaration proved.

Repair:
- Remove `volume_zeroSet` from the targets of §1.1 (line 69) together with its route, and from `Suggested.lean`.
- Name the Tau Ceti declaration under "Already in the libraries" and under `### From Tau Ceti`.
- Point the remark in §1.3 (line 129) at it.

## R02 (P2) — The planar incidence count and the Szemerédi–Trotter bound have a second owner, IncidenceGeometryAndTheCrossingLemma, which this roadmap does not name

If both roadmaps merge, Tau Ceti gets two definitions of the number of incidences between points and lines of the plane and two targets for the Szemerédi–Trotter bound, and nothing records which roadmap owns them. This matters here because DistinctDistances consumes the lines case from this roadmap.

The other roadmap is the open pull request #3375. Line 407 of its README (Scope and ownership) says it owns "lines and incidences in `ℝ²`, the Szemerédi–Trotter theorem over `ℝ`". Its `Suggested.lean` declares:
- `incidences` on `Finset (Set (ℝ × ℝ))` (line 88);
- `szemeredi_trotter` (line 93), which is the case `k = 2`, `s = 1`, all members lines, of §3.2 here, but with explicit constants.

Its rich-lines step in 2.3 is also the dual of §3.3 for lines. Its sharpness grid in 2.2 is the grid in the Check of §3.2. This README never names that roadmap; its "Not treated here" mentions only the crossing lemma.

Repair, in Scope and ownership:
- Name IncidenceGeometryAndTheCrossingLemma.
- Say in one clause that §3.2 for lines (`k = 2`, `s = 1`) is the Szemerédi–Trotter theorem that roadmap's 2.1 states with explicit constants by the crossing lemma, and that it is kept here as a case of the general theorem proved by partitioning.
- Settle one owner for the count. §3.1's count is the general one (its restriction to lines is the other roadmap's count), so whichever of the two pull requests merges second should cite the other's count instead of defining its own.

## R03 (P2) — The circle Check of §2.4 says the circle around `(3, 0)` is why the bound is `max 1 (2D)` and not `2D`, but that circle already satisfies `2D`

The Check (lines 342–344) ends: "misses `zeroSet f` and lies in one class, which is why the bound is `max 1 (2D)` and not `2D`". A reader is told that an example forces the maximum when it does not, and is not told where the maximum is actually needed.

In this Check `f = x₁`, so `D = 1` and `2D = 2`. The circle meets one class, and `1 ≤ 2`. The maximum matters only when `D = 0`: for the empty family (`J = 0`), or a family of nonzero constants, a circle lies in the one nonempty class while `2D = 0`.

Repair: end the Check with "…lies in one class. For `D = 0`, for example the empty family, a circle meets one class while `2D = 0`, which is why the bound is `max 1 (2D)`."

## C01 — §3.2 says the proof in Kaplan–Matoušek–Sharir §4 appeals to Harnack's theorem, but that section cites only Bézout's theorem

At lines 412–413, §3.2 says that restricting to lines and circles "replaces their appeal to Harnack's theorem and to Bézout's theorem, Theorems 2.3 and 2.4 there". The proof of their Theorem 4.1 (pp. 9–10) cites Theorem 2.4 and Lemma 4.2. Theorem 2.3 appears only in §2.1 and §5.

Their count of the cells a curve meets does tacitly need a bound on the number of components of the curve (see Source issues). A correct wording would be: "replaces Bézout's theorem (Theorem 2.4 there), and the bound on the components of a curve that their count of cells tacitly needs, by §2.4".

## C02 — The three targets of §3.3 carry no source locator

`card_le_of_forall_rich`, `card_unitDistancePairs_le` and `incidences_circles_le` (lines 449–458) have their derivations written out, so nothing is unsupported. A reader still cannot find them in the literature.

For `incidences_circles_le`, a locator the README already uses would serve: it is Kaplan–Matoušek–Sharir Theorem 1.2 (Pach–Sharir) with `k = 3`, and also their Theorem 4.1 with `b = 2`, `k = 3`, `C = 1`. The unit-distance bound and the bound for rich points would each need a locator in a text the author can read.

## C03 — The degree-of-freedom facts that §3.3 and DistinctDistances use appear only as Checks of §3.1

The facts are: distinct lines have `HasDegreesOfFreedom Γ 2 1`, distinct unit circles `Γ 2 2`, and distinct circles `Γ 3 2` (lines 393–396). They are used as follows:
- the routes of `card_unitDistancePairs_le` and `incidences_circles_le` (lines 466–469) rest on the second and third;
- DistinctDistances §3.1 applies §3.2 to lines through the first.

I derived the lines case of §3.2 from `incidences_le_of_hasDegreesOfFreedom` in a scratch file. The derivation needed exactly the first fact as a separate lemma, and no target supplies it. Stating the three facts as a "Prove" bullet of §3.1 would make them targets an implementer knows to prove.

## C04 — Two sentences of Scope and ownership misdescribe what passes between this roadmap and its sibling roadmaps

- Line 521 says DistinctDistances "consumes §2.2 and §3.2". Its needs lines and supplier list (DistinctDistances README, lines 312 and 472 and its `### From PolynomialPartitioningAndIncidences`) cite §§2.2, 2.4, 3.1, 3.2 and 3.3.
- Lines 522–523 say "§2.4 treats only the plane and the crossing of sign classes". In fact, the first two statements of §2.4 are about lines of `ℝⁿ`, and DistinctDistances uses them in `ℝ³`. In `ℝ³`, `line_subset_zeroSet_or_card_le` is LinesOnSurfacesInThreeSpace §1.1's `card_line_inter_zeroLocus_le` over `ℝ`.

Listing the five sections, and saying that §2.4's line counts are in `ℝⁿ` and agree in `ℝ³` with that §1.1 over `ℝ`, would make both sentences accurate.

## N01 — Thirty names in code font are this roadmap's proposed names but are declared nowhere

Examples are `isOpen_posSet`, `bisects_zero`, `signClass_succ`, `line_card_signClass_le` and `incidences_union_left`. A reader who searches `Suggested.lean` for them finds nothing, and cannot tell a proposal from a declaration (DistinctDistances already cites `line_card_signClass_le` by name). Either say they are proposed names, or write those API bullets in prose.

## N02 — The Check "`k` copies of a condition are needed" in §3.1 (line 399) does not say what it tests

What the parabola example shows is this: the pairwise bound holds with `s = 2`, but the condition for two points fails for every `s < n`, so such a family needs `k = 3`. Saying that directly would make the Check readable.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result | change |
|---|---|---|---|---|
| 1.1 `volume_zeroSet` | `n = 0`, `f = c ≠ 0`; `f = x₁x₂`; `f = 0` | zero set `∅`, volume 0; axes, null; `univ`, volume `∞` (hence `f ≠ 0`) | true; Tau Ceti proves it | R01 |
| 1.2 `Bisects`, `BisectsFinset` | `δ₋₁+δ₀+δ₁`, `f = x`; `δ₁+δ₂` with `x` and `2x−3`; disc of radius `√2` | `2·1 ≤ 3`; `4 > 2` fails, `2 ≤ 2` holds; `π`, `π` against `2π` | Checks true | none |
| 1.3 equal-mass form | `n=1, D=1, m=2`: `[0,1]`, `[2,3]`; `n=0` or `D=0`; `n=2, D=2` | medians `1/2 ≠ 5/2`, so the count is sharp; `M = 0` forces `m = 0` and `f = 1`; `C(4,2) − 1 = 5` measures | true; Veronese route matches TopologicalCombinatorics §5.1 | none |
| 1.4 inequality form | `2δ₀+δ₁`, `D = 1` | `f = x` gives masses `(1, 0)`, `2 ≤ 3`; linear splits `(0,3),(0,1),(2,1),(2,0),(3,0)`, never equal | true; Fatou limit valid | none |
| 2.1 `signClass` | `f = (x₁, x₁)`; `J = 0` | classes `(+,−)` and `(−,+)` empty; empty `∀`, so the class is `univ` | true | none |
| 2.2 partitioning | `n=1`, `[0,1]`, `J=2`; recursion `n=2, J=2` | lengths `1/4` each, `3 ≤ 8`; `D = 3`, `C(5,2) = 10 > 4`; `n²/log 2 ≈ 1.44 n² ≤ 2n²` | true | none |
| 2.3 degree form | `n=2`, `n=3`; `n=1, D=16` | `2·8² = 128`, `2·18³ = 11664`; `J = 3`, `2·2³ = 16 ≤ 16`, `2³ = 8 > 8/2` | true | none |
| 2.4 line and circle counts | `f = x₁` against the unit circle; leading coefficient; `D = 0` | `g = 1 − t²`, coefficient `−1 = f(−1,0)`; circle around `(3,0)`: `1 ≤ 2D = 2`; `D = 0`: `1 > 0` | statements true; Check's reason false | R03 |
| 3.1 elementary bounds | `n` concurrent lines; `m` collinear points | `n ≤ 1+n²`, `n ≤ n+1`; `m ≤ m+1`, `m ≤ 1+m²`; `C(i,k) ≥ i/k` for `i ≥ k` | true | C03, N02 |
| 3.2 incidence theorem | grid `t = 2`; exponent algebra | `I = 16 ≤ 2^(2/3)·16`; `n√r = T`, `m^k/r^(k−1) = T`; `1 < r ≤ m` iff `n < m^k`, `m ≤ n²` | true; probe: lines case follows | C01, R02 |
| 3.3 rich, unit, circles | unit square; triangle; `{0,…,m−1}`; `k = 2, 3` | 8; 6; `2(m−1)`; exponents 3 and `5/2`; `(3C₀/r)^e ≥ 1` when `r ≤ 3C₀` | true | C02 |
| §3.1 `incidences` (ownership) | IncidenceGeometryAndTheCrossingLemma `incidences`, `szemeredi_trotter` | same count on lines; bound `4(mn)^(2/3)+4m+n` against `C(…)` for `k = 2, s = 1` | second owner | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | TopologicalCombinatorics §5.1 | yes, on main and at this head (`ham_sandwich`, its `Suggested.lean` line 161) | yes: `d ≥ 1`, `d` finite measures null on hyperplanes, equal open half-space masses | pushforwards under the Veronese map are null on hyperplanes because zero sets are null |
| Scope and ownership | PolynomialMethodInCombinatorics 3.3 | yes | yes: vanishing along a line | realised by Tau Ceti `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`; not a needs edge |

Downstream use: the partitioning theorem for finite sets in `ℝ³` (DistinctDistances 3.3), 6 clauses: `n ≥ 1` → Mathlib `ℕ`; finite `S ⊆ ℝⁿ` → Mathlib `Finset (Fin n → ℝ)`; nonzero `f_j` and degree sum → Mathlib `MvPolynomial.totalDegree`; class → `signClass` (§2.1, declared); count bound → §2.2 `exists_partitioning_polynomials_finset`; classes met by a line → §2.4 (README target).
Downstream use: the incidence theorem for lines (DistinctDistances 3.1), 5 clauses: points → `Finset Plane`; lines → `IsLineOrCircle` (declared); `HasDegreesOfFreedom Γ 2 1` → §3.1 Check only (C03); count → `incidences` (§3.1, declared); bound → §3.2 `incidences_le_of_hasDegreesOfFreedom`. A scratch derivation of the Szemerédi–Trotter form elaborated, given the degree-of-freedom fact for lines.
Downstream use: the polynomial ham sandwich theorem, 4 clauses: `m < C(n+D, n)` → Mathlib `Nat.choose`; finite measures → Mathlib `IsFiniteMeasure`; `Bisects` (declared); polynomial of degree ≤ `D` → Mathlib `totalDegree`; provided by §1.4.

Overlap check: read PolynomialMethodInCombinatorics, TopologicalCombinatorics and IncidenceGeometryAndTheCrossingLemma (and the sibling roadmaps DistinctDistances and LinesOnSurfacesInThreeSpace).
- The polynomial ham sandwich theorem is owned here; TopologicalCombinatorics' scope sentence agrees.
- The line lemma is owned by PolynomialMethodInCombinatorics 3.3 and realised in Tau Ceti.
- The incidence count and Szemerédi–Trotter bound are shared with IncidenceGeometryAndTheCrossingLemma, with no settled owner (R02).
- The count of a line against a zero set in `ℝ³` is shared with LinesOnSurfacesInThreeSpace §1.1 (C04).
- Ownership against open pull requests was checked by object search over all open heads with the roadmap search tool.

- Source locators checked against the text: 16, in 3 sources.
  - GuthKatz2015 (arXiv v3): Theorem 4.1 (line 754), Theorem 4.3 (776), Corollary 4.4 (784) and its proof.
  - KaplanMatousekSharir2012 (arXiv v1): Theorem 1.2 (76), Lemmas 2.1 and 2.2 (145, 150), Theorems 2.3–2.6 (162, 173, 202, 241), Theorem 4.1 (377), Lemma 4.2 (390), §4 (375–441).
  - Guth18S997, lecture 18: Theorems 1.1 and 5.1 (16, 158).
- Library declarations opened at the pins:
  - Tau Ceti: `TauCeti.finrank_restrictTotalDegree` (`TauCeti/RingTheory/MvPolynomial/Finrank.lean` 141); `MvPolynomial.aeval_C_add_C_mul_X_eq_zero_of_eval_eq_zero` and `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` (`LineRestriction.lean` 235, 245); `MvPolynomial.volume_setOfPred_eval_eq_zero` (`TauCeti/MeasureTheory/Measure/MvPolynomialZeroLocus.lean` 131).
  - Mathlib: `volume_preserving_piFinSuccAbove` (`Constructions/Pi.lean` 821), `measure_prod_null` (`Measure/Prod.lean` 406), `MvPolynomial.funext` (`Funext.lean` 85), `Polynomial.card_roots'` (`Roots.lean` 77), `lintegral_liminf_le` (`Lebesgue/Add.lean` 238), `isCompact_sphere` (`ProperSpace.lean` 47), `IsPreconnected.intermediate_value` (`IntermediateValue.lean` 126), `totalDegree_mul_of_isDomain` (`NoZeroDivisors.lean` 81), `Real.add_one_le_exp`, `MvPolynomial.finSuccEquiv`, `MvPolynomial.restrictTotalDegree`, `Finset.sum_comm'` (generated from `prod_comm'`).
- Cross-roadmap citations resolved:
  - TopologicalCombinatorics §5.1 and `ham_sandwich`;
  - PolynomialMethodInCombinatorics 3.3;
  - DistinctDistances' uses of §§2.2, 2.4, 3.1–3.3;
  - LinesOnSurfacesInThreeSpace §1.1;
  - IncidenceGeometryAndTheCrossingLemma 2.0, 2.1 and its scope (at its open head).
- Elaboration: `lake env lean` on `Suggested.lean` gives only the 13 `sorry` warnings.
  - `#check @card_le_of_forall_rich` and the elaborated types of all 24 declarations were compared with the README. Every binder is explicit in its own signature, so nothing was lost, and nothing changed.
  - One-tactic probe: only `volume_zeroSet` closes (R01).
- Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)` (no UPWARD, no CYCLE).
- Automatic checks:
  - The scanner's list of undeclared names is real and is a matter of form (N01).
  - The note on `import Mathlib` is not raised.
  - No changes outside the five folders of this pull request.
- Wording: 11 passages compared, against the source text at each locator. Shared runs are at most three words, all forced by the mathematics. The passages:
  - the line-count route of §2.4 against Kaplan–Matoušek–Sharir's proof of Lemma 2.2;
  - the compactness route of §1.4 against Guth–Katz's proof of Corollary 4.4 and Guth's notes, Corollary 4.1;
  - the routes of §§3.1 and 3.2 against Kaplan–Matoušek–Sharir's Lemma 4.2 and their §4;
  - the definitions of `BisectsFinset` and `HasDegreesOfFreedom`;
  - the statements of §2.3;
  - the Veronese route of §1.3;
  - three docstrings of `Suggested.lean`.

Source independence: 11 passages compared with 3 sources, none shared. The largest share is KaplanMatousekSharir2012, 10 of 16 locators. Contents compared with KaplanMatousekSharir2012 (§§2.1–2.3, 3–6 against Layers 1–3): independent. Its §2.1 comes before its ham sandwich theorem, but in the roadmap it is §2.4, after partitioning; its §3 and §§5–6 have no layer; and each layer is wider (measures, circles, unit distances). The order ham sandwich → partitioning → incidences is the one the needs lines 1.3 → 1.4 → 2.2 → 3.2 force.

Research link: §2.2 is the cell decomposition (Guth–Katz 2015, Theorem 4.1) behind the distinct-distances theorem. §3.2 is the Pach–Sharir incidence bound in Kaplan–Matoušek–Sharir's (2012) partitioning proof, §4. DistinctDistances consumes both. This rests on the README's overview and on GuthKatz2015 §4.

Scope: mainstream mathematics — the headline targets are in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Kaplan–Matoušek–Sharir, Discrete Comput. Geom. 48 (2012). Both venues were verified by search (the Annals article page; dblp and arXiv records). No cited author matches the pull request's author. Tau Ceti and the roadmap on main supply the lowest rungs.

## Not verifiable

- Stone–Tukey (1942), Pach–Sharir (1998) and Spencer–Szemerédi–Trotter (1984): the README names them only for attribution and gives no locator, so nothing was checked against them.
- The published Discrete Comput. Geom. numbering of Kaplan–Matoušek–Sharir was not compared; the README cites the arXiv numbering, which was read (v1).

## Source issues

- **Gap** in KaplanMatousekSharir2012 at §4, proof of Theorem 4.1, p. 10 (also §2.3, p. 6): the source bounds the number of cells a curve meets by Bézout's theorem alone; it should also use a bound on the connected components of each curve, such as Harnack's Theorem 2.3; affects the proof.
- **Misprint** in KaplanMatousekSharir2012 at the proof of Theorem 2.5, p. 5: the source indexes the hyperplane coordinates by `1 ≤ i + j ≤ d`; it should be `D`, the degree bound of the statement; affects nothing.
- **Misprint** in Guth18S997 at lecture 18, Corollary 2.3, p. 2: the source gives the corollary's title and proof but no statement; it should state that fewer than `C(d + n, n)` finite-volume open sets are bisected by one nonzero polynomial of degree at most `d`; affects nothing.

## For the human reviewers

- none
