# Triage report: TARGET-ActivationOfProjectedProductsPartII (board issue #41536)

**Verdict: `part-ii`**, name `ActivationOfProjectedProductsPartII`, base `ActivationOfProjectedProducts`.
The brief for the design is `packages/ActivationOfProjectedProductsPartII/target.md`.

## What I read

- The filed text, whole (`packages/ActivationOfProjectedProductsPartII/filed.md`): §§1–17, "Why it
  matters", sources and licence.
- The sibling parts of this family, read from their board issues: Part I #41530, Part III #41537,
  Part IV #41538, Part V #41539. None has a file on the board yet. I tabulated every citation of
  "Part II §…" in them. In Part IV, "Part II §§1–5, 9–11" is PressureLawsAndTaggedPacketsPartII,
  not this part; I checked the context.
- The other families that cite this part, from their board issues:
  - SimultaneousArithmeticRealization I–V (#41546, #41548–#41551);
  - SimultaneousFeasibilityOfPrices I–IV (#41540–#41543);
  - ObstructionToMixing I–III (#41706–#41708);
  - InterpolationAtRetainedPlaces I–V (#41808–#41812);
  - GlobalAndLocalRegisters (#41566–#41571);
  - SamplingFromExpandingNets (#41558, #41559) and SimultaneousNearMinimizers (#41572).
- Board triage files of the suppliers:
  - PressureLawsAndTaggedPacketsPartII, `packages/PressureLawsAndTaggedPacketsPartII/target.md`;
  - PressureLawsAndTaggedPacketsPartIV, `packages/PressureLawsAndTaggedPacketsPartIV/target.md`
    and its `filed.md` §§2, 3(c), 10, 11;
  - ArithmeticTensorProductFormulaPartX, `packages/ArithmeticTensorProductFormulaPartX/target.md`
    and its filed §5;
  - plus the triages of PL Parts III, V, VIII, XI, XII and ATPF IV, for their mentions of this
    family.
- At their pull-request heads, via `roadmaps show`:
  - PressureLawsAndTaggedPackets (#7656), sections 1.1, 1.6–1.9, 2.1 and Conventions;
  - ArithmeticTensorProductFormula (#7719), 1.1 and 1.3.
- On main:
  - ConvexAnalysisAndDuality 1.3, 1.4 and 2.4;
  - TensorProductCombinatorics 1.3;
  - ScatteringDiagrams around its Minkowski–Weyl item;
  - TuttePolynomialAndArrangements 3.1.
- Tau Ceti at the pin, in `Geometry/Convex/Cone/`: MinkowskiWeyl, FiniteGeneration, Farkas,
  Alternative, Slice, Chamber and ClosedChamber. Also
  `Analysis/Convex/Polyhedron/SignCell/Basic.lean` and
  `Geometry/Convex/PolyhedralComplex/AmbientSubdivision.lean`.
- Mathlib at the pin: the five names the filing cites, and `Submodule.FG.map`.

## Searches

- `roadmaps grep` on main and the 444 open heads:
  - `fourier.?motzkin`: TensorProductCombinatorics 1.3 (rational adapter), ScatteringDiagrams
    (Minkowski–Weyl by elimination), IntegerHullsAndChvatalGomoryCuts #4685 (points to TPC 1.3),
    LatticePointEnumeration (prose).
  - `angular projection|sector type`: only GeometricTopology's covering of the circle, a homonym.
  - `ActivationOfProjectedProducts`: only BooleanCircuitsAndBitArithmetic #7729, naming this
    family as a planned consumer.
  - Arrangement and chamber vocabulary: nothing on cutting a convex body.
- `roadmaps overlaps ConvexAnalysisAndDuality`: #5447 (pin bump) and #7833 (adds a 3.9 tilt
  lemma) change it. Neither touches Layer 1, and no id this part needs is dropped.
- Board: `grep` of every `packages/*/target.md` and `filed.md` for this family's name, for
  `EllipticRank/ANG`, sector types, typed signals and the angular projection. Only
  PressureLawsAndTaggedPacketsPartIV mentions the ANG calculus, to exclude it from its own scope.
- Tau Ceti and Mathlib: `grep` for Motzkin, DualFG, polyhedral cones, sign cells and arrangements.
  - Found: Mathlib `PointedCone.DualFG`; Tau Ceti `PointedCone.fg_iff_dualFG`,
    `Submodule.FG.cone_comap`, `TauCeti.Convex.signCell` and its lemmas, and
    `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`.
  - Not found: elimination with an infinite-dimensional factor, the cut of a convex body by
    hyperplanes, and anything of the sector-type calculus.

## Why `part-ii`, and why no merge or duplicate

- The target is Part II of a five-part family whose Part I (#41530) is a claimed target. It reads
  signals in Part I's letter supply and builds the calculus that Parts III–V and three other
  families use. That is the same direction as Part I, so `part-ii` with Part I as Base, by the
  board's convention for later parts of a family.
- *No merge.* Every open target and design that touches these objects is a consumer. The
  consumers are:
  - this family's Parts III–V;
  - SimultaneousArithmeticRealization I–V, whose Part III restates *other* ANG files (Haze, Shade,
    Dye, Paint, Spill) built on this calculus;
  - ObstructionToMixing I–III, which use §14(e)'s knots by citation;
  - InterpolationAtRetainedPlaces III–V, which use §§2–3 by citation.

  The suppliers are not merges either. PressureLawsAndTaggedPacketsPartIV states in its triage
  that it does not restate `EllipticRank/ANG`, and lists this part as a consumer of its §§1, 2,
  3(a), 10, 11.
- *No duplicate.* No roadmap on main or at an open head states booths, sector types of signals on
  stations, realms, the angular projection, activation problems or the activation inequality.
  The two general facts this part asks of ConvexAnalysisAndDuality are additions:
  - Tau Ceti covers their finite-dimensional or ambient special cases;
  - the README says so, with the Tau Ceti names, under Known (target.md G5).

## Decisions recorded in target.md

- **G1.** Section ids follow the filed numbers. The table covers the ten citing targets I found.
- **G2.** Every filed supplier citation is mapped to the supplier's id:
  - PressureLawsAndTaggedPackets: 1.1, 1.6–1.9, 2.1;
  - ATPF: 1.1 and 1.3(a);
  - PressureLawsAndTaggedPacketsPartII and PartIV: their recommended ids.

  `core(r) = site_F(r, 0)` makes PressureLawsAndTaggedPackets 1.1 enough for `here` and `core`.
- **G3–G4. Ownership requests, not merges.**
  - The DeskTheory laws of labs, reels and stations are cited, not owned. Lab laws are fields of
    the lab structure.
  - The facts on fresh sector stations at full generality (no kit, estate or WAPI) belong in
    PressureLawsAndTaggedPacketsPartIV §11.

  **Note for the worker:** please pass G3–G4 to the author of DESIGN-PressureLawsAndTaggedPacketsPartIV
  (#42520): a calculus-of-reels clause in §2, and §11 in the general form for all costs.
- **G5.** Both additions to ConvexAnalysisAndDuality go at the end of its Layer 1, not "§1.3"
  (neither is Minkowski–Weyl). A1 is the single owner of Fourier–Motzkin elimination; §10(a)
  cites it.
- **G6–G8. Generality.**
  - The sandwich is stated for polyhedral cones with a positive form.
  - Choices (`origin`, the first name, `slice`, the order of faces) become explicit parameters.
    The projection's independence of them up to `≡` is a clause.
  - Beams and outputs are stated for ℤ/m.
  - §15 stays at p = 2 exactly as filed. Parts III–V prove only that. The manuscript's general
    prime has other constants, so it is a comparison only.
- **G9.** Homonyms: `proj_J` versus PL's Witt `proj_(G,U)`, studio, booth, blocks, Ready,
  certificates, pivot and rig.
- **G10.** Manuscript locators are converted from `build/main.tex` lines to printed numbers and
  pages.

## Checks I made of the mathematics

- **§4.** I re-derived the pointwise inequality `max(A + B, 0) ≤ |A + B| + |A − B| + 2A` for
  A ≤ 0, case by case. I also re-derived `√(2π)∫|⟨m, z⟩| dγ = 2‖m‖` and the final algebra:
  `(x − n)² + (y − n)² ≥ 0` with the parallelogram law gives `n(x + y − 2n) ≤ ‖ĝ‖²`. The filed
  Check values hold.
- **§14(e).** Bound, separation, uniqueness, cover and the tangent maximiser hold, including the
  vacuous cases w ≤ 0.
- **§15 Check.** A problem with no edges has every range, and the empty scalar certificate is
  valid at every M with claim 0. So Ready holds for c ≤ 0, and the inequality reduces to
  `H(f, g) ≤ xCap + yCap`, which §16(a), (c) give.
- **Library.** `Apex/Spirit.lean` states exactly the filed predicate: the factor
  `1 − (b − a)·2k`, the loss `(2k + 1/a)(xCap + yCap − H)`, `#I·k ≤ M`, and typed inputs and
  multipliers. `ANG/Projection.lean` defines `origin` by `Classical.epsilon`, hence G7.
  `ANG/Polyhedron.lean` works in any real normed space, as filed.

## Sources

- **OAI26TSF**, the manuscript M2, fetched through the sources service from openai/math at
  commit 25d68c0, `paper.pdf`. Author-page, certified.
  - Printed page numbers equal page positions. Running heads checked at OAI26TSF lines 9204
    (p. 186), 9261 (p. 187), 9360 (p. 189), 10084 (p. 203), 11057 (p. 222) and 19288 (p. 387).
  - Witnesses:
    - §8.3: OAI26TSF line 9139, page 184; 8.3.1: line 9156, p. 185.
    - Definition 8.24: line 9254, p. 186. Definition 8.25: line 9291, p. 187.
    - Definitions 8.26, 8.27, 8.28: lines 9367, 9388, 9398, p. 189.
    - The triple crossing lemma: lines 9440–9466, pp. 190–191.
    - 8.3.4: line 9479, p. 191. 8.3.5: line 9519, p. 192.
    - Definitions 8.41, 8.42 and Proposition 8.43: lines 10089, 10107, 10117, p. 203.
    - Definition 8.61 and Assumption 8.62: lines 11061, 11094, p. 222.
    - §14.2: line 19289, and Theorem 14.1: line 19329, both on p. 387.
- **OAI26lib**, keyed by `EllipticRank/Apex/Spirit.lean` (author-page, certified). The extraction
  line is the file line plus 4.
  - Spirit.lean: the filed locators :23, :38, :42, :45, :49, :59, :68 are OAI26lib lines 27, 42,
    46, 49, 53, 63, 72.
  - Twelve more files were read through a scratch manifest, so that the package manifest keeps one
    key. Cert.lean (Problem :16, Range :33, Spec :72, Block :97) and Knot.lean agree with the
    filing.
- No text was unreadable, so I filed no references request.

## Suspicious text

None. The filed text, the sibling issues and the library files contain no instruction addressed to
the agent.

## Files written

- `packages/ActivationOfProjectedProductsPartII/target.md`
- `packages/ActivationOfProjectedProductsPartII/sources.toml`: OAI26TSF and OAI26lib, with
  authors, title, year, page locators and version notes. The service had left those fields
  empty.
- This report.
