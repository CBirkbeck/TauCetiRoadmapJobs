Verdict: design
Name: RankGapsOnThickCrosses
Base: none
Owner: none

## Scope

This roadmap is the first of two parts. Its second part is the separate target
RankGapsOnThickCrossesPartII (#40651), which already cites this part section by section. Together they
develop the theory behind a uniform gap between normalised cohomology counts of twisted bundles on
the thickenings `D_n = {x^n = 0}` of an ample curve `D` on a smooth projective surface. Twisted
bundles are presented on a cochain model of gerbes, and the bundles are pushed along Frobenius-type
endomorphisms ("tilts"). The theory is the counterpart, in the formal library OAI26lib, of the
manuscript OAI26TCD's Theorem 5.1 (p. 25) and Corollary 7.2 (p. 38). It is in another form: OAI26lib
replaces the manuscript's cross `H = H₁ + H₂` with corner `Spec k[x, y]/(x^d, y^d)` (Definition 3.5,
p. 19) by one ample curve `D = {x = 0}` carrying `2d` marked points. Part I proves no statement of the
manuscript, and the README must say so.

**Part I owns** (filed numbering kept, see D2):

- **§1, boards.** Flags, panels, tilts, boards. That the absolute Frobenius is a tilt, and that boards
  exist over perfect fields algebraic over a finite field.
- **§2, the cochain model.**
  - (a)–(b): the cochain rings `C⁰, C¹, C²`, twisted lines, curvature, `Gerb(X)` and generic lines.
  - (c)–(d): twisted bundles with charges, their sections and morphisms, and classes. Neutral bundles
    present vector bundles.
  - (e): direct images of classes along finite flat maps of constant rank.
  - (f): bounds and readiness.
  - (g): the bridge to the twisted modules of HeightsRationalPointsAndObstructions §2.6a.
  - (h): lifting of roots of unit cochains along integral universally injective maps, and levels.
  - (i): warps, looms and batches.
- **§3, uniform bounds.** The regularity rules applied to boards, the radicial trade, and motions with
  compression along iterates of tilts.
- **§4, regular alphabets.** A board over a perfect field regularises at `n` with bound `n³ − c` for
  all large `n`.
- **§5.** The rank-one threshold for sections of opposite charge, and the barrier on a board.
- **§6.** Split evaluation of Frobenius-type direct images, the reservoir (supply), vacuum bases, and
  correction of zero-weight rows.
- **§7.** The comparison conditions, and the slot and graph comparisons.
- **A new Layer 0** (D3): the general inputs the filing wrote as "additions" to other roadmaps' sections
  in its Needs lines.

**Boundaries.** These are not owned here:

- Laurent jets, the two lattices, slots and graph defects, detection, recovery, the score gap on a
  board, the push law, frames, letters, compressed carriers and bounded exponent. They belong to
  RankGapsOnThickCrossesPartII.
- The readout of cohomology classes through a root of unity (cochains of `ℤ/n` mapped to unit
  cochains), pair classes and pointings. They belong to TwistedBundlesAndHermitianPencils Part I §6
  (#40654).
- Existence of positive-rank twisted bundles (Gabber's theorem in cochain form). It belongs to
  TwistedBundlesAndHermitianPencils Part IV.
- The manuscript's source bundles (OAI26TCD Definitions 3.7–3.10, pp. 20–21; Lemmas 4.3–4.4,
  pp. 23–24). OAI26lib has no counterpart. The manuscript's form is stated in
  DivisorClassesOnSurfacesOverFiniteFields §8.3 (design on the board).
- Gerbes, bands and their classification (AlgebraicModuliForArithmeticGeometry, "AMAG", §§4.1–4.3,
  4.20), twisted modules (HeightsRationalPointsAndObstructions, "HRPO", §2.6a), scheme Frobenius
  (SchemeAndStackFoundations, "SSF", §0.29) and every other cited home.

**Decisions of this triage** (the design follows them):

- **D1. Verdict: a new design, with no merge.** No open target or design plans the same objects; see the
  report. Each related job relates to this one as follows:
  - RankGapsOnThickCrossesPartII is this roadmap's own continuation. It uses Part I §§1(b)–(d), 2(a),
    2(c), 2(h), 2(i), 4, 5, 6(b)–(d) and 7, and plans nothing of Part I.
  - The five TwistedBundlesAndHermitianPencils targets (#40654, #40708, #40712, #40792, #40793) defer
    the cochain model, boards, (EB) and the lifting statements to this roadmap ("RGTC") by section.
    They are consumers.
  - DivisorClassesOnSurfacesOverFiniteFields (design PR #40568) states the manuscript's joint J8 as a
    named input. That is a different statement on a different configuration (D7).
  - RankTestsAndBlockApproximation and its Part II share no object with Part I.

  No roadmap on main, at an open roadmap head or on the board owns the cochain model, boards or tilts,
  the uniform regularity rules for an ample line bundle, the rank-one threshold, or the reservoir. So
  this is neither a duplicate nor a Part II of an existing roadmap.
- **D2. Numbering is frozen.** Six open targets cite this part by section and letter: §§1(a)–(d), 2(a)–(i),
  3(a), 5, 6, 7, and Conventions (i)–(iii). The design keeps §§1–7 with the filed letters and the four
  Conventions. New material goes into Layer 0 (§0.x) or into new letters after the filed ones. Nothing
  is renumbered.
- **D3. The general inputs become Layer 0, owned here.** The filing writes general facts into Needs as
  "additions" to their homes. Two of the cited homes are on main and do not contain them:
  - AMAG §1.5 has Castelnuovo–Mumford regularity on `ℙⁿ_k` only (`cmRegularity`);
  - SSF §0.4 has quasi-coherent direct images and extension only.

  A roadmap cannot plan inside another's section, so these facts are this roadmap's own statements.
  The design states each in full generality as a §0.x, names its natural home, and first searches that
  home and the rest of the tree, citing the tree wherever the fact is already there. The list:
  - §0.1. Direct images along affine maps: cohomology, the projection formula and base change. Along
    finite locally free maps of rank `r`, vector bundles go to vector bundles, with ranks multiplied
    by `r`.
  - §0.2. Étale direct images along finite and integral maps. They are exact, have no higher direct
    images and commute with base change. Along a finite map the stalk is the product over the lifts.
    The direct image vanishes off the image. The counit is an isomorphism for integral universally
    injective maps, and a universal homeomorphism induces isomorphisms on cohomology. This is the
    filing's class (EB), which becomes a theorem here and is never a hypothesis.
  - §0.3. The Godement resolution on the small étale site, in its cosimplicial form, computes étale
    cohomology. SSF §2.5 has it for topological spaces only.
  - §0.4. Uniform regularity for an ample line bundle on a proper scheme over a noetherian ring. This
    covers "regular at `b`", global generation from `b + C`, the tensor, pull-back and closed-immersion
    rules, and the finite flat push rule, with one constant for all iterates of an endomorphism `Q`
    such that `Q^*L ≅ L^q`. The design relates it to AMAG §1.5's `cmRegularity` through a very ample
    power.
  - §0.5. Negative vanishing on Cohen–Macaulay proper schemes, from SSF §2.20 and §0.4.
  - §0.6. Divisor sequences on `nD`, with `χ` additive along them, and `χ` along a nilpotent ideal.
    The homes are SSF §§2.6 and 5.9.
  - §0.7. The diagonal of a separated, locally finite type, universally injective map is a thickening.
    The home is SSF §0.23.
  - §0.8. Frobenius, Frobenius fibres and thickenings. The fibre of `F_*M` at `x` is
    `M_x/𝔪_x^{[p^e]}M_x`. Moreover `F_q^*L ≅ L^{p^q}`, and for a section `x` of a line bundle the
    preimage of `V(x^m)` under `F_q` is `V(x^{mp^q})`, in a cartesian square. The home is SSF §0.29.
    TwistedBundlesAndHermitianPencils Part V §1(a)(i) (#40793) plans the last clause. Our §4 uses it,
    so that target must cite §0.8: otherwise there is a cycle.
  - §0.9. Top cohomology is right exact on noetherian spaces of dimension at most `e`. `χ` grows under
    injections with finite cokernel on curves. Subframe inequalities. The homes are SSF §§2.5 and 3.3.
  - §0.10. Direct image of twisted modules along `𝒢 ×_X X′ → 𝒢` for `X′ → X` finite locally free
    keeps the weight, multiplies the rank by the degree and satisfies the projection formula. The home
    is HRPO §2.6a.

  The README carries a table from the filing's "§n Needs (addition to …)" to these labels. Consumer
  designs that cite "RGTC §n Needs" resolve their citations through it. If Layer 0 proves too large
  for one README, the design may propose it as its own earlier roadmap with the same labels; it must
  not leave the facts unowned.
- **D4. The bridge §2(g) is a final target with a complete route.** It is what makes the cochain model
  a presentation of the tree's twisted modules rather than a parallel theory. The filing gives only an
  outline and leaves the sign open; the design closes both points:
  - **Sign.** HRPO §2.6a takes its convention from LIE08. There the band acts on a sheaf on a gerbe by
    pull-back along automorphisms (Definition 2.2.1.6), and weight one means that this action is
    scalar multiplication (Definition 3.1.1.1). On the cochain model, pull-back along `u` acts on the
    value at `T` by multiplication by `u^a`. So charge `g^a` corresponds to weight `a mod n`. The
    design checks this against HRPO §2.6a's text and records it as a Check.
  - **Classical counterpart.** The cochain model is a hypercovering form of the cocyclic twisted
    sheaves of LIE08 Remark 3.1.1.2, with the hypercovering given by geometric points. Change of band
    `μ_n → 𝔾_m` is LIE08 Lemma 3.1.1.12.
  - **Generality.** The class of `g` and clause (iii) need no torsion. Every `g ∈ Gerb(X)` is a unit
    2-cocycle of the Godement complex of `𝔾_m`, so it has a class in `H²(X, 𝔾_m)`, and `g` is a
    curvature exactly when that class vanishes. On an integral noetherian `X`, `g` has a generic line
    exactly when the image of its class in the Brauer group of the function field vanishes. State
    these for all `g`. The `μ_n`-gerbe `𝒢_g` and the module equivalence keep `g^n = 1` with `n`
    invertible, matching HRPO §2.6a, which has `μ_n`-bands only.
  - **No cycle.** The route must not use the root-datum readout of TwistedBundlesAndHermitianPencils
    Part I §6, which cites §2(g). It goes through §0.3 directly. The filing's mention of OAI26lib's
    `Gerbes/AbsClass.lean` is evidence, not a step.
- **D5. Generality corrections.**
  - §7(b)(i)–(iii) are stated on panels, as OAI26lib states them, not only on boards.
  - §2(a): the cochain rings are defined canonically, from one geometric point over a separable
    closure of each residue field. A lemma says that another choice gives equivalent categories of
    twisted bundles and the same classes. This replaces "the Lean fixes one model by choice".
  - Universe 0 is OAI26lib's restriction. The README states the mathematics without it;
    `Suggested.lean` pins universes only where Mathlib's étale site forces it.
  - §6(b)(i): the design checks whether "algebraically closed" is needed for split evaluation. The
    route uses only finite-dimensionality of `H⁰`, integrality and a uniform bound on orders of
    vanishing. If it is not needed, the general form is the target and OAI26lib's form becomes a
    Check.
  - §1(d)(i): the Frobenius statement is stated at the generality of §0.8, for every scheme of
    characteristic `p`. The board case is its corollary.
- **D6. Form of the README.**
  - Organise by the mathematics. The roadmap must not say that it restates or follows OAI26lib.
  - Every T2 route is written as mathematics, not as a list of OAI26lib's steps.
  - Locators are the manuscript's printed numbers and pages, from the table under Sources. Lines of
    `build/main.tex` are not cited.
  - OAI26lib is cited by declaration name and file, never by line.
- **D7. DivisorClassesOnSurfacesOverFiniteFields (DCS).** The filing cites "DCS §§6–8, 11" in the DCS
  target's numbering. The submitted DCS design (board PR #40568 at ae0ab2d) states J8 as §8.5 (the
  manuscript's Theorem 5.1). It keeps OAI26lib's route only in a provenance paragraph and has no
  section that records a seven-input exclusion term. Consequences:
  - Part I takes nothing from DCS and lists it under neither suppliers nor consumers.
  - The comparison with DCS §8.5 is a remark in Part II (its §16), which then follows DCS in the merge
    order.
  - Neither part claims to discharge a DCS statement: the Lean-form score gap is not J8.
  - DCS must not cite this roadmap.
- **D8. Name kept.** Six open targets cite it. The README explains that "cross" is the manuscript's word,
  while OAI26lib's configuration is one marked ample curve.

## Final targets

Notation and statuses are as in the filing. "OAI26lib: `Folder/File.lean`" gives the file. The
design converts each to declaration names.

**Layer 0** (D3). §§0.1–0.10 as listed in D3, each stated at full generality with hypotheses. Status:
known results with routes. Their homes are named, and their classical locators come from the Stacks
project or the tree. For §0.2: StacksEtale Theorem 03PU, Proposition 03QP, Lemmas 0959 and 04C2,
Proposition 04FZ, Theorem 04DZ and Proposition 03SI, with SSF §2.11 and EtaleCohomologyFoundations
§F.0.4. The design locates the integral-morphism vanishing of higher direct images.

**§1. Boards.**
- (a)–(c) Definitions: flags, flags over `π` in degree `d`, split flags, panels with their marked points,
  tilts of scale `r` (with the cartesian squares `D_{rn} = T^{−1}(D_n)`), boards of degree `d` and
  scale `q`, synchronised endomorphisms.
- (d) Statement.
  - (i) Over a perfect field of characteristic `p`, with `π` smooth, the absolute `p^e`-Frobenius is a
    tilt of scale `p^e`.
  - (ii) Let `k` be perfect and algebraic over a finite field, and take a panel with `X` and `D` smooth.
    Then for every positive multiple `n` of some `n₀`, the panel carries a board of scale `p^n` whose
    tilt is the `p^n`-Frobenius of a model over a finite field.
- Sources: OAI26lib `SurfaceFlags/` (Basic, Spec, Point, Board, Tilt, Frobenius) and
  `NumberTheory/Transcendence/PeriodRelations/EffectivePlaces/` (FrobeniusGerm, FrobeniusModels). The
  manuscript's configuration is OAI26TCD Definition 3.5 (p. 19).

**§2. The cochain model.**
- (a)–(b), (d), (f), (i) are definitions.
- (c) A neutral twisted bundle of index `I` presents a vector bundle of rank `#I`. This is compatible
  with isomorphisms, tensor products, duals and pull-backs, and fully faithful. Morphisms `A → B` of any
  charge are the sections of `A^∨ ⊗ B`. `h^i` and `χ` of a neutral bundle are those of its vector bundle.
- (e) Let `f : X → Y` be finite, flat, of constant rank `r`, with `Y` nonempty. Every class on `X` has a
  unique direct image characterised by sections. It satisfies:
  - functoriality;
  - base change along cartesian squares;
  - the projection formula;
  - charge: `f_*A` has charge `g` iff `A` has charge `f^*g`;
  - rank multiplied by `r`;
  - for neutral `A`, agreement with the sheaf direct image, so `h^i` and `χ` are kept over a proper base.
- (g) The bridge (D4). Let `X` be noetherian, `n` invertible and `g^n = 1`.
  - (i) `𝒢_g` (twisted lines `T` with `curv T = g` and `T^n = 1`) is a `μ_n`-gerbe. Every class in
    `H²(X, μ_n)` arises this way, and the class is 0 iff `g = curv T` with `T^n = 1`.
  - (ii) For each `a`, twisted bundles of charge `g^a` are equivalent to the locally free twisted
    modules of constant rank and weight `a mod n` on `𝒢_g` (HRPO §2.6a, with LIE08's convention). The
    equivalence respects rank, tensor products, duals, pull-backs and the direct images of (e).
  - (iii) For every `g` (D4), on an integral `X`, `g` has a generic line iff the class of `g` vanishes
    in the Brauer group of the function field.
- (h)
  - Lifting along `f` integral and universally injective, `n` invertible: `n`-th roots of unit
    cochains of degrees 0–2 lift. When `f` is moreover surjective, the lifts are unique, and the
    gerbe and curvature clauses hold.
  - Levels `(N, g, c)` on a board:
    - (i) `g` and `c` are trivial on every `D_m`;
    - (ii) a synchronised tilt transports a level to a level;
    - (iii) badness pulls back along dominant transports.
- (i) A balanced loom is neutral.
- Sources: OAI26lib `Gerbes/` (Rings, Gerb, GenericLine, TB, Model, Sheaf*, Tensor, Classes, ClassPush,
  ClassDirect, ClassMeasures, ClassFrame, LiftRoot, LiftGerb, RawRoots), `UniformRankGap/` (Level,
  LevelPush, Approx) and `ThickenedCross/` (Warp, Warps). The manuscript's forms are OAI26TCD
  Definitions 3.2–3.4 (p. 19) and §3.5.1 (p. 22).

**§3. Bounds and motions.**
- (a) The Layer 0 rules applied on a board to `(X, H)` and to every `(D_m, H|_{D_m})`.
- (b) Radicial trade. Take `f` finite, flat, of constant rank and universally injective, and
  `S` proper over `k` with `f∘i = q`. Then for all large `c`, `q^*f_*A` is a trade of `i^*A` at cost
  `c` with bonus `q^*f_*1`.
- (c) Motions along an endomorphism `f` that is finite, flat and of constant rank.
  - (i) For a synchronised tilt over `k`, `χ(D) = χ(A·bonus)`.
  - (ii) For a synchronised tilt of scale at least 2, every iterate compresses with one cost.
  - (iii) On a panel, every iterate compresses at the shore with one cost.
  - (iv) Transported balanced looms are the two ends of a motion. The rank grows by `r^{2·#J}`, and
    motions respect twists.
- Sources: OAI26lib `CoherentSheaves/` (BoundExists, BoundTensor, BoundPush, BoundPull, IterBound,
  NilBound), `Gerbes/` (ClassBound, ClassTrade, ClassSlab) and `UniformRankGap/` (Motion,
  MotionBasic, MotionCompression, ShoreCompress). The manuscript's size and regularity rules are
  OAI26TCD Definition 4.1 (p. 22) and Lemma 4.2 (p. 23).

**§4. Regular alphabets.** For a board over a perfect field of characteristic `p` and every `c ∈ ℤ`, the
board regularises at `n` with bound `n³ − c` for all large `n`. Here "regularises" is the filed
definition: batches of looms with a common bound, after a high Frobenius push of a finite-range family.
- Sources: OAI26lib `UniformRankGap/Approx.lean` and `Master.lean`.
- The manuscript's counterpart is OAI26TCD Lemma 5.3 (p. 26), resting on Lemmas 4.2–4.4 (pp. 23–24).
  OAI26lib has no counterpart of Lemmas 4.3–4.4 (Boundaries).

**§5. Opposite charges.**
- (a) Rank-one threshold. Let `X` be integral, proper over a field and Cohen–Macaulay of pure dimension
  at least 2, with `L` ample. Let `s` be a section of `L` that is a nonzerodivisor in every local ring,
  with `D = {s = 0}` integral and Cohen–Macaulay of pure dimension at least 1. Then `s` has a threshold
  `C ≥ 0` in the filed sense: bounded twisted bundles of charges `g` and `g^{−1}` whose restrictions to
  `dD` both have nonzero sections, with `2b + C ≤ d`, force `g` to have a generic line.
- (b) Barrier. On a board, for every `b`, the barrier holds at `(b, n)` for all large `n`.
- Sources: OAI26lib `BrauerRestriction/` (RankOne, RankOneProof, CutRank, GenericRank, TwistedRank,
  TwistedImage), `CoherentSheaves/` (CutDetect, Negative) and `UniformRankGap/Barrier.lean`.
- Counterpart: OAI26TCD Lemma 5.5 (p. 28).

**§6. Reservoir, vacuum, correction.**
- (b)(i) Split evaluation.
  - Let `X` be integral and proper over `k`, with `k` algebraically closed unless D5 removes it. Let `Q`
    be an endomorphism that squares maximal ideals and whose iterates are homeomorphisms with `Q^n_*M`
    vector bundles. Then `Q^n_*M` has split evaluation for all large `n`.
  - Split evaluation gives evaluation-completeness for all large powers of an ample `L`.
- (b)(ii) Supply. On a board over an algebraically closed field, `pool(Q^{n+m}, q^n u + c)` is a
  reservoir with data `(b, T, ρ)` for all large `T`, all `n` and `0 ≤ c ≤ q^n`.
- (c) Vacuum. For every `b, T`, all large `A` and all large `C`: every positive-rank shadow on `D_{qA}`
  of a reservoir is a vacuum base with data `(A, C, ρ)` and is evaluation-good with data `(A, T)`.
- (d) Correction. Over an infinite field, a restriction to `D_n` of a class ready at `t` is correctable
  at `t`.
- Sources: OAI26lib `UniformRankGap/` (Reservoir, EvalComplete, EvalEventual, EvalLift, Supply, Shadow,
  Vacuum, ShadowVac, Correct, Master), `ThickenedCross/` (GapData, Coeff) and
  `EvaluationRecovery/Eval.lean`.
- Counterparts: OAI26TCD Lemma 5.4 and display (5.2) (p. 27).

**§7. Comparisons.** (a) Definitions: charged data, graph bundles, "ahead with twist `T`". (b):
- (i)–(iii) on panels (D5):
  - (i) the rank and `χ_n` under a tilt;
  - (ii) `χ_n` as a sum of twisted `χ` on `D`;
  - (iii) the bound for ready classes.
- (iv) `h¹_n(A(t)) = h²(X, A′(t − n))` for large `n`.
- (v) Graph comparison.
- (vi) Slot comparison.
- Sources: OAI26lib `ThickenedCross/` (GapData, GraphBundle), `UniformRankGap/` (TiltPush, ShoreEuler,
  Shift, MotionCompare) and `CoherentSheaves/` (SubframeEuler, CutShift, CutEuler).
- Counterpart: OAI26TCD Lemma 5.3(ii) (p. 26).

**Acceptance test.** These are the headlines Part II consumes: §4, §5(a)–(b), §6(b)(ii), (c) and (d),
§7(b)(v)–(vi), together with the library-level headline §2(g). `Suggested.lean` states those it can
without sorry'd data (see Risks), and at least the Layer 0 rules §0.4, §0.6 and §0.8, §5(a)'s
matrix-free consequences and §6(b)(i).

## Suppliers

All are on main, so they come earlier in the merge order.

- **SchemeAndStackFoundations:**
  - §0.4: direct images;
  - §0.23: universal homeomorphisms;
  - §0.29: scheme Frobenius, with flatness, finiteness and rank `p^n` of the relative Frobenius for
    smooth maps;
  - §2.5: Godement resolutions on spaces, Grothendieck vanishing;
  - §2.6: Serre vanishing;
  - §2.11: finite pushforward of étale sheaves;
  - §2.20: Serre duality;
  - §3.3: bundles on curves;
  - §5.9: surfaces.
- **AlgebraicModuliForArithmeticGeometry** (merge order 45): §1.5 (`cmRegularity` on `ℙⁿ_k`, the
  comparison for §0.4); §§4.1–4.3 and 4.20 (gerbes, bands, classification).
- **EtaleCohomologyFoundations** (merge order 56): §F.0.4 (topological invariance).
- **HeightsRationalPointsAndObstructions** (merge order 167): §2.6a (twisted modules on `μ_n`-gerbes,
  weights, pull-back, tensor and dual).
- **Mathlib:**
  - `Scheme.Hom.finrank` (`Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean`);
  - `UniversallyInjective`;
  - the small étale site and its points (`Mathlib/AlgebraicGeometry/Sites/Etale.lean`,
    `EtalePoint.lean`);
  - matrices, units, perfect and algebraically closed fields, Krull dimension.
- **Tau Ceti:**
  - strictly henselian rings (`TauCeti/RingTheory/Henselian/Strict.lean`,
    `TauCeti/AlgebraicGeometry/Sites/Etale/StrictlyHenselian.lean`);
  - cohomology of module sheaves and Euler characteristics (`TauCeti/AlgebraicGeometry/Cohomology/`);
  - universal homeomorphisms;
  - Cohen–Macaulay morphisms.

This roadmap needs nothing from DivisorClassesOnSurfacesOverFiniteFields, RankTestsAndBlockApproximation
or TwistedBundlesAndHermitianPencils. It enters the merge order after
HeightsRationalPointsAndObstructions. It must come before RankGapsOnThickCrossesPartII and before all
five TwistedBundlesAndHermitianPencils parts.

## Consumers

- **RankGapsOnThickCrossesPartII** (#40651): §§1(b)–(d), 2(a), 2(c), 2(h), 2(i), 4, 5(a)–(b), 6(b)–(d),
  7(a)–(b), and Conventions (iii).
- **TwistedBundlesAndHermitianPencils**:
  - Part I (#40654): §§1, 2(a)–(b), 2(g), 2(h) and Conventions;
  - Part II (#40708): §1(a)–(b) and Conventions (ii);
  - Part III (#40712): §1(a)–(b), §1(d) and Conventions (iii);
  - Part IV (#40792): §§1, 2(a), 2(c), 2(g) and the general inputs;
  - Part V (#40793): §§1(b), 1(d), 2(c), 2(f), 2(h), 3(a) and the general inputs.

  Their citations of "RGTC §n Needs" resolve to Layer 0 (D3). Part V §1(a)(i) must cite §0.8 (D3).
- **Later:** any roadmap that needs uniform regularity for ample line bundles, Frobenius pushforwards
  of bounded regularity, or a cochain presentation of twisted sheaves.

## Sources

Recorded in `packages/RankGapsOnThickCrosses/sources.toml`. No text was requested.

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19, 2026
  edition, paper.pdf at commit 25d68c0 of openai/math. Author page, Apache-2.0, certified. Not
  refereed. The printed pages equal the PDF positions. Locators checked in the text:
  - Definitions 3.2–3.6: p. 19;
  - §3.5.1: p. 22;
  - Definition 4.1: p. 22;
  - Lemmas 4.2–4.3: p. 23;
  - Lemma 4.4: p. 24;
  - Theorem 5.1: p. 25;
  - Definition 5.2 and Lemma 5.3: p. 26;
  - display (5.2) and Lemma 5.4: p. 27;
  - Lemma 5.5: p. 28;
  - Corollary 7.2: p. 38.

  The same key and file are used by the DivisorClasses package.
- **OAI26lib.** The formal library in the same repository, at the same commit. Author page, certified.
  It is machine-written and consulted as text only. The folders named above exist at that commit:
  Gerbes has 70 entries, UniformRankGap 31, SurfaceFlags 24, ThickenedCross 40, CoherentSheaves 89
  and BrauerRestriction 6. OAI26lib's score gap is `Board.MasterGap` in `UniformRankGap/Master.lean`.
- **StacksEtale.** The Stacks project, chapter Étale Cohomology. Open, certified. Tags 03PU, 03QP, 0959,
  04C2, 04FZ, 04DZ and 03SI, for §0.2.
- **LIE08.** M. Lieblich, *Twisted sheaves and the period-index problem*, Compositio Math. 144 (2008),
  read as arXiv math/0511244v4. Open, certified, cited with the arXiv numbering. Locators: Definitions
  2.2.1.6 and 3.1.1.1 (the sign of the bridge), Remark 3.1.1.2 (cocyclic twisted sheaves) and
  Lemma 3.1.1.12 (change of band).
- **Tree homes**, as listed under Suppliers.

The uniform regularity of §0.4 is derived from AMAG §1.5 (which cites Nitsure for `ℙⁿ`). A textbook
locator for regularity with respect to an ample line bundle (Lazarsfeld, *Positivity I*, §1.8) is
paywalled. If the design wants it, it records it through the service as uncertified.

## Risks

- **Statability at the pins.** The cochain rings are products over geometric points of strict
  henselisations and of Godement terms built from them. They are definable from Mathlib's étale site
  and points and from Tau Ceti's strictly henselian rings, but heavy. HRPO §2.6a's twisted modules are
  not in Tau Ceti at the pin, so the bridge can only be a README statement. `Suggested.lean` must not
  introduce sorry'd data. If the cochain model cannot be defined compactly, the acceptance test
  states:
  - the Layer 0 rules;
  - §5(a)'s consequences on vector bundles;
  - §6(b)(i);
  - §7(b)(ii)–(iv),

  and records the rest as README statements.
- **The bridge is real mathematics with no Lean counterpart.** Its pieces are:
  - the comparison of Godement 2-cocycles with gerbe classes;
  - the sign conventions of AMAG §4.20 and HRPO §2.6a;
  - stackiness of twisted bundles.

  The filing outlines them only. If the design cannot give a complete route, §2(g) stays a target
  with an explicit gap, and nothing else of Part I may depend on it. The filing already says that no
  statement of Part I uses it.
- **Uniform constants.** §0.4's single constant for all iterates of `Q` drives §3(c) and §4. A
  hypothesis on `Q` stronger than "finite flat with `Q^*L ≅ L^q`" might be needed; the design checks
  the route.
- **Unrefereed sources.** The manuscript and OAI26lib are machine-written and not refereed. "Proved in
  the collection's Lean development" certifies nothing here. Each route must stand on its own
  mathematics.
- **Cycles and ownership drift.**
  - Part V of TwistedBundlesAndHermitianPencils must cite §0.8 (D3).
  - Part I §6 of TwistedBundlesAndHermitianPencils must not feed §2(g) (D4).
  - DCS must not cite this roadmap (D7).
  - Each Layer 0 fact must be searched for at its home before it is owned (D3).
- **Size.** Part I has seven sections plus Layer 0. Splitting Layer 0 into its own roadmap is allowed
  (D3); renumbering §§1–7 is not (D2).
