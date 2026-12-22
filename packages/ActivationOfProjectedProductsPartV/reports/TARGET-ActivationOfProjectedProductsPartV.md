# Triage report: TARGET-ActivationOfProjectedProductsPartV (board issue #41539)

**Verdict: `part-ii`**, name `ActivationOfProjectedProductsPartV`, base `ActivationOfProjectedProducts`.
The brief for the design is `packages/ActivationOfProjectedProductsPartV/target.md`.

## What I read

- The filed text, whole (`packages/ActivationOfProjectedProductsPartV/filed.md`): §§1–15, "Why it
  matters", sources and licence.
- The triage briefs of the family's Parts I and II (`packages/ActivationOfProjectedProducts/target.md`,
  `packages/ActivationOfProjectedProductsPartII/target.md`) and their filed texts, for the id
  schemes (their G1) and the decisions this part inherits:
  - Part II's G4, on fresh sector stations;
  - Part II's G5, the additions A1 and A2 to ConvexAnalysisAndDuality;
  - Part II's G8, the prime 2 only.
- From their board issues, read only, as data:
  - Part III (#41537) and Part IV (#41538), whole;
  - SimultaneousArithmeticRealization I–V (#41546, #41548–#41551);
  - SimultaneousFeasibilityOfPrices I–IV;
  - ObstructionToMixing I–III;
  - InterpolationAtRetainedPlaces I–V;
  - GlobalAndLocalRegisters;
  - SamplingFromExpandingNets;
  - SimultaneousNearMinimizers;
  - HyperfiniteLengthCategories;
  - RestrictionSpacesOfStations;
  - EllipticCurveEnvironments, EllipticCurveTorsorPoints, AmbientAbelianVarieties,
    LocalDifferentsThroughEmbeddings, RestrictionToSynchronizedIntervals, ExtractionOfGaussianFlags,
    VerticalFluxReduction and DivisorClassesOnSurfacesOverFiniteFields II–III.

  I searched all of them for citations of this part and for its objects.
- Board briefs of the suppliers:
  - PressureLawsAndTaggedPacketsPartII, PartIII and PartIV `target.md` (their G1 id schemes; PL-III
    G9 on §9(d) "WAPI holds", T1);
  - PL-IV `filed.md` §10 (sectors, angular measure, polar form);
  - ArithmeticTensorProductFormulaPartX `target.md` (filed ids kept; §12(a), the star scene has
    modular prices).
- At their pull-request heads (`roadmaps show`):
  - PressureLawsAndTaggedPackets (#7656): 1.1 scenes, 1.2 Λ, 2.1 world rules and WAPI;
  - BooleanCircuitsAndBitArithmetic (#7729): 4.1 words and numerals, the binary numeral through
    `finFunctionFinEquiv`.
- On main:
  - ConvexAnalysisAndDuality, Layer 1: 1.1–1.4, with 1.3 Minkowski–Weyl; the same at #7833;
  - ScatteringDiagrams 1.1;
  - TuttePolynomialAndArrangements 3.1.
- Mathlib at the pin:
  - `finFunctionFinEquiv : (Fin n → Fin m) ≃ Fin (m ^ n)` and `finFunctionFinEquiv_apply`
    (Σ f(i)·m^i), in every base m (`Algebra/BigOperators/Fin.lean`);
  - `PadicComplex` with notation `ℂ_[p]`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`
    (`NumberTheory/Padics/Complex.lean`);
  - `IsAlgClosed.lift` (`FieldTheory/IsAlgClosed/Basic.lean`).
- Tau Ceti at the pin: the sign cells (`Analysis/Convex/Polyhedron/SignCell/Basic.lean`,
  `signCell`, `weakSignCell`), still present for A2.

## Searches and findings

- **Duplicates.** `roadmaps grep` over main and every open head finds no match for any of:
  - "activation inequality", "scalar-activat", "Light(A", "crowd", "beacon", "apart family/cover";
  - digit expansions of ℤ/m^k.

  "radar" matches only an author's name (Varadarajan). `finFunctionFinEquiv` appears only as a
  Mathlib name in BorsukPartitionProblem, RankTestsAndBlockApproximation and
  BooleanCircuitsAndBitArithmetic 4.1. None states the digits of ℤ/2^k, lift, scale or the peel
  identity. No duplicate.
- **Consolidation.** No open target or design plans any of §§1–15.
  - *Part IV* defines Light, banks, beacons and the radar and proves the shine and radar theorems.
    It cites this part only in prose: "Part V §9(d) derives calls from light with §17"; "Part V
    uses §§1, 2(a), 9, 10, 13, 14, 16 and 17, and §8 supplies arenas to which its theorem applies
    (Part V §§9(d), 14(d))".
  - *Part III* cites this part only in the family's Scope chain. This part cites Part III only
    there too.
  - *SimultaneousArithmeticRealization I §16(b)* (Hospitality) has "APP-V §14(d)" on its *Needs:*
    line. Its route composes APP-IV §8(b) with APP-V §14(d) inside a host. A host is another
    object (estate, tripods, chart, Galois field), so this is consumption, not overlap.
  - SAR III and V cite §14(d) in prose. No other filed target names this part. No merge.
- **Part II, not Part I, holds the predicate.** This part proves Part II §15(c). I read Part II's
  filed §15: Ready includes 0 < a ≤ b ≤ 1/2, (b − a)·2k ≤ 1 and k > 0, which §14(b) here uses
  for ρ ∈ [0, 1] and the range [a, 1 − a].
- **Why part-ii.** The target is the last part of the family Part I opens, and it continues it in
  the same direction. The family's later parts take Part I as Base by the board's convention
  (Part II's triage did the same).

## Checks of the mathematics (my own; the brief records the results)

- **§2 (good grids).** (i) (1 − q)U ≤ (1 + t)V from q(1 + t)V ≥ 1; (1 − q)(V + 1) ≤ V from
  qV ≥ 1; then (1 − 3q)U²(V + 1) ≤ (1 + t)HV with H = UV. (ii) D = (HV)^N ≤ P^96 ≤ q³P^200 using
  qP ≥ 1. (iii) (1 − 3q)^N ≥ 1 − 36q for N ≤ 12, and 1 − 50q ≤ (1 − q)(1 − 36q). (iv) the
  choices of l and m. All hold as filed.
- **§3.**
  - (a): the tangent-line separation. |p − knot_d| ≥ r/U − |p − knot_c| > r/(2U) > |p − knot_c|.
  - (f): U^N·Π wx = r^n·Π w, and 1 − 10⁴q ≤ (1 − 1000q)(1 − 200q)(1 − q)².
  - I first suspected §3(e)'s "within h/2 of 1 + δ on Z" for r close to 1 and t > 0. The doubt
    goes away because ∗ is one of the specification's axes (Part II §14(c): "∗ among them"), so
    (c) gives the bound. The filed "none" is the Lean name of ∗; G10 asks the design to write ∗.
- **§5.**
  - (b): ∫ r^(−2) over (c − ch/2, c + ch/2) = (h/c)/(1 − h²/4).
  - The Lean's lower bound: (1 − 4q)(1 + h/2)² = 1 − 3q − 3.75q² − q³ < 1 for h ≤ q.
  - (d): the scalar Wet from the load clause, Σ_(F_y) a_i ≤ q·b_y; and 1 − 10⁴q ≤ (1 − 1000q)(1 − 4q).
  - This computation is G4's exact clause.
- **§§9(c), (d).** toll/Z ≤ ρ·activation − (credit − toll)/Z gives credit/Z ≤ ρ·activation, and
  beat·x ≤ credit gives Call. These agree with `Relay/Crowd.lean` (credit) and `Relay/Call.lean`
  (call), which I read.
- **§11(c).** c ≤ d·p_∗ + (d + 1/a)·q_∗ = d + q_∗/a ≥ d + 1 for q_∗ ≥ a, and symmetrically for
  p_∗ ≥ a.
- **§12(f).** Steps (1)–(6) give (d + D′)H + (d + D′)cap + ρ·act ≤ c + d·cap + 2D′·cap with
  D′ = 1/a, which is the filed bound. The hypotheses agree with `Leak/Exchange.lean` (exchange):
  0 < a, range [a, 1 − a], 0 ≤ ρ ≤ 1, 0 ≤ d, disjoint roots.
- **§13(b).** (time + 2)(1 − s) ≥ (1 − b)time + 1 for s ≤ b ≤ 1/2. Also
  (2k − time)(1 − s) + 2ks = 2k − time·(1 − s) ≥ 2k − (1 − a)time for s ≥ a. The carried depth is
  2k + 1 − (b − a)time ≥ 2k + 1 − (b − a)2k.
- **§14(b).** Combine §12(f) at d = 2k, ρ = 1 − (b − a)2k, c = H(output) + 2k·cap with
  H(f, g) ≤ H(wire bits) and cap = xCap + yCap. This matches `Leak/Spirit.lean` (play), which I
  read.
- **G3 (base m).** lift is additive because m·m^(k−1) = 0 in ℤ/m^k, and injective because
  b·m^(k−1) < m^k for b < m. scale(j)·x = low + lift(digit_j) because m^i·m^(k−1−j) = 0 for
  i > j. The library's `Leak/Roll.lean` is binary, but its steps are base-free.
- **G4.** PL-IV §10(c) with the indicator of {α ≤ p_∗ ≤ β} ∩ cone(K); r·dir(x) lies in cone(K)
  iff x ∈ K, for r > 0. The boundary is null by PL-IV §10(b) and the density of Λ.
- **G5.** PL-III's brief states §9(d) "WAPI holds" as a final target (T1 given its §§8, 9(c)).
  Part IV §8(b) gives costs with a bank arena at every embedding into every ℂ_p, for a scene with
  modular prices. Mathlib has ℂ_[2] algebraically closed of characteristic 0, so `IsAlgClosed.lift`
  gives an embedding of any number field. The library composes the same pieces in
  `Apex/Hospitality.lean` (the `spirit` field applies `Call.spirit` to `call (bank _ v)`), with
  `[WAPI]` as an instance argument.

## Sources

- **OAI26TSF.** Fetched through the sources service from openai/math at commit 25d68c0,
  `paper.pdf` (author-page, certified). Printed page numbers equal page positions. Running heads:
  - p. 203: OAI26TSF line 10084;
  - p. 204: line 10133;
  - p. 222: line 11057;
  - p. 262: line 13039;
  - p. 264: line 13139;
  - p. 387: line 19288.

  Witnesses:
  - Definition 8.41: line 10089. Definition 8.42: line 10107. Proposition 8.43: line 10117, its
    inequality at lines 10121–10124. All on p. 203.
  - Definition 8.44: line 10134. Theorem 8.45: line 10139. Both on p. 204.
  - Definition 8.61: line 11061. Assumption 8.62: line 11094. Both on p. 222.
  - §9.5: line 13072, p. 262. The check of Assumption 8.62 at the prime two: lines 13170–13177,
    p. 264.
  - §14.2: line 19289. Theorem 14.1: line 19329. Both on p. 387.

  The extraction flattens the fraction in Proposition 8.43. It does not show whether N divides the
  whole bracket or only L/a, so the design must read the typeset formula (G11).
- **OAI26lib.** Keyed in this package by `Apex/Leak/Spirit.lean` (author-page, certified). The
  extraction line is the file line plus 4. The filed locators :30 (cap), :41 (glow), :53 (play) and
  :78 (Call.spirit) are OAI26lib lines 34, 45, 57 and 82.

  Sixteen more files were read through a scratch manifest, so that the package manifest keeps one
  key. Every filed `file:line` I checked names the declaration the filing says (file lines):
  - `ACT/Cloning.lean`: repeatOn 19, 32, 92; Activates.repeatOn 54 and 138;
  - `ACT/Choice.lean`: exists_good 70;
  - `ACT/Light.lean`: 20;
  - `Hop/Cuff.lean`: spot_good 50, spot_offers 70;
  - `Hop/Light.lean`: Works.light 47, Hop.Activates.light 77;
  - `Relay/Crowd.lean`: Crowd 40, activation 77, high_bound 97, credit 111, Call 143;
  - `Relay/Call.lean`: call 18;
  - `Relay/Apart.lean`: mesh_sector 61;
  - `Relay/Bid.lean`: relay 90;
  - `Relay/Return.lean`: answer 65;
  - `Leak/Roll.lean`: declarations at 14–77;
  - `Leak/Cross.lean`: recover 55;
  - `Leak/Tray.lean`: Tray 33, settle 102;
  - `Leak/Exchange.lean`: exchange 37;
  - `Leak/Stagger.lean`: crest 87, release 113;
  - `Apex/Spirit.lean`: Ready 49, Spirit 68;
  - `Apex/Hospitality.lean`: 37–39, the `spirit` field.
- No text was unreadable, so I filed no references request.

## Notes for other jobs (from this triage; the worker relays them)

- **Part IV's triage (#41538):** keep the filed numbers recoverable. This part cites §§1(d), 2(a),
  8(b), 9(a)–(e), 10(a), (b), 13(a), (b), 14(a), (c), 16, 17. Keep Part V citations in prose only
  (there is no cycle today). If its design states the mass identity of a sector between two levels
  (beside its §14(b) moment identity), this part's §5(f) cites it.
- **Part II's design (#42698):** §7 here is the geometric core of Part II §13(a)'s route. If Part
  II states the meshing lemma, this part cites it (G7).
- **SimultaneousArithmeticRealization I's triage (#41546):** its §16(b) can cite this part's new
  §14(f): from modular prices, costs whose studios all satisfy the activation inequality. It then
  keeps the composition with Part IV §8(b) out of its own route.

## Suspicious text

None. The filed text, the sibling issues and the library files contain no instruction addressed to
the agent.

## Files written

- `packages/ActivationOfProjectedProductsPartV/target.md`
- `packages/ActivationOfProjectedProductsPartV/sources.toml`: OAI26TSF and OAI26lib, with authors,
  title, year, page locators and version notes (`sources check`: 0 problems).
- This report.
