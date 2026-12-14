# Review of PeanoContinuaAndHahnMazurkiewicz (pull request #3213 at 2f6122b)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, proof route, Check and example was recomputed (degenerate cases, each hypothesis, both directions of each equivalence), every cited Mathlib and Tau Ceti declaration was opened at the pins, and `Suggested.lean` elaborates with `sorry` as its only warning; nothing false was found. There are two small corrections (a Check of 1.2 takes `δ` from the wrong statement; the scope names no owner for arcwise connectedness, which ArcwiseConnectedness on main now supplies) and five format notes, none blocking. The only source the README cites, D. Calegari's lecture notes, could not be read through a legal route, so its locators, the wording and the arrangement were not compared with it: that, and a roadmap whose single source is unpublished notes, are left to the human reviewers.

## C01 — The Check of 1.2 that derives the forward half from Tau Ceti takes `δ` from the definition, where the enclosing lemma supplies its own

A reader who follows the third Check of 1.2 (README lines 120–123) literally gets a cover by connected sets that are only `2ε`-small. The Check says "with `δ` from `IsCompact.isUniformlyLocallyConnected` for `ε`, cover the space by finitely many balls of radius `δ / 3` and enclose each in a connected `ε`-small set". With the `δ` that the definition gives for `ε`, each point of a ball is joined to the centre by a connected `ε`-small set, and the union of these is connected and `2ε`-small, no better. `TauCeti.IsUniformlyLocallyConnected.exists_isConnected_superset` (`TauCeti/Topology/UniformlyLocallyConnected.lean`) returns its own `δ`, which its proof takes from the definition at `ε / 2`, and it is for that `δ` that a nonempty bounded set of diameter less than `δ` has a connected superset of diameter at most `ε`.

The smallest change: "the space is uniformly locally connected by `IsCompact.isUniformlyLocallyConnected`; with `δ` from `TauCeti.IsUniformlyLocallyConnected.exists_isConnected_superset` for `ε`, cover the space by finitely many balls of radius `δ / 3` …". The conclusion of the Check is unaffected.

## C02 — The scope leaves arcwise connectedness of Peano continua with no owner, and ArcwiseConnectedness on main now supplies it

The scope paragraph (README line 389) lists "arcwise connectedness of Peano continua" under "Not treated here" and names no roadmap, so a reader concludes that nobody plans it. ArcwiseConnectedness, on main since this branch was cut, proves in its §4.2 that a path-connected Hausdorff space is arcwise connected, with a local form for locally path-connected Hausdorff spaces; its own scope says it does not treat Peano continua "without a path being given". The Examples of Layer 2 here give exactly that path (a Peano continuum is path connected and locally path connected), so the two together give the arcwise connectedness of Peano continua, and neither README says so.

The smallest change is one sentence in the scope: arcwise connectedness of a Peano continuum follows from the Examples of Layer 2 and ArcwiseConnectedness §4.2, which owns the passage from paths to arcs; the cut-point characterisations of the arc and the simple closed curve stay under "Not treated here".

## N01 — Targets 1.2, 1.3 and 4.1 carry no source locator

They are proved in full in the README and I checked the three proofs, so nothing is unsupported; but all three are textbook results, and the README's only cited text is a set of lecture notes. A locator into a refereed text for each would let a reader check the statements, and the name "property S", against the literature. I name none, having opened none.

## N02 — The Summary states two headline theorems for metric spaces where the layers and the Lean file state them for pseudometric spaces

The Extension bullet (line 13, "If a metric space is path connected …") and the property S bullet (line 19, "A compact metric space …") are 3.1 and 1.2, which the layers and `Suggested.lean` state with `PseudoMetricSpace`. Writing "pseudometric" in the two bullets would make the Summary agree with the statements it announces.

## N03 — The Summary's list of headline theorems omits 1.3, which `Suggested.lean` states

The module docstring says the file states the headline theorems; the closed sine curve (1.3) is in the file and in the layer guide but not among the five bullets. Either add a bullet, or say in its docstring that it is the negative control for the local connectedness hypothesis of 3.2.

## N04 — The route of 3.2 derives local connectedness of `I` by hand; the Tau Ceti revision that main pins has the instance

At this branch's pins the sentence "Mathlib has no instance for it" (line 302) is right, and Tau Ceti has none either: instance search for `LocallyConnectedSpace unitInterval` fails, and so does an application of 3.2 to `I × I` without supplying it. The Tau Ceti revision pinned on main has `unitInterval.instLocallyPathConnectedSpace` (`TauCeti/Topology/UnitInterval/PathConnected.lean`). When the branch is brought up to main, the route of 3.2 and the Examples of Layer 1 that use `Pi.locallyConnectedSpace` for `ℕ → I` and `ℝ → I` can cite it under "From Tau Ceti".

## N05 — The route of 4.1 could cite a Tau Ceti lemma

`unitInterval.isPathConnected_Ioo_prod_Ioo_diff_singleton` (`TauCeti/Topology/UnitInterval/OpenSquare.lean`, at this branch's pin) says that the open unit square in `I × I` minus one of its points is path connected. Choosing `p` in the open square, `(I × I) \ {p}` lies between that set and its closure and is connected by `IsConnected.subset_closure`, with no case analysis on corners. Offered, not required: the route as written is correct.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 metrizable image | Sierpiński image of `I`; identity discrete → `ℝ → I`; identity of `ℝ → I`; empty `X` | Sierpiński not T1; `(2^ℵ₀)^(2^ℵ₀) = 2^(2^ℵ₀) > 2^ℵ₀`; `V(U) ⊆ V` uses surjectivity; empty: `Y` empty | true; each hypothesis needed | none |
| 1.2 property S iff locally connected | empty space; `ℝ`; Cantor set; points at distance 0 | empty: family `∅`, both sides true; `ℝ`: finitely many 1-small sets are bounded; Cantor: preconnected sets are points | true both ways; backward half needs no compactness | none |
| 1.2 third Check | `δ` of the definition against `δ` of the superset lemma | definition's `δ`: union through the centre is `2ε`-small; lemma's `δ` (from `ε/2`): `ε`; ball of radius `δ/3` has diameter `≤ 2δ/3 < δ` | wording imprecise | C01 |
| 1.3 closed sine curve | `xₖ = 1/(arcsin y + 2π(k+1))`; `t = 1/(π/2 + 2πk)`; points `(1/(kπ), 0)` | `arcsin y + 2π(k+1) ≥ 3π/2 > 1`, so `xₖ ∈ (0,1]`; `(t,1)` at sup-distance 1 > 1/2; `(1/(kπ),0) → (0,0)` | compact, connected, not locally connected | none |
| 2.1 small paths | empty space; several components; graph over `(0,1]`; closed sine curve | graph: `dist p q = 1/(k(k+1)π) → 0`, every path meets `(t, ±1)` at distance 1; Lebesgue number: `b ∈ ball a δ ⊆ Cₓ` | true; compactness and local connectedness needed, connectedness not | none |
| 2.1 Step 3 | stage 1 after halving; adjacent stage-`n` intervals; closure of stage-1 sets | lengths `≤ 1/2`, then `≤ 2⁻ⁿ`; shared endpoint value gives `2·2⁻ⁿ`; closures in `closedBall x ρ ⊆ U` | route sound | none |
| 3.1 extension | `K = ∅`; `K = I`; one point; gap with `dist (f u) (f v) = 0`; two-point target; comb space | `∅`: constant; zero gap: step map continuous (indistinguishable points); right limit bound `εₙ + δₙ/2 → 0`; comb: `F sₙ` at height 0, `F 0 = (0,1)` | true for pseudometric `X`; both hypotheses needed | none |
| 3.2 Hahn–Mazurkiewicz | empty, point, `I`, circle, `I × I`, Cantor set, sine curve, Sierpiński, `ℝ`, two points, `ℝ → I` | empty: no map from `I`, not connected; Sierpiński: image, not metrizable; `ℝ → I`: cardinality `2^(2^ℵ₀)` exceeds that of `I` | iff holds in each; five hypotheses each needed | none |
| 3.2 route, local connectedness of `I` | instance search at this branch's pins and at main's Tau Ceti pin | this pin: search fails for `unitInterval` and for `I × I`; main's pin: `unitInterval.instLocallyPathConnectedSpace` | README sentence true at the pin | N04 |
| 4.1 no injective curve | `p` on the segment `z w`; `p` a corner; Hölder example | a corner off the line exists (four corners not collinear); segments meet the line at `z`, `w` only; `2 ≤ 1/r` gives `r ≤ 1/2` | true | N05 (offer) |
| `HasPropertyS`, `IsUniformlyLocallyPathConnected`, `closedSineCurve` | `<` against `≤`; preconnected against connected; path range against Tau Ceti's joining set | variants equivalent under `∀ ε`; range of a path gives Tau Ceti's condition on `univ` (written and elaborated in scratch) | definitions are the intended objects | none |
| Scope, arcwise connectedness | ArcwiseConnectedness §4.2 on main against Examples of Layer 2 | §4.2: path-connected Hausdorff ⇒ arcwise connected; Layer 2: Peano continuum path connected | owner exists, not named | C02 |

Downstream use: Hahn–Mazurkiewicz (3.2; taken from the Summary and the scope's "Layer 3 is the characterisation"), 7 clauses: Hausdorff → Mathlib `T2Space`; continuous surjection from `[0,1]` → `unitInterval`, `Continuous`, `Function.Surjective`; compact → `CompactSpace`; connected and nonempty → `ConnectedSpace`; locally connected → `LocallyConnectedSpace`; metrizable → `TopologicalSpace.MetrizableSpace`; the iff → 3.2 from 1.1, 2.1, 3.1. Applying 3.2 to `I × I` in scratch needed only the local connectedness instance of N04.

Downstream use: extension from closed subsets (3.1; from the scope's "3.1 is the extension tool"), 5 clauses: pseudometric target → Mathlib; path connected → `PathConnectedSpace`; uniformly locally path connected → `IsUniformlyLocallyPathConnected` (2.1 definition); closed `K ⊆ I`, continuous `f` → `IsClosed`, `C(K, X)`; extension → 3.1.

- Source locators checked against the text: 0 (Calegari not readable; see below).
- Library declarations opened at the pins: 31 Mathlib names found with file and line (among them `exists_nat_bool_continuous_surjective_of_compact`, `Topology/MetricSpace/HausdorffAlexandroff.lean:78`; `locallyConnectedSpace_iff_connected_subsets`, `Topology/Connected/LocallyConnected.lean:99`; `Pi.locallyConnectedSpace`, line 213 there; `metrizableSpace_of_t3_secondCountable`, `Topology/Metrizable/Urysohn.lean:128`), 5 Tau Ceti names (`TauCeti/Topology/LocallyConnected.lean:59`, `TauCeti/Topology/UniformlyLocallyConnected.lean:94, 143, 200, 269`), and `Counterexamples/PeanoCurve.lean:37`, `Counterexamples/TopologistsSineCurve.lean:110, 159`.
- Duplication by object: no metrizability-of-images, property S, uniform local path connectedness, Hahn–Mazurkiewicz or injectivity statement in the pinned Mathlib or Tau Ceti, nor in the Tau Ceti revision main pins (`Topology.IsQuotientMap.secondCountableTopology` needs an open map; `TauCeti/Topology/Continuum.lean` has directed intersections only; `TauCeti/Topology/JordanCurve/SmallArc.lean` treats Jordan curves only).
- Cross-roadmap citations: none in the README, so there is no citation table. Dependency check output: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates, seven `sorry` warnings and nothing else; `#check @name` types compared with the README statements, no binder lost, nothing changed. One-tactic probe (`infer_instance`, `simp`, `exact?` against Mathlib alone) on 1.1, 1.2, 1.3, 3.2 and 4.1: none closes.
- Pull request text: title and description read against the head; no sentence contradicted (7 theorems, 3 definitions, no supplier roadmap, no change outside the folder).
- Automatic checks: all passed on this head.

Overlap check: read IndecomposableContinua, ArcwiseConnectedness, CantorSetAndCompactMetricSpaces, MetrizationTheorems; nothing shared (ArcwiseConnectedness and CantorSetAndCompactMetricSpaces list Hahn–Mazurkiewicz as not treated; IndecomposableContinua names this roadmap as the owner of locally connected continua; MetrizationTheorems states no theorem on images; arcwise connectedness: owner ArcwiseConnectedness, see C02).

Source independence: 0 passages compared with the cited source, 6 with 5 pinned library files (Mathlib `HausdorffAlexandroff.lean`, `Counterexamples/PeanoCurve.lean`, `Counterexamples/TopologistsSineCurve.lean`, Tau Ceti `LocallyConnected.lean`, `UniformlyLocallyConnected.lean`), none shared beyond forced formulas; largest share Calegari, all 5 in-text locators; its text and its table of contents could not be read, so wording and arrangement were not compared with it.

Research link: none found in the README or in a source read. The open IndecomposableContinua roadmap's README places this roadmap as the locally connected case of continuum theory; ArcwiseConnectedness on main names Hahn–Mazurkiewicz as continuum theory outside its scope. This rests on those READMEs, not on this roadmap's sources.

## Not verifiable

- Calegari, *Topics in point set topology* (version of March 7, 2025): Proposition 2.5 (1.1), Lemma 3.5, Propositions 3.6 and 3.8 and Definition 3.7 (2.1), Theorem 3.2 and its proof (3.1, 3.2). The sources service refused the URL the README gives, since it does not name the author, and holds no copy; no other copy was sought. The sample's locators for 1.1, 2.1, 3.1 and 3.2 are therefore unchecked; 1.2, 1.3 and 4.1 cite no source.
- Ownership against open pull requests was checked by a search of all open heads for the objects and by reading the closest roadmaps; none owns them.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's only cited text is unpublished lecture notes of one author (Calegari, README line 453); no refereed source is cited for any target, and the README names no research use. The subject, Hahn–Mazurkiewicz and Peano continua, is classical.
- **Licence.** The notes are at a university user page (README line 454) that the sources service could not classify as the author's own; the text was not fetched.
- **Not tested.** Calegari holds all source locators; neither its text nor its table of contents was read, so the wording and arrangement comparisons were not made against it.
