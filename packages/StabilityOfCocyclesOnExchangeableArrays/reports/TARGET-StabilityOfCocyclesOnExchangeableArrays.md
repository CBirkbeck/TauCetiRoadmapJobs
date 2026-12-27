# TARGET-StabilityOfCocyclesOnExchangeableArrays: triage report

**Verdict: design**, name StabilityOfCocyclesOnExchangeableArrays (as suggested; unused by any
roadmap on main, in Completed, in the 563 open pull requests or among the board's packages). No
base, no owner. No references request: every cited text was read legally.

## What I read

- The whole filed text in `packages/StabilityOfCocyclesOnExchangeableArrays/filed.md`. It is
  identical to board issue #45984, which I fetched to confirm nothing was cut.
- The six Lean files the filing restates, from openai/math at commit 25d68c0, through the sources
  service. `Sync.lean` is the package key OAI26lib; the other five went into scratch manifests.
- The manuscript OAI26BSD (`paper.pdf`, same commit), and Singer's arXiv:0905.3174v2.
- At main: the cited sections of CoboundaryExpansion (Conventions, §§1.1, 2.2, 4.1, 4.2) and
  AmenableGroups (§§2.2, 2.3).
- Every Tau Ceti and Mathlib declaration the filing names, at the pins.

## Consolidation (step 0)

I compared the target, by mathematical object, with every open target and design on the board. The
only neighbours sharing a source family are the targets of the same manuscript chapter:

- ApproximateCommutationInRankedRings Parts I–III (#46124, #46269, #46344; source folder C08/Approx:
  pseudo-rank functions, MDS codes, almost-commuting elements in ranked rings);
- ProjectionValuedMeasuresOnRankedRings Parts I–II (#46052, #46053: idempotent-valued measures in
  ranked rings and endomorphism rings of objects with a length).

I fetched all five issues. They plan the ranked-ring side of the same consumer. None mentions
exchangeable arrays, unitary groups, the C08/Split folder or the Sync files (grep for
`exchangeab`, `C08/Split`, `Sync`, `unitary group` and `alignab` found nothing). So they share a consumer, not a
theory.

- HeightBoundedTensorPrices (#46176) also has "means along an ultrafilter". In its issue that is
  the disintegration of a family of means over typical points of an ultrafilter (Hahn–Banach
  extension on bounded functions), not block averages along a free ultrafilter in finite-dimensional
  spaces. No overlap.
- ExtensionsAndCocyclesOfMeasurePreservingSystems (#7210: cocycles over measure-preserving actions,
  Mackey's theorem) is a different theory.

No merge.

## Duplicate search (step 1)

`roadmaps grep` over main and every open head found no roadmap stating the theorem, the stability
theorem or the averaging device:

| pattern | result |
| --- | --- |
| `approximate cocycle` | none |
| `Ulam stability`, `Hyers.Ulam` | none |
| `almost homomorphism`, `almost cocycle` | none |
| `Gowers.Hatami` | none |
| `ε-representation`, `approximate representation` | none |
| `angular synchroni` | none |
| `pairReindex` | none |
| `SeparatelyExchangeable` | only SherringtonKirkpatrickModel, which cites the library's Aldous–Hoover form |
| `synchroni[sz]ation` | unrelated (RandomPerceptrons' Panchenko synchronization; RestrictionToSynchronizedIntervals) |
| `unitary cocycle` | unrelated (cocycles of flows in von Neumann algebras; Galois cohomology) |
| `exact cocycle` | unrelated (AnabelianGeometryAndNonabelianChabauty) |
| `starGauge`, `star gauge` | only CoboundaryExpansion itself |
| `uniformly stable`, `uniform stability` | unrelated (learning theory, finite elements, ODEs) |
| `Banach limit` | mentions only (MetricUltraproductsOfNormedRings #7675, CStarAlgebras, FactorRigidity) |
| `GeneralizedLimit` | NoncommutativeGeometry and SpectralManifolds (Dixmier traces) |

The searches for `near-homomorphism`, `ε-homomorphism` and `almost multiplicative` hit only
AmenableTracesOnCStarAlgebras (norm-almost multiplicative compressions, ucp maps). That is a
different statement.

In the pinned Tau Ceti and Mathlib I searched for `ulam`, `approximate cocycle`, `almost.cocycle`,
`IsApproxHom` and `almostHom`, and for dist-form invariance lemmas on `unitary`. There is no
approximate-cocycle or Ulam-type stability statement. The only "Ulam" hits are Kuratowski–Ulam in
`Topology/Baire`. There is no dist-form bi-invariance lemma for `unitary A`; Mathlib has only the
norm forms `CStarRing.norm_coe_unitary_mul` and `CStarRing.norm_mul_coe_unitary`, which filed
§1(l) uses.

The almost sure convergence of filed §5 is not in the library in this form. The library has
`ConditionallyIIDWith.tendsto_average_ae` (with the de Finetti and Cesàro lemmas, which the filed
route composes) and `deFinetti_tendsto_empiricalMeasure_apply`, both for law-level exchangeability,
with no finite exceptional set and no block averages. Not a duplicate.

## Part II? (step 2)

No. The two roadmaps the target leans on do not continue in this direction:

- CoboundaryExpansion (finite complete complexes, sums of holonomy norms, star bound) is used as
  vocabulary and comparison only.
- The Exchangeability roadmap is in Completed, and its theory is used through the library.

The target is a new theory: stability of approximate cocycles over an index set with a mean, and
its probabilistic application to separately exchangeable arrays. Hence `design`.

## Library and tree checks

Every declaration in the filing's Source lists exists at the pins, at or next to the filed line,
with the filed meaning. Details worth recording:

- `separatelyExchangeable_iff_map_pairReindex_finitary` (`TauCeti.Probability`) is for a finite
  law ρ on `ℕ × ℕ → α` and the coordinate array. Its finitary condition is
  `(MulAction.fixedBy ℕ σ)ᶜ.Finite`. The source development's `FinPerm p` is `p =ᶠ[atTop] id`, and
  `TauCeti.finite_compl_fixedBy_iff_eventually_eq_self` (an order of type ω) bridges the two, as
  filed §1(c) says.
- `conditionallyIID_of_exchangeable` gives `ConditionallyIID μ X`, which is by definition
  `∃ ν, ConditionallyIIDWith μ X ν`. This is what `ConditionallyIIDWith.tendsto_average_ae` needs.
  The strong law asks for a measurable bounded observable, and the filed clamp h supplies one. The
  window lemma `TauCeti.tendsto_inv_smul_sum_Ico_of_cesaro` applies with a = m = 4^n and C = 2. The
  route of filed §5(b)(2) is therefore complete from the library.
- `TauCeti.GeneralizedLimit` extends `(ℕ →ᵇ ℝ) →ₚ[ℝ] ℝ`, with constructor `mk₀` (linear,
  nonnegative on nonnegatives, correct on convergent sequences), as filed §2(d) uses.
- `TauCeti.Cochain` with `holonomy` and `IsCoboundary` (coboundary convention α u v = β u·(β v)⁻¹,
  as CoboundaryExpansion's Conventions); `TauCeti.Cochain.starGauge` (β u = α u x);
  `TauCeti.card_mul_gaugeDist_le`.
- Mathlib: `Filter.hyperfilter`, `Filter.limUnder`, `Filter.map_congr`,
  `Filter.Tendsto.limUnder_eq`, `FiniteDimensional.proper`, `IsCompact.ultrafilter_le_nhds'`,
  `aemeasurable_of_tendsto_metrizable_ae`, `tendsto_integral_of_dominated_convergence`,
  `integral_map_equiv`, `Equiv.Perm.swap_induction_on`, `nonunits.subset_compl_ball` and the
  `CStarRing` lemmas, all at the filed files.
- Supplier sections: CoboundaryExpansion Conventions, §§1.1, 2.2, 4.1, 4.2 and AmenableGroups
  §§2.2, 2.3 are on main. `roadmaps overlaps` lists open PR #6810 for the first and #6810 and #8410
  for the second. I read both heads: every cited heading is unchanged. No cited id is dropped.

## Mathematics checked

I rechecked by hand the estimates on which the constants rest:

- **§3(c).**
  - (1): ‖x_ij‖² = ‖x_ij x_ij*‖ ≤ ‖1‖ + 2d.
  - (4): the decomposition T − x = l·y·(r − 1) + (l − 1)·y + (y − x), giving 6d + 3d + d.
  - (5): the averaged product expands to y_ik − y_ij(2 − y_jj)y_jk, with terms of norm ≤ (3d)².
  - (6): the identity w(a)² = (2 − a) + (w(a) − 1)², giving 9d² + 9d² and then 2·18d²·2.
  - (7): 72d ≤ 1/4 and 11d ≤ 1/2 from d ≤ 1/512; the diagonal bound
    1 − v = (v − v²) + (v − 1)², giving ‖v − 1‖ ≤ 144d² ≤ d/2.
- **§3(d).** Σ 10d·2^(−n) = 20d. Unitarity follows from the cocycle identity at (j, i, j) and
  (i, j, i).
- **§4(b).** The average of (ρ^p_ij − x⁰_ij)ρ^p_jk is x⁰_ik − x⁰_ij x⁰_jk, because
  ρ^p_ik = ρ^p_ij ρ^p_jk, and right multiplication by a unitary is isometric.
- **§4(c)–(d).** Defect 2r on G_r from γ_ij ≤ γ_i + γ_j. Distance bound 40r + γ^k_ij + 2(…).
- **§6.** ∫ φ_r = ∫ 1[γ_i ≤ r] from §5(b)(4) applied to sequence (5), giving 2D/r. Then
  40r + D + 8D/r. With D ≤ r² and r ≤ 1/1024: (i9) ≤ 2r ≤ ε/32 and (i10) ≤ 49r ≤ 49ε/64.

I found no error.

## Generality (step 3)

The headline is what the consumer asks for, at the source's generality. I made one generalisation a
final target beside the filed one (T4 = G1): the deterministic stability theorem over any set with
a mean. The proof of filed §3(c)–(e) uses only linearity, positivity and normalisation of the
averaging functional and its extension to the finite-dimensional algebra. The block-average limit
along the hyperfilter is one instance, invariant under eventually-identity maps, which is what
gives filed §3(e). The filed form stays a final target (T2). I recorded G2 (a.s. convergence in
§5 for finite-dimensional values) as a remark, not a target. I did not generalise the group:

- the consumer needs exactly unitary groups of finite-dimensional C*-algebras;
- a version for compact Lie groups would need a different route (centre of mass), which the
  sources do not support.

## Sources (step 6)

- **OAI26BSD**, certified, author-page. Printed pages equal page positions (running heads at
  OAI26BSD line 38123 "… 759" and line 38732 "… 771"):
  - Lemma 12.7 on p. 759 (OAI26BSD line 38156);
  - §12.7 on pp. 771–774 (lines 38742–38886);
  - (12.10) on p. 771 (line 38749), (12.11) on p. 772 (line 38815), (12.12) on p. 773
    (line 38835);
  - [47] on p. 895 (line 45050), which says it follows the section numbering of arXiv:0905.3174v2.

  The §7(b) claims match these pages: thresholds 1/8 at OAI26BSD lines 38805 and 38822; good
  vertices with positive definite G_ii at line 38831.
- **OAI26lib**, certified, author-page. In each extraction, file line L is extraction line L + 4.
  Every filed file:line locator agrees:
  - `Sync.lean`: S:11 `Grid`, 15–16 `shift`, 19 `FinPerm`, 21–23 `SymGrid`, 26–27 `link`,
    31–32 `defect`, 34–47 `Alignment`, 51–54 `Alignable`;
  - `SyncProof.lean`: SP:16–18 instance arguments, 255–261 `unitary_alignable`;
  - `SyncQuad.lean`: SQ:23–29 `norm_unit`, 52–58 `Near`, 60–67 `gram`/`whitening`/`step`,
    69–79 `whitening_sq`, 207–212 `iter`/`fixed`, 308–325 `gram_eq`/`iter_eq`;
  - `SyncInit.lean`: SI:13–16 `Threshold`, 37–40 `dist_unit_le`, 42–44 `u_dist_left`,
    46–48 `u_dist_right`;
  - `SyncMeasure.lean`: SM:18–25 `Swaps`/`SymSeq`, 189–209 `ae_tendsto`, 211–212 `meas_avg_real`;
  - `SyncAve.lean`: SA:12–16 `block`, 56 `avg` (= `limUnder (hyperfilter ℕ) (blockAvg f)`).

  None of the six files contains sorry, admit, axiom or native_decide.
- **Sin11** (arXiv:0905.3174v2), certified, open-repository. Section 7 is "Summary and Further
  Applications" (Sin11 line 1135). Background only.

`needs-references.toml` was not written: nothing is missing.

## Suspicious text

None. The filed text and the fetched files contain no instruction aimed at the worker.

## Deliverables

- `packages/StabilityOfCocyclesOnExchangeableArrays/target.md`
- `packages/StabilityOfCocyclesOnExchangeableArrays/sources.toml` (OAI26BSD, OAI26lib, Sin11)
- this report
