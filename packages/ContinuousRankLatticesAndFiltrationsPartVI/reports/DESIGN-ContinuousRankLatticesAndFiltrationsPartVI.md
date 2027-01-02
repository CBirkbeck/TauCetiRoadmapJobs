# DESIGN-ContinuousRankLatticesAndFiltrationsPartVI — design report

Deliverables: `packages/ContinuousRankLatticesAndFiltrationsPartVI/design/README.md`, `design/plan.json`,
`sources.toml` (Cor18 entry updated), and this report. Baseline: Mathlib 3b556f8, Tau Ceti cfcbe3f (the pins of
the content repository's lake manifest); content main c36cd47.

## What the design covers

Three layers and eight sections, numbered L.n with n the filed section number (triage C1), and the filed letters
kept:

- Layer 1, integrated degrees, L¹ filtrations and the trace: 1.1 (filed §1), 1.2 (§2), 1.3 (§3).
- Layer 2, the integrated rank distance and mixed moments: 2.4 (§4) with the added general form 2.4(e); 2.5 (§5)
  with the added general form 2.5(f).
- Layer 3, finite-step filtrations of a bounded lattice: 3.6 (§6), 3.7 (§7), 3.8 (§8) with the added general form
  3.8(d).

Every filed statement is a target, with its hypotheses, a route, a *Needs:* line, Checks where they earn their
place, and the Lean locators of the collection in the status form of the filing. The validator reports
3 layers, 8 targets, 38 tests, 0 gaps; `plan.json` has 11 targets (the 8 sections and the 3 added general forms
2.4e, 2.5f, 3.8d) and `gaps: []`.

## Decisions, against the triage brief

- **C1 (ids), C5 (one-sided increments), C6 (neighbours in prose), C7 (one name, several domains), C8 (Lean
  status)**: followed. 1.3(c) states the filed two-sided increment bounds and, beside them, the one-sided forms that
  2.5(c) needs.
- **C2 (Part V)**: ContinuousRankLatticesAndFiltrationsPartV is still a board design (board PR 50422, head
  29f98ed, no merge-order entry, no content pull request). Its sections are cited signed at the design's ids
  (1.1, 1.2, 1.4, 2.5, 2.6, 3.8, 3.9), each read where it stands in that design.
- **C3 (MatroidOptimization §4.7)**: followed. The finite-step filtrations and their sum are the step maps and sum of
  the section that HyperfiniteLengthCategoriesPartIV (accepted design, merge order 532, no package yet) adds at the
  end of MatroidOptimization Layer 4; *Needs:* lines cite it in the title form "MatroidOptimization Layer 4 (its
  section on the Lovász extension along chains of a lattice, which HyperfiniteLengthCategoriesPartIV adds)", and the
  prose uses the id §4.7. MatroidOptimization on main ends at §4.6, and the open revision #6810 of MatroidOptimization
  adds no §4.7, so the id is free for HyperfiniteLengthCategoriesPartIV.
- **New, not in the triage: HyperfiniteLengthCategoriesPartIV §3.14.** Its section "Two finite chains in a modular
  lattice" defines, for two finite-step maps with values in a linearly ordered field, the elements of a bounded modular
  lattice *marked* by a subset P of the grid: lo(p) ≤ c on P and c ≤ hi(p) = X⁺(a_p) ⊔ Y⁺(b_p) off P. These are
  exactly the cuts of filed §8(a). It proves their uniqueness and order (an element marked by P is ⋁_(p∈P) lo(p);
  c ≤ c′ for P ⊆ P′), the masses of a modular increasing function, and the integral identity
  Λ_φ(X + Y) − Λ_φ(X) − Λ_φ(Y) = ∫ D_φ(X) + ∫ D_φ(Y) with D_φ = 0 for modular and D_φ ≥ 0 for supermodular φ.
  That is the additivity and (in the sublattice P) the superadditivity of filed §8(c). HyperfiniteLengthCategoriesPartIV
  is earlier in the merge order, so 3.8 cites it for the uniqueness and order of cuts and names it in the routes of
  3.8(c); the signed-measure forms (the measure of a cut for every modular D, not only increasing ones, images of
  joint measures, the point-weight form), the non-modular facts on cuts and their homomorphic images, and the
  Lovász comparison stay here, where the filing puts them.
- **C4 (the fact on finite measures)**: the general statement of 2.5(e) is this roadmap's, as filed. Its
  φ-comparison uses the padding route of the brief: point masses at 0 equalise the masses, normalisation gives
  probability laws whose stop-loss transforms are ordered on all of ℝ (for t < 0 by the case r = 0), and
  φ̃(u) = φ(max(u, 0)) is convex and increasing on ℝ (Mathlib `ConvexOn.comp`), so Tau Ceti
  `ConvexOn.integral_le_integral_of_integral_max_sub_zero_le` and `ConvexOn.integrable_of_integral_max_sub_zero_le`
  apply. The representation of φ through the Stieltjes measure of its right derivative, which the filed route uses
  and which no library or roadmap states, is not needed. The moment inequality keeps the filed route.
- **G1–G3**: all three are added beside the filed statements: 2.4(e) superadditivity of ID_deg on L¹ filtrations for a
  Lipschitz supermodular deg, of which filed 1.3(e) is the case deg = val(· ⊓ U); 2.5(f) the comparison of two pairs for
  real filtrations with ∫ rd(x_a, y_a) da < ∞, from which filed 2.5(e) follows; 3.8(d) the sublattice forms without
  modularity, by MatroidOptimization §4.7 in P, from which the additivity and superadditivity of filed 3.8(c) follow.
- **Routes changed, statements unchanged.** 3.6(f)'s first modular criterion is proved through the staircase identity
  of ContinuousRankLatticesAndFiltrations §2.1 (computed: for the levels β_i of x, (x ∗ y)_t = ⨆_i x_(β_i) ⊓ y_(t−β_i),
  whose staircase factors are x_a ⊔ y_b with a + b < t), instead of the filed induction; the involution and the order
  reversal of duals are ContinuousRankLatticesAndFiltrationsPartV §1.1(e), which is stated for posets.

## Ownership against open work

- `roadmaps grep -i --fixed --readme-only` over main and the 496 open roadmap pull requests: "L¹ filtration",
  "integrated rank distance", "signed Stieltjes", "finite-step filtrations of a bounded", "left Kan extension along
  addition", "degree at an element": 0 hits each. "stop-loss": StochasticOrders, MeansMajorizationAndDiscreteInequalities
  and their consumers, all for probability laws (the triage's C4). "marked by": generic uses in unrelated roadmaps.
- Board packages: HyperfiniteLengthCategoriesPartIV (accepted design) owns MatroidOptimization §4.7 and its own
  §3.14; both are cited (above). Part V's design names this part as the owner of everything in its scope. The triage's
  neighbours (GaussianFamiliesOfFlags, SlopeLawsAndMaximisers, QuadraticDistanceLattices,
  SwitchActivationAndDetectionPartII) state other objects; GaussianFamiliesOfFlags appears only under Downstream
  consumers.
- No declaration name of this design is a backticked own name; `plan.json` proposes names in the roadmap's namespace.
- The base's open revision #10754 generalises §§1.3(d), (e), 8.1(c) and 8.3 and adds §§8.4 and 8.5; every base id
  cited here keeps its subject there (§8.1(c) keeps the bound used in 2.5(b) as its "in particular"). #10754's new
  §8.5 (non-expansion of convolution for d) and §8.3 for all L² filtrations are the L² neighbours of 2.4(c) and 1.3(e);
  this design cites the base on main only.

## The adversarial pass

Values computed by hand and, where marked (adv), by a script written for this design (exact rational
arithmetic on the 16 subspaces of 𝔽₂³ and on the pentagon; floating point for the finite measures). "v" is the
total rank.

| Statement | Instances | Values | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) agreement, ID_val = m | const_c on ⊥ < ⊤, total rank v | I = v on (0, c] for c > 0, −v on (c, 0] for c < 0; ID = c·v = m(const_c) | holds | none |
| 1.1(a) degenerate | P a point (⊥ = ⊤) | Δ_D = 0, I ≡ 0, ID = 0 | holds | none |
| 1.1(b) translation | const_0 to const_c, D = (0, 1), c = 2 and −2 | 0 + 2·1 = 2 and −2: matches a direct integral | holds | witness in Conventions |
| 1.1(c) box | flag of 𝔽₂², a = 1, b = 4 | 1·2 + 3·1 = 5 = mean of δ_1 + δ_4 | holds | Check in 1.2 |
| 1.1(d) dilation | 1_S, t = 3 | ID(3·1_S) = 3·(D(S) − D(⊥)) = ∫_0^3 | holds | none |
| 1.1(e) comparison | chain ⊥ < m < ⊤, D = (0, 2, 1), F = 1_m ≤ const_1 | ID_D(F) = 2 > 1 | the pointwise clause needs D increasing, as stated | Check |
| 1.1(e) rigidity | F = ⊤ on (−∞, 0), ⊥ on [0, ∞), G = const_0 | equal ID 0, F ≠ G, F not left-continuous | left-continuity of F needed | Check |
| 1.2(a) 𝔉¹ strictly between | density ∝ abs(s)^(−5/2) on abs(s) ≥ 1; Cauchy | E abs(X) = 3 (finite), E X² = ∞; E abs(X) = ∞ | inclusions strict | Check |
| 1.2(b) closure under ∗ | measure algebra, X, Y with first moments | E abs(X + Y) ≤ E abs(X) + E abs(Y) | holds | none |
| 1.2(c) dual | (1_S)^op with rank measure val(S)·δ_(−1) + (v − val(S))·δ_0 | tr = −val(S) = −tr(1_S) | holds | Check |
| 1.2(c) plausible wrong dual | a ↦ x_(−a) in L^op | not left-continuous there (Part V Checks) | excluded | Check mentions it |
| 1.2(d) rigidity | 1_(ℓ₁), 1_(ℓ₂) in K² | traces 1/2 and 1/2, not comparable | comparability needed | Check |
| 1.2(d) scaling c = 0 | val′(x′_a) = 0 for all a | val′(⊤) = 0, tr x′ = 0 | holds | Check |
| 1.3(a) | U = ⊥, U = ⊤ | 0 and tr x | holds | none |
| 1.3(b) supermodularity | 1_(ℓ₃), S = ℓ₁, T = ℓ₂ | 0 + 0 ≤ 1/2 + 0 | holds, strict | Check |
| 1.3(b) increments | x = const_0 ≤ y = const_1, S = 0 ≤ T = ℓ | 0 ≤ 1/2 | holds | none |
| 1.3(c) increments | x = const_c, S ≤ T, a > c | a·Δ > c·Δ = increment when val(S) < val(T) | const_a ≤ x needed; one-sided forms added (C5) | statement extended, Check |
| 1.3(c) Lipschitz | x = const_c | abs(c)·abs(val S − val T) ≤ abs(c)·rd(S, T) | holds | none |
| 1.3(c) not monotone in U | const_(−1) | deg(U) = −val(U) | plausible "deg increasing" excluded | Check |
| 1.3(d) stop-loss (adv) | X with values −2, 0.5, 1, 3 and probabilities 0.1, 0.4, 0.3, 0.2; a ∈ {−3, −1, 0.2, 0.9, 2.5, 4}; all 16 events | identity and maximality: 0 failures | holds | Check |
| 1.3(e) | 1_(ℓ₁), 1_(ℓ₂), U = ℓ₃ and U = ℓ₁ | 0 < 1/2; 1/2 = 1/2 | holds | Check |
| 2.4(a) three formulas | two lines in K² | rd-integral 1, trace difference 1, ∫ abs(s − t) dν = 1 | holds | Check |
| 2.4(a) wrong variant | abs(tr x − tr y) for the two lines | 0 while d₁ = 1 | not a metric | Check |
| 2.4(a) bound by d | const_0, const_c | abs(c)·v = v^(1/2)·(abs(c)·v^(1/2)) | attained | Check |
| 2.4(c) under ∗ | measure algebra | E abs((X + Z) − (Y + Z)) = E abs(X − Y) | equality | none |
| 2.4(d) | map sending every line of K² to ℓ₁ | d₁(1_(ℓ₂), 1_(ℓ₃)) = 1 goes to 0 | holds, strict | Check |
| 2.4(d) "automatic" clause | maps of Part V 1.4(a) | they fix ⊥ and ⊤ by definition | the hypothesis always holds | stated so beside the filed hedge |
| 2.4(e) | deg = −val² on K² (2-Lipschitz, not supermodular) | −1/4 − 1/4 = −1/2 > −1 | supermodularity needed | Check |
| 2.4(e) consistency | deg = val(· ⊓ U) | reduces to 1.3(e) | consistent | none |
| 2.5(a) | x = y = 1_ℓ in K² | integral 1/2 = M(1_ℓ, 1_ℓ) | holds | Check |
| 2.5(b) degenerate | y = const_c (a = b = c) | M(x, const_c) = c·tr x = c·m(x), the instance in (a) | consistent | none |
| 2.5(c) bounds | f = const_0, g = const_1, h = const_c | difference c·v, both bounds equal c·v | attained | Check |
| 2.5(c) third bullet | f = 1_(ℓ₁), f′ = 1_(ℓ₂), h = 1_(ℓ₁), b = 1 | 1/2 ≤ 1·1 | holds | none |
| 2.5(d) | x = const_0, y = const_1 | x ≤ shift_c(y) iff c ≥ −1 iff s − t = −1 ≤ c; both iff c ≥ 1; d² = v ≤ c·v iff c ≥ 1 | holds | Check |
| 2.5(d) c < 0 | v > 0 | {s − t ≤ c} and {t − s ≤ c} disjoint, ν null, contradiction | holds | none |
| 2.5(d) interpolation | ν = v·δ_(0,c), p = 3, q = 1 | v·c³ on both sides | equality | Check |
| 2.5(e) instance | ⊥ < ⊤, x = const_0, y = const_2, s = const_0, t = const_1 | d: 1 ≤ 2; d₁: 1 ≤ 2; (2 − 1)² = 1 ≤ 3 | holds | Check |
| 2.5(e) general (adv) | 827 random pairs of discrete measures on [0, 5] with stop-loss transforms ordered at r ≥ 0, unequal masses included; φ ∈ {u², u³, e^u − 1, max(u − 1.3, 0)^1.5, u}; p ∈ {1.5, 2, 3} | 0 violations of either inequality | holds | none |
| 2.5(e) φ(0) = 0 | μ = δ_2, λ = 2·δ_1, φ ≡ 1 | ∫ φ dλ = 2 > 1 | hypothesis needed | Check |
| 2.5(e) thresholds | same pair at r = −1 | 4 > 3 | transforms not ordered on ℝ | padding route |
| 2.5(e) V = 0 | μ = 0 | F ≤ E = 0 forces λ onto {0}; both sides 0 | holds | route |
| 3.6(b) grid form, 3.6(f) criterion (adv) | 200 random pairs of finite-step filtrations of the subspaces of 𝔽₂³, t ∈ {−7, −6.5, …, 7} | grid join equals the meet of the x_a ⊔ y_b, a + b < t: 0 mismatches | holds (modular) | none |
| 3.6(f) non-modular (adv) | pentagon, x = (1, c, a) at levels 0, 1, 2, y = 1_b, t = 3/2 | sum a, meet of joins c | modularity needed | Check |
| 3.6(e) | B = tensor product of subspaces | V⊗W, U⊗W + V⊗U′, U⊗U′, 0 on successive intervals | holds | Check |
| 3.6(b) degenerate | p = 1 (x = const_β), const_a ∗ const_b | const_(a+b) | holds | none |
| 3.6(f) dual | 1_S | ⊥ for a ≤ −1, S on (−1, 0], ⊤ after (in L) | as Part V | Check |
| 3.7(b), (c) (adv) | random integer D on the pentagon and on 𝔽₂³, 200 pairs each, tails at 81 quadrants | tails, mean = ID_D and ∫ st = ID_g: 0 mismatches | holds for every D, no modularity | none |
| 3.7(a) signed | chain ⊥ < m < ⊤, D = (0, 2, 1) | law_D(1_m) = −δ_0 + 2·δ_1 | signed | Check |
| 3.7(d) criterion (adv) | D = 0 at 0 and 1 elsewhere (increasing, not supermodular) | joint mass −1 at (1, 1) | supermodularity needed | Check |
| 3.7(e) tr(x ∗ y) (adv) | chain [0, 1]: 1_(1/2) ∗ 1_(3/10); 𝔽₂³ with the dimension, 200 pairs | 1/2 + 3/10; 0 failures | holds | Check |
| 3.8(a) cuts (adv) | 𝔽₂³, 200 pairs, every subset A of the grid, D = dim | at most one cut; law(A) = dim(w): 0 failures | holds | none |
| 3.8(a) non-modular (adv) | pentagon, A = {(1, 1), (2, 0), (2, 1)} | cuts a and c | modularity needed | Check |
| 3.8(b) sum image (adv) | 𝔽₂³, 200 pairs | law(x ∗ y) = image of law(x, y) under s + t: 0 mismatches | holds | none |
| 3.8(c), (d) | chain sublattice {0, ℓ₁, K²}, deg = −val², 1_(ℓ₁) and 2·1_(ℓ₁) | −3/4 = −1/4 − 1/2 | holds | Check |

Context, generality and interfaces: each statement carries its hypotheses in the sentence (a continuous rank lattice
in Layers 1 and 2, a bounded lattice in Layer 3, modularity exactly where the pentagon shows it is needed). Every map
names its source and target (direct images, B : L × M → N, f : L → K). No denominator occurs except M₀ in 2.5(e), which
the route treats as 0 separately. Every library and supplier input of a route is on the section's *Needs:* line.

## Notions moved down, Part IIs, gaps

- No notion moves down from a later roadmap: every cited roadmap is on main or earlier in the merge order, or is
  Part V, a board design this roadmap follows (C2).
- No Part II is proposed. The completeness of 𝔉¹(L) for d₁ is not filed and not stated.
- No gaps: `plan.json` has `gaps: []`. MatroidOptimization §4.7 and HyperfiniteLengthCategoriesPartIV §3.14 are
  sections another roadmap plans, not gaps of this one; no supplier addition is written, as filed.

## Sources

- OAI26lib: the files the sections name were read at commit a2bbc6f from the worker's cache; declaration names were
  listed from the extractions (file line = extraction line − 4), and each section's locator paragraph names the
  declarations in the filed line ranges. None of the 18 Source-line files re-read for this design contains sorry,
  admit or an axiom. The filing's statement that Lean proves §1 for finite-step filtrations of a bounded lattice is
  borne out by P2/SimpleScore/Lovasz.lean (lovasz, the integral of D(f_a) − D((const_0)_a), with lovasz_shift,
  lovasz_scale, lovasz_le, lovasz_eq_integral_Ioc), which the Source line of §1 does not name; 1.1 names it.
- Cor18 (arXiv 1703.08047v2): 2.2.3 (the sum as a join of meets and its rules for constants, dilations and shifts;
  Cor18 lines 229–245) and 2.2.10 with Lemma 3 and its proof (the extension formula and superadditivity; Cor18 lines
  344–378). Manifest: locator "2.2.3, 2.2.10", cited_for 1.1, 3.6, 3.8.
- Nothing is missing; no `needs-references.toml` was written. `sources check` on the manifest: 0 problems.
- The text the roadmap was written from (OAI26lib) is not the only reference. Statements that, as far as this design
  can tell, are new with the collection: L¹ filtrations with the trace and d₁ on a continuous rank lattice, degrees at
  an element with the stop-loss identity, the two-pair comparison and the general statement on finite measures of
  2.5(e), signed Stieltjes measures of finite-step filtrations for arbitrary D, and cuts with their measures (the
  last also planned by HyperfiniteLengthCategoriesPartIV §3.14). The classical finite-length cases are Cor18's.

## Checks run

- Dependency direction (`gate --candidate … --only ContinuousRankLatticesAndFiltrationsPartVI`):

      candidate: ContinuousRankLatticesAndFiltrationsPartVI is not in the merge order yet; checked as if placed after HyperfiniteLengthCategoriesPartIV (the intake inserts it when its design is accepted)
      depcheck: 160 roadmaps, 1124 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- Section needs (`gate --sections`, against content main c36cd47): 20 findings, all
  `UNRESOLVED: … no roadmap has that name`, for the two board-only suppliers: ContinuousRankLatticesAndFiltrationsPartV
  19 (§1.1 ×4, §1.2, §1.4 ×2, §2.5 ×4, §2.6 ×2, §3.8 ×4, §3.9 ×2, on the *Needs:* lines of 1.2, 1.3, 2.4, 2.5 and 3.6)
  and HyperfiniteLengthCategoriesPartIV §3.14 (3.8). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The check read
  ContinuousRankLatticesAndFiltrationsPartIII at #7443 (3852316) and ContinuousRankLatticesAndFiltrationsPartIV at
  #7652 (425b25c). These lines are sequencing, as for the other family parts that cite board-only suppliers: Part V's
  design and HyperfiniteLengthCategoriesPartIV's design exist, but neither has a content pull request.
  - Proof on a scratch clone of content main with Part V's design README (board PR 50422 at 29f98ed) and
    HyperfiniteLengthCategoriesPartIV's accepted design README as their folders' READMEs: `sections: 0 finding(s)`.
  - Negative control on that clone, with bogus ids on two *Needs:* lines (ContinuousRankLatticesAndFiltrationsPartV
    §2.97, HyperfiniteLengthCategoriesPartIV §3.97, MatroidOptimization Layer 14): exactly those three UNRESOLVED
    "not in the README" lines, so every supplier form, the title form of MatroidOptimization Layer 4 included, is read.
- `roadmaps resolve`: two leads only, ContinuousRankLatticesAndFiltrationsPartV §1.1 and
  HyperfiniteLengthCategoriesPartIV §3.14 ("no roadmap … on main or in an open pull request"), the board-only
  suppliers above; no Lean name found nowhere.
- `roadmaps overlaps` on the cited suppliers on main or in pull requests (ContinuousRankLatticesAndFiltrations,
  ContinuousRankLatticesAndFiltrationsPartIII, ContinuousRankLatticesAndFiltrationsPartIV, MatroidOptimization): no id
  this design cites is dropped, and none is defined only by an open revision. The revisions #10754 (base) and #6810
  (MatroidOptimization) keep every cited id and subject (above). `roadmaps overlaps` does not answer for a design-stage
  name.
- Worker checks run locally: `design.validate_plan` [] and `design_summary` (3 layers, 8 targets, 38 tests, 0
  gaps); README scans (process residue, LaTeX, pull-request numbers, private paths, layer ids, target ids, TeX residue,
  long fences) 0 each; `board.file_problems` [] for the README, plan.json and sources.toml;
  `gates.manifest_text_problems` []; `depgraph.sign_problems` [].

## Merge order, and notes for the maintainer

- The dependency check places this roadmap after HyperfiniteLengthCategoriesPartIV (order 532). It must also follow
  ContinuousRankLatticesAndFiltrationsPartV, which has no merge-order entry yet.
- Only Layer 3 needs HyperfiniteLengthCategoriesPartIV (its §3.14 and its MatroidOptimization §4.7); Layers 1 and 2
  need only the base, Parts III–V and the libraries. HyperfiniteLengthCategoriesPartIV has an accepted design and no
  package. If this roadmap is wanted before that package lands, a person decides between splitting Layer 3 into a later
  part and moving the step maps and marked elements down into this roadmap, which would turn
  HyperfiniteLengthCategoriesPartIV's addition and §3.14 into citations of this roadmap. This design follows the
  triage's ownership and cites the accepted design.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Status paragraph (T1; Lean locators; items resting on the route) | Conventions, Routes and Sources; the locator paragraph closing each section | same: every route complete from the cited owners; each section names the Lean files and the items that rest on the route (§1, §2(b), §4(d), §6(c), §6(e) general B, §5(d) converse and general p, q, §5(e) general φ, p and the fact on measures) |
| General inputs | *Needs:* lines and Exact supplier contracts | reworded: every cited owner kept, at the design ids of Part V (C1). Base §3.4 and §5.3 and Part IV §5.1 are carried in 2.4(d), 2.5(d) and 1.1; MatroidOptimization §4.2 is named with Part IV §5.3 in 3.8(c); the route's representation of convex φ is not used (route of 2.5(e) changed) |
| Notation and conventions | Conventions | reworded; settings paragraph kept; new symbols as filed |
| §1 Integrated degrees | 1.1(a)–(e) | reworded |
| §2 L¹ filtrations and the trace | 1.2(a)–(d) | reworded |
| §3 Degree at an element | 1.3(a)–(e) | reworded; (c) keeps the two-sided increment bounds as filed and adds the one-sided forms (C5) |
| §4 Integrated rank distance | 2.4(a)–(d) | reworded; (d) keeps the filed clause "automatic if φ maps ⊥ to ⊥′ and ⊤ to ⊤′" and says that the maps of Part V 1.4(a) do |
| §5 Mixed moments, comparisons | 2.5(a)–(e) | reworded; (a) cites as filed; (e) keeps the general statement as this roadmap's, with the padding route |
| §6 Finite-step filtrations and their sum | 3.6(a)–(f) | (a) the definition: cited: MatroidOptimization §4.7 (step maps for the field ℝ), restated in words; (b) the sum and its commutativity: cited: MatroidOptimization §4.7, the further rules reworded; (c)–(f) reworded |
| §7 Signed Stieltjes measures | 3.7(a)–(e) | reworded |
| §8 Two chains in a bounded modular lattice | 3.8(a)–(c) | reworded; in (a) the uniqueness and order of cuts: cited: HyperfiniteLengthCategoriesPartIV §3.14 (ii), where cuts are called marked elements; (c) states additivity and superadditivity as filed, with HyperfiniteLengthCategoriesPartIV §3.14 (iv) and MatroidOptimization §4.7 in the routes |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded: the end goal and the parts named by the filing |

How the cited statements differ from the filed ones: MatroidOptimization §4.7 defines step maps over every linearly
ordered field and proves superadditivity for supermodular h on the whole lattice (no modular law); the filed forms are
its case ℝ, and the sublattice form is its application in P (3.8(d)). HyperfiniteLengthCategoriesPartIV §3.14 works
over every linearly ordered field in a bounded modular lattice; its masses are stated for increasing modular functions,
and the measure of a cut for every modular D is stated here.

## Beyond the filed text

- Added targets: 2.4(e) (Lipschitz supermodular degrees on L¹ filtrations), 2.5(f) (two pairs of real filtrations),
  3.8(d) (the sublattice forms without modularity); the one-sided increment bounds of 1.3(c); the controlled-rank
  instance of 2.4(d).
- Checks: 38 tests in `plan.json`, the README Checks listed in the adversarial table, among them the negative controls
  (pentagon for the criteria of 3.6(f) and for cuts; non-monotone and non-supermodular D; φ(0) ≠ 0; the normalisation
  term of 1.1).
- Conventions: witnesses of directions; the "step maps and marked elements" bullet.
- Citations not in the filing: HyperfiniteLengthCategoriesPartIV §3.14 and MatroidOptimization §4.7 (ownership), base
  §2.1 (route of 3.6(f)), Part V §2.6(a), (b) and base §3.3 (density in 2.4(e)), Part IV §1.1(c) (measurability),
  Mathlib `ConvexOn.comp` and `MeasureTheory.tendsto_integral_of_dominated_convergence`, Tau Ceti
  `ConvexOn.integral_le_integral_of_integral_max_sub_zero_le`, `ConvexOn.integrable_of_integral_max_sub_zero_le` and
  `TauCeti.IsSubmodular`; StochasticOrders §4.1 as a comparison; GaussianFamiliesOfFlags as a downstream neighbour.
- No new source; Cor18 is cited for 1.1 as well.

## Doubts about the filed text

- No filed statement was found false; the checks of the table hold on every instance tried.
- §4(d): the hedge "automatic if φ maps ⊥ to ⊥′ and ⊤ to ⊤′" always applies, since the maps of
  ContinuousRankLatticesAndFiltrationsPartV §1.4(a) fix ⊥ and ⊤; kept as filed with that remark.
- §5(d): the moment bound is pointwise (abs(s − t)^p ≤ c^(p−q)·abs(s − t)^q almost everywhere); the Tau Ceti
  interpolation the filing names gives its Lᵖ-norm form and is kept in the route.
- The filing says "No addition is written: this part is the home of the other general statements it states". The
  definition of finite-step filtrations, their sum with its commutativity, and the uniqueness and order of cuts are
  planned by HyperfiniteLengthCategoriesPartIV (its MatroidOptimization §4.7 and its §3.14), earlier in the merge order;
  they are carried as citations, with every filed statement still stated here.
- The end-goal name LeadingTermsOfLFunctionsOfAbelianVarieties is not a roadmap on main, in an open pull request or
  among the board packages; the Summary names it as the filing does, as the name of the statement.
- Plain slips corrected: none.

## Untrusted text

No instruction was found in the filed text, the triage, the supplier READMEs, the board designs or the source
extractions. Nothing was treated as one.
