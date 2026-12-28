# Review of VariationalInequalities (pull request #4670 at ed06341)

**Verdict:** accepted

**Summary.** Accepted: the previous review left no finding, and the 76 changed lines introduce none. The copy of `IsPureNashEquilibrium` is replaced by the pinned Tau Ceti definition, which at real payoffs is the same proposition, so the statements of 5.1 and 5.2 are unchanged; the renamed Mathlib declaration, the new pins and the Tau Ceti names added to the *Needs:* line of 3.2 all hold at the pins, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction (the overview's first sentence on Rosen's theorems omits that the weights are positive) and no format note; three points remain for the human reviewers (the located sources, the public Lean repositories the roadmap credits, the `core` key).

## C01 — The overview's sentence on equilibria as solutions of a variational inequality does not say that the weights are positive

The first sentence of the bullet on Rosen's theorems (README lines 28–30) reads "the Nash equilibria are the solutions of a variational inequality for the weighted pseudogradient" and names no condition on the weights, while the second sentence of the same bullet is about weights `r ≥ 0`. A reader who takes the weights of the first sentence to be those of the second gets a false statement: with one player, `S = [0, 1]`, `u x = -(x - 2)²` and `r = 0`, every point of `S` satisfies the weighted inequality and only `1` is an equilibrium. Section 5.1 and `isPureNashEquilibrium_iff` both carry `r i > 0`, so only the overview is affected. Writing "for the pseudogradient with positive weights" would make the bullet agree with 5.1.

## Previous findings

The previous review, of `bcf02ea`, had no finding, no small correction and no format note; its four earlier points (R01, C01, N01, N02) were repaired there and the passages stand at this head:

- R01 — repaired: "Modulus `0` is monotonicity, a negative modulus is still a condition (`F x = -2 x` on `ℝ` is not strongly monotone with modulus `-1`), and for `α ≤ 0` the bound of 1.3 holds trivially."
- C01 — repaired: "For a bounded bilinear form `a` with `a(u, u) ≥ α ‖u‖²` for some `α > 0` and a nonempty closed convex `K` in a Hilbert space".
- N01 — repaired: the paragraph on prior formalizations still ends "No declaration was copied from any of them."
- N02 — repaired: the Example of Layer 3 is unchanged by this diff.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: pure Nash equilibria are `TauCeti.IsPureNashEquilibrium`, at real payoffs the notion of KakutaniFixedPointAndContinuousGames §5.1 | body at `R = ℝ` against the removed copy and Kakutani's definition | all three: `s ∈ Set.univ.pi S ∧ ∀ i, ∀ t ∈ S i, u i (update s i t) ≤ u i s`; Tau Ceti's needs only `[LE R]`, `[DecidableEq ι]` | same proposition |
| 5.1 `isPureNashEquilibrium_iff` (conclusion now on the Tau Ceti definition) | one player, `S = [0,1]`, `u x = -(x-2)²`, `r = 1`; `s = 1` and `s = 0` | `s = 1`: equilibrium, `g 1 = 2`, `2(t-1) ≤ 0`; `s = 0`: `u 1 = -1 > u 0 = -4`, `g 0 = 4`, `4·1 > 0` | both sides agree |
| 5.1 with `r = 0` (overview's reading without a sign) | same game, `r = 0`, `s = 0` | right side `0 ≤ 0` true, left side false | excluded by `hwpos`; C01 for the overview |
| 5.2 `existsUnique_isPureNashEquilibrium` | no players; two players on `[-1,1]`, `c = 1/2`, `c = 1` | no players: one profile, an equilibrium, hypothesis vacuous; `c = 1/2`: form `d₁² + d₂² - d₁d₂ > 0`, only `(0,0)`; `c = 1`: form `0` at `d = (1,1)`, hypothesis fails | holds |
| Overview, Rosen uniqueness sentence against 5.2 and Lean | clause by clause | nonempty compact (`hSne`, `hScpt`), finite dimension, continuous (`hucont`), concave and differentiable in own strategy (`hcave`, `hgrad`), diagonally strictly concave (`hrosen`) | equal, weights `r ≥ 0` left to 5.2 |
| Overview, Lions–Stampacchia "in a Hilbert space" | Lean section variables of `lionsStampacchia` | `[InnerProductSpace ℝ E] [CompleteSpace E]`, `hα : 0 < α` | equal |
| 3.3: finite dimension gives completeness by `FiniteDimensional.completeSpace` | declaration at the pin | `theorem FiniteDimensional.completeSpace [FiniteDimensional 𝕜 E] : CompleteSpace E`; `FiniteDimensional.complete` is now an alias of it | holds |
| 3.2 *Needs:* line, Tau Ceti items | both declarations at the pin | reflexivity needs `[CompleteSpace E]` and uniform convexity; weak compactness takes surjectivity of the inclusion, closed, convex, bounded | cover step 2 of the route |

The rows for the untouched statements stand as in the previous review, of `bcf02ea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | KakutaniFixedPointAndContinuousGames §4.2 | yes, on main | yes | `fan_kkm`: closed values, one compact, hulls of finite subsets covered; step 1 applies it on the compact hull of a finite set |
| Conventions | KakutaniFixedPointAndContinuousGames §5.1 | yes, on main | yes | definition of `IsPureNashEquilibrium` with real payoffs, equal to Tau Ceti's at `R = ℝ` |
| Layer 5 Dependencies (5.2) | KakutaniFixedPointAndContinuousGames §5.2 | yes, on main | yes | `exists_isPureNashEquilibrium`: finite dimension, nonempty compact convex `S i`, continuous payoffs, quasiconcave in own strategy |

- Previous remarks: none open at `bcf02ea`; the four earlier ones stand repaired.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`, as the manifest has them and the README now states): `TauCeti.IsPureNashEquilibrium` (`TauCeti/GameTheory/PureNash.lean`), `TauCeti.surjective_inclusionInDoubleDual_of_uniformConvexSpace` (`TauCeti/Analysis/Convex/Uniform/Basic.lean`), `TauCeti.isCompact_toWeakSpace_of_isClosed_of_convex_of_isBounded` (`TauCeti/Analysis/Normed/Module/Dual/Reflexive/WeakCompact.lean`), `FiniteDimensional.completeSpace` (`Mathlib/Topology/Algebra/Module/FiniteDimension.lean`).
- Duplication at the new pins: the pinned Mathlib and Tau Ceti were searched for Minty, variational inequalities, Stampacchia, strong monotonicity, complementarity, diagonal strict concavity and the game pseudogradient; no target of the roadmap is stated there (Mathlib's hemicontinuity module is about set-valued maps, another notion).
- Source locators: none in the changed passages; the seeded sample falls outside them and stands as verified earlier.
- Cross-roadmap citations resolved on main: 3 (table above). No change outside the roadmap folder belongs to the pull request (the diff against main outside the folder is empty).
- Dependency check: `depcheck: 179 roadmaps, 1066 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Supplier-gap check: no gap.
- Elaboration of `Suggested.lean`: 14 `sorry` warnings, nothing else; imports `Mathlib` and `TauCeti.GameTheory.PureNash`; no `set_option`; the removed definition is the only declaration dropped, and no declaration of the file now shares a fully qualified name with Tau Ceti's (`TauCetiRoadmap.VariationalInequalities.isPureNashEquilibrium_iff` against `TauCeti.isPureNashEquilibrium_iff`). Padding: the diff changes no statement beyond the name of the definition, so the one-tactic probe of the earlier reviews stands.
- Pull request text read against the head: 14 theorems, two copied definitions, the two imports, Lean 4.37.0-rc1, and the sentence on the changes after the third review all agree with the head; no correction.
- Filed text: none found.

Overlap check: read KakutaniFixedPointAndContinuousGames, ApproximateNashEquilibria, PotentialGamesAndPriceOfAnarchy, RegretMinimizationAndEquilibria, ConvexAnalysisAndDuality; nothing shared: the pure Nash equilibrium is Tau Ceti's and KakutaniFixedPointAndContinuousGames §5.1's, cited here and no longer declared; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 4 passages compared with 5 sources, none shared (the changed sentences are the roadmap's own summaries of its statements and supplier names); largest share [C] and [O], 3 of 10 locators each; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Lions–Stampacchia and Hartman–Stampacchia are the existence theory behind obstacle problems ([C] §2.1) and behind Arefizadeh–Nedić 2025 on Minty solutions and Gourdel–Le Van–Pham–Tran Viet 2026 on fixed-point equivalences; Layer 5 is Rosen 1965. Rests on the sources read.

Scope: mainstream mathematics — Hartman–Stampacchia (Acta Math. 115, 1966), Minty (Duke Math. J. 29, 1962), Rosen (Econometrica 33, 1965), Kinderlehrer–Stampacchia (Academic Press, 1980); venues read in the reference lists of [G], [L] and [O]. The locators are to arXiv preprints and course slides, which count together with this refereed literature; no cited author is the pull request's author.

## Not verifiable

- Rosen 1965 and Kinderlehrer–Stampacchia 1980: not read; the README gives them no locator. The venue of Lions–Stampacchia 1967 was not found in a text read here.
- The credits to PaperLib, `math-convex-analysis`, `numlib-auto`, `atlas-lean` and `lean-CKMA` (declaration names, what each proves): the repositories were not opened in this review.

## Source issues

- none

## For the human reviewers

- Sources: all ten locators point to arXiv preprints or lecture material ([C] lecture notes, [AN] 2025, [L] 2013, [G] 2026, [O] course slides); the two refereed references, Rosen 1965 and Kinderlehrer–Stampacchia 1980, carry no locator and were not read.
- Licence: the README's paragraph on prior formalizations (in "Scope and ownership") says most targets exist in five public Lean repositories, four stated as Apache-2.0, and that no declaration was copied; the repositories were not opened in this review.
- Core key: `metadata.toml` now has `core = true` with topic `math.OC`. The roadmap builds existence and uniqueness theory for monotone operators in Hilbert spaces (Layers 1–3), complementarity (Layer 4) and concave games (Layer 5); of its suppliers, ConvexAnalysisAndDuality and KakutaniFixedPointAndContinuousGames carry the key and FirstOrderOptimization does not.
