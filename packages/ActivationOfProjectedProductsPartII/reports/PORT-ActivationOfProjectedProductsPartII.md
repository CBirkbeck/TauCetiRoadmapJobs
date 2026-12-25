# PORT-ActivationOfProjectedProductsPartII

- **Branch:** `roadmap/activation-of-projected-products-part-ii`, from `cf2e14b` (main with the two supplier additions to ConvexAnalysisAndDuality, applied before the port).
- **Head commit:** `29bf8e526` "ActivationOfProjectedProductsPartII: roadmap (README, Suggested.lean, metadata)" (the roadmap commit amended by the repair below). It adds `TauCetiRoadmap/ActivationOfProjectedProductsPartII/{README.md,Suggested.lean,metadata.toml}` and touches nothing else.
- **Build** (`lake build TauCetiRoadmap.ActivationOfProjectedProductsPartII.Suggested`, run on the committed head): `Build completed successfully (3248 jobs).`
  - Warnings: 1, `TauCetiRoadmap/ActivationOfProjectedProductsPartII/Suggested.lean:51:8: declaration uses 'sorry'` (the headline `polyhedralCone_sandwich`).
- **Gate:** `gate ActivationOfProjectedProductsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This roadmap serves three results that the source collection's formal assemblies reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

Those assemblies take as one field of their data the *activation inequality*, a lower bound on the entropy of sums of sector projections of products of signals. ActivationOfProjectedProductsPartIII, ActivationOfProjectedProductsPartIV and ActivationOfProjectedProductsPartV prove it, under the world rules, for every studio whose costs carry a bank arena at an embedding of the field into ℂ_2. This roadmap, Part II of the ActivationOfProjectedProducts family, states the inequality and builds the angular calculus beneath it, for every number field, scene, costs and kit, with no estate and no world rules. It has four layers:
- **Stations.** Booths, solo prices and offers on a station, and sector types of maps. Capacity: a map of type K has H_x(f) ≤ mass(K)·log #range(f). The pivot: f is known wherever f + g is known, when a nonzero face separates the type sectors of f and g.
- **Studios.** Studios, typed signals, realms with transparency and agreement, and the soundness of free deductions.
- **Polyhedral cones and the angular projection.** The sandwich for polyhedral cones with a positive form, which `Suggested.lean` states against Mathlib's `PointedCone.DualFG`. Splits of sectors. The angular projection with its algebra, refinement, products, the triple crossing and the resolution of a typed signal over an apart cover.
- **Activation.** Activation problems with scalar and matrix certificates, the activation inequality as a property of a studio, and the bridge from typed inputs to fresh pads and projected outputs.

The same branch adds two sections at the end of ConvexAnalysisAndDuality Layer 1, which carry the sandwich and the splits:
- §1.5, Fourier–Motzkin elimination along a finite-dimensional factor;
- §1.6, the cuts of a convex body by finitely many hyperplanes.

## Roadmaps this one depends on that are still pull requests

- PressureLawsAndTaggedPackets
- PressureLawsAndTaggedPacketsPartII
- PressureLawsAndTaggedPacketsPartIV. Its pull request also adds LowRankRandomizedAndTensorApproximation §3.6, which the route of 1.3 and "Compared only" name, so that section is cited through a supplier that is already a dependency (see "Only an open revision defines" below).
- ArithmeticTensorProductFormula
- ArithmeticTensorProductFormulaPartX
- ActivationOfProjectedProductsPartIII

ActivationOfProjectedProducts (Part I) is neither on main nor an open pull request. It is a board design (accepted review, head 103f10e) and stands earlier in the merge order. Its sections are cited in the text, in the four Dependencies paragraphs and in `### From TauCetiRoadmap.ActivationOfProjectedProducts`, not on `*Needs:*` lines (see Unresolved).

ConvexAnalysisAndDuality is on main. Its §§1.5 and 1.6 come from this branch's commit `cf2e14b`.

## What moved from the Lean to the README

Nothing. `Suggested.lean` is the package's file, unchanged. It states one headline, `polyhedralCone_sandwich` (README 3.10(e)). Its module docstring names the headlines that cannot be stated at the pins, each with the carrier it lacks:
- capacity 1.3(b), (d);
- the pivot 1.5(c);
- the sandwich for sectors 3.10(c);
- the angular projection 3.12(d) and the resolution 3.13(c);
- the activation inequality 4.15(c).

It has no API lemmas, no examples, no sorry'd data, no `set_option` and no `lemma`. Its imports are `Mathlib.Basic.Real.Basic`, `Mathlib.Geometry.Convex.Cone.DualFinite` and `Mathlib.LinearAlgebra.FiniteDimensional.Defs`, all of which exist at the pinned Mathlib (9a422c5).

I grepped Tau Ceti (f98bd9c) for carriers of the other headlines (sectors, reels, stations, booths, studios, realms, kits) and found none. So the docstring's list of headlines that cannot be stated still holds.

## Supplier replacements and duplication removals

- **Supplier replacements:** none needed. The two supplier additions are ConvexAnalysisAndDuality §§1.5 and 1.6 (commit `cf2e14b`). The port re-points the `*Needs:*` lines of 3.10 and 3.11 to those ids: they had read "ConvexAnalysisAndDuality Layer 1 (its section on …)".
- **The third planned addition:** the facts on fresh sector stations for all costs stay in this roadmap as 1.18, with the sentence saying they belong in PressureLawsAndTaggedPacketsPartIV Layer 5. That roadmap is still a pull request.
- **Duplication removals:** none. I swept by object with `roadmaps grep` over main and the open heads, for:
  - the angular projection;
  - solo prices;
  - the sandwich;
  - Fourier–Motzkin elimination;
  - scalar certificates;
  - fresh sector stations;
  - realms;
  - proj_J;
  - typed signals.
- **What the sweep found:**
  - ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartIV cite this roadmap and restate none of it.
  - PressureLawsAndTaggedPacketsPartIV §5.11 is the desk form of the fresh sector station for a kit with an estate, a different statement from 1.18.
  - ActivationOfProjectedProductsPartIII §2.18 owns chunks and fleets, and 4.14(d) cites it.
  - SimultaneousFeasibilityOfPricesPartIII's `Typed(α, x)` is a machine's predicate on grid shapes, another object.
  - BoundedConicHulls' "proper-cone sandwich" is an unrelated result on conic hulls.
  - The "angular projection" hits on main (GeometricTopology, HilbertTransformAndLittlewoodPaleyTheory, TypeCotype, DirichletPadicLFunctions) are other objects.
  - Mathlib and Tau Ceti have no sandwich lemma for polyhedral cones. Tau Ceti `Geometry/Convex/Cone/*` gives Farkas, Minkowski–Weyl, chambers and saturation, which 3.10 already cites as Known routes.
- **Naming:** no declaration of `Suggested.lean` has the qualified name of a declaration in another roadmap.

## Changes made in the port, with each fix

Every other line of `packages/ActivationOfProjectedProductsPartII/README.md` was ported unchanged. The package README already had the required order: Summary, Conventions, Layers 1–4, Downstream consumers, Scope and ownership, Exact supplier contracts, References.

1. **3.10 `*Needs:*`:** "ConvexAnalysisAndDuality Layer 1 (its section on Fourier–Motzkin elimination)" → "ConvexAnalysisAndDuality §1.5". The unit is now on the branch under that id.
2. **3.11 `*Needs:*`:** "ConvexAnalysisAndDuality Layer 1 (its section on cuts of a convex body by hyperplanes)" → "ConvexAnalysisAndDuality §1.6".
3. **Downstream consumers** (review REV-PKG C03):
   - SimultaneousArithmeticRealizationPartII is now named among the roadmaps that use this one. At its head (31ebd7a) its `### From TauCetiRoadmap.ActivationOfProjectedProductsPartII` and its Scope cite §§1.1, 1.2, 2.6, 2.8, 2.9, 3.12, 3.13 and 4.14–4.16.
   - The planned-use clause now reads "4.15 (Part V)" instead of "(Parts II and V)".
   - 3.10 is not in that list: the review had named it, but the head does not cite it.
4. **Downstream consumers, Part I sentence.** It read "ActivationOfProjectedProducts names 4.15(c) as the family's headline". It now reads "ActivationOfProjectedProducts names this roadmap as the one that states the activation inequality, the family's headline (4.15(c))".
   - Why: Part I's design Summary says that ActivationOfProjectedProductsPartII states the activation inequality, but it nowhere cites "4.15(c)". The old sentence claimed a citation Part I does not make.
5. **Conventions, Numbering.** It read "The other parts of the family and the roadmaps that use this one cite its sections as §1–§17". It now reads "The roadmaps that use this one cite its sections either by their ids or as §1–§17".
   - Why: ActivationOfProjectedProductsPartV and SimultaneousArithmeticRealizationPartII/PartIV cite full ids (`§4.16(e)`), while board targets cite `§15(c)`. The old sentence was false for the roadmaps that already cite this one.
6. **References, OAI26lib** (review N01): the folder list gains EllipticRank/LEX, for ER/LEX/Rename.lean cited in 1.2(c). The other two files the review named (ER/Apex/Wind/Angular.lean, ER/Apex/Wind/Fresh.lean) lie under EllipticRank/Apex, which was already listed.
7. **Layer 1 `### Dependencies`, last sentence** (repair of the worker's citation-form check). It read "1.2(c) uses the renamings of ActivationOfProjectedProducts §2.4(h), and 1.3(d) the identity of slopes of ActivationOfProjectedProducts §1.2(a)." It now reads "1.2(c) uses the renamings of ActivationOfProjectedProducts §2.4(h); 1.3(d) uses the identity of slopes of ActivationOfProjectedProducts §1.2(a)."
   - Why: 1.3(d) is this roadmap's own clause, not a section of ActivationOfProjectedProducts. Listed after "ActivationOfProjectedProducts §2.4(h), and", the content repository's reader could take it as Part I's 1.3 and drop it, since this roadmap has a §1.3. It now opens its own clause after a semicolon, like the four clauses before it. The check's suggested `§§2.4(h), and 1.3` would have made it a citation of Part I's §1.3, which is wrong.
   - Nothing else changed: README.md is otherwise as before, and Suggested.lean and metadata.toml are untouched. The edges are the same: 1.2 → ActivationOfProjectedProducts §2.4 and 1.3 → ActivationOfProjectedProducts §1.2.

`Suggested.lean` and `metadata.toml` are the package's files, unchanged:
- `metadata.toml` reads `topic = "math.NT"` and `core = true`.
- Core is right: the roadmap builds convex geometry and an entropy calculus over number fields, in the number-theory programme. ActivationOfProjectedProductsPartIII has the same two lines at its head.

## The accepting review's remarks

- **C01 (Part I off the `*Needs:*` lines):** not applied. Its condition, "when Part I is readable in the roadmap repository", is not met: Part I is a board design, not on main and not an open pull request. A `*Needs:*` citation of it would give UNRESOLVED lines in the section check. The four Dependencies paragraphs list its ids clause by clause, and the dependency check reads those edges (Part I is earlier in the merge order; depcheck is clean). When Part I reaches the roadmap repository, the eleven lines the review names (1.2, 1.3, 2.6, 2.7, 2.8, 2.9, 3.11, 3.12, 3.13, 4.15, 4.16) take its ids back, and the last sentence of "The family" in the Conventions goes.
- **C02 (two adders of ConvexAnalysisAndDuality §1.5):** recorded; no edit. The open pull request of SimultaneousFeasibilityOfPricesPartII (head 2c424ca) adds "### 1.5 Alternatives for convex sets" at the end of the same layer, and this branch adds §1.5 (elimination) and §1.6 (cuts). The second to merge renumbers its addition and its citations. If that revision merges first, the units here become §§1.6 and 1.7, and these citations follow:
  - `*Needs:*` of 3.10 and 3.11;
  - the routes of 3.10(a) and 3.11(a);
  - the Layer 3 Dependencies paragraph;
  - Downstream consumers;
  - Scope and ownership;
  - `### From Tau Ceti` and `### From TauCetiRoadmap.ConvexAnalysisAndDuality`;
  - the docstring of `polyhedralCone_sandwich`.
- **C03:** applied (change 3).
- **N01:** applied (change 6).
- **N02** (the route of the elimination unit in ConvexAnalysisAndDuality): not applied. It is a change to another roadmap's folder, which the port does not edit. The note: `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq` needs only some topology that makes the rows continuous, for instance the discrete one. It is left for whoever next revises that unit.

## Unresolved

- C01 and C02, as above.
- The review's questions for human reviewers stand:
  - the sequencing of Part I;
  - the licence of openai/math (Apache-2.0, recorded in `packages/ActivationOfProjectedProductsPartII/sources.toml`);
  - Zie95, which nobody has read (paywalled; one chapter-level citation in 3.10, no headline).
- `sources.toml` is not part of the roadmap folder. Review N01 asked for three files in its OAI26lib locator; the port carried that remark into the README's References instead, and the manifest is unchanged.

## Signatures

I wrote one scratch file importing the built module and Mathlib, with `#check @TauCetiRoadmap.ActivationOfProjectedProductsPartII.polyhedralCone_sandwich` and `#check` of the Mathlib names the README cites that a name grep could not settle (`Submodule.FG.map`, `abs_sub_abs_le_abs_sub`, `Nat.floor`), and elaborated it once.

- The elaborated type of `polyhedralCone_sandwich` is `∀ {V} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V] {X Y Z : PointedCone ℝ V}, X.DualFG id → Y.DualFG id → Z.DualFG id → ∀ ℓ, (∀ p ∈ X, p ≠ 0 → 0 < ℓ p) → (∀ q ∈ Y, q ≠ 0 → 0 < ℓ q) → ∀ a b c, (∀ p ∈ X, ∀ q ∈ Y, p + q ∈ Z → ℓ (p + q) = 1 → c (p + q) ≤ a p + b q) → ∃ f, (∀ p ∈ X, f p ≤ a p) ∧ (∀ q ∈ Y, f q ≤ b q) ∧ ∀ r ∈ Z, c r ≤ f r`. This is README 3.10(e) exactly. The file has no section `variable`s; every binder is in the signature. Nothing changed.
- The Mathlib names exist with the meanings the README gives them.
- The Tau Ceti names exist in Tau Ceti's source at the pin:
  - `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep` (Analysis/Convex/Polyhedron/Projection.lean);
  - `TauCeti.exists_nonneg_mul_le_iff` (Analysis/Convex/FourierMotzkin.lean);
  - `PointedCone.fg_iff_dualFG` (Geometry/Convex/Cone/MinkowskiWeyl.lean);
  - `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq` (Geometry/Convex/Cone/Farkas.lean);
  - `TauCeti.Convex.signCell` and its four lemmas (Analysis/Convex/Polyhedron/SignCell/Basic.lean).

  Their oleans are not built in this checkout, so they were checked by name in the source, not elaborated.

## Dependency check

    depcheck: 131 roadmaps, 630 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ArithmeticTensorProductFormula (#7719 at ad5954d); ActivationOfProjectedProductsPartIII (#8480 at 872a870)
    sections: 0 finding(s) against aae12c333e2d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Supplier citations

The port changes the `*Needs:*` lines of 3.10 and 3.11. I also re-read every other supplier citation on a `*Needs:*` line, at the heads named above (the same heads the accepting review read) or on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.10 | ConvexAnalysisAndDuality §1.5 | yes (branch, `cf2e14b`) | yes: the projection along a finite-dimensional factor by nonnegative combinations vanishing on {0} × B, continuous when the rows are; images and sums of polyhedral cones in finite dimension | changed by the port; id shared with an open revision (C02) |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (a) cone(K) = {p : f(p) ≤ 0 for every face f} | |
| 3.11 | ConvexAnalysisAndDuality §1.6 | yes (branch) | yes: interiors of the pieces and the cover by the pieces with interior, for P closed convex with interior, used at P = K, m = 1 | changed by the port |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.6 and 1.9 | yes | yes: scenes; reads, tests, exact tests; setups, desks, H_x and e_x | |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes: sites, steps, mixes; configurations; the cost class with flavours cold and fin(v) | |
| 1.1, 1.2, 1.3 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: Roll.cold_zero, Stock.price_push, Stock.scale; products of ready reels are ready; the desk of a ready reel; 5.10(e) width limit, (f) charts | |
| 1.1 | ArithmeticTensorProductFormulaPartX §2.4 | yes | yes: sites of a scene, steps and mixes | |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: copy, `[x valid, a an apartment, s ⊆ r finite, s nonempty, x holding f at site_a(p) for p ∈ s]` | |
| 1.3, 1.4 | ArithmeticTensorProductFormula §§1.1 and 1.3 | yes | yes: w(S) = √(2π)·∫ max⟨g, x⟩ dγ; 1.3(a) w({x, y}) = ‖x − y‖ and √(2π)·∫⟨g, x⟩⁺ dγ = ‖x‖ | |
| 1.3 | PressureLawsAndTaggedPackets §§1.7 and 1.9 | yes | yes: ent_c; H_x | |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (d) for H ≥ 0 continuous and positively homogeneous of degree 1 | max(f, 0) qualifies |
| 1.18, 2.6 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: ht_nonneg, ht_prod; 5.10(f) weight(normals K) = mass(K) for every cutting set A; 5.11 the fresh sector reel promoted to a ready reel | |
| 1.18, 2.6 | PressureLawsAndTaggedPackets §1.1; PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: scenes; costs over (S, K) | |
| 2.7 | PressureLawsAndTaggedPackets §§1.6–1.9 | yes | yes: exact tests, Q_c, the flow laws, ports of a mode | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes: 1.1(c) Q(v, s + x, t shifted by x) = Q(v, s, t); 2.3(a) the flow of the setup of every kit satisfies the flow laws | |
| 4.14 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes: chunks (l, m, n), Wet(R, q) with 0 < q ≤ 1/100, 4q, n ≤ q²l, l(α + β) ≤ mβ, payoff (1 − 20q)·Σ R(x_ij), fleets | |
| 4.14, 4.15, 4.16 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: sectors, mass, dens; e and ht of products; the fresh sector station | |

## Ownership against open work and overlaps

- **Ownership:** checked against main, the board packages and the 133 open roadmap heads listed for this job, by object (the duplication sweep above).
  - This roadmap owns booths, sector types, studios, realms, the angular projection, activation problems and certificates, and the polyhedral-cone sandwich. No other roadmap or package states them.
  - Owners elsewhere, cited here: PressureLawsAndTaggedPacketsPartIV for sectors and fresh sector stations in desk form, ActivationOfProjectedProductsPartIII for chunks, and ConvexAnalysisAndDuality for the two convex-geometry sections.
- **Overlaps** (from the job's overlap list, each checked):
  - No other open pull request changes this roadmap, and no open pull request drops an id this README cites.
  - **Only an open revision defines:** LowRankRandomizedAndTensorApproximation §3.6, "The width increment along a polyhedral cone". It is added by the pull request of PressureLawsAndTaggedPacketsPartIV (head 9924448), already a dependency. It is named only in the route of 1.3 and in "Compared only", not on a `*Needs:*` line. The worker names it in the merge-order paragraph.
  - **ConvexAnalysisAndDuality §1.5:** now defined on this branch. The same id is added by SimultaneousFeasibilityOfPricesPartII's revision, and by the packages SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII. The second to merge renumbers its addition and its citations.
  - **Closest roadmaps** (ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPricesPartIII, SimultaneousArithmeticRealizationPartIV): each either cites this roadmap for what it uses or owns other objects. No object has two owners.

## Adversarial pass

The port changed no statement, so the pass recomputes the witnesses of every section and checks the changed text.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, angular measure d = 1 | K = [−1, 1], [0, 1] | ∫(1/2)(1 + s²)^(−3/2) = [s/(2√(1+s²))]: 1/√2 = 0.707107 (numerical 0.7071068), 1/(2√2) = 0.353553 | agrees with PressureLawsAndTaggedPacketsPartIV §5.10, Checks (c₁ = 1/2) | none |
| Conventions, sides | e_∗; f = m₁ − m_∗ | e_∗(dir s) = 1 > 0: side(e_∗) = ∅, side(−e_∗) = all; s − 1 ≤ 0 ⇔ s ≤ 1 | as stated | none |
| 1.1 Check, sign of offers | z = 0, u and w good | q(u) ≤ q(u + w) ≤ q(u) + c ⇒ c ≥ 0 | holds | none |
| 1.2 Check, sign of types | fresh station on [−1, 1], two labels, face e_∗ | solo(id, e_∗) = e(x) = 0.707107·0.693147 = 0.490129 > 0, e_∗ ≥ 0 on K | the opposite sign would exclude the identity | none |
| 1.3 Check, tilted face | K = [−1, 1], p = m₁ | ∫₀¹ s·(1/2)(1 + s²)^(−3/2) ds = (1 − 1/√2)/2 = 0.146447 (numerical 0.1464466) ≤ 2‖p̂‖ = 2 | holds | none |
| 1.4(b) | f = m₁ − m_∗ (s − 1 ≤ 0 on K), g = e_∗; f = c·e_∗ with c > 0, g = 0; f = 0 | ‖f̂‖·rise = √2·0.146447 = 0.207107 ≤ 2; c·c·0.707107 > 0 = 2‖ĝ‖²; 0 ≤ 2‖ĝ‖² | holds; fails without f ≤ 0 on K, as the Check says | none |
| 1.4(b) scalar step | (A, B) = (−1, 3), (−3, 1), (0, 0) | max(A + B, 0) vs \|A + B\| + \|A − B\| + 2A: 2 ≤ 2 + 4 − 2 = 4; 0 ≤ 2 + 4 − 6 = 0; 0 ≤ 0 | holds | none |
| 1.4(b) norms | (x − n)² + (y − n)² ≥ 0, x² + y² = 2n² + 2‖ĝ‖² | ⇒ 2n(x + y) ≤ 4n² + 2‖ĝ‖² ⇒ n(x + y − 2n) ≤ ‖ĝ‖² | route closes | none |
| 1.5(c), r ≠ 0 | ℤ/2, f = g = id, K = L = [−1, 1], r = 0 | f + g = 0 known everywhere; solo(id, e_∗) = 0.490129 > 0 | fails at r = 0, as the Check says | none |
| 1.18 | ι empty; K = [−1, 1] with #A = 2; a redundant form f ≤ 0 on K added | e = log #A; e = 0.707107·0.693147 = 0.490129, not log 2 = 0.693147; chamber int cone(K) ∩ {f < 0} = int cone(K), since a nonzero form ≤ 0 on a cone is < 0 at its interior points | holds | none |
| 2.6(c) Check | K = [−1, 1] split by m₁, m = 2 | 2·0.353553·0.693147 = 0.490129 = mass(K)·log 2 | equality, as stated | none |
| 2.7(a) | d = 0, d = 1 | solo(f, 0) = 0; solo(id, e_∗) = e(x) > 0 | d ≤ 0 cannot be widened | none |
| 3.10(e) `polyhedralCone_sandwich` | V = 0; V = ℝ, X = Y = Z = [0, ∞), ℓ = id, (a, b, c) = (2, 3, 1); V = ℝ², X = cone(e₁), Y = cone(e₂), Z = cone(e₁ + e₂), ℓ = x + y | V = 0: hypothesis vacuous (ℓ(0) = 0 ≠ 1), f = 0 works; ℝ: hypothesis p + q ≤ 2p + 3q at p + q = 1 holds, f = t·id with 1 ≤ t ≤ 2; ℝ²: hypothesis c₁ + c₂ ≤ a₁ + b₂ (at p = q = 1/2), f = (a₁, b₂) gives c₁ + c₂ ≤ f₁ + f₂ | holds in each | none |
| 3.10(e), ℓ positive on X | V = ℝ, X = Z = ℝ, Y = 0, ℓ = a = id, b = c = 0 | hypothesis 0 ≤ 1 at p = 1; f ≤ id on ℝ forces f = id, c ≤ f on ℝ forces f = 0 | fails without positivity, as the Check says | none |
| 3.10(e), Z needs no positivity | V = ℝ, X = Y = [0, ∞), Z = ℝ, ℓ = id, a = b = c = id | hypothesis 1 ≤ p + q = 1; f = id: f ≤ a, f ≤ b, c ≤ f on ℝ | holds; no hypothesis on Z is missing | none |
| 3.10(e) route | (0, −1) ∉ bad: ℓ(p + q) = 0 or λ > 0 | ℓ(p + q) = 0 ⇒ ℓ(p) = ℓ(q) = 0 ⇒ p = q = 0, giving 0 ≤ −1, false; λ > 0: scaling by 1/λ gives a(p) + b(q) − c(p + q) ≥ 0 > −1; bad contains (p, a(p)) [q = 0, m = p], (q, b(q)), (−r, −c(r)) [p = q = 0] | route closes | none |
| 3.10(c) on ι empty | faces a·e_∗, b·e_∗, c·e_∗ | hypothesis at p + q = 1 ⇔ c ≤ min(a, b); f = min(a, b)·e_∗ | holds; c > min(a, b) has no face between | none |
| 3.10(d) | disjoint X, Y | p, q ∈ cone(X) ⇒ p + q ∈ cone(X); at level 1 its slope is in X ∩ Y = ∅ | hypothesis of (c) vacuous | none |
| 3.11(a) | K = [−1, 1]; f = m₁ − 2m_∗, 2m_∗ − m₁, m₁, 0, 3e_∗; ι empty | s − 2 ∈ [−3, −1] (all); 2 − s ∈ [1, 3] (none); split [−1, 0], [0, 1]; f = 0 all only; 3e_∗ ≡ 3 > 0 (none, no split); ι empty: f∘dir constant | exactly one in each case | none |
| 3.12 Checks | K = [−1, −1/2], J = [1/2, 1]; K = [−1, 1], J = [0, 1] | m_∗/2 − m₁ at dir s: 1/2 − s ∈ [1, 3/2] (none), the other faces all, trim 0 in any order; −m₁ splits K into [0, 1], [−1, 0], then s − 1 ≤ 0 on [0, 1] (all) | as stated | none |
| 3.13 Checks | R₁ = [−1, 0], R₂ = [0, 1]; R₁ = R₂ = K; facing pairs | interiors (−1, 0), (0, 1) disjoint; (−1, 1) ∩ (−1, 1) ≠ ∅, so not apart; dir(1/2) ∈ int cone[−1, 1] ∩ cone[0, 2], dir(−1/2) ∈ cone[−2, 0] | as stated | none |
| 4.14(e) | w = 2, n = 2, z = 0.3; w ≤ 0 | knots −1/2, 1/2; \|±1/2\| + 1/2 = 1 = w/2; tangent(1/2, 0.3) = 0.05, tangent(−1/2, 0.3) = −0.55; for w ≤ 0 the strict clauses are vacuous | holds | none |
| 4.14 Exponents | dim Mom = d + 1; d = 0 | (R_y/R_x)^(d+2)/t^(d+1) → (R_y/R_x)²/t | as stated | none |
| 4.15 Checks | a = b = 1/4, k = 2; b − a = 1/(2k); no edges, c ≤ 0 | factor 1, loss 4 + 4 = 8; factor 0; left ≤ 0 ≤ (2k + 1/a)(xCap + yCap − H) | holds | none |
| 4.16(c) Check | ι empty, R, I, X singletons, k = 3 | xCap = 3·log 2·D/Z = 2.079442·D/Z = log 8·D/Z | as stated | none |
| Summary, end goal | completed L-function Λ(E, s) of E over ℚ | functional equation s ↦ 2 − s, centre 1, so the central line is Re s = 1 | as stated | none |
| Conventions, Numbering (changed) | citations of this roadmap at the heads of ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIV, and in board targets | heads: only full ids (`§4.16(e)`, `§1.1(b)`); board targets: `§15(c)` (6 times), `§14` (5 times) | the old sentence was false for the heads; the new one covers both forms | Numbering reworded |
| Downstream, SimultaneousArithmeticRealizationPartII (changed) | its head 31ebd7a: contract subsection and Scope | §§1.1, 1.2, 2.6, 2.8, 2.9, 3.12, 3.13, 4.14–4.16; no 3.10 | sentence states exactly these | C03 applied |
| Downstream, Part I sentence (changed) | Part I design Summary (head 103f10e) | "ActivationOfProjectedProductsPartII states it", no "4.15(c)" | old sentence claimed a citation Part I does not make | reworded |

## Beyond the filed text

This port adds nothing beyond the filed text except the corrected sentences above:
- the Numbering convention;
- the consumer lines for SimultaneousArithmeticRealizationPartII and Part I;
- the References folder list.

What the package added beyond the filed text stays as the package's reports list it:
- 3.10(e) with its Lean statement;
- 3.12(e), 3.13(e) and 4.16(f);
- section 1.18 as the own section for the three facts on fresh sector stations;
- the affine form in the elimination unit;
- the Checks, including "A repeated index" of 3.13;
- the supplier sections added to the `*Needs:*` lines of 1.1, 1.18, 2.6 and 2.7;
- Zie95 as a source of 3.10.

## Doubts about the filed text

None new. The package's doubt stands: the filed second addition to ConvexAnalysisAndDuality (cuts) asks for P closed, though the conclusion holds for every convex P with nonempty interior. The unit keeps "closed" as filed.

## Filed text

| filed section | where in the roadmap | state |
| --- | --- | --- |
| Scope (the family, its chain, the layers) | Summary; Downstream consumers; guide to the layers | reworded. The filed numbers of the other parts follow those texts to the ids they have now: ActivationOfProjectedProductsPartIII §3.16; ActivationOfProjectedProductsPartIV §§1.1(d), 2.8(b), 3.9, 3.13(b), 4.17; ActivationOfProjectedProductsPartV §§1.4, 1.5(e), 2.9(d), 3.14(c), (d); ArithmeticTensorProductFormulaPartX §2.5 for the filed "ATPF-X §5" in the chain |
| Statuses | Conventions; each section's *Status* | same; the closing sentence is reworded (no hypothesis on costs, kit or field) |
| Owned elsewhere | Scope and ownership; Exact supplier contracts; Conventions | cited, each filed citation followed to the id its text has now: PressureLawsAndTaggedPackets §§1.1, 1.6–1.9, 2.1 for the filed PL §§2, 3(a), 4; PressureLawsAndTaggedPacketsPartII §§1.1–1.3 for PL-II §§2–3; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2, 2.3(a), 5.10, 5.11 for PL-IV §§1, 2, 3(a), 10, 11; ArithmeticTensorProductFormula §§1.1, 1.3 for ATPF §1; ArithmeticTensorProductFormulaPartX §2.4 for ATPF-X §5; ActivationOfProjectedProducts §§1.1–5.12 for Part I §§1–12, in text, Dependencies and contracts, off the `*Needs:*` lines (Unresolved, C01) |
| Notation | Conventions | reworded; the rig is this roadmap's name, defined as filed |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; the filed "addition to LowRankRandomizedAndTensorApproximation §3.1" follows that text to the id it has now, §3.6, added by the pull request of PressureLawsAndTaggedPacketsPartIV |
| §4 (with Check) | 1.4 | same |
| §5 | 1.5 | same |
| §6 | 2.6, with the first sentence of (c) as 1.18 | reworded; moved (1.18) |
| §7 | 2.7 | reworded |
| §8 | 2.8 | same |
| §9 | 2.9 | same |
| §10 | 3.10 | reworded; (e) added beside (c) and stated in `Suggested.lean` |
| §10, addition "to CAD §1.3" (Fourier–Motzkin elimination) | ConvexAnalysisAndDuality §1.5, cited on the `*Needs:*` line of 3.10 | moved: the board placed it as a new section at the end of ConvexAnalysisAndDuality Layer 1, under §1.5 (that roadmap's §1.3 is Minkowski–Weyl); statement as filed; the citation follows it there |
| §10, second addition "to CAD §1.3" (cuts) | ConvexAnalysisAndDuality §1.6, cited on the `*Needs:*` line of 3.11 | moved, as above, under §1.6; statement as filed ("closed" kept; Doubts) |
| §11 | 3.11 | reworded; the route of (a) goes through ConvexAnalysisAndDuality §1.6, and the direct Mathlib route is kept |
| §12 | 3.12 | corrected: RT-ActivationOfProjectedProductsPartII~1b/F01. §12(b) was filed as "origin(x) is a fixed choice of a sector on which x is typed when one exists (an arbitrary sector otherwise)". It now reads the same, with the choice made as a function of {K : Typed(K, x)} alone, so that origin(x∘π) = origin(x). (e) added |
| §13 | 3.13 | reworded: (c) "apart if R_i and R_j have disjoint interiors whenever i ≠ j", the reading of the filed source's `Apart` (RT-ActivationOfProjectedProductsPartII~2b/C01); (e) added |
| §14 | 4.14 | reworded; (d) cited: ActivationOfProjectedProductsPartIII §2.18, which states the filed chunks, slots, entries, Wet with 0 < q ≤ 1/100, the scalar case with 4q, the matrix case with n ≤ q²l and l(α + β) ≤ mβ, the payoff (1 − 20q)·Σ R(x_ij) and fleets, with no difference from the filed wording |
| §15 (with Check) | 4.15 | reworded; Check kept |
| §16 | 4.16 | reworded; (f) added beside (d) |
| §17 | 4.17 | reworded; locators by printed number and page |
| Why it matters | Summary, end goal and chain | reworded. The end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) opens the Summary as filed. The sentence on what "the tree" lacks is not carried, being a claim about all roadmaps |
| Known sources | References | reworded; Zie95 added; EllipticRank/LEX added to the OAI26lib folder list in this port |


Pull request: #8982 (roadmap/activation-of-projected-products-part-ii at 29bf8e5)
