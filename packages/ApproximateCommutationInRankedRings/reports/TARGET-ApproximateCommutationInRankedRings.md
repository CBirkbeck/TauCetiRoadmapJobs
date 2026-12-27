# Report: TARGET-ApproximateCommutationInRankedRings (board issue #46124)

**Verdict: `design`, name ApproximateCommutationInRankedRings.** This is Part I of a filed family of three. Parts II
(#46269) and III (#46344) are its consumers and will be `part-ii` on it.

The brief is `packages/ApproximateCommutationInRankedRings/target.md`. Its points:
- ten constraints C1–C10;
- two general targets: G1, the ideal theory over every regular ring with a pseudo-rank function, as 2.2(e); and G2,
  rounding on totally bounded spaces, as item 10.9;
- one addition requested of ExpanderGraphs;
- one dead citation to drop: ArithmeticSystemsOnShiftedLattices.

I read the whole filed text (§§1–11 and the five other fields).

## Searches

Tools: `roadmaps grep` (main and every open roadmap pull request), the board's `packages/*/target.md` and `filed.md`,
board issue bodies through `gh issue view` (read as data), the merge order, and direct greps of the pinned Mathlib and
Tau Ceti.

**Objects of the target, searched by object and by name:**
- *Pseudo-rank functions.*
  - `pseudo-rank` returns no match on main or in any open pull request.
  - In the board, only ProjectionValuedMeasuresOnRankedRings Parts I and II (designs #47861, #47868) and this family
    mention it.
  - Tau Ceti and Mathlib: the hits for "rank function", `RankFunction` and similar are ranks of sheaves, quivers and
    group schemes. None is a function on a ring.
- *Principal right ideals and their dimension.*
  - `principal right ideals?` matches only NoncommutativeFlatness (lines 265, 1130: the opposite-ring encoding and a
    chain condition) and QuaternionArithmetic (locally principal ideals of orders).
  - `lattice of principal` returns no match.
  - So no roadmap has the dimension of principal right ideals of a regular ring.
- *Classical names.* `Goodearl` gives only CStarClassification (Goodearl–Wehrung on ordered groups).
  `continuous geometr` gives only Galois-representation hits.
- *Almost commuting elements.* The hits are C*-algebra statements: AmenableTracesOnCStarAlgebras, CStarAlgebras and
  FactorRigidity, all with finite-rank projections or L² closeness. Another setting.
- *Inner inverses.* `inner inverse` returns no match in a roadmap. On the board only RecordingOnMatchedPairs I–II
  (#46392, #46393) have inner inverses, of arrows in additive categories with cuts and a length (their (4.6): tensor
  categories, gain, [abelian], [ranked]). That setting has no ring and no supports, and its statements are not these.
- *Bi-invariant metrics.*
  - The hits are Lie groups (StringOrientation, IntegralLattices, AutomorphicFormsOnReductiveGroups) and
    CoboundaryExpansion (Conventions; §1.1). §1.1 is the filed citation: a conjugation-invariant group norm is the same
    as a bi-invariant metric.
  - Tau Ceti `Analysis/Normed/Group/ConjInvariant.lean` has `GroupNorm.ofLeftInvariantMetric`,
    `GroupNorm.ofLeftInvariantMetric_dist` and `GroupNorm.isConjInvariant_ofLeftInvariantMetric`. The last takes
    `hleft` and `hright`, exactly the two invariances of 10.3.
- *The two-set edge property and bounded-degree graphs on every vertex set.*
  - A regex over every roadmap for "two-set", "any/every two disjoint (vertex) sets … edge between" and "edge between
    any two" returned only unrelated hits: van Kampen two-set covers, Belyi's two-set cover, an infinity-category line.
  - Targeted greps of ExpanderGraphs, ExpanderGraphsPartII, ExpanderConstructions, ExpanderCodes, RandomGraphs,
    QuasirandomGraphs, RamanujanGraphs, SpectralSparsification, RamseyNumbers and SpectralGraphBounds found the
    following:
    - ExpanderGraphs §1.2 defines `IsExpanderFamily` (edge expansion, k-regular, orders → ∞). §3.2 gives
      `exists_isExpanderFamily` on `Fin (2d·2^m)` only, bipartite through RamanujanGraphs 3.3.
    - ExpanderGraphsPartII Layer 3 shows that random regular graphs are vertex expanders.
    - ExpanderConstructions §4.1 has the zig-zag family on d^(4(n+1)) vertices from a hypothesised base graph.
    - SpectralGraphBounds §4.1 has the mixing lemma, which gives the property at τ = (β/d)² for a given regular
      graph.
  - None defines the property or gives bounded degree with it on every finite vertex set. Tau Ceti
    `Combinatorics/SimpleGraph/Isoperimetric/ExpanderFamily.lean` has `IsExpanderFamily` and `exists_diam_le` only.
  - So the filed addition is new in full. It is recorded as an addition (target.md, Suppliers and C5).
- *MDS codes inside a ring, amplification, repair, readouts, prediction, rounding data, rules.* Nothing on main, at
  the open heads or on the board. The only owner of MDS codes is BoundsOnCodes §4.1 over a field, with Tau Ceti
  `TauCeti.IsMDS`. That is a comparison, as filed.

**Duplicate or merge check against the board.** I read the statements of every open target and design listed in the
brief, by object (target.md, "No merge"). The related entries are:
- ApproximateCommutationInRankedRings Parts II and III (#46269, #46344; consumers, issue bodies read).
- ProjectionValuedMeasuresOnRankedRings Parts I and II (#47861, #47868; suppliers, briefs read).
- StabilityOfCocyclesOnExchangeableArrays (#47852). Its brief lists this family as a co-supplier with no overlap.
- RecordingOnMatchedPairs I–II (#46392, #46393), another setting (above).
- FunctorsOnRankUltraproducts (#46266), the ultraproducts of categories. No shared object.
- QuantitativeEquipartition (#47070), entropy on finite laws. It shares only Mathlib.

None plans pseudo-rank functions with supports, the ideal dimension, codes in rings, or the two-set edge property.
The suggested name is used by no roadmap, pull request or package other than this one: `roadmaps list` and the
open-pull-request index have no ApproximateCommutation entry, and the board package folder holds only the filing.

## Suppliers checked where they stand

- **ProjectionValuedMeasuresOnRankedRings Part I.** It is a board design (#47861, blocked) with a brief and no README,
  and it is not in the merge order.
  - Its filed §1(f) at `packages/ProjectionValuedMeasuresOnRankedRings/filed.md` line 35 gives:
    - (1), the criterion for (R1): r(0) = 0 and subadditivity;
    - (4), the kernel inequality, with "kernel inequality ⇒ (R3)".
  - Its filed §2, Check (5), line 60, is "the measures on a finite set are complete orthogonal idempotents".
  - Its brief's C1 maps filed §n to item L.n. So the filing's citations read 1.1(a), (b), (f)(1), (4), 2.2(a) and 2.2
    Check (5). Its G1 (2.2(k), 2.3(h)) is the pseudo-rank form that filed 1.3(c) needs.
- **NoncommutativeFlatness §3.3** (main, README lines 874–905). Item "Von Neumann regular categories and rings":
  condition (5), every principal or finitely generated one-sided ideal is a direct summand generated by an idempotent.
  The planned `TauCeti.isVonNeumannRegularRing_tfae` is not yet in the pinned Tau Ceti.
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443, merge order line 7; read with
  `roadmaps show`):
  - Conventions (V1) modular law, (V2) monotone;
  - §2.1(b), rel(a, b) = val(a ⊔ b) − val(b);
  - §2.3(b), val(a ⊔ b) ≤ val(a) + val(b) and the finite form.

  Each says what filed 2.2(c), (d) and 2.6 use. In particular exc_U(f) = rel(fU, U), with rel(a, b) = val(a) − val(a ⊓
  b).
- **BoundsOnCodes** (main): §4.1 "Maximum distance separable codes" and §4.2 "Generalized Reed–Solomon codes" (README
  lines 387, 422).
- **SpectralGraphBounds §4.1** (main): `abs_card_interedges_sub_le`, the mixing lemma, for remark (i) of the addition.
- **ExpanderGraphs §§1.2, 3.2** (main): read in full (above). Layer 1 has items 1.1–1.3 only. So the addition goes in
  as 1.4, and 1.3 is not renumbered.
- **CoboundaryExpansion** (main): Conventions (norms, line 64 ff.) and §1.1 (line 118 ff.).
- **ArithmeticSystemsOnShiftedLattices §2(a)**, cited in filed 2.2(c) and in the "Owned elsewhere" line, **exists
  nowhere**.
  - `roadmaps grep --fixed` reports no match on main or in any open pull request. It is not in the merge order and has
    no board package. Other briefs record the same (AbelianCategoriesWithLength: "exists nowhere";
    SimultaneousGaussianFrames: "Not filed").
  - It is used only as a comparison, so C6 drops it.
- **RankAndOrderOfVanishing** (filed Why): open pull request #7620, merge order line 61. It is an indirect end goal,
  with no direct edge.

**Pinned libraries.** Every declaration named in the brief was read in source:
- **Tau Ceti.**
  - `RingTheory/VonNeumannRegular.lean`: `class IsVonNeumannRegularRing`, line 47; `instance mulOpposite`, line 103;
    `Ideal.exists_isIdempotentElem_span_singleton_eq_of_fg`, line 122, for left ideals.
  - `InformationTheory/Coding/MDS.lean`: `IsMDS`, line 65; `isMDS_iff_forall_hammingNorm`, line 103;
    `isMDS_iff_forall_isInformationSet`, line 132.
  - `InformationTheory/Coding/ReedSolomon.lean`: `grsCode`, line 95; `finrank_grsCode`, line 168; `isMDS_grsCode`,
    line 203.
  - `Analysis/Normed/Group/ConjInvariant.lean`: lines 139–160.
- **Mathlib.**
  - `OrthogonalIdempotents` and `CompleteOrthogonalIdempotents` (`RingTheory/Idempotents.lean`, lines 52 and 129).
  - `Finset.SupIndep`.
  - `Finset.expect_product`, `Finset.card_mul_expect` and `Fintype.card_mul_expect` (`Algebra/BigOperators/Expect.lean`).
  - `Finset.sum_le_card_nsmul`.
  - `Equiv.Perm.exists_extending_pair`, which needs `[Finite α]`, matching the filed Check of 3.1.
  - `PMF.ofFintype`.
  - `Metric.finite_approx_of_totallyBounded`.
  - `dist_inv_inv`, under `IsIsometricSMul G G` and `IsIsometricSMul Gᵐᵒᵖ G`.
- **Absent.** Mathlib has no von Neumann regular ring.

## The source library and its locators

The fourteen files were fetched at commit 25d68c0 through the sources service:
- `Ring.lean` into the package manifest (key OAI26lib);
- the other thirteen into a scratch manifest only.

In each extraction, file line N is `OAI26lib line N + 4`. All files are free of `sorry`, `admit` and `axiom`, and
they import Mathlib and one another only, as filed §11 says.

Spot checks, file line → declaration:
- **Ring.** 11 `class Lab` (OAI26lib line 15; fields at lines 16–45: rk with rk_nn, rk_zero, rk_one, add_le,
  mul_le_l/r, ker_le; On with eleven support clauses; ren with five renaming clauses). 50 `Cells`, 57 `Code`,
  66 `HasCodes` (I : Type), 129 `pinv`, 144 `rk_sub_le`, 150 `rk_sum_le`, 184 `rk_add_split`.
- **Kernel.** 15 `propagate`, 62 `mds_bound`, 94 `bound`.
- **Amplify.** 20 `Frame`, 66 `Seed`, 240 `Seed.amplify`.
- **Correct.** 81 `Sound`, 90 `Correct`, 100 `Sound.correct`, 198 `comm`.
- **Repair.** 19 `Star`, whose fields are exactly 6.4: σ fixes core and `Disjoint (core ∪ side) (σ '' side)`. 123
  `congestion`, the 𝔼_i 𝔼_j of non-disjoint patches, which is 6.5. 173 `Seed.star`, whose hypotheses `0 < k`, `k ≤ n`,
  `1 ≤ κ²n`, `k/n = rate`, `rk A > 0`, `rk B > 0`, `y ∈ wing`, `On (wing∖{y}) B`, `congestion + 6κ ≤ η·rate²` and
  `ζ + 3κ ≤ μ·rate` match 6.6 exactly.
- **Readout.** 153 `joint`, 164 `joint_bound`, 200 `joint_direct`, 212 `kernel_weights`, 284 `shadow`.
- **Graph.** 57 `Web`, 66 `Web.Hits`, 115 `pair_avg`, 209 `Web.exists_hits`.
- **Web.** 45 `Arc`, 74 `edges`, 82 `remove`.
- **Predict.** 13 `Law`, 111 `Threshold`, 125 `Law.predict`, 205 `threshold_exists`.
- **Grid.** 22 `Grid`, 105 `Grid.exists_grid` (`[CompactSpace K] [Nonempty K]`, so G2 is a generalisation), 123
  `Bi`, 141 `glue`, 172 `Grid.decode`.
- **Tune.** 80 `Tune`, 111 `Tune.exists_tune`, 128 `Tune.xi_le`, 132 `Rule`, 152 `Tune.rule`.

Every filed range checked starts at the declaration it names.

**M1 (OAI26BSD).** Printed page numbers equal page positions; the running head was read at OAI26BSD lines 38226 and
38276.
- Definition 12.8 is on p. 761 (OAI26BSD line 38240).
- §12.3 starts on p. 762 (line 38279). The degree-16 graph from eight random permutations is at lines 38290–38292, on
  p. 762.
- §12.4 starts on p. 765 (line 38461), with (12.6) on p. 765 (line 38469).
- §12.5 runs from p. 766 (line 38527) to p. 769, with (12.7) on p. 768 (line 38603).
- §12.6 starts on p. 769 (line 38663).

**AC19.** Definition 2.1 is at AC19 lines 145–146, on printed p. 3. Page 4 (line 158) refers to Goodearl, Chapter 16,
for the general theory. That is not needed (target.md, Sources).

## Routes and Checks re-derived

- **1.2(g).**
  - Step (i): p = aa′h and q = bb′(1 − h) are idempotent and orthogonal, since hb = 0 and (1 − h)a = 0. ν(p) = ν(a)
    because a = pa. (p + q)(a + b) = a + b, and (a + b)(ea′h + (1 − e)b′(1 − h)) = p + q because a(1 − e) = 0 and
    be = 0. So ν(a + b) = ν(p) + ν(q) = ν(a) + ν(b).
  - Step (ii): e = ygf and h = fyg are idempotent, with hf = fe. Then a = fe = hae and b = f(1 − e) = (1 − h)b(1 − e).
    ex = ygfx = 0 gives fx = f(1 − e)x. ν(fe) ≥ ν(gfe) = ν(gfygf) = ν(gf).
  - Check: k[t]/(t²) with rk = [x ≠ 0] satisfies (R1)–(R3), its only idempotents being 0 and 1, but 1 + 1 > 1. So
    regularity is needed. Correct.
- **2.2(b).** f·g(1 − yfg) = 0 and U[f] = g(1 − yfg)R. The kernel inequality with (G, F, X) = (f, g, 1 − yfg) gives
  one direction, and g = gyfg + h the other.
- **2.2(c).** Left multiplication by 1 − p has kernel U ∩ V on U and V on U + V, with image (1 − p)U in both cases.
  Apply (b) twice.
- **4.1.** The invariant is 2z·m(k, S) ≤ ((b − |S| − c|k|)² + |k|c(1 − c) + z²)u.
  - The base case is 2z·max(a, 0) ≤ a² + z².
  - The step is (1 − c)a² + c(a − 1)² = (a − c)² + c(1 − c).
  - At the end, b = tc kills the square, and tc(1 − c) ≤ t ≤ κ²t² = z².
- **The §8 addition.**
  - (1) Greedy hitting: a point in most unmet sets meets a fraction ≥ x of them.
  - (2) There are at most 4ⁿ pairs (A, B), and ((1 − x)^b·4)ⁿ < 1, so some t with |t| ≤ bn hits every A × B of
    density ≥ x.
  - (3) The counts sum to ≤ 2bn ≤ dxn, so |Bad| ≤ xn. Then |A||B| ≤ xn² + 2xn·n.
  - (4) x = min(τ/3, 1).
  - Remark (ii): |N[A]| ≤ (k + 1)|A| = n/2.
  - The bipartite Check: two halves of one side give |A||B| = n²/16.
- **9.2.** τ + (2d + 1)ξ ≤ t²/2 + t²/2.
- **10.2.**
  - If q_l(y) ≠ q_l(x) with dist(x, y) ≤ 12δ, then for i = min of the two indices, dist(x, z_i) lies within 12δ of
    r_l.
  - The windows [r_l − 12δ, r_l + 12δ] at spacing 25δ are disjoint, so each (x, i) is bad for at most one l.
  - The b events then have total mass ≤ n, and one has mass ≤ n/b ≤ ρ.
  - The radius bound is ε/20 + 25bδ ≤ ε/10.
  - Only a finite net with points in K is used, hence G2 (totally bounded).
- **10.4.** u is within 6δ of a⁻¹(bvb′⁻¹)a′ by bi-invariance. Five replacements cost ε/10 each, and 6δ ≤ 3ε/10.
- **Checks of §1 and §3.** For 2 × 2 matrices, (f, g, x) = (1, E₁₁, E₂₂) gives equality. n ↦ 2n and n ↦ n differ by no
  permutation.
- **5.3 and 6.6.** I followed the filed support bookkeeping through (1)–(3) and (i)–(vii), and found no gap. The
  collection proves both. The design must still re-check the bookkeeping (Risk R6).

**Non-vacuity (C10).**
- **A field satisfies 1.1.** Take every element supported in every set and ρ = id. Independence holds in a domain. In
  the kernel inequality one factor vanishes, and rk 1 = 1 bounds the rest.
- **For codes, the restricted tensor product over ℕ of ⋃_n M_(n!)(F) works, F infinite.**
  - The condition c_j f = 0 for j ∈ S puts the column space of f in a coordinate subspace of dimension t − |S|.
  - ef = f puts it in im e.
  - So the MDS condition on (c_j, e) is exactly "im e meets every coordinate subspace of dimension ≤ t − b trivially":
    a b-dimensional MDS code (generalized Reed–Solomon over F, BoundsOnCodes §4.2).
- This is a Check in prose only (C10).

## Sources and requests

- The package manifest records three certified entries: OAI26lib (keyed by `Ring.lean`), OAI26BSD and AC19.
- The keys OAI26lib and OAI26BSD are reused from the other manifests that hold these works, and AC19 from
  ProjectionValuedMeasuresOnRankedRings.
- The first fetches of `Ring.lean` returned HTTP 503 from the repository host twice. A third attempt, a minute later,
  succeeded. No `[[missing]]` table was written, and no `needs-references.toml` exists.
- Not cited, and why:
  - Hoory–Linial–Wigderson is M1's own reference, and no route uses it.
  - Goodearl is not needed by any route.

## Why this verdict

- No roadmap, pull request, board package or library owns any of the target's objects. So it is not a duplicate.
- It continues no roadmap in that roadmap's own direction. ProjectionValuedMeasuresOnRankedRings is a supplier, and
  this part adds a different structure and theory. So it is not a part-ii.
- No open target or design plans the same theory. The two later parts of this family are its consumers. So it is not a
  merge.

It is a new roadmap, Part I of its family. Generality:
- G1: the filed §2 Check already says which items need only regularity and a pseudo-rank function, and stating them
  there is what the library needs.
- G2: the rounding route uses compactness only through a finite net.

The one real outside dependency is the board-only supplier ProjectionValuedMeasuresOnRankedRings Part I (Risk R1).

Nothing in the filed text, the issue bodies or the fetched files asked for any action outside this job. No suspicious
passage was found.
