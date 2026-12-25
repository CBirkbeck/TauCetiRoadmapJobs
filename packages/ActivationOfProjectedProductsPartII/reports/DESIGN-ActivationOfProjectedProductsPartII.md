# Design report: DESIGN-ActivationOfProjectedProductsPartII

Files written: `packages/ActivationOfProjectedProductsPartII/design/README.md`, `packages/ActivationOfProjectedProductsPartII/design/plan.json`, `packages/ActivationOfProjectedProductsPartII/sources.toml` (updated), and this report.

## What the design covers

Part II of the five-part ActivationOfProjectedProducts family, in four layers whose section ids keep the filed numbers as minor ids (the triage's G1 scheme; 17 sections):

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Booths and sector types on stations | 1.1–1.5 | booths, q_b, solo prices, offers; sector types and their transport; copying, rise and capacity; Gaussian bounds on the rise; the pivot |
| 2 Studios, typed signals and free deductions | 2.6–2.9 | studios, E.lex, galleries, typed signals, fresh and pad stations; vertical comparison and enabled splits; realms, transparency, agreement; soundness of free deductions |
| 3 Polyhedral cones, splits and the angular projection | 3.10–3.13 | polyhedral cones, hull, sandwich (and a general sandwich); splits and slices; pieces, paths, the angular projection; refinement, products, partitions, the triple crossing |
| 4 Activation problems, certificates and the activation inequality | 4.14–4.17 | problems, scalar and matrix certificates, chunks, knots; the activation inequality as a property of a studio; cheap signals, open stations, pads, beams, outputs; comparison with the manuscript |

The Summary opens with the end goal of the filed "Why it matters" (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), names the roadmaps between (Parts III–V of this family), and then says what this part builds. Four headline statements are given with hypotheses: capacity, the pivot, the sandwich for polyhedral cones, and the angular projection with its partition law.

Plan: `validate_plan` returns `[]`; `design_summary` gives "4 layers, 17 targets, 30 tests, 3 gaps (3 for suppliers)".

## Inputs read

- The filed text (whole), the triage (`target.md`) and its report.
- Suppliers at their heads or on main:
  - PressureLawsAndTaggedPackets (#7656, 4300cfd): 1.1, 1.6–1.9, 2.1, Conventions.
  - PressureLawsAndTaggedPacketsPartII (#8410, fa88cf9): Conventions, 1.1–1.3.
  - ArithmeticTensorProductFormula (#7719, f8019b2): 1.1, 1.3.
  - ArithmeticTensorProductFormulaPartX (#8408, 23f50cc): Conventions, 2.4–2.5.
  - PressureLawsAndTaggedPacketsPartIV, the accepted design on the board (`packages/PressureLawsAndTaggedPacketsPartIV/design/README.md`, review accepted 2026-12-23): Conventions, 1.1, 2.2, 2.3, 5.10, 5.11, Scope.
  - ActivationOfProjectedProducts (Part I): its triage only (`packages/ActivationOfProjectedProducts/target.md`), which fixes its recommended ids.
  - On main: ConvexAnalysisAndDuality (Conventions, Layer 1, 2.4), LowRankRandomizedAndTensorApproximation 3.1, ScatteringDiagrams 1.1, TensorProductCombinatorics 1.3, TuttePolynomialAndArrangements 3.1, TateShafarevichFiniteness (exists on main).
- The library (OAI26lib, commit 25d68c0), read through the sources service without the manifest: all 38 files named in the filed Source lines (ANG/Raw/*, ANG/*, Apex/ACT/*, Apex/Shape, Apex/Spirit, Gate/Drum/*, DT/Gaussian), the Wind files they use (Sector, Angular, Chart, Faces, Fresh), and the DeskTheory files named in the T2 routes (Meter, Roll, Push, Run, Kit, Clock, ReelIso, ReelProduct, Pi, Chase, Capital, Aperture, Flight, Family, Symmetry, LEX/Rename). Each T2 locator now names declarations found in those files (e.g. Lab.meter_majorant, Roll.collapse, Iso.price, Roll.price_prod, Reel.price_pi, Kit.ent_eq, Roll.record_free, Stock.promote_e, Roll.e_prod).
- The manuscript OAI26TSF (cached extraction): every locator of 4.17 and of References was checked, and the running heads of pp. 186, 203 and 387 confirm printed page = page position (OAI26TSF lines 9204, 10084, 19288). Witnesses: §8.3 line 9139; Definition 8.24 line 9254; Definition 8.25 line 9291; Definitions 8.26–8.28 lines 9367, 9388, 9398; triple crossing lemma ending line 9466 (p. 191 begins at line 9461); Definition 8.41 line 10089; Proposition 8.43 line 10117; Definition 8.61 line 11061; Assumption 8.62 line 11094; Theorem 14.1 line 19329.
- Pinned Mathlib (9a422c5) and Tau Ceti (f98bd9c): every backticked name was found at the pin (list under "Library names").

## Supplier citations kept off the Needs lines

Two suppliers that the filed text cites throughout are neither on main nor in a content pull request:
- PressureLawsAndTaggedPacketsPartIV, an accepted design, in the merge order at line 537, with no pull request;
- ActivationOfProjectedProducts (Part I), a triage only, in neither the merge order nor a pull request.

A scratch README tested both citation forms. The section check gave:

```
UNRESOLVED: …README.md:15: ActivationOfProjectedProducts §1.1: no roadmap has that name
UNRESOLVED: …README.md:15: PressureLawsAndTaggedPacketsPartIV §5.10: no roadmap has that name
UNRESOLVED: …README.md:21: ActivationOfProjectedProducts §3.8: no roadmap has that name
UNRESOLVED: …README.md:21: PressureLawsAndTaggedPacketsPartIV §5.11: no roadmap has that name
```

Line 15 used the bare form (`PressureLawsAndTaggedPacketsPartIV 5.10`) and line 21 the signed form; both are refused. The same names in prose and in `### Dependencies` paragraphs gave 0 findings, and the dependency check gave 0 problems.

So the design cites both roadmaps by section in the text, in the Dependencies paragraphs of every layer, in Scope and in the supplier contracts, and keeps them off the `*Needs:*` lines. Moving their content down was not an option: Part I is the whole letter supply and PL-IV owns reels, stations, kits and sectors (the filed text lists both under "Owned elsewhere and not restated"). **Action for the maintainer:** when either roadmap has a content pull request, add its ids to the Needs lines (the Dependencies paragraphs already list them per section), and place this roadmap after ActivationOfProjectedProducts and PressureLawsAndTaggedPacketsPartIV in the merge order.

Part I's ids are the ones its triage recommends (minor id = the filed number: 1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.11, 5.12). Its design must keep them, or the citations here move with it. PL-IV's ids are those of its accepted design (1.1, 2.2, 2.3, 5.10, 5.11).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention here(d·e_∗) = core(d) | d = 1, d = 0 | Riesz vector of e_∗ is the unit vector at ∗; site (1, a(0)) = (1, 0) = core(1); d = 0 gives core(0) = site 0 | holds | witness in Conventions |
| Convention side(f) | f = e_∗; f = m₁ − m_∗ (d = 1) | e_∗(dir s) = 1 > 0 so side(e_∗) = ∅; s − 1 ≤ 0 ⇔ s ≤ 1 | holds | witness in Conventions |
| Angular measure, d = 1 | K = [−1, 1], [0, 1] | density (1/2)(1 + s²)^(−3/2); masses 1/√2 ≈ 0.707107 and 1/(2√2) ≈ 0.353553 | agrees with PL-IV 5.10 Checks | witness in Conventions |
| 1.1(a) q_b | u not good | the limit is defined by `Filter.limUnder` only; the library's lemmas all assume good u | statements restricted to good u | Junk-values convention |
| 1.1(b) homogeneity | s = 0 | solo(f, 0) = 0 = price_cold(record(core 0, f)), and tap(f, 0) is offered at 0 by the rule at the site 0 | consistent | Check added |
| 1.1(c) offers | z = 0, u good | c ≥ q(u + w) − q(u) ≥ 0; with ≥ in the definition every c ≤ 0 would be an offer price | sign convention pinned | Check added |
| 1.1(b) booth inequality | s → 0 | (1 − s)q + s·c₀ + solo(f, r) → q + solo(f, r); s·solo(f, r/s) = solo(f, r) | holds | none |
| 1.2 type, sign | fresh station of [−1, 1], two labels | solo(id, e_∗) = e = (1/√2)·log 2 ≈ 0.490129 > 0, e_∗ ≥ 0 on K | flipped definition fails for id | Check added |
| 1.2(b) constants | constant f | every configuration holds a constant at every site, so tap is offered at 0 | every type | Check added |
| 1.3(a) | U = V; U = {0}, V = {0, p} | h_V − h_U = 0 (price 0); max(p, 0) (gives (b)) | holds | Check added |
| 1.3(d) rise | K = [−1, 1]; p = e_∗, −e_∗, m₁ | 0.707107; 0; (1 − 1/√2)/2 ≈ 0.146447 | below 2‖p̂‖ = 2 | Checks added |
| 1.4(b) pointwise inequality | (A, B) = (−1, 3), (−1, −3), (−1, 0), (0, B) | 2 ≤ 4; 0 ≤ 4; 0 ≤ 0; max(B, 0) ≤ 2|B| | holds; case proof in the route | none |
| 1.4(b) | f = m₁ − m_∗, g = e_∗, K = [−1, 1]; f = c·e_∗ (c > 0), g = 0 | √2·0.146447 ≈ 0.207107 ≤ 2; c²·mass(K) > 0 = 2‖ĝ‖² | holds; fails without f ≤ 0 on K | Checks added |
| 1.4 algebra | general | (x − n)² + (y − n)² = 4n² + 2‖ĝ‖² − 2n(x + y) ≥ 0 | n(x + y − 2n) ≤ ‖ĝ‖² | none |
| 1.5(c) pivot | r = 0, f = g = id into ℤ/2 on a station with e > 0 | f + g = 0 known; solo(id, e_∗) = e > 0, so f not known at e_∗ | r ≠ 0 is needed | Check added |
| 1.5(a) | s = 1/2 between 0 and e_∗ | price H/2 from mixing = solo(f, e_∗/2) by homogeneity | consistent | Check added |
| 2.6(c) pads | split of [−1, 1] by m₁, m = 2 | e(pad) = 2·(1/(2√2))·log 2 ≈ 0.490129 = mass(K)·log 2 | equality case of the inequality | Check added |
| 2.6(c) fresh station | ι empty | mass 1, e = log #A, height 0 | agrees with PL §2.3's fresh desk | Check added |
| 2.6(c) wording | — | the filed wording used K for both the number field and the sector | clash | number field renamed F in (c) |
| 2.6(c) / 2.7(c) / 3.11 | dependency order | filed §6(c) and §7(c) use splits defined in §11, which needs §§6–8 | cycle 2.6 ↔ 3.11 | definition of a split moved to Conventions |
| 2.7(a) | d = 1 | solo(id, e_∗) = H(id) > 0 | clause d ≤ 0 cannot be extended | Check added |
| 2.7(b) | X = 0 | Y + 0 = Y | equality | Check added; kit and chart made explicit |
| 2.8 | constants c | x − (x + c) = −c is constant, so transparent | x ≡ x + c | Check added |
| 2.9 | Y = X | appending Y to Y at fee 0 | reflexive | Check added |
| 3.10(a) | a = 0; B = 0 | {x : x ∈ s} = s; projection of s ⊆ A × 0 is s | holds | none |
| 3.10(b) hull | [−2, −1] and [1, 2] | slope of r₁dir(s₁) + r₂dir(s₂) is (r₁s₁ + r₂s₂)/(r₁ + r₂); hull [−2, 2]; union not convex | the hull is the convex hull | sentence and Check added |
| 3.10(c) sandwich | ι empty: faces a·e_∗, b·e_∗, c·e_∗ | hypothesis ⇔ c ≤ min(a, b); f = min(a, b)·e_∗ | holds; fails for c > min(a, b) | Check added |
| 3.10(e) general sandwich | V = ℝ, X = Z = ℝ, Y = {0}, ℓ = id, a = id, b = c = 0 | hypothesis 0 ≤ 1 holds; f ≤ a on ℝ forces f = id, c ≤ f on ℝ forces f = 0 | positivity of ℓ on X, Y is needed; (0, −1) ∈ bad via p = −1 | hypothesis kept; Check added |
| 3.10(e) on Mom | p = r·dir(s), r > 0 | p_∗ = r > 0 | ℓ = e_∗ is positive on nonzero cone points, so (c) follows | none |
| 3.10(d) | disjoint X, Y | a sum of points of cone(X) at level 1 has slope in X, never in Y | hypothesis of (c) vacuous | none |
| 3.11(a) trichotomy | K = [−1, 1]: f = m₁ − 2m_∗, 2m_∗ − m₁, m₁, 0; ι empty | s − 2 < 0 (all); 2 − s > 0 (none); split [−1, 0], [0, 1]; f = 0 all, not none; ι empty: f∘dir constant | exactly one in each case | Check added |
| 3.11(a) route via the cut addition | g₁ = f∘dir constant | f = c·e_∗; c ≤ 0 all, c > 0 none | constant case handled separately | route written |
| 3.11(c) | K compact | max over K of P(t)(dir s) exists | holds | none |
| 3.12(d) | x on [−1, −1/2], J = [1/2, 1]; x on [−1, 1], J = [0, 1] | first face 1/2 − s ≥ 1 on K → none → 0 in every order; first face −m₁ splits K → L(x) | holds | Checks added (origin(x) = K) |
| 3.12(e), 3.13(e) choices | two type sectors; two orders of J's faces | the triage claimed order-independence "by the same clause"; that clause gives independence of the type sector only. Order-independence needs the refinement 3.13(a) with the family {J} | both hold | (e) clauses added with routes |
| 3.13(a) facing | [0, 1] vs [−1, 1], [−3, −2]; [−1, 1] vs [0, 2] | inside; cones disjoint; neither | holds | Check added |
| 3.13(c) | R₁ = [−1, 0], R₂ = [0, 1], x on R₂ | first term transparent (disjoint interiors), second ≡ x | holds | Check added |
| 4.14(e) knots | w = 2, n = 2; n = 1; w < 0 | knots ±1/2, |±1/2| + 1/2 = 1 = w/2; tangent(1/2, 0.3) = 0.05 > tangent(−1/2, 0.3) = −0.55; n = 1 knot 0; strict bounds vacuous for w ≤ 0 | holds; n ≥ 1 is needed (Fin 0 empty) | Check added |
| 4.14(b) | I empty | claim 0; valid whenever A has the range | holds | Check added |
| 4.14(c) exponents | library dim ι = #Option ι = d + 1 | (R_y/R_x)^(dim+1)/t^dim = (R_y/R_x)^(d+2)/t^(d+1) | filed exponents correct | Check added |
| 4.14(d) | n = 0 | no x-slots; payoff 0; service clause vacuous | holds | Check added |
| 4.15(c) | no edges; a = b = 1/4, k = 2; b − a = 1/(2k) | LHS ≤ 0 ≤ RHS; factor 1, loss coefficient 8; factor 0; 1/a needs a > 0, which Ready gives | holds | filed Check kept, constants Check added |
| 4.16(c) | ι empty, singletons, k = 3 | xCap = 3·log 2·D/Z = log 8·D/Z = rate of the fresh station with ℤ/8 | consistent | Check added |
| 4.16(f) | m = 2^k, B = ℤ/2, φ = value 0/1; m = 1 | recovers (d); over ℤ/1 every signal is 0 | consistent | clause added |
| CAD §1.5 (elimination) | A = B = ℝ, F₁ = y − x, F₂ = −y | projection {x ≥ 0}; FM row F₁ + F₂ = −x, coefficients ≥ 0, vanishing on {0} × ℝ | holds; B = 0 gives G = F; n = 0 gives all of A | none |
| CAD §1.6 (cuts) | P = [−1, 1]: g = x; g = x − 5; g = 0 | pieces [−1, 0], [0, 1]; P and ∅ with int formula (−1, 1); g = 0: both pieces P, interiors meet | nonconstancy is needed | Check written in the contract |

Context: each statement's standing hypotheses sit in its sentence: good configurations for q_b; the chart a for types; f ≤ 0 on K in 1.4(b); m ≥ 1 for ℤ/m; n ≥ 1 for knots; a > 0 in Ready.

Duplication by object, against the pins:
- Tau Ceti has the elimination of one nonnegative parameter from continuous affine inequalities on every real topological vector space, with explicit rows: `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq` and `TauCeti.IsConvexPolyhedron.sweep`, in `Analysis/Convex/FourierMotzkin.lean` and `Analysis/Convex/Polyhedron/Projection.lean`. The triage and the filed text missed it.
  - The elimination addition (ConvexAnalysisAndDuality §1.5) now routes through it: a free parameter is two such sweeps.
  - The addition keeps what Tau Ceti does not state: the free parameter, the finite-dimensional factor, the cone form with nonnegative combinations vanishing on {0} × B, and the corollaries on images and sums.
- Mathlib `PointedCone.DualFG` is the finite-dimensional notion of polyhedral cone; 3.10 says so.
- Tau Ceti `TauCeti.Convex.signCell` is the case P = V of the cuts addition; the contract says so.

## Notions moved down from later roadmaps

None.
- The three facts on fresh sector stations for all costs belong in PressureLawsAndTaggedPacketsPartIV Layer 5. That roadmap is earlier in the order, but its accepted design states only the desk form for a kit with an estate (its 5.11). They are stated here in 2.6(c), as filed, with the sentence saying where they belong. They are recorded as the gap `fresh-sector-stations-all-costs`, with this roadmap as supplier.
- Nothing of Part I is restated.

## Gaps

| Slug | Supplier | Section | Needed by |
| --- | --- | --- | --- |
| fourier-motzkin-elimination | ConvexAnalysisAndDuality | Layer 1: convex sets and cones (new §1.5) | 3.10 |
| cuts-of-convex-bodies-by-hyperplanes | ConvexAnalysisAndDuality | Layer 1: convex sets and cones (new §1.6) | 3.11 (and Part V's meshing) |
| fresh-sector-stations-all-costs | ActivationOfProjectedProductsPartII | Layer 2 (2.6(c)); belongs in PressureLawsAndTaggedPacketsPartIV Layer 5 | 2.6, 4.16 |

The two ConvexAnalysisAndDuality units are written out in full under "Exact supplier contracts".
- Their ids are the next free ones on main (§1.5, §1.6). The triage of SimultaneousFeasibilityOfPrices (Part I) also recommends §1.5 for its own Layer 1 addition, and neither design is accepted yet. Whichever package lands second takes the next free id.
- On the Needs lines they are cited in the layer form ("ConvexAnalysisAndDuality Layer 1 (convex sets and cones, the section this roadmap adds on …)"), and elsewhere by exact id.
- `roadmaps resolve` lists the exact ids as not on main, which is expected for planned additions.

## Proposed additions and Part IIs for other roadmaps

- **PressureLawsAndTaggedPacketsPartIV, a "calculus of reels" clause in 2.2.** The T2 routes of 1.1(a)–(b), 1.2(c), 1.3(d), 2.6, 2.7 and 4.16(c) use laws of reels and stations that its design's API states only in part. Still missing there:
  - price_cold ≥ 0, and price_cold(T + scale_0 U) = price_cold(T);
  - prices along isomorphisms of reels, and on products and finite products;
  - e of products, and heights of finite products;
  - records at core(d) for d ≤ 0 being free;
  - the rig as a product of desks, renamings as isomorphisms.

  Stated there, they would serve Parts I–II of this family and SimultaneousArithmeticRealization alike. Following the triage's G3, they are kept here as named library steps, not targets.
- **PressureLawsAndTaggedPacketsPartIV 5.11 for all costs.** The general form of 2.6(c), with no kit, estate or world rules. If that roadmap states it, 2.6(c) becomes a citation.
- **ActivationOfProjectedProductsPartV §7 (meshing a sector).** Its triage asks whether this part states a geometric meshing lemma. It does not: 3.13(a) is a refinement principle for typed signals, so Part V keeps §7 as its own.

## Ownership and overlaps

- `roadmaps overlaps ActivationOfProjectedProductsPartII`: "no roadmap ActivationOfProjectedProductsPartII on main or in an open roadmap pull request". There is nothing to check against open revisions.
- `roadmaps grep` (README only, with the mega pull requests filtered) found these, none of them a second owner:
  - "angular projection": only GeometricTopology's covering of the circle, a homonym;
  - "activation inequality", "typed signal", "transparent signal": no match;
  - "sector type": a homonym in RealVariableHarmonicAnalysis;
  - "Fourier–Motzkin": TensorProductCombinatorics §1.3 (rational adapters), ScatteringDiagrams (through Ziegler), IntegerHullsAndChvatalGomoryCuts (pointing to TensorProductCombinatorics), LatticePointEnumeration (prose);
  - "polyhedral cone": toric and other unrelated uses.
- Board: the consumers (Parts III–V, SimultaneousArithmeticRealization I–V, ObstructionToMixing I–III, InterpolationAtRetainedPlaces III–V) are triage-only. Their mappings of this part's filed numbers to ids agree with the ids here.
- No declaration of a future `Suggested.lean` is named with a fully qualified name of a readable roadmap. The plan's proposed names are local (PolyCone.sandwich, slice_trichotomy, …).

## Library names

Every backticked name was checked at the pin:
- Mathlib (9a422c5): `Filter.limUnder` (Topology/Defs/Filter.lean), `le_of_tendsto_of_tendsto`, `ProbabilityTheory.stdGaussian`, `MeasureTheory.integral_mono_of_nonneg`, `parallelogram_law_with_norm`, `Module.finBasis`, `ContinuousLinearMap`, `IsCompact`, `PointedCone.DualFG`, `Submodule.FG.map`, `Convex.closure_interior_eq_closure_of_nonempty_interior`, `InnerProductSpace.toDual`, `Nat.floor`, `abs_sub_abs_le_abs_sub` (additive form of `mabs_div_mabs_le_mabs_div`).
- Tau Ceti (f98bd9c): `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron`, `TauCeti.IsConvexPolyhedron.sweep`, `PointedCone.fg_iff_dualFG`, `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`, `TauCeti.Convex.signCell`, `TauCeti.Convex.isOpen_signCell`, `TauCeti.Convex.closure_signCell`, `TauCeti.Convex.iUnion_signCell`, `TauCeti.Convex.signCell_disjoint`.

The README backticks no name of its own: there is no `Suggested.lean` at this stage. The Conventions bullet "Formal statements" says which sections it will state: 3.10(a), 3.10(e), 3.11(a) and 4.14(e).

`roadmaps resolve` output:

```
- 34: PressureLawsAndTaggedPacketsPartIV §5.10: no roadmap PressureLawsAndTaggedPacketsPartIV on main or in an open pull request
- 44: ActivationOfProjectedProducts §1.1: no roadmap ActivationOfProjectedProducts on main or in an open pull request
- 337: ConvexAnalysisAndDuality §1.5: ConvexAnalysisAndDuality has no 1.5 (checked main, #5447, #7833)
- 369: ConvexAnalysisAndDuality §1.6: ConvexAnalysisAndDuality has no 1.6 (checked main, #5447, #7833)
## Lean names found nowhere
None.
```

The first two are the board-only suppliers above; the last two are the planned additions.

## Sources

- OAI26TSF and OAI26lib: certified (author-page). Their `cited_for` lists now hold this README's section ids, and their version notes are shortened.
- Zie95 (Ziegler, *Lectures on Polytopes*, GTM 152, 1995): fetched through the service; DOI 10.1007/978-1-4613-8431-1 resolves only to the paywalled publisher, so it is recorded `uncertified`.
  - It is cited at the chapter level, Lecture 1 (Fourier–Motzkin elimination), the chapter that ScatteringDiagrams on main cites for the same fact.
  - It serves 3.10 and the elimination addition, so that classical elimination is not cited to the machine-written library alone.
- `sources check`: 0 problems.
- No text was unreadable, so no `needs-references.toml` was written.
- New with the source collection: everything specific to stations, booths, typed signals, realms, the angular projection and the certificates. Classical and cited as such: Fourier–Motzkin elimination (Zie95), and the facts that 1.4 takes from ArithmeticTensorProductFormula and Mathlib.

## Dependency check

```
candidate: ActivationOfProjectedProductsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
depcheck: 107 roadmaps, 487 edges, 0 problem(s)
```

The roadmap count drifts between runs as the index of open heads refreshes (106 and 107 on two runs minutes apart); the edges and problems did not change.

There is no UPWARD and no CYCLE line. The check places this roadmap after ArithmeticTensorProductFormulaPartX (line 566), which is after PressureLawsAndTaggedPacketsPartIV (537). ActivationOfProjectedProducts must also come first (see above).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at fa88cf9); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Suspicious text

None. No filed field, issue, library file or supplier README contained an instruction addressed to the agent.

## Beyond the filed text

- Added targets, each with the filed statement kept beside it:
  - 3.10(e), the sandwich for polyhedral cones of a finite-dimensional space with a positive form; (c) is its case (triage G6);
  - 3.12(e), independence of the projection from the choice of origin(x);
  - 3.13(e), independence from the order of J's faces (triage G7; the route through 3.13(a) is written here);
  - 4.16(f), beams over every modulus m and every map of the multiplier alphabet into ℤ/m (triage G8).
- 3.10(b) adds that the hull's slope set is the convex hull of K ∪ L.
- Conventions:
  - witnesses for vertical faces, sides, boxes and the angular measure;
  - the definition of a split, moved from 3.11 to break a 2.6 ↔ 3.11 cycle;
  - the choices made in definitions;
  - the homonyms, including scene charts against environment charts;
  - the plan of the formal statements.
- Checks beyond the two filed ones (§§4, 15): those listed in the adversarial table.
- Known lines: Tau Ceti's one-parameter elimination, Minkowski–Weyl, affine Farkas and sign cells; Mathlib `PointedCone.DualFG`.
- The source Zie95.
- In the supplier contracts: the full units of the two additions (the elimination routed through Tau Ceti, a Check for the cuts), and the PL-IV 2.2 API items cited for the reel laws.

## Doubts about the filed text

None about the truth of a filed statement. Every statement was checked against the library file it names; the declarations state the filed clauses with the filed hypotheses (in particular Spirit.lean, Cert.lean, Hop.lean, Shape.lean, Knot.lean, Pivot.lean, Rise.lean, Pads.lean, Balance.lean, Slice.lean, Crossing.lean). Three remarks:
1. **A forward reference.** Filed §6(c) and §7(c) use splits "(§11)", while §11 needs §§6–8. Read as needs, that is a cycle. The definition of a split now sits in Conventions; 3.11(a) keeps the trichotomy.
2. **A claim of the triage, corrected in the design.** The triage (G7) says the projection's independence of the order of faces follows "by the same clause" of §12(d). That clause gives independence of the type sector only. Independence of the order is proved in 3.13(e) through the refinement 3.13(a).
3. **A Known line.** Filed §10 says that ScatteringDiagrams and ConvexAnalysisAndDuality do not state the elimination. That is still true of those roadmaps. Tau Ceti, however, now has the one-parameter step, which the README cites.

## Filed text

| Filed section | Where | Treatment |
| --- | --- | --- |
| Scope (the family, the chain, the layers) | Summary; Downstream consumers (the chain, in the family's numbering); layer guide | reworded |
| Statuses (T1, T2, "proved in the collection's Lean development") | Conventions; each section's *Status* | same |
| Owned elsewhere | Scope and ownership; Exact supplier contracts; Conventions. PL §2 → PressureLawsAndTaggedPackets §§1.6–1.7, PL §3(a) → §1.9, PL §4 → §2.1; PL-II §§2–3 → PressureLawsAndTaggedPacketsPartII §§1.2–1.3; PL-IV §1, §2, §3(a), §10, §11 → its 1.1, 2.2, 2.3(a), 5.10, 5.11; ATPF §1 → ArithmeticTensorProductFormula §§1.1, 1.3; ATPF-X §5 → ArithmeticTensorProductFormulaPartX §2.4 (sites, core; owner PressureLawsAndTaggedPacketsPartII §1.1) and §2.5; Part I §n → ActivationOfProjectedProducts §k.n | cited: those sections. PL-IV and Part I are cited in prose, Dependencies and contracts only (see above) |
| Notation | Conventions | reworded ("height" of a lab is called its anchor, PL-IV's word, to avoid the station height) |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; the LowRankRandomizedAndTensorApproximation addition carried in the route as PL-IV's |
| §4 (with Check) | 1.4 | same; Check kept, one added |
| §5 | 1.5 | same |
| §6 | 2.6 | reworded; in (c) the number field is F; the split's definition is in Conventions |
| §7 | 2.7 | reworded; (b) names the kit and chart |
| §8 | 2.8 | same |
| §9 | 2.9 | same |
| §10 | 3.10 | reworded; (e) added beside (c) |
| §10 Needs: addition "to CAD §1.3" (Fourier–Motzkin elimination) | ConvexAnalysisAndDuality §1.5 (planned addition at the end of Layer 1) | moved: placed as a new section after 1.4 (it is not Minkowski–Weyl), statement as filed, route through Tau Ceti's step |
| §10 Needs: second addition to CAD §1.3 (cuts) | ConvexAnalysisAndDuality §1.6 (planned addition) | moved: new section after §1.5, statement and route as filed |
| §11 | 3.11 | reworded; route of (a) through the cuts addition, as the filed Needs lists it, with the direct Mathlib route kept |
| §12 | 3.12 | reworded; (e) added |
| §13 | 3.13 | reworded; (e) added |
| §14 | 4.14 | reworded |
| §15 (with Check) | 4.15 | reworded; Check kept; the route's pointers to Parts IV–V in prose by the family's numbering |
| §16 | 4.16 | reworded; (f) added beside (d) |
| §17 | 4.17 | reworded; locators by printed number and page instead of lines of build/main.tex |
| Why it matters | Summary (end goal and chain) | reworded; the sentence on what "the tree" lacks is not carried, being a claim about all roadmaps |
| Known sources | References; sources.toml | reworded; Zie95 added |
