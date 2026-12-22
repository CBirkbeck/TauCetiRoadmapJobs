# TARGET-ExtractionOfGaussianFlagsPartV: triage report

Board issue #42167. Verdict: **part-ii** on ExtractionOfGaussianFlags, under the name
ExtractionOfGaussianFlagsPartV. The brief is `packages/ExtractionOfGaussianFlagsPartV/target.md`.

## What I read

- The whole filed text, `packages/ExtractionOfGaussianFlagsPartV/filed.md`.
- The sibling triages:
  - `packages/ExtractionOfGaussianFlags/target.md` (Part I, design #43145);
  - `packages/ExtractionOfGaussianFlagsPartII/target.md` (design #43177);
  - `packages/ControlledPermutationNetworks/target.md` (design #42691);
  - the triages of HyperfiniteLengthCategories I–IV and VI;
  - `packages/HyperfiniteLengthCategoriesPartIII/target.md` (C4 and C9 there);
  - `packages/SamplingFromExpandingNetsPartII/target.md` (its homonym note).
- The untruncated issue texts of the sibling targets that have no file, read only with
  `gh issue view`:
  - ExtractionOfGaussianFlags III, IV and VI (#42165, #42166, #42168), and Part I (#42163);
  - VerticalFluxReduction I–III (#42191–#42193);
  - RestrictionToSynchronizedIntervals I–VIII (#42327–#42334);
  - InternalWeakCurves I–II (#42777–#42778).
- The filed texts of HyperfiniteLengthCategories I–IV and VI. I checked every HLC section and clause
  that this filing cites.
- On main:
  - RandomMatrices §§0.1 and 2.5;
  - MartingaleCentralLimitTheorem Layer 1 and its Scope;
  - SteinsMethodForNormalApproximation's Scope;
  - StandardDistributions §1.10.
- At open PR heads:
  - ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 3.1–3.3 (#7443), via `roadmaps show`;
  - ContinuousRankLatticesAndFiltrationsPartII §4.5 (#7002).

## Searches

Each search was by mathematical object, with `roadmaps grep -i --readme-only` (main plus 452 open
heads) unless noted.

| Object | Pattern(s) | Result |
| --- | --- | --- |
| Rank of a random 0/1 map | `random (0/1\|binary\|Bernoulli\|01\|zero.one) (matri\|map)`, `rank of a random`, `expected rank`, `random (linear combination\|substitution).{0,60}rank` | no hit. "Expected rank" occurs only for vector-bundle stacks (VirtualFundamentalClass) and CM modules |
| Semistable families of subspaces | `semistable (famil\|at)`, `subspace (arrangement\|configuration).{0,60}semistab`, `Brascamp.?Lieb`, `operator scaling`, `non.?commutative rank\|Edmonds.{0,20}problem`, `King.{0,20}(criterion\|stability)` | only semistable abelian varieties and Galois representations, and the functional Brascamp–Lieb inequality (IsotropicConvexBodies, LogConcaveFunctionalInequalities). No geometric or subspace form |
| Profile lemma | `profile lemma` | one unrelated hit (ArithmeticDynamics) |
| Calibrated systems, beams, waves of rays | `calibrated system` | no hit. Board: only SamplingFromExpandingNetsPartII names "rays, opposed pairs, spin, waves", as homonyms |
| Lindeberg replacement | `lindeberg`, `Lindeberg replacement\|replacement inequality`, `martingale difference.{0,120}(smooth\|C\^?3\|third\|Lipschitz second\|replac)`, `(replac\|swap).{0,80}martingale`, `conditional variance.{0,60}(constant\|determin)` | asymptotic Lindeberg–Feller only (BinomialToBlackScholes, MathematicalStatisticsAsymptotic 1.2, InfinitelyDivisibleLawsAndTriangularArrays, EntropyProfilesAndGaussianModelsPartII, GibbsSpecifications…). Independent replacement only (RandomMatrices §2.5; RandomPerceptrons §7.3). SteinsMethodForNormalApproximation leaves replacement to RandomMatrices §2.5. MartingaleCentralLimitTheorem uses McLeish's product method. No martingale replacement inequality |
| Squared Gaussian hinge | `E ?max\(.{0,20}Z.{0,10}, ?0\)²\|stop-loss.{0,40}(second\|degree two\|squared)` | one identity in EntropyProfilesAndGaussianModelsPartII 750 (4∫G = 2E max(dZ, 0)²), not an expansion |
| Library files of this part on the board | grep of every `packages/*/filed.md` and `target.md` for `XTR/Lab`, `Lab/`, `Dither`, `Taylor.lean`, `Lookup/` | only CPN (Lookup locators, as consumer notes), Part I and SamplingFromExpandingNetsPartII (comparisons) |
| Board packages naming this part | `ExtractionOfGaussianFlagsPartV` in `packages/*/{filed,target}.md` | Parts I and II (scope), CPN (consumer), SamplingFromExpandingNetsPartII, SimultaneousFeasibilityOfPricesPartIII and ActivationOfProjectedProductsPartIV (homonyms only) |
| Consumers among targets without files | `ExtractionOfGaussianFlagsPartV` in the issue texts listed above | only #42168 (Part VI) |

**Pinned Tau Ceti.** `grep -rl -i lindeberg` finds:

- `Probability/Moments/Lindeberg.lean`, the independent replacement
  `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` and its one-variable and bounded forms,
  for C^(r+1) tests with matched moments;
- the CLT files `CentralLimitTheorem/{Lindeberg, Multivariate, ConditionalVariance}`;
- the Wigner and circular-law replacement files.

None of these treats martingale differences. The Gaussian moments are in
`Probability/Distributions/Gaussian/Moments.lean`, including
`TauCeti.Probability.integral_abs_pow_three_gaussianReal`.

**Pinned Mathlib.**

- `ProbabilityTheory.gaussianReal_conv_gaussianReal` and
  `ProbabilityTheory.gaussianReal_map_const_mul` (`Probability/Distributions/Gaussian/Real.lean`).
- `discrim_le_zero` (`Algebra/QuadraticDiscriminant.lean`).
- `sup_inf_assoc_of_le` (`Order/ModularLattice.lean`).
- `Submodule.finrank_sup_add_finrank_inf_eq` (`LinearAlgebra/FiniteDimensional/Lemmas.lean`) and
  `Submodule.finrank_map_le` (`LinearAlgebra/Dimension/Constructions.lean`).
- Neither library has length categories, flags, ensembles, semistable subspace families, or random
  0/1 maps of subspaces.

**Names.** "ExtractionOfGaussianFlagsPartV" is used by no roadmap on main or under `Completed/`, by
none of the 82 open roadmap pull requests in the job's list, and by no package other than this one.

## Why `part-ii` and no merge

- The six parts are filed as one family. Part I is triaged `design` (#43145) and Part II `part-ii`
  on Part I (#43177). This part follows that convention.
- The part continues the family toward Part VI, its only consumer. Its suppliers are Part I and the
  family's framework (HLC, CPN, CRLF-III).
- **CPN (#42691).** CPN's triage reads this target and assigns to it the collection's padded,
  relabelled and internal forms of CPN §§5, 7, 8 (its Scope, last Boundary, and its Consumers). The
  filed text here cites CPN for every general statement: "By CPN §8(a), cited and not proved
  again". This is real supply, not overlap. The brief's C3 says how §§1–2 become one-line
  corollaries.
- **Part IV §12 against §12 here.** Both are quotient lattices of cuts modulo small leakage, but in
  different settings:
  - Part IV §12 has one object V and a testable index set I, with the threshold "pebble-small
    against m" and loss = avg D.
  - Here there is an ensemble of objects V(ω), with the threshold p-tiny and leak = mean D
    normalised by mass.

  Both are instances of the convex-subgroup quotient that Part IV §12 asks CRLF-III to add. Neither
  part restates the abstract theory; each proves its instance. No merge: each would have the same
  supplier.
- **Part III.** Part III's averaged inequality D(x, z) ≤ 2D(x, y) + 2D(y, z) is the same pointwise
  inequality as §11(c) here, averaged in another setting. It is a one-line lemma in each, and
  there is no shared theory.

## Checks

### Routes checked by hand

- **§5, the profile lemma.**
  - The two step inequalities, at columns 2i + j and 2i + j + 1 of row b + i, add to
    D − 2e ≤ [r(b+i+1, 2i+j+2) − r(b+i, 2i+j)] + w(j+1) − w(j), with w(j) = (3/2)v(j) + v(j+1). I
    expanded both sides.
  - The columns stay below 2m (2i + j + 2 ≤ 2b² + b < 2b + 2b²).
  - w(b) − w(0) ≤ 5D/2 needs D ≥ 0, which follows from the increments.
  - The sums over j < b and over i < b² follow, with R(b²) ≤ B·r(m, 2m) by the cap hypothesis.
  - Finally, M(D − 2e) − 4BD = B²(D − 2e) − 3BD − 2Be.
  - The Lean statement cone (OAI26lib, Dither/Cone.lean, extraction line 52) has exactly the filed
    hypotheses. inc holds for all j, not only j ≤ 2m.
- **§6(a).** through(X, i+1) − through(X, i) = dim line(X, i). It follows from
  tail(i) = single_i(⊤) ⊔ tail(i+1), D(x, y) = dim(x ⊔ y) − dim y, and D(f(a), b) = D(a, f⁻¹b).
- **§7(a)–(c).**
  - (a) ε ≥ 0 from Z = ⊤, and the join bound by the modular identity.
  - (b) The step hypothesis of §5 holds with D = dim V and e = 2ε. Toggle is a bijection, so
    averaging §6(c) over A turns the right side into increments of r. Resampling x_j, with Z(x)
    independent of x_j, gives the left side.
  - (c) The arithmetic: 2M(dim V/2 + ε) + M dim V − 2(M(dim V − 4ε) − 4B dim V) = 8B dim V + 10Mε.
  - The Lean statements Stable.rank and Stable.cost_bound are OAI26lib (key file Dither/Rank.lean),
    extraction lines 138–140 and 203–205. They carry Testable t.Mat as a class argument.
- **§9(b)–(c).**
  - For hands of draws, Π_k deal(z_k) = join(y, L, D)(x).
  - From avg_y d ≤ 2β and invert a bijection, some y has d(y) + d(invert y) ≤ 4β. Then
    copies(y) + copies(invert y) = 2M gives one of the two with copies ≥ M.
  - The upper bound of the codec: non-sources contribute D(lo P, lo P) = 0.
- **§12(b)–(c) and §20(c).**
  - Complements give dim a + dim b =ₐ 1 by the valuation identity.
  - Each clause of (c) follows from the modular law (`sup_inf_assoc_of_le`) and the definition of
    Ports. For (x ⊓ y) ⊔ a = (x ⊔ a) ⊓ (y ⊔ a), the key step is b ⊓ ((y ⊓ b) ⊔ a) = y ⊓ b, by
    modularity.
  - §20(c) both ways: (⇐) a = a ⊓ (a′ ⊔ y) = y by modularity, with y ≤ a; then
    a ⊓ b = (a ⊓ b ⊓ c) ⊔ (a ⊓ b′ ⊓ b) = a ⊓ b ⊓ c.
- **§12(a) as an instance** of Part IV §12's addition: Γ = R_G, N = the p-tiny elements, a convex
  subgroup, and val = mean dim.
  - (V1) and (V2) hold for val.
  - The clause "wall a = wall b ⟺ dim a =ₐ dim b" sits under the hypothesis wall a ≤ wall b. It is
    the strict increase of v̄. The Lean's wall_eq_iff has that hypothesis (OAI26lib, Lab/Wall.lean,
    extraction line 176).
  - I also checked the route of the addition itself, as Part IV's issue text writes it:
    - rel(a ⊓ a′, b ⊓ b′) + rel(a ⊔ a′, b ⊔ b′) ≤ rel(a, b) + rel(a′, b′) is CRLF-III §2.1(h);
    - convexity of N gives (i);
    - val(a) − val(b) = rel(a, b) − rel(b, a) is §2.1(c), and makes v̄ well defined.
- **§15(a), spins.** (1[x ≥ i] − 1/2)(1[y ≥ j] − 1/2) expands to the filed formula with dim ⊤ = 1.
- **§20(a).** f² = sun f − flip(sun(flip f)). For the beam (X′, X) bent by sun∘flip f, the
  traces sum to ≈ 0.
- **§24(a)–(c).**
  - (a) With a = sZ + x, the defect is 0 unless |a| < |y|, and lies in [−y², y²]. The density of
    sZ + x is at most 1/(s√(2π)), so P(|sZ + x| < |y|) ≤ 2|y|/s.
  - (b) sZ + tZ′ ~ N(0, u²).
  - (c) The remainder at y = tZ is at most 2(|t|/s)t²|Z|³. E Z = 0 and E Z² = 1.
  - c₃ = 2E|Z|³ = 4√(2/π) (`TauCeti.Probability.integral_abs_pow_three_gaussianReal`).
  - φ_s′ = 2·owe(s, ·) and φ_s″ = 2·curve(s, ·).
  - The Lean statements taylor and heat (OAI26lib, Taylor.lean, extraction lines 48–50 and
    107–109) match. combo (line 89) is private.
- **A1.**
  - The telescoping H_j = E h_j(S_j) runs from H_n = Eφ(S) to H_0 = Eφ(sZ).
  - h_(j−1)(x) = E h_j(x + σ_jZ_j), because τ_(j−1)² = τ_j² + σ_j².
  - The Taylor remainder is bounded by min(My², K|y|³/6), from ∫_0^1 (1 − t)(h″(x + ty) − h″(x))y² dt.
  - The linear terms vanish: S_(j−1) is F_(j−1)-measurable, and h_j′ grows at most linearly. The
    quadratic terms agree because σ_j² is constant.
  - Note: the test x ↦ max(x, 0)² itself has a discontinuous φ″. A1 applies to the smoothed test
    E max(x + sZ, 0)², whose φ″ = 2 curve(s, ·) is Lipschitz with constant at most 2/(s√(2π)).
    This agrees with the filed Classification.

### Library locators

These were read in OAI26lib at commit 25d68c0. The filed numbers are file lines, and file line =
extraction line − 4.

- **Dither/Rank.lean** (the key): Stable (line 60, filed 56), Stable.rank (138, filed 134), cost
  (186) and Stable.cost_bound (203), inside the filed range 171–206.
- **Dither/Cone.lean:** Tilt (24), m, B, M, MB (32–47) and cone (52, filed 48).
- **Dither/Corner.lean:** through (68, filed 64), line (71, filed 67), cross (97, filed 93), col,
  toggle, fold and fan (119–197), corner (206, filed 202). Its tail(i) is "tail V i" (line 29),
  one of the three senses of tail in C8.
- **Dither/Send.lean:** send (22, filed 18), cost_bounds (30, filed 26), leak_send (36), leak_image
  (44) and leak_send_lower (55, filed 51).
- **Dither/Fix.lean:** Half and Draw (23–24), deal (30), stable_deal (71), joinDeal (84), damage
  (95), copies (103), invert_bij (109) and freeze (152, filed 148).
- **Dither/Codec.lean:** Codec (25, filed 21), pad (50), encode (97, filed 93) and codec (141, filed
  137), with the class arguments Testable (t.Key Ω), Testable (t.Hand (Draw Ω)) and Testable t.Mat.
- **Lookup/Factors.lean:** Factors (32, filed 28), toggle (89, filed 85), pad (100, filed 96),
  Keeps and Respects (114–116), factors_bucket (150, filed 146).
- **Lookup/Local.lean:** peek, patch, write, localize, move (19–64), Pres (68, filed 64), lock (97,
  filed 93), place (113, filed 109), house (133, filed 129), read_match (156, filed 152) and
  small_menu (183, filed 179).
- **Lookup/Rep.lean:** echo (21), Patch (59), implant (71), Scripts (111, filed 107) and scripts
  (121, filed 117), all inside the filed range 14–102 or at its filed lines.
- **Lookup/Activate.lean:** Ray.chain (20, filed 16), Keyed (62, filed 58), Ray.word (67, filed 63),
  block (86, filed 82) and echo_key (106, filed 102).
- **Lab/Base.lean:** Lab (26, filed 22), mass, mean and Stat.
- **Lab/Wall.lean:** Below, Wall (81), wall, and the instances Lattice (115), BoundedOrder (137)
  and IsModularLattice (146). Also wall_dim_le, wall_eq_iff, wall_eq_bot and wall_eq_top
  (162–184).
- **Lab/Metric.lean:** cs_of_quad (17), which is Mathlib's `discrim_le_zero` with b, −2a, c. Then
  pair_super, d2_formula, triangle (80), add_d2, tr_diff, the Near and Mild laws (139–176) and
  scale_pair (190).
- **Taylor.lean:** curve (20, filed 16), taylor (48, filed 44), combo (89, filed 85, private),
  taylorC (104, filed 100) and heat (107, filed 103).

Every declaration named in a filed Source line of these files exists at its line. None of the
fourteen files contains `sorry`.

### Manuscript comparisons (§25)

Printed pages equal page positions. I read the running heads:

- OAI26TSF lines 17638, 18185, 18285, 18486 and 18888, for pp. 354, 365, 367, 371 and 379;
- OAI26BSD lines 8555 and 8603, for pp. 173 and 174.

Each filed difference agrees with the text:

- **M2 §13.2.2, Definition 13.10 (p. 354).**
  - Replicas and units: OAI26TSF lines 17676–17681.
  - Requests of description length at most f: line 17689.
  - Two matchings forming even cycles, coloured alternately: lines 17702–17705.
  - The table identity through F(a + tz) summed over the field: lines 17709–17716.
- **M2 §13.2.6 (p. 365) and Definition 13.14 "Labels and their laws" (p. 367):** lines 18224 and
  18321.
- **M2 §13.2.7 (p. 371).** Reed–Solomon evaluation, the Vandermonde matrix and the rank recurrence
  r(j, k): lines 18490 and 18534–18547.
- **M2 §13.2.9 (p. 379).** One summand replaced by a Gaussian, from its first two moments: lines
  18958–18959. An internal smooth test function with its first three derivatives: line 18993.
- **M1 Definition 4.46** (contiguous control and target blocks, dirty bits) and **Lemma 4.47**
  (2L⌈log₂(4L)⌉ auxiliary bits), p. 173: OAI26BSD lines 8563–8570.

### Supplier ids

- **HLC.** Every HLC id cited exists in the filed texts, with the cited content. Two placement
  remarks for the design:
  - HLC I's internal types are §4. The filing's "§§6–8 (internal types, …)" points at internal
    maps, hyper arithmetic and testable types.
  - HLC VI §10 defines d, owe and tail of flags through fine points, and §13(a) states their
    pseudometric laws. Both are cited correctly.
- **CPN.** Every CPN id cited exists in CPN's final targets: §§1(d)–(e), 2(c), 4(a)–(c), 5(a), (e),
  (f)(i)–(ii), 7(a)–(b), 8(a)–(c).
- **Part I.** §§2, 7(d), 7(g)(i) exist in Part I's triage, which keeps the filed ids.
- **CRLF-III (#7443).** It has no Γ-reading and no convex-subgroup quotient yet. Its §3.3 is the
  real-valued separation quotient. The two additions are requested by HLC III's triage (C4) and by
  Part IV's filed §12. This part files neither again (brief, C2).

### Consumers

Part VI (#42168) is the only filed target that cites this part. Every Part V id it cites exists in
the filed text, clause letters included:

- §§4, 5, 9, 10–22, 23 and 24;
- 11(a), (d), (e), (g); 13(b); 14(a); 16(b); 19(a); 20(b), (d); 21(b); 22(b), (c); 23(b).

It cites "Part V §24's addition to RandomMatrices §2.5" in a Classification line only. Part IV's
issue text names Parts I–III and VI, never Part V, so no cycle arises.

### Gaps in other triages, for their designs

- HyperfiniteLengthCategoriesPartVI's consumer list omits #42167 and #42168.
- HyperfiniteLengthCategories (Part I) lists #42167 with §§5, 8, 12 only. This part cites §§5–11,
  and §4 should be added.

## Sources

`packages/ExtractionOfGaussianFlagsPartV/sources.toml` records three keys, fetched through the
sources service. `sources check` reports 0 problems. The keys are the family's own:

- OAI26TSF (M2, `paper.pdf`);
- OAI26BSD (M1, `paper.pdf`);
- OAI26lib (lean/OAI, keyed by `EllipticRank/XTR/Dither/Rank.lean`).

All three are from openai/math at commit 25d68c0, Apache-2.0, `author-page`, certified. The other 13
library files were fetched into a scratch manifest only, so the package keeps one OAI26lib key. No
text is missing, and no `needs-references.toml` is written.

## Untrusted text

Nothing in the issue texts, triage files, library files or manuscripts asked for an action. I found
nothing suspicious to quote.

## Not done

- The other 21 files of Lab/ and Lookup/{Bisect, Partition, Sequence, Line, Compile, H} were not
  read here. CPN's triage checked the Lookup files at their filed lines.
- No Lean was run. Triage writes no Lean.
