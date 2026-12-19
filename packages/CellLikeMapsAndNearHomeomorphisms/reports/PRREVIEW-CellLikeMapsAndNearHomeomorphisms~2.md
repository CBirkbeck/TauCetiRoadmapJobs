# Review of CellLikeMapsAndNearHomeomorphisms (pull request #7209 at a823b94)
**Verdict:** accepted

**Summary.** Accepted: this head repairs the three findings of the previous review (the "Supports" clause of §1.2, the two missing headline statements in `Suggested.lean`, the route of §1.3), and a full pass over every statement, Check and Lean signature found no false or unsupported statement. There are one small correction (a sentence of the pull request's description that the head no longer matches) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description still says that this roadmap's `Suggested.lean` imports its supplier's

The description says: "The `Suggested.lean` files of `CellLikeMapsAndNearHomeomorphisms`, `HilbertCubeAndZSets` and `HilbertCubeManifolds` import the `Suggested.lean` files of their suppliers in this pull request". At this head `TauCetiRoadmap/CellLikeMapsAndNearHomeomorphisms/Suggested.lean` imports only `Mathlib` and `TauCeti.Topology.Homotopy.MappingCylinder` (lines 3–4) and defines the ANR, AR and cover predicates itself in a namespace `AbsoluteRetracts` (lines 30–65). A reader of the description would look for an import that is not there.

Text that would be right: "The `Suggested.lean` files of `HilbertCubeAndZSets` and `HilbertCubeManifolds` import the `Suggested.lean` files of their suppliers in this pull request; that of `CellLikeMapsAndNearHomeomorphisms` imports Mathlib and one Tau Ceti module and restates the ANR and cover predicates of `AbsoluteRetractsAndExtensors` that it needs" (with the list adjusted to whatever the other two files do at the head).

## N01 — Sections 2.2, 3.1, 3.2, 4.1 and 4.3 still carry no source locator

§2.1 now cites Stone, and the References no longer list works that no section cites. The five sections named still give no locator at their claims (the neighbourhood characterisation and the nested-intersection and product statements of §3.1, the transfer statements of §3.2, the fine-homotopy API of §4.1, the mapping cylinder statements of §4.3), although the References already list the two books of Sakai and van Mill's Chapter 7 that treat them. A locator at each claim would let a reader check the hypotheses.

## N02 — The local copy of the ANR predicate is a second predicate beside the supplier's

`AbsoluteRetracts.IsAbsoluteNeighborhoodRetract` (`Suggested.lean` line 36) states `∃ U hU r, IsOpen U ∧ …`, while the declaration of the same name in `TauCetiRoadmap/AbsoluteRetractsAndExtensors/Suggested.lean` (line 37) states `∃ U (_ : IsOpen U) hU r, …`. The two are equivalent, and the docstring is right that the copy says what the supplier's Conventions say. A file that imports both (as `TauCetiRoadmap/HilbertCubeManifolds/Suggested.lean` does) has two ANR predicates in scope, so a statement that feeds an ANR hypothesis of one into `IsCellLikeMap` or `IsFineHomotopyEquiv` here needs the equivalence. Writing the copy with the supplier's order of binders would make the two bodies identical.

## N03 — In the Checks of §3.2 the fold has one fibre that is a single point

Line 384 says of the squaring map and of the fold `x ↦ |2x − 1|` that "their fibres have two points". For the fold the fibre over `0` is `{1/2}`; the others have two points. "Each has fibres with two points" says what is meant.

## Earlier findings

- R01 (false "Supports" clause of §1.2): repaired. Lines 131–136 now require both families `{x | h n x ≠ x}` and `f (n − 1) ⁻¹' {x | h n x ≠ x}` to be locally finite, and the counterexample on ℝ is the third Check (lines 150–154). Recomputed below.
- R02 (two headlines absent from `Suggested.lean`): repaired. `exists_cover_tendsto_leftProducts` (line 132) and `isCellLikeMap_of_forall_homotopyEquiv_preimage` (line 239) are stated and elaborate.
- R03 (route of §1.3 following the source's proof clause by clause): repaired. Lines 178–191 give the idea in the roadmap's own words, without the source's base case, its three numbered estimates or its bounds; compared again with Torunczyk1985 lines 113–148 by reading the two side by side: the order of ideas is the proof's, the sentences and choices are not, and no run of wording is shared beyond standard terms.
- C01 (Summary's hypotheses for Bing's criterion): repaired, lines 17–18 now read "with dense range … to a completely metrizable space `Y`".
- C02 (locators and References): partly repaired; what remains is N01.
- C03 (Tau Ceti declarations): repaired, lines 293–301, 530–533 and 570–578.
- C04 (`*Needs:*` lines): repaired, lines 299, 337–339 and 460–461, and lines 594–602.
- N01 (import of another roadmap's module): repaired in the file; the description did not follow (C01 above).
- N02 (`IsCellLike` name): repaired, now `IsCellLikeSpace`.
- The question on the tolerance of FourManifolds §3.2: answered in lines 286–289 and 596–598, which state the reading under which the two notions agree.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 near-homeomorphism, API | `X = Y = ∅`; cover `{W, Y ∖ {y}}`; composite | ∅ ≃ ∅ works; `f(h⁻¹y) ∈ W` gives dense image; composite needs a star-refinement in the last target only | holds | none |
| 1.1 Checks | collapse `0` on `[0,½]`; fold; circle | PL homeomorphism of slope δ at sup distance δ/2; fold vs monotone `m`: `max(\|m(0)−1\|, m(½)) ≥ ½`; constant map not dense | holds | none |
| 1.1 `isNearHomeomorph_iff_forall_dist_lt` | `X = ∅`, `Y ≠ ∅`; Lebesgue number | both sides false (no `∅ ≃ₜ Y`); `ε` = Lebesgue number one way, cover by `ε/2`-balls the other | holds | none |
| 1.2 compact form, admissible `ε` | `x ≠ y`, `dist ≥ 1/n`, `n ≥ 1`; `n = 0` | with `D = dist(f(n−1)x, f(n−1)y)`: `Σ_{j≥n} ε_j ≤ D·3⁻ⁿ·3/2 ≤ D/2`, strict, so `dist(fx, fy) > 0`; empty minimum read as `+∞` gives `ε = 1` | holds | none |
| 1.2 `exists_bound_tendsto_leftProducts` | list `[h0, h1]` | `foldl trans` gives `h1 ∘ h0` (`(g.trans k) x = k (g x)`) | holds | none |
| 1.2 complete form and its Lean form | covers refining `2⁻ⁿ⁻²`-balls and their images under `f(n−1)`; metric `d + d′` with unit balls refining `𝒲` | `f n`, `f n⁻¹` uniformly Cauchy; `d(g(f n x), x) ≤ 2⁻ⁿ` gives `g ∘ f = id`, symmetric for `f ∘ g`; total displacement `< 1` | holds | none |
| 1.2 Supports | disjoint supports; ℝ with supports `(n, n+2)` | `f n ≠ f(n−1)` exactly on `f(n−1)⁻¹S_n`; `f n⁻¹ ≠ f(n−1)⁻¹` exactly on `S_n`; disjoint: `f(n−1)⁻¹S_n = S_n`; `f n(½) = n + 3/2` | holds | none |
| 1.2 Check 2 | `a n = 2⁻ⁿ⁻¹` | max displacement `a n − a(n+1) = 2⁻ⁿ⁻²`; `[0,½] ↦ [0, a(n+1)]` | holds | none |
| 1.3 `isNearHomeomorph_iff_bing` vs source | Torunczyk1981 Thm 1.5; Torunczyk1985 case (1) | source: `πf` close to `π`, `f π⁻¹(W)` small; README is this with `h = f⁻¹`, equivalent by the inverse form; both complete, dense image | holds | none |
| 1.3 1 ⇒ 2 | `h = g₂⁻¹ g₁` | `(fh)⁻¹W = g₁⁻¹g₂f⁻¹W ⊆ g₁⁻¹ St(W, 𝒰₂)`; take `𝒲 = 𝒰₂` star-refining `g₁𝒱` | holds | none |
| 1.3 closed form | fibre in `V` | `W_y = Y ∖ fh(X ∖ V)` open, contains `y`, `(fh)⁻¹W_y ⊆ V`; agrees with Remark 1.6 | holds | none |
| 1.3 compact form | `X` a point, `Y = [0,1]`; `Y` a point | without surjectivity the right side holds and `f` is no near-homeomorphism; Lean has `Surjective`, README has dense range; `Y` a point forces `diam X < ε` | holds | none |
| 1.3 Checks | `q : [0,2] → [0,1]`, both `h` | `\|q(hx) − qx\| = δ(2 − x) ≤ δ` on `[1,2]`, fibre diameter δ; second `h`: `q(h 1) = (1−δ)/(2−δ)` | holds | none |
| 1.4 `isNearHomeomorph_inverseLimit_proj` | all empty; points; `z ↦ z²` | one empty forces all empty, `∅ → ∅`; point; solenoid not locally connected, so squaring is no near-homeomorphism | holds | none |
| 2.1 `metrizableSpace_of_isProperMap_surjective` | `Y` with no separation axiom; `ℝ/ℕ`; `X = ∅` | closed surjection from T₁ makes `Y` T₁, then Stone; `ℝ/ℕ` not first countable; `Y = ∅` | holds | none |
| 2.1 complete, converse, upper semicontinuity | `[−1,1]` collapse; segments `{x} × [0,1]`, `x > 0` | quotient ≅ ℝ; saturated neighbourhood of `(0,½)` holds `(x,0)` at distance `> ½ > ¼` | holds | none |
| 2.2 shrinkable ⇔ near-homeomorphism; metric form | `h ↔ h⁻¹`; `ε(x)` from `𝒱` and back | `(f h⁻¹)⁻¹{y} = h(f⁻¹y)`; `ε(x) = ½ sup{r ≤ 1 : B(x,r) ⊆ V}`; cover `B(x, ε(x)/5) ∩ {ε > ε(x)/2}` | holds | none |
| 3.1 `IsCellLikeSpace` | `K = ∅`; `P = ∅`; two points | `K = ∅`, `P = ∅`: the empty map is not null-homotopic, so the Summary's definition also excludes ∅; `K ≠ ∅`: no maps to ∅; two points: map onto `S⁰` | holds | none |
| 3.1 `isCellLikeSpace_iff_forall_nullhomotopic_inclusion` | both directions; universes | ⇒: `U` open in an ANR is an ANR (AlgebraicTopology §8.11); ⇐: extend over a neighbourhood, restrict; `↥K : Type u` matches `P : Type u` | holds | none |
| 3.1 `IsCellLikeSpace.isAbsoluteRetract`; nested intersections | identity of `K`; `⋂ K n` | identity null-homotopic ⇒ contractible ANR ⇒ AR; a map on `⋂ K n` extends to a neighbourhood, which contains some `K n` | holds | none |
| 3.2 `IsCellLikeMap`, API and Checks | restriction; product; transfer; fold | fibres unchanged; `IsProperMap.prodMap`; perfect preimage of Lindelöf is Lindelöf; fold fibre over 0 is one point | holds | N03 |
| 4.1 `IsFineHomotopyEquiv`, API and Checks | composite; homotopy dense `A`; `[0,1] × S¹` | composite with a double star-refinement; `g = h(τ(x), x)` with small `τ > 0`; `(θ,1)` at distance 1 from the image | holds | none |
| 4.1 `IsFineHomotopyEquiv.isAbsoluteNeighborhoodRetract` | hypotheses | `Y` metrizable is in the signature; `Y` is `𝒰`-dominated by `X` for every `𝒰`, AbsoluteRetractsAndExtensors §3.2 | holds | none |
| 4.2 `isCellLikeMap_iff_isFineHomotopyEquiv` | 2 ⇒ 1 with cover `{V, Y ∖ {y}}`; `[0,2] → [0,1]` | tracks of the fibre stay in `f⁻¹V ⊆ U` and end at `g(y)`; over `[0,½)` the preimage is `[0,3/2)` | holds | none |
| 4.2 `…nonempty_homotopyEquiv_preimage`, `…of_forall_homotopyEquiv_preimage` | `V = ∅`; `V′ → V` null-homotopic | `∅ ≃ₕ ∅`; `f_V ∘ incl = incl ∘ f_{V′}` null-homotopic, compose with the inverse of `f_V` | holds | none |
| 4.2 lifting with `ψ₀` | closed `A` | `gφ\|A = gfψ₀`, `f⁻¹𝒰`-homotopic to `ψ₀`; controlled homotopy extension (AbsoluteRetractsAndExtensors §2.2) | holds | none |
| 4.3 `isCellLikeMap_mappingCylinder_proj` | `X = ∅`; `f = id`; `S⁰ → pt`; empty fibre | `M = Y`, `proj = id`; fibre is the cone on `f⁻¹y` since `(1,x) ∼ f x`; cone on `S⁰` is an arc with two-point fibres | holds | none |
| 4.3 locally compact form | proper `f` | quotient `X × I ⊔ Y → M_f` is perfect, so `M_f` metrizable by §2.1; agrees with AbsoluteRetractsAndExtensors §3.4 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AbsoluteRetractsAndExtensors Conventions, §1.1, §2.1 | yes (this pull request) | yes | ANR, AR, covers, closeness, limited homotopies |
| 1.1 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | star-refinements, Lebesgue numbers |
| 1.2 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | closeness for covers |
| 1.3 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | comparison with metrics |
| 2.1 (prose) | FourManifolds §3.2 | yes (main) | yes | owns the locally compact decomposition API |
| 2.2 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | positive continuous `ε` from a cover and back |
| 2.2 | FourManifolds §3.2 | yes (main) | yes, under the stated reading | its tolerance is not made explicit there; lines 286–289 say which reading is compared |
| 3.1 | AbsoluteRetractsAndExtensors §§1.1, 1.2, 1.3, 2.2 | yes | yes | `ℕ → unitInterval` an AR (§1.2), contractible ANRs (§1.3), homotopy extension (§2.2) |
| 3.1 | AlgebraicTopology §8.11 | yes (main) | yes | block 8.11a: open subsets of ANRs |
| 4.1 | AbsoluteRetractsAndExtensors §§2.1, 2.3, 3.2, 5.1 | yes | yes | small homotopies, Hanner domination, control for homotopy dense sets |
| 4.2 | AbsoluteRetractsAndExtensors §§2.2, 2.3, 2.4, 3.2, 3.3 | yes | yes | local contractibility (§2.4), controlled domination by nerves (§3.3) |
| 4.2 | AlgebraicTopology §8.11 | yes (main) | yes | open subsets of ANRs |
| 4.3 | AbsoluteRetractsAndExtensors §3.4 | yes | yes | mapping cylinders, compact and locally compact forms |
| Scope | GeometricTopology §2.2 | yes (main) | yes | cellular decompositions and Schoenflies |

Downstream use: a cell-like map from a Q-manifold onto an ANR with the disjoint cells property is a near-homeomorphism (HilbertCubeManifolds §3.1), 6 clauses: Q-manifold → HilbertCubeManifolds §1.1; ANR → AbsoluteRetractsAndExtensors Conventions; disjoint cells → HilbertCubeManifolds §2.1; cell-like map → §3.2 `IsCellLikeMap`; near-homeomorphism → §1.1 `IsNearHomeomorph`; route → §§1.3, 2.2, 4.2. The consumer's Lean statement is written against this file and builds with it.

Downstream use: the projection `M × Q → M` is a near-homeomorphism (HilbertCubeManifolds §1.2, HilbertSpaceManifolds §1.2), 3 clauses: near-homeomorphism → §1.1; gluing over a locally finite cover → §1.2 complete form and "Supports" (now true); alternative → §1.3.

Downstream use: homeomorphisms of the Hilbert cube and of `ℕ → ℝ` as limits (HilbertCubeAndZSets), 2 clauses: compact form → §1.2 and `exists_bound_tendsto_leftProducts`; complete form → §1.2 and `exists_cover_tendsto_leftProducts`.

Overlap check: read WhiteheadTorsionAndSCobordism, TopologicalManifolds, PeanoContinuaAndHahnMazurkiewicz, MetrizationTheorems, DiffeomorphismGroupsOfThreeManifolds (open) and ImplicitAtlases (main); nothing shared. WhiteheadTorsionAndSCobordism cites §§1.1, 3.1, 3.2 here and owns none of them; MetrizationTheorems owns Stone's refinement theorem, not the metrizability of perfect images; ImplicitAtlases uses "cell-like" for strata in another sense, as the supplier contracts say. The locally compact decomposition API stays with FourManifolds §3.2 on main and is cited. A search by object (near-homeomorphism, cell-like map, fine homotopy equivalence, shrinking criterion, Hanai) over every open head and main found no other owner.

- Source locators checked against the text: Torunczyk1981 Theorem 1.5 and Remark 1.6 (lines 88–127, printed pp. 250–251); Torunczyk1985 Appendix, Proposition, case (1) and its proof (lines 92–148, printed pp. 92–93); Torunczyk1978 Appendix 6.1 and 6.4 (lines 452–518). Five checked, five support the statements.
- Library declarations opened at the pins: Mathlib `isProperMap_iff_isClosedMap_and_compact_fibers`, `IsProperMap.prodMap`, `ContinuousMap.Nullhomotopic`, `TopologicalSpace.exists_embedding_l_infty` (T₃ and second countable), `DenseRange.separableSpace`, `Function.Surjective.compactSpace`, `IsSigmaCompact.image`, `ContinuousMap.instMetricSpace`; Tau Ceti `TauCeti.MappingCylinder` with `mkCyl`, `mkBase`, `incl`, `proj`, `lift`, `IsProperMap.secondCountableTopology`, `Topology.IsOpenEmbedding.exists_homeomorph_diam_image_lt`, `TauCeti.IsCellularSet`, `TauCeti.isCellularSet_closedBall`, `TauCeti.IsCellularSet.exists_collapse`. All exist in the files named. Neither library has near-homeomorphisms, cell-like spaces in this sense or a metric ANR predicate.
- Cross-roadmap citations resolved: 12 places in AbsoluteRetractsAndExtensors at this head; FourManifolds §3.2, AlgebraicTopology §8.11 and GeometricTopology §2.2 on main.
- Dependency check: `depcheck: 48 roadmaps, 161 edges, 0 problem(s)`. No change outside the five roadmap folders of the pull request.
- Automatic checks: all passed on this head, including the targeted build with the two consumer files.
- Elaboration: `lake env lean` on `Suggested.lean` gives 16 `sorry` warnings and nothing else. The elaborated types of all 26 declarations were compared with the README; nothing changed. The two theorems reported as losing `[TopologicalSpace X]`, `[TopologicalSpace Y]` rebind `X`, `Y` as compact metric spaces and lose nothing.
- One-tactic probe, decided by reading the definitions and the pins: none of the 16 theorems restates a definition or follows from one library lemma. All headlines of the Summary are stated; none is declared not statable.

Source independence: 9 passages compared with 3 sources (Toruńczyk 1981, 1985, 1978), none shared; largest share Torunczyk1981, 4 of 18 locators; contents compared with Torunczyk1981 (§§1–6): independent. The wording of §§2.2, 3.1, 3.2, 4.1 and 4.3 could be compared with no source, since the books of Sakai and van Mill were not readable.

Research link: Layers 1–4 are the tools of Toruńczyk's characterisations of Hilbert cube and Hilbert space manifolds (Toruńczyk 1978, 1981, corrected 1985) and of cell-like approximation between ANRs (Haver 1975; Lacher 1977). This rests on the README's Summary and on Torunczyk1981 §§1–2, where Theorem 1.5 is applied.

Scope: mainstream mathematics — headline sources: Toruńczyk, Fund. Math. 111 (1981), 125 (1985), 101 (1978), venue read from the journal's own scans; Haver, Pacific J. Math. 58 (1975); Brown, Proc. AMS 11 (1960); Stone, Proc. AMS 7 (1956), as cited, not re-read. General topology; no source by the pull request's author.

## Not verifiable

- van Mill 1989, Chapter 6 (the admissible bound of §1.2, Brown's theorem in §1.4) and Chapter 7 (§4.2): paywalled book. The bound of §1.2 and the statement of §1.4 were checked by computation instead.
- Brown 1960 (§1.4), Stone 1956 (§2.1), Lacher 1977 (§4.2): the publisher's host refuses automated reading; not opened.
- Haver 1975, Theorem (§4.2): Project Euclid blocks automated reading; not opened this round.
- Sakai, *Topology of Infinite-Dimensional Manifolds*, §§1.15 and 2.7, and *Geometric Aspects of General Topology*, §§7.4 and 7.7 (§§1.3, 4.2, Scope): paywalled books.

## Source issues

- none

## For the human reviewers

- none
