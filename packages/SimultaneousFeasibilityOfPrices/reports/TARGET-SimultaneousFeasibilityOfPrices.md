# Report: TARGET-SimultaneousFeasibilityOfPrices

Verdict: **design**, name SimultaneousFeasibilityOfPrices (as suggested), base none. The brief is
packages/SimultaneousFeasibilityOfPrices/target.md; its binding items are G1–G10.

## What was read

- The whole filed text, packages/SimultaneousFeasibilityOfPrices/filed.md (§§1–20, the "why", the
  sources and the licence field).
- The board triages of the two suppliers that are board designs:
  packages/ActivationOfProjectedProducts/target.md (its G1 lists this target as a citer of its
  §1(a) and §3(d)) and packages/PressureLawsAndTaggedPacketsPartIV/target.md (its G1 lists this
  target as a citer of "§1, the calculus of ≤", and its G9 plans the new clause §1(o) for exactly
  the order facts this filing names).
- The board issues of the open targets of the families around this one (73 target issues, read-only with
  `gh issue view`): SimultaneousFeasibilityOfPrices Parts II–IV, SimultaneousArithmeticRealization
  I–V, GlobalAndLocalRegisters I–V, InterpolationAtRetainedPlaces I–V, SimultaneousNearMinimizers,
  ObstructionToMixing I–III, ActivationOfProjectedProducts II–V, EllipticCurveTorsorPoints I–V,
  EllipticCurveEnvironments I–III, RestrictionSpacesOfStations I–VI, HyperfiniteLengthCategories
  I–VI, SamplingFromExpandingNets I–II, VerticalFluxReduction I–III, ExtractionOfGaussianFlags I–VI,
  AmbientAbelianVarieties I–IV, LocalDifferentsThroughEmbeddings I–II, RestrictionToSynchronizedIntervals
  I–VIII, DivisorClassesOnSurfacesOverFiniteFields II–III.
- PressureLawsAndTaggedPackets at the head of #7656 (README 1.6–1.8 and its `Suggested.lean`).
- On main: ConvexAnalysisAndDuality (1.4), EntropyAndSourceCoding (1.1), DiscreteTimeFinance (1.4);
  ConvexAnalysisAndDuality at the heads of #5447 and #7833; ParetoEfficiencyAndScalarization at
  #4756 (2.2–2.3); InventoryTheory at #2932 (opening).
- Tau Ceti at the pin: `TauCeti/Geometry/Convex/Cone/Alternative.lean` (Gordan's theorem,
  `TauCeti.exists_forall_dual_pos_iff`). Mathlib at the pin: every name the filing lists, and the
  names of G6.
- The sources (below) through the sources service.

## Consolidation (step 0)

No merge. Compared by object with every open target and design on the board:

- *SimultaneousFeasibilityOfPricesPartII–PartIV* (#41541–#41543) are the later parts of this family:
  seals, quotes, schedules and the inventory theorem; expeditions and readiness; peeling,
  production and execution. They cite Part I by section and own nothing Part I states.
- *ActivationOfProjectedProducts* (#42699) and *PressureLawsAndTaggedPacketsPartIV* (#42520) are
  suppliers of two small items (stitching; the order on tests), not of this theory.
- *SimultaneousArithmeticRealization I–V*, *GlobalAndLocalRegisters I, III, IV, V*,
  *InterpolationAtRetainedPlaces I–III*, *VerticalFluxReductionPartII* and *SimultaneousNearMinimizers*
  cite this part (G1 of the brief lists their sections). They are consumers. None restates its
  objects: each cites them as "SFP-I §n" or "SimultaneousFeasibilityOfPrices §n".
- Homonyms, not overlaps, checked in context: the wallets of EllipticCurveTorsorPointsPartIV §18(b)
  (a bound on a number field: unramified at p, degree, root discriminant, local differents) and of
  GlobalAndLocalRegistersPartV §4(a) (a reader of fees); the shapes of ObstructionToMixing §2
  (Geo/Shape.lean, hues and fog) and of ActivationOfProjectedProducts Part II §14 (Apex/Shape.lean);
  the catalogue of EllipticCurveTorsorPointsPartV §18 (Spec/Catalog.lean); the bank of an arena of
  ActivationOfProjectedProducts Part IV §1(d) (Apex/Bank/API.lean, a `Prop` on arenas, OAI26lib
  extraction of that file, line 24).

## Ownership (step 1)

Not planned anywhere. `roadmaps grep` (main and all open heads) for "SimultaneousFeasibility",
"wallet bank", "inventory theorem", "Simultaneous feasibility", "EllipticRank/Inv",
"EllipticRank/Gems", "Inv/Bank", "token catalogue", "expedition": no match. "Theorem 9.9" matches
only Teschl's Hartman–Grobman theorem (#3555) and an unrelated GeneralizedCohomology citation.
"feasib" matches only unrelated roadmaps. InventoryTheory (#2932) is stock control in operations
research. The end-goal roadmaps (TateShafarevichFiniteness, RankAndOrderOfVanishing,
ZerosOfEllipticLFunctions) name neither Theorem 9.27, the realization theorem nor this theory.

One general statement in the filing has a natural owner elsewhere: the separation from the open
negative orthant (filed §16 with its addition). ConvexAnalysisAndDuality 1.4 on main states Farkas'
lemma and names Gordan's alternative for finite families; no roadmap states the convex-set form
(`roadmaps grep 'negative orthant'` finds only Pareto's inline use). The brief makes it the
planned addition A1 to ConvexAnalysisAndDuality and §16 a citation of it (G4).

## New roadmap or Part II (step 2)

New roadmap (design). It continues no existing roadmap: it is Part I of a new family whose later
parts are the filed targets #41541–#41543. It builds on PressureLawsAndTaggedPackets 1.6 and two
small items of board designs, and on ConvexAnalysisAndDuality 1.4.

## Generality (step 3)

- *Kept as filed:* every statement is for an arbitrary palette, extra, table, wallet and book; no
  number field, prime or chosen model occurs. Contexts are more general than PL 1.7's (arbitrary
  alphabets: OAI26lib, Gems/Catalog.lean extraction line 40, `structure Ctx (α : W → Type)`). The
  brief keeps that and asks for the comparison with PL 1.7 (G3).
- *One new final target* (G5, FT2): the counting of §1(b) for a finite alphabet per colour. The
  filing's grid has one modulus m for all colours; M2 Definition 9.8 (OAI26TSF line 11814, p. 237)
  allows a finite module per type, and the argument uses only cardinalities and the colour
  projections.
- *A1* states the separation in the general convex form, with the strict compact form (2). The
  filing says no route of this roadmap uses (2); SimultaneousNearMinimizers §11 does, and its
  library counterpart is Particle/Separate.lean (OAI26lib extraction of that file, lines 23–29,
  `orthant` through `geometric_hahn_banach_closed_compact`).

## Checks made for this triage

- *Lean locators.* All files read are at commit 25d68c0 (the commit of the sibling manifests).
  The filed line ranges match it (the service's extraction line = file line + 4): Inv/Theorem.lean
  14–20 (`inventory`, extraction lines 18–24, whose proof is `of_books`, the seal and
  `Book.threat`); Inv/Game/Sep.lean 12–64 (`frequencies`, extraction 16–68); Inv/Bank.lean 37–149
  with `structure Bank` at 132 (extraction 136); Inv/Contract.lean 23–186; Gems/Shape.lean 15–248;
  Gems/Catalog.lean from 15; Gems/Laws.lean 15–43; Gems/Token.lean 12–181; Inv/Game/Excess.lean
  16–104; Inv/BookReduction.lean 15–130; Inv/Wallet.lean 18–170; Inv/API/Same.lean 14–128;
  Inv/Price/Marginal.lean 22–66; Inv/Price/Discrepancy.lean 18–75.
- *Supplier objects in the library.* Gems/Catalog.lean imports RankCircuits/Flow/Test (extraction
  line 8), so its tests are PL's; Gems/Laws.lean imports LEX/Stitch (extraction line 8), and its
  LocalCore uses the stitching relation (extraction lines 36–42); its reindexing is "as in" Flow/Raw
  (extraction line 18). These confirm G2 and G3.
- *Manuscript locators.* Printed page numbers equal page positions (running heads checked on
  pp. 168, 237–248, 259–260). Witnesses: Definition 8.3, OAI26TSF line 8296 (p. 168); Section 9.2,
  line 11795 (p. 237); Definition 9.8, line 11814; Theorem 9.9, line 11824 (p. 238); Q1, line 11863;
  Q7, line 11889, and H1, line 11893 (p. 239); hypotheses on successive tests, line 11918 (p. 240);
  the score bound for several demands, line 11984 (p. 241); Section 9.3, line 12032, and
  Definition 9.17, line 12055 (p. 242); Definition 9.18, line 12078 (p. 243); Definition 9.20,
  line 12227, (9.1), line 12237, Definition 9.21, line 12263 (p. 246); (9.2), line 12284, and
  Definition 9.22, line 12301 (p. 247); Definition 9.23, line 12333, and the proof of (9.2),
  line 12347 (p. 248); the conclusion of the proof of Theorem 9.9, lines 12897–12952 (pp. 259–260).
  These give the conversion table of G10.
- *Routes checked by hand.* §14(c) (`M·X + 2 ≤ M^2·X`, `T·(M^2)^J = T^3`); §14(d) (`M^6 ≤ T`);
  §16 (1) and (2), including the Check; §17(d) (rounding: `T ≤ Σ m_t ≤ 2T`, total excess at least
  `−M^32`; the threat from `T/(2M) ≥ M^32`); §20(b) (the rebate bound needs `delta ≥ 0`, `wt ≥ 0`,
  `Σ wt ≤ l`, `B ≤ l`); §20(d) (the four coefficients of the brief's FT13, so `G ≥ 12` suffices). All
  hold. The scale hypotheses of §5 are satisfiable (`J = l = 2^30`), and `J = l = 10^6` is not (G7).
- *Supplier ids.* PL 1.6 at #7656 holds what the filing calls PL §2(a). PL-IV's G9 plans §1(o)
  with transitivity, `0 ≤ T`, the sum rule, and `ex(d, f) ≤ T` iff T determines f at depth d; PL
  1.6 already states reflexivity, `S ≤ S + T` and pull-backs. APP filed §3(d) defines stitching
  (packages/ActivationOfProjectedProducts/filed.md). ConvexAnalysisAndDuality 1.4,
  EntropyAndSourceCoding 1.1 and DiscreteTimeFinance 1.4 exist on main with the content the filing
  names; #5447 and #7833 do not change ConvexAnalysisAndDuality's Layer 1.
- *Mathlib at the pin.* `geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed` and
  `geometric_hahn_banach_closed_compact` (Analysis/LocallyConvex/Separation.lean), `Finset.expect`
  (Algebra/BigOperators/Expect.lean), `Nat.card_fun` (SetTheory/Cardinal/Finite.lean),
  `Equiv.ofFiberEquiv` (Logic/Equiv/Basic.lean), `convexHull`, `finsum`, `Nat.ceil`,
  `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`, `Finset.abs_expect_le`,
  `Finset.expect_product`, `Convex.sum_mem`.

## Sources

`sources.toml` records two certified entries, both author-page under Apache-2.0, at commit
25d68c0, with the keys of the ActivationOfProjectedProducts manifest: OAI26TSF (the manuscript
PDF) and OAI26lib (keyed by Inv/Theorem.lean; the other files were read at the same commit through
the service without touching the manifest). Authors, title, year, venue and version notes were
added by hand, since the service drops them. `sources check` reports 0 problems. No text was
missing, so no `needs-references.toml` was written. The manuscript's own references (its [31]
for the pressure construction and [46] for Tao's argument behind Definition 9.23) are not needed
by any statement of Part I.

## Why the verdict

The target is a self-contained, new body of definitions and lemmas (shapes, tokens, tables,
contracts, wallets, banks, books, price lemmas) that no roadmap, open pull request, board package
or library declaration owns. It overlaps no open target or design except as supplier or consumer.
It continues no existing roadmap. Hence `design`, under its filed name, with the binding items:
section ids kept recoverable for seventeen citers (G1); supplier ids mapped (G2); contexts and
rebates compared with PL 1.7 (G3); the separation lemma moved to ConvexAnalysisAndDuality as A1
(G4); one generality target (G5); Mathlib for generic sums (G6); added Checks (G7); one direction
of supply (G8); statuses (G9); and locators by printed number and declaration (G10). The design
waits for the designs of PressureLawsAndTaggedPacketsPartIV and ActivationOfProjectedProducts (R1).

## Untrusted text

Nothing in the filed text, the issues, the READMEs or the fetched files asked for an action
outside this job. Nothing suspicious to quote.
