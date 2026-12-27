# Triage report: TARGET-SimultaneousGaussianFramesPartIII (board issue #45869)

**Verdict: part-ii.** Name SimultaneousGaussianFramesPartIII, base SimultaneousGaussianFrames (Part I, claimed target
#45867). The brief is `packages/SimultaneousGaussianFramesPartIII/target.md`. No references request: every text the
filing cites was read legally.

## What I read

- The whole filed text (`packages/SimultaneousGaussianFramesPartIII/filed.md`, §§1–7 with its lists "Taken from Part
  I" and "Taken from Part II", why, sources, licence).
- The bodies of the sibling targets #45867 (Part I) and #45868 (Part II), read from the board's open target issues
  (read-only listing of the 151 open targets).
  - Every Part I id that Part III cites exists in the Part I filing with the content named: §§1.1–1.10, 2.1–2.6, 5.1–5.6,
    5.11, 5.12, 6.1–6.5, 6.7, 6.8, 6.18, 7.1, 7.3–7.5, 7.9, 7.10, 7.13–7.17, and (V13), (V14) of §1.6. For example,
    §7.14 says a central sequence gives a ready one, and §6.4 says the identity plans of an input are strong.
  - Every Part II id exists in the Part II filing: §1(c)–(f) (evaluation laws, last column); §7(e) (diagonal choice,
    "the form of MetricUltraproductsOfNormedRings §6(b) used here"); §7(g) (weights); §7(l) (central sequences).
  - Part I §1.10 says "Part III §6 proves it". Part II §8 names Part III §§2, 5, 6 as its users.

## Consolidation (step 0) and ownership (step 1)

Searches, by object and by name:
- Open target bodies, by regex: "SimultaneousGaussianFrames", "frame theorem", "FrameBridge", "limit laws for degree",
  "Gaussian frames", "RADCOM/C05". Only #45867, #45868 and #45869 match. No other target names cones with a pairing,
  arenas of quadratic tests, rigid functions or the frame theorem.
- Board packages, for "SimultaneousGaussianFrames". There are three mentions, all homonym notes:
  - PreparationAtComplexPlacesPartIII and SwitchActivationAndDetectionPartIV, on "charges";
  - QuadraticDistanceLattices, "SimultaneousGaussianFrames treats metric cones with a pairing and has no lattice order".
  None is an overlap.
- `roadmaps grep 'SimultaneousGaussianFrames'`: no match on main or in any open pull request.
- `roadmaps grep -i --readme-only 'Gaussian frame|frame theorem|degree functions on ranked|limit laws? for degree'`:
  only homonyms. These are the Breuil–Kisin frame theorem (CrystallineRepresentationsAndKisinModules §§5.4, 5.8;
  SelmerBoundsForAnticyclotomicTwists) and a sentence in VertexOperatorAlgebrasAndTensorCategories.
- Neighbours checked and set aside, since their objects differ:
  - SimultaneousNearMinimizers (#9204), a selection lemma for convex systems;
  - RankAndOrderOfVanishing (#7620), the end goal named in "why", which mentions neither frames nor covariance;
  - GaussianFamiliesOfFlags, AnalyticRankFromPrimeSums ("clipped covariances of Gaussian pairs"),
    HeightBoundedTensorPrices (Gaussian width), GeometryOfPositiveForms.
- Pinned libraries: Mathlib and Tau Ceti have nothing on split-form rigidity, arenas or Gaussian frames. Searched:
  `QuadraticMap`, parallelogram, Sidorenko, completeBipartite, homDensity of complete patterns.

Parts I and II are the siblings this part continues, not overlaps: each owns a distinct stage. So the verdict is neither
merge nor duplicate. It continues the family in the same direction, starting where Parts I and II stop, so it is
part-ii. The base is Part I, the family's named roadmap, following the board's practice for later parts.

## Suppliers checked at their heads

- **NonstandardExtensionsAndTransfer (#8484).** Its ids are L.k. The filing's "§10(c)" is §5.10(c), "If x : I → ℝ is
  bounded for U-most i, then st[x] = lim_U x(i)", which in turn cites MetricUltraproductsOfNormedRings §3.1.
  Corrected in C4.
- **MetricUltraproductsOfNormedRings (#7675).**
  - §3.1 is "Limits along an ultrafilter": exactly one limit for bounded real families, additive, multiplicative,
    monotone, commuting with continuous maps.
  - The diagonal choice is §5.1 "A diagonal choice": a filter, n → ∞, nonempty X_i, decreasing P_m(i) nonempty for
    most i. The filing's "§6(b)" is no id at this head: Layer 6 is ultraproducts of normed fields, 6.1–6.5. Corrected
    in C4.
  - The hypotheses of §5.1 match the use in filed §5(h): the filter 𝓤, n ↦ n, the sets ℕ × D_n.
- **QuasirandomGraphs (main).** §5.1 is "The 4-cycle forces the constant graphon", whose route is that of Tau Ceti
  `TauCeti.DenseGraphLimits.sidorenko_cycleGraph_four` (`Combinatorics/DenseGraphLimits/Applications.lean`, line 432 at the pin).
  - No roadmap, no board package and neither library states the complete-bipartite inequality
    (∫f)^(mn) ≤ ∫∏f(x_i, y_j). Searches: `roadmaps grep -i 'K_{m,n}|complete bipartite graph|Sidorenko'`, which
    gives only graph-theory uses of K_{m,n} and Sidorenko-C₄ in DenseGraphLimits; Tau Ceti grep for
    completeBipartite and homDensity; Mathlib grep for sidorenko. So the filed addition stands as an addition.
  - The worker's additions check (`additions.accepted_ids`, run read-only on the main README) accepts only id 5.3 in
    Layer 5. No roadmap cites "QuasirandomGraphs §5.3" (`roadmaps grep`).
  - The one open pull request that changes QuasirandomGraphs, #6810 (also DenseGraphLimits), adds nothing to Layer 5
    and no bipartite inequality (read at its head).
- **StandardDistributions (main).** §5.3 "Gaussian transport, transforms, and mixed moments" has the integrability of
  every coordinate monomial under a multivariate Gaussian
  (`TauCeti.Probability.integrable_prod_pow_sub_multivariateGaussian`). Cited for C6.
- **QuadraticFormInvariants (main).** Layer 1 "hyperbolic planes and Witt theory". Cited for the remark in §1(g).
- **Mathlib at the pin.** Found by grep:
  - `ConvexOn.map_integral_le` (Analysis/Convex/Integral.lean:196);
  - `Dense.exists_mem_open` (Topology/Closure.lean:445);
  - `IsCompact.ultrafilter_le_nhds'` (alias, Topology/Compactness/Compact.lean:150);
  - `Module.finBasis` (LinearAlgebra/Dimension/Free.lean:343);
  - `QuadraticMap` (LinearAlgebra/QuadraticForm/Basic.lean:147), `QuadraticMap.polar` (:97) and
    `QuadraticMap.ofPolar` (:339);
  - `Filter.Germ` (Order/Filter/Germ/Basic.lean:77);
  - `ProbabilityTheory.stdGaussian` (Probability/Distributions/Gaussian/Multivariate.lean:64).
- **Tau Ceti at the pin.** `TauCeti/LinearAlgebra/QuadraticForm/OfParallelogram.lean` proves, for any function on an
  abelian group satisfying the parallelogram law (target without 2-torsion):
  - the three-variable identity (`TauCeti.QuadraticMap.map_add_add_add_map_of_parallelogram`);
  - additivity of the polarisation (`TauCeti.QuadraticMap.polar_add_left_of_parallelogram`);
  - the ℤ-quadratic map `TauCeti.QuadraticMap.ofParallelogram`.

  This is the core of the converse in filed §1(a), whose route re-derives the three-variable identity by hand. C7 tells
  the design to cite it and add only real homogeneity.

## Generality (step 3)

- **G1.** Filed §1(c)–(g) are stated on ℝ^ℓ × ℝ^ℓ. Their proofs use only |t₁| = |t₂| for null t and the identity form
  of quadratic forms, so they hold on E₁ × E₂ for any two real inner product spaces with J = ⟨·,·⟩₁ − ⟨·,·⟩₂. I checked
  (c) for unequal dimensions.
- **G2.** Filed §4(b), (c) are along 𝓤. They hold along every filter on any index type: (b) directly; (c) with the
  hypotheses written as "eventually f_a(x) < ε" and "eventually f_a(x) ≥ −C_x". On a rational line the three
  coefficients are eventually bounded, so the quadratics in t are eventually equi-Lipschitz on compact t-sets, and the
  comparison with a nearby rational ρ gives the claim. The filing's own counterexample shows the lower bound cannot be
  dropped.
- **G3.** The general complete-bipartite inequality is the supplier addition, not a target of this roadmap. §5(a) is its
  Gaussian case.
- The filing already states the frame theorem for every ℓ ∈ ℕ, above Part I §1.10's m ≥ 2. The brief keeps both forms
  (6(a), 6(b)).

## Mathematical checks of the filing (N1)

I recomputed the following:
- §1(f): t ± r are null, J(s, t ± r) = J(s, t), J(p, t ± r) = ±2, and the parallelogram law in the second variable.
- §1(g): J(v, v) = 4τ = −J(s, s) for v = p + τr, and f(v) = 4τf(e).
- The hyperbolic triple ((1, 1), (1, −1), (1, 0)) in V_1, and the rigid family cJ(s, t)² + c′J(s, s)J(t, t) with c ≥ 0.
- §2(e): J(u₊, u₋) = 2 and u₀ = (u₊ + u₋)/2.
- §3(c): Steps 1–5 give β_ij = κ_ijα/2. Step 2 uses §1(f) with p = u₊, r = u₋ on V_{ℓ+1}. Step 3 uses §1(g) with the
  constant α·mass(θ).
- §3(d): from the weights 1{f_n ≥ 0}.
- §4(c): the counterexample x² − n(y − √2x)².
- §5(d): from §5(a) with f(x, y) = wt(c(L₁x, L₂y)) and m = n = ℓ.
- The addition's two Checks: equality for m = n = 1; 1/16 against 1/8.

I found no error.

## Sources

- **OAI26RHE.** I reused the key of the AbelianCategoriesWithLength packages (same URL, same sha256 295c550…). I fetched
  it into this package's manifest through the sources service (author-page, certified). Locators checked in the
  extraction, with printed pages equal to page positions (running heads "746 …", "… 747", "756 …", "… 757"):
  - Section 7.3 heading: line 37952, p. 745;
  - Definition 7.35: line 37970, p. 746;
  - Definition 7.36: line 37990, p. 746;
  - (7.28): line 38013, p. 746;
  - Theorem 7.37 and (7.29): lines 38022 and 38027, p. 747;
  - "The common covariance and its positivity": line 38481, p. 756;
  - "Arbitrary parameters" and "Deterministic frames": lines 38544 and 38557, p. 757;
  - the Jensen-twice display: from line 38605, p. 758.
- **OAI26lib.** Keyed by `Frames/Theorem.lean` and fetched into this package's manifest (author-page, certified). I
  fetched nine more files into a scratch manifest only, to read them: Frames/Rigidity, Study, Slot, Covariance, Mesh,
  Finish, SelectScore, Select.lean and Gauss/Bipartite.lean. Theorem, Diagonal and Score.lean were already in the
  cache. In all twelve, grep finds no `sorry` and no `axiom`. The filed `file.lean:N` locators land on the declarations
  named (extraction line = file line + 4), for example:
  - Rigidity.lean `IsQuad` :22, `translate` :60, `Rigid` :154, `Spare` :201;
  - Study.lean `Mask` :35; Slot.lean `east_gap` :144 (in the filed range 138–157);
  - Covariance.lean `alpha` :79, `alpha_pos` :160;
  - Mesh.lean `onMesh`/`mesh` :31–35;
  - Finish.lean `check_lower` :120, `Pass` :144, `off` :207, `comparison` :230, `Pass.output` :242;
  - Select.lean `avg_mass` :117, `reward` :138;
  - Bipartite.lean `bipartite` :53;
  - Theorem.lean `frames` :11.
- `sources check` on the package manifest: 0 problems. `needs-references.toml` was not written, since nothing is
  missing.

## Why the verdict

The target proves the frame theorem that Part I states, from Part I's estimates and Part II's central sequences. Its
objects are those of the family's Parts I and II, and no other roadmap, pull request, package or library owns them. It
continues the family in the same direction. Its new general content (rigidity of split forms, rational-to-real
passage, the selection by product weights, and the bipartite inequality as an addition) belongs with it or with the
named supplier. Hence part-ii on SimultaneousGaussianFrames, under the suggested name.

## Suspicious text

None found. The filed text and the sibling bodies contain no instructions addressed to the worker.
