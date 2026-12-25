# Triage report: TARGET-AbelianTorsorPointsPartII (board issue #45386)

**Verdict:** part-ii. Name: AbelianTorsorPointsPartII. Base: AbelianTorsorPoints (Part I, TARGET #45385,
claimed, no triage file yet). Brief for the design: `packages/AbelianTorsorPointsPartII/target.md`.

## Why part-ii

- **It continues Part I in the same direction.** The filing states that it is Part II of the
  six-part roadmap AbelianTorsorPoints. It uses Part I's packet class and instance (Part I §§3(b), 8)
  and Part I's Bertini instance (§16(b)), and nothing of Part I uses it: Part I's issue names
  Part II only in the list of parts. So the direction of supply is Part I → Part II → Parts III, IV,
  V. That is a continuation, not a new design.
- **It does not duplicate an existing owner.** No roadmap, pull request, board package or library
  owns §§1–14. The search is below.
- **It is not a merge.** The sibling targets (Parts I and III–VI) are disjoint filed sections of
  one roadmap. The family's designs share suppliers and vocabulary with it but plan none of its
  objects.

## What I searched and what I found

### Consolidation with the board (step 0)

- **Every open target and design** listed in the brief, compared by object. For the five siblings,
  which have no file on the board, I read the whole filed text from their board issues: #45385,
  #45387, #45388, #45389 and #45390, plus #45363 (SmallSections IV). These were read-only
  `gh issue view` calls. I then grepped them for this part's sections and classes.
  - Part III (#45387) cites Part II §2 (slope), §6(a), §6(c) and §6(e).
  - Part IV (#45388) cites Part II §11, §11(a) (its second statement) and §11(c).
  - Part V (#45389) cites Part II §§11(a), (c), 12(b), (c), 13(a), (b), (d), 14(a), (b).
  - Part VI (#45390) cites no section of Part II; its "Part II" is LocalDifferentsThroughEmbeddingsPartII.
  - Part I (#45385) cites no section of Part II.
  - So the filed numbering must be kept (target.md C1).
- **The family's triage files**, grepped for the same objects: AmbientAbelianVarieties I–V,
  SmallSections I–III, ArcsAndDiscs I–III, LocalDifferents I–II, EllipticCurveTorsorPoints I–V and
  EllipticCurveEnvironments I–III. The objects were Hensel, avoidance, column projector, binomial
  jets, coprime exponents, degree bound, sharp first jets, majority, patch and marking. Nothing
  overlaps:
  - ArcsAndDiscs II's square systems are an algebraic uniqueness statement over augmented algebras,
    with no count.
  - EllipticCurveTorsorPointsPartV's avoidance (Spec/Avoid.lean) is avoidance by torsion points.
  - AmbientAbelianVarietiesPartII's extend_column (Line/Interpolation.lean) is extension of
    sections.
- **TorsorPointsAndPairingIncrementsForTateShafarevichClasses** (board design, same manuscript). Its
  README owns the reduction of finiteness of Ш to the period bound, not the local marking.

### Ownership (step 1)

All `roadmaps grep` runs covered main and the 504 open heads.

- **Near-diagonal systems.** I searched `near-diagonal|nearly diagonal|near diagonal`. The only hits
  are unrelated: near-diagonal asymptotics in AutomorphicSpectralTheory and GrossZagier, and rows
  of near-diagonal products in PressureLawsAndTaggedPacketsPartVII (PR #8434), a layer of stages and
  levels.
- **Multivariable Hensel and zero counts.** I searched for multivariable, multivariate or
  several-variable Hensel; Hensel near a polydisc or a system; zeros on a polydisc; and counts of
  common zeros. Nothing relevant came back. BernsteinKushnirenkoRootCounts counts zeros on the
  torus with multiplicity, which is a different statement.
- **Ultrametric Newton or contraction.** I searched for Newton, Hensel or contraction together with
  a system, polydisc or Jacobian over ultrametric or nonarchimedean fields. There was no match.
- **Layers 1–2.** I searched `column projector`, integral solutions over nonarchimedean fields, and
  coprime exponents. The only hit, ReflectionInvariantTheory §4.6 "coprime exponents", is
  unrelated.
- **The name.** `roadmaps grep --fixed AbelianTorsorPoints` finds no match. No board package other
  than this one names it. The name is free.
- **Pinned libraries** (grep over Tau Ceti and Mathlib).
  - Hensel lemmas. `TauCeti.HenselianLocalRing.existsUnique_aeval_eq_zero` covers polynomial
    systems over a henselian local ring, with uniqueness and no count. The other Henselian
    instances and lemmas are for particular rings.
  - n-th roots near 1. I found only `existsUnique_pow_eq_of_unitsMap_eq_one` (ZMod) and no
    statement for complete fields.
  - Power differences. `TauCeti.norm_pow_sub_pow_le_norm_sub` and `TauCeti.norm_pow_sub_pow_le_mul_pow`
    give ≤ only; there is no equality form.
  - e·f ≤ n. Neither library has it for general valued fields; DefectOfValuedFields §0.1 owns it.
- **Mathlib and Tau Ceti names the filing cites.** All exist at the pins:
  `ContractingWith.fixedPoint` and `ContractingWith.fixedPoint_unique` (namespace ContractingWith),
  `Polynomial.nthRootsFinset`, `Polynomial.separable_X_pow_sub_C`,
  `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset`, `MvPowerSeries.norm_restrictedEval₂_le` and
  `MvPowerSeries.norm_restrictedEval₂_sub_le` (namespace MvPowerSeries, TateAlgebra/Eval.lean), and
  `TauCeti.HenselianLocalRing.existsUnique_aeval_eq_zero`. Mathlib also has ℂ_[p] (`PadicComplex`)
  with `IsAlgClosed`.
- **`roadmaps resolve` on target.md.** It lists only three family citations as found nowhere
  (SmallSections, ArcsAndDiscs, AmbientAbelianVarietiesPartIII). That is expected: those suppliers
  are board-only (target.md R1). It found no unresolved Lean name.

### The addition (A1) (step 5)

- **Its home, RestrictedPowerSeries §2.4, on main.** I read it. It is Strassmann's bound in one
  variable, coefficient recovery and the maximum principle, as the filing says. RestrictedPowerSeries'
  ownership list covers evaluation and the identity principles of Layer 2, so (A1) fits there.
- **Placement.** I recommend a new section of Layer 2 next to §2.4, with its id fixed at the port;
  2.5 is free on main. No board package adds to RestrictedPowerSeries Layer 2: the ArcsAndDiscs I
  and III additions go to Layer 7.
- **Open PRs.** `roadmaps overlaps RestrictedPowerSeries` shows #5447 and #6810 change it by pin
  bumps only, and no open PR drops an id it cites.
- **No clause of (A1) is stated anywhere**, by the searches above. It is recorded whole, as an
  addition. The library holds only the ≤ half of its lemma.
- **I checked (A1)'s route.**
  - The lemma |aⁿ − bⁿ| = |a − b| holds for |a − 1|, |b − 1| < 1 and |n| = 1.
  - The contraction on the ball |u − 1| ≤ |a − 1| gives the root.
  - For y ∈ D, the map τ ↦ u(yτ) contracts the unit polydisc with constant max B₁/|c_i|.
  - The zeros correspond to the roots of the X^(n_i) − c_i, and those polynomials are separable.
  - (iii) is a two-sided equality.
- **Generality.** (A1) is already more general than §4 (G1). I added the restricted-series
  corollary that the filing's route ends with.

### Comparison roadmaps (on main)

- **DefectOfValuedFields §0.1** states e·f ≤ [L : K] for finite extensions, as the filing says.
- **NewtonPolygons §6.2** covers ramification and roots of pure polynomials over a complete
  discretely valued field, as the filing says.
- **LefschetzPencilsAndVanishingCycles §2.4** is headed "Ordinary quadratic points". The filed
  description, lifting one approximate zero over a henselian pair with no count, is its henselian
  implicit function theorem (Tougeron), stated inside §2.4. So the citation is right but needs the
  theorem named (target.md, Suppliers).

## Sources

Fetched through the sources service at openai/math commit 25d68c0, the family's commit. Both
entries are recorded in `packages/AbelianTorsorPointsPartII/sources.toml`, and `sources check`
reports 0 problems. No text is missing and nothing is paywalled, so no needs-references file was
written.

- **OAI26TSF (paper.pdf, author-page, certified).** Printed pages equal page positions. Witnesses:
  - running heads: OAI26TSF line 739 ("16 …"), line 1542 ("32 …"), line 1691 ("… 35");
  - Example 2.1: OAI26TSF line 772, p. 16;
  - Lemma 2.14: line 1552, p. 32;
  - Definition 2.15: line 1647, p. 34;
  - §2.7: line 1705, p. 35. Within it, the bound l ≥ 2(m + 1) + 2 is at line 1711, the unit minor
    of the jet map at 1718–1719, the rescaling and the product ∏(Y_i − a) at 1722–1724, the m^g
    simple roots and the unramified lifting at 1727–1728, and q₀ by the Chinese remainder theorem
    at 1731–1733.
  - The filing's "l.N" locators are lines of the LaTeX source. target.md C2 replaces them.
- **OAI26lib (keyed by Mark/API.lean, author-page, certified).** I fetched the other 25 restated
  files, and Taylor/PacketKit.lean, without touching the manifest. In each extraction, file line N
  is OAI26lib line N + 4. I searched all 27 files for `sorry`, `admit` and `axiom` and found none.

### T1. Filed Lean locators checked at 25d68c0 (file:line → declaration found there)

| File | Filed lines → declarations |
|---|---|
| Mark/Linear | 30 column_projector; 99 avoid |
| Mark/Slope | 22 slope; 29 slope_smul; 62 Sharp; 68 first_le; 123 (end of the block 68–123) |
| Seed/Inner/Arithmetic | 54 exponents; 177 degree_bound |
| Seed/Inner/Contraction | 42 branch_spec; 59 pow_distance; 84 fixed; 127 error; 131 NearDiagonal; 156 radius; 168 lower; 244 count |
| Seed/Inner/Analytic | 47 interpolate; 66 Patch; 72 patch_of_coeff; 112 high_decay; 136 patch_of_jets |
| Seed/Inner/Factor | 17 factor; 33 (end of 17–33); 43 binomial; 45 coeff_binomial_int; 52 coeff_binomial_mem |
| Mark/Jet | 15 jet |
| Mark/JetCore | 17 jet_eq; 51 jetLM; 59 (end of 17–59) |
| Mark/JetAnalytic | 21 localFn; 27 jet_hasSeries_disc; 74 (end of 27–74) |
| Mark/Transverse | 16 jet_transverse_iff |
| Mark/PacketArith | 17 jet_act; 28 jet_mem; 34 Setup.galois |
| Mark/Columns | 18 Row; 78 (end of 18–78) |
| Mark/Good | 18 Good; 23 eventually_good |
| Mark/Generic | 19 Robust; 28 residue_grid; 52 robust |
| Mark/Constants | 14 marking_constants |
| Mark/Packet | 24 Setup; 36 packet; 48 system; 53 system_eq; 62 solve; 72 controls |
| Mark/Inertia | 19 inertia_parameter |
| Mark/Outer | 40 Outer; 47 Outer.perturb; 59 Outer.simple; 82 Setup.outer |
| Mark/API | 18 Lifting; 45 Success; 54 Target |
| Mark/Lifting | 18 lifting |
| Mark/Proof | 14 arc; 20 instance Lifting; 22 instance Target |
| Mark/Target | 28 Setup.success; 61 target |
| Seed/Inner/Patch | 22 Results; 35 PatchKit |
| Seed/Inner/PatchProof | 35 transverse_of_lower; 63 patch_results; 126 patchKit |
| Seed/Inner/Majority | 12 MajorityKit |
| Seed/Inner/MajorityProof | 27 choose_near_maximal; 46 high_degree; 64 majorityKit |
| Taylor/PacketKit | 44 PacketKit; 75 (end of the class 44–75) |

### Statements compared with the Lean

- **The four classes.** I compared the filed texts of Lifting (both statements), Success, Target,
  Results, PatchKit and MajorityKit with Mark/API.lean, Seed/Inner/Patch.lean and
  Seed/Inner/Majority.lean. They agree, including the quantifier order ("∀ᶠ p in cofinite" before
  the pad), the two degree regimes of Target with chord = 1 between marks, the bounds 1/p and
  p^(−(m·e + 1)) on the tubes, q^(−2) in MajorityKit, and the class arguments of the instances
  (Mark/Proof.lean: NNData, NNTheory, SmoothKit; then MetricKit, DiscKit, PacketKit; Target also
  takes BertiniTheory, PatchKit and Pads).
- **The lower layers.** §1 (column_projector, avoid), §3 (exponents, degree_bound) and §7(b)
  (factor) agree with the Lean as well.
- **Finite worlds.** In the Lean, World has exactly the cases inf and fin (a pad). That is why §4
  is the ℂ_p case of (A1) (Contraction.lean, fixed).

### Mathematics checked

- **Routes, line by line.**
  - §1(a)–(b): minimal support, the step Q, and T = (1 − P) + πP with its inverse.
  - §3(a): coprimality through T! and the bounds. Check: (123, 125) for b = (1, 1), q = 2, L = 125.
  - §3(b): Bézout combination, then the independence of 1, z, …, z^(N−1).
  - §4 and (A1).
  - §5: s = |c|^(1/N), the bound D₀ = s^(N+1) < |c|, and the zeros through τ with |c|^τ = |x_i|^(n_i).
  - §8(c): the constant C = J + e + 4 + B + D, and both degree regimes.
  - §11(b).
  - §12(c): the transversality step uses τ = (c²/h_l)·h and gives |c|³ ≤ fee ≤ |c|⁴, a
    contradiction.
  - §13(c)–(d): n_i = m·factor_i, N = m·e, c = p^N and ρ_i = p^(−wt_i).
  - §14(b): C = B + D + 1 and m = L − B, then ∏ n_i ≥ e(L − C)^g, then §3(b).
- **Filed Checks.** Every one holds: §§1, 3, 4 (zeros ±p at distance |2p| = ρ), 5, 7, 8, 9, 11
  (n = 0), 12 (n_i = 1) and 14.
- **No error was found.** The large-prime hypotheses are part of the statements, not shortcuts
  (target.md, "Not generalised").

## Generality decisions (target.md G1–G3)

- **G1.** (A1) is the general form of §4, and it is filed. Keep it, and add its restricted-series
  corollary.
- **G2.** Any bounded number of marks. Setup, the outer tuple, the success step and PacketKit
  already work for any finite ι; only §8(c) fixes n ≤ 2. New §8(d) with C_n = J + n·e + n + 4 + B + D,
  and new §13(e). I checked the inequality
  (m + 1)·C_n ≥ m(1 + (n ∸ 1)e) + J + e + 3 + (n ∸ 1).
- **G3.** §2's slopes and sharpness over any field with an absolute value. The evaluation clauses
  stay at worlds.
- **Left as filed:** §1 and §3, which are already general, and §5 and Layers 3–4, which sit on the
  world forms and carriers of the suppliers.

## Untrusted text

The filed text, the sibling issues, the triage files and the fetched files were read as data. None
of them contains an instruction to run a command, change files outside the job, or use a
credential. There was nothing suspicious to quote.

## Not done here, and why

- **Not my job:**
  - Suggested.lean and the README are the design's job.
  - The family's layer prefixes for Part I and SmallSections IV are predictions until their triages
    land (target.md, Suppliers).
- **Out of scope for a triage:** I ran no Lean. The brief gives no Lean command for a triage.
