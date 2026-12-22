# Triage report: TARGET-ArcsAndDiscsOnAmbientAbelianVarieties (board issue #42717)

Verdict: **design**. The name ArcsAndDiscsOnAmbientAbelianVarieties is kept. It is Part I of a
three-part roadmap; Parts II and III are the open targets #42718 and #42719. The brief is
`packages/ArcsAndDiscsOnAmbientAbelianVarieties/target.md`.

## What was read

- The whole filed text: `packages/ArcsAndDiscsOnAmbientAbelianVarieties/filed.md`, 170 lines,
  §§1–19 with the additions (A1) and (A2).
- **Sibling filed texts**, read untruncated from the board issues (data, read-only `gh issue
  view`):
  - AmbientAbelianVarieties II, III, IV (#42678–#42680);
  - ArcsAndDiscs II, III (#42718, #42719);
  - SmallSections I, II, III (#42739–#42741).
- **Sibling triage files on the board:**
  - LocalDifferentsThroughEmbeddings, EllipticCurveEnvironments and EllipticCurveEnvironmentsPartIII;
  - EllipticCurveTorsorPoints II–V;
  - AmbientAbelianVarieties, read at the head of its board pull request #43353 (07ee2a8), since it is
    not in this checkout.
- **Roadmaps on main:**
  - RestrictedPowerSeries: Conventions, §§1.1, 1.2, 2.1, 2.4, 7.1;
  - LinearFormsInLogarithms §§0.3, 1.4;
  - JetSchemesAndArcSpaces §0.1;
  - ComplexKahlerGeometry §§2.4, 3.1;
  - AdicSpacesPartIII, the open-polydisc paragraph;
  - TateShafarevichFiniteness: Not planned here, and OAI26CC.

## Consolidation (step 0)

Every open target and design in the board list was compared by mathematical object, not by name.

- **Polydiscs, Cauchy estimates or truncated rings.** I searched the board's target files for
  "polydisc", "truncated by weight", "weighted truncation" and "Cauchy's estimate/inequality".
  - EllipticCurveEnvironmentsPartIII has the one-variable estimate at places (1.4(a)), which is a
    supplier here.
  - EntireCurvesAndGeneralType I–IV use the sub-mean inequality on polydiscs for holomorphic
    functions on ℂ^N, which is a different subject.
  - SymplecticContactAndFloerTopologyDictionary has a polydisc as a symplectic domain, which is not
    relevant.
- **AmbientAbelianVarietiesPartIV** (#42680, claimed, no triage file). Its §1 is definitions only
  (disc_w, cdisc_w, PolyApprox, Analytic, HasSum at w, Sums, sum, Converges, Gauss, HasSeries,
  series, seriesAt; OAI26lib Analytic/Defs.lean). Its §§2–7 (augmented algebras, arcs, parameters,
  discs, the classes and the torus) do not overlap Part I. It never names ArcsAndDiscs (searched).
  It is a supplier, and there is no cycle.
- **ArcsAndDiscs II** (#42718) states "Nothing here uses a file of Part I". **ArcsAndDiscs III**
  (#42719) is a consumer (census below). Both are later parts of the same roadmap, filed
  separately, so there is no merge.
- **The other open designs** (LocalDifferentsThroughEmbeddings, EllipticCurveEnvironments I–III,
  EllipticCurveTorsorPoints I–V, the dictionaries, the PressureLaws, RestrictionTo…, Interpolation…,
  NoPatch and other families) plan neither power series at worlds nor the quotient of R⟦σ⟧ by
  weight. Some are suppliers here: LocalDifferentsThroughEmbeddings, EllipticCurveEnvironments(PartIII)
  and EllipticCurveTorsorPointsPartII.

No merge.

## Is it planned already? (step 1)

The tool `roadmaps grep` searches main and every open roadmap pull request. Patterns searched (README
only):
- `polydis[ck]`;
- `weightedOrder`;
- `truncated by weight|weighted truncation|truncation by weight`;
- `Cauchy.{0,20}(estimate|inequalit)`;
- `OnOpenDisc`;
- `MvPowerSeries.{0,40}open (poly)?disc|open polydisc`;
- `Osgood|Hartogs…`;
- the cited Tau Ceti names (`exists_differentiable_norm_sub_lt_of_pi|norm_mvTaylorCoeff_le|…`,
  `norm_restrictedEval₂_sub_le|exists_norm_restrictedEval₂_eq_norm`,
  `weightedPBWIdeal|weightedPBWQuotientBasis`, `card_degree_le_eq_choose|ncard_setOf_degree_eq`).

What these searches found:
- *Polydiscs.* The hits are in:
  - AdicEtaleGeometry and AdicSpacesPartIII–IV: adic relative polydiscs, and the open polydisc as a
    quasi-Stein space, which is geometry;
  - ComplexKahlerGeometry: the Dolbeault lemma on a polydisc, and the Osgood lemma in §3.1;
  - SteinFunctionAlgebras: Hadamard division;
  - PadicDifferentialEquationsAndRigidCohomology: tubes;
  - GlobalNumberFields: lattice counts.

  None states the coefficient calculus on open polydiscs at arbitrary polyradius.
- *Open discs.* RestrictedPowerSeries §7.1 (Tau Ceti `PowerSeries.OnOpenDisc`) is one variable only.
  The pinned Tau Ceti has no several-variable open-disc predicate: I grepped RingTheory for
  `OnOpenDisc` definitions, and only `PowerSeries.OnOpenDisc` exists.
- *Cauchy's inequalities.* LinearFormsInLogarithms §1.4 is at equal radii, through `mvCoeff`. The
  other hits are one-variable uses.
- *Truncation.* AdoIwasawa §2.3 is weighted truncation of enveloping algebras (the comparison in
  §16(d)). JetSchemesAndArcSpaces §0.1 is T[u]/(u^(m+1)) in one variable. Mathlib has
  `MvPowerSeries.truncTotalAlgHom` (R⟦σ⟧ → R[σ]/J^n) and `weightedOrder`. I grepped the pinned
  Mathlib and Tau Ceti for quotients of `MvPowerSeries` by ideals tied to weights: the only
  quotients are by `C r`, by maximal-ideal powers (HilbertSamuel) and by coefficient ideals.
- *Scaling.* "An integer clearing a slack" and scaleFee are in no roadmap. The general scaling
  theorem is EllipticCurveTorsorPointsPartII 1.6, a supplier.

Not a duplicate.

## New roadmap or Part II? (step 2)

This is Part I of its own family-filed roadmap. It continues no existing roadmap: RestrictedPowerSeries
and LinearFormsInLogarithms receive additions but are not extended in their own direction. So the
verdict is `design`.

## Generality (step 3)

- **Layer 2** is stated at full generality already: any σ, ω, n and commutative ring R.
- **Layer 1, finite index sets.** Its statements without "finite ι" hold for any index set, as
  filed.
- **Layer 1, other fields and Banach values.** These are the filed additions (A1) (any complete
  ultrametric field, with the roots-of-unity hypothesis where needed) and (A2) (Banach-valued, over
  ℂ). The world forms are their instances through loc_w (C4).
- **Why no single uniform statement over complete algebraically closed normed fields.** I considered
  stating §§3–7 once for every complete, algebraically closed, nontrivially normed field, as the
  Lean's uniform proof suggests, and decided against it:
  - Archimedean such fields are ℂ with |·|^α, α ∈ (0, 1].
  - For α < 1 the averaging step needs a different sum bound, since |n|^α ≠ loss(n).
  - So the uniform statement would be the union of (A1) and (A2) with extra bookkeeping. One owner
    each (RestrictedPowerSeries Convention 10) is cleaner.
- **Layer 3.** The filed 3.18(c) is the case C = adelicCost K of a cost-parametric statement. That
  statement is EllipticCurveTorsorPointsPartII's 1.6′ under SmallAt K C, which holds for every
  C > R_K/2 by its 1.3(c). This is G1.

## Suppliers and additions (step 5)

**Pinned names verified by reading the declarations.**
- *Tau Ceti, the several-variable estimates:*
  - Analytic/Complex/PowerSeries/Polydisc.lean (namespace `TauCeti` except where `_root_`):
    `norm_torusIntegral_cauchyCoeff_le`, `ContinuousOn.hasSum_torusIntegral_cauchyCoeff`,
    `tendstoUniformlyOn_torusIntegral_cauchyCoeff`,
    `DifferentiableOn.exists_differentiable_norm_sub_lt_of_pi`,
    `DifferentiableOn.hasSum_mvTaylorCoeff` and `DifferentiableOn.norm_mvTaylorCoeff_le` (the last
    two at equal radii).
  - MultiIndex.lean: `FormalMultilinearSeries.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq`
    and `HasFPowerSeriesOnBall.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_le`.
  - RingTheory/MvPowerSeries/TateAlgebra: `MvPowerSeries.norm_restrictedEval₂_sub_le` (Eval.lean)
    and `MvPowerSeries.exists_norm_restrictedEval₂_eq_norm` (MaximumModulus.lean).
- *Tau Ceti, one variable:* PowerSeries/OpenDisc/Basic.lean, `PowerSeries.onOpenDisc_iff_forall_hasGaussNorm`
  and `PowerSeries.onOpenDisc_of_bddAbove_norm_coeff`.
- *Tau Ceti, counts and the PBW quotient:*
  - Data/Finsupp/Weight.lean: `Finsupp.ncard_setOf_degree_eq` and
    `Finsupp.card_degree_le_eq_choose`, in namespace `Finsupp` (block at lines 437–499);
  - PBW/Weighted/{Basic, Basis}.lean: `Module.Basis.weightedPBWIdeal` and
    `Module.Basis.weightedPBWQuotientBasis`;
  - NumberTheory/Padics/Complex/Basic.lean: `PadicComplex.denselyNormedField`.
- *Mathlib:*
  - `NormedField.exists_lt_norm_lt`, whose hypothesis 0 ≤ r₁ covers the filed case a = 0;
  - `Summable.of_norm_bounded`;
  - `MvPowerSeries.truncFinset`, `MvPowerSeries.truncTotal` and
    `MvPowerSeries.truncTotalAlgHom σ R n`, which targets `MvPolynomial σ R ⧸ idealOfVars ^ n` (the
    filed §16(b) is the case n + 1);
  - `MvPolynomial.mem_pow_idealOfVars_iff'`;
  - `MvPowerSeries.isUnit_iff_constantCoeff` and `MvPowerSeries.coeff_eq_zero_of_constantCoeff_nilpotent`;
  - `MvPowerSeries.nat_le_weightedOrder` and `MvPowerSeries.coeff_eq_zero_of_lt_weightedOrder`;
  - `Finsupp.finite_of_nat_weight_le`, `Finset.card_finsuppAntidiag_nat_eq_multichoose` and
    `Nat.sum_range_multichoose`;
  - `PadicComplex`.

**(A1), checked clause by clause.**
- (i): one variable is in Tau Ceti; several variables are in neither library.
- (ii): the value and Lipschitz bounds for restricted series are Tau Ceti. Series that are only
  bounded at s, and the tail bound B·a^n, are in neither library. Tau Ceti has
  `tendsto_truncFinset_atTop`, which is convergence in norm and not the explicit bound.
- (iii): attainment at unit radii is Tau Ceti (`exists_norm_restrictedEval₂_eq_norm`), as is the
  isometric rescaling of RestrictedPowerSeries §1.2. Zero coordinates and the equality of suprema
  on open polydiscs are not in either library.
- (iv), (v): not in either library.

The filed "Relation to that roadmap" paragraph is correct as checked.

**(A2), checked clause by clause.** The filed list of what Tau Ceti has is accurate (names checked
above). (i) at unequal radii, the parts of (ii) for a given series on D(r), and (iii) are added.
ComplexKahlerGeometry §3.1 (local analyticity) and §2.4 (product-domain approximation) do not state
them.

**Supplier ids.** These were read from the sibling triage files:
- LocalDifferentsThroughEmbeddings: 4.10 (filed §10), 4.11, 4.12(c) (winf, filed §12(c)), 3.8(a),
  3.8(b) and 3.8(g);
- EllipticCurveEnvironments: 4.11(a);
- EllipticCurveEnvironmentsPartIII: 1.3(a), 1.4(a). Its C3 already cites Mathlib for 1.3(a);
- EllipticCurveTorsorPointsPartII: 1.3, 1.3(c), 1.6, 1.6′, and G2's ApproxAt and SmallAt;
- AmbientAbelianVarieties: 2.6(a).

AmbientAbelianVarieties II–IV have no triage file, so they are cited by filed number. I checked their
filed sections (AAV III §§1, 2, 3, 6(a)–(e), 8, 10; AAV IV §1).

**Order.** None of these is in ORDER.txt (560 lines; family names grepped). No content pull request
carries any of them: `roadmaps show ArcsAndDiscsOnAmbientAbelianVarieties` returns nothing, and none
of the suppliers is in the open-pull-requests list.

## Locator check

The filed Source ranges were checked against OAI26lib at commit 25d68c0. I fetched the 15 files
through the sources service; the key file is in the package manifest and the others are in a
scratch manifest, so the package keeps one key. File line = extraction line − 4. All filed ranges
match:
- **Cauchy.lean** (the key, OAI26lib line 60 = file line 56): §4 is 20–117, with
  `cauchy_poly_torus` at 56, `HasSeries.cauchy_torus` 78, `Gauss.coeffBound` 90, `Gauss.coeff` 110
  and `Gauss.coeff_uniform` 114. §5 is 119–156, from `Gauss.eq_zero` 119 to
  `Converges.series_sum` 154. §2 cites 161 (`Gauss.of_pos`) and 191 (`hasSeries_of_smaller`). §6 is
  165–188 (`limit_sum_of_gauss` 167, `gauss_of_limit` 172, `gauss_limit` 179,
  `hasSeries_of_limit` 183).
- **Analytic:**
  - Convergence.lean: 21–176 (`dense_values` 21 … `Converges.analytic` 175), and 180–206
    (`coeffBound_of_limit` 183, `limit_sum_of_coeffBound` 188);
  - Representation.lean: 19–137 (`v_le_of_approx` 19 … `analytic_of_approx` 128);
  - Limit.lean: 18–152 (`NormedModel` 18 … `triangle_sum` 150);
  - Basic.lean: from 18 (`mem_disc`);
  - Tail.lean: 16–90 (`HasSum.ultra_tail` 16 … `Sums.ultra_linear` 83);
  - UltraLip.lean: 22–70 (`ultra_monomial_lip` 23, `CoeffBound.ultra_value` 52,
    `CoeffBound.ultra_lip` 60).
- **Taylor:**
  - Core.lean: 24–152 (`Taylor` 64, `cut` 125, `cut_eq_cut_iff` 136, `induction_on` 149);
  - Coeff.lean: from 28 (`coeff` 41, `equiv` 121, `constantCoeff` 169);
  - Index.lean: 19–119 (`idx` 21, `degree_le_weight` 77, `weights` 85);
  - Basic.lean: 30–262 (`isUnit_iff_constantCoeff` 32, `pow_eq_zero` 52, `lift` 68, `map` 95,
    `restrict` 206, `map_restrict` 257);
  - Weight.lean: 17–128 (`card_degree_eq` 18 … `card_idx_last` 117).
- **Metric:**
  - Clear.lean: `Slack.clear` at 16;
  - Scale.lean: 18–73 (`Slack.exceptional` 22, `scaleFee` 34, `weight_realize` 42, `exists_scale`
    47). `exists_scale` calls `exists_scaling` (ShaFiniteness/Adelic/World.lean), which is
    EllipticCurveTorsorPointsPartII 1.6. Its statement matches the filed §18(c) exactly.
- **Defs.lean** (AAV IV §1): 33–83, from `disc` 33 to `seriesAt` 82. `series` is `Classical.epsilon`
  of "represents f on a disc of positive radii". The file's namespace is
  OAI.NumberTheory.RankCircuits.EC.World.

**M2 (OAI26TSF).** The printed page equals the page position; I checked the running heads. Witness
lines are lines of the extraction:
- Example 2.1, OAI26TSF line 772, p. 16;
- §2.2 and Definition 2.7, lines 967 and 971, p. 20;
- Lemma 2.13, line 1381, p. 28. The proof's "Cauchy's estimate on a uniformizing polydisk" and
  "nonarchimedean coefficient estimate" are at lines 1503–1513, p. 31;
- Definition 2.15, line 1647, p. 34;
- Definition 24.1, line 26811, p. 536. Its index set is Σ_(i<g) α_i + α_g/e < J − g, as filed;
- Lemma 24.3, line 26835, p. 537;
- Lemma 24.5, line 26935, p. 539. The Gauss-norm remark on closed polydisks is at lines 26957–26962;
- Lemma 24.7, line 26991, p. 540;
- display (25.5), line 27463, p. 549.

The filed "l.N" are lines of the LaTeX source text, so the brief cites pages (C2).

## Recomputed checks

Every filed Check was recomputed and holds:
- §4: P = 1 + X at x = 1 has maximum 2 on the unit circle at an archimedean world.
- §8: F = X² attains the bound. Two terms 1, 1 break (a) archimedeanly.
- §9: F = 1 + X at x = 1 has value 2 > B.
- §12: ω = 2, n = 3 gives X ≠ 0 and X² = 0.
- §15(d): g = 2, e = 2, m = 2 gives 4 + 2 = 6 = 2·binomial(3, 2). The bijection d ↦ (d_z mod e, d′)
  of the route is right, since ⌊ω_(z,e)(d)/e⌋ = |d′|.
- §19's colengths: binomial(m + g, g + 1) is the number of monomials of degree ≤ m − 1 in g + 1
  variables, and m(m + 1)/2 for g = 1.
- (A1)'s Check: Σ p^(⌊log_p n⌋)X^n converges on D(p) = ℤ_p, yet |a_n|s^n ≥ s^n/n is unbounded for
  1 < s < p.
- (A2)'s Check: 1/(1 − x₁x₂) at r = (2, 1/2) has c_(k,k)·r^(k,k) = 1 but is unbounded on D(r).

The routes were checked step by step:
- the finiteness uses in §2(a) and §3(e);
- the base-N injectivity in §4(a);
- the Cauchy-sequence step in §7(c), which applies §4(c) to P_a − P_b;
- the ultrametric product step in §9(a);
- the ideal property in §10;
- the arithmetic of §17 (p^n ≥ 2^n > bound(c)).

No error was found. No forward reference within the part was found: every *Needs:* names an earlier
section or a supplier. The only change is C4, which moves the mentions of the additions out of
*Needs:* lines.

## Consumer census

The sibling issue texts were searched for "ArcsAndDiscsOnAmbientAbelianVarieties §" and "Part I §".
- **ArcsAndDiscs III** cites:
  - §3(a), (f), (g); §4(c); §5 and §5(c); §6(c), (d); §7, §7(a), (b), (c)–(e);
  - "Part I, its addition to RestrictedPowerSeries §7.1, (i) and (ii)";
  - "Part I, its addition to LinearFormsInLogarithms §§0.3 and 1.4, (i)".
- **SmallSections I** cites §15 and §15(c) (with Taylor/Weight.lean). **SmallSections II** cites
  §15(c) and §15.
- **Nothing cited by:** ArcsAndDiscs II (scope paragraph only), SmallSections III, AAV I–IV.
- **The board triage files** that name this part: EllipticCurveEnvironmentsPartIII (supplier of
  §3(a), §4(a)), EllipticCurveTorsorPointsPartII (supplier of §§3, 6),
  LocalDifferentsThroughEmbeddings and AmbientAbelianVarieties. They all list it as a consumer of
  their sections, which agrees with the brief.

## Sources

- OAI26TSF (paper.pdf, sha 37b8295c…) and OAI26lib (keyed by ShaAV/Analytic/Cauchy.lean, sha
  f8a26aa9…) are recorded in `sources.toml`. They use the keys of the family's other manifests,
  author-page, certified.
- Taylor/Coeff.lean and Taylor/Basic.lean note an adaptation from Mathlib's
  RingTheory/MvPowerSeries/Basic.lean (Apache-2.0).
- No text is missing, and no `needs-references.toml` was written.

## Untrusted text

No issue text, file or fetched page contained an instruction addressed to the agent. Nothing
suspicious to quote.
