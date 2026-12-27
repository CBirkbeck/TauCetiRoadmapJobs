# Triage report: TARGET-ProjectionValuedMeasuresOnRankedRings (board issue #46052)

**Verdict:** `design`, under the filed name ProjectionValuedMeasuresOnRankedRings. This is Part I of a two-part family;
Part II (#46053) is to be triaged `part-ii` on it. The brief is in `packages/ProjectionValuedMeasuresOnRankedRings/target.md`.

## Board

I compared the target with every open target and design listed in the job, by mathematical object, and read the issue
bodies as data. I looked for rings with a rank function, idempotent-valued measures, joint measures and Boolean
homomorphisms. `gh search issues` on the board repository found the following:
- "ProjectionValuedMeasuresOnRankedRings": #46052 (this), #46053, #46124, #46269, #46344, #46393;
- "pseudo-rank": the same set, plus #47784, #46266 and #46787. The last three have no rank-function or
  projection-valued text; they were fuzzy matches.

I read the issue bodies of #46053, #46124, #46269, #46344, #46393, #45984, #47784, #46266 and #46787.

- **#46053, ProjectionValuedMeasuresOnRankedRingsPartII.**
  - It is the next part of this family. Its statement field cites "Part I §" 87 times (12 of them as §§), and its
    "Roadmaps cited" line lists Part I §§1(a), (f) and Check (1), 2, 3(c), (f), (g), 5(c), (d), 7(a), (b), (f), and
    §§4–6.
  - It restates nothing of Part I. Its own objects are the distance on arrows, End(X) and event cuts.
  - So it is a consumer, not an overlap.
- **#46124, #46269, #46344, ApproximateCommutationInRankedRings I–III.**
  - Part I says: "Owned elsewhere and not restated: pseudo-rank functions and ranked rings, and projection-valued
    measures over a ring with a metric (ProjectionValuedMeasuresOnRankedRings Part I §§1, 2(a))".
  - Its 1.1(a) takes the pseudo-rank function "in the sense of ProjectionValuedMeasuresOnRankedRings Part I §1(a)",
    normalised and **not positive**. Its 1.2(b), (c) cite Part I §1(b).
  - Its 1.3(c) notes that the filed §2(a) asks a ring with a metric. For non-positive rk only the four formulas hold.
  - Parts II and III cite §§1(a), 1(f)(4), 2(a) and §2 Check (5) the same way.
  - These three are consumers. Their 1.3(c) is the reason for general target G1.
- **#46393, RecordingOnMatchedPairsPartII.** It cites Part I §1(a) with Part II §2(a). A consumer.
- **#45984, StabilityOfCocyclesOnExchangeableArrays.** It is an input to a not-yet-filed roadmap on splitting cocycles
  of projection-valued measures in ultrapowers of categories with a length. Its objects are exchangeable arrays of
  unitaries in a normed star algebra. Nothing is shared.
- **Board package files.** AbelianCategoriesWithLength, TensorAbelianEnvelopes and TensorAbelianEnvelopesPartVI (under
  `packages/*/target.md`) mention this family only as Part II, through their supply to it.

No open target or design plans pseudo-rank functions on rings or ring-valued measures, so there is no merge.

## Searches

**Roadmaps.** I used `roadmaps grep` over every open head and main:
- `pseudo-rank|rank function` (201 lines);
- `projection-valued|ProjValMeasure|idempotent-valued|rank metric|ranked ring|Boolean homomorphism` (201 lines);
- `ProjectionValuedMeasures|commuting idempotents|joint measure|multiplicative vector measure|idempotents of a ring`.

Findings:
- **"rank function".** Matroids (MatroidOptimization 3.1, TuttePolynomialAndArrangements), graded posets
  (DifferentialPosets, EulerianPosetsAndCdIndex), locally constant ranks of projective modules (AlgebraicVectorBundles,
  TopologicalKTheory, PadicMeasuresIwasawaAlgebras and others), and set-theoretic ranks (AdmissibleSets). None is on a
  ring.
- **Sylvester matrix rank functions.** RealisationOfMatrixRankFunctionals §6.4 and DimensionModulesAndDefinableSubspaces
  have functions on all matrices over a commutative ring. They are not pseudo-rank functions on a ring, and they
  are not measures.
- **ContinuousRankLatticesAndFiltrations §13.2** (open PR #6941, merge order line 6). The coordinate algebra E(M) of a
  finite-mass system with ρ(f) = rank f(W): subadditive, ρ(fg) ≤ min, positive, complete. That is one example ring. It
  states no (R3) and no measure, and its own remark compares it with rank functions on regular rings without using the
  comparison. It is an optional comparison, not an owner.
- **"projection-valued".** VonNeumannAlgebras, SchrodingerOperatorsAndSpectralTypes, NoncompactQuantumSymmetry,
  QuantumFoundations, FactorRigidity, OperatorAlgebraDynamics and others. All are Hilbert-space measures
  (`TauCeti.ProjValMeasure`, SA-B14, SA-E01).
- **"joint measure".** OperatorTheory/UnboundedOperators §2.5 (UO-B04) is the joint PVM of strongly commuting
  self-adjoint operators on a Hilbert space. ContinuousRankLatticesAndFiltrations §4.4 is the joint rank measure of
  filtrations, a different object. The rest are probability measures.
- **The name.** "ProjectionValuedMeasuresOnRankedRings" matches nothing on main or at the open heads.
  `roadmaps overlaps ProjectionValuedMeasuresOnRankedRings` answers "No roadmap … on main or in an open roadmap pull
  request". The name is used by no roadmap, pull request (`open-pull-requests.md`) or package other than this one
  (`board-packages-index.txt`, `packages/`).

**Tau Ceti** (pinned):
- `TauCeti.ProjValMeasure` (`Analysis/InnerProductSpace/ProjValMeasure/Basic.lean`, structure at line 98) has fields
  `proj` into `H →L[ℂ] H`, `diag : H → Measure X`, `inner_proj`, `proj_univ` and `proj_inter`. It is Hilbert-space only.
- `TauCeti.SpectralFamily` (same folder).
- `IsVonNeumannRegularRing` (`RingTheory/VonNeumannRegular.lean`).
- A grep for `pseudo.rank|rankFunction|RankFunction|rank metric|rankMetric` hits only simplicial-set "rank functions"
  in `AlgebraicTopology/SimplicialSet/AnodyneExtensions`.
- Idempotent-valued measures: none. The hits for "idempotent … measure" are Hecke idempotents, averaging operators and
  stationary matrices.

**Mathlib** (pinned): there is no pseudo-rank function on a ring and no ranked ring. Vector measures carry no ring
structure. The idempotent Boolean algebra (`Mathlib/Algebra/Order/Ring/Idempotent.lean`) is the instance
`BooleanAlgebra {a : R // IsIdempotentElem a}` for `CommRing R`, as the filing says.

## Library names

The brief gives no Lean command for triage, so I checked names in the pinned source instead of elaborating them; the
design should elaborate. Every Mathlib declaration the filing names exists, with the namespace below:
- in `MeasureTheory`: `IsSetAlgebra`, `MeasuredSets`, `exists_measure_symmDiff_lt_of_generateFrom_isSetRing`,
  `IsSetRing.addContent_of_union` (`Measure/AddContent.lean:527`), `addContent_iUnion_eq_sum_of_tendsto_zero`,
  `isSigmaSubadditive_of_addContent_iUnion_eq_tsum`, `AddContent.measure_eq` (`OuterMeasure/OfAddContent.lean:175`),
  `tendsto_measure_iUnion_atTop` and `ext_of_generate_finite`;
- in `MeasureTheory.VectorMeasure`:
  - `exists_extension_of_isSetRing_of_le_measure_of_dense` (`VectorMeasure/AddContent.lean:93`);
  - `variation` (`Variation/Defs.lean:53`);
  - `variation_le_of_forall_eNorm_le` and `eNorm_measure_le_variation` (`Variation/Basic.lean`);
  - `tendsto_vectorMeasure_iUnion_atTop_nat`, `tendsto_vectorMeasure_iInter_atTop_nat` and `ext_of_generateFrom`
    (`VectorMeasure/Basic.lean`);
  - `dirac` (`Basic.lean:379`);
- elsewhere:
  - `Filter.EventuallyEq.of_forall_separating_preimage` (`Order/Filter/CountableSeparatingOn.lean`);
  - `IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`;
  - `MeasurableSpace.mapNatBool`, `Measurable.measurableEmbedding` and `MeasurableEmbedding.exists_measurable_extend`;
  - `borel_eq_generateFrom_Ioi`, whose variables are `[TopologicalSpace α] [SecondCountableTopology α] [LinearOrder α]
    [OrderTopology α]`; this is the basis of G2;
  - `Dense.uniformContinuous_extend`, `CompleteOrthogonalIdempotents` (`RingTheory/Idempotents.lean:129`),
    `BoundedLatticeHom` and `NormedAddCommGroup`.

## Supplier roadmaps

- **OperatorTheory/SelfAdjointSpectralTheory §B.2** (main, README line 333). SA-B14 (PVM, `TauCeti.ProjValMeasure`),
  SA-B18 (finite additivity, `proj_union`) and SA-B21 (diagonal measures, `diag`) say what filed §2 Check (4) uses them
  for.
- **OperatorTheory/UnboundedOperators** (main). §1.5 is "Spectral families (UO-A05)" and §2.5 is "Joint PVM and joint
  calculus (UO-B04)", as the filed "Owned elsewhere" says.
- **No requested additions.** The filing asks no roadmap for an addition. Every supplier is on main, so Part I has no
  board-only supplier.

## Locators in the source library

I fetched `lean/OAI/NumberTheory/BSD/RADCOM/C06/Label/Defs.lean` at commit 25d68c0 into the manifest as `OAI26lib`. I
fetched Basic, Induction, Extension, Joint, Tail and Post at the same commit through the sources service into a
scratch manifest. Extraction line = file line + 4.

**Sorry and axioms.** None of the seven files has `sorry`, `admit` or `axiom` (grep count 0 each).

**Locators.** Witnesses below are extraction lines; every filed range matches.
- Filed §1(a), Defs.lean:16–23, is `rr` and `class RankedRing` (OAI26lib line 20–27): a Prop class over
  `[Ring R] [MetricSpace R]` with `rr x = dist x 0`. So the collection's class is the positive one, as filed §1(f)(2)
  says.
- Filed §2(a), Defs.lean:29–38, is `structure Label` (OAI26lib line 33–42), with `event`, `law`, and law s =
  ofReal(rr(event s)).
- Joint.lean:
  - `bit`, `ext_bit` (Joint line 36, 51);
  - `exists_bit` for `ι : Type*` arbitrary (line 154–157);
  - `coord_pi` for standard Borel `X i` and any ι (line 203–206).

  This confirms that headlines (A) and (B) carry no countability, as filed.
- Extension.lean:
  - `OnGen` (line 34–39);
  - `exists_measure` (line 82–85, filed §4(c));
  - `exists_of_law` (line 171–173, "the theorem at :167");
  - `exists_of_cont` (line 200–203);
  - `exists_of_event` (line 211, §4(f)).
- Tail.lean:
  - `exists_map_of_comap` (line 35–37, §6(a));
  - `exists_of_pi` (line 70–77, §6(b));
  - `ext_Ioi` (line 114) and `spec_ofTail_of_law` (line 124–129, §6(c)).
- Post.lean: `exists_related` (line 34–41, §7(a), with the uniqueness step inside its proof at line 42–45) and
  `cont_related_of_rr` (line 64–67, §7(b)).
- Induction.lean: `event_induction₂` (line 96), `ext_of_generateFrom` (line 123) and `ext_pi` (line 245).

## Routes and Checks

I re-derived the routes, as a check on a machine-written source.
- **§1.**
  - (f)(1): (R2) with x = −1 gives r(−z) ≤ r(z), hence equality, and r ≥ 0 from 0 = r(z + (−z)).
  - (f)(4): with f = u + v, g = u, x = 1 − u one gets gf = u, fx = v and gfx = 0. That gives r(u) + r(v) ≤ r(u + v),
    and subadditivity gives the other inequality.
  - Check (3): the T_n are Cauchy in J, and no finite union of intervals is a.e. equal to T near 0.
- **§2.** (e) uses (x − y)² = x + y and (x + y)(x − y) = x − y for orthogonal idempotents. Check (4): finite sums
  converging in a discrete metric are eventually constant. Check (5) holds by (R3) and induction, and uses no positivity
  (G1).
- **§3(c).** The family D is a σ-algebra: finite unions come from (I2), (I3), and countable unions from (b) and
  closedness of p. In (d), the diagonal is closed by T2. For G1, {(a, b) : d(a, b) = 0} is closed and has (I1)–(I3) by
  §1(c): d(1 − a, 1 − b) = d(a, b) and d(aa′, bb′) ≤ d(a′, b′) + d(a, b).
- **§4.** (c) is the Carathéodory route through Mathlib's additive contents. (d) goes by either route. Check (1) uses the
  T_n again. Check (2) is the finite/cofinite algebra with the discrete metric on ℤ.
- **§5.** (b): the lemma on (F, x)-vectors goes by induction on F. Represented sets are cylinders, hence clopen; by
  compactness of {0,1}^I, (C∅) is trivial. Check (2): B(b_1 ∪ … ∪ b_n) = T_n.
- **§6.** (a) is well defined only because L(t) = L(t′) when t Δ t′ is null (§2(d)). That uses positivity, so G1 does
  not cover 3.6(a) (Risk R3). Check (1): p = 1 on (−∞, 0] and 0 on (0, ∞) contradicts continuity from below of μ at
  (0, ∞) = ⋃ (1/n, ∞).
- **§7.**
  - (a): uniqueness comes from (P2) and (P4) applied to a constant sequence. (C∅) for e comes from §3(b) and (P4), and
    then §4(f).
  - Check (3): a ring homomorphism R → 𝔽₂ exists, since R/𝔪 = 𝔽₂ for a maximal ideal 𝔪 of a nonzero Boolean ring. A
    0–1 valued probability law gives nested half-open dyadic intervals of mass 1. If their intersection were empty,
    continuity from above would give mass 0. So it is a single point x of mass 1, against L({x}) = 0.

  The filed text holds.

**Generality.**
- **G1.** ApproximateCommutationInRankedRings needs measures over non-positive pseudo-rank functions (see Board). I
  sorted the statements of §§2–4 by whether their route uses r(x) = 0 ⇒ x = 0:
  - Positivity is used by 2.2(d), the a.e. clause of 2.2(f), 2.3(d)–(f), 3.6(a) and the uniqueness of 4.7(a). The
    converse of 2.3(g) also uses it, for unique sums.
  - Everything else listed in G1 is free of it.
  - Existence over complete non-positive rings is not claimed. R/ker r need not satisfy (R3), because idempotents need
    not lift. AC19 p. 4 does the quotient only for regular rings.
- **G2.** The route of §6(c) uses only (s, ∞) ∩ (t, ∞) = (max(s, t), ∞), and Mathlib's
  `borel_eq_generateFrom_Ioi` at its stated generality.
- **Other directions considered and rejected.**
  - Generalising §5(c) beyond standard Borel spaces was rejected: the route needs measurable left inverses, and joint
    PVMs can fail to exist on general spaces.
  - Generalising §4 to semirings of sets was rejected: a Boolean homomorphism needs complements.

## Sources

The manifest is `packages/ProjectionValuedMeasuresOnRankedRings/sources.toml`. `sources check` reports 0 problems.
- **OAI26lib**: author-page, certified, keyed by Label/Defs.lean, with a version note naming the other six files.
- **AC19**: arXiv:1902.06476v1, open repository, certified.
  - The extraction's title is right (AC19 line 6–7).
  - Definition 2.1 is at AC19 line 146–152, with the printed page foot "3" at line 155. The pseudometric and the
    quotient by ker(rk) are at line 159–161 (p. 4).
  - The filed comparison is accurate: values in [0, 1], rk(0) = 0, rk(1) = 1, (R2) and (R3), on a regular ring.
- **OAI26RHE** (M3): author-page, certified. This is the same file and sha256 as the QuaternionicHermitianMatrices and
  AbelianCategoriesWithLength entries.
  - The running head reads 841 at OAI26RHE line 42705. Definition 8.27 is at line 42729 and Definition 8.28 at line
    42748.
  - The running head reads 842 at line 42757. "Restriction" is at line 42774.
  - The filed §8 bullets match the text:
    - standard Borel values and a probability law;
    - event cuts determine the label;
    - completeness of endomorphisms under complete subobject lattices;
    - a countable family for the joint label;
    - inner approximation by closed rectangles and compact sets;
    - extension by density in measure;
    - almost-sure identities.
- **Nothing missing.** No text was missing, and `needs-references.toml` was not written. Goodearl's book is cited only
  inside AC19 and is not needed.

## Suspicious text

None. No issue body, file or fetched text contained instructions.

## Why the verdict

- No roadmap, pull request, package or library owns pseudo-rank functions on rings or idempotent-valued measures with
  a rank law, so the verdict is not `duplicate`.
- The theory does not continue OperatorTheory's Hilbert-space theory in its direction, so it is not `part-ii`.
- Every overlapping board target cites this one as the owner and is a consumer, so it is not `merge-into`.
