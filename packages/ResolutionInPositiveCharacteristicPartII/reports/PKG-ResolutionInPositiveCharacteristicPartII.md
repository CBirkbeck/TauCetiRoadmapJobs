# PKG-ResolutionInPositiveCharacteristicPartII

The accepted design is written out as `packages/ResolutionInPositiveCharacteristicPartII/README.md`, `Suggested.lean`, `metadata.toml` and an updated `sources.toml`. The five `gaps` entries of the plan are written as five supplier units under `additions/`, recorded in `additions.json`. `design/plan.json` is unchanged: no entry turned out to be stated already.

## Headline theorems

| headline | README | Lean |
|---|---|---|
| The graded affine theorem: over a perfect field k of prime characteristic p, SR_k and RC_k imply GAR_k | 9.2 | stated: `gar_of_simultaneousRefinement_of_resolvingCentres` |
| The finite frame cover: given SR_k, every marked algebra (K of characteristic p, essentially of finite type over the perfect k) has a valuation family with a finite cover | 8.3 | stated: `exists_valuationFamily_hasFiniteCover` |
| Weights of multigradings: for J finite and A ⊆ K with fraction field K, every ℕ^J-grading has a weight whose homogeneous elements of A are the elements of the pieces | 2.2(b) | stated: `Weight.exists_of_grading` |

All three are statable at the pins. The definitions they need are restated from ResolutionInPositiveCharacteristic §§3.1–3.3, 4.1, 4.2 (spans, localisations, smoothness off, blow-up points, monomial ideals, resolving, gradings, finite homogeneous spans, GAR_k) and from ResolutionInPositiveCharacteristicPartV §§1.1–1.4, 2.1–2.3 (weights, marked algebras, centred valuations, tilts, Cartier frames, tropical bound pairs, valuation families, finite covers), under this roadmap's namespace, with the bodies those roadmaps' Lean files give. This roadmap's own definitions in the file are formal motions with contraction, algebraicity and cutoffs, extension data and refinement, adapted pairs for any value group, and the named statements `SimultaneousRefinement` and `ResolvingCentres`. All are real bodies on Mathlib and Tau Ceti carriers (`Valuation K ℝ*ᵐ⁰`, `PowerSeries K`, `TauCeti.IsPBasis`, an inductive relation). Nothing is sorry'd data and there is no `set_option`. Other deep targets (1.2, 3.4, 4.2, 4.7, 5.1, 5.3, 8.2) stay README targets; the module docstring names them as not restated.

## What changed relative to the accepted design

- **Ids of the supplier units.** The worker's own numbering and package checks (run read-only from the installed worker) give the next free id at the end of each layer on main:
  - LocalFieldsRamificationPartII §5.7, a bold label like §5.6 before it;
  - SaturationAndQuantifierElimination §3.5;
  - DerivedDeRhamCohomology §0.27 (Layer 0 ends at §0.26 on main);
  - DefectOfValuedFields §§2.7 and 8.5.
  Every citation the design wrote by layer and description now uses these ids.
- **DerivedDeRhamCohomology §0.27 rather than the design's §0.28.** The package check refuses an id other than the one main takes (here 0.27), so the unit carries 0.27. ResolutionInPositiveCharacteristicPartV's pull request (#7897) also adds a §0.27 to that layer, *p-bases of local rings and regularity over a perfect field*. To keep the worker's citation rewrite correct, this README writes `DerivedDeRhamCohomology §0.27` only for this roadmap's unit and names Part V's section by its title everywhere (Conventions, 3.1, Scope, contracts, and inside the unit). At the port, if Part V has merged, the unit takes §0.28 and the worker rewrites this README's citations. **The DefectOfValuedFields §8.5 unit also cites `DerivedDeRhamCohomology §0.27` for this unit's clause (f). The worker rewrites only this roadmap's files, so that citation must be renumbered by hand at the port.** (C03 of the accepting review: the pull request's description must name #7897 as a dependency.)
- **Two adders of LocalFieldsRamificationPartII §5.7.** ValuationsOfOrderedFields (#8690) also adds a §5.7 to that layer: the second to merge renumbers its addition and its citations.
- **Review notes applied.**
  - C01: 6.1's Check is now *Self-refinement*, for every ι, with the remark that the content of SR_k is the finite set of frames.
  - C02: 7.2 keeps the attained-depth remark. 8.2 step 5 cites ResolutionInPositiveCharacteristicPartV §1.3 for "depth 0 exactly when some mark has value 0", and that section is added to 8.2's *Needs:*.
  - N01: the Characteristic bullet lists the first clause of 3.3 under "p prime" and the second under "perfectness".
  - N02: in LocalFieldsRamificationPartII §5.7(c), Teissier's Proposition 3.5 covers finite rational rank, and clause (a) covers the infinite case.
  - N03: the DerivedDeRhamCohomology unit's (e) is proved from its (b) and (d), so its *Needs:* no longer names André–Quillen sections.
- **Corrections made while writing the units.**
  - SaturationAndQuantifierElimination §3.5(ii): the design's route (quantifier elimination plus §0.2) is replaced by a direct one-element extension through clause (i), so the unit needs only §§0.1 and 3.1.
  - LocalFieldsRamificationPartII §5.7(c), equality case: the design asserted finiteness without a route. The unit now derives it from (a) and the counting argument of §5.3's route (finite index of ⊕ℤ·v(x_i), finite residue extension), with no citation of DefectOfValuedFields, which would make a cycle between the two roadmaps.
  - DefectOfValuedFields §2.7: (a), (b) and (d) are stated for any valued field of characteristic p. Only the notion of a valuation p-basis, and (c), assume [K : Kᵖ] finite. 3.3 applies (a) to fields of arbitrary p-degree.
  - DefectOfValuedFields §2.7(c): the design's "replace t = a/b by a·b^(p−1)" is now the general fact that multiplying an entry by a nonzero p-th power preserves valuation independence. The design's form covered only the entries t_i; the general fact also covers the units u_j.
- **3.2.** The first API clause duplicated ResolutionInPositiveCharacteristicPartV §2.1(c) (orthogonality ⇔ g(f) = max_e g(C_e(f)^p·x^e)). It now cites that clause and identifies the orthogonal p-bases with the valuation p-bases of DefectOfValuedFields §2.7, which joins 3.2's *Needs:*. Adapted pairs are stated for any value group (`CartierFrame.IsAdapted`), as 5.3 uses them.
- **6.2 and 9.1.** SR_k and RC_k are defined for a field k and a prime p, as the Lean definitions are, with K of characteristic p. They are used for k perfect.
- **Downstream consumers.** The bullet "Later parts of the resolution series use the sections this roadmap adds" was removed, as no checkable claim stands behind it.

## What the README could not support

- Classical facts in the units (MacLane's separability criterion, p-bases of function fields over a perfect field as separating transcendence bases, Gauss valuations, countable saturation) are given with routes from the sections their needs lines cite. No standard text was fetched for them, and the filed source (OAI26lib) gives no citation for them. The one external citation is Teissier (2003), §2.3 and Proposition 3.5, already in the manifest.
- OAI26lib was read as text and not built; the routes marked outline (2.2, 2.3, 5.1(ii), 5.3) are as the design has them.

## Notions moved down from later roadmaps

None.

## Duplication removals and comparisons

- Removed: 3.2's restatement of the frame-orthogonality criterion, now cited as ResolutionInPositiveCharacteristicPartV §2.1(c).
- Removed from the contracts: SaturationAndQuantifierElimination §§0.2 and 3.2 (no longer used) and the design's Mathlib line "for the added sections" (those needs belong to the units).
- Cited, not restated: Tau Ceti `Valuation.gauss` with `Valuation.le_gauss_iff` (TauCeti/RingTheory/Polynomial/Gauss/Valuation/Basic.lean) is the one-variable Gauss valuation with its maximality. LocalFieldsRamificationPartII §5.7(b) states the monoid-algebra form and names it as the case M = ℕ, and Scope says so.
- Checked, no overlap:
  - Mathlib: `MvPowerSeries.gaussNorm` is real-valued, for rank-one absolute values on restricted power series, not Krull valuations on monoid algebras. Mathlib has no graded ring of a valuation, no Hasse–Schmidt derivations, no p-bases of rings and no saturation statement for `Hyperreal`. Tau Ceti has no graded rings of valuations, formal motions, log volume, orthogonal p-monomials or Cartier frames.
  - Roadmaps:
    - MetricUltraproductsOfNormedRings (#7675) uses height-one valuation p-bases (PadicDifferentialEquationsAndRigidCohomology §RD.0.48) under ultraproducts, not the criterion of DefectOfValuedFields §2.7.
    - NonstandardExtensionsAndTransfer (#8484) proves countable saturation of ultrapowers for internal sets. This roadmap takes ℵ₁-saturation of `Hyperreal` from SaturationAndQuantifierElimination §0.4, on main, which owns it.
    - ValuationsOfOrderedFields §4.2 (#8690) is compared in Scope, as in the design.
    - LocalUniformization §1.2 (monomial valuations with weights) is compared in Scope.
- Ownership against open pull requests was checked with `roadmaps grep` over the open heads and main, for graded rings of valuations, Gauss valuations, valuation p-bases, p-bases of rings, ℵ₁-saturation, formal motions, orbit valuations and tropical bounds.

## Supplier units (additions)

| slug | supplier | layer | id | Lean declarations |
|---|---|---|---|---|
| lfr2-graded-rings-of-valuations | LocalFieldsRamificationPartII | Layer 5 | 5.7 | `exists_gaussValuation_addMonoidAlgebra` |
| sqe-countable-ordered-groups-in-saturated-groups | SaturationAndQuantifierElimination | Layer 3 | 3.5 | `exists_between_of_isSaturated`, `exists_strictMono_extension_of_isSaturated`, `exists_strictMono_infinitesimal_of_isSaturated` |
| ddr-p-bases-of-rings | DerivedDeRhamCohomology | Layer 0 | 0.27 | `DerivedDeRham.isPBasis_iff_isTranscendenceBasis_and_isSeparable` |
| dvf-valuation-p-bases | DefectOfValuedFields | Layer 2 | 2.7 | `exists_valuation_pBasis_iff_isInseparablyDefectlessField` |
| dvf-valuation-p-bases-of-function-fields | DefectOfValuedFields | Layer 8 | 8.5 | `isWithoutTranscendenceDefect_iff_isInseparablyDefectlessField` |

The Lean names are under each supplier's namespace and fully qualified, appended at the end of the file. The DerivedDeRhamCohomology and DefectOfValuedFields units add `import TauCeti.FieldTheory.Frobenius.PBasis`. The worker's `apply_package` and `package_problems` report no problems against main. A first run refused `letI` in the SaturationAndQuantifierElimination signatures; they now pass the instance with `@`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| LFR-II §5.7(a) graded ring, symbols | k[t] t-adic; A = k[x, y] with v(f) = ord_t f(t, 0), support (y); field k(t) | in_0(1) = in_0(1 + t) since v(t) = 1 > 0; gr_v A = gr_v(k[x]) as y ∈ supp, a domain; sym(t)/sym(t²) = sym(1/t) in degree −1, each piece k·τⁿ | holds | none |
| LFR-II §5.7(a) independence over trivially valued k | x = (s, t) lex on k(s, t); x = (t, t²) t-adic | symbols of s, t in degrees (1,0), (0,1): independent; t² = t·t gives sym(t²) = sym(t)², algebraically dependent, and indeed values 1, 2 are ℤ-dependent | holds both ways | none |
| LFR-II §5.7(b) Gauss valuation | M = ℕ against Tau Ceti `Valuation.gauss v r`; M = ℤ/2 | max_m v(a_m)·r^m equals `gaussValuation`, maximality = `le_gauss_iff`; (1 + χ)(1 − χ) = 0 with both factors of value 0 | holds with unique sums; fails without (Check added) | Check added |
| LFR-II §5.7(b) graded domain | k[t] degree grading, χ = id; χ non-injective on k[s, t] by total degree | min χ-degree of t + t² is 1 and leading component t is multiplicative: (t + t²)² has least component t²; for χ(a, b) = a + b, s and t share a degree and s − t has no unique least component | holds with χ injective | none |
| LFR-II §5.7(c) graded inequality | k(t) t-adic; trivial; lex k(s, t); ℚ(t, eᵗ) from ℚ((t)) | 1 = 1 + 0; 1 = 0 + 1; 2 = 2 + 0; 1 < 2 | holds, strict case shown | Check replaced (the design had none; the first draft's Σ t^(n!) was dropped for eᵗ, whose transcendence is standard) |
| LFR-II §5.7(c) coarsening | lex k(s, t) and its coarsening to the first coordinate | gr_v: 2 + 0 = 2; gr_w: rr 1 + trdeg κ_w = 1 + 1 = 2 | 2 ≤ 2 | none |
| LFR-II §5.7(c) equality case | k(t) t-adic; k(s, t) lex | Γ = ℤ, gr = k[τ^±1]; Γ = ℤ², gr = k[σ^±1, τ^±1], both finitely generated | holds | route added |
| SQE §3.5(i) | D = ℝ, L = {0}, U = {1/n}; D = `Hyperreal` | no real between; ε = germ of (1/n) between | holds for saturated D, fails for ℝ (Check) | none |
| SQE §3.5(ii) | G = ℤ² lex; G trivial; H = ℤ×0 with e(a, 0) = a·ε | (a, b) ↦ aε + bε²; empty extension problem; extension by d = ε² realises the cut {e(h) < (0, 1)} = {aε : a ≤ 0} < x < {aε : a > 0} | holds | route rewritten |
| SQE §3.5(iii) | e(a, b) = a + b√2 into ℝ ⊆ D; δ below every b/|e(g)| | δ·e(g) with n·|δ·e(g)| < 1 for every n | holds | none |
| DDR §0.27(a) | k[η]/(η²); 𝔽_p[t] at S = {tⁿ}; x = (t^p) in 𝔽_p(t) | η^p = 0 so not injective; t p-spans 𝔽_p[t, t⁻¹]; t^p is algebraically independent but not p-independent (converse of the clause fails, as expected) | holds | none |
| DDR §0.27(b) Jacobian | 𝔽_p[t]: y = t + t^p, y = t^(p+1) | J = 1, p-basis; J = t^p not a unit, and t ∉ 𝔽_p[t^p, t^(p+1)] | holds | Check |
| DDR §0.27(c), (d) | f : 𝔽_p[t] → 𝔽_p[s], t ↦ s^p, y = s; f = id on k[t], y = t + T | g(t) = s with g(r^p) = f(r); the Taylor shift f(t + T), constant on k | holds | none |
| DDR §0.27(e) | 𝔽_p(s^(1/p)) over 𝔽_p(s) | its p-basis s^(1/p) does not contain the image of s, a p-th power there; not formally smooth | hypothesis needed | Check |
| DDR §0.27(f) | k = 𝔽_p(s), K = k(t); k perfect, x = t, t^p, t + t^p | p-rank 2 = 1 + 1, t not a p-basis though separating; t: both sides true; t^p: transcendence basis, inseparable, not a p-basis; t + t^p: both true | holds, perfectness needed | Check |
| DDR §0.27(g) | k[t², t³] at the origin; k[t]_(t) with y = t^p + t² (p odd) | derivations into κ: 2 > 1, not regular; D(y) = 2t·D(t) ↦ 0 in κ, not free, and y is not a p-basis | holds | Check |
| DVF §2.7(a), (c) | 𝔽_p(t) t-adic, x = t and x = 1 + t | values p·v(c_0) and p·v(c_1) + 1 never cancel; (1 + t) − 1 = t of value 1 > 0 | t valuation p-basis, 1 + t not | Check |
| DVF §2.7(c) | 𝔽_p(t, s) of the DVF Conventions | p² > p·1 | no valuation p-basis, not inseparably defectless | none |
| DVF §2.7(b), (d) | lex 𝔽_p(s, t), composite of the s-adic W and the t-adic V̄ on 𝔽_p(t) | Γ/pΓ = (ℤ/p)² with basis the values; κ = 𝔽_p perfect; (s, t) valuation-independent | holds | Check |
| DVF §2.7 entries in a subring | x = t/(1 + t) in 𝔽_p[t] localised; replace by t·(1 + t)^(p−1) | multiplying by (1 + t)^p keeps the monomials' independence | holds (the design's form needed this correction) | corrected |
| DVF §8.5(a), (b) | 𝔽_p(t, s); 𝔽_p(t) t-adic; Gauss on 𝔽_p(x); k = 𝔽_p(u), F = k(t) | 1 + 0 < 2, no valuation p-basis; 1 + 0 = 1, basis t; 0 + 1 = 1, basis x; over the imperfect k, basis (t, u) of 2 > 1 = trdeg members | holds, perfectness needed for the member count | Check |
| 3.2 API (rewritten) | x = (t) and (1 + t) for −ord_t, p = 2, f = t | max_e g(C_e(t)^2·x^e) = −1 = g(t) for x = (t); for x = (1 + t), t = 1·(1 + t) + (−1)·1 gives max 0 > −1 | holds; non-orthogonal case fails as it must | cites Part V §2.1(c) |
| 3.2 adapted pairs, any Γ | Taylor shift on k[t], m = deg, μ = g = 2·deg; frames (t, t), (t, 1) | m(t) = 1 ≠ 2 = g(t); m(1) = g(1) = 0 | as 5.3's Check | generalised |
| 6.1 Check C01 | ι = {Taylor shift}, m = deg, cost 1, L = {t} | contraction is part of the data; (m(f), m(f)) is an entry | g = m refines for every ι | Check rewritten |
| 7.2/8.2 C02 | cusp with M = {t², t³}, x(t) = 0 and x(t) = −δ | depth = −max(0, 0) = 0 with a mark of value 0; depth = 2δ > 0, no mark of value 0 | holds | citation moved |
| 6.2, 9.1 (any k) | SR_k for an imperfect k; RC_k at k = K | statements make sense and are only used with [PerfectField k]; X empty, Z = ∅ | definitions agree with the Lean | wording |
| Lean `FormalMotion.Contracts` sign | Taylor shift on k[t], m = deg, c = 1 and c = 2 | m(σ_1 t)·exp(1·1) = exp(0 + 1) ≤ exp(1) = m(t); at c = 2, exp(0 + 2) > exp(1); the reversed inequality m(σ_1 t) ≥ m(t) + c would need 0 ≥ 2 at c = 1 | the stated sign is the README's | none |
| Lean `FormalMotion.HasCutoff` | Taylor shift, f = t^a, N = a | σ_j(t^a) = 0 for j > a, so b = 0 with v(0) = 0 satisfies v(b)·exp(j·c) ≤ exp(r·c) | holds | none |
| Lean `ExtensionData.Refines` at f = 0 | `WithZero.log 0` | 0, and (0, 0) is a generator of `TropicalBound` | the README's "⊥ read as 0" | none |
| `Weight.exists_of_grading` | J = ∅ (P_0 = A); k[s, t] bidegree with f = s + t | trivial weight, every element homogeneous, both sides "f ∈ A"; lead(s + t) = t ≠ s + t and s + t in no P_d | holds | none |
| `exists_valuationFamily_hasFiniteCover` | A = K = k (n = 0), G = M = {1} | every centred x is 0 on K^× (depth 0), g(x) = W = 0, cover by the frame (∅, 1) | holds | none |
| `gar_of_…` | J = ∅, a = A; the cusp | I = A; I = a (ResolutionInPositiveCharacteristic §3.3, Checks) | holds | none |
| Supplier Lean: `exists_gaussValuation_addMonoidAlgebra` | M = ℕ, Γ₀ any | the formula is `gaussValuation` with r = γ(1), maximality is `le_gauss_iff` | agrees | `f.coeff` (AddMonoidAlgebra is a structure at the pin) |
| Supplier Lean: `isPBasis_iff_isTranscendenceBasis_and_isSeparable` | k = 𝔽_p, K = 𝔽_p(t); x = t, t^p, empty | true/true; false/false (inseparable); false/false | agrees | none |
| Supplier Lean: DVF §§2.7(c), 8.5(b) | 𝔽_p(t) t-adic; 𝔽_p(t, s) | both sides true; both sides false | agree | none |

## Elaboration

- `Suggested.lean`, run with `lake env lean` from the content checkout. No errors; exactly **3** warnings, all `declaration uses 'sorry'`, at lines 219 (`Weight.exists_of_grading`), 532 (`exists_valuationFamily_hasFiniteCover`) and 557 (`gar_of_simultaneousRefinement_of_resolvingCentres`). No other message.
- Imports: the file first elaborated with `public import Mathlib` and `#min_imports`. The header is now the six modules that printed: `Mathlib.Analysis.Real.Hyperreal`, `Mathlib.Order.CompletePartialOrder`, `Mathlib.RingTheory.AlgebraicIndependent.Basic`, `Mathlib.RingTheory.PowerSeries.Basic`, `Mathlib.RingTheory.Smooth.Basic`, `TauCeti.FieldTheory.Frobenius.PBasis`. It elaborates again with no other message.
- `#check @name` for all 42 declarations, in one scratch file, elaborated once. Each elaborated type was compared with its README statement. The three theorems carry every binder they need in their own signatures (`[Finite J]` and `IsFractionRing A K`; `[PerfectField k]`, `[CharP K p]`, `[Algebra.EssFiniteType k K]`; `[PerfectField k]`, `[CharP k p]`). No binder was lost to a section `variable`. The only change it prompted is in the README: SR_k and RC_k read "for a field k and a prime p", with K of characteristic p, as the definitions are.
- The supplier files on main with the units appended, each elaborated whole:

  | supplier | sorry warnings on main | with the units | errors |
  |---|---|---|---|
  | LocalFieldsRamificationPartII | 9 | 10 | none |
  | SaturationAndQuantifierElimination | 20 | 23 | none |
  | DerivedDeRhamCohomology | 8 | 9 | none |
  | DefectOfValuedFields | 15 | 17 | none |

## Dependency check

```
depcheck: 138 roadmaps, 682 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. The merge order has ResolutionInPositiveCharacteristicPartV (line 502) directly before this roadmap (line 503), and ResolutionInPositiveCharacteristic at line 468.

## Section check

Against main as it is:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against ac52ce445ee2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check applies no supplier unit. A `*Needs:*` citation of an id that only a unit of this package creates therefore read as `UNRESOLVED`: 11 lines, at README lines 70, 101, 167, 229, 239 (three), 339, 378, 624 and 643, for SaturationAndQuantifierElimination §3.5, LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.27 and DefectOfValuedFields §2.7. On those nine `*Needs:*` lines, each such citation now names the supplier's layer, which main has, and the unit's title:
- SaturationAndQuantifierElimination Layer 3 (its section on countable ordered groups in saturated divisible groups), on line 70;
- LocalFieldsRamificationPartII Layer 5 (its section on graded rings of valuations), on lines 101, 167, 239 and 643;
- DerivedDeRhamCohomology Layer 0 (its section on p-bases of rings), on lines 239, 339, 378 and 624;
- DefectOfValuedFields Layer 2 (its section on valuation p-bases), on lines 229 and 239.

Line 70 keeps SaturationAndQuantifierElimination §§0.4 and 3.1, and line 229 keeps DefectOfValuedFields §0.3. Nothing else in the README changes. The routes, the Dependencies paragraphs, the supplier contracts and `## Scope and ownership` still carry the ids, and so do `additions.json` and the units. At the port, once the units are applied, these nine clauses should go back to the ids: line 70 to SaturationAndQuantifierElimination §§0.4, 3.1 and 3.5; line 229 to DefectOfValuedFields §§0.3 and 2.7; the other lines to the section ids listed above.

Before this change, with the units applied in a throwaway local clone of the content checkout (one local commit, nothing pushed), the check with the ids gave 0 findings against 1808d5827eff.

In the same clone, the suppliers' own section checks give 0 findings for SaturationAndQuantifierElimination, DerivedDeRhamCohomology and DefectOfValuedFields. LocalFieldsRamificationPartII has 1, which is on main already, at an unchanged line 833: `LocalFieldsRamification Layer 4: mentioned in the README, never defined`.

The full push gate (`gate <clone> ResolutionInPositiveCharacteristicPartII --supplier-gaps add`, no build) passes: `"ok": true`, every counter 0, additions recognised for the four suppliers. `signs` reports 0 problems. `roadmaps resolve` lists only SaturationAndQuantifierElimination §3.5 and DefectOfValuedFields §8.5 as found nowhere; both are this package's units.

## Citations that only an open revision defines

- ResolutionInPositiveCharacteristicPartV and ResolutionInPositiveCharacteristic are new roadmaps in open pull requests (#7897, #7690). Both are earlier in the merge order.
- The section *p-bases of local rings and regularity over a perfect field* of DerivedDeRhamCohomology Layer 0 is added by #7897. This README names it by title, and the DerivedDeRhamCohomology §0.27 unit rests on it. The pull request should name #7897 as a dependency of that unit.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, statuses, conventions, notation | Summary, Conventions | reworded; statuses carried (§4 and §9 proved in OAI26lib, routes Parts III and V; §10 given §4 and §9) |
| §1(a) weight | 2.1 | cited: ResolutionInPositiveCharacteristicPartV §1.1; the uniqueness API is the roadmap's own, as corrected in the design (F03 of the first repair) |
| §1(b) weight of a multigrading | 2.2(b), Lean `Weight.exists_of_grading`; 2.2(a) the general form | same |
| §1(c) homogeneous generators | 2.3 | same |
| addition A-LFR | LocalFieldsRamificationPartII §5.7 (unit) | reworded. The one-variable case cites Tau Ceti `Valuation.gauss`; the infinite-rank case of (c) goes through (a); finiteness in the equality case gets a route; the transcendence-defect clause stands in DefectOfValuedFields §8.5(a) |
| §2(a)–(c), statements (i)–(iv) | 7.1–7.4 | cited: ResolutionInPositiveCharacteristicPartV §§1.2–1.4 ((ii) in its wider form, finite transcendence degree) |
| addition A-SQE | SaturationAndQuantifierElimination §3.5 (unit) | same statements; route through (i) instead of quantifier elimination |
| §3(a)–(b) p-bases, Cartier frames | 3.1 | cited: ResolutionInPositiveCharacteristicPartV §2.1 |
| §3(c) orthogonality, adapted pairs | 3.2 | reworded: tuple orthogonality, frame orthogonality cited (Part V §2.1, with its (c)); adapted pairs for any value group |
| §3(d) tropical bound pairs, substitution | 1.5 | cited: ResolutionInPositiveCharacteristicPartV §2.2; substitution 1.5(a) here |
| §3(e)–(f) valuation family, finite cover | 8.1 | cited: ResolutionInPositiveCharacteristicPartV §2.3 |
| §4 simultaneous refinement | 4.1, 6.1, 6.2 (Lean `SimultaneousRefinement`) | reworded; status as filed (proved in OAI26lib, route Part III, never asserted) |
| §5(a), (b), statement | 3.5, 3.6(b), 8.2 | same |
| addition A-DDR | DerivedDeRhamCohomology §0.27 (unit) | cited in part: the definition, the Cartier coefficients, the absolute formal smoothness, the parameters and the p-spanning criterion are those of Part V's section *p-bases of local rings and regularity over a perfect field*; the rest is stated as filed |
| §6(a)–(i) | 4.2, 4.5, 4.3, 4.7, 5.1, 4.4 with 3.4, 1.4 and 3.3, 5.3, 5.2 | reworded: stated here with routes in the generality of the library; (b) with "q homogeneous" as filed (F04 of the first repair) |
| addition A-DVF | DefectOfValuedFields §2.7 (a)–(d) and §8.5(b) (units) | reworded: (a), (b), (d) for any valued field of characteristic p, (c) under finite p-degree; the subring clause in its corrected form |
| §7 finite frame cover | 8.3, Lean `exists_valuationFamily_hasFiniteCover` | same |
| §8 ideal values | 8.4 | cited: ResolutionInPositiveCharacteristicPartV §2.4(b) |
| §9 resolving centres | 9.1, Lean `ResolvingCentres` | cited: the statement of ResolutionInPositiveCharacteristicPartV §7.4 (the filed "Part V §7" follows the text to §7.4); status as filed |
| §10 graded affine theorem | 9.2, Lean `gar_of_simultaneousRefinement_of_resolvingCentres` | same, given §4 and §9 |
| §11 characteristic and perfectness | Conventions, Characteristic | reworded (N01 applied) |
| End goal ("Why it matters") | Summary, first two sentences | reworded |

## Beyond the filed text

- The Lean file's definitions (formal motions, extension data, refinement) and the restated supplier notions.
- In the units:
  - LocalFieldsRamificationPartII §5.7: the Checks on unique sums and on the strict inequality; Tau Ceti's `Valuation.gauss` named as the case M = ℕ.
  - SaturationAndQuantifierElimination §3.5: its three Checks.
  - DerivedDeRhamCohomology §0.27: its five Checks.
  - DefectOfValuedFields §2.7: the general notion "valuation-independent p-monomials" for any valued field of characteristic p.
  - DefectOfValuedFields §8.5: the Check that perfectness is needed for the member count.
- In the README:
  - 3.2: adapted pairs for any value group, and the identification of orthogonal p-bases with the valuation p-bases of DefectOfValuedFields §2.7.
  - 6.1: the self-refinement Check.

No new source was fetched; `sources.toml` changes only in `cited_for`.

## Doubts about the filed text

- Unchanged from the design: the filed "Why it matters" has Part V building on this roadmap, while ResolutionInPositiveCharacteristicPartV at #7897 states the shared vocabulary itself and this roadmap cites it. ResolutionInPositiveCharacteristicPartV's Scope says Parts III and IV own the statement of simultaneous refinement, while this roadmap states SR_k (6.2) as the filed §4 does. Both are for the authors.
- A-DDR (b), the Jacobian criterion for rings: the route reduces to local rings with a finite p-basis, where R is finite free over R^p. The filed form for general rings rests on the local test of (a).
