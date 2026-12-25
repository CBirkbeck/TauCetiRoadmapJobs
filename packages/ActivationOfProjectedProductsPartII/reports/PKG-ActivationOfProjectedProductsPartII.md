# Package report: PKG-ActivationOfProjectedProductsPartII

Files written:
- `packages/ActivationOfProjectedProductsPartII/README.md`
- `packages/ActivationOfProjectedProductsPartII/Suggested.lean`
- `packages/ActivationOfProjectedProductsPartII/metadata.toml` (`topic = "math.NT"`, `core = true`, as Part III of the family and TateShafarevichFiniteness have it; the roadmap is mathematics: convex geometry and an entropy calculus over number fields)
- `packages/ActivationOfProjectedProductsPartII/sources.toml` (the `cited_for` of Zie95 is now `["3.10"]`: the elimination unit added to ConvexAnalysisAndDuality cites no source)
- `packages/ActivationOfProjectedProductsPartII/additions.json` and four files under `packages/ActivationOfProjectedProductsPartII/additions/`
- this report

`design/plan.json` is unchanged: no `gaps` entry turned out to be stated already.

The README is the accepted design, written into the package shape. It changes only what this report lists. Every target, Check and worked example of the design stays, and no section id or clause letter changed.

## Headline theorems

| Headline | README | Status at the pins |
| --- | --- | --- |
| The sandwich for polyhedral cones of a finite-dimensional real space with a positive form | 3.10(e) | **stated**: `TauCetiRoadmap.ActivationOfProjectedProductsPartII.polyhedralCone_sandwich`. Its polyhedral cones are Mathlib `PointedCone.DualFG` for the pairing `LinearMap.id : Module.Dual ℝ V →ₗ[ℝ] Module.Dual ℝ V`, the pairing Tau Ceti's `PointedCone.fg_iff_dualFG` uses. |
| The sandwich for sectors | 3.10(c) | not statable: sectors and their cones are carriers of PressureLawsAndTaggedPacketsPartIV §5.10, absent from Mathlib and Tau Ceti. It is the case ℓ = e_∗ of the stated theorem. |
| Capacity: H_x(f) ≤ mass(K)·log #range(f), and solo_x(f, p) ≤ rise_K(p)·log #range(f), for f of type K | 1.3(b), (d) | not statable: needs reels, prices at a flavour and stations (PressureLawsAndTaggedPacketsPartIV §2.2), configurations and costs (PressureLawsAndTaggedPacketsPartII §§1.2–1.3), and sectors with the angular measure (PressureLawsAndTaggedPacketsPartIV §5.10). |
| The pivot | 1.5(c) | not statable: booths and offers on a station, on the same carriers. |
| The angular projection, and the resolution x ≡ Σ proj_(R_i)(x) over an apart cover | 3.12(d), 3.13(c) | not statable: signals on the symbol space of an environment, charts and galleries (ActivationOfProjectedProducts §§1.1–1.2), with realms and agreement built on them. |
| The activation inequality as a property of a studio | 4.15(c) | not statable: traces, feet and the entropy at a foot (ActivationOfProjectedProducts §§3.6–3.8, 4.11), besides the carriers above. |

The module docstring of `Suggested.lean` names each unstatable headline and what it lacks. Following note N01 of the accepting review, the closure properties of 3.10(a), the trichotomy 3.11(a) and the knots of 4.14(e) are not in the Lean file. They are API facts or elementary arithmetic, not headlines, and they stay in the README.

## What the README could not support

- **ActivationOfProjectedProducts (Part I) on the `*Needs:*` lines.** Part I is a board design (review "needs changes"). It is in no merge order and has no content pull request. On a `*Needs:*` line, its citations give 27 `UNRESOLVED … no roadmap has that name` lines, which block a package. So, as the accepted design first did:
  - Part I's sections are named in the text of each section;
  - they are listed section by section and clause by clause in each layer's Dependencies paragraph (signed, unchanged from the design) and in `### From TauCetiRoadmap.ActivationOfProjectedProducts`;
  - a new sentence in Conventions ("The family") says so.

  The edges stay: `depgraph.supplier_edges` reads Part I at README lines 231, 333, 479, 609 and 666. The finding of round 1 that asked for these citations on the Needs lines was settled as not actionable in this package (FIX-DESIGN~2, F01). **For the maintainer:** when Part I has a content pull request, put its ids back on the Needs lines (the Dependencies paragraphs list them) and place Part I before this roadmap in the merge order.
- No other target lacked a supplier.

## Notions moved down from later roadmaps

None. The three facts of 1.18 belong in PressureLawsAndTaggedPacketsPartIV Layer 5, which is earlier in the order, not later. That roadmap is still a pull request, so they stay here as the own section 1.18, with the sentence that says where they belong (below).

## Supplier additions (the plan's gaps)

| `gaps` entry | Realised as | Record |
| --- | --- | --- |
| `fourier-motzkin-elimination` | ConvexAnalysisAndDuality §1.5 "Fourier–Motzkin elimination", appended at the end of its Layer 1: `additions/fourier-motzkin-elimination.md` and `.lean` (`TauCetiRoadmap.ConvexAnalysisAndDuality.exists_nonneg_combination_projection_eq`) | supplier ConvexAnalysisAndDuality, layer "Layer 1: convex sets and cones", id 1.5 |
| `cuts-of-convex-bodies-by-hyperplanes` | ConvexAnalysisAndDuality §1.6 "Cuts of a convex body by hyperplanes", after it: `additions/cuts-of-convex-bodies-by-hyperplanes.md` and `.lean` (`TauCetiRoadmap.ConvexAnalysisAndDuality.interior_cut_eq_and_iUnion_cut_eq`) | same supplier and layer, id 1.6 |
| `fresh-sector-stations-all-costs` | section 1.18 of this roadmap, with the sentence "These three facts belong in PressureLawsAndTaggedPacketsPartIV Layer 5, beside PressureLawsAndTaggedPacketsPartIV §5.11 …" | supplier ActivationOfProjectedProductsPartII, layer "Layer 1: booths and sector types on stations", id 1.18, no unit file |

Placement and form:
- On main, ConvexAnalysisAndDuality Layer 1 ends at `### 1.4 Linear alternatives`. Its README names neither 1.5 nor 1.6 anywhere, so the next free ids are 1.5 and 1.6.
- The units follow that roadmap's style:
  - `###` headings;
  - a bold headline with its Lean name, which its `Suggested.lean` states;
  - plain bullets for prose targets;
  - `*Proof route.*`, `*Needs:*` and `**Checks.**`, each with a negative control.
- That roadmap's `Suggested.lean` signs every bold headline, so each unit carries a declaration. The declarations are fully qualified, because they are appended after its closing `end`.
- Neither unit has a source line. Each derives its statement from the Mathlib and Tau Ceti declarations its Needs line cites, so no References entry is needed there.

Checks:
- `additions.package_problems` returns `[]`, and so do `apply_package`, `supplier_addition` (2 units) and `lean_addition_problems`.
- This README cites `ConvexAnalysisAndDuality §1.5` and `§1.6` in prose: the routes of 3.10(a) and 3.11(a), Layer 3 Dependencies, Scope and the contracts.
- Its Needs lines use the layer form, "ConvexAnalysisAndDuality Layer 1 (its section on …)", which the section check accepts before the port.

Neither statement is stated already:
- Tau Ceti `Analysis/Convex/FourierMotzkin.lean` and `Analysis/Convex/Polyhedron/Projection.lean` eliminate one nonnegative parameter. The new unit routes through them and adds a factor of any dimension with explicit nonnegative combinations.
- Tau Ceti `Analysis/Convex/Polyhedron/MinkowskiWeyl.lean` (`isConvexPolyhedron_iff_convexHull_add_hull`) and `PointedCone.fg_iff_dualFG` give the finite-dimensional images and sums indirectly. The unit says so.
- The sign-cell files treat the whole space, which is the case P = V of the cuts unit; the unit says so.
- `roadmaps grep` finds no other statement of either in main or in the open heads.

**Two adders of one id.** The open pull request #8496 (SimultaneousFeasibilityOfPricesPartII, which revises ConvexAnalysisAndDuality) adds a different `1.5 Alternatives for convex sets` at the end of the same layer. `roadmaps resolve` therefore finds `ConvexAnalysisAndDuality §1.5` (at #8496) and lists only `§1.6` as missing. The second to merge renumbers its addition and its citations. If #8496 merges first, these units take 1.6 and 1.7 at the port, and this README's citations follow. The Needs lines are in layer form and need no change.

## Notes of the accepting review (REV-DESIGN~3)

### REV-DESIGN~3/C01 (small correction) — applied

Change: in Downstream consumers, "*SimultaneousArithmeticRealization* (its Parts I–V) is to use … and 1.1 and 2.6 (Part IV)" → "*SimultaneousArithmeticRealizationPartIV* uses 1.1 (the solo price, nonnegative by its clause (b)), 1.2 and 2.6(b). The other parts of *SimultaneousArithmeticRealization* are to use …". The opening sentence now names that roadmap beside ActivationOfProjectedProductsPartV.

Evidence: at the head of #8832 that roadmap cites this one in:
- its notation for solo prices, as "ActivationOfProjectedProductsPartII §1.1";
- the route of 2.4(a), as §1.1(b), solo prices ≥ 0;
- the Needs lines of 2.4, 4.12 and 4.13, and the Dependencies;
- the route of 4.13, as §2.6(b);
- `### From TauCetiRoadmap.ActivationOfProjectedProductsPartII`: "§1.1 … §1.2 … §2.6, clause (b)".

The plan's consumer entry is not editable in a package; it is left as accepted.

### REV-DESIGN~3/N01 (format note) — applied

Change: the Conventions bullet "Formal statements" now says that `Suggested.lean` states the sandwich 3.10(e) (`polyhedralCone_sandwich`). The other headlines, 3.10(a), 3.11(a) and 4.14(e), are stated in the README only.

Evidence: the Lean file declares one theorem, for the reasons given under "Headline theorems".

## Other changes from the design

- **Shorthand removed.** "its §x" now spells out the supplier's name: Conventions (configurations, tests), 1.18, Scope and ownership, and the PL-IV contract. The words "the planned" are dropped from "Words with other meanings", and "(its 1.3)" there now reads "ActivationOfProjectedProductsPartIII §1.3".
- **The family's chain** (Downstream consumers, the route of 4.15, item 10 of 4.17) now uses the later parts' own section ids instead of "the family's numbering":
  - ActivationOfProjectedProductsPartIII §3.16, read at #8480;
  - ActivationOfProjectedProductsPartIV §§1.1(d), 2.8(b), 3.9, 3.13(b) and 4.17, as Part V's contract and Part IV's design review give them;
  - ActivationOfProjectedProductsPartV §§1.4, 1.5(e), 2.9(d), 3.14(c) and (d), read at #8490. Its 2.9(d) is the call, and 3.14(c), (d) are "Call(E) implies …" and the headline.
- **Scope, Boundaries.** The first bullet no longer names ActivationOfProjectedProductsPartIV and Part V in Scope (they are consumers). It points to Downstream consumers. "which SimultaneousArithmeticRealizationPartIII treats" is dropped.
- **The 1.3 route.** It now cites PressureLawsAndTaggedPacketsPartIV §5.10(e) with LowRankRandomizedAndTensorApproximation §3.6, the section through which that route goes at the head of #8422. Compared only: TuttePolynomialAndArrangements §3.1 is dropped, since only the cuts unit compared with it.
- **3.10.** The intro says how the cones of `PointedCone.DualFG` match the polyhedral cones of the text (T = −S). The `*Needs:*` line names `PointedCone.DualFG`. Scope says that the cones of 3.10 (continuous forms on a normed space) and of ConvexAnalysisAndDuality §1.5 (linear forms on a vector space) agree in finite dimension (Mathlib `LinearMap.continuous_of_finiteDimensional`).
- **Supplier contracts.** The two planned entries are replaced by `§1.5` and `§1.6` bullets that state what is used. The Mathlib and Tau Ceti bullets no longer speak of "the section … added".
- **Removed.** The Downstream bullet "Roadmaps eliminating variables … may cite the two sections this roadmap adds to ConvexAnalysisAndDuality" is gone: it concerned that roadmap's consumers, not this one's.

## Duplication sweep

Every definition and theorem of the design was checked again by object, as listed below. Nothing was removed.
- Mathlib (9a422c5) and Tau Ceti (f98bd9c): the objects of 3.10–3.11 (polyhedral cones, projections, sign cells, closure of the interior). They are cited as before, in Known lines and in Scope "Already in the library".
- The open heads (`roadmaps grep`):
  - chunks and fleets are ActivationOfProjectedProductsPartIII §2.18, already cited;
  - fresh sector stations for all costs: PressureLawsAndTaggedPacketsPartIV §5.11 at 9924448 is still the desk form for a kit with an estate, so 1.18 stays;
  - solo prices and types are cited by SimultaneousArithmeticRealizationPartIV, not restated there.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (#8422, 9924448) | yes: reels, stations, prices at a flavour | Part I §2.4(h) moved to Dependencies |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (#8410, b8bf580) | yes: copy at the cold flavour, `[x valid, s ⊆ r finite, s nonempty, x holding f on s]` | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: the desk of a ready reel; 5.10(e) the width limit, (f) charts | |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes (#7719, ad5954d) | yes: w(S) = √(2π)·∫ max⟨g, x⟩ dγ | head moved from f8019b2; re-read |
| 1.3 | PressureLawsAndTaggedPackets §§1.7 and 1.9 | yes (#7656, 4300cfd) | yes: ent_c; desks and H_x | |
| 2.6 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: the cost class | |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: products of ready reels, ht; mass; the fresh sector station (5.11 preamble) | |
| 2.7 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes | yes: exact tests, Q_c, the flow laws | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes: 1.1(c) translation invariance; 2.3(a) the flow of the setup of every kit satisfies the flow laws | |
| 3.10 | ConvexAnalysisAndDuality Layer 1 (its section on Fourier–Motzkin elimination) | the unit §1.5 of this package | yes: projection along a finite-dimensional factor, images and sums | id 1.5 also taken by #8496 (above) |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: 5.10(a) cone(K) = {f ≤ 0 for every face} | |
| 3.11 | ConvexAnalysisAndDuality Layer 1 (its section on cuts of a convex body by hyperplanes) | the unit §1.6 of this package | yes: pieces, interiors, cover, applied with P = K, m = 1 | |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: mass | Part I §§3.7, 3.8, 4.11 moved to Dependencies |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.11 | yes | yes: e and ht of products; the fresh sector station | |

The `*Needs:*` lines of 2.8, 2.9, 3.12 and 3.13 now cite only this roadmap's own sections, their Part I items being in the Dependencies paragraphs. ArithmeticTensorProductFormulaPartX §2.4 (1.1, unchanged) was re-read at 79e6dc6 (head moved from 23f50cc): sites, core and site maps, recalled from PressureLawsAndTaggedPacketsPartII §1.1.

## Adversarial pass

Values computed this round (`scratch` script and by hand). Rows of the design rounds with computed values stand for text this package did not touch.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.10(e), `polyhedralCone_sandwich` | V = ℝ, X = Y = Z = [0, ∞) (dual of {id}), ℓ = id; (a, b, c) = (2, 3, 1), (2, 3, 2), (2, 3, 3), (−1, 0, −1), (0, 0, 0.5) | hypothesis ⇔ c ≤ min(a, b): T, T, F, T, F; conclusion (f = t·id with c ≤ t ≤ min(a, b)): T, T, F, T, F | agree on every instance | none |
| 3.10(e), degenerate | V = 0 | X = Y = Z = {0}, ℓ = 0, positivity vacuous, hypothesis vacuous (ℓ(0) = 0 ≠ 1); f = 0 gives 0 ≤ 0 three times | holds | none |
| 3.10(e), positivity of ℓ (Check) | V = ℝ, X = Z = ℝ = dual of ∅, Y = {0}, ℓ = id, a = id, b = c = 0 | hypothesis only at p = 1: 0 ≤ 1 true; conclusion needs f = id and f = 0 | fails without positivity, as the Check says | none |
| 3.10(e), context | `#check @polyhedralCone_sandwich` | binders: `FiniteDimensional ℝ V`, three `DualFG`, two positivity hypotheses, all in the signature | generality = README | none |
| Conventions / 3.10 intro, DualFG ↔ polyhedral cone | V = ℝ, S = {id} | {x : x ≥ 0} = {x : (−id)(x) ≤ 0} | T = −S holds | wording added |
| Scope: two notions of polyhedral cone agree in finite dimension | V finite-dimensional normed | every linear form is continuous (`LinearMap.continuous_of_finiteDimensional`) | holds | sentence added |
| ConvexAnalysisAndDuality §1.5 headline | A = B = ℝ, F₁ = y − x, F₂ = −y | projection {x ≥ 0}; resultant F₁ + F₂ = −x, coefficients (1, 1), G(0, y) = 0 | holds | Check in unit |
| §1.5, factor of dimension 2 | A = ℝ, B = ℝ², F₁ = y₁ − x, F₂ = y₂ − y₁, F₃ = −y₂ | eliminate y₂: keep F₁, add F₂ + F₃ = −y₁; eliminate y₁: 1·(−y₁) + 1·F₁ = −x; G = F₁ + F₂ + F₃, G(0, (1, 2)) = 0, G(0, (−3, 5)) = 0; samples x ∈ {−2, −0.5, 0, 0.3, 4} agree with {x ≥ 0} | holds; vanishing on {0} × B confirmed | none |
| §1.5, degenerate | n = 0; B = 0 | both sides A with r = 0; G = F | holds | Check in unit |
| §1.5, negative control | rows with zero coefficient only | example 1: no row survives, all of ℝ ≠ [0, ∞) | resultants are needed | Check in unit |
| §1.6 headline | P = [−1, 1], g = x; g = x − 5 | pieces [−1, 0], [0, 1], interiors (−1, 0), (0, 1); P (interior (−1, 1)) and ∅ | holds | Checks in unit |
| §1.6, nonconstancy | g = 0 | both pieces P, interiors (−1, 1) meet; the formula would give ∅ | hypothesis needed | negative control in unit |
| §1.6, two cuts | P = [0, 1]², g₁ = x − 1/2, g₂ = y − 1/2, 441 grid points | four pieces of 121 points each, union all 441 | cover holds | none |
| §1.6, closedness | P = (−1, 1) open, g = x | pieces (−1, 0], [0, 1), interiors (−1, 0), (0, 1), union P | conclusion holds without closedness; kept as filed (Doubts) | none |
| §1.6 Lean, ε ↔ S | i ∈ S ⇔ εᵢ = −1 | εᵢ·gᵢ ≤ 0 with εᵢ = −1 ⇔ gᵢ ≥ 0, the Lean clause `i ∈ S → 0 ≤ g i x` | same pieces | docstring says so |
| 3.11(a) route through §1.6 | K = [−1, 1], f(m) = m₁; ι empty | g₁(s) = s nonconstant: ε = 1 gives [−1, 0] = K ∩ side(f), ε = −1 gives [0, 1] = K ∩ side(−f); for ι empty f∘dir is constant and the constant case applies | holds | citation only |
| 4.15 route pointer | ActivationOfProjectedProductsPartV §3.14(d) at #8490 | "Under WAPI, for every studio E, every embedding v of its field into ℂ_2 and every arena … that is a bank (Part IV §1.1(d)), E satisfies the activation inequality" | matches the README's sentence | ids only |
| Checks on [−1, 1] (unchanged, recomputed) | density (1/2)(1 + s²)^(−3/2) | mass([−1, 1]) = 0.707107 = 1/√2; mass([0, 1]) = 0.353553; rise(m₁) = 0.146447 = (1 − 1/√2)/2; e = 0.490129 | agree with Conventions, 1.3, 1.18 | none |
| Downstream, SimultaneousArithmeticRealizationPartIV | its head at #8832 | cites §1.1 (definition), §1.1(b) (≥ 0), §1.2, §2.6(b) | list exact | C01 |

## Elaboration

- `Suggested.lean`: `lake env lean` from the content checkout gives exactly 1 warning, `declaration uses 'sorry'` (`polyhedralCone_sandwich`), and no other message.
  - The header is `module` followed by `public import Mathlib.Basic.Real.Basic`, `public import Mathlib.Geometry.Convex.Cone.DualFinite` and `public import Mathlib.LinearAlgebra.FiniteDimensional.Defs`, as `#min_imports` printed them. The file was re-elaborated with that header.
  - There is no `set_option`, no sorry'd data and no `Std`/`Batteries` import.
- `#check` comparison: a scratch file elaborated `#check @TauCetiRoadmap.ActivationOfProjectedProductsPartII.polyhedralCone_sandwich`. Its type carries every hypothesis of README 3.10(e): finite dimension, the three cones, the two positivity hypotheses and the inequality at level 1. Nothing changed.
- ConvexAnalysisAndDuality's `Suggested.lean` with the two additions applied, taken from the scratch clone: 50 `sorry` warnings and no other message. Main's file alone gives 48. The `#check` of both new declarations shows the README units' hypotheses: `FiniteDimensional ℝ B` only on B; for the cuts, closed, convex, nonempty interior and `(g i).linear ≠ 0`.

## Dependency check

    depcheck: 124 roadmaps, 598 edges, 0 problem(s)

That is the last run, on the final README (after the repair of the citation forms below). Earlier runs printed `125 roadmaps, 598 edges` and `128 roadmaps, 607 edges`, each with 0 problems; the counts drift as the index of open heads refreshes. There is no UPWARD, CYCLE or moved line. This roadmap is at line 582 of the merge order, after all its suppliers in the order:
- ArithmeticTensorProductFormulaPartX, 580;
- PressureLawsAndTaggedPacketsPartIV, 547;
- ActivationOfProjectedProductsPartIII, 546.

`depgraph.supplier_edges` on the README gives only suppliers. Part I, Part III, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartX, ConvexAnalysisAndDuality and PressureLawsAndTaggedPackets with its Parts II and IV are the cited ones. ScatteringDiagrams and TensorProductCombinatorics come in through the contracts' comparison lines. No consumer appears.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ArithmeticTensorProductFormula (#7719 at ad5954d); ActivationOfProjectedProductsPartIII (#8480 at 872a870)
    sections: 0 finding(s) against b0255c57b2f0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The design README gave 27 UNRESOLVED lines, all for Part I. After the move described above there are none. The output above is from the run after the repair of the citation forms below; it is the same as before that repair.

## Citation forms on supplier lines

The worker's check found two Dependencies sentences where an id of this roadmap followed a singular `PressureLawsAndTaggedPacketsPartIV §5.10` after a comma, so the content repository's reader would take it for a section of that roadmap and drop it:
- Layer 1 Dependencies: "Of PressureLawsAndTaggedPacketsPartIV §5.10, 1.1 uses the charts of its clause (f), 1.3 …". In each of these ids (1.1, 1.3, 1.4, 1.18) the section is this roadmap's own. The sentence now names the section first and the clause of PressureLawsAndTaggedPacketsPartIV §5.10 after it, one clause per section separated by semicolons: "1.1 uses the charts of clause (f) of PressureLawsAndTaggedPacketsPartIV §5.10; 1.3 uses clauses (e) and (f) of …; 1.4 uses clauses (d) and (f) of …; 1.18 uses clause (f) of …".
- Layer 4 Dependencies: "… of PressureLawsAndTaggedPacketsPartIV §5.10, and 4.15 its mass". Here too 4.15 is this roadmap's own section. The sentence is now "…; 4.15 uses the mass of PressureLawsAndTaggedPacketsPartIV §5.10;".

The cited sections and clauses are unchanged; no `*Needs:*` line changed. The tool's own check (`depgraph.sign_problems`, with the roadmaps on main and in the merge order as names) reports both problems on the README before the repair and none after; `depgraph.sign_notes` reports no shorthand.

## Full gate (scratch clone, additions applied)

    gate ActivationOfProjectedProductsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The run was against the content base b0255c5. The shared content checkout was left clean (`git status` empty).

`roadmaps resolve` gives three leads, all expected:
- Part I §1.1: a board design;
- ConvexAnalysisAndDuality §1.6: this package's unit;
- ActivationOfProjectedProductsPartIV §1.1(d): a board design, cited in prose only.

## Ownership against open work

Read at their heads:
- ActivationOfProjectedProductsPartIII (#8480), ActivationOfProjectedProductsPartV (#8490), SimultaneousArithmeticRealizationPartIV (#8832);
- PressureLawsAndTaggedPacketsPartIV (#8422), PressureLawsAndTaggedPacketsPartII (#8410), PressureLawsAndTaggedPackets (#7656);
- ArithmeticTensorProductFormula (#7719), ArithmeticTensorProductFormulaPartX (#8408);
- SimultaneousFeasibilityOfPricesPartII/III (#8496, #8736): neither cites this roadmap. #8496 carries the ConvexAnalysisAndDuality revision with its §1.5, which states neither unit.

What this roadmap owns is not owned elsewhere. Its `Suggested.lean` gives no declaration the qualified name of another roadmap's declaration.

## Sources

`sources check`: 0 problems; `manifest_text_problems`: `[]`.
- OAI26TSF and OAI26lib are certified (author page).
- Zie95 is uncertified (paywalled) and cited at chapter level in 3.10 only.
- No new source was needed and nothing was fetched, so `needs-references.toml` was not written.

The README cites the classical facts it uses to Zie95, Mathlib and the supplier roadmaps. New with the source collection, as the design report said: everything specific to booths, stations' solo prices and types, typed signals, realms, the angular projection, certificates and the activation inequality. The sandwich 3.10(e) and its route are written here.

## For the maintainer

- **Part I.** Its citations stand off the Needs lines (above). When it has a content pull request, restore them there and order it before this roadmap.
- **ConvexAnalysisAndDuality ids.** This package and #8496 both add a §1.5. Whichever merges second renumbers.
- **Part III's text** still calls its §2.18 the subject of "the planned" Part II. That is prose only and makes no edge.
- **Changed ids.** No section, clause or id of this roadmap changed.
- **Suspicious text.** None was found in the reviews, the supplier READMEs or the filed text.

## Beyond the filed text

- `Suggested.lean` with `polyhedralCone_sandwich` (3.10(e), an added target of the design).
- The two supplier units:
  - their Lean headlines;
  - the "images and sums" and "affine form" bullets, derived in the route;
  - their Checks, with negative controls;
  - their Known remarks on Tau Ceti's Minkowski–Weyl and sign cells.
- The Conventions sentences on where Part I is cited and on the Lean file.
- The sentence on the two notions of polyhedral cone in Scope, and the DualFG correspondence in 3.10.
- The family chain by the later parts' section ids.
- Everything listed as "Beyond the filed text" in the design report, unchanged.

## Doubts about the filed text

- **Filed §10, second addition (cuts).** The filed text asks for P closed. The conclusion holds for every convex P with nonempty interior. A point of P is a limit of points of the open cells (P lies in the closure of its interior, and the hyperplanes are nowhere dense), so it satisfies the closed inequalities of one of the finitely many pieces with interior. The instance P = (−1, 1), g = x is in the table. The statement stays as filed, with "closed".
- The remarks of the design report on the filed text (the forward reference of §6(c) and §7(c) to splits, and the triage's claim on order-independence) still apply and are carried as there.

## Filed text

| Filed section | Where | Treatment |
| --- | --- | --- |
| Scope (the family, the chain, the layers) | Summary; Downstream consumers (the chain); layer guide | reworded; the chain now cites the later parts by their section ids (ActivationOfProjectedProductsPartIII §3.16; Part IV §§1.1(d), 2.8(b), 3.13(b), 4.17; Part V §§1.4, 1.5(e), 2.9(d), 3.14(c), (d)), which are the filed numbers as minor ids |
| Statuses (T1, T2, "proved in the collection's Lean development") | Conventions; each section's *Status* | same |
| Owned elsewhere | Scope and ownership; Exact supplier contracts; Conventions | cited: PressureLawsAndTaggedPackets §§1.1, 1.6–1.9, 2.1; PressureLawsAndTaggedPacketsPartII §§1.1–1.3; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2, 2.3, 5.10, 5.11; ArithmeticTensorProductFormula §§1.1, 1.3; ArithmeticTensorProductFormulaPartX §2.4 (the filed "ATPF-X §5" followed to that content); ActivationOfProjectedProducts §§1.1–5.12 (in text, Dependencies and contracts; off the Needs lines, see above) |
| Notation | Conventions | reworded (a lab's "height" is its anchor) |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; the route's width limit cites PressureLawsAndTaggedPacketsPartIV §5.10(e) and LowRankRandomizedAndTensorApproximation §3.6 (the filed "§3.1 addition", at its present place) |
| §4 (with Check) | 1.4 | same; Check kept |
| §5 | 1.5 | same |
| §6 | 2.6, with the first sentence of (c) in 1.18 | reworded; moved (1.18) |
| §7 | 2.7 | reworded |
| §8 | 2.8 | same |
| §9 | 2.9 | same |
| §10 | 3.10 | reworded; (e) added beside (c) and stated in `Suggested.lean` |
| §10 Needs: addition "to CAD §1.3" (Fourier–Motzkin elimination) | ConvexAnalysisAndDuality §1.5 (unit `additions/fourier-motzkin-elimination.md`) | moved: a new section at the end of that roadmap's Layer 1 (its §1.3 is Minkowski–Weyl and stays as it is), statement as filed, route through Tau Ceti's step |
| §10 Needs: second addition to CAD §1.3 (cuts) | ConvexAnalysisAndDuality §1.6 (unit `additions/cuts-of-convex-bodies-by-hyperplanes.md`) | moved: a new section after §1.5, statement and route as filed (closedness kept; Doubts) |
| §11 | 3.11 | reworded; the route of (a) through ConvexAnalysisAndDuality §1.6, as the filed Needs asks, with the direct Mathlib route kept |
| §12 | 3.12 | reworded; (e) added |
| §13 | 3.13 | reworded; (e) added |
| §14 | 4.14 | reworded; (d) cited: ActivationOfProjectedProductsPartIII §2.18 (as accepted) |
| §15 (with Check) | 4.15 | reworded; Check kept |
| §16 | 4.16 | reworded; (f) added beside (d) |
| §17 | 4.17 | reworded; locators by printed number and page |
| Why it matters | Summary (end goal and chain) | reworded; the sentence on what "the tree" lacks is not carried, being a claim about all roadmaps |
| Known sources | References; sources.toml | reworded; Zie95 added |
