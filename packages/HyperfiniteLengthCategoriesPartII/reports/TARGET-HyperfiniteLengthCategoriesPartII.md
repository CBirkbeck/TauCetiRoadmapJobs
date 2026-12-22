# Triage report: TARGET-HyperfiniteLengthCategoriesPartII (board issue #41553)

**Verdict: `part-ii`**, name HyperfiniteLengthCategoriesPartII, Base HyperfiniteLengthCategories.
The brief is `packages/HyperfiniteLengthCategoriesPartII/target.md`. Its items G1–G10 bind the
design.

## What I read

- The whole filed text (`packages/HyperfiniteLengthCategoriesPartII/filed.md`, §§1–14 with
  their routes, Needs and Source lines, the scope, the conventions and the sources fields).
- The family's other filed texts, read-only through `gh issue view` on the jobs repository:
  - Part I (#41552), all of it, closely in §§3, 6–8 and 13;
  - Parts III–VI (#41554–#41557), for their citations of this part.
- The bodies of every open target on the board that has no file (63 issues). Each was searched for
  citations of this part and for restatements of its files.
- The triage briefs and filed texts of the two general designs this part instantiates:
  - `packages/ValuationsOfOrderedFields/{target,filed}.md`, closely its filed §§5, 8, 9, 10;
  - `packages/NonstandardExtensionsAndTransfer/{target,filed}.md`.
- A sibling Part II brief (`packages/SimultaneousArithmeticRealizationPartII/target.md`), for the
  board's conventions on parts of a family.
- `merge-order/ORDER.txt`, the open-pull-request list and the board-packages index.

## Consolidation (step 0)

No merge. I compared by mathematical object, not by name:

| Candidate | Relation to this target | Merge? |
| --- | --- | --- |
| DESIGN-ValuationsOfOrderedFields (#42657) | General theory for every ordered field: P_g, m_g, the four relations (filed §5), fields of representatives (§8), growth classes (§9), (S) and density (§10). This target's §§1, 2, 4, 5, 6 are its instances at ℝˢ. Its scope excludes internal sets, hyperfinite sums and residues of hyperfinite sums. Its text locates the collection's Lean forms (Scale.lean, Coefficient.lean, Residue.lean, Between.lean) as comparisons only. | No. It is a supplier, cited per G2–G4. |
| DESIGN-NonstandardExtensionsAndTransfer (#42755) | Ultrapowers of a full structure: hyperfinite sums, saturation, residues at convex subrings. Its scope leaves "the source collection's own universe … legal families" to the HLC family, and it names this part as a consumer. | No. It is a comparison, or a supplier under G6. |
| TARGET-HyperfiniteLengthCategories (#41552, claimed) | Owns the universe, legality and countable saturation. §3 here cites its §13. | No. It is the Base, a separate filed part. |
| TARGET-HyperfiniteLengthCategoriesPartIII–VI | They restate other files (RankCircuits/HX, Flags, Oracle, …) and cite this part. | No. They are consumers. |
| 37 other open targets of the collection (GLR, RSS, SFEN, SNM, OTM, IARP, EGF, VFR, RTSI, IWC) | They cite this part's sections. Only three name this part's files: SimultaneousNearMinimizers names NSA/FMeasure.lean "(HyperfiniteLengthCategoriesPartII §10(a))"; SamplingFromExpandingNets names NSA/Step.lean, as what it takes from §13(e); Part III locates Scale, Residue, ResidueLaw, RSum, IPredTelescope, IPredSum, Step and HPerm "for what is taken from Parts I–II". | No. They are consumers. |

To check for restatements, I searched all 63 issue bodies and Part I/III–VI for the 26 file names
this part restates (NSA/Scale … NSA/Step, ScaleSeq, ScaleEj, EllipticRank/Scale, HPerm). They
occur only in the three places above. None of those targets restates one of these files.

## Duplicate search (step 1)

- `roadmaps grep -i --readme-only`, over main and every open head, for: `hyperfinite`,
  `Hyperreal`, `nonstandard`, `residue field at (a|the) scale`, `maximal moderate`,
  `moderate subfield`, `internal(ly)? finite`, `countabl[ey] saturat`, `overspill`,
  `growth class`, `horizon … hyperreal`, `finite[- ]support(ed)? (measure|probabilit)`,
  `internal (measure|permutation|bijection)`. Results:
  - "hyperfinite": hyperfinite factors and graphs only.
  - `Hyperreal`: MetricUltraproductsOfNormedRings #7675, where its ultrapower agrees with
    Mathlib's `Hyperreal`; ResolutionInPositiveCharacteristicPartV #7897, where ℝ* is a value field
    with Mathlib's infinitesimals; RingsOfContinuousFunctions #3345, in prose.
  - "overspill": once on main, HigherRecursionTheory (Montalbán's overspill), another sense.
  - "countable saturation": MetricUltraproducts (norm conditions) and #7897.
  - "internal measure": a homonym in NoncompactQuantumSymmetry.
  - The other patterns matched nothing.

  None of these owns scales below a horizon, maximal moderate subfields, residues at a scale or
  measures with residue integrals.
- Mathlib at the pin:
  - Present: `Hyperreal` (Analysis/Real/Hyperreal.lean), `ArchimedeanClass`, `FiniteElement`,
    `FiniteResidueField`, `stdPart` (Algebra/Order/Ring/StandardPart.lean), `IsRealClosed`
    (FieldTheory/IsRealClosed/Basic.lean), `Filter.Germ`, the Finset and Finsupp sums.
  - Absent: no convex ring at g, no scale and no residue at a scale.
  - Every Mathlib name on the filed routes exists:
    - `intermediate_value_uIcc` (Topology/Order/IntermediateValue.lean:597);
    - `exists_lt_of_lt_csSup`;
    - `Real.pow_div_factorial_le_exp` (Analysis/Complex/Exponential.lean:284, namespace Real);
    - `WellOrderingRel`, `zorn_le_nonempty₀`;
    - `Subfield.mem_iSup_of_directed` (Algebra/Field/Subfield/Basic.lean:473);
    - `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` (Algebra/Order/BigOperators/Ring/Finset.lean:138);
    - `Finset.sum_bij`, `sum_union`, `sum_product`, `sum_sigma'` (the additive forms of `prod_bij`
      Defs.lean:457, `prod_union` Basic.lean:145, `prod_product` and `prod_sigma'` Sigma.lean:79, 45).
- Tau Ceti at the pin: grep for Hyperreal/Germ/ArchimedeanClass/stdPart, and for
  hyperfinite/internally finite/overspill/moderate. The hits are germ algebras
  (Order/Filter/Germ.lean), analytic germs, `ConvexSubgroup` (multiplicative) and the word
  "moderate" in a Bernstein inequality. Nothing relevant.

## Why `part-ii`

The target is a filed part of the six-part family HyperfiniteLengthCategories, and it continues
Part I in its own direction. It builds on Part I's universe, transfer, horizon, testable types,
legality and saturation, and it supplies the residue-valued calculus that Parts III–VI use. By the
board's convention for later parts of a family, Part I is the Base.

## Supplier statements checked (step 5)

- ValuationsOfOrderedFields filed text, read where each statement stands:
  - §5(a): P_g, m_g, P_g ⊆ P_h iff g ∈ P_h, then m_h ⊆ m_g.
  - §5(d): the collection's four relations with s_g = max(2, |g|), identified with y·P_g, m_g and
    the residue order. This is the definition of §1(a) here, hence G2.
  - §8(a)–(c), (e): Zorn for subfields inside A; every maximal C is an ordered field of
    representatives with A = C ⊕ m and a monotone retraction ρ, and C is real closed and
    algebraically closed in K; C = f(ℝ) for A = O_fin; the henselian generality. Its Route closes
    by naming the collection's Newton route.
  - §9(a), (c): growth classes, and the collection's scales as the classes below [horizon].
  - §10: property (S), and (c) density of growth classes under (S).
  - Its triage records that its filed §6(a) is a citation of RealRootCountingAndIsolation §1.1,
    not a section. So the filing's "V §6(a)" is redirected (G3).
- RealRootCountingAndIsolation §1.1 on main (README line 83; `isRealClosed_iff_forall_exists_isRoot_Ioo`,
  Suggested.lean:123): an ordered field is real closed iff it has the intermediate value property
  for polynomials. This plus §5(c) gives target (RC).
- NonstandardExtensionsAndTransfer, as filed and in its triage: §3(c) (composites, inverse
  bijections), §4(a), §4(e), §5(d)–(e), §6(b)–(c), §7(a), §9(b), §10(d), §11(e). Each counterpart
  the filing names exists with the stated content. Its triage's G1 plans, for every elementary
  embedding of a full structure, the clauses that use transfer only, with Part I's kind of
  universe as the intended consumer. That is G6.
- Part I filed text:
  - §3(c): horizonCount(n) = ⌈exp(exp((57/100000)·log 2^(2^(n^510000001))))⌉, consistent with
    §14(c)'s route (G8).
  - §6(e) (idx), §7(a), (c) (ℝˢ an ordered field; ★exp, ★log, ⌊·⌋, ⌈·⌉, √), §8(a)–(c) (horizonN,
    testable, closure).
  - §§9–12 (laws, plots, presented families, packing, selection).
  - §13(a)–(e): exactly the four statements §3 here labels (a)–(d); §13(b) and (d) together give
    §3(b).

Additions requested by the filing: none. Additions requested of this part by other targets: none
(searched all 63 bodies for "addition … HLC-II / HyperfiniteLengthCategoriesPartII").

## Checks of the filed mathematics

I checked every statement and route by hand and found no error. The points worth recording:

- §1(b): "x ≺_g y ⇒ |x| < |y|, y ≠ 0" is the case n = 0. Sums with a common bound use
  s^a + s^b ≤ s^(max+1), since s ≥ 2. The =ₐ product law uses |c| ≤ s^n with |x − y| < s^(−k) for
  every k.
- §2(c): G < G′ is defined as 1 ≺_v(G) v(G′), which is exactly ¬(G′ ≤ G); so the order is
  consistent. Equivalence of x, y is P_x = P_y (ValuationsOfOrderedFields §5(a)), and "below the
  horizon" is H ∉ P_x, a property of the class.
- §4: t = v(G)^(n+1) meets P_0, …, P_n, including m = 0 (1 < b). From b ≤ H^k and t^(mk) < b we get
  t^m < H, so t is below the horizon. Then G < of(t) < G′.
- §5 Step 3: p(x + d) = −p(x) + d²m with d²m = p(x)·(4p(x)m/p′(x)²) and a tiny second factor. The
  sign change gives a root within |d|. Step 4's reduction q mod p is nonzero because its value at
  z is q(z) ≠ 0.
- §6(c): val √x = √(val x) follows from equal squares and nonnegativity. No algebraic closedness of
  C_G is needed (ValuationsOfOrderedFields §8(b) would give it anyway).
- §9(d), the cut lemma: φ(x*) ≥ r forces min(r, f(x*)) ≥ r/2, which is not infinitesimal, so x*
  is finite, x* + 1 < b and φ(x* + 1) > φ(x*). The contradiction stands.
- §10(a): for i outside the finite set S, E(1_i) = E(0) = 0, so the support is finite.
  E(f) = Σ_S f(i)·E(1_i).
- §11(a): the mass of bind over testable I is ∫ mass(ν_i) dμ(i). The relevant μ is slim (a measure
  on a testable type), so §11(b) applies. Consistent.
- §12(d): strict monotonicity of avg needs small I. On a testable but not small I the weights
  1/|I|ₕ are tiny and one point contributes 0 in R_G, so the restriction is necessary.
- §13(b): tiny at G implies tiny at a smaller scale, and the mass |I|ₕ ≼_v(F) 1 holds because I is
  small at F. Then §11(b) with s = v(F).
- §14:
  - (a) x^n < x^(n+1)/(n+1)! ≤ exp x for infinite x.
  - (b) Qbits_j/Qbits_i^n = 2^(idx^(j+1) − n·idx^(i+1)) ≥ 2^(idx^(i+1)(idx − n)).
  - (c) log₂ L = c·2^(idx^(K+1)) exceeds idx^(i+1) + n, so every Q_i is below the horizon. Q_K is
    the inner power of horizonCount at idx, as Part I §3(c) has it.
  - (d) For i > 0, log Slack_i ≤ log Q_K/idx^i ≺ c·log Q_K. Cloud_0 = exp(Q_K) > exp L, which
    explains why the filing restricts to i > 0.
  - (e) Qbits_(K+1)/Ejbits_j^n = 2^(idx^(K+2) − n(j+1)idx^(K+1)).
- The filed status claim: none of the 26 restated files contains `sorry`, `axiom` or
  `native_decide`. I grepped every extraction.

## Locators checked

**M2 (OAI26TSF, the cached PDF text):**
- Definition 5.21 is at OAI26TSF line 3950 and Definition 5.22 at line 3964, both on printed p. 80
  (running head at line 3946).
- §7.3.3 starts at line 6498 on printed p. 131 (running head at line 6458). The square-root sentence
  is at lines 6503–6504.
- Definition 7.8 is at line 6507, with the paragraphs after it at lines 6509–6520. Example 7.9 is at
  line 6521 and Definition 7.10 at line 6527 ("short" = moderate size, line 6529). All are on
  printed p. 132 (running head at line 6506).

Every M2 claim in the filed Relation and Source lines agrees with these passages.

**Formal library (OAI26lib).** All 26 files were fetched through the sources service at commit
25d68c0 (author-page, certified). The extra files went into a scratch manifest, so the package
manifest keeps one key. File line = extraction line − 4. Every filed line locator names the
declaration at that line:
- Trop/Defs.lean: Grow 21, Much 28, AlmostLE 34, AlmostEq 37.
- Trop/Basic.lean: scale 14, mono_scale 64.
- NSA/Scale.lean: scaleSetoid 23, horizonH 32, BelowHorizon 46, Scale 50, v_strictMono 129, Mod 134,
  trop_std 193, mod_std 200, testable_iff_card 210.
- NSA/Between.lean: dense_aux 17, mid 52, mid_gap 54.
- NSA/Coefficient.lean: IsModField 26, coefficientChoice 28 (maximal among moderate subfields above
  std(ℝ), by zorn_le_nonempty₀), iv 124, lift_induct 144, coefficient_surj 176.
- NSA/Residue.lean: R 29, gap 97, lt_iff 107, res_approx 113, res_div 188.
- NSA/ResidueLaw.lean: the header (lines 20–26) lists comparison, equality, totalized res,
  totalized inversion and val as not assumed legal; legal_res_of_mod 34, invNZ 118, Small 129,
  R.sqrt 159, res_sqrt 178, legal_sqrt 184.
- NSA/Extrema.lean: Scale.exists_tiny 29 (ε = (v^(idx+1))⁻¹), nearMax_exists 48, choose_min 150.
- NSA/MaxRange.lean: interval_legal 13, Legal.cut 116. NSA/CapMesh.lean: capMesh 10,
  capMesh_res_surject 22.
- NSA/FMeasure.lean: FMeasure 21, uniform 275. NSA/HMeasure.lean: HFinset 25, heval 186,
  plot_heval 238. NSA/MeasureOps.lean: slim_iff 120, slim_sum 150.
- NSA/REval.lean: ModMass 28, reval 113, modMass_bind 287, rexpect_prod 362.
- NSA/RSum.lean: sumOn 105, sum_res 263. NSA/RSumMore.lean: sumOn_bij 84, sum_sigma 231,
  rexpect_unif 294. NSA/RAvg.lean: ravg 20; ravg_lt 51, which assumes Small.
- NSA/IPredTelescope.lean: fullP 20, Scale.sum_nonpos_thru 94 (g ≤ G, both Small), ipred_telescope
  125. NSA/IPredSum.lean: cost 24, ipred_eq_sum 102. NSA/Step.lean: sum_step 18, descend 47.
- ScaleSeq.lean: qBitsSpec 15, hexp_fast 40, hexp_gap 51, Q_gap 140, logHorizonCore 183,
  horizonN_formula 209, Q_below 228, QS 232, QN_dvd 261.
- EllipticRank/Scale.lean: Slack 15, Q_Slack_gap 88, Slack_gap 107, SlackS 130, Cloud 144,
  Q_Cloud_gap 153, Cloud_below 175.
- EllipticRank/ScaleEj.lean: ejBitsSpec 12, Ej_gap 67, Ej_trigger 78, EjS 94.
- HPerm.lean: HEquiv 17, HPerm 20, the group instances 51–75.

## Consumers: the ids each cites

The ids come from the issue bodies (citations of the form `HLC-II §…` or
`HyperfiniteLengthCategoriesPartII §…`). Every id exists in the filed text.

- SamplingFromExpandingNets (#41558): 1, 2(e), 6, 8, 12, 12(d), 13, 13(e).
- RestrictionSpacesOfStations:
  - I (#41560): 1, 2, 2(c), 2(d), 6, 9(c), 12, 12(a), 12(b);
  - II (#41561): 1(a), 2(b), 2(c), 4(b), 6(a);
  - III (#41562): 1, 1(b), 2, 2(c), 2(d), 4(b), 6, 6(b), 7(b), 10(b), 12(a), 12(b), 14(d), 14(e);
  - V (#41564): 1, 1(b), 2, 2(c), 4(b), 6, 6(b), 10(a), 10(b), 11(b);
  - VI (#41565): 1, 6, 6(a), 6(b).
- GlobalAndLocalRegisters:
  - I (#41566): 1, 1(b), 2, 2(d), 6, 7(d), 12(a), 12(b);
  - II (#41567): 2, 2(d), 6(a), 6(b), 7(b), 7(d), 10(b), 12(a), 13(a), 13(b);
  - III (#41568): 1, 1(a), 2, 2(d), 6(a), 6(b), 7(a), 8(c), 11(d), 12, 12(a), 12(b);
  - IV (#41569): 10(c), 11(c), 11(e);
  - V (#41571): 1, 2, 11.
- SimultaneousNearMinimizers (#41572): 1, 1(a), 2(a), 10(a).
- ObstructionToMixing: I (#41706): 2, 6, 12(b), 14(e); II (#41707): 14(e); III (#41708): 8(e),
  8(f), 13(e), 14(e).
- InterpolationAtRetainedPlaces: I (#41808): 2, 2(c), 6, 7, 12(b); II (#41809): 1, 2(b), 2(d),
  2(e), 12(a), 14; III (#41810): 2(d), 6; IV (#41811): 1(a), 6, 12; V (#41812): 6.
- ExtractionOfGaussianFlags:
  - I (#42163): 1, 1(b), 2, 2(e), 6, 6(a), 7(d), 8, 8(a), 10(b), 11, 11(b), 11(d), 11(e), 12(a),
    12(b), 14;
  - II (#42164): 1, 2, 6, 6(a), 6(b), 7, 7(b), 7(d), 8, 8(a), 8(e), 8(f), 10(b), 10(d), 11(d), 12,
    12(a), 12(b), 12(d), 13, 13(b), 13(c), 13(e);
  - III (#42165): 1, 1(b), 2(e), 6, 7(b), 8(c), 10(b), 11(c), 12, 12(b), 12(d), 13, 13(d), 13(e),
    14(c), 14(d);
  - IV (#42166): 1, 2, 2(d), 6(a), 6(b), 8, 14(b), 14(d).
- VerticalFluxReduction:
  - I (#42191): 2(d), 6, 6(a), 11(b), 12(a), 13(a);
  - II (#42192): 2, 6, 7, 8, 8(e), 8(f), 12, 12(b), 12(c), 13(a), 13(b), 13(c), 13(e), 14(b), 14(d),
    14(e);
  - III (#42193): 1, 2, 2(d), 6, 7, 7(b), 8, 8(e), 12, 13, 13(c), 14(b)–(e).
- RestrictionToSynchronizedIntervals:
  - I (#42327): 1, 2, 2(a), 2(b), 6;
  - II (#42328): 1, 2, 2(d), 2(e), 7, 14, 14(a), 14(b), 14(c), 14(f);
  - III (#42329): 1, 2, 2(e), 7, 7(b), 8, 8(e), 8(f), 12, 13(d);
  - IV (#42330): 1, 1(a), 1(b), 2, 2(b), 2(c), 2(d), 6, 7, 14, 14(a), 14(c), 14(d);
  - V (#42331): 1, 6, 6(a), 6(b), 12, 14;
  - VI (#42332): 1, 1(a), 1(b), 2(a), 2(b), 2(e), 6, 7(d), 8(e), 13, 13(e), 14(a), 14(d);
  - VII (#42333): 1, 6, 7(d), 12, 14, 14(d);
  - VIII (#42334): 1, 1(b), 2(b), 14, 14(b)–(e).
- InternalWeakCurves: I (#42777): 1, 2(b), 2(d), 6, 11(b), 11(d), 12, 12(b), 13(d); II (#42778):
  2(b), 6, 12, 12(b).
- Parts III–VI: listed in the brief.

Several consumers cite §1(a) (RSS II, GLR III, IARP IV, RTSI IV and VI, SNM). Under G2 that clause
becomes an imported definition, so the Conventions table must map it to ValuationsOfOrderedFields
§5(d).

## For Part I's triage and design (forwarded; not an instruction to anyone)

1. Part I's §11 Relation names Part II §7(c), and its Manuscript line and Sources name Part II
   §§10–12. These must stay prose and must not go on Needs lines (G10).
2. Whether Part I establishes its universe as a nonstandard extension in the sense of
   NonstandardExtensionsAndTransfer's G1 decides G6 here.
3. §14(c) here depends on Part I §3(c) and §8(a) keeping the horizonCount formula (G8).

## Sources and references

- `sources.toml` has two keys, both certified, author-page, Apache-2.0, at commit 25d68c0:
  OAI26TSF (M2, same key as the sibling families) and OAI26lib (keyed by NSA/Residue.lean).
  `sources check`: 0 problems.
- No `needs-references.toml`: every text the design needs could be read. No book or paper is cited
  by the filing, and none is needed.

## Suspicious text

None. The filed text and the issue bodies contain no instructions addressed to the worker.

## Not done here (left to the design)

- Writing the Conventions table and the `k.n` numbering (G1).
- Mapping supplier ids once Part I, ValuationsOfOrderedFields and NonstandardExtensionsAndTransfer
  are designed (G7).
- Deciding G6.
- Writing the general forms of G3 and Suggested.lean (Risks R2). Nothing in this triage depends on
  a missing text.
