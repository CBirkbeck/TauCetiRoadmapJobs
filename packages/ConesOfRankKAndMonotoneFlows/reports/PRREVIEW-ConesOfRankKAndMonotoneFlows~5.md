# Review of ConesOfRankKAndMonotoneFlows (pull request #10648 at 39c9938)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `ea3a862`. The added completion record agrees with the named library results; its rank statements, examples, fingerprint classification and affected Lean signatures were checked, with no blocking finding. There is one small correction about retained admitted copies of library theorems and no format notes; no new decision is needed from a human beyond final approval.

## C01 — Three rank targets restate the library declarations now cited as their implementations

The new completion record in `TauCetiRoadmap/ConesOfRankKAndMonotoneFlows/README.md`, lines 275–284, identifies these results as implemented, while `TauCetiRoadmap/ConesOfRankKAndMonotoneFlows/Suggested.lean`, lines 97, 101 and 112, still presents monotonicity, submodule rank and injective-image invariance as admitted targets. Each closes with one `simpa only [subspaceRank, TauCeti.subspaceRank_def] using …` from the corresponding pinned theorem: `TauCeti.subspaceRank_mono (R := 𝕜) h`, `TauCeti.subspaceRank_coe W`, and `TauCeti.subspaceRank_image_of_injective hf s`. Those declarations are in `TauCeti/LinearAlgebra/Dimension/SubspaceRank.lean`, lines 94, 99 and 159.

Import that module, use its rank definition, and omit these three admitted copies from the acceptance test. Keep their mathematical statements and the new implementation references in the README.

## Verified sound

The previous report had no outstanding findings. Its C01 is repaired: `le_subspaceRank` is absent from the head. Its C02 is repaired: the opening now says “closed salient convex cone `K` not contained in `{0}`” (README lines 3–4). Its N01 remains unchanged: `[T2Space G]` is still a standing instance before Theorem D (Suggested.lean line 230); the earlier report explicitly allowed that convention, so it requires no repair here. The historical repairs it recorded remain present: “that contains `0`” in §1.3, “moreover conic” in the two summary clauses, and the paraphrase beginning “On p. 10 they note” in Scope.

The seeded sample intersects this change at §1.2; §1.4 was also read for the two cone examples named by the new record. No theorem, hypothesis, conclusion, source-paper locator, layer or section id changes. The unchanged dynamical headline theorems and the broader seeded sample are outside this change review.

| Statement or attribution | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §1.2 rank definition and supremum bound | `s = ∅`, `{0}`, a line in `ℝ²` | Supremum `0, 0, 1`; ambient bound `2` | Matches pinned definition and bounds | None |
| §1.2 lower bound and upper-bound characterization | A line `L ⊂ ℝ²`; `c = 0, 1` | `rank L = 1 ≤ 1`; upper-bound equivalence false at `0`, true at `1` | Both directions hold | None |
| §1.2 monotonicity; admitted copy | `{0} ⊂ L ⊂ ℝ²` | Ranks `0 ≤ 1 ≤ 2`; one `simpa` closes the copy | Pinned implementation matches | C01 |
| §1.2 submodule, universal-set and singleton ranks | `⊥`, a line, `⊤` in `ℝ²` | Set ranks `0, 1, 2`; module ranks `0, 1, 2` | Equal; submodule copy closes in one tactic | C01 |
| §1.2 rank zero without the origin | Unit sphere; affine line `y = 1` | Neither contains `0`; no contained submodule; both suprema `0` | Cited theorem applies | None |
| §1.2 invariant-set rank-zero criterion | `{0}`; a nonzero line | `(rank = 0, subset {0}) = (true,true), (false,false)` | Conicity, symmetry and `0` give all-scalar invariance | None |
| §1.2 finite attainment | `s = {0}`, `k = 0`; a line, `k = 1` | Witness dimensions `0, 1`; rank suprema `0, 1` | Matches theorem, including `0 ∈ s` | None |
| §1.2 top rank | `s = ℝ²`; a line; empty set in zero space | `(rank = dim, s = univ)`: `(true,true)`, `(false,false)`; empty case excluded by `0 ∈ s` | Hypotheses preserved | None |
| §1.2 injective images and equivalences | `f(t) = (t,0)`; coordinate swap | `rank f(ℝ) = 1 = rank ℝ`; line ranks `1 = 1` | Lifted and same-universe versions agree; copy closes | C01 |
| §1.2 surjective preimages | Projection `ℝ² → ℝ`; `t = {0}`, `ℝ`, `∅` | `1 = 0+1`; `2 = 1+1`; empty would give `0 ≠ 0+1` | `0 ∈ t` excludes failure | None |
| §1.2 products | Lines; zero sets; empty set times `ℝ` | `2 = 1+1`; `0 = 0+0`; empty would give `0 ≠ 0+1` | Both origin hypotheses present | None |
| §1.2 first/third quadrants | `K = {x ≥ 0, y ≥ 0}`; upper half-plane | Double-cone rank `1`; half-plane double-cone rank `2` | Salience excludes latter; cited theorem fits former | None |
| §1.2 quadratic-cone ranks | `Q = z²−x²−y²`; `−Q` | Negative-subspace dimensions `2, 1`; cone ranks `2, 1` | Named splitting theorem applies | None |
| §1.2 quadratic complementary cones | Same `Q`; origin and `(1,0,1)` | `Q(e₃)=1`, `Q(e₁)=−1`; both boundary values `0`; closures are `{Q≥0}`, `{Q≤0}` | Both sign hypotheses witnessed | None |
| §1.2 whole-space rank | Infinite-dimensional `E` | Both sides `dim E`, an infinite cardinal | Pinned universal-set theorem applies | None |
| §1.2 four excluded Checks | Axes; upper half-plane; unit ball; disjoint finite coordinate blocks in `ℓ²` | Ranks `1,1,0,ℵ₀`; block dimensions `1,2,…`, none infinite | Exceptions leave these Checks as targets | None |
| New completion references | Repository pin and explicitly named commit `38ecd6e1` | Pin: `21/25` names; named commit: `25/25`; four cone names absent only at pin | Explicit commit qualification is accurate | None |

- Sources: FengWangWu2017 Definition 2.1, printed p. 4, and §2, printed p. 5, read for rank and cone context; no new paper locator is introduced.
- Library references: all 25 added names opened; 21 in pinned `TauCeti/LinearAlgebra/Dimension/SubspaceRank.lean`, lines 68–286; four at the explicitly cited commit in `TauCeti/Analysis/Convex/Cone/UnionNeg.lean:152` and `TauCeti/Topology/Algebra/QuadraticForm/Cone.lean:118`, `:127`, `:207`.
- Mathlib inputs opened: `Cardinal.ciSup_add`, `Mathlib/SetTheory/Cardinal/Arithmetic.lean:395`, including nonempty indexing; `LinearEquiv.lift_rank_eq`, `Mathlib/LinearAlgebra/Dimension/Basic.lean:417`.
- Elaboration: the unchanged Suggested.lean passes with 36 `sorry` warnings only; the focused copy passes with 33 after the three one-tactic proofs. All 46 declaration types were printed; the five rank signatures were compared with §1.2 and retain their required binders.
- Automatic checks: all supplied checks passed, including the targeted build, dependency, section and supplier-gap checks; independent reruns gave `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)` and `sections: 0 finding(s) against ea3a8629d98c (CYCLE, UNRESOLVED and HELD block)`.
- Record and scope: five layers and every existing item retained; only 27 README lines added; no outside change except the designated fingerprint record; its sole §1.2 classification is correctly editorial; `core = true` is present.
- Citations and overlap: §1.2 has no cross-roadmap prerequisite; no supplier added or dropped. The title and description describe this completion-record revision; the overlapping #6810 scopes agree with main and the two changes merge cleanly.
- Filed text: none found.

Overlap check: read PoincareBendixson, LyapunovStabilityOfODEs, HyperbolicDynamicsAndThermodynamicFormalism (main and #6810), LienardSystemsAndTheVanDerPolOscillator (#3554), and PeriodicOrbitsAndThePoincareMap (#3907). PoincareBendixson owns the general limit-set, chain-transitivity, transversal and planar results already cited here; none claims this roadmap's rank-of-a-set construction or its high-rank monotone-flow results. The other four develop stability, hyperbolicity, Liénard cycles or return-map stability, not the changed rank theory. Object searches across main, open roadmaps and board packages found no competing owner of subspace rank.

Source independence: changed passages only; nine attribution passages compared with three Tau Ceti source modules, with no copied explanatory passage or reused figure/table. The largest share is `TauCeti/LinearAlgebra/Dimension/SubspaceRank.lean`, 21 of 25 distinct new declaration locators. Layer arrangement is unchanged, so no contents reorganisation is under review.

Research link: The README's rank constructions support the order structure and Poincaré–Bendixson results for high-rank cones of Feng–Wang–Wu (2017), extending Sánchez (2009); FengWangWu2017 §2 explicitly defines finite cone rank by contained linear subspaces. The added record connects that existing programme directly to formalized module dimension theory.

Scope: mainstream mathematics — completion references only; no new target or personal mathematics. The existing dynamical theory is in Feng–Wang–Wu, [SIAM Journal on Mathematical Analysis 49 (2017)](https://epubs.siam.org/doi/abs/10.1137/16M1064295), and Sánchez, [Journal of Differential Equations 246 (2009)](https://www.sciencedirect.com/science/article/pii/S0022039608004154); venues verified through publisher metadata. The lowest rung is pinned module dimension theory.

## Not verifiable

- Sánchez 2009 remains settled as uncertified; this change adds no locator or claim requiring its unavailable text. Its previously noted condition-number question is untouched and was not reopened.
- The two cone modules are absent from the repository pin, so their four declarations were inspected at the expressly cited commit, not elaborated against that newer revision. The repository pin was not changed.

## Source issues

- none

## For the human reviewers

- none
