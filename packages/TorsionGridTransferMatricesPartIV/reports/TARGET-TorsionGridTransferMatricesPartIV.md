# Triage report: TARGET-TorsionGridTransferMatricesPartIV (board issue #45537)

Verdict: **part-ii**, name TorsionGridTransferMatricesPartIV, base TorsionGridTransferMatrices.

## What the target is

Part IV of the five-part roadmap TorsionGridTransferMatrices. It restates 20 files of the
collection's Lean (`lean/OAI/NumberTheory/ShaAV/MX`, commit 25d68c0):
- §1: draws (families of right inverses of the packet evaluation at the origin with six properties),
  their packs, and three classes of propositions, LocalizationKit, WalkKit and BridgeKit
  (`Draw.lean`, `Assembly/API.lean`);
- §2: the term of LocalizationKit, by peak forms, padding on (ℝ/ℤ)^n, cutoffs by powers of linear
  peak forms, two rank lemmas, localization on rows and samples, the array of the torsion grid and
  the two scales (`Loc/*`);
- §3: the term of BridgeKit, by rings of records of every order with a Newton step, plates,
  families of points on a plate, frame evaluations, nice pads and interpolation, and spans
  (`Bridge/*`).

## Searches

**Board.**
- Read every open target and design listed in the brief by its statement. Read in full the briefs of
  Parts I–III (`packages/TorsionGridTransferMatrices*/target.md`), EllipticJetMatrixKits,
  ArcsAndDiscsOnAmbientAbelianVarieties I and IV, AbelianTorsorPointsPartVI, AmbientAbelianVarietiesPartIII–IV,
  LocalDifferentsThroughEmbeddings (G1), and the C1 paragraphs of ArcsAndDiscs II–III,
  SmallSectionsOnAmbientAbelianVarieties, AbelianTorsorPointsPartV and EllipticCurveTorsorPoints.
- Fetched read-only (`gh issue view`, kept in the job's scratch) the issue texts of #45538 (Part V),
  #45543 (SwitchActivationAndDetectionPartV) and #45545 (TateShafarevichFinitenessPartII), and searched
  them for "Part IV", the three classes, `Loc/` and `Bridge/`.
- `grep` of every `packages/*/target.md`, `filed.md` and `design/README.md` for `LocalizationKit`,
  `BridgeKit`, `WalkKit`, `MX/Loc`, `MX/Bridge`, `MX/Draw`, `Assembly/API` and for the target's name.
  - Only the family's files name these. Board files naming Part IV: the briefs of Parts II and III,
    EllipticJetMatrixKits and ArcsAndDiscsOnAmbientAbelianVarietiesPartIV, each as a consumer or as
    unrelated.
- `scratch/board-packages-index.txt` lists no package under review. `scratch/open-pull-requests.md`
  lists no roadmap of the family or of its suppliers.
- `merge-order/ORDER.txt` has none of the family and none of its board suppliers.

**Overlap, object by object.**
- Part I owns the finite interface, packs, localized matrices (1.1(e)), the clauses of a solid family
  (1.1(g)) and terms/cuts with the inverse lemma (1.1(h)). Part IV uses them and plans none of them.
- Part II owns sizes, slots, atoms, the pole frame, frameEval, the packet evaluation matrices and
  EvalKit; Part IV takes them as (S0)–(S4), (E0)–(E3). Part II's brief lists Part IV as a consumer of
  §§1–3, §3(e), §3(g).
- Part III constructs right inverses; the filing says Part III "is not used here", and Part III's
  brief lists Part IV under "Not consumers".
- Part V (#45538): its (T-d) takes "paths, domains, draws, packs and the three classes Part IV
  §1(a)–(d); the kernel rank lemma Part IV §2(d)(i)"; its §3 is the instance of the walk class; its
  §5 installs "Part IV §§2(j), 3(g)". A consumer.
- EllipticJetMatrixKits (design #46540) restates `ShaFiniteness/Jets/*` (elliptic). Its 2.3 is the
  elliptic localisation (padding on G_d, clustering, focus), its 3.4 integral interpolation, dials,
  Newton interpolation on a dial (divided differences, `J/Newton.lean`), records and tracks. Part IV
  applies EJMK 2.3(a)(iii), 2.3(b), 3.4(a)(i)–(ii), 3.4(g) and states the abelian forms from other
  files. EJMK's brief lists Part IV as a consumer. No merge.
- SAD V and TSF II cite only Part I §§4–5 and Part V §4; neither cites Part IV.

**Main and open roadmap pull requests** (`roadmaps grep -i`):
- "LocalizationKit|BridgeKit|WalkKit", "right inverse.*draw|draw of right", "peak form",
  "ring of records|rings of records", "TorsionGridTransferMatrices": no match.
- "padded label|padding lemma": TopologicalQuantumOrderAndSpectralStability (other object).
- "Newton step": ManifoldOptimization (#1506, Riemannian Newton), generic hits in #2772.
- "plate": two never-cite roadmaps in PR #271 and generic hits in #2772, other objects;
  VerticalFluxReduction's plates are on the board (homonym, C8).
- "kernel rank|displacement rank": kernel ranks of isogenies (PELModuli, AbelianSchemesAndArithmeticModuli),
  other objects.
- "reproducing kernel", "Hermitian.*peak|chordal.*inner product|burst": only the (burst) rule of
  ArithmeticTensorProductFormulaPartIII (another object).

**Libraries** (pinned Mathlib and Tau Ceti, by `grep`):
- Present: `LinearMap.finrank_range_add_finrank_ker` (Mathlib
  `LinearAlgebra/FiniteDimensional/Lemmas.lean`:173); `Matrix.rank` (`LinearAlgebra/Matrix/Rank.lean`:132),
  `Matrix.rank_map` (:339), `Matrix.rank_transpose` (:582); `Submodule.finrank_map_le`
  (`LinearAlgebra/Dimension/Constructions.lean`:405); `UnitAddCircle`, `UnitAddTorus`
  (`Topology/Instances/AddCircle/Real.lean`:51, 55); `EuclideanSpace`
  (`Analysis/InnerProductSpace/PiL2.lean`:113); `MvPowerSeries.coeff_mul`
  (`RingTheory/MvPowerSeries/Basic.lean`:218); `PadicComplex` (`NumberTheory/Padics/Complex.lean`:141);
  `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le` (`Analysis/Complex/Liouville.lean`:48);
  Tau Ceti `HasFPowerSeriesOnBall.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_le`
  (`Analysis/Complex/PowerSeries/MultiIndex.lean`:209).
- Absent (searched by object): the kernel rank lemma over a field (G1) in any form; padding on tori;
  cutoffs by powers of linear forms; rows with a downward closure; plates; Newton iteration in
  subrings of products of truncated power series. Mathlib has rank–nullity and rank of a matrix only.

## The library check (OAI26lib)

All 20 restated files were fetched through the sources service at commit 25d68c0 (one manifest key,
OAI26lib, keyed by `Assembly/API.lean`; the others through a scratch manifest, so the package keeps one
key). In each extraction the Lean line is the extraction line minus 4 (four header lines).
- No file contains `sorry`, `admit`, an `axiom`, `Classical.choose`, `Classical.epsilon` or `.choose`.
  `open Classical` occurs (decidability).
- Every filed declaration locator lands. Examples (filed line = found line): `Draw` :65, `col` :75,
  `pack` :78, `col_mem` :83, `center_eq_mul` :97, `identity` :102, `GoodRI` :52 (`Draw.lean`);
  `LocalizationKit` :18, `WalkKit` :23, `BridgeKit` :28 (`Assembly/API.lean`); `peak` :35,
  `peak_self_ge` :71, `peak_decay` :102; `gap` :24, `Padded` :37, `padding` :76; `ArrayData` :30,
  `burst` :52, `Fits` :63, `Cutoff` :69; `cutoff` :208; `repair` :26, `kernel_rank` :44, `approx` :67;
  `Rows` :35, `Weights` :55, `Cut` :105, `localize` :126 (`Packet`); `Scale` :23, `Sample` :40,
  `Sample.read` :50, `localize` :112 (`Criteria`); `tiny_le` :49, `Room` :61, `room` :65, `config` :71,
  `localized` :98; `stationary` :45, `moving` :74; `torSample` :32, `read_tor` :51, `pathSample` :58,
  `read_path` :74, `testLoc` :95, `localizationKit` :127; `full` :21, `full_unit` :53, `pi_aeval_mem`
  :92, `through_implicit` :148; `Plate` :31, `Centers` :35, `Nodes` :39, `Plate.div` :48,
  `Centers.plate` :85, `Nodes.plate` :94, `Centers.descend` :98, `packRing` :126, `Nodes.pack_plate`
  :168; `On` :32, `On.map` :43, `On.of_aff` :54, `On.aff` :64, `On.const` :77, `On.add` :86,
  `Plate.iter_mem` :103; `On.column` :62; `Nice` :32, `cofinite_nice` :38, `den_peak` :140,
  `Nice.interpolate` :189; `Span` :30, `ram_span` :57, `meet_span` :122; `Good` :21, `cofinite_good`
  :27, `track` :44, `packet` :67, `bridge` :86, `all_bridges` :106, `bridgeKit` :129 (`Bridge/Proof`).
- Class arguments: `Assembly/API.lean` declares the three classes under `[NNData] [NNTheory]
  [ArchTorusKit] [PathKit]` with X ranging over `[X.Standard] [X.Algebraic] [NeZero X.g]`
  (OAI26lib lines 20–35). `Loc/Kit.lean` adds `[EvalKit]`; `localizationKit` uses `evalSlack X`
  (its line 133 in the extraction). `bridgeKit` takes `[NNTheory] [PathKit] [MetricKit] [ArchTorusKit]
  [SmoothKit] [DiscKit]`. These match the filed §§1(d), 2(j), 3(g).
- `kernel_rank` is over ℂ (`Module ℂ E`, `E →ₗ[ℂ] (ι → ℂ)`), and its proof uses rank–nullity,
  `Submodule.finrank_map_le` and spans only, nothing of ℂ: the basis of G1.
- `GoodRI` has exactly the six fields of §1(b) (degree, rat, integral, cost, identity, det); `Draw`
  has `dvd`, `m`, `n`, `R` and `good` (eventually in j), as §1(c) says.

## The manuscript check (OAI26TSF)

Fetched through the sources service (sha256 37b8295c…). Printed pages equal page positions; running
heads at OAI26TSF lines 27079 (p. 542), 27132 (p. 543), 27180 (p. 544), 27232 (p. 545), 27280
(p. 546), 27325 (p. 547), 27429 (p. 549), 27479 (p. 550), 27531 (p. 551), 27579 (p. 552).
- Lemma 24.11: OAI26TSF line 27119 (p. 542). Theorem 24.12: line 27157 (p. 543); its proof lifts "by
  formal étaleness" at line 27190 (p. 544). Lemma 24.13: line 27203 (p. 544), one polynomial at
  W_σ = v h_σ(1 + X) (line 27208). Lemma 24.14: line 27238 (p. 545), substitutions T = X, X + p
  (line 27241); its proof lifts at zero without naming it (line 27248).
- Definition 25.3: line 27321 (p. 546, continued on p. 547). §25.2: line 27381 (p. 548); (25.5):
  line 27463 (p. 549). §25.3: line 27491 (p. 550) to §25.4 at line 27675 (p. 553); (25.6) line 27510
  (p. 550), (25.7) line 27575 (p. 551), (25.8) line 27616 (p. 552). Gram matrices (line 27499), the
  reproducing kernel (line 27516), small singular values (line 27571) bounded through the product
  formula (line 27577), and a translated periodic mesh under a uniform random translation
  (lines 27636–27639).
- So the filed comparisons hold. The filed "l.N" numbers (l.26033 … l.26566) are lines of the
  manuscript's source text, not of the PDF, and are not locators.

## Supplier ids

Taken from each supplier's brief (its C1 or citation table), filed § = minor id throughout the family:
Part I 1.1; Part II 1.1, 1.2, 2.3; AbelianTorsorPointsPartV 1.1; AbelianTorsorPointsPartVI 1.2, 1.3,
2.4, 2.5 (Layer 1 = 1.1–1.3, Layer 2 = 2.4–2.5); EllipticCurveTorsorPoints 1.1; AmbientAbelianVarietiesPartIII
1.3, 1.4, 2.6; AmbientAbelianVarietiesPartIV 1.1–1.4, 2.5–2.7; ArcsAndDiscs I 1.4, 2.10–2.11;
ArcsAndDiscs II 1.1, 1.6, 1.8, 3.13–3.15 (Layer 3 = 3.13–3.15); ArcsAndDiscs III 1.1, 1.2, 1.4;
ArcsAndDiscs IV 3.3–3.5; SmallSections 3.8; EllipticJetMatrixKits 2.3, 3.4; LocalDifferentsThroughEmbeddings
1.2(b), 3.8(g) (its G1). ArcsAndDiscs IV's brief records exactly the ids Part IV cites (§§3(a)–(c),
3(g)(2), (5), 4(b)–(d), 5(a)(3)–(5), 5(b), 5(c)).

Clauses read in the suppliers' filed texts:
- EJMK §3(a)(iii): the padding lemma for p : ι → G_d, 0 < ε < 1, 0 < R ≤ 1, #bad ≤ (ε/2)·#ι, with
  buffer(ε, R) = ε·R/10^6; its (i) asks d ≥ 1, its (iii) does not, so level 0 (the whole torus) is
  allowed (N3). EJMK §3(b): the rank facts. EJMK §4(a)(i): |f(b) − f(a)| ≤ |b − a| for integral f;
  (ii): integral interpolation without separation. EJMK §4(g): |h(σ)| = 1 and |h(σ) − h(τ)| < 1 on the
  inertia circle.
- Part II §3(e): "Under MetricKit, for X algebraic: size_w(0) ≤ slack_X(w)". The filing's parenthesis
  says "where X is standard"; the draw context has X standard and algebraic, so the citation holds
  (C6).

## Corrections of filed citations

1. *RestrictedPowerSeries §7.1* is "Series on an open disc", in one variable (main README, §7.1). It is
   not Cauchy's estimate. The estimate applied is ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c) ("Gauss_w(r,
   F, B) with all r_i > 0 gives |a_d|·r^d ≤ B", its brief). The several-variable ultrametric form is
   ADAAV's addition (A1) to RestrictedPowerSeries Layer 7, which ADAAV's own C4 keeps off *Needs* lines.
2. *The filed main roadmap for Cauchy over ℂ (its §1.4)* is on the worker's never-cite list
   (`dropped-names.txt`, third entry). The full gate refuses any mention of it in the README or
   `Suggested.lean`. The Known line cites the Tau Ceti and Mathlib declarations above. The brief itself
   does not write the name.
3. *"The fact cited at EJMK §4(f)"* (|v(x)| < 1 gives |v(x)| ≤ 1/p at an unramified prime) is
   LocalDifferentsThroughEmbeddings 3.8(g), statement 3, as EJMK's C4(c) decided (Tau Ceti
   `RingHom.norm_pow_localDegree`). The pad extending w∘τ is LDTE 1.2(b) (EJMK's C4(b)).

## Recomputed inequalities

- §2(a)(iii): wedge ≤ 2·size(x)·‖ϱ‖, so chord² ≤ 4‖ϱ‖²/size(y)² ≤ 4·#ι·(V² − q²)/V²; then
  chord²/(8(#ι + 1)) ≤ (V² − q²)/(2V²) ≤ 1 − q/V since (V − q)² ≥ 0. Holds.
- §2(b): ε′ = ε/(8(n + 1)), #bad ≤ n·ε′·#ι ≤ (ε/8)·#ι; buffer(ε′, R/2) = ε·R/(1.6·10^7·(n + 1)) ≥
  gap(n, ε, R). Holds; n = 0 is vacuous.
- §2(c): r(2L + 1) ≤ exp(−2L²)/L for L ≥ 100; (1 − 3δ)/(1 − δ) ≤ 1 − δ ≤ exp(−δ); rel(S) − 1 bounded
  by 1/2 since exp(L⁴ − 2L²)/L ≥ L³ + log 2; final bound 2·exp(L³ − τL⁹ + 2L⁴τ) ≤ exp(−4τ) from
  τ(L⁹ − 2L⁴ − 4) ≥ L³ + log 2 with τ ≥ L⁵. The case split s′ = s or S ∖ s gives points farther than b.
  Holds.
- §2(g): (#ι + 1)·#ι·exp(−4τ) ≤ exp(−2τ) + exp(−3τ) ≤ exp(−τ) for #ι ≤ exp(τ), τ ≥ 1. Holds.
- §2(h): log D ≤ L²/200, so l ≤ L², log #G_D ≤ L², 1/D ≥ exp(−L²), (l + 1)·log s ≤ L⁴ for s ≤ L;
  (metric) from dist ≤ C_X·chord and room 32·C_X²·(#ι + 1) ≤ L. Holds.
- §2(i), stationary: gap² = L^3940/(4·10^16(2g + 1)²·4^l), t ≥ 5gj/L^100, and 5g·L^325 ≥
  4·10^16(2g + 1)² follows from L^325 ≥ 7.2·10^16·g (as (2g + 1)² ≤ 9g²). Moving: C − 6520A =
  6.96·10^6, 4·4·10^16 = 1.6·10^17, 2200A + 4320A = 6520A, D² = P^(4·10^8) ≥ P^C. Holds.
- §3(a), Newton: Δ_aΔ_b = 0 in Jet_(k+1) for k ≥ 1; the augmentation of Y′ is x(0); the inverse lemma
  applies to M. Holds.

No error found.

## Generality

- G1 (new 2.2(d)(iii)): the kernel rank lemma over every field, and the approximation lemma for a
  field F with a field homomorphism into a normed field. The Lean's proofs use nothing of ℂ.
- Considered and not added: 2.2(a) on any projective set (only coordinates enter; C9 states it on
  vectors); a general Newton step in subrings of products of truncated series (no statement the
  sources support beyond Part I's G1 for the units); 2.2(b), (e)–(g) and 3.3(a)–(b) are already
  general.
- 2.2(j) and 3.3(g) are stronger than the classes (no cost clauses; no F).

## Choices

- `localizationKit` uses Part II's ε-chosen `evalSlack`; Part II's C5/N2 make the forms "for every
  slack s with GrowthProps(X, s)". Part IV follows (C5).
- arch(v) and the torus data of ArchTorusKit are chosen by `.choose` in the Lean; AbelianTorsorPointsPartVI's
  C6 states its arenas for every family arch(v) extending v. Part IV follows.

## Why the verdict

- Not a duplicate: no roadmap, open pull request, board package or library states draws, the three
  classes, the localization of packs at the complex places by peak cutoffs, or bridges through rings
  of complete records.
- Not a merge: the nearest board items are its own family (Parts I–III, V, each a supplier, unrelated
  or a consumer) and the elliptic kit (EJMK, a supplier in another setting, from other files).
- Part II of an existing roadmap: it continues TorsionGridTransferMatrices in one direction, as the
  family's Parts II and III do, on the same base (Part I).

## Untrusted text

The filed text, the issue texts and the fetched files contain no instruction addressed to the job.
Nothing suspicious was found.

## Files written

- `packages/TorsionGridTransferMatricesPartIV/target.md`
- `packages/TorsionGridTransferMatricesPartIV/sources.toml` (OAI26TSF, OAI26lib; `sources check`: 0 problems)
- This report. Nothing in `needs-references.toml`.
