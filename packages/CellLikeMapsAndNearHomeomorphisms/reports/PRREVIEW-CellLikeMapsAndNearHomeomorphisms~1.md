# Review of CellLikeMapsAndNearHomeomorphisms (pull request #7209 at f0552b3)
**Verdict:** needs changes

**Summary.** Changes are needed for three findings. First, the "Supports" clause of §1.2 is false for the complete form: on ℝ there are homeomorphisms whose supports form a locally finite family and whose left products do not converge at all. Second, two headline clauses of the Summary can be stated at the pins but are missing from `Suggested.lean`: the convergence criterion for completely metrizable spaces (only the compact form is stated) and the direction 3 ⇒ 1 of §4.2. Third, the route for 2 ⇒ 1 in §1.3 retells the proof in Toruńczyk's 1985 Appendix step by step. There are also four small corrections and two format notes, none blocking. Nothing is left for a human to decide.

## R01 (P1) — The second clause of "Supports" in §1.2 is false for the complete form: a locally finite family of supports does not make the left products converge

The clause sits in the "Supports" bullet of §1.2, lines 131–133. Two consumer roadmaps plan to glue local homeomorphisms "over a locally finite cover" with §1.2 (HilbertCubeManifolds §1.2, HilbertSpaceManifolds §1.2), so they would rest on a false statement.

The counterexample is on `X = ℝ`. Let `h n` be the piecewise linear homeomorphism that is the identity outside `(n, n + 2)` and sends `n + 1/2` to `n + 3/2`. The sets `{x | h n x ≠ x} = (n, n + 2)` form a locally finite family. However, `f 0 (1/2) = 3/2`, and if `f (n − 1) (1/2) = n + 1/2` then `f n (1/2) = h n (n + 1/2) = n + 3/2`. So the left products send `1/2` to `n + 3/2 → ∞`: they do not converge at `1/2`, let alone become constant near it.

The exact condition for `f n` to agree with `f (n − 1)` near a point for all large `n` is that the preimages `f (n − 1) ⁻¹' {y | h n y ≠ y}` form a locally finite family. That condition alone yields only a continuous injection. For example, take the left products `f n` equal to `x ↦ −e^{−x}` on `(−∞, n]` and affine beyond `n`. Their limit maps ℝ onto `(−∞, 0)`. The inverses settle as well when the sets `{y | h n y ≠ y}` are themselves locally finite. In the compact form the clause holds trivially, because a locally finite family in a compact space has only finitely many nonempty members.

The smallest repair is to replace the second clause with:

> if the sets `{x | h n x ≠ x}` and their preimages `f (n − 1) ⁻¹' {x | h n x ≠ x}` under the earlier left products both form locally finite families (for instance, when the sets `{x | h n x ≠ x}` have pairwise disjoint closures forming a locally finite family), then the left products and their inverses are eventually constant near each point, and their limit is a homeomorphism with no smallness condition

The example on ℝ above could also be added as a Check.

## R02 (P2) — Two headline clauses can be stated at the pins and are absent from `Suggested.lean`: the convergence criterion on completely metrizable spaces, and the direction 3 ⇒ 1 of §4.2

**The convergence criterion.** The Summary's first headline (lines 14–16) is stated for completely metrizable spaces, and §1.2 gives its complete form (lines 124–130). `Suggested.lean` states only the compact metric form, `exists_bound_tendsto_leftProducts` (line 77). Its module docstring does not call the complete form unstatable. It can be stated with the cover predicates the file already imports. The following elaborates against the pinned files, with the imports and `open` lines of `Suggested.lean`:

```lean
theorem exists_cover_tendsto_leftProducts {X : Type u} [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] {𝒲 : Set (Set X)} (h𝒲 : IsOpenCoverSet 𝒲) :
    ∃ 𝒞 : List (X ≃ₜ X) → Set (Set X), (∀ l, IsOpenCoverSet (𝒞 l)) ∧
      ∀ h : ℕ → (X ≃ₜ X), (∀ n, CoverClose (𝒞 ((List.range n).map h)) (h n) id) →
        ∃ f : X ≃ₜ X, CoverClose 𝒲 f id ∧ ∀ x, Filter.Tendsto
          (fun n => (((List.range (n + 1)).map h).foldl (fun g k => g.trans k)
            (Homeomorph.refl X)) x) Filter.atTop (𝓝 (f x)) := by
  sorry
```

**The direction 3 ⇒ 1 of §4.2.** The fifth headline (lines 29–31) says that a proper surjection between ANRs is cell-like if and only if its restriction over every open subset of the target is a homotopy equivalence. The file states only the forward direction, `IsCellLikeMap.nonempty_homotopyEquiv_preimage`. The converse also elaborates. It takes the hypotheses of `isCellLikeMap_iff_isFineHomotopyEquiv` together with `∀ V : Opens Y, ∃ e : ContinuousMap.HomotopyEquiv (f ⁻¹' (V : Set Y)) V, ∀ x, (e x : Y) = f x`, and concludes `IsCellLikeMap f`.

The repair is to add both statements to `Suggested.lean`.

## R03 (P2) — The route for 2 ⇒ 1 in §1.3 (lines 170–181) retells the proof of the Proposition in Toruńczyk's 1985 Appendix step by step

A roadmap published under the project's licence may state the idea of a proof, but not reproduce a source's proof clause by clause. Compare Torunczyk1985 lines 113–121 and 138–145 with README lines 170–181. The steps come in the same order and with the same choices:

- complete metrics on both spaces, with the closed `ρ`-balls of radius 1 refining the given cover;
- the base case `id` and `{Z}`;
- the same three inductive estimates with the bounds `2⁻ⁿ`: displacement, closeness of `f` composed with the inverses, and the diameter of the images of preimages of `𝒲 n`;
- the step `f n = f (n − 1) ∘ u`;
- the map back to the source, defined from the shrinking sets by completeness;
- density of the range making the two limits mutually inverse;
- the bound 1 giving closeness.

Only the letters change (`f n` → `u n`, `u` → `v n`, `π` → `f`, `h` → `k`), together with the connecting words. The longest run of shared words is six ("closed ρ-balls of radius 1 refine").

The repair is to replace lines 170–181, up to "`𝒰`-close to `f`.", with a route in the roadmap's own words, and keep the sentences on 1 ⇒ 2 and on Theorem 1.5. For example:

> Route for 2 ⇒ 1 (Toruńczyk, *A correction of two papers concerning Hilbert manifolds*, Appendix). Fix complete metrics on `X` and `Y`, the one on `Y` chosen so that its balls of radius 1 refine `𝒰`. Apply statement 2 repeatedly, each time with covers adapted to what has already been built. Compose the resulting homeomorphisms of `X` so that three things happen: the composites converge, the maps `f` composed with their inverses converge, and the preimages of the members of ever finer covers of `Y` are carried onto ever smaller sets. Completeness gives a limit map `X → Y` and, from the shrinking sets, a map `Y → X`. These are inverse to each other because `f` has dense range. The first stays within distance 1 of `f`, so it is `𝒰`-close to `f`.

## C01 — The Summary states Bing's criterion with hypotheses that §1.3 and its sources do not have

Lines 17–20 state Bing's criterion for "a continuous surjection `f` from a completely metrizable space `X` onto a metrizable space `Y`". §1.3 (line 150) and its Lean form assume instead that `Y` is completely metrizable and that `f` has dense range. Toruńczyk's Theorem 1.5 (Torunczyk1981 line 93) and the Appendix's case (1) (Torunczyk1985 line 103) also assume completeness of the target. No cited source states the version with `Y` merely metrizable. The repair is to read "from a completely metrizable space `X` to a completely metrizable space `Y`, with dense range".

## C02 — Sections 2.1, 2.2, 3.1, 3.2, 4.1 and 4.3 carry no locator, and the References and the text do not match

None of these sections cites a source, including the Hanai–Morita–Stone headline of §2.1. Meanwhile the References list Stone 1956 and Sakai, *Geometric Aspects*, §7.1 (trivial shape), which no section cites. Bing 1952 and Daverman 1986 are listed and never cited. The Summary credits Kozlowski (line 31), who is not in the References.

The repair is to put the locators at the claims, for instance Stone's theorem for §2.1 and the §7.1 result for §3.1. Kozlowski needs a reference entry, or the name should be dropped.

## C03 — Tau Ceti already has the separable clause of §2.1 and the shrinking behind the Euclidean-ball item of §2.2

- **§2.1, bullet 3.** `IsProperMap.secondCountableTopology` (`TauCeti/Topology/Maps/Proper/SecondCountable.lean`) proves that a proper surjection preserves second countability, with no separation hypothesis. For metrizable spaces this is the separable clause of bullet 3.
- **§2.2, the ball in Euclidean space.** Three declarations supply the radial shrinking and the collapse:
  - `Topology.IsOpenEmbedding.exists_homeomorph_diam_image_lt` (`TauCeti/Topology/Homeomorph/Shrink.lean`);
  - `TauCeti.isCellularSet_closedBall` (`TauCeti/Topology/CellularSet/Basic.lean`);
  - `TauCeti.IsCellularSet.exists_collapse` (same file).

The repair is to cite these declarations in the two items and under "From Tau Ceti" (line 536 onwards), so that the separable clause is cited rather than restated.

## C04 — Two `*Needs:*` lines omit inputs their sections use

- **§2.2.** The metric-form item asserts agreement with FourManifolds §3.2's shrinkability. Yet the `*Needs:*` line of §2.2 (line 287) does not cite FourManifolds §3.2, and line 559 says that §3.2 supplies no target here. FourManifolds is on main, so citing it creates no cycle.
- **§3.1 and §4.2.** The neighbourhood characterisation of §3.1 and the step 1 ⇒ 3 of §4.2 use the fact that open subsets of ANRs are ANRs. None of the AbsoluteRetractsAndExtensors sections they cite states it; that roadmap's §3.1 attributes it to AlgebraicTopology §8.11.

The repair is to add FourManifolds §3.2 to §2.2's `*Needs:*` line and reword line 559, and to add AlgebraicTopology §8.11 to the `*Needs:*` lines of §§3.1 and 4.2.

## N01 — `Suggested.lean` imports another roadmap's module

Line 5 imports `TauCetiRoadmap.AbsoluteRetractsAndExtensors.Suggested`, but the file rule admits only Mathlib and `TauCeti.*` modules. The import supplies the ANR and cover-control predicates the headlines are stated with. The only alternative is local copies of those definitions.

## N02 — The proposed name `IsCellLike` collides with an existing Tau Ceti declaration

Tau Ceti already declares `TauCeti.IsCellLike`, for cell-like stratifications (`TauCeti/Topology/Stratification/CellLike.lean`). The name will collide once the roadmap is implemented in the `TauCeti` namespace at the homes the Conventions give; line 543 already notes that the two notions are unrelated. A distinct name, such as `IsCellLikeSpace`, would avoid the collision.

## Questions for the author

- §2.2 says that for locally compact `X` the metric form "is the shrinkability of FourManifolds §3.2". FourManifolds §3.2 speaks only of "shrinking pieces in the source metric". It does not say whether the bound is a constant or a positive function. For noncompact `X` a constant bound looks weaker than the function `ε` used here. Which definition is being compared? I could not check the agreement because the FourManifolds text leaves this open.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 near-homeomorphism, Checks | fold `\|2x−1\|`; collapse `0` on `[0,½]`; constant map of S¹ | fold vs increasing `h`: `max(1−h(½), h(½)) ≥ ½`; slope-δ PL homeomorphism at sup distance `δ/2`; constant map has non-dense image | holds | none |
| 1.1 `isNearHomeomorph_iff_forall_dist_lt` | `X = Y = ∅`; Lebesgue number δ | both sides true on ∅; `ε = δ/2` gives cover-closeness; balls give the converse | holds | none |
| 1.2 compact form, admissible ε | `h n x = x²` on `[0,1]`; general n | `ε₂ ≤ 1/144 < ¼ = max\|x²−x\|`; limit `1_{1}`; for `n ≥ 2`, `2Σ_{j≥n} ε_j ≤ D·3^{1−n} ≤ D/3` | holds (take `n ≥ 2`) | none |
| 1.2 `exists_bound_tendsto_leftProducts` | `foldl trans` on `[h0,h1]`; `X = ∅` | gives `h1 ∘ h0` (`trans` applies the second after the first); ∅ trivial | holds | none |
| 1.2 complete form | controls refining `f k(2⁻ⁿ-balls)`, `k < n` | `f n` and `f n⁻¹` uniformly Cauchy; `d(f m⁻¹(f x), x) ≤ 2·2⁻ᵏ`, so `g ∘ f = id` | holds | R02 (Lean) |
| 1.2 Supports | ℝ, `h n` supported in `(n,n+2)`, `n+½ ↦ n+3/2` | `f n(½) = n + 3/2 → ∞`; `−e^{−x}` example gives range `(−∞,0)` | fails | R01 |
| 1.3 `isNearHomeomorph_iff_bing` | `X = ∅` (dense range forces `Y = ∅`); `q:[0,2]→[0,1]` | 𝒲 = ∅ works on ∅; Check: `dist ≤ δ`, fibre diameter `δ < 2δ` | holds | none |
| 1.3 closed form | fibre in V | `W_y = Y∖fh(X∖V)` is open, contains `y`, and `(fh)⁻¹W_y ⊆ V`; converse direct | holds | none |
| 1.3 compact form | surjective vs dense range | compact + dense range ⇔ surjective; second Check: `q(h 1) = (1−δ)/(2−δ)` | holds | none |
| 1.3 route vs source | Torunczyk1985 Appendix | same steps in the same order, 6 shared words | copying | R03 |
| Summary Bing headline | hypotheses compared | Summary: `Y` metrizable, `f` surjective; §1.3 and sources: `Y` complete, dense range | mismatch | C01 |
| 1.4 `isNearHomeomorph_inverseLimit_proj` | all points; collapse maps on `[0,1]`; `z ↦ z²` | point; arc; squaring map has degree 2, so it is not a near-homeomorphism, and the limit is the solenoid; emptiness spreads to all `X n` | holds | none |
| 2.1 `metrizableSpace_of_isProperMap_surjective` | arbitrary topology on `Y`; `ℝ/ℕ`; non-surjective f | closed map with compact fibres makes `Y` T₂ (`V_i = Y∖f(X∖U_i)`); `ℝ/ℕ` is not first countable; without `hs`, false | holds | none |
| 2.1 complete metrizability, usc | `[−1,1]` collapse; vertical segments for `x > 0` | quotient ≅ ℝ; saturated nbhd of `(0,½)` holds `(x,0)` at distance ≈ ½ > ¼ | holds | none |
| 2.2 shrinkable ⇔ near-homeomorphism | inverse form; great circle in S²; two points on S¹ | `f∘h` close ⇔ `f∘h⁻¹` close; fibres of `f∘h⁻¹` are `h(f⁻¹y)`; quotients S²∨S² and a figure eight | holds | none |
| 3.1 `IsCellLike`, Checks | closed sine curve; Warsaw circle; S⁰ | `⋂ ([0,1/n]×[−1,1] ∪ graph)` of decreasing contractible sets; argument map of degree 1; a nonconstant map to S⁰ is not null-homotopic | holds | none |
| 3.1 `isCellLike_iff_forall_nullhomotopic_inclusion` | both directions | ⇒: open `U ⊇ K` is an ANR; ⇐: extend over a nbhd (ANE), compose with the null-homotopic inclusion | holds | C04 |
| 3.1 `IsCellLike.isAbsoluteRetract` | id of K | id null-homotopic ⇒ contractible ⇒ AR (AbsoluteRetractsAndExtensors §1.3) | holds | none |
| 3.2 `IsCellLikeMap`, Checks | sine-curve projection; `ℝ×ℝ→ℝ`; fold | fibres `{0}×[−1,1]` and points; not proper; fold fibre over 0 is one point, the others two | holds | none |
| 3.2 transfer to and from `Y` | connected, separable | closed map with connected fibres onto connected `Y` has connected `X`; perfect preimage Lindelöf, hence separable | holds | none |
| 4.1 `IsFineHomotopyEquiv`, Checks | `[0,1]×S¹→S¹`; inclusion at height 0 | section and fibre homotopy; `(θ,1)` at distance 1 from the image, so not close for covers by sets of diameter < 1 | holds | none |
| 4.1 near-homeomorphism ⇒ fine | `G(x,t) = h⁻¹(H(x,t))` | f-image of each track lies in `st(U′,𝒱) ⊆ U`; only the target needs to be an ANR | holds | none |
| 4.1 `IsFineHomotopyEquiv.isAbsoluteNeighborhoodRetract` | universes | same universe as Hanner's theorem (`Y : Type u`); `𝒰`-domination by `X` | holds | none |
| 4.2 `isCellLikeMap_iff_isFineHomotopyEquiv` | `[0,2]→[0,1]` collapse; great-circle collapse | over `(0,1]`: `x ↦ x−1`; over `[0,½)`: `[0,3/2)`; H₂ rank 1 vs 2 | holds | none |
| 4.2 2 ⇒ 1, 3 ⇒ 1 | cover `{V, Y∖{y}}`; local contractibility | tracks of the fibre stay in `f⁻¹V ⊆ U`; the inclusion `f⁻¹V′ → f⁻¹V` factors through `V′ → V` | holds | R02 (Lean) |
| 4.2 relative lifting | `ψ₀` on closed A | `gφ\|A = gfψ₀ ≃ ψ₀` by an `f⁻¹𝒰`-homotopy; Borsuk extension; two homotopies after star-refinement | holds | none |
| 4.3 `isCellLikeMap_mappingCylinder_proj` | `f = id`; `S⁰ → pt`; empty fibre | fibre is the cone on `f⁻¹y` (Tau Ceti glues `(1,x)` to `f x`); `M_id ≅ I×Y`; cone on S⁰ is an arc with two-point fibres | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbsoluteRetractsAndExtensors §2.1 | yes (this PR) | yes | star-refinements exist |
| 1.2 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | covers, closeness |
| 1.3 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | comparison with metrics |
| 2.1 (prose) | FourManifolds §3.2 | yes (main) | yes | owns the locally compact API |
| 2.2 | AbsoluteRetractsAndExtensors §2.1 | yes | yes | continuous `ε` from covers |
| 2.2 (prose) | FourManifolds §3.2 | yes (main) | definition imprecise | Question; C04 |
| 3.1 | AbsoluteRetractsAndExtensors §§1.1, 1.2, 1.3, 2.2 | yes | yes, except open subsets of ANRs | C04 |
| 4.1 | AbsoluteRetractsAndExtensors §§2.1, 2.3, 3.2, 5.1 | yes | yes | Hanner domination, control of homotopy density |
| 4.2 | AbsoluteRetractsAndExtensors §§2.2, 2.3, 2.4, 3.2, 3.3 | yes | yes, except open subsets of ANRs | C04 |
| 4.3 | AbsoluteRetractsAndExtensors §3.4 | yes | yes | mapping cylinders, compact and locally compact forms |
| Scope | GeometricTopology §2.2 | yes (main) | yes | cellular decompositions |

Downstream use: Toruńczyk's approximation theorem (HilbertCubeManifolds §3.1), 6 clauses: Q-manifold → HilbertCubeManifolds §1.1; locally compact separable → Mathlib; ANR → AbsoluteRetractsAndExtensors Conventions; disjoint cells → HilbertCubeManifolds §2.1; cell-like map → §3.2 `IsCellLikeMap`; near-homeomorphism → §1.1 `IsNearHomeomorph`. Route: §2.2 and §4.2 including lifting. The consumer's Lean statement elaborates against these.

Downstream use: stability `M × Q → M` (HilbertCubeManifolds §1.2, HilbertSpaceManifolds §1.2), 3 clauses: near-homeomorphism → §1.1; gluing over a locally finite cover → §1.2 "Supports" (false, R01); Bing alternative → §1.3.

Downstream use: homeomorphism extension in `Q` and in `ℕ → ℝ` (HilbertCubeAndZSets), 2 clauses: compact form → §1.2 and Lean; compacta in `ℕ → ℝ` → §1.2 complete form (README only, R02).

Overlap check: read TopologicalManifolds, MetrizationTheorems, PeanoContinuaAndHahnMazurkiewicz, WhiteheadTorsionAndSCobordism, DiffeomorphismGroupsOfThreeManifolds (open), and FourManifolds and GeometricTopology (main). One object is shared: the decomposition-space API and Bing's criterion for locally compact metrizable spaces, owned by FourManifolds §3.2 on main. This roadmap owns the completely metrizable and arbitrary metrizable forms, which the earlier roadmap cannot cite, and its Scope section states the boundary. WhiteheadTorsionAndSCobordism §4.2 uses Chapman's theorem without owning its notions. Ownership was searched by object across all open heads and main.

- Locators checked against the text: Torunczyk1981 Thm 1.5 and Remark 1.6 (lines 88–125); Torunczyk1985 Appendix Proposition, case (1) (lines 92–121); Torunczyk1978 6.1 and 6.4 (lines 452–514); Haver's result from the publisher's abstract; van Mill's three section titles from the publisher's contents.
- Library declarations opened at the pins: every Mathlib name in the supplier contracts exists (`exists_embedding_l_infty` needs second countability, which compact metrizable spaces have); in Tau Ceti, the mapping cylinder file, `IsProperMap.secondCountableTopology`, the shrinking and cellular-set files, and `TauCeti.IsCellLike`.
- Cross-roadmap citations resolved: 11 AbsoluteRetractsAndExtensors sections at this head; FourManifolds §3.2, GeometricTopology §2.2 and AlgebraicTopology §8.11 on main.
- Dependency check output: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`. The automatic import check is real (N01); the targeted build passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else. I put `#check @` for all 19 declarations in one scratch file and compared each elaborated type with the README; nothing changed. The compact-metric theorems rebind `X`, `Y` and carry no stray `TopologicalSpace` instance. The two R02 probes elaborate.
- One-tactic probe, decided by reading: none of the 14 theorems restates a definition or closes from the library in one step.

Source independence: 8 passages compared with 4 sources (Toruńczyk 1981, 1985, 1978; Haver's abstract), one of them follows its source clause by clause (R03); largest share Torunczyk1981, 4 of 17 locators; contents compared with Torunczyk1981 (§§1–6) and with van Mill 1989 (publisher's contents, Chapters 6–7): independent.

Research link: Layers 1–4 are the tools of Toruńczyk's characterisations of ℓ²-manifolds and of Hilbert space (Toruńczyk 1978, 1981, corrected 1985), and of cell-like approximation between ANRs (Haver 1975; Lacher 1977). This rests on the README's motivation and on Torunczyk1981 §§1–2, where Theorem 1.5 is applied to prove Proposition 2.1.

Scope: mainstream mathematics — headline sources: Toruńczyk, Fund. Math. 111 (1981), 125 (1985), 101 (1978); Haver, Pacific J. Math. 58 (1975); Brown, Proc. AMS 11 (1960); Stone, Proc. AMS 7 (1956). Fundamenta venues read from the scans, Haver from the publisher's page, Brown and Stone from their AMS DOIs; no source by the pull request's author.

## Not verifiable

- van Mill 1989, Chapter 6 ("Constructing New Homeomorphisms from Old", "Inverse Limits") and Chapter 7 ("Cell-Like Maps and Fine Homotopy Equivalences"), cited in §§1.2, 1.4 and 4.2: a paywalled publisher's book; only the section titles were confirmed, from the publisher's contents.
- Brown 1960 (§1.4), Lacher 1977 (§4.2) and Stone 1956 (References): the AMS host refused the sources service.
- Haver 1975, Theorem (§4.2): Project Euclid blocked the fetch; I read only the abstract on the publisher's page (closed UV^∞ maps between separable ANRs are fine homotopy equivalences).
- Sakai, *Topology of Infinite-Dimensional Manifolds*, §§1.15 and 2.7, and *Geometric Aspects of General Topology*, §§7.1, 7.4 and 7.7 (§§1.3, 4.2, Scope): paywalled Springer books.
- Bing 1952, Daverman 1986, Edwards 1978: listed without a locator in the body; not fetched.

## Source issues

- none

## For the human reviewers

- none
