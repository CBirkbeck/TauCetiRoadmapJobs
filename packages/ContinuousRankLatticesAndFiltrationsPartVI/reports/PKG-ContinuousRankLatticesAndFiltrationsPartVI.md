# PKG-ContinuousRankLatticesAndFiltrationsPartVI — package report

Deliverables: `packages/ContinuousRankLatticesAndFiltrationsPartVI/README.md`, `Suggested.lean`, `metadata.toml`
(`topic = "math.RA"`, `core = true`, as Parts III and IV of the family: lattice theory and measure theory are core
areas), `sources.toml` (unchanged: no source added or dropped), `additions.json` (`{"additions": []}`), and this
report. `design/plan.json` is unchanged: its `gaps` list is empty, so there is no entry to realise or remove.
Baseline: Mathlib 3b556f8 and Tau Ceti cfcbe3f (the pins of the content repository's lake manifest); content main
c36cd47.

The README is the accepted design written out: every layer, section, clause, Check, route and worked example of the
design stays, with the same ids (1.1–1.3, 2.4–2.5, 3.6–3.8). What changed is listed under "Corrections and notes
applied" and "Citation forms" below.

## Headline theorems

| headline (README) | status | Lean name |
| --- | --- | --- |
| L¹ filtrations form a sublattice of the real filtrations, with tr modular (1.2(b), (c)) | stated | `IsL1Filtration.trace_sup_add_trace_inf` |
| closure under convolution, tr(x ∗ y) = tr x + tr y (1.2(b), (c)) | stated | `IsL1Filtration.trace_conv` |
| tr strictly increasing: x ≤ y and tr y ≤ tr x force x = y (1.2(d)) | stated | `IsL1Filtration.eq_of_le_of_trace_le` |
| U ↦ deg_x(U) supermodular (1.3(b)) | stated | `IsL1Filtration.degreeAt_add_degreeAt_le` |
| stop-loss identity and maximality at U = x_a (1.3(d)) | stated | `IsL1Filtration.degreeAt_stopLoss` |
| deg_x(U) + deg_y(U) ≤ deg_(x∗y)(U) (1.3(e)) | stated | `IsL1Filtration.degreeAt_add_degreeAt_le_degreeAt_conv` |
| d₁ is a metric on 𝔉¹(L) (2.4(a)) | stated | `exists_metricSpace_intRankDist` |
| d₁(x, y) = tr(x ⊔ y) − tr(x ⊓ y) (2.4(a)) | stated | `IsL1Filtration.intRankDist_eq_trace_sup_sub_trace_inf` |
| convolution with a fixed z does not increase d₁ (2.4(c)) | stated | `IsL1Filtration.intRankDist_conv_le` |
| superadditivity of ID_deg on 𝔉¹(L) for Lipschitz supermodular deg (2.4(e)) | stated | `IsL1Filtration.integratedDegree_add_le_integratedDegree_conv` |
| two pairs: φ-comparison of ∫ φ(abs(u − w)) dν (2.5(e)) | stated | `lintegral_comp_abs_sub_le_of_intRelRank_le` |
| two pairs: (d₁(x, y) − d₁(s, t))² ≤ val(⊤)·(d(x, y)² − d(s, t)²) (2.5(e)) | stated | `sq_intRankDist_sub_le_of_intRelRank_le` |
| modular criterion z = x ∗ y ⇔ x_a ⊓ y_b ≤ z_(a+b) ≤ x_a ⊔ y_b (3.6(f)) | stated | `IsFiniteStepFiltration.eq_stepSum_iff` |
| law_D(x, y) exists and is unique, through its quadrant values (3.7(a), (b)) | stated | `IsFiniteStepFiltration.existsUnique_signedMeasure` |
| law_D(x, y) ≥ 0 for all x, y ⇔ D increasing and supermodular (3.7(d)) | stated | `forall_signedMeasure_nonneg_iff` |
| law_D(x ∗ y) is the image of law_D(x, y) under addition, L and D modular (3.8(b)) | stated | `IsFiniteStepFiltration.map_add_apply_Ici` |
| superadditivity of ID_deg on a sublattice, any bounded lattice (3.8(c), (d)) | stated | `IsFiniteStepFiltration.integratedDegree_add_le` |
| additivity of ID_D for D modular on a sublattice (3.8(c), (d)) | stated | `IsFiniteStepFiltration.integratedDegree_stepSum` |

Not statable at the pins: none. The file's definitions are the carriers the statements need, with real bodies:
restated from the base (`IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`, `relRank`,
`IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`), from Part IV (`tail`), from Part V
(`IsRealFiltration`, `IsRankMeasure`, `conv`), and this roadmap's own (`degreeIntegrand`, `integratedDegree`,
`IsL1Filtration`, `trace`, `degreeAt`, `intRankDist`, `intRelRank`, `IsFiniteStepFiltration`, `stepSum`). No `sorry`
data, no `set_option`, no `variable`. The signed measure law_D(x, y) is not given a definition: it is carried by its
quadrant values (Mathlib `MeasureTheory.SignedMeasure`), with its existence and uniqueness stated, so 3.7(d) and
3.8(b) are stated over the signed measures with those values. The one-variable Stieltjes form of law_D(x) (3.7(a))
and convolution along a map as a Kan extension (3.6(e)) are README targets, not headlines.

## Elaboration

`lake env lean packages/ContinuousRankLatticesAndFiltrationsPartVI/Suggested.lean`, run from the content checkout:
18 warnings `declaration uses 'sorry'` (the 18 theorems), no other message. Header: `module`, then
`public import Mathlib.MeasureTheory.Integral.Bochner.Basic`, `…Integral.IntegrableOn`, `…Measure.Haar.OfBasis`,
`…VectorMeasure.Order` (the `#min_imports` suggestion of a first run with `import Mathlib`; the file elaborates with
them), then `@[expose] public section`.

Binder check: a scratch copy with `#check @<name>` for all 38 declarations, elaborated once. Every declaration keeps
its hypotheses in its own signature (the file has no `variable` block); each elaborated type was compared with its
README statement, and nothing changed. In particular the two-pair theorems carry `IsContinuousRankLattice` for both
lattices and the four L² hypotheses, 3.6(f) carries `[IsModularLattice L]`, and 3.8(b) carries both modularity of L
and of D.

## Corrections and notes applied (review of the design)

- **C01** (witness of the dual of a constant): 3.6(f) now states (const_c)^op = const_(−c), the constant of L^op, with
  its route (the right limits of const_c), and the Conventions witness cites 3.6(f) and
  ContinuousRankLatticesAndFiltrationsPartV §1.1(e), which states it for real filtrations; the Part V contract names it.
- **N01** (K both a lattice and a constant): the Lipschitz constant of 2.4(e) is C, written as the inequality
  abs(deg(S) − deg(T)) ≤ C·rd(S, T), as in the Lean statement.
- **N02** (the map sending every line to ℓ₁): the Check of 2.4 cites ContinuousRankLatticesAndFiltrationsPartIII §2.2,
  Checks, where the map is stated on K², and its §6.1, Checks, for the same map on 𝔽₂²; the Part III contract names
  the Check.
- **N03** (plan ids 2.4e, 2.5f, 3.8d): a note on the plan, which this lane does not edit; the README states these as
  parts (e), (f) and (d) of 2.4, 2.5 and 3.8, which is how they are cited.
- Added beside the definition of 3.6(a): its equivalent form (decreasing, finitely many values, ⊤ and ⊥ among them,
  constant on some (b, a] to the left of every a), with a route line; `IsFiniteStepFiltration` is stated in this form.
- The "Formal statements" convention describes the Lean file as written, and each section names its declarations
  ("Lean: …"). The Summary and the Conventions name MatroidOptimization §4.7 by id and title, without process wording;
  Scope and the supplier contracts keep that HyperfiniteLengthCategoriesPartIV contributes that section.
- The consumer line on GaussianFamiliesOfFlags says that it is planned to bound d₁ of images (it has no design).

## Citation forms, and the merge order

- ContinuousRankLatticesAndFiltrationsPartV is a board design under repair (its review asked for changes; a fix of
  round 2 is running on another worker), with no merge-order entry and no roadmap pull request. The filed text makes
  this roadmap its continuation and requires its sections to be cited, not restated, so the citations stay. On the
  `*Needs:*` lines and in the Dependencies paragraphs they are written `ContinuousRankLatticesAndFiltrationsPartV (its
  sections §§…)`, and likewise `HyperfiniteLengthCategoriesPartIV (its section §3.14)` (an accepted board design,
  merge order entry 533, no package yet); the planned section of MatroidOptimization is cited as `MatroidOptimization
  Layer 4 (its section §4.7, the Lovász extension along chains of a lattice)`. Prose keeps the signed ids. This form
  passes the section check, and an edge dump (the content repository's `gen_goals` on a copy of main with this README
  added) shows that it creates no false own-section edges: the own edges are exactly 1.2→1.1; 1.3→1.1, 1.2; 2.4→1.1,
  1.2; 2.5→1.1, 1.2, 1.3, 2.4; 3.7→1.1, 1.2, 2.4, 3.6; 3.8→1.1, 3.6, 3.7, which are the stated needs.
- Every id cited in that form was read in the supplier's current text: Part V's design README (head of its board pull
  request, the copy the fix works on): §§1.1(a), (c), (e) and Checks, 1.2(b), (c), 1.3(b), 1.4(a), (b), 2.5(a)–(d),
  2.6(a)–(d) and Checks, 3.8(a), (d) and Checks, 3.9(a), (c) and Checks; the fix under way concerns its §2.7 only.
  HyperfiniteLengthCategoriesPartIV's accepted design: §3.14 (ii) and (iv), and its planned MatroidOptimization §4.7
  (step maps over a linearly ordered field, the sum, the step integral, superadditivity exactly for supermodular h).
  MatroidOptimization on main ends Layer 4 at §4.6; no board package's `additions.json` adds another §4.7.
- Sequencing: this roadmap (merge order entry 534, after HyperfiniteLengthCategoriesPartIV) cannot be ported before
  Part V is accepted, ordered before it and ported. When Part V or HyperfiniteLengthCategoriesPartIV gets a roadmap
  pull request, the parenthetical citations on the `*Needs:*` lines become signed citations.

## Duplication sweep and ownership

- Removals: none. No definition or theorem of the design is stated by Mathlib or Tau Ceti at the pins, by a roadmap
  on main, by an open roadmap pull request or by a board package. What the design already cited stays cited
  (base, Parts III–V, MatroidOptimization §4.7, HyperfiniteLengthCategoriesPartIV §3.14, StochasticOrders §4.1).
- Searched by object with `roadmaps grep -i --fixed --readme-only` (main and the open roadmap pull requests):
  "L¹ filtration", "integrated rank distance", "signed Stieltjes", "degree at an element", "trace of a filtration",
  "convolution along a map", "cut for", "two chains": no hit outside this family's texts. "finite-step filtration":
  the base, Parts II and IV and LatticeSystemsWithRealScalingAndPlaces, ArakelovDegreesOnArithmeticGaussianGeometriesPartII,
  EntropyProfilesAndGaussianModelsPartII and ArithmeticGaussianGeometriesPartII, all for the finite-step L² filtrations
  of the base (§3.2), not for bounded lattices or their signed measures. "stop-loss": StochasticOrders (owner of the
  increasing convex order of probability laws, cited in 2.5 as a comparison), MeansMajorizationAndDiscreteInequalities,
  RiskMeasures and ExtractionOfGaussianFlags, all citing StochasticOrders; none states the two-pair comparison or the
  statement on finite measures of unequal mass ordered on [0, ∞). "Lovász extension along chains": only comparisons in
  SamplingFromExpandingNetsPartII and ExtractionOfGaussianFlagsPartII, which name the section
  HyperfiniteLengthCategoriesPartIV contributes to MatroidOptimization. "step map": unrelated uses (numerical methods)
  and the base.
- Pinned libraries, by object: Mathlib and Tau Ceti have no filtrations of lattices, no integrated degree along a
  family and no Lovász extension along chains at the pins; Mathlib's `SignedMeasure`, `VectorMeasure.map`,
  `Sublattice` and `IsModularLattice` are used as carriers. Every library declaration the README names was found at
  the pin (a declaration index of both pinned trees), in the file the contracts give.
- No declaration of `Suggested.lean` carries the fully qualified name of a declaration of a roadmap that can be read:
  all are in the namespace `TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartVI`, and the restated base,
  Part IV and Part V definitions keep their bodies.

Notions moved down from later roadmaps: none. What the README could not support: nothing; every statement of the
design is carried.

## Adversarial pass

Statements written or changed here, and every headline stated in Lean. Machine values are exact (rational
arithmetic, integer levels) on the pentagon N5 (not modular), the diamond M3 (modular, not distributive) and the
subspaces of 𝔽₂³ (modular); "v" is the total rank.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.6(a) equivalent form (`IsFiniteStepFiltration`) | 1_S; ⊤ on (−∞, 0), ⊥ on [0, ∞); const ⊤; x_a = 1 − a on the chain [0, 1] | 1_S: values ⊤, S, ⊥, constant on (−ε, a] at every a; second: at a = 0, x_0 = ⊥ while x = ⊤ on (−ε, 0), condition fails, and it is not finite-step (⊥ on a left-closed ray); const ⊤: no ⊥; 1 − a: infinitely many values | the conditions pick out exactly the level form | sentence and route line added |
| 3.6(f) (const_c)^op = const_(−c) | c = 2; reflection a ↦ (const_2)_(−a) as the wrong variant | (const_2)_(>−a) = ⊤ iff a > −2: op is ⊥ of L (top of L^op) for a ≤ −2, ⊤ of L after, i.e. const_(−2) of L^op; reflection takes ⊤ of L at a = −2, not left-continuous in L^op | holds; reflection excluded | clause added (C01) |
| 2.4(e) with C written out | C < 0; deg = −val² on K² (normalised) | C < 0 forces S = T for every S, T (rd > 0 otherwise), so L is a point and ID, d₁ vanish; −val²: abs(−1/4 − 0) = 1/4 ≤ 2·(1/2), abs(−1 − 0) = 1 ≤ 2·1, so 2-Lipschitz, and ID(1_ℓ1) + ID(1_ℓ2) = −1/2 > −1 = ID(const_1) | holds; supermodularity needed | K renamed C (N01) |
| 2.4 Check, map of lines to ℓ₁ | 1_(ℓ₂), 1_(ℓ₃), normalised dimension | d₁ = ∫_0^1 rd(ℓ₂, ℓ₃) da = 1; images equal, d₁ = 0 ≤ 1·1 | holds, strict | citation moved to Part III §2.2, Checks (N02) |
| `degreeIntegrand`, `integratedDegree` | ⊥ < ⊤ with D = (0, 1), F = const_2 and const_(−2) | I = 1 on (0, 2], ID = 2; I = −1 on (−2, 0], ID = −2 | c·Δ_D both signs | none |
| `tail`, `IsL1Filtration` | const_c; Cauchy X in the measure algebra | tail = v on the interval between 0 and c, integral abs(c)·v; Cauchy tail ≈ 1/(π·abs(a)), not integrable | definition matches 1.2(a) | none |
| `trace_sup_add_trace_inf` | 1_(ℓ₁), 1_(ℓ₂) in K² | tr(const_1) + tr(const_0) = 1 + 0 = 1/2 + 1/2 | holds | none |
| `trace_conv`, `conv` | same pair, meet-of-joins formula | c ∈ (0, 1]: every x_a ⊔ y_b with a + b < c is K² or ⊤, so K²; c ∈ (1, 2]: terms ℓ₂ (a > 1, 0 < b < c − a) and ℓ₁ (b > 1), meet 0; so const_1, tr 1 = 1/2 + 1/2 | holds | none |
| `eq_of_le_of_trace_le` | 1_S ≤ const_1, ⊥ < S < ⊤; F = ⊤ on (−∞, 0), ⊥ on [0, ∞) against const_0 | tr(1_S) = val(S) < v, no equality; F not left-continuous, so not in 𝔉¹ although tr F = tr const_0 = 0 | left-continuity (in `IsRealFiltration`) needed | none |
| `degreeAt_add_degreeAt_le` | x = 1_(ℓ₃), S = ℓ₁, T = ℓ₂ | 0 + 0 ≤ 1/2 + 0 | holds, strict | none |
| `degreeAt_stopLoss` | x = const_c, μ = v·δ_c, a < c and a > c; U = 0 and ⊤ | a < c: (c − a)·v on both sides; a > c: 0 = 0; maximality at a > c, U = ⊤: (c − a)·v < 0 | holds | none |
| `degreeAt_add_degreeAt_le_degreeAt_conv` | 1_(ℓ₁), 1_(ℓ₂), U = ℓ₃, ℓ₁ | 0 + 0 < 1/2; 1/2 + 0 = 1/2 | holds | none |
| `exists_metricSpace_intRankDist` | const_0, const_1, const_2 on ⊥ < ⊤, v = 1 | d₁ = 1, 1, 2; 2 ≤ 1 + 1 | triangle equality case | none |
| `intRankDist_eq_trace_sup_sub_trace_inf` | two lines | 1 = tr(const_1) − tr(const_0) | holds | none |
| `intRankDist_conv_le` | x = 1_(ℓ₁), y = 1_(ℓ₂), z = 1_(ℓ₁) | x ∗ z = 2·1_(ℓ₁), y ∗ z = const_1; d₁ = 1/2 + 1/2 = 1 ≤ 1 | holds with equality | none |
| `integratedDegree_add_le_integratedDegree_conv` | deg = val(· ⊓ U); deg = −val² | reduces to 1.3(e); −1/2 > −1 violates without supermodularity | hypothesis needed | none |
| `lintegral_comp_abs_sub_le_of_intRelRank_le` | ⊥ < ⊤, v = 1: x = const_0, y = const_2, s = const_0, t = const_1; φ = u², u; val(⊤) = 0 | stop-loss sides max(2 − r, 0) ≥ max(1 − r, 0); 1 ≤ 4, 1 ≤ 2; v = 0 forces ν_(s,t) onto the diagonal, 0 ≤ 0 | holds | none |
| `sq_intRankDist_sub_le_of_intRelRank_le` | same pair | (2 − 1)² = 1 ≤ 1·(4 − 1) = 3 | holds | none |
| `eq_stepSum_iff` | M3, 𝔽₂³: 600 random pairs at half-integer a, b; random z; pentagon | the sum satisfies both inclusions, 0 failures; every random z satisfying them equals the sum; pentagon: x = (1, c, a), y = 1_b has two filtrations with both inclusions (values a and c on (1, 2]) | modularity needed and sufficient | none |
| `existsUnique_signedMeasure` | x = y = const_c; machine tails | σ = (D(⊤) − D(⊥))·δ_(c,c); masses from Möbius inversion reproduce D(x_a ⊓ y_b) − D(⊥) on 121 quadrants per pair, 0 mismatches | holds | none |
| `forall_signedMeasure_nonneg_iff` | D = 0 at 0, 1 elsewhere on K²; D = val; pentagon, increasing supermodular D | mass −1 at (1, 1), D not supermodular: both sides false; D = val: both true; 263 masses on the pentagon, 0 negative | holds in both directions | none |
| `map_add_apply_Ici` | M3 and 𝔽₂³, modular D including decreasing ones (α < 0) | 39,200 values of the image on [c, ∞) against D((x ∗ y)_c) − D(⊥), 0 failures | holds | none |
| `integratedDegree_add_le` | pentagon and M3, every sublattice with ⊥ and ⊤, random D supermodular on P | 4,623 cases, values of x ∗ y in P and the inequality, 0 failures; chain P = {0, ℓ₁, K²}, deg = −val²: −3/4 = −1/4 − 1/2 | holds without the modular law | none |
| `integratedDegree_stepSum` | pentagon, M3, 𝔽₂³, D modular on P | 3,221 cases, 0 failures | holds | none |
| `stepSum` junk | finite-step x, y | the set {x_a ⊓ y_b : a + b ≥ t} lies in a finite set and contains x_t ⊓ y_0, so the `⊥` branch is never taken | no statement depends on it | none |
| `IsRankMeasure` | const_c | μ = v·δ_c: μ([a, ∞)) = v for a ≤ c, 0 after, = val(x_a) | matches Part V §2.5(a) | none |

Context: every Lean statement carries its standing hypotheses in its signature (checked by `#check @`). Generality:
the Lean statements have the README's generality; 3.8's Lean pair states the general form (d), from which the filed
(c) follows, as the README says. Vacuity: the statements over signed measures carry the quadrant hypothesis tying σ
to x, y and D, and existence is `IsFiniteStepFiltration.existsUnique_signedMeasure`.

## Checks run

- Dependency check (`gate --depcheck … --movable`): `depcheck: 160 roadmaps, 1124 edges, 0 problem(s)`. No UPWARD,
  CYCLE or moved line.
- Section check (`gate --sections`):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIV (#7652 at 425b25c); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 3852316)
      sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- The worker's text scans (`gates.scan_folder` with the pinned sources, long fences, round labels, layer ids, target
  ids): 0 each, including `readme-ids-missing` and the import check. Every declaration of `Suggested.lean` is named
  in the README.
- Machine checks of Layer 3 as in the table (a scratch script, exact arithmetic).
- `roadmaps resolve` on the README: the two leads of the design stage only, ContinuousRankLatticesAndFiltrationsPartV
  §1.1 and HyperfiniteLengthCategoriesPartIV §3.14 ("no roadmap … on main or in an open pull request"), the board-only
  suppliers whose cited ids were read in their designs (above); no Lean name found nowhere.
- Worker file checks (`board.file_problems` on the seven files, `gates.manifest_text_problems`,
  `additions.package_problems`, `lanes.package.gap_reference_problems`): all empty; `sources check`: 0 problems.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations §8.1 | main | yes: layer-cake identities, M(1_⊤, x) = m(x) | opening of Layer 8 defines ID_deg |
| 1.1 | ContinuousRankLatticesAndFiltrationsPartIV §5.1 | #7652 head | yes: finite-step formula (a) and its Checks (values 5 and 3) | compared in 1.1(c) |
| 1.2 | ContinuousRankLatticesAndFiltrationsPartV §§1.1, 1.2, 2.5, 2.6, 3.8 | board design | yes: left-continuity and constants (1.1(a), (c)), levelwise lattice (1.2(b), (c)), measures and tails (2.5(a)–(d)), image laws (2.6(c), (d)), sum image (3.8(d)) | parenthetical form |
| 1.2 | ContinuousRankLatticesAndFiltrations §§1.1, 4.2, 4.3 | main | yes: modularity and strict monotonicity of val; joint rank measure; m(x) | |
| 1.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | #7443 head | yes: (b) val(a ⊔ b) ≤ val(a) + val(b) | |
| 1.2 | ContinuousRankLatticesAndFiltrationsPartIV §1.2 | #7652 head | yes: (c) tails of L² filtrations integrable | |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartV §§1.1, 1.4, 2.5, 3.8, 3.9 | board design | yes: interval maps and a ↦ x_a ⊓ P (1.4(a), (b)); slice measures (2.5(b)); φ_*x ∗ φ_*y ≤ φ_*(x ∗ y) for meet-preserving φ (3.9(c)) | parenthetical form |
| 1.3 | ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 8.1 | main | yes: intervals [S, T] (1.3(e)); M(1_S, x) formula (8.1(b)) | |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2 | #7443 head | yes: 2.1(a), (b), (e); 2.2(a) | |
| 2.4 | ContinuousRankLatticesAndFiltrationsPartV §§1.4, 2.5, 2.6, 3.8, 3.9 | board design | yes: admissible maps and instances (1.4(a), (b)); reparametrisation images (2.6(a), (b)); commutativity and monotonicity (3.9(a)) | parenthetical form |
| 2.4 | ContinuousRankLatticesAndFiltrations §§1.2, 3.3, 3.4, 5.1, 5.2, 8.2 | main | yes: triangle inequality; discretisation and truncation (3.3(b)); controlled rank (3.4); I as a moment (5.1(a)); levelwise L¹ bound (5.2); superadditivity for finite-step (8.2) | |
| 2.4 | ContinuousRankLatticesAndFiltrationsPartIII §§2.2, 3.1, 6.1 | #7443 head | yes: 2.2(a), (f); metric of a positive valuation (3.1); val-preserving maps 1-Lipschitz (6.1(b)); the Check's map in 2.2, Checks | Check citation changed (N02) |
| 2.4 | ContinuousRankLatticesAndFiltrationsPartIV §1.1 | #7652 head | yes: (c) strong measurability | |
| 2.5 | ContinuousRankLatticesAndFiltrationsPartV §§1.1, 2.5 | board design | yes: constants (1.1(c)); ν([a, ∞) × (−∞, b)) = rel (2.5(b)) | parenthetical form |
| 2.5 | ContinuousRankLatticesAndFiltrations §§1.1, 3.1, 3.3, 4.3, 4.4, 5.1, 5.3, 7.2, 8.1 | main | yes, each as the design's contracts list | |
| 2.5 | ContinuousRankLatticesAndFiltrationsPartIV §1.1 | #7652 head | yes: (c) | |
| 3.6 | MatroidOptimization Layer 4 (§4.7) | main (Layer 4) and HyperfiniteLengthCategoriesPartIV's accepted design (the §4.7 it contributes) | yes: step maps, sum, commutativity | layer form on the Needs line |
| 3.6 | ContinuousRankLatticesAndFiltrationsPartV §§1.1, 3.8 | board design | yes: duality (1.1(e)), convolution and its agreement (3.8(a)) | parenthetical form |
| 3.6 | ContinuousRankLatticesAndFiltrations §§2.1, 3.1, 3.2, 7.1 | main | yes: staircase identity; finite-step filtrations; sup-convolution | |
| 3.7 | ContinuousRankLatticesAndFiltrations §4.2 | main | yes: the rectangle step in its route | |
| 3.7 | ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 3.1, 3.2 | #7443 head | yes: 2.1(a); 2.2(f), (i); 3.1; 3.2 | |
| 3.8 | HyperfiniteLengthCategoriesPartIV §3.14 | accepted board design | yes: (ii) marked elements are joins and ordered; (iv) defect identity | parenthetical form |
| 3.8 | MatroidOptimization Layer 4 (§4.7) | as for 3.6 | yes: superadditivity exactly for supermodular h, any lattice with ⊥ and ⊤ | layer form |
| 3.8 | ContinuousRankLatticesAndFiltrations §2.2 | main | yes: upper-set homomorphism | |
| 3.8 | ContinuousRankLatticesAndFiltrationsPartIV §5.3 | #7652 head | yes: (b) Lovász-extension sums | |

## For the human reviewers

- The library past the pin: Tau Ceti main (16d634309d) has `TauCeti.lovaszExtension` with its basic rules in
  TauCeti/Combinatorics/Optimization/LovaszExtension.lean (the Lovász extension of a function on the subsets of a
  finite type). It is not a target here; the Lovász comparison of 3.8(c) goes through
  ContinuousRankLatticesAndFiltrationsPartIV §5.3 and MatroidOptimization §4.2, which could cite it once the pin
  moves. The other directories listed past the pin (Stieltjes examples, bounded variation in one dimension, graph
  theory and matrix distances) hold nothing this roadmap states.
- Sequencing: Part V must be accepted, enter the merge order before this roadmap and be ported first; the
  `*Needs:*` citations of Part V and of HyperfiniteLengthCategoriesPartIV become signed when those have roadmap pull
  requests (above).
- Licence: OAI26lib is machine-written and unrefereed, Apache 2.0; the README cites declaration names only.

## Sources

No source was added, fetched or dropped; `sources.toml` is unchanged (OAI26lib and Cor18, both certified). The text
written here (the equivalent form in 3.6(a), the dual of a constant in 3.6(f), the Lean conventions) is derived in
its routes and cites no new work. As at the design stage, the statements new with the collection are: L¹ filtrations
with the trace and d₁, degrees at an element with the stop-loss identity, the two-pair comparison and the statement
on finite measures of 2.5(e), signed Stieltjes measures of finite-step filtrations for arbitrary D, and cuts with
their measures; Cor18 is the classical comparison for finite length.

## Untrusted text

No instruction was found in the filed text, the design, the supplier texts or the library files read; nothing was
treated as one.

## Filed text

| filed section | where in the roadmap | carried |
| --- | --- | --- |
| Status paragraph (T1; Lean locators; items resting on the route) | Conventions (Routes, Sources) and the source paragraph of each section | same as the accepted design: each section says which statements have a Lean proof at its own generality and which rest on the route |
| General inputs | `*Needs:*` lines and Exact supplier contracts | reworded, as in the design; Part V and HyperfiniteLengthCategoriesPartIV cited by section in the parenthetical form on the `*Needs:*` lines (see Citation forms), prose signed |
| Notation and conventions | Conventions | reworded; the witness of the dual of a constant now cites 3.6(f) and Part V §1.1(e) |
| §1 Integrated degrees | 1.1(a)–(e) | reworded |
| §2 L¹ filtrations and the trace | 1.2(a)–(d) | reworded |
| §3 Degree at an element | 1.3(a)–(e) | reworded; (c) with the one-sided forms beside the filed two-sided bounds |
| §4 Integrated rank distance | 2.4(a)–(d) | reworded; the added general form 2.4(e) has its constant renamed C |
| §5 Mixed moments, comparisons | 2.5(a)–(e) | reworded; (e) keeps the general statement as this roadmap's |
| §6 Finite-step filtrations and their sum | 3.6(a)–(f) | reworded; (a) definition and (b) sum and commutativity: cited: MatroidOptimization §4.7 (step maps for the field ℝ), restated in words; (a) gains its equivalent form; (f) gains (const_c)^op = const_(−c) |
| §7 Signed Stieltjes measures | 3.7(a)–(e) | reworded |
| §8 Two chains in a modular lattice | 3.8(a)–(c) | reworded; uniqueness and order of cuts: cited: HyperfiniteLengthCategoriesPartIV §3.14 (ii) |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded |

How the cited statements differ from the filed ones: as in the design report (MatroidOptimization §4.7 works over any
linearly ordered field and any lattice with ⊥ and ⊤; HyperfiniteLengthCategoriesPartIV §3.14 states masses for
increasing modular functions, and the measure of a cut for every modular D is stated here).

## Beyond the filed text

- The equivalent form of finite-step filtrations (3.6(a)) and the dual of a constant (3.6(f)).
- The Lean acceptance test: 20 definitions (11 restated from the base, Part IV and Part V, with the same bodies) and
  18 headline theorems, among them the existence and uniqueness of law_D(x, y) through its quadrant values.
- Everything the design added beside the filed text stays: 1.3(c) one-sided bounds, the controlled-rank instance of
  2.4(d), 2.4(e), 2.5(f), 3.8(d), the citations of MatroidOptimization §4.7 and HyperfiniteLengthCategoriesPartIV
  §3.14, and the route of 2.5(e) through the Tau Ceti stop-loss theorems.

## Doubts about the filed text

- None new. The design's notes stand: the hedge of §4(d) ("automatic if φ maps ⊥ to ⊥′ and ⊤ to ⊤′") always applies
  to the maps of Part V §1.4(a); the end-goal name LeadingTermsOfLFunctionsOfAbelianVarieties is carried as the filing
  names it. Plain slips corrected: none.
