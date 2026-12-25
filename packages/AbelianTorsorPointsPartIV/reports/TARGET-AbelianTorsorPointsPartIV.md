# Triage report: TARGET-AbelianTorsorPointsPartIV (#45388)

**Verdict: `part-ii`, name AbelianTorsorPointsPartIV, base AbelianTorsorPoints.** The scope is as
filed: Layer 1 (the index bound, §§1–7), Layer 2 (spanning for switches, §§8–17) and the closing
record (§18). Nothing is moved out. The spanning interface's definitions are cited from
SmallSectionsOnAmbientAbelianVarietiesPartIV (C5), and the filed "TateShafarevichFiniteness §4(a)"
is replaced by AmbientAbelianVarietiesPartV (C3). G1–G3 are added beside the filed headlines.

## What I read

- The whole filed text, `packages/AbelianTorsorPointsPartIV/filed.md`: §§1–18, the motivation, the
  sources and the licence.
- The family's briefs:
  - Part I's triage on board main (`packages/AbelianTorsorPoints/target.md` and its report). It is a
    design; minor id = filed §; the Bertini layer moved to SmallSections 4.12(b).
  - Part II's submitted triage, on branch `chris-x23/TARGET-AbelianTorsorPointsPartII`. It is a
    part-ii; the lifting class is 4.11(a) with instance 4.11(c), and it states that Part IV uses
    §11.
- The supplier briefs on board main:
  - AmbientAbelianVarieties I–V;
  - SmallSectionsOnAmbientAbelianVarieties I and II;
  - ArcsAndDiscsOnAmbientAbelianVarieties I;
  - LocalDifferentsThroughEmbeddings I–II;
  - EllipticCurveTorsorPoints I, II and IV;
  - TorsorPointsAndPairingIncrementsForTateShafarevichClasses;
  - IndexBoundsOnSubquotients.
- SmallSectionsOnAmbientAbelianVarietiesPartIV, which has no file on the board checkout. I read its
  issue #45363 and its submitted triage at the head of board PR #45434 (a467e98), both read-only.
- The filed texts of Parts III, V and VI, from issues #45387, #45389 and #45390 (read-only), to find
  which "Part IV" citations name this roadmap.

## Consolidation (step 0)

No merge. By object:

- **SmallSectionsOnAmbientAbelianVarietiesPartIV.** Its filed §9 (its triage's 1.9) defines
  TubeBound, PlainAPI and API, and proves PlainAPI under MetricKit. It says "No instance of the class
  of (c) is in this part's files". Its triage (C5(e)) names this part's §17(b) as the term, in prose.
  - This filing's §8(c) "Tube", §8(d) "(P)" and §17(b) "(S)" restate those definitions as
    hypotheses. Its own paragraph (ii) says they are "that part's".
  - The overlap is in definitions only. The split is clean: the class there, the term here.
  - This target is not narrower than that design. Layer 1 and §§9–17 do not appear there.
  - Hence C5: cite, never restate.
- **AmbientAbelianVarietiesPartV.** Its brief (board main) owns twists, centres, killed, r-hard, (N)
  (its 1.2(a)–(d)) and ambient simplicity (3.10(e)). It has no index bound and no stabilizer
  statement: I grepped its target and filed text for "stabili", with no hit. Its G2 (3.10(g)) is the
  ambient form of (A1)(ii). That is a note for its design.
- **EllipticCurveTorsorPointsPartIV.** Its 1.3 (cheap and tight spanning), 3.11 (sparse theorem) and
  3.12 (moving by one conjugation) are the elliptic analogues of 2.8 and 2.14–2.16, on the theta
  model over ℚ (EllipticRank). The family keeps the two developments apart (AmbientAbelianVarietiesPartV
  brief, "No merge"). They are comparisons.
- **TorsorPointsAndPairingIncrementsForTateShafarevichClasses.** I grepped its README and target for
  Proposition 2.4/2.6, Lemma 2.16, conormal, index of a torsor and period–index. There was no hit.
  It owns the period bound, not this.
- **IndexBoundsOnSubquotients I–III.** These are indices of integer-matrix lattices; the only
  "twist" is a twist defect of binomial matrices. They are unrelated.
- **AbelianTorsorPoints III, V, VI.** In #45387 every "Part IV" names SmallSections Part IV, for
  example "SmallSectionsOnAmbientAbelianVarieties Part IV §§7–8, 17(b)". In #45390 the one "Part IV"
  is "ET Part IV §8", that is EllipticCurveTorsorPointsPartIV. Part V (#45389) cites this part's §1,
  §7(b), §13, §15 and §17(b) (Consumers).
- **The other board targets and designs** (FunctionFieldLeadingTerms, CrystalsAndSyntomicWindows,
  AbelianDuality, the RestrictionToSynchronizedIntervals and OptimizationAlongIncreasingPaths
  families, and so on) share no object with this part.

## Is it planned already? (step 1)

- **Roadmaps (main and the 504 open heads).** `roadmaps grep` found the following:
  - `AbelianTorsorPoints`: no match anywhere.
  - Index of a torsor or period–index: only SchemeAndStackFoundations §3.6 (period divides index
    for Picard torsors of curves), GenusOneCurvesAndJacobians (period and index of genus-one
    torsors, its §§4–6, citing that §3.6), RealSurfacePeriodIndex, and Brauer-class period–index in
    QuadraticFormInvariantsPartII and MotivesAndAlgebraicCycles. None bounds an index by the
    degrees of equations of an invariant closed set.
  - Stabilizers with simple or finite and abelian: HeightsRationalPointsAndObstructions §5.2 (main,
    and at #7685 and #8224, unchanged there), and HeightsRationalPointsAndObstructionsPartII (finite
    stabilizers inside Rémond's degree arguments). Neither states the simple case.
  - The spanning interface, tight sections, tube bounds, signatures of linear maps and charted
    functions: only unrelated hits (tubes in Riemannian and symplectic geometry, PressureLaws
    "tubes").
- **`roadmaps overlaps HeightsRationalPointsAndObstructions`.** Four open PRs touch it: #3027,
  #6810 (a pin bump), #7685 and #8224. The last two each add a §2.30 (conflicting with each other).
  No PR drops an id, and none touches §5.2. I diffed the section headings of main against the heads
  of #7685 and #8224.
- **Board.** The board-packages index lists no package under review. No board brief names
  IndexTheory, signatures, cells, DiffCharts, configurations or tightSpan. The id 5.2a of
  HeightsRationalPointsAndObstructions appears in no board package's additions.json. The two that
  add to HeightsRationalPointsAndObstructions, RankGapsOnThickCrosses and
  TwistedBundlesAndHermitianPencilsPartIV, use ids in Layers 0–3 and 7.
- **Tau Ceti (pinned).** AlgebraicGeometry/AbelianVariety and AbelianScheme have no IsSimple and no
  stabilizer. I grepped for "IsSimple", "simple", "stabil" and "translat" there; the hits are only
  the translation decomposition of morphisms (Hom/Translation.lean).
- **Mathlib (pinned).** It has nothing on abelian varieties. For the linear algebra of Layer 1 it has:
  - `Matrix.det_updateCol_sum` (LinearAlgebra/Matrix/Determinant/Basic.lean, line 463);
  - `RingHom.map_det` (line 320);
  - `Subspace.biUnion_ne_univ_of_top_notMem` (GroupTheory/CosetCover.lean, line 398): a vector
    space over an infinite division ring is not a finite union of proper subspaces;
  - `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` (Algebra/Module/Submodule/Union.lean);
  - `Nat.Primes`.

  None states signatures, charted functions or cells.

So nothing owns the target. The definitions of §8(c)–(d) and the recalled (S) are owned by
SmallSections IV (C5); the twist notions by AmbientAbelianVarietiesPartV (C3).

## New roadmap or Part II (step 2)

It is a Part II, of AbelianTorsorPoints, as in the family: Part II's triage is part-ii on the same
base. It continues the family in its direction. It takes Part II's lifting class (and, through its
instance, Part I's PacketKit), and supplies Part V. It continues none of its other suppliers'
directions.

## Generality (step 3)

- **G1 (1.7(c)).** The filed headline needs K to be a number field only for (N). The Lean's `small`
  (Seed/Index/Small.lean) holds for any K ∈ Amb. With 1.7(a) and a translation by u it gives a
  K-stable finite set of size < (d + 2)^C in u + S: the zero-cycle form of the index bound. This is
  the general statement, and the headline is G1 followed by (N).
- **G2 (2.17(c)).** I traced where "two tubes" enters: the 2·j^g forms in §16, the factor 2 in §9(b)
  (m·e·2(m·e)^g/r) and the field of τ in §15. Each generalises to a finite set Θ of D-torsion points
  rational over K:
  - §15: [E : ℚ] ≤ D^(2g·#Θ)[F : ℚ], since the orbit of the tuple lies in X[D]^Θ; then
    C₀ = 2g·N + [F : ℚ] + I.
  - §9(b): N e^(g+1) P m^(g+1)/r ≤ 2N e^(g+1) a^g E L, giving the constant
    B + 2N e^(g+1) a^g E + E + g + 3. With N = 2 this is the filed constant.
  - §12 and §14: g fixing all of Θ.
  - §§13, 16 (per centre) and 17: unchanged.
- **G3 (2.17(d)).** The closed form of the class API. Its status inherits T2 from
  AmbientAbelianVarietiesPartIII 2.6(e) and AmbientAbelianVarietiesPartIV 2.7(a), as in
  SmallSections IV's G4.
- **Not taken.**
  - M2's Proposition 2.6 is explicit and is proved by projective conormals, which neither the Lean
    nor the libraries have, and no consumer needs it (Risks R4).
  - The idle hypothesis g_X > 0 in (S) is implied by simplicity under TorusKit
    (AmbientAbelianVarietiesPartIV 2.6(b): g > 0 iff X ≠ {0}). That is a remark, not a target.

## Hand check of the routes

I checked these by hand and found no error:
- §1 Check (d = 0);
- §3(b), the elimination of values; §3(c);
- §4(b)–(d);
- §5(a), (c), (d), with the identity x′ − s′ = g·(x − s);
- §6(a), all three inequalities, and its Check (B = 5, C = 7, D = 32, 33 < 128); §6(b), the LowDeg
  degree count #I·ck ≤ (cd + 1)^n·c·(cd);
- §7(b) and its Check;
- §9(a), the cost inequality log[K : ℚ] + 1 + log 2 ≤ adelicCost K; §9(b), the constant and its
  Check (C = 4, total 3);
- §10(d);
- §11(c), (1 + 2x)² ≤ 4(1 + x)²; §11(d);
- §12(a), g·back_g(x) = x + shift_g;
- §14 step (5), coefficients 4 + 4 + 1 + 4 + 8 = 21;
- §15, the β-power bound and conditions (1)–(4) for the field E, with
  back_h(g∗(u + x) − u) = back_(g⁻¹h)(x);
- §16, the match of its condition with §9(b);
- §17(a), d = ⌊L/(2r)⌋ with 2rd ≤ L ≤ 4rd, and the budget (B + R + P₀)·L; §17(b),
  C = C₀ + n′ + 1.

The class statements read in the Lean agree with the filing:
- IndexTheory (Interface.lean): K a number field; ¬ Hard([K : ℚ]·(d + 2)^C).
- Config (SpanConfig.lean): all eleven filed conditions.
- API (SpanAPI.lean): the list of hypotheses of (S), with C ∈ ℕ and 1 ≤ C.
- `api` (Span.lean): exactly the seven class arguments NNData, MetricKit, Pads, TorusKit, NNTheory,
  Mark.Lifting and IndexTheory, and C = C₀ + n + 1.

## Suppliers and the addition (step 5)

- The supplier ids (C4) come from each supplier's brief on board main. SmallSections IV's ids come
  from its submitted triage (C1 there: Layer 1 = 1.1–1.9).
- One filed citation is wrong: "TateShafarevichFiniteness §4(a)" does not exist on main (sections
  1.1–3.5). AmbientAbelianVarietiesPartV's brief (C2 there) and SmallSections IV's brief (C4 there)
  found the same; C3 remaps it.
- The filed "LocalDifferentsThroughEmbeddings §8(b)" (the instance) is that design's 3.8(g), its G1.
- **(A1).** Searched as in step 1. HeightsRationalPointsAndObstructions §5.2 (main) states, over a
  perfect field, that B = Stab(X)_red⁰ is abelian and that X = q⁻¹Y with Y of finite full stabilizer.
  (A1)(i) follows from this once A is simple (A6.4 gives B ∈ {0, A}, and A is excluded). But §5.2
  never takes A simple. Clauses (ii) and (iii) are stated nowhere. So the whole statement is recorded
  as the addition, with its route citing §5.2, A6.4 and GroupSchemesOverABase §4.6 (main; I read
  that section's statement: identity component open, normal, geometrically irreducible, formation
  commuting with field extension).
- **Cycles.** GroupSchemesOverABase names HeightsRationalPointsAndObstructions once (line 1247), as a
  downstream user of its §6.2. AbelianSchemesAndArithmeticModuli never names it.
  HeightsRationalPointsAndObstructions' Layer 5 Dependencies already list
  AbelianSchemesAndArithmeticModuli A6.3–A6.5. So no cycle.

## Sources (step 6)

- **OAI26lib** (author-page, vouched with authors "OpenAI"; certified). Fetched with the manifest:
  Seed/Index/Interface.lean (sha256 2f98b2f…). Fetched without the manifest at the same commit
  25d68c071b48: the other 17 restated files and SpanAPI.lean. Extraction line = file line + 4. Every
  filed locator lands on its declarations (file lines):
  - Interface 13–21: IndexTheory 13 (OAI26lib line 17).
  - Linear 28–86: signature 28, minor 32, mem_signature 37, exists_coeff 44, signature_subset 66,
    minor_update 83.
  - Range 30–153: value_count 30, Spans 69, Cut 77, Charted 81, extends_product 87, finite_range 121,
    ncard_le 132.
  - Cells 33–105: LowDegree 33, cut_signature 42, finite_kernels 63, exists_small_cell 91.
  - Translates 37–128: finite_stabilizer 37, DiffCharts 63, translate 72, finite_fiber 78,
    signature_fixed 110.
  - Small 24–105: diff_charts 24, low_degree 36, bounds 49, small 75.
  - Index 11–34: spans 11, indexTheory 19.
  - SpanConfig 22–100: Config 22, back 54, threshold 57, shift 60, j 73, target 74, InTube 79,
    Tight 83, tight_iff 87, tightSpan 95, tightSpan_le 98.
  - SpanAPI 15–42: TubeBound 15, PlainAPI 21, API 28.
  - SpanEntropy 33–142: entropy 33, entropy_cost 112.
  - SpanPair 26–72: pairMove 26 to fee_pair_le 57.
  - SpanField 24–95: field 24 to shift_height 85.
  - SpanTube 25–101: shift_zero 25 to Tight.gal_bound 88.
  - SpanTrace 24–85: Tight.descend 65.
  - SpanMove 37–107: move 81.
  - SpanIndex 30–106: base_free 54.
  - SpanSparse 22–96: eventually_primes 22, sparse 45.
  - SpanFinish 29–106: finish 83.
  - Span 11–46: api 11.

  No file has `sorry`, `admit` or an axiom.
- **OAI26TSF** (author-page; same sha256 37b8295… as the family). Witnesses, with printed pages
  equal to positions:
  - Proposition 2.4: OAI26TSF line 858, p. 18 (running head at line 844).
  - §2.1: line 895. Definition 2.5: line 900. Proposition 2.6: line 905. All on p. 19 (running head
    at line 892).
  - The index bound used in §2.6: line 1630, p. 33.
  - Definition 2.15: line 1647. Lemma 2.16: line 1658. Both on p. 34 (running head at line 1641).
  - The Koszul step of the proof: line 1700, p. 35 (running head at line 1691).

  The filed §18 summary of Proposition 2.6 and Lemma 2.16 agrees with these places.
- `sources check packages/AbelianTorsorPointsPartIV/sources.toml`: 0 problems. No
  needs-references.toml was written; every fetch succeeded.

## Suspicious text

None. The filed text and the issues are mathematics and bibliography. The README of the source
repository (summarised in the filing's licence field) is descriptive. Nothing asks to run anything or
to change how the job works.

## For the worker

1. Tell DESIGN-AmbientAbelianVarietiesPartV (#45417) that its 3.10(g) route can cite
   HeightsRationalPointsAndObstructions (A1)(ii) once ported. The addition is recorded here.
2. Tell the SmallSectionsOnAmbientAbelianVarietiesPartIV design (its triage is #45434) that its
   class API's term is this part's 2.17(b), with its ids 1.1, 1.4, 1.8(b) and 1.9(a)–(d) cited here.
   If those ids change, this brief follows them.
3. Tell the AbelianTorsorPointsPartV triage to cite this part at 1.1, 1.7(b), 2.13, 2.15 and
   2.17(b), and the class API at SmallSectionsOnAmbientAbelianVarietiesPartIV 1.9(c).
4. Merge order: after the suppliers listed in C8, and before AbelianTorsorPointsPartV.
