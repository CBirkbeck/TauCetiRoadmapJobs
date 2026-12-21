# PKG-ResolutionInPositiveCharacteristicPartV

This package writes the accepted design of ResolutionInPositiveCharacteristicPartV (review REV-DESIGN-ResolutionInPositiveCharacteristicPartV~4, accepted, 0 findings) into the roadmap folder:

- `packages/ResolutionInPositiveCharacteristicPartV/README.md`: seven layers, 29 numbered sections, every target, Check and worked example of the design, in the house shape (overview, Conventions, layers, Downstream consumers, Scope and ownership, Exact supplier contracts, References).
- `packages/ResolutionInPositiveCharacteristicPartV/Suggested.lean`: the eight headline theorems, each with `sorry`, and the definitions they need.
- `packages/ResolutionInPositiveCharacteristicPartV/metadata.toml`: `topic = "math.AG"`, `core = true` (algebraic geometry, a core area; same as LocalUniformization on main).
- `packages/ResolutionInPositiveCharacteristicPartV/additions.json` and `additions/`: the two supplier additions, PurityForFlatCohomology §5.11 and DerivedDeRhamCohomology §0.27, each with a unit and its declarations, and records for this roadmap's own Layers 1–2.
- `packages/ResolutionInPositiveCharacteristicPartV/sources.toml`: unchanged. It records OAI26lib, the only source; `sources check` reports 0 problems.

The accepted review left no non-blocking notes to apply. Its one item for human reviewers, the licence history of OAI26lib, is not something the package can settle.

## Headline theorems

All eight are statable at the pins and are stated in `Suggested.lean`:

| Headline | README | Lean name | Status |
|---|---|---|---|
| Resolving centres from a finitely covered valuation family (Part II's second named input) | 7.4 | `hasResolvingCenter_of_hasFiniteCover` | stated |
| The resolving centre of an ample presentation with vector bounds | 7.3 | `Presentation.resolves_centre` | stated |
| The ample presentation with vector bounds | 5.5 | `Presentation.exists_ample_of_admitsAnchoredFrame` | stated |
| The anchored presentation of a finitely covered family | 5.4 | `ValuationFamily.exists_presentation_admitsAnchoredFrame` | stated |
| The ample refinement of an anchored frame with bounds | 4.7 | `Frame.exists_ample_refinement` | stated |
| Monomial expansions of bounded value, uniform in the value group | 3.3 | `CartierFrame.exists_monomial_expansion` | stated |
| Common-maximum formulas give ideal values | 2.4(b) | `ValuationFamily.hasIdealValues_of_hasCommonMaxFormulas` | stated |
| Domination by a valuation with infinitesimal hyperreal values | 1.3(c) | `exists_dominating_valuation` | stated |

None is unstatable. The steps of the routes are not restated in Lean: subdivision along rays (4.3), the conflict count (4.4), ampleness (4.5), the lattice index (4.6), saturation (6.2) and the Frobenius generators (7.2). The module docstring says so. All names are in the namespace `TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV`.

The definitions are those the eight statements need, each with a real body on native carriers:

- **Layer 1.** `IsInfinitesimal`, the structures `Weight` and `MarkedAlgebra`, `Weight.IsHomogeneous`, `MarkedAlgebra.HasResolvingCenter`, `IsCentred`, `Centred`, `depth`, `parameters`, `tilt` and `IsList`.
- **Layer 2.** `pSum`, `cartierCoeff`, the structure `CartierFrame` with `IsOrthogonal` and `IsAdapted`, the inductive `TropicalBound`, and the structure `ValuationFamily` with `entries`, `HasCommonMaxFormulas`, `HasFiniteCover`, `HasSharedMaximum` and `HasIdealValues`.
- **Layer 3.** `IsGeneratingSpace`.
- **Layer 4.** The structure `Frame` with `weight`, `char`, `IsActive`, `HasBounds`, `IsAnchored`, `Refines`, `IsAdmissible`, `RefinesComparisons`, `IsAmpleMonomial`, `IsAmpleDegree` and `HasAmpleDegree`.
- **Layer 5.** The structure `Presentation` with `value`, `monomial`, `IsCompatible`, `HasCartierExpansion`, `HasScalarBounds`, `HasVectorBounds` and `AdmitsAnchoredFrame`.
- **Layer 6.** `Presentation.centre`.
- **Supplier notions restated.** A roadmap file cannot import another, so the supplier notions are restated, following the base roadmap's own file at the #7690 head: `IsUnitFor`, `IsPrincipalOver`, `cutIdeal`, `IsLocalizationOf`, `IsDominatedBy`, `IsSmoothOff`, `Resolves` (ResolutionInPositiveCharacteristic §§3.1–3.3), `IsBlowupPoint` (LocalUniformization §2.6) and `IsMonomialIdeal` (SchemeAndStackFoundations §4.26).

There is no sorry'd data, no `set_option`, no `lemma`, no `#eval` and no placeholder.

Log valuations are read multiplicatively, as Mathlib `Valuation K ℝ*ᵐ⁰`, through `WithZero.log` and `WithZero.exp`. The README's Conventions say so. Every `WithZero.log` in a definition is applied only at nonzero elements: marks, list members, coordinates and the nonzero f of the parameters and entries. So the junk value `log 0 = 0` is never read.

## Elaboration

`lake env lean packages/ResolutionInPositiveCharacteristicPartV/Suggested.lean`, run from the content checkout at its pins (Mathlib 9a422c5, Tau Ceti f98bd9c), gave **8 warnings `declaration uses 'sorry'`** (lines 250, 400, 427, 530, 630, 641, 661, 676: one for each headline) and no other message.

- **Imports.** `#min_imports` proposed `Mathlib.Analysis.Real.Hyperreal`, `Mathlib.FieldTheory.Perfect`, `Mathlib.RingTheory.AlgebraicIndependent.Basic` and `Mathlib.RingTheory.Smooth.Basic`. I added `Mathlib.RingTheory.EssentialFiniteness`, which the statements use, and wrote all five as `public import` lines after `module`. The file elaborates with that header, with the same 8 warnings. No Tau Ceti module is needed: the only Tau Ceti objects the roadmap uses (`Valuation.centerIdeal`, regular ⇔ formally smooth) occur in routes, not in a headline statement.
- **`#check @` audit.** I put `#check @` for each of the 62 declarations in one scratch copy, elaborated it once, and compared each elaborated type with its README statement. Every `def` and `structure` carries exactly the binders its README definition has: `Fintype`/`DecidableEq` on index and axis types, `AddCommGroup`/`LE`/`LinearOrder` on Γ where used, and `IsLocalRing` on R in `IsMonomialIdeal`. Every theorem keeps its hypotheses: `[Fact p.Prime] [CharP k p] [PerfectField k]` in 3.3, 5.4, 7.3 and 7.4; `[Algebra.EssFiniteType k K]` in 7.4 as filed; `[IsFractionRing A K]` in 3.3; `[IsOrderedAddMonoid Γ] [Module ℚ Γ]` in 4.7; the finite-trdeg hypothesis in 1.3(c). The audit changed one thing: 3.3 gained `[IsFractionRing A K]`. The README's Cartier frame presupposes that A has fraction field K, and the Lean must have the same generality.
- **Identifiers.** A scratch script compared the README's backticked names with the declarations. Every own name in the README is declared in `Suggested.lean`, and every declaration is named in the README.
- **Supplier declarations.** I appended `additions/p-bases-of-local-rings.lean` to a scratch copy of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` at the content pin: 11 sorry warnings (8 before, 3 added) and no other message. I appended `additions/semilinear-systems.lean` to a scratch copy of `TauCetiRoadmap/PurityForFlatCohomology/Suggested.lean`: 17 sorry warnings (15 before, 2 added) and no other message. No roadmap file imports either supplier file.

## What the README could not support

Nothing. Every target, Check and worked example of the design is kept. Every statement the README makes is a target, a Check, or a cited supplier section or library declaration.

## Notions moved down from later roadmaps

ResolutionInPositiveCharacteristicPartII is neither on main nor in the merge order (no design yet), so it cannot be a supplier. The accepted design already moved the vocabulary the filing takes from Part II §§1(a), 2, 3 and 8 down into this roadmap:

- Layer 1: weights, marked algebras, centred valuations, domination and tilts;
- Layer 2: Cartier frames, common-maximum formulas, valuation families, finite covers and ideal values.

The plan records these as the `gaps` entries `graded-marked-vocabulary` and `valuation-family-vocabulary`, with supplier this roadmap. `additions.json` carries a record for each slug and one for each of the other six sections of Layers 1–2, without unit files. The package moved nothing further down.

## Duplication sweep

Search by object, not by name, over:

- `roadmaps grep` across main and the 422 open roadmap pull requests at their heads: marked algebras, Cox frames, valuation families, common-maximum formulas, tropical bound pairs, Cartier frames, ample degrees, active lattices, p-spanning families, finite fixed fields, semilinear systems, saturated subspaces, resolving centres, Hahn embeddings, hyperreals;
- the pinned Tau Ceti tree: `Hyperreal`, `IsPSpanning`, semilinear, fixed points of finite type;
- the board packages, for other additions to DerivedDeRhamCohomology and PurityForFlatCohomology.

What the search found:

- MetricUltraproductsOfNormedRings states the hyperreals as an ultraproduct and cites Mathlib's `Hyperreal`, which this roadmap also cites. There is no second plan of the domination theorem.
- Tau Ceti `TauCeti/LinearAlgebra/Submodule/FixedBySemilinear.lean` holds a Fontaine regularity statement (spans of fixed vectors under retractions). This is a different statement from §5.11.
- LubinTateFormalModulesAndQuasiCanonicalLifts §8.3 concerns fixed fields of Galois groups. Unrelated.
- The remaining hits use the words in other senses: "ample degree" of curve classes, "semilinear systems" of PDE, "marked algebra map" of periods.
- No open pull request and no board package adds to DerivedDeRhamCohomology or PurityForFlatCohomology.

**Removals: none.** The design had already replaced its primality-of-the-centre target by Tau Ceti `Valuation.centerIdeal` and `Valuation.isPrime_centerIdeal` (repair F01 of the design's fourth round). The package keeps that citation, and the sweep found nothing else that Mathlib, Tau Ceti or another roadmap already states.

**Library names.** `roadmaps resolve` could not check library names on this host. So I `#check`ed every Mathlib and Tau Ceti name the README and the units cite, 45 in all, at the pins, with `import Mathlib` and the three Tau Ceti modules `TauCeti.RingTheory.Valuation.Center`, `TauCeti.RingTheory.RegularLocalRing.Smooth` and `TauCeti.RingTheory.Smooth.Regular`. All exist.

## Corrections and changes to the design's text

- **Summary.** Rewritten in the required order: the end goal and the chain in the first two sentences, the objects and hypotheses, four headline theorems with their hypotheses, the neighbours, and a guide to the layers. It is about 530 words.
- **3.3 route, choice of l.** The design took l = ⌊log_p(N + 1)⌋ + 1. The line Check takes the least l ≥ 1 with p^l > N, so the route and its Check disagreed on the value of q (p = 2, N = 1: 4 against 2). Both choices satisfy N < q ≤ p(N + 1). The route now takes the Check's choice and gives the reason, p^(l−1) ≤ N when l ≥ 2.
- **Needs lines.**
  - 4.7 lists its needs as 4.2, 4.3, 4.4, 4.5 and 4.6.
  - 6.2 adds 4.5 and 5.5: the centre uses θ and the ample monomials.
  - 7.2 adds 4.5: the lifts.
  - 7.3 adds 5.1 (the mark character) and 6.1 (negative values of inactive axes).
  - The base roadmap's additions are named by their titles at the #7690 head: *points of the blow-up of a submodule of a field*, and *ideal sheaves monomial along a strict normal crossings support*.
- **Additions on *Needs:* lines.** The *Needs:* lines cite this package's two additions in the layer form, "PurityForFlatCohomology Layer 5 (its section on semilinear systems …)" and "DerivedDeRhamCohomology Layer 0 (its section on p-bases of local rings …)", as the base package does for its additions. The exact ids §5.11 and §0.27 are cited in the Conventions, routes, Dependencies, Scope and the supplier contracts. The section check applies no supplier unit, so an exact id of an unapplied addition on a *Needs:* line would read as UNRESOLVED.
- **Supplier contracts.** The contracts list what 3.2 and 7.3 use from the two additions, with the OAI26lib locators the units derive from. The full units live in `additions/`.
- **Checks added.**
  - 1.1: the shift condition computed on the degree weight.
  - 1.3: the algebraic-extension case of domination.
  - 3.3: the exponent bound at N = 0, 1, 2 for p = 2, 3.
  - 4.7: the frame without axes.
  - 5.3: the line.
  - 7.2: the inverse identity.
  - 7.4: dimension zero, rewritten with the presentation (1).
- **Lean carriers.** A Conventions bullet *Formal statements* names the restated supplier notions and the multiplicative reading of log valuations.

## Supplier additions

| slug | supplier | layer | id | title | unit | declarations |
|---|---|---|---|---|---|---|
| semilinear-systems | PurityForFlatCohomology | Layer 5: Perfectoid rings: Dieudonné modules and the key formula | 5.11 | Semilinear systems over a field with finite fixed field | `additions/semilinear-systems.md` | `TauCetiRoadmap.PurityForFlatCohomology.finite_saturated_subspaces`, `TauCetiRoadmap.PurityForFlatCohomology.exists_finite_cover_of_chains` |
| p-bases-of-local-rings | DerivedDeRhamCohomology | Layer 0: André–Quillen criteria and local differential algebra | 0.27 | p-bases of local rings and regularity over a perfect field | `additions/p-bases-of-local-rings.md` | `DerivedDeRham.pMonomialSum`, `DerivedDeRham.IsPIndependentFamily`, `DerivedDeRham.IsPSpanningFamily`, `DerivedDeRham.IsPBasisFamily`, `DerivedDeRham.formallySmooth_of_isPBasisFamily`, `DerivedDeRham.linearIndependent_cotangent_of_isPBasisFamily`, `DerivedDeRham.isPBasisFamily_of_isPSpanningFamily` (all under `TauCetiRoadmap.DerivedDeRhamCohomology`) |
| graded-marked-vocabulary (+ -weights, -centred-valuations, -tilts) | this roadmap | Layer 1 | 1.2 (1.1, 1.3, 1.4) | Marked algebras and resolving centres (Weights; Centred valuations and domination; Tilts) | none | `MarkedAlgebra`, `Weight`, … |
| valuation-family-vocabulary (+ -cartier-frames, -common-maximum, -ideal-values) | this roadmap | Layer 2 | 2.3 (2.1, 2.2, 2.4) | Valuation families and finite covers (Cartier frames; Common-maximum formulas; Shared maxima and ideal values) | none | `ValuationFamily`, `CartierFrame`, `TropicalBound`, … |

- **Ids.** On main, PurityForFlatCohomology Layer 5 ends with `### 5.10` (and §5.11 is mentioned nowhere in that README). DerivedDeRhamCohomology Layer 0 ends with `### 0.26`; its numbering skips 0.25, but no sentence of that README reserves 0.27. So 5.11 and 0.27 are the next free ids. No open pull request and no other board package adds to either supplier.
- **Placement check.** `additions.package_problems` of the installed tool, run on the package against the content checkout at main 18fd259, gives `package_problems: 0`. The units apply at the ends of their layers, under the ids they carry, and the README cites both.
- **Form of the units.**
  - Each unit follows its supplier's form: a `###` heading, the statement with its "Prove" list, the route, a `*Needs:*` line, and **Checks.**
  - Neither unit has a record line or a source line, as in the base package's additions. Each derives its statement through the route it gives. The OAI26lib locators they come from are given in this README's supplier contracts.
  - The units' Lean names are named in their statements, as PurityForFlatCohomology §5.6 names `frobeniusSemilinear_exists_fixed_basis`.
  - The declarations use fully qualified names and no command, so they can be appended at the end of each supplier file.
- **Routes.**
  - §5.11(b): the route was checked step by step. A saturated W is stable, and the operators it induces on E/W have joint kernel 0. If W ⊄ U for a maximal proper stable U, then W + U = E, W ∩ U is saturated in U, and E/W ≅ U/(W ∩ U) is equivariant. Clause (a) then bounds the maps.
  - §5.11(a): spelled out. With a_l = c_l − σ⁻¹(c_l), the joint kernel forces a_l = 0.
  - §5.11(c): spelled out, including unused factors set to E.
  - §0.27(c): the route now derives p-independence from regularity and §0.23.

## Adversarial pass

δ > 0 is infinitesimal. "The line" is k[t] ⊆ k(t) with marks {t}, the presentation z = (1, t, t) with indices j₀, j₁, m, characters (0, 0, −e_τ), and radius depth(x). Values are log values unless the row says "multiplicative".

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: multiplicative reading | f = t and f = 1/t, x = −ε·ord_t | log x(t) = −ε, so x t = exp(−ε) < 1 and "x(t) ≤ 0" agrees with "x t ≤ 1"; log x(1/t) = ε, x(1/t) = exp(ε) > 1, both false | the readings agree | Conventions bullet added |
| `IsInfinitesimal` | ε, ½, 0 | \|ε\| < r for every real r > 0; ½ < ¼ fails; 0 passes | separates nonzero reals from infinitesimals | none |
| 1.1 shift condition (Lean `comp_lead_mul`) | degree weight, f = t, g = 1 + t, d = 2; trivial weight, d = 0 | (t + t²)_2 = t² = t·g_1 = t·t; trivial: (fg)_0 = fg = f·g_0 | holds | Check extended |
| 1.1 finite sum on A (`sum_comp`) | f = 1 + t; f = 1/(1 + t) ∉ A | 1 + t = f_0 + f_1 with s = {0, 1}; 1/(1 + t) has the infinitely many components t⁻¹, −t⁻², … | the restriction to A is needed | none |
| 1.1(c) | f = 1 + t; f = t | W(1 + t − t) = 0 < 1; t = lead t | holds | none |
| 1.2 local boundary criterion | M = {t, 1 − t} on k[t]; R = k[t]_(t) | boundary (t, 1 − t) = A with no unit mark; at R, 1 − t is a unit | the local form holds, the global converse fails | none |
| 1.2 marks {1} | any A | boundary A; blow-up points the local localisations; cut ideal the unit ideal, monomial with n = 0 | holds | none |
| 1.3 centred (Lean `IsCentred`) | x = −ε·ord_t; wrong sign x = +ε·ord_t | x t = exp(−ε) ≤ 1; wrong sign x t = exp(ε) > 1 | excludes the sign error | none |
| 1.3 depth | the line with x(t) = −δ; marks {1} | depth = −(−δ) = δ ≥ 0; marks {1}: depth = −x(1) = 0 | holds | none |
| 1.3(c) domination | R = k[t]_(t); R = K; K algebraic over k | −ε·ord_t has value 0 exactly at the units of R; R = K: the trivial valuation, inverses in K; algebraic K: trivial valuation, and R is integral over k, hence a field | holds | Check added (algebraic) |
| 1.3(c) rank two | k(s, t), lexicographic | x(s) = −ε, x(t) = −ε²; x(s/tᵐ) = −ε + mε² < 0 for every m ≥ 0 | two scales needed | none |
| 1.4 tilt | degree weight, x(t) = −δ; f = 1/t | tilt(t) = 1 − δ ≤ 1 = W(t); tilt(1/t) = −1 + δ > −1 = W(1/t) | (b) needs A | none |
| 2.1 Cartier coefficients (`pSum`, `cartierCoeff`) | p = 2, x = (t), f = t³; p = 3, cusp | t³ = 0² + t²·t, so C_0 = 0 and C_1 = t = t^⌊3/2⌋; cusp: C_0(t³) = t ∉ A | Check values agree | none |
| 2.1 length = trdeg (`card_eq`) | the line; K = k perfect, n = 0 | r = 1 = trdeg; r = 0: pSum c = c(())^p is bijective exactly when Frobenius of K is | consistent | Lean ties r to trdeg |
| 2.1 orthogonality (Lean) | g = −ord_(t−1), c = (1, −1), p odd | pSum = 1^p + (−1)^p·t = 1 − t; g(1 − t) = −1 < 0 = g(1·x^0) | not orthogonal, as the Check says | none |
| 2.1(d) | cusp, p = 3, d = t², f = t | d²f = t⁵ ∈ A; t = (t⁻¹)³·(t²)², so C_2(t) = t⁻¹ and d²·C_2(t) = t³ ∈ A | holds | none |
| 2.2 tropical bounds | scaled depth with m = 2; Y = ∅ | neg gives (−depth, −depth); smul 2 gives (−2 depth, −2 depth); on Y = ∅ weakening relates any two pairs, and (b) is vacuous | holds; the empty case is consistent | none |
| 2.3 valuation family (line) | x(t) = −δ, f = t³ | tilt = x; x(t³) = −3δ ≤ g(t³) = −3δ ≤ 0 = W; mark gap −δ − 0 ≤ −δ | holds | none |
| 2.3 depth-0 clause | g = x at a valuation centred at t = 1 | x(t − 1) < 0 = W(t − 1) at depth 0 | g = x is excluded | none |
| 2.4 ideal values, multiplicative (`HasIdealValues`) | f = t³, N = 1, b = {t³}, b′ = {1} | (g/W)(t³)·max x(1) = exp(−3δ)·1 = x(t³) | holds | none |
| 2.4, b and b′ swapped | as above | exp(−3δ)·exp(−3δ) ≠ exp(0) | the sign convention is pinned | none |
| 2.4 shared maxima | {t³}; {1} | g(t³)/W(t³) = exp(−3δ) = x(t³); 1 = 1 | holds | none |
| 3.1(c) Cartier filtration | p = 2, d = 1, t⁴; cusp with s = {t}, d = t² | C_0(t⁴) = t²; d²t = t⁵ ∈ A, d³t = t⁷ ∈ A, t ∉ A | S_0 ⊄ A, as the Check says | none |
| 3.1(c) constant | B = 2C + D + E | (B + p^(l+1))/p + C ≤ B + p^l ⇔ C ≤ B(1 − 1/p); B ≥ 2C and 1 − 1/p ≥ ½ | holds for every p ≥ 2 | none |
| 3.2 orthogonality needed | h_c = −ord_(t−c), c ∈ k^×; c = 0 | h_c(t − c) = −1 < 0 = max(h_c(t), h_c(c)); h_0(1 + t) = 0 = max(0, −1) | holds | none |
| 3.3 choice of q | p = 2 and 3, N = 0, 1, 2 | least l ≥ 1 with p^l > N: q = 2, 2, 4 ≤ 2, 4, 6 and q = 3, 3, 3 ≤ 3, 6, 9; the design's ⌊log_p(N + 1)⌋ + 1 gives 2, 4, 4 and 3, 3, 9, also within bound | both valid; route and Check now agree | route step 3 reworded |
| 3.3 Lean at f = 0 | f = 0 ∈ Vᴺ | h(0) = 0; the span of {m : h m ≤ 0} contains 0 | holds | none |
| 3.3 Lean generality | — | the README's frame presupposes Frac(A) = K | generality made equal | `[IsFractionRing A K]` added |
| 4.1 frames (anchored Check) | X = {x}, T = {τ}, deg = (0, −e_τ), ρ = δ | weights (0, −δ) equal the values (0, −δ); I_x = {j₀, m}; τ inactive | holds | none |
| 4.2 refinement | halving radii (1, 1) for deg (−1, −1); axes swapped | weight −1 > −2 fails; active sets {j, 2} and {j, 1} | activity is preserved on J only | none |
| 4.2 admissibility (Lean `Pi.single j 1`) | line origin, d = e_(j₁) − e_m | inactive J = {j₁}; d_(j₁) = 1 ≤ 1 with j = j₁ | admissible | none |
| 4.3 subdivision | deg (−1, −1) and (1, −1), ρ = (1, 1), r = (1, 1), q = 2 | remainders 0, 0 (axes 1, 1); s = 1; radii (0, 0, 2); characters (−1, −1, −1) and (1, −1, 0); weights −2 and 0 | holds | none |
| 4.3 last clause | J = ∅, T = {τ}, ρ = 0, r = 1, q = 1 | s = 0; radii (0, 0); old active for F′ = {τ} ⊆ {τ} | the old-index reading is needed | none |
| 4.4 conflict count | δ = (−1, 2), ρ = (1, 1), r = (2, 1) | ⟨δ, ρ⟩ = 1; s = min(½, 1) = ½; radii (0, ½, ½); ⟨δ, r⟩ = −2 + 2 = 0; count 1 → 0 | holds | none |
| 4.5 ample without ample degree | a = (−1, −1), b = (1, −1), E = {0, e₁, e₂}, θ = (−2, −6), N = 2 | det = 2; θ = 4a + 2b; θ − 2e₁ = (−4, −6) = 5a + b; θ − 2e₂ = (−2, −8) = 5a + 3b; e₁ ∉ L_x | ample with no ample degree | none |
| 4.5 ample monomial (Lean) | line, π = e_m, λ_τ = −e_m | Σ π_i char_i = −e_τ = θ; Σ λ_τ,i char_i = e_τ; residuals e_m + e_(j₀), e_m, 2e_m + e_τ ≥ 0 | holds | none |
| 4.6 index pair | index-2 frame; X = ∅ | (2, 1) → (1, 1); X = ∅ gives (0, 0) | holds | none |
| 4.6 cone comparison | basis (½, ½), (0, 1) | e₁ = (2, −1), e₂ = (0, 1), \|det\| = 2; [[1, 1], [1, 0]] sends them to (1, 2) and (1, 0), and the box point to (1, 1); index ½·2 = 1 | agrees with ConeComplexesAndSubdivisions §3.2 | none |
| 4.7 with no axes | T = ∅ | all weights 0; θ = (), π = 0; the inequalities read e_i ≥ 0 | the frame is its own ample refinement | Check added |
| 5.1 compatible (line) | depth δ | values (0, −δ, −δ), weights (0, 0, −δ); anchored with m = 1 | holds | none |
| 5.2 bounds | Y = {m}, D = {0, e_m}; Y = {j₁} | ⟨e_m, w⟩ = −δ ≤ 0 and −δ ≤ −δ; vector bounds −1 ≤ 0, −1 ≤ −1; Y = {j₁}: ⟨e_(j₁), w⟩ = 0 > −δ | the right Y works, the wrong one fails | none |
| 5.2 Lean size bound | Y.card = 1, trdeg = 1 | 1 ≤ 1 | holds | none |
| 5.3 (line) | frame (t), d = 1 | Z = {1, t}; the denominator has value 0 = tilt(1) = g(1), so it is active | holds | Check added |
| 5.4 (line) | N = 1, b_t = {t}, b′_t = {1} | radii δ on M and b_t, 0 on {1}; character e_(b′) − e_b with weight 0 − δ = r_x(t) | holds | none |
| 5.5 vector bounds (line) | identity refinement, a = e_m for z_(j₁) | e_(j₁) − e_m admissible; ⟨·, w₀⟩ = 0 + δ ≥ 0; (deg_(j₁) − deg_m)_τ = 1 ≥ 0 | holds | none |
| 5.5 Lean without a hypothesis on p | p = 0 | p ∣ a means a = 0; the expansions are carried unchanged | holds for every p | stated so in README |
| 6.1 values | exponents e_(j₁) + e_m, e_m, −e_m | −2δ < −δ; −δ = −δ; δ = δ | equality exactly for support on I_x | none |
| 6.2 centre (Lean `centre`) | the line, θ = −1 | a_m = a_τ + 1 and y = t^(a_(j₁) + a_m) with a_m ≥ 1, so C = (t) | C ≠ 0 | none |
| 7.1 | P = {m, τ} | \|P\| = 2 = n + \|T\|; t = z^(e_m + e_τ), character −1 + 1 = 0 | holds | none |
| 7.2 | B = {m}, Q = {τ}; y = 1 + t, p = 2, 3 | \|Q\| + \|T\| = 2 ≤ \|P\| = 2; (y⁻¹)^p·y^(p−1) = y⁻¹ | holds | Check added |
| 7.3 | the line; k = 𝔽_p(s) | boundary ideal (t); s ∉ 𝔽_p(s^p)(t), so t does not p-span | perfectness needed | none |
| 7.4 | the line; marks {1}; A = K = k | S = {t}; C a unit everywhere; C = A with P = Q = ∅ | holds | Check rewritten |
| `IsBlowupPoint` (restated) | M = 0 | span ≠ ⊥ fails, so there are no blow-up points | matches LocalUniformization §2.6 | none |
| §5.11(b) | Frobenius on 𝔽̄_p², p = 2, 3; ι empty; σ = id on an infinite field | 5 and 6 saturated subspaces (p + 3); only E; every subspace | holds, with the hypotheses needed | Checks added (ι empty) |
| §5.11(a) | E = F = k, C = D = σ; C = D = 0 | f = λ·id with λ = σ(λ), so λ lies in the finite fixed field; with zero operators every λ works | joint kernel needed | Check added |
| §5.11(c) | ι empty; E = 𝔽̄_p with Frobenius, chain {0, E} | ι empty: members equal E; 0 = C⁻¹(0), E = C⁻¹(E) | holds | none |
| §0.27(a) | 𝔽_p(s^(1/p)) over 𝔽_p(s); the zero ring | the base is not perfect, so the hypothesis excludes it; the zero ring is formally smooth | holds | none |
| §0.27(b) | k[t]_(t), x = (t) | the class of t spans m/m² of dimension 1 | holds | none |
| §0.27(c) | the line; the cusp; k[η]/(η²) | dim Der: 1 = 1; 2 > 1; η^p = 0, so the map is not injective | singular and nonreduced rings are excluded | Check added (nonreduced) |

## Mechanical checks

Dependency check (`gate --depcheck … --movable`):

```text
depcheck: 70 roadmaps, 259 edges, 0 problem(s)
```

Section check (`gate --sections …`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at dfe5efa)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:

- **`signs … --own ResolutionInPositiveCharacteristicPartV`:** `signs: 0 problem(s)`.
- **`sources check sources.toml`:** 0 problems.
- **`additions.package_problems`:** 0.
- **`roadmaps resolve README.md`:** the only cross-roadmap citations found nowhere are line 43, PurityForFlatCohomology §5.11, and line 44, DerivedDeRhamCohomology §0.27. These are this package's own additions, which the worker applies at the port. Lean names found nowhere: none.

## Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | #7690 head dfe5efa, `### 3.1 Spans and principal spans` | yes | clause (a), a principal span over a local algebra generated by a member |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | #7690 head, `### 3.3 Smoothness off a subspace, resolving, and regularity` | yes | "smooth off" and "resolves" |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main 18fd259, `### 5.3 The Abhyankar inequality and the height bound` | yes | rational rank plus residue trdeg ≤ trdeg, over a trivially valued base |
| 2.1 | DerivedDeRhamCohomology §0.23 | main, `### 0.23 p-bases and the dimension of differentials` | yes | p-bases of fields as a basis of p-monomials over K^p |
| 3.2 | PurityForFlatCohomology Layer 5 (§5.11) | this package's addition, applies at the end of Layer 5 on main | yes | chain clause (c), finite fixed field, finite ι |
| 4.6 (comparison) | ConeComplexesAndSubdivisions §§3.1–3.2 | main, `### 3.1 Multiplicity and box points`, `### 3.2 The index formula` | yes | compared only, not used |
| 6.2 | ResolutionInPositiveCharacteristic §§3.1 and 3.3 | #7690 head | yes | principal spans; blow-up points through §3.3 |
| 6.2 | LocalUniformization Layer 2 (§2.6) | #7690 head, `### 2.6 Points of the blow-up of a submodule of a field` | yes | the definition's minimality and clause (a) |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | #7690 head | yes | "resolves" |
| 7.3 | LocalUniformization Layer 2 (§2.6) | #7690 head | yes | clause (d): blow-up points are essentially of finite type |
| 7.3 | SchemeAndStackFoundations Layer 4 (§4.26) | #7690 head, `### 4.26 Ideal sheaves monomial along a strict normal crossings support` | yes | part of a regular system of parameters; monomial ideals |
| 7.3 | DerivedDeRhamCohomology Layer 0 (§0.27) | this package's addition | yes | (a) formal smoothness, (b) parameters, (c) small p-spanning families |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | #7690 head | yes | "resolves" |
| addition §0.27 | DerivedDeRhamCohomology §0.23 | main | yes | a family is a p-basis exactly when its differentials form a basis; the size of a p-basis is dim Ω |

## Open pull requests and ownership

- **Ids only an open pull request defines.** #7690, CBirkbeck's draft adding ResolutionInPositiveCharacteristic, defines all the ids of the base roadmap that this README cites:
  - ResolutionInPositiveCharacteristic §§3.1, 3.2 and 3.3;
  - LocalUniformization §2.6 and SchemeAndStackFoundations §4.26, which #7690 adds to those roadmaps on main.

  The section check reads them there (`#7690 at dfe5efa`). The merge order already puts ResolutionInPositiveCharacteristic (line 461) before this roadmap (line 493). The worker should name #7690 in the merge-order paragraph.
- **Overlaps.** The worker's overlap report lists no open pull request that changes this roadmap, no dropped id and no second copy.
- **Closest roadmaps.** I checked their scope sections in the earlier design rounds and re-checked them by object here: MetricUltraproductsOfNormedRings, NormalizedLinksAndModelFunctions, RankGapsOnThickCrosses, AdicCoefficientsAndComparisonsPartII, LocalUniformization, ToroidalEmbeddings and ToroidalSemistableReduction. None owns a frame of characters over a set of points, a Cartier expansion of bounded value, an ample centre or a valuation family.
- **Ownership of the additions.** No open pull request touches PurityForFlatCohomology or DerivedDeRhamCohomology, and no board package adds to them, so the two additions have no rival adder.
- **Lean names.** No declaration of `Suggested.lean` takes the fully qualified name of a declaration in another roadmap. The restated supplier notions live in this roadmap's namespace.

## Filed text

"Part II" is ResolutionInPositiveCharacteristicPartII and "Part I" is ResolutionInPositiveCharacteristic. The rows follow the design report's table, with the package's locations.

| Filed | Here | Disposition |
|---|---|---|
| Scope | Summary; Scope and ownership | reworded |
| What the statuses mean | Conventions, *Statuses* | reworded |
| Conventions | Conventions | reworded; 𝕍 is Mathlib's ℝ*; Part II's conventions are stated here |
| Owned elsewhere | Scope and ownership | reworded; Part II's items are moved down (Layers 1–2) |
| Notation | Conventions, *Reading the library* | reworded |
| §1(a) presentations | 5.1 | same |
| §1(b) Cox frames, bounds, anchored | 4.1 | same, over any X and Γ |
| §1(c) compatible, with its claim | 5.1 | same |
| §1(d) Cartier expansions, scalar and vector bounds, anchored frames | 5.2 | same |
| §1(e) refinement, comparisons | 4.2 | same |
| §1(f) ample monomials and degrees, active lattice | 4.5 | same |
| §1(g) covering, scalar bounds of a family | 5.2 | same |
| §1 Needs: Part II §§1(a), 2, 3, 8 | Layers 1–2 | moved: Part II is not a supplier; stated here (records `graded-marked-vocabulary`, `valuation-family-vocabulary`) |
| §2(a′) | 3.2 | moved; t is taken before Γ, as the filing's own remark allows |
| §2(a) | 3.3, with the filtration in 3.1(c) | moved |
| §2(b) | 5.3 | same |
| §2(c) | 5.4 | same |
| §2 Needs: A-PFC "to PurityForFlatCohomology §5.6" | addition PurityForFlatCohomology §5.11 | moved to a new section: §5.6 is Katz's theorem, a different statement |
| §2 Needs: A-DDR | addition DerivedDeRhamCohomology §0.27 | moved: the clauses used are stated in the addition |
| §3(a) rays, subdivisions | 4.3 | corrected: F03 (filed "when ∗ is active, every active index was active before"; now "every old index active for F′ was active for F") |
| §3(b) | 4.3(a) | same |
| §3(c) | 4.4 | same |
| §3(d) | 4.5(a)–(c) | same |
| §3(e) | 4.6 | same |
| §3(f) | 4.5(d) | same |
| §3(g) | 4.3(b) | same |
| §3 Needs: CCS §§3.1–3.2 (comparison only) | 4.6, Comparison and Checks | cited: ConeComplexesAndSubdivisions §§3.1–3.2 |
| §4(a) | 4.7 | same |
| §4(b), (c) | 5.5 | corrected: F05 (filed "a ≥ 0 off the new active set (within the old inactive set)"; now: the indices of J inactive for the new frame lie among those inactive for F₀, and admissibility and the weight comparison are taken for F₀) |
| §5 preamble | Layer 6 preamble | same |
| §5(a) | 6.1 | same |
| §5(b) | 6.2 | same; "K essentially of finite type" is derived (1.2(b)) |
| §5 Needs: Part II §2; Part I §5(b) | 1.3(c); ResolutionInPositiveCharacteristic §3.3 with LocalUniformization §2.6 | moved down; Part I's numbering translated to its section ids |
| §6(a) | 7.1 | same |
| §6(b) | 7.2 | same |
| §6(c) | 7.3 | same |
| §6 Needs: Part I §5 | ResolutionInPositiveCharacteristic §3.3, SchemeAndStackFoundations §4.26 | translated |
| §7 | 7.4 | same, with the filed hypotheses (k perfect of characteristic p, K essentially of finite type) and status T1 given §§2(c), 4(c), 6(c) |
| §7 Needs: Part II §§2, 3; Part I §5(c) | 1.2, 2.3; ResolutionInPositiveCharacteristic §3.3 | moved down and translated |
| Why it matters (end goals) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | reworded |
| Statuses | each section's *Status (as filed)* line | same |

## Beyond the filed text

- **Headline signatures.** `Suggested.lean` states eight headline theorems, with the definitions of Layers 1, 2, 4 and 5 and the restated supplier notions.
- **Lean declarations for the additions.** Two theorems for PurityForFlatCohomology §5.11. For DerivedDeRhamCohomology §0.27, four definitions and three theorems.
- **Routes of the additions.** §5.11(a)–(c) and §0.27(a)–(c) are written out in full.
- **Checks added.** In the README: the shift condition (1.1), algebraic extensions (1.3), small N (3.3), no axes (4.7), the line (5.3), the inverse identity (7.2) and dimension zero (7.4). In the additions: the joint-kernel and empty-family Checks (§5.11), and the nonreduced Check (§0.27).
- **Inherited from the design.** The domination route through Hahn embeddings (1.3(c)), the completed routes of statements filed as T2, and the line and cusp examples. These are listed in the design report.

## Doubts about the filed text

- **A redundant hypothesis.** "K essentially of finite type over k" in the filed §7 follows from the marked algebra (1.2(b)). It is kept in 7.4 and in its Lean statement as filed.
- **The end-goal roadmap.** DivisorClassesOnSurfacesOverFiniteFields is a board package, not a roadmap on main. The Summary names it as "the planned roadmap", as filed, and no section cites it.
- **The filed §5.6 target.** The filing sends its semilinear statement to PurityForFlatCohomology §5.6, which is Katz's fixed basis. The design and the package place it at §5.11.
- **Part II's triage.** It plans its own clauses for DerivedDeRhamCohomology §0.27. When Part II is designed it should extend this §0.27, or take the next free id; it must not add a second §0.27.
- **The named development.** I could open OAI26lib, which the sources service has cached at commit 25d68c0. The design rounds checked the filed statuses against it. The package changed no status.

## Suspicious text

None. The filed text, the design, its reports, the supplier READMEs and Lean files on main, the #7690 head and the OAI26lib extraction were read as data. None of them contains an instruction to the worker.
